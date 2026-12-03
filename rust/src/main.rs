// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Alexander Stephen Donahue
//
// Zero-dependency stdlib-only Rust differential oracle and discovery engine.
// Strictly forbids unsafe code across the entire crate.

#![forbid(unsafe_code)]

use std::collections::{BTreeMap, BTreeSet};
use std::env;
use std::fs;
use std::process;

// ---------- 1. Exact Laver Table Engine (A_0 .. A_14, N = 1 .. 16384) ----------

/// Computes Laver table A_n using compressed periodic row storage:
/// Row a (0 <= a < N) has exact period p_a | N and is stored only for columns 0..p_a-1.
/// Values are 0-based in 0..N-1 (where N-1 represents top element 2^n).
fn compute_laver_compressed(n: u32) -> Vec<Vec<u32>> {
    let cap: usize = 1usize << n;
    let mut rows: Vec<Vec<u32>> = vec![Vec::new(); cap];
    // Top row a = N-1: (N-1) * b = b, period = N
    rows[cap - 1] = (0..cap as u32).collect();
    for a in (0..(cap - 1)).rev() {
        let mut row: Vec<u32> = Vec::with_capacity(64);
        let mut cur: u32 = (a + 1) as u32; // a * 0 = a + 1
        row.push(cur);
        while (cur as usize) != cap - 1 {
            let r = &rows[cur as usize];
            let p = r.len();
            // a * (b+1) = (a * b) * (a + 1)
            cur = r[(a + 1) % p];
            row.push(cur);
        }
        rows[a] = row;
    }
    rows
}

fn verify_laver_projection(n: u32) -> bool {
    let low = compute_laver_compressed(n);
    let high = compute_laver_compressed(n + 1);
    let m: usize = 1usize << n;
    let mm: usize = 1usize << (n + 1);
    for a in 0..mm {
        let ra = &high[a];
        let pa = ra.len();
        let al = a % m;
        let rl = &low[al];
        let pl = rl.len();
        for b in 0..mm {
            let v_hi = ra[b % pa] as usize;
            let v_lo = rl[b % pl] as usize;
            // Canonical 1-based quotient: (v_hi + 1) mod m == (v_lo + 1) mod m
            // Equivalently: (v_hi + 1) % m == (v_lo + 1) % m -> v_hi % m == v_lo % m!
            // Wait: 1-based a' = a+1, b' = b+1; 0-based index is (val - 1).
            // Top element 2^{n+1} -> index 2^{n+1}-1; mod 2^n -> 2^n -> index 2^n - 1!
            // Notice (2^{n+1}-1) % 2^n == 2^n - 1! So 0-based mod m is IDENTICAL!
            if (v_hi % m) != v_lo {
                return false;
            }
        }
    }
    true
}

fn run_laver() {
    let mut periods: Vec<(u32, usize, usize)> = Vec::new();
    for n in 0..=14u32 {
        let rows = compute_laver_compressed(n);
        let p1 = rows[0].len();
        periods.push((n, 1usize << n, p1));
    }
    let mut proj_ok = true;
    for n in 0..=7u32 {
        if !verify_laver_projection(n) {
            proj_ok = false;
        }
    }
    println!("{{");
    println!("  \"mode\": \"laver\",");
    println!("  \"projection_tower_n0_to_n7_verified\": {},", proj_ok);
    print!("  \"periods\": [");
    for (i, (n, cap, p)) in periods.iter().enumerate() {
        if i > 0 {
            print!(", ");
        }
        print!("{{\"n\": {}, \"N\": {}, \"period_row1\": {}}}", n, cap, p);
    }
    println!("]");
    println!("}}");
}

// ---------- 2. Simplex Differential Oracle (Tetra2, Pentagon 2&3, OLS 3&4, Racks 2..4) ----------

