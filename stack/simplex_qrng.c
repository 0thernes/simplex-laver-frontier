/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Tsotchke QRNG Deterministic 64-Bit Mixer & Randomized Algebraic Stress-Test Engine
 * Uses the verbatim MIT-licensed mixers from third_party/quantum_rng/src/quantum_rng/quantum_rng.c
 * (Copyright (c) 2024 Tsotchke, commit 1a77e77).
 *
 * HONEST LABELLING: Ordinary deterministic 64-bit classical integer mixer
 * ("quantum-inspired" constant names from upstream); NOT hardware quantum randomness.
 */
#include <inttypes.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

/* ---- BEGIN UPSTREAM (verbatim from tsotchke/quantum_rng, MIT) ----------- */
#define QRNG_FINE_STRUCTURE 0x7297352743776A1BULL
#define QRNG_PLANCK 0x6955927086495225ULL
#define QRNG_GOLDEN_RATIO 0x9E3779B97F4A7C15ULL
#define QRNG_SQRT2 0x6A09E667F3BCC908ULL
#define QRNG_HEISENBERG 0xC13FA9A902A6328FULL
#define QRNG_SCHRODINGER 0x91E10DA5C79E7B1DULL
#define QRNG_PAULI_X 0x4C957F2D8A1E6B3CULL
#define QRNG_PAULI_Y 0xD3E99E3B6C1A4F78ULL
#define QRNG_PAULI_Z 0x8F142FC07892A5B6ULL

static inline uint64_t splitmix64(uint64_t x) {
    x ^= x >> 30;
    x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27;
    x *= 0x94d049bb133111ebULL;
    x ^= x >> 31;
    x *= QRNG_HEISENBERG;
    x ^= x >> 29;
    return x;
}

static inline uint64_t hadamard_mix(uint64_t x) {
    x = splitmix64(x);
    x ^= QRNG_PAULI_X * (x >> 12);
    x *= QRNG_FINE_STRUCTURE;
    x ^= QRNG_PAULI_Y * (x >> 25);
    x *= QRNG_PLANCK;
    x ^= QRNG_PAULI_Z * (x >> 27);
    x *= QRNG_SCHRODINGER;
    x ^= x >> 13;
    return x;
}

static uint64_t absorb_seed(const uint8_t *seed, size_t seed_len) {
    uint64_t h = QRNG_SQRT2 ^ splitmix64((uint64_t)seed_len + QRNG_GOLDEN_RATIO);
    for (size_t i = 0; i < seed_len; i++) {
        h ^= (uint64_t)seed[i] + QRNG_GOLDEN_RATIO + (h << 6) + (h >> 2);
        h = hadamard_mix(h);
    }
    return h ^ splitmix64((uint64_t)seed_len);
}
/* ---- END UPSTREAM ------------------------------------------------------- */

static int is_ld3(const uint8_t t[9]) {
    for (int x = 0; x < 3; ++x)
        for (int y = 0; y < 3; ++y) {
            int xy = t[x * 3 + y];
            for (int z = 0; z < 3; ++z)
                if (t[x * 3 + t[y * 3 + z]] != t[xy * 3 + t[x * 3 + z]])
                    return 0;
        }
    return 1;
}

static int is_assoc3(const uint8_t t[9]) {
    for (int x = 0; x < 3; ++x)
        for (int y = 0; y < 3; ++y) {
            int xy = t[x * 3 + y];
            for (int z = 0; z < 3; ++z)
                if (t[xy * 3 + z] != t[x * 3 + t[y * 3 + z]])
                    return 0;
        }
    return 1;
}

static int is_tetra2(uint32_t code) {
    uint8_t R[8];
    for (int i = 0; i < 8; ++i) R[i] = (uint8_t)((code >> (3 * i)) & 7U);
    for (int s = 0; s < 64; ++s) {
        int a = (s >> 5) & 1, b = (s >> 4) & 1, c = (s >> 3) & 1;
        int d = (s >> 2) & 1, e = (s >> 1) & 1, f = s & 1;
        int t = R[(a << 2) | (b << 1) | c];
        int a1 = (t >> 2) & 1, b1 = (t >> 1) & 1, c1 = t & 1;
        t = R[(a1 << 2) | (d << 1) | e];
        int a2 = (t >> 2) & 1, d1 = (t >> 1) & 1, e1 = t & 1;
        t = R[(b1 << 2) | (d1 << 1) | f];
        int b2 = (t >> 2) & 1, d2 = (t >> 1) & 1, f1 = t & 1;
        t = R[(c1 << 2) | (e1 << 1) | f1];
        int lhs = (a2 << 5) | (b2 << 4) | (((t >> 2) & 1) << 3) | (d2 << 2) | (((t >> 1) & 1) << 1) | (t & 1);

        t = R[(c << 2) | (e << 1) | f];
        int rc1 = (t >> 2) & 1, re1 = (t >> 1) & 1, rf1 = t & 1;
        t = R[(b << 2) | (d << 1) | rf1];
        int rb1 = (t >> 2) & 1, rd1 = (t >> 1) & 1, rf2 = t & 1;
        t = R[(a << 2) | (rd1 << 1) | re1];
        int ra1 = (t >> 2) & 1, rd2 = (t >> 1) & 1, re2 = t & 1;
        t = R[(ra1 << 2) | (rb1 << 1) | rc1];
        int rhs = (((t >> 2) & 1) << 5) | (((t >> 1) & 1) << 4) | ((t & 1) << 3) | (rd2 << 2) | (re2 << 1) | rf2;
        if (lhs != rhs) return 0;
    }
    return 1;
}

