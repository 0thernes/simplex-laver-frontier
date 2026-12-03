#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Generate 4 publication-grade Okabe-Ito colorblind-safe vector PDF + PNG figures for paper/main.tex."""
from __future__ import annotations

import json
import sys
from collections import Counter
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = ROOT / "data"
RESULTS_DIR = ROOT / "results"
FIG_DIR = ROOT / "paper" / "figures"
FIG_DIR.mkdir(parents=True, exist_ok=True)

# Okabe-Ito colorblind-safe palette
OI = {
    "black": "#000000",
    "orange": "#E69F00",
    "sky": "#56B4E9",
    "green": "#009E73",
    "yellow": "#F0E442",
    "blue": "#0072B2",
    "vermillion": "#D55E00",
    "purple": "#CC79A7",
    "grey": "#777777",
}

plt.rcParams.update({
    "font.family": "serif",
    "font.size": 9.5,
    "axes.titlesize": 10.5,
    "axes.labelsize": 9.5,
    "xtick.labelsize": 8.5,
    "ytick.labelsize": 8.5,
    "legend.fontsize": 8.2,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "figure.dpi": 200,
    "savefig.bbox": "tight",
    "savefig.pad_inches": 0.08,
})


def save_fig(fig: plt.Figure, stem: str) -> None:
    fig.savefig(FIG_DIR / f"{stem}.pdf")
    fig.savefig(FIG_DIR / f"{stem}.png", dpi=260)
    plt.close(fig)
    print(f"Saved {FIG_DIR / stem}.pdf & .png")


def fig1_ld_etp_atlas() -> None:
    atlas = json.loads((DATA_DIR / "ld_etp_atlas.json").read_text(encoding="utf-8"))
    M = atlas["total_laws"]
    mat = atlas["matrix"]
    # Order laws by descending out-degree of implications (strongest laws top-left, weakest bottom-right)
    out_deg = [sum(1 for j in range(M) if j != i and mat[i][j][0] == 0) for i in range(M)]
    order = sorted(range(M), key=lambda i: (-out_deg[i], i))

    # Build RGB image: 0=implication (blue), 1=finite cex (light sky), 2=Hall-81 cex (vermillion), diag=white
    rgb = np.ones((M, M, 3), dtype=float)
    c_imp = np.array([0.0, 0.447, 0.698])       # #0072B2
    c_fin = np.array([0.85, 0.93, 0.98])        # soft sky tint
    c_hall = np.array([0.835, 0.369, 0.0])      # #D55E00
    c_diag = np.array([0.15, 0.15, 0.15])
    for r, i in enumerate(order):
        for c, j in enumerate(order):
            if i == j:
                rgb[r, c] = c_diag
            else:
                t = mat[i][j][0]
                if t == 0:
                    rgb[r, c] = c_imp
                elif t == 1:
                    rgb[r, c] = c_fin
                else:
                    rgb[r, c] = c_hall

    # Witness order distribution
    w_orders = Counter(w["n"] for w in atlas["finite_witnesses"])
    orders_x = sorted(w_orders.keys())
    counts_y = [w_orders[k] for k in orders_x]
    # Add Hall-81 at end
    labels_x = [str(k) for k in orders_x] + ["81\n(Hall)"]
    counts_all = counts_y + [1]
    colors_bar = [OI["blue"]] * len(orders_x) + [OI["vermillion"]]

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(9.6, 3.85), gridspec_kw={"width_ratios": [1.12, 1.0]})
    ax1.imshow(rgb, interpolation="nearest", aspect="equal")
    ax1.set_title(f"(a) LD-ETP Matrix ($M={M}$, $0$ Unresolved)")
    ax1.set_xlabel("Target Law Index (sorted by deductive strength)")
    ax1.set_ylabel("Hypothesis Law Index")
    ax1.spines["top"].set_visible(True)
    ax1.spines["right"].set_visible(True)
    handles = [
        mpatches.Patch(color=c_imp, label=f"Implication ({atlas['counts']['implications']:,})"),
        mpatches.Patch(color=c_fin, label=f"Finite LD Cex ({atlas['counts']['finite_countermodels']:,})"),
        mpatches.Patch(color=c_hall, label=f"Hall-81 Cex ({atlas['counts']['hall81_countermodels']})"),
    ]
    ax1.legend(handles=handles, loc="lower left", frameon=True, framealpha=0.92, fontsize=7.8)

    xs = np.arange(len(labels_x))
    bars = ax2.bar(xs, counts_all, color=colors_bar, edgecolor="#222222", linewidth=0.6, width=0.68)
    for b, val in zip(bars, counts_all):
        ax2.text(b.get_x() + b.get_width() / 2, val + 0.35, str(val), ha="center", va="bottom", fontsize=8.2)
    ax2.set_xticks(xs)
    ax2.set_xticklabels(labels_x)
    ax2.set_ylim(0, max(counts_all) + 3.2)
    ax2.set_xlabel("Minimal Separating LD-Algebra Order $|X|$")
    ax2.set_ylabel("Number of Distinct Witness Models Used")
    ax2.set_title("(b) Minimal Witness Order Spectrum (42 Finite + Hall-81)")
    ax2.grid(axis="y", linestyle=":", alpha=0.45)

    fig.tight_layout(w_pad=2.5)
    save_fig(fig, "fig1_ld_etp_atlas")


