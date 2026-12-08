# NP-hardness with one parameter, or with one product

Written proof, not independently audited.

## 0. Questions and answers

1. *One-parameter families.* Is there a fixed-shape family U(x, ȳ) with a single parameter x whose set S_U = {x : ∃ ȳ ∈ Z^m, U(x, ȳ) = 0} is NP-hard? Earlier hardness examples used two or three parameters. Answer: yes, trivially in general, by an injective polynomial decoding of several parameters from one; the content is in the *dimensions*. Value sets of explicit polynomials in 3 variables (Las Vegas) and 6 variables (deterministic) are NP-complete; value sets of univariate polynomials are in P; two variables is open.
2. *Product systems.* H_n: a linear system over Z plus n constraints l·l' = l'' (l, l', l'' integer affine forms in the unknowns), all given in binary; is there an integer solution? H_2 is decidable and H_n is undecidable for large n. Answer for feasibility: H_0 ∈ P, and already H_1 is NP-complete under Las Vegas reductions; with a bound on the unknowns, H_1 is NP-complete deterministically; H_4 is NP-hard deterministically.

Reductions are polynomial-time many-one, or Las Vegas (expected polynomial time, never wrong) where stated.

## 1. Injective polynomial decoding

Let π(u, v) = ((u + v)² + u + 3v)/2, Cantor's pairing, a bijection N² → N, and g(a) = 2a² + a.

**Lemma 1.1.** g maps Z injectively into N, and H_2(a, b) := π(g(a), g(b)) and H_3(a, b, c) := π(g(a), π(g(b), g(c))) are injective integer-valued polynomials Z² → N and Z³ → N, of degrees 4 and 8. Inverting them on their images is polynomial-time.

*Proof.* g(a) = a(2a + 1) ≥ 0 for a ∈ Z (both factors have the same sign or a = 0). If g(a) = g(b) then (a − b)(2(a + b) + 1) = 0 and the second factor is odd, so a = b. Injectivity of H_2, H_3 follows from that of π on N². Inversion: invert π by solving a quadratic (integer square root), then invert g likewise. ∎

**Corollary 1.2 (PROVED).** For every fixed-shape family U(a_1, …, a_k; ȳ) there is a one-parameter family U'(x; a_1, …, a_k, ȳ) := {x = H_k(a_1, …, a_k), U(a, ȳ) = 0} (H_k the iterated decoding) with S_{U'} = H_k(S_U), and S_U ≤ S_{U'} by a ↦ H_k(a). Conversely S_{U'} ≤ S_U by decoding. So one parameter is never a restriction on complexity as such; the question that remains is how small the fibres and the total space can be.

## 2. Value sets of polynomials

**Theorem 2.1 (PROVED, deterministic).** Let

 P_6(a, b, x, w_1, w_2, w_3) := H_3(a, b, a x² + b(T(w_1) + T(w_2) + T(w_3))),

where T(w) = w(w + 1)/2. Then P_6 is an integer-valued polynomial in 6 variables and its value set P_6(Z^6) ⊂ N is NP-complete.

