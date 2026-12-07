# Proofs

Throughout, k is a field of characteristic 0 (the main case is k = C), A₁ = A₁(k) = k⟨x, ∂⟩/(∂x − x∂ − 1) is the first Weyl algebra and D₁ = D₁(k) is its skew field of fractions (A₁ is a left and right Ore domain). Commutators are [u, v] = uv − vu. For f ∈ k(x) we write f' = df/dx, so that [∂, f] = f' in D₁.

A *positive existential* formula is a finite disjunction of finite systems of equations, preceded by existential quantifiers. In a division ring the condition u ≠ 0 is positive existential (∃v, uv = 1), so the positive existential and the existential theories have the same complexity.

Languages. L_x = {0, 1, +, ·, x}, L_∂ = {0, 1, +, ·, ∂}, L_θ = {0, 1, +, ·, θ} with θ = x∂, L_{x,∂} = L_x ∪ {∂}. Coefficients are integers (rational coefficients are expressible by clearing denominators).

## 1. Two standard embeddings

**Lemma 1.1 (pseudo-differential operators).** Let (K, ′) be a differential field of characteristic 0. The ring K((∂⁻¹)) of formal series Σ_{i ≤ N} f_i ∂^i, with multiplication determined by ∂^i f = Σ_{j ≥ 0} binom(i, j) f^{(j)} ∂^{i−j} for all i ∈ Z, is a division ring containing K[∂]. Hence it contains the skew field of fractions K(∂) of K[∂]; for K = k(x) it contains D₁.

This is classical (Schur; see e.g. the treatment of pseudo-differential operators in the theory of the KP hierarchy). An injective homomorphism from an Ore domain into a division ring extends to its skew field of fractions, which gives the last sentence.

**Lemma 1.2 (centraliser of x).** In K((∂⁻¹)) with x ∈ K, x' = 1, the centraliser of x is K. In particular the centraliser of x in D₁ is k(x).

*Proof.* For f ∈ K and i ∈ Z, ∂^i x = x ∂^i + i ∂^{i−1}, so [x, f∂^i] = −i f ∂^{i−1}. For u = Σ_{i ≤ N} f_i ∂^i we get [x, u] = −Σ i f_i ∂^{i−1}, which is zero iff f_i = 0 for all i ≠ 0. For D₁: an element of D₁ commuting with x lies in K = k(x) inside the series ring, and k(x) ⊂ D₁. ∎

**Lemma 1.3 (x-adic expansion).** Let σ be the automorphism of k(θ) with σ(g)(θ) = g(θ − 1). The skew Laurent series ring k(θ)((x; σ)), with x g = σ(g) x, is a division ring containing D₁, where θ = x∂ and ∂ = x⁻¹θ.

*Proof.* In A₁, xθ = x·x∂ and θx = x∂x = x(x∂ + 1) = xθ + x, so xθ = (θ − 1)x. The skew Laurent series ring over a field with an automorphism is a division ring, and x ↦ x, ∂ ↦ x⁻¹θ respects ∂x − x∂ = 1 (indeed x⁻¹θx − θ = x⁻¹(xθ + x) − θ = 1). The map on A₁ is injective (A₁ is simple), so it extends to D₁. ∎

## 2. The eigenvalue lemma

**Lemma 2.1.** Let f ∈ k(x)^× and λ ∈ k with x f' = λ f. Then λ ∈ Z and f = c x^λ.

*Proof.* Over an algebraic closure write f = c ∏ (x − a_i)^{m_i} with distinct a_i and m_i ∈ Z ∖ {0}. Then x f'/f = Σ m_i x/(x − a_i). This is constant only if no a_i ≠ 0 occurs (otherwise it has a pole at a_i), so f = c x^m and λ = m. ∎

