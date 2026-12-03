#!/usr/bin/env python3
"""Generate compact RowTrie certificate for Laver table A_9 (certifies A_0..A_9)."""
from __future__ import annotations
from pathlib import Path


def compute_laver_rows(n: int) -> dict[int, list[int]]:
    M = 1 << n
    rows: dict[int, list[int]] = {}
    for a in range(M - 1, 0, -1):
        r = [a + 1]
        cur = a + 1
        while cur < M:
            rc = rows[cur]
            cur = rc[a % len(rc)]
            r.append(cur)
        rows[a] = r
    return rows


def emit_trie(rows: dict[int, list[int]], depth: int, lo: int) -> str:
    if depth == 0:
        if lo in rows:
            vals = ",".join(str(x) for x in rows[lo])
            return f"L [{vals}]"
        return "E"
    half = 1 << (depth - 1)
    left = emit_trie(rows, depth - 1, lo)
    right = emit_trie(rows, depth - 1, lo + half)
    return f"N ({left}) ({right})"


def main() -> None:
    root = Path(__file__).resolve().parents[1]
    out_path = root / "lean" / "SimplexLaver" / "LaverCert9.lean"
    rows = compute_laver_rows(9)
    assert len(rows[1]) == 16
    assert len(rows[257]) == 8
    assert len(rows[385]) == 8
    assert len(rows[449]) == 8
    assert len(rows[481]) == 8
    assert len(rows[497]) == 4
    assert len(rows[505]) == 4
    assert len(rows[509]) == 2
    assert len(rows[511]) == 1

    # Split depth 9 into 16 subtrees of depth 5 (32 leaves each) for readable, compact lines
    subdefs = []
    for block in range(16):
        lo = block * 32
        expr = emit_trie(rows, 5, lo)
        subdefs.append(f"def certA9_b{block:02d} : RowTrie := {expr}")

    lines = [
        "module",
        "-- SPDX-License-Identifier: Apache-2.0",
        "-- Copyright (c) 2026 Alexander Stephen Donahue",
        "",
        "public import SimplexLaver.LaverTower",
        "",
        "/-!",
        "# Certified Reflection Certificate for Laver Tables `A_0 .. A_9` (`SimplexLaver.LaverCert9`)",
        "",
        "Certifies the complete compressed row-period binary trie of `A_9` (`2^9 = 512` elements,",
        "`511` non-trivial rows, `6,479` entries) via `checkLaverCert_sound` and extracts EVERY",
        "period jump in OEIS A098820 (`1, 1, 2, 4, 4, 8, 8, 8, 8, 16`) for `A_0 .. A_9` directly",
        "for the canonical `laverRow1Period` definition (zero `sorry`, zero `native_decide`).",
        "-/",
        "",
        "@[expose] public section",
        "",
        "namespace SimplexLaver.LaverTower",
        "",
        "abbrev E : RowTrie := RowTrie.empty",
        "abbrev L (r : List Nat) : RowTrie := RowTrie.leaf r",
        "abbrev N (lo hi : RowTrie) : RowTrie := RowTrie.node lo hi",
        "",
    ]
    lines.extend(subdefs)
    lines.extend([
        "",
        "def certA9 : RowTrie :=",
        "  N (N (N (N certA9_b00 certA9_b01) (N certA9_b02 certA9_b03))",
        "       (N (N certA9_b04 certA9_b05) (N certA9_b06 certA9_b07)))",
        "    (N (N (N certA9_b08 certA9_b09) (N certA9_b10 certA9_b11))",
        "       (N (N certA9_b12 certA9_b13) (N certA9_b14 certA9_b15)))",
        "",
        "set_option maxRecDepth 2048 in",
        "/-- Linear-time kernel reflection check of all 511 non-trivial rows of `A_9` (`6,479` entries). -/",
        "theorem certA9_valid : checkLaverCert 9 certA9 = true := rfl",
        "",
        "/-- T2d: Exact kernel-checked OEIS A098820 period ladder for canonical `laverRow1Period 0 .. 9`! -/",
        "theorem laver_exact_periods_A0_to_A9 :",
        "    laverRow1Period 0 = 1 ∧",
        "    laverRow1Period 1 = 1 ∧",
        "    laverRow1Period 2 = 2 ∧",
        "    laverRow1Period 3 = 4 ∧",
        "    laverRow1Period 4 = 4 ∧",
        "    laverRow1Period 5 = 8 ∧",
        "    laverRow1Period 6 = 8 ∧",
        "    laverRow1Period 7 = 8 ∧",
        "    laverRow1Period 8 = 8 ∧",
        "    laverRow1Period 9 = 16 := by",
        "  refine ⟨laverRow1Period_zero, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩",
        "  · rw [laverRow1Period_of_cert_subblock 9 1 certA9 (by decide) (by decide) certA9_valid]; rfl",
        "  · rw [laverRow1Period_of_cert_subblock 9 2 certA9 (by decide) (by decide) certA9_valid]; rfl",
        "  · rw [laverRow1Period_of_cert_subblock 9 3 certA9 (by decide) (by decide) certA9_valid]; rfl",
        "  · rw [laverRow1Period_of_cert_subblock 9 4 certA9 (by decide) (by decide) certA9_valid]; rfl",
        "  · rw [laverRow1Period_of_cert_subblock 9 5 certA9 (by decide) (by decide) certA9_valid]; rfl",
        "  · rw [laverRow1Period_of_cert_subblock 9 6 certA9 (by decide) (by decide) certA9_valid]; rfl",
        "  · rw [laverRow1Period_of_cert_subblock 9 7 certA9 (by decide) (by decide) certA9_valid]; rfl",
        "  · rw [laverRow1Period_of_cert_subblock 9 8 certA9 (by decide) (by decide) certA9_valid]; rfl",
        "  · rw [laverRow1Period_of_cert_subblock 9 9 certA9 (by decide) (by decide) certA9_valid]; rfl",
        "",
        "/-- Concrete certified witnesses of all 4 observable midpoint-trap doubling jumps (`m = 1, 2, 4, 8`)! -/",
        "theorem laver_midpoint_trap_witnesses :",
        "    laverOp 2 1 (laverRow1Period 1) = 2 ^ 1 ∧",
        "    laverOp 3 1 (laverRow1Period 2) = 2 ^ 2 ∧",
        "    laverOp 5 1 (laverRow1Period 4) = 2 ^ 4 ∧",
        "    laverOp 9 1 (laverRow1Period 8) = 2 ^ 8 := by",
        "  rw [← laverRow1Period_doubles_iff 1, ← laverRow1Period_doubles_iff 2,",
        "      ← laverRow1Period_doubles_iff 4, ← laverRow1Period_doubles_iff 8]",
        "  rcases laver_exact_periods_A0_to_A9 with ⟨_, h1, h2, h3, h4, h5, _, _, h8, h9⟩",
        "  simp only [h1, h2, h3, h4, h5, h8, h9]",
        "  decide",
        "",
        "end SimplexLaver.LaverTower",
        "",
    ])
    out_path.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {out_path} ({len(lines)} lines, {out_path.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
