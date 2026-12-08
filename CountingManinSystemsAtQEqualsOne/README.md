# Counting Manin bilinear systems at q = 1

**Status:** informal, not independently audited. Every result here is unconditional. Nothing depends on any announced or conjectural F₁-structure on Spec Z. Full arguments are in [Proof.md](Proof.md).

## Question

Tits, Kapranov–Smirnov, Soulé and Connes–Consani read the field with one element through point counts. If #X(F_q) = P_X(q) is a polynomial, then P_X(1) is the "number of F₁-points", and F_{1^n} = {0} ∪ μ_n corresponds to q = n + 1. Our Manin bilinear systems (Σ a_ij B(u_i, v_j) = c over Z, for a fixed nonzero bilinear map B) are NP-complete in a box, and their box counts are #P-complete (FeasibleManinBilinearSystems). This package asks what the q → 1 limit does to that counting hardness, and whether some F₁ count is easy while the integer count is hard.

**Answer.** The Tits count at q = 1 is a *rank-0 truncation*: it keeps only the points whose torus part has rank 0. As a result:
- it is trivial on every Manin system with a nonzero right-hand side (it is identically 0), and on integral (toric) monoid schemes, where it lies in FP;
- it is #P-complete as soon as idempotent monoid relations are present, even with only two monomials per equation;
- the counting hardness of Manin systems survives intact in the *reduced* count #X(F_q)/(q − 1), which is constant and parsimoniously #P-complete for B = uv at every q, q = 1 included.

On the decision side, the F₁-shadows of Manin systems are finite constraint-satisfaction problems. So, unlike the integer problem, which is hard for every B, they obey the Bulatov–Zhuk and Bulatov / Dyer–Richerby dichotomies, and the side depends on B.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Box dictionary.** For a binomial system x^α = x^β, x^α = 0, the solutions in {0,1} are the F₁-points (Deitmar). With signs x^α = −x^β, the solutions in {−1,0,1} are the F_{1²}-points (Kapranov–Smirnov). For any integer polynomial system written with nonnegative coefficients on both sides, the {0,1}-solutions are the F₁-points of the associated blueprint (Lorscheid). | proved |
| 2 | **Face formula / rank-0 truncation.** For a finitely generated pointed monoid A and X = Spec A, #X(F_q) = Σ_F (q−1)^{r_F} Π gcd(d_i, q−1), summed over the faces F of A, where F^gp ≅ Z^{r_F} ⊕ ⊕ Z/d_i. On q ≡ 1 mod e_A this is a polynomial P_A. Its value P_A(1) = Σ_{r_F = 0} \|T_F\| counts the rank-0 faces. Deitmar's naive count #Hom(A, F₁) is the number of faces, which equals #X(F_2) when X is torsion-free. In general #X(F_{1^n}) = P_A(n+1) for e_A \| n, the Connes–Consani normalisation. | proved (elementary) |
| 3 | **Stanley–Reisner separation.** For a graph G, let A_G = ⟨x_v \| x_a x_b = 0 for ab ∈ E⟩. Then #X_G(F_q) = I(G; q−1), the independence polynomial. The Tits count is P(1) = 1, which is trivial. Deitmar's count I(G; 1) and every fixed-q count I(G; q−1), q ≥ 2, are #P-complete. So is every integer box count on [−N, N]^V, which is I(G; 2N) for N ≥ 1. | proved (Provan–Ball cited; interpolation proved) |
| 4 | **Idempotents ignite hardness at q = 1.** Adding x_v² = x_v to the relations of item 3 gives #X(F_q) = #IS(G) for every q. So P(1) is #P-complete, although every relation has only two monomials. In contrast, for integral monoid schemes (affine toric, or projective toric given by a point configuration) P(1) is 1, 0, or the number of vertices of a polytope, all computable in FP. | proved |
| 5 | **Every Manin system has Tits count 0.** For every B and every B-system with some right side c_q ≠ 0, G_m acts freely by (u, v) ↦ (tu, t⁻¹v). Hence #V(F_q) ≡ 0 mod (q − 1) for every q, the integer count is even (recovering the parity no-go of FeasibleManinBilinearSystems 3.2), χ_c(V(C)) = 0, and P_V(1) = 0 whenever V is polynomial-count. | proved |
| 6 | **The reduced count keeps the hardness.** For B = uv there is a polynomial-time map φ ↦ V_φ from 3-CNF formulas to B-systems with #V_φ(F_q) = (q − 1)·#SAT(φ) for every prime power q, #V_φ(Z) = 2·#SAT(φ), and #V_φ({0,1}) = #SAT(φ). The reduced count #V_φ(F_q)/(q−1) is #SAT(φ) at every q and at q = 1: it is parsimoniously #P-complete. | proved |
| 7 | **F₁-shadow dichotomy.** Fix B and a bound k on the number of pairing terms per equation. Restricting unknowns to the F₁-points of the coordinate spaces gives a finite-template CSP. This holds for the Deitmar box {0,1}^m and for the Kapranov–Smirnov vector shadow {0, e_1, …, e_m}. Solvability is therefore in P or NP-complete (Bulatov; Zhuk), counting is in FP or #P-complete (Bulatov; Dyer–Richerby), and the side is decidable from (B, k). Over Z, every nonzero B is NP-complete in a box and Σ⁰₁-complete unbounded, so the uniformity in B of Manin's theorem is lost over F₁. | proved (dichotomy theorems cited) |
| 8 | **Shadow examples.** B = uv: k = 1 is in P (Horn) with #P-complete counting, and k = 2 is NP-complete (Schaefer). The coordinatewise product on Z^n with k = 1 is in P for both shadows. The dot product B_n with k = 1 is NP-complete and parsimoniously #P-complete for n ≥ 3, in both shadows. | proved |
| 9 | **Shadow vs pairing threshold (observation).** In all three cases where the integer pairing threshold τ(B) is known (uv: τ = 2; coordinatewise product: τ = 2; B_n, n ≥ 5: τ = 1), the k = 1 shadow is NP-hard exactly when τ(B) = 1. It predicted τ(B_3) = τ(B_4) = 1, since proved in RankThreeIntegerFactorizationCompletion (a09926a). The vector shadow of B_2 is in P, which suggests τ(B_2) = 2 (open). A shadow is finite and cannot prove undecidability, so this is a heuristic only. | observation; prediction for n = 3, 4 confirmed (a09926a) |
| 10 | **Weyl-group count.** For L_n = {u·v = 1} ⊂ A^{2n}, the reduced count is q^{n−1}[n]_q. It tends to n = \|S_n/S_{n−1}\| as q → 1, which equals the vector-shadow count. Equality "reduced Tits count = vector-shadow count" also holds for V_φ, and fails for uv = 2 (a non-F₁ constant). | proved; general statement open |