def fig2_laver_tower_rigidity() -> None:
    # Exact periods A_0..A_14 (A_0..A_9 Lean-certified; A_10..A_14 Rust/C11-verified)
    ns = list(range(15))
    periods = [1, 1, 2, 4, 4, 8, 8, 8, 8, 16, 16, 16, 16, 16, 16]
    # Compute all 511 row periods of A_9 for panel (b)
    M9 = 512
    rows: dict[int, list[int]] = {}
    for a in range(M9 - 1, 0, -1):
        r = [a + 1]
        cur = a + 1
        while cur < M9:
            rc = rows[cur]
            cur = rc[a % len(rc)]
            r.append(cur)
        rows[a] = r
    row_idx = np.arange(1, M9)
    row_per = np.array([len(rows[a]) for a in row_idx])

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(9.4, 3.6))

    # Panel (a): Step plot of OEIS A098820 periods
    ax1.step(ns[:10], periods[:10], where="post", color=OI["blue"], linewidth=2.0, label="Lean 4 kernel-certified ($A_0 \\dots A_9$)")
    ax1.step(ns[9:], periods[9:], where="post", color=OI["orange"], linewidth=2.0, linestyle="--", label="Rust / C11 verified ($A_{10} \\dots A_{14}$)")
    ax1.scatter(ns[:10], periods[:10], color=OI["blue"], s=32, zorder=5)
    ax1.scatter(ns[10:], periods[10:], color=OI["orange"], s=32, marker="s", zorder=5)
    # Mark midpoint-trap jumps at m -> m+1 for m = 1, 2, 4, 8
    for m, p_new in [(1, 2), (2, 4), (4, 8), (8, 16)]:
        ax1.annotate(
            f"$m={m}$",
            xy=(m + 1, p_new),
            xytext=(m + 0.55, p_new * 1.28),
            fontsize=7.8,
            color=OI["vermillion"],
            arrowprops={"arrowstyle": "->", "color": OI["vermillion"], "lw": 0.9},
        )
    ax1.set_yscale("log", base=2)
    ax1.set_yticks([1, 2, 4, 8, 16, 32])
    ax1.set_yticklabels(["1", "2", "4", "8", "16", "32"])
    ax1.set_ylim(0.75, 42)
    ax1.set_xlim(-0.4, 14.5)
    ax1.axhline(32, color=OI["grey"], linestyle=":", linewidth=1.0)
    ax1.text(0.2, 33.5, "Next jump $p=32$: Dougherty (1993) $n > A_9(A_8(A_8(254)))$", fontsize=7.4, color=OI["grey"])
    ax1.set_xlabel("Dyadic Index $n$ (Table Size $2^n$)")
    ax1.set_ylabel("Row-1 Period $p(A_n)$ (OEIS A098820)")
    ax1.set_title("(a) Laver Period Ladder & Midpoint-Trap Jumps")
    ax1.legend(loc="lower right", frameon=True, fontsize=7.8)
    ax1.grid(True, linestyle=":", alpha=0.4)

    # Panel (b): Complete row-period spectrum across ALL 511 rows of A_9 (including dyadic spikes p=32..256!)
    low_mask = row_per <= 16
    hi_mask = row_per >= 32
    color_map = {1: OI["grey"], 2: OI["sky"], 4: OI["green"], 8: OI["blue"], 16: OI["vermillion"]}
    for pval in [1, 2, 4, 8, 16]:
        mask = row_per == pval
        n_rows = int(mask.sum())
        lbl = f"$p={pval}$ ({n_rows} {'row' if n_rows == 1 else 'rows'})"
        ax2.scatter(row_idx[mask], row_per[mask], s=11, color=color_map[pval], label=lbl, alpha=0.88)
    ax2.scatter(row_idx[hi_mask], row_per[hi_mask], s=22, marker="^", color=OI["purple"],
                label=f"$p \\in \\{{32..256\\}}$ ({int(hi_mask.sum())} rows)", zorder=6)
    assert int(low_mask.sum() + hi_mask.sum()) == 511
    for a_sp, p_sp in [(256, 256), (384, 128), (448, 64)]:
        ax2.annotate(f"$({a_sp},{p_sp})$", xy=(a_sp, p_sp), xytext=(a_sp + 14, p_sp * 1.18),
                     fontsize=7.3, color="#6b2e52", arrowprops={"arrowstyle": "->", "color": OI["purple"], "lw": 0.8})
    ax2.set_yscale("log", base=2)
    ax2.set_yticks([1, 2, 4, 8, 16, 32, 64, 128, 256])
    ax2.set_yticklabels(["1", "2", "4", "8", "16", "32", "64", "128", "256"])
    ax2.set_ylim(0.55, 620)
    ax2.set_xlim(0, 535)
    ax2.set_xlabel("Row Index $a \\in \\{1, \\dots, 511\\}$ in Certified $A_9$")
    ax2.set_ylabel("Row Period $p_9(a)$ (all $511$ rows)")
    ax2.set_title("(b) Complete Dyadic Row-Period Spectrum of $A_9$")
    ax2.legend(loc="lower left", ncol=2, frameon=True, framealpha=0.94, fontsize=7.0, markerscale=1.2)
    ax2.grid(True, linestyle=":", alpha=0.4)

    fig.tight_layout(w_pad=1.8)
    save_fig(fig, "fig2_laver_tower_rigidity")


