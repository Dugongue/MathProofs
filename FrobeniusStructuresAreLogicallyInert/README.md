# Frobenius structures are logically inert

**Status: informal, not independently audited.** Theorems 1–5 are unconditional. Theorem 3(b) uses Bhargava–Burungale (arXiv 2611.16130, Z Diophantine in Q). Theorem 5 derives decidability from the relative quantifier elimination of Bélair–Macintyre–Scanlon, without rechecking every hypothesis. Proposition 6 is conditional on the hypothesis (AS-def) stated below. No computation is used as proof.

**Question.** Can a Frobenius structure, the basic ingredient of every F₁-geometry (Λ-rings, characteristic one, δ-rings, absolute Frobenius), carry Diophantine undecidability by itself?

**Answer: no, in every case examined.** Each Frobenius structure that exists unconditionally either has a Diophantine-definable graph, or is decidable over a decidable base. Undecidability enters only through the additive structure of the global ring Z, or through a *variable* Frobenius index, which turns out to be the index ring's multiplication in disguise.

## Results

| # | Setting | Statement | Status |
|---|---|---|---|
| 1 | characteristic p | Frobenius is a polynomial | trivial |
| 2 | characteristic one (Connes–Consani) | rational Frobenii Fr_{a/b} on R_max^+, Q_max^+ have graphs y^b = x^a; Th(R_max), Th(Q_max) decidable (divisible ordered groups); the arithmetic site Z_max with each Fr_n as a unary map is Presburger-interpretable, hence decidable | proved |
| 3 | variable Frobenius index | with Fr: Λ_{>0} × Λ_max → Λ_max: existential theory Σ⁰₁-complete for Λ = N (arithmetic site), undecidable for Λ = Q, decidable for Λ = R (scaling site, Tarski) | proved (3b via Bhargava–Burungale) |
| 4 | characteristic 0, global | Z has only ψ = id and δ_p = (x − x^p)/p (polynomial); O_K for K ≠ Q has no Frobenius lifts at all primes; Z is the initial Λ-ring, so Spec Z ×_{F₁} Spec Z = Spec Z in Borger's geometry (no non-diagonal arithmetic surface there) | proved |
| 5 | mixed characteristic, local | (W(F̄_p), +, ·, δ) has decidable theory for each p, so Buium's arithmetic differential equations over Ẑ_p^{ur} are decidable | derived from Bélair–Macintyre–Scanlon |
| 6 | absolute shtukas | under (AS-def), the structure adds no Diophantine content; any effect on the Manin hierarchy must come from a non-definable (e.g. archimedean) ingredient | conditional on (AS-def) |

**(AS-def):** an absolute-shtuka / F₁-curve structure on Spec Z whose Frobenius maps φ_m and log-derivation N act on finitely generated Z-algebras, with graphs existentially definable in the ring language. Constructions of this kind have been announced (December 2026) but not published. Nothing here assumes that one exists.

## Unifying statement

| characteristic | Frobenius | definable? | level |
|---|---|---|---|
| p | x^p | yes, a polynomial | that of the ring |
| 1 | x^{a/b} | yes, y^b = x^a | decidable |
| 1, variable index | Fr(λ, x) | no; it creates the index ring's multiplication | H10 of the index ring |
| 0, global (Z) | identity | yes | H10(Z) |
| 0, local (W(F̄_p)) | Witt σ | not needed: decidable over a decidable base | decidable |

The F₁-reducts are decidable: monoid schemes, characteristic-one semirings, hyperfields (see `HyperfieldDiophantineProblems`) and F₁-points of toric Λ-rings (see `LambdaRingPointsComplexityLadder`). The hardness of the Manin hierarchy lives in the additive defect, i.e. in the passage from these reducts back to Z.

## Open questions

1. Is there an unconditional Frobenius-type structure on a finitely generated ring whose graph is *not* Diophantine and whose addition changes the decidability of the ring? A Λ-structure on a ring that is not rigid, such as Z[t] with ψ_p(t) = t^p, has a polynomial graph, so a different kind of example is needed.
2. Uniformity in p: is the theory of the family {(W(F̄_p), δ_p)}_p (the "all primes at once" δ-structure, as in an adelic product) decidable? This is where a global absolute Frobenius would have to live.
3. Connes–Consani's arithmetic site with its full topos structure, rather than the point semiring Z_max: does its internal logic have a Diophantine problem that is not interpretable from Z_max and N^×?

See `PROOF.md`.

## Credits

A. Connes and C. Consani (*The arithmetic site*, *The scaling site*, *Characteristic one*); J. Borger (*Λ-rings and the field with one element*); A. Buium (*Arithmetic Differential Equations*); L. Bélair, A. Macintyre, T. Scanlon (*Model theory of the Frobenius on the Witt vectors*, 2007); A. Robinson (ordered divisible groups); M. Presburger; A. Tarski; Matiyasevich, Robinson, Davis, Putnam; H. Minkowski; Bhargava–Burungale (arXiv 2611.16130). Earlier packages in this repository: `ObstructionsAbsoluteFrobeniusDerivation`, `AdamsFixedPointsForceLegs`, `LambdaRingPointsComplexityLadder`, `HyperfieldDiophantineProblems`.
