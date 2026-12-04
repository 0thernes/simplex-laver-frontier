# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Comprehensive verification, differential parity, property-based, mutation, and hygiene test suite."""
from __future__ import annotations

import json
import re
import sys
from fractions import Fraction
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))

from reference.naive_oracle import (
    compute_laver_naive,
    exact_entangling_power_perm,
    frobenius_f4_2unitary_ybe,
    is_braid_ybe_naive,
    is_const_ybe_naive,
    is_ld_naive,
    is_pentagon_naive,
    is_tetra2_naive,
    laver_row1_period_naive,
    rack_entangling_power_formula,
)

try:
    from hypothesis import given, settings, strategies as st

    HAS_HYPOTHESIS = True
except ImportError:
    HAS_HYPOTHESIS = False


# ---------------------------------------------------------------------------
# 1. Strict bool rejection & boundary validation (Build Standard B12)
# ---------------------------------------------------------------------------
def test_strict_bool_rejection():
    with pytest.raises(TypeError):
        is_ld_naive(True, [[0]])
    with pytest.raises(TypeError):
        is_ld_naive(1, [[False]])
    with pytest.raises(TypeError):
        compute_laver_naive(True)
    with pytest.raises(TypeError):
        is_tetra2_naive([0, 1, 2, 3, 4, 5, 6, True])
    with pytest.raises(TypeError):
        frobenius_f4_2unitary_ybe(True)
    with pytest.raises(ValueError):
        compute_laver_naive(-1)
    with pytest.raises(ValueError):
        frobenius_f4_2unitary_ybe(0)


# ---------------------------------------------------------------------------
# 2. Exact mathematical invariants & mutation / negative controls
# ---------------------------------------------------------------------------
def test_laver_periods_and_mutation():
    expected = [1, 1, 2, 4, 4, 8, 8, 8, 8, 16]
    assert [laver_row1_period_naive(n) for n in range(10)] == expected
    t2 = compute_laver_naive(2)
    assert is_ld_naive(4, t2)
    # Mutation control (mutant): flipping one entry of A_2 MUST break Left Self-Distributivity
    t2_mutant = [row[:] for row in t2]
    t2_mutant[0][1] = (t2_mutant[0][1] + 1) % 4
    assert not is_ld_naive(4, t2_mutant)


def test_tetrahedral_q4_and_frobenius_2unitary_ybe():
    q4 = [[0, 3, 1, 2], [2, 1, 3, 0], [3, 0, 2, 1], [1, 2, 0, 3]]
    assert is_ld_naive(4, q4)
    q4_g = [[a for _ in range(4)] for a in range(4)]
    assert is_braid_ybe_naive(4, q4, q4_g)
    assert is_const_ybe_naive(4, q4_g, q4)
    ep_q4, _ = exact_entangling_power_perm(4, q4, q4_g)
    assert ep_q4 == rack_entangling_power_formula(4, q4) == Fraction(12, 25)
    assert ep_q4 < Fraction(9, 17) < Fraction(3, 5)

    # Frobenius 2-unitary AME(4, 4) & AME(4, 16) gates
    for m in (1, 2):
        d, gate = frobenius_f4_2unitary_ybe(m)
        assert d == 4**m
        # Check involutivity & 2-unitarity & Braided YBE on m=1 (and spot-check m=2)
        if m == 1:
            ff = [[gate(x, y)[0] for y in range(d)] for x in range(d)]
            fg = [[gate(x, y)[1] for y in range(d)] for x in range(d)]
            assert is_braid_ybe_naive(d, ff, fg)
            assert not is_pentagon_naive(d, ff, fg)
            ep_frob, _ = exact_entangling_power_perm(d, ff, fg)
            assert ep_frob == Fraction(3, 5)
            # Mutation test: flipping one output breaks Braided YBE
            ff_mut = [r[:] for r in ff]
            ff_mut[0][0] = (ff_mut[0][0] + 1) % 4
            assert not is_braid_ybe_naive(d, ff_mut, fg)
        else:
            for x in range(d):
                for y in range(d):
                    u, v = gate(x, y)
                    assert gate(u, v) == (x, y)


def test_toffoli_tetrahedron_and_mutation():
    # 3-bit Toffoli T(a,b,c) = (a, b ^ (a & c), c)
    toff = [((a << 2) | ((b ^ (a & c)) << 1) | c) for a in (0, 1) for b in (0, 1) for c in (0, 1)]
    assert is_tetra2_naive(toff)
    # Mutation test: corrupt one entry
    toff_mut = toff[:]
    toff_mut[7] ^= 1
    assert not is_tetra2_naive(toff_mut)


