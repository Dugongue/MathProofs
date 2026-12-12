# Proofs

## 1. Theorem 1

**Step 1 (a universal family over 𝔸¹).** By (★), ℤ is Diophantine in K:
- for K = ℚ, by 2611.16130;
- for general K, by 2612.08971 with abc_K, which holds by Alpöge statements 5/6.

Combined with DPRM and the universal c.e. relation, this gives a polynomial f(t, x₁, …, x_m) ∈ K[t, x] with: for every e, n ∈ ℕ, ∃x ∈ K^m f(⟨e,n⟩, x) = 0 ⇔ n ∈ W_e.

Let V = V(f) ⊂ 𝔸¹_t × 𝔸^m.

**Step 2 (compactification without new K-points).** Poonen (JEMS 2009, Prop. 7.2) constructs, over any number field K, a proper (Châtelet surface bundle) morphism π: Z → ℙ¹_K with π(Z(K)) = 𝔸¹(K): the fibre over ∞ has no K-point, and every other K-fibre has one. Viray (0908.4440) gives an explicit model over ℚ.

Let V̄ ⊂ ℙ¹_t × (ℙ¹)^m be the scheme-theoretic closure of V, and put

  W = V̄ ×_{(ℙ¹)^m} Z^m,

the fibre product along the last m factors. W is projective, with a morphism q: W → ℙ¹_t. For t₀ ∈ K:
- a K-point of W over t₀ maps to a K-point of V̄ whose x-coordinates lie in π(Z(K)) = 𝔸¹(K). Its t-coordinate is t₀ ∈ 𝔸¹. A point of V̄ lying in 𝔸^{1+m} is a point of V, because V is closed in 𝔸^{1+m}.
- conversely, every K-point of V lifts, because the relevant fibres of π have K-points.

So W_{t₀}(K) ≠ ∅ ⇔ ∃x ∈ K^m f(t₀, x) = 0.

**Step 3 (lines through a moving point).** Apply a65f333, Theorem 3, with B = ℙ¹ and the projective morphism q: W → B. It gives a smooth hypersurface H ⊂ ℙ^N_K and a closed immersion p: ℙ¹ → H such that the scheme Λ_{p(b)}(H) of lines through p(b) is W_b, functorially in test schemes over b. Taking K-points over the K-point b = ⟨e,n⟩:

  K-lines through p(⟨e,n⟩) ↔ W_{⟨e,n⟩}(K) ≠ ∅ ⇔ n ∈ W_e.

**Upper bound.** Enumerate K-lines and check incidence and containment.

**Bit length.** p is a fixed morphism, so the coordinates of p(m) are fixed forms evaluated at [m : 1]. ∎

**1″ (tame fields).** Fix H. The incidence I = {(x, ℓ) : x ∈ ℓ ⊂ H} is a projective scheme, and its image in H is a closed subset C.
- Over ℂ: x lies on a line iff x ∈ C(ℂ), which is decidable by Gröbner bases.
- Over ℝ: a real line through x is a real point of the fibre I_x. Its existence is a first-order statement over ℝ, decided by Tarski.
- Over 𝔽_q: everything is finite. ∎

## 2. Theorem 2

Let Y/ℚ, the anchor a, the embeddings i: E² → Y and j: E⁸ → Y be as in Hexagon 2612.00539, Theorem A:
- Y is smooth projective, geometrically simply connected, with ample canonical bundle;
- the R-class U_a of the anchor cuts out {(nP, n²P)} on i(E²) over every K/ℚ;
- R-equivalence on computable rational marks of j(E⁸) realises every ceer.

By 2612.00619, Thm 2.1 (with any very ample embedding of Y), there is a smooth hypersurface X/ℚ with F(X) ≅ Y scheme-theoretically over ℚ, hence over every K ⊇ ℚ.

A K-morphism g: ℙ¹_K → F(X) is the same as a family of lines over ℙ¹_K contained in X. Its image sweeps a surface ruled by lines (a scroll), or is a single line when g is constant. Two K-lines ℓ, ℓ′ are directly scroll-equivalent iff the corresponding points of Y(K) are directly R-equivalent. So scroll equivalence on K-lines is R-equivalence on Y(K).

Statements (a)–(c) are Theorem A and the field table of 2612.00539 (§§1–3), read through this dictionary. ℓ_a is the line of X corresponding to a ∈ Y(ℚ). ∎

## 3. What died
- **Fano threshold (Question 1).** For a fixed X of degree d ≤ N − 1 and p ∈ X, Λ_p = V(f₁, …, f_d) ⊂ ℙ^{N−1}, where the f_i are the Taylor components of the equation at p, and f₁ = 0 is the tangent hyperplane.
  - To realise a universal fixed-format family as Λ_{p(b)}, we tried f = x₀^{d−1}x₁ + Σ x₀^{d−i}(g_i + x₁h_i). It realises any given forms g_i at p = e₀, but smoothness along {x₁ = 0} is not controlled. No proof.
  - The d = 3 case meets intersections of a quadric and a cubic, where the Hasse principle is known only for nonsingular ones in many variables (Browning–Dietmann–Heath-Brown). Λ_p can be singular for special p.
- **Infinitely many lines through p(n).** The counts are infinite whenever positive: Châtelet fibres with a point are unirational. So this gives nothing beyond Σ⁰₁ without a finite-fold Diophantine representation, which is an open problem.
