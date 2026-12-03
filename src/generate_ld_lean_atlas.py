#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Generate the sharded, zero-Mathlib, zero-Classical.choice Lean 4.35.0 LD-ETP Atlas.

Reads `data/ld_etp_atlas.json` and emits Palomar-compliant `module` files under
`lean/SimplexLaver/LDAtlas/`:
  - `Laws.lean`: All M equational law definitions + `ImpliesLD` / `NotImpliesLD`
  - `Hall81.lean`: Symbolic Marshall Hall 81-element non-medial commutative distributive
                   Steiner quasigroup on `(Fin 3)^4` + all needed holds/refutes proofs
  - `Models.lean`: All minimal finite exotic LD-witness tables + `IsLD` proofs
  - `ModelsCerts0.lean ..`: Needed `witHolds_{w}_{i}` & O(1) `witRefutes_{w}_{j}` lemmas
  - `Direct00.lean ..`: Pure term-mode `congrArg`/`Eq.trans` translations of EVERY C++20 proof
  - `Shards/Shard00.lean ..`: Every single ordered pair `(i, j)` (`i ≠ j`) as an explicit
                              kernel-checked theorem (`M*(M-1) >= 20,000` distinct theorems!)
  - `LDAtlas.lean`: Master importer + flagship summary theorems
