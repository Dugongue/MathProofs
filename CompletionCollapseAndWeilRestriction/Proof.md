# Proofs

Informal, not independently audited. *Revised 12-10.* (AA) and (USA) are now taken from M. Artin, "Algebraic approximation of structures over complete local rings", Publ. Math. IHES 36 (1969) 23–58, which we opened. Only (Rec), Lascar 1978, is still quoted from G. Rond, *Artin approximation*, arXiv 1506.04717 (Remark 3.19). [recalled] marks the few statements quoted from memory.

## 0. Inputs

**(AA) Algebraic Artin approximation** (Artin 1969, Theorem (1.10); also Rond, Theorem 2.16). Artin's hypothesis: R is a field or an excellent discrete valuation ring, and A is the henselization of a finite-type R-algebra at a prime. There is no restriction on the characteristic. With R = k and A = k⟨x⟩, the henselization of k[x] at (x): if f(x, y) ∈ k[x, y]^p and f(x, y(x)) = 0 for some y(x) ∈ k[[x]]^m, then for every c there is ỹ(x) ∈ k⟨x⟩^m with f(x, ỹ) = 0 and ỹ ≡ y mod (x)^c.

**(USA) Uniform strong approximation** (Artin 1969, Theorem (6.1); also Rond, Theorem 3.18, which adds Becker–Denef–Lipshitz–van den Dries 1979). There is an integer function β(n, N, d, c) such that: for every field k, every f ∈ k[X, Y]^r with X = (X_1..X_n), Y = (Y_1..Y_N) and degree(f) ≤ d, and all polynomials ȳ ∈ k[X]^N with f(X, ȳ) ≡ 0 mod (X)^β, there is y ∈ k[X]^{h N} (henselization at (X)) with f(X, y) = 0 and y ≡ ȳ mod (X)^c. In Artin's statement "degree(f)" is the sum of the degrees of the f_i, so it also bounds the number of equations. *Characteristic.* The statement is for an arbitrary field. In the proof, the case where V = Spec k[X, Y]/(f) is not generically smooth over k[X] is handled explicitly. Then the characteristic is ≤ deg f, and Raynaud's argument passes to a purely inseparable extension k'/k of degree bounded in terms of deg f and uses Weil restriction (the functor Π of FGA) to drop the dimension. So the positive-characteristic case is covered in the original. Artin's Corollary (6.4) and the remark after it also note that for finite fields the weak form follows from (1.10) by compactness.

**(Rec) Lascar 1978** (C. R. Acad. Sci. Paris 287; not obtained; quoted from Rond, Remark 3.19). The function β of (USA) can be chosen recursive. Artin obtains β by bounding his inductive proof with the Hermann–Stolzenberg degree bounds (his Theorem (6.5)), and Lascar verified that the resulting function is recursive. Only the many-one statements below use (Rec).

**(Hen) Henselization as a colimit** (Stacks Project, Lemma 10.155.1 = Tag 04GN, and Proposition 10.144.4 = Tag 00UE, both opened). For a local ring (R, m, κ), R^h = colim S over pairs (S, q) with R → S étale and q over m with residue field κ. If R → S is étale at q, then S_g is standard étale over R for some g ∉ q, i.e. S_g ≅ (R[z]/(G))_H with G monic in z and G′ invertible in (R[z]/(G))_H.

## 1. Theorem A

Fix n. Let F(x, y) = (F_1, …, F_r) with F_i ∈ ℤ[x, y] (or with coefficients in ℤ[κ] for named constants κ ∈ k; nothing changes), of total degree ≤ d, in m unknowns. Put B = β_{n,m,d}(1), computable by (Rec).

*The system F^β.* Introduce unknowns c_{j,α} for 1 ≤ j ≤ m and multi-indices α ∈ ℕ^n with |α| < B, and the polynomial vector Y_j(x) = Σ_{|α|<B} c_{j,α} x^α. Expand F_i(x, Y(x)) ∈ ℤ[c][x] and let F^β be the finite system consisting of the coefficients of all monomials x^γ with |γ| < B, for all i. This is a system over ℤ in the unknowns c, computable from F.

