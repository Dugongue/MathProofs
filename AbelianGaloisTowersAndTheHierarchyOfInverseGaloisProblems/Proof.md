# Proofs

Conventions. A *computably presented profinite group* is an inverse system (G_n, π_n : G_{n+1} ↠ G_n)_{n≥0} of finite groups, given by multiplication tables and maps computable in n. G = lim G_n. Every countably based profinite group has such a presentation relative to some oracle. For ℓ prime and a torsion abelian group B, ℓ^ω B = ∩_n ℓⁿ B is the first Ulm subgroup, written B¹. Algorithms used as subroutines are standard: computing Galois groups of polynomials over ℚ, over number fields and over ℚ(t); computing all subfields of a number field; enumerating the number fields of given degree unramified outside a given finite set.

## 1. Finite forms

**Proposition 1.** (a) R = {G finite : G ≅ Gal(K/ℚ) for some K} is Σ⁰₁. (b) R_reg = {G : G is a regular Galois group over ℚ(t)} is Σ⁰₁. (c) IGP ("R = all finite groups") and regular IGP are Π⁰₂ sentences.

*Proof.* (a) G ∈ R iff there is f ∈ ℚ[x] with Gal(f) ≅ G. The Galois group of f is computable and isomorphism of finite groups is decidable, so this is an unbounded search. (b) G ∈ R_reg iff there is f ∈ ℚ(t)[x] whose splitting field Ω over ℚ(t) has group G and ℚ̄ ∩ Ω = ℚ. The second condition says that the geometric Galois group over ℚ̄(t) equals the arithmetic one. Both groups are computable, using absolute factorisation over ℚ̄(t). (c) ∀G ∃f (decidable matrix). ∎

There is no known computable bound on the height of a polynomial realising G. IGP true would make R trivially decidable (Row 8).

## 2. Shafarevich's conjecture is Π⁰₂

**Iwasawa's criterion** (Fried–Jarden, *Field Arithmetic*, chapter on free profinite groups). A countably based profinite group G is isomorphic to F̂_ω iff every finite embedding problem for G is properly solvable. A *finite embedding problem* is a pair (φ : G ↠ A, α : B ↠ A) of epimorphisms with B finite. A *proper solution* is an epimorphism ψ : G ↠ B with αψ = φ.

(The criterion forces infinite rank: taking A = 1 shows that every finite group is a quotient, and a finitely generated profinite group has only boundedly generated quotients.)

**Proposition 2.** The statement "G_{ℚ^ab} ≅ F̂_ω" is equivalent to a Π⁰₂ sentence.

*Proof.* G_{ℚ^ab} is countably based, so by Iwasawa's criterion the statement is equivalent to: every finite embedding problem for G_{ℚ^ab} is properly solvable. We code the embedding problems and their solutions by finite data and show that the solution relation is decidable.

*Coding φ.* An epimorphism φ : G_{ℚ^ab} ↠ A is a finite Galois extension L/ℚ^ab with an isomorphism Gal(L/ℚ^ab) ≅ A. Choose a primitive element θ with minimal polynomial over ℚ^ab having coefficients in some ℚ(ζ_n), and let L₀ be the splitting field over ℚ(ζ_n). The field E = L₀ ∩ ℚ^ab is abelian over ℚ, hence E ⊂ ℚ(ζ_m) for some m. Replacing n by lcm(n, m) and L₀ by L₀(ζ_m), we get L₀ Galois over ℚ(ζ_n) with L₀ ∩ ℚ^ab = ℚ(ζ_n), and the restriction map Gal(L/ℚ^ab) → Gal(L₀/ℚ(ζ_n)) is an isomorphism. So φ is coded by (n, a polynomial over ℚ(ζ_n), an isomorphism Gal(L₀/ℚ(ζ_n)) ≅ A). Conversely, a datum (n, g, iso) codes an embedding problem precisely when its splitting field L₀ satisfies L₀ ∩ ℚ^ab = ℚ(ζ_n). This is decidable: L₀ has finitely many subfields, and for each one can decide whether it is Galois and abelian over ℚ. Abelian subfields form a lattice closed under composita, so the maximal one is computable.

*Coding ψ.* A proper solution is a finite Galois M ⊃ L over ℚ^ab with Gal(M/ℚ^ab) ≅ B, compatible with α. By the same procedure it is coded by (n′, a polynomial over ℚ(ζ_{n′}) whose splitting field M₀ contains L₀(ζ_{n′}), with M₀ ∩ ℚ^ab = ℚ(ζ_{n′}), an isomorphism Gal(M₀/ℚ(ζ_{n′})) ≅ B such that composing with α gives restriction to L₀(ζ_{n′}) followed by the iso for φ). Restriction Gal(L₀(ζ_{n′})/ℚ(ζ_{n′})) → Gal(L₀/ℚ(ζ_n)) is an isomorphism because L₀ ∩ ℚ(ζ_{n′}) = ℚ(ζ_n). All of these conditions are decidable.

