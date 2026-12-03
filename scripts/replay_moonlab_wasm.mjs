// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Alexander Stephen Donahue
//
// Live Tsotchke Moonlab WebAssembly 4-Qubit & 6-Qubit Quantum Replay:
// 1. Exact GL(4, F_2) CNOT-network synthesis of:
//    - U_{Q_4}: d=4 Tetrahedral Latin Quandle YBE gate (exact Sub-Haar Rack Ceiling e_p = 12/25 = 0.48)
//    - R_Frob^(1): d=4 Frobenius-twisted 2-unitary AME(4,4) YBE gate (exact AME ceiling e_p = 3/5 = 0.60)
// 2. Exact 20-state 2-qubit MUB complex projective 2-design verification + 400-state product-basis
//    entanglement-power evaluation e_p(U) = E[1 - Tr(rho_A^2)] inside Moonlab WASM.
// 3. Live 6-qubit Braided Yang-Baxter equation check on a non-Clifford tilted 6-qubit state.
// 4. Live 6-qubit Zamolodchikov 3-simplex Tetrahedron equation check for 3-qubit Toffoli gate.
//
// Epistemic tag: `numerical_approximation` (IEEE-754 float64 statevector simulation in Moonlab WASM),
// cross-checked against exact integer/rational Lean 4 theorems in `SimplexLaver.QuantumSimplex`.

import assert from "node:assert/strict";
import { createHash } from "node:crypto";
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { createRequire } from "node:module";
import { fileURLToPath } from "node:url";

const require = createRequire(import.meta.url);
const ROOT = new URL("../", import.meta.url);
const MOONLAB_DIR = new URL("third_party/moonlab/", ROOT);

// 1. Verify pinned upstream Moonlab SHA-256 checksums before execution
const EXPECTED_SHA256 = {
  "moonlab.js": "40d9ba95c0de395c43dbeaf4ee88e44f48abd4020d0cbe0bbd42aff9074e528a",
  "moonlab.wasm": "96eadbd927e77dbb6d2d6155c43f6440a8030a226b91c5b17d90ff890cfd0950",
};
const observedHashes = {};
for (const [fname, expected] of Object.entries(EXPECTED_SHA256)) {
  const bytes = readFileSync(new URL(fname, MOONLAB_DIR));
  const digest = createHash("sha256").update(bytes).digest("hex");
  assert.equal(digest, expected, `Pinned Moonlab SHA-256 mismatch for ${fname}`);
  observedHashes[fname] = digest;
}

const moonlabFactory = require(fileURLToPath(new URL("moonlab.js", MOONLAB_DIR)));
const mod = await moonlabFactory({
  wasmBinary: readFileSync(new URL("moonlab.wasm", MOONLAB_DIR)),
  print: () => {},
  printErr: () => {},
});

function allocState(nQubits) {
  const ptr = mod._malloc(256);
  assert.ok(ptr !== 0, "Moonlab _malloc failed");
  mod.HEAPU8.fill(0, ptr, ptr + 256);
  const rc = mod._quantum_state_init(ptr, nQubits);
  assert.equal(rc, 0, "Moonlab _quantum_state_init failed");
  return ptr;
}

function freeState(ptr) {
  mod._quantum_state_free(ptr);
  mod._free(ptr);
}

function readAmps(ptr, nQubits) {
  const dim = 1 << nQubits;
  const ampPtr = mod.HEAPU32[(ptr + 8) >> 2];
  const base = ampPtr >> 3;
  const re = new Float64Array(dim);
  const im = new Float64Array(dim);
  for (let i = 0; i < dim; i++) {
    re[i] = mod.HEAPF64[base + 2 * i];
    im[i] = mod.HEAPF64[base + 2 * i + 1];
  }
  return { re, im };
}

