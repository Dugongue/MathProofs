# Proofs

Informal, not independently audited. Inputs from the literature are quoted in the form given in G. Rond, *Artin approximation*, arXiv 1506.04717 (v4), which we opened; the original papers were not opened. [recalled] marks the few statements quoted from memory.

## 0. Inputs

**(AA) Algebraic Artin approximation** (Artin 1969; Rond, Theorem 2.16). Let k be a field and f(x, y) ∈ k[x, y]^p. If f(x, y(x)) = 0 for some y(x) ∈ k[[x]]^m, then for every c there is an algebraic power series solution ỹ(x) ∈ k⟨x⟩^m with ỹ ≡ y mod (x)^c. Here k⟨x⟩ is the henselization of k[x]_{(x)} (Rond, after Theorem 2.16).

**(USA) Uniform strong approximation** (Artin 1969, Becker–Denef–Lipshitz–van den Dries 1979; Rond, Theorem 3.18). For all n, m, d there is a function β = β_{n,m,d}: ℕ → ℕ such that for every field k, every f(x, y) ∈ k[x, y]^r of total degree ≤ d (x = (x_1..x_n), y = (y_1..y_m)), every c and every y(x) ∈ k[[x]]^m with f(x, y(x)) ∈ (x)^{β(c)}, there is ỹ(x) ∈ k[[x]]^m with f(x, ỹ(x)) = 0 and ỹ − y ∈ (x)^c.

**(Rec) Lascar 1978** (Rond, Remark 3.19). The function β of (USA) can be chosen recursive (as a function of n, m, d, c).

## 1. Theorem A

Fix n. Let F(x, y) = (F_1, …, F_r) with F_i ∈ ℤ[x, y] (or with coefficients in ℤ[κ] for named constants κ ∈ k; nothing changes), of total degree ≤ d, in m unknowns. Put B = β_{n,m,d}(1), computable by (Rec).

*The system F^β.* Introduce unknowns c_{j,α} for 1 ≤ j ≤ m and multi-indices α ∈ ℕ^n with |α| < B, and the polynomial vector Y_j(x) = Σ_{|α|<B} c_{j,α} x^α. Expand F_i(x, Y(x)) ∈ ℤ[c][x] and let F^β be the finite system consisting of the coefficients of all monomials x^γ with |γ| < B, for all i. This is a system over ℤ in the unknowns c, computable from F.

**Claim.** For every field k: F has a solution in k[[x]] ⟺ F^β has a solution in k ⟺ F has a solution in k⟨x⟩.

*Proof.* (1 ⇒ 2) If y(x) ∈ k[[x]]^m solves F, let c_{j,α} be the coefficients of y_j of degree < B. Since F has polynomial coefficients, F_i(x, y) mod (x)^B depends only on y mod (x)^B, so F_i(x, Y(x)) ≡ F_i(x, y(x)) = 0 mod (x)^B, i.e. c solves F^β.
(2 ⇒ 1) If c ∈ k solves F^β, then Y(x) ∈ k[x]^m ⊂ k[[x]]^m satisfies F(x, Y(x)) ∈ (x)^B = (x)^{β(1)}. By (USA) there is ỹ ∈ k[[x]]^m with F(x, ỹ) = 0.
(1 ⇔ 3) k⟨x⟩ ⊂ k[[x]] gives 3 ⇒ 1, and (AA) gives 1 ⇒ 3. ∎

*Lower bound.* For a system G(y) = 0 over ℤ (no x): G has a solution in k iff it has one in k[[x]] (or k⟨x⟩): one direction by k ⊂ k[[x]], the other by applying the ring homomorphism k[[x]] → k, x ↦ 0, which fixes integers (and named constants of k). So H10(k) ≤_m H10(k[[x]]; x) by the identity map.

Together: H10(k[[x]]; x) ≡_m H10(k⟨x⟩; x) ≡_m H10(k), with reductions independent of k.

*Quotients.* If I = (g_1, …, g_s) with g_l ∈ ℤ[x] (or ℤ[κ][x]), a system F(y) = 0 over A/I (A = k[[x]] or k⟨x⟩) is solvable iff the system F_i(x, y) = Σ_l g_l z_{il} (new unknowns z) is solvable over A. Conversely H10(k) ≤_m H10(A/I) by the same specialisation argument when I ⊂ (x) (A/I → k is still a ring map fixing ℤ). ∎

*Remarks.* (i) The reduction F ↦ F^β is many-one and uses one query; it does not depend on k, so it is uniform over all fields of all characteristics. (ii) The proof says nothing about inequations: "y ≠ 0" in k[[x]] is not a system of equations, and it is exactly what makes the full existential theory harder (Denef–Schoutens for F_p[[t]]). (iii) The size of B is not controlled; the reduction is computable, not efficient (Rond, Remark 3.19, explains why the proof gives no better bound).

## 2. Theorem B

