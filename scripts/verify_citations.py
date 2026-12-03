#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Verify every bibliographic entry in `paper/refs.bib` live against Crossref and arXiv APIs.
Fails with non-zero exit code on any 404, missing identifier, or title mismatch.
Saves receipt to `results/citations_verification_receipt.json`.
"""
from __future__ import annotations

import json
import re
import sys
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BIB = ROOT / "paper" / "refs.bib"
OUT = ROOT / "results" / "citations_verification_receipt.json"


def norm_words(s: str) -> set[str]:
    s = re.sub(r"\\[a-zA-Z]+\{([^}]*)\}", r"\1", s)
    s = re.sub(r"[{}]", "", s)
    return {w for w in re.findall(r"[a-z0-9]+", s.lower()) if len(w) >= 3}


def parse_bib(text: str) -> list[dict[str, str]]:
    entries = []
    for m in re.finditer(r"@\w+\{([^,]+),(.*?)\n\}", text, re.S):
        key = m.group(1).strip()
        body = m.group(2)
        fields: dict[str, str] = {"key": key}
        for fm in re.finditer(r"(\w+)\s*=\s*\{((?:[^{}]|\{[^{}]*\})*)\}", body):
            fields[fm.group(1).lower()] = " ".join(fm.group(2).split())
        entries.append(fields)
    return entries


def check_doi(doi: str) -> tuple[str, str]:
    url = "https://api.crossref.org/works/" + urllib.parse.quote(doi, safe="")
    req = urllib.request.Request(url, headers={"User-Agent": "SimplexLaverVerify/1.0 (mailto:0_0@0thernes.art)"})
    with urllib.request.urlopen(req, timeout=20) as r:
        msg = json.loads(r.read())["message"]
    title = (msg.get("title") or [""])[0]
    return url, title


def check_arxiv(eprint: str) -> tuple[str, str]:
    url = f"https://export.arxiv.org/api/query?id_list={urllib.parse.quote(eprint)}"
    with urllib.request.urlopen(url, timeout=20) as r:
        xml = ET.fromstring(r.read())
    ns = {"a": "http://www.w3.org/2005/Atom"}
    entry = xml.find("a:entry", ns)
    assert entry is not None, f"arXiv entry missing for {eprint}"
    title_el = entry.find("a:title", ns)
    assert title_el is not None and title_el.text
    return url, " ".join(title_el.text.split())


def main() -> None:
    entries = parse_bib(BIB.read_text(encoding="utf-8"))
    assert len(entries) >= 20, f"Too few bib entries: {len(entries)}"
    results = []
    failures = []
    for e in entries:
        key = e["key"]
        bib_title = e.get("title", "")
        bib_words = norm_words(bib_title)
        doi = e.get("doi")
        eprint = e.get("eprint")
        try:
            if doi:
                src, live_title = check_doi(doi)
            elif eprint:
                src, live_title = check_arxiv(eprint)
            else:
                raise ValueError(f"Entry {key} has neither DOI nor arXiv eprint")
            live_words = norm_words(live_title)
            overlap = len(bib_words & live_words) / max(1, min(len(bib_words), len(live_words)))
            ok = overlap >= 0.65
            rec = {
                "key": key,
                "identifier": doi or f"arXiv:{eprint}",
                "bib_title": bib_title,
                "live_title": live_title,
                "word_overlap": round(overlap, 3),
                "status": "PASS" if ok else "FAIL",
            }
            results.append(rec)
            if not ok:
                failures.append(rec)
            print(f"[{'PASS' if ok else 'FAIL'}] {key:20s} ({rec['identifier']}) overlap={overlap:.2f}")
        except Exception as exc:
            rec = {"key": key, "identifier": doi or eprint, "error": str(exc), "status": "FAIL"}
            results.append(rec)
            failures.append(rec)
            print(f"[FAIL] {key:20s} -> {exc}")

    receipt = {
        "status": "PASS" if not failures else "FAIL",
        "total_entries": len(results),
        "passed": len(results) - len(failures),
        "failed": len(failures),
        "entries": results,
    }
    OUT.write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8")
    if failures:
        print(f"CITATION VERIFICATION FAILED: {len(failures)} failures", file=sys.stderr)
        sys.exit(1)
    print(f"ALL {len(results)} PRIMARY-SOURCE CITATIONS VERIFIED LIVE -> {OUT}")


if __name__ == "__main__":
    main()