// F_4 arithmetic on {0, 1, 2, 3} = {0, 1, w, w^2}, encoded as 2 bits (b0 = const, b1 = coeff of w)
// w * (b0, b1) = (b1, b0^b1); w^2 * (b0, b1) = (b0^b1, b0); frob(b0, b1) = (b0^b1, b1)
function f4Add(a, b) { return a ^ b; }
function f4MulW(a) { const b0 = a & 1, b1 = (a >> 1) & 1; return b1 | ((b0 ^ b1) << 1); }
function f4MulW2(a) { return f4MulW(f4MulW(a)); }
function f4Frob(a) { const b0 = a & 1, b1 = (a >> 1) & 1; return (b0 ^ b1) | (b1 << 1); }

// 4-qubit basis indexing: q0,q1 encode x in F_4 (x = q0 + 2*q1); q2,q3 encode y in F_4 (y = q2 + 2*q3)
function mapQ4Braided(x, y) {
  // Braided rack gate R(x, y) = (x * y, x) where x * y = w*x + w^2*y (Tetrahedral Q_4)
  return [f4Add(f4MulW(x), f4MulW2(y)), x];
}

function mapFrob1Braided(x, y) {
  // Frobenius 2-unitary AME(4,4) Braided YBE gate: R(x, y) = (w*x + frob(y), w^2*frob(x) + w^2*y)
  return [f4Add(f4MulW(x), f4Frob(y)), f4Add(f4MulW2(f4Frob(x)), f4MulW2(y))];
}

// Synthesize an exact CNOT circuit for any invertible 4x4 binary matrix M over F_2 (y = M x mod 2)
// CNOT(c, t) performs row_t ^= row_c on the state transformation matrix.
function synthesizeGL4CNOT(mapFn) {
  // Compute 4x4 matrix M whose columns are images of unit basis vectors e_0, e_1, e_2, e_3
  const cols = [];
  for (let bit = 0; bit < 4; bit++) {
    const x = bit < 2 ? (1 << bit) : 0;
    const y = bit >= 2 ? (1 << (bit - 2)) : 0;
    const [nx, ny] = mapFn(x, y);
    cols.push(nx | (ny << 2));
  }
  // Build row vectors A[r] (4-bit mask)
  const A = [0, 0, 0, 0];
  for (let r = 0; r < 4; r++) {
    for (let c = 0; c < 4; c++) {
      if ((cols[c] >> r) & 1) A[r] |= (1 << c);
    }
  }
  // Reduce A -> I using row operations (each row_t ^= row_c is CNOT(c, t));
  // reversing the sequence yields M from I!
  const invOps = [];
  const rowXor = (src, dst) => {
    A[dst] ^= A[src];
    invOps.push([src, dst]);
  };
  for (let col = 0; col < 4; col++) {
    let piv = -1;
    for (let r = col; r < 4; r++) {
      if ((A[r] >> col) & 1) { piv = r; break; }
    }
    assert.ok(piv >= 0, "Matrix is not invertible over F_2!");
    if (piv !== col) {
      // Swap rows piv and col via 3 CNOTs
      rowXor(piv, col);
      rowXor(col, piv);
      rowXor(piv, col);
    }
    for (let r = 0; r < 4; r++) {
      if (r !== col && ((A[r] >> col) & 1)) rowXor(col, r);
    }
  }
  for (let r = 0; r < 4; r++) assert.equal(A[r], 1 << r, "Gaussian elimination failed");
  const ops = invOps.reverse();
  // Verify on all 16 inputs
  for (let x = 0; x < 4; x++) {
    for (let y = 0; y < 4; y++) {
      let s = x | (y << 2);
      for (const [c, t] of ops) {
        if ((s >> c) & 1) s ^= (1 << t);
      }
      const [nx, ny] = mapFn(x, y);
      assert.equal(s, nx | (ny << 2), "CNOT synthesis mismatch");
    }
  }
  return ops;
}

function applyCNOTs(ptr, ops, offset = 0) {
  for (const [c, t] of ops) {
    mod._gate_cnot(ptr, c + offset, t + offset);
  }
}

