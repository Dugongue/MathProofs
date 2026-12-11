# Proofs

Label: given the 41 announced statements (Alpöge, Dec 2026; proofs not public). Used: statement 35 (`FourTermEquation.lean`) and, in Corollary 3.1 only, statement 36 (`FueterPolyaExplicit.lean`). Everything else is unconditional.

`ack` is the two-argument Ackermann–Péter function of Mathlib: ack(0, n) = n + 1, ack(m+1, 0) = ack(m, 1), ack(m+1, n+1) = ack(m, ack(m+1, n)). Thus ack(3, n) = 2^{n+3} − 3, and ack(4, n) is a tower of n + 3 twos minus 3. Put A = ack(13, 28) and A′ = ack(13, 30). These are fixed natural numbers.

h is the absolute logarithmic Weil height. For x ∈ F^k \ {0} it is the projective height. Over ℚ, h(x) = log max|xᵢ| for a primitive integer representative x.

## 0. Reading of statement 35

`OffLines` says the following. Let F be a number field, N ≥ 7 with N ≠ 8, and c, x ∈ F⁴. Suppose every cᵢ ≠ 0, Σ cᵢxᵢ^N = 0, and cᵢxᵢ^N + cⱼxⱼ^N ≠ 0 for all i ≠ j. Then

  (35)  N·h_L(x) ≤ h_L(c⁻¹) + A·Σ_{v ∈ Bad(c)} log Nv + ack(13, [F:ℚ] + 29)·(1 + log|D_F|).

Here c⁻¹ = (c₁⁻¹, …, c₄⁻¹), and Bad(c) is the set of finite places v with ord_v(cᵢ) ≠ 0 for some i. h_L is the Lean `logHeight`.

**Normalisation.** If h_L is the relative height d·h, then (35) for h_L implies (35) for h with the right-hand side multiplied by at most d. If h_L = h, nothing changes. Either way:

  (35′)  N·h(x) ≤ d·h(c⁻¹) + A·Σ_{Bad} log Nv + ack(13, d + 29)·(1 + log|D_F|),

with d = [F:ℚ]. This is the only form used below, so no conclusion depends on the normalisation. Over ℚ the two notions coincide.

**Remarks on the hypotheses.** The two-term condition forces at most one xᵢ to be 0: if xᵢ = xⱼ = 0, the pair sum vanishes. The case x₄ = 0 is allowed and gives a three-term equation with x₁x₂x₃ ≠ 0.

**Linearity over ℚ.** Write cᵢ = pᵢ/qᵢ in lowest terms and size(c) = Σ (log₂|pᵢ| + log₂|qᵢ| + 2).
- At every place, max_i |cᵢ⁻¹|_v ≤ ∏_i max(1, |cᵢ⁻¹|_v), so h(c⁻¹) ≤ Σ h(cᵢ) = Σ log max(|pᵢ|, |qᵢ|).
- A prime is in Bad(c) only if it divides some pᵢqᵢ, so Σ_{Bad} log p ≤ Σ log|pᵢqᵢ|.
- Hence B(c) := h(c⁻¹) + A·Σ_{Bad} log p + A′ ≤ (1 + A)·size(c) + A′. (D_ℚ = 1 and ack(13, 1 + 29) = A′.)

So over ℚ, statement 35 bounds N·h(x) by a fixed linear function of the input length.

## 1. Over ℚ

**Lemma 1.** Let x ∈ ℚ⁴ \ {0}.
(a) h(x) = 0 iff x is proportional to a vector in {0, ±1}⁴.
(b) If h(x) > 0 then h(x) ≥ log 2.
(c) For ε ∈ {0, ±1}⁴, Σ cᵢεᵢ^N depends only on the parity of N.

*Proof.* Take x primitive integral. Then h(x) = log max|xᵢ|. This is 0 iff all |xᵢ| ≤ 1, and otherwise it is ≥ log 2. For (c), εᵢ^N = εᵢ for N odd and εᵢ^N = εᵢ² for N even. ∎

**Theorem 1.** FT_ℚ ∈ NP.

*Proof.* Let q(s) = ⌈((1 + A)s + A′)/ln 2⌉ + 10. This is a fixed linear polynomial. Its coefficients are astronomically large but fixed, so the verifier can have them hard-wired, and nothing ever evaluates ack.

Certificate: N in binary and a primitive integer vector x.

Verifier, on input c of length s:
1. Check N ≥ 7 and N ≠ 8.
2. Check N·⌈log₂ max(2, max|xᵢ|)⌉ ≤ q(s) and N ≤ q(s). These are cheap comparisons of bit lengths.
3. Check cᵢ ≠ 0 for all i.
4. Check Σ pᵢ(∏_{j≠i} qⱼ)xᵢ^N = 0.
5. Check that every two-term subsum is nonzero.