Hence the statement is ∀(codes of embedding problems) ∃(codes of solutions) [decidable], which is Π⁰₂. ∎

Remark (known results). Iwasawa proved that the maximal prosolvable quotient of G_{ℚ^ab} is free prosolvable of countable rank. So the Π⁰₂ sentence is known when restricted to embedding problems with solvable B. The full conjecture is open.

## 3. Freeness is Π⁰₂-complete on computable presentations

**Proposition 3.** {G computably presented : G ≅ F̂_ω} is Π⁰₂-complete.

*Upper bound.* Every continuous φ : G ↠ A factors through some G_n. Every proper solution factors through some G_m with m ≥ n. So "every finite embedding problem is properly solvable" reads: ∀(n, φ_n : G_n ↠ A, α : B ↠ A) ∃(m ≥ n, ψ_m : G_m ↠ B) [α ψ_m = φ_n π_{m,n}]. The matrix is decidable. Apply Iwasawa's criterion.

*Lower bound.* Reduce Inf = {e : W_e infinite}. Let X_s = W_{e,s} (finite), and let N_s(X) be the intersection of all normal subgroups of index ≤ s in the free profinite group F̂_X. Put G_s = F̂_{X_s}/N_s(X_s), a finite group computable from s. The map G_{s+1} → G_s is induced by the retraction r : F̂_{X_{s+1}} → F̂_{X_s} that kills the new generators. This is well defined because the preimage under r of a normal subgroup of index ≤ s has index ≤ s ≤ s+1, so r(N_{s+1}) ⊂ N_s. The limit is lim_s F̂_{X_s} = F̂_{W_e}, the free profinite group on the set W_e (for infinite W_e, free on a countable set converging to 1, which is F̂_ω). This holds because the diagonal limit is cofinal in the double system (s, t) ↦ F̂_{X_s}/N_t. If W_e is finite of size k, G ≅ F̂_k, which is finitely generated and so not ≅ F̂_ω. If W_e is infinite, G ≅ F̂_ω. ∎

## 4. Towers with bounded ramification

**Proposition 4.** Given a computably presented G and a finite set S of primes, "G ≅ Gal(K/ℚ) for some K unramified outside S ∪ {∞}" is Π⁰₁.

*Proof.* Consider the tree whose nodes at level n are pairs (K_n, ι_n), where K_n/ℚ is Galois of degree |G_n|, unramified outside S, and ι_n : Gal(K_n/ℚ) ≅ G_n. The children of (K_n, ι_n) are the (K_{n+1}, ι_{n+1}) with K_n ⊂ K_{n+1} and π_n ι_{n+1} = ι_n ∘ restriction. By Hermite–Minkowski, the discriminant of a field of degree d unramified outside S is bounded in terms of d and S, so each level is a finite set computable from n. An infinite branch gives K = ∪K_n with Gal(K/ℚ) ≅ G, and conversely. By König's lemma an infinite branch exists iff every level has a node that extends to every finite depth. Since the tree is finitely branching and computable, this holds iff for every n there is a path of length n from the root, which is a Π⁰₁ condition. ∎

## 5. Abelian Galois groups over ℚ: the criterion

**Theorem 5.** Let A be a countably based abelian profinite group with ℓ-Sylow factors A_ℓ (A = ∏_ℓ A_ℓ) and Pontryagin dual B = A^∨ = ⊕_ℓ B_ℓ, a countable torsion group. The following are equivalent:
1. A ≅ Gal(K/ℚ) for some Galois extension K/ℚ;
2. A is a quotient of ℤ̂^×;
3. for every ℓ, B_ℓ embeds in D_ℓ := ℚ_ℓ/ℤ_ℓ ⊕ ⊕_{k≥1} (ℤ/ℓ^k)^{(ω)};
4. for every ℓ, the socle (B_ℓ¹)[ℓ] of the first Ulm subgroup has 𝔽_ℓ-dimension ≤ 1;
5. for every ℓ, A_ℓ / cl(tors A_ℓ) is procyclic (0, ℤ/ℓ^m, or ℤ_ℓ).

*Proof.* (1)⇔(2). If Gal(K/ℚ) ≅ A is abelian, then K ⊂ ℚ^ab (Kronecker–Weber), so A is a quotient of Gal(ℚ^ab/ℚ) ≅ ℤ̂^×. Conversely, a closed normal subgroup of Gal(ℚ^ab/ℚ) with quotient A has a fixed field K with Gal(K/ℚ) ≅ A.

