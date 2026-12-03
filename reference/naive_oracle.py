# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Unoptimized naive exact-integer reference oracle (Build Standard B12).

Independently verifies Left Self-Distributivity, Laver tables, set-theoretic
Yang-Baxter / Pentagon / Zamolodchikov Tetrahedron equations, Orthogonal Latin
Squares, and exact rational Zanardi entangling power with strict bool rejection.
"""

from __future__ import annotations

from fractions import Fraction
import itertools
from typing import Callable, Iterable, Sequence


def _check_strict_int(val: object, name: str) -> int:
    if isinstance(val, bool) or not isinstance(val, int):
        raise TypeError(f"{name} must be a strict int (not bool or {type(val).__name__})")
    return val


def is_ld_naive(n: int, table: Sequence[Sequence[int]]) -> bool:
    """Naive O(n^3) exact Left Self-Distributivity check."""
    n = _check_strict_int(n, "n")
    if n < 0:
        raise ValueError("n must be non-negative")
    if len(table) != n:
        raise ValueError("table row count mismatch")
    for row in table:
        if len(row) != n:
            raise ValueError("table column count mismatch")
        for v in row:
            iv = _check_strict_int(v, "entry")
            if iv < 0 or iv >= n:
                return False
    for a in range(n):
        for b in range(n):
            ab = table[a][b]
            for c in range(n):
                if table[a][table[b][c]] != table[ab][table[a][c]]:
                    return False
    return True


def compute_laver_naive(n: int) -> list[list[int]]:
    """Naive 0-indexed Laver table A_n on {0, ..., 2^n - 1}."""
    n = _check_strict_int(n, "n")
    if n < 0 or n > 12:
        raise ValueError("n must be in 0..12 for naive full-table builder")
    cap = 1 << n
    t = [[0] * cap for _ in range(cap)]
    for b in range(cap):
        t[cap - 1][b] = b
    for a in range(cap - 2, -1, -1):
        t[a][0] = a + 1
        for b in range(cap - 1):
            t[a][b + 1] = t[t[a][b]][a + 1]
    return t


def laver_row1_period_naive(n: int) -> int:
    """Exact 1-based period of the first row of Laver table A_n."""
    t = compute_laver_naive(n)
    cap = 1 << n
    row0 = t[0]
    for p in range(1, cap + 1):
        if cap % p == 0 and all(row0[i] == row0[i % p] for i in range(cap)):
            return p
    raise RuntimeError("unreachable")


def is_const_ybe_naive(d: int, f: Sequence[Sequence[int]], g: Sequence[Sequence[int]]) -> bool:
    """Naive O(d^3) Constant Yang-Baxter check: r_12 r_13 r_23 = r_23 r_13 r_12."""
    d = _check_strict_int(d, "d")
    for x in range(d):
        for y in range(d):
            a1, b1 = f[x][y], g[x][y]
            for z in range(d):
                y1, z1 = f[y][z], g[y][z]
                x1, z2 = f[x][z1], g[x][z1]
                x2, y2 = f[x1][y1], g[x1][y1]
                a2, c1 = f[a1][z], g[a1][z]
                b2, c2 = f[b1][c1], g[b1][c1]
                if (x2, y2, z2) != (a2, b2, c2):
                    return False
    return True


def is_braid_ybe_naive(d: int, f: Sequence[Sequence[int]], g: Sequence[Sequence[int]]) -> bool:
    """Naive O(d^3) Braided Yang-Baxter check: R_12 R_23 R_12 = R_23 R_12 R_23."""
    d = _check_strict_int(d, "d")
    for x in range(d):
        for y in range(d):
            a, b = f[x][y], g[x][y]
            for z in range(d):
                c, e = f[b][z], g[b][z]
                u, v = f[a][c], g[a][c]
                b1, c1 = f[y][z], g[y][z]
                a1, b2 = f[x][b1], g[x][b1]
                b3, c2 = f[b2][c1], g[b2][c1]
                if (u, v, e) != (a1, b3, c2):
                    return False
    return True


def is_pentagon_naive(d: int, f: Sequence[Sequence[int]], g: Sequence[Sequence[int]]) -> bool:
    """Naive O(d^3) Pentagon check: S_12 S_13 S_23 = S_23 S_12."""
    d = _check_strict_int(d, "d")
    for x in range(d):
        for y in range(d):
            xy_f, xy_g = f[x][y], g[x][y]
            for z in range(d):
                yz_f, yz_g = f[y][z], g[y][z]
                x1, z2 = f[x][yz_g], g[x][yz_g]
                x2, y2 = f[x1][yz_f], g[x1][yz_f]
                b2, c2 = f[xy_g][z], g[xy_g][z]
                if (x2, y2, z2) != (xy_f, b2, c2):
                    return False
    return True


def is_tetra2_naive(mapping: Sequence[int]) -> bool:
    """Naive 64-state Zamolodchikov Tetrahedron check on {0,1}^3."""
    if len(mapping) != 8:
        raise ValueError("mapping must have length 8")
    for v in mapping:
        iv = _check_strict_int(v, "entry")
        if iv < 0 or iv >= 8:
            return False
    for s in range(64):
        bits = [(s >> (5 - i)) & 1 for i in range(6)]
        # LHS: T356 -> T246 -> T145 -> T123
        a = list(bits)
        for i, j, k in [(2, 4, 5), (1, 3, 5), (0, 3, 4), (0, 1, 2)]:
            v = mapping[(a[i] << 2) | (a[j] << 1) | a[k]]
            a[i], a[j], a[k] = (v >> 2) & 1, (v >> 1) & 1, v & 1
        # RHS: T123 -> T145 -> T246 -> T356
        b = list(bits)
        for i, j, k in [(0, 1, 2), (0, 3, 4), (1, 3, 5), (2, 4, 5)]:
            v = mapping[(b[i] << 2) | (b[j] << 1) | b[k]]
            b[i], b[j], b[k] = (v >> 2) & 1, (v >> 1) & 1, v & 1
        if a != b:
            return False
    return True


def exact_entangling_power_perm(
    d: int, f: Sequence[Sequence[int]], g: Sequence[Sequence[int]]
) -> tuple[Fraction, tuple[int, int, int, int]]:
    """Exact rational Zanardi linear-entropy entangling power of a bijective permutation gate."""
    d = _check_strict_int(d, "d")
    if d <= 0:
        raise ValueError("d must be positive")
    pairs = {(f[a][b], g[a][b]) for a in range(d) for b in range(d)}
    if len(pairs) != d * d:
        raise ValueError("permutation map (f, g) is not bijective")
    c0 = c1 = c2 = c3 = 0
    for a in range(d):
        for b in range(d):
            fab, gab = f[a][b], g[a][b]
            for c in range(d):
                for e in range(d):
                    fce, gce = f[c][e], g[c][e]
                    if fab == fce:
                        c0 += 1
                    fcb, gcb = f[c][b], g[c][b]
                    fae, gae = f[a][e], g[a][e]
                    if (fae, gcb, fcb, gae) == (fab, gab, fce, gce):
                        c1 += 1
                    if (fcb, gae, fae, gcb) == (fab, gab, fce, gce):
                        c2 += 1
                    if gab == gce:
                        c3 += 1
    avg_purity = Fraction(c0 + c1 + c2 + c3, (d * (d + 1)) ** 2)
    return Fraction(1) - avg_purity, (c0, c1, c2, c3)


def rack_entangling_power_formula(d: int, op: Sequence[Sequence[int]]) -> Fraction:
    """Exact closed-form rational entangling power (d^4 - sum eq(L_a, L_c)^2) / (d^2 (d+1)^2)."""
    d = _check_strict_int(d, "d")
    if d <= 0:
        raise ValueError("d must be positive")
    c2 = sum(
        sum(1 for b in range(d) if op[a][b] == op[c][b]) ** 2
        for a in range(d)
        for c in range(d)
    )
    return Fraction(d**4 - c2, (d * (d + 1)) ** 2)


def frobenius_f4_2unitary_ybe(m: int) -> tuple[int, Callable[[int, int], tuple[int, int]]]:
    """Constructive Frobenius-twisted F_4^m 2-unitary involutive Braided YBE gate of order d = 4^m."""
    m = _check_strict_int(m, "m")
    if m < 1:
        raise ValueError("m must be >= 1")
    mul_w = (0, 2, 3, 1)
    mul_w2 = (0, 3, 1, 2)
    frob = (0, 1, 3, 2)

    def apply_digitwise(val: int, tbl: tuple[int, int, int, int]) -> int:
        out = 0
        for k in range(m):
            dig = (val >> (2 * k)) & 3
            out |= tbl[dig] << (2 * k)
        return out

    def gate(x: int, y: int) -> tuple[int, int]:
        u = apply_digitwise(x, mul_w) ^ apply_digitwise(y, frob)
        v = apply_digitwise(apply_digitwise(x, frob), mul_w2) ^ apply_digitwise(y, mul_w2)
        return u, v

    return 1 << (2 * m), gate