After step 2, the integers in step 4 have at most s + q(s) + 2 bits. So the verifier runs in time polynomial in s.

Completeness. Suppose a solution exists.
- If it has height 0, Lemma 1(c) lets us take N ∈ {9, 10} and x ∈ {0, ±1}⁴.
- If it has positive height, Lemma 1(b) and (35′) give N log 2 ≤ N·h(x) ≤ B(c) ≤ (1 + A)s + A′. So N·log₂ max|xᵢ| ≤ q(s) − 10, N ≤ q(s), and step 2 passes. (A height-zero solution passes step 2 because N ≤ 10.)

Soundness is immediate. ∎

**Complements.**
- The complement of FT_ℚ is in coNP.
- Normalise solutions by taking x primitive with first nonzero coordinate positive. Then positive-height projective solutions (N, [x]) are in bijection with accepted certificates that have h(x) > 0. So their number is a #P function of c, and it is finite.
- Listing all solutions takes time 2^{O(B(c))} = 2^{O(size(c))} by enumerating all certificates.

**Corollary 1.1.** Let a, b, c ∈ ℚ^× be the input. Deciding whether ax^N + by^N + cz^N = 0 for some N ≥ 7, N ≠ 8, with xyz ≠ 0 and no vanishing two-term subsum, is in NP.

*Proof.* Use coefficients (a, b, c, 1) and require x₄ = 0 in the certificate. The two-term conditions of statement 35 for pairs (i, 4) say exactly that xᵢ ≠ 0. ∎

## 2. Over number fields

The input field is F = ℚ(θ), where f ∈ ℤ[t] is the monic minimal polynomial of θ, of degree d, with coefficients of absolute value ≤ H. Elements are given by rational coordinates in the basis 1, θ, …, θ^{d−1}. Let Δ = disc(f) ≠ 0.

**Lemma 2 (size of bounded-height elements).** Let α ∈ F with h(α) ≤ η. Then α = (aΔ)⁻¹ Σ_{k<d} b_k θ^k, where a ∈ ℤ_{>0}, a ≤ e^{dη}, b_k ∈ ℤ, and log|b_k| ≤ 2dη + 3d² log(2(d+1)(H+2)).

Conversely, an element with coordinates r_k/q (r_k ∈ ℤ, q ∈ ℤ_{>0}) has h ≤ log q + log Σ|r_k| + d log(H+2).

*Proof.*
1. Let a be the leading coefficient of the primitive integer minimal polynomial of α, of degree D | d. Then aα is an algebraic integer.
2. The Mahler measure is M(α) = a∏max(1, |αⱼ|) = e^{Dh(α)} ≤ e^{dη}. So a ≤ e^{dη} and |σ(α)| ≤ e^{dη} for every embedding σ.
3. Let i = [O_F : ℤ[θ]]. Then i² | Δ and i·O_F ⊆ ℤ[θ], so Δ·O_F ⊆ ℤ[θ]. Applied to aα ∈ O_F this gives Δaα = Σ b_k θ^k with b_k ∈ ℤ.
4. Apply the d embeddings. The Vandermonde matrix W = (σⱼ(θ)^k) has |det W| = |Δ|^{1/2} ≥ 1. The roots of f satisfy |σⱼ(θ)| ≤ H + 1.
5. By Cramer's rule and Hadamard's inequality, |b_k| ≤ |Δ|·a·e^{dη}·(√d)^d·(H+2)^{d²}.
6. Mahler's discriminant bound gives |Δ| ≤ d^d (√(d+1)·H)^{2d−2}.
7. Collecting terms gives the stated bound.

Converse. qα = Σ r_k θ^k is an algebraic integer with all conjugates ≤ Σ|r_k|·(H+2)^{d}. Hence h(qα) ≤ log Σ|r_k| + d log(H+2), and h(α) ≤ h(qα) + h(1/q). ∎

**Height gap.** If P ∈ P³(F) has h(P) > 0, then some ratio α = xᵢ/xⱼ (xⱼ ≠ 0) is neither 0 nor a root of unity. Projecting onto two coordinates does not increase the height, so h(P) ≥ h(xⱼ : xᵢ) = h(α) ≥ δ_d > 0.

Here δ_d is an explicit lower bound polynomial in 1/d, for example δ_d ≥ 2/(d (log 3d)³) (Voutier 1996; Dobrowolski 1979; cited by name, not opened). For non-integral α, the trivial bound h(α) ≥ (log 2)/d already holds. Only "δ_d ≥ 1/poly(d)" is used.