(2)⇔(3). By duality, A is a quotient of ℤ̂^× iff B embeds in D := (ℤ̂^×)^∨. Now ℤ̂^× = ∏_p ℤ_p^×. For odd p, ℤ_p^× ≅ μ_{p−1} × ℤ_p, and ℤ₂^× ≅ {±1} × ℤ₂. Taking ℓ-primary parts of the duals:
D_ℓ = (ℚ_ℓ/ℤ_ℓ) ⊕ ⊕_{p odd, p ≠ ℓ} ℤ/ℓ^{v_ℓ(p−1)} [⊕ ℤ/2 if ℓ = 2].
The ℚ_ℓ/ℤ_ℓ comes from the ℤ_ℓ factor of ℤ_ℓ^×; for p ≠ ℓ the ℤ_p factor contributes nothing ℓ-primary. By Dirichlet, for each k ≥ 1 there are infinitely many primes p with v_ℓ(p−1) = k exactly (p ≡ 1 mod ℓ^k, p ≢ 1 mod ℓ^{k+1}). Hence D_ℓ ≅ ℚ_ℓ/ℤ_ℓ ⊕ ⊕_{k≥1}(ℤ/ℓ^k)^{(ω)}, and the extra ℤ/2 for ℓ = 2 is absorbed. B embeds in D iff each B_ℓ embeds in D_ℓ.

(3)⇒(4). Write D_ℓ = Q ⊕ R with Q = ℚ_ℓ/ℤ_ℓ and R the direct sum of cyclic groups. R¹ = 0, so an element of D_ℓ of infinite height has R-component of infinite height in R, hence zero. So D_ℓ¹ = Q. If B_ℓ ⊂ D_ℓ, then B_ℓ¹ ⊂ D_ℓ¹ = Q, whose socle has dimension 1.

(4)⇒(3). Let B = B_ℓ and B¹ = ℓ^ω B.
(i) B¹ is an ℓ-group whose socle has dimension ≤ 1. Every nonzero subgroup of B¹ meets the socle, so B¹ is an essential extension of its socle. Hence B¹ embeds in the injective hull of its socle, which is Q or 0. Fix an embedding j : B¹ → Q. Since Q is divisible, hence injective, j extends to a homomorphism J : B → Q.
(ii) B/B¹ has no nonzero elements of infinite height. Suppose x + B¹ has infinite height. Then for every n, x = ℓⁿ y_n + z_n with z_n ∈ B¹ ⊂ ℓⁿ B, so x ∈ ℓⁿ B for all n, and x ∈ B¹. B/B¹ is countable, so by Prüfer's theorem it is a direct sum of countably many cyclic groups ℤ/ℓ^{k_i}. Since every ℤ/ℓ^k occurs infinitely often in R, there is an embedding κ : B/B¹ → R.
(iii) The map (J, κ∘quotient) : B → Q ⊕ R is injective. If κ(b + B¹) = 0, then b ∈ B¹, and J(b) = j(b) = 0 forces b = 0.

(4)⇔(5). We have (B_ℓ¹)^∨ ≅ A_ℓ/(B_ℓ¹)^⊥. The annihilator of ℓⁿB_ℓ is A_ℓ[ℓⁿ]. The annihilator of an intersection of subgroups is the closure of the sum of the annihilators. So (B_ℓ¹)^⊥ = cl(∪_n A_ℓ[ℓⁿ]) = cl(tors A_ℓ). Moreover B_ℓ¹ embeds in ℚ_ℓ/ℤ_ℓ iff its dual is a quotient of ℤ_ℓ, i.e. procyclic. By (i), "embeds in ℚ_ℓ/ℤ_ℓ" is equivalent to (4). ∎

Examples. ℤ_ℓ²: cl(tors) = 0 and the quotient ℤ_ℓ² is not procyclic, so it is not realisable; this agrees with ℚ having a unique ℤ_ℓ-extension. ∏_n ℤ/ℓⁿ: torsion is dense, so it is realisable. The dual of the generalised Prüfer group H_{ω+1}: B¹ ≅ ℤ/ℓ, so it is realisable.

## 6. Π⁰₃-completeness

**Theorem 6.** The set of indices of computably presented abelian profinite groups that are Galois groups over ℚ is Π⁰₃-complete. Fix ℓ; the hardness already holds for pro-ℓ groups.

*Upper bound.* Dualise the presentation: B = colim A_n^∨ along the injections dual to the π_n. This is a computable torsion group with decidable equality, and B_ℓ is computable from it. "x has infinite ℓ-height" is Π⁰₂: ∀k ∃y (ℓ^k y = x). By Theorem 5(4), realisability is
∀ℓ ∀x, y ∈ B_ℓ[ℓ] [ ¬ht_∞(x) ∨ ¬ht_∞(y) ∨ y ∈ ⟨x⟩ ∨ x ∈ ⟨y⟩ ],
which is ∀(Σ⁰₂), i.e. Π⁰₃.

