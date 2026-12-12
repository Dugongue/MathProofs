# Proofs

Q ∈ ℤ[e, n, y_1, …, y_m] is fixed throughout, and R_e^F = {n ∈ ℕ : ∃y ∈ F^m, Q(e, n, y) = 0}.

## 1. Algebraically closed fields

By Chevalley's theorem, applied after quantifier elimination for ACF, the set {(a, b) ∈ F² : ∃y Q(a, b, y) = 0} is constructible and defined over ℤ. Fix e. The fibre over a = e is a constructible subset of F, and every constructible subset of the line is finite or cofinite. Intersecting with ℕ gives a finite or cofinite set.

The quantifier-free formula φ(a, b) is computable from Q. For each e, φ(e, b) is a Boolean combination of conditions f_i(b) = 0 with f_i ∈ ℤ[b], obtained by substituting e. So both the finite exceptional set and the default answer are computable from e. In characteristic p one uses ℕ → 𝔽_p ⊂ F, and the same argument works. ∎

## 2. Real closed fields

By Tarski, the section in b ∈ F is semialgebraic, so it is a finite union of points and intervals. Its trace on ℕ is finite or cofinite. The formula is computable, so the endpoints are computable real algebraic numbers. Decidability follows, uniformly in e. ∎

## 3. ℚ_p

**Polynomial time.** By Macintyre's quantifier elimination for ℚ_p in the language of rings with the predicates P_k = {nonzero k-th powers}, the formula ∃y Q(a, b, y) = 0 is equivalent to a quantifier-free φ(a, b), computable from Q. φ is a Boolean combination of atoms f(a, b) = 0 and P_k(f(a, b)) with f ∈ ℤ[a, b].

For integers e and n, the value z = f(e, n) is an integer of bit length O(ℓ(e) + ℓ(n)), and it is computed in polynomial time. The atom z = 0 is immediate. For P_k(z) with z ≠ 0:
1. Write z = p^v·u with p ∤ u. This is v ≤ ℓ(z) divisions.
2. z is a k-th power in ℚ_p iff k | v and u is a k-th power in ℤ_p^×.
3. By Hensel's lemma, a unit u is a k-th power iff u mod p^{2v_p(k)+1} is a k-th power in (ℤ/p^{2v_p(k)+1})^×. That modulus is a constant depending only on k and p, so the test is a finite table lookup.

So every atom is evaluated in polynomial time, and so is φ. ∎

**The example.** Take p = 7, and the set S = {n ∈ ℕ : v₇(n² − 2) is even}. Note n² − 2 ≠ 0 for integers n.

*Existential definition.* For z ∈ ℚ₇,

  z ∈ ℤ₇ ⟺ ∃w, w² = 1 + 7z².

- If z ∈ ℤ₇, then 1 + 7z² ≡ 1 mod 7, which is a square by Hensel.
- If v(z) < 0, then v(1 + 7z²) = 1 + 2v(z) is odd, so 1 + 7z² is not a square.

So "y₂, y₃ ∈ ℤ₇ and y₂y₃ = 1" says that y₂ is a unit. Then n² − 2 = y₁²y₂ with y₂ a unit forces v(n² − 2) = 2v(y₁), which is even. Conversely, if v(n² − 2) = 2j, take y₁ = 7^j and y₂ = (n² − 2)/7^{2j}. Collecting all unknowns gives one system over ℚ₇. A system becomes one equation over ℚ₇ through an anisotropic form, because ℚ₇ is not algebraically closed. So S is a section of one fixed Q.

*S is not 7-automatic.* Since 3² = 9 ≡ 2 mod 7, 2 has a square root α ∈ ℤ₇ with digits α_0 = 3, α_1, α_2, … in base 7. The root −α has first digit 4 ≠ 3. For an integer n, v(n² − 2) = v(n − α) + v(n + α), and at most one summand is positive, since v(2α) = 0.

Read base-7 numbers least significant digit first; automatic sets are closed under reversal, so the reading direction does not matter. For a word beginning with digit 3, v(n − α) is the length of the common prefix of the word with (α_i). The sequence (α_i) is not eventually periodic, because α ∉ ℚ.

Suppose a finite automaton recognises S. Let w_k = α_0 ⋯ α_{k−1}. By pigeonhole there are k < k′ such that w_k and w_{k′} lead to the same state. Let r be the least index with α_{k+r} ≠ α_{k′+r}. It exists: otherwise the sequence would be periodic from k on with period k′ − k.

For j ≥ 0, let z_j = α_k ⋯ α_{k+j−1} δ_j, where δ_j ∉ {0, α_{k+j}, α_{k′+j}}. Such a digit exists, since there are 7 digits. The top digit δ_j is nonzero, so the words are canonical encodings.
- The word w_k z_j agrees with α in exactly k + j digits.
- The word w_{k′} z_j agrees with α in k′ + j digits if j ≤ r, and in exactly k′ + r digits if j > r.

Take j ∈ {r + 1, r + 2} with k + j ≢ k′ + r mod 2. Then exactly one of w_k z_j and w_{k′} z_j lies in S. But both words lead to the same state, a contradiction. ∎

## 6. Place law

- By rows 1–3, every section over ℂ, ℝ or ℚ_p is in P.
- If a fixed object over such a field had an NP-hard section under polynomial-time many-one reductions, then NP ⊆ P.
- Every section is decidable, so none is undecidable.
- Rows 4 and 5 are cited. ∎

## 7. 𝔽_q((t))

Encode n ∈ ℕ as an element of 𝔽_q[t], for example by its base-q digits as coefficients. This map is polynomial-time, and it is necessary, since ℕ → 𝔽_q is not injective. The section is then decidable if the existential theory of (𝔽_q((t)); +, ·, 0, 1, t) is decidable. Denef and Schoups prove this assuming resolution of singularities in characteristic p. We claim nothing unconditional. ∎