# ---------------------------------------------------------------------------
# 3. Metamorphic & property-based tests (Hypothesis)
# ---------------------------------------------------------------------------
if HAS_HYPOTHESIS:

    @settings(max_examples=40)
    @given(st.permutations([0, 1, 2, 3]))
    def test_metamorphic_conjugation_invariance(perm):
        """Relabeling a finite LD algebra / Braided YBE gate preserves IsLD, Braided YBE, and e_p."""
        inv = [0] * 4
        for i, v in enumerate(perm):
            inv[v] = i
        q4 = [[0, 3, 1, 2], [2, 1, 3, 0], [3, 0, 2, 1], [1, 2, 0, 3]]
        conj = [[perm[q4[inv[x]][inv[y]]] for y in range(4)] for x in range(4)]
        assert is_ld_naive(4, conj)
        assert rack_entangling_power_formula(4, conj) == Fraction(12, 25)
        conj_g = [[x for _ in range(4)] for x in range(4)]
        assert is_braid_ybe_naive(4, conj, conj_g)


# ---------------------------------------------------------------------------
# 4. Frozen atlas, polyglot receipts, Moonlab replay, & 6-kernel Lean receipts
# ---------------------------------------------------------------------------
def test_ld_etp_atlas_integrity():
    atlas_path = ROOT / "data" / "ld_etp_atlas.json"
    assert atlas_path.exists()
    d = json.loads(atlas_path.read_text(encoding="utf-8"))
    M = d["total_laws"]
    assert M >= 145
    assert d["total_ordered_pairs"] == M * (M - 1)
    assert d["unresolved_pairs"] == 0
    cnts = d["counts"]
    assert cnts["implications"] + cnts["finite_countermodels"] + cnts["hall81_countermodels"] == M * (M - 1)
    assert len(d["matrix"]) == M
    assert all(len(row) == M for row in d["matrix"])


def test_receipts_present_and_passing():
    moonlab = ROOT / "results" / "moonlab_replay_receipt.json"
    assert moonlab.exists()
    mr = json.loads(moonlab.read_text(encoding="utf-8"))
    assert mr["epistemic_label"] == "numerical_approximation"
    assert mr["gates_d4_4qubit"]["tetrahedral_quandle_Q4"]["abs_error_vs_exact"] < 1e-12
    assert mr["gates_d4_4qubit"]["frobenius_2unitary_Frob1"]["abs_error_vs_exact"] < 1e-12
    assert mr["toffoli_3simplex_tetrahedron_6qubit"]["l2_error_lhs_vs_rhs"] < 1e-12

    poly = ROOT / "results" / "polyglot_differential_receipt.json"
    assert poly.exists(), "Missing polyglot_differential_receipt.json"
    pr = json.loads(poly.read_text(encoding="utf-8"))
    assert pr["status"] == "PASS"
    assert pr["c11_asm_pentagon"]["order3"]["non_isomorphic"] == 198
    assert pr["c11_asm_pentagon"]["order3"]["labeled"] == 1115

    kernels = ROOT / "results" / "lean_six_kernels_receipt.json"
    assert kernels.exists(), "Missing lean_six_kernels_receipt.json"
    kr = json.loads(kernels.read_text(encoding="utf-8"))
    for kname in ("lean4_primary", "leanchecker", "leanchecker_paranoid", "nanoda_bin", "con_leche", "con_ron"):
        assert kr["kernels"][kname]["status"] == "PASS", kname
    assert kr["negative_tamper_test"]["status"] == "PASS"

    cites = ROOT / "results" / "citations_verification_receipt.json"
    assert cites.exists(), "Missing citations_verification_receipt.json"
    cr = json.loads(cites.read_text(encoding="utf-8"))
    assert cr["status"] == "PASS" and cr["failed"] == 0 and cr["passed"] >= 25

    eshkol = ROOT / "results" / "eshkol_report.txt"
    assert eshkol.exists() and "ESHKOL-PASS" in eshkol.read_text(encoding="utf-8")

    qgtl = ROOT / "results" / "qgtl_metric_report.json"
    assert qgtl.exists()
    qr = json.loads(qgtl.read_text(encoding="utf-8"))
    assert qr["status"] == "PASS" and qr["epistemic_label"] == "numerical_approximation"
    assert qr["basis_ray_orthogonality"]["q4_orthogonal_pairs"] == 120
    assert qr["basis_ray_orthogonality"]["frob_orthogonal_pairs"] == 120
    assert qr["fubini_study_metric_trajectories"]["frobenius_2unitary_max_abs_error"] < 1e-6
    assert qr["fubini_study_metric_trajectories"]["tetrahedral_Q4_max_abs_error"] < 1e-6

    qrng = ROOT / "results" / "qrng_statistical_report.json"
    assert qrng.exists()
    sr = json.loads(qrng.read_text(encoding="utf-8"))
    assert sr["kat_passed"] is True and sr["statistical_outcome"] == "NULL_CONFIRMED"
    assert len(sr["metrics"]) == 3 and all(m["holm_bonferroni_p"] >= 0.05 for m in sr["metrics"])


