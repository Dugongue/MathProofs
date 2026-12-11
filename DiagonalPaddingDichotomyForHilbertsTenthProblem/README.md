# Diagonal padding dichotomy for Hilbert's tenth problem

**Summary.** Fix a diagonal form D = a_1x_1^k + … + a_sx_s^k with nonzero integer coefficients, and let Pad(D) be the class of Diophantine equations P(y) + D(x) = 0, where P ∈ ℤ[y_1,…,y_m] is arbitrary (any m) and the variables x are new. We prove a dichotomy. If D represents every nonzero element of ℝ and of every ℚ_p, and s ≥ 2k+1, then Hilbert's tenth problem restricted to Pad(D) is decidable: P(y) + D(x) = 0 has an integer solution if and only if it has a ℤ_p-solution for each prime p in an explicit finite set S(D). Otherwise Hilbert's tenth problem restricted to Pad(D) is Σ⁰₁-complete. Which case occurs is decidable from (k, a_1,…,a_s). The decidable half rests on Hypothesis K* for k-th powers, which Davidson and Wooley (Hexagon 2612.01182) derive from the weak Bombieri–Lang conjecture; we use the qualitative Bombieri–Lang theorem announced by Alpöge et al., as in Hexagon 2612.01182. It is unconditional for k = 2 and for s ≥ min(2^k, k(k+1)) + 1. The undecidable half is unconditional for every s. Two special cases: integral solvability of every single diagonal equation a_1x_1^k + … + a_sx_s^k = n with s ≥ 2k+1 is decidable for all signs and all n, and so is the question whether D represents every integer.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Integral Hasse principle: for k ≥ 2, s ≥ 2k+1, D indefinite (or k odd), and every n ∈ ℤ: n ∈ D(ℤ^s) iff n ∈ D(ℤ_p^s) for all p ∈ S(D). S(D) is explicit: the primes dividing k·a_1⋯a_s together with the primes p ≤ p_1(k,s). | PROVED (k = 2 and s ≥ min(2^k, k(k+1))+1 unconditionally; k ≥ 3, s ≥ 2k+1 via the announced Bombieri–Lang theorem through Hexagon 2612.01182) |
| 2 | Dichotomy (a): if D is universal over ℝ and over every ℚ_p and s ≥ 2k+1, then H10 on Pad(D) is decidable; P(y)+D(x)=0 is solvable over ℤ iff it is solvable over ℤ_p for every p ∈ S(D). | PROVED (same inputs as 1) |
| 3 | Dichotomy (b): if D fails to be universal over ℝ or over some ℚ_p, then H10 ≤₁ Pad(D); Pad(D) is Σ⁰₁-complete. Any k, any s. | PROVED, unconditional |
| 4 | The case distinction is decidable. D is universal over ℚ_p for every p ∤ k·a_1⋯a_s with s > k, and over ℝ iff k is odd or the a_i have both signs. | PROVED, unconditional |
| 5 | Corollaries: decidability of a_1x_1^k+…+a_sx_s^k = n over ℤ (s ≥ 2k+1, any signs, any n); decidability of "D represents every integer"; for D in case (a) and any universal polynomial U(y,t), the set {t : ∃y,x U(y,t)+D(x)=0} is computable. | PROVED (inputs of 1) |
| 6 | Pad(x³+y³+z³) lies in case (a) by local data but has s = 3 < 7; its decidability contains the three-cubes problem. | OPEN |

Status line: written proof, not independently audited.

## How the dichotomy works
- Case (b) is a three-line encoding: if c is a ℚ_p-class not represented by D, then D(x) − c·P(y)^k = 0 forces P(y) = 0 and x = 0. For definite D with k even, D(x) + P(y)^k = 0 does the same.
- Case (a): universality over ℚ_p makes D(ℤ_p^s) contain p^Nℤ_p, so D(ℤ_p^s) is open. The integral Hasse principle (1) turns integral solvability into an open p-adic condition on y at finitely many primes. Strong approximation for affine space then reduces to local solvability.
- (1) is the circle method for one diagonal equation with the minor arcs controlled by Hypothesis K*. The count is localized near a real zero with all coordinates nonzero, so every counted point is nonsingular, and the singular series is bounded below uniformly in n outside S(D).

## Open questions
1. Number fields: the same dichotomy over 𝒪_K, using the number-field critical moment of Hexagon 2612.01183. Units make the integral count delicate.
2. The range 2k+1 > s: is Pad(D) decidable for some everywhere-universal D with s ≤ 2k? Pad(x³+y³+z³) is the first test and contains the three-cubes problem.
3. Systems: a padding dichotomy for blocks of several diagonal equations in general position (see the companion package DiagonalSystemsInGeneralPositionAreDecidable).
4. Complexity: for D in case (a), the decision procedure needs ℤ_p-solvability only at p ∈ S(D), which requires factoring k·a_1⋯a_s. Is the problem polynomial-time equivalent to factoring?

## Credits
- M. Davidson and T. D. Wooley, *Bombieri–Lang, Hypothesis K\*, and Waring's problem*, Hexagon 2612.01182 (Theorem 4.3, the critical moment with arbitrary coefficients; its footnote checks that the announced Bombieri–Lang statement implies weak Bombieri–Lang over ℚ).
- M. Davidson and T. D. Wooley, *Bombieri–Lang, Hypothesis K\*, and Waring's problem over number fields*, Hexagon 2612.01183 (open question 1).
- L. Alpöge and a collaborator, announced qualitative Bombieri–Lang theorem, used as in Hexagon 2612.01182.
- Classical inputs: Weyl's inequality, Hua's lemma, the major-arc analysis and Lemma 4.4 on S(p^t,a) in R. C. Vaughan, *The Hardy–Littlewood method*; the Vinogradov mean value theorem of Bourgain, Demeter and Guth; Davenport–Lewis on p-adic zeros of diagonal forms; decidability of the theory of ℚ_p (Ax–Kochen, Ershov).
- Undecidability of H10 over ℤ: Matiyasevich, building on Davis, Putnam and Robinson.
