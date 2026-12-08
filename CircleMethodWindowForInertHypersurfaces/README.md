# The circle-method window for inert hypersurfaces

**Status: Theorem 1 and Corollaries 2–4 unconditional (Birch's theorem and Siegel's theorem quoted); §4 records a correction to an earlier bound; §5 conditional on effective abc over Q where marked. Informal, not independently audited.** Earlier packages of this repository are cited by name and commit. They are informal and unaudited.

Under effective abc the open part of Hilbert's tenth problem over Z lives on *abc-inert* pieces of dimension ≥ 2 (AbcCoreLawForDiophantineDecision `ad51da3`, Theorem A). The companion package InfMultiplicityInertnessOfAffineHypersurfaces (`4447df6`) shows that every smooth hypersurface in A^N, N ≥ 4, transversal at infinity is inert in the strongest sense. This package asks whether inert means hard, and answers no: the Hardy–Littlewood circle method decides most of these hypersurfaces unconditionally. What is left is a finite **window** of (degree, number of unknowns) for each degree, and that window is where the inert cores of the programme sit.

## Results

| # | Statement | Hypotheses | Status |
|---|---|---|---|
| Thm 1 | For f ∈ Z[x_1, …, x_n] of degree d whose leading form F is nonsingular, with n > (d − 1)·2^d: f = 0 has an integral solution iff it has an integral singular solution (a finite computable set) or nonsingular solutions over R and every Z_p. This is decidable, uniformly in f | none | proved from Birch's theorem (quoted) |
| Cor 2 | Inert but decidable: for N > (d − 1)2^d every smooth hypersurface of degree d in A^N transversal at infinity is abc-inert (`4447df6`) and has decidable integral points | none | proved |
| Cor 3 | The window. For smooth equations with nonsingular leading form, the only (d, n) where neither the circle method nor degree considerations decide are d ≥ 3 and 3 ≤ n ≤ (d − 1)2^d (2 ≤ n unconditionally; n = 2 is decided under effective abc). For d = 3 this is 3 ≤ n ≤ 16, for d = 4 it is 3 ≤ n ≤ 24. Sums of three cubes is the corner (3, 3) | none (effective abc for n = 2) | proved (bookkeeping) |
| Cor 4 | Undecidable single equations need degree ≥ 3 (Siegel) and some degree 4 equations are undecidable (Skolem's reduction). Any computable family of single equations of degree d with undecidable integral solvability has infinitely many members with a singular leading form or with at most (d − 1)2^d unknowns | none | proved (quoted inputs) |
| §4 | Correction: the bound d(Z) ≤ 8 for the least fibre dimension of an undecidable family over Z, stated in `c7e14e1`, rests on a nine-unknown theorem that is over N. Over Z the citable bound is d(Z) ≤ 10 (eleven integer unknowns, Z.-W. Sun). So 1 ≤ d(Z) ≤ 10 unconditionally and 2 ≤ d(Z) ≤ 10 under effective abc | effective abc for the lower bound | correction |
| §5 | Placement of the inert cores in the window, and what effective abc adds there | effective abc over Q | proved conditionally / observations |

## 1. Theorem 1 (Birch, as a decision procedure)

Let f ∈ Z[x_1, …, x_n] have degree d ≥ 2 and leading form F. The **Birch singular locus** V*(F) ⊆ C^n is the affine variety ∇F = 0, and the **Birch rank** is n − dim V*(F). If F is nonsingular as a projective hypersurface, V*(F) = {0} and the Birch rank is n.

**Birch's theorem (quoted; Birch 1962, in the standard form for polynomials whose leading form satisfies the rank condition).** If n − dim V*(F) > (d − 1)2^d, then for every box ℬ the number of x ∈ Zⁿ ∩ Pℬ with f(x) = 0 is 𝔖·𝔍(ℬ)·P^{n−d} + o(P^{n−d}). The singular series 𝔖 = ∏_p σ_p converges absolutely, σ_p > 0 whenever f has a nonsingular zero in Z_p^n, and the singular integral 𝔍(ℬ) > 0 when ℬ is centred at a nonsingular real zero of F.

**Theorem 1.** Assume F nonsingular and n > (d − 1)2^d. Then the following procedure decides whether f(x) = 0 has a solution x ∈ Zⁿ.
1. *Singular points.* Sing = {f = 0, ∇f = 0} ⊂ Aⁿ is finite: its closure in Pⁿ meets the hyperplane at infinity only at points where ∇F = 0, and there are none, so the closure is a projective variety disjoint from a hyperplane, hence finite. Compute it and test its points for integrality.
2. *Definite leading form.* If F has no real zero other than 0 (so d is even and F is definite), then |F(x)| ≥ c|x|^d, the real zeros of f are bounded by an explicit radius, and the integral zeros can be listed.
3. *Otherwise* F has a real zero ξ ≠ 0, nonsingular because F is. Decide whether f has a nonsingular zero in Z_p^n for every prime p. For p not dividing an explicit integer N(F) (the discriminant of F times the leading coefficients), the reduction of f mod p is an absolutely irreducible hypersurface of dimension n − 1 ≥ 2 with nonsingular projective leading form, so by Lang–Weil it has a nonsingular point mod p for p larger than an explicit bound, and Hensel lifts it. The finitely many remaining primes are decided by Hensel's lemma to bounded precision.
4. Answer YES iff step 1 found an integral point, or step 3 found nonsingular local zeros at every p.

*Proof of correctness.* If step 3 succeeds, Birch's asymptotic with ℬ centred at ξ has a positive main term, so integral zeros exist. Conversely, an integral zero is either singular (found in step 1) or nonsingular, and a nonsingular integral zero is a nonsingular zero in every Z_p. If F is definite, step 2 is exhaustive. ∎

*Remarks.* (i) The local conditions involve f, the real condition only F, because large solutions are governed by the leading form. (ii) Sharper ranges are known for forms in special degrees (for nonsingular cubic forms Heath-Brown's fourteen variables, Hooley's nine for the homogeneous problem). We use only Birch's bound, which needs no case analysis.

## 2. Inert but decidable

**Corollary 2.** For N > (d − 1)2^d, every smooth hypersurface X = {f = 0} ⊂ A^N of degree d transversal at infinity is abc-inert (no morphism over Q̄ to a curve with hyperbolic inf-orbifold base; `4447df6` Corollary 3(c)) and X(Z) ≠ ∅ is decidable by Theorem 1. For d > N it is moreover of log general type.

So the abc-core of `ad51da3` contains large decidable regions. Inertness says only that a particular method is silent. It is not evidence of hardness. In the other direction, Birch's method is silent on exactly the hypersurfaces where the leading form has low rank, which is where Skolem-type reductions put universal equations (Corollary 4).

## 3. The window and degree

**Corollary 3 (window).** Restrict to equations with nonsingular leading form. Degree ≤ 2 is decidable (Siegel 1972, quoted: integral solvability of a single quadratic equation in any number of unknowns is decidable). Two unknowns are decidable under effective abc (`7c6bb1b`); unconditionally n = 2 stays open (effective Siegel for curves of genus ≥ 2). By Theorem 1 the remaining open region, under effective abc, is

  W = {(d, n) : d ≥ 3, 3 ≤ n ≤ (d − 1)2^d}.

Its corners: sums of three cubes x³ + y³ + z³ = k sits at (3, 3); diagonal cubics in up to 16 unknowns and diagonal quartics in up to 24 lie in W.

**Corollary 4 (degree and rank of universal equations).** Let δ(Z) be the least d such that integral solvability of single equations of degree ≤ d is undecidable. Siegel's theorem gives δ(Z) ≥ 3, Skolem's reduction (every system is equivalent to one quartic equation, the sum of squares of quadratic equations) gives δ(Z) ≤ 4, so δ(Z) ∈ {3, 4}, unconditionally and under every form of abc. If a computable family of equations of degree d has undecidable integral solvability, then infinitely many members have a singular leading form or at most (d − 1)2^d unknowns. *Proof:* the members with nonsingular leading form and n > (d − 1)2^d form a decidable subset on which Theorem 1 decides. ∎ For members with singular leading form of Birch rank > (d − 1)2^d, Birch's asymptotic still detects nonsingular integral zeros whenever the leading form has a nonsingular real zero; what remains there is the singular locus {f = ∇f = 0} and the real-degenerate case, which we do not analyse. Skolem's quartic Σ q_j² has Birch rank at most the number of quadrics q_j, which is consistent: universal quartics are built with very singular leading forms.

## 4. Correction: d(Z) ≤ 10, not ≤ 8

UniformABCCurvesNumberFieldsAndTowers (`c7e14e1`, §4) defines d(K), d(O_K) as the least fibre dimension of a computable family with undecidable point existence and states "Matiyasevich's nine-unknown theorem gives d(Z) ≤ 8". The nine-unknown theorem (Matiyasevich, published by Jones 1982) is for unknowns ranging over N. Integral points of a scheme over Z range over Z, and converting a natural-number unknown into integer unknowns (for example 4x + 1 = a² + b² + c², by Legendre's three-square theorem) adds unknowns and raises the fibre dimension. The citable theorem over Z is Z.-W. Sun's (2021): integral solvability is undecidable for equations in eleven unknowns, through a parametric family of hypersurfaces in A^11. Hence

  1 ≤ d(Z) ≤ 10 unconditionally, 2 ≤ d(Z) ≤ 10 under effective abc over Q, and d(Z) ≤ ν(Z) − 1 ≤ 10.

The lower bound 2 under effective abc (`c7e14e1` Theorem E) is unaffected. The same correction applies wherever "2 ≤ d(Z) ≤ 8" was copied, for example the index ManinProgrammeUnderABC (`78b188b`).

## 5. The inert cores inside the window (effective abc where marked)

| Core | Degree, unknowns | Inert because | Circle method | Under effective abc |
|---|---|---|---|---|
| Sums of three cubes x³ + y³ + z³ = k | (3, 3) | log Calabi–Yau, Campana special | no (n = 3) | untouched |
| Smooth tame surfaces in A³ of degree d ≥ 4 | (d, 3) | `4447df6` Cor 3(a),(b); gcd-inert by `ad51da3` | no | decided exactly on the fibred branch of `4447df6` Cor 4–5 |
| Δ: integral points on V(q₁, q₂) ⊂ A⁴ (log quartic del Pezzo) | system (2, 2) in 4 unknowns | log Calabi–Yau | no: Birch's theorem for systems needs far more variables | untouched |
| Diagonal cubics Σ a_i x_i³ = k, 4 ≤ n ≤ 16 | (3, n) | `4447df6` Cor 3(c) | n ≥ 17 decided; known sharper ranges for forms reduce the window further | untouched |
| Skolem quartics Σ q_j² | (4, many) | depends on the q_j | no: low Birch rank | contains everything; abc cannot decide by the soundness barrier of `19ca9cf` |

**Extreme statement (conditional on effective abc over Q).** Combine `ad51da3` Theorem A, `4447df6` and Theorem 1. A computable family of single equations over Z with nonsingular leading forms and undecidable integral solvability must have infinitely many members (d, n) in the window W, none of them two-unknown, and each such member, if it is a surface in A³ of degree d ≥ 5, has a projective closure with no hyperbolic inf-fibration over P¹. Outside W and off the singular loci, Birch decides; on curves and fibred surfaces, abc decides.

## 6. Open questions

1. Is there an undecidable computable family of single equations with nonsingular leading forms? Corollary 4 says such a family lives in W. Skolem-type reductions produce singular leading forms, and we do not know a reduction that keeps the leading form nonsingular.
2. Narrow W for d = 3 to the known homogeneous ranges (fourteen or fewer unknowns) for inhomogeneous cubics with nonsingular leading form.
3. Is δ(Z) = 3, i.e. are single cubic equations over Z undecidable? This is the cubic case of Hilbert's tenth problem and is open; no form of abc bears on it, because cubic surfaces are log Calabi–Yau and cubic hypersurfaces in more unknowns are inert by `4447df6`.

## 7. Credits and prior art

B. J. Birch, *Forms in many variables* (1962); H. Davenport (cubic forms); D. R. Heath-Brown (cubic forms in fourteen variables); C. Hooley (nonary cubic forms); C. L. Siegel (decidability of a single quadratic equation, 1972); T. Skolem (reduction to degree four); Y. Matiyasevich and J. P. Jones (nine unknowns over N); Z.-W. Sun (eleven unknowns over Z, 2021); Lang–Weil; Hensel. Theorem 1 is a direct consequence of Birch's theorem, written as an algorithm; the window, the inert-but-decidable observation and the d(Z) correction are the content of this package. Repository packages cited by commit are earlier informal, unaudited work.
