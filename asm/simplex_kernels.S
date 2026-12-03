/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Hand-written x86-64 GAS assembly kernels (AT&T syntax) for:
 *   1. sl_asm_check_ld_u8(const uint8_t *table, uint32_t n)
 *      Exact O(n^3) Left Self-Distributivity checker:
 *      forall a,b,c < n: T[a, T[b, c]] == T[T[a, b], T[a, c]].
 *   2. sl_asm_check_tetra2(uint64_t packed_map)
 *      Zero-memory-access bit-parallel checker for the 2-color
 *      Zamolodchikov Tetrahedron Equation on all 64 states of {0,1}^6:
 *      T123 o T145 o T246 o T356 == T356 o T246 o T145 o T123.
 *   3. sl_asm_laver_row_period(const uint32_t *row, uint32_t N)
 *      Exact scan for the first index 0 <= b < N with row[b] == N (1-based period b+1).
 *
 * Supports both Windows x64 ABI (rcx, rdx) and Linux SysV AMD64 ABI (rdi, rsi).
 */

    .text

/* ------------------------------------------------------------------
 * uint32_t sl_asm_check_ld_u8(const uint8_t *table, uint32_t n)
 * ------------------------------------------------------------------ */
    .globl sl_asm_check_ld_u8
sl_asm_check_ld_u8:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
#if defined(_WIN32) || defined(__MINGW32__) || defined(__CYGWIN__)
    movq %rcx, %r8          /* r8  = table */
    movl %edx, %r9d         /* r9  = n (zero-extended) */
#else
    movq %rdi, %r8          /* r8  = table */
    movl %esi, %r9d         /* r9  = n (zero-extended) */
#endif
    testq %r8, %r8
    jz .Lld_fail
    testl %r9d, %r9d
    jz .Lld_ok              /* empty magma is vacuously LD */

    xorq %r10, %r10         /* a = 0 */
    xorq %r11, %r11         /* a_off = a * n */
.Lld_loop_a:
    xorq %r12, %r12         /* b = 0 */
    xorq %r13, %r13         /* b_off = b * n */
.Lld_loop_b:
    leaq (%r11, %r12), %rax
    movzbl (%r8, %rax), %r14d   /* ab = T[a*n + b] */
    cmpq %r9, %r14
    jae .Lld_fail               /* out-of-range guard */
    imulq %r9, %r14             /* ab_off = ab * n */

    xorq %r15, %r15         /* c = 0 */
.Lld_loop_c:
    leaq (%r13, %r15), %rax
    movzbl (%r8, %rax), %ebx    /* bc = T[b*n + c] */
    cmpq %r9, %rbx
    jae .Lld_fail
    leaq (%r11, %rbx), %rax
    movzbl (%r8, %rax), %ebp    /* lhs = T[a*n + bc] */

    leaq (%r11, %r15), %rax
    movzbl (%r8, %rax), %ebx    /* ac = T[a*n + c] */
    cmpq %r9, %rbx
    jae .Lld_fail
    leaq (%r14, %rbx), %rax
    movzbl (%r8, %rax), %eax    /* rhs = T[ab*n + ac] */

    cmpl %eax, %ebp
    jne .Lld_fail

    incq %r15
    cmpq %r9, %r15
    jb .Lld_loop_c

    incq %r12
    addq %r9, %r13
    cmpq %r9, %r12
    jb .Lld_loop_b

    incq %r10
    addq %r9, %r11
    cmpq %r9, %r10
    jb .Lld_loop_a

.Lld_ok:
    movl $1, %eax
    jmp .Lld_ret
.Lld_fail:
    xorl %eax, %eax
.Lld_ret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret

/* ------------------------------------------------------------------
 * uint32_t sl_asm_check_tetra2(uint64_t packed_map)
 *
 * packed_map holds T(k) in bits [3*k .. 3*k+2] for k in 0..7,
 * where k = (x<<2) | (y<<1) | z and T(k) = (x'<<2) | (y'<<1) | z'.
 * Checks LHS = T123(T145(T246(T356(s)))) == RHS = T356(T246(T145(T123(s))))
 * for all 64 bit-patterns s in 0..63 (b1=bit5, b2=bit4, b3=bit3, b4=bit2, b5=bit1, b6=bit0).
 * ------------------------------------------------------------------ */
    .globl sl_asm_check_tetra2
