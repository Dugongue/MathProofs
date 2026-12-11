# p-adic multiple reachability meets the four exponentials conjecture

Status: informal, not independently audited. Theorems A, B and C are proved in full in `Proof.md`. Nothing here uses the announced effective Subspace theorem. Corollary A.2 is proved modulo the p-adic Four Exponentials Conjecture, which is a named open conjecture.

## The question

D. Goel (Hexagon 2612.00955) decides multiple reachability for diagonalizable rational matrices acting on ℝ^d when the moduli of the eigenvalues generate a group of rank ≤ 1, and also when the spectrum is real and that rank is ≤ 2. The obstruction he records at rank 3 is transcendence: the method would need information on two ratios of logarithms, of the kind the Four Exponentials Conjecture gives (his Section 8).

Here we ask the same question over ℚ_p. Let M ∈ ℚ^{d×d}, and let S, T_1, …, T_m ⊆ ℚ_p^d be p-adic semialgebraic sets, that is, sets definable in the ring language over ℚ_p (Macintyre). Times are n ∈ ℕ as before. The problems p-OMR_m, p-MR_m and p-MR_∞ are defined as in Goel's Problem 1.

Over ℚ_p the moduli |λ|_p of the eigenvalues always generate a subgroup of p^ℤ, so the p-adic modulus rank is at most 1 for every matrix. One might expect the p-adic problem to be easier. It is harder. In the real case, rotation orbits are dense in a torus whose dimension is the number of independent angles, and density settles every open condition. In the p-adic case, the closure of the orbit u^ℤ of a unit is u^{ℤ_p}, a one-parameter analytic group, whatever the number of coordinates. Open conditions then test where a p-adic analytic curve passes, and that is a transcendence question already in dimension 2.

## Definitions

Let p be odd. Every u ∈ ℤ_p^× factors as u = ω(u)⟨u⟩ with ω(u)^{p−1} = 1 and ⟨u⟩ ∈ 1 + pℤ_p. Put log_p u := log⟨u⟩ ∈ pℤ_p. For M diagonalizable over ℚ_p with all eigenvalues λ_1, …, λ_d in ℤ_p^× (the p-adic *unit spectrum* case), the **p-adic log rank** is

  r_p(M) := dim_ℚ span_ℚ {log_p λ_1, …, log_p λ_d}.

## Main results

**Theorem A (four exponentials barrier in dimension 2, one visit, one point).** Let p be odd. Let u_1, u_2, a, b be rational numbers in 1 + pℤ_p with v_p(u_1 − 1) = v_p(u_2 − 1) = 1. Let M = diag(u_1, u_2), let S = {(1, 1)}, and let

  T_{a,b} = {(y_1, y_2) ∈ ℚ_p^2 : |y_1 − a|_p < |y_2 − b|_p},

an open p-adic semialgebraic set. Then for every m ≥ 1, and for m = ∞, the orbit of (1, 1) visits T_{a,b} at least m times if and only if

  Δ(u_1, u_2, a, b) := log_p a · log_p u_2 − log_p b · log_p u_1 ≠ 0.

So, on this family, p-MR_1 (the p-adic semialgebraic orbit problem from a single point), every p-MR_m and p-MR_∞ are all the same problem: deciding whether a 2 × 2 determinant of p-adic logarithms of rational numbers vanishes.

**Corollary A.1.** Deciding p-MR_1 for diagonal 2 × 2 rational matrices, singleton sources and open targets is at least as hard as deciding Δ = 0 on all quadruples above. The nonvanishing set {Δ ≠ 0} is computably enumerable. No algorithm for the vanishing set is known.

**Corollary A.2 (proved modulo the p-adic Four Exponentials Conjecture).** If the p-adic Four Exponentials Conjecture holds, then Δ = 0 exactly when there are integers (r, s) ≠ (0, 0) with a^r = u_1^s and b^r = u_2^s, or with a^r b^s = 1 and u_1^r u_2^s = 1. This condition is decidable by factoring, so the family is decidable. The natural algorithm (test the multiplicative relations, otherwise compute Δ to increasing precision until it is seen to be nonzero) is correct exactly when the conjecture holds on this family. Any family member on which the algorithm fails to halt is a counterexample to the conjecture.

