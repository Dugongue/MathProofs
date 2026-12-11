# Proofs

Status: informal, not independently audited. Label: given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 1 and 13.

Notation is as in UnitEquationsOverNumberFieldsInTheInputAreInNPAndCoNP (§0 there): l_S, h, (0.1), Lemma 0 (statement 1 gives RH for finite-order Hecke L-functions), the Northcott constant c_*, the counting Lemma 0.3, (A′) and Theorem A. Here K, f, θ, m, s are fixed, and n is the input length. All constants depending only on (K, m, s) are hard-wired: a ℤ-basis of O_K, a fundamental system of units and μ_K, a set of representatives of Cl_K, and the table 𝒯 described below.

## 1. Fixed-field tools (unconditional, deterministic)

**Table 𝒯.** Let C_K := 2^{d(d−1)/2}|D_K|^{1/2}. 𝒯 lists every integral ideal 𝔠 of O_K with N𝔠 ≤ C_K, its class in Cl_K, and a generator when 𝔠 is principal. 𝒯 is finite and depends only on K.

**Lemma 1.1 (class and generator of an ideal).** Given an integral ideal 𝔞 by a ℤ-basis, one can compute [𝔞] ∈ Cl_K deterministically in polynomial time, and also a generator when 𝔞 is principal. The generator has height ≤ (1/d)log N𝔞 + O_K(1).

*Proof.* Reduce the lattice 𝔞 with LLL for the T_2 form Σ|σ(x)|², using rational approximations as in Buchmann's analysis. The first vector γ satisfies T_2(γ) ≤ 2^{d−1}λ_1². By Hermite's bound, λ_1² ≤ γ_d·(covolume)^{2/d}, where γ_d ≤ d and the covolume of 𝔞 for T_2 is 2^{−r_2}N𝔞|D_K|^{1/2}. With AM–GM, |N(γ)| ≤ (T_2(γ)/d)^{d/2} ≤ 2^{d(d−1)/2}·N𝔞·|D_K|^{1/2} = C_K·N𝔞. So 𝔠 := γ𝔞^{−1} is integral with N𝔠 ≤ C_K. Look up 𝔠 in 𝒯. Then [𝔞] = [𝔠]^{−1}. If 𝔞 is principal, so is 𝔠 = (δ), and γ/δ generates 𝔞. Its height is h(γ) + O(1). Since |σ(γ)| ≤ T_2(γ)^{1/2}, this is ≤ (1/d)log N𝔞 + O(1). ∎

**Lemma 1.2 (SPLIT_K ⇒ SUG_K).** Given the prime ideals of S, a basis of O_S^× modulo μ_K can be computed deterministically in polynomial time. Its elements have height O(log P).

*Proof.* Let S = {𝔭_1, …, 𝔭_t}, t ≤ ds. Compute the classes [𝔭_j] by Lemma 1.1. The kernel M of ℤ^t → Cl_K, e ↦ Π[𝔭_j]^{e_j}, has index ≤ h_K. Its Hermite basis has entries ≤ h_K in absolute value. For a basis vector e write e = e⁺ − e⁻. Lemma 1.1 gives generators α⁺ of Π𝔭_j^{e⁺_j} and α⁻ of Π𝔭_j^{e⁻_j}, which are principal because e ∈ M and both parts are products of the same classes. Put η_e := α⁺/α⁻. The η_e (e in the basis of M), together with the fixed fundamental units, form a basis of O_S^× modulo μ_K, because x ↦ (v_{𝔭_j}(x))_j maps O_S^× onto M with kernel O_K^×. Heights: h(η_e) ≤ (2/d)h_K Σ_j log N𝔭_j + O(1) = O(log P). ∎

**Lemma 1.3 (SUG_K ⇒ SPLIT_K).** Given p and a basis of O_S^× modulo μ_K for S = {𝔭 | p}, the prime ideals above p, with their residue degrees and the corresponding factorisation of f mod p, can be computed deterministically in polynomial time. (For the finitely many p dividing [O_K : ℤ[θ]], use a hard-wired table.)

*Proof.* The valuation map v: O_S^× → ℤ^S has image of finite index (≤ h_K). If p is inert, or totally ramified (one prime), there is nothing to do. Otherwise |S| ≥ 2 and the image has rank ≥ 2. The vector v(p) = (e_𝔭)_𝔭 spans a line, so some basis element γ has v(γ) not proportional to v(p).