def test_checksums_and_frozen_artifacts():
    import hashlib

    chk = ROOT / "CHECKSUMS.sha256"
    assert chk.exists(), "Missing CHECKSUMS.sha256"
    lines = [ln.strip() for ln in chk.read_text(encoding="utf-8").splitlines() if ln.strip()]
    assert len(lines) >= 12
    for ln in lines:
        expected_hex, rel_path = ln.split("  ", 1)
        target = ROOT / rel_path
        assert target.exists(), f"Checksummed artifact missing: {rel_path}"
        actual_hex = hashlib.sha256(target.read_bytes()).hexdigest()
        assert actual_hex == expected_hex, f"SHA-256 mismatch for {rel_path}"


def test_repo_yaml_matches_build_standard_schema():
    import jsonschema
    import yaml

    schema = json.loads((ROOT / "repo-standard.schema.json").read_text(encoding="utf-8"))
    manifest = yaml.safe_load((ROOT / "repo.yaml").read_text(encoding="utf-8"))
    jsonschema.validate(instance=manifest, schema=schema)
    assert manifest["standard"] == "1.2.0"
    assert manifest["name"] == "simplex-laver-frontier"
    assert len(manifest["items"]) == 90


# ---------------------------------------------------------------------------
# 5. Lean integrity & legal-hygiene guards
# ---------------------------------------------------------------------------
def _strip_lean_comments(src: str) -> str:
    """Remove Lean block comments `/- ... -/` (non-nested) and line comments `-- ...`."""
    no_block = re.sub(r"/-.*?-/", "", src, flags=re.S)
    return re.sub(r"--[^\n]*", "", no_block)


def test_lean_no_sorry_in_default_targets():
    lean_root = ROOT / "lean"
    forbidden = re.compile(r"\b(?:sorry|admit|native_decide)\b|^\s*axiom\b", flags=re.M)
    checked = 0
    for p in lean_root.rglob("*.lean"):
        if p.name == "PalomarChallenge.lean":
            continue
        code = _strip_lean_comments(p.read_text(encoding="utf-8"))
        assert not forbidden.search(code), f"Forbidden Lean token in {p}"
        checked += 1
    assert checked >= 50


def test_eshkol_live_report():
    eshkol = ROOT / "results" / "eshkol_report.txt"
    assert eshkol.exists()
    txt = eshkol.read_text(encoding="utf-8")
    assert "ESHKOL-PASS" in txt
    assert txt.count(" 1\n") >= 6


def test_qgtl_fubini_study_metrics():
    qgtl = ROOT / "results" / "qgtl_metric_report.json"
    assert qgtl.exists()
    qr = json.loads(qgtl.read_text(encoding="utf-8"))
    assert qr["status"] == "PASS" and qr["epistemic_label"] == "numerical_approximation"
    assert qr["basis_ray_orthogonality"]["q4_orthogonal_pairs"] == 120
    assert qr["basis_ray_orthogonality"]["frob_orthogonal_pairs"] == 120
    assert qr["fubini_study_metric_trajectories"]["frobenius_2unitary_max_abs_error"] < 1e-6
    assert qr["fubini_study_metric_trajectories"]["tetrahedral_Q4_max_abs_error"] < 1e-6
    assert abs(qr["fubini_study_metric_trajectories"]["metric_speed_ratio_frob_over_q4"] - 1.5) < 1e-6


def test_qrng_preregistered_statistical_experiment():
    qrng = ROOT / "results" / "qrng_statistical_report.json"
    assert qrng.exists()
    sr = json.loads(qrng.read_text(encoding="utf-8"))
    assert sr["kat_passed"] is True
    assert sr["statistical_outcome"] == "NULL_CONFIRMED"
    assert sr["total_trials_per_arm"] == 256000
    assert len(sr["metrics"]) == 3
    assert all(m["holm_bonferroni_p"] >= 0.05 for m in sr["metrics"])


def test_three_cycle_hardening_reports():
    for cyc in (1, 2, 3):
        rep = ROOT / "docs" / "reviews" / f"cycle{cyc}_report.json"
        assert rep.exists(), f"Missing {rep}"
        d = json.loads(rep.read_text(encoding="utf-8"))
        assert d["total_checks"] == 1000
        assert d["passed"] == 1000
        assert d["failed"] == 0


def test_legal_hygiene_no_llc():
    """Playbook v1.3 Finding 1: public files must never assert '0thernes LLC'."""
    check_exts = {".md", ".tex", ".bib", ".yaml", ".yml", ".json", ".cff", ".lean", ".py", ".c", ".cpp", ".rs", ".zig", ".S", ".mjs", ".html"}
    skip_dirs = {".git", ".lake", ".venv", "target", "build", "third_party", "__pycache__"}
    offenders = []
    for p in ROOT.rglob("*"):
        if not p.is_file() or p.suffix not in check_exts:
            continue
        if any(part in skip_dirs for part in p.parts):
            continue
        if p.name == "test_all.py":
            continue
        txt = p.read_text(encoding="utf-8", errors="ignore")
        if "0thernes LLC" in txt:
            offenders.append(str(p.relative_to(ROOT)))
    assert not offenders, f"Found forbidden '0thernes LLC' in: {offenders}"