fn check_tetra2_rust(m: u32) -> bool {
    let mut t = [0u32; 8];
    for k in 0..8u32 {
        t[k as usize] = (m >> (3 * k)) & 7;
    }
    for s in 0..64u32 {
        let (mut x1, mut x2, mut x3, mut x4, mut x5, mut x6) = (
            (s >> 5) & 1,
            (s >> 4) & 1,
            (s >> 3) & 1,
            (s >> 2) & 1,
            (s >> 1) & 1,
            s & 1,
        );
        let mut v = t[((x3 << 2) | (x5 << 1) | x6) as usize];
        x3 = (v >> 2) & 1; x5 = (v >> 1) & 1; x6 = v & 1;
        v = t[((x2 << 2) | (x4 << 1) | x6) as usize];
        x2 = (v >> 2) & 1; x4 = (v >> 1) & 1; x6 = v & 1;
        v = t[((x1 << 2) | (x4 << 1) | x5) as usize];
        x1 = (v >> 2) & 1; x4 = (v >> 1) & 1; x5 = v & 1;
        v = t[((x1 << 2) | (x2 << 1) | x3) as usize];
        x1 = (v >> 2) & 1; x2 = (v >> 1) & 1; x3 = v & 1;
        let lhs = (x1 << 5) | (x2 << 4) | (x3 << 3) | (x4 << 2) | (x5 << 1) | x6;

        let (mut y1, mut y2, mut y3, mut y4, mut y5, mut y6) = (
            (s >> 5) & 1,
            (s >> 4) & 1,
            (s >> 3) & 1,
            (s >> 2) & 1,
            (s >> 1) & 1,
            s & 1,
        );
        v = t[((y1 << 2) | (y2 << 1) | y3) as usize];
        y1 = (v >> 2) & 1; y2 = (v >> 1) & 1; y3 = v & 1;
        v = t[((y1 << 2) | (y4 << 1) | y5) as usize];
        y1 = (v >> 2) & 1; y4 = (v >> 1) & 1; y5 = v & 1;
        v = t[((y2 << 2) | (y4 << 1) | y6) as usize];
        y2 = (v >> 2) & 1; y4 = (v >> 1) & 1; y6 = v & 1;
        v = t[((y3 << 2) | (y5 << 1) | y6) as usize];
        y3 = (v >> 2) & 1; y5 = (v >> 1) & 1; y6 = v & 1;
        let rhs = (y1 << 5) | (y2 << 4) | (y3 << 3) | (y4 << 2) | (y5 << 1) | y6;
        if lhs != rhs {
            return false;
        }
    }
    true
}

fn gen_perms(n: usize) -> Vec<Vec<u8>> {
    let mut out = Vec::new();
    let mut cur: Vec<u8> = (0..n as u8).collect();
    fn heap(k: usize, a: &mut Vec<u8>, out: &mut Vec<Vec<u8>>) {
        if k == 1 {
            out.push(a.clone());
            return;
        }
        heap(k - 1, a, out);
        for i in 0..(k - 1) {
            if k % 2 == 0 {
                a.swap(i, k - 1);
            } else {
                a.swap(0, k - 1);
            }
            heap(k - 1, a, out);
        }
    }
    heap(n, &mut cur, &mut out);
    out.sort();
    out
}

fn gen_latin_squares(d: usize) -> Vec<Vec<u8>> {
    let perms = gen_perms(d);
    let mut squares = Vec::new();
    let mut cur = vec![0u8; d * d];
    fn backtrack(
        row: usize,
        d: usize,
        perms: &[Vec<u8>],
        col_masks: &mut [u8],
        cur: &mut [u8],
        squares: &mut Vec<Vec<u8>>,
    ) {
        if row == d {
            squares.push(cur.to_vec());
            return;
        }
        for p in perms {
            let mut ok = true;
            for c in 0..d {
                if (col_masks[c] & (1u8 << p[c])) != 0 {
                    ok = false;
                    break;
                }
            }
            if !ok {
                continue;
            }
            for c in 0..d {
                col_masks[c] |= 1u8 << p[c];
                cur[row * d + c] = p[c];
            }
            backtrack(row + 1, d, perms, col_masks, cur, squares);
            for c in 0..d {
                col_masks[c] &= !(1u8 << p[c]);
            }
        }
    }
    let mut col_masks = vec![0u8; d];
    backtrack(0, d, &perms, &mut col_masks, &mut cur, &mut squares);
    squares
}