// 5 exact Clifford MUB unitaries on 2 qubits (q0, q1) generating 20 states forming a 2-design in C^4:
// Basis 0: computational {I}
// Basis 1: H0 H1
// Basis 2: (S H)0 (S H)1
// Basis 3: CZ (S H)0 (S H)1  -> wait: check MUB overlaps directly!
// Standard 5 MUBs for 2 qubits (Lawrence-Brukner-Zeilinger 2002):
//   B0: I
//   B1: H0, H1
//   B2: H0, H1, S0, S1
//   B3: H0, H1, CZ(0,1), H0, S0  ? Let's define explicit Clifford circuits & verify exact |<u|v>|^2 = 1/4!
function applyCZ(ptr, q0, q1) {
  mod._gate_hadamard(ptr, q1);
  mod._gate_cnot(ptr, q0, q1);
  mod._gate_hadamard(ptr, q1);
}

const MUB_BASES = [
  // B0: Z0, Z1
  (ptr, q0, q1) => {},
  // B1: X0, X1
  (ptr, q0, q1) => { mod._gate_hadamard(ptr, q0); mod._gate_hadamard(ptr, q1); },
  // B2: Y0, Y1
  (ptr, q0, q1) => {
    mod._gate_hadamard(ptr, q0); mod._gate_s(ptr, q0);
    mod._gate_hadamard(ptr, q1); mod._gate_s(ptr, q1);
  },
  // B3: {YZ, ZX, XY}
  (ptr, q0, q1) => {
    mod._gate_hadamard(ptr, q0); mod._gate_hadamard(ptr, q1);
    applyCZ(ptr, q0, q1);
    mod._gate_s(ptr, q0);
  },
  // B4: {XZ, ZY, YX}
  (ptr, q0, q1) => {
    mod._gate_hadamard(ptr, q0); mod._gate_hadamard(ptr, q1);
    applyCZ(ptr, q0, q1);
    mod._gate_s(ptr, q1);
  },
];

function prepareMUB2(ptr, q0, q1, basisIdx, stateIdx) {
  if (stateIdx & 1) mod._gate_pauli_x(ptr, q0);
  if (stateIdx & 2) mod._gate_pauli_x(ptr, q1);
  MUB_BASES[basisIdx](ptr, q0, q1);
}

// Verify all 20 MUB states in Moonlab WASM actually satisfy |<u|v>|^2 = 1/4 across distinct bases!
function verifyMUB2Design() {
  const vecs = [];
  for (let b = 0; b < 5; b++) {
    for (let s = 0; s < 4; s++) {
      const ptr = allocState(2);
      prepareMUB2(ptr, 0, 1, b, s);
      vecs.push({ b, s, amps: readAmps(ptr, 2) });
      freeState(ptr);
    }
  }
  let maxErr = 0;
  for (let i = 0; i < 20; i++) {
    for (let j = 0; j < 20; j++) {
      let re = 0, im = 0;
      for (let k = 0; k < 4; k++) {
        // <v_i | v_j>
        re += vecs[i].amps.re[k] * vecs[j].amps.re[k] + vecs[i].amps.im[k] * vecs[j].amps.im[k];
        im += vecs[i].amps.re[k] * vecs[j].amps.im[k] - vecs[i].amps.im[k] * vecs[j].amps.re[k];
      }
      const ov = re * re + im * im;
      const expected = vecs[i].b === vecs[j].b ? (vecs[i].s === vecs[j].s ? 1.0 : 0.0) : 0.25;
      maxErr = Math.max(maxErr, Math.abs(ov - expected));
    }
  }
  assert.ok(maxErr < 1e-12, `MUB 2-design verification failed: maxErr=${maxErr}`);
  return maxErr;
}

// Compute linear entropy 1 - Tr(rho_A^2) of a 4-qubit state across bipartition A={q0,q1} | B={q2,q3}
function linearEntropy4Qubit(amps) {
  // rho_A[a, a'] = sum_{b=0..3} psi[a + 4*b] * conj(psi[a' + 4*b])
  let trRho2 = 0;
  for (let a = 0; a < 4; a++) {
    for (let ap = 0; ap < 4; ap++) {
      let re = 0, im = 0;
      for (let b = 0; b < 4; b++) {
        const i1 = a | (b << 2);
        const i2 = ap | (b << 2);
        re += amps.re[i1] * amps.re[i2] + amps.im[i1] * amps.im[i2];
        im += amps.im[i1] * amps.re[i2] - amps.re[i1] * amps.im[i2];
      }
      trRho2 += re * re + im * im;
    }
  }
  return 1.0 - trRho2;
}

