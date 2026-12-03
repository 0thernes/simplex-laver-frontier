#!/usr/bin/env python3
"""Generate kernel-checkable refutation-tree certificate for ALL order-3 Pentagon solutions (198 non-iso, 1115 labeled)."""
from __future__ import annotations
from pathlib import Path

PERMS = [
    (0, 1, 2),  # 0: id
    (0, 2, 1),  # 1: (1 2)
    (1, 0, 2),  # 2: (0 1)
    (2, 1, 0),  # 3: (0 2)
    (1, 2, 0),  # 4: (0 1 2)
    (2, 0, 1),  # 5: (0 2 1)
]
INV_PERMS = [
    (0, 1, 2),
    (0, 2, 1),
    (1, 0, 2),
    (2, 1, 0),
    (2, 0, 1),
    (1, 2, 0),
]
POW3 = [3 ** i for i in range(10)]


def encode3(arr: list[int]) -> int:
    s = 0
    for i in range(9):
        s += arr[i] * POW3[i]
    return s


def decode3(code: int) -> list[int]:
    return [(code // POW3[i]) % 3 for i in range(9)]


def conj_code(p_idx: int, code: int) -> int:
    p = PERMS[p_idx]
    inv = INV_PERMS[p_idx]
    arr = decode3(code)
    out = [0] * 9
    for x in range(3):
        for y in range(3):
            out[x * 3 + y] = p[arr[inv[x] * 3 + inv[y]]]
    return encode3(out)


def pack_pair(m: int, t: int) -> int:
    return m * 19683 + t


def conj_pair(p_idx: int, m: int, t: int) -> int:
    return pack_pair(conj_code(p_idx, m), conj_code(p_idx, t))


def s3_canon1(code: int) -> tuple[int, int]:
    best = None
    best_p = 0
    for p_idx in range(6):
        c = conj_code(p_idx, code)
        if best is None or c < best:
            best = c
            best_p = p_idx
    assert best is not None
    return best, best_p


def s3_canon_pair(m: int, t: int) -> tuple[int, int]:
    best = None
    best_p = 0
    for p_idx in range(6):
        c = conj_pair(p_idx, m, t)
        if best is None or c < best:
            best = c
            best_p = p_idx
    assert best is not None
    return best, best_p


def emit_nat_trie(vals: list[int], depth: int, lo: int) -> str:
    if depth == 0:
        if lo < len(vals):
            return f"NL {vals[lo]}"
        return "NE"
    half = 1 << (depth - 1)
    if lo >= len(vals):
        return "NE"
    return f"NN ({emit_nat_trie(vals, depth - 1, lo)}) ({emit_nat_trie(vals, depth - 1, lo + half)})"


def main() -> None:
    root = Path(__file__).resolve().parents[1]
    out_path = root / "lean" / "SimplexLaver" / "PentagonOrder3Cert.lean"

    # Step 1: Build semigroup tree and collect all 113 semigroups + 24 canonical reps
    semis: list[int] = []
    arr = [-1] * 9

    def find_bad_assoc(idx: int):
        for a in range(3):
            for b in range(3):
                iab = a * 3 + b
                if iab >= idx:
                    continue
                ab = arr[iab]
                for d in range(3):
                    ibd = b * 3 + d
                    if ibd >= idx:
                        continue
                    bd = arr[ibd]
                    il = ab * 3 + d
                    ir = a * 3 + bd
                    if il < idx and ir < idx and arr[il] != arr[ir]:
                        return (a, b, d)
        return None

    def collect_semis(idx: int) -> None:
        if find_bad_assoc(idx) is not None:
            return
        if idx == 9:
            semis.append(encode3(arr))
            return
        for v in range(3):
            arr[idx] = v
            collect_semis(idx + 1)
        arr[idx] = -1

    collect_semis(0)
    assert len(semis) == 113
    canon24 = sorted({s3_canon1(c)[0] for c in semis})
    assert len(canon24) == 24
    canon24_idx = {c: i for i, c in enumerate(canon24)}

    def build_sg_tree(idx: int) -> str:
        bad = find_bad_assoc(idx)
        if bad is not None:
            return f"AB {bad[0]} {bad[1]} {bad[2]}"
        if idx == 9:
            c = encode3(arr)
            rep, p_idx = s3_canon1(c)
            return f"AA {p_idx} {canon24_idx[rep]}"
        kids = []
        for v in range(3):
            arr[idx] = v
            kids.append(build_sg_tree(idx + 1))
        arr[idx] = -1
        return f"AN ({kids[0]}) ({kids[1]}) ({kids[2]})"

    sg_tree_expr = build_sg_tree(0)

    # Step 2: Collect all 198 canonical Pentagon pairs across all 24 canonical semigroups
    pent_set: set[int] = set()
    t_arr = [-1] * 9

    def find_bad_theta(m_arr: list[int], idx: int):
        for x in range(3):
            for y in range(3):
                i1 = x * 3 + y
                if i1 >= idx:
                    continue
                xy = m_arr[i1]
                txy = t_arr[i1]
                for z in range(3):
                    yz = m_arr[y * 3 + z]
                    i2 = xy * 3 + z
                    i3 = x * 3 + yz
                    i4 = y * 3 + z
                    if i2 < idx and i3 < idx:
                        if m_arr[txy * 3 + t_arr[i2]] != t_arr[i3]:
                            return ("P1", x, y, z)
                    if i2 < idx and i4 < idx:
                        i5 = txy * 3 + t_arr[i2]
                        if i5 < idx and t_arr[i5] != t_arr[i4]:
                            return ("P2", x, y, z)
        return None

    for mc in canon24:
        m_arr = decode3(mc)

        def collect_theta(idx: int) -> None:
            if find_bad_theta(m_arr, idx) is not None:
                return
            if idx == 9:
                tc = encode3(t_arr)
                rep, _ = s3_canon_pair(mc, tc)
                pent_set.add(rep)
                return
            for v in range(3):
                t_arr[idx] = v
                collect_theta(idx + 1)
            t_arr[idx] = -1

        collect_theta(0)

    pent198 = sorted(pent_set)
    assert len(pent198) == 198
    pent198_idx = {c: i for i, c in enumerate(pent198)}

    # Verify orbit sum == 1115
    orbit_sum = 0
    for code in pent198:
        m, t = code // 19683, code % 19683
        orb = {conj_pair(p, m, t) for p in range(6)}
        orbit_sum += len(orb)
    assert orbit_sum == 1115

    # Build the 24 theta refutation trees
    theta_trees: list[str] = []
    for mc in canon24:
        m_arr = decode3(mc)

        def build_theta_tree(idx: int) -> str:
            bad = find_bad_theta(m_arr, idx)
            if bad is not None:
                tag = "TB1" if bad[0] == "P1" else "TB2"
                return f"{tag} {bad[1]} {bad[2]} {bad[3]}"
            if idx == 9:
                tc = encode3(t_arr)
                rep, p_idx = s3_canon_pair(mc, tc)
                return f"TA {p_idx} {pent198_idx[rep]}"
            kids = []
            for v in range(3):
                t_arr[idx] = v
                kids.append(build_theta_tree(idx + 1))
            t_arr[idx] = -1
            return f"TN ({kids[0]}) ({kids[1]}) ({kids[2]})"

        theta_trees.append(build_theta_tree(0))

    lines = [
        "module",
        "-- SPDX-License-Identifier: Apache-2.0",
        "-- Copyright (c) 2026 Alexander Stephen Donahue",
        "",
        "public import SimplexLaver.PentagonOrder3",
        "",
        "/-!",
        "# Certified Order-3 Pentagon Refutation Trees & 198-Class Atlas (`SimplexLaver.PentagonOrder3Cert`)",
        "",
        "Machine-checked refutation-tree certificate over ALL `3^18 = 387,420,489` order-3 maps",
        "`s : Fin 3 × Fin 3 → Fin 3 × Fin 3`:",
        "- `113` labeled / `24` non-isomorphic order-3 semigroups (`1,231`-node `AssocTree`);",
        "- `1,115` labeled / `198` non-isomorphic order-3 Pentagon solutions (`5,913`-node `ThetaTree`s);",
        "- Exact Burnside fixed-point check: `(1115 + 3 * 23 + 2 * 2) / 6 = 1188 / 6 = 198`,",
        "  formally certifying the 4-class correction to Mazzotta (2020, Appendix B; 2025, Section 1).",
        "-/",
        "",
        "@[expose] public section",
        "",
        "namespace SimplexLaver.PentagonOrder3",
        "",
        "open SimplexLaver.SimplexTrinity",
        "",
        "abbrev NE : NatTrie := NatTrie.empty",
        "abbrev NL (v : Nat) : NatTrie := NatTrie.leaf v",
        "abbrev NN (lo hi : NatTrie) : NatTrie := NatTrie.node lo hi",
        "abbrev AB (a b d : Fin 3) : AssocTree := AssocTree.bad a b d",
        "abbrev AA (p : Fin 6) (i : Nat) : AssocTree := AssocTree.accept p i",
        "abbrev AN (a b c : AssocTree) : AssocTree := AssocTree.branch a b c",
        "abbrev TB1 (x y z : Fin 3) : ThetaTree := ThetaTree.badP1 x y z",
        "abbrev TB2 (x y z : Fin 3) : ThetaTree := ThetaTree.badP2 x y z",
        "abbrev TA (p : Fin 6) (i : Nat) : ThetaTree := ThetaTree.accept p i",
        "abbrev TN (a b c : ThetaTree) : ThetaTree := ThetaTree.branch a b c",
        "",
        f"def canon24List : List Nat := [{', '.join(str(x) for x in canon24)}]",
        f"def sgTrie24 : NatTrie := {emit_nat_trie(canon24, 5, 0)}",
        "",
        "def pentagon198List : List Nat := [",
    ]
    for i in range(0, len(pent198), 11):
        chunk = ", ".join(str(x) for x in pent198[i : i + 11])
        comma = "," if i + 11 < len(pent198) else ""
        lines.append(f"  {chunk}{comma}")
    lines.append("]")
    lines.append(f"def pTrie198 : NatTrie := {emit_nat_trie(pent198, 8, 0)}")
    lines.append("")
    lines.append(f"def sgTreeOrder3 : AssocTree := {sg_tree_expr}")
    lines.append("")
    for i, expr in enumerate(theta_trees):
        lines.append(f"def thetaTree_{i:02d} : ThetaTree := {expr}")
    lines.append("")
    lines.append("def thetaTreeFor : Nat → ThetaTree")
    for i in range(24):
        lines.append(f"  | {i} => thetaTree_{i:02d}")
    lines.append("  | _ => thetaTree_00")
    lines.append("")
    lines.append("theorem sgTreeOrder3_valid : checkAssocTree sgTrie24 0 0 sgTreeOrder3 = true := rfl")
    for i in range(24):
        lines.append(
            f"theorem thetaTree_{i:02d}_valid : checkThetaTree pTrie198 (NatTrie.get 5 sgTrie24 {i}) 0 0 thetaTree_{i:02d} = true := rfl"
        )
    lines.extend([
        "",
        "theorem thetaTrees_all_valid : ∀ sgIdx, sgIdx < 24 →",
        "    checkThetaTree pTrie198 (NatTrie.get 5 sgTrie24 sgIdx) 0 0 (thetaTreeFor sgIdx) = true := by",
        "  intro sgIdx hlt",
        "  match sgIdx with",
    ])
    for i in range(24):
        lines.append(f"  | {i} => exact thetaTree_{i:02d}_valid")
    lines.extend([
        "  | _ + 24 => omega",
        "",
        "theorem sgTrie24_lt : ∀ sgIdx, sgIdx < 24 → NatTrie.get 5 sgTrie24 sgIdx < 19683 := by",
        "  intro sgIdx hlt",
        "  match sgIdx with",
    ])
    for i in range(24):
        lines.append(f"  | {i} => decide")
    lines.extend([
        "  | _ + 24 => omega",
        "",
        "/-- T3d (Part 1 — Upper Bound / Exhaustive Completeness over ALL `387,420,489` Order-3 Maps):",
        "    EVERY set-theoretic solution `s : Fin 3 × Fin 3 → Fin 3 × Fin 3` to the Pentagon equation",
        "    `s_23 ∘ s_13 ∘ s_12 = s_12 ∘ s_23` is `S_3`-isomorphic to one of the `198` canonical",
        "    solutions in `pTrie198`! -/",
        "theorem pentagon_order3_exhaustive_completeness (s : Fin 3 × Fin 3 → Fin 3 × Fin 3)",
        "    (hs : IsCMMPentagon s) :",
        "    ∃ pentIdx : Nat, pentIdx < 198 ∧",
        "      PentMapIso3 s (decodePentMap3 (NatTrie.get 8 pTrie198 pentIdx)) :=",
        "  pentagon_order3_complete_of_certs sgTrie24 pTrie198 sgTreeOrder3 thetaTreeFor",
        "    sgTreeOrder3_valid thetaTrees_all_valid sgTrie24_lt s hs",
        "",
        "set_option maxRecDepth 2048 in",
        "/-- T3d (Part 2 — Lower Bound, Pairwise Non-Isomorphism, Orbit Sum `1,115`, & Validity of ALL 198): -/",
        "theorem pentagon_order3_all_198_valid_canonical_sorted :",
        "    pentagon198List.length = 198 ∧",
        "    isStrictlySorted pentagon198List = true ∧",
        "    (pentagon198List.all checkCodeCMMPentagon) = true ∧",
        "    (pentagon198List.all fun c => s3CanonPair (c / 19683) (c % 19683) == c) = true ∧",
        "    sumList (pentagon198List.map orbitSize3) = 1115 ∧",
        "    (NatTrie.toList pTrie198 == pentagon198List) = true := by",
        "  decide",
        "",
        "/-- Every code in `pentagon198List` decodes to a genuine Pentagon solution `IsCMMPentagon`. -/",
        "theorem pentagon_order3_mem_198_isCMMPentagon (c : Nat) (hc : c ∈ pentagon198List) :",
        "    IsCMMPentagon (decodePentMap3 c) := by",
        "  have hall := pentagon_order3_all_198_valid_canonical_sorted.2.2.1",
        "  rw [List.all_eq_true] at hall",
        "  exact checkCodeCMMPentagon_sound c (hall c hc)",
        "",
        "/-- T3d (Part 3 — Exact Burnside Fixed-Point Audit of ALL `1,115` Solutions via Depth-8 Trie):",
        "    `|Fix(id)| = 1115`, `|Fix(τ)| = 23` (×3), `|Fix(σ)| = 2` (×2), `(1115 + 3*23 + 2*2)/6 = 198`. -/",
        "def orbitFixedCount (p : Fin 6) (c : Nat) : Nat :=",
        "  ((orbitList3 c).filter (isFixedBy p)).length",
        "",
        "theorem pentagon_order3_fix0 : NatTrie.sumMap (orbitFixedCount ⟨0, by decide⟩) pTrie198 = 1115 := by decide",
        "theorem pentagon_order3_fix1 : NatTrie.sumMap (orbitFixedCount ⟨1, by decide⟩) pTrie198 = 23 := by decide",
        "theorem pentagon_order3_fix2 : NatTrie.sumMap (orbitFixedCount ⟨2, by decide⟩) pTrie198 = 23 := by decide",
        "theorem pentagon_order3_fix3 : NatTrie.sumMap (orbitFixedCount ⟨3, by decide⟩) pTrie198 = 23 := by decide",
        "theorem pentagon_order3_fix4 : NatTrie.sumMap (orbitFixedCount ⟨4, by decide⟩) pTrie198 = 2 := by decide",
        "theorem pentagon_order3_fix5 : NatTrie.sumMap (orbitFixedCount ⟨5, by decide⟩) pTrie198 = 2 := by decide",
        "",
        "theorem pentagon_order3_burnside_counts :",
        "    NatTrie.sumMap (orbitFixedCount ⟨0, by decide⟩) pTrie198 = 1115 ∧",
        "    NatTrie.sumMap (orbitFixedCount ⟨1, by decide⟩) pTrie198 = 23 ∧",
        "    NatTrie.sumMap (orbitFixedCount ⟨2, by decide⟩) pTrie198 = 23 ∧",
        "    NatTrie.sumMap (orbitFixedCount ⟨3, by decide⟩) pTrie198 = 23 ∧",
        "    NatTrie.sumMap (orbitFixedCount ⟨4, by decide⟩) pTrie198 = 2 ∧",
        "    NatTrie.sumMap (orbitFixedCount ⟨5, by decide⟩) pTrie198 = 2 :=",
        "  ⟨pentagon_order3_fix0, pentagon_order3_fix1, pentagon_order3_fix2,",
        "   pentagon_order3_fix3, pentagon_order3_fix4, pentagon_order3_fix5⟩",
        "",
        "/-- T3d (Part 4 — Exact Subclass Spectrum across ALL `198` Non-Iso / `1,115` Labeled Solutions):",
        "    bijective = `3` non-iso (`7` labeled), involutive = `1` (`1` labeled),",
        "    idempotent = `71` (`380` labeled), Braided YBE = `83` (`449` labeled),",
        "    Constant YBE = `63` (`335` labeled). -/",
        "theorem pentagon_order3_subclass_counts :",
        "    NatTrie.sumMap (fun c => if isBijectivePair c then 1 else 0) pTrie198 = 3 ∧",
        "    NatTrie.sumMap (fun c => if isBijectivePair c then orbitSize3 c else 0) pTrie198 = 7 ∧",
        "    NatTrie.sumMap (fun c => if isInvolutivePair c then 1 else 0) pTrie198 = 1 ∧",
        "    NatTrie.sumMap (fun c => if isInvolutivePair c then orbitSize3 c else 0) pTrie198 = 1 ∧",
        "    NatTrie.sumMap (fun c => if isIdempotentPair c then 1 else 0) pTrie198 = 71 ∧",
        "    NatTrie.sumMap (fun c => if isIdempotentPair c then orbitSize3 c else 0) pTrie198 = 380 ∧",
        "    NatTrie.sumMap (fun c => if isBraidedYBECompatPair c then 1 else 0) pTrie198 = 83 ∧",
        "    NatTrie.sumMap (fun c => if isBraidedYBECompatPair c then orbitSize3 c else 0) pTrie198 = 449 ∧",
        "    NatTrie.sumMap (fun c => if isConstYBECompatPair c then 1 else 0) pTrie198 = 63 ∧",
        "    NatTrie.sumMap (fun c => if isConstYBECompatPair c then orbitSize3 c else 0) pTrie198 = 335 := by",
        "  decide",
        "",
        "end SimplexLaver.PentagonOrder3",
        "",
    ])
    out_path.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {out_path} ({len(lines)} lines, {out_path.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