sl_asm_check_tetra2:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
#if defined(_WIN32) || defined(__MINGW32__) || defined(__CYGWIN__)
    movq %rcx, %r8          /* r8 = packed_map */
#else
    movq %rdi, %r8          /* r8 = packed_map */
#endif
    xorl %r9d, %r9d         /* s = 0 .. 63 */
.Lt2_loop:
    /* ---------- LHS: T356 -> T246 -> T145 -> T123 ---------- */
    movl %r9d, %r10d        /* state = s */

    /* Apply T356: bits (3, 1, 0) */
    movl %r10d, %eax
    shrl $1, %eax
    andl $4, %eax           /* b3 -> bit2 */
    movl %r10d, %edx
    andl $3, %edx           /* b5,b6 -> bits 1,0 */
    orl %edx, %eax          /* idx */
    leal (%eax, %eax, 2), %ecx  /* cl = 3 * idx */
    movq %r8, %rdx
    shrq %cl, %rdx
    andl $7, %edx           /* out = (x3'<<2)|(x5'<<1)|x6' */
    andl $0x34, %r10d       /* clear bits 3,1,0 (keep 5,4,2 = 0b110100 = 0x34) */
    movl %edx, %eax
    andl $4, %eax
    shll $1, %eax           /* x3' -> bit3 */
    orl %eax, %r10d
    andl $3, %edx           /* x5',x6' -> bits 1,0 */
    orl %edx, %r10d

    /* Apply T246: bits (4, 2, 0) */
    movl %r10d, %eax
    shrl $2, %eax
    andl $4, %eax           /* b2 -> bit2 */
    movl %r10d, %edx
    shrl $1, %edx
    andl $2, %edx           /* b4 -> bit1 */
    orl %edx, %eax
    movl %r10d, %edx
    andl $1, %edx           /* b6 -> bit0 */
    orl %edx, %eax
    leal (%eax, %eax, 2), %ecx
    movq %r8, %rdx
    shrq %cl, %rdx
    andl $7, %edx
    andl $0x2A, %r10d       /* keep bits 5,3,1 = 0b101010 = 0x2A */
    movl %edx, %eax
    andl $4, %eax
    shll $2, %eax           /* bit4 */
    orl %eax, %r10d
    movl %edx, %eax
    andl $2, %eax
    shll $1, %eax           /* bit2 */
    orl %eax, %r10d
    andl $1, %edx           /* bit0 */
    orl %edx, %r10d

    /* Apply T145: bits (5, 2, 1) */
    movl %r10d, %eax
    shrl $3, %eax
    andl $4, %eax           /* b1 -> bit2 */
    movl %r10d, %edx
    shrl $1, %edx
    andl $3, %edx           /* b4,b5 -> bits 1,0 */
    orl %edx, %eax
    leal (%eax, %eax, 2), %ecx
    movq %r8, %rdx
    shrq %cl, %rdx
    andl $7, %edx
    andl $0x19, %r10d       /* keep bits 4,3,0 = 0b011001 = 0x19 */
    movl %edx, %eax
    andl $4, %eax
    shll $3, %eax           /* bit5 */
    orl %eax, %r10d
    andl $3, %edx
    shll $1, %edx           /* bits 2,1 */
    orl %edx, %r10d

    /* Apply T123: bits (5, 4, 3) */
    movl %r10d, %eax
    shrl $3, %eax           /* b1,b2,b3 -> bits 2,1,0 */
    leal (%eax, %eax, 2), %ecx
    movq %r8, %rdx
    shrq %cl, %rdx
    andl $7, %edx
    andl $0x07, %r10d       /* keep bits 2,1,0 */
    shll $3, %edx
    orl %edx, %r10d
    movl %r10d, %r11d       /* r11d = LHS */

    /* ---------- RHS: T123 -> T145 -> T246 -> T356 ---------- */
    movl %r9d, %r10d        /* state = s */

    /* Apply T123: bits (5, 4, 3) */
    movl %r10d, %eax
    shrl $3, %eax
    leal (%eax, %eax, 2), %ecx
    movq %r8, %rdx
    shrq %cl, %rdx
    andl $7, %edx
    andl $0x07, %r10d
    shll $3, %edx
    orl %edx, %r10d

    /* Apply T145: bits (5, 2, 1) */
    movl %r10d, %eax
    shrl $3, %eax
    andl $4, %eax
    movl %r10d, %edx
    shrl $1, %edx
    andl $3, %edx
    orl %edx, %eax
    leal (%eax, %eax, 2), %ecx
    movq %r8, %rdx
    shrq %cl, %rdx
    andl $7, %edx
    andl $0x19, %r10d
    movl %edx, %eax
    andl $4, %eax
    shll $3, %eax
    orl %eax, %r10d
    andl $3, %edx
    shll $1, %edx
    orl %edx, %r10d

    /* Apply T246: bits (4, 2, 0) */
    movl %r10d, %eax
    shrl $2, %eax
    andl $4, %eax
    movl %r10d, %edx
    shrl $1, %edx
    andl $2, %edx
    orl %edx, %eax
    movl %r10d, %edx
    andl $1, %edx
    orl %edx, %eax
    leal (%eax, %eax, 2), %ecx
    movq %r8, %rdx
    shrq %cl, %rdx
    andl $7, %edx
    andl $0x2A, %r10d
    movl %edx, %eax
    andl $4, %eax
    shll $2, %eax
    orl %eax, %r10d
    movl %edx, %eax
    andl $2, %eax
    shll $1, %eax
    orl %eax, %r10d
    andl $1, %edx
    orl %edx, %r10d

    /* Apply T356: bits (3, 1, 0) */
    movl %r10d, %eax
    shrl $1, %eax
    andl $4, %eax
    movl %r10d, %edx
    andl $3, %edx
    orl %edx, %eax
    leal (%eax, %eax, 2), %ecx
    movq %r8, %rdx
    shrq %cl, %rdx
    andl $7, %edx
    andl $0x34, %r10d
    movl %edx, %eax
    andl $4, %eax
    shll $1, %eax
    orl %eax, %r10d
    andl $3, %edx
    orl %edx, %r10d

    cmpl %r10d, %r11d
    jne .Lt2_fail

    incl %r9d
    cmpl $64, %r9d
    jb .Lt2_loop

    movl $1, %eax
    jmp .Lt2_ret