def fig3_pentagon_order3_erratum() -> None:
    # Exact subclass counts certified in PentagonOrder3Cert.lean + C11 + Rust + Python
    cats = ["All\nPentagon", "Braided\nYBE", "Idempotent", "Constant\nYBE", "Bijective", "Involutive"]
    non_iso = [198, 83, 71, 63, 3, 1]
    labeled = [1115, 449, 380, 335, 7, 1]

    # Exact Burnside fixed-point breakdown for S_3
    perm_labels = ["$\\mathrm{id}$\n(1 elem)", "Transpositions\n(3 elems)", "3-cycles\n(2 elems)"]
    fix_vals = [1115, 23, 2]
    contrib = [1115, 3 * 23, 2 * 2]

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(9.4, 3.6), gridspec_kw={"width_ratios": [1.3, 0.9]})

    xs = np.arange(len(cats))
    w = 0.37
    b1 = ax1.bar(xs - w / 2, non_iso, width=w, color=OI["blue"], edgecolor="#222222", linewidth=0.6, label="Non-isomorphic ($S_3$-classes)")
    b2 = ax1.bar(xs + w / 2, labeled, width=w, color=OI["sky"], edgecolor="#222222", linewidth=0.6, label="Labeled solutions")
    for b, val in zip(b1, non_iso):
        ax1.text(b.get_x() + b.get_width() / 2, val * 1.07 + 0.15, str(val), ha="center", va="bottom", fontsize=7.8, fontweight="bold", color=OI["blue"])
    for b, val in zip(b2, labeled):
        ax1.text(b.get_x() + b.get_width() / 2, val * 1.07 + 0.15, str(val), ha="center", va="bottom", fontsize=7.8, color="#1a4e73")
    ax1.set_yscale("log")
    ax1.set_ylim(0.6, 2600)
    ax1.set_xticks(xs)
    ax1.set_xticklabels(cats)
    ax1.set_ylabel("Exact Solution Count (log scale)")
    ax1.set_title("(a) Order-3 Pentagon Subclass Spectrum (Lean-Certified)")
    ax1.legend(loc="upper right", frameon=True, fontsize=7.8)
    ax1.grid(axis="y", linestyle=":", alpha=0.45)

    # Panel (b): Burnside count vs Mazzotta cited 202
    comp_labels = ["Lean 4 / C11 /\nRust / Burnside", "Mazzotta (2020,\n2025) Cited"]
    comp_vals = [198, 202]
    comp_cols = [OI["green"], OI["vermillion"]]
    bars = ax2.bar([0, 1], comp_vals, width=0.52, color=comp_cols, edgecolor="#222222", linewidth=0.7)
    for b, v in zip(bars, comp_vals):
        ax2.text(b.get_x() + b.get_width() / 2, v + 0.5, str(v), ha="center", va="bottom", fontsize=9.5, fontweight="bold")
    ax2.set_ylim(188, 207)
    ax2.set_xticks([0, 1])
    ax2.set_xticklabels(comp_labels)
    ax2.set_ylabel("Non-Isomorphic Order-3 Solutions")
    ax2.set_title("(b) Literature Erratum ($\\Delta = -4$ Classes)")
    ax2.annotate(
        "Burnside exact:\n$(1115 + 3{\\cdot}23 + 2{\\cdot}2)/6 = 198$\n(all $3^{18}$ maps checked)",
        xy=(0, 198),
        xytext=(0.12, 191.2),
        fontsize=7.7,
        bbox={"boxstyle": "round,pad=0.35", "fc": "#f7f9fc", "ec": OI["green"], "lw": 0.9},
    )
    ax2.grid(axis="y", linestyle=":", alpha=0.45)

    fig.tight_layout(w_pad=2.0)
    save_fig(fig, "fig3_pentagon_order3_erratum")