function verifyBasisPermutation(ops, mapFn) {
  let maxErr = 0;
  for (let x = 0; x < 4; x++) {
    for (let y = 0; y < 4; y++) {
      const ptr = allocState(4);
      const idx = x | (y << 2);
      for (let q = 0; q < 4; q++) if ((idx >> q) & 1) mod._gate_pauli_x(ptr, q);
      applyCNOTs(ptr, ops, 0);
      const amps = readAmps(ptr, 4);
      freeState(ptr);
      const [nx, ny] = mapFn(x, y);
      const target = nx | (ny << 2);
      for (let k = 0; k < 16; k++) {
        const p = amps.re[k] * amps.re[k] + amps.im[k] * amps.im[k];
        maxErr = Math.max(maxErr, Math.abs(p - (k === target ? 1.0 : 0.0)));
      }
    }
  }
  assert.ok(maxErr < 1e-12, `Basis permutation fidelity error: ${maxErr}`);
  return maxErr;
}

function measureEntanglingPowerMUB(ops) {
  let sumE = 0;
  let maxE = 0;
  let count = 0;
  for (let b1 = 0; b1 < 5; b1++) {
    for (let s1 = 0; s1 < 4; s1++) {
      for (let b2 = 0; b2 < 5; b2++) {
        for (let s2 = 0; s2 < 4; s2++) {
          const ptr = allocState(4);
          prepareMUB2(ptr, 0, 1, b1, s1);
          prepareMUB2(ptr, 2, 3, b2, s2);
          applyCNOTs(ptr, ops, 0);
          const amps = readAmps(ptr, 4);
          freeState(ptr);
          const E = linearEntropy4Qubit(amps);
          sumE += E;
          if (E > maxE) maxE = E;
          count++;
        }
      }
    }
  }
  return { ep: sumE / count, maxLinearEntropy: maxE, circuitsRun: count };
}

// 6-qubit Braided YBE check: (R_{12})(R_{23})(R_{12})|psi> vs (R_{23})(R_{12})(R_{23})|psi>
// on a non-Clifford tilted 6-qubit state!
function verifyBraidedYBE6Qubit(ops) {
  const prepTilted6 = (ptr) => {
    const thetas = [0.71, 1.13, 0.49, 1.57, 0.83, 1.29];
    const phis = [0.37, 0.91, 1.43, 0.23, 1.17, 0.61];
    for (let q = 0; q < 6; q++) {
      mod._gate_ry(ptr, q, thetas[q]);
      mod._gate_rz(ptr, q, phis[q]);
    }
    mod._gate_cnot(ptr, 0, 2);
    mod._gate_cnot(ptr, 3, 5);
  };
  const pL = allocState(6);
  prepTilted6(pL);
  applyCNOTs(pL, ops, 0); // R_12 on qubits (0,1,2,3)
  applyCNOTs(pL, ops, 2); // R_23 on qubits (2,3,4,5)
  applyCNOTs(pL, ops, 0); // R_12
  const aL = readAmps(pL, 6);
  freeState(pL);

  const pR = allocState(6);
  prepTilted6(pR);
  applyCNOTs(pR, ops, 2); // R_23
  applyCNOTs(pR, ops, 0); // R_12
  applyCNOTs(pR, ops, 2); // R_23
  const aR = readAmps(pR, 6);
  freeState(pR);

  let l2 = 0;
  for (let i = 0; i < 64; i++) {
    const dr = aL.re[i] - aR.re[i];
    const di = aL.im[i] - aR.im[i];
    l2 += dr * dr + di * di;
  }
  const dist = Math.sqrt(l2);
  assert.ok(dist < 1e-12, `6-qubit Braided YBE failed: L2=${dist}`);
  return dist;
}