*Proof.* P_6(Z^6) = {H_3(α, β, γ) : (α, β, γ) ∈ S'}, S' = {(α, β, γ) : ∃ x, w̄ with αx² + βΣT(w_i) = γ}, by injectivity. *Hardness:* Manders–Adleman (1978): given α, β, γ > 0, deciding ∃ x, y ∈ N with αx² + βy = γ is NP-complete. By Gauss every y ≥ 0 is a sum of three triangular numbers and T(w) ≥ 0 on Z (T(−w−1) = T(w)), so (α, β, γ) is a yes-instance iff (α, β, γ) ∈ S', iff H_3(α, β, γ) ∈ P_6(Z^6). *Membership:* given X, decode (α, β, γ) or reject. If αβ ≠ 0, the equation 2αx² + βΣ(w_i² + w_i) = 2γ has nonsingular quadratic part in 4 variables, so by Dietmann (2003) a solution, if any, has polynomial height. If α = 0 or β = 0 the problem is a sum of three triangular numbers or a single square, decidable in polynomial time. ∎

**Theorem 2.2 (PROVED; Las Vegas, unconditional).** P_3(b, v, w) := H_2(b, (bv + 2)w) = π(g(b), g((bv + 2)w)) is a polynomial of degree 12 in 3 variables whose value set is in NP and NP-hard under Las Vegas reductions.

*Proof.* P_3(Z³) = {H_2(β, α) : α has a divisor ≡ 2 (mod β), or α = 0} (β = 0 reads: α ∈ 2Z). Membership: decode, then guess the divisor. Hardness: the two-parameter family (bv + 2)w = a is NP-hard under Las Vegas reductions (package PellTypeConicFamiliesAreNPHard, Proposition 2: SUBSET SUM with target made prime to 6, primes p_i ≡ 2^{m w_i} mod 3^k from Gallagher's theorem); compose with (a, b) ↦ H_2(b, a). ∎

**Proposition 2.3 (PROVED).** For univariate P ∈ Q[t] integer-valued, P(Z) ∈ P.

*Proof.* Decide whether P(t) − X has an integer root: rational root finding for a fixed-degree polynomial with coefficients of O(log X) bits is polynomial. ∎

**Corollary 2.4 (dimension count).**
- The least m such that some integer-valued polynomial in m variables has an NP-hard value set is 2 or 3 (3 suffices under Las Vegas reductions, unconditionally; 6 suffices deterministically).
- One-parameter fixed-shape families: an NP-hard one exists with fibres of dimension 2 (Theorem 2.2: unknowns b, v, w, one equation x = P_3), whose essential total space (Zariski closure of all integer solutions (x, b, v, w)) is the graph of P_3, of dimension 3.
- Together with the known fact that an essential total space of dimension ≤ 1 forces membership in P (package CurveLikeDiophantineSetsAreInP, from Siegel's theorem), the only open dimension is 2: one-parameter families with curve fibres, equivalently fixed affine surfaces whose integral points have NP-hard projection to a line, which include value sets of two-variable polynomials.

*Remark.* The fibre dimension 2 in Theorem 2.2 is 1 (the decoding curve π(g(b), g(a)) = x in the (b, a)-plane) plus 1 (the split-G_m curve (bv + 2)w = a). Cutting it to 1 would need the instance data (a, b) to lie on a curve, which the reduction does not allow: b must be a power of 3 and a a product of freely chosen primes.

## 3. Product systems: feasibility breaks at one product

**Theorem 3.1 (PROVED).** (a) H_0 ∈ P (Hermite or Smith normal form; Kannan–Bachem). (b) H_1 ∈ NP. (c) H_1 is NP-hard under Las Vegas reductions; hence NP-complete under them. (d) Bounded H_1 (bounds on designated unknowns given in binary) is NP-complete under deterministic reductions. (e) H_4 is NP-hard under deterministic reductions.

*Proof of (b).* Solve the linear system: the unknowns are z_0 + Mt, t ∈ Z^r, with polynomial-size z_0, M (or there is no solution). The product constraint becomes F(t) := A(t)B(t) − C(t) = 0 with A, B, C integer affine; let A_0, B_0, C_0 be their linear parts.
*Case 1: C_0 ∉ span_Q(A_0, B_0).* Take e ∈ Z^r (polynomial size) with A_0(e) = B_0(e) = 0 and g := C_0(e) ≠ 0. Then F(t + je) = F(t) − jg, so a solution exists iff g | F(t) for some t, which depends only on t mod g: the witness is t ∈ [0, |g|)^r.
*Case 2: C_0 = λA_0 + μB_0, A_0, B_0 independent.* F depends only on (s, u) = (A_0(t), B_0(t)), which ranges over a lattice coset in Z², and F = (s + α')(u + β') − γ' with rational constants. If γ' ≠ 0, then |s + α'| ≤ |γ'| times bounded denominators, so solutions have polynomial height. If γ' = 0, solutions lie on two lines: a linear problem, in P.
*Case 3: A_0, B_0 dependent.* Then C_0 is a multiple of the nonzero one among them (or all vanish), and F is a polynomial of degree ≤ 2 in one linear form s ranging over an arithmetic progression: find its rational roots and test them. ∎
*Proof of (c).* (bv + 2)w = a is the H_1 instance u − bv = 2, u·w = a; apply Proposition 2 of the companion package. ∎
*Proof of (d).* Manders–Adleman in the form "∃ x ∈ [1, c − 1] with x² ≡ a (mod b)" (NP-complete even given the factorisation of b) reduces, as in the earlier package (Theorem 4 of RationalCurveFibresOneVersusTwoPointsAtInfinity), to (y + h)² = a + bz with |y|, |z| ≤ B; as an H_1 instance: product (y + h)(y + h) = s, linear s − bz = a. ∎
*Proof of (e).* 2αx² + βΣ_{i=1}^3 (w_i² + w_i) = 2γ (α, β, γ > 0) is NP-complete by Manders–Adleman and Gauss (as in Theorem 2.1); as an H_4 instance: products x·x = s_0, w_i·(w_i + 1) = s_i, linear 2αs_0 + βΣ s_i = 2γ. ∎

**Corollary 3.2.** The thresholds differ by at least two: polynomial-time solvability fails at one product (unless NP ⊆ ZPP), while decidability survives to at least two products (and the least undecidable number of products is ≥ 3). The decidable class H_2 contains H_1 (add a trivial product) and also the families x² ± by² = a, so it is NP-hard under Las Vegas reductions; which strata of H_3 (free, ternary-fibre) contain NP-hard instances was not checked.

## 4. Self-check

- Theorem 2.1 uses only deterministic inputs (Manders–Adleman, Gauss, Dietmann). Theorem 2.2 and Theorem 3.1(c) use random prime sampling (Gallagher), not ERH.
- Integer-valued polynomials with denominator 2 (π, T) are used; multiplying by 2 gives polynomials in Z[...] whose value sets are 2·(the same set), with the same complexity.
- In Theorem 3.1(b), Case 1, the direction e changes only C, so every residue t with g | F(t) extends to a genuine solution t + (F(t)/g)e.
- Weakest step: the case split in Theorem 3.1(b) when some of A_0, B_0, C_0 vanish identically or the lattice of (s, u) is degenerate; each degenerate subcase is linear or univariate, written once.

## 5. Open questions

1. Is there an integer-valued polynomial in two variables with NP-hard value set? Equivalently (in its strongest form), can an essential total space of dimension 2 carry an NP-hard set?
2. Is H_2 in NP? It contains Pell-type equations with exponentially large minimal solutions, so polynomial-height witnesses do not suffice; succinct certificates in the style of Lagarias would be needed.
3. Deterministic NP-hardness of H_1, H_2, H_3.

## References

G. Cantor (pairing function). K. Manders, L. Adleman, NP-complete decision problems for binary quadratics, JCSS 16 (1978). C. F. Gauss (three triangular numbers). R. Dietmann, Small solutions of quadratic Diophantine equations, Proc. LMS 86 (2003). R. Kannan, A. Bachem, SIAM J. Comput. 8 (1979). P. X. Gallagher, Primes in progressions to prime-power modulus, Invent. Math. 16 (1972). C. L. Siegel (integral points on curves). J. C. Lagarias, succinct certificates for binary quadratic equations (arXiv math/0611209).