def fig4_quantum_entanglement_barrier() -> None:
    ds = np.arange(2, 17, dtype=float)
    rack_ceil = np.where(ds == 2, 0.0, ds * (ds - 1) / (ds + 1) ** 2)
    haar_avg = (ds - 1) ** 2 / (ds ** 2 + 1)
    ame_ceil = (ds - 1) / (ds + 1)

    fig, ax = plt.subplots(figsize=(7.6, 4.1))
    ax.fill_between(ds, 0, rack_ceil, color=OI["sky"], alpha=0.14, label="Achievable by finite rack/quandle YBE gates")
    ax.fill_between(ds, rack_ceil, haar_avg, color=OI["vermillion"], alpha=0.10, label="Universal Sub-Haar Rack Barrier (forbidden for all racks)")

    ax.plot(ds, ame_ceil, color=OI["vermillion"], linewidth=2.0, linestyle="-", label="2-Unitary $\\mathrm{AME}(4,d)$ ceiling $(d-1)/(d+1)$")
    ax.plot(ds, haar_avg, color=OI["black"], linewidth=1.6, linestyle="--", label="Haar-random average $(d-1)^2/(d^2+1)$")
    ax.plot(ds, rack_ceil, color=OI["blue"], linewidth=2.0, linestyle="-", label="Latin rack ceiling $d(d-1)/(d+1)^2$ ($0$ at $d=2$)")

    # Certified points
    ax.scatter([2, 3], [1 / 3, 1 / 2], color=OI["vermillion"], marker="x", s=70, linewidths=2.0, zorder=6, label="No 2-unitary YBE ($d=2$: no OLS; $d=3$: $0/72$ OLS)")
    ax.scatter([4], [12 / 25], color=OI["green"], marker="s", s=65, edgecolor="#111111", zorder=7, label="Tetrahedral quandle $Q_4$: $e_p = 12/25 = 0.48$ (Lean + Moonlab)")
    ax.scatter([4, 16], [3 / 5, 15 / 17], color=OI["orange"], marker="*", s=155, edgecolor="#111111", linewidth=0.7, zorder=8, label="Frobenius $R_{\\mathrm{Frob}}^{(m)}$ ($d=4^m$): $3/5$, $15/17$ (Lean + Moonlab)")

    ax.annotate("$Q_4$ ($12/25 = 0.48$)\nMoonlab: $0.480000$", xy=(4, 0.48), xytext=(5.1, 0.30),
                fontsize=7.9, color=OI["green"], arrowprops={"arrowstyle": "->", "color": OI["green"], "lw": 1.0})
    ax.annotate("$R_{\\mathrm{Frob}}^{(1)}$ ($3/5 = 0.60$)\nMoonlab: $0.600000$", xy=(4, 0.60), xytext=(2.25, 0.77),
                fontsize=7.9, color="#a66300", arrowprops={"arrowstyle": "->", "color": OI["orange"], "lw": 1.0})
    ax.annotate("$R_{\\mathrm{Frob}}^{(2)}$ ($15/17 \\approx 0.882$)", xy=(16, 15 / 17), xytext=(10.2, 0.92),
                fontsize=7.9, color="#a66300", arrowprops={"arrowstyle": "->", "color": OI["orange"], "lw": 1.0})

    ax.set_xlim(1.6, 16.6)
    ax.set_ylim(-0.03, 0.98)
    ax.set_xticks([2, 3, 4, 6, 8, 10, 12, 14, 16])
    ax.set_xlabel("Local Hilbert-Space Dimension $d$")
    ax.set_ylabel("Zanardi Entangling Power $e_p(U)$")
    ax.set_title("Sub-Haar Rack Entanglement Barrier vs. Frobenius 2-Unitary $\\mathrm{AME}(4,4^m)$ YBE Gates")
    ax.legend(loc="lower right", frameon=True, framealpha=0.94, fontsize=7.6)
    ax.grid(True, linestyle=":", alpha=0.45)

    fig.tight_layout()
    save_fig(fig, "fig4_quantum_entanglement_barrier")


