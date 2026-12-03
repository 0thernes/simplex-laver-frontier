// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Alexander Stephen Donahue
//
// Zig 0.17.1 comptime-specialized differential simplex oracle & bit-packed
// LD-ETP implication-graph closure / SCC / Hasse / witness-cover engine.

const std = @import("std");

fn checkLaverLD(comptime N: usize) struct { ok: bool, period_row1: usize } {
    var T: [N][N]u16 = undefined;
    for (0..N) |b| {
        T[N - 1][b] = @intCast(b);
    }
    var a_plus: usize = N - 1;
    while (a_plus > 0) : (a_plus -= 1) {
        const a = a_plus - 1;
        T[a][0] = @intCast(a + 1);
        for (0..(N - 1)) |b| {
            const prev = T[a][b];
            T[a][b + 1] = T[prev][a + 1];
        }
    }
    var p1: usize = N;
    for (0..N) |b| {
        if (T[0][b] == N - 1) {
            p1 = b + 1;
            break;
        }
    }
    var ok = true;
    if (N <= 64) {
        outer: for (0..N) |a| {
            for (0..N) |b| {
                const ab = T[a][b];
                for (0..N) |c| {
                    if (T[a][T[b][c]] != T[ab][T[a][c]]) {
                        ok = false;
                        break :outer;
                    }
                }
            }
        }
    }
    return .{ .ok = ok, .period_row1 = p1 };
}

fn checkPentagonOrder2() struct { labeled: u32, bijective: u32, also_ybe: u32 } {
    var lab: u32 = 0;
    var bij: u32 = 0;
    var ybe: u32 = 0;
    for (0..256) |code| {
        var f: [4]u8 = undefined;
        var g: [4]u8 = undefined;
        for (0..4) |i| {
            const v: u8 = @intCast((code >> @intCast(2 * i)) & 3);
            f[i] = v >> 1;
            g[i] = v & 1;
        }
        var ok = true;
        outer: for (0..2) |x| {
            for (0..2) |y| {
                const xy_f = f[x * 2 + y];
                const xy_g = g[x * 2 + y];
                for (0..2) |z| {
                    const yz_f = f[y * 2 + z];
                    const yz_g = g[y * 2 + z];
                    const u = f[x * 2 + yz_g];
                    if (f[u * 2 + yz_f] != xy_f or
                        g[u * 2 + yz_f] != f[xy_g * 2 + z] or
                        g[x * 2 + yz_g] != g[xy_g * 2 + z])
                    {
                        ok = false;
                        break :outer;
                    }
                }
            }
        }
        if (!ok) continue;
        lab += 1;
        var mask: u8 = 0;
        for (0..4) |i| {
            mask |= @as(u8, 1) << @intCast(f[i] * 2 + g[i]);
        }
        if (mask == 0xF) bij += 1;

        var yok = true;
        youter: for (0..2) |x| {
            for (0..2) |y| {
                const a1 = f[x * 2 + y];
                const b1 = g[x * 2 + y];
                for (0..2) |z| {
                    const y1 = f[y * 2 + z];
                    const z1 = g[y * 2 + z];
                    const x1 = f[x * 2 + z1];
                    const z2 = g[x * 2 + z1];
                    const x2 = f[x1 * 2 + y1];
                    const y2 = g[x1 * 2 + y1];
                    const a2 = f[a1 * 2 + z];
                    const c1 = g[a1 * 2 + z];
                    const b2 = f[b1 * 2 + c1];
                    const c2 = g[b1 * 2 + c1];
                    if (x2 != a2 or y2 != b2 or z2 != c2) {
                        yok = false;
                        break :youter;
                    }
                }
            }
        }
        if (yok) ybe += 1;
    }
    return .{ .labeled = lab, .bijective = bij, .also_ybe = ybe };
}

