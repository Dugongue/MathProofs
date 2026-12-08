# Fixed-shape Diophantine families with rational-curve fibres: one point at infinity versus two

Written proof, not independently audited.

## 0. Setting

A *fixed-shape family* is a finite system U = (U_1, …, U_r) of polynomials in Z[a_1, …, a_k, y_1, …, y_m]. The a's are parameters, given in binary; the y's are unknowns. Put

- S_U = { a ∈ Z^k : ∃ ȳ ∈ Z^m, U_j(a, ȳ) = 0 for all j }  (unbounded version),
- S_U^≤ = { (a, B) : ∃ ȳ ∈ Z^m with U(a, ȳ) = 0 and |ȳ|_∞ ≤ B }, B in binary  (bounded version).

The fibre over a is X_a = {U(a, ·) = 0} ⊂ A^m. With K = Q(a_1, …, a_k), the generic fibre is X_η = {U = 0} ⊂ A^m_K.

**Uniform type.** Let D ∈ Z[a], D ≠ 0, and R = Z[a][1/D]. We say U has *type A^1 over Ω = {D ≠ 0}* if there are φ ∈ R[t]^m and ψ ∈ R[ȳ] such that for every a ∈ Z^k with D(a) ≠ 0:
(i) φ(a, t) ∈ X_a(Q) for every t ∈ Q; (ii) ψ(a, φ(a, t)) = t for every t ∈ Q; (iii) φ(a, ψ(a, ȳ)) = ȳ for every ȳ ∈ X_a(Q).
Type *split G_m over Ω* is the same with t ranging over Q^× and φ ∈ R[t, t^{-1}]^m, and with ψ replaced by two polynomials ψ_+, ψ_- ∈ R[ȳ] giving t and t^{-1}.
If X_η ≅ A^1_K (resp. G_{m,K}) over K, such a D exists: write the K-isomorphism and its inverse with a common denominator and spread out (the finitely many identities needed, in the form of radical-membership certificates, hold after inverting one more nonzero polynomial). So "the generic fibre is A^1" and "type A^1 over some Ω" are the same condition.

Equivalence used: all statements concern the decision problems S_U, S_U^≤ themselves; reductions are polynomial-time many-one reductions, or Las Vegas reductions where stated (expected polynomial time, output always correct).

## 1. The generic fibre alone constrains nothing (two or more parameters)

**Lemma 1 (PROVED).** Let U_0(a', ȳ) be any fixed-shape family with k' ≥ 1 parameters. The system in parameters (a_0, a') and unknowns (y_0, ȳ, z)

  a_0 y_i = 0 (1 ≤ i ≤ m),  U_0(a', ȳ) − a_0 z = 0

has generic fibre ≅ A^1 (uniformly over Ω = {a_0 ≠ 0}), and S_{U_0} ≤ S_U by a' ↦ (0, a').

*Proof.* If a_0 ≠ 0 the equations force ȳ = 0 and z = U_0(a', 0)/a_0, with y_0 free; this is A^1 with φ(t) = (t, 0, U_0(a',0)/a_0), ψ = y_0, R = Z[a_0, a'][1/a_0]. If a_0 = 0 the fibre is {U_0(a', ȳ) = 0} × A^2, which has an integral point iff a' ∈ S_{U_0}. ∎

Taking U_0 with S_{U_0} NP-complete (Section 4, or any NP-complete Diophantine family), a family with generic fibre A^1 can be NP-complete. So every upper bound below is a statement about S_U ∩ Ω, the open part where the type holds. With k = 1 parameter the complement of Ω is finite, so the bounds apply to S_U up to a finite table. The same proof stratifies: if each stratum of a finite stratification of parameter space by locally closed sets carries a uniform type from an "easy" list, the bounds hold for all of S_U, since stratum membership is decidable in polynomial time.

## 2. Affine-linear fibres

**Proposition 2 (KNOWN).** If every U_j is of degree ≤ 1 in ȳ, then S_U and S_U^≤ are in P.