Multiply γ by a power of p to make it integral. This adds a multiple of v(p) to v(γ), so v(γ) stays non-proportional to v(p). Take N := 1 + max_𝔭 v_𝔭(γ); this is polynomial in the bit size of γ as given. The ideal 𝔡 := γO_K + p^NO_K = Π_𝔭 𝔭^{min(v_𝔭(γ), Ne_𝔭)} = Π_𝔭 𝔭^{v_𝔭(γ)} is computed by Hermite normal form.

𝔡 is not a power of pO_K, since v(γ) is not proportional to v(p). Coprime refinement of the family {𝔡, pO_K} under ideal sums and quotients, deterministic and polynomial, splits pO_K into coprime factors. Repeating with all basis elements separates every prime above p: the joint valuation vectors span ℚ^S, so no two primes above p remain unseparated. For each prime 𝔭 = (p, g(θ)) one recovers g as the minimal polynomial of θ in O_K/𝔭, by linear algebra over 𝔽_p. The g's, with multiplicities e_𝔭, give the factorisation of f mod p (Kummer–Dedekind, since p ∤ [O_K : ℤ[θ]]). ∎

**Corollary 1.4.** SUG_K ≡ SPLIT_K under deterministic polynomial-time reductions. This is Result 1, first clause.

## 2. Solving the equations relative to SPLIT_K (13)

**Theorem 2.1.** Given 13 and the prime ideals of S, SUE_K is decided, and its non-degenerate solutions are listed, in deterministic polynomial time.

*Proof.* Let L := U_{m+1}(d)(1 + H + Λ_S), with Λ_S ≤ log|D_K| + dΣ log p_i, so L is linear in n. By Lemma 1.1 of the companion package (small witnesses, from (A′) and Theorem A), solvability is witnessed inside Φ^m with Φ = {x ∈ O_S^× : h(x) ≤ L}, and every non-degenerate solution lies in Φ^m.

Enumerate Φ exactly, without approximation in the input-dependent part. For x ∈ Φ, |v_𝔭(x)| ≤ dL/log 2, so the valuation vector lies in a box with (2dL/log 2 + 1)^{ds} = poly(n) points. Keep those lying in M. For each such vector u, the element η^u (basis of Lemma 1.2, exponents read off from the Hermite basis of M) has height O(L·log P). Every x ∈ Φ with that valuation vector is x = ζ·η^u·ε with ζ ∈ μ_K and ε = Π ε_j^{k_j} a unit of height ≤ L + h(η^u). Since the fundamental units are fixed, |k_j| ≤ C_K'·(L + h(η^u)) = poly(n), so there are poly(n)^{r_1+r_2−1} candidates. The rank is fixed. Compute each candidate exactly as an element of K: products of poly(n) many elements of poly-size height. Keep those with h(x) ≤ L, computing h exactly from the valuations and from the archimedean absolute values to sufficient precision; a slightly larger L is harmless. Then test all |Φ|^m tuples. ∎

**Corollary 2.2 (TM_F).** Given 13 and SPLIT_K for K = ℚ(α), α a root of an irreducible factor of F(t, 1) of degree ≥ 2 (or K = ℚ if F splits completely), TM_F is solved in deterministic polynomial time.

*Proof.* By Corollary 4 of the companion package, the z_i are ≤ C(F)(1 + Σ log p_j), using 13. Enumerate z ∈ [0, poly(n)]^s, polynomially many for fixed s. For each z the equation F(x, y) = ±m_z, with m_z = Πp_i^{z_i}, is a Thue equation with factored right side. As in the companion package, γ = b_0(x − αy) is an S-unit of K of height poly(n), so the list Φ of Theorem 2.1 contains it. Read off (x, y) from the coordinates on 1, α, or use two linear factors when F splits completely. ∎

## 3. Results 2, 3, 4: removing the oracle

- **Result 2 (ZPP from 13).** Compute SPLIT_K by distinct-degree factorisation (deterministic) followed by Cantor–Zassenhaus equal-degree factorisation. The latter is Las Vegas in expected time poly(d, log p), and its output is checked. The rest is deterministic by Theorem 2.1 and Lemma 1.2.
- **Result 3 (FP from 1 + 13).** By the theorem of Rónyai quoted in the introduction of arXiv 0811.3165 (opened), f can be factored modulo p deterministically under GRH, for all but finitely many primes p, in time polynomial in |Gal(f/ℚ)| and log p. For fixed f this is polynomial in log p. The finitely many exceptional primes, together with the primes dividing [O_K : ℤ[θ]], are covered by a hard-wired table.

  The GRH used in such factoring algorithms is for constructing power non-residues in finite fields 𝔽_{p^k}, i.e. RH for finite-order Hecke L-functions of number fields. Statement 1 gives this by Lemma 0 of the companion package (ζ of the abelian extension factors into those L-functions). We have not opened Rónyai's paper. If it needs RH for non-abelian Artin L-functions, statement 3 (with 1) supplies that, and the label becomes 1 + 3 + 13.

  Hence SPLIT_K ∈ FP, and Theorem 2.1 and Corollary 2.2 give FP.
