#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Pre-registered paired statistical analysis (Build Standard B28-B31) of the
Tsotchke QRNG 64-bit mixer vs. classical LCG/PCG PRNG across 64 paired batches
of 4,000 random order-3 magmas and 2-color tetrahedron codes (256,000 trials/arm).

Computes:
  - Exact Monte Carlo paired sign-flip permutation p-values (10,000 permutations),
  - Holm-Bonferroni multiple-comparison adjusted p-values,
  - Bootstrap 95% confidence intervals (5,000 resamples) on paired rate differences,
  - Cliff's delta non-parametric effect sizes.

HONEST LABELLING: Both streams are deterministic classical 64-bit PRNGs; the
pre-registered null hypothesis H0 predicts zero statistically significant
difference (NULL_CONFIRMED).
"""
from __future__ import annotations

import json
import subprocess
from pathlib import Path
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
QRNG_BIN = ROOT / "stack" / "bin" / "simplex_qrng.exe"
OUT = ROOT / "results" / "qrng_statistical_report.json"


def cliffs_delta(x: np.ndarray, y: np.ndarray) -> float:
    gt = 0
    lt = 0
    for a in x:
        gt += int(np.sum(a > y))
        lt += int(np.sum(a < y))
    return float(gt - lt) / float(len(x) * len(y))


def paired_sign_flip_p(diff: np.ndarray, rng: np.random.Generator, n_perm: int = 10000) -> float:
    obs = abs(float(np.mean(diff)))
    signs = rng.choice([-1.0, 1.0], size=(n_perm, len(diff)))
    perm_means = np.abs(np.mean(signs * diff[None, :], axis=1))
    return float((np.sum(perm_means >= obs - 1e-15) + 1) / (n_perm + 1))


def bootstrap_ci(diff: np.ndarray, rng: np.random.Generator, n_boot: int = 5000) -> list[float]:
    idx = rng.integers(0, len(diff), size=(n_boot, len(diff)))
    means = np.mean(diff[idx], axis=1)
    lo, hi = np.percentile(means, [2.5, 97.5])
    return [float(lo), float(hi)]


def holm_bonferroni(pvals: list[float]) -> list[float]:
    m = len(pvals)
    order = sorted(range(m), key=lambda i: pvals[i])
    adj = [0.0] * m
    running_max = 0.0
    for rank, idx in enumerate(order):
        val = min(1.0, (m - rank) * pvals[idx])
        running_max = max(running_max, val)
        adj[idx] = running_max
    return adj


def main() -> None:
    proc = subprocess.run([str(QRNG_BIN)], cwd=str(ROOT), capture_output=True, text=True, check=True)
    raw = json.loads(proc.stdout)
    arr = np.array(raw["paired_batch_counts"], dtype=float)
    trials = float(raw["trials_per_batch"])
    rng = np.random.default_rng(20261204)

    # Exact theoretical uniform rates on 3^9 = 19,683 (224 labeled LD, 113 labeled semigroups) and 8^8 = 16,777,216 (406 labeled tetra2)
    metrics_spec = [
        ("order3_ld_hit_rate", 0, 1, 224.0 / 19683.0),
        ("order3_semigroup_hit_rate", 2, 3, 113.0 / 19683.0),
        ("tetra2_solution_hit_rate", 4, 5, 406.0 / 16777216.0),
    ]

    raw_pvals = []
    entries = []
    for name, iq, ip, exact_rate in metrics_spec:
        xq = arr[:, iq] / trials
        xp = arr[:, ip] / trials
        diff = xq - xp
        p_raw = paired_sign_flip_p(diff, rng)
        ci = bootstrap_ci(diff, rng)
        delta = cliffs_delta(xq, xp)
        raw_pvals.append(p_raw)
        entries.append({
            "metric": name,
            "exact_uniform_rate": exact_rate,
            "qrng_mean_rate": float(np.mean(xq)),
            "prng_mean_rate": float(np.mean(xp)),
            "mean_diff_qrng_minus_prng": float(np.mean(diff)),
            "bootstrap_95_ci": ci,
            "cliffs_delta": delta,
            "raw_sign_flip_p": p_raw,
        })

    adj_pvals = holm_bonferroni(raw_pvals)
    any_sig = False
    for e, ap in zip(entries, adj_pvals):
        e["holm_bonferroni_p"] = ap
        e["significant_alpha_0_05"] = bool(ap < 0.05)
        if ap < 0.05:
            any_sig = True

    report = {
        "engine": raw["engine"],
        "epistemic_label": "numerical_approximation",
        "honest_label": raw["honest_label"],
        "seed": raw["seed"],
        "kat_passed": raw["kat_passed"],
        "first5": raw["first5"],
        "batches": raw["batches"],
        "trials_per_batch": raw["trials_per_batch"],
        "total_trials_per_arm": raw["batches"] * raw["trials_per_batch"],
        "statistical_outcome": "NULL_CONFIRMED" if not any_sig else "DIFFERENCE_DETECTED",
        "metrics": entries,
    }
    OUT.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"QRNG PAIRED STATISTICAL EXPERIMENT COMPLETE -> {OUT} (outcome={report['statistical_outcome']})")
    for e in entries:
        print(
            f"  {e['metric']:26s} exact={e['exact_uniform_rate']:.6f} "
            f"qrng={e['qrng_mean_rate']:.6f} prng={e['prng_mean_rate']:.6f} "
            f"p_holm={e['holm_bonferroni_p']:.4f} delta={e['cliffs_delta']:+.4f}"
        )


if __name__ == "__main__":
    main()
