# Murphy's law for the topology of rational points: proofs

Status: informal, not independently audited.

Throughout, a *variety* is a separated scheme of finite type over ℚ. For a quasi-projective variety Y ⊆ ℙ^M we give Y(ℝ) the Euclidean topology and the chordal metric

  d([x],[y])² = 1 − ⟨x,y⟩² / (|x|²|y|²),

which is a semialgebraic function with rational coefficients. A *ℚ-semialgebraic* subset of ℙ^M(ℝ) is one defined by a first-order formula over (ℝ; +, ·, <, rational constants) in homogeneous coordinates, invariant under scaling. For a closed subset Z of ℙ^M(ℝ) the function d(·, Z) is then ℚ-semialgebraic when Z is.

C(Y) denotes the closure of Y(ℚ) in Y(ℝ).

Arithmetical and analytical classes, many-one completeness, W_e (the e-th c.e. set), Inf = {e : W_e infinite} (Π⁰₂-complete), Cof = {e : W_e cofinite} (Σ⁰₃-complete), and Kleene's theorem that ill-foundedness of computable trees on ℕ is Σ¹₁-complete are classical (Rogers, *Theory of recursive functions*, §§14, 16; Soare, *Recursively enumerable sets and degrees*, Ch. IV). A Σ⁰₃-complete set is also written in the normal form A = {e : ∃k W_{h(e,k)} infinite} with h computable (any Σ⁰₃ set is ∃k of a Π⁰₂ relation, and Π⁰₂ relations many-one reduce to Inf uniformly).

Tarski–Seidenberg: the first-order theory of (ℝ; +, ·, <, 0, 1) is decidable. We use it only to decide, for rational data, sentences such as "∃t ∈ T with d(y,t) < r".

External inputs, each opened at source:
- [BB] Bhargava–Burungale, arXiv 2611.16130: ℤ is Diophantine in ℚ.
- [P] Poonen, "Existence of rational points on smooth projective varieties", arXiv 0712.1782v1, Theorem 1.3: for X projective over a number field k and U ⊆ X open, there are a regular projective variety Y and a morphism ψ: Y → X with ψ(Y(k)) = U(k); (Y, ψ) is computable from (k, X, U). Y is not asserted to be integral.

[P] is used only in the projective statements. Theorem A gives a route to every affine statement that uses [BB] alone.

---

## 0. Diophantine sets over ℚ

**Lemma 0.1.** Assume [BB]. Every c.e. subset S ⊆ ℚ^k is Diophantine over ℚ: there is a polynomial F ∈ ℚ[x_1..x_k, w_1..w_m] with S = {x : ∃w ∈ ℚ^m, F(x,w) = 0}, and F is computable from an index of S.

*Proof.* Let S' = {(p,q) ∈ ℤ^k × ℤ^k : q_i ≥ 1 for all i, (p_1/q_1, …, p_k/q_k) ∈ S}. It is c.e., so Diophantine over ℤ by the DPRM theorem (positivity by four squares). Then x ∈ S iff ∃p,q ∈ ℤ^k with q_i x_i = p_i and (p,q) ∈ S'. Replace "∈ ℤ" by the Diophantine definition of ℤ in ℚ from [BB], and replace a finite system G_1 = … = G_r = 0 by ΣG_j² = 0, which is equivalent over ℚ ⊂ ℝ. Every step is uniform. ∎

---

## 1. Theorem A (bounded witnesses)

**Theorem A.** For every Diophantine S ⊆ ℚ^k there is an affine variety V ⊆ 𝔸^k × 𝔸^N over ℚ such that
(i) the projection π: V → 𝔸^k satisfies π(V(ℚ)) = S;
(ii) V(ℝ) ⊆ ℝ^k × [−1,1]^N, so π: V(ℝ) → ℝ^k is proper.
V is computable from F. With Lemma 0.1, this applies to every c.e. S.

*The gadget.* Let K ⊆ 𝔸¹_a × 𝔸^7 be defined by

  y² + z² = 1,  1 − 3z² = a·h,  h² + κ_1² + κ_2² + κ_3² + κ_4² = 1.

**Lemma 1.1.** For a ∈ ℚ the fibre K_a has a rational point iff a ≠ 0. All real points of K have (y, z, h, κ) ∈ [−1,1]^7.

