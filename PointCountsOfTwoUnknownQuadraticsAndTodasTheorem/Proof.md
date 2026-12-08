# Counting natural points on αx² + βy = γ is #P-complete, and Toda's theorem in Diophantine form

## 0. Results

For β, ν ∈ N put

 N(β, ν) = #{(x, z) ∈ N² : x² + βz = ν}.

The set is finite (x ≤ √ν, and z is determined by x). Manders and Adleman (1978) proved that deciding N(β, ν) > 0 (more generally, solvability of αx² + βy = γ in natural numbers) is NP-complete.

- **Theorem 1.** There is a polynomial-time map φ ↦ (β_φ, ν_φ) from 3-CNF formulas such that N(β_φ, ν_φ) equals the number of satisfying assignments of φ. The bijection between solutions and assignments is polynomial-time in both directions. So x ↦ N(β, ν) is #P-complete under parsimonious reductions.
- **Corollary 2 (Toda's theorem in Diophantine form).** For every language L in the polynomial hierarchy there are polynomial-time functions f and g such that x ∈ L ⟺ g(x, N(f(x))) = 1. One query to the number of natural points of one fixed two-unknown quadratic shape decides PH.
- **Corollary 3.** Parity, residues mod k, thresholds and differences of N give ⊕P-, Mod_kP-, PP- and C₌P-complete problems, and GapP is the set of differences N(f₁(x)) − N(f₂(x)).
- **Theorem 4 (shape threshold).** For fixed-shape families with parameters in the coefficients, counting natural points (globally, or in a box given in binary) is in FP when the shape has one unknown or total degree 1 in the unknowns (any fixed number of unknowns). The shape {x², z, 1} with two unknowns and degree 2 is #P-complete. The threshold is sharp in both coordinates.
- **Theorem 5 (two places at infinity).** For α, μ ∈ N, #{(u, v) ∈ N² : (α − u)v = μ} = #{d | μ : d ≤ α}. Computing it is #P-hard under Las Vegas polynomial-time Turing reductions, even when the factorisation of μ is part of the input.
- **Table 6 (fibre type versus counts, two unknowns over N).**

| generic fibre | example | counts |
|---|---|---|
| genus 0, one place at infinity | x² + βz = ν | #P-complete, parsimonious, deterministic (Thm 1) |
| genus 0, two places at infinity | (α − u)v = μ | #P-hard, Las Vegas Turing (Thm 5) |
| genus 1 | — | OPEN |
| genus ≥ 2 (all fibres) | — | bounded by a constant c(U): PROVED from announced UniformMordellCountSharp and MordellPlaneCurves (package GenusTwoFibresBoundedAmbiguity) |

Theorem 1 does not use the parsimonious Diophantine representation of NP sets (package ParsimoniousDiophantineRepresentationsOfNP). Its reduction is a direct and elementary chain: 3-SAT → subset sum → one quadratic congruence in a window.

## 1. Subset sum, parsimoniously

**Lemma 1.1 (KNOWN construction; the parsimony check is ours).** Let φ have variables v₁, …, v_n and clauses C₁, …, C_k, each on three distinct variables. Write numbers in base B (B = 10 suffices; below we take B divisible by 3) with digit positions 1, …, n + k.
- t_i has digit 1 at position i and digit 1 at position n + j for every clause C_j containing the literal v_i.
- f_i is the same with the literal ¬v_i.
- For each clause j: g_j = B^{n+j} and h_j = 2B^{n+j}.
- Target T: digit 1 at positions 1..n and digit 4 at positions n+1..n+k.

Every column sums to at most 6 < B, so no carries occur. A subset with sum T picks exactly one of t_i, f_i (an assignment). In clause column j, the number ℓ ∈ {0,1,2,3} of true literals plus the slack contributed by a subset of {g_j, h_j} must equal 4. The four subsets of {g_j, h_j} give slacks 0, 1, 2, 3, each exactly once. So ℓ ≥ 1, and the slack subset is unique. Hence subsets with sum T are in bijection with satisfying assignments.

**Signed form.** For items c₁, …, c_m with sum C, the map S ↦ ε, with ε_i = 1 for i ∈ S and −1 otherwise, sends {S : Σ_S c_i = T} bijectively onto {ε ∈ {±1}^m : Σ ε_i c_i = s}, where s = 2T − C.

**Making s a unit mod 3.** Take B = 9 (column sums are at most 6). Add one forced item c₀ = B^{n+k+1} + 1 and use the target T + c₀. No other item touches position 0 or position n + k + 1, so c₀ is always chosen and the count does not change. Every other item, and T, is a sum of positive powers of B, hence ≡ 0 mod 3. So s = 2(T + c₀) − (C_old + c₀) = 2T − C_old + c₀ ≡ 1 mod 3. In particular s ≠ 0.

Let C* = Σ_i c_i (now including c₀). Then |Σ ε_i c_i| ≤ C* and |s| ≤ C*.

## 2. One quadratic congruence in a window (Theorem 1)

**Data.**
- q = 3^e with q > 2C*.
- p₁, …, p_m: the first m primes ≥ 5, found by sieving. Prime powers P_i = p_i^{λ_i} with P_i > 16mq.
- K = ∏ P_i, K_i = K/P_i, b = qK.
- For each i, r_i ∈ [1, 2q) with r_i ≡ c_i K_i^{−1} (mod q) and p_i ∤ r_i. Take the least positive residue r, or r + q if p_i | r; they cannot both be divisible by p_i, since p_i ∤ q. (Also r ≠ 0, since 0 < c_i < q.)
- θ_i = K_i r_i, H = Σ_i θ_i.

**Properties.**
- θ_i ≡ 0 mod P_j for j ≠ i.
- θ_i ≢ 0 mod p_i.
- θ_i ≡ c_i mod q.
- H < Σ_i 2qK/P_i < K/8.

Choose a ∈ [0, b) with a ≡ H² mod K and a ≡ s² mod q (CRT). Choose ν as the least integer ≥ H² with ν ≡ a mod b. Then ν < H² + b < (K − H)², because (K − H)² − H² = K(K − 2H) > 3K²/4 > qK. Set β = b.

**Claim.** The solutions (x, z) ∈ N² of x² + βz = ν are in bijection with {ε : Σ ε_i c_i = s}.

*Proof.* A solution is the same as an integer x with 0 ≤ x ≤ √ν and x² ≡ a (mod b); then z = (ν − x²)/b is a natural number. Note √ν < K − H.

(i) *Every solution is a signed sum.* Let 0 ≤ x < K − H with x² ≡ a mod b. Modulo P_i (odd prime power) we have x² ≡ H² ≡ θ_i² with p_i ∤ θ_i. The unit group mod P_i is cyclic, so x ≡ ε_i θ_i mod P_i for a unique sign ε_i. Put y_ε = Σ ε_i θ_i. Then y_ε ≡ x mod K and |y_ε| ≤ H, so −K < −H < x − y_ε < K. Hence x = y_ε.

(ii) *The sign vector solves the signed subset sum, up to a global sign.* Modulo q = 3^e we have x² ≡ s² and 3 ∤ s, so x ≡ ±s mod q. Also x = y_ε ≡ Σ ε_i c_i mod q. Since |Σ ε_i c_i ∓ s| ≤ 2C* < q, we get Σ ε_i c_i = s or Σ ε_i c_i = −s.

(iii) *Converse.* If Σ ε_i c_i = ±s, then y_ε ≡ ±θ_i ≡ ±H mod P_i for each i, so y_ε² ≡ H² mod K. Also y_ε² ≡ s² mod q. So y_ε² ≡ a mod b, and |y_ε| ≤ H ≤ √ν.

(iv) *Counting.* ε ↦ −ε swaps the two signs of s and sends y_ε to −y_ε. Moreover y_ε ≢ 0 (it is ≡ ±s ≢ 0 mod 3). So each pair {ε, −ε} with Σ ε_i c_i = ±s contributes exactly one solution x = |y_ε|, and exactly one member of the pair has Σ ε_i c_i = s (because s ≠ −s). The bijection is x ↦ (the member of {ε(x), −ε(x)} with sum s), where ε(x) is read off from x mod P_i. Its inverse is ε ↦ |y_ε|. ∎

**Sizes.** Every number has O(L + m log m) bits, where L = n + k + 2 is the number of base-B digits. The reduction is deterministic: it uses only small primes (sieve) and powers. Composing with Lemma 1.1 proves Theorem 1. Membership in #P is clear, since x has at most ℓ(ν) bits.

*Remark (why prime powers).* A version with large primes p_i and a large prime q would need a deterministic way to find primes of a prescribed bit length, which is not known. Odd prime powers of small primes have the same ± square-root structure on units, which is all that (i) and (ii) use.

## 3. Corollaries

**Corollary 2.** Toda (1991) proved PH ⊆ P^{#P[1]}, with one query to #SAT. Replace the query φ by (β_φ, ν_φ) (Theorem 1). ∎

**Corollary 3.** By parsimony:
- φ ↦ N(β_φ, ν_φ) mod 2 is ⊕P-complete, and mod k is Mod_kP-complete.
- N ≥ t is PP-complete.
- For GapP, take two instances.

These are restatements through Theorem 1 of the standard completeness results (Valiant 1979; Papadimitriou–Zachos 1983; Fenner–Fortnow–Kurtz 1994). Since PH ⊆ BPP^{⊕P} (Toda), the parity of the number of natural points of x² + βz = ν is already PH-hard under randomized reductions.

**A fixed polynomial.** Let G(x, u, z, v) = x² + uz − v. Counting zeros of G in boxes ∏[a_i, b_i] given in binary, with degenerate sides allowed, is #P-complete: take u ∈ [β, β], v ∈ [ν, ν], x, z ∈ [0, ν]. See the companion package SharpPHardBoxCountsInsideTheCircleMethodRange for the homogeneous nonsingular version in five variables.

## 4. The shape threshold (Theorem 4)

A *shape* is a polynomial F(p̄; ȳ) ∈ Z[p̄, ȳ] in parameters p̄ and m unknowns ȳ. The counting problem takes p̄ (and, in the box version, box bounds) in binary and outputs #{ȳ ∈ N^m : F(p̄, ȳ) = 0} (or the count in the box; "∞" is allowed as an output).

- **One unknown (m = 1), any degree.** If F(p̄, ·) ≢ 0, it has at most deg_y F roots, and the integer roots of an integer univariate polynomial are found in polynomial time (factor over Q by Lenstra–Lenstra–Lovász and read off the linear factors). If F(p̄, ·) ≡ 0, the count is the size of the box (or ∞). FP.
- **Degree 1 in ȳ, m fixed.** The set is the lattice points of a rational polyhedron of fixed dimension (or a box section of it). Barvinok (1994) counts them in polynomial time, and boundedness is decided by linear programming. FP.
- **m = 2, degree 2.** Theorem 1, with shape x² + βz − ν.

So the least (unknowns, degree) admitting a #P-complete fixed shape is (2, 2), and it cannot be lowered in either coordinate.

*Remark (fixed polynomials without parameters).* For a single fixed plane curve, counting integer points in a box given in binary is in FP:
- components with finitely many integer points (Siegel) contribute a fixed finite list;
- genus-0 components with one place at infinity have integer points given by finitely many arithmetic progressions of a rational parameter, cut by finitely many real intervals;
- genus-0 components with two places at infinity have integer points in finitely many orbits of a rank-≤1 unit group, so a box of B bits contains O(B) of them.

This uses the classical structure of integral points on rational curves and is only sketched here. With degenerate boxes, G = x² + uz − v (four variables) is #P-complete. Three variables, i.e. a one-parameter family of plane curves such as x² + 1 = py counted in a window, is OPEN.

## 5. Two places at infinity (Theorem 5)

**Identity.** If (u, v) ∈ N² and (α − u)v = μ > 0, then d = α − u is a divisor of μ in [1, α], and conversely. So the count is D(α) := #{d | μ : d ≤ α}.

**Reduction.** Start from #Knapsack: count S ⊆ [m] with Σ_S c_i ≤ s, where 1 ≤ c_i < 2^L. It is #P-hard under Turing reductions, since exact subset sum (Lemma 1.1) is K(s) − K(s − 1).

Put η = 2^{−L} and choose A (a real number with polynomially many bits) with:
- A > 2m + 2;
- e^{0.475A} ≥ 8m·2^L;
- A large enough for the prime-gap theorem below.

For each i, pick distinct primes p_i with log p_i ∈ [A + c_iη, A + c_iη + η/(4m)].

*Existence and sampling.* The interval [X, X e^{η/(4m)}] with X = e^{A + c_iη} has length at least Xη/(4m) ≥ X^{0.525}. By Baker–Harman–Pintz (2001) it contains ≫ X^{0.525}/log X primes for X ≥ X₀. Random sampling with a deterministic primality test (Agrawal–Kayal–Saxena) finds m distinct ones in expected polynomial time, and every output is certified. (X₀ is a fixed constant; finitely many small instances are solved by brute force.)

Put μ = ∏ p_i. Its divisors correspond to subsets S, with

 log d_S = |S|A + η Σ_S c_i + δ_S, 0 ≤ δ_S ≤ η/4.

For 0 ≤ k ≤ m:

 #{S : |S| = k, Σ_S c_i ≤ s} = D(e^{kA + η(s + 1/2)}) − D(e^{kA − A/2}).

*Check.*
- Subsets with |S| < k have log d ≤ (k−1)A + m + 1/4 < kA − A/2.
- Subsets with |S| > k have log d ≥ (k+1)A > kA + η(s + 1/2), since ηs ≤ m.
- For |S| = k, log d ≤ kA + η(s + 1/2) iff Σ_S c_i ≤ s, because the c's are integers and δ ≤ η/4.

The divisor logarithms stay at distance ≥ η/4 from each threshold. So integer thresholds α with log α within η/8 of the real ones, computed numerically in polynomial time, give the same counts. Summing over k gives K(s) with 2(m + 1) queries. The factorisation of μ is known to the reduction, so hardness holds even with it given. ∎

The randomness is only in finding primes in short intervals. A deterministic version would follow from a deterministic polynomial-time construction of primes in [X, X + X^{0.525}], which is open.

## 6. Self-check

- **Quantifiers.** All parameters (q, P_i, K, ν) depend on the instance only. The window bound √ν < K − H is what makes x determined by its residues mod K. It is the only place where the natural-number constraint z ≥ 0 is used, and it is essential: over Z the same equation has infinitely many solutions.
- **N versus Z.** Everything is over natural numbers. Over Z, x² + βz = ν is a congruence condition with no window, and its solvability is in NP ∩ coNP. That is consistent with the A¹-fibre results of RationalCurveFibresOneVersusTwoPointsAtInfinity, which concern integer unknowns.
- **Encoding.** Inputs are in binary, and every constructed number has polynomially many bits.
- **Deterministic versus randomized.** Theorem 1 is deterministic and parsimonious. Theorem 5 is a Las Vegas Turing reduction.
- **Weakest step.** In Theorem 1, the sign bookkeeping of (iv), which needs s ≠ 0 and y_ε ≠ 0; both follow from s ≢ 0 mod 3. In Theorem 5, the use of the Baker–Harman–Pintz lower bound for the number of primes (not only their existence) in [x, x + x^{0.525}]. In Remark §4, the structure of integral points on rational curves, which is sketched.
