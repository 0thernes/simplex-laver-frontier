/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Tsotchke QGTL Differential-Geometry Stage:
 * Fubini-Study Quantum Geometric Tensor & Geodesic Metric Analysis via QGTL
 * (linked against unmodified vendored MIT
 *  third_party/qgtl/src/quantum_geometric/distributed/differential_geometry.c).
 *
 * Computes in CP^15 (4-qubit / two-ququart Hilbert space C^4 x C^4):
 *   1. Exact Fubini-Study pairwise distance matrices over all 16 basis-mapped
 *      rays under BOTH Tetrahedral Quandle Q_4 and Frobenius 2-Unitary R_Frob^(1),
 *      verifying exact pi/2 unitarity orthogonality across all 120 ray pairs.
 *   2. Exact Fubini-Study quantum metric g_{tt}(theta) along the continuous
 *      1-parameter involutive Frobenius unitary trajectory:
 *         U_Frob(theta) = cos(theta) I - i sin(theta) U_Frob^(1)
 *      interpolating smoothly from Identity (theta=0) to the maximal AME(4,4)
 *      Braided YBE gate U_Frob^(1) (theta=pi/2), compared against the exact
 *      analytic variance g_{tt} = <H^2> - <H>^2 = 1 - <psi0|U_Frob|psi0>^2.
 *   3. Exact Fubini-Study quantum metric g_{tt}(theta) along the continuous
 *      order-3 Tetrahedral Quandle trajectory U_{Q4}(theta) = exp(-i theta H_{Q4})
 *      on a non-eigenstate superposition, compared against its exact analytic value.
 *
 * HONEST LABELLING: numerical_approximation (classical IEEE-754 float64
 * differential geometry via QGTL; NOT quantum hardware and NOT inside Lean 4).
 */
#include "quantum_geometric/distributed/differential_geometry.h"
#include <math.h>
#include <stdio.h>
#include <stdlib.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

static const int Q4_TBL[4][4] = {
    {0, 3, 1, 2},
    {2, 1, 3, 0},
    {3, 0, 2, 1},
    {1, 2, 0, 3}
};

static int q4_perm(int idx) {
    int x = idx >> 2, y = idx & 3;
    return (Q4_TBL[x][y] << 2) | x;
}

static int frob_perm(int idx) {
    static const int mulw[4] = {0, 2, 3, 1};
    static const int mulw2[4] = {0, 3, 1, 2};
    static const int frob[4] = {0, 1, 3, 2};
    int x = idx >> 2, y = idx & 3;
    int u = mulw[x] ^ frob[y];
    int v = mulw2[frob[x]] ^ mulw2[y];
    return (u << 2) | v;
}

/* Continuous 1-parameter Frobenius family U_Frob(theta) |psi0>, where
 * |psi0> = |0, 1> (index 1, mapped to R_Frob(0, 1) = (1, 3) = index 7 != 1).
 * Because U_Frob^2 = I and <psi0|U_Frob|psi0> = 0, the analytic Fubini-Study
 * metric is identically constant: g_{tt}(theta) = 1.0 for all real theta!
 */
static void frob_trajectory_state(double theta, ComplexDouble out[16]) {
    for (int k = 0; k < 16; ++k) {
        out[k].real = 0.0;
        out[k].imag = 0.0;
    }
    int src = 1;            /* |0, 1> */
    int dst = frob_perm(1); /* |1, 3> = 7 */
    out[src].real = cos(theta);
    out[dst].imag = -sin(theta);
}

/* Continuous 1-parameter Tetrahedral Quandle Q_4 trajectory U_{Q4}(theta) |psi0>.
 * Under Q_4, |0, 1> -> |3, 0> -> |1, 3> -> |0, 1> (exact 3-cycle: indices 1 -> 12 -> 7 -> 1).
 * The spectral projectors onto eigenvalues 1, w, w^2 give H_{Q4} with eigenvalues 0, 1, 2
 * on the 3-cycle, so U_{Q4}(theta) = P_0 + e^{-i theta} P_1 + e^{-2i theta} P_2.
 * On |psi0> = |0, 1>, <H> = (0+1+2)/3 = 1, <H^2> = (0+1+4)/3 = 5/3,
 * yielding the exact analytic Fubini-Study metric g_{tt}(theta) = 5/3 - 1 = 2/3!
 */
static void q4_trajectory_state(double theta, ComplexDouble out[16]) {
    for (int k = 0; k < 16; ++k) {
        out[k].real = 0.0;
        out[k].imag = 0.0;
    }
    const double two_pi_3 = 2.0 * M_PI / 3.0;
    int cyc[3] = {1, q4_perm(1), q4_perm(q4_perm(1))}; /* 1, 12, 7 */
    /* Amplitude on cyc[j] = (1/3) sum_{k=0}^2 exp(-i k theta) exp(i k j 2pi/3) */
    for (int j = 0; j < 3; ++j) {
        double re = 0.0, im = 0.0;
        for (int k = 0; k < 3; ++k) {
            double ang = (double)k * ((double)j * two_pi_3 - theta);
            re += cos(ang);
            im += sin(ang);
        }
        out[cyc[j]].real = re / 3.0;
        out[cyc[j]].imag = im / 3.0;
    }
}