*Proof.* Boundedness is clear from the two sphere equations. If a = 0 then 3z² = 1, which has no rational solution. Let a ≠ 0. Rational points are dense on the unit circle (stereographic projection), and the circle contains the real point (√(2/3), 1/√3) where 1 − 3z² = 0. So there is a rational (y,z) on the circle with |1 − 3z²| ≤ |a|. Put h = (1 − 3z²)/a ∈ ℚ ∩ [−1,1]. Then 1 − h² is a non-negative rational, hence a sum of four rational squares (Lagrange), which gives κ. ∎

The fibre K_0 has real points, z = ±1/√3, but no rational point. A *proper* family over the a-line cannot do this. If K_0(ℚ_p) were empty for some p, properness would make the set of a with K_a(ℚ_p) ≠ ∅ closed in ℚ_p, so it would also miss a = p^n for large n. The gadget works because K(ℚ_p) is not compact: the circle y² + z² = 1 is unbounded p-adically when p ≡ 1 mod 4. [P, Proposition 6.2] gives the projective counterpart: a smooth projective family over ℙ¹ with exactly one rational fibre lacking a rational point, where the obstruction is Brauer–Manin.

*Proof of Theorem A.* Let S = {x : ∃w ∈ ℚ^m, F(x,w) = 0}, and let D be the degree of F in w. Stereographic projection (c,s) ↦ s/(1+c) is a bijection from the rational points of the unit circle other than (−1,0) onto ℚ, with inverse w ↦ ((1−w²)/(1+w²), 2w/(1+w²)). Put

  G(x,c,s) = ∏_{i}(1+c_i)^D · F(x, s_1/(1+c_1), …, s_m/(1+c_m)),

a polynomial. Let V be defined, in the variables x, (c_i, s_i, y_i, z_i, h_i, κ_{i1..i4})_{i ≤ m}, by

  c_i² + s_i² = 1, (y_i, z_i, h_i, κ_i) ∈ K_{1+c_i} for each i, and G(x,c,s) = 0.

Rational points of V have 1 + c_i ≠ 0 by Lemma 1.1. So w_i = s_i/(1+c_i) is defined, and G = 0 is equivalent to F(x,w) = 0. Conversely, every (x,w) with F(x,w) = 0 lifts to a rational point of V, by the inverse stereographic map and Lemma 1.1 with a = 1 + c_i ≠ 0. This proves (i). Every coordinate other than x lies on a unit sphere, which proves (ii). ∎

**Corollary A.1.** With V as in Theorem A, π(C(V)) = closure of S in ℝ^k.

*Proof.* "⊆" holds by continuity. For "⊇", let x ∈ closure(S) and choose v_n ∈ V(ℚ) with π(v_n) → x. The witness coordinates lie in a compact set, so a subsequence converges to some v ∈ V(ℝ) (V(ℝ) is closed). Then v ∈ C(V) and π(v) = x. ∎

---

## 2. Theorem B (value sets and their closures)

A *c.e. closed* subset of a computable metric space with a fixed computable dense set Q (here Q = ℙ¹(ℚ)^k ⊂ ℙ¹(ℝ)^k, or ℚ^k ⊂ ℝ^k) is either ∅ or the closure of a c.e. subset of Q.

**Theorem B.** Assume [BB] and [P].
(B1) For every c.e. S ⊆ ℚ^k there are a regular projective variety Y over ℚ and a morphism g: Y → (ℙ¹)^k with g(Y(ℚ)) = S. (Y, g) is computable from an index of S. Conversely, for any variety Y and morphism g: Y → (ℙ¹)^k, the set g(Y(ℚ)) is c.e.
(B2) If Y is proper, then g(C(Y)) = closure of g(Y(ℚ)) in ℙ¹(ℝ)^k.
(B3) Consequently, the sets g(C(Y)), for Y regular projective over ℚ and g: Y → (ℙ¹)^k, are exactly the c.e. closed subsets of ℙ¹(ℝ)^k that are closures of subsets of ℚ^k. With ℙ¹(ℚ)^k in place of ℚ^k, every c.e. closed subset occurs (apply (B1) on each of the 2^k affine charts and take a disjoint union).
(B4) The same holds with ℝ replaced by ℚ_p, or by ∏_{v ∈ Σ} ℚ_v for a finite set Σ of places, Y(ℚ) embedded diagonally.