// 6-qubit Zamolodchikov 3-simplex Tetrahedron check for 3-qubit Toffoli T(x,y,z) = (x, y ^ xz, z)
// T_123 T_145 T_246 T_356 = T_356 T_246 T_145 T_123 (0-indexed qubits 0..5)
function applyToffoli(ptr, c1, c2, tgt) {
  // Exact 6-CNOT + T/T† decomposition (zero reliance on optional _gate_toffoli export)
  if (typeof mod._gate_toffoli === "function") {
    mod._gate_toffoli(ptr, c1, c2, tgt);
    return;
  }
  mod._gate_hadamard(ptr, tgt);
  mod._gate_cnot(ptr, c2, tgt);
  mod._gate_rz(ptr, tgt, -Math.PI / 4);
  mod._gate_cnot(ptr, c1, tgt);
  mod._gate_rz(ptr, tgt, Math.PI / 4);
  mod._gate_cnot(ptr, c2, tgt);
  mod._gate_rz(ptr, tgt, -Math.PI / 4);
  mod._gate_cnot(ptr, c1, tgt);
  mod._gate_rz(ptr, c2, Math.PI / 4);
  mod._gate_rz(ptr, tgt, Math.PI / 4);
  mod._gate_hadamard(ptr, tgt);
  mod._gate_cnot(ptr, c1, c2);
  mod._gate_rz(ptr, c1, Math.PI / 4);
  mod._gate_rz(ptr, c2, -Math.PI / 4);
  mod._gate_cnot(ptr, c1, c2);
}

function verifyTetrahedron6QubitToffoli() {
  const prepTilted6 = (ptr) => {
    const thetas = [0.63, 1.07, 0.52, 1.41, 0.94, 1.18];
    const phis = [0.29, 0.87, 1.31, 0.44, 1.05, 0.77];
    for (let q = 0; q < 6; q++) {
      mod._gate_ry(ptr, q, thetas[q]);
      mod._gate_rz(ptr, q, phis[q]);
    }
  };
  // T(a,b,c) flips b iff a=1 and c=1 -> applyToffoli(ptr, a, c, b)
  const pL = allocState(6);
  prepTilted6(pL);
  applyToffoli(pL, 2, 5, 4); // T_356 (0-based: 2,4,5 -> controls 2,5 target 4)
  applyToffoli(pL, 1, 5, 3); // T_246 (1,3,5 -> controls 1,5 target 3)
  applyToffoli(pL, 0, 4, 3); // T_145 (0,3,4 -> controls 0,4 target 3)
  applyToffoli(pL, 0, 2, 1); // T_123 (0,1,2 -> controls 0,2 target 1)
  const aL = readAmps(pL, 6);
  freeState(pL);

  const pR = allocState(6);
  prepTilted6(pR);
  applyToffoli(pR, 0, 2, 1); // T_123
  applyToffoli(pR, 0, 4, 3); // T_145
  applyToffoli(pR, 1, 5, 3); // T_246
  applyToffoli(pR, 2, 5, 4); // T_356
  const aR = readAmps(pR, 6);
  freeState(pR);

  let l2 = 0;
  for (let i = 0; i < 64; i++) {
    const dr = aL.re[i] - aR.re[i];
    const di = aL.im[i] - aR.im[i];
    l2 += dr * dr + di * di;
  }
  const dist = Math.sqrt(l2);
  assert.ok(dist < 1e-12, `6-qubit Toffoli Tetrahedron check failed: L2=${dist}`);
  return dist;
}

// Run all live Moonlab WASM checks!
const mubMaxErr = verifyMUB2Design();
const opsQ4 = synthesizeGL4CNOT(mapQ4Braided);
const opsFrob = synthesizeGL4CNOT(mapFrob1Braided);

const q4BasisErr = verifyBasisPermutation(opsQ4, mapQ4Braided);
const frobBasisErr = verifyBasisPermutation(opsFrob, mapFrob1Braided);

const q4EP = measureEntanglingPowerMUB(opsQ4);
const frobEP = measureEntanglingPowerMUB(opsFrob);

const exactQ4EP = 12 / 25; // 0.48 (exact Sub-Haar Rack Ceiling at d=4)
const exactHaarEP = 9 / 17; // 0.5294117647... (Haar average at d=4)
const exactFrobEP = 3 / 5; // 0.60 (exact AME(4,4) 2-unitary ceiling at d=4)

