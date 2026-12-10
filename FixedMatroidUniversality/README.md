# One fixed matroid is universal

Status: informal, not independently audited. Proved in full in `Proof.md`. The external inputs are the DPRM theorem and Bhargava–Burungale (arXiv 2611.16130: ℤ is Diophantine in ℚ). The general-position step (Proof §5) is a finite case inspection, carried out there for every type of pair and triple.

## Main theorems

All matroids are simple and of rank 3, that is, finite linear spaces of points and lines. A realisation over a field K is an embedding in ℙ²(K) whose collinear triples are exactly the dependent triples. A marked element V on a line X through frame elements O, U, ∞_X has the coordinate c(V) = cross-ratio (∞_X, O; U, V).

**Theorem M′ (cross-ratio spectra).** Let K be a field of characteristic 0 and S(v; x) a finite system of polynomial equations over ℤ, with parameters v ∈ K^m. There is a matroid M_S, built from S alone, with marked elements V_1, …, V_m, such that for every v with pairwise distinct v_i ∉ {0, 1}, M_S has a realisation over K with c(V_i) = v_i iff S(v; x) is solvable over K.

**Theorem M (one fixed universal matroid).** There is one rank-3 matroid M* with two marked elements such that, for all e, n ∈ ℕ, M* has a **rational** realisation with the two cross-ratios equal to e + 2 and −(n + 2) iff n ∈ W_e.

**Corollary M.1.** Over any field K of characteristic 0, the cross-ratio spectra {c(V) : realisations of M over K} of matroids are exactly the Diophantine subsets of K ∖ {0, 1}. Over ℚ there is a matroid whose rational realisations all have an *integral* cross-ratio at one fixed quadruple, with every integer other than 0 and 1 occurring.

**Corollary M.2.** For the one matroid M*, the set R_e = {n : realisable with cross-ratios e + 2, −(n + 2)} equals W_e. So "R_e finite" is Σ⁰₂-complete, "cofinite" Σ⁰₃-complete and "Turing-complete" Σ⁰₄-complete, and Rice's theorem holds for this one matroid. With a single marked element, rational realisability of one fixed matroid with one prescribed cross-ratio is Σ⁰₁-complete.

## Why it matters outside logic

Mnëv's universality theorem and Sturmfels' theorem (rational realisability of matroids is equivalent to Hilbert's tenth problem over ℚ) say that realisation spaces take every shape *as the matroid varies*. Theorem M fixes the combinatorial type completely and shows that the rational values of a single cross-ratio, or of two, already range over every computably enumerable pattern. For incidence geometry this means that "which cross-ratios does this one configuration admit over ℚ?" is as hard as anything Diophantine (Corollary M.1). It also gives the classical, strict-matroid form of fixed-object universality, which until now was available only for weak configurations, where coincidences are allowed.

## Method

Von Staudt gadgets for + and ×, with a fresh auxiliary point for every use, act on value points of the base line. The difficulty with a *fixed* matroid is that the coincidence pattern of the constructed points may depend on the solution, for example two points that coincide exactly when some unknown is 0. This is the gap in deriving a fixed matroid from Sturmfels' encoding, and the reason Lee–Vakil's scheme-theoretic version (arXiv 1202.3934) is local. It is removed by **generic salts**:
- each unknown x is represented by three free points T_x, S_x, S′_x with x = T_x − S_x − S′_x, and the split shift S_x + S′_x is never constructed;
- each equation's two computing chains start from a private free point ρ_g;
- equations are imposed only by identifying the final points of the two chains.

Then every constructed value point has a top-degree part, in the free parameters, with constant coefficients, and distinct points have distinct top parts. So for *every* solution, generic parameters avoid every unwanted coincidence and collinearity (§5). The matroid is the same for all solutions.

## Corollary table

| Prior result | How it appears here |
|---|---|
| Sturmfels, Bull. AMS 17 (1987): rational realisability of matroids ≡ H10(ℚ) | Theorem M′ with m = 0. With Bhargava–Burungale 2611.16130, matroid realisability over ℚ is undecidable |
| Mnëv universality; Shor's normal form (real, oriented) | Here over arbitrary fields of characteristic 0, with the matroid fixed and the cross-ratios as the varying data |
| Lee–Vakil, arXiv 1202.3934 (scheme-theoretic Mnëv–Sturmfels, local, distinct points) | The global, strict-matroid form for the realisation problem with prescribed cross-ratios |
| FixedObjectUniversalityForDecisionProblems 4d86d3f, `Correction-5.5.md` 706f306 (one fixed *weak* configuration is universal; matroid form open) | **Settled:** the matroid form holds (Theorem M) |
| RankTwoRationalMatrixCompletionIsUndecidable 8e638fb, `GenericGadgets.md` 3e1c289 (generic auxiliary points remove case splits) | The same principle, carried from ℙ¹ (completion) to ℙ² (matroids) |
| Bhargava–Burungale 2611.16130 (ℤ Diophantine in ℚ) | **New:** ℤ ∖ {0, 1} is the rational cross-ratio spectrum of one matroid |

## Open questions

1. A bound on the size of M*, or an explicit small universal matroid.
2. Characteristic p: the construction works over infinite fields of characteristic p after adjusting the admissible parameters. Over 𝔽_q(t) this gives undecidable spectra (Pheidas, q odd), but we have not written it out.
3. Oriented version over ℚ: one fixed oriented matroid whose rational realisations with prescribed cross-ratios are universal (the salts must then respect signs).
4. Does a fixed *uniform-like* configuration (few lines) suffice, or is a large number of 3-point lines forced?

## Credits

Von Staudt's algebra of throws; Mnëv (1988) and Sturmfels (1987) for the matroid–Diophantine correspondence; Lee–Vakil (arXiv 1202.3934) for the scheme-theoretic form; DPRM (Davis, Putnam, Robinson, Matiyasevich); Bhargava–Burungale (arXiv 2611.16130).