*Proof.* (B1) Write S = pr(V_0(ℚ)) with V_0 ⊆ 𝔸^{k+m} closed (Lemma 0.1). Let X be the closure of V_0 in (ℙ¹)^{k+m} and U = V_0 = X ∩ 𝔸^{k+m}, which is open in X. [P] gives a regular projective Y and ψ: Y → X with ψ(Y(ℚ)) = U(ℚ) = V_0(ℚ), computably. Put g = pr ∘ ψ. Then g(Y(ℚ)) = pr(V_0(ℚ)) = S. The converse holds because Y(ℚ) is c.e. and g is computable on it.
(B2) Y(ℝ) is compact and g is continuous, so g(C(Y)) is compact and contains g(Y(ℚ)). Hence it contains its closure. The reverse inclusion is continuity.
(B3) follows from (B1) and (B2).
(B4) Y(ℚ_p) is compact for projective Y, and so is a finite product of such spaces. The argument of (B2) applies word for word. ∎

---

## 3. Theorem C (the compactness law)

**Theorem C (upper bounds).** Let Y ⊆ ℙ^M be quasi-projective over ℚ and T ⊆ Y(ℝ) a ℚ-semialgebraic set. Uniformly in (Y, T):
(C1) if T is open in Y(ℝ), then "C(Y) ∩ T ≠ ∅" is Σ⁰₁;
(C2) if T is compact, then it is Π⁰₂;
(C3) if T is closed in Y(ℝ), then it is Σ⁰₃.
The complements are Π⁰₁, Σ⁰₂ and Π⁰₃.

*Proof.* (C1) An open set meets C(Y) iff it meets Y(ℚ). Enumerate Y(ℚ) and test membership in T by Tarski–Seidenberg.

(C2) We claim C(Y) ∩ T ≠ ∅ ⟺ ∀n ∃y ∈ Y(ℚ): d(y, T) < 1/n. "⇒" is clear. For "⇐", pick y_n with d(y_n, T) < 1/n and t_n ∈ T with d(y_n, t_n) < 1/n. By compactness of T, a subsequence t_n → t ∈ T, and then y_n → t in ℙ^M(ℝ). Since Y(ℝ) carries the subspace topology and t ∈ Y(ℝ), t ∈ C(Y). For rational y, the inner condition "∃t ∈ T: d(y,t)² < 1/n²" is a sentence with rational parameters, decidable by Tarski–Seidenberg.

(C3) Let Ȳ be the Zariski closure of Y in ℙ^M and Z = Ȳ ∖ Y, which is closed. Put T_j = {t ∈ cl_{ℙ^M(ℝ)}(T) : d(t, Z(ℝ)) ≥ 1/j} (or T_j = cl(T) if Z(ℝ) = ∅). Then T_j is compact and ℚ-semialgebraic, uniformly in j. Moreover T_j ⊆ T: a point of cl(T) outside Z(ℝ) lies in Y(ℝ) and in the closure of T relative to Y(ℝ), which is T. Finally T = ∪_j T_j, because Z(ℝ) is compact and disjoint from T. So C(Y) ∩ T ≠ ∅ ⟺ ∃j C(Y) ∩ T_j ≠ ∅, which is ∃ of a Π⁰₂ relation by (C2). ∎

**Theorem C (sharpness on one fixed variety).** Assume [BB], [P]. There are one regular projective variety Y* over ℚ, a morphism g*: Y* → (ℙ¹)^4, and computable families of ℚ-semialgebraic sets such that, with C* = C(Y*):
(a) for open T¹_{e,n} ⊆ Y*(ℝ): {(e,n) : C* ∩ T¹_{e,n} ≠ ∅} is Σ⁰₁-complete;
(b) for compact T²_e = g*^{-1}(point): {e : C* ∩ T²_e ≠ ∅} is Π⁰₂-complete;
(c) for T³_e closed in U*(ℝ), U* = g*^{-1}(𝔸^4) a Zariski-open subset of Y*: {e : C* ∩ T³_e ≠ ∅} is Σ⁰₃-complete.
Without [P], the same holds for the affine variety V* of Theorem A attached to the same set S*, with tests π^{-1}(·).