Let S = ⊕_{i=1}^n R e_i with e_i e_j = Σ_l c_{ijl} e_l and 1_S = Σ_i u_i e_i, c, u ∈ R. Let P be a finite tuple of elements of S, p = Σ_i p_i e_i. Let P' = (c, u, p_i). Given a system F(y) = 0 over ℤ[P] in unknowns y_1, …, y_m ∈ S, write y_j = Σ_i y_{j,i} e_i with y_{j,i} ∈ R. Every integer N is N·Σ u_i e_i, every product is expanded with the structure constants, and so F_t(y) = Σ_l F_{t,l}(y_{·,·}) e_l with F_{t,l} ∈ ℤ[P'][y_{·,·}], computable from F. Since (e_l) is a basis, F has a solution in S iff the system {F_{t,l} = 0} has a solution in R. This is a many-one reduction H10(S; P) ≤_m H10(R; P'), uniform in (R, S, basis), with mn unknowns.

If R = {s ∈ S : ∃ z ∈ S^k ψ(s, z)} for a system ψ with coefficients in ℤ[Q], Q ⊂ S, then a system G(w) = 0 over ℤ[P''] with P'' ⊂ R has a solution in R iff G(w) = 0 ∧ ⋀_j ψ(w_j, z_j) has a solution in S; so H10(R; P'') ≤_m H10(S; P'', Q). ∎

*Geometric form.* For an affine S-scheme X of finite type, the same expansion defines the Weil restriction R_{S/R}X, an affine R-scheme of finite type with (R_{S/R}X)(R) = X(S); for a finite field extension L/K of degree n and X of dimension d, R_{L/K}X has dimension nd (it becomes X^n after base change to a normal closure). So Weil restriction maps the d-dimensional layer of H10(L) into the nd-dimensional layer of H10(K).

## 3. Theorem C

Let X = Spec k[z_1, …, z_N]/J near P, and k' = k(P), separable over k, with primitive element α. Since k' is separable over k, Hensel's lemma lifts α (a simple root of its minimal polynomial modulo the maximal ideal) to a unique root in Ô = Ô_{X,P}, giving a coefficient field k' ↪ Ô containing k. The point P gives a k'-rational point P' of X_{k'} (the diagonal component of Spec k' ⊗_k k'), and the induced map Ô_{X_{k'},P'} → Ô is an isomorphism of complete local k'-algebras: the base change X_{k'} → X is étale, so it induces an isomorphism on completions at points where the residue field does not grow, and k'(P') = k' = k(P) [standard; recalled]. Translating P' to the origin, Ô ≅ k'[[x_1, …, x_N]]/J' with J' generated by polynomials over k' (the translated generators of J). By Theorem A with named constant α (its minimal polynomial is part of every instance), H10(Ô) ≡_m H10(k'), the lower bound by the residue map Ô → k', which fixes the coefficient field. Finally k' is free over k with basis 1, α, …, α^{e−1}, so Theorem B gives H10(k') ≤_m H10(k), with equivalence when k is positive-existentially definable in k'. The parameters are the images of z_i − z_i(P) (which generate the maximal ideal) and α. ∎

## 4. Corollaries

1. *Decidable residue fields.* H10(k) is decidable for k algebraically closed (computable presentation; quantifier elimination), real closed (Tarski), ℚ_p and its finite extensions (Ax–Kochen–Ershov [recalled]), finite fields (finite search), pseudo-finite fields with decidable theory (Ax [recalled]). For each of them and each n, Theorem A decides solvability of systems over k[[x]] and k⟨x⟩, and Theorem C decides the local Diophantine problem at points of varieties over such k with separable residue fields.
2. *Positive characteristic.* For k = F_q, solvability of systems of equations over F_q[[x_1, …, x_n]] with parameters x is decidable for all n. Denef and Schoutens proved decidability of the full existential theory of F_p[[t]] (inequations allowed) assuming resolution of singularities in characteristic p (as stated in Anscombe–Koenigsmann, arXiv 1306.6760, introduction); the unconditional part is exactly the inequation-free part. We did not find this corollary stated, but it is immediate from (USA)+(Rec), so it is presumably known.
3. *Global vs local.* Denef proved H10(R[t]; t) undecidable for every integral domain R (Garcia-Fritz–Pasten, arXiv 1411.7109, introduction). For n ≥ 1, H10(k[x_1..x_n]; x) is undecidable too: a system over ℤ[x_1] has a solution in k[x_1, …, x_n] iff it has one in k[x_1] (specialise x_2 = … = x_n = 0). With Theorem A: for every field k with H10(k) decidable, H10 is undecidable over k[x] and decidable over k⟨x⟩ and k[[x]]. The undecidability is a global phenomenon.
4. *Undecidable residue field.* By Bhargava–Burungale (2611.16130; totally real fields 2612.08971), H10(ℚ[[x]]) and H10(K[[x]]), K totally real, are undecidable, and so is the local Diophantine problem at every closed point of a variety over ℚ with k(P) = ℚ or totally real.
5. *Rings of integers.* Theorem B with S = O_K, R = ℤ (O_K is free over ℤ) gives H10(O_K) ≤_m H10(ℤ); Koymans–Pagano (2412.01768) define ℤ positive-existentially in O_K, so H10(O_K) ≡_m H10(ℤ).
6. *ℂ(t) and ℝ(t).* ℂ(t) = ℝ(t) ⊕ ℝ(t)·i, so H10(ℂ(t); t) ≤_m H10(ℝ(t); t). Denef (1978) proved H10(K(t); t) undecidable for formally real K [recalled]. Hence a decision procedure for ℂ(t) would exhibit a strict drop under a quadratic Weil restriction, and a positive-existential definition of ℝ(t) inside ℂ(t) (with parameters) would prove H10(ℂ(t)) undecidable. (The second remark is an instance of Theorem B and is presumably folklore.)

## 5. What is new

The approximation theorems are classical; the decidability consequences in Theorem A for specific fields are presumably known to experts. New here: the uniform statement H10(k[[x]]) ≡_m H10(k⟨x⟩) ≡_m H10(k) over all fields at once, its local-ring form (Theorem C) for every closed point of every variety with separable residue field, and the functoriality table locating the drop from undecidable to decidable between k[x] and its henselization, with the localisation step left open.
