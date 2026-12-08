# Pell-type conic families are NP-hard: for binary quadrics the real place decides nothing

Written proof, not independently audited.

## 0. Setting and summary

A fixed-shape family is a system U ∈ Z[a, ȳ] with parameters a ∈ Z^k given in binary; S_U = {a : U(a, ·) has an integer zero}. A Las Vegas reduction runs in expected polynomial time and is never wrong. "From announced ERH" means: using the statement, announced in December 2026 with the full proof not yet public, that for every number field F the function (s − 1)ζ_F(s) is entire and its zeros with Re s > 0 lie on Re s = 1/2 (statement ExtendedRiemannHypothesis.Statement).

Earlier results on conic families (two points at infinity): the split family (bv + c)w = a is NP-hard under Las Vegas reductions, unconditionally (Gallagher's theorem on primes in progressions to modulus 3^k); the compact family x² + b y² = a is NP-hard under Las Vegas reductions from announced ERH (via the class group of Z[3^k i]). The non-compact non-split case x² − b y² = a ("Pell type") was open. For a fixed real quadratic field the fundamental unit absorbs every 3-adic congruence (its image in the relevant quotient has bounded index), so that method gives nothing. Here the field varies with the instance and is chosen so that its fundamental unit is ≡ 1 modulo 3^k.

**Theorem 1 (PROVED from announced ERH).** The family

  x² − b y² = a,  parameters (a, b),

is NP-hard under Las Vegas reductions. Its fibres over {ab ≠ 0, b > 0 not a square} are smooth conics with two conjugate points at infinity, defined over Q(√b), and non-compact real locus. It is in NP (Lagarias). Hence it is not in coNP unless NP = coNP, and not in P unless NP ⊆ ZPP.

**Proposition 2 (PROVED, unconditional).** The two-parameter split family (bv + 2)w = a is NP-hard under Las Vegas reductions (Gallagher). So no third parameter is needed in the split case.

**Corollary 3.** Among fixed-shape conic families, every real type occurs for an NP-hard family: split (unconditional), compact non-split (announced ERH), non-compact non-split (announced ERH, Theorem 1). For binary quadrics neither the real place nor the splitting type decides the complexity. Contrast: for rank ≥ 3 the real place does decide (companion package IndefiniteTernaryQuadricFamiliesAndTheQuadricDichotomy).

## 1. The order Z[√D] with D = 9^k + 2

Fix k ≥ 2 and put m = 3^k, D = m² + 2, f = 3^k, O = Z[√D], O' = Z + fO = Z[f√D].

**Lemma 1.1 (units).** O^× = {±ε^j : j ∈ Z} with ε = m² + 1 + m√D. In particular every unit of O is ≡ ±1 (mod fO).

*Proof.* Units of Z[√D] correspond to integer solutions of x² − Dy² = ±1, generated (up to sign) by the fundamental solution, which is read off the continued fraction of √D. Since m < √D < m + 1/m: the first partial quotient is m; (√D + m)/(D − m²) = (√D + m)/2 lies in (m, m + 1/(2m)), so the next partial quotient is m with remainder (√D − m)/2; its reciprocal is 2(√D + m)/(D − m²) = √D + m, giving partial quotient 2m and remainder √D − m, the starting remainder. So √D = [m; m, 2m, m, 2m, …] with period 2. The period is even, so x² − Dy² = −1 has no solution, and the fundamental solution of x² − Dy² = 1 is the convergent [m; m] = (m² + 1)/m: indeed (m² + 1)² − (m² + 2)m² = 1. Finally ε = 9^k + 1 + 3^k √D ≡ 1 (mod 3^k O). ∎

**Lemma 1.2 (the 3-adic quotient).** D ≡ 2 (mod 3) is a non-residue, so 3 is inert in O and O_3 := O ⊗ Z_3 = Z_3[√D] is the unramified quadratic extension of Z_3. Let G = (O/fO)^× / (Z/fZ)^×. For β ∈ O prime to 3 with β ≡ ±1 (mod 3), write β = ±β_1 with β_1 ≡ 1 (mod 3) and put pr(β) := Im log β_1 mod 3^k ∈ 3Z_3/3^kZ_3 ≅ Z/3^{k−1}, where log is the 3-adic logarithm on 1 + 3O_3 and Im takes the coefficient of √D. Then:
(a) β ≡ an integer (mod fO) iff pr(β) = 0;
(b) pr is a homomorphism and pr(β̄) = −pr(β) (bar = conjugation √D ↦ −√D);
(c) g := 1 + 3√D satisfies v_3(pr(g)) = 1 exactly, so pr(g) generates Z/3^{k−1}.

*Proof.* Since 3 is odd, log: (1 + 3O_3)/(1 + 3^kO_3) → 3O_3/3^kO_3 is an isomorphism, and it carries the rational subgroup (1 + 3Z_3) onto 3Z_3. For β_1 ≡ 1 (mod 3): β_1 ∈ (1 + 3Z_3)(1 + 3^kO_3) iff log β_1 ∈ 3Z_3 + 3^kO_3 iff Im log β_1 ∈ 3^kZ_3. And β ∈ Z + 3^kO_3 ∩ O, i.e. β ≡ integer (mod fO), iff β_1 ∈ (1 + 3Z_3)(1 + 3^kO_3) (an element of Z_3^× (1 + 3^kO_3) that is ≡ 1 mod 3 lies in (1 + 3Z_3)(1 + 3^k O_3)). This gives (a); (b) is clear since conjugation commutes with log and negates Im. (c): log(1 + 3√D) = Σ_{j≥1} (−1)^{j+1}(3√D)^j / j; the √D-coefficient comes from odd j: 3 (j = 1), 9D (j = 3), and terms of 3-adic valuation ≥ j − v_3(j) ≥ 4 for odd j ≥ 5. So Im log g = 3(1 + 3D + O(27)), of valuation exactly 1. ∎

## 2. Prime sampling (the only place ERH is used)

**Lemma 2.1 (PROVED from announced ERH).** There is a Las Vegas algorithm that, given k, w with 0 ≤ w < 3^{k−1} and a finite exclusion set, outputs π ∈ O with π ≡ ±g^w (mod fO), N(π) = π π̄ = p a rational prime with p ∤ 6D, p not excluded, in expected time polynomial in k.

*Proof.* Let K = Q(√D), s the conductor of O in O_K, and 𝔪 = f s O_K. Let H = I(𝔪)/P', where I(𝔪) is the group of fractional O_K-ideals prime to 𝔪 and P' is the group of principal ideals (β) having a generator β ∈ O with β ≡ 1 (mod fO). P' contains the ray group mod 𝔪 (β ≡ 1 mod 𝔪 implies β ∈ 1 + fsO_K ⊂ 1 + fO), so by class field theory H ≅ Gal(L/K) for an abelian extension L/K; P' is stable under conjugation, so L/Q is Galois (and generalized dihedral). The target set is the class c = [(g^w)] ∈ H: a prime 𝔭 of O_K prime to 𝔪 lies in c iff 𝔭 ∩ O = πO with π ≡ ±g^w (mod fO) for some generator π (generators differ by units ±ε^j ≡ ±1). Its order satisfies h' := |H| ≤ h(O)·|(O/fO)^×| /2, and |(O/fO)^×| = 8·9^{k−1}.

*Counting.* Rational primes p ∤ 6D having a degree-one prime above them in c are those whose Frobenius in Gal(L/Q) lies in a conjugacy class C of size ≤ 2 with |C|/[L:Q] = 1/h'. The effective Chebotarev theorem of Lagarias and Odlyzko (1977), which needs exactly the Riemann hypothesis for ζ_L, gives
 |π_C(X) − li(X)/h'| ≤ c_1 ( X^{1/2} (log d_L + [L:Q] log X)/h' + log d_L ),