**Theorem B (unconditional decidability at log rank ≤ 1).** Let p be odd, and let M ∈ ℚ^{d×d} be diagonalizable over ℚ_p with all eigenvalues in ℤ_p^× and r_p(M) ≤ 1. Then p-OMR_m and p-MR_m are decidable for every m ≥ 1, and p-MR_∞ is decidable, for all p-adic semialgebraic S, T_1, …, T_m. The proof uses no announced statement. The only arithmetic input is an elementary, effective description of the solutions of exponential equations in one algebraic base (Lemma 2 of `Proof.md`, from Liouville's inequality and Kronecker's theorem).

**Theorem C (infinitely many visits, unit spectrum, log rank ≤ 1).** Under the hypotheses of Theorem B, some point of S visits T infinitely often if and only if, for some residue class s modulo an explicit period L, the set {τ ∈ U : (τ^{e_i} (M^s y)_i)_i ∈ T} has nonempty interior for some y ∈ S. This is a first-order condition over ℚ_p. It is the p-adic analogue of Goel's Proposition 7.1.

## The dichotomy changes over ℚ_p

| | real (Goel; Almagor–Ouaknine–Worrell; Karimov–Kelmendi–Ouaknine–Worrell) | p-adic (this package) |
|---|---|---|
| modulus rank | stratifies the problem; rank ≤ 1 decidable, real rank 2 decidable, rank 3 open | always ≤ 1, so it carries no information |
| orbit closure of the unit/rotation part | torus of dimension = number of independent angles; density | one-parameter group u^{ℤ_p}; no density |
| point source, m = 1, d = 2 | decidable (Almagor–Ouaknine–Worrell, d ≤ 3) | Theorem A: equivalent on a family to vanishing of 2×2 p-adic log determinants |
| first transcendence wall | modulus rank 3 (two ratios of real logarithms; Goel §8) | p-adic log rank 2 (one 2×2 determinant) |
| unit spectrum, log/angle rank ≤ 1 | decidable for every m under announced effective Subspace (Goel Thm 1.1) | decidable for every m, unconditionally (Theorem B) |

## Prior art and credits

- D. Goel, Hexagon 2612.00955 (Theorems 1.1–1.3, Lemma 4.1, Lemma 5.1, Propositions 5.2 and 7.1, Question 8.1). The recursion in Theorem B follows the k = 0 branch of his Proposition 5.2. The reduction to residue classes is his Lemma 4.1.
- T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell, arXiv 2403.06515 (multiple reachability). S. Almagor, J. Ouaknine, J. Worrell, STACS 2019 (semialgebraic orbit problem in d ≤ 3).
- A. Macintyre (1976), quantifier elimination for ℚ_p. J. Ax–S. Kochen, Yu. Ershov, decidability of Th(ℚ_p). P. Scowcroft–L. van den Dries (1988), dimension theory of p-adic semialgebraic sets. All cited by name, not opened.
- p-adic Four Exponentials Conjecture and the p-adic Six Exponentials Theorem: M. Waldschmidt, *Diophantine Approximation on Linear Algebraic Groups* (2000). Cited by name, not opened.
- Standard p-adic analysis (log and exp are inverse isometries between 1 + pℤ_p and pℤ_p for odd p): A. Robert, *A Course in p-adic Analysis*. Cited by name, not opened.
- We found no earlier treatment of multiple reachability, or of the semialgebraic orbit problem, over ℚ_p. The search was limited (web search, KKOW, Goel).

## Open questions

1. **Upper bound in dimension 2.** Is p-MR_1 for every diagonal 2 × 2 unit-spectrum matrix and all p-adic semialgebraic data decidable under the p-adic Four Exponentials Conjecture alone? Tangency events between the analytic orbit curve and algebraic boundary curves look like they need p-adic Schanuel. We conjecture that p-adic Schanuel suffices for all diagonalizable M with unit spectrum.
2. **Non-unit spectrum.** If some eigenvalue has positive valuation, a single valuation "scale" appears, mixed with the unit parts. Conjecture: for r_p ≤ 1 the problem stays decidable. The p-adic analogue of Goel's Proposition 5.2 should work with a p-adic lower bound for sums of S-units in a group of rank 2 (p and w). Unconditional effectivity for that rank-2 group is unclear.
3. **p = 2**: the same results should hold with 1 + 4ℤ_2 in place of 1 + pℤ_p. Not written out.
4. Is there a family on which p-MR_m is equivalent to the full p-adic Four Exponentials Conjecture? Here we use one 2 × 2 determinant with rational entries in the log arguments.
