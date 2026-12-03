#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Verify that README.md's verbatim `#print axioms` block matches `results/lean_axioms.txt` with zero drift."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
README = ROOT / "README.md"
AXIOMS = ROOT / "results" / "lean_axioms.txt"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def main() -> None:
    if not AXIOMS.exists():
        print(f"ERROR: Missing {AXIOMS}", file=sys.stderr)
        sys.exit(1)
    if not README.exists():
        print(f"ERROR: Missing {README}", file=sys.stderr)
        sys.exit(1)

    ax_txt = AXIOMS.read_text(encoding="utf-8").strip()
    rd_txt = README.read_text(encoding="utf-8")

    # 1. Verify no forbidden axioms in results/lean_axioms.txt
    norm = re.sub(r"\n\s+", " ", ax_txt)
    for line in norm.splitlines():
        if "depends on axioms:" in line:
            m = re.search(r"\[([^\]]*)\]", line)
            assert m, f"Unparseable axiom line: {line}"
            for a in (x.strip() for x in m.group(1).split(",") if x.strip()):
                if a not in ALLOWED:
                    print(f"ERROR: Forbidden axiom {a!r} in {AXIOMS}", file=sys.stderr)
                    sys.exit(1)

    # 2. Verify verbatim fenced block inside README.md between markers
    m = re.search(
        r"<!-- BEGIN_VERBATIM_AXIOMS -->\s*```text\s*(.*?)\s*```\s*<!-- END_VERBATIM_AXIOMS -->",
        rd_txt,
        re.S,
    )
    if not m:
        print("ERROR: Missing <!-- BEGIN_VERBATIM_AXIOMS --> fenced block in README.md", file=sys.stderr)
        sys.exit(1)

    readme_block = m.group(1).strip().replace("\r\n", "\n")
    actual_block = ax_txt.replace("\r\n", "\n")
    if readme_block != actual_block:
        print("ERROR: README.md verbatim axiom block drifted from results/lean_axioms.txt!", file=sys.stderr)
        sys.exit(1)

    print(f"OK: README.md verbatim axiom block matches results/lean_axioms.txt ({len(actual_block.splitlines())} lines, zero drift).")


if __name__ == "__main__":
    main()
