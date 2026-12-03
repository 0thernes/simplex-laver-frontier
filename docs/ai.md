# AI Assistance & Governance Disclosure (`docs/ai.md`)

Per Defensible Independent AI Research Playbook v1.3 and Build Standard A40:

- **Runtime AI Components:** None. The shipped code, Lean 4 proofs, native engines, and static site make **zero** runtime LLM or AI API calls (zero inference budget required at runtime).
- **Development-Time AI Assistance:** AI coding/reasoning assistants (Antigravity / Gemini) assisted Alexander Stephen Donahue with Lean 4 proof drafting, polyglot implementation (Assembly, C11, C++20, Rust, Zig, Python), LaTeX typesetting, and structured hardening audits under human direction and oversight.
- **Verification & Epistemic Firewall:** No AI-generated mathematical claim or citation is trusted unverified:
  1. Every formal theorem (`28,700` declarations) is machine-checked by 6 independent Lean 4.35.0 kernels.
  2. Every discrete enumeration is differentially cross-checked across up to 6 languages.
  3. Every bibliographic reference in `paper/refs.bib` is verified live against Crossref / arXiv APIs (`scripts/verify_citations.py`).
  4. Every rendered PDF page and figure is visually inspected before release.
- **Budget & Compute Bounds:** All local proofs, native enumerations, Moonlab replays, and Tectonic builds complete offline on a single workstation in under 10 minutes wall-clock time with zero paid external API calls (runtime AI budget: `$0`).
