# ADR-0002: Refutation-Tree Reflection & Symbolic Marshall Hall-81 Algebra

- **Status:** Accepted (2026-12-03)
- **Context:** Naive brute-force `decide` inside Lean's kernel cannot enumerate `3^18 = 387,420,489` order-3 Pentagon maps, `81^3 = 531,441` Marshall Hall-81 triples, or exponential recursive `laverTable 512` calls.
- **Decision:**
  1. **Laver `A_9` (`LaverCert9.lean`):** Prove a sound linear-time structural `RowTrie` checker (`checkLaverCert_sound`) + sub-block embedding theorem (`laverRow1Period_of_cert_subblock`) so ONE `511`-row certificate certifies canonical `laverRow1Period 0..9` in milliseconds.
  2. **Order-3 Pentagon (`PentagonOrder3.lean` & `PentagonOrder3Cert.lean`):** Prove soundness of `AssocTree` (`1,231` nodes) and `ThetaTree` (`5,913` nodes across `24` canonical semigroups) where every pruned branch provides an explicit `O(1)` witness triple violating associativity, `(P1)`, or `(P2)`.
  3. **Marshall Hall-81 (`LDAtlas/Hall81.lean`):** Prove `IsLD`, `Comm`, `Idem`, `Invol`, and `RD` symbolically over `𝔽_3` cubic determinant identities (`3^6` max cases, 1.2s compile) rather than enumerating `81^3` triples.
  4. **LD-ETP Proofs (`LDAtlas/Direct00..03` & `Shards/Shard00..26`):** Translate C++20 rewrite traces into pure term-mode `congrArg`/`Eq.trans` proof terms (zero tactic overhead; `24,806` pairwise theorems compile in ~8s).
- **Consequences:** Zero external oracle trust for `A_0..A_9`, all `198` order-3 Pentagon classes, and all `24,806` LD-ETP pairs; fast replay across all 6 kernels.
