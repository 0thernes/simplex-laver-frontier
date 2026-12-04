#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Freeze the compiled PDF to `dist/`, build and clean-room compile-test `dist/arxiv_submission.tar.gz`,
and generate `data/MANIFEST.sha256` and root `CHECKSUMS.sha256`.
"""
from __future__ import annotations

import hashlib
import shutil
import subprocess
import tarfile
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PAPER = ROOT / "paper"
DIST = ROOT / "dist"
DIST.mkdir(parents=True, exist_ok=True)
TECTONIC = Path(r"C:\Users\Alexa\.local\bin\tectonic.exe")


def sha256_file(p: Path) -> str:
    h = hashlib.sha256()
    with p.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def main() -> None:
    src_pdf = PAPER / "build" / "main.pdf"
    src_bbl = PAPER / "build" / "main.bbl"
    assert src_pdf.exists(), f"Missing {src_pdf}"
    assert src_bbl.exists(), f"Missing {src_bbl}"

    # 1. Freeze canonical PDF
    dst_pdf = DIST / "Donahue_2026_simplex_laver_frontier.pdf"
    shutil.copy2(src_pdf, dst_pdf)

    # 2. Package deterministic clean-room arXiv submission tarball
    tar_path = DIST / "arxiv_submission.tar.gz"
    arxiv_files = [
        (PAPER / "main.tex", "main.tex"),
        (PAPER / "refs.bib", "refs.bib"),
        (src_bbl, "main.bbl"),
        (PAPER / "figures" / "fig1_ld_etp_atlas.pdf", "figures/fig1_ld_etp_atlas.pdf"),
        (PAPER / "figures" / "fig2_laver_tower_rigidity.pdf", "figures/fig2_laver_tower_rigidity.pdf"),
        (PAPER / "figures" / "fig3_pentagon_order3_erratum.pdf", "figures/fig3_pentagon_order3_erratum.pdf"),
        (PAPER / "figures" / "fig4_quantum_entanglement_barrier.pdf", "figures/fig4_quantum_entanglement_barrier.pdf"),
    ]
    for src, _ in arxiv_files:
        assert src.exists(), f"Missing arXiv source: {src}"

    with tarfile.open(tar_path, "w:gz") as tf:
        for src, arcname in arxiv_files:
            info = tf.gettarinfo(str(src), arcname=arcname)
            info.uid = 0
            info.gid = 0
            info.uname = ""
            info.gname = ""
            info.mtime = 1767225600  # deterministic 2026-01-01T00:00:00Z
            with src.open("rb") as f:
                tf.addfile(info, f)

    # 3. Clean-room verification: extract tarball into isolated temp dir and compile with Tectonic!
    with tempfile.TemporaryDirectory(prefix="arxiv_cleanroom_") as tmp:
        tmp_path = Path(tmp)
        with tarfile.open(tar_path, "r:gz") as tf:
            tf.extractall(tmp_path, filter="data")
        proc = subprocess.run(
            [str(TECTONIC), "-X", "compile", "main.tex", "--keep-logs"],
            cwd=str(tmp_path),
            capture_output=True,
            text=True,
            check=True,
        )
        assert (tmp_path / "main.pdf").exists(), "Clean-room PDF missing"
        log_txt = (tmp_path / "main.log").read_text(encoding="utf-8", errors="ignore")
        for bad in ("Overfull", "Underfull", "Undefined", "LaTeX Warning", "Package hyperref Warning"):
            assert bad not in log_txt, f"Clean-room log contained {bad!r}"
        print(f"CLEAN-ROOM ARXIV TARBALL VERIFIED ({tar_path.stat().st_size:,} bytes, 0 warnings)")

    # 4. Generate data/MANIFEST.sha256 (Build Standard B39)
    data_files = sorted(
        p for p in (ROOT / "data").rglob("*") if p.is_file() and p.name != "MANIFEST.sha256"
    )
    data_lines = [f"{sha256_file(p)}  {p.relative_to(ROOT / 'data').as_posix()}" for p in data_files]
    (ROOT / "data" / "MANIFEST.sha256").write_text("\n".join(data_lines) + "\n", encoding="utf-8")

    # 5. Generate root CHECKSUMS.sha256 (frozen release artifacts + receipts)
    release_paths = [
        dst_pdf,
        tar_path,
        ROOT / "data" / "ld_etp_atlas.json",
        ROOT / "data" / "ld_models_library.json",
        ROOT / "data" / "MANIFEST.sha256",
        ROOT / "results" / "lean_axioms.txt",
        ROOT / "results" / "lean_six_kernels_receipt.json",
        ROOT / "results" / "polyglot_differential_receipt.json",
        ROOT / "results" / "moonlab_replay_receipt.json",
        ROOT / "results" / "qgtl_metric_report.json",
        ROOT / "results" / "qrng_statistical_report.json",
        ROOT / "results" / "eshkol_report.txt",
        ROOT / "results" / "citations_verification_receipt.json",
        ROOT / "docs" / "site" / "index.html",
        ROOT / "docs" / "media" / "social-preview.png",
    ]
    chk_lines = [f"{sha256_file(p)}  {p.relative_to(ROOT).as_posix()}" for p in release_paths]
    (ROOT / "CHECKSUMS.sha256").write_text("\n".join(chk_lines) + "\n", encoding="utf-8")
    print(f"Wrote data/MANIFEST.sha256 ({len(data_lines)} entries) and CHECKSUMS.sha256 ({len(chk_lines)} entries).")


if __name__ == "__main__":
    main()