Unbounded: decide solvability of A(a)ȳ = b(a) over Z by Hermite or Smith normal form in polynomial time (Kannan–Bachem 1979). Bounded: integer feasibility of {A(a)ȳ = b(a), |y_i| ≤ B} in the fixed dimension m is in P (H. W. Lenstra 1983). ∎

## 3. One rational point at infinity: type A^1, unbounded

**Theorem 3 (PROVED).** If U has type A^1 over Ω, then S_U ∩ Ω ∈ NP ∩ coNP, and S_U ∩ Ω is decidable in zero-error randomized polynomial time with an oracle for factoring integers. Hence S_U ∩ Ω is not NP-hard under polynomial-time many-one or Turing reductions unless NP = coNP.

*Proof.* Fix a ∈ Z^k with D(a) ≠ 0. Since ψ has coefficients in Z[a][1/D], there are e ≥ 0 and Ψ ∈ Z[a, ȳ] with ψ = Ψ/D^e. For ȳ ∈ X_a(Z), t := ψ(a, ȳ) lies in M^{-1}Z with M = D(a)^e, and ȳ = φ(a, t) by (iii). Conversely, if t ∈ Q and φ(a, t) ∈ Z^m, then φ(a, t) ∈ X_a(Z) by (i), and t = ψ(a, φ(a,t)) ∈ M^{-1}Z by (ii). So

  X_a(Z) ≠ ∅ ⟺ ∃ s ∈ Z with φ(a, s/M) ∈ Z^m.

Write φ_i(a, t) = Σ_{j ≤ d} c_{ij}(a) t^j / D(a)^f with c_{ij} ∈ Z[a]. Then φ_i(a, s/M) = Φ_i(a, s)/N(a) with Φ_i(a, s) = Σ_j c_{ij}(a) s^j M^{d−j} ∈ Z[a, s] and N(a) = D(a)^f M^d, a nonzero integer of O(ℓ(a)) bits. The condition is

  (★) Φ_i(a, s) ≡ 0 (mod N(a)) for all i,

which depends only on s mod N(a). 
*NP:* the witness is s ∈ [0, |N(a)|).
*Algorithm:* factor N(a) = ± Π p^{k_p} with the oracle. By the Chinese remainder theorem (★) is solvable iff for each p it is solvable modulo p^{k_p}. Fix p and k = k_p; the polynomials g_i = Φ_i(a, ·) ∈ Z[s] have degree ≤ d (fixed). If p^k divides all coefficients of g_1, drop g_1. Otherwise let p^c (c < k) be the content of g_1; the roots of g_1 mod p^k are the roots of g_1/p^c mod p^{k−c}, and these form a union of at most d residue classes s ≡ σ (mod p^j), which can be computed in randomized polynomial time in d, k, log p (Berthomieu, Lecerf and Quintin 2013; see also Cheng, Gao, Rojas and Wan 2017, and Dwivedi, Mittal and Saxena 2019 for the bound of d representative classes). For each class substitute s = σ + p^j u into g_2 and repeat with u. After r rounds at most d^r classes remain; (★) mod p^k is solvable iff some class survives all r rounds. Each step is polynomial, so the whole procedure is zero-error randomized polynomial time with the factoring oracle.
*coNP:* a certificate of a ∉ S_U is the factorisation of N(a) (primality is checked deterministically) together with random bits on which the zero-error root-finding procedure halts with answer "no". Such bits exist, and a zero-error procedure never halts with a wrong answer.
If S_U ∩ Ω were NP-hard, NP ⊆ NP ∩ coNP (Turing closure: P^{NP∩coNP} = NP ∩ coNP), so NP = coNP. ∎

**Examples (KNOWN hardness assumptions).** y² + 1 = x z (one parameter): type A^1 over {x ≠ 0}, and x ∈ S iff −1 is a square mod x, i.e. iff x > 0 is a sum of two coprime squares. y² − a = n z (two parameters): quadratic residuosity mod composite n, the Goldwasser–Micali problem. No polynomial algorithm is known for either, so Theorem 3 cannot be improved to P without progress on factoring-type problems.

