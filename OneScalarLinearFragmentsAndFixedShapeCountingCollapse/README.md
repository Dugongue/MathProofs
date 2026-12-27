# One-scalar linear fragments are decidable, and solution counting collapses at two unknowns

Status: Informal, for review.

**Summary.** This note crosses three recent packages of this collection: the letter-count word-equation theorem, the fixed-shape results for cubic curves, and the Σ₄ counting rung. It gets four results. (A) Let A(j) and c(j) have entries in Z[j]. The set of integers j for which A(j)y = c(j) has an integer solution y is computable, and it agrees with a periodic set outside a finite set. With y ≥ 0 the set is still eventually periodic, and it is computable modulo the effectivity of Bogart–Goodrick–Woods' parametric Presburger theorem. So Diophantine systems in which every nonlinear monomial is (one fixed unknown)×(a linear unknown) are decidable over Z and over N. Consequently the two-variable commuting gadgets of the letter-count word-equation package cannot give undecidability at two variables, for word equations or for free-group equations. This answers the second half of its open question 1. (B) For equations and systems in two unknowns over Z of degree at most 3, the exact number of integer solutions, a member of N ∪ {∞}, is computable. (C) For two unknowns and any degree, "infinitely many integer solutions" is decidable, modulo Siegel's theorem and Poulakis–Voskos. Existence is open from degree 4 on. (D) So the counting index sets that are Σ₄- and Σ₃-complete in general fall to Σ₂ or below for every one-parameter family in two unknowns. Every proof that "Inf is not c.e." over Z must therefore use at least three unknowns.

## Results

| # | Statement | Status |
|---|---|---|
| A1 | For A ∈ Z[j]^{l×M} and c ∈ Z[j]^l, J_Z = {j ∈ Z : ∃y ∈ Z^M, A(j)y = c(j)} is a computable set. It equals a periodic set with computable period outside a computable finite set. So "J_Z ≠ ∅", "J_Z infinite" and "J_Z ∩ N ≠ ∅" are decidable | PROVED (elementary) |
| A2 | J_N = {j ∈ N : ∃y ∈ N^M, A(j)y = c(j)} is eventually periodic. It is computable, and "J_N ≠ ∅" is decidable, provided the threshold and period are computable | PROVED MODULO Bogart–Goodrick–Woods (arXiv 1608.08520, main theorem, Property 1). Effectivity is read off their constructive proof; it is not stated there as a theorem |
| A3 | Word equations in two variables built from the commuting gadgets XYb = YbX and XY = YX, together with linear letter-count constraints, are decidable. The free-group analogue with exponent-sum constraints is decidable by A1 alone. So these gadgets cannot settle the letter-count threshold at 2 | A3 for free monoids: PROVED MODULO A2 and Section 3 of the letter-count package. Free-group analogue: PROVED MODULO A1 and Corollary 2a there |
| A4 | Let r*_N be the least r such that systems over N, linear in all but r unknowns with coefficients polynomial in those r, are undecidable. Then 2 ≤ r*_N ≤ 9. Over Z, 2 ≤ r*_Z ≤ 11 | PROVED MODULO A2 (lower bound over N), Matiyasevich–Jones (9 unknowns over N) and Sun (11 unknowns over Z) |
| B | For f₁, …, f_s ∈ Z[x, y] of degree ≤ 3, the number of common integer zeros, in N ∪ {∞}, is computable. So at shape (degree 3, two unknowns) the predicates Ex_k, Inf, Fin and the exact count are all decidable | PROVED MODULO Baker 1968 and Baker–Coates 1970 |
| C | For f₁, …, f_s ∈ Z[x, y] of any degree, it is decidable whether there are infinitely many common integer zeros | PROVED MODULO Siegel's theorem and Poulakis–Voskos 2002 (cited, not read) |
| D | For a family P(a; x, y) over Z with one parameter and two unknowns, I(P) = {a : infinitely many solutions} is computable, uniformly in P. "I(P) finite" and "I(P) cofinite" are Σ₂. "I(P) computable" always holds. In general these properties are Σ₄-, Σ₃- and Σ₄-complete. So the least number of unknowns at which "I(P) finite" is Σ₄-complete over Z is ≥ 3 (and finite under finite-fold representations) | PROVED MODULO C |

