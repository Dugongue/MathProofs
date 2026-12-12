# Two-left-unknown bilinear systems over a fixed ring of S-integers have polynomial witnesses off the unit-orbit branch: proofs

Status: written proof, not independently audited. Type: COMPLEXITY UPPER BOUND (NP membership) on every branch except one, with the confirmed Alpöge statements 1 (ERH) and 5 (abc over number fields) as inputs.

## 0. Setting

K is a fixed number field of degree d and S a fixed finite set of places containing the archimedean ones; R = O_{K,S}, h = |Cl(R)|. Elements of K are written in a fixed ℤ-basis of O_K with a common denominator; the size of an element, ideal or matrix is its bit length in this encoding. The input of BLIN_2(R) is (A₁, A₂, c), of total size n. A solution is (x, y) ∈ R² × R^N with (x₁A₁ + x₂A₂)y = c.

We use the notation of the two earlier packages:
- [P] TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers: r₀, the forms f_i, g_j, h_j, the line set 𝓛, the factorisation D = D₁D₂, G = D₁G₂, e₂ = deg D₂, n₂ = number of geometric zeros of D₂, the local quantities α_p, β_p, δ_p, C_p, the finite set Σ (Proposition 2.2), and the criterion (5.1).
- [U] TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch: Lemma 1.1, the n₂ = 1 coordinates (P₀, z, g, Σ₁, Σ₁′), the group Λ, Theorem A (criterion (2.1)), and §3 (the groups Γ, Γ₀).

**The unit-orbit branch** 𝓤 is the set of inputs with r₀ ≥ 1, some g_j ≢ 0, all h_j ≡ 0, e₂ ≥ 1, n₂ = 2, and positive relative S-unit rank: in the split case rank R^× > 0, in the non-split case (D₂ = κQ^a, Q irreducible, split by the quadratic E/K) rank O_{E,S_E}^× > rank R^×. This contains the infinite-orbit part of [U] §4 and the parts of [U] Theorem B that are decided but whose witnesses are unit-orbit points.

**Inputs.**
- [AL1] Alpöge et al., statement 1 (confirmed): the Riemann hypothesis for the Dedekind zeta function of every number field.
- [AL5] Alpöge et al., statement 5 (confirmed), the uniform-in-degree form: for every number field F and x ∈ F ∖ {0, 1},
  h(x) ≤ 2·lrad(x) + C₀·( log|D_F|/[F:ℚ] + (1 + log[F:ℚ])^{c₀} ),
  with absolute constants C₀ = tower(2, 2^{17}) and c₀ = 2^{2^{14}} (the case t = 0), where h is the absolute logarithmic height and lrad(x) = [F:ℚ]⁻¹ Σ log N𝔓 over the finite primes 𝔓 at which x or x − 1 is not a unit.
- E. Bach, Explicit bounds for primality testing and related problems, Math. Comp. 55 (1990); J. Lagarias, H. Montgomery, A. Odlyzko, Invent. Math. 54 (1979). Under GRH for the Hecke L-functions involved: if χ is a non-trivial character of finite order of the ideal group of a number field F, unramified outside a finite set X of primes, then there is a prime 𝔓 ∉ X of degree one over ℚ with χ(𝔓) ≠ 1 and N𝔓 ≤ c₁(log|D_F| + [F:ℚ] + Σ_{𝔭∈X} log N𝔭)², c₁ absolute. (Primes of degree ≥ 2 contribute O([F:ℚ]√x) to the explicit formula and can be dropped; the excluded primes contribute at most their log-norms.)
- Linear algebra over R in polynomial time with polynomial-size outputs (pseudo-Hermite normal forms; H. Cohen, *Advanced Topics in Computational Number Theory*, Ch. 1; R. Kannan, A. Bachem, SIAM J. Comput. 8 (1979) for Smith forms over K[t]).

## 1. Elementary size lemmas (K, S fixed)

**Lemma 1.1.** There is a constant c_{K,S} such that:
(a) every principal fractional ideal 𝔞 of R has a generator α with h(α) ≤ |log N(𝔞)| + log N(𝔡_𝔞) + c_{K,S}, where 𝔡_𝔞 is the denominator ideal of 𝔞;
(b) for an integral ideal 𝔪 and a fractional ideal 𝔡, every class of 𝔡⁻¹/𝔡⁻¹𝔪 contains an element of height ≤ log N(𝔪𝔡) + c_{K,S};
(c) if (x, y) is a solution and x has size s, then there is a solution (x, y′) with y′ of size polynomial in s + n.

