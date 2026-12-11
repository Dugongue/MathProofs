# Perturbed quadratic value sets are multiplicatively primitive: full proofs

## 0. Definitions

ℕ = {1, 2, 3, ...}. For D ⊆ ℕ write D(X) = |D ∩ [1, X]|. A set R ⊆ ℕ is *m-reducible* if R = A·B = {ab : a ∈ A, b ∈ B} with A, B ⊆ ℕ and |A|, |B| ≥ 2; otherwise *m-primitive*. R is *totally m-primitive* if every R' ⊆ ℕ that agrees with R on [K, ∞) for some K is m-primitive (Hajdu–Sárközy, Definition 1.6 of Part III).

A polynomial f ∈ ℚ[x] is *integer-valued* if f(ℤ) ⊆ ℤ. Put M_f = f(ℤ) ∩ ℕ.

**Definition (o-perturbation).** Let θ > 0. A set R ⊆ ℕ is an *o(X^θ)-perturbation* of P ⊆ ℕ if |(R △ P) ∩ [1, X]| = o(X^θ).

Note: if R is an o(X^θ)-perturbation of P, so is every finite modification of R. So "every o(X^θ)-perturbation of P is m-primitive" already implies "every o(X^θ)-perturbation of P is totally m-primitive".

## 1. Statements

**Theorem 1 (quadratics).** Let f(x) = αx² + βx + γ be an integer-valued quadratic with α > 0, and let Δ = β² − 4αγ.
(a) If Δ ≠ 0, then every o(X^{1/2})-perturbation of M_f is totally m-primitive. More strongly, if R ⊆ ℕ satisfies |(R ∖ M_f) ∩ [1, X]| = o(X^{1/2}) and limsup_X |R ∩ M_f ∩ [1, X]| / X^{1/2} > 0, then R is totally m-primitive.
(b) If Δ = 0, then M_f itself is m-reducible: M_f = {1, m²}·M_f for m = s + 1, where r/s = −β/(2α) in lowest terms. So the conclusion of (a) fails with zero changes.
(c) (Sharpness of the error scale.) For every such f there is an m-reducible R with |(R △ M_f) ∩ [1, X]| = O(X^{1/2}).

**Theorem 2 (shifted scaled powers).** Let k ≥ 2, a, b ∈ ℕ, c, d ∈ ℤ, and f(x) = a(bx + c)^k + d.
(a) If d ≠ 0, the statements of Theorem 1(a) hold with exponent 1/k in place of 1/2.
(b) If d = 0, M_f = {1, (b+1)^k}·M_f is m-reducible.