**Claim.** For every field k: F has a solution in k[[x]] ⟺ F^β has a solution in k ⟺ F has a solution in k⟨x⟩.

*Proof.* (1 ⇒ 2) If y(x) ∈ k[[x]]^m solves F, let c_{j,α} be the coefficients of y_j of degree < B. Since F has polynomial coefficients, F_i(x, y) mod (x)^B depends only on y mod (x)^B, so F_i(x, Y(x)) ≡ F_i(x, y(x)) = 0 mod (x)^B, i.e. c solves F^β.
(2 ⇒ 1) If c ∈ k solves F^β, then Y(x) ∈ k[x]^m ⊂ k[[x]]^m satisfies F(x, Y(x)) ∈ (x)^B = (x)^{β(1)}. By (USA) there is ỹ ∈ k[[x]]^m with F(x, ỹ) = 0.
(1 ⇔ 3) k⟨x⟩ ⊂ k[[x]] gives 3 ⇒ 1, and (AA) gives 1 ⇒ 3. ∎

*Lower bound.* For a system G(y) = 0 over ℤ (no x): G has a solution in k iff it has one in k[[x]] (or k⟨x⟩): one direction by k ⊂ k[[x]], the other by applying the ring homomorphism k[[x]] → k, x ↦ 0, which fixes integers (and named constants of k). So H10(k) ≤_m H10(k[[x]]; x) by the identity map.

Together: H10(k[[x]]; x) ≡_m H10(k⟨x⟩; x) ≡_m H10(k), with reductions independent of k. This many-one form uses (Rec) to compute B.

### 1.2 The Turing form without (Rec)

For c ∈ ℕ let F^{(c)} be the truncated system built as above with B replaced by c. It is computable from (F, c) and needs no knowledge of β.

**(i) Unsolvability is a Σ₁ condition relative to H10(k).** F has no solution in k[[x]] ⟺ there is c such that F^{(c)} has no solution in k. (⇐) A solution y in k[[x]] truncates to a solution of F^{(c)} for every c, as in (1 ⇒ 2). (⇒) Take c = β(n, m, d, 0) from Artin (6.1), which exists although we cannot compute it. If F^{(c)} had a solution, (6.1) would give an exact solution in k⟨x⟩ ⊂ k[[x]].

**(ii) Solvability is a Σ₁ condition relative to H10(k).** *Revised 12-10: the witness is now proved in full.* We use **Lemma H** of FiniteResidueFieldsDecideLocalDiophantineProblems (Proof, §1A; revision recorded in the index), which is stated for an arbitrary ring A_0 and prime 𝔭 and proved there from Stacks Project tags 04GN, 04AX, 00UB, 00UE and 04GG, all opened. For the reader's convenience we restate it in the case used here: A_0 = k[x], 𝔭 = (x), R = k[x]_{(x)}, R^h = k⟨x⟩, κ = k, with reduction mod 𝔭 given by x ↦ 0.

For H, p_1, …, p_m ∈ k[x, z] and N ≥ 0 let Φ_i = Σ_α c_{iα}(x) p^α H^{N(d−|α|)} ∈ k[x, z], where F_i = Σ_α c_{iα}(x) y^α. Whenever H is invertible, Φ_i = H^{Nd} F_i(x, p/H^N). *Hensel data over k* consist of G ∈ k[x][z] monic in z, H ∈ k[x, z], s ∈ k[x], integers N, M ≥ 0, p_1, …, p_m, q_1, …, q_r ∈ k[x, z], and z_0 ∈ k, such that

(H1) G(0, z_0) = 0, ∂_zG(0, z_0) ≠ 0, H(0, z_0) ≠ 0, s(0) ≠ 0;
(H2) s · H^M · Φ_i = G · q_i in k[x, z], for every i.

**Claim (Lemma H for k[x]_{(x)}).** F has a solution in k⟨x⟩ (equivalently, by (AA), in k[[x]]) iff Hensel data over k exist.