*Construction.* Fix a Σ⁰₃-complete set in normal form A = {e : ∃k W_{h(e,k)} infinite}. Fix a computable enumeration (q_j) of ℚ ∩ [0,1] and put A_e = {q_j : j ∈ W_e}. Let S* ⊆ ℚ^4 be the union of four *tagged* pieces (e, k, n range over ℕ):

  tag 1: (e, n, 0, 1) with n ∈ W_e;
  tag 2: (e, 0, 2^{−n}, 2) with n ∈ W_e;
  tag 3: (e, k, 2^{−n}, 3) with n ∈ W_{h(e,k)};
  tag 4: (e, x, 0, 4) with x ∈ A_e.

S* is c.e. Let (Y*, g*) be given by (B1), so that g*(Y*(ℚ)) = S* and, by (B2), g*(C*) = closure(S*). For any K ⊆ ℙ¹(ℝ)^4,

  C* ∩ g*^{-1}(K) ≠ ∅ ⟺ closure(S*) ∩ K ≠ ∅.   (★)

Points carrying different tags are at distance ≥ 1 in the fourth coordinate, and so are points whose first coordinates (integers) differ.

*Proof of (a).* Let T¹_{e,n} = g*^{-1}(open box of radius 1/3 about (e,n,0,1)). An open set meets the closure of S* iff it meets S*. The only point of S* in the box is (e,n,0,1), and it lies in S* iff n ∈ W_e. The upper bound is (C1).

*Proof of (b).* Let T²_e = g*^{-1}(e,0,0,2), a real algebraic subset of the compact space Y*(ℝ). By (★), C* meets it iff (e,0,0,2) ∈ closure(S*). The points of S* near (e,0,0,2) are (e,0,2^{−n},2) with n ∈ W_e. They accumulate at (e,0,0,2) iff W_e is infinite. So e ↦ T²_e reduces Inf. The upper bound is (C2).

*Proof of (c).* Let L_e = {e} × ℝ × {0} × {3} ⊂ 𝔸^4(ℝ), which is closed and not compact, and T³_e = g*^{-1}(L_e), which is closed in U*(ℝ). Since U*(ℝ) is open in Y*(ℝ), C* ∩ T³_e = C(U*) ∩ T³_e, and the upper bound is (C3) applied to U*. By (★), C* meets T³_e iff closure(S*) contains a point (e, y, 0, 3) with y ∈ ℝ. Points of S* within distance 1/3 of such a point have tag 3, first coordinate e and second coordinate an integer k with |k − y| < 1/3. If y is not an integer, a small neighbourhood contains none. If y = k, the point is in the closure iff W_{h(e,k)} is infinite. Points with k → ∞ have no limit in 𝔸^4. Hence C* ∩ T³_e ≠ ∅ ⟺ ∃k W_{h(e,k)} infinite ⟺ e ∈ A.

*Affine version.* Apply Theorem A to S* to get V* and π. By Corollary A.1, π(C(V*)) = closure(S*) in ℝ^4. The same three computations go through with T = π^{-1}(·). All test sets are now closed in V*(ℝ), and π^{-1}(point) is compact by properness. ∎

**Remark C.4 (the invariant).** The level of "the closure of the rational points meets T" is fixed by one bit of topology of T: open gives Σ⁰₁, compact gives Π⁰₂, and closed but not compact gives Σ⁰₃. Each bound is attained on one fixed variety. For projective Y every closed T is compact, so Σ⁰₃ needs a non-proper ambient variety, here the open U* or the affine V*.

---

## 4. Theorem D (the universal fibre family; Mazur's question)

For the fixed (Y*, g*) put

  C_e = {x ∈ [0,1] : (e, x, 0, 4) ∈ g*(C*)}.

By (★) and the tag separation, C_e = closure(A_e). Every c.e. closed subset of [0,1] has the form closure(A_e) for some e. So:

**Theorem D0 (realisation of all c.e. closed sets).** As e varies, the fibres C_e of the closure of the rational points of the single variety Y*, read through g*, run through *all* c.e. closed subsets of [0,1]. Consequently, for every property 𝒫 of closed subsets of [0,1], the index set {e : C_e ∈ 𝒫} *equals* {e : closure(A_e) ∈ 𝒫}: the topology of rational points on one fixed variety has every complexity that c.e. closed sets have.

Concrete instances follow.

**D1. Emptiness.** C_e = ∅ ⟺ W_e ∩ (indices of [0,1]) = ∅. This is Π⁰₁-complete.