def gen_social_preview() -> None:
    """Generate 1280x640 crisp social preview banner (Build Standard A26)."""
    media_dir = ROOT / "docs" / "media"
    media_dir.mkdir(parents=True, exist_ok=True)
    fig = plt.figure(figsize=(12.8, 6.4), dpi=100, facecolor="#0b1324")
    ax = fig.add_axes([0, 0, 1, 1], facecolor="#0b1324")
    ax.axis("off")
    ax.text(0.05, 0.83, "0thernes · Formal Mathematics & Quantum Algebra", color="#56B4E9", fontsize=15, fontweight="bold", family="sans-serif")
    ax.text(0.05, 0.67, "The Self-Distributive & Higher-Simplex Frontier", color="#ffffff", fontsize=30, fontweight="bold", family="serif")
    ax.text(0.05, 0.56, "28,700 Lean 4.35.0 Theorems · 6 Independent Kernels · ASM/C11/C++20/Rust/Zig/Moonlab WASM", color="#cfd8ea", fontsize=14.5, family="sans-serif")
    cards = [
        ("24,806", "LD-ETP Pairs\n(M=158, 0 Open)", "#0072B2"),
        ("2^n Only", "Laver Rigidity +\nA0..A9 & I3 Red.", "#009E73"),
        ("198 / 1,115", "Order-3 Pentagon\n(202->198 Erratum)", "#E69F00"),
        ("AME(4, 4^m)", "Sub-Haar Barrier &\nFrobenius 2U YBE", "#D55E00"),
    ]
    for idx, (big, sub, col) in enumerate(cards):
        x0 = 0.05 + idx * 0.232
        rect = mpatches.FancyBboxPatch((x0, 0.16), 0.195, 0.30, boxstyle="round,pad=0.008,rounding_size=0.02",
                                       facecolor="#13203b", edgecolor=col, linewidth=2.2)
        ax.add_patch(rect)
        ax.text(x0 + 0.0975, 0.35, big, color=col, fontsize=21, fontweight="bold", ha="center", va="center", family="sans-serif")
        ax.text(x0 + 0.0975, 0.23, sub, color="#e6edf7", fontsize=12.0, ha="center", va="center", family="sans-serif")
    ax.text(0.05, 0.06, "Alexander Stephen Donahue · ORCID 0009-0006-8168-9648 · Apache-2.0 / CC-BY-4.0 · Not Peer Reviewed", color="#8da2c0", fontsize=11.5, family="sans-serif")
    fig.savefig(media_dir / "social-preview.png", dpi=100, facecolor="#0b1324")
    plt.close(fig)
    print(f"Saved {media_dir / 'social-preview.png'}")


def main() -> None:
    fig1_ld_etp_atlas()
    fig2_laver_tower_rigidity()
    fig3_pentagon_order3_erratum()
    fig4_quantum_entanglement_barrier()
    gen_social_preview()
    print("All 4 vector PDF + PNG figures + social preview generated cleanly.")


if __name__ == "__main__":
    main()
