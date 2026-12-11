# Manin's Corollary 1.1 without the computability hypothesis

**Status.** Informal, not independently audited. Written proofs in [Proof.md](Proof.md). Steps that rest on cited algorithms are labelled with the citation; theorem numbers are given only for sources that were opened.

**Problem addressed.** F. Manin, *Rational homotopy type and computability*, Found. Comput. Math. 23 (2023), [arXiv:2007.10632v3](https://arxiv.org/abs/2007.10632), §1.1, examples (e) and (f). Corollary 1.1 is stated "somewhat aspirationally": for a connected Lie group G, *if* BG has a computable representation, then principal G-bundles over a finite complex can be classified and the extension of a bundle from A to X can be decided. Example (e) adds that vector bundles with a G-structure (oriented, complex, symplectic, spin, metaplectic) "should" then be understood. Example (f) makes the same claim for S^n-fibrations via BAut(S^n). This package supplies the missing models and states the resulting algorithms.

## Theorems

**Theorem 1 (computable finite models of BK, uniform in the group).** Let K ⊂ O(m) be a compact subgroup, presented as the common stabiliser in O(m) of finitely many tensors v₁,…,v_r ∈ ⊗^{k_i}ℝ^m with real algebraic coordinates. For N > m let P₀ be the orthogonal projection of ℝ^N onto ℝ^m, and let

  Y_N(K) = O(N)·(P₀, v₁, …, v_r) ⊂ Sym_N(ℝ) × ∏_i ⊗^{k_i}ℝ^N.

Then:
1. Y_N(K) is homeomorphic to V_m(ℝ^N)/K, the quotient of the Stiefel manifold of orthonormal m-frames, and the principal K-bundle V_m(ℝ^N) → Y_N(K) has an (N − m)-connected classifying map Y_N(K) → BK.
2. Y_N(K) is a compact semialgebraic set defined over the real algebraic numbers. An algorithm, given (m, k_i, v_i, N), outputs a finite simplicial complex T_N together with a semialgebraic homeomorphism |T_N| ≅ Y_N(K). For N < N′ it also outputs a simplicial map T_N → T_{N′} homotopic to the inclusion. This uses the effective triangulation of semialgebraic sets (Basu–Pollack–Roy), cited by name as in Manin–Weinberger.
3. If K is connected and N ≥ m + 2, then T_N is simply connected. For N ≥ m + d + 2 it is a rational H-space through dimension d in Manin's sense (∗).

Every classical group has an explicit presentation with rational tensors: SO(n) (volume form), U(n) ⊂ O(2n) (complex structure J), SU(n) (J and the real part of the complex volume form), Sp(n) ⊂ O(4n) (the three quaternionic structures), G₂ ⊂ O(7) (the associative 3-form), Spin(7) ⊂ O(8) (the Cayley 4-form). A Lie group G with finitely many components deformation retracts onto a maximal compact subgroup K (Cartan–Iwasawa–Malcev, cited by name), so BG ≃ BK. This gives Sp(2n,ℝ) ≃ U(n), GL⁺_n(ℝ) ≃ SL_n(ℝ) ≃ SO(n), GL_n(ℂ) ≃ U(n), SL_n(ℂ) ≃ SU(n), O(p,q) ≃ O(p) × O(q).

**Theorem 2 (Corollary 1.1, unconditional).** Let G be a connected Lie group whose maximal compact subgroup K is presented as in Theorem 1. Principal G-bundles over a finite simplicial pair are given by simplicial maps from a subdivision into T_N with N ≥ dim X + m + 2. There are algorithms that, given a finite simplicial pair (X, A) and such a bundle ξ on A:
- (i) compute the set of isomorphism classes of principal G-bundles over X, in the format of Theorem A: a finitely generated abelian group Γ = ⊕_n H^n(X; π_n BG), a finite list of orbit representatives and their finite stabilisers, for a virtually free and faithful action;
- (ii) decide whether ξ extends over X, and if so compute the set of extensions up to isomorphism rel A in the same format;
- (iii) decide whether two given G-bundles over X are isomorphic.

The algorithms are uniform in the presentation (m, k_i, v_i) of K.

**Theorem 3 (covering groups and G-structures on vector bundles).** For n ≥ 3, BSpin(n) is the homotopy fibre of w₂: BSO(n) → K(ℤ/2, 2). For n ≥ 1, the classifying space of the metaplectic group Mp(2n,ℝ), whose maximal compact subgroup is the connected double cover Ũ(n) of U(n), is the homotopy fibre of c₁ mod 2: BU(n) → K(ℤ/2, 2). Both have computable Postnikov towers with effective homology, built from T_N(SO(n)) and T_N(U(n)), and they are simply connected rational H-spaces. Hence the sets of isomorphism classes of oriented, complex, symplectic, special unitary, quaternionic, spin and metaplectic vector bundles of fixed rank over a finite complex are computable in the format of Theorem A. Extension from A to X is decidable for each of them.

**Theorem 4 (example (f): spherical fibrations).** Let SG_{n+1} be the monoid of degree-one self-maps of S^n. Oriented S^n-fibrations over a finite complex X, up to oriented fibre homotopy equivalence, are computable in the format of Theorem A. Extension of an oriented S^n-fibration from A to X is decidable. The finite models are the universal covers of the complexes B_{m,n+1} of Manin–Weinberger (arXiv:1812.09413, Lemma 2.6, opened). Over simply connected X, unoriented fibrations are the orbits of orientation reversal, and equality of two given classes is decidable.

**Theorem 5 (non-connected G, where π₁(BG) ≠ 0).** Let G be a Lie group with finitely many components and maximal compact subgroup K presented as in Theorem 1; for example O(n), Pin^±(n) or O(p,q). Extension of principal G-bundles from A to X is decidable. The target T_N has finite fundamental group π₀K and simply connected universal cover T_N(K₀). This is the setting of the repository's [VirtuallyNilpotentExtension](../VirtuallyNilpotentExtension/README.md), and its rational cutoff exceeds dim X. This is the place, flagged in §1.1, where the virtually nilpotent theory is needed: for O(2k) the deck involution acts by −1 on the Euler direction of π_{2k}, so the action is not nilpotent.

## Corollaries

- The isomorphism classes of complex, quaternionic and symplectic vector bundles of given rank over a finite complex, and of spin and metaplectic bundles, are computable. In each case Γ and the orbit data are explicit.
- Deciding isomorphism of two vector bundles with G-structure is decidable for every connected G presented as above.
- **The classification is computable, but the existence of a G-structure on a given bundle is a different question.** It is a lifting problem along BG → BO(n). In general it is not decidable: existence of a complex structure on an oriented rank-4 real bundle over a 4-complex is c.e.-complete. See the companion package [ComplexStructureExistenceUndecidable](../ComplexStructureExistenceUndecidable/README.md).

## Prior art and what is new

- **Manin–Weinberger** ([arXiv:1812.09413](https://arxiv.org/abs/1812.09413), opened) triangulate real oriented Grassmannians algorithmically (§2.2.2, Proposition 2.5, via the Basu–Pollack–Roy triangulation). They build finite models B_{m,n} → BG_n for spherical fibrations (Lemma 2.6) and use both for immersion problems. Theorem 4 is a direct consequence of their Lemma 2.6 together with Theorem A. Theorem 2 for G = SO(n) is implicit in their paper and in Epelbaum ([arXiv:2406.07788](https://arxiv.org/abs/2406.07788), Theorem 2.2, opened).
- **This repository.** [ManinExtensionComplexity](../ManinExtensionComplexity/README.md) §4 observes that, for compact connected G, the complex Stiefel quotient V_m(ℂ^N)/G is a compact smooth manifold with highly connected classifying map. Given a triangulation, it proves that extension in fixed dimension is in NP. It assumes a triangulation and does not compute one.
- **Čadek–Krčál–Vokřínek** (arXiv:1307.6444, Theorem 3.3 and Proposition 3.7, opened), **Filakovský–Vokřínek** (FV20) and **Vokřínek** provide the effective-homology machinery used by Theorem A. None of them constructs models of BG for general G.
- **New here:** the orbit model Y_N(K) = O(N)·(P₀, v₁, …, v_r). It is uniform over all compact groups given by a tensor-stabiliser presentation, with simple connectivity and the H-space range checked. Also new are the Postnikov-fibre models for covering groups (Spin, metaplectic), the assembled unconditional Corollary 1.1 with explicit input conventions, and the extension result for non-connected G. The individual ingredients are standard; the contribution is removing Manin's hypothesis in full generality for connected G.

## Open questions

- Classification (not only extension) for non-connected G, e.g. [X, BO(n)] as a set with a computable structure, and unoriented spherical fibrations over non-simply-connected X. Equivariant versions of Theorem A for free involutions would suffice.
- Explicit, small triangulations of Y_N(K). The algorithm via cylindrical decomposition is doubly exponential in N.
- Complexity of (i)–(iii) for fixed G and fixed dim X. The repository proves NP membership for extension in fixed dimension, given the triangulation.
- Existence of G-structures on given bundles: see the companion package for which structure groups and ranks this is decidable.

## Credits

F. Manin (the question). F. Manin and S. Weinberger (Grassmannian and BG_n models). M. Čadek, M. Krčál, L. Vokřínek, M. Filakovský (effective homology and lifting). H. Epelbaum. S. Basu, R. Pollack, M.-F. Roy (semialgebraic triangulation, cited by name). C. Chevalley, É. Cartan, K. Iwasawa, A. Malcev (cited by name).