**Corollary 3 (D(n)-sets and triangular D(n)-sets).** Fix an integer n.
(i) If n ≠ 0, let Q_n = {N ∈ ℕ : N + n is a perfect square}. Every o(X^{1/2})-perturbation of Q_n is totally m-primitive. (Shift c = −n of the collection's theorem; included for the D(n) reading.)
(ii) For every n ∈ ℤ, including n = 0, let T_n = {N ∈ ℕ : N + n = r(r+1)/2 for some integer r ≥ 0}. Every o(X^{1/2})-perturbation of T_n is totally m-primitive.
(iii) (Bipartite triangular D(n)-graphs.) If a < a' are positive integers, the number of b ≤ X such that both ab + n and a'b + n are triangular numbers is O_{a,a',n}(log X).

In D(n) language: (ii) says that no product set A·B with |A|, |B| ≥ 2 can coincide, up to o(X^{1/2}) errors, with the set of N for which N + n is triangular. Here the edge relation "ab + n triangular" is exactly the triangular D(n)-pair relation of Filipin–Fujita–Jurasić.

## 2. The four-cycle lemma

Let f be as in Theorem 1 with Δ ≠ 0. Choose L ∈ ℕ with 2Lα, Lβ ∈ ℤ, so that every value 2αx + β (x ∈ ℤ) lies in (1/L)ℤ. Put g(N) = 4αN + Δ. The identity 4α f(x) + Δ = (2αx + β)² gives

  N ∈ M_f  ⟹  g(N) = s_N² for some s_N ∈ (1/L)ℤ, s_N ≥ 0.   (2.1)

Consider the bipartite graph on ℕ ⊔ ℕ with u joined to v when uv ∈ M_f.

**Lemma 2.1.** Let u < u', v < v' with uv ≥ |Δ|/(2α), and suppose uv, uv', u'v, u'v' ∈ M_f. Then

  L²|Δ|(u' − u)(v' − v) ≥ uv.   (2.2)

*Proof.* A direct expansion gives

  g(uv)g(u'v') − g(uv')g(u'v) = 4αΔ(uv + u'v' − uv' − u'v) = 4αΔ(u' − u)(v' − v).

Put p = s_{uv}s_{u'v'} and q = s_{uv'}s_{u'v}; both lie in (1/L²)ℤ and p² − q² = 4αΔ(u' − u)(v' − v) ≠ 0. Hence p ≠ q and |p − q| ≥ 1/L². Since g is increasing and the smallest of the four products is uv, each g-value is at least g(uv) ≥ 4αuv − |Δ| ≥ 2αuv, so each s is at least (2αuv)^{1/2} and p, q ≥ 2αuv. Therefore

  4α|Δ|(u' − u)(v' − v) = |p − q|(p + q) ≥ (1/L²)·4αuv,

which is (2.2). ∎

**Consequence 2.2 (fixed pair).** For fixed u < u', #{v ≤ X : uv, u'v ∈ M_f} = O_{u,u',f}(log 2X).
*Proof.* Fix η > 0 with L²|Δ|(u' − u)η < u. If v < v' lie in one interval [(1+η)^j, (1+η)^{j+1}) and uv ≥ |Δ|/(2α), then v' − v < ηv, so L²|Δ|(u' − u)(v' − v) < uv, contradicting (2.2). So each such interval contains at most one admissible v. The finitely many v with uv < |Δ|/(2α) add O(1). ∎

Note that L²Δ = (Lβ)² − (2Lα)(2Lγ) is a nonzero integer (γ = f(0) ∈ ℤ), so L²|Δ| ≥ 1.

**Consequence 2.3 (thin rectangles).** Put ρ = 1 + 1/(2L²|Δ|), and I_i = [ρ^i, ρ^{i+1}) for i ≥ 0. If ρ^{i+j} ≥ |Δ|/(2α), the graph restricted to I_i × I_j has no four-cycle.
*Proof.* For u < u' in I_i and v < v' in I_j: u' − u < (ρ − 1)u, v' − v < (ρ − 1)v and uv ≥ ρ^{i+j} ≥ |Δ|/(2α). So L²|Δ|(u' − u)(v' − v) < L²|Δ|(ρ − 1)²uv ≤ uv/4 < uv, contradicting (2.2). ∎

## 3. Sparse factors give few products in M_f

**Lemma 3.1.** If A(X) = o(X^{1/2}) and B(X) = o(X^{1/2}), then |(A·B) ∩ M_f ∩ [1, X]| = o(X^{1/2}).

*Proof.* (Same as Step 2 of the collection's proof, with the constants of §2.) Bound the count by the number of pairs (a, b) ∈ A × B with ab ≤ X and ab ∈ M_f. If a ∈ I_i, b ∈ I_j and ab ≤ X then i + j ≤ L_X := ⌊log_ρ X⌋. The rectangles with ρ^{i+j} < |Δ|/(2α) are finitely many bounded boxes and contribute O(1). In every other rectangle count all edges. A four-cycle-free bipartite graph with parts of sizes m, n ≥ 1 has at most m√n + n edges (each pair of left vertices has at most one common neighbour, so Σ_v C(d_v, 2) ≤ C(m, 2); Cauchy–Schwarz gives E²/n − E ≤ m(m−1)). Let m_i = |A ∩ I_i| = O(ρ^{i/2}) and n_j = |B ∩ I_j| = O(ρ^{j/2}). For i ≤ j (so i ≤ L_X/2 and j ≤ L_X − i): since Σ_{j ≤ L_X − i} ρ^{j/4} ≪ ρ^{(L_X − i)/4}, the double sum Σ_i Σ_j m_i √n_j is ≪ Σ_{i ≤ L_X/2} ρ^{i/2 + (L_X − i)/4} = ρ^{L_X/4} Σ_{i ≤ L_X/2} ρ^{i/4} ≪ ρ^{3L_X/8} = O(X^{3/8}) = o(X^{1/2}).
For the linear term n_j: Σ_{i ≤ L_X/2} Σ_{j ≤ L_X − i} n_j ≤ Σ_{i ≤ L_X/2} B(ρ^{L_X − i + 1}). With ε_X = sup_{t ≥ ρ^{L_X/2}} B(t)/t^{1/2} → 0, this is ≤ ε_X ρ^{(L_X+1)/2} Σ_{i ≥ 0} ρ^{−i/2} = o(X^{1/2}). The range i > j is symmetric with A and B exchanged. ∎

## 4. Proof of Theorem 1

(a) Let R satisfy E(X) := |(R ∖ M_f) ∩ [1, X]| = o(X^{1/2}) and limsup |R ∩ M_f ∩ [1, X]|/X^{1/2} = λ > 0. Suppose R = A·B with |A|, |B| ≥ 2. Fix a < a' in A. For each b ∈ B with b ≤ X, both ab and a'b lie in R ∩ [1, a'X]. Since b ↦ ab and b ↦ a'b are injective, at most 2E(a'X) such b have ab ∉ M_f or a'b ∉ M_f. The remaining b have ab, a'b ∈ M_f and number O(log 2X) by Consequence 2.2. Hence B(X) ≤ 2E(a'X) + O(log 2X) = o(X^{1/2}); symmetrically A(X) = o(X^{1/2}). Lemma 3.1 then gives |R ∩ M_f ∩ [1, X]| = o(X^{1/2}), contradicting λ > 0. So R is m-primitive. Every finite modification of R satisfies the same two hypotheses, so R is totally m-primitive.

If R is an o(X^{1/2})-perturbation of M_f, both hypotheses hold: E(X) ≤ |(R △ M_f) ∩ [1, X]|, and M_f(X) ≥ c_f X^{1/2} for large X (the x ∈ ℤ with 0 < f(x) ≤ X are those with Δ < (2αx + β)² ≤ 4αX + Δ, about 2(X/α)^{1/2} of them, and each value has at most two preimages), so |R ∩ M_f ∩ [1, X]| ≥ M_f(X) − o(X^{1/2}) ≥ (c_f/2)X^{1/2}.

(b) If Δ = 0, then f(x) = α(x − r/s)² = (α/s²)(sx − r)² with r/s = −β/(2α) in lowest terms, s ≥ 1. Let m = s + 1 (so m ≥ 2 and m ≡ 1 mod s). Then m(sx − r) = sx' − r with x' = mx − r(m − 1)/s ∈ ℤ, so m² f(x) = f(x'). Hence m² M_f ⊆ M_f and M_f = {1, m²}·M_f is m-reducible.

(c) Let R be the set of positive squares. It is m-reducible (R = R·R), and R(X), M_f(X) = O(X^{1/2}), so |(R △ M_f) ∩ [1, X]| = O(X^{1/2}). ∎

## 5. Proof of Theorem 2

(a) Let f(x) = a(bx + c)^k + d with d ≠ 0. For N ∈ M_f with N > d write N − d = a s_N^k with s_N = |bx + c| ∈ ℕ (for odd k, N − d > 0 and a > 0 force bx + c > 0). For u < u', v < v' with all four products in M_f and uv ≥ 2|d| + a:

  (uv − d)(u'v' − d) − (uv' − d)(u'v − d) = −d(u' − u)(v' − v),

and the left side is a²(p^k − q^k) with p = s_{uv}s_{u'v'}, q = s_{uv'}s_{u'v} ∈ ℕ. So p ≠ q, and since p, q ≥ ((uv − d)/a)^{2/k} ≥ 1,

  |d|(u' − u)(v' − v) = a²|p^k − q^k| ≥ a²k·min(p, q)^{k−1} ≥ a²k((uv − d)/a)^{2 − 2/k} ≥ ak(uv − d) ≥ uv,

using 2 − 2/k ≥ 1, (uv − d)/a ≥ 1 and uv − d ≥ uv/2. This is (2.2) with L²|Δ| replaced by |d|. Consequences 2.2 and 2.3 (with ρ = 1 + 1/(2|d|)), Lemma 3.1 with exponent 1/k (now m_i = O(ρ^{i/k}), n_j = O(ρ^{j/k}), and the double sum is ≪ Σ_{i ≤ L_X/2} ρ^{i/k + (L_X − i)/(2k)} ≪ ρ^{3L_X/(4k)} = O(X^{3/(4k)}) = o(X^{1/k})), and §4 go through verbatim with 1/2 replaced by 1/k; M_f(X) ≍ X^{1/k}.

(b) If d = 0: (b + 1)(bx + c) = b((b + 1)x + c) + c, so (b + 1)^k f(x) = f((b + 1)x + c) and M_f = {1, (b+1)^k}·M_f (Hajdu–Sárközy, Part II, Theorem 3.1 records the same decomposition). ∎

Remark. Every quadratic is of the form (1/(4α))(2αx + β)² − Δ/(4α), i.e. a rational shifted scaled square; Theorem 1 handles the rational coefficients through the constant L.

## 6. Proof of Corollary 3

(i) f(x) = x² − n, Δ = 4n ≠ 0; M_f = Q_n. Apply Theorem 1(a).
(ii) f(x) = x(x + 1)/2 − n is integer-valued with α = 1/2, β = 1/2, γ = −n, so Δ = 1/4 + 2n = (8n + 1)/4 ≠ 0 for every integer n. Also M_f = T_n: r(r+1)/2 over r ∈ ℤ takes exactly the values over r ≥ 0 (r ↦ −1 − r). Apply Theorem 1(a).
(iii) Consequence 2.2 for this f. ∎

## 7. What is used from the literature

- The four-cycle determinant method and the rectangle counting of §§2–3 are those of the proof recorded in solved-conjectures, results/hajdu-sarkozy-shifted-power-perturbations (for f(x) = x^k + c); we re-derived every step with the constants above.
- Hajdu–Sárközy, Part I (Acta Arith. 184 (2018)), Theorem 4.1: M_f totally m-primitive for quadratic f ∈ ℤ[x] iff f ≠ a(bz + c)². Part II (Acta Arith. 186 (2018)), Theorem 3.1: the analogue for degree ≥ 3. Theorems 1 and 2 upgrade the "only if" side of these for quadratics and shifted scaled powers from "the set itself" to "every o(X^{1/k})-perturbation".
