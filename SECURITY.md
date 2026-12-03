# Security Policy (`SECURITY.md`)

## Supported Versions
| Version | Supported |
| :--- | :--- |
| `1.0.x` | Yes |

## Reporting a Vulnerability or Integrity Issue
This repository consists of deterministic mathematical proof scripts, offline native computational engines (Assembly, C11, C++20, Rust, Zig), an offline WebAssembly replay runner, and static documentation. It opens no network sockets, processes no personal data, and stores no secrets.

If you discover:
- a memory-safety issue in the native C11, C++20, Assembly, or Zig binaries,
- a proof-integrity bypass or axiom-audit gap in the Lean 4 verification harness, or
- a supply-chain/checksum discrepancy in `third_party/moonlab/` or release archives,

please report it privately by email to **0_0@0thernes.art** (subject: `[SECURITY] simplex-laver-frontier`) or open a GitHub Security Advisory. We aim to acknowledge reports within 72 hours and publish a verified patch or erratum in `ERRATA.md`.