*Building blocks.* For 0 ≤ m ≤ ∞ let H_m = ⟨x, u_1, u_2, … (k ≤ m) | ℓx = 0, ℓ^k u_k = x⟩ (abelian). Map H_m → Q ⊕ ⊕_k ℤ/ℓ^k by x ↦ (1/ℓ, 0), u_k ↦ (1/ℓ^{k+1}, e_k). This is a homomorphism, because ℓ^k u_k ↦ (1/ℓ, 0). It is injective: if c x + Σ c_k u_k ↦ 0, then ℓ^k | c_k for all k, so the element lies in ⟨x⟩, and x ↦ (1/ℓ, 0) has order ℓ. The embeddings are compatible with the inclusions H_m ⊂ H_{m+1}, which are therefore injective.
* For m < ∞: in the image, ℓ^{m+1} z ↦ 0 for every z ∈ H_m (the first coordinate becomes c ℓ^m + Σ c_k ℓ^{m−k} ∈ ℤ and the others vanish). So H_m is finite, and H_m¹ = 0.
* For m = ∞: x = ℓ^k u_k has infinite height. Conversely, an element of infinite height has zero R-component, so by the injectivity argument it lies in ⟨x⟩. Hence H_∞¹ = ⟨x⟩ ≅ ℤ/ℓ.

*Reduction.* Let P = {e : ∀i R(e, i)} with R ∈ Σ⁰₂ be any Π⁰₃ set. Since Fin is Σ⁰₂-complete, there is a computable g with R(e, i) ⇔ W_{g(e,i)} finite. Let m_{e,i}(s) = |W_{g(e,i),s}| and let

B_{e,s} = ⊕_{i≤s} ( H_{m_{e,i}(s)} ⊕ H_{m_{e,i}(s)} ),

a finite group. The B_{e,s} increase with s via the injective inclusions above. Their union is B_e = ⊕_i (H_{m_i} ⊕ H_{m_i}) with m_i = |W_{g(e,i)}| ∈ ℕ ∪ {∞}. The dual system A_{e,s} = B_{e,s}^∨ with the surjective restriction maps is a computable presentation of the pro-ℓ group A_e = B_e^∨. Ulm subgroups commute with direct sums, so B_e¹ = ⊕_{i : m_i = ∞} (ℤ/ℓ)², and dim B_e¹[ℓ] = 2·#{i : W_{g(e,i)} infinite}. By Theorem 5, A_e is a Galois group over ℚ iff this is ≤ 1, iff it is 0, iff ∀i W_{g(e,i)} is finite, iff e ∈ P. ∎

**Corollary 6′.** Realisability over ℚ of computably presented profinite groups (no abelian hypothesis) is Π⁰₃-hard. An abelian group is realised only by abelian extensions, so the same reduction applies. The trivial upper bound is Σ¹₁: there exists a compatible sequence of fields, each node being checkable.

## 7. Sanity test

Could the argument of Theorem 5 prove something false? It predicts that the ℤ_ℓ-rank of any abelian Galois group over ℚ modulo the closure of its torsion is ≤ 1. That is the known statement that ℚ has exactly one ℤ_ℓ-extension, which also follows from Leopoldt's conjecture for ℚ (a theorem: r₂ = 0, and the unit rank is 0). It predicts that every countable direct sum of finite cyclic ℓ-groups is dual to a Galois group over ℚ. This is correct: choose distinct primes p_i ≡ 1 mod ℓ^{k_i} and take the degree-ℓ^{k_i} subfields of ℚ(ζ_{p_i}). These are linearly disjoint because they are ramified at distinct primes.

## 8. The hardness barrier and the compiler

**Proposition 8.** Let C be a conjecture of the form ∀x P(x), with x ranging over a decidable set X of finite objects. If C is true, then {x ∈ X : P(x)} = X is decidable. Hence a proof that {x : P(x)} is Γ-hard, for any class Γ containing an undecidable set, refutes C.

*Proof.* Immediate. ∎

For IGP, X = finite groups and P = "realisable". So the Σ¹₁ compiler, whose output is always a hardness or completeness statement for a family, cannot prove IGP or any of its forms. At most it could refute them by exhibiting a hard family. For an individual instance (a fixed group, a fixed embedding problem), compiling into an O(ℂ²)-exponential or W(ℤ)-Frobenius system yields an instance that is solvable iff the original instance holds. Deciding the compiled instance is exactly as hard as the original question, so geometry on the compiled side is a reformulation, not new information. The only infinite object that survives Step 1 is the unrestricted tower of Corollary 6′, and the abelian part of that is already exactly Π⁰₃ (Theorem 6).
