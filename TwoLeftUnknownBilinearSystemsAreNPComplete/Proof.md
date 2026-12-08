# Integer bilinear systems with two left unknowns are NP-complete: proofs

Written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.

Notation. For an integer object, H denotes the logarithm of the largest absolute value of its coefficients (plus 1); "polynomial size" means bit length polynomial in the input length.

Announced input (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz): EffectiveMordell, statement CurveHeights.Plane over K = Q. We use it only through two earlier consequences:

- (GO) GenusOneFibresHaveShortIntegralPoints, Result 1: every integral point of y² = f(x), f ∈ Z[x] cubic with nonzero discriminant, satisfies log max(|x|, |y|) ≤ C_0(1 + H(f)), C_0 absolute.
- (HG) FewLeftUnknownsFeasibilityTable, branch (vi): if P ∈ Z[x, y] is an irreducible binary form of degree n ≥ 4 and d ≠ 0, every integer solution of P(x, y) = d has log height bounded by a polynomial in n and H(P) + log|d|.

## 1. Cubic Thue equations have short solutions

Let F = αx³ + βx²y + γxy² + δy³ ∈ Z[x, y] with discriminant D = β²γ² − 4αγ³ − 4β³δ − 27α²δ² + 18αβγδ ≠ 0. Its Hessian and cubic covariant are

- H = (β² − 3αγ)x² + (βγ − 9αδ)xy + (γ² − 3βδ)y²,
- G = (2β³ − 9αβγ + 27α²δ)x³ + (3β²γ − 18αγ² + 27αβδ)x²y + (−3βγ² + 18β²δ − 27αγδ)xy² + (−2γ³ + 9βγδ − 27αδ²)y³,

both with integer coefficients, and they satisfy the classical syzygy

  4H³ = G² + 27·D·F².