int main(void) {
    diffgeo_engine_t *eng = diffgeo_engine_create();
    if (!eng) {
        fprintf(stderr, "[qgtl] FAIL diffgeo_engine_create\n");
        return 1;
    }

    /* 1. Verify exact pi/2 Fubini-Study orthogonality of all 16 basis rays under Q_4 and R_Frob */
    diffgeo_point_t *q4_pts[16], *frob_pts[16];
    for (int i = 0; i < 16; ++i) {
        ComplexDouble vq[16], vf[16];
        for (int k = 0; k < 16; ++k) {
            vq[k].real = (k == q4_perm(i)) ? 1.0 : 0.0;
            vq[k].imag = 0.0;
            vf[k].real = (k == frob_perm(i)) ? 1.0 : 0.0;
            vf[k].imag = 0.0;
        }
        q4_pts[i] = diffgeo_point_create(eng, vq, 16);
        frob_pts[i] = diffgeo_point_create(eng, vf, 16);
    }

    int q4_orth = 0, frob_orth = 0;
    double q4_max_dev = 0.0, frob_max_dev = 0.0;
    for (int a = 0; a < 16; ++a) {
        for (int b = a + 1; b < 16; ++b) {
            double dq = diffgeo_distance(eng, q4_pts[a], q4_pts[b]);
            double df = diffgeo_distance(eng, frob_pts[a], frob_pts[b]);
            double eq = fabs(dq - M_PI / 2.0);
            double ef = fabs(df - M_PI / 2.0);
            if (eq < 1e-12) q4_orth++;
            if (ef < 1e-12) frob_orth++;
            if (eq > q4_max_dev) q4_max_dev = eq;
            if (ef > frob_max_dev) frob_max_dev = ef;
        }
    }
    for (int i = 0; i < 16; ++i) {
        diffgeo_point_destroy(q4_pts[i]);
        diffgeo_point_destroy(frob_pts[i]);
    }

    /* 2. Sweep Fubini-Study quantum metric g_{tt}(theta) via QGTL finite-difference geodesics */
    const double dt = 1e-4;
    double frob_max_g_err = 0.0;
    double q4_max_g_err = 0.0;
    double frob_g_mean = 0.0;
    double q4_g_mean = 0.0;
    const int N_PTS = 21;
    for (int m = 0; m < N_PTS; ++m) {
        double theta = (M_PI * (double)m) / (double)(N_PTS - 1);

        ComplexDouble fm[16], fp[16];
        frob_trajectory_state(theta - dt, fm);
        frob_trajectory_state(theta + dt, fp);
        diffgeo_point_t *pfm = diffgeo_point_create(eng, fm, 16);
        diffgeo_point_t *pfp = diffgeo_point_create(eng, fp, 16);
        double dsf = diffgeo_distance(eng, pfm, pfp);
        double gf = (dsf / (2.0 * dt)) * (dsf / (2.0 * dt));
        diffgeo_point_destroy(pfm);
        diffgeo_point_destroy(pfp);
        frob_g_mean += gf;
        double err_f = fabs(gf - 1.0);
        if (err_f > frob_max_g_err) frob_max_g_err = err_f;

        ComplexDouble qm[16], qp[16];
        q4_trajectory_state(theta - dt, qm);
        q4_trajectory_state(theta + dt, qp);
        diffgeo_point_t *pqm = diffgeo_point_create(eng, qm, 16);
        diffgeo_point_t *pqp = diffgeo_point_create(eng, qp, 16);
        double dsq = diffgeo_distance(eng, pqm, pqp);
        double gq = (dsq / (2.0 * dt)) * (dsq / (2.0 * dt));
        diffgeo_point_destroy(pqm);
        diffgeo_point_destroy(pqp);
        q4_g_mean += gq;
        double err_q = fabs(gq - (2.0 / 3.0));
        if (err_q > q4_max_g_err) q4_max_g_err = err_q;
    }
    frob_g_mean /= (double)N_PTS;
    q4_g_mean /= (double)N_PTS;
    diffgeo_engine_destroy(eng);

    int ok = (q4_orth == 120) && (frob_orth == 120) &&
             (q4_max_dev < 1e-12) && (frob_max_dev < 1e-12) &&
             (frob_max_g_err < 1e-6) && (q4_max_g_err < 1e-6);

    printf("{\n");
    printf("  \"engine\": \"Tsotchke QGTL (differential_geometry.c, MIT)\",\n");
    printf("  \"epistemic_label\": \"numerical_approximation\",\n");
    printf("  \"hilbert_space\": \"CP^15 (C^4 tensor C^4)\",\n");
    printf("  \"basis_ray_orthogonality\": {\n");
    printf("    \"q4_orthogonal_pairs\": %d,\n", q4_orth);
    printf("    \"q4_max_dev_from_pi_over_2\": %.3e,\n", q4_max_dev);
    printf("    \"frob_orthogonal_pairs\": %d,\n", frob_orth);
    printf("    \"frob_max_dev_from_pi_over_2\": %.3e\n", frob_max_dev);
    printf("  },\n");
    printf("  \"fubini_study_metric_trajectories\": {\n");
    printf("    \"points_sampled\": %d,\n", N_PTS);
    printf("    \"frobenius_2unitary_g_tt_mean\": %.12f,\n", frob_g_mean);
    printf("    \"frobenius_2unitary_g_tt_exact\": 1.0,\n");
    printf("    \"frobenius_2unitary_max_abs_error\": %.3e,\n", frob_max_g_err);
    printf("    \"tetrahedral_Q4_g_tt_mean\": %.12f,\n", q4_g_mean);
    printf("    \"tetrahedral_Q4_g_tt_exact\": 0.6666666666666666,\n");
    printf("    \"tetrahedral_Q4_max_abs_error\": %.3e,\n", q4_max_g_err);
    printf("    \"metric_speed_ratio_frob_over_q4\": %.12f\n", frob_g_mean / q4_g_mean);
    printf("  },\n");
    printf("  \"status\": \"%s\"\n", ok ? "PASS" : "FAIL");
    printf("}\n");
    return ok ? 0 : 1;
}