- **Result 4 (quadratic K).** K = ℚ(√D) with D fixed. Splitting p ∤ 2D means finding √D mod p. Schoof's algorithm (cited by name) does this deterministically in time poly(log p) for fixed D. So SPLIT_K ∈ FP unconditionally, and 13 alone gives FP. ∎

## 4. Result 5: the exponent side

**Proposition 4.1.** Suppose an algorithm lists all solutions of TM_{xy(x+y)}, with s fixed and the primes in the input, in time poly(n). Then there is a polynomial Q_s such that every coprime triple a + b = c with ω(abc) ≤ s satisfies log c ≤ Q_s(log rad(abc)).

*Proof.* Input the primes of abc, so n = O(log rad(abc) + s). The pair (x, y) = (a, b) is a solution: xy(x + y) = abc is ± a product of the input primes, and gcd(a, b) = 1. The output has length poly(n) and contains c. ∎

Statement 13 implies the conclusion: by Theorem 2.1 over K = ℚ, no splitting is needed. Unconditionally, the best known bounds for abc triples with bounded ω are of the form log c ≪_s P^{1+o(1)} with P the largest prime, which is exponential in log rad(abc) (Baker's method; Stewart–Yu, cited by name). Statement 1 has no known bearing on it. So the exponent half of Result 3 needs an input of Subspace or abc strength.

**Proposition 4.2 (Thue with factored m, statement 1 alone).** Fix F of degree r ≥ 3 with nonzero discriminant, and fix w. Given 1, all solutions of F(x, y) = m can be listed in deterministic polynomial time, from the input m together with its factorisation, with ω(m) ≤ w.

*Proof.*
- For fixed F, every solution has log max(|x|, |y|) ≤ c(F)·(1 + log|m|). This is unconditional, by Baker's method (Bugeaud–Győry's explicit Thue bound, linear in log|m| for fixed F; cited by name).
- Split the primes of m (statement 1, as in Result 3). Then γ = b_0(x − αy) is an S-unit of height poly(log|m|), with S the primes above those of m. Enumerate as in Theorem 2.1.
- Statement 13 is not needed: the exponents are prescribed. ∎

## 5. Result 6: the splitting side

**Proposition 5.1.** Let h_K = 1, and let NORM_K be the search problem: given p, find γ ∈ O_K with N(γ) = ±p, or report that none exists. Let ROOT_f be the problem: given p ∤ [O_K : ℤ[θ]]·disc f, find a root of f mod p or report that none exists. Then NORM_K ≡ ROOT_f under deterministic polynomial-time reductions.

*Proof.*
- (≤) A root r gives the degree-1 prime 𝔭 = (p, θ − r). Since h_K = 1, Lemma 1.1 gives a generator γ, with N(γ) = ±p. If f has no root mod p, there is no prime of degree 1 above p, hence no element of norm ±p.
- (≥) Given γ with N(γ) = ±p, the ideal γO_K is a prime of degree 1 above p. The image of θ in O_K/γO_K ≅ 𝔽_p is a root of f, computed by linear algebra. ∎

**Corollary 5.2.** For K with h_K = 1, an algorithm computing SUG_K (or SUE_K together with the group) deterministically in polynomial time gives deterministic polynomial-time root finding for f modulo primes. This follows from Lemma 1.3 directly.

For non-abelian K, deterministic root finding of f mod p is not known unconditionally. The introduction of arXiv 0811.3165 (opened) surveys the known cases, all of which use GRH except special cyclotomic ones, and its GRH-free main theorem returns only "a factor or an automorphism". So the splitting half of Result 3 needs a derandomisation input. Among the 41 statements only 1 (with 3) supplies one. ∎

## 6. Summary of dependencies

| Step | Input |
|---|---|
| exponent and height range poly(log P) | 13 (via Theorem A, A′) |
| splitting p deterministically | 1 (Rónyai under GRH; Lemma 0) |
| class of an ideal, generators, unit exponents | unconditional, fixed K (Lemma 1.1, 1.2) |
| enumeration and testing | unconditional |
