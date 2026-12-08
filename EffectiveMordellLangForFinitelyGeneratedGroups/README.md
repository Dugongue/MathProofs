# Effective Mordell–Lang for finitely generated groups, and the commutative-group frontier

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

Mordell–Lang (Faltings, Vojta, McQuillan): for a closed subvariety X of an abelian variety A over Q̄ and a finitely
generated subgroup Γ of A(Q̄), the set Γ ∩ X is a finite union of cosets of subgroups of Γ. No algorithm computing these
cosets is known. In December 2026 L. Alpöge and a coauthor announced, as a Lean statement without proof
(`EffectiveFaltingsCosets.lean`), an explicit height bound for the rational points of X off translates of positive-
dimensional subgroups, plus a degree bound for those subgroups. Does this make Mordell–Lang effective, and where, among
commutative algebraic groups G = (vector group) × (abelian or semiabelian part), does decidability of "Γ ∩ X ≠ ∅" stop?

## Results

| # | Statement | Status |
|---|---|---|
| Fidelity | `OffCosetsWith`: for every number field F, abelian variety A/F in explicit charts with an explicit group law, closed X ⊂ A of size ≤ g, every P ∈ X(F) either lies in P + H ⊂ X for an infinite subgroup H of A(Q̄), or has log height ≤ a(g)·(coefficient heights) + B(g, [F:Q])·(1 + log\|D_F\|). `CutOutInWeight`: H (and P + H) can be taken cut out by equations of degree ≤ (g+2)^{2(g+2)²}. `AdditionLawsExist`: explicit laws exist. The alternative "P + H ⊂ X, H infinite" is exactly "P lies in the Ueno locus Z(X)" | reading of the statement |
| Thm 1 | Given A/F, X ⊂ A and generators of Γ ⊂ A(Q̄), an algorithm computes Γ ∩ X as an explicit finite union of cosets γ + Γ′ (Γ′ ≤ Γ given by generators) | CONDITIONAL on `EffectiveFaltingsCosets.lean`; effective Poincaré complements used as a black box (Masser–Wüstholz) |
| Cor 2 | X(F) ≠ ∅ is decidable relative to an oracle giving generators of A(F); with no oracle, if Stab(X) is finite, X(F) = (finite computable set) ∪ (points on a computable proper closed Y ⊂ Z(X)) | CONDITIONAL, same |
| Prop 3 | Semiabelian G with S-integral points: same dichotomy from `CosetsUniform` (log forms; boundary count bounded by S), so Γ ∩ X computable for f.g. Γ ⊂ G(F) | CONDITIONAL on `EffectiveFaltingsCosets.lean`; sketch (existence of the log-form data for a general semiabelian G not written out). For split tori it is the effective Laurent theorem of the companion package |
| Thm 4 | Frontier for G = G_a^k × A: k = 0 decidable (Thm 1); k ≥ 11 undecidable (Γ = Z^k gives Hilbert's tenth problem in k unknowns, Sun); A = 0 and k ≤ 2 decidable (k = 2 conditional on the announced effective Siegel statement); k = 1 with a nontrivial torus or abelian part is the first open cell and contains divisibility between recurrence terms | k ≥ 11 PROVED (reduction); k = 0 CONDITIONAL; the rest as stated |
| Thm 5 | Finite-rank groups are out of reach: for Γ_div (division hull of Γ) the points have unbounded degree, and the announced bound grows with [F:Q] and D_F; Γ_div ∩ X stays ineffective. The exact missing input is a degree-uniform height bound on Γ_div ∩ (X \ Z(X)) | PROVED (that the statement does not reach it); effective version OPEN |

## Known versus new

Mordell–Lang and its finite-rank version are known and ineffective; effective Manin–Mumford (Γ torsion) is known; for
tori, effective Laurent follows from an effective subspace theorem (companion package
FixedBaseExponentialEquationsAndPellToriDecidability, Theorem A). New: the derivation of fully effective Mordell–Lang
for finitely generated Γ in abelian varieties from the announced statement (the degree bound `CutOutInWeight` is what
makes the special locus computable), the oracle form for X(F), and the frontier table for mixed commutative groups.

## Weakest step

The recursion in Theorem 1 passes to a Poincaré complement when X has a positive-dimensional stabiliser; we use that
complements are computable (Masser–Wüstholz factorisation estimates bound their degree, and bounded-degree abelian
subvarieties can be found by elimination). Also used as black boxes: effective quantifier elimination over Q̄, Ueno–
Kawamata (Z(X) is a proper closed subset when Stab(X) is finite), and Masser's effective bound for linear relations.

## Open questions

- Γ_div ∩ X effectively (Theorem 5).
- The k = 1 cell: G_a × G_m^n and G_a × A, i.e. integer values of algebraic functions at points of Γ.
- Least k with G_a^k (no other factor) undecidable: between 3 and 11 (two unknowns decidable conditionally).

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. G. Faltings; P. Vojta;
M. McQuillan; M. Laurent; K. Ueno; Y. Kawamata; D. Abramovich; D. Masser; D. Masser and G. Wüstholz; A. Tarski and
C. Chevalley (elimination); Z.-W. Sun (eleven unknowns). Builds on repository packages
FixedBaseExponentialEquationsAndPellToriDecidability and TwoUnknownEquationsAndMordellWeilRanks.

Proofs: [Proof.md](Proof.md).