## 4. One rational point at infinity, bounded: NP-complete

**Theorem 4 (PROVED, from Manders–Adleman).** The family U = (y + h)² − a − b z, parameters (h, a, b), type A^1 over {b ≠ 0}, has NP-complete bounded version S_U^≤. It stays NP-complete on instances where the factorisation of b is supplied.

*Proof.* Membership in NP is clear. Manders and Adleman (1978) proved NP-complete: given positive a, b, c, is there an integer x with 0 < x < c and x² ≡ a (mod b)? (Garey–Johnson, problem AN1: NP-complete even when the factorisation of b is given.) Reduce an instance as follows; trivial cases are answered directly and mapped to a fixed yes- or no-instance.
1. Replace a by a mod b, so 0 ≤ a < b.
2. If c > b: x = b is admissible iff b | a, i.e. a = 0; if a = 0 answer yes. Otherwise residues suffice and we may take c = b.
3. If b/2 < c ≤ b: since x and b − x have the same square mod b, a solution in (0, c) exists iff one exists in (0, ⌊b/2⌋]; set c := ⌊b/2⌋ + 1. Now c − 1 ≤ b/2.
4. If c is odd, test x = c − 1 directly, then set c := c − 1. Now c is even; if c ≤ 6 decide by search.
Put h = c/2 and B = c/2 − 1. For |y| ≤ B, x := y + h runs exactly over [1, c − 1]. If x² ≡ a (mod b) with 1 ≤ x ≤ c − 1, then z = (x² − a)/b satisfies z > −1, so z ≥ 0, and z ≤ x²/b ≤ x(c−1)/b ≤ (c−1)/2, so z ≤ c/2 − 1 = B since z is an integer. Hence (y, z) is a solution of height ≤ B. The converse is immediate. ∎

So for A^1 fibres the bound, not the geometry, carries NP-hardness, and the hardness does not come from factoring.

## 5. Two rational points at infinity: split G_m

**Proposition 5 (PROVED).** If U has type split G_m over Ω, all integral points of X_a (a ∈ Ω) have height ≤ 2^{O(ℓ(a))}; so S_U ∩ Ω ∈ NP and S_U ∩ Ω reduces to S_U^≤.

*Proof.* As in Theorem 3, t = ψ_+(ȳ) and t^{-1} = ψ_-(ȳ) both lie in M^{-1}Z with M = D(a)^e. So t = s/M, t^{-1} = s'/M with s s' = M², whence 1 ≤ |s| ≤ M², and ȳ = φ(a, t) has height ≤ 2^{O(ℓ(a))}. ∎

**Theorem 6 (PROVED; prime-sampling input from Gallagher 1972, alternatively from the announced ExtendedRiemannHypothesis).** The family

  U = (b v + c) w − a,  parameters (a, b, c), unknowns (v, w),

has type split G_m over Ω = {ab ≠ 0} (t = bv + c, t^{-1} = w/a; inverse v = (t − c)/b, w = a t^{-1}), and S_U is NP-hard under Las Vegas reductions. Consequently S_U ∉ coNP unless NP = coNP, and S_U ∉ P unless NP ⊆ ZPP.

In words: "does a have a divisor (of either sign) congruent to c modulo b?" is NP-complete under Las Vegas reductions.

