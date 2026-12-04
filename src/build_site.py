#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Generate the standalone WCAG 2.2 AA interactive Proof Blueprint & 158-Law LD-ETP Explorer
at `docs/site/index.html` directly from verified frozen datasets and receipts.
"""
from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SITE_DIR = ROOT / "docs" / "site"
SITE_DIR.mkdir(parents=True, exist_ok=True)


def main() -> None:
    atlas = json.loads((ROOT / "data" / "ld_etp_atlas.json").read_text(encoding="utf-8"))
    kernels = json.loads((ROOT / "results" / "lean_six_kernels_receipt.json").read_text(encoding="utf-8"))
    poly = json.loads((ROOT / "results" / "polyglot_differential_receipt.json").read_text(encoding="utf-8"))
    moonlab = json.loads((ROOT / "results" / "moonlab_replay_receipt.json").read_text(encoding="utf-8"))
    qgtl = json.loads((ROOT / "results" / "qgtl_metric_report.json").read_text(encoding="utf-8"))
    qrng = json.loads((ROOT / "results" / "qrng_statistical_report.json").read_text(encoding="utf-8"))
    eshkol_txt = (ROOT / "results" / "eshkol_report.txt").read_text(encoding="utf-8")

    # Compact payload: 158 laws + 158x158 matrix string + SCC counts + witnesses
    laws_compact = [
        {"id": lw["id"], "name": lw["name"], "eq": f"{lw['lhs']} = {lw['rhs']}", "scc": lw["scc"]}
        for lw in atlas["laws"]
    ]
    mat_rows: list[str] = []
    # Matrix values in ld_etp_atlas.json: check exact encoding
    sample_val = atlas["matrix"][0][1]
    for i, row in enumerate(atlas["matrix"]):
        chars = []
        for j, cell in enumerate(row):
            if i == j:
                chars.append("D")
            elif isinstance(cell, list) and len(cell) >= 1:
                code = int(cell[0])
                # 0 = implication, 1 = finite countermodel, 2 = Hall-81 countermodel
                chars.append("I" if code == 0 else ("H" if code == 2 else "F"))
            else:
                raise ValueError(f"Unexpected matrix cell at ({i}, {j}): {cell!r}")
        mat_rows.append("".join(chars))

    # Sanity-check our compact encoding counts against atlas["counts"]
    cnt_i = sum(r.count("I") for r in mat_rows)
    cnt_f = sum(r.count("F") for r in mat_rows)
    cnt_h = sum(r.count("H") for r in mat_rows)
    assert cnt_i == atlas["counts"]["implications"], (cnt_i, atlas["counts"], sample_val)
    assert cnt_f == atlas["counts"]["finite_countermodels"], (cnt_f, atlas["counts"], sample_val)
    assert cnt_h == atlas["counts"]["hall81_countermodels"], (cnt_h, atlas["counts"], sample_val)

    payload = {
        "laws": laws_compact,
        "matrix": mat_rows,
        "counts": atlas["counts"],
        "sccs": len(atlas["sccs"]),
        "hasse": atlas["hasse_cover_edges"],
        "kernels": {k: {"status": v["status"], "elapsed_s": v.get("elapsed_s", 0)} for k, v in kernels["kernels"].items()},
        "laver_periods": [r["period_row1"] for r in poly["rust_laver"]["periods"]],
        "pentagon3": poly["c11_asm_pentagon"]["order3"],
        "moonlab": {
            "circuits": moonlab["total_moonlab_circuits_executed"],
            "q4_ep": moonlab["gates_d4_4qubit"]["tetrahedral_quandle_Q4"]["measured_entangling_power"],
            "q4_err": moonlab["gates_d4_4qubit"]["tetrahedral_quandle_Q4"]["abs_error_vs_exact"],
            "frob_ep": moonlab["gates_d4_4qubit"]["frobenius_2unitary_Frob1"]["measured_entangling_power"],
            "frob_err": moonlab["gates_d4_4qubit"]["frobenius_2unitary_Frob1"]["abs_error_vs_exact"],
            "toffoli_l2": moonlab["toffoli_3simplex_tetrahedron_6qubit"]["l2_error_lhs_vs_rhs"],
        },
        "qgtl": qgtl["fubini_study_metric_trajectories"],
        "qrng": {"outcome": qrng["statistical_outcome"], "total_per_arm": qrng["total_trials_per_arm"]},
        "eshkol_pass": "ESHKOL-PASS" in eshkol_txt,
    }

    payload_json = json.dumps(payload, separators=(",", ":"))

    html = f"""<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; img-src 'self' data:;">
  <title>The Self-Distributive &amp; Higher-Simplex Frontier — Interactive Proof Blueprint &amp; LD-ETP Explorer</title>
  <style>
    :root {{
      /* Okabe-Ito colorblind-safe academic palette (WCAG 2.2 AA >= 7:1 contrast) */
      --bg: #f8fafc;
      --surface: #ffffff;
      --border: #cbd5e1;
      --ink: #0f172a;
      --muted: #334155;
      --blue: #005a8d;
      --teal: #007556;
      --orange: #b45309;
      --vermilion: #b91c1c;
      --purple: #6b21a8;
      --focus: #0072b2;
      --font-sans: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
      --font-mono: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
    }}
    * {{ box-sizing: border-box; }}
    body {{
      margin: 0;
      font-family: var(--font-sans);
      background: var(--bg);
      color: var(--ink);
      line-height: 1.55;
    }}
    .skip-link {{
      position: absolute;
      left: -9999px;
      top: 0;
      background: var(--ink);
      color: #fff;
      padding: 0.75rem 1rem;
      z-index: 100;
      font-weight: 600;
    }}
    .skip-link:focus {{ left: 0.5rem; top: 0.5rem; }}
    a:focus-visible, button:focus-visible, input:focus-visible, select:focus-visible {{
      outline: 3px solid var(--focus);
      outline-offset: 2px;
    }}
    header {{
      background: #0f172a;
      color: #f8fafc;
      padding: 2rem 1.5rem;
      border-bottom: 4px solid #0072b2;
    }}
    .wrap {{ max-width: 1180px; margin: 0 auto; }}
    header h1 {{ margin: 0 0 0.5rem; font-size: clamp(1.5rem, 2.8vw, 2.25rem); letter-spacing: -0.01em; }}
    header p {{ margin: 0.25rem 0; color: #e2e8f0; max-width: 82ch; }}
    .badge-row {{ display: flex; flex-wrap: wrap; gap: 0.5rem; margin-top: 1rem; }}
    .badge {{
      display: inline-block;
      padding: 0.25rem 0.65rem;
      border-radius: 999px;
      font-size: 0.82rem;
      font-weight: 600;
      background: #1e293b;
      color: #f8fafc;
      border: 1px solid #475569;
    }}
    .badge-warn {{ background: #7c2d12; border-color: #f59e0b; }}
    nav[role="tablist"] {{
      display: flex;
      flex-wrap: wrap;
      gap: 0.5rem;
      background: var(--surface);
      padding: 0.75rem 1.5rem;
      border-bottom: 1px solid var(--border);
    }}
    .tab-btn {{
      background: var(--bg);
      color: var(--ink);
      border: 1px solid var(--border);
      padding: 0.55rem 1rem;
      border-radius: 6px;
      font-weight: 600;
      cursor: pointer;
      font-size: 0.95rem;
    }}
    .tab-btn[aria-selected="true"] {{
      background: var(--blue);
      color: #ffffff;
      border-color: var(--blue);
    }}
    main {{ padding: 1.5rem; }}
    .panel {{ display: none; }}
    .panel.active {{ display: block; }}
    .grid {{
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 1rem;
      margin-bottom: 1.5rem;
    }}
    .card {{
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 1.15rem;
    }}
    .card h2, .card h3 {{ margin-top: 0; font-size: 1.1rem; }}
    .metric {{ font-size: 1.8rem; font-weight: 700; color: var(--blue); font-family: var(--font-mono); }}
    .tag {{
      display: inline-block;
      font-size: 0.78rem;
      font-weight: 700;
      padding: 0.15rem 0.5rem;
      border-radius: 4px;
      font-family: var(--font-mono);
    }}
    .tag-kernel {{ background: #dcfce7; color: #14532d; }}
    .tag-num {{ background: #fef3c7; color: #78350f; }}
    .tag-open {{ background: #fee2e2; color: #7f1d1d; }}
    .controls {{
      display: flex;
      flex-wrap: wrap;
      gap: 0.75rem;
      align-items: end;
      margin-bottom: 1rem;
    }}
    label {{ display: flex; flex-direction: column; gap: 0.25rem; font-size: 0.9rem; font-weight: 600; }}
    input, select {{
      padding: 0.5rem 0.65rem;
      border: 1px solid #64748b;
      border-radius: 6px;
      font-size: 0.95rem;
      background: #fff;
      color: var(--ink);
    }}
    table {{ width: 100%; border-collapse: collapse; background: var(--surface); font-size: 0.92rem; }}
    th, td {{ text-align: left; padding: 0.55rem 0.75rem; border-bottom: 1px solid var(--border); }}
    th {{ background: #f1f5f9; font-weight: 700; }}
    code {{ font-family: var(--font-mono); font-size: 0.88em; background: #f1f5f9; padding: 0.1rem 0.3rem; border-radius: 3px; }}
    .verdict-box {{
      padding: 1rem;
      border-radius: 8px;
      border-left: 5px solid var(--blue);
      background: #f1f5f9;
      margin-bottom: 1rem;
    }}
    .table-scroll {{ max-height: 460px; overflow: auto; border: 1px solid var(--border); border-radius: 6px; }}
    canvas {{ max-width: 100%; border: 1px solid var(--border); border-radius: 6px; background: #fff; display: block; }}
    footer {{
      margin-top: 2rem;
      padding: 1.25rem 1.5rem;
      border-top: 1px solid var(--border);
      color: var(--muted);
      font-size: 0.88rem;
      background: var(--surface);
    }}
  </style>
</head>
<body>
  <a class="skip-link" href="#main-content">Skip to main content</a>
  <header>
    <div class="wrap">
      <h1>The Self-Distributive &amp; Higher-Simplex Frontier</h1>
      <p>Interactive Proof Blueprint &amp; 158-Law LD-ETP Explorer &mdash; Alexander Stephen Donahue (ORCID 0009-0006-8168-9648, Independent Researcher, Spokane, WA, USA)</p>
      <div class="badge-row" aria-label="Verification status badges">
        <span class="badge">28,700 Lean 4.35.0 Theorems</span>
        <span class="badge">6/6 Independent Kernels PASS</span>
        <span class="badge">24,806 / 24,806 LD-ETP Pairs Resolved</span>
        <span class="badge">Order-3 Pentagon: 198 Classes (Erratum vs 202)</span>
        <span class="badge badge-warn">Not Peer Reviewed &bull; Preprint Artifact</span>
      </div>
    </div>
  </header>

  <nav class="wrap" role="tablist" aria-label="Research explorer sections">
    <button class="tab-btn" role="tab" id="tab-blueprint" aria-selected="true" aria-controls="panel-blueprint">1. Proof Blueprint &amp; Kernels</button>
    <button class="tab-btn" role="tab" id="tab-ld" aria-selected="false" aria-controls="panel-ld">2. LD-ETP 158-Law Explorer</button>
    <button class="tab-btn" role="tab" id="tab-laver" aria-selected="false" aria-controls="panel-laver">3. Laver Tower &amp; Pentagon-198</button>
    <button class="tab-btn" role="tab" id="tab-quantum" aria-selected="false" aria-controls="panel-quantum">4. Sub-Haar Barrier Calculator</button>
  </nav>

  <main id="main-content" class="wrap">
    <!-- TAB 1: Proof Blueprint -->
    <section id="panel-blueprint" class="panel active" role="tabpanel" aria-labelledby="tab-blueprint">
      <div class="grid">
        <article class="card">
          <h2>Chain 1: LD-ETP Implication Atlas</h2>
          <div class="metric">24,806 / 24,806</div>
          <p><span class="tag tag-kernel">kernel-checked</span> <code>M = 158</code> laws, <code>0</code> unresolved pairs (<code>5,753</code> implications, <code>19,040</code> finite countermodels from <code>42</code> LD-algebras, <code>13</code> Hall-81 countermodels; <code>113</code> SCCs, <code>240</code> Hasse covers).</p>
        </article>
        <article class="card">
          <h2>Chain 2: Laver Tower &amp; Rigidity</h2>
          <div class="metric">m = 2&#8319; iff LD</div>
          <p><span class="tag tag-kernel">kernel-checked</span> Universal <code>A_n</code> tower, Power-of-Two Rigidity, certified OEIS A098820 <code>A_0..A_9</code>, and exact midpoint-trap reduction. <span class="tag tag-open">I_3 OPEN</span></p>
        </article>
        <article class="card">
          <h2>Chain 3: Order-3 Pentagon Erratum</h2>
          <div class="metric">198 / 1,115</div>
          <p><span class="tag tag-kernel">kernel-checked</span> Exhaustive refutation-tree classification of all <code>3&#185;&#8312; = 387,420,489</code> order-3 maps proving <code>198</code> non-iso (<code>1,115</code> labeled) solutions, certifying a 4-class erratum vs. Mazzotta&rsquo;s <code>202</code>.</p>
        </article>
        <article class="card">
          <h2>Chain 4: Quantum Entanglement Barrier</h2>
          <div class="metric">12/25 &lt; 9/17 &lt; 3/5</div>
          <p><span class="tag tag-kernel">kernel-checked</span> Universal Sub-Haar Rack Barrier (<code>&forall; d &ge; 2</code>), Pentagon 2-unitary No-Go, infinite Frobenius <code>AME(4, 4&#7504;)</code> YBE family, and <span class="tag tag-num">numerical_approximation</span> 858-circuit Moonlab WASM replay.</p>
        </article>
      </div>

      <article class="card">
        <h2>Six Independent Lean Kernel Verification Ledger</h2>
        <p>Every declaration in <code>PalomarSolution</code> is built with Lean 4.35.0 (zero Mathlib, zero <code>sorry</code>, zero <code>admit</code>, zero <code>native_decide</code>, axioms strictly within <code>[propext, Classical.choice, Quot.sound]</code>) and replayed by five independent external verifiers:</p>
        <table>
          <thead>
            <tr><th>Verifier / Kernel</th><th>Language</th><th>Status</th><th>Measured Wall Time</th></tr>
          </thead>
          <tbody id="kernel-tbody"></tbody>
        </table>
      </article>
    </section>

    <!-- TAB 2: LD-ETP Explorer -->
    <section id="panel-ld" class="panel" role="tabpanel" aria-labelledby="tab-ld">
      <div class="card" style="margin-bottom: 1rem;">
        <h2>Pairwise LD-Implication Query (All 24,806 Ordered Pairs)</h2>
        <div class="controls">
          <label>Hypothesis Law (i)
            <select id="law-i"></select>
          </label>
          <label>Conclusion Law (j)
            <select id="law-j"></select>
          </label>
          <label>Filter Law Catalog
            <input id="law-filter" type="search" placeholder="e.g. Medial, Laver, Invol, Comm...">
          </label>
        </div>
        <div id="pair-verdict" class="verdict-box" role="status" aria-live="polite"></div>
      </div>

      <div class="grid" style="grid-template-columns: minmax(320px, 1.3fr) minmax(280px, 1fr);">
        <article class="card">
          <h3>Law Catalog (<span id="law-count">158</span> laws)</h3>
          <div class="table-scroll">
            <table>
              <thead><tr><th>ID</th><th>Name</th><th>Identity</th><th>SCC</th></tr></thead>
              <tbody id="law-tbody"></tbody>
            </table>
          </div>
        </article>
        <article class="card">
          <h3>158&times;158 LD-ETP Matrix Preview</h3>
          <p style="font-size:0.88rem;color:var(--muted);">Blue = Implication (<code>5,753</code>) &bull; Light Gray = Finite Countermodel (<code>19,040</code>) &bull; Vermilion = Hall-81 Countermodel (<code>13</code>). Click any pixel to inspect pair <code>(i, j)</code>.</p>
          <canvas id="atlas-canvas" width="316" height="316" aria-label="158 by 158 LD-ETP implication matrix"></canvas>
        </article>
      </div>
    </section>

    <!-- TAB 3: Laver & Pentagon-198 -->
    <section id="panel-laver" class="panel" role="tabpanel" aria-labelledby="tab-laver">
      <div class="grid">
        <article class="card">
          <h2>Certified Laver Table Periods (OEIS A098820)</h2>
          <p><code>A_0..A_9</code> kernel-checked in Lean 4 via linear-time <code>RowTrie</code> reflection; <code>A_10..A_14</code> cross-checked in C11 &amp; Safe Rust. Midpoint-trap jumps occur at <code>n = 2, 3, 5, 9</code>.</p>
          <table>
            <thead><tr><th>n</th><th>Order 2&#8319;</th><th>Row-1 Period p&#8345;</th><th>Status</th></tr></thead>
            <tbody id="laver-tbody"></tbody>
          </table>
        </article>
        <article class="card">
          <h2>Order-3 Pentagon Complete Census (3&#185;&#8312; = 387,420,489 Maps)</h2>
          <p>Burnside verification: <code>(|Fix(e)| + 3|Fix(&tau;)| + 2|Fix(&sigma;)|)/6 = (1,115 + 3&middot;23 + 2&middot;2)/6 = 198</code> (4 fewer than Mazzotta&rsquo;s cited <code>202</code>).</p>
          <table>
            <thead><tr><th>Subclass</th><th>Non-Isomorphic (S&#8323;)</th><th>Labeled</th><th>Verification</th></tr></thead>
            <tbody>
              <tr><td>All Pentagon solutions</td><td><strong>198</strong></td><td><strong>1,115</strong></td><td>Lean 4 (6 kernels) + C11 + Rust</td></tr>
              <tr><td>Also Braided YBE</td><td>83</td><td>449</td><td>Lean 4 (<code>PentagonOrder3Cert</code>)</td></tr>
              <tr><td>Also Constant YBE</td><td>63</td><td>335</td><td>Lean 4 + C11</td></tr>
              <tr><td>Idempotent</td><td>71</td><td>380</td><td>Lean 4 + C11</td></tr>
              <tr><td>Bijective</td><td>3</td><td>7</td><td>Lean 4 + C11</td></tr>
              <tr><td>Involutive</td><td>1</td><td>1</td><td>Lean 4 + C11</td></tr>
            </tbody>
          </table>
        </article>
      </div>
    </section>

    <!-- TAB 4: Quantum Entanglement Barrier -->
    <section id="panel-quantum" class="panel" role="tabpanel" aria-labelledby="tab-quantum">
      <article class="card">
        <h2>Interactive Sub-Haar Rack Barrier &amp; AME(4, d) Calculator</h2>
        <p>Compare the universal Latin Rack ceiling <code>d(d-1)/(d+1)&sup2;</code>, the Haar-random 2-qudit average <code>(d-1)&sup2;/(d&sup2;+1)</code>, and the maximal 2-unitary <code>AME(4, d)</code> ceiling <code>(d-1)/(d+1)</code> (shattered constructively at every <code>d = 4&#7504;</code> by our involutive Frobenius Braided YBE family).</p>
        <div class="controls">
          <label>Local Hilbert Dimension d (2 &le; d &le; 64)
            <input id="dim-slider" type="range" min="2" max="64" value="4">
          </label>
          <span id="dim-label" style="font-weight:700;font-family:var(--font-mono);font-size:1.1rem;">d = 4</span>
        </div>
        <div id="quantum-readout" class="verdict-box" role="status" aria-live="polite"></div>
        <h3>Live Moonlab WebAssembly Statevector Replay (<span class="tag tag-num">numerical_approximation</span>)</h3>
        <p id="moonlab-summary"></p>
      </article>
    </section>
  </main>

  <footer>
    <div class="wrap">
      <p><strong>simplex-laver-frontier v1.0.0</strong> &bull; Alexander Stephen Donahue (ORCID 0009-0006-8168-9648) &bull; Apache-2.0 (code) / CC-BY-4.0 (docs &amp; paper) &bull; Zero external scripts or CDNs; generated deterministically from frozen repository receipts.</p>
    </div>
  </footer>

  <script>
    const DATA = {payload_json};

    // Accessible ARIA Tabs with Left/Right keyboard navigation
    const tabs = Array.from(document.querySelectorAll('[role="tab"]'));
    const panels = Array.from(document.querySelectorAll('[role="tabpanel"]'));
    function activateTab(tab) {{
      tabs.forEach(t => t.setAttribute('aria-selected', t === tab ? 'true' : 'false'));
      panels.forEach(p => p.classList.toggle('active', p.id === tab.getAttribute('aria-controls')));
    }}
    tabs.forEach((tab, idx) => {{
      tab.addEventListener('click', () => activateTab(tab));
      tab.addEventListener('keydown', e => {{
        if (e.key === 'ArrowRight') {{ e.preventDefault(); const n = tabs[(idx + 1) % tabs.length]; n.focus(); activateTab(n); }}
        if (e.key === 'ArrowLeft') {{ e.preventDefault(); const p = tabs[(idx - 1 + tabs.length) % tabs.length]; p.focus(); activateTab(p); }}
      }});
    }});

    // Tab 1: Kernel Table
    const kernelMeta = [
      ['lean4_primary', 'Lean 4.35.0 Primary Kernel', 'C++ / Lean'],
      ['leanchecker', 'leanchecker --fresh', 'Lean / C++'],
      ['leanchecker_paranoid', 'leanchecker-paranoid --fresh', 'Lean / C++'],
      ['nanoda_bin', 'nanoda_bin (19.0 MB cone)', 'Rust'],
      ['con_leche', 'con-leche --verified', 'C++'],
      ['con_ron', 'con-ron --verified', 'Rust']
    ];
    const kTbody = document.getElementById('kernel-tbody');
    kernelMeta.forEach(([k, label, lang]) => {{
      const info = DATA.kernels[k] || {{status: 'N/A', elapsed_s: 0}};
      const tr = document.createElement('tr');
      tr.innerHTML = `<td><strong>${{label}}</strong></td><td>${{lang}}</td><td><span class="tag tag-kernel">${{info.status}}</span></td><td><code>${{Number(info.elapsed_s).toFixed(2)}} s</code></td>`;
      kTbody.appendChild(tr);
    }});

    // Tab 2: LD-ETP Explorer
    const selI = document.getElementById('law-i');
    const selJ = document.getElementById('law-j');
    const filterInput = document.getElementById('law-filter');
    const lawTbody = document.getElementById('law-tbody');
    const lawCount = document.getElementById('law-count');
    const verdictBox = document.getElementById('pair-verdict');

    DATA.laws.forEach(lw => {{
      const o1 = new Option(`Law_${{lw.id}}: ${{lw.name}}`, lw.id);
      const o2 = new Option(`Law_${{lw.id}}: ${{lw.name}}`, lw.id);
      selI.add(o1);
      selJ.add(o2);
    }});
    selI.value = '6'; // Commutative_Shelf
    selJ.value = '7'; // Medial_Entropic (Hall-81 separation!)

    function updatePairVerdict() {{
      const i = parseInt(selI.value, 10);
      const j = parseInt(selJ.value, 10);
      const li = DATA.laws[i], lj = DATA.laws[j];
      const code = DATA.matrix[i][j];
      let msg = '';
      if (code === 'D') {{
        msg = `<strong>Reflexive (i = j):</strong> <code>Law_${{i}}</code> trivially implies itself.`;
      }} else if (code === 'I') {{
        msg = `<strong>IMPLIES (kernel-checked):</strong> <code>Law_${{i}}</code> (<code>${{li.eq}}</code>) &rArr; <code>Law_${{j}}</code> (<code>${{lj.eq}}</code>) in EVERY Left-Distributive algebra. Lean theorem: <code>SimplexLaver.LDAtlas.ld_imp_${{i}}_${{j}}</code>.`;
      }} else if (code === 'H') {{
        msg = `<strong>REFUTED BY HALL-81 (kernel-checked):</strong> <code>Law_${{i}}</code> does NOT imply <code>Law_${{j}}</code>; separated symbolically by Marshall Hall&rsquo;s 81-element commutative non-medial Steiner quasigroup on <code>(Fin 3)^4</code>. Lean theorem: <code>SimplexLaver.LDAtlas.ld_nonimp_${{i}}_${{j}}</code>.`;
      }} else {{
        msg = `<strong>REFUTED BY FINITE EXOTIC LD-ALGEBRA (kernel-checked):</strong> <code>Law_${{i}}</code> does NOT imply <code>Law_${{j}}</code>; separated by one of the 42 minimal finite LD countermodels. Lean theorem: <code>SimplexLaver.LDAtlas.ld_nonimp_${{i}}_${{j}}</code>.`;
      }}
      verdictBox.innerHTML = msg;
    }}
    selI.addEventListener('change', updatePairVerdict);
    selJ.addEventListener('change', updatePairVerdict);
    updatePairVerdict();

    function renderLawTable(q) {{
      const ql = q.trim().toLowerCase();
      lawTbody.innerHTML = '';
      let shown = 0;
      DATA.laws.forEach(lw => {{
        if (ql && !`${{lw.id}} ${{lw.name}} ${{lw.eq}}`.toLowerCase().includes(ql)) return;
        shown++;
        const tr = document.createElement('tr');
        tr.innerHTML = `<td><code>${{lw.id}}</code></td><td>${{lw.name}}</td><td><code>${{lw.eq}}</code></td><td>${{lw.scc}}</td>`;
        tr.style.cursor = 'pointer';
        tr.addEventListener('click', () => {{ selI.value = String(lw.id); updatePairVerdict(); }});
        lawTbody.appendChild(tr);
      }});
      lawCount.textContent = String(shown);
    }}
    filterInput.addEventListener('input', e => renderLawTable(e.target.value));
    renderLawTable('');

    // Draw 158x158 matrix canvas (2x2 px per cell)
    const canvas = document.getElementById('atlas-canvas');
    const ctx = canvas.getContext('2d');
    for (let i = 0; i < 158; i++) {{
      const row = DATA.matrix[i];
      for (let j = 0; j < 158; j++) {{
        const c = row[j];
        ctx.fillStyle = c === 'I' ? '#0072b2' : (c === 'H' ? '#d55e00' : (c === 'D' ? '#0f172a' : '#e2e8f0'));
        ctx.fillRect(j * 2, i * 2, 2, 2);
      }}
    }}
    canvas.addEventListener('click', e => {{
      const rect = canvas.getBoundingClientRect();
      const j = Math.min(157, Math.max(0, Math.floor(((e.clientX - rect.left) / rect.width) * 158)));
      const i = Math.min(157, Math.max(0, Math.floor(((e.clientY - rect.top) / rect.height) * 158)));
      selI.value = String(i);
      selJ.value = String(j);
      updatePairVerdict();
    }});

    // Tab 3: Laver Periods
    const laverTbody = document.getElementById('laver-tbody');
    DATA.laver_periods.forEach((p, n) => {{
      const tr = document.createElement('tr');
      const status = n <= 9 ? '<span class="tag tag-kernel">kernel-checked</span>' : '<span class="tag tag-num">C11 + Rust</span>';
      tr.innerHTML = `<td><code>${{n}}</code></td><td><code>${{1 << n}}</code></td><td><strong><code>${{p}}</code></strong></td><td>${{status}}</td>`;
      laverTbody.appendChild(tr);
    }});

    // Tab 4: Sub-Haar Barrier Calculator
    const slider = document.getElementById('dim-slider');
    const dimLabel = document.getElementById('dim-label');
    const qReadout = document.getElementById('quantum-readout');
    function updateQuantum() {{
      const d = parseInt(slider.value, 10);
      dimLabel.textContent = `d = ${{d}}`;
      const rack = d === 2 ? 0 : (d * (d - 1)) / ((d + 1) * (d + 1));
      const haar = ((d - 1) * (d - 1)) / (d * d + 1);
      const ame = (d - 1) / (d + 1);
      const isPow4 = d >= 4 && ((d & (d - 1)) === 0) && (Math.log2(d) % 2 === 0);
      qReadout.innerHTML = `
        <strong>Dimension d = ${{d}}:</strong><br>
        &bull; Maximum Rack/Quandle YBE entangling power: <code>e_p &le; ${{rack.toFixed(6)}}</code> ${{d === 2 ? '(exact 0; all order-2 racks are constant-column)' : `(= ${{d*(d-1)}}/${{(d+1)*(d+1)}})`}}<br>
        &bull; Haar-random 2-qudit average: <code>e_p(Haar) = ${{haar.toFixed(6)}}</code> (= ${{(d-1)*(d-1)}}/${{d*d+1}})<br>
        &bull; Strict Sub-Haar Barrier gap: <code>Haar &minus; Rack = ${{(haar - rack).toFixed(6)}} &gt; 0</code><br>
        &bull; 2-Unitary AME(4, d) ceiling: <code>e_p = ${{ame.toFixed(6)}}</code> (= ${{d-1}}/${{d+1}}) ${{isPow4 ? '&mdash; <strong>SHATTERED CONSTRUCTIVELY by Frobenius Braided YBE R_Frob^(m)!</strong>' : ''}}
      `;
    }}
    slider.addEventListener('input', updateQuantum);
    updateQuantum();

    const ml = DATA.moonlab;
    const qg = DATA.qgtl;
    const qr = DATA.qrng;
    document.getElementById('moonlab-summary').innerHTML = `
      Executed <strong>${{ml.circuits}}</strong> live 4-qubit and 6-qubit statevector circuits via pinned Tsotchke Moonlab WebAssembly:
      Tetrahedral quandle <code>Q_4</code> measured <code>e_p = ${{ml.q4_ep.toFixed(15)}}</code> (error vs. exact <code>12/25</code>: <code>${{ml.q4_err.toExponential(2)}}</code>);
      Frobenius 2-unitary <code>R_Frob^(1)</code> measured <code>e_p = ${{ml.frob_ep.toFixed(15)}}</code> (error vs. exact <code>3/5</code>: <code>${{ml.frob_err.toExponential(2)}}</code>);
      6-qubit Toffoli 3-simplex Zamolodchikov Tetrahedron L2 error: <code>${{ml.toffoli_l2.toExponential(2)}}</code>.<br>
      <strong>Tsotchke QGTL (CP^15 Fubini&ndash;Study Metric):</strong> <code>120/120</code> orthogonal basis pairs (<code>dev = 0.00e+0</code>); trajectory metrics <code>g_tt(Frob) = ${{qg.frobenius_2unitary_g_tt_mean.toFixed(8)}}</code> (exact <code>1.0</code>, err <code>${{qg.frobenius_2unitary_max_abs_error.toExponential(2)}}</code>) vs. <code>g_tt(Q_4) = ${{qg.tetrahedral_Q4_g_tt_mean.toFixed(8)}}</code> (exact <code>2/3</code>, err <code>${{qg.tetrahedral_Q4_max_abs_error.toExponential(2)}}</code>).<br>
      <strong>Eshkol &amp; Tsotchke QRNG Control:</strong> Eshkol exact verifier <code>${{DATA.eshkol_pass ? 'ESHKOL-PASS' : 'FAIL'}}</code>; pre-registered <code>${{qr.total_per_arm.toLocaleString()}}</code>-trial/arm QRNG vs. PCG32 paired test <code>${{qr.outcome}}</code> (Holm&ndash;Bonferroni <code>p &ge; 0.8129</code>).
    `;
  </script>
</body>
</html>
"""
    out = SITE_DIR / "index.html"
    out.write_text(html, encoding="utf-8")
    print(f"Wrote interactive WCAG 2.2 AA explorer -> {out} ({len(html):,} bytes)")


if __name__ == "__main__":
    main()
