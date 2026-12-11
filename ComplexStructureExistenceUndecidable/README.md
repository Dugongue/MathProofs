# Does a real vector bundle admit a complex structure? Undecidable in rank 4 over 4-complexes

**Status.** Informal, not independently audited. Proofs in [Proof.md](Proof.md). Theorem 1 is self-contained modulo the classical undecidability of Q-SYM (Čadek–Krčál–Matoušek–Vokřínek–Wagner, Lemma 2.1, as quoted in Manin's Lemma 7.1). Theorem 2(b) depends on the repository's informal Theorem F′.

**Problem addressed.** F. Manin, *Rational homotopy type and computability* ([arXiv:2007.10632v3](https://arxiv.org/abs/2007.10632)), §1.1(e). After Corollary 1.1 the paper says: "given a representation G → GL_n(ℝ), we should be able to understand the set of vector bundles with a G-structure. This includes real oriented, complex, and symplectic bundles". The companion package [LieGroupBundleClassificationComputable](../LieGroupBundleClassificationComputable/README.md) shows that the *classification* of bundles with G-structure is computable for connected G. This package shows that the *existence* of a G-structure on a given bundle is a different problem. It is a lifting problem through BG → BO(n), the fibrewise setting of Manin's §1.4, and for complex structures it is undecidable.

## Theorems

Bundles are given by simplicial classifying maps into the computable finite models of BSO(n) from the companion package. A *complex structure* on a real vector bundle E is a complex vector bundle V with realification rV ≅ E. Equivalently, it is a lift of the classifying map through BU(n) → BO(2n) up to homotopy.

**Theorem 1 (rank 4).** Consider the problem: given a finite simplicial complex X and an oriented real rank-4 vector bundle E on X, does E admit a complex structure?
- (a) It is decidable when dim X ≤ 3.
- (b) It is computably enumerable-complete on 4-dimensional complexes. This holds already for simply connected X with H³(X) = 0, a wedge of 2-spheres with 4-cells attached by Whitehead products, and for E = ℝ ⊕ E₃ with E₃ an SO(3)-bundle. In particular E is spin and has Euler class 0. The same holds for complex structures compatible with the given orientation.
- (c) It is c.e.-complete on closed simply connected PL (smoothable) manifolds of each dimension q ≥ 9.

The mechanism is the identity p₁(E) + 2e(E) = c₁² for E = rV. For the bundles in (b) the question becomes: is a given class in H⁴(X; ℤ) a cup square of an integral 2-class? With the 4-cells attached along Σ_{i<j} a^q_{ij}[ι_i, ι_j], that is exactly Q-SYM, solvability of Σ_{i<j} a^q_{ij} z_i z_j = b_q over ℤ.

**Theorem 2 (rank 2n, the fibrewise threshold).** Let p_n: BU(n) → BSO(2n). Its relative minimal model has its first non-affine-linear generator in degree

  d_f(n) = 4⌈n/2⌉ − 1, i.e. 2n − 1 for n even and 2n + 1 for n odd,

and it is untwisted below that degree.
- (a) For every n, existence of a complex structure is decidable on pairs with cd(X, A) ≤ d_f(n). This follows from the repository's Theorem D, or Epelbaum's Theorem 5.1 for A = ∅ and dim X < d_f(n).
- (b) For n even it is c.e.-complete at dim X = 2n = d_f(n) + 1, with A = ∅. The minimal term c₁c_{n−1} of the obstruction is bilinear in two fibre classes, and the repository's Theorem F′ applies. For n = 2 this is Theorem 1(b), proved directly.
- (c) For n odd the hard side at 2n + 2 is open. The lowest term c₁·e of the first nonlinear differential is linear in the fibre, so Theorem F's hypothesis (F2) fails.

## Corollaries

- **Classification versus existence.** For G = U(2) ⊂ SO(4) both [X, BU(2)] and [X, BSO(4)] are computable in Theorem A format, and the realification map between them is explicit. Yet membership in its image is undecidable. The image of a computable map between two "virtually free abelian" sets need not be decidable, because the map is polynomial (here quadratic) in the coordinates, not affine.
- **Stable versus unstable.** *Stable* complex structures are decidable in every dimension: realification is an infinite loop map, see the repository's [ImmersionCutoffExtensions/FurtherCases.md §5](../ImmersionCutoffExtensions/FurtherCases.md). Almost complex structures on closed manifolds have no undecidable dimension (same file). The undecidability here is unstable and concerns bundles not tied to a tangent bundle.
- **Other structures from Manin's list.** Orientation (w₁), spin (w₂), spin^c (W₃) and metaplectic (c₁ mod 2) structures are cohomological tests, hence decidable. Quaternionic line structures Sp(1) ⊂ SO(4) on spin bundles: decidable (the fibre Sp(1) = S³ enters linearly). Symplectic structures on real bundles are complex structures up to homotopy, since Sp(2n, ℝ) ≃ U(n), and inherit Theorems 1 and 2.

## Prior art

- **Manin–Weinberger** ([arXiv:1812.09413](https://arxiv.org/abs/1812.09413), §3, opened) prove that lifting through BSO_c → BSO is undecidable for 2c-complexes and even c ≥ 2. Their mechanism is the same: p_{c/2} = e² and the Q-SYM encoding. Theorem 1 transfers it to the unstable map BU(2) → BSO(4) and to A = ∅, with c₁² = p₁ + 2e.
- **Čadek–Krčál–Matoušek–Vokřínek–Wagner** (Lemma 2.1, quoted by Manin as Lemma 7.1): undecidability of Q-SYM. Their S² extension result is the same cup-square problem in the presence of a boundary map. Here the fibre SO(4)/U(2) ≅ S² appears as the homotopy fibre of the lifting problem.
- **Repository.** [FibrewiseLifting.md](../ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md): Theorem D (decidable side), Theorems F and F′ (hard side under (F1)–(F4)), E2 (lifting through S³ × S³ → S⁶). [ImmersionCutoffExtensions](../ImmersionCutoffExtensions/README.md): stable almost complex structures and almost complex manifolds are decidable, and its "lesson" anticipates that Euler-square fibres are where hardness lives.
- **New here, to our knowledge:** the statement that existence of a complex structure on a given real vector bundle is undecidable, with the sharp dimension threshold 3/4 in rank 4, the manifold version, and the rank-2n threshold table.

## Open questions

- Rank 2n with n odd: is existence of a complex structure undecidable at cd = 2n + 2 (rank 6 over 8-complexes)? The obstruction is p₂ = (c₁² − p₁)²/4 − 2c₁e. Its lowest term is linear in c₁, so it is not covered by Theorem F.
- Closed manifolds of dimension 5–8 in Theorem 1(c).
- Complexity in fixed dimension 4: the problem is Q-SYM-hard. Membership in NP for fixed rank and dimension would need bounds on cup-square representations.

## Credits

F. Manin (the question). F. Manin and S. Weinberger (Euler-square mechanism). M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek, U. Wagner (Q-SYM). H. Epelbaum.