*Proof.* Reduce SUBSET SUM: positive integers w_1, …, w_n, t; is there I ⊆ [n] with Σ_{i∈I} w_i = t? Let W = Σ w_i; we may assume t ≤ W. Choose k minimal with 3^{k−1} > W, so k = O(log W).
(a) 2 is a primitive root modulo 3^k for every k ≥ 1 (it is one mod 3, and 2² = 4 ≢ 1 mod 9). Hence −1 ≡ 2^{3^{k−1}} (mod 3^k), the unique element of order 2.
(b) Find distinct primes p_1, …, p_n ≠ 3 with p_i ≡ 2^{w_i} (mod 3^k). Las Vegas procedure: with q = 3^k and X = q³, sample j uniformly in [1, X/q], test r_i + jq for primality (deterministically, Agrawal–Kayal–Saxena), reject repeats. Gallagher's theorem (primes in progressions to prime-power modulus, Invent. Math. 16, 1972: for the fixed prime 3, π(X; 3^k, r) ~ π(X)/φ(3^k) uniformly for 3^k ≤ X^{2/5−ε}) gives success probability ≥ 1/(3 log X) per sample for k ≥ k_0. Under the announced ExtendedRiemannHypothesis (Dedekind zeta of Q(ζ_{3^k}), which factors into the Dirichlet L-functions mod 3^k) the standard estimate π(X; q, r) = li(X)/φ(q) + O(√X log(qX)) gives the same. Instances with k < k_0 have W < 3^{k_0}, a constant; solve them by dynamic programming and output a fixed yes- or no-instance.
(c) Output a = p_1 ⋯ p_n, b = 3^k, c = 2^t mod 3^k.
Correctness. Integral points of X_{(a,b,c)} are the pairs with u = bv + c a divisor of a, u ≡ c (mod 3^k), w = a/u. Positive divisors are u = Π_{i∈I} p_i ≡ 2^{Σ_I w_i}, and u ≡ 2^t iff Σ_I w_i ≡ t (mod 2·3^{k−1}), iff Σ_I w_i = t because both sides lie in [0, 3^{k−1}). Negative divisors give −Π_I p_i ≡ 2^{3^{k−1} + Σ_I w_i}; the exponent lies in [3^{k−1}, 2·3^{k−1}) and t in [0, 3^{k−1}), so they never match. Hence a solution exists iff the SUBSET SUM instance is a yes-instance.
Consequences. If S_U ∈ coNP, then for L ∈ NP, x ∉ L iff there are random bits on which the reduction succeeds (checkable: the primes are verified) and whose output is not in S_U (coNP certificate); so NP ⊆ coNP. If S_U ∈ P, running the reduction gives NP ⊆ ZPP. ∎

*Remarks.* (1) The same instance shape is a binary quadratic Diophantine equation over Z (bvw + cw − a = 0, discriminant b², a square: the split case). (2) The modulus is a power of the fixed prime 3 precisely so that the unconditional Gallagher range applies; with a general modulus one needs GRH-type input, as in the divisor-in-an-interval problem below.

**Products.** If Y is a fixed variety with an integral point, the family U × Y (unknowns of U and of Y disjoint) has S_{U×Y} = S_U. So for every r ≥ 1 the split torus G_m^r, and G_m × A^s, occur as fibre types of NP-hard (Las Vegas) families.

## 6. Two conjugate points at infinity, real points compact: the ellipse

**Theorem 7 (PROVED from the announced ExtendedRiemannHypothesis).** The family

  U = x² + b y² − a,  parameters (a, b),

whose fibres over {ab ≠ 0} are smooth conics with two conjugate points at infinity (compact real locus when a, b > 0), is NP-hard under Las Vegas reductions. S_U ∈ NP (all solutions have |x|, |y| ≤ √a).

*Proof.* Reduce PARTITION: positive w_1, …, w_n; are there signs ε_i ∈ {±1} with Σ ε_i w_i = 0? Let W = Σ w_i and choose k with 3^{k−1} > 2W. Put f = 3^k, b = f² = 9^k.