## Where the hardness goes

| count | Stanley–Reisner X_G | idempotent X'_G | Manin V_φ (B = uv) |
|---|---|---|---|
| Tits P(1) (q → 1) | 1 (trivial) | #IS (#P-c) | 0 (trivial) |
| reduced count at q = 1 | — | — | #SAT (#P-c, parsimonious) |
| Deitmar F₁ = q = 2 | #IS (#P-c) | #IS (#P-c) | #SAT ({0,1}-box) |
| fixed q ≥ 2 | I(G; q−1) (#P-c) | #IS (#P-c) | (q−1)·#SAT |
| integer box [−N, N] | I(G; 2N) (#P-c) | #IS (#P-c) | 2·#SAT (all integer solutions) |

So yes, there are F₁ counts in P while the integer count is #P-hard: the Tits count of Stanley–Reisner and integral monoid schemes, and of every Manin system. But in each case the easiness is the rank-0 truncation throwing the free torus orbits away. It is not an algorithm for the integer count. Once the trivial torus factor (q − 1)^r is divided out, which is what Tits and Kapranov–Smirnov do to obtain |W| from #G(F_q), the hardness returns.

## Open questions

1. For which B do Manin systems admit a reduced-count-parsimonious reduction from #SAT? Item 6 gives B = uv. The frame and centre compiler of FeasibleManinBilinearSystems should give every B, but its torus factor has not been computed.
2. Is "reduced Tits count = vector-shadow count" a theorem for B-systems with coefficients and constants in {0, ±1}? Item 10 gives evidence and a counterexample outside that class.
3. Is the box shadow of the dot product on Z² (k = 1) NP-complete? Its vector shadow is in P. Over Z, τ(B_2) is open.
4. Does the q → 1 limit of the first digit beyond Ax–Katz (FirstDigitBeyondAxKatzIsParityPComplete) have an F₁ meaning?

## Credits

J. Tits (1957); M. Kapranov and A. Smirnov (unpublished notes, 1995); C. Soulé (2004); A. Deitmar, *Schemes over F₁* (2005); A. Connes and C. Consani, *Schemes over F₁ and zeta functions* (Compositio 2010) and *On the notion of geometry over F₁* (J. Algebraic Geom. 2011); O. Lorscheid, blueprints (2012); N. Katz, appendix to Hausel–Rodriguez-Villegas (Invent. Math. 2008); J. S. Provan and M. O. Ball (SIAM J. Comput. 1983); T. J. Schaefer (STOC 1978); N. Creignou and M. Hermann (Inform. Comput. 1996); A. Bulatov (J. ACM 2013; FOCS 2017); M. Dyer and D. Richerby (SIAM J. Comput. 2013); D. Zhuk (J. ACM 2020); F. Manin (Conjecture 7.2). Earlier packages in this repository: FeasibleManinBilinearSystems (0eaa0f3), MonoidSchemeShadowOfManinsTheorem (9038dd0), PointCountsOfTwoUnknownQuadraticsAndTodasTheorem (0b3763c), LengthThreeClosingRelationLaw (8d55ded).