*Proof.* (a) Reduce a generator modulo R^× using a fundamental domain for the log-unit lattice, which is fixed. (b) Reduce a representative modulo the lattice 𝔡⁻¹𝔪, whose covolume is a fixed multiple of N(𝔪)/N(𝔡) and which has a reduced basis of comparable size. (c) Lemma 1.2 of [P] and pseudo-Hermite normal forms of M(x) and [M(x) | c] over R: a particular solution can be read off with polynomial size. ∎

By (c), it suffices to bound x.

**Lemma 1.2 (bad primes are small in total).** Let Σ_bad be the set of rational primes below the primes in Σ (of [P]), Σ₁ (of [U]), the primes dividing the resultants and discriminants of D₂, G₂, g_red, and the primes below S. Then Σ_{p∈Σ_bad} log p ≤ poly(n), and for p ∈ Σ_bad the Macaulay bounds τ_p of [P] Lemma 2.1 are ≤ poly(n).

*Proof.* All these primes divide one of finitely many nonzero integers (norms of resultants, of ρ in [P] Lemma 2.1, of leading coefficients and discriminants), each computed by a polynomial-size determinant formula from the input, hence of polynomial bit length. τ_p is at most the p-adic valuation of such an integer. ∎

**Lemma 1.3 (local balls of polynomial radius).** For p ∈ Σ_bad there is T_p ≤ poly(n) such that if x ∈ R² is primitive at p and C_p([x]) ≥ a for some a ≤ h, then C_p([x′]) ≥ a for every x′ ≡ x mod p^{T_p}; the same holds for the type (μ_p, min(C_p, h)) of [U] §2.

*Proof.* Since (D₂, G₂) are coprime, min(α_p, β_p) ≤ τ_p, and δ_p ∈ [−τ_p, τ_p] ([P] Lemma 2.1). Suppose C_p = β_p − α_p + δ_p ≥ a ≥ 0. If α_p > τ_p then β_p ≤ τ_p, so α_p ≤ β_p + δ_p ≤ 2τ_p. Hence α_p ≤ 2τ_p on W_p. Take T_p = 3τ_p + h + 1 plus the valuations needed to fix μ_p (bounded by the valuation of det A in [U] §2). Every valuation below T_p is preserved modulo p^{T_p}, and β_p can only stay ≥ min(β_p, T_p) ≥ α_p − δ_p + a. ∎

## 2. Polynomial witnesses

**Theorem 2.1.** There is a polynomial p_{K,S} such that every solvable input of BLIN_2(R) outside 𝓤 has a solution (x, y) of size ≤ p_{K,S}(n).

*Proof.* By Lemma 1.1(c) we bound x. We follow the case division of [P] and [U].

*Trivial cases.* If r₀ = 0 the instance is solvable iff c = 0, with x = y = 0. If no g_j is nonzero, every x ∉ 𝓛 solves; 𝓛 consists of at most deg f₁ ≤ n lines, so one of (1, k), 0 ≤ k ≤ n, works. If some h_j ≢ 0, all solutions lie on lines of 𝓛 (next case).

*Points where G₂ vanishes* ([U] Lemma 1.1(1)): such P are K-rational zeros of a binary form of polynomial size, so they have polynomial height, and every representative solves. Take a representative of polynomial size.

*Lines.* A line Kv ⊆ 𝓛 is the zero set of binary forms of polynomial size, so v can be taken of polynomial size. The fractional ideals 𝔞, 𝔟 of [P] §2 have polynomial size (pseudo-HNF). A solution exists iff some principal λR lies between 𝔟⁻¹ and 𝔞, and then x = λv solves. The norm of λR lies between N(𝔞)⁻¹ and N(𝔟), so by Lemma 1.1(a) λ can be taken of polynomial height, and so can x.

*e₂ = 0.* Solvable iff W_p ≠ ∅ for all p ∈ Σ ([P] §3, §5). By Lemma 1.3 each W_p contains a ball modulo p^{T_p} around a primitive vector of size ≤ T_p log Np. The construction of [P] §5 (choose x₁ by CRT, then x₂ by CRT with x₂ ≡ 1 modulo the part of x₁R prime to Σ, so that x is primitive) uses moduli of polynomial size, so Lemma 1.1(b) gives x of polynomial size. Avoiding [𝓛] and the zeros of G₂ costs a shift by at most n multiples of the modulus.

*n₂ ≥ 3.* Let x be a solution, P = [x], and p ∉ Σ. By [P] Proposition 2.2, C_p ≥ 0 forces α_p = 0, so D₂(x′) is a p-unit for a p-primitive representative x′. After a change of coordinates by one of at most e₂ + 1 integer matrices of determinant 1 with entries ≤ e₂ + 1, ∞ is not a zero of D₂. Choose three distinct zeros a, b, c of D₂(t, 1) and put F = K(a, b, c), [F:ℚ] ≤ d·e₂³. Siegel's identity

  (b − c)(x₁ − a x₂) − (b − a)(x₁ − c x₂) = (a − c)(x₁ − b x₂)

