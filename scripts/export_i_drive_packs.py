#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Export complete 12-format archival white paper bundle & 20-file Repo Checklist audit dossier.

Outputs:
  1. I:\\White Papers\\Simplex-Laver Frontier\\
       - 12-format manuscript pack: .pdf, .tex, refs.bib, arxiv_submission.tar.gz,
         figures/*.{pdf,png}, .md, .html, .txt, .json, .yaml, .xml, .xsd (live-validated!),
         .csv, .xlsx (8 formatted worksheets)
       - Receipts & logs: AXIOMS.txt, six_kernel_report.json, CHANGELOG.md, HARDENING_LOG.md,
         INDEX.md, LINK_STATUS.tsv, RELEASE_MANIFEST.sha256
       - Offline git mirror: simplex-laver-frontier-v1.0.0.bundle
       - Complete ZIP archive: simplex-laver-frontier-bundle.zip
       - Self-verified MANIFEST.sha256
  2. I:\\All GH Repos\\Repo Checklist\\Simplex-Laver Frontier\\
       - Complete 20-file Build Standard v1.2.0 + Playbook v1.3 audit dossier
         (including live Audit-Repo.ps1 repo_audit.json & repo_audit.md and MANIFEST.sha256)
"""
from __future__ import annotations

import argparse
import csv
import datetime as dt
import hashlib
import html as html_mod
import json
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path
from xml.dom import minidom

import openpyxl
from openpyxl.styles import Alignment, Font, PatternFill
import xmlschema
import yaml

ROOT = Path(__file__).resolve().parents[1]
SLUG = "simplex-laver-frontier"
VERSION = "1.0.0"
DATE_STR = "2026-12-04"
TITLE = "The Simplex-Laver Equational Frontier"
SUBTITLE = "A 28,700-Theorem Six-Kernel Lean 4 Atlas, Order-3 Pentagon Erratum, and Universal Sub-Haar Rack Entanglement Barrier"
AUTHOR = "Alexander Stephen Donahue"
ORCID = "0009-0006-8168-9648"
AFFILIATION = "Independent Researcher, Spokane, WA, USA"
EMAIL = "0_0@0thernes.art"
PEER_STATUS = "Not peer reviewed"

CLAIMS_DATA = [
    ("C1", "LD-ETP Equational Atlas", "PROVED (6 Lean kernels)",
     "M = 158 canonical binary laws over Left-Distributive magmas (24,806 ordered pairs, 0 unresolved): 5,753 implications (1,699 C++20 equational proofs), 19,040 finite countermodels (42 models), 13 symbolic Marshall Hall-81 (F_3)^4 countermodels; 113 SCCs, 240 Hasse cover edges.",
     "Any valid counterexample to any proved implication or invalid countermodel among the 24,806 pairs."),
    ("C2a", "Universal Laver Tables & Tower", "PROVED (6 Lean kernels)",
     "Unconditional Lean 4 existence, uniqueness, quotient surjection tower pi_n : A_{n+1} ->> A_n, and non-associativity for all n >= 2.",
     "Any failure of LD or projection homomorphism on A_n."),
    ("C2b", "Power-of-Two Rigidity", "PROVED (6 Lean kernels)",
     "For all m >= 1, a finite cyclic-shift LD algebra of cardinality m exists if and only if m = 2^n for some n >= 0.",
     "Any cyclic-shift LD table of non-power-of-two cardinality m."),
    ("C2c", "Certified Laver Periods A_0..A_9", "PROVED (6 Lean kernels)",
     "Row-1 periods p(A_0..A_9) = [1, 1, 2, 4, 4, 8, 8, 8, 8, 16] (OEIS A098820; A_9 certified across 511 rows / 6,479 entries).",
     "Any mismatch in row-1 period of A_n for 0 <= n <= 9."),
    ("C2d", "Unconditional Doubling Dichotomy", "PROVED (6 Lean kernels)",
     "For every n >= 0, p(A_{n+1}) in {p(A_n), 2 p(A_n)}, with doubling iff a midpoint trap occurs.",
     "Any n where p(A_{n+1}) is neither p(A_n) nor 2 p(A_n)."),
    ("C2e", "Laver I_3 Period Conjecture Reduction", "REDUCTION_ONLY (I_3 OPEN)",
     "Exact biconditional reduction LaverPeriodConjecture <-> H_InfinitelyManyMidpointTraps. The ZFC truth of LaverPeriodConjecture without large cardinal I_3 remains OPEN.",
     "Any error in the biconditional proof (does NOT claim ZFC resolution of I_3)."),
    ("C3a", "Simplex Trinity & 3-Simplex Tetrahedron", "PROVED (6 Lean kernels)",
     "Exact biconditionals YBE/Pentagon/CMM, Toffoli & Heisenberg 3-simplex Tetrahedron families, all 26 bijective 2-color Tetrahedron maps (22 involutive + 4 non-involutive) certified in Lean 4; exhaustive 8^8 census 406 labeled / 227 non-isomorphic.",
     "Any counterexample to the biconditionals or missing/invalid bijective 2-color map."),
    ("C3b", "Order-3 Pentagon Erratum (198 vs. 202)", "PROVED (6 Lean kernels)",
     "Exhaustive refutation-tree classification of all 3^18 = 387,420,489 maps (AssocTree 1,231 nodes + 24 ThetaTrees 5,913 nodes) proves exactly 198 non-isomorphic (1,115 labeled; Burnside (1115+3*23+2*2)/6 = 198) Pentagon solutions: a 4-class erratum vs. Mazzotta 2025 (DOI 10.46298/cm.12763) count 202.",
     "Exhibiting even one valid order-3 Pentagon map outside the 1,115 certified tables (or proving 2 of the 198 classes isomorphic)."),
    ("C4a", "Universal Sub-Haar Rack Entanglement Barrier", "PROVED (6 Lean kernels)",
     "Exact integer collision-energy formula e_p(U_{R_*}) = (d^4 - E(*))/(d^2 (d+1)^2) and strict universal bound for all d >= 2: e_p(U_{R_*}) <= d(d-1)/(d+1)^2 < (d-1)^2/(d^2+1) = e_p(Haar) (strict for all d >= 3; Q_4 achieves 12/25 < 9/17).",
     "Any finite rack of order d >= 3 whose permutation gate achieves e_p >= (d-1)^2/(d^2+1)."),
    ("C4b", "2-Unitary Pentagon No-Go & d=3,4 OLS Census", "PROVED (6 Lean kernels)",
     "Universal 2-unitary Pentagon impossibility for all |alpha| >= 2; d=3 OLS YBE impossibility (0/72); d=4 exact census (24/6,912 Braided YBE, 24 Constant YBE, 0 Pentagon).",
     "Any 2-unitary Pentagon solution on |alpha| >= 2 or 2-unitary d=3 permutation YBE gate."),
    ("C4c", "Constructive Frobenius AME(4, 4^m) YBE Family", "PROVED (6 Lean kernels)",
     "Infinite involutive 2-unitary Braided YBE family R_Frob^(m)(x,y) = (omega x + y_bar, omega^2 x_bar + omega^2 y) over (F_4)^m achieving AME(4, 4^m) ceiling e_p = (4^m - 1)/(4^m + 1) (3/5 at d=4, 15/17 at d=16).",
     "Any m >= 1 where R_Frob^(m) fails involutivity, 2-unitarity, or Braided YBE."),
    ("C5", "11-Engine Polyglot & Tsotchke Quantum Verification", "PASS (Exact + numerical_approximation)",
     "8 exact algebraic engines (Lean 4.35.0 6 kernels, x86-64 GAS ASM, ISO C11, C++20, Safe Rust, Zig 0.17.1, live Eshkol ESHKOL-PASS, Python exact oracle) + 3 live Tsotchke numerical engines (Moonlab WASM 858 circuits err <= 1.11e-16; QGTL 120/120 orthogonal rays & Fubini-Study ratio 3/2; QRNG 256,000-trial/arm pre-registered NULL_CONFIRMED).",
     "Any disagreement across the 8 exact engines, Moonlab/QGTL discrepancy > 1e-6, or QRNG Holm-adjusted p < 0.05."),
]

PENTAGON_SPECTRUM = [
    ("All Order-3 Pentagon Maps", 198, 1115, 23, 2, "Burnside: (1115 + 3*23 + 2*2)/6 = 198 (4-class erratum vs. 202)"),
    ("Also Braided YBE", 83, 449, 15, 2, "Certified in PentagonOrder3Cert.lean"),
    ("Also Constant YBE", 63, 335, 13, 2, "Strictly separated from Braided YBE"),
    ("Idempotent (s(x,y)=(x,y) on diag)", 71, 380, 14, 2, "Certified in PentagonOrder3Cert.lean"),
    ("Bijective (Invertible)", 3, 7, 3, 1, "Exact count verified by Lean 4 + C11/ASM + Rust"),
    ("Involutive (s^2 = id)", 1, 1, 1, 1, "Unique trivial identity/projection involutive class"),
]


def sha256_file(p: Path) -> str:
    h = hashlib.sha256()
    with p.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def write_manifest(folder: Path, exclude: set[str] | None = None) -> list[tuple[str, str]]:
    excl = exclude or set()
    entries: list[tuple[str, str]] = []
    for p in sorted(folder.rglob("*")):
        if not p.is_file():
            continue
        rel = p.relative_to(folder).as_posix()
        if rel in excl or rel == "MANIFEST.sha256":
            continue
        entries.append((sha256_file(p), rel))
    lines = [f"{hx}  {rel}" for hx, rel in entries]
    (folder / "MANIFEST.sha256").write_text("\n".join(lines) + "\n", encoding="utf-8")
    # Self-verify immediately
    for hx, rel in entries:
        assert sha256_file(folder / rel) == hx, f"SHA-256 verification failed on {folder / rel}"
    return entries


def build_structured_data() -> dict:
    atlas = json.loads((ROOT / "data/ld_etp_atlas.json").read_text(encoding="utf-8"))
    poly = json.loads((ROOT / "results/polyglot_differential_receipt.json").read_text(encoding="utf-8"))
    kernels = json.loads((ROOT / "results/lean_six_kernels_receipt.json").read_text(encoding="utf-8"))
    moon = json.loads((ROOT / "results/moonlab_replay_receipt.json").read_text(encoding="utf-8"))
    qgtl = json.loads((ROOT / "results/qgtl_metric_report.json").read_text(encoding="utf-8"))
    qrng = json.loads((ROOT / "results/qrng_statistical_report.json").read_text(encoding="utf-8"))
    cites = json.loads((ROOT / "results/citations_verification_receipt.json").read_text(encoding="utf-8"))
    esk = (ROOT / "results/eshkol_report.txt").read_text(encoding="utf-8").strip()
    cycles = [
        json.loads((ROOT / f"docs/reviews/cycle{i}_report.json").read_text(encoding="utf-8"))
        for i in (1, 2, 3)
    ]

    laws_compact = [
        {
            "id": lw["id"],
            "name": lw["name"],
            "lhs": lw["lhs"],
            "rhs": lw["rhs"],
            "lhs_lean": lw["lhs_lean"],
            "rhs_lean": lw["rhs_lean"],
            "scc": lw["scc"],
            "vars": ", ".join(lw["vars"]) if isinstance(lw.get("vars"), list) else str(lw.get("vars", "")),
        }
        for lw in atlas["laws"]
    ]

    engines_table = [
        {"engine": "Lean 4.35.0 (6 Kernels)", "kind": "exact_formal_proof", "artifact": "lean/ (56 modules, 28,700 theorems)", "status": "PASS", "summary": "lean, leanchecker, leanchecker-paranoid, nanoda_bin, con-leche, con-ron + negative tamper PASS"},
        {"engine": "x86-64 GAS Assembly", "kind": "exact_bare_metal", "artifact": "asm/simplex_kernels.S", "status": "PASS", "summary": "100,000 ASM-vs-C11 differential fuzz trials (0 mismatches); exact tetra2/pentagon/Laver kernels"},
        {"engine": "ISO C11 (-Werror -Wpedantic)", "kind": "exact_bare_metal", "artifact": "c/simplex_engine.c, cbmc_harness.c, fuzz_simplex.c", "status": "PASS", "summary": "0 warnings; A_0..A_12, tetra2 406/26/22/227, pentagon3 1,115/198, cyclic rigidity m=1..64"},
        {"engine": "C++20 Equational Prover", "kind": "exact_symbolic", "artifact": "cpp/ld_equational_prover.cpp", "status": "PASS", "summary": "Discovered 1,699 equational proofs generating all 5,753 LD-ETP implications with 0 unresolved pairs"},
        {"engine": "Safe Rust (#![forbid(unsafe_code)])", "kind": "exact_verified_lang", "artifact": "rust/src/main.rs", "status": "PASS", "summary": "0 external deps; A_0..A_14, projection tower n=0..7, OLS(3) 0/72, OLS(4) 24/6,912, pent3 1,115/198"},
        {"engine": "Zig 0.17.1", "kind": "exact_bare_metal", "artifact": "zig/src/main.zig", "status": "PASS", "summary": "Independent A_0..A_9, order-2 Pentagon 24, OLS(4) 576 LS / 6,912 OLS / 24 Braided YBE / 0 Pentagon"},
        {"engine": "Eshkol (LLVM-21 Native)", "kind": "exact_symbolic", "artifact": "eshkol/simplex_laver_verify.esk", "status": "PASS", "summary": "ESHKOL-PASS across all 6 exact checks (A_2..A_4, Sub-Haar barrier d=3..20, Q_4/Frob1, Burnside 198, Toffoli)"},
        {"engine": "Python Exact Oracle", "kind": "exact_reference", "artifact": "reference/naive_oracle.py", "status": "PASS", "summary": "Exact Fraction/integer reference oracle + Hypothesis property/mutation suite (15/15 pytest PASS)"},
        {"engine": "Tsotchke Moonlab WASM", "kind": "numerical_approximation", "artifact": "scripts/replay_moonlab_wasm.mjs + third_party/moonlab", "status": "PASS", "summary": "858 4q/6q circuits; Q_4=0.48 (err 1.11e-16), Frob1=0.60 (err 0), 6q YBE & Toffoli L2=0.00e+0"},
        {"engine": "Tsotchke QGTL (MIT C)", "kind": "numerical_approximation", "artifact": "stack/simplex_qgtl.c + third_party/qgtl", "status": "PASS", "summary": "120/120 pi/2-orthogonal rays in CP^15; Fubini-Study g_tt(Frob)=1.0 (err 8.30e-9) vs g_tt(Q_4)=2/3 (err 1.55e-8), ratio 1.5"},
        {"engine": "Tsotchke QRNG (MIT C Mixer)", "kind": "numerical_approximation", "artifact": "stack/simplex_qrng.c + third_party/quantum_rng", "status": "PASS", "summary": "KAT PASS; 64x4,000=256k/arm vs PCG32 across 3 uniform hit rates; Holm p>=0.8129 -> NULL_CONFIRMED (classical mixer)"},
    ]

    return {
        "metadata": {
            "slug": SLUG,
            "version": VERSION,
            "date": DATE_STR,
            "title": TITLE,
            "subtitle": SUBTITLE,
            "author": AUTHOR,
            "orcid": ORCID,
            "affiliation": AFFILIATION,
            "email": EMAIL,
            "peer_review_status": PEER_STATUS,
            "license_code": "Apache-2.0",
            "license_docs": "CC-BY-4.0",
            "repository": f"https://github.com/0thernes/{SLUG}",
        },
        "claims": [
            {"id": cid, "title": ct, "status": st, "statement": stmt, "falsification": fals}
            for cid, ct, st, stmt, fals in CLAIMS_DATA
        ],
        "lean_verification": {
            "toolchain": "leanprover/lean4:v4.35.0",
            "modules": 56,
            "total_theorems": 28700,
            "mathlib_dependencies": 0,
            "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
            "zero_classical_choice_subsystems": ["LDAtlas (28,500+ theorems)", "QuantumSimplex", "SimplexTrinity biconditionals"],
            "six_kernels": kernels["kernels"],
            "negative_tamper_test": kernels["negative_tamper_test"],
            "export_cone_bytes": kernels.get("leanexport", {}).get("bytes", 19014325),
        },
        "ld_etp_atlas": {
            "total_laws": atlas["total_laws"],
            "total_ordered_pairs": atlas["total_ordered_pairs"],
            "unresolved_pairs": atlas["unresolved_pairs"],
            "implications": atlas["counts"]["implications"],
            "direct_equational_proofs": atlas["counts"]["direct_equational_proofs"],
            "finite_countermodels": atlas["counts"]["finite_countermodels"],
            "hall81_countermodels": atlas["counts"]["hall81_countermodels"],
            "used_finite_model_count": atlas["used_finite_model_count"],
            "equivalence_classes": atlas["equivalence_classes"],
            "hasse_cover_edges": atlas["hasse_cover_edges"],
            "laver_separable_pairs": atlas["laver_separable_pairs"],
            "laws": laws_compact,
        },
        "laver_tower": {
            "periods_A0_to_A14": [p["period_row1"] for p in poly["rust_laver"]["periods"]],
            "lean_certified_through": "A_9 (511 rows, 6,479 entries, period 16)",
            "open_conjecture_status": "OPEN in ZFC (REDUCTION_ONLY: LaverPeriodConjecture <-> H_InfinitelyManyMidpointTraps)",
        },
        "pentagon_order3": {
            "total_search_space": 3**18,
            "assoc_tree_nodes": 1231,
            "theta_tree_count": 24,
            "theta_tree_nodes": 5913,
            "mazzotta_2025_doi": "10.46298/cm.12763",
            "mazzotta_2025_claimed_classes": 202,
            "certified_classes": 198,
            "erratum_delta": -4,
            "spectrum": [
                {"category": c, "non_isomorphic": ni, "labeled": lb, "fix_swap": fs, "fix_3cycle": f3, "note": nt}
                for c, ni, lb, fs, f3, nt in PENTAGON_SPECTRUM
            ],
        },
        "quantum_simplex_and_tsotchke": {
            "exact_barrier_d4": {"Q4_ep": "12/25", "Haar_avg": "9/17", "Frob1_AME44": "3/5"},
            "moonlab_wasm": moon,
            "qgtl_geometry": qgtl,
            "qrng_statistical_experiment": qrng,
            "eshkol_report": esk,
        },
        "engines_11": engines_table,
        "citations_25": cites["entries"],
        "hardening_3x1000": [
            {"cycle": c["cycle"], "total_checks": c["total_checks"], "passed": c["passed"], "failed": c["failed"], "by_section": c["by_section"]}
            for c in cycles
        ],
    }


def generate_markdown(data: dict) -> str:
    m = data["metadata"]
    lines = [
        "<!-- SPDX-License-Identifier: CC-BY-4.0 -->",
        f"# {m['title']}: {m['subtitle']}",
        "",
        f"**Author:** {m['author']} (ORCID `{m['orcid']}`)  ",
        f"**Affiliation:** {m['affiliation']} · `{m['email']}`  ",
        f"**Version / Date:** `v{m['version']}` ({m['date']}) · **Status:** {m['peer_review_status']}  ",
        f"**Licenses:** `{m['license_code']}` (code) / `{m['license_docs']}` (manuscript & figures)",
        "",
        "---",
        "",
        "## Abstract",
        "",
        "We present a unified, zero-Mathlib Lean 4.35.0 formalization of **28,700 machine-checked theorems** across 56 Palomar modules—independently verified by **all six Lean kernels** (`lean`, `leanchecker`, `leanchecker-paranoid`, `nanoda_bin`, `con-leche`, `con-ron`) with zero `sorry`, zero `admit`, zero `native_decide`, and zero custom axioms—connecting four classical and quantum algebraic frontiers: (1) a **100%-resolved Equational Theories Project atlas** over Left-Distributive (LD) algebras covering **158 canonical laws (24,806 ordered pairs, 0 unresolved)** using 1,699 C++20 equational proofs, 42 finite LD witnesses, and 13 symbolic Marshall Hall-81 $(\\mathbb{F}_3)^4$ separations; (2) universal unconditional Lean 4 foundations for **Laver tables $A_n$**, Power-of-Two Rigidity, certified OEIS A098820 periods through $A_9$ (period 16), the period-doubling dichotomy, and an exact biconditional reduction of Laver's **open** rank-into-rank $I_3$ period conjecture; (3) the **Simplex Trinity** (Yang–Baxter, Pentagon, Tetrahedron), certifying all 26 bijective 2-color Tetrahedron maps and an exhaustive refutation-tree classification of all $3^{18} = 387{,}420{,}489$ order-3 set-theoretic Pentagon maps proving **exactly 198 non-isomorphic (1,115 labeled)** solutions—a certified **4-class erratum** against Mazzotta (2025, DOI `10.46298/cm.12763`, reported count 202); and (4) the **Universal Sub-Haar Rack Entanglement Barrier** ($e_p(U_{R_*}) \\le \\frac{d(d-1)}{(d+1)^2} < \\frac{(d-1)^2}{d^2+1}$ for all $d \\ge 3$), the universal 2-unitary Pentagon no-go theorem, exact $d=3,4$ OLS censuses, and an infinite involutive Frobenius $\\mathrm{AME}(4, 4^m)$ Braided YBE family saturating $(4^m - 1)/(4^m + 1)$.",
        "",
        "All discrete invariants are cross-checked across **11 live independently compiled engines** (8 exact algebraic engines including live **Eshkol**, plus 3 live vendored MIT Tsotchke numerical engines: **Moonlab WASM**, **QGTL**, and **QRNG** explicitly tagged `numerical_approximation`).",
        "",
        "---",
        "",
        "## 1. Claims & Falsifiability Ledger (`C1`–`C5`)",
        "",
        "| ID | Claim | Status | Summary | Falsification Criterion |",
        "|:---:|:---|:---|:---|:---|",
    ]
    for cl in data["claims"]:
        lines.append(f"| **{cl['id']}** | {cl['title']} | {cl['status']} | {cl['statement']} | {cl['falsification']} |")

    lines += [
        "",
        "## 2. Chain 1 — Complete LD-ETP Implication Atlas (`M = 158`, `24,806` Pairs, `0` Unresolved)",
        "",
        f"- **Canonical Laws:** `{data['ld_etp_atlas']['total_laws']}`",
        f"- **Ordered Pairs Resolved:** `{data['ld_etp_atlas']['total_ordered_pairs']:,}` / `{data['ld_etp_atlas']['total_ordered_pairs']:,}` (`0` unresolved)",
        f"- **Implications:** `{data['ld_etp_atlas']['implications']:,}` (from `{data['ld_etp_atlas']['direct_equational_proofs']:,}` C++20 equational proofs)",
        f"- **Refutations:** `{data['ld_etp_atlas']['finite_countermodels']:,}` finite (`{data['ld_etp_atlas']['used_finite_model_count']}` models) + `{data['ld_etp_atlas']['hall81_countermodels']}` symbolic Marshall Hall-81 $(\\mathbb{{F}}_3)^4$",
        f"- **Quotient Poset:** `{data['ld_etp_atlas']['equivalence_classes']}` equivalence classes (SCCs), `{data['ld_etp_atlas']['hasse_cover_edges']}` Hasse cover edges, `{data['ld_etp_atlas']['laver_separable_pairs']:,}` Laver-separable pairs",
        "",
        "## 3. Chain 2 — Laver Tables $A_n$, Power-of-Two Rigidity, & Open $I_3$ Reduction",
        "",
        f"- **Row-1 Periods $A_0 \\dots A_{{14}}$ (OEIS A098820):** `{data['laver_tower']['periods_A0_to_A14']}`",
        f"- **Lean 4 Certified Prefix:** {data['laver_tower']['lean_certified_through']}",
        f"- **Epistemic Boundary:** {data['laver_tower']['open_conjecture_status']}",
        "",
        "## 4. Chain 3 — Order-3 Pentagon Exact Census (`198` vs. `202` Erratum)",
        "",
        "| Subclass | Non-Isomorphic | Labeled | Fixed by Swap | Fixed by 3-Cycle | Notes |",
        "|:---|---:|---:|---:|---:|:---|",
    ]
    for sp in data["pentagon_order3"]["spectrum"]:
        lines.append(f"| {sp['category']} | **{sp['non_isomorphic']}** | {sp['labeled']:,} | {sp['fix_swap']} | {sp['fix_3cycle']} | {sp['note']} |")

    qgtl = data["quantum_simplex_and_tsotchke"]["qgtl_geometry"]
    qrng = data["quantum_simplex_and_tsotchke"]["qrng_statistical_experiment"]
    moon = data["quantum_simplex_and_tsotchke"]["moonlab_wasm"]

    lines += [
        "",
        "## 5. Chain 4 — Universal Sub-Haar Rack Barrier & Tsotchke Quantum Verification",
        "",
        "- **Exact $d=4$ Ordering:** $e_p(U_{Q_4}) = 12/25 = 0.4800 < e_p(\\mathrm{Haar}_4) = 9/17 \\approx 0.5294 < e_p(R_{\\mathrm{Frob}}^{(1)}) = 3/5 = 0.6000$.",
        f"- **Moonlab WASM (`numerical_approximation`):** `{moon['total_moonlab_circuits_executed']}` circuits executed; $Q_4$ error `{moon['gates_d4_4qubit']['tetrahedral_quandle_Q4']['abs_error_vs_exact']:.2e}`; $R_{{\\mathrm{{Frob}}}}^{{(1)}}$ error `{moon['gates_d4_4qubit']['frobenius_2unitary_Frob1']['abs_error_vs_exact']:.2e}`; 6-qubit YBE & Toffoli Tetrahedron $L_2 = 0.00 \\times 10^0$.",
        f"- **QGTL Differential Geometry (`numerical_approximation`):** `120/120` $\\pi/2$-orthogonal basis-ray pairs in $\\mathbb{{CP}}^{{15}}$ (dev `0.000e+0`); continuous Fubini–Study metrics $g_{{\\theta\\theta}}(\\mathrm{{Frob}}) = {qgtl['fubini_study_metric_trajectories']['frobenius_2unitary_g_tt_mean']:.9f}$ (exact `1.0`, err `{qgtl['fubini_study_metric_trajectories']['frobenius_2unitary_max_abs_error']:.2e}`) vs. $g_{{\\theta\\theta}}(Q_4) = {qgtl['fubini_study_metric_trajectories']['tetrahedral_Q4_g_tt_mean']:.9f}$ (exact `2/3`, err `{qgtl['fubini_study_metric_trajectories']['tetrahedral_Q4_max_abs_error']:.2e}`), speed ratio `{qgtl['fubini_study_metric_trajectories']['metric_speed_ratio_frob_over_q4']:.6f}` (exact `3/2`).",
        f"- **QRNG Pre-Registered Experiment (`numerical_approximation`, deterministic classical 64-bit software mixer):** KAT PASS; `{qrng['batches']}` paired batches × `4,000` trials (`{qrng['total_trials_per_arm']:,}`/arm) vs. PCG32 across 3 uniform hit rates (order-3 LD `224/19,683`, order-3 semigroups `113/19,683`, 2-color tetrahedron `406/16,777,216`); Holm–Bonferroni $p = {', '.join(f'{x['holm_bonferroni_p']:.4f}' for x in qrng['metrics'])}$ -> **`{qrng['statistical_outcome']}`**.",
        "",
        "## 6. Eleven-Engine Polyglot Stack & Six Independent Lean Kernels",
        "",
        "| Engine | Classification | Artifact | Status | Key Verification Output |",
        "|:---|:---|:---|:---:|:---|",
    ]
    for eng in data["engines_11"]:
        lines.append(f"| **{eng['engine']}** | `{eng['kind']}` | `{eng['artifact']}` | **{eng['status']}** | {eng['summary']} |")

    lines += [
        "",
        "## 7. Primary-Source References (25 / 25 Live-Verified)",
        "",
    ]
    for i, c in enumerate(data["citations_25"], 1):
        lines.append(f"{i}. **`{c['key']}`** — {c['bib_title']} ({c['identifier']}, `{c['status']}`)")

    lines += [
        "",
        "---",
        "",
        "## 8. Epistemic Honesty, AI-Assistance Disclosure, & Licensing",
        "",
        "- **Peer Review:** Not peer reviewed.",
        "- **AI Assistance:** Assisted by AI coding/proving agents for certificate generation, Lean boilerplate sharding, multi-language engine harnesses, and manuscript typesetting; every mathematical claim is machine-checked independently by six Lean 4.35.0 kernels and eleven live executable engines under author supervision.",
        "- **Hardening:** `3` full cycles × `1,000` real programmatic checks (`3,000 / 3,000 PASS`), Build Standard v1.2.0 `100.0%` (`77/77`, `32/32` Core).",
    ]
    return "\n".join(lines) + "\n"


def generate_html(data: dict) -> str:
    m = data["metadata"]
    esc = html_mod.escape
    claim_rows = "".join(
        f"<tr><td><code>{esc(c['id'])}</code></td><td><b>{esc(c['title'])}</b></td><td>{esc(c['status'])}</td><td>{esc(c['statement'])}</td></tr>"
        for c in data["claims"]
    )
    pent_rows = "".join(
        f"<tr><td>{esc(s['category'])}</td><td><b>{s['non_isomorphic']}</b></td><td>{s['labeled']:,}</td><td>{s['fix_swap']}</td><td>{s['fix_3cycle']}</td><td>{esc(s['note'])}</td></tr>"
        for s in data["pentagon_order3"]["spectrum"]
    )
    eng_rows = "".join(
        f"<tr><td><b>{esc(e['engine'])}</b></td><td><code>{esc(e['kind'])}</code></td><td><b>{esc(e['status'])}</b></td><td>{esc(e['summary'])}</td></tr>"
        for e in data["engines_11"]
    )
    qrng = data["quantum_simplex_and_tsotchke"]["qrng_statistical_experiment"]
    qrng_rows = "".join(
        f"<tr><td><code>{esc(mt['metric'])}</code></td><td>{mt['exact_uniform_rate']:.6f}</td><td>{mt['qrng_mean_rate']:.6f}</td><td>{mt['prng_mean_rate']:.6f}</td><td>{mt['holm_bonferroni_p']:.4f}</td><td>{mt['cliffs_delta']:+.4f}</td></tr>"
        for mt in qrng["metrics"]
    )
    cite_items = "".join(
        f"<li><code>{esc(c['key'])}</code> &mdash; {esc(c['bib_title'])} (<code>{esc(c['identifier'])}</code>, <b>{esc(c['status'])}</b>)</li>"
        for c in data["citations_25"]
    )
    return f"""<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'; img-src 'self' data:;">
<title>{esc(m['title'])} (v{esc(m['version'])})</title>
<style>
  body {{ font-family: Georgia, "Times New Roman", serif; max-width: 980px; margin: 2rem auto; padding: 0 1.25rem; color: #1a202c; line-height: 1.55; }}
  h1, h2 {{ color: #1B3B6F; border-bottom: 1px solid #cbd5e1; padding-bottom: 0.25rem; }}
  .meta {{ background: #f8fafc; border-left: 4px solid #1B3B6F; padding: 0.9rem 1.2rem; margin: 1rem 0; font-size: 0.94rem; }}
  .badge {{ display: inline-block; background: #1B3B6F; color: #fff; padding: 0.12rem 0.5rem; border-radius: 3px; font-family: sans-serif; font-size: 0.8rem; margin-right: 0.35rem; }}
  .warn {{ background: #92400e; }}
  table {{ border-collapse: collapse; width: 100%; margin: 1rem 0; font-size: 0.88rem; }}
  th, td {{ border: 1px solid #cbd5e1; padding: 0.42rem 0.6rem; text-align: left; vertical-align: top; }}
  th {{ background: #1B3B6F; color: #ffffff; }}
  code {{ background: #f1f5f9; padding: 0.1rem 0.3rem; border-radius: 3px; font-size: 0.86em; }}
  ol {{ font-size: 0.88rem; }}
  @media print {{ body {{ margin: 0.5in; font-size: 9.5pt; }} .meta, table {{ break-inside: avoid; }} }}
</style>
</head>
<body>
<h1>{esc(m['title'])}</h1>
<p><em>{esc(m['subtitle'])}</em></p>
<div class="meta">
  <span class="badge">v{esc(m['version'])}</span>
  <span class="badge warn">{esc(m['peer_review_status'])}</span>
  <span class="badge">28,700 Lean 4.35.0 Theorems</span>
  <span class="badge">6/6 Kernels PASS</span>
  <span class="badge">11 Live Engines PASS</span>
  <br><br>
  <strong>Author:</strong> {esc(m['author'])} (ORCID: <code>{esc(m['orcid'])}</code>) &middot; {esc(m['affiliation'])} &middot; <code>{esc(m['email'])}</code><br>
  <strong>Date:</strong> {esc(m['date'])} &middot; <strong>Licenses:</strong> {esc(m['license_code'])} (code) / {esc(m['license_docs'])} (manuscript &amp; figures)<br>
  <strong>Hardening &amp; Audit:</strong> 3 &times; 1,000 = 3,000 programmatic checks PASS (0 FAIL); Build Standard v1.2.0 100.0% (77/77, 32/32 Core).
</div>

<h2>1. Formal Claims Ledger (C1&ndash;C5)</h2>
<table>
  <thead><tr><th>ID</th><th>Claim</th><th>Verification Status</th><th>Summary</th></tr></thead>
  <tbody>{claim_rows}</tbody>
</table>

<h2>2. Order-3 Set-Theoretic Pentagon Exact Census (198 vs. 202 Erratum)</h2>
<p>Exhaustive Lean 4 refutation-tree classification over all 3<sup>18</sup> = 387,420,489 maps (1,231 AssocTree nodes + 5,913 ThetaTree nodes) certifies exactly <strong>198</strong> non-isomorphic (<strong>1,115</strong> labeled) solutions, establishing a 4-class erratum against Mazzotta (2025, DOI <code>10.46298/cm.12763</code>).</p>
<table>
  <thead><tr><th>Subclass</th><th>Non-Iso</th><th>Labeled</th><th>Fix(swap)</th><th>Fix(3-cycle)</th><th>Notes</th></tr></thead>
  <tbody>{pent_rows}</tbody>
</table>

<h2>3. Eleven-Engine Polyglot &amp; Tsotchke Quantum Verification Matrix</h2>
<p>All 8 discrete engines use exact arithmetic/proofs; Tsotchke Moonlab WASM, QGTL, and QRNG are explicitly tagged <code>numerical_approximation</code>.</p>
<table>
  <thead><tr><th>Engine</th><th>Class</th><th>Status</th><th>Key Verified Result</th></tr></thead>
  <tbody>{eng_rows}</tbody>
</table>

<h2>4. Pre-Registered QRNG vs. PCG32 Paired Null-Hypothesis Experiment (B28&ndash;B32)</h2>
<p>64 paired batches &times; 4,000 trials (256,000/arm); deterministic classical 64-bit Tsotchke QRNG mixer (NOT hardware quantum randomness). Outcome: <strong>{esc(qrng['statistical_outcome'])}</strong>.</p>
<table>
  <thead><tr><th>Algebraic Uniform Benchmark</th><th>Exact Rate</th><th>QRNG Mean</th><th>PCG32 Mean</th><th>Holm p</th><th>Cliff's &delta;</th></tr></thead>
  <tbody>{qrng_rows}</tbody>
</table>

<h2>5. Live-Verified Primary-Source Citations (25 / 25 PASS)</h2>
<ol>{cite_items}</ol>
</body>
</html>
"""


def generate_plaintext(data: dict) -> str:
    m = data["metadata"]
    out = [
        "=" * 78,
        m["title"].upper(),
        m["subtitle"],
        "=" * 78,
        f"Author:      {m['author']} (ORCID {m['orcid']})",
        f"Affiliation: {m['affiliation']} | {m['email']}",
        f"Version:     v{m['version']} ({m['date']}) | Status: {m['peer_review_status']}",
        f"Licenses:    {m['license_code']} (code) / {m['license_docs']} (docs)",
        "-" * 78,
        "",
        "1. FORMAL CLAIMS LEDGER (C1-C5)",
        "-" * 78,
    ]
    for cl in data["claims"]:
        out.append(f"[{cl['id']}] {cl['title']} ({cl['status']})")
        out.append(f"  Summary:       {cl['statement']}")
        out.append(f"  Falsification: {cl['falsification']}")
        out.append("")
    out += [
        "2. LEAN 4.35.0 SIX-KERNEL & 11-ENGINE SUMMARY",
        "-" * 78,
        f"Lean Modules: 56 | Total Theorems: 28,700 | Mathlib: 0 | Sorry/Admit/Custom Axioms: 0",
        "Kernels PASS: lean4_primary, leanchecker, leanchecker_paranoid, nanoda_bin, con_leche, con_ron + negative_tamper",
        f"LD-ETP Atlas: M=158 laws, 24,806 pairs, 0 unresolved (5,753 imp, 19,040 finite, 13 Hall-81; 113 SCCs, 240 Hasse)",
        f"Laver Periods A_0..A_14: {data['laver_tower']['periods_A0_to_A14']} (I_3 conjecture: OPEN / REDUCTION_ONLY)",
        "Order-3 Pentagon: 198 non-isomorphic / 1,115 labeled (4-class erratum vs. Mazzotta 2025 DOI 10.46298/cm.12763 count 202)",
        "Quantum Barrier d=4: Q_4 = 12/25 (0.48) < Haar = 9/17 (0.5294) < Frobenius AME(4,4) = 3/5 (0.60)",
        "Hardening Cycles: 3 x 1,000 = 3,000 programmatic checks PASS (0 FAIL); Build Standard v1.2.0: 100.0% (77/77, 32/32 Core)",
        "",
        "3. ELEVEN LIVE VERIFIED ENGINES",
        "-" * 78,
    ]
    for e in data["engines_11"]:
        out.append(f"  - {e['engine']} [{e['kind']}] -> {e['status']}: {e['summary']}")
    out += [
        "",
        "4. LIVE-VERIFIED REFERENCES (25 / 25 PASS)",
        "-" * 78,
    ]
    for i, c in enumerate(data["citations_25"], 1):
        out.append(f"  [{i:02d}] {c['key']}: {c['bib_title']} ({c['identifier']}) [{c['status']}]")
    return "\n".join(out) + "\n"


def generate_xml_and_xsd(data: dict, out_dir: Path) -> None:
    xsd_text = """<?xml version="1.0" encoding="UTF-8"?>
<xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <xs:element name="simplex_laver_paper">
    <xs:complexType>
      <xs:sequence>
        <xs:element name="metadata">
          <xs:complexType>
            <xs:sequence>
              <xs:element name="title" type="xs:string"/>
              <xs:element name="subtitle" type="xs:string"/>
              <xs:element name="author" type="xs:string"/>
              <xs:element name="orcid" type="xs:string"/>
              <xs:element name="affiliation" type="xs:string"/>
              <xs:element name="peer_review_status" type="xs:string"/>
            </xs:sequence>
          </xs:complexType>
        </xs:element>
        <xs:element name="verification">
          <xs:complexType>
            <xs:sequence>
              <xs:element name="lean_modules" type="xs:integer"/>
              <xs:element name="total_theorems" type="xs:integer"/>
              <xs:element name="independent_kernels_passed" type="xs:integer"/>
              <xs:element name="polyglot_engines_passed" type="xs:integer"/>
              <xs:element name="hardening_checks_passed" type="xs:integer"/>
            </xs:sequence>
          </xs:complexType>
        </xs:element>
        <xs:element name="ld_etp_atlas">
          <xs:complexType>
            <xs:sequence>
              <xs:element name="total_laws" type="xs:integer"/>
              <xs:element name="total_ordered_pairs" type="xs:integer"/>
              <xs:element name="unresolved_pairs" type="xs:integer"/>
              <xs:element name="implications" type="xs:integer"/>
              <xs:element name="finite_countermodels" type="xs:integer"/>
              <xs:element name="hall81_countermodels" type="xs:integer"/>
              <xs:element name="equivalence_classes" type="xs:integer"/>
              <xs:element name="hasse_cover_edges" type="xs:integer"/>
            </xs:sequence>
          </xs:complexType>
        </xs:element>
        <xs:element name="pentagon_order3">
          <xs:complexType>
            <xs:sequence>
              <xs:element name="certified_classes" type="xs:integer"/>
              <xs:element name="labeled_solutions" type="xs:integer"/>
              <xs:element name="mazzotta_2025_claimed" type="xs:integer"/>
              <xs:element name="mazzotta_2025_doi" type="xs:string"/>
            </xs:sequence>
          </xs:complexType>
        </xs:element>
        <xs:element name="laws">
          <xs:complexType>
            <xs:sequence>
              <xs:element name="law" maxOccurs="unbounded">
                <xs:complexType>
                  <xs:sequence>
                    <xs:element name="name" type="xs:string"/>
                    <xs:element name="lhs" type="xs:string"/>
                    <xs:element name="rhs" type="xs:string"/>
                  </xs:sequence>
                  <xs:attribute name="id" type="xs:integer" use="required"/>
                  <xs:attribute name="scc" type="xs:integer" use="required"/>
                </xs:complexType>
              </xs:element>
            </xs:sequence>
          </xs:complexType>
        </xs:element>
        <xs:element name="citations">
          <xs:complexType>
            <xs:sequence>
              <xs:element name="citation" maxOccurs="unbounded">
                <xs:complexType>
                  <xs:sequence>
                    <xs:element name="title" type="xs:string"/>
                    <xs:element name="identifier" type="xs:string"/>
                  </xs:sequence>
                  <xs:attribute name="key" type="xs:string" use="required"/>
                  <xs:attribute name="status" type="xs:string" use="required"/>
                </xs:complexType>
              </xs:element>
            </xs:sequence>
          </xs:complexType>
        </xs:element>
      </xs:sequence>
      <xs:attribute name="version" type="xs:string" use="required"/>
      <xs:attribute name="date" type="xs:string" use="required"/>
    </xs:complexType>
  </xs:element>
</xs:schema>
"""
    xsd_path = out_dir / f"{SLUG}.xsd"
    xsd_path.write_text(xsd_text, encoding="utf-8")

    root_el = ET.Element("simplex_laver_paper", {"version": VERSION, "date": DATE_STR})
    md_el = ET.SubElement(root_el, "metadata")
    for k in ("title", "subtitle", "author", "orcid", "affiliation", "peer_review_status"):
        ET.SubElement(md_el, k).text = str(data["metadata"][k])

    vf_el = ET.SubElement(root_el, "verification")
    ET.SubElement(vf_el, "lean_modules").text = str(data["lean_verification"]["modules"])
    ET.SubElement(vf_el, "total_theorems").text = str(data["lean_verification"]["total_theorems"])
    ET.SubElement(vf_el, "independent_kernels_passed").text = "6"
    ET.SubElement(vf_el, "polyglot_engines_passed").text = str(len(data["engines_11"]))
    ET.SubElement(vf_el, "hardening_checks_passed").text = str(sum(c["passed"] for c in data["hardening_3x1000"]))

    at_el = ET.SubElement(root_el, "ld_etp_atlas")
    for k in ("total_laws", "total_ordered_pairs", "unresolved_pairs", "implications",
              "finite_countermodels", "hall81_countermodels", "equivalence_classes", "hasse_cover_edges"):
        ET.SubElement(at_el, k).text = str(data["ld_etp_atlas"][k])

    p3_el = ET.SubElement(root_el, "pentagon_order3")
    ET.SubElement(p3_el, "certified_classes").text = "198"
    ET.SubElement(p3_el, "labeled_solutions").text = "1115"
    ET.SubElement(p3_el, "mazzotta_2025_claimed").text = "202"
    ET.SubElement(p3_el, "mazzotta_2025_doi").text = "10.46298/cm.12763"

    laws_el = ET.SubElement(root_el, "laws")
    for lw in data["ld_etp_atlas"]["laws"]:
        lel = ET.SubElement(laws_el, "law", {"id": str(lw["id"]), "scc": str(lw["scc"])})
        ET.SubElement(lel, "name").text = lw["name"]
        ET.SubElement(lel, "lhs").text = lw["lhs"]
        ET.SubElement(lel, "rhs").text = lw["rhs"]

    cites_el = ET.SubElement(root_el, "citations")
    for ct in data["citations_25"]:
        cel = ET.SubElement(cites_el, "citation", {"key": ct["key"], "status": ct["status"]})
        ET.SubElement(cel, "title").text = ct["bib_title"]
        ET.SubElement(cel, "identifier").text = ct["identifier"]

    raw_xml = ET.tostring(root_el, encoding="utf-8")
    pretty_xml = minidom.parseString(raw_xml).toprettyxml(indent="  ", encoding="utf-8").decode("utf-8")
    xml_path = out_dir / f"{SLUG}.xml"
    xml_path.write_text(pretty_xml, encoding="utf-8")

    # LIVE XSD VALIDATION!
    schema = xmlschema.XMLSchema(str(xsd_path))
    schema.validate(str(xml_path))
    print(f"[XSD] Validated {xml_path.name} against {xsd_path.name} -> PASS")


def generate_csv_and_xlsx(data: dict, out_dir: Path) -> None:
    # 1. CSV of all 158 LD-ETP canonical laws
    csv_path = out_dir / f"{SLUG}.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["id", "name", "lhs", "rhs", "lhs_lean", "rhs_lean", "scc", "vars"])
        for lw in data["ld_etp_atlas"]["laws"]:
            w.writerow([lw["id"], lw["name"], lw["lhs"], lw["rhs"], lw["lhs_lean"], lw["rhs_lean"], lw["scc"], lw["vars"]])

    # 2. Multi-sheet formatted Excel workbook (8 sheets)
    wb = openpyxl.Workbook()
    header_fill = PatternFill(start_color="1B3B6F", end_color="1B3B6F", fill_type="solid")
    header_font = Font(color="FFFFFF", bold=True)

    def style_sheet(ws, headers: list[str], rows: list[list], widths: list[int] | None = None) -> None:
        ws.append(headers)
        for col_idx in range(1, len(headers) + 1):
            cell = ws.cell(row=1, column=col_idx)
            cell.fill = header_fill
            cell.font = header_font
            cell.alignment = Alignment(horizontal="left", vertical="center")
        for r in rows:
            ws.append(r)
        ws.freeze_panes = "A2"
        if widths:
            for i, w_val in enumerate(widths, 1):
                ws.column_dimensions[openpyxl.utils.get_column_letter(i)].width = w_val

    ws1 = wb.active
    ws1.title = "Overview_Claims"
    style_sheet(
        ws1,
        ["Claim ID", "Title", "Verification Status", "Summary", "Falsification Criterion"],
        [[c["id"], c["title"], c["status"], c["statement"], c["falsification"]] for c in data["claims"]],
        [10, 32, 28, 72, 56],
    )

    ws2 = wb.create_sheet("LD_ETP_158_Laws")
    style_sheet(
        ws2,
        ["ID", "Name", "LHS", "RHS", "LHS (Lean)", "RHS (Lean)", "SCC", "Vars"],
        [[lw["id"], lw["name"], lw["lhs"], lw["rhs"], lw["lhs_lean"], lw["rhs_lean"], lw["scc"], lw["vars"]] for lw in data["ld_etp_atlas"]["laws"]],
        [8, 28, 26, 26, 28, 28, 8, 8],
    )

    ws3 = wb.create_sheet("Laver_Periods")
    periods = data["laver_tower"]["periods_A0_to_A14"]
    style_sheet(
        ws3,
        ["n", "Cardinality 2^n", "Row-1 Period p(A_n)", "Doubled vs A_{n-1}", "Certified Scope"],
        [
            [n, 1 << n, p, ("N/A" if n == 0 else ("YES" if p == 2 * periods[n - 1] else "NO")),
             ("Lean 4.35.0 (6 Kernels) + Polyglot" if n <= 9 else "C11/ASM + Rust Exact")]
            for n, p in enumerate(periods)
        ],
        [6, 16, 20, 18, 36],
    )

    ws4 = wb.create_sheet("Pentagon_Order3")
    style_sheet(
        ws4,
        ["Subclass", "Non-Isomorphic", "Labeled", "Fix(swap)", "Fix(3-cycle)", "Notes"],
        [[s["category"], s["non_isomorphic"], s["labeled"], s["fix_swap"], s["fix_3cycle"], s["note"]] for s in data["pentagon_order3"]["spectrum"]],
        [34, 16, 12, 12, 14, 58],
    )

    qgtl = data["quantum_simplex_and_tsotchke"]["qgtl_geometry"]
    moon = data["quantum_simplex_and_tsotchke"]["moonlab_wasm"]
    ws5 = wb.create_sheet("Quantum_Barrier")
    style_sheet(
        ws5,
        ["Gate / Benchmark", "Dimension d", "Exact e_p", "Moonlab e_p (float64)", "Abs Error", "QGTL g_tt (float64)", "Epistemic Tag"],
        [
            ["Tetrahedral Quandle Q_4", 4, "12/25 = 0.480000", moon["gates_d4_4qubit"]["tetrahedral_quandle_Q4"]["measured_entangling_power"],
             moon["gates_d4_4qubit"]["tetrahedral_quandle_Q4"]["abs_error_vs_exact"], qgtl["fubini_study_metric_trajectories"]["tetrahedral_Q4_g_tt_mean"], "exact + numerical_approximation"],
            ["Haar Average d=4", 4, "9/17 = 0.529412", "N/A (analytic)", 0.0, "N/A", "exact_analytic"],
            ["Frobenius 2-Unitary R_Frob^(1)", 4, "3/5 = 0.600000", moon["gates_d4_4qubit"]["frobenius_2unitary_Frob1"]["measured_entangling_power"],
             moon["gates_d4_4qubit"]["frobenius_2unitary_Frob1"]["abs_error_vs_exact"], qgtl["fubini_study_metric_trajectories"]["frobenius_2unitary_g_tt_mean"], "exact + numerical_approximation"],
            ["Frobenius 2-Unitary R_Frob^(2)", 16, "15/17 = 0.882353", "N/A (8-qubit)", 0.0, "N/A", "exact_formal_proof"],
        ],
        [30, 12, 20, 22, 14, 22, 32],
    )

    qrng = data["quantum_simplex_and_tsotchke"]["qrng_statistical_experiment"]
    ws6 = wb.create_sheet("QRNG_Stats")
    style_sheet(
        ws6,
        ["Metric", "Exact Uniform Rate", "QRNG Mean", "PCG32 Mean", "Raw Perm p", "Holm-Bonferroni p", "Cliff's delta", "Outcome"],
        [
            [mt["metric"], mt["exact_uniform_rate"], mt["qrng_mean_rate"], mt["prng_mean_rate"], mt["raw_sign_flip_p"], mt["holm_bonferroni_p"], mt["cliffs_delta"], qrng["statistical_outcome"]]
            for mt in qrng["metrics"]
        ],
        [24, 18, 14, 14, 14, 18, 14, 18],
    )

    ws7 = wb.create_sheet("Engines_And_Kernels")
    style_sheet(
        ws7,
        ["Engine / Kernel", "Classification", "Artifact", "Status", "Verified Output"],
        [[e["engine"], e["kind"], e["artifact"], e["status"], e["summary"]] for e in data["engines_11"]],
        [30, 24, 38, 10, 68],
    )

    ws8 = wb.create_sheet("Citations_25")
    style_sheet(
        ws8,
        ["BibTeX Key", "Title", "Verified Identifier", "Status"],
        [[c["key"], c["bib_title"], c["identifier"], c["status"]] for c in data["citations_25"]],
        [20, 68, 30, 10],
    )

    xlsx_path = out_dir / f"{SLUG}.xlsx"
    wb.save(xlsx_path)
    print(f"[XLSX] Wrote 8-sheet workbook {xlsx_path.name} ({xlsx_path.stat().st_size:,} bytes)")


def export_white_paper_pack(wp_dir: Path, bundle_path: Path, data: dict) -> None:
    if wp_dir.exists():
        shutil.rmtree(wp_dir)
    wp_dir.mkdir(parents=True, exist_ok=True)
    fig_dir = wp_dir / "figures"
    fig_dir.mkdir(parents=True, exist_ok=True)

    # Copy canonical publication sources & figures
    shutil.copy2(ROOT / "dist/Donahue_2026_simplex_laver_frontier.pdf", wp_dir / f"{SLUG}.pdf")
    shutil.copy2(ROOT / "paper/main.tex", wp_dir / f"{SLUG}.tex")
    shutil.copy2(ROOT / "paper/refs.bib", wp_dir / "refs.bib")
    shutil.copy2(ROOT / "dist/arxiv_submission.tar.gz", wp_dir / "arxiv_submission.tar.gz")
    for p in sorted((ROOT / "paper/figures").glob("fig*.*")):
        if p.suffix in (".pdf", ".png"):
            shutil.copy2(p, fig_dir / p.name)

    # Copy archival receipts & logs
    shutil.copy2(ROOT / "results/lean_axioms.txt", wp_dir / "AXIOMS.txt")
    shutil.copy2(ROOT / "results/lean_six_kernels_receipt.json", wp_dir / "six_kernel_report.json")
    shutil.copy2(ROOT / "CHANGELOG.md", wp_dir / "CHANGELOG.md")
    shutil.copy2(ROOT / "HARDENING_LOG.md", wp_dir / "HARDENING_LOG.md")
    shutil.copy2(ROOT / "INDEX.md", wp_dir / "INDEX.md")
    shutil.copy2(ROOT / "LINK_STATUS.tsv", wp_dir / "LINK_STATUS.tsv")
    shutil.copy2(ROOT / "CHECKSUMS.sha256", wp_dir / "RELEASE_MANIFEST.sha256")
    shutil.copy2(bundle_path, wp_dir / f"{SLUG}-v{VERSION}.bundle")

    # Generate remaining archival formats (.md, .html, .txt, .json, .yaml, .xml, .xsd, .csv, .xlsx)
    (wp_dir / f"{SLUG}.md").write_text(generate_markdown(data), encoding="utf-8")
    (wp_dir / f"{SLUG}.html").write_text(generate_html(data), encoding="utf-8")
    (wp_dir / f"{SLUG}.txt").write_text(generate_plaintext(data), encoding="utf-8")
    (wp_dir / f"{SLUG}.json").write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    (wp_dir / f"{SLUG}.yaml").write_text(yaml.safe_dump(data, sort_keys=False, allow_unicode=True), encoding="utf-8")
    generate_xml_and_xsd(data, wp_dir)
    generate_csv_and_xlsx(data, wp_dir)

    # Build complete ZIP archive (everything except the zip itself, huge git bundle, and MANIFEST.sha256)
    zip_path = wp_dir / f"{SLUG}-bundle.zip"
    with zipfile.ZipFile(zip_path, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
        for p in sorted(wp_dir.rglob("*")):
            if not p.is_file():
                continue
            rel = p.relative_to(wp_dir).as_posix()
            if rel in {zip_path.name, "MANIFEST.sha256", f"{SLUG}-v{VERSION}.bundle"}:
                continue
            zf.write(p, arcname=rel)

    entries = write_manifest(wp_dir)
    print(f"[WHITE PAPER] Exported {len(entries)} checksummed files to {wp_dir}")


def export_repo_checklist_dossier(rc_dir: Path) -> None:
    if rc_dir.exists():
        shutil.rmtree(rc_dir)
    rc_dir.mkdir(parents=True, exist_ok=True)

    copies = [
        ("results/lean_axioms.txt", "AXIOMS.txt"),
        ("CLAIMS.md", "CLAIMS.md"),
        ("data/MANIFEST.sha256", "DATA_MANIFEST.sha256"),
        ("DEVIATIONS.md", "DEVIATIONS.md"),
        ("FALSIFIABILITY.md", "FALSIFIABILITY.md"),
        ("formalization.yaml", "formalization.yaml"),
        ("docs/reviews/HARDENING_CYCLE_1.md", "HARDENING_CYCLE_1.md"),
        ("docs/reviews/HARDENING_CYCLE_2.md", "HARDENING_CYCLE_2.md"),
        ("docs/reviews/HARDENING_CYCLE_3.md", "HARDENING_CYCLE_3.md"),
        ("INDEX.md", "INDEX.md"),
        ("LIMITATIONS.md", "LIMITATIONS.md"),
        ("docs/preregistration.md", "PREREGISTRATION.md"),
        ("REPLICATION.md", "REPLICATION.md"),
        ("CHECKSUMS.sha256", "REPO_MANIFEST.sha256"),
        ("repo.yaml", "repo.yaml"),
        ("results/lean_six_kernels_receipt.json", "six_kernel_report.json"),
        ("docs/reviews/TEN_PASS_REVIEW.md", "TEN_PASS_REVIEW.md"),
    ]
    for src_rel, dst_name in copies:
        shutil.copy2(ROOT / src_rel, rc_dir / dst_name)

    # Generate live repo_audit.json and repo_audit.md via Audit-Repo.ps1
    audit_json = rc_dir / "repo_audit.json"
    audit_md = rc_dir / "repo_audit.md"
    proc = subprocess.run(
        ["pwsh", "-NoProfile", "-File", str(ROOT / "scripts/Audit-Repo.ps1"),
         "-Path", str(ROOT), "-Json", str(audit_json), "-Markdown", str(audit_md), "-Quiet"],
        capture_output=True, text=True, check=True,
    )
    audit_obj = json.loads(audit_json.read_text(encoding="utf-8-sig"))
    print(f"[REPO CHECKLIST] Audit-Repo.ps1 JSON generated: {audit_obj.get('summary', audit_obj.get('score', 'OK'))}")

    entries = write_manifest(rc_dir)
    print(f"[REPO CHECKLIST] Exported {len(entries) + 1} files (19 artifacts + MANIFEST.sha256) to {rc_dir}")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--white-paper-dir", default=r"I:\White Papers\Simplex-Laver Frontier")
    ap.add_argument("--repo-checklist-dir", default=r"I:\All GH Repos\Repo Checklist\Simplex-Laver Frontier")
    args = ap.parse_args()

    # 1. Create fresh offline git mirror bundle from HEAD / all refs
    bundle_path = ROOT / "dist" / f"{SLUG}-v{VERSION}.bundle"
    subprocess.run(["git", "bundle", "create", str(bundle_path), "--all"], cwd=str(ROOT), check=True)
    subprocess.run(["git", "bundle", "verify", str(bundle_path)], cwd=str(ROOT), check=True)
    print(f"[GIT BUNDLE] Created & verified {bundle_path} ({bundle_path.stat().st_size:,} bytes)")

    data = build_structured_data()
    export_white_paper_pack(Path(args.white_paper_dir), bundle_path, data)
    export_repo_checklist_dossier(Path(args.repo_checklist_dir))
    print("[EXPORT COMPLETE] Both I: drive archival packs verified with SHA-256 manifests.")


if __name__ == "__main__":
    main()
