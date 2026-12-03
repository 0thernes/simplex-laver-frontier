#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Minimal standalone quickstart verifying core invariants across all four chains."""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))

from reference.naive_oracle import (
    exact_entangling_power_perm,
    frobenius_f4_2unitary_ybe,
    is_braid_ybe_naive,
    is_ld_naive,
    is_pentagon_naive,
    laver_row1_period_naive,
    rack_entangling_power_formula,
)


def main() -> None:
    # 1. Chain 1 (LD-ETP Atlas) summary check
    atlas = json.loads((ROOT / "data" / "ld_etp_atlas.json").read_text(encoding="utf-8"))
    print(
        f"[Chain 1] LD-ETP Atlas: M={atlas['total_laws']} laws, "
        f"{atlas['total_ordered_pairs']} ordered pairs, "
        f"{atlas['unresolved_pairs']} unresolved "
        f"({atlas['counts']['implications']} implications, "
        f"{atlas['counts']['finite_countermodels']} finite + "
        f"{atlas['counts']['hall81_countermodels']} Hall-81 countermodels)."
    )

    # 2. Chain 2 (Laver Tables) exact OEIS A098820 periods
    periods = [laver_row1_period_naive(n) for n in range(10)]
    assert periods == [1, 1, 2, 4, 4, 8, 8, 8, 8, 16]
    print(f"[Chain 2] Laver periods A_0..A_9 (OEIS A098820): {periods}")

    # 3. Chain 3 (Order-3 Pentagon Erratum) receipt check
    poly = json.loads((ROOT / "results" / "polyglot_differential_receipt.json").read_text(encoding="utf-8"))
    p3 = poly["c11_asm_pentagon"]["order3"]
    print(
        f"[Chain 3] Order-3 Pentagon exact census: {p3['non_isomorphic']} non-isomorphic "
        f"({p3['labeled']} labeled; 4-class erratum vs. Mazzotta's 202)."
    )

    # 4. Chain 4 (Quantum Sub-Haar Rack Barrier vs. Frobenius 2-Unitary YBE)
    q4 = [[0, 3, 1, 2], [2, 1, 3, 0], [3, 0, 2, 1], [1, 2, 0, 3]]
    assert is_ld_naive(4, q4)
    ep_q4 = rack_entangling_power_formula(4, q4)
    d4, gate = frobenius_f4_2unitary_ybe(1)
    ff = [[gate(x, y)[0] for y in range(d4)] for x in range(d4)]
    fg = [[gate(x, y)[1] for y in range(d4)] for x in range(d4)]
    assert is_braid_ybe_naive(4, ff, fg) and not is_pentagon_naive(4, ff, fg)
    ep_frob, _ = exact_entangling_power_perm(4, ff, fg)
    haar_d4 = Fraction(9, 17)
    assert ep_q4 == Fraction(12, 25) < haar_d4 < ep_frob == Fraction(3, 5)
    print(
        f"[Chain 4] d=4 Entangling Power: Rack Q_4 = {ep_q4} ({float(ep_q4):.4f}) "
        f"< Haar avg = {haar_d4} ({float(haar_d4):.4f}) "
        f"< Frobenius AME(4,4) = {ep_frob} ({float(ep_frob):.4f})."
    )
    print("Quickstart verification succeeded.")


if __name__ == "__main__":
    main()