fn is_ols_pair(d: usize, a: &[u8], b: &[u8]) -> bool {
    let mut seen: u32 = 0;
    for i in 0..(d * d) {
        let bit = 1u32 << ((a[i] as usize) * d + (b[i] as usize));
        if (seen & bit) != 0 {
            return false;
        }
        seen |= bit;
    }
    true
}

fn check_braid_ybe(d: usize, a: &[u8], b: &[u8]) -> bool {
    for x in 0..d {
        for y in 0..d {
            let u = a[x * d + y] as usize;
            let v = b[x * d + y] as usize;
            for z in 0..d {
                let c = a[v * d + z] as usize;
                let e = b[v * d + z] as usize;
                let f = a[u * d + c];
                let g = b[u * d + c];
                let b1 = a[y * d + z] as usize;
                let c1 = b[y * d + z] as usize;
                let a1 = a[x * d + b1];
                let b2 = b[x * d + b1] as usize;
                let b3 = a[b2 * d + c1];
                let c2 = b[b2 * d + c1];
                if f != a1 || g != b3 || (e as u8) != c2 {
                    return false;
                }
            }
        }
    }
    true
}

fn check_const_ybe(d: usize, a: &[u8], b: &[u8]) -> bool {
    for x in 0..d {
        for y in 0..d {
            let a1 = a[x * d + y] as usize;
            let b1 = b[x * d + y] as usize;
            for z in 0..d {
                let y1 = a[y * d + z] as usize;
                let z1 = b[y * d + z] as usize;
                let x1 = a[x * d + z1] as usize;
                let z2 = b[x * d + z1];
                let x2 = a[x1 * d + y1];
                let y2 = b[x1 * d + y1];
                let a2 = a[a1 * d + z];
                let c1 = b[a1 * d + z] as usize;
                let b2 = a[b1 * d + c1];
                let c2 = b[b1 * d + c1];
                if x2 != a2 || y2 != b2 || z2 != c2 {
                    return false;
                }
            }
        }
    }
    true
}

fn check_pentagon_pair(d: usize, f: &[u8], g: &[u8]) -> bool {
    for x in 0..d {
        for y in 0..d {
            let xy_f = f[x * d + y] as usize;
            let xy_g = g[x * d + y] as usize;
            for z in 0..d {
                let yz_f = f[y * d + z] as usize;
                let yz_g = g[y * d + z] as usize;
                let u = f[x * d + yz_g] as usize;
                if f[u * d + yz_f] != (xy_f as u8)
                    || g[u * d + yz_f] != f[xy_g * d + z]
                    || g[x * d + yz_g] != g[xy_g * d + z]
                {
                    return false;
                }
            }
        }
    }
    true
}

fn is_ld_table(n: usize, t: &[u8]) -> bool {
    for a in 0..n {
        for b in 0..n {
            let ab = t[a * n + b] as usize;
            for c in 0..n {
                let bc = t[b * n + c] as usize;
                let ac = t[a * n + c] as usize;
                if t[a * n + bc] != t[ab * n + ac] {
                    return false;
                }
            }
        }
    }
    true
}

fn rack_c2(d: usize, t: &[u8]) -> u64 {
    let mut sum: u64 = 0;
    for a in 0..d {
        for c in 0..d {
            let mut eq: u64 = 0;
            for b in 0..d {
                if t[a * d + b] == t[c * d + b] {
                    eq += 1;
                }
            }
            sum += eq * eq;
        }
    }
    sum
}