int main(void) {
    const uint64_t seed = 20261204ULL;
    uint8_t le64[8];
    for (int i = 0; i < 8; ++i) le64[i] = (uint8_t)(seed >> (8 * i));
    uint64_t state = absorb_seed(le64, 8);

    int kat_ok = (splitmix64(1) == 0x6b6a95bfe299a90eULL) &&
                 (hadamard_mix(1) == 0x7590e4342b418e25ULL) &&
                 (splitmix64(0) == 0ULL) &&
                 (hadamard_mix(0) == 0ULL);
    if (!kat_ok) return 1;

    uint64_t first5[5];
    for (int i = 0; i < 5; ++i) {
        first5[i] = hadamard_mix(state + (uint64_t)(i + 1) * QRNG_GOLDEN_RATIO);
    }

    /* Paired 64-batch statistical comparison: Tsotchke QRNG mixer vs standard PCG32 LCG */
    const int BATCHES = 64;
    const int TRIALS = 4000;
    uint64_t pcg_state = 0x853c49e6748fea9bULL ^ seed;
    uint64_t qrng_step = 10ULL;

    printf("{\n");
    printf("  \"engine\": \"Tsotchke quantum_rng C11 mixer (MIT)\",\n");
    printf("  \"epistemic_label\": \"numerical_approximation\",\n");
    printf("  \"honest_label\": \"Deterministic classical 64-bit mixer (NOT hardware quantum randomness)\",\n");
    printf("  \"seed\": %" PRIu64 ",\n", seed);
    printf("  \"kat_passed\": true,\n");
    printf("  \"first5\": [\"%016" PRIx64 "\",\"%016" PRIx64 "\",\"%016" PRIx64 "\",\"%016" PRIx64 "\",\"%016" PRIx64 "\"],\n",
           first5[0], first5[1], first5[2], first5[3], first5[4]);
    printf("  \"batches\": %d,\n", BATCHES);
    printf("  \"trials_per_batch\": %d,\n", TRIALS);
    printf("  \"paired_batch_counts\": [\n");

    for (int b = 0; b < BATCHES; ++b) {
        int q_ld = 0, q_as = 0, q_t2 = 0;
        int p_ld = 0, p_as = 0, p_t2 = 0;
        for (int t = 0; t < TRIALS; ++t) {
            uint64_t rq = hadamard_mix(state + (qrng_step++) * QRNG_GOLDEN_RATIO);
            uint64_t rq_code = rq % 19683ULL;
            uint8_t tbl_q[9];
            for (int k = 0; k < 9; ++k) { tbl_q[k] = (uint8_t)(rq_code % 3ULL); rq_code /= 3ULL; }
            q_ld += is_ld3(tbl_q);
            q_as += is_assoc3(tbl_q);
            q_t2 += is_tetra2((uint32_t)((rq >> 24) & 0x00FFFFFFU));

            pcg_state = pcg_state * 6364136223846793005ULL + 1442695040888963407ULL;
            uint64_t rp = pcg_state ^ (pcg_state >> 27);
            rp *= 0x2545F4914F6CDD1DULL;
            uint64_t rp_code = rp % 19683ULL;
            uint8_t tbl_p[9];
            for (int k = 0; k < 9; ++k) { tbl_p[k] = (uint8_t)(rp_code % 3ULL); rp_code /= 3ULL; }
            p_ld += is_ld3(tbl_p);
            p_as += is_assoc3(tbl_p);
            p_t2 += is_tetra2((uint32_t)((rp >> 24) & 0x00FFFFFFU));
        }
        printf("    [%d, %d, %d, %d, %d, %d]%s\n",
               q_ld, p_ld, q_as, p_as, q_t2, p_t2, (b + 1 < BATCHES) ? "," : "");
    }
    printf("  ]\n");
    printf("}\n");
    return 0;
}
