# Proofs: the Jacobian and Dixmier conjectures are Π⁰₁, and a kernel equation for Drużkowski maps

Notation. K is a field. A polynomial map F = (F_1, …, F_n) ∈ K[x_1, …, x_n]^n has degree max deg F_i. F is *Keller* if det JF ∈ K^×, a nonzero constant. JC(n, d): every Keller map over ℂ of degree ≤ d is a polynomial automorphism. JC_n = ⋀_d JC(n, d); JC = ⋀_n JC_n.

A_n(K) is the Weyl algebra with generators x_1, …, x_n, ∂_1, …, ∂_n and [∂_i, x_j] = δ_ij, with the standard filtration by total degree. An endomorphism φ has degree max of the degrees of φ(x_i), φ(∂_i). DC(n, d): every ℂ-algebra endomorphism of A_n(ℂ) of degree ≤ d is an automorphism. DC_n = ⋀_d DC(n, d).

Sources opened for this package: V. V. Bavula, arXiv math/0512215, Theorem 1.1 (Gabber's bound deg σ^{-1} ≤ (deg σ)^{m−1} for σ ∈ Aut_K(P_m), quoted there from Bass–Connell–Wright) and Theorem 1.2 (deg σ^{-1} ≤ (deg σ)^{2n+m−1} for σ ∈ Aut_K(A_n ⊗ P_m), char K = 0). A. Belov-Kanel and M. Kontsevich, arXiv math/0512171, Theorem 1 (JC_{2n} ⇒ DC_n) and the argument in their introduction for DC_n ⇒ JC_n.

---

## 1. JC(n, d) is a sentence of ACF₀

**Lemma 1.1.** Let K be any field and F, G polynomial self-maps of K^n with G ∘ F = id (as polynomial maps). Then F is a polynomial automorphism with inverse G.

*Proof.* On coordinate rings, (G ∘ F)^* = F^* ∘ G^* = id, so F^* : K[x] → K[x] is surjective. A surjective endomorphism of a Noetherian ring is injective: the chain ker F^* ⊆ ker (F^*)^2 ⊆ … stabilises at some k, and if F^*(a) = 0, write a = (F^*)^k(b); then (F^*)^{k+1}(b) = 0, so (F^*)^k(b) = 0 and a = 0. So F^* is an automorphism, hence F is one, and its inverse is G. ∎

**Theorem 1.** For each (n, d) there is a computable first-order sentence θ_{n,d} in the language of rings such that, for every algebraically closed field K of characteristic 0: K ⊨ θ_{n,d} iff every Keller map over K of degree ≤ d is an automorphism. Consequently:
(a) JC(n, d) holds iff ACF₀ ⊢ θ_{n,d}, and this is decidable for each (n, d);
(b) JC is equivalent to the Π⁰₁ sentence "for all (n, d), the quantifier-elimination procedure for ACF₀ returns 'true' on θ_{n,d}";
(c) the truth value of JC is absolute between any two models of set theory with the same natural numbers, so it cannot be changed by forcing.

*Proof.* Let θ_{n,d} say: for every coefficient tuple a of a map F_a of degree ≤ d, if the nonconstant coefficients of det JF_a vanish and its constant coefficient is nonzero, then there is a coefficient tuple b of a map G_b of degree ≤ d^{n−1} with G_b ∘ F_a = id (a finite list of polynomial identities in a, b). If K ⊨ θ_{n,d}, every Keller map has a left inverse, hence is an automorphism by Lemma 1.1. Conversely, if a Keller map F of degree ≤ d is an automorphism, Gabber's bound (Bavula, Theorem 1.1) gives deg F^{-1} ≤ d^{n−1}, so θ_{n,d} holds. ACF₀ is complete (so K ⊨ θ iff ACF₀ ⊢ θ, the same for all K) and decidable by Tarski–Chevalley quantifier elimination. This gives (a) and (b). (c) holds because (b) is an arithmetical sentence, and arithmetical sentences have the same truth value in models with the same natural numbers. ∎

Remark. JC over an arbitrary field of characteristic 0 follows from JC over its algebraic closure, because the inverse of an automorphism defined over K is unique, hence fixed by Aut(K̄/K), hence defined over K. This is the reduction to ℂ quoted by Belov-Kanel–Kontsevich.

## 2. Uniform boundedness without explicit bounds

**Lemma 2.1 (constructible exhaustion).** Let X be a constructible subset of ℂ^N and C_1 ⊆ C_2 ⊆ … constructible subsets with X ⊆ ⋃_D C_D. Then X ⊆ C_D for some D.

*Proof.* Put C'_D = C_D ∪ (ℂ^N ∖ X). These sets are constructible, increasing and cover ℂ^N, and ℂ^N ⊆ C'_D implies X ⊆ C_D. We show by Noetherian induction on closed Z that Z ⊆ C'_D for some D. Let Z_1, …, Z_r be the irreducible components of Z. For each i, C'_D ∩ Z_i is constructible in the irreducible Z_i, so either it contains a nonempty Zariski open subset of Z_i, or it lies in a proper closed subset Y_D ⊊ Z_i. If the second case held for all D, then Z_i(ℂ) ⊆ ⋃_D Y_D(ℂ). Each Y_D(ℂ) is closed and nowhere dense in Z_i(ℂ) in the classical topology, and Z_i(ℂ) is locally compact, so this contradicts the Baire category theorem. Hence there are D_i and open dense U_i ⊆ Z_i with U_i ⊆ C'_{D_i}. The set Z' = ⋃_i (Z_i ∖ U_i) is closed and properly contained in Z, so by induction Z' ⊆ C'_{D'} for some D'. Take D = max(D_1, …, D_r, D'). ∎

**Theorem 2 (Dixmier for fixed n and d).**
(a) Unconditionally (without any inverse-degree bound): DC(n, d) holds iff there is D such that every endomorphism of A_n(ℂ) of degree ≤ d has an inverse of degree ≤ D. Hence DC(n, d) is Σ⁰₁ and DC_n is Π⁰₂.
(b) With Bavula's bound (Theorem 1.2 of arXiv math/0512215, case m = 0): DC(n, d) is equivalent to ACF₀ ⊢ θ^{DC}_{n,d}, where θ^{DC}_{n,d} says that every endomorphism of degree ≤ d has preimages of degree ≤ d^{2n−1} of all generators. So DC(n, d) is decidable, DC_n and DC are Π⁰₁, and their truth values are absolute.
(c) The stable conjectures are equivalent: DC ⟺ JC (Belov-Kanel–Kontsevich, Theorem 1, together with the classical DC_n ⇒ JC_n).
(d) The same exhaustion argument gives, for JC, the existence of some uniform inverse-degree bound for Keller maps of degree ≤ d whenever JC(n, d) holds, without using Gabber's explicit d^{n−1}.

*Proof.* (a) The endomorphisms of degree ≤ d form a Zariski closed set X_{n,d} in the space of coefficient tuples: the defining relations [φ(∂_i), φ(x_j)] = δ_ij, [φ(x_i), φ(x_j)] = 0 and [φ(∂_i), φ(∂_j)] = 0 are polynomial identities in the coefficients after normal ordering. Let C_D be the set of φ ∈ X_{n,d} for which there exist elements a_i, b_i of degree ≤ D with φ(a_i) = x_i and φ(b_i) = ∂_i. This is the projection of a Zariski closed set, hence constructible (Chevalley). If φ ∈ C_D, then φ is surjective. It is injective because A_n(ℂ) is simple and φ(1) = 1, so φ is an automorphism with inverse of degree ≤ D. If DC(n, d) holds, X_{n,d} = ⋃_D C_D, and Lemma 2.1 gives X_{n,d} = C_D for one D. Conversely a uniform D gives DC(n, d). For fixed D the statement "X_{n,d} = C_D" is a first-order sentence, decided by ACF₀. So DC(n, d) ⟺ ∃D (ACF₀ ⊢ that sentence), which is Σ⁰₁.
(b) Bavula's Theorem 1.2 with m = 0 gives deg φ^{-1} ≤ d^{2n−1} for every automorphism of degree ≤ d. So D = d^{2n−1} works whenever DC(n, d) holds, and DC(n, d) ⟺ ACF₀ ⊢ θ^{DC}_{n,d}.
(c) Belov-Kanel–Kontsevich, Theorem 1: JC_{2n} ⇒ DC_n. Conversely, a non-invertible Keller map induces a non-surjective endomorphism of the ring of differential operators: this is the argument in their introduction.
(d) Apply Lemma 2.1 to the constructible set of Keller maps of degree ≤ d and to C_D = {F : there is G of degree ≤ D with G ∘ F = id}, using Lemma 1.1. ∎

## 3. Finite-field form and reduction modulo p

Let θ''_{n,d} be: "every Keller map of degree ≤ d is injective on K^n".

**Lemma 3.1.** Over an algebraically closed field of characteristic 0, θ''_{n,d} ⟺ θ_{n,d}.

*Proof.* (⇐) Automorphisms are injective. (⇒) An injective polynomial self-map of ℂ^n is bijective (Ax–Grothendieck), hence birational, because in characteristic 0 the generic fibre cardinality equals the field degree. A bijective birational morphism onto the normal variety ℂ^n is an isomorphism by Zariski's Main Theorem. (This is classical; see A. van den Essen, *Polynomial Automorphisms and the Jacobian Conjecture*, 2000.) ∎

**Theorem 3.** JC holds if and only if for all (n, d) there is p₀ such that for every prime p > p₀ and every k ≥ 1, every Keller map of degree ≤ d with coefficients in F_{p^k} permutes F_{p^k}^n. Moreover p₀ can be computed from (n, d) if JC(n, d) holds.

*Proof.* (⇒) By Lemma 3.1, ACF₀ ⊢ θ''_{n,d}. A proof uses finitely many axioms "p ≠ 0", so there is p₀ with ACF_p ⊨ θ''_{n,d} for p > p₀. A Keller map F over F_q (q = p^k) of degree ≤ d is then injective on F̄_p^n, hence on F_q^n. It maps the finite set F_q^n to itself, so it permutes it. Computability: search for the proof.
(⇐) Fix (n, d) and p > p₀. Let F be Keller of degree ≤ d over F̄_p, and suppose F(a) = F(b). The coefficients of F and the coordinates of a, b lie in a finite field F_{p^k}, over which F is Keller. By hypothesis F permutes F_{p^k}^n, so a = b. Hence ACF_p ⊨ θ''_{n,d} for all p > p₀. If ACF₀ ⊢ ¬θ''_{n,d}, then ACF_p ⊨ ¬θ''_{n,d} for all large p, a contradiction. So ACF₀ ⊢ θ''_{n,d}, and JC(n, d) follows by Lemma 3.1. ∎

A reformulation of JC through permutations of finite fields was given by S. Maubach (polynomial automorphisms over finite fields, around 2001). We include the short Lefschetz proof for completeness and claim no priority.

**Proposition 3.2 (characteristic p: counterexamples exist, all of degree ≥ p in these examples).**
(a) In characteristic p, F(x) = x − x^p is Keller (F′ = 1) and not injective: it kills F_p.
(b) In characteristic p, φ(x) = x + x^p, φ(∂) = ∂ defines an endomorphism of A_1(K) that is not surjective.

*Proof.* (b) [∂, x + x^p] = 1 + p x^{p−1} = 1, so φ is an endomorphism. The centre of A_1(K) is Z = K[x^p, ∂^p], and every automorphism maps Z onto Z. But φ(x^p) = (x + x^p)^p = x^p + x^{p²} (x and x^p commute) and φ(∂^p) = ∂^p. So φ(Z) = K[u + u^p, v] with u = x^p, v = ∂^p. This is a proper subring of K[u, v], since every nonconstant element of K[u + u^p] has u-degree divisible by p. So φ is not an automorphism. ∎

Both examples have degree p. This matches Theorem 3: for fixed d the statement passes to large p, and the Frobenius phenomena that break JC and DC in characteristic p live in degree ≥ p. The deep link in the other direction, the restriction of reductions mod p of a characteristic-0 endomorphism to the p-centre, which gives a symplectic polynomial map, is Tsuchimoto's and Belov-Kanel–Kontsevich's, and is how JC_{2n} ⇒ DC_n is proved.

## 4. The compiler has nothing to compile

**Lemma 4.1 (unique computable witness).** Let S(a) ⟺ ∃f ∈ ℕ^ℕ R(a, f) with R arithmetical. Suppose that whenever S(a) holds the witness is f = Φ(a) for a fixed total computable functional Φ. Then S(a) ⟺ R(a, Φ(a)), an arithmetical condition. (Immediate.)

**Theorem 4.** The infinite-witness form of JC, "for every Keller F there is G ∈ ℂ[[x]]^n with G ∘ F = x and G polynomial", collapses. For a Keller map F with coefficients in ℚ̄ (after translating so that F(0) = 0) the formal inverse G exists, is unique and is computable from F. F is an automorphism iff the truncation G_{≤ d^{n−1}} satisfies G_{≤ d^{n−1}} ∘ F = x, which is a finite check. So "F is invertible" is decidable for each F over ℚ̄.

*Proof.* Since JF(0) is invertible, the formal inverse function theorem gives a unique G ∈ (x)ℂ[[x]]^n with G ∘ F = x. Its homogeneous components are determined recursively by polynomial formulas in the coefficients of F, so they are computable. If F is an automorphism, then F^{-1} = G by uniqueness, and deg G ≤ d^{n−1} by Gabber. Conversely, if the truncation satisfies the identity, Lemma 1.1 shows F is an automorphism. ∎

So step 2 of the method, compiling an infinite existential witness into an analytic Diophantine system, has no input. The witness is unique and computable, and the remaining content is the Π⁰₁ universal quantifier over (n, d).

## 5. Proved special cases

**Proposition 5.1 (Wang; midpoint proof).** Keller maps of degree ≤ 2 over a field of characteristic 0 are automorphisms.

*Proof.* For F of degree ≤ 2 there is a polynomial identity F(b) − F(a) = JF((a + b)/2)·(b − a). Check it on monomials: for x_i x_j, the right side is ((a_j + b_j)(b_i − a_i) + (a_i + b_i)(b_j − a_j))/2 = b_i b_j − a_i a_j. Over K̄, det JF is a nonzero constant, so F(a) = F(b) forces b = a. By Lemma 3.1, F is an automorphism. ∎

Cited, not re-verified here: Moh (n = 2, degree ≤ 100); Bass–Connell–Wright (reduction of JC to cubic homogeneous maps x + H with JH nilpotent, in all dimensions); Drużkowski (Math. Ann. 1983: reduction to cubic-linear maps x + (Ax)^{∘3}); Hubbers (cubic homogeneous maps in dimension 4); de Bondt–van den Essen (symmetric reduction).

## 6. A kernel equation for Drużkowski maps

Write v^{∘k} for componentwise powers and u∘v for the componentwise product. For A ∈ M_n(ℂ) let F_A(x) = x + (Ax)^{∘3}.

**Lemma 6.1 (Keller condition).** F_A is Keller iff for every γ ∈ Im A the matrix A·diag(γ^{∘2}) is nilpotent.

*Proof.* JF_A(x) = I + 3 diag((Ax)^{∘2}) A. If det JF_A is constant, its value at x = 0 is 1. Replacing x by tx gives det(I + 3t² diag(α^{∘2}) A) = 1 for all t ∈ ℂ, with α = Ax. So every eigenvalue of diag(α^{∘2})A is 0, and diag(α^{∘2})A is nilpotent iff A diag(α^{∘2}) is, since MN and NM have the same nonzero spectrum. The converse is the same computation read backwards. ∎

**Theorem 6 (kernel equation).** F_A is non-injective iff there exist γ ∈ Im A and s ∈ ℂ^n ∖ {0} with

  s + A((3γ^{∘2} + s^{∘2}) ∘ s) = 0.

*Proof.* Let α = Ax and β = Au. Componentwise, (α + β)^{∘3} − α^{∘3} = β ∘ (3α^{∘2} + 3α∘β + β^{∘2}). With γ = α + β/2 = A(x + u/2) this equals β ∘ (3γ^{∘2} + β^{∘2}/4). So F_A(x + u) = F_A(x) iff u + (3γ^{∘2} + β^{∘2}/4) ∘ β = 0.
(⇒) If u ≠ 0 satisfies this, then β = Au ≠ 0 (if β = 0, the equation gives u = 0). Applying A gives β + A((3γ^{∘2} + β^{∘2}/4) ∘ β) = 0. Put s = β/2: 2s + A((3γ^{∘2} + s^{∘2}) ∘ 2s) = 0, which is the stated equation.
(⇐) Given γ = Am and s ≠ 0, put β = 2s and u = −(3γ^{∘2} + s^{∘2}) ∘ β. Then Au = β by the equation, u ≠ 0 because Au ≠ 0, and with x = m − u/2 we get A(x + u/2) = γ. So F_A(x + u) = F_A(x). ∎

Compare with Lemma 6.1: the Keller condition says the *linear* equation s + 3A(γ^{∘2} ∘ s) = 0 has no nonzero solution for γ ∈ Im A. Injectivity says the *cubic perturbation* s + A((3γ^{∘2} + s^{∘2}) ∘ s) = 0 has none. Granting Drużkowski's reduction, JC is equivalent to: for every n and every A satisfying Lemma 6.1, the kernel equation has only s = 0.

**Corollary 6.2 (square-cone criterion).** Let Q_A = {v^{∘2} : v ∈ Im A}. If γ^{∘2} + s^{∘2}/3 ∈ Q_A for all γ, s ∈ Im A (for example if Q_A + Q_A ⊆ Q_A), then every Keller F_A is injective, hence an automorphism.

*Proof.* A solution s of the kernel equation lies in Im A, because s = −A(…). Choose γ′ ∈ Im A with γ′^{∘2} = γ^{∘2} + s^{∘2}/3. Then s + 3A(γ′^{∘2} ∘ s) = 0 with s ≠ 0, so −1 is an eigenvalue of 3A diag(γ′^{∘2}), which contradicts Lemma 6.1. ∎

**Corollary 6.3.** If Im A has a basis w_1, …, w_r of vectors with pairwise disjoint supports (for example rank A = 1, or Im A a coordinate subspace), then every Keller F_A is an automorphism.

*Proof.* For v = Σ c_j w_j we have v^{∘2} = Σ c_j² w_j^{∘2}, so Q_A = span{w_j^{∘2}}, which is closed under addition. Apply Corollary 6.2. ∎

Honesty note on 6.3. Under its hypothesis F_A reduces, in the coordinates y_j = ℓ_j(x) dual to the basis, to a map y + N y^{∘3}. For such maps Keller means that N·diag(e) is nilpotent for every diagonal e, which makes injectivity immediate. So Corollary 6.3 is elementary and probably folklore. The content of Theorem 6 is that it isolates exactly what is missing in general: the Keller condition controls only the square cone Q_A, while the kernel equation needs the cone 3Q_A + Q_A evaluated along the same vector.