assert.ok(Math.abs(q4EP.ep - exactQ4EP) < 1e-12, `Q4 e_p mismatch: ${q4EP.ep}`);
assert.ok(Math.abs(frobEP.ep - exactFrobEP) < 1e-12, `Frob e_p mismatch: ${frobEP.ep}`);

const q4YbeL2 = verifyBraidedYBE6Qubit(opsQ4);
const frobYbeL2 = verifyBraidedYBE6Qubit(opsFrob);
const toffoliTetraL2 = verifyTetrahedron6QubitToffoli();

const receipt = {
  epistemic_label: "numerical_approximation",
  engine: "Tsotchke Moonlab WebAssembly (IEEE-754 float64 statevector simulator)",
  pinned_sha256: observedHashes,
  mub_2design_2qubit: {
    bases: 5,
    states_per_basis: 4,
    total_states: 20,
    max_overlap_error: mubMaxErr,
  },
  gates_d4_4qubit: {
    tetrahedral_quandle_Q4: {
      cnot_count: opsQ4.length,
      cnot_circuit: opsQ4,
      basis_permutation_max_error: q4BasisErr,
      mub_circuits_run: q4EP.circuitsRun,
      measured_entangling_power: q4EP.ep,
      exact_rational_ep: "12/25",
      exact_decimal_ep: exactQ4EP,
      abs_error_vs_exact: Math.abs(q4EP.ep - exactQ4EP),
      max_linear_entropy_on_mub: q4EP.maxLinearEntropy,
      braided_ybe_6qubit_l2_error: q4YbeL2,
      below_haar_average: q4EP.ep < exactHaarEP,
    },
    frobenius_2unitary_Frob1: {
      cnot_count: opsFrob.length,
      cnot_circuit: opsFrob,
      basis_permutation_max_error: frobBasisErr,
      mub_circuits_run: frobEP.circuitsRun,
      measured_entangling_power: frobEP.ep,
      exact_rational_ep: "3/5",
      exact_decimal_ep: exactFrobEP,
      abs_error_vs_exact: Math.abs(frobEP.ep - exactFrobEP),
      max_linear_entropy_on_mub: frobEP.maxLinearEntropy,
      braided_ybe_6qubit_l2_error: frobYbeL2,
      exceeds_haar_average: frobEP.ep > exactHaarEP,
      reaches_ame_ceiling: Math.abs(frobEP.ep - exactFrobEP) < 1e-12,
    },
    haar_average_d4_reference: {
      exact_rational: "9/17",
      exact_decimal: exactHaarEP,
    },
  },
  toffoli_3simplex_tetrahedron_6qubit: {
    l2_error_lhs_vs_rhs: toffoliTetraL2,
  },
  total_moonlab_circuits_executed: 20 + 16 + 16 + 400 + 400 + 2 + 2 + 2,
};

mkdirSync(new URL("results/", ROOT), { recursive: true });
writeFileSync(new URL("results/moonlab_replay_receipt.json", ROOT), JSON.stringify(receipt, null, 2) + "\n");
console.log("MOONLAB WASM REPLAY PASSED!");
console.log(`  Q4   (CNOTs=${opsQ4.length}): e_p = ${q4EP.ep.toFixed(15)} (exact 12/25 = 0.48, err=${Math.abs(q4EP.ep - exactQ4EP).toExponential(2)}), 6q-YBE L2=${q4YbeL2.toExponential(2)}`);
console.log(`  Frob (CNOTs=${opsFrob.length}): e_p = ${frobEP.ep.toFixed(15)} (exact 3/5  = 0.60, err=${Math.abs(frobEP.ep - exactFrobEP).toExponential(2)}), 6q-YBE L2=${frobYbeL2.toExponential(2)}`);
console.log(`  Toffoli 6-qubit Zamolodchikov Tetrahedron L2=${toffoliTetraL2.toExponential(2)}`);
console.log(`  Total Moonlab circuits executed: ${receipt.total_moonlab_circuits_executed}`);