## Earlier packages affected

- **OneVariableWordEquationsInLogspaceAndTenVariableLetterCountUndecidability**, open question 1 (second half): "Is the one-scalar theory ∃j ∃y ≥ 0 : A(j)y = c(j), with entries in Z + Zj, decidable?" The answer is **yes**, modulo the effectivity of Bogart–Goodrick–Woods (A2). The Z version, which covers the free-group gadgets, is decidable unconditionally (A1). Section 3 of that package was an obstruction to the *method*. It is now a theorem: no system built only from these gadgets is undecidable (A3). The first half, whether the exact letter-count threshold is 2, stays open. Any proof of undecidability at two variables must use equations with constants that go beyond the commuting gadgets. Its open question 4 is restated as the scalar threshold r*_N of A4.
- **GeneralPositionProductSystemsAndLinearForallExists**, Theorem D (∀x ∃y A(x)y = c(x) over Z is decidable): A1 is the existential companion with one nonlinear existential unknown, any degree, over Z and (by A2) over N. Its Theorem C, the decision procedure for cubic curves, is upgraded to exact counting (B).
- **RosserReductionsAndTheSigmaFourCountingRung** (Σ₄-completeness of "I(P) finite") and **InfiniteFibreSetsComputabilityAndCofiniteFibresOverOrders** (Σ₄-completeness of "I(P) computable", Σ₃-completeness of cofiniteness): neither can hold for families in two unknowns (D). The number of unknowns in their constructions is unavoidable down to at least three.
- **ArithmeticalLevelsAboveHilbertTenth**, audit item 1.1(d), "Inf is not c.e." (open in the audit run): Inf restricted to two unknowns is decidable (C). So any proof must use three or more unknowns. The item itself stays open.
- **SolvabilityProbabilitiesAreNotRandom** and **FineGrainedUndecidabilityICollapseTheorem**, audit item "Ω(P) ≤_wtt P digitwise" (open in the audit run): this was already settled negatively by the published package **SolvabilityProbabilitiesAndStrongReducibilities**, which gives a carry-propagation counterexample. For wtt-complete P it holds, and for H10 even with ≤_tt (RosserReductionsAndTheSigmaFourCountingRung, C1). We record that the audit item is closed and add nothing new to it.
- The audit item "SolutionCountLevelsUnderSingleFoldRepresentations 4.1(c) over general D[T]" was settled for every order and number field in InfiniteFibreSetsComputabilityAndCofiniteFibresOverOrders. It is not taken up here.

## A. One-scalar linear systems

**Setting.** Fix A ∈ Z[j]^{l×M} and c ∈ Z[j]^l. For j₀ ∈ Z, A(j₀) is an integer matrix. Put J_Z = {j₀ ∈ Z : A(j₀)y = c(j₀) has a solution y ∈ Z^M} and J_N = {j₀ ∈ N : A(j₀)y = c(j₀) has a solution y ∈ N^M}.

The fragment covers every system of polynomial equations in unknowns j, y₁, …, y_M in which each monomial has degree ≤ 1 in the y's. An auxiliary unknown u_k = j^k·y₀ with y₀ = 1, produced by u_{k+1} = j·u_k, turns coefficients of any degree in j into coefficients in Z + Zj, and conversely. So "entries in Z + Zj" and "entries in Z[j]" give the same fragment.

**Classical criterion (Heger 1858; H. J. S. Smith 1861).** An integer system By = b is solvable in integers iff rank B = rank [B | b] =: r and the gcd of the r×r minors of B equals the gcd of the r×r minors of [B | b].

**Theorem A1.** J_Z is computable. There are a computable finite set E and a computable periodic set Π ⊆ Z with J_Z Δ Π ⊆ E. Hence it is decidable whether J_Z is empty, finite or infinite, and whether it meets N or any given residue class.

