# AnnouncedHeightLowerBoundsTorsionAndRanks

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

L. Alpöge and a coauthor released (December 2026, without proofs) Lean statements of Lang–Silverman height lower bounds, a canonical-height gap with a lattice-point count, regulator lower bounds, Frey's height conjecture, and uniform Mordell counts. This package reads them exactly. It asks two questions: what do they say about torsion, and can they compute Mordell–Weil ranks, alone or in families?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | `HeightGap` in LangSilvermanConjecture.lean, at r = 0 and T = 0, gives #A(K)_tors ≤ (2[K:Q])^{ack(32, dim A)} for **every abelian variety over every number field**: the strong uniform torsion conjecture is contained in it | PROVED from the announced statement (one line) |
| 1′ | **Corrected 2026-12-10.** The lattice-count clause of `HeightGap` follows from the height gap plus uniform torsion only when #A(K)_tors · ((1 + 2√(BT))/(⌊√(BT)⌋ + 1))^r ≤ B, e.g. for r ≤ log₃(B/#tors). For larger r it is a separate statement (deriving it would bound lattice packing densities, an open problem); the earlier claim "packing consequence for all r" was wrong | PROVED (elementary) for small r; the general claim WITHDRAWN |
| 2 | RANK(K) ≡_T MW(K) ≡_T computing Reg; and ranks are computable iff some computable function bounds regulators **from above** | PROVED, unconditional (folklore in substance: Minkowski's second theorem plus Selmer bound plus a height lower bound) |
| 2.1 | Every announced clause about points (`HeightGap`, `LangSilverman`, `OverGround`) is a lower bound on heights or regulators, or an upper bound on counts. They supply only the height-lower-bound step, which was already effective, and give no regulator upper bound. **The announcement does not compute ranks; the exact missing input is a regulator upper bound** | observation from the shape of the statements, plus Prop. 2 |
| 3 | Families: generic rank computable for rational / K3 elliptic surfaces (KNOWN: Shioda–Tate + Poonen–Testa–van Luijk); specialisation effective (KNOWN: Silverman); the rank-jump set is Σ₁ and is decidable exactly relative to regulator bounds on the fibres; the congruent-number stratum of three-product systems is such a rank-jump set | KNOWN / PROVED reformulation |
| 3.5 | Non-isotrivial genus-g families over Q: fibres with more than ack(18, g+5) rational points are finitely many and computable; every smooth fibre has ≤ ack(11, g+6) points | CONDITIONAL on UniformMordellCountSharp.lean (`Count`, `Model`) |
| 4 | Consistency: Lang's lower bound (from Szpiro, Hindry–Silverman), regulator lower bound, Frey's height conjecture, Merel: no tension | PROVED (comparison) |

## Known versus new

Known:
- Merel; Hindry–Silverman (Szpiro ⇒ Lang's lower bound); Manin's conditional rank algorithm (BSD);
- Gross–Zagier–Kolyvagin; Silverman specialisation; Shioda–Tate; Poonen–Testa–van Luijk; Caporaso–Harris–Mazur.

New here:
- the observation that the announced `HeightGap` contains uniform torsion for all abelian varieties over number fields;
- the exact identification of the missing input for ranks (a regulator upper bound) against the announced statements;
- the family-level reformulations.

## Weakest step

The explicit form of Silverman's specialisation bound (cited), and the effective "finitely many fibres per isomorphism class" step in 3.5 (standard, not written out).

## Open questions

1. Does any announced statement, combined with another, yield a regulator upper bound (e.g. via an effective Gross–Zagier-type formula)? We found none.
2. Rank jumps in the quadratic-twist family of the congruent-number curve remain exactly as hard as before (decidable under BSD by Tunnell's criterion).

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. L. Merel; M. Hindry and J. Silverman; S. Lang; G. Frey; Yu. Manin; B. Gross, D. Zagier, V. Kolyvagin; S. Siksek; J. Cremona, M. Prickett, S. Siksek; J. Silverman, G. Call; B. Poonen, D. Testa, R. van Luijk; T. Shioda; L. Caporaso, J. Harris, B. Mazur; V. Dimitrov, Z. Gao, P. Habegger; J. Tunnell.