.Lt2_fail:
    xorl %eax, %eax
.Lt2_ret:
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret

/* ------------------------------------------------------------------
 * uint32_t sl_asm_laver_row_period(const uint32_t *row, uint32_t N)
 * Returns smallest 1-based p (1 <= p <= N) such that row[p-1] == N,
 * or 0 on NULL / invalid / not found.
 * ------------------------------------------------------------------ */
    .globl sl_asm_laver_row_period
sl_asm_laver_row_period:
#if defined(_WIN32) || defined(__MINGW32__) || defined(__CYGWIN__)
    movq %rcx, %r8          /* row */
    movl %edx, %r9d         /* N */
#else
    movq %rdi, %r8          /* row */
    movl %esi, %r9d         /* N */
#endif
    testq %r8, %r8
    jz .Llp_zero
    testl %r9d, %r9d
    jz .Llp_zero
    xorl %eax, %eax         /* idx = 0 */
.Llp_loop:
    cmpl %r9d, (%r8, %rax, 4)
    je .Llp_found
    incl %eax
    cmpl %r9d, %eax
    jb .Llp_loop
.Llp_zero:
    xorl %eax, %eax
    ret
.Llp_found:
    incl %eax               /* 1-based period */
    ret

#if defined(__linux__) && defined(__ELF__)
    .section .note.GNU-stack,"",@progbits
#endif