**Height-zero solutions over F.** These are x proportional to (ζ₁, …, ζ₄) with ζᵢ ∈ μ(F) ∪ {0}. Let w = |μ(F)|; φ(w) ≤ d gives w ≤ 2d². The value Σ cᵢζᵢ^N depends only on N mod w. A certificate is (N, ζ) with 9 ≤ N ≤ 9 + w and ζᵢ^{w} = 1, checked in F in polynomial time.

**Theorem 2.**
(a) For fixed d, FT_F ∈ NP uniformly over all F of degree d.
(b) With d part of the input, FT is decidable in time 2^{p(s)·ack(13, d+29)}, for a polynomial p and input length s.

*Proof of (a).* Let s be the input length.
- By Lemma 2 (converse), h(cᵢ) ≤ poly(s). So d·h(c⁻¹) ≤ d·Σh(cᵢ) ≤ poly(s).
- By the product formula, Σ_{v finite} |ord_v(γ)| log Nv ≤ 2d·h(γ) for γ ∈ F^×. Hence Σ_{Bad} log Nv ≤ 2dΣh(cᵢ) ≤ poly(s).
- log|D_F| ≤ log|Δ| ≤ poly(s).
- So (35′) gives N·h(x) ≤ B_F(c) ≤ poly(s)·(1 + ack(13, d + 29)). For fixed d this is poly(s).

A positive-height solution therefore has N ≤ B_F/δ_d and h(xᵢ/xⱼ) ≤ h(P) ≤ B_F/N for all ratios. Normalise one coordinate to 1. By Lemma 2, the other coordinates have polynomial-size power-basis representations.

As in Theorem 1, the verifier first rejects certificates whose N or coordinate lengths exceed a fixed polynomial bound, with constants hard-wired. It then computes xᵢ^N by repeated squaring in ℚ[t]/(f). Every intermediate power xᵢ^m (m ≤ N) has height ≤ m·h(xᵢ) ≤ B_F. By Lemma 2 its coordinates have polynomial size, so the computation is polynomial. The verifier then checks Σ cᵢxᵢ^N = 0 and the two-term conditions exactly. Height-zero solutions are handled as above. ∎

*Proof of (b).* Enumerate all N ≤ B_F/δ_d and all coordinate vectors allowed by Lemma 2 with η = B_F/N, and check each one.
- The number of candidates is 2^{poly(d, log H, B_F)}, and each check is polynomial in the same quantities.
- Since d ≤ s and B_F ≤ poly(s)·ack(13, d + 29), the time is at most g(s) = 2^{p(s)·ack(13, s + 29)}.
- For m ≥ 3 the function ack(m, ·) lies in the Grzegorczyk class E^m. Each row arises from the previous one by a limited iteration bounded in E^m (Grzegorczyk 1953; Rose, *Subrecursion*, 1984; cited by name, not opened). E^{13} contains 2^x and polynomials and is closed under composition, so g ∈ E^{13}.
- For n ≥ 3, a predicate decidable by a Turing machine within time bounded by an E^n function has its characteristic function in E^n (Ritchie 1963; Cobham; cited by name, not opened). Hence FT (field-uniform) ∈ E^{13}.
- For fixed d, g(s) = 2^{p(s)·const} is elementary. ∎

**Why the method stops at E^{13}.** All other terms in (35′) are polynomial in s. If the factor ack(13, d + 29) were replaced by a polynomial in d, the proof of (a) would give NP for d in unary. Whether the field-uniform problem is in NP, or even elementary, is open.

## 3. Injectivity of x^n + c y^n over ℚ

Fix n odd and c ∈ ℚ^×, c = a/b in lowest terms, and f(x, y) = x^n + c y^n.

**Lemma 3.**
(i) If c is an n-th power in ℚ, f is not injective on ℚ².
(ii) If c ∈ {±2, ±1/2}, f is not injective on ℚ².
(iii) Otherwise, let (x, y) ≠ (u, v) with f(x, y) = f(u, v). Put X = (x, y, u, v) and γ = (1, c, −1, −c). Then X solves Σγᵢ Xᵢ^n = 0, every two-term subsum is nonzero, and h(X) > 0.

*Proof.*
(i) If c = s^n, then f(−s, 1) = −s^n + s^n = 0 = f(0, 0).

(ii) The collisions are:
- f(1, 0) = 1 = f(−1, 1) for c = 2;
- f(1, 0) = 1 = f(−1, −1) for c = −2;
- f(0, 1) = 1/2 = f(1, −1) for c = 1/2;
- f(0, 1) = −1/2 = f(−1, −1) for c = −1/2.

Each holds for every odd n.