gives u + v = 1 with u = (b − c)(x₁ − a x₂)/((b − a)(x₁ − c x₂)), v = −(a − c)(x₁ − bx₂)/((b − a)(x₁ − cx₂)). At a prime 𝔓 of F above p ∉ Σ_bad, a, b, c are 𝔓-integral with 𝔓-unit differences, and every linear factor x′₁ − θx′₂ of D₂(x′)/κ is a 𝔓-unit. So u and v are units outside the primes above Σ_bad, and

  lrad(u) ≤ [F:ℚ]⁻¹ Σ_{p∈Σ_bad} Σ_{𝔓|p} log N𝔓 ≤ Σ_{p∈Σ_bad} log p ≤ poly(n)

by Lemma 1.2. The root discriminant of F is at most the product of those of K(a), K(b), K(c), each bounded by a polynomial-size discriminant, so log|D_F|/[F:ℚ] ≤ poly(n), and (1 + log[F:ℚ])^{c₀} ≤ poly(n) since c₀ is a constant. [AL5] gives h(u) ≤ poly(n). Then z = x₁/x₂ is a Möbius transform of u with coefficients in ℤ[a, b, c], so h(z) ≤ h(u) + 2(h(a) + h(b) + h(c)) + log 8 ≤ poly(n). So the solvable points P have polynomial height. For such P, the ideal 𝔅(P) of [P] (5.1) has polynomial size, a divisor 𝔵 of 𝔅(P) in the class c(P) has polynomial size, and the representative of P with content 𝔵 is λx_P with λ a generator of a principal ideal of polynomial norm (Lemma 1.1(a)).

*n₂ = 1.* By [U] Theorem A, the input is solvable iff there are types τ_p and exponents a_p with ∏[p]^{μ_p} ∈ ∏[p]^{a_p}·Λ. We show that Λ is generated by the classes of primes q of polynomially bounded norm at which g has a root.

Let g_red = ∏ g_i and F_i = K(θ_i), θ_i a root of g_i. Let X be the set of primes above Σ_bad. The map ψ_i: 𝔓 ↦ [N_{F_i/K}𝔓] ∈ Cl(R), on prime ideals of F_i outside X, extends to a homomorphism from the ideal group prime to X; its image Λ_i is generated by the ψ_i(𝔓) with 𝔓 of degree one over K (every class of Cl(O_{F_i}) contains such 𝔓, by Chebotarev in the Hilbert class field), and for such 𝔓 over q the polynomial g_i has the root θ_i mod 𝔓 in R/q, so ψ_i(𝔓) = [q] ∈ Λ. Conversely each generator [q] of Λ is some ψ_i(𝔓) with 𝔓 of degree one. So Λ = Σ_i Λ_i. Suppose the classes ψ_i(𝔓), 𝔓 of degree one over ℚ with N𝔓 ≤ B, generate a proper subgroup H_i ⊊ Λ_i. Take a character χ of Cl(R) trivial on H_i and non-trivial on Λ_i. Then χ ∘ ψ_i is a non-trivial finite-order character of the ideal group of F_i, unramified outside X. Its L-function divides the Dedekind zeta function of the abelian extension of F_i it cuts out, all other factors being entire, so [AL1] gives GRH for it. Bach's bound gives 𝔓 ∉ X of degree one over ℚ with χψ_i(𝔓) ≠ 1 and N𝔓 ≤ c₁(log|D_{F_i}| + [F_i:ℚ] + Σ_{𝔭∈X} log N𝔭)², which is ≤ poly(n). For B at least this bound, this contradicts the choice of χ. So Λ is generated by classes [q] with Nq ≤ poly(n), q ∉ Σ_bad, g having a root mod q.

Every element of Λ is a product of these generators with exponents < h. Now run the sufficiency part of [U] Theorem A with these q_i, exponents b_i < h, and local balls of radius T_p (Lemma 1.3; for unbounded types, a sub-ball on which C_p ≥ a_p, also of radius ≤ T_p since a_p < h). The congruence conditions on z are: z in the chosen ball at each p ∈ Σ₁′, z ≡ r_i mod q_i^{b_i} with r_i a Hensel lift of a root of g (a simple root, the discriminant being a q_i-unit), and z integral at all other primes. These are congruences modulo an ideal of polynomial size inside a fractional ideal 𝔡⁻¹ of polynomial size, so Lemma 1.1(b) gives such z of polynomial height, and shifting by fewer than n + 2 multiples of the modulus avoids [𝓛] ∪ {P₀} ∪ Z(G₂). The solution is the representative of P(z) with content 𝔞 = ∏ p^{a_p} ∏ q_i^{b_i}, that is λx(z) with λ generating the principal ideal 𝔞·𝔵(z)⁻¹ of polynomial norm. By Lemma 1.1(a), x has polynomial size.