and log d_L ≤ [L:Q] (log d_K + log N(𝔪) + O(1)) = [L:Q]·O(k), with [L:Q] = 2h' ≤ 3^{O(k)}. For X = 3^{Ck} with C a large absolute constant, π_C(X) ≥ X/(2h' log X).

*Sampling.* Each prime ideal (π) in c with N(π) = p > 0 has exactly one generator with π > 0, π̄ > 0 and 1 ≤ π/π̄ < ε², because the totally positive units are ε^j and multiplication by ε multiplies π/π̄ by ε². So the elements to hit are the lattice points of the two cosets ±g^w + fO lying in the sector R_X = {(α, ᾱ) : α, ᾱ > 0, αᾱ ≤ X, 1 ≤ α/ᾱ < ε²} with αᾱ prime; there are at least X/(2h' log X) of them (minus the excluded ones). Cover R_X by J = ⌈2 log ε⌉ + 1 boxes B_j = {0 < α ≤ √X e^{(j+1)/2}, 0 < ᾱ ≤ √X e^{−j/2}}, j = 0, …, J − 1, each of area e^{1/2} X. Pick a coset sign and j uniformly, pick a uniform lattice point of the coset in B_j (the box sides are ≥ √X/ε, which exceeds the lattice scale f√D by a factor 3^{Ω(k)}, so counting and uniform sampling in boxes are elementary), and accept if it lies in R_X, has prime norm (AKS), and passes the exclusions. Each coset of fO has covolume 2f²√D in the (α, ᾱ)-plane, so each target point is output with probability ≥ (1/(2J))·(f²√D/(e^{1/2}X))·(1 − o(1)). The success probability per trial is therefore
 ≥ (X/(2h' log X)) · f²√D / (2J e^{1/2} X) ≫ f²√D / (h' log ε · log X) ≫ √D / (h(O) log ε · log X).
By the class number formula for orders, h(O)·log ε = h(O) R(O) ≤ √(disc O)·O(log disc O · log log disc O), unconditionally (upper bound L(1, χ) ≪ log d_K, and the order correction factor ∏_{p|s}(1 + 1/p) ≪ log log). So the success probability is ≫ 1/(k² log k · log X) = 1/poly(k). ∎

## 3. The reduction (Theorem 1)

Reduce PARTITION: positive integers w_1, …, w_n; are there ε_i ∈ {±1} with Σ ε_i w_i = 0? Let W = Σ w_i and choose k ≥ 2 with 3^{k−1} > 2W. Put D = 9^k + 2, f = 3^k.

1. By Lemma 2.1 find π_1, …, π_n ∈ O with π_i ≡ ±g^{w_i} (mod fO) and distinct primes p_i = N(π_i), p_i ∤ 6D.
2. Output a = p_1 ⋯ p_n and b = f² D = 9^k (9^k + 2).

*Correctness.* An integer solution (x, y) of x² − b y² = a is the same as α = x + y f√D ∈ O' = Z + fO with N(α) = a. Since a is prime to the conductor of O and to 3, the invertible O-ideal αO factors uniquely into prime ideals of norm p_i; each p_i splits as (π_i)(π̄_i), so αO = Π (π_i^{(σ_i)}) with π^{(1)} = π, π^{(0)} = π̄, and α = u Π π_i^{(σ_i)} with u ∈ O^×. By Lemma 1.1, u ≡ ±1 (mod fO). Every π_i and π̄_i is ≡ ±1 (mod 3), so by Lemma 1.2(a), α ∈ Z + fO iff pr(Π π_i^{(σ_i)}) = 0, and by Lemma 1.2(b), (c),

 pr(Π π_i^{(σ_i)}) = Σ_i ε_i w_i · pr(g),  ε_i = +1 if σ_i = 1, −1 if σ_i = 0.

Since pr(g) generates Z/3^{k−1}, this vanishes iff Σ ε_i w_i ≡ 0 (mod 3^{k−1}), iff Σ ε_i w_i = 0 because |Σ ε_i w_i| ≤ W < 3^{k−1}/2. Conversely, signs with Σ ε_i w_i = 0 give α = Π π_i^{(σ_i)} ∈ Z + fO of norm a, hence a solution. So (a, b) ∈ S_U iff the PARTITION instance is a yes-instance. All numbers have O(k + n k) bits.

*Consequences.* As usual for Las Vegas reductions: if S_U ∈ coNP then NP ⊆ coNP (for x ∉ L, a certificate is random bits on which the reduction halts, checkable because the primes and congruences are verified, together with a coNP certificate for the output); if S_U ∈ P then NP ⊆ ZPP. ∎

*Remark (where the earlier obstacle went).* For a fixed real quadratic field, the image of the fundamental unit in G has index bounded independently of k, and the quotient that carries the subset-sum structure collapses. Here the field moves with k and the fundamental unit lies in Z + 3^k O by construction, so the whole cyclic group Z/3^{k−1} survives. The regulator log ε ≈ 2k log 3 is small, which is what makes the sector sampling polynomial.

## 4. Proposition 2: the split family needs only two parameters

The earlier split-family reduction used (bv + c)w = a with c = 2^t mod 3^k carrying the target. Remove c as follows. Given SUBSET SUM (w_1, …, w_n; T), replace it by w'_i = 6w_i, w'_0 = 1, T' = 6T + 1 (a subset sums to T' iff it contains w'_0 and the rest sums to 6T); now T' is prime to 6. Let W' = Σ w'_i, choose k with 3^{k−1} > W', put M = 2·3^{k−1} = φ(3^k) and m ≡ T'^{−1} (mod M). Using Gallagher's theorem (or announced ERH) as in the earlier package, find distinct primes p_i ≡ 2^{m w'_i} (mod 3^k), and output a = Π p_i, b = 3^k.

Integral points of (bv + 2)w = a are divisors u = bv + 2 ≡ 2 (mod 3^k) of a. Since 2 is a primitive root mod 3^k: a positive divisor Π_{i∈I} p_i ≡ 2^{m Σ_I w'_i} is ≡ 2 iff m Σ_I w'_i ≡ 1 (mod M) iff Σ_I w'_i ≡ T' (mod M) iff Σ_I w'_i = T' (both lie in [0, M/2)). A negative divisor −Π_I p_i ≡ 2^{M/2 + m Σ_I w'_i} is ≡ 2 iff Σ_I w'_i ≡ T'(1 − M/2) ≡ T' + M/2 (mod M) (T' odd), impossible since Σ_I w'_i < M/2 ≤ T' + M/2 < M. ∎

## 5. Self-check (adversarial)

- *Quantifiers and uniformity.* The family x² − b y² = a is a single fixed polynomial; only (a, b) vary. The field Q(√b) = Q(√D) varies with the instance; this is allowed and is the point.
- *Integral vs rational.* Solutions are integral; the order is O' = Z[f√D], and α ∈ O' iff α ≡ integer (mod fO), used exactly.
- *All units accounted for.* α/Π π^{(σ)} is a unit of O (ideal equality in O, both elements prime to the conductor), not merely of O_K, and O^× was computed exactly from the continued fraction.
- *Randomness.* Only the construction of the primes is randomized; the output is checked deterministically (AKS, congruences), so the reduction never errs.
- *ERH use.* Exactly one place: Lemma 2.1, the Lagarias–Odlyzko bound for ζ_L, L the class field of H. The announced statement covers Dedekind zeta functions of all number fields, which is what that bound needs.
- *Weakest step.* Lemma 2.1: the constants in the Lagarias–Odlyzko bound and the discriminant bound for L, written once; and the reduction of uniform sampling in the sector to boxes.

## 6. Open questions

1. Unconditional (or deterministic) hardness for the Pell type: is there a prime-power-modulus analogue of Gallagher's theorem for ray classes of the moving fields Q(√(9^k + 2))?
2. One-parameter conic families (curve fibres over a one-dimensional base): NP-hard or always in NP ∩ coNP? Equivalent to asking whether a fixed affine surface can have NP-hard x-projection of its integral points.
3. Norm-form tori of degree ≥ 3 (varying cubic fields): the same idea needs a unit ≡ 1 (mod 3^k) (available in complex cubic fields with explicit units) plus joint control of the classes of the three degree-one primes above p; the latter is open here.

## References

K. Manders, L. Adleman, NP-complete decision problems for binary quadratics, JCSS 16 (1978). J. C. Lagarias, Succinct certificates for the solvability of binary quadratic Diophantine equations (FOCS 1979; arXiv math/0611209). J. C. Lagarias, On the computational complexity of determining the solvability or unsolvability of X² − DY² = −1, Trans. AMS 260 (1980). J. C. Lagarias, A. M. Odlyzko, Effective versions of the Chebotarev density theorem (1977). P. X. Gallagher, Primes in progressions to prime-power modulus, Invent. Math. 16 (1972). M. Agrawal, N. Kayal, N. Saxena, PRIMES is in P (2004). Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