fn run_simplex() {
    // 1. Exhaustive 8^8 2-color Tetrahedron scan
    let mut tetra_total: u32 = 0;
    let mut tetra_bij: u32 = 0;
    let mut tetra_inv: u32 = 0;
    for m in 0u32..(1u32 << 24) {
        if check_tetra2_rust(m) {
            tetra_total += 1;
            let mut mask = 0u32;
            let mut inv = true;
            for k in 0..8u32 {
                let v = (m >> (3 * k)) & 7;
                mask |= 1u32 << v;
                let vv = (m >> (3 * v)) & 7;
                if vv != k {
                    inv = false;
                }
            }
            if mask == 0xFF {
                tetra_bij += 1;
            }
            if inv {
                tetra_inv += 1;
            }
        }
    }

    // 2. OLS(3) and OLS(4)
    let ls3 = gen_latin_squares(3);
    let mut ols3 = 0u32;
    let mut braid3 = 0u32;
    let mut const3 = 0u32;
    let mut pent3 = 0u32;
    for a in &ls3 {
        for b in &ls3 {
            if is_ols_pair(3, a, b) {
                ols3 += 1;
                if check_braid_ybe(3, a, b) { braid3 += 1; }
                if check_const_ybe(3, a, b) { const3 += 1; }
                if check_pentagon_pair(3, a, b) { pent3 += 1; }
            }
        }
    }
    let ls4 = gen_latin_squares(4);
    let mut ols4 = 0u32;
    let mut braid4 = 0u32;
    let mut const4 = 0u32;
    let mut pent4 = 0u32;
    for a in &ls4 {
        for b in &ls4 {
            if is_ols_pair(4, a, b) {
                ols4 += 1;
                if check_braid_ybe(4, a, b) { braid4 += 1; }
                if check_const_ybe(4, a, b) { const4 += 1; }
                if check_pentagon_pair(4, a, b) { pent4 += 1; }
            }
        }
    }

    // 3. Exhaustive racks & quandles & entangling collision energies c2 for d = 2, 3, 4
    let mut rack_summary = Vec::new();
    for d in 2..=4usize {
        let perms = gen_perms(d);
        let mut r_cnt = 0u32;
        let mut q_cnt = 0u32;
        let mut lat_cnt = 0u32;
        let mut c2_set: BTreeSet<u64> = BTreeSet::new();
        let mut cur = vec![0u8; d * d];
        fn bt_rack(
            row: usize,
            d: usize,
            perms: &[Vec<u8>],
            cur: &mut [u8],
            r_cnt: &mut u32,
            q_cnt: &mut u32,
            lat_cnt: &mut u32,
            c2_set: &mut BTreeSet<u64>,
        ) {
            if row == d {
                if is_ld_table(d, cur) {
                    *r_cnt += 1;
                    let is_q = (0..d).all(|x| cur[x * d + x] == x as u8);
                    if is_q { *q_cnt += 1; }
                    let is_lat = (0..d).all(|y| {
                        let mut m = 0u32;
                        for x in 0..d { m |= 1u32 << cur[x * d + y]; }
                        m == ((1u32 << d) - 1)
                    });
                    if is_lat { *lat_cnt += 1; }
                    c2_set.insert(rack_c2(d, cur));
                }
                return;
            }
            for p in perms {
                for c in 0..d { cur[row * d + c] = p[c]; }
                // Early LD prune on rows <= row:
                // Actually checking full table only at leaf is fast for d<=4 (24^4=331776)!
                bt_rack(row + 1, d, perms, cur, r_cnt, q_cnt, lat_cnt, c2_set);
            }
        }
        bt_rack(0, d, &perms, &mut cur, &mut r_cnt, &mut q_cnt, &mut lat_cnt, &mut c2_set);
        let c2_vec: Vec<u64> = c2_set.into_iter().collect();
        rack_summary.push((d, r_cnt, q_cnt, lat_cnt, c2_vec));
    }

    // 4. Exhaustive Pentagon order 2 and order 3
    let mut pent_o2_lab = 0u32;
    for code in 0u32..256 {
        let mut f = [0u8; 4];
        let mut g = [0u8; 4];
        for i in 0..4 {
            let v = (code >> (2 * i)) & 3;
            f[i] = (v >> 1) as u8;
            g[i] = (v & 1) as u8;
        }
        if check_pentagon_pair(2, &f, &g) {
            pent_o2_lab += 1;
        }
    }
    let mut sgs3: Vec<[u8; 9]> = Vec::new();
    for code in 0u32..19683 {
        let mut g = [0u8; 9];
        let mut tmp = code;
        for i in 0..9 { g[i] = (tmp % 3) as u8; tmp /= 3; }
        let mut assoc = true;
        'outer: for x in 0..3 {
            for y in 0..3 {
                let xy = g[x * 3 + y] as usize;
                for z in 0..3 {
                    if g[x * 3 + (g[y * 3 + z] as usize)] != g[xy * 3 + z] {
                        assoc = false;
                        break 'outer;
                    }
                }
            }
        }
        if assoc { sgs3.push(g); }
    }
    let perms3 = gen_perms(3);
    let mut pent_o3_lab = 0u32;
    let mut pent_o3_orbs: BTreeSet<([u8; 9], [u8; 9])> = BTreeSet::new();
    for g in &sgs3 {
        for fcode in 0u32..19683 {
            let mut f = [0u8; 9];
            let mut tmp = fcode;
            for i in 0..9 { f[i] = (tmp % 3) as u8; tmp /= 3; }
            if check_pentagon_pair(3, &f, g) {
                pent_o3_lab += 1;
                let mut best: Option<([u8; 9], [u8; 9])> = None;
                for p in &perms3 {
                    let mut inv = [0usize; 3];
                    for i in 0..3 { inv[p[i] as usize] = i; }
                    let mut fp = [0u8; 9];
                    let mut gp = [0u8; 9];
                    for x in 0..3 {
                        for y in 0..3 {
                            fp[x * 3 + y] = p[f[inv[x] * 3 + inv[y]] as usize];
                            gp[x * 3 + y] = p[g[inv[x] * 3 + inv[y]] as usize];
                        }
                    }
                    let pair = (fp, gp);
                    if best.is_none() || pair < best.unwrap() {
                        best = Some(pair);
                    }
                }
                pent_o3_orbs.insert(best.unwrap());
            }
        }
    }

    println!("{{");
    println!("  \"mode\": \"simplex\",");
    println!("  \"tetra2\": {{\"total_labeled\": {}, \"bijective_labeled\": {}, \"involutive_total\": {}}},", tetra_total, tetra_bij, tetra_inv);
    println!("  \"pentagon\": {{\"order2_labeled\": {}, \"order3_semigroups\": {}, \"order3_labeled\": {}, \"order3_non_isomorphic\": {}}},",
             pent_o2_lab, sgs3.len(), pent_o3_lab, pent_o3_orbs.len());
    println!("  \"ols3\": {{\"total\": {}, \"braided_ybe\": {}, \"const_ybe\": {}, \"pentagon\": {}}},", ols3, braid3, const3, pent3);
    println!("  \"ols4\": {{\"total\": {}, \"braided_ybe\": {}, \"const_ybe\": {}, \"pentagon\": {}}},", ols4, braid4, const4, pent4);
    print!("  \"racks\": [");
    for (idx, (d, r, q, l, c2v)) in rack_summary.iter().enumerate() {
        if idx > 0 { print!(", "); }
        print!("{{\"d\": {}, \"labeled_racks\": {}, \"labeled_quandles\": {}, \"labeled_latin_racks\": {}, \"c2_spectrum\": {:?}}}", d, r, q, l, c2v);
    }
    println!("]");
    println!("}}");
}