*Proof.* Let r be the rank of A over Q(j). The r×r minors of A are polynomials m₁, …, m_s ∈ Z[j], not all zero. Let E₀ be the finite, computable set of integer common zeros of the m_i. For j₀ ∉ E₀, rank A(j₀) = r.

*Rank of the augmented matrix.* If [A | c] has rank r + 1 over Q(j), some (r+1)-minor is a nonzero polynomial. Outside its finitely many integer zeros, rank [A | c](j₀) = r + 1 > rank A(j₀), so the system is unsolvable. Then J_Z lies in a computable finite set, and every member of that set is tested with the criterion. Otherwise all (r+1)-minors of [A | c] vanish identically. Then for j₀ ∉ E₀ both ranks equal r, and the criterion says j₀ ∈ J_Z iff g(j₀) := gcd_i m_i(j₀) divides every r×r minor n₁(j₀), …, n_t(j₀) of [A | c] that uses the last column. (The minors not using that column are the m_i.)

*Structure of g.* Let h ∈ Z[j] be the primitive gcd of the m_i in Q[j]. By Gauss's lemma, m_i = hμ_i with μ_i ∈ Z[j] coprime in Q[j]. Bézout in Q[j], after clearing denominators, gives a_i ∈ Z[j] and R ∈ Z ∖ {0} with Σ a_i μ_i = R. For j₀ ∉ E₀, h(j₀) ≠ 0 and g(j₀) = |h(j₀)|·γ(j₀), where γ(j₀) := gcd_i μ_i(j₀). Now γ(j₀) divides R, so γ(j₀) = gcd(R, μ₁(j₀), …, μ_s(j₀)). This depends only on j₀ mod R.

*Each condition g(j₀) | n_k(j₀).*
- If h divides n_k in Q[j], then n_k = hq_k with q_k ∈ Z[j] (Gauss), and the condition becomes γ(j₀) | q_k(j₀). Since γ(j₀) | R, this depends only on j₀ mod R.
- If h does not divide n_k in Q[j], then deg h ≥ 1, and division with remainder gives D n_k = hQ_k + R_k with D ∈ Z ∖ {0}, Q_k, R_k ∈ Z[j], R_k ≠ 0 and deg R_k < deg h. The condition implies h(j₀) | R_k(j₀). For |j₀| beyond a computable bound, 0 < |R_k(j₀)| < |h(j₀)| or R_k(j₀) = 0, and the second happens for finitely many j₀. So the condition holds only on a computable finite set.

Let Π be the set of j₀ whose residue mod R satisfies every condition of the first kind, or Π = ∅ if some condition is of the second kind. Let E be the union of E₀, of the finite sets from the second kind, and of the rank exceptions. Then J_Z and Π agree off E, and each j₀ ∈ E is decided directly by the criterion. ∎

**Theorem A2.** J_N is eventually periodic. If the threshold and period in Bogart–Goodrick–Woods' theorem are computable from the formula, then J_N is computable and "J_N ≠ ∅" is decidable.

*Proof.* The family S_j = {y ∈ Z^M : y ≥ 0, A(j)y = c(j)} is defined by Boolean combinations of inequalities a(j)·y ≤ b(j) with a(j) ∈ Z[j]^M and b(j) ∈ Z[j]. So it is a parametric Presburger family in the sense of M. Bogart, J. Goodrick, K. Woods, *Parametric Presburger arithmetic: logic, combinatorics, and quasi-polynomial behavior*, Discrete Analysis 2017:4 (arXiv 1608.08520). Property 1 of their main theorem says that {j : S_j ≠ ∅} is eventually periodic. Their proof is a finite chain of explicit syntactic reductions: base-t expansion of bounded variables, degree reduction with explicit bounds of the form "t > Qc", and Cooper's quantifier elimination for Presburger arithmetic. It produces a quantifier-free formula in a language of eventual quasi-polynomials, whose truth for t beyond an explicit threshold is periodic with explicit period. Granting that these are computable, the values j < threshold + period are decided one by one (each is an integer linear program), and this decides J_N. ∎

