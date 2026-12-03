/*
 * SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * CBMC bounded model checking harness (Build Standard B25) verifying absence of
 * buffer overflows, integer overflows, and out-of-bounds table accesses in the
 * core Left-Distributive verification kernel (`ld_check_bounded`) and Laver
 * modular projection (`proj1_bounded`).
 *
 * Run with CBMC:
 *   cbmc c/cbmc_harness.c --bounds-check --pointer-check --signed-overflow-check --unsigned-overflow-check --unwind 17
 */
#undef NDEBUG
#include <assert.h>
#include <stdint.h>

#ifdef __CPROVER__
extern uint32_t nondet_uint32(void);
#else
static uint32_t nondet_uint32(void) { return 0U; }
#endif

static int ld_check_bounded(const uint32_t *tbl, uint32_t n) {
    if (!tbl || n == 0U || n > 4U) return -1;
    for (uint32_t x = 0U; x < n; ++x) {
        for (uint32_t y = 0U; y < n; ++y) {
            uint32_t xy = tbl[x * n + y];
            if (xy >= n) return -1;
            for (uint32_t z = 0U; z < n; ++z) {
                uint32_t yz = tbl[y * n + z];
                uint32_t xz = tbl[x * n + z];
                if (yz >= n || xz >= n) return -1;
                if (tbl[x * n + yz] != tbl[xy * n + xz]) return 0;
            }
        }
    }
    return 1;
}

static uint32_t proj1_bounded(uint32_t m, uint32_t x) {
    assert(m >= 1U && m <= 1024U);
    assert(x >= 1U && x <= 2U * m);
    uint32_t r = ((x - 1U) % m) + 1U;
    assert(r >= 1U && r <= m);
    return r;
}

int main(void) {
    uint32_t n = nondet_uint32();
#ifdef __CPROVER__
    __CPROVER_assume(n >= 1U && n <= 4U);
#else
    n = 3U;
#endif
    uint32_t tbl[16];
    for (uint32_t i = 0U; i < n * n; ++i) {
        uint32_t v = nondet_uint32();
#ifdef __CPROVER__
        __CPROVER_assume(v < n);
#else
        v = 0U;
#endif
        tbl[i] = v;
    }
    int rc = ld_check_bounded(tbl, n);
    assert(rc == 0 || rc == 1);
    (void)rc;

    uint32_t m = nondet_uint32();
    uint32_t x = nondet_uint32();
#ifdef __CPROVER__
    __CPROVER_assume(m >= 1U && m <= 1024U);
    __CPROVER_assume(x >= 1U && x <= 2U * m);
#else
    m = 8U;
    x = 13U;
#endif
    uint32_t y = proj1_bounded(m, x);
    assert(y >= 1U && y <= m);
    (void)y;
    return 0;
}