The same holds for f ∈ k((x))^× (compare lowest terms: if f = Σ_{n ≥ n₀} c_n x^n then x f' = Σ n c_n x^n, so λ c_n = n c_n for all n) and for f a nonzero meromorphic function on C (then f/z^{λ} would have to be single-valued and meromorphic at 0).

## 3. Definability in D₁

**Theorem 3.1.** In D₁(k):

(a) the centre is k, and k = {λ : [λ, x] = 0 ∧ [λ, ∂] = 0} (quantifier-free in L_{x,∂});

(b) Z = {λ : [λ, x] = 0 ∧ [λ, ∂] = 0 ∧ ∃f, g (fg = 1 ∧ [f, x] = 0 ∧ x[∂, f] = λ f)};

(c) in L_x alone,
 Z = {λ : ∃a, f, g ( [a, x] = 1 ∧ [λ, x] = 0 ∧ [λ, a] = 0 ∧ [f, x] = 0 ∧ fg = 1 ∧ x[a, f] = λ f )}.

*Proof.* (a) By Lemma 1.2, an element commuting with x lies in k(x); an element λ ∈ k(x) commuting with ∂ has λ' = [∂, λ] = 0, so λ ∈ k. Conversely k is central. (The centre of D₁ is k: anything central commutes with x and ∂.)

(b) If n ∈ Z, take f = x^n, g = x^{−n}: [f, x] = 0 and x[∂, x^n] = x·n x^{n−1} = n x^n. Conversely λ ∈ k by (a), f ∈ k(x)^× by Lemma 1.2, and [∂, f] = f', so x f' = λ f and λ ∈ Z by Lemma 2.1.

(c) "⊇": take a = ∂. "⊆": [a, x] = 1 = [∂, x] gives [a − ∂, x] = 0, so a = ∂ + r with r ∈ k(x) (Lemma 1.2). Then λ ∈ k(x) (commutes with x) and 0 = [a, λ] = [∂, λ] + [r, λ] = λ', so λ ∈ k. Also f ∈ k(x)^×, and [a, f] = [∂, f] + [r, f] = f'. So x f' = λ f and λ ∈ Z by Lemma 2.1. ∎

**Corollary 3.2 (language L_∂).** The map φ(x) = ∂, φ(∂) = −x extends to an automorphism of A₁ (check: [φ∂, φx] = [−x, ∂] = [∂, x] = 1), hence of D₁. Applying φ to the formula in 3.1(c) gives a positive existential L_∂-formula defining φ(Z) = Z.

**Proposition 3.3 (language L_θ).** In D₁, with θ = x∂:

(i) {a : [θ, a] = λ a, a ≠ 0} is nonempty iff λ ∈ Z, for λ ∈ k; its elements are c(θ)x^λ with c ∈ k(θ)^×;
(ii) the centraliser of θ is k(θ);
(iii) k = {λ : [λ, θ] = 0 ∧ ∃a, b (ab = 1 ∧ [θ, a] = a ∧ [λ, a] = 0)};
(iv) Z = {λ ∈ k : ∃a, b (ab = 1 ∧ [θ, a] = λ a)}, positive existential in L_θ by (iii).

*Proof.* Work in k(θ)((x; σ)) (Lemma 1.3). For a = Σ_{n ≥ n₀} c_n x^n, since x^n θ = (θ − n) x^n we get θ c_n x^n − c_n x^n θ = n c_n x^n, so [θ, a] = Σ n c_n x^n. Hence [θ, a] = λ a with λ ∈ k forces c_n = 0 unless n = λ, so λ ∈ Z and a = c(θ) x^λ; these lie in D₁. This proves (i), and (ii) is the case λ = 0 (centraliser of θ in the series ring is k(θ), which lies in D₁). For (iii): an element commuting with θ is h(θ) ∈ k(θ); a with [θ, a] = a, a ≠ 0, is c(θ)x with c ≠ 0; h(θ)c(θ)x = c(θ)x h(θ) = c(θ)h(θ − 1)x gives h(θ) = h(θ − 1), and a 1-periodic rational function is constant (it would have infinitely many poles otherwise, and a periodic polynomial is constant). Conversely constants qualify with a = x. (iv) follows from (i) and (iii). ∎

## 4. Undecidability and the exact degree

**Theorem 4.1.** For each of the languages L_x, L_∂, L_θ, L_{x,∂} (integer coefficients), the positive existential theory of D₁(k) is undecidable for every field k of characteristic 0. For k = C (and for any algebraically closed k of characteristic 0) it is Σ₁-complete.

*Proof of hardness.* Let Z(u) be one of the positive existential definitions of Z from §3 in the chosen language. Given P ∈ Z[t₁, …, t_m], the sentence ∃λ₁ … ∃λ_m (∧_i Z(λ_i) ∧ P(λ₁, …, λ_m) = 0) holds in D₁ iff P has a zero in Z^m, since the λ_i are central elements of the commutative field k and P is evaluated there. By the Davis–Putnam–Robinson–Matiyasevich theorem the latter is undecidable (and Σ₁-complete).

*Upper bound for algebraically closed k.* Fix a positive existential sentence ψ with integer coefficients. We claim ψ holds in D₁(k) iff it holds in D₁(Q̄). Since D₁(Q̄) ⊂ D₁(k) and positive existential sentences go up, only "⇒" needs proof. Write every witness and every intermediate value of the terms in ψ as a left fraction s⁻¹r with r, s ∈ A₁(k), s ≠ 0. Each ring operation on left fractions is computed with the left Ore condition: to rewrite r t⁻¹ as a left fraction one picks t' ≠ 0 and r' with t'r = r't, so that r t⁻¹ = t'⁻¹r'; then s⁻¹r·t⁻¹q = (t's)⁻¹ r'q, and sums are handled the same way after bringing both fractions to a common left denominator (u s = v t with u ≠ 0). So the evaluation of ψ at the witnesses is certified by finitely many identities in A₁(k) together with the nonvanishing of finitely many denominators; an equation s⁻¹r = 0 means r = 0. Fix all these finitely many elements of A₁(k) together with one nonzero coefficient of each denominator. All of them have coefficients in a finitely generated subring R ⊂ k, and all the identities used are polynomial identities among coefficients in R. Let R' ⊂ k be the Q-subalgebra generated by R and 1/δ, where δ is the product of the chosen nonzero coefficients. R' is a nonzero finitely generated Q-algebra, so it has a maximal ideal with residue field a finite extension of Q, giving a ring homomorphism R' → Q̄. Applying it coefficientwise gives a ring homomorphism A₁(R') → A₁(Q̄) which preserves all the identities and keeps every denominator nonzero. Hence the specialised fractions are well-defined elements of D₁(Q̄) satisfying ψ.

Now D₁(Q̄) is a computable skew field (elements are pairs (s, r) over Q̄; equality s⁻¹r = t⁻¹q is decided by computing an Ore common multiple and comparing), so truth of positive existential sentences in D₁(Q̄) is recursively enumerable. With hardness, the theory is Σ₁-complete. ∎

**Remark 4.2 (other division rings).** The proof of 3.1(c) only uses: K is a differential field of characteristic 0 containing x with x' = 1, constants C_K, and the subgroup Λ_K = {λ ∈ C_K : ∃f ∈ K^×, x f' = λ f}. In K(∂) (the skew field of fractions of K[∂], inside K((∂⁻¹))) the L_x-formula of 3.1(c) defines exactly Λ_K. Hence: whenever Λ_K = Z, the positive existential theory of K(∂) in L_x is undecidable. This holds for K = k(x), for K = k((x)) (compare lowest-order terms), and for every differential field K of meromorphic functions on C that contains the coordinate z and is closed under d/dz (including the field of all meromorphic functions on C), by the remark after Lemma 2.1. It fails when K contains x^μ for some μ ∉ Z: then μ ∈ Λ_K.