*Group theory.* In Z[i] the prime 3 is inert. Let G = (Z[i]/f)^× / (Z/f)^×. For β ∈ Z[i] prime to 3, β ≡ an integer (mod f) iff β is trivial in G. Let C ⊂ G be the 3-Sylow subgroup. The 3-adic logarithm is an isomorphism (1 + 3Z_3[i])/(1 + 3^k Z_3[i]) → 3Z_3[i]/3^k Z_3[i] (3 is odd), and dividing by the rational part gives pr: {β ≡ 1 mod 3} → C ≅ Z/3^{k−1}, pr(β) = Im log β mod 3^k (an element of 3Z_3/3^kZ_3). An element β ≡ 1 (mod 3) is ≡ an integer mod f iff pr(β) = 0: if Im log β ∈ 3^k Z_3 then log β ∈ 3Z_3 + 3^k Z_3[i], so β ∈ (1 + 3Z_3)(1 + 3^k Z_3[i]). Conjugation negates pr. Put g = 1 + 3i; Im log g = 3 − 9 + … has 3-adic valuation exactly 1, so pr(g^w) = w·pr(g) and pr(g) generates C.

*Primes.* For each i find a Gaussian integer π_i ≡ g^{w_i} (mod f) with N(π_i) = p_i a rational prime, the p_i distinct. Las Vegas: sample α in the coset g^{w_i} + fZ[i] with N(α) ≤ X = 3^{8k}, accept if N(α) is prime. Prime ideals 𝔭 of degree 1 in the ray class of (g^{w_i}) modulo f correspond bijectively to prime elements ≡ g^{w_i} (mod f) (no unit u ≠ 1 has u ≡ 1 mod 3). The ray class group mod f has order h = 2·9^{k−1}. The announced ExtendedRiemannHypothesis for the Dedekind zeta function of the ray class field L (which factors into the Hecke L-functions of the ray class characters, all entire except the factor ζ_{Q(i)}) gives, via the effective Chebotarev theorem of Lagarias and Odlyzko (1977), π_𝒞(X) = li(X)/h + O(√X (log d_L + [L:Q] log X)/h), and log d_L = O(hk). For X = 3^{8k} the main term dominates, and the coset contains ≈ πX/9^k lattice points, so each sample succeeds with probability ≫ 1/log X.

*Instance.* a = p_1 ⋯ p_n, b = 9^k.

*Correctness.* Integer solutions of x² + 9^k y² = a are the α = x + 3^k y i ∈ Z[i] with N(α) = a and α ≡ x (mod f). Since a is a product of distinct split primes, every α with N(α) = a is α = u Π π_i^{(σ_i)} with u ∈ {±1, ±i}, π^{(1)} = π, π^{(0)} = π̄. All π_i, π̄_i are ≡ 1 (mod 3), so α ≡ u (mod 3); α ≡ integer (mod 3) forces u = ±1. Then α is ≡ an integer mod f iff pr(Π π_i^{(σ_i)}) = 0, i.e. Σ_i ε_i w_i · pr(g) = 0 with ε_i = +1 if σ_i = 1 and −1 otherwise, i.e. Σ ε_i w_i ≡ 0 (mod 3^{k−1}), i.e. Σ ε_i w_i = 0 since |Σ ε_i w_i| ≤ W < 3^{k−1}/2. ∎

*Remark.* The ellipse uses the class group of the order Z[3^k i] (of size ≈ 3^k, controlled because the unit group is finite). For an indefinite binary form with fixed field, the infinite unit group absorbs the congruence: in Z[√2] with conductor 3^k the image of the fundamental unit has index bounded independently of k in the corresponding quotient, and this route gives nothing. That is why the Pell case is left open below.

## 7. Two conjugate points at infinity, real points non-compact (Pell type)

**KNOWN (Lagarias 1979; arXiv math/0611209).** Every binary quadratic Diophantine equation, so every family of conics, is in NP via succinct certificates, although minimal solutions can need exponentially many bits (x² − d y² = −1). The polynomial-height version is a different problem. **OPEN:** NP-hardness of a fixed-shape family of Pell-type conics, unbounded or bounded.

## 8. Summary table (rational curves, open part Ω)

