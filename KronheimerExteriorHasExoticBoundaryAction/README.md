# Kronheimer's torus exterior has an exotic boundary action

**Summary.** Let W be the exterior of the torus F in P. B. Kronheimer's homotopy 4-sphere Q (Hexagon 2612.00992), with π₁(W) = ℤ. His filling slopes t_n = (4n − 1)μ − n b are the slopes −(μ + n b₀), where b₀ = b − 4μ is the Seifert-framed base oval. So X_n is the 1/n torus surgery on F along a curve that is null-homotopic in W. The homotopy-sphere fillings of W are exactly the slopes ±μ + c, for c in a rank-two lattice. All of them give the same topological pair (S⁴, Σ), and self-homeomorphisms of W act transitively on these slopes. Self-diffeomorphisms do not: no orientation-preserving self-diffeomorphism of W carries t_n to t_m for n ≠ m, and no nonzero power of the torus twist along b₀ extends smoothly over W. We also give a normal form for the equivariant intersection form of any ℤ-torus exterior in S⁴, a one-vector criterion for topological unknotting, and a proof that the invariants established in 2612.00992 cannot decide it. Finally, no manifold homeomorphic to CP² # (−CP²), in particular none of Z. Szabó's (Hexagon 2612.01009), double covers a homotopy sphere branched along an orientable surface. The only possible branch locus is a Klein bottle with normal Euler number 0.

## Main results

- **Theorem 1.** t_n = −(μ + n b₀) with b₀ null-homotopic in W. A slope pμ + ℓ (ℓ in the Seifert lattice L ≅ ℤ²) yields a homotopy sphere iff p = ±1. Every such filling (X_c, F_c), c ∈ L, is homeomorphic to (S⁴, Σ), and all images are topologically isotopic.
- **Theorem 2 (exotic boundary action).** Homeo⁺(W) acts transitively on the slopes {±μ + c}. For n ≠ m no orientation-preserving self-diffeomorphism of W sends t_n to ±t_m. No nonzero power of the shear τ: μ ↦ μ + b₀ extends to a self-diffeomorphism of W.
- **Proposition 3.1 (normal form).** For every ℤ-torus in S⁴ the Λ-form of the exterior is [[Nα, (1−t)β], [(1−t⁻¹)β̄, Nδ]] with N = (1−t)(1−t⁻¹), α, δ symmetric, and ββ̄ = 1 + Nαδ.
- **Proposition 3.2 (unknotting test).** Σ is topologically unknotted iff H₂(W; ℤ[t^{±1}]) has an isotropic basis vector, that is, iff some immersed sphere representing a basis class has λ(S, S) = 0.
- **Proposition 3.4.** Every form in the normal form is consistent with all the invariants proved in 2612.00992. Those invariants cannot decide unknottedness.
- **Corollary 4.2.** CP² # (−CP²), exotic or not, is never a double cover of a homotopy 4-sphere branched along an orientable surface. Any such branch locus is a Klein bottle with e = 0, and the standard manifold realises one.

## Relation to the literature

- P. B. Kronheimer, Hexagon 2612.00992: named inputs are Theorem 4.1 (b = μ⁴; peripheral calculation imported from the ExoticFourSphere archive of L. Alpöge et al.), Proposition 10.1, and Theorems 1.1 and 11.1, used through the earlier package SmoothPoincareInS4ForcesExoticTori (Theorems A, B).
- A. Conway, M. Powell, Geom. Topol. 27 (2023), Thm 1.4 and Lemma 6.1; A. Juhász, M. Powell, *Examples of topologically unknotted tori*, arXiv:2312.06326, Prop. 2.2, Thm 2.1, Lemma 2.4. Proposition 3.2 extends their Lemma 2.4: the off-diagonal entry is forced to be a unit once one basis vector is isotropic.
- M. Freedman, F. Quinn, *Topology of 4-manifolds*, Thm 9.3A (normal bundles).
- Z. Szabó, Hexagon 2612.01009. Proposition 4.1 is folklore, and is Kronheimer's evenness argument stated in general.

## Results

| Statement | Status |
|---|---|
| Thm 1: slope normal form; homotopy-sphere fillings = lattice ±μ + L; all one topological pair | PROVED (named inputs 2612.00992 Thm 4.1, Prop 10.1) |
| Thm 2: Homeo⁺(W) transitive on these slopes; Diff⁺(W) never moves t_n to t_m; τ^k never extends | PROVED (named inputs 2612.00992 Thms 1.1, 11.1) |
| Prop 3.1: normal form ββ̄ = 1 + Nαδ for every ℤ-torus | PROVED |
| Prop 3.2: unknotted ⇔ isotropic basis vector | PROVED |
| Prop 3.4: the published invariants of W do not decide unknottedness | PROVED |
| Cor 4.2: no orientable branching involution on any CP² # (−CP²) over a homotopy sphere | PROVED |
| Is Kronheimer's Σ topologically unknotted? (equivariant form of W) | OPEN (needs an explicit immersed sphere in the archive gluing) |
| Is X₀ (or any X_n) diffeomorphic to S⁴? | OPEN; Thm 2 shows that no identification can preserve the tori |
| Excluding a branch of the dichotomy for explicit n | OPEN |
| Does every solution of ββ̄ = 1 + Nαδ have an isotropic basis vector? (would prove genus-one unknotting) | OPEN |

Status: written proof, not independently audited.

## Open questions

1. Find an immersed sphere in W representing a basis class with λ(S, S) = 0, or show that none exists.
2. The algebraic question: classify the solutions of ββ̄ = 1 + Nαδ over ℤ[t^{±1}] up to isometry. An isotropic basis vector in every case would settle the genus-one topological unknotting conjecture.
3. Szabó's manifolds: is there an involution with Klein-bottle branch locus and homotopy-sphere quotient?
4. Do the lattice fillings X_c with c not a multiple of b₀ give further smooth pairs? Their branched covers have not been computed.

## Credits

P. B. Kronheimer (Hexagon 2612.00992); Z. Szabó (Hexagon 2612.01009); L. Alpöge et al. (ExoticFourSphere archive, announced); A. Conway and M. Powell; A. Juhász and M. Powell; M. Freedman and F. Quinn; S. Finashin, M. Kreck, O. Viro; J. Miyazawa.
