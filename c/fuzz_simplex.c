/*
 * SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * LLVM libFuzzer differential fuzz harness comparing the x86-64 GAS Assembly
 * kernels (`asm_ld_check`, `asm_tetra2_check`) against ISO C11 references.
 *
 * Build on Linux/macOS with Clang + AddressSanitizer/UBSan:
 *   clang -O2 -std=c11 -Wall -Wextra -Werror -fsanitize=fuzzer,address,undefined \
 *         c/fuzz_simplex.c asm/simplex_kernels.S -o c/bin/fuzz_simplex
 */
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

extern int asm_ld_check(const uint32_t *tbl, uint32_t n);
extern int asm_tetra2_check(uint32_t code);

static int ref_ld_check(const uint32_t *tbl, uint32_t n) {
    if (!tbl || n == 0 || n > 16) return -1;
    for (uint32_t x = 0; x < n; ++x) {
        for (uint32_t y = 0; y < n; ++y) {
            uint32_t xy = tbl[x * n + y];
            if (xy >= n) return -1;
            for (uint32_t z = 0; z < n; ++z) {
                uint32_t yz = tbl[y * n + z];
                uint32_t xz = tbl[x * n + z];
                if (yz >= n || xz >= n) return -1;
                if (tbl[x * n + yz] != tbl[xy * n + xz]) return 0;
            }
        }
    }
    return 1;
}

static int ref_tetra2_check(uint32_t code) {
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

int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    if (size < 4) return 0;
    uint32_t code = ((uint32_t)data[0]) | ((uint32_t)data[1] << 8) | ((uint32_t)data[2] << 16);
    code &= 0x00FFFFFFU;
    if (asm_tetra2_check(code) != ref_tetra2_check(code)) abort();

    uint32_t n = (uint32_t)(data[3] % 5U) + 1U;
    uint32_t tbl[25];
    for (uint32_t i = 0; i < n * n; ++i) {
        uint8_t byte_val = (4U + i < size) ? data[4U + i] : (uint8_t)i;
        tbl[i] = (uint32_t)(byte_val % n);
    }
    if (asm_ld_check(tbl, n) != ref_ld_check(tbl, n)) abort();
    return 0;
}