"""
from __future__ import annotations

import json
import math
from pathlib import Path
from collections import defaultdict

ROOT = Path(__file__).resolve().parents[1]
ATLAS_JSON = ROOT / "data" / "ld_etp_atlas.json"
OUT_DIR = ROOT / "lean" / "SimplexLaver" / "LDAtlas"
SHARD_DIR = OUT_DIR / "Shards"

VAR_INDEX = {"x": 0, "y": 1, "z": 2, "w": 3}


def parse_term(s: str):
    s = s.replace(" ", "")
    pos = [0]

    def rec():
        if s[pos[0]] == "(":
            pos[0] += 1
            l = rec()
            assert s[pos[0]] == "*", f"expected * at {pos[0]} in {s}"
            pos[0] += 1
            r = rec()
            assert s[pos[0]] == ")", f"expected ) at {pos[0]} in {s}"
            pos[0] += 1
            return ("*", l, r)
        ch = s[pos[0]]
        pos[0] += 1
        assert ch in ("x", "y", "z", "w"), f"unexpected var {ch} in {s}"
        return ch

    res = rec()
    assert pos[0] == len(s)
    return res


def parse_lean_term(s: str):
    """Parse `(op A B)` or variable `x|y|z|w` into AST."""
    tokens = s.replace("(", " ( ").replace(")", " ) ").split()
    pos = [0]

    def rec():
        tok = tokens[pos[0]]
        if tok == "(":
            pos[0] += 1
            op_kw = tokens[pos[0]]
            assert op_kw == "op", f"expected op, got {op_kw} in {s}"
            pos[0] += 1
            l = rec()
            r = rec()
            assert tokens[pos[0]] == ")", f"expected ) in {s}"
            pos[0] += 1
            return ("*", l, r)
        pos[0] += 1
        return tok

    res = rec()
    assert pos[0] == len(tokens), f"leftover tokens in {s}"
    return res


def ast_to_lean(t) -> str:
    if isinstance(t, str):
        return t
    return f"(op {ast_to_lean(t[1])} {ast_to_lean(t[2])})"


def wrap_congr(lhs_ast, path: str, base_proof: str) -> str:
    """Wrap `base_proof` along `path` ('L'/'R' from root of `lhs_ast`) via pure `congrArg`."""
    if not path:
        return base_proof
    assert isinstance(lhs_ast, tuple) and lhs_ast[0] == "*", f"non-op node at path {path}"
    step = path[0]
    rest = path[1:]
    if step == "L":
        inner = wrap_congr(lhs_ast[1], rest, base_proof)
        right_s = ast_to_lean(lhs_ast[2])
        return f"(congrArg (fun _t => op _t {right_s}) {inner})"
    elif step == "R":
        inner = wrap_congr(lhs_ast[2], rest, base_proof)
        left_s = ast_to_lean(lhs_ast[1])
        return f"(congrArg (fun _t => op {left_s} _t) {inner})"
    else:
        raise ValueError(f"Unknown path step {step!r}")


def step_to_lean_term(step: dict, hyp_vars: list[str]) -> str:
    rule = step["rule"]
    env = step["env"]  # [ex, ey, ez, ew]
    if rule == "ld_fwd":
        base = f"(hld {env[0]} {env[1]} {env[2]})"
    elif rule == "ld_bwd":
        base = f"(hld {env[0]} {env[1]} {env[2]}).symm"
    elif rule == "hyp_fwd":
        args = " ".join(env[VAR_INDEX[v]] for v in hyp_vars)
        base = f"(h {args})"
    elif rule == "hyp_bwd":
        args = " ".join(env[VAR_INDEX[v]] for v in hyp_vars)
        base = f"(h {args}).symm"
    else:
        raise ValueError(f"Unknown rule {rule}")
    lhs_ast = parse_lean_term(step["lhs_lean"])
    return wrap_congr(lhs_ast, step["path"], base)


def write_laws_lean(laws: list[dict]) -> None:
    lines = [
        "module",
        "-- SPDX-License-Identifier: Apache-2.0",
        "-- Copyright (c) 2026 Alexander Stephen Donahue",
        "",
        "public import SimplexLaver.Basic",
        "",
        "/-!",
        f"# Self-Distributive Equational Implication Atlas — Law Corpus (`M = {len(laws)}` Laws)",
        "",
        f"Defines all `{len(laws)}` canonical equational laws inside the variety of Left-Distributive",
        "algebras (`IsLD op`), universally quantified over ALL carrier types `α : Type` (finite and",
        "infinite), together with `ImpliesLD` and `NotImpliesLD` combinators.",
        "-/",
        "",
        "@[expose] public section",
        "",
        "namespace SimplexLaver.LDAtlas",
        "",
        "open SimplexLaver",
        "",
        "def ImpliesLD (L1 L2 : ∀ (α : Type), (α → α → α) → Prop) : Prop :=",
        "  ∀ (α : Type) (op : α → α → α), IsLD op → L1 α op → L2 α op",
        "",
        "def NotImpliesLD (L1 L2 : ∀ (α : Type), (α → α → α) → Prop) : Prop :=",
        "  ¬ ImpliesLD L1 L2",
        "",
        "theorem impliesLD_refl (L : ∀ (α : Type), (α → α → α) → Prop) : ImpliesLD L L :=",
        "  fun _ _ _ h => h",
        "",
        "theorem impliesLD_trans {L1 L2 L3 : ∀ (α : Type), (α → α → α) → Prop}",
        "    (h12 : ImpliesLD L1 L2) (h23 : ImpliesLD L2 L3) : ImpliesLD L1 L3 :=",
        "  fun α op hld h => h23 α op hld (h12 α op hld h)",
        "",
        "theorem not_implies_of_model {L1 L2 : ∀ (α : Type), (α → α → α) → Prop}",
        "    {α : Type} (op : α → α → α) (hld : IsLD op)",
        "    (h1 : L1 α op) (h2 : ¬ L2 α op) : NotImpliesLD L1 L2 :=",
        "  fun himp => h2 (himp α op hld h1)",
        "",
    ]
    for lw in laws:
        i = lw["id"]
        name = lw["name"]
        vars_str = " ".join(lw["vars"])
        lhs = lw["lhs_lean"]
        rhs = lw["rhs_lean"]
        op_binder = "op" if ("op " in lhs or "op " in rhs) else "_op"
        lines.append(f"/-- Law {i} (`{name}`): `{lw['lhs']} = {lw['rhs']}`. -/")
        lines.append(f"def Law_{i} (α : Type) ({op_binder} : α → α → α) : Prop := ∀ {vars_str} : α, {lhs} = {rhs}")
    lines.append("")
    lines.append("end SimplexLaver.LDAtlas")
    lines.append("")
    (OUT_DIR / "Laws.lean").write_text("\n".join(lines), encoding="utf-8")


def write_hall81_lean(atlas: dict) -> None:
    laws = atlas["laws"]
    hall = atlas["hall81"]
    holds_ids = hall["holds_laws"]
    refutes_cex = hall["refutes_cex"]

    lines = [
        "module",
        "-- SPDX-License-Identifier: Apache-2.0",
        "-- Copyright (c) 2026 Alexander Stephen Donahue",
        "",
        "public import SimplexLaver.LDAtlas.Laws",
        "",
        "/-!",
        "# Marshall Hall's 81-Element Non-Medial Commutative Distributive Steiner Quasigroup (`Hall81`)",
        "",
        "Symbolic zero-Mathlib, zero-`Classical.choice` formalization of Marshall Hall's classic",
        "81-element commutative idempotent involutive distributive (both LD and RD) non-medial",
        "Steiner quasigroup on `(Fin 3)^4` (exponent-3 commutative Moufang loop construction).",
        "Proved symbolically via `𝔽_3` cubic determinant algebra in milliseconds (zero `81^3` brute force),",
        "separating commutativity/bi-distributivity from mediality (`Medial_Entropic`, `Medial_Alt`).",
        "-/",
        "",
        "@[expose] public section",
        "",
        "namespace SimplexLaver.LDAtlas",
        "",
        "open SimplexLaver",
        "",
        "abbrev F3 := Fin 3",
        "abbrev Hall81Elem := F3 × F3 × F3 × F3",
        "",
        "def f3add (a b : F3) : F3 := ⟨(a.val + b.val) % 3, Nat.mod_lt _ (by decide)⟩",
        "def f3sub (a b : F3) : F3 := ⟨(a.val + 3 - b.val) % 3, Nat.mod_lt _ (by decide)⟩",
        "def f3mul (a b : F3) : F3 := ⟨(a.val * b.val) % 3, Nat.mod_lt _ (by decide)⟩",
        "def f3neg (a : F3) : F3 := ⟨(2 * a.val) % 3, Nat.mod_lt _ (by decide)⟩",
        "def f3mid (a b : F3) : F3 := f3neg (f3add a b)",
        "",
        "/-- Alternating 2×2 determinant `b*z - c*y (mod 3)`. -/",
        "def f3det (b c y z : F3) : F3 := f3sub (f3mul b z) (f3mul c y)",
        "",
        "/-- Cubic twist `Δ(p, q) = (a - x) * (b*z - c*y) (mod 3)`. -/",
        "def hallDelta (a b c x y z : F3) : F3 := f3mul (f3sub a x) (f3det b c y z)",
        "",
        "/-- Marshall Hall's 81-element quasigroup operation on `(Fin 3)^4`. -/",
        "def hall81Op (p q : Hall81Elem) : Hall81Elem :=",
        "  let (a, b, c, d) := p",
        "  let (x, y, z, w) := q",
        "  (f3mid a x, f3mid b y, f3mid c z, f3neg (f3add (f3add d w) (hallDelta a b c x y z)))",
        "",
        "-- Elementary `𝔽_3` polynomial identities (all tiny `3^k`-case decidable lemmas!)",
        "theorem f3mid_comm : ∀ a b : F3, f3mid a b = f3mid b a := by decide",
        "theorem f3mid_idem : ∀ a : F3, f3mid a a = a := by decide",
        "theorem f3mid_invol : ∀ a b : F3, f3mid a (f3mid a b) = b := by decide",
        "theorem f3mid_ld : ∀ a b c : F3, f3mid a (f3mid b c) = f3mid (f3mid a b) (f3mid a c) := by decide",
        "theorem f3add_comm : ∀ a b : F3, f3add a b = f3add b a := by decide",
        "theorem f3add_assoc : ∀ a b c : F3, f3add (f3add a b) c = f3add a (f3add b c) := by decide",
        "theorem f3add_zero : ∀ a : F3, f3add a 0 = a := by decide",
        "theorem f3mul_add : ∀ a b c : F3, f3mul a (f3add b c) = f3add (f3mul a b) (f3mul a c) := by decide",
        "theorem f3mul_sub : ∀ a b c : F3, f3mul a (f3sub b c) = f3sub (f3mul a b) (f3mul a c) := by decide",
        "theorem f3sub_self : ∀ a : F3, f3sub a a = 0 := by decide",
        "theorem f3mul_zero_left : ∀ a : F3, f3mul 0 a = 0 := by decide",
        "theorem f3mul_neg_neg : ∀ a b c d : F3, f3mul (f3sub a b) (f3sub c d) = f3mul (f3sub b a) (f3sub d c) := by decide",
        "theorem f3det_anti : ∀ b c y z : F3, f3det y z b c = f3neg (f3det b c y z) := by decide",
        "theorem f3det_self : ∀ b c : F3, f3det b c b c = 0 := by decide",
        "theorem f3det_mid_right : ∀ b1 c1 b2 c2 b3 c3 : F3,",
        "    f3det b1 c1 (f3mid b2 b3) (f3mid c2 c3) = f3neg (f3add (f3det b1 c1 b2 c2) (f3det b1 c1 b3 c3)) := by decide",
        "theorem f3det_mid_both : ∀ b1 c1 b2 c2 b3 c3 : F3,",
        "    f3det (f3mid b1 b2) (f3mid c1 c2) (f3mid b1 b3) (f3mid c1 c3) =",
        "      f3add (f3sub (f3det b1 c1 b3 c3) (f3det b1 c1 b2 c2)) (f3det b2 c2 b3 c3) := by decide",
        "theorem f3_delta_ld_algebra : ∀ a1 a2 a3 D12 D13 D23 : F3,",
        "    f3neg (f3add (f3neg (f3mul (f3sub a2 a3) D23)) (f3mul (f3sub a1 (f3mid a2 a3)) (f3neg (f3add D12 D13)))) =",
        "    f3neg (f3add (f3add (f3neg (f3mul (f3sub a1 a2) D12)) (f3neg (f3mul (f3sub a1 a3) D13)))",
        "                 (f3mul (f3sub (f3mid a1 a2) (f3mid a1 a3)) (f3add (f3sub D13 D12) D23))) := by decide",
        "theorem f3_d_split_ld : ∀ d1 d2 d3 t1 t2 : F3,",
        "    f3neg (f3add (f3add d1 (f3neg (f3add (f3add d2 d3) t1))) t2) =",
        "    f3add (f3neg (f3add d1 (f3neg (f3add d2 d3)))) (f3neg (f3add (f3neg t1) t2)) := by decide",
        "theorem f3_d_split_rhs : ∀ d1 d2 d3 t1 t2 t3 : F3,",
        "    f3neg (f3add (f3add (f3neg (f3add (f3add d1 d2) t1)) (f3neg (f3add (f3add d1 d3) t2))) t3) =",
        "    f3add (f3neg (f3add d1 (f3neg (f3add d2 d3)))) (f3neg (f3add (f3add (f3neg t1) (f3neg t2)) t3)) := by decide",
        "theorem f3_invol_d : ∀ d1 d2 t : F3,",
        "    f3neg (f3add (f3add d1 (f3neg (f3add (f3add d1 d2) t))) t) = d2 := by decide",
        "theorem f3_invol_delta_coeff : ∀ a1 a2 D : F3,",
        "    f3mul (f3sub a1 (f3mid a1 a2)) (f3neg D) = f3mul (f3sub a1 a2) D := by decide",
        "theorem f3_det_mul_comm : ∀ a b c x y z : F3,",
        "    f3mul (f3sub a x) (f3sub (f3mul b z) (f3mul c y)) =",
        "    f3mul (f3sub x a) (f3sub (f3mul y c) (f3mul z b)) := by decide",
        "",
        "theorem hallDelta_comm (a b c x y z : F3) : hallDelta a b c x y z = hallDelta x y z a b c :=",
        "  f3_det_mul_comm a b c x y z",
        "",
        "theorem hallDelta_self (a b c : F3) : hallDelta a b c a b c = 0 := by",
        "  unfold hallDelta; rw [f3sub_self, f3mul_zero_left]",
        "",
        "theorem hall81_comm : ∀ x y : Hall81Elem, hall81Op x y = hall81Op y x := by",
        "  intro ⟨a, b, c, d⟩ ⟨x, y, z, w⟩",
        "  unfold hall81Op; dsimp only",
        "  rw [f3mid_comm a x, f3mid_comm b y, f3mid_comm c z, f3add_comm d w, hallDelta_comm]",
        "",
        "theorem hall81_idem : ∀ x : Hall81Elem, hall81Op x x = x := by",
        "  intro ⟨a, b, c, d⟩",
        "  unfold hall81Op; dsimp only",
        "  rw [f3mid_idem, f3mid_idem, f3mid_idem, hallDelta_self, f3add_zero]",
        "  have hdd : f3neg (f3add d d) = d := f3mid_idem d",
        "  rw [hdd]",
        "",
        "theorem hall81_invol : ∀ x y : Hall81Elem, hall81Op x (hall81Op x y) = y := by",
        "  intro ⟨a1, b1, c1, d1⟩ ⟨a2, b2, c2, d2⟩",
        "  unfold hall81Op",
        "  dsimp only",
        "  rw [f3mid_invol, f3mid_invol, f3mid_invol]",
        "  have hdet : f3det b1 c1 (f3mid b1 b2) (f3mid c1 c2) = f3neg (f3det b1 c1 b2 c2) := by",
        "    rw [f3det_mid_right, f3det_self, f3add_comm, f3add_zero]",
        "  have hdl : hallDelta a1 b1 c1 (f3mid a1 a2) (f3mid b1 b2) (f3mid c1 c2) =",
        "      hallDelta a1 b1 c1 a2 b2 c2 := by",
        "    unfold hallDelta; rw [hdet]; exact f3_invol_delta_coeff a1 a2 (f3det b1 c1 b2 c2)",
        "  rw [hdl, f3_invol_d]",
        "",
        "theorem hall81_isLD : IsLD hall81Op := by",
        "  intro ⟨a1, b1, c1, d1⟩ ⟨a2, b2, c2, d2⟩ ⟨a3, b3, c3, d3⟩",
        "  unfold hall81Op",
        "  dsimp only",
        "  rw [f3mid_ld a1 a2 a3, f3mid_ld b1 b2 b3, f3mid_ld c1 c2 c3]",
        "  congr 1; congr 1; congr 1",
        "  rw [f3_d_split_ld, f3_d_split_rhs]",
        "  congr 1",
        "  unfold hallDelta",
        "  rw [f3det_mid_right b1 c1 b2 c2 b3 c3, f3det_mid_both b1 c1 b2 c2 b3 c3]",
        "  exact f3_delta_ld_algebra a1 a2 a3 (f3det b1 c1 b2 c2) (f3det b1 c1 b3 c3) (f3det b2 c2 b3 c3)",
        "",
        "theorem hall81_rd : ∀ x y z : Hall81Elem, hall81Op (hall81Op x y) z = hall81Op (hall81Op x z) (hall81Op y z) := by",
        "  intro x y z",
        "  rw [hall81_comm (hall81Op x y) z, hall81_isLD z x y, hall81_comm z x, hall81_comm z y]",
        "",
    ]

    # Map known symbolic proofs for EVERY law in holds_ids! (Bind vars in exact sorted `lw['vars']` order!)
    for i in holds_ids:
        lw = laws[i]
        name = lw["name"]
        lhs, rhs = lw["lhs"], lw["rhs"]
        vbind = " ".join(lw["vars"])
        if name == "RightDistributive_BiDist":
            proof = f"fun {vbind} => hall81_rd x y z"
        elif name == "Commutative_Shelf":
            proof = f"fun {vbind} => hall81_comm x y"
        elif name == "Idempotent_Spindle":
            proof = f"fun {vbind} => hall81_idem x"
        elif name == "Involutive_Kei":
            proof = f"fun {vbind} => hall81_invol x y"
        elif name == "SqAct_Left_Eq_YX":
            proof = f"fun {vbind} => by rw [hall81_idem x, hall81_comm]"
        elif name == "RSq_Eq_YX":
            proof = f"fun {vbind} => by rw [hall81_idem y, hall81_comm]"
        elif name == "BothSq_Eq_YX":
            proof = f"fun {vbind} => by rw [hall81_idem x, hall81_idem y, hall81_comm]"
        elif name == "RightRet_YY":
            proof = f"fun {vbind} => by rw [hall81_comm (hall81Op x y) x, hall81_invol x y, hall81_idem y]"
        elif name == "ProdComm_Right":
            proof = f"fun {vbind} => by rw [hall81_comm x y]"
        elif name == "Medial_SwapL":
            proof = f"fun {vbind} => by rw [hall81_comm x y]"
        elif name == "Medial_SwapR":
            proof = f"fun {vbind} => by rw [hall81_comm z w]"
        elif name == "RightRet_Y":
            proof = f"fun {vbind} => by rw [hall81_comm (hall81Op x y) x, hall81_invol x y]"
        elif name == "RightAbsorb_X":
            proof = f"fun {vbind} => by rw [hall81_comm (hall81Op x y) y, hall81_comm x y, hall81_invol y x]"
        elif name == "LeftRet_Y":
            proof = f"fun {vbind} => by rw [hall81_comm y x, hall81_invol x y]"
        else:
            if name.startswith("LAction_") or name.startswith("Period") or name.startswith("PrePeriod_") or name.startswith("LDiag_") or name.startswith("ProdAction_"):
                proof = f"fun {vbind} => by simp only [hall81_invol, hall81_idem]"
            else:
                raise ValueError(f"Add symbolic Hall81 proof for law {i} ({name}: {lhs} = {rhs})")
        lines.append(f"theorem hall81_holds_{i} : Law_{i} Hall81Elem hall81Op := {proof}")

    lines.append("")
    for j_str, cex in sorted(refutes_cex.items(), key=lambda kv: int(kv[0])):
        j = int(j_str)
        lw = laws[j]
        args = []
        for v in lw["vars"]:
            vec = cex[VAR_INDEX[v]]
            args.append(f"({vec[0]}, {vec[1]}, {vec[2]}, {vec[3]})")
        args_s = " ".join(args)
        lines.append(f"theorem hall81_refutes_{j} : ¬ Law_{j} Hall81Elem hall81Op :=")
        lines.append(f"  fun h => absurd (h {args_s}) (by decide)")

    lines.append("")
    lines.append("end SimplexLaver.LDAtlas")
    lines.append("")
    (OUT_DIR / "Hall81.lean").write_text("\n".join(lines), encoding="utf-8")


def write_models_and_certs(atlas: dict) -> list[str]:
    laws = atlas["laws"]
    M = atlas["total_laws"]
    mat = atlas["matrix"]
    witnesses = atlas["finite_witnesses"]

    # Determine ONLY the (w, i) holds and (w, j) refutes pairs actually referenced by `matrix`
    needed_holds: set[tuple[int, int]] = set()
    needed_refutes: set[tuple[int, int]] = set()
    for i in range(M):
        for j in range(M):
            if i == j:
                continue
            t, v = mat[i][j]
            if t == 1:
                needed_holds.add((v, i))
                needed_refutes.add((v, j))

    # 1. Write Models.lean (all finite witness operations + IsLD proofs)
    mlines = [
        "module",
        "-- SPDX-License-Identifier: Apache-2.0",
        "-- Copyright (c) 2026 Alexander Stephen Donahue",
        "",
        "public import SimplexLaver.LDAtlas.Laws",
        "",
        "/-!",
        f"# Minimal Finite Exotic LD-Witness Models (`{len(witnesses)}` Verified Algebras)",
        "",
        "Each finite countermodel `(Fin n, witOp_w)` is kernel-certified to satisfy `IsLD`.",
        "-/",
        "",
        "@[expose] public section",
        "",
        "namespace SimplexLaver.LDAtlas",
        "",
        "open SimplexLaver",
        "",
    ]
    for w in witnesses:
        wid = w["wid"]
        n = w["n"]
        T = w["table"]
        mlines.append(f"/-- Witness {wid} (`{w['name']}`, order `{n}`). -/")
        mlines.append(f"def witOp_{wid} (a b : Fin {n}) : Fin {n} :=")
        mlines.append(f"  match a.val * {n} + b.val with")
        for idx, val in enumerate(T):
            if idx < len(T) - 1:
                mlines.append(f"  | {idx} => ⟨{val}, by decide⟩")
            else:
                mlines.append(f"  | _ => ⟨{val}, by decide⟩")
        mlines.append(f"theorem witIsLD_{wid} : IsLD witOp_{wid} := by unfold IsLD; decide")
        mlines.append("")
    mlines.append("end SimplexLaver.LDAtlas")
    mlines.append("")
    (OUT_DIR / "Models.lean").write_text("\n".join(mlines), encoding="utf-8")

    # 2. Write sharded ModelsCerts{k}.lean (~500 theorems per file)
    cert_entries: list[str] = []
    for wid, i in sorted(needed_holds):
        n = witnesses[wid]["n"]
        cert_entries.append(f"theorem witHolds_{wid}_{i} : Law_{i} (Fin {n}) witOp_{wid} := by unfold Law_{i}; decide")
    for wid, j in sorted(needed_refutes):
        n = witnesses[wid]["n"]
        cex = witnesses[wid]["refutes_cex"][str(j)]
        lw = laws[j]
        args = " ".join(f"⟨{cex[VAR_INDEX[v]]}, by decide⟩" for v in lw["vars"])
        cert_entries.append(
            f"theorem witRefutes_{wid}_{j} : ¬ Law_{j} (Fin {n}) witOp_{wid} := fun h => absurd (h {args}) (by decide)"
        )

    chunk_sz = 500
    cert_mods = []
    for k in range(0, len(cert_entries), chunk_sz):
        idx = k // chunk_sz
        mod_name = f"ModelsCerts{idx}"
        cert_mods.append(mod_name)
        clines = [
            "module",
            "-- SPDX-License-Identifier: Apache-2.0",
            "-- Copyright (c) 2026 Alexander Stephen Donahue",
            "",
            "public import SimplexLaver.LDAtlas.Models",
            "",
            "@[expose] public section",
            "namespace SimplexLaver.LDAtlas",
            "",
        ]
        clines.extend(cert_entries[k : k + chunk_sz])
        clines.extend(["", "end SimplexLaver.LDAtlas", ""])
        (OUT_DIR / f"{mod_name}.lean").write_text("\n".join(clines), encoding="utf-8")
    return cert_mods


def write_direct_proofs(atlas: dict) -> list[str]:
    laws = atlas["laws"]
    direct = atlas["direct_proofs"]
    chunk_sz = 450
    direct_mods = []
    for k in range(0, len(direct), chunk_sz):
        idx = k // chunk_sz
        mod_name = f"Direct{idx:02d}"
        direct_mods.append(mod_name)
        dlines = [
            "module",
            "-- SPDX-License-Identifier: Apache-2.0",
            "-- Copyright (c) 2026 Alexander Stephen Donahue",
            "",
            "public import SimplexLaver.LDAtlas.Laws",
            "",
            "/-!",
            f"# Direct C++20-Synthesized Equational Rewrite Proofs — Shard {idx:02d}",
            "-/",
            "",
            "@[expose] public section",
            "namespace SimplexLaver.LDAtlas",
            "open SimplexLaver",
            "",
        ]
        for dp in direct[k : k + chunk_sz]:
            u = dp["from"]
            v = dp["to"]
            hyp_vars = laws[u]["vars"]
            tgt_vars = laws[v]["vars"]
            steps = dp["steps"]
            if not steps:
                term = "rfl"
            else:
                terms = [step_to_lean_term(st, hyp_vars) for st in steps]
                term = terms[0]
                for t in terms[1:]:
                    term = f"({term}.trans {t})"
            tv_s = " ".join(tgt_vars)
            op_b = "op" if "op " in term else "_op"
            hld_b = "hld" if "hld " in term else "_hld"
            h_b = "h" if ("(h " in term) else "_h"
            dlines.append(
                f"theorem direct_{u}_{v} : ImpliesLD Law_{u} Law_{v} := fun _ {op_b} {hld_b} {h_b} {tv_s} => {term}"
            )
        dlines.extend(["", "end SimplexLaver.LDAtlas", ""])
        (OUT_DIR / f"{mod_name}.lean").write_text("\n".join(dlines), encoding="utf-8")
    return direct_mods


def write_shards(atlas: dict, cert_mods: list[str], direct_mods: list[str]) -> list[str]:
    SHARD_DIR.mkdir(parents=True, exist_ok=True)
    # Clean stale shard files if M changed
    for old in SHARD_DIR.glob("Shard*.lean"):
        old.unlink()

    M = atlas["total_laws"]
    mat = atlas["matrix"]
    # Build shortest BFS chains for implications
    # matrix[i][j] = [0, next_hop] where next_hop is direct neighbor of i on shortest path to j!
    direct_set = {(dp["from"], dp["to"]) for dp in atlas["direct_proofs"]}

    def imp_chain_term(i: int, j: int) -> str:
        chain = [i]
        cur = i
        seen = {i}
        while cur != j:
            t, nxt = mat[cur][j]
            assert t == 0 and nxt != -1, f"Broken chain {i} -> {j} at {cur}"
            assert (cur, nxt) in direct_set, f"Missing direct edge {cur} -> {nxt}"
            assert nxt not in seen, f"Cycle in chain {i} -> {j}"
            seen.add(nxt)
            chain.append(nxt)
            cur = nxt
        if len(chain) == 2:
            return f"direct_{chain[0]}_{chain[1]}"
        expr = "h"
        for a, b in zip(chain, chain[1:]):
            expr = f"(direct_{a}_{b} α op hld {expr})"
        return f"fun α op hld h => {expr}"

    # Group ~7 source rows per shard (~1,000 theorems per shard, well under 1,200 lines/file)
    rows_per_shard = max(1, 1000 // (M - 1))
    shard_mods = []
    total_thms = 0
    for start_i in range(0, M, rows_per_shard):
        end_i = min(M, start_i + rows_per_shard)
        s_idx = start_i // rows_per_shard
        mod_name = f"Shard{s_idx:02d}"
        shard_mods.append(mod_name)
        slines = [
            "module",
            "-- SPDX-License-Identifier: Apache-2.0",
            "-- Copyright (c) 2026 Alexander Stephen Donahue",
            "",
            "public import SimplexLaver.LDAtlas.Laws",
            "public import SimplexLaver.LDAtlas.Hall81",
            "public import SimplexLaver.LDAtlas.Models",
        ]
        for cm in cert_mods:
            slines.append(f"public import SimplexLaver.LDAtlas.{cm}")
        for dm in direct_mods:
            slines.append(f"public import SimplexLaver.LDAtlas.{dm}")
        slines.extend([
            "",
            "/-!",
            f"# LD-ETP Pairwise Resolution Shard {s_idx:02d} (Source Laws `{start_i} .. {end_i - 1}`)",
            "-/",
            "",
            "@[expose] public section",
            "namespace SimplexLaver.LDAtlas",
            "",
        ])
        for i in range(start_i, end_i):
            for j in range(M):
                if i == j:
                    continue
                t, val = mat[i][j]
                if t == 0:
                    term = imp_chain_term(i, j)
                    slines.append(f"theorem ld_imp_{i}_{j} : ImpliesLD Law_{i} Law_{j} := {term}")
                elif t == 1:
                    slines.append(
                        f"theorem ld_nonimp_{i}_{j} : NotImpliesLD Law_{i} Law_{j} := "
                        f"not_implies_of_model witOp_{val} witIsLD_{val} witHolds_{val}_{i} witRefutes_{val}_{j}"
                    )
                elif t == 2:
                    slines.append(
                        f"theorem ld_nonimp_{i}_{j} : NotImpliesLD Law_{i} Law_{j} := "
                        f"not_implies_of_model hall81Op hall81_isLD hall81_holds_{i} hall81_refutes_{j}"
                    )
                else:
                    raise ValueError(f"Unknown matrix tag {t}")
                total_thms += 1
        slines.extend(["", "end SimplexLaver.LDAtlas", ""])
        (SHARD_DIR / f"{mod_name}.lean").write_text("\n".join(slines), encoding="utf-8")

    assert total_thms == M * (M - 1)
    return shard_mods


def write_master_ldatlas(atlas: dict, cert_mods: list[str], direct_mods: list[str], shard_mods: list[str]) -> None:
    M = atlas["total_laws"]
    imp_cnt = atlas["counts"]["implications"]
    fin_cnt = atlas["counts"]["finite_countermodels"]
    hall_cnt = atlas["counts"]["hall81_countermodels"]
    # Find flagship indices by name
    by_name = {lw["name"]: lw["id"] for lw in atlas["laws"]}
    mat = atlas["matrix"]

    def pair_thm(n1: str, n2: str) -> tuple[str, str]:
        i, j = by_name[n1], by_name[n2]
        t, _ = mat[i][j]
        if t == 0:
            return (f"ImpliesLD Law_{i} Law_{j}", f"ld_imp_{i}_{j}")
        else:
            return (f"NotImpliesLD Law_{i} Law_{j}", f"ld_nonimp_{i}_{j}")

    flagship_pairs = [
        ("Commutative_Shelf", "RightDistributive_BiDist"),
        ("Commutative_Shelf", "Medial_Entropic"),
        ("RightDistributive_BiDist", "Medial_Entropic"),
        ("Associative_YBE_Pentagon", "Medial_Entropic"),
        ("Involutive_Kei", "Idempotent_Spindle"),
        ("Idempotent_Spindle", "Involutive_Kei"),
        ("PrePeriod_1_1_LaverA1", "PrePeriod_1_2_LaverA2"),
        ("PrePeriod_1_2_LaverA2", "PrePeriod_1_4_LaverA3"),
        ("PrePeriod_1_4_LaverA3", "PrePeriod_1_2_LaverA2"),
        ("LeftPermutable_Abelian", "Medial_Entropic"),
    ]

    lines = [
        "module",
        "-- SPDX-License-Identifier: Apache-2.0",
        "-- Copyright (c) 2026 Alexander Stephen Donahue",
        "",
        "public import SimplexLaver.LDAtlas.Laws",
        "public import SimplexLaver.LDAtlas.Hall81",
        "public import SimplexLaver.LDAtlas.Models",
    ]
    for cm in cert_mods:
        lines.append(f"public import SimplexLaver.LDAtlas.{cm}")
    for dm in direct_mods:
        lines.append(f"public import SimplexLaver.LDAtlas.{dm}")
    for sm in shard_mods:
        lines.append(f"public import SimplexLaver.LDAtlas.Shards.{sm}")
    lines.extend([
        "",
        "/-!",
        f"# Complete Self-Distributive Equational Implication Atlas (`M = {M}`, `{M*(M-1)}` Ordered Pairs)",
        "",
        f"Master module aggregating all `{len(shard_mods)}` pairwise resolution shards covering",
        f"100% of the `{M*(M-1)}` ordered pairs (`{imp_cnt}` implications + `{fin_cnt}` finite exotic",
        f"countermodels + `{hall_cnt}` Marshall Hall-81 countermodels, `0` unresolved pairs).",
        "-/",
        "",
        "@[expose] public section",
        "namespace SimplexLaver.LDAtlas",
        "",
        "/-- Flagship LD-ETP structural separations & implications (including Hall-81 non-mediality",
        "    and Laver `A_1 / A_2 / A_3` pre-periodicity hierarchy). -/",
        "theorem ld_atlas_flagship_highlights :",
    ])
    props = []
    terms = []
    for n1, n2 in flagship_pairs:
        p, t = pair_thm(n1, n2)
        props.append(p)
        terms.append(t)
    lines.append("    " + " ∧\n    ".join(props) + " :=")
    lines.append("  ⟨" + ", ".join(terms) + "⟩")
    lines.extend(["", "end SimplexLaver.LDAtlas", ""])
    (ROOT / "lean" / "SimplexLaver" / "LDAtlas.lean").write_text("\n".join(lines), encoding="utf-8")


def main() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    # Clean stale ModelsCerts / Direct files
    for pat in ("ModelsCerts*.lean", "Direct*.lean"):
        for old in OUT_DIR.glob(pat):
            old.unlink()

    with open(ATLAS_JSON, encoding="utf-8") as f:
        atlas = json.load(f)

    M = atlas["total_laws"]
    assert atlas["unresolved_pairs"] == 0, "Atlas must have 0 unresolved pairs!"
    write_laws_lean(atlas["laws"])
    write_hall81_lean(atlas)
    cert_mods = write_models_and_certs(atlas)
    direct_mods = write_direct_proofs(atlas)
    shard_mods = write_shards(atlas, cert_mods, direct_mods)
    write_master_ldatlas(atlas, cert_mods, direct_mods, shard_mods)
    print(
        f"Generated Lean 4 LD-ETP Atlas: M={M} laws, {M*(M-1)} pairwise theorems across "
        f"{len(shard_mods)} shards + {len(atlas['direct_proofs'])} direct proofs + "
        f"{len(cert_mods)} witness cert modules + Hall81!"
    )


if __name__ == "__main__":
    main()