**Remark 4.3 (commutative shadow).** Lemma 2.1 already shows that the differential field (k(x), +, ·, 0, 1, x, d/dx) has undecidable existential theory: Z = {λ : λ' = 0 ∧ ∃f, g (fg = 1 ∧ x f' = λ f)}. The point of Theorem 3.1 is that inside D₁ the derivation is inner ([∂, ·]) and the field k(x) and the constants are themselves positive-existentially definable from one generator, so a single named element suffices.

## 5. The Weyl algebra and C(x)[∂]

**Proposition 5.1.** The positive existential theory of A₁(k) in L_x (respectively L_∂) is undecidable.

*Proof.* The centraliser of x in A₁ is k[x] (Lemma 1.2 intersected with A₁, or directly: [x, Σ f_i(x)∂^i] = −Σ i f_i ∂^{i−1}). So k[x] = {u : ux = xu} is quantifier-free definable with the constant x, and H10 over k[x] with the constant x is undecidable (Denef, 1978). L_∂ follows from the automorphism φ of Corollary 3.2. This is the argument of Eggink (arXiv 2410.03485, Theorem 7.1.2, for K[∂] over a differential field K, language with ∂); it applies verbatim to A₁. ∎

For C(x)[∂] (language with ∂) the negative answer is Eggink's Theorem 1.2.5. Theorem 4.1 adds the skew field of fractions D₁ = C(x)(∂) with one derivation, which Eggink's Theorem 1.2.6 does not cover over C (that theorem needs k ≥ 2 derivations when the constants are C, since it reduces to C(t₁, …, t_k) and H10 over C(t) is open).