(⇐) k⟨x⟩ is henselian and local with maximal ideal (x) and residue field k (Stacks 04GN). z_0 is a simple root of G(0, z), and G is monic, so by Stacks 04GG ((1) ⇒ (2)) there is ζ ∈ k⟨x⟩ with G(x, ζ) = 0 and ζ(0) = z_0. s and H(x, ζ) have nonzero constant terms s(0) and H(0, z_0), so they are units. Substituting z = ζ in (H2) gives s H(x, ζ)^M Φ_i(x, ζ) = 0, so Φ_i(x, ζ) = 0. Hence y_j = p_j(x, ζ)/H(x, ζ)^N satisfies F_i(x, y) = H(x, ζ)^{−Nd} Φ_i(x, ζ) = 0.

(⇒) Let y ∈ k⟨x⟩^m solve F.
1. *A finite stage* (04GN, 04AX). k⟨x⟩ is the filtered colimit of étale R-algebras S with a prime q over (x) and κ(q) = k. The y_j come from one stage, and the finitely many elements F_i(y) vanish at a later stage. So F(y) = 0 already in such an S.
2. *Standard étale* (00UE, 00UB). Some g ∈ S ∖ q gives S_g ≅ R[z]_h/(f) with f ∈ R[z] monic of degree e, h ∈ R[z], and f′ invertible in S_g.
3. *Monic over k[x].* Let σ ∈ k[x], σ(0) ≠ 0, be a common denominator of the coefficients of f, and put G(z′) = σ^e f(z′/σ) ∈ k[x][z′]. G is monic, (G) = (f) under the R-automorphism z = z′/σ (σ is a unit of R), and ∂G/∂z′ = σ^{e−1} f′(z′/σ) is still invertible. Multiplying h(z′/σ) by units of R (powers of σ and denominators with nonzero constant term) gives h_1 ∈ k[x, z′] with the same localization. Rename z′ as z.
4. *Denominators into H.* Write y_j as the class of P_j/h_1^{n_j}, P_j ∈ R[z]. Let N = max(1, n_j), choose t ∈ k[x] with t(0) ≠ 0 and tP_j ∈ k[x, z] for all j, and put H = t h_1 and p_j = t^N h_1^{N−n_j} P_j. Then p_j/H^N = y_j, and R[z]_H = R[z]_{h_1}. *(This corrects the earlier sketch, which wrote y_j = p_j/(v_j H^N) and replaced H by v_1⋯v_m H without adjusting the numerators; the present bookkeeping is exact.)*
5. *The root z_0.* S_g ⊗_R k = (k[z]/(G(0, z)))_{H(0, z)}. The prime qS_g has residue field k, so it corresponds to (z − z_0) with z_0 ∈ k, G(0, z_0) = 0 and H(0, z_0) ≠ 0. ∂_zG is a unit of S_g, so ∂_zG(0, z_0) ≠ 0.
6. *The identity over k[x].* In (R[z]/(G))_H we have Φ_i/H^{Nd} = F_i(y) = 0. So H^{M}Φ_i = G Q_i in R[z] for some M and Q_i ∈ R[z]. Choose u ∈ k[x] with u(0) ≠ 0 and uQ_i ∈ k[x, z]. The polynomial uH^MΦ_i − G·uQ_i ∈ k[x, z] is zero in R[z]. Since k[x, z] → R[z] is injective (k[x] is a domain), it is already zero in k[x, z]. Take s = u and q_i = uQ_i. This gives (H2), and steps 4 and 5 give (H1). ∎

*Effectivity.* For fixed degree bounds on G, H, s, p, q and fixed N, M, the data are a finite system over ℤ (with the named constants of F) in the unknown coefficients. The condition "G monic" fixes the leading coefficient to 1. Each inequation a ≠ 0 in (H1) becomes ∃b ab = 1. (H2) becomes the equality of the coefficients of all monomials x^a z^b on both sides. So "F is solvable" is a computable union over shapes of instances of H10(k).