// ---------- 3. Canonical Finite LD-Algebra Library Generator (orders 2, 3, 4, 5, 6, 8, 16) ----------

fn canon_magma(n: usize, t: &[u8], perms: &[Vec<u8>]) -> Vec<u8> {
    let mut best: Option<Vec<u8>> = None;
    let mut buf = vec![0u8; n * n];
    let mut inv = vec![0usize; n];
    for p in perms {
        for i in 0..n { inv[p[i] as usize] = i; }
        for x in 0..n {
            for y in 0..n {
                buf[x * n + y] = p[t[inv[x] * n + inv[y]] as usize];
            }
        }
        if best.is_none() || &buf < best.as_ref().unwrap() {
            best = Some(buf.clone());
        }
    }
    best.unwrap()
}

fn push_ld_model(
    models: &mut Vec<(String, usize, Vec<u8>)>,
    seen: &mut BTreeSet<(usize, Vec<u8>)>,
    name: String,
    n: usize,
    t: Vec<u8>,
) {
    assert!(is_ld_table(n, &t), "Non-LD model constructed: {}", name);
    if seen.insert((n, t.clone())) {
        models.push((name, n, t));
    }
}

fn run_ld_models(out_path: &str) {
    let mut models: Vec<(String, usize, Vec<u8>)> = Vec::new();
    let mut seen: BTreeSet<(usize, Vec<u8>)> = BTreeSet::new();

    // Order 1 trivial
    push_ld_model(&mut models, &mut seen, "trivial_1".to_string(), 1, vec![0]);

    // Exhaustive ALL non-isomorphic LD-algebras of order 2 and order 3!
    for n in [2usize, 3usize] {
        let perms = gen_perms(n);
        let total_codes: u32 = (n as u32).pow((n * n) as u32);
        let mut reps: BTreeSet<Vec<u8>> = BTreeSet::new();
        let mut t = vec![0u8; n * n];
        for code in 0..total_codes {
            let mut tmp = code;
            for i in 0..(n * n) {
                t[i] = (tmp % (n as u32)) as u8;
                tmp /= n as u32;
            }
            if is_ld_table(n, &t) {
                reps.insert(canon_magma(n, &t, &perms));
            }
        }
        for (idx, r) in reps.into_iter().enumerate() {
            push_ld_model(&mut models, &mut seen, format!("ld_n{}_{:03}", n, idx), n, r);
        }
    }

    // Order 4: ALL non-isomorphic racks of order 4 + direct products + extensions + Laver A_2!
    {
        let perms4 = gen_perms(4);
        let mut rack4_reps: BTreeSet<Vec<u8>> = BTreeSet::new();
        let mut cur = vec![0u8; 16];
        for p0 in &perms4 {
            cur[0..4].copy_from_slice(p0);
            for p1 in &perms4 {
                cur[4..8].copy_from_slice(p1);
                for p2 in &perms4 {
                    cur[8..12].copy_from_slice(p2);
                    for p3 in &perms4 {
                        cur[12..16].copy_from_slice(p3);
                        if is_ld_table(4, &cur) {
                            rack4_reps.insert(canon_magma(4, &cur, &perms4));
                        }
                    }
                }
            }
        }
        for (idx, r) in rack4_reps.into_iter().enumerate() {
            push_ld_model(&mut models, &mut seen, format!("rack_n4_{:03}", idx), 4, r);
        }

        let ld2: Vec<Vec<u8>> = models.iter().filter(|m| m.1 == 2).map(|m| m.2.clone()).collect();
        for (i, a) in ld2.iter().enumerate() {
            for (j, b) in ld2.iter().enumerate() {
                if j < i { continue; }
                let mut prod = vec![0u8; 16];
                for x1 in 0..2 {
                    for x2 in 0..2 {
                        for y1 in 0..2 {
                            for y2 in 0..2 {
                                let x = x1 * 2 + x2;
                                let y = y1 * 2 + y2;
                                let z1 = a[x1 * 2 + y1] as usize;
                                let z2 = b[x2 * 2 + y2] as usize;
                                prod[x * 4 + y] = (z1 * 2 + z2) as u8;
                            }
                        }
                    }
                }
                push_ld_model(&mut models, &mut seen, format!("prod2x2_{}_{}", i, j), 4, canon_magma(4, &prod, &perms4));
            }
        }

        let ld3: Vec<Vec<u8>> = models.iter().filter(|m| m.1 == 3).map(|m| m.2.clone()).collect();
        let mut ext4_reps: BTreeSet<Vec<u8>> = BTreeSet::new();
        for a in &ld3 {
            let mut ext1 = vec![0u8; 16];
            for x in 0..3 {
                for y in 0..3 { ext1[x * 4 + y] = a[x * 3 + y]; }
                ext1[x * 4 + 3] = 3;
            }
            for y in 0..4 { ext1[12 + y] = y as u8; }
            if is_ld_table(4, &ext1) { ext4_reps.insert(canon_magma(4, &ext1, &perms4)); }

            let mut ext2 = vec![0u8; 16];
            for x in 0..3 {
                for y in 0..3 { ext2[x * 4 + y] = a[x * 3 + y]; }
                ext2[x * 4 + 3] = 3;
            }
            for y in 0..4 { ext2[12 + y] = 3; }
            if is_ld_table(4, &ext2) { ext4_reps.insert(canon_magma(4, &ext2, &perms4)); }

            let mut ext3 = vec![0u8; 16];
            for x in 0..4 {
                for y in 0..4 {
                    let rx = if x == 3 { 0 } else { x };
                    let ry = if y == 3 { 0 } else { y };
                    ext3[x * 4 + y] = a[rx * 3 + ry];
                }
            }
            if is_ld_table(4, &ext3) { ext4_reps.insert(canon_magma(4, &ext3, &perms4)); }

            let mut ext4 = vec![0u8; 16];
            for x in 0..3 {
                for y in 0..3 { ext4[x * 4 + y] = a[x * 3 + y]; }
                ext4[x * 4 + 3] = 3;
            }
            for y in 0..3 { ext4[12 + y] = a[y]; }
            ext4[15] = 3;
            if is_ld_table(4, &ext4) { ext4_reps.insert(canon_magma(4, &ext4, &perms4)); }
        }
        for (idx, r) in ext4_reps.into_iter().enumerate() {
            push_ld_model(&mut models, &mut seen, format!("ext_n4_{:03}", idx), 4, r);
        }
    }

    // Laver tables A_2 (n=4), A_3 (n=8), A_4 (n=16)!
    for k in [2u32, 3u32, 4u32] {
        let rows = compute_laver_compressed(k);
        let cap = 1usize << k;
        let mut flat = vec![0u8; cap * cap];
        for a in 0..cap {
            let p = rows[a].len();
            for b in 0..cap {
                flat[a * cap + b] = rows[a][b % p] as u8;
            }
        }
        push_ld_model(&mut models, &mut seen, format!("laver_A{}", k), cap, flat);
    }

    // Affine Alexander quandles (Z/mZ, (1-a)*x + a*y mod m) for m=5, 6, 7, 8, 9
    for m in [5usize, 6, 7, 8, 9] {
        for a in 1..m {
            let mut t = vec![0u8; m * m];
            let coeff_x = (m + 1 - a) % m;
            for x in 0..m {
                for y in 0..m {
                    t[x * m + y] = ((coeff_x * x + a * y) % m) as u8;
                }
            }
            if is_ld_table(m, &t) {
                push_ld_model(&mut models, &mut seen, format!("alex_m{}_a{}", m, a), m, t);
            }
        }
    }

    // Cyclic permutation racks (x * y = (y + 1) mod m) for m = 5, 6, 7, 8, 12
    for m in [5usize, 6, 7, 8, 12] {
        let mut t = vec![0u8; m * m];
        for x in 0..m {
            for y in 0..m {
                t[x * m + y] = ((y + 1) % m) as u8;
            }
        }
        push_ld_model(&mut models, &mut seen, format!("shift_rack_m{}", m), m, t);
    }

    // Conjugation quandle on the 6 transpositions of S_4
    {
        let trans: [(usize, usize); 6] = [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)];
        let apply = |tr: (usize, usize), v: usize| -> usize {
            if v == tr.0 { tr.1 } else if v == tr.1 { tr.0 } else { v }
        };
        let mut t = vec![0u8; 36];
        for i in 0..6 {
            for j in 0..6 {
                let a = apply(trans[i], trans[j].0);
                let b = apply(trans[i], trans[j].1);
                let pair = if a < b { (a, b) } else { (b, a) };
                let k = trans.iter().position(|&p| p == pair).unwrap();
                t[i * 6 + j] = k as u8;
            }
        }
        push_ld_model(&mut models, &mut seen, "s4_transpositions_kei_6".to_string(), 6, t);
    }

    // Conjugation quandle on the 8 3-cycles of A_4
    {
        let cyc3: [[usize; 4]; 8] = [
            [1,2,0,3], [2,0,1,3],
            [1,3,2,0], [3,0,2,1],
            [2,1,3,0], [3,1,0,2],
            [0,2,3,1], [0,3,1,2],
        ];
        let mut t = vec![0u8; 64];
        for i in 0..8 {
            let p = cyc3[i];
            let mut pinv = [0usize; 4];
            for k in 0..4 { pinv[p[k]] = k; }
            for j in 0..8 {
                let q = cyc3[j];
                let mut conj = [0usize; 4];
                for x in 0..4 { conj[x] = p[q[pinv[x]]]; }
                let idx = cyc3.iter().position(|&c| c == conj).unwrap();
                t[i * 8 + j] = idx as u8;
            }
        }
        push_ld_model(&mut models, &mut seen, "a4_3cycles_quandle_8".to_string(), 8, t);
    }

    // Non-bijective shift-with-sink shelves (x * y = min(y+1, m-1))
    for m in [4usize, 5, 6] {
        let mut t = vec![0u8; m * m];
        for x in 0..m {
            for y in 0..m {
                t[x * m + y] = if y + 1 < m { (y + 1) as u8 } else { (m - 1) as u8 };
            }
        }
        push_ld_model(&mut models, &mut seen, format!("nilpotent_shift_m{}", m), m, t);
    }

    // Conjugation quandle on S_3
    {
        let s3 = gen_perms(3);
        let mut t = vec![0u8; 36];
        for i in 0..6 {
            let mut inv = [0usize; 3];
            for k in 0..3 { inv[s3[i][k] as usize] = k; }
            for j in 0..6 {
                let mut conj = vec![0u8; 3];
                for k in 0..3 { conj[k] = s3[i][s3[j][inv[k]] as usize]; }
                let idx = s3.iter().position(|p| p == &conj).unwrap();
                t[i * 6 + j] = idx as u8;
            }
        }
        push_ld_model(&mut models, &mut seen, "conj_s3_quandle_6".to_string(), 6, t);
    }

    // Write deterministic JSON library
    let mut json = String::new();
    json.push_str("{\n  \"count\": ");
    json.push_str(&models.len().to_string());
    json.push_str(",\n  \"models\": [\n");
    for (idx, (name, n, t)) in models.iter().enumerate() {
        if idx > 0 { json.push_str(",\n"); }
        json.push_str(&format!("    {{\"id\": {}, \"name\": \"{}\", \"n\": {}, \"table\": {:?}}}", idx, name, n, t));
    }
    json.push_str("\n  ]\n}\n");
    fs::write(out_path, json).expect("failed to write ld_models_library.json");
    let mut by_n: BTreeMap<usize, usize> = BTreeMap::new();
    for (_, n, _) in &models { *by_n.entry(*n).or_insert(0) += 1; }
    println!("{{\"mode\": \"ld-models\", \"total_models\": {}, \"by_order\": {:?}, \"output\": \"{}\"}}",
             models.len(), by_n, out_path);
}

fn main() {
    let args: Vec<String> = env::args().collect();
    if args.len() < 2 {
        eprintln!("Usage: simplex-laver-rust <laver|simplex|ld-models [out_path]>");
        process::exit(2);
    }
    match args[1].as_str() {
        "laver" => run_laver(),
        "simplex" => run_simplex(),
        "ld-models" => {
            let out = if args.len() >= 3 { &args[2] } else { "data/ld_models_library.json" };
            run_ld_models(out);
        }
        other => {
            eprintln!("Unknown mode: {}", other);
            process::exit(2);
        }
    }
}