(iii) Assume c is not an n-th power (so neither is −c, as n is odd) and c ∉ {±2, ±1/2}. The six two-term subsums are:
- x^n + c y^n = 0 forces x = y = 0. The total then forces u^n + c v^n = 0, so u = v = 0, contradicting (x, y) ≠ (u, v).
- x^n − u^n = 0 forces x = u (odd n). Then c y^n = c v^n gives y = v. Contradiction.
- x^n − c v^n = 0 forces v = 0 and x = 0, since c is not an n-th power. The rest gives c y^n = u^n, so y = u = 0. Contradiction.
- c y^n − u^n = 0 is symmetric to the previous case.
- c y^n − c v^n = 0 forces y = v, and then x = u. Contradiction.
- −u^n − c v^n = 0 is symmetric to the first case.

So no two-term subsum vanishes, and γᵢ ≠ 0.

If h(X) = 0, then X = λε with ε ∈ {0, ±1}⁴, and ε₁ + cε₂ = ε₃ + cε₄ (n odd).
- If ε₂ = ε₄, then ε₁ = ε₃, so x = u and y = v. This is excluded.
- Otherwise c = (ε₃ − ε₁)/(ε₂ − ε₄) ∈ {0, ±1, ±2, ±1/2}. This is excluded: 0 by c ≠ 0, ±1 by (i), the rest by (ii). ∎

**Theorem 3.** Given statement 35: INJ ∈ coNP and UINJ ∈ coNP.

*Proof.* For γ = (1, c, −1, −c):
- h(γ⁻¹) = h(1 : 1/c : −1 : −1/c) = h(a : b : −a : −b) = log max(|a|, |b|) = h(c);
- Bad(γ) is the set of primes dividing ab.

So a collision as in Lemma 3(iii) with n ≥ 7 satisfies

  n log 2 ≤ n·h(X) ≤ B(c) := h(c) + A·log rad(ab) + A′.

The algorithm for the complement of INJ, on input (c, n) with n odd ≥ 7:
1. Decide whether c is an n-th power. If c = ±1, it is. Otherwise c = s^n needs n·h(s) = h(c) with h(s) ≥ log 2, so n ≤ h(c)/log 2, and the check is an integer n-th root of a and b. This is polynomial time.
2. Decide whether c ∈ {±2, ±1/2}.
3. Otherwise, a non-injectivity certificate is a pair of points with h(X) ≤ B(c)/n. Its size is polynomial in size(c). The verifier rejects unless n·log₂ max|Xᵢ| is at most a fixed linear bound in size(c), with constants hard-wired as in Theorem 1, so verifying f(x, y) = f(u, v) needs integers of O(size(c)) bits. If n > B(c)/log 2, no certificate exists and f is injective.

So the complement of INJ is in NP.

For UINJ, the complement is: c ∈ {±2, ±1/2}, or c is an n-th power for some odd n with 7 ≤ n ≤ h(c)/log 2, or some odd n ≤ B(c)/log 2 has a collision of height ≤ B(c)/n. A certificate (n, witness) has polynomial size. ∎

**Corollary 3.1 (c = 3).**
- 3 is not an n-th power for n ≥ 2, and 3 ∉ {±2, ±1/2}.
- For every odd n ≥ 7, injectivity of x^n + 3y^n on ℚ² holds iff there is no collision of height ≤ B(3)/n, with B(3) = (1 + A) log 3 + A′. This is a finite search.
- Statement 36 says it holds for every odd n ≥ T = (2^x)^[6](421).
- n = 1 is trivially non-injective. n = 3 fails unconditionally: 3³ + 3·(−2)³ = 27 − 24 = 3 = 0³ + 3·1³.
- n = 5 is excluded from statement 35 (N ≥ 7) and is untouched. ∎

**Consistency of 35 and 36.**
- ack is increasing in its first argument, so A′ = ack(13, 30) ≥ ack(4, 30) = tower(33 twos) − 3.
- Since 421 < 2^{65536} = tower(5), we have T < 2^{2^{2^{2^{2^{2^{tower(5)}}}}}} = tower(11).
- So B(3)/log 2 > A′ > T. The 35-threshold is far above the 36-threshold. Statement 36 is not a quantitative consequence of 35.
- The two never conflict, because both say only "injective beyond a threshold". Statement 37's `RatInjective(24 + 2·termsConst)` is a third threshold statement of the same shape, also consistent.

## 4. Self-check

- The Lean statement needs every cᵢ ≠ 0. In Theorem 1 the verifier checks this; for an input with some cᵢ = 0, FT is a different problem and is not claimed.
- N = 8 is excluded in all certificates. Lemma 1(c) uses N = 10, not 8, for even N.
- In Theorem 3, n ≥ 7 is required for statement 35 to apply. The exceptional cases (i) and (ii) are decided directly for every odd n.
- The normalisation issue (absolute or relative Lean height) is absorbed in (35′).
