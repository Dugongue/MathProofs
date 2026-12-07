# EntirePointsOnTwistedToriLocalGlobal

**Status: written proof, not independently audited.**

## Question

Hilbert's tenth problem over the ring O(C) of entire functions is open. An earlier folder, `EntireSectionsOfTwistedToriAreCosets`, proved that every entire solution of a system whose witnesses lie on an algebraic torus T over K = C(z) lies on a K-coset t·T′ inside the solution variety. It left open how to decide whether such a coset has an entire point when the rank is ≥ 2. Examples are norm-one tori of cubic extensions and products of Pell tori. The expected answer was local component data plus a "global parity law" generalising the sign law for Pell equations.

## Results

| Statement | Status |
|---|---|
| **Local–global principle (Theorem A).** For every K-torus of any rank, split or twisted, with integral model over C ∖ B, an entire point exists iff a local meromorphic point with holomorphic coordinates exists at each of the finitely many bad points b ∈ B. Local points can be matched to any jet order. | Proved |
| **No global parity law (Corollary C).** The jets of entire points at any finite set of points form exactly the product of the local jet sets. The Pell sign law is the boundary map H¹(U, Y) → ⊕ H¹(D_b^*, Y), which is always onto. The obstruction group H²(C, j_!Y) vanishes. | Proved |
| **Local decidability (Proposition 1.4).** Local solvability at b is a bounded-divisor, finite-jet, constructible condition over Q̄. The local component group is H¹(I_b, Y) (torsion of the inertia coinvariants, cf. Kottwitz), and the divisors make up the free part. | Proved |
| **Decidability of a single coset, any rank (Corollary B).** Entire points on cosets of twisted tori of every rank (norm-one tori of cubic extensions, products of Pell tori, …) are decidable. | Proved |
| **Reduction for subvarieties (Theorem D).** A system on V ⊂ T has an entire point iff some quotient point ȳ ∈ (T/T′)(K) is B-integral (an S-unit point), has fibre inside V, and has a fibre that is locally solvable at B. | Proved |
| Full decidability for systems with witnesses in a torus, via an effective function-field Mordell–Lang step (Brownawell–Masser height bounds). | Open (outlined) |

## Method

- Write points of T as Γ-equivariant homomorphisms from the character lattice to meromorphic functions on the Galois cover X → C.
- Fix local points s_b. The entire points with the same high-order jets form the global sections of a torsor under the sheaf 𝒢^{(N)} of equivariant units that are ≡ 1 mod t^N over B.
- The exponential sequence 0 → j_!Y(1) → ℒ^{(N)} → 𝒢^{(N)} → 0 is exact, with ℒ^{(N)} coherent.
- H¹(C, ℒ^{(N)}) = 0 by Cartan's Theorem B.
- H²(C, j_!Y) = 0 because π₁(C ∖ B) is free on loops around the bad points. So every local class is a restriction of a global one.
- Local conditions reduce to finite jets by a pole bound (the coordinates generate the coordinate ring) and a jet-lifting lemma (equivariant polynomial logarithms).

## Open questions

- Effective Mordell–Lang over the function field of X for S-unit points of quotient tori, Γ-equivariant and with constant families, combined with the jet conditions. This would make H10 over O(C) decidable for all systems whose witnesses lie in a torus.
- The same local–global principle for semi-abelian and non-isotrivial fibres, where the coset theorem is not available.

## Credits

- É. Borel; J. Noguchi and J. Winkelmann (Borel's theorem on ramified coverings, used through the coset theorem).
- H. Cartan (Theorem B); H. Grauert (Oka–Grauert principle; Theorem A is an equivariant, jet-constrained instance proved directly).
- R. Kottwitz (component groups of tori).
- R. Steinberg and C. Tsen (H¹ of tori over C(z)).
- W. D. Brownawell and D. W. Masser, J. F. Voloch, R. C. Mason, M. Laurent (for the open step).
- A light search found no earlier local–global statement for entire points on tori over C(z). The Hilbert tenth problem for O(C) remains open (cf. Chompitaki, Garcia-Fritz, Pasten, Pheidas, Vidaux, arXiv:2004.00612).
- Extends `EntireSectionsOfTwistedToriAreCosets`, `PellEquationsOverEntireFunctions` and `PolynomialPointsOnTwistedTori`.

Files: [Proof.md](Proof.md).