The paper states eventual periodicity, not an algorithm. We did not find an effective statement in it or in its sequel (Bogart, Goodrick, Nguyen, Woods, arXiv 1802.00974), so the effectivity remains a reading of the proof.

**Corollary A3 (word and free-group equations).** In Section 3 of OneVariableWordEquationsInLogspaceAndTenVariableLetterCountUndecidability it is shown that every relation expressible with two variables through the gadgets XYb = YbX (which forces X = (Yb)^j) and XY = YX, together with letter-count constraints, has the form ∃j ∈ N ∃y ∈ N^{M′} : A(j)y = c(j) with entries in Z + Zj. By A2 every such problem is decidable. In free groups, centraliser arguments (Corollary 2a there) give exponents j ∈ Z and exponent sums y ∈ Z, which is the setting of A1, so the free-group version is decidable unconditionally. Hence these gadgets cannot prove undecidability at two variables. A proof at k = 2 would need two-variable equations with constants whose solution sets are not of commuting type, for example with several independent exponents.

**Corollary A4 (scalar threshold).** Let r*_N (resp. r*_Z) be the least r for which "∃x ∈ N^r ∃y ∈ N^M : A(x)y = c(x)", with A, c polynomial in x (resp. the same over Z), is undecidable. Then r*_N ≥ 2 by A2, and r*_Z ≥ 2 by A1. Taking M = 0 gives ordinary Diophantine equations in r unknowns, so r*_N ≤ 9 (Matiyasevich's universal equation in 9 unknowns over N, published by Jones, J. Symbolic Logic 47, 1982) and r*_Z ≤ 11 (Z.-W. Sun, Sci. China Math. 2021). By Theorem 2 of the letter-count package, word equations with letter counts are undecidable with r*_N + 1 variables. (Its proof only uses the scalars j_s multiplying letter counts of Y, so a smaller undecidable fragment of this shape gives a smaller bound directly.) Hence the letter-count threshold lies in {2, …, r*_N + 1} ⊆ {2, …, 10}.

*Proof of the reduction to r*_N + 1.* In the proof of Theorem 2 there, the nonlinear unknowns are the exponents j_s, and the linear unknowns are the letter counts |Y|_{a_β}. A system A(j)y = c(j) with y ≥ 0 is first rewritten with coefficients in Z + Zj_s, using auxiliary linear unknowns for products. Each product j_s·y_k is then realised by a letter a_k of Y and the constraint |Y|_{a_{k′}} = |X_s|_{a_k}, which equals j_s|Y|_{a_k}. The linear equations become letter-count equations. ∎

## B. Exact counting for cubic curves

**Theorem B.** There is an algorithm that, given f₁, …, f_s ∈ Z[x, y] of degree ≤ 3, outputs the number N ∈ N ∪ {∞} of their common integer zeros.

*Proof.* If all f_i are 0, N = ∞. Otherwise, as in Theorem C of GeneralPositionProductSystemsAndLinearForallExists, let g = gcd(f_i). The common zeros are Z(g) ∪ (finitely many points, computable by resultants and tested for integrality). Factor g over Q into irreducible factors g_1, …, g_m. Distinct factors meet in finitely many computable points, so N = ∞ iff some Z(g_i) ∩ Z² is infinite. Otherwise N is computed from the finite sets by inclusion–exclusion. It remains to show that, for each Q-irreducible g_i of degree ≤ 3, the set Z(g_i) ∩ Z² is either computed explicitly, if finite, or recognised as infinite.

- *Degree 1.* ax + by = c with (a, b) ≠ (0, 0) has no integer point, or infinitely many.
- *Degree 2.* For integer points on a conic (binary quadratic Diophantine equations), the classical theory of Lagrange and Gauss decides whether there are none, finitely many (and lists them) or infinitely many: ellipse or degenerate cases give finite lists, the hyperbolic case gives Pell orbits, and the parabolic case gives polynomial families. See also Grunewald–Segal for general quadratic equations.
- *Degree 3, not absolutely irreducible.* There is at most one point, ℓ₁ ∩ ℓ₂ ∩ ℓ₃.
- *Degree 3, genus 1.* The set is finite, by Siegel's theorem. It is computable from the effective bound of A. Baker and J. Coates (Proc. Cambridge Philos. Soc. 67, 1970).
- *Degree 3, genus 0, singular point P affine.* By the argument in Theorem C of the earlier package, the points other than P correspond injectively to primitive (b, a) with 0 < |F₃(b, a)| ≤ B. (Two distinct primitive vectors give different directions from P, hence different points.) If F₃ is not of the form κℓ³, these (b, a) form a finite set. It is computable by Baker's effective Thue theorem (A. Baker, Phil. Trans. R. Soc. A 263, 1968) when F₃ is irreducible, and elementarily otherwise, and each candidate is tested. If F₃ = κℓ³, the (b, a) lie on finitely many lines ℓ = c with c ≠ 0. On each line, integrality is a congruence condition on the parameter τ modulo a fixed modulus. Distinct τ give distinct points, because a line ℓ = c with c ≠ 0 contains no two proportional vectors. So each line contributes 0 or infinitely many points, and one period decides which. Then test P itself.
- *Degree 3, genus 0, P at infinity.* After a GL₂(Z) change of coordinates, f = zA(s) + B(s) with A and B coprime. The integer points are the s with A(s) ≠ 0 and A(s) | B(s), each with a unique z. If deg A ≥ 1 these s are bounded by A(s) | R, and the finite list is computed. If A is a nonzero constant, the condition is periodic in s, so the count is 0 or ∞, decided on one period. ∎

**Consequence.** At the shape (degree ≤ 3, two unknowns) over Z, Hilbert's tenth problem (by Theorem C of the earlier package), Ex_k ("exactly k solutions"), Inf, Fin and the counting function are all decidable, uniformly.

## C. Infinitely many integer points in two unknowns, any degree

**Theorem C.** It is decidable, for f₁, …, f_s ∈ Z[x, y] of arbitrary degree, whether there are infinitely many common integer zeros.

*Proof.* As in B, reduce to a single Q-irreducible g. If g is not absolutely irreducible, its integer points lie in the intersection of two distinct conjugate components, which is finite. So assume g is absolutely irreducible, and compute the genus of the curve C : g = 0 and its places at infinity (Puiseux expansions, or a desingularisation over Q̄). By Siegel's theorem, C has infinitely many integer points only if its genus is 0 and it has at most two places at infinity. In the remaining case (genus 0, at most two places at infinity), D. Poulakis and E. Voskos, *Solving genus zero Diophantine equations with at most two infinite valuations*, J. Symbolic Comput. 33 (2002), give an algorithm that determines the integer points of C. It returns a finite list, or explicit infinite families coming from polynomial parametrisations (one place) or from Pell equations (two places conjugate over a real quadratic field). In particular it decides whether the set is infinite. ∎

We cite Poulakis–Voskos without having read it in full, and we use it only for the decision "finite or infinite". The cases have elementary outlines. A genus-0 curve with a smooth rational point has a rational parametrisation, and existence of such a point is decidable via the conic model and Hasse–Minkowski; with no such point there are no integer points. One place at infinity gives polynomial parametrisations x = p(t), y = q(t), where integrality bounds the denominator of t and is then a periodic condition. Two rational places give Laurent parametrisations with finitely many integral values. Two conjugate places give norm equations in a quadratic order, which are finite if the field is imaginary, and otherwise infinite as soon as one point exists, by multiplying by units congruent to 1 modulo the conductor of the integrality conditions. This outline is not a substitute for the cited proof.

**Contrast.** H10 for one equation of degree 4 in two unknowns over Z is open: it needs effective bounds for integer points on genus-3 plane quartics. Inf is nevertheless decidable at every degree in two unknowns. So at v = 2 the counting predicate Inf is strictly better understood than existence. Siegel's ineffective finiteness is enough for Inf, while Ex_k and existence need effectivity.

## D. The counting ladder at two unknowns

Let P(a; x, y) ∈ Z[a, x, y] and I(P) = {a ∈ Z : P(a; x, y) = 0 has infinitely many integer solutions}.

**Theorem D.** I(P) is computable uniformly in P. Consequently:
- "I(P) finite" (∃b ∀a, |a| > b → a ∉ I(P)) is Σ₂;
- "I(P) cofinite" is Σ₂;
- "I(P) computable", "c.e.", "co-c.e." and "Δ₂" always hold;
- "I(P) immune" never holds.

In contrast, RosserReductionsAndTheSigmaFourCountingRung (B1, B2) and InfiniteFibreSetsComputabilityAndCofiniteFibresOverOrders (A2, A3) show that over Z, under finite-fold representations, these properties are Σ₄-complete ("finite", "computable"), Π₄-complete ("immune") and Σ₃-complete ("cofinite", N-parameters) for families with sufficiently many unknowns. So the least number of unknowns v₄ at which "I(P) finite" is Σ₄-complete over Z satisfies 3 ≤ v₄. The upper bound is finite under finite-fold representations, and its value is open.

*Proof.* For each a, Theorem C decides a ∈ I(P). The quantifier counts follow. ∎

If P has degree ≤ 3 in (x, y), Theorem B even makes the count function a ↦ N(a) computable. So every property of the fibre-count sequence that is arithmetical in the sequence drops by the full Σ₂ of fibre counting.

## Questions that remain open

1. Effective eventual periodicity in Bogart–Goodrick–Woods, stated as a theorem. That would make A2 and A3 unconditional.
2. r*_N and r*_Z: are systems linear in all but two unknowns, with polynomial coefficients in those two, decidable? Over Z this asks about simultaneous divisibilities g(j₁, j₂) | n(j₁, j₂) among values of two-variable polynomials.
3. The exact letter-count threshold (now in {2, …, 10}), using two-variable equations beyond the commuting gadgets.
4. Ex_k and H10 at (4, 2) over Z (effective Siegel for quartics).
5. Is "I(P) finite" decidable for one-parameter families in two unknowns? Generic genus ≥ 1 makes I(P) finite and computable. The generic-genus-0 case needs a uniform version of Theorem C.
6. v₄ and the analogous least number of unknowns for "Inf is not c.e." over Z (at least 3 by Theorem C).

## Credits

M. Bogart, J. Goodrick, K. Woods (parametric Presburger arithmetic, arXiv 1608.08520) and M. Bogart, J. Goodrick, D. Nguyen, K. Woods (arXiv 1802.00974); D. C. Cooper (Presburger quantifier elimination); I. Heger and H. J. S. Smith (integer linear systems); C. L. Siegel (integral points on curves); A. Baker (effective Thue, 1968); A. Baker and J. Coates (genus 1, 1970); D. Poulakis and E. Voskos (genus 0 with at most two infinite valuations, 2002); J.-L. Lagrange and C. F. Gauss (binary quadratic forms); F. Grunewald and D. Segal; Yu. Matiyasevich and J. P. Jones (9 unknowns over N); Z.-W. Sun (11 unknowns over Z); R. C. Lyndon and M.-P. Schützenberger (commuting words). Earlier packages, cited by name: OneVariableWordEquationsInLogspaceAndTenVariableLetterCountUndecidability, GeneralPositionProductSystemsAndLinearForallExists, RosserReductionsAndTheSigmaFourCountingRung, InfiniteFibreSetsComputabilityAndCofiniteFibresOverOrders, SolvabilityProbabilitiesAndStrongReducibilities, ArithmeticalLevelsAboveHilbertTenth, SolvabilityProbabilitiesAreNotRandom, FineGrainedUndecidabilityICollapseTheorem.

Authored by AI; not verified by humans.