**(iii) The algorithm.** Given F and an H10(k) oracle, search simultaneously for c with F^{(c)} ∉ H10(k) and for a shape whose Hensel system lies in H10(k). Exactly one search succeeds. The algorithm does not depend on k. Hence H10(k[[x]]; x) ≡_T H10(k⟨x⟩; x) ≡_T H10(k) uniformly, from (AA), (USA) and (Hen) alone. The lower bound H10(k) ≤_m H10(k[[x]]; x) below is many-one in any case.

### 1.3 Finite fields without any approximation function

Let k = F_q. (a) If F^{(c)} is solvable in F_q for every c, pick polynomial truncations y^{(c)} with F(x, y^{(c)}) ∈ (x)^c. F_q[[x]]^m is compact in the (x)-adic topology (a product of finite discrete sets), so a subsequence converges to some y, and F(x, y) = 0 by continuity. Hence unsolvability is witnessed by some c with F^{(c)} unsolvable, and that is a finite check over F_q. (b) Solvability is witnessed by Hensel data as in §1.2(ii), which by (AA) exist whenever a formal solution exists, and which can be checked effectively over F_q. So H10(F_q[[x]]; x) is decidable using only Artin (1.10) and (Hen). This is the compactness argument Artin mentions after his Corollary (6.4).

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
2. *Positive characteristic.* For k = F_q, solvability of systems of equations over F_q[[x_1, …, x_n]] with parameters x is decidable for all n. Denef and Schoutens proved decidability of the full existential theory of F_p[[t]] (inequations allowed) assuming resolution of singularities in characteristic p (as stated in Anscombe–Koenigsmann, arXiv 1306.6760, introduction); the unconditional part is exactly the inequation-free part. We did not find this corollary stated. By §1.3 it follows from Artin's (1.10) and compactness alone, as Artin himself remarks after his Corollary (6.4), so it is presumably known. For infinite fields k of characteristic p (for example F̄_p or F_q(s)), §1.2 gives H10(k[[x]]; x) ≡_T H10(k) from Artin's (6.1), which is valid in characteristic p. In particular H10(F̄_p[[x]]; x) is decidable.
3. *Global vs local.* Denef proved H10(R[t]; t) undecidable for every integral domain R (Garcia-Fritz–Pasten, arXiv 1411.7109, introduction). For n ≥ 1, H10(k[x_1..x_n]; x) is undecidable too: a system over ℤ[x_1] has a solution in k[x_1, …, x_n] iff it has one in k[x_1] (specialise x_2 = … = x_n = 0). With Theorem A: for every field k with H10(k) decidable, H10 is undecidable over k[x] and decidable over k⟨x⟩ and k[[x]]. The undecidability is a global phenomenon.
4. *Undecidable residue field.* By Bhargava–Burungale (2611.16130; totally real fields 2612.08971), H10(ℚ[[x]]) and H10(K[[x]]), K totally real, are undecidable, and so is the local Diophantine problem at every closed point of a variety over ℚ with k(P) = ℚ or totally real.
5. *Rings of integers.* Theorem B with S = O_K, R = ℤ (O_K is free over ℤ) gives H10(O_K) ≤_m H10(ℤ); Koymans–Pagano (2412.01768) define ℤ positive-existentially in O_K, so H10(O_K) ≡_m H10(ℤ).
6. *ℂ(t) and ℝ(t).* ℂ(t) = ℝ(t) ⊕ ℝ(t)·i, so H10(ℂ(t); t) ≤_m H10(ℝ(t); t). Denef (1978) proved H10(K(t); t) undecidable for formally real K [recalled]. Hence a decision procedure for ℂ(t) would exhibit a strict drop under a quadratic Weil restriction, and a positive-existential definition of ℝ(t) inside ℂ(t) (with parameters) would prove H10(ℂ(t)) undecidable. (The second remark is an instance of Theorem B and is presumably folklore.)

## 5. What is new

The approximation theorems are classical; the decidability consequences in Theorem A for specific fields are presumably known to experts. New here: the uniform statement H10(k[[x]]) ≡_m H10(k⟨x⟩) ≡_m H10(k) over all fields at once, its local-ring form (Theorem C) for every closed point of every variety with separable residue field, and the functoriality table locating the drop from undecidable to decidable between k[x] and its henselization, with the localisation step left open.
