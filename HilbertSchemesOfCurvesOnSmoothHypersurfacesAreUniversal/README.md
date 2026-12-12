# HilbertSchemesOfCurvesOnSmoothHypersurfacesAreUniversal

**Hilbert schemes of curves on smooth hypersurfaces are universal, degree by degree and independently.**

Hexagon 2612.00619 (D. Ganz) shows that every projective scheme is the scheme of lines of a smooth hypersurface, and that bounded-degree stable-map stacks and pure-curve Hilbert functors are preserved when a projective scheme S is replaced by a smooth hypersurface through it. Here we supply the model schemes S that turn these preservation results into universality statements for **full** Hilbert schemes of curves (non-pure members included), and we compare them with the stable-map stacks.

For a fixed curve C of degree e, the product S = W × C, embedded by (a-th Veronese) ⊠ C with a > e, has Hilb^{P_C}(S) ≅ W with universal family W × C. The proof uses an algebra-unit argument on the pushforward to C. A Castelnuovo genus bound for pure curves then lets the pure-curve preservation theorem control the non-pure members as well.

## Results

| # | Statement | Status |
|---|---|---|
| 1.4 | Model: Hilb^{P_C}(W × C) ≅ W (universal family W × C) for every geometrically integral curve C and any field; with rational curves of distinct degrees in disjoint blocks, Hilb^{et+1} ≅ W_e for each e independently and Hilb^{et+χ} = ∅ for χ ≤ 0 | PROVED |
| 2.1 | Pure curves of degree e in P^N have χ(O) ≥ 1 − (e−1)(e−2)/2 | PROVED (Castelnuovo's argument; classical) |
| 3.1(1) | Over Q: for every projective W and every integral curve C there is a smooth hypersurface H with Hilb^{P_C}(H) ≅ W, universal family W × C; every subscheme of H with polynomial P_C is a copy of C | PROVED (uses 2612.00619 Cor 8.2) |
| 3.1(2) | Over Q: for arbitrary W_1, …, W_D one smooth hypersurface H has Hilb^{et+1}(H) ≅ W_e for all e ≤ D simultaneously, Hilb^{et+χ}(H) = ∅ for χ ≤ 0, and M̄_{0,n}(H,e) ≅ ⊔_{j∣e} W_j × M̄_{0,n}(P¹, e/j) | PROVED (uses 2612.00619 Thm 7.1, Cor 8.2) |
| 4.1 | Hilbert scheme vs stable maps: the Hilbert side is independent in each degree; the stable-map side in degree e is forced by the Hilbert schemes in degrees dividing e (multiple covers). E.g. conics form any W on a smooth hypersurface with no lines | PROVED |
| 4.3 | For a plane cubic E: a smooth hypersurface whose plane cubics are all isomorphic to E and form any projective scheme | PROVED |
| 4.4 | Existence of a Q-rational curve with a fixed Hilbert polynomial (e.g. a conic) on a smooth hypersurface over Q is many-one equivalent to H10(Q), hence undecidable | PROVED (sketch; Z Diophantine in Q by arXiv:2611.16130; effective search as in 2612.00619 Thm 26.1) |

Status: written proofs, not independently audited.

## Relation to prior work

- 2612.00619 already proves the preservation theorems (Thm 7.1 for stable maps, Cor 8.2 for pure curves with finitely many Hilbert polynomials) and universality for lines (Thm 2.1) and for two-point conic evaluation fibres. It does not state universality for Hilbert schemes of conics or of higher-degree curves without marked points, and it does not treat non-pure members. Both are done here.
- Vakil's Murphy's law (Invent. Math. 164, 2006) concerns singularity types of Hilbert schemes up to smooth equivalence; the statements here are isomorphisms of whole Hilbert schemes of curves lying on a smooth hypersurface.
- A literature search (Hilbert schemes of conics and rational curves on hypersurfaces; universality of Hilbert schemes) found results on general hypersurfaces only (expected dimension, irreducibility), not on realising prescribed schemes.

## Open questions

1. Several genera at once: can Hilb^P(H) be prescribed independently for all P = et + χ, e ≤ D, including positive genus?
2. Surfaces: Theorem 1.4 holds for any integral C (Remark 1.5), but the hypersurface step is only available for curves.
3. Finite fields and positive characteristic: the model works over any field; the hypersurface step is stated over Q.

## Credits

D. Ganz, Hexagon 2612.00619 (Theorems 2.1, 7.1, 16.1, 26.1, Corollary 8.2, Lemma 11.1). G. Castelnuovo (genus bound). A. Grothendieck (EGA III, FGA). G. Gotzmann (persistence). M. Bhargava and A. Burungale, arXiv:2611.16130. R. Vakil, Murphy's law in algebraic geometry.