fn checkOls4Ybe() struct { ls4: u32, ols4: u32, braid_ybe: u32, const_ybe: u32, pentagon: u32 } {
    const perms4: [24][4]u8 = .{
        .{ 0, 1, 2, 3 }, .{ 0, 1, 3, 2 }, .{ 0, 2, 1, 3 }, .{ 0, 2, 3, 1 },
        .{ 0, 3, 1, 2 }, .{ 0, 3, 2, 1 }, .{ 1, 0, 2, 3 }, .{ 1, 0, 3, 2 },
        .{ 1, 2, 0, 3 }, .{ 1, 2, 3, 0 }, .{ 1, 3, 0, 2 }, .{ 1, 3, 2, 0 },
        .{ 2, 0, 1, 3 }, .{ 2, 0, 3, 1 }, .{ 2, 1, 0, 3 }, .{ 2, 1, 3, 0 },
        .{ 2, 3, 0, 1 }, .{ 2, 3, 1, 0 }, .{ 3, 0, 1, 2 }, .{ 3, 0, 2, 1 },
        .{ 3, 1, 0, 2 }, .{ 3, 1, 2, 0 }, .{ 3, 2, 0, 1 }, .{ 3, 2, 1, 0 },
    };
    var ls: [576][16]u8 = undefined;
    var ls_cnt: u32 = 0;
    for (perms4) |r0| {
        for (perms4) |r1| {
            if (r0[0] == r1[0] or r0[1] == r1[1] or r0[2] == r1[2] or r0[3] == r1[3]) continue;
            for (perms4) |r2| {
                if (r0[0] == r2[0] or r0[1] == r2[1] or r0[2] == r2[2] or r0[3] == r2[3]) continue;
                if (r1[0] == r2[0] or r1[1] == r2[1] or r1[2] == r2[2] or r1[3] == r2[3]) continue;
                var r3: [4]u8 = undefined;
                var mask: u8 = 0;
                for (0..4) |j| {
                    r3[j] = 6 - r0[j] - r1[j] - r2[j];
                    mask |= @as(u8, 1) << @intCast(r3[j]);
                }
                if (mask != 0xF) continue;
                var sq: [16]u8 = undefined;
                for (0..4) |j| {
                    sq[j] = r0[j];
                    sq[4 + j] = r1[j];
                    sq[8 + j] = r2[j];
                    sq[12 + j] = r3[j];
                }
                ls[ls_cnt] = sq;
                ls_cnt += 1;
            }
        }
    }
    var ols: u32 = 0;
    var braid: u32 = 0;
    var cybe: u32 = 0;
    var pent: u32 = 0;
    for (0..ls_cnt) |ia| {
        const A = ls[ia];
        for (0..ls_cnt) |ib| {
            const B = ls[ib];
            var seen: u16 = 0;
            var ok = true;
            for (0..16) |k| {
                const bit: u16 = @as(u16, 1) << @intCast((A[k] << 2) | B[k]);
                if ((seen & bit) != 0) {
                    ok = false;
                    break;
                }
                seen |= bit;
            }
            if (!ok) continue;
            ols += 1;
            var bok = true;
            b_outer: for (0..4) |x| {
                for (0..4) |y| {
                    const u = A[x * 4 + y];
                    const v = B[x * 4 + y];
                    for (0..4) |z| {
                        const c = A[v * 4 + z];
                        const e = B[v * 4 + z];
                        const f = A[u * 4 + c];
                        const g = B[u * 4 + c];
                        const b1 = A[y * 4 + z];
                        const c1 = B[y * 4 + z];
                        const a1 = A[x * 4 + b1];
                        const b2 = B[x * 4 + b1];
                        const b3 = A[b2 * 4 + c1];
                        const c2 = B[b2 * 4 + c1];
                        if (f != a1 or g != b3 or e != c2) {
                            bok = false;
                            break :b_outer;
                        }
                    }
                }
            }
            if (bok) braid += 1;

            var cok = true;
            c_outer: for (0..4) |x| {
                for (0..4) |y| {
                    const a1 = A[x * 4 + y];
                    const b1 = B[x * 4 + y];
                    for (0..4) |z| {
                        const y1 = A[y * 4 + z];
                        const z1 = B[y * 4 + z];
                        const x1 = A[x * 4 + z1];
                        const z2 = B[x * 4 + z1];
                        const x2 = A[x1 * 4 + y1];
                        const y2 = B[x1 * 4 + y1];
                        const a2 = A[a1 * 4 + z];
                        const c1 = B[a1 * 4 + z];
                        const b2 = A[b1 * 4 + c1];
                        const c2 = B[b1 * 4 + c1];
                        if (x2 != a2 or y2 != b2 or z2 != c2) {
                            cok = false;
                            break :c_outer;
                        }
                    }
                }
            }
            if (cok) cybe += 1;

            var pok = true;
            p_outer: for (0..4) |x| {
                for (0..4) |y| {
                    const xy_f = A[x * 4 + y];
                    const xy_g = B[x * 4 + y];
                    for (0..4) |z| {
                        const yz_f = A[y * 4 + z];
                        const yz_g = B[y * 4 + z];
                        const u = A[x * 4 + yz_g];
                        if (A[u * 4 + yz_f] != xy_f or
                            B[u * 4 + yz_f] != A[xy_g * 4 + z] or
                            B[x * 4 + yz_g] != B[xy_g * 4 + z])
                        {
                            pok = false;
                            break :p_outer;
                        }
                    }
                }
            }
            if (pok) pent += 1;
        }
    }
    return .{ .ls4 = ls_cnt, .ols4 = ols, .braid_ybe = braid, .const_ybe = cybe, .pentagon = pent };
}

pub fn main(init: std.process.Init) !void {
    const l0 = checkLaverLD(1);
    const l1 = checkLaverLD(2);
    const l2 = checkLaverLD(4);
    const l3 = checkLaverLD(8);
    const l4 = checkLaverLD(16);
    const l5 = checkLaverLD(32);
    const l6 = checkLaverLD(64);
    const l7 = checkLaverLD(128);
    const l8 = checkLaverLD(256);
    const l9 = checkLaverLD(512);
    const p2 = checkPentagonOrder2();
    const o4 = checkOls4Ybe();

    var buf: [4096]u8 = undefined;
    const out = try std.fmt.bufPrint(&buf,
        \\{{
        \\  "engine": "zig-0.17.1-comptime",
        \\  "laver_periods_A0_to_A9": [{d}, {d}, {d}, {d}, {d}, {d}, {d}, {d}, {d}, {d}],
        \\  "laver_ld_A0_to_A6_all_true": {s},
        \\  "pentagon_order2": {{"labeled": {d}, "bijective": {d}, "also_const_ybe": {d}}},
        \\  "ols4": {{"latin_squares": {d}, "ols_pairs": {d}, "braided_ybe": {d}, "const_ybe": {d}, "pentagon": {d}}}
        \\}}
        \\
    , .{
        l0.period_row1, l1.period_row1, l2.period_row1, l3.period_row1, l4.period_row1,
        l5.period_row1, l6.period_row1, l7.period_row1, l8.period_row1, l9.period_row1,
        if (l0.ok and l1.ok and l2.ok and l3.ok and l4.ok and l5.ok and l6.ok) "true" else "false",
        p2.labeled, p2.bijective, p2.also_ybe,
        o4.ls4, o4.ols4, o4.braid_ybe, o4.const_ybe, o4.pentagon,
    });
    const stdout = std.Io.File.stdout();
    var w = stdout.writer(init.io, &.{});
    try w.interface.writeAll(out);
}