**D2. Covering an interval.** "[0,1] ⊆ C_e" is Π⁰₂-complete. Upper bound: it holds iff every rational open interval meeting [0,1] meets A_e. Hardness: use the computable family A'_e = {j/2^n : n ∈ W_e, 0 ≤ j ≤ 2^n}, which is A_{f(e)} for computable f. Its closure contains [0,1] iff W_e is infinite, and is finite otherwise.

**D3. Mazur's finiteness question.**

*Proposition D3.1 (upper bound, intrinsic, every projective variety).* For projective Y over ℚ, the statement "C(Y) has finitely many connected components" is Σ⁰₃, uniformly in Y. The same holds for any c.e. closed subset of a compact ℙ^M(ℝ) given by a c.e. dense set D.

*Proof.* Let 𝔅 be the set of finite unions of closed chordal balls with centres in ℙ^M(ℚ) and positive rational radii. We claim C(Y) has at least N+1 components iff there are pairwise disjoint B_0, …, B_N ∈ 𝔅 with Y(ℚ) ⊆ ∪B_i and Y(ℚ) ∩ B_i ≠ ∅ for every i.

(⇐) C(Y) ⊆ ∪B_i, because the union is closed. The sets C(Y) ∩ B_i are disjoint, closed, nonempty and cover C(Y), so each is clopen in C(Y). Each component lies in one of them, so there are at least N+1 components.

(⇒) C(Y) is compact metric. In a compact Hausdorff space, components equal quasi-components, so N+1 distinct components can be separated by a partition of C(Y) into N+1 nonempty clopen sets P_i. Let δ > 0 be their minimal mutual distance. Cover each P_i by finitely many closed balls with rational centres within δ/6 of P_i and radius δ/6, and let B_i be their union. The B_i are pairwise disjoint and Y(ℚ) ⊆ C(Y) ⊆ ∪B_i. Each P_i is relatively open and nonempty, and Y(ℚ) is dense in C(Y), so Y(ℚ) meets P_i ⊆ B_i.

Disjointness of the B_i is decidable by Tarski–Seidenberg. "Y(ℚ) ⊆ ∪B_i" is Π⁰₁ and "Y(ℚ) ∩ B_i ≠ ∅" is Σ⁰₁. So "at least N+1 components" is Σ⁰₂, and "finitely many" = ∃N ¬(at least N+1) is Σ⁰₃. ∎

*Proposition D3.2 (hardness on the fixed family).* {e : C_e has finitely many connected components} is Σ⁰₃-complete.

*Proof.* The upper bound is D3.1 for subsets of [0,1]. For hardness, given e let D_e = {0} ∪ {1/n : n ≥ 1} ∪ ⋃_{n ∈ W_e} (ℚ ∩ [1/(n+1), 1/n]). This is A_{f(e)} for computable f, and its closure is {0} ∪ {1/n} ∪ ⋃_{n∈W_e} [1/(n+1), 1/n]. If W_e ⊇ [N, ∞), the closure is [0, 1/N] together with finitely many points and intervals, so it has finitely many components. If W_e is coinfinite, then for each n ∉ W_e the open interval (1/(n+1), 1/n) misses the closure, while points of the closure lie on both sides of it. These infinitely many gaps give infinitely many components. So e ↦ f(e) reduces Cof. ∎

**D4. Countability.** {e : C_e is uncountable} is Σ¹₁-complete, and "countable" is Π¹₁-complete.

*Upper bound.* By Cantor–Bendixson, a closed C ⊆ ℝ is uncountable iff it contains a perfect set. That happens iff there is a map σ ↦ I_σ from 2^{<ω} to rational open intervals with: cl(I_{σi}) ⊆ I_σ; cl(I_{σ0}) ∩ cl(I_{σ1}) = ∅; length(I_σ) ≤ 2^{−|σ|}; and every I_σ meets C. (Given such a map, each branch z defines the point ∩ cl(I_{z|n}). It is a limit of points of C, so it lies in C, and distinct branches give distinct points. Conversely, a perfect subset yields such intervals.) For C = closure(A_e), "I_σ meets C" iff I_σ meets A_e, which is Σ⁰₁. So uncountability is ∃(function) followed by an arithmetical condition, which is Σ¹₁.