*n₂ = 2 with relative S-unit rank 0 (outside 𝓤).* The candidate points z lie in Γ ∩ W ([U] §3), and W bounds the valuations at Σ₁′ by T_p (Lemma 1.3). In the split case R^× is finite, so z is determined up to a finite group by its valuation vector, and its height is at most Σ_{p∈Σ₁′} T_p log Np + c_{K,S} ≤ poly(n). In the non-split case, relative rank 0 means that every place of S is non-split in E, so the log-embedding space of E is that of K, and every element of E^× is, modulo K^×·(finite), determined by its ideal; Lemma 1.1(a) applied over E (a field of degree 2d, with its own fixed-shape reduction because the extra unit lattice is trivial) bounds a representative by the norm of its ideal, again ≤ poly(n). For each such point the criterion (5.1) involves 𝔅(P) of polynomial size, and the representative is bounded as in the case n₂ ≥ 3.

This covers every input outside 𝓤. ∎

**Corollary 2.2 (NP).** For fixed (K, S), the restriction of BLIN_2(O_{K,S}) to inputs outside 𝓤 is in NP. Membership in 𝓤 is decidable in polynomial time.

*Proof.* The certificate is the solution (x, y) of Theorem 2.1; verifying M(x)y = c over R is polynomial. Membership in 𝓤: r₀ and the determinantal divisors D = d_r(M), D₁ = d_r([M | c]) are computed by Smith normal forms over K[t] after dehomogenising (Kannan–Bachem); the column-c gcd G is not needed for the branch test, since D₂ = D/D₁. Then e₂, n₂ (squarefree part and degree), whether D₂ splits over K, and the relative S-unit rank (from the signature of E and the splitting of the places of S in E) are polynomial-time. ∎

**Corollary 2.3.**
(a) BLIN_2(O_{K,S}) ∈ NP for fixed (K, S) if and only if its restriction to 𝓤 is in NP.
(b) If R^× is finite (K = ℚ or K imaginary quadratic, S = {∞}), 𝓤 is the non-split part only. For K = ℚ this is the Pell branch, which is in NP by Lagarias, so we recover BLIN_2(ℤ) ∈ NP. For K imaginary quadratic and R = O_K, BLIN_2(O_K) ∈ NP iff the non-split n₂ = 2 branch, whose points are relative units of a quartic field E/K (relative rank 1), has polynomial certificates.

*Proof.* (a) is Corollary 2.2. (b) Over ℤ, 𝓤 is the indefinite binary quadratic case n₂ = 2 non-split with E real quadratic, which is [CT] Proposition 4 (Lagarias), cited in TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField. For K imaginary quadratic and E/K quadratic, E is a totally complex quartic field of unit rank 1 > 0. ∎

## 3. What remains on 𝓤

On 𝓤 the candidate points form infinite orbits z_jΓ₀, and the natural witnesses are relative S-units of exponential height. Two things would be needed: compact representations of the relevant units, checkable in polynomial time (the analogue of Lagarias' argument for Pell equations over ℤ), and, for the class-twisted subcase, a polynomial bound on a prime divisor of g(z) with a prescribed class along the orbit, which is the two-variable Artin question of [U] §4. Neither is supplied by the 41 statements as far as we can see; [AL1] gives effective Chebotarev but not the Kummer-type independence needed. **Status of 𝓤: open (decidability open on its class-twisted infinite-orbit part; NP open on all of it).**

NP-hardness of BLIN_2(O_{K,S}) for K ≠ ℚ is not addressed: the reduction for ℤ uses the archimedean order and does not transfer directly.

## References

L. Alpöge et al. (Dec 2026, confirmed), statements 1 and 5. E. Bach (1990); J. Lagarias, H. Montgomery, A. Odlyzko (1979); J. Lagarias (binary quadratic equations in NP); C. L. Siegel (identity for three linear forms); H. Cohen, *Advanced Topics in Computational Number Theory*; R. Kannan, A. Bachem (1979). Repository: TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers, TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch, TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField, CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses, UnitEquationsOverNumberFieldsInTheInputAreInNPAndCoNP.
