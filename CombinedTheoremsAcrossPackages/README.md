# Combined theorems across the December 2026 packages

Theorems that arise only by combining two or more recent packages of this repository: Hilbert's tenth problem (H10) for function rings, mapping degree sets, fixed tensors and schemes of lines, the Grothendieck ring, few left unknowns, and multiplication thresholds. Full statements and proofs: [Proof.md](Proof.md) (Parts R, T, G, C).

**Status: informal written proofs, not independently audited.** Each theorem inherits every condition of its ingredient packages, which are themselves informal and unaudited. None of these results settles a named open problem. The ranking below is by significance outside the project and says how much weight each result can bear.

## Ranked results

1. **One aspherical 8-manifold realises every symmetric c.e. set; degree-set questions fill the arithmetical hierarchy (T, Theorems 1–2).** There is a single closed aspherical 8-manifold N and a computable family of sources M_e with D(M_e, N) = {0} ∪ ±(1 + W_e). The degree sets onto N are exactly the symmetric computably enumerable sets containing 0. Consequences:
   - membership of a fixed degree, and domination: Σ⁰₁-complete;
   - finiteness of D: Σ⁰₂-complete;
   - equality of degree sets: Π⁰₂-complete;
   - cofiniteness and decidability of D: Σ⁰₃-complete;
   - Turing-completeness of D: Σ⁰₄-complete;
   - Rice's theorem for degree sets onto N.

   From [SymmetricComputablyEnumerableDegreeSets](../SymmetricComputablyEnumerableDegreeSets) and [UnconditionalAndChiralDegreeSets](../UnconditionalAndChiralDegreeSets). Conditional on Sullivan's realisation theorem as cited there, on the Belolipetsky–Lubotzky manifolds, and on Löh–Uschold. Asymmetric sets and dimension < 8 remain open, with the missing lemmas named.

2. **Fixed-bilinear Hilbert's tenth problem across function rings (R, Theorems R.A–R.B).** The frame and adjoint-centre compilation of [BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability) works over every commutative algebra R over a prime field: HTP(Z(B) ⊗ R) ≤ RAW_R(B) ≤ HTP(R), with equivalence for every C-algebra. Hence every fixed nonzero bilinear map has an undecidable system problem over:
   - entire functions on Cⁿ, the ball and the polydisc, for n ≥ 2;
   - O(SL_m), O(GL_m) and large affine quadrics;
   - C[t₁..tₙ], C(t₁,t₂), Q[t], Q(t), and K[t], K(t) for number fields K.

   The same holds for every B whose centre has a real place over continuous, C^k, smooth, real-analytic and Nash functions on Rⁿ (n ≥ 2), and over ℝ[t] and ℝ(t). From [HilbertTenthEntireTwoVariables](../HilbertTenthEntireTwoVariables), [RealFunctionRingsHilbertTenth](../RealFunctionRingsHilbertTenth) and classical results (Denef, Kim–Roush, Eisenträger, Degroote–Demeyer, quoted). The combination step is elementary; all depth and risk are in the ingredients.

3. **The local/global dividing line (R, Theorem R.C).** H10, and so every fixed-B problem, is decidable over C[[z]], C{z}, ℝ[[x]], ℝ{x} in every dimension (Artin approximation plus strong approximation). So solvability on the unit ball is undecidable while solvability on some ball around 0 is decidable. A table gives the whole picture: complete local rings and C, R, Q_p are decidable; global rings of dimension ≥ 2 are undecidable; the open cells are one variable, Q, and complex-valued smooth function rings. Probably classical; no priority claim.

4. **Explicit fixed threshold for tensor rank over Z (C, Theorem B).** "Rank ≤ r₀ over Z" is undecidable for a fixed r₀ given exactly by r₀ = κ* + 3 in Shitov's construction, with r₀ ≤ 36g⁴ + 3 for any universal system. From Sun's system r₀ ≤ 1.2·10¹⁵; this is a hand count, an upper bound, and conditional on Sun, arXiv 2609.01594. One fixed blank pattern has undecidable rank-3 completion over Z. Tensor rank is also undecidable over entire, real-analytic and Nash function rings for n ≥ 2 (R, Theorem R.D).

5. **Isomorphism of schemes of lines is universal while the varieties stay decidable (G, Theorem 1).** There is a computable sequence of smooth complete intersections of quadrics X_i for which X_i ≅ X_j is decidable but F₁(X_i) ≅ F₁(X_j) is a universal c.e. equivalence relation. It holds over a specially built computable algebraically closed field, or over C with named coefficients, and inherits the unaudited order-3 smoothness theorem of [TuringMachinesInFixedTensors](../TuringMachinesInFixedTensors).

6. **The Grothendieck ring cannot see these constructions (G, Theorem 2).** In characteristic 0, for smooth projective varieties with ample canonical class, [X] = [Y] in K₀ holds iff X ≅ Y, which is decidable. Any undecidable equality in K₀(Var_C) must come from non-uniruled varieties not of general type, or from stable birationality of uniruled ones. A negative structural answer.

7. **Smaller results.**
   - The bottom of the quadratic ladder (C, Theorem A): one quadratic equation is NP-hard and decidable; two are NP-hard with decidability open; 112 are undecidable unconditionally.
   - Order priced at three left unknowns (C, Theorem C): BLIN_3 plus 32 four-square rows is undecidable unconditionally.
   - The Manin system problem for integer multiplication with r left unknowns is exactly BLIN_r (C, Theorem D).
   - One fixed coherent sheaf on P¹²_Z has a c.e.-complete section-vanishing problem (G, Theorem 3).
   - Domination onto a fixed aspherical 8-manifold is undecidable (T, Corollary 3).

## Negative results
- The Matiyasevich–Robinson representation does not improve the product and quadric thresholds: 241 / 112 unconditionally, 107 / 54 conditionally.
- No single fixed bilinear map with a P-complete level was found.
- Cup-product designs give only symmetric degree sets.
- K₀ nilpotents do not come from non-reduced schemes of lines.

## Most valuable open targets (missing lemmas in Proof.md)
- Asymmetric c.e. degree sets; dimension 7.
- H10 in one variable (entire functions on C, C(t), C^∞(R)).
- Every B over real function rings (≡ H10 for complex-valued smooth functions).
- Decidability of two quadratic equations (≡ two relative 4-cells).
- An undecidable equality in K₀(Var_C).
- Undecidable rational points over R₀(t), unconditionally.