*Hardness.* Use Kleene's normal form: for every Σ¹₁ set B there is a computable f such that e ∈ B iff the computable tree T_{f(e)} ⊆ ℕ^{<ω} is ill-founded. For a tree T let N(T) be the prefix closure of {(σ_1, τ_1, …, σ_n, τ_n) : σ ∈ T, τ ∈ {0,1}^n}. Its infinite paths are the interleavings of a path of T with an arbitrary binary sequence, so [N(T)] ≅ [T] × 2^ω. Code finite sequences ρ = (r_1..r_n) ∈ ℕ^{<ω} by β(ρ) = 0^{r_1}1 0^{r_2}1 … 0^{r_n}1, and points by κ(z) = Σ_i 2z_i 3^{−i}. Here β is a homeomorphism from ℕ^ℕ onto the binary sequences with infinitely many 1s, and κ is a homeomorphism onto the Cantor set. Put x_ρ = κ(β(ρ)0^∞) ∈ ℚ and D_T = {x_ρ : ρ ∈ N(T)}, which is A_{f'(e)} for computable f'.

Let ρ_j be distinct nodes with x_{ρ_j} → x = κ(z). If z has infinitely many 1s, then z = β(a) and for each m the ρ_j eventually extend a|m, so a ∈ [N(T)]. If z has finitely many 1s, then x = x_ρ for some finite ρ. Hence closure(D_T) ⊆ {x_ρ : ρ ∈ ℕ^{<ω}} ∪ κβ([N(T)]). If T is well-founded, this set is countable. If a ∈ [T], then for every b ∈ 2^ω the interleaving c of a and b lies in [N(T)] and κβ(c) = lim x_{c|m} ∈ closure(D_T). Since κβ is injective, this gives uncountably many points. ∎

**D5. p-adic and adelic forms.** Fix a prime p. Let S_p = {(p^{−e}, p^n) : n ∈ W_e} ⊂ ℚ², and let (Y_p, g_p) come from (B1). By (B4), g_p(closure of Y_p(ℚ) in Y_p(ℚ_p)) = p-adic closure of S_p. Points with first coordinate p^{−e'}, e' ≠ e, stay at p-adic distance ≥ 1 from p^{−e}. So the p-adic closure of Y_p(ℚ) meets the compact set g_p^{−1}(p^{−e}, 0) iff W_e is infinite. The upper bound Π⁰₂ is the argument of (C2) with the test "|g_p(y) − (p^{−e},0)|_p < p^{−n}", which is decidable for rational y. For a finite set of places Σ ∋ p, apply (B4) to the diagonal closure in ∏_{v∈Σ} Y_p(ℚ_v) with test set g_p^{−1}(p^{−e},0) × ∏_{v ≠ p} Y_p(ℚ_v). So:

*Corollary D5.1 (weak approximation at a test set).* On one fixed regular projective variety over ℚ, deciding whether the closure of the rational points in ∏_{v∈Σ} Y(ℚ_v) meets a given product of compact algebraic test sets is Π⁰₂-complete.

---

## 5. What depends on what

- Theorem A and Lemma 1.1: unconditional. Applying Theorem A to c.e. sets uses [BB].
- Theorems B and C (projective) and D: [BB] and [P, Thm 1.3].
- Theorem C (affine): [BB] only, through Theorem A.
- Proposition D3.1: unconditional (Tarski–Seidenberg).
- Classical computability: Inf, Cof, Kleene normal form.

## 6. What is not proved

1. *Intrinsic hardness of Mazur's question.* D3.2 is about the closure of the value set g*(Y*(ℚ)), equivalently the image of C* under g*. A connected-component count in C* itself can exceed that of its image. Whether "C(Y) has finitely many components" is Σ⁰₃-complete as Y ranges over smooth projective varieties is open. The upper bound D3.1 is intrinsic.
2. *Point membership.* "Is a given algebraic point P ∈ Y(ℝ) in C(Y)?" is Π⁰₂ for every Y by (C2). We get completeness only for the fibres g*^{−1}(point), not for single points, because the real fibres of g* are not controlled.
3. *Integrality.* Y* is regular projective but not asserted geometrically integral, because [P] does not assert it. The companion package MazurConjectureFailsForSmoothProjectiveVarieties passes to geometrically integral pieces non-effectively. That suffices for one fixed variety, but it splits C* into finitely many pieces, and completeness of each piece does not follow formally.
4. *Zariski analogue.* Whether Zariski density of rational points (as the variety varies) is Π⁰₂-complete is open here. Kozachinskiy–Pasten–Vidaux (arXiv 2611.17124, §2) prove the Turing-degree statement that Zariski closure computation decides Inf.