| fibre type | unbounded S_U ∩ Ω | bounded S_U^≤ |
|---|---|---|
| affine-linear | P (KNOWN) | P (Lenstra; KNOWN) |
| A^1: one rational point at ∞ | NP ∩ coNP ∩ ZPP^FACTORING; not NP-hard unless NP = coNP (PROVED) | NP-complete (PROVED from MA) |
| split G_m: two rational points at ∞ | NP; NP-hard under Las Vegas reductions (PROVED, Gallagher) | same as unbounded |
| conic, two conjugate points, compact | NP; NP-hard under Las Vegas reductions (PROVED from announced ERH) | same |
| conic, two conjugate points, non-compact (Pell) | NP (Lagarias; KNOWN); hardness OPEN | OPEN |
| ≥ 3 points at ∞ or genus ≥ 1 | finitely many points (Siegel); OPEN | OPEN |

**Corollary 8 (dichotomy at the number of points at infinity).** Among rational affine curves with rational points at infinity, unless NP = coNP: one point at infinity never gives NP-hardness (unbounded), two always can. The one-point case is "local" (Chinese remainder theorem decouples the primes); the two-point case couples the primes through a global congruence on a divisor, which is subset product in (Z/3^k)^×.

## 9. Weakest steps

1. Theorem 6, step (b): the uniform lower bound for primes ≡ r (mod 3^k) up to X = 27^k. Taken from Gallagher (1972) as cited in later literature (range 3^k ≤ X^{2/5−ε} for a fixed odd prime); the paper itself was not re-read. The announced ExtendedRiemannHypothesis gives an independent route.
2. Theorem 7: the effective Chebotarev bound with log d_L = O(hk) for the ray class field of conductor 3^k, and the uniform count of lattice points in the coset; standard, written once.
3. Theorem 3: the cited bound "at most d representative classes" for roots mod p^k, and randomized root finding mod p.

## 10. Open questions

1. One parameter. All hardness examples use two or three parameters. Is there a one-parameter family U(x, ȳ) with split-G_m or compact-conic generic fibre and NP-hard S_U?
2. Pell type: NP-hardness at fixed shape when the real quadratic field varies with the parameters (class groups of real quadratic orders).
3. A^n, n ≥ 2, unbounded: the NP bound and the CRT reduction to prime powers hold verbatim; is p-adic solvability of a fixed-shape system in n ≥ 2 variables decidable in (randomized) polynomial time, giving NP ∩ coNP?
4. Can the Las Vegas reductions be derandomised (deterministic construction of primes in the needed classes)?

## References

L. Adleman, K. Manders, NP-complete decision problems for binary quadratics, JCSS 16 (1978). M. Garey, D. Johnson, Computers and Intractability (1979), AN1. R. Kannan, A. Bachem, SIAM J. Comput. 8 (1979). H. W. Lenstra Jr., Integer programming with a fixed number of variables, Math. Oper. Res. 8 (1983). J. Berthomieu, G. Lecerf, G. Quintin, Polynomial root finding over local rings, AAECC 24 (2013). Q. Cheng, S. Gao, J. M. Rojas, D. Wan, Counting roots of polynomials over prime power rings (2017). A. Dwivedi, R. Mittal, N. Saxena, Counting basic-irreducible factors mod p^k in deterministic poly-time and p-adic applications, CCC 2019. P. X. Gallagher, Primes in progressions to prime-power modulus, Invent. Math. 16 (1972). M. Agrawal, N. Kayal, N. Saxena, PRIMES is in P (2004). J. C. Lagarias, A. M. Odlyzko, Effective versions of the Chebotarev density theorem (1977). J. C. Lagarias, Succinct certificates for the solvability of binary quadratic Diophantine equations, FOCS 1979; arXiv math/0611209. S. Goldwasser, S. Micali, Probabilistic encryption (1984). P. Shor (2011) and A. Schulz, C. Telha, arXiv 2007.09045 (divisor in an interval, NP-complete under randomized reductions assuming RH). M. Mamah, arXiv 2502.11402 (representation by binary forms reduced to group subset sum). Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