(Check on F = x³ + y³: H = −9xy, G = 27(x³ − y³), D = −27; both sides equal −2916x³y³. The identity is an identity of covariants, so one normalisation check plus covariance under GL_2 fixes it; it is in Mordell's *Diophantine Equations*, Ch. 24.)

**Theorem 1.** If F(x, y) = m with x, y ∈ Z and m ≠ 0, then log max(|x|, |y|) ≤ C(1 + H(F) + log|m|) with C absolute.

*Proof.* Put X = 4H(x, y), Y = 4G(x, y). Multiplying the syzygy by 16 gives Y² = X³ − 432·D·m², an integral point on y² = x³ + k with k = −432Dm² ≠ 0, whose cubic has nonzero discriminant. By (GO), log max(|X|, |Y|) ≤ C_0(1 + log|k|) and log|k| = O(1 + H(F) + log|m|) since D is a quartic polynomial in the coefficients with 5 terms, so log|D| ≤ 4H(F) + log 64.

Now recover (x, y). Put h = X/4 ∈ Z. The pair (x, y) is a common zero of F(x, y) − m and H(x, y) − h. F − m is irreducible in Q[x, y]: a factorisation would give a factorisation of its top-degree part F, which is irreducible over Q when D ≠ 0 and F has no rational root; if F has a rational linear factor, see the remark below. H − h has degree 2 (disc(H) = −3D ≠ 0, so H ≠ 0). Two curves without common component meet in at most 6 points, and the x-coordinates of the common zeros are roots of the resultant R(x) = Res_y(F − m, H − h), a nonzero polynomial of degree ≤ 6 whose coefficients have bit length O(H(F) + log|m| + log|h|) (Sylvester determinant, Hadamard bound). An integer root of R divides its lowest nonzero coefficient, so log|x| is bounded linearly in the same quantity, and likewise log|y| (resultant in x). Together with the bound on log|h| this proves the claim.

If F is reducible over Q (it is squarefree, D ≠ 0), F = L·P with L linear and P quadratic or L_1L_2L_3. Then L(x, y) divides m; writing L(x, y) = e, P(x, y) = m/e, the system is zero-dimensional with polynomial-size data (L and P coprime), and the same resultant argument gives the bound for each divisor e; the certificate names e. ∎

## 2. Binary form equations

**Theorem 2.** BFE = {(F, m): F ∈ Z[x, y] homogeneous, m ∈ Z, F(x, y) = m solvable in Z²} is in NP (from the announced EffectiveMordell), and is NP-complete under Las Vegas reductions.

*Proof.* Factor F = κ Π P_i^{e_i} over Z into irreducible primitive forms (polynomial-time factorisation over Q: Lenstra–Lenstra–Lovász; the factorisation is deterministic). The certificate is a solution (x, y), shown to have polynomial size in each case, or a compact certificate in the quadratic case.

- m = 0: (x, y) = (0, 0) when deg F ≥ 1. (Solutions with (x, y) ≠ 0 are rational roots of linear factors and are small, but (0, 0) suffices.)
- m ≠ 0 and two non-associate factors P_i, P_j: then P_i(x, y) and P_j(x, y) are nonzero divisors of m. The certificate names e_i = P_i(x, y), e_j = P_j(x, y); the system P_i = e_i, P_j = e_j is zero-dimensional (coprime forms), so (x, y) has polynomial size by the resultant argument of §1.
- F = κP^e with P of degree n: then P(x, y) = d with κd^e = m, and d is determined up to sign by m. Degree 1: (x, y) on a line, a solution of size ≤ |d|·H. Degree 2: Lagarias's succinct certificate (or §3 below without the congruence). Degree 3: Theorem 1. Degree ≥ 4: (HG).

Verification is evaluation of F at the certificate, or the compact-representation check of §3. Hardness: the family x² − by² = a with a, b in the input is NP-hard under Las Vegas reductions (PellTypeConicFamiliesAreNPHard, from the announced ExtendedRiemannHypothesis), and it is a sub-family of BFE. ∎

## 3. The Pell branch with congruence and primitivity

Problem PELLC: given an integral binary quadratic form P(a, b) = Aa² + Bab + Cb² with Δ = B² − 4AC > 0 not a square, d ≠ 0, Q ≥ 1 and (a_0, b_0), is there (a, b) ∈ Z², gcd(a, b) = 1, P(a, b) = d, (a, b) ≡ (a_0, b_0) mod Q?

**Theorem 3.** PELLC ∈ NP (unconditionally).

*Setup.* Let K = Q(√Δ), O the order of discriminant Δ, and 𝔞 = Z·A + Z·(−B + √Δ)/2 ⊂ K, so that P(a, b) = N(aA + b(−B + √Δ)/2)/A when A ≠ 0 (if A = 0 swap the variables; A = C = 0 is impossible since Δ is not a square). So solutions (a, b) correspond bijectively to elements β ∈ 𝔞 with N(β) = Ad, via β = aA + b(−B + √Δ)/2. The proper automorphs of P correspond to the units of norm +1 of O (more precisely of the multiplier ring of 𝔞, which is O for a primitive form; for imprimitive P divide by the content first, which changes d by a known factor). Let ε be the fundamental unit of norm +1 of O.

*Compact representations.* (Buchmann–Thiel–Williams 1995, Thiel 1995; Lagarias in the binary quadratic case.) There is a polynomial p such that: ε has a representation ε = Π_{j=1}^{l} (γ_j/t_j)^{2^{l−j}} with l ≤ p(log Δ), γ_j ∈ O and t_j ∈ Z of bit length ≤ p(log Δ); and every principal O-ideal 𝔟 has a generator β_0 with a representation of the same shape with l, sizes ≤ p(log Δ + log N(𝔟)). We call a product Π γ_j^{f_j} with γ_j ∈ K of polynomial size and integer exponents f_j of polynomial bit length a *power product*; ε^k with k of polynomial bit length is a power product.

*Existence of a short certificate.* Suppose (a, b) is a solution and β the corresponding element. The principal ideal βO has norm |Ad|, of polynomial size, so it has a generator β_0 with a compact representation, and β = ±β_0 ε^k for some k ∈ Z (generators of the same principal ideal differ by units, and norm +1 units of O are ±ε^Z, the norm −1 case being excluded since N(β) = N(β_0) can be arranged by choosing β_0 of the right norm sign: if N(β_0) = −N(β), then O has a unit of norm −1, η, and β_0η works, η² = ε). The conditions "(a, b) ≡ (a_0, b_0) mod Q" and "gcd(a, b) = 1" depend only on β modulo M𝔞 with M = Q·A·d·Δ, i.e. (β_0 fixed) on ε^k in the finite group (O/MO)^×; so k can be taken in [0, |(O/MO)^×|), of polynomial bit length. Hence some solution β = ±β_0 ε^k is a power product of polynomial size.

*Certificate.* The sign, the power product for β, the factorisation into primes of M and of the norms N(γ_j), N(t_j) of all bases (prime certificates checked by AKS, deterministic polynomial time).

*Verification.*
1. Norm: N(β) = Π N(γ_j)^{f_j} as a rational number; compare with Ad by comparing the p-adic valuations Σ f_j v_p(N(γ_j)) for the finitely many primes in the supplied factorisations (and the sign). This is polynomial although the f_j are exponentially large in value.
2. Integrality and the residue of (a, b) mod Q, and gcd(a, b): for every prime ℓ | M, compute the image of β in 𝔞 ⊗ Z_ℓ to precision ℓ^{s} with s = v_ℓ(M) + 1. In K ⊗ Q_ℓ (a product of one or two local fields), each γ_j = u_j·π^{v_j} (uniformiser powers times units); the valuation of β is Σ f_j v_j, and the unit part Π u_j^{f_j} is computed in the finite group (O_ℓ/ℓ^{s'})^× by reducing f_j modulo its exponent and square-and-multiply. From β mod ℓ^s𝔞_ℓ one reads (a, b) mod ℓ^{s}: this gives (a, b) mod Q (Chinese remainder over ℓ | Q) and decides whether ℓ divides both a and b. Any common prime factor ℓ of a and b satisfies ℓ² | P(a, b) = d, so ℓ | M and is checked. For primes not dividing M, β is automatically ℓ-integral once N(β) = Ad and the valuations agree (integrality away from M is the valuation check of step 1 for split/inert ℓ, the non-maximal places being among ℓ | Δ ⊆ M).

All steps take time polynomial in the certificate size. Conversely an accepted certificate yields a genuine β ∈ 𝔞 of norm Ad, hence a solution with the required congruence and primitivity. ∎

*Remark.* For ℓ dividing the conductor of O the computation is in the non-maximal local order O_ℓ ⊂ O_{K,ℓ}; it is the same finite computation (to precision ℓ^{s + v_ℓ(conductor)}), not written out here. This is the weakest point of the section.

## 4. BLIN_2 ∈ NP

FewLeftUnknownsFeasibilityTable, Theorem 2.2, reduces membership of BLIN_2 in NP to the branches of its main case, in which one looks for a primitive (a, b) with D_1(a, b) = d in a residue class modulo Q (all data of polynomial size; d a divisor of an explicit integer, named by the certificate), D_1 = κ Π P_i^{e_i}. Branches (i)–(vi) have polynomial-size witnesses (branch (vi) from the announced EffectiveMordell). The two open branches:

(vii) some P_i of degree 3. If D_1 has a second non-associate factor, the point lies on the zero-dimensional system P_i = e_i, P_j = e_j (e_i, e_j divisors of d named by the certificate) and has polynomial size (§2, second bullet; this also covers a cubic with a quadratic or linear partner, which branch (iv) did not state). Otherwise D_1 = κP^e, so P(a, b) = d' with κd'^e = d, and every integer solution has polynomial size by Theorem 1. Primitivity and the congruence are checked on the explicit point.

(viii) D_1 = κP^e with P indefinite irreducible quadratic: P(a, b) = d', primitive, in a class mod Q. This is PELLC, in NP by Theorem 3.

Once x = (a, b) is fixed (explicitly, or as a power product in branch (viii)), the remaining condition is that the linear system M(x)y = c be solvable. In branches (i)–(vii) x is explicit and Hermite normal form decides it. In branch (viii) the decision procedure has already replaced that condition by the residue condition mod Q (this is how the main case was derived in Theorem A of FewLeftUnknowns: solvability of M(x)y = c for primitive x depends on x only through invariants periodic modulo Q), so nothing more is needed; the certificate does not have to write y down.

**Theorem 4.** BLIN_2 is in NP (from the announced EffectiveMordell), and is NP-complete under deterministic polynomial-time many-one reductions.

*Proof.* Membership: the above. Hardness: FewLeftUnknownsThreeToFive, R6.2 (a homogeneous pencil pins a Pell orbit, and simultaneous incongruences — NP-complete by Stockmeyer–Meyer — are read off the orbit). ∎

Corollaries (from the same package): BLIN_2 is not in coNP unless NP = coNP, and not in P unless P = NP. Via H_n ≤ BLIN_{n+1} (Theorem 1.1 there), this reproves H_1 ∈ NP.

## 5. What the announced ERH does not do: a barrier for derandomisation

The Las Vegas hardness proofs for H_1, D_2(Z) ((2^k x + r)y = M) and the elliptic and Pell types of BQDE all have the following shape. Start from SUBSET SUM (w_1, …, w_n; t) with 0 ≤ w_i < 2^{b}. Let k = b + ⌈log₂ n⌉ + 3, η = 5 (a generator of the cyclic group (1 + 4Z)/(1 + 2^k Z)). Choose distinct primes p_i ≡ η^{w_i} (mod 2^k) and output an equation whose solutions are the divisors (or Gaussian divisors) of M = Π p_i in the class η^t. Correctness needs the p_i to be primes in the prescribed classes; the only randomness is the choice of these primes.

**Proposition 5.** (a) Under ERH (announced ExtendedRiemannHypothesis, for Dirichlet L-functions modulo 2^k), the least prime in each class modulo q = 2^k is < 2(q log q)² (Bach–Sorenson), so a deterministic search finds all p_i in time 2^{k}·poly(k, n) by testing the at most 2q log² q members of each progression below that bound (AKS).
(b) SUBSET SUM with weights < 2^b is solvable deterministically in time O(n²·2^b) by dynamic programming over attainable sums ≤ n·2^b.
(c) Hence the deterministic reduction of (a) composed with any algorithm for the target problem is never faster than (b) up to polynomial factors: the derandomised reduction is self-defeating, and it does not show NP-hardness under polynomial-time deterministic reductions. The same holds for every bound of the form "least prime in a class mod q is ≤ q^{1+θ}" with θ > 0 searched exhaustively: the search costs ≥ q^{θ}/poly, and it is polynomial only for b = O(log n), where SUBSET SUM is in P.

*Proof.* (a) Bach–Sorenson (Math. Comp. 65, 1996): under ERH, for gcd(a, q) = 1 the least prime p ≡ a mod q satisfies p < 2(q log q)². The progression {a + qj : 0 ≤ j < 2q log² q} contains it. (b) Standard. (c) Under (a) the reduction takes 2^{k}·poly ≥ 2^{b}·poly time; under a bound q^{1+θ} the exhaustive search scans q^{θ} candidates. NP-hard instances of SUBSET SUM need b ≥ ω(log n) (otherwise (b) is polynomial), so the scan is superpolynomial. ∎

So derandomising these reductions needs a deterministic polynomial-time construction of primes in prescribed classes modulo 2^k (with k up to polynomial size) — a strengthening of the problem of deterministically constructing a k-bit prime, which is open even assuming RH (the best RH-conditional deterministic bound for a k-bit prime is 2^{k/2 + o(k)}). Non-uniformly the reductions are deterministic: by Linnik's theorem the primes have O(k) bits, and if one reduces from EXACT COVER BY 3-SETS over a universe of size m (weights w_S = Σ_{j∈S}(m+1)^j, only O(m³) possible values for each m) a table of one prime per possible weight is polynomial advice. This gives NP-hardness under deterministic polynomial-time reductions with polynomial advice — which, however, yields no complexity consequence beyond those of the Las Vegas reductions (D_2(Z) ∈ P would already give NP ⊆ ZPP).

## 6. Status summary

| Statement | Status | Depends on |
|---|---|---|
| Theorem 1 (cubic Thue short solutions) | PROVED | announced EffectiveMordell via (GO) |
| Theorem 2 (BFE ∈ NP, LV-NP-complete) | PROVED | EffectiveMordell; Lagarias; announced ERH for hardness |
| Theorem 3 (PELLC ∈ NP) | PROVED (conductor-prime local step described) | Buchmann–Thiel–Williams compact representations |
| Theorem 4 (BLIN_2 NP-complete, deterministic) | PROVED | 1, 3, earlier branch analysis, EffectiveMordell, R6.2 |
| Proposition 5 (ERH barrier) | PROVED | Bach–Sorenson under announced ERH |

References. L. J. Mordell, Diophantine Equations (1969), Ch. 24; J. C. Lagarias, Succinct certificates for the solvability of binary quadratic Diophantine equations (arXiv math/0611209; FOCS 1979); J. Buchmann, C. Thiel, H. C. Williams, Short representation of quadratic integers (1995); C. Thiel, Short proofs using compact representations of algebraic integers, J. Complexity 11 (1995); E. Bach, J. Sorenson, Explicit bounds for primes in residue classes, Math. Comp. 65 (1996); M. Agrawal, N. Kayal, N. Saxena (PRIMES in P); L. Stockmeyer, A. Meyer; K. Manders, L. Adleman; U. V. Linnik; announced statements of L. Alpöge and coauthor (December 2026).
