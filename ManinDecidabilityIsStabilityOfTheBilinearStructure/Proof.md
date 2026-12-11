# Proof: Manin decidability is stability of the bilinear structure

## 0. Setting and conventions

R is a commutative ring of finite type over ℤ, so R is noetherian. U and V are finitely generated R-modules with R-generators f_1, …, f_s of U and g_1, …, g_t of V. W is an R-module, and B: U × V → W is R-bilinear: B(ru, v) = rB(u, v) = B(u, rv).

F(B) is the three-sorted structure (U, V, W; +, 0, B). It names no constants and no scalars. "Interprets with parameters" is meant in the usual model-theoretic sense, and parameters are always among the f_i and g_j.

We write I_B = ⟨B(U, V)⟩ ≤ W. By R-bilinearity, B(u, Σ_j r_j g_j) = Σ_j B(r_j u, g_j). Hence

(0.1) I_B = { Σ_{j ≤ t} B(u_j, g_j) : u_j ∈ U },

so every element of I_B is a sum of at most t values (finite width), and I_B is definable in F(B) with parameters g_j.

The Manin problem for B takes systems Σ_{i,j} a_ij B(u_i, v_j) = c with integer coefficients and constants c in I_B, and asks whether they are solvable. By D. Ganz, Hexagon 2612.00484 (Manin 7.2, proved), it is decidable iff I_B is finite, and c.e.-complete otherwise. This settles (1) ⇔ (2) of Theorem A, and we prove (2) ⇒ (3) ⇒ (4) ⇒ (5) ⇒ (2).

(3) ⇒ (4) holds because stable theories are NIP. (4) ⇒ (5) holds because (ℕ,+,×) has the independence property (the formula x | y), and NIP is preserved under interpretations. It remains to prove (2) ⇒ (3) (§1) and ¬(2) ⇒ ¬(5) (§2–§3).

## 1. Finite image implies stability

Assume I_B is finite, of order m. Let U_0 = {u : B(u, V) = 0}. By (0.1) applied symmetrically, U_0 = {u : B(u, g_j) = 0 for all j}. The map u ↦ (B(u, g_j))_j is a group homomorphism U → I_B^t with kernel U_0. Hence [U : U_0] ≤ m^t is finite. Symmetrically, V_0 = {v : B(f_i, v) = 0 for all i} has finite index.

Since U/U_0 has exponent dividing N = [U : U_0]!, we have NU ⊆ U_0. Hence U_0 is a finite union of cosets of NU, namely a_1 + NU, …, a_p + NU, and every coset of U_0 is a finite union of cosets of NU. The same holds for V_0 and some N'V.

B is constant on cosets: B(a + x, b + y) = B(a, b) for x ∈ U_0 and y ∈ V_0. So the graph of B is

  Graph(B) = ⋃_{(a,b) ∈ T_U × T_V} (a + U_0) × (b + V_0) × {B(a, b)},

where T_U and T_V are finite transversals. This is a finite union of products of cosets of NU, N'V and points of W. Hence Graph(B) is definable, with finitely many parameters, in the disjoint union of the three pure abelian groups (U,+) ⊔ (V,+) ⊔ (W,+), because NU = {Nx : x ∈ U} is definable.

The theory of every abelian group is stable (Szmielew; more generally every module, by Baur–Monk and Ziegler). A disjoint union of stable structures is stable. Adding parameters preserves stability, and so does passing to a reduct of a definitional expansion. Therefore F(B) is stable. ∎

*Remark.* If U and V are finitely generated as abelian groups, then (U,+) and (V,+) are superstable, and so is F(B). For U = ℤ[t] (R = ℤ[t]), the group (U,+) ≅ ℤ^(ω) is stable but not superstable, because the chain 2^n U consists of definable subgroups of infinite index. So "superstable" cannot replace "stable" in Theorem A.

## 2. Reduction to a nondegenerate, full bilinear map

Assume I_B is infinite. With U_0 and V_0 as in §1 (definable with parameters), put Ū = U/U_0, V̄ = V/V_0, W' = I_B, and B̄: Ū × V̄ → W', B̄(ū, v̄) = B(u, v).

B̄ is well defined, R-bilinear and nondegenerate on both sides. It is full in the sense of (0.1): W' is the set of sums Σ_j B̄(y_j, ḡ_j). All of Ū, V̄, W' and B̄ are interpretable in F(B) with parameters: they are quotients by definable subgroups and a definable subset. Ū and V̄ are f.g. R-modules with generators f̄_i and ḡ_j.

**Lemma 2.1.** Ū is infinite, and R/ann_R(Ū) is infinite.

*Proof.* If Ū were finite, W' = Σ_j B̄(Ū, ḡ_j) would be finite. If R/ann(Ū) were finite, Ū would be a f.g. module over a finite ring, hence finite. ∎

**Uniqueness principle.** If y, y' ∈ Ū and B̄(y, ḡ_j) = B̄(y', ḡ_j) for all j, then B̄(y − y', Σ r_j ḡ_j) = 0 for all r_j ∈ R. Hence y − y' lies in the left radical, which is 0, so y = y'. Symmetrically on V̄ with the f̄_i.

## 3. The ring of scalars is interpretable

A **scalar** of B̄ is a pair (α, β) with α ∈ End_ℤ(Ū) and β ∈ End_ℤ(V̄) such that:

(Sc1) B̄(αu, v) = B̄(u, βv) for all u, v;

(Sc2) there is an additive map γ: W' → W' with γ(B̄(u, v)) = B̄(αu, v) for all u, v.

Scalars form a ring P = P(B̄) under (α, β) + (α', β') = (α + α', β + β') and (α, β)·(α', β') = (αα', β'β). Closure under products holds because B̄(αα'u, v) = B̄(α'u, βv) = B̄(u, β'βv), with γγ' for (Sc2). This is Myasnikov's ring of scalars.

**Lemma 3.1 (properties of P).**
- (a) α and β determine each other, and each is R-linear.
- (b) P is commutative.
- (c) r ↦ (r·, r·) embeds R/ann_R(Ū) into P, so P is infinite.
- (d) P is a finitely generated ring.

*Proof.*

(a) If (α, β) and (α, β') are scalars, then B̄(u, βv − β'v) = 0 for all u, so β = β' by nondegeneracy, and symmetrically. For R-linearity: B̄(α(ru), v) = B̄(ru, βv) = rB̄(u, βv) = B̄(rαu, v) for all v, so α(ru) = rαu. The same argument works for β.

(b) Let (α, β) and (α', β') be scalars with maps γ and γ'. Then γ(B̄(x, y)) = B̄(αx, y) = B̄(x, βy). Hence

  γγ'B̄(u, v) = γB̄(α'u, v) = B̄(α'u, βv),
  γ'γB̄(u, v) = γ'B̄(u, βv) = B̄(α'u, βv).

So γγ' = γ'γ on the generating set of W', hence on W'. Then B̄(αα'u, v) = γγ'B̄(u, v) = γ'γB̄(u, v) = B̄(α'αu, v) for all v, so αα' = α'α. Then ββ' = β'β by (a).

(c) Multiplication by r is a scalar with γ = r·. Its kernel is ann_R(Ū) (if rŪ = 0 the pair is 0, and conversely). R/ann(Ū) is infinite by Lemma 2.1.

(d) α ↦ (α, β) identifies P with an R-submodule of End_R(Ū): it is closed under R-multiples by (c) and the ring operations. End_R(Ū) is a finitely generated R-module because Ū is f.g. and R is noetherian. So P is a f.g. R-module, hence a f.g. R-algebra, hence a finitely generated ring. ∎

**Lemma 3.2 (interpretation).** P is interpretable in F(B) with parameters f_i and g_j.

*Proof.* Code a scalar by the tuple τ = (x_1, …, x_s, a_1, …, a_t) ∈ Ū^s × V̄^t with x_i = αf̄_i and a_j = βḡ_j.

Let D be the set of tuples satisfying the conjunction of the following first-order conditions. Each is written in F(B) through the interpretation of §2, using the parameters.

- (D1) ∀u ∈ Ū ∃x ∈ Ū ⋀_j B̄(x, ḡ_j) = B̄(u, a_j). By the uniqueness principle x is unique; call it α_τ(u). This is a definable function.
- (D2) ∀v ∈ V̄ ∃y ∈ V̄ ⋀_i B̄(f̄_i, y) = B̄(x_i, v). Again y is unique; call it β_τ(v).
- (D3) ∀u ∀v B̄(α_τ u, v) = B̄(u, β_τ v).
- (D4) ∀y_1, …, y_t ∈ Ū [Σ_j B̄(y_j, ḡ_j) = 0 → Σ_j B̄(α_τ y_j, ḡ_j) = 0].

**Claim 1. For τ ∈ D, (α_τ, β_τ) is a scalar whose code is τ.**
- *Additivity of α_τ.* α_τ(u) + α_τ(u') satisfies the condition defining α_τ(u + u'), so they are equal by uniqueness. The same holds for β_τ.
- *(Sc1)* is (D3).
- *R-linearity of α_τ.* B̄(α_τ(ru), ḡ_j) = B̄(ru, a_j) = rB̄(u, a_j) = B̄(rα_τ u, ḡ_j).
- *(Sc2).* Define γ(Σ_j B̄(y_j, ḡ_j)) = Σ_j B̄(α_τ y_j, ḡ_j) on W' (every element has this form by (0.1)). It is well defined by (D4). Now let w = Σ_{l ≤ M} B̄(u_l, v_l) be an arbitrary finite sum. Write v_l = Σ_j r_lj ḡ_j and y_j = Σ_l r_lj u_l. Then w = Σ_j B̄(y_j, ḡ_j), and R-linearity of α_τ gives γ(w) = Σ_l B̄(α_τ u_l, v_l). In particular γ is additive and γB̄(u, v) = B̄(α_τ u, v).
- *Code.* By (D2) and (D3), B̄(α_τ f̄_i, v) = B̄(f̄_i, β_τ v) = B̄(x_i, v) for all v, so α_τ f̄_i = x_i. Also β_τ ḡ_j = a_j: B̄(u, β_τ ḡ_j) = B̄(α_τ u, ḡ_j) = B̄(u, a_j) for all u, by (D3) and (D1).

**Claim 2. Every scalar's code lies in D.** Conditions (D1)–(D4) hold for a scalar by its definition and (a).

So τ ↦ (α_τ, β_τ) is a bijection from D onto P, and equality on P is equality of codes.

*Operations.*
- *Addition* is coordinatewise addition of codes. The code of a sum is the sum of the codes, because α and β are additive.
- *Product.* The code of (α, β)(α', β') is ((αα'f̄_i)_i, (β'βḡ_j)_j) = ((α_τ x'_i)_i, (β_{τ'} a_j)_j). This is definable through the definable functions α_τ and β_{τ'}.
- *Constants.* 0 and 1 have the codes (0, 0) and (f̄, ḡ).

All of this is first-order in F(B) with parameters. ∎

**Lemma 3.3.** If I_B is infinite, F(B) interprets (ℕ, +, ×) with parameters.

*Proof.* By Lemmas 3.1 and 3.2, F(B) interprets an infinite, finitely generated commutative ring P. Every infinite f.g. commutative ring interprets (ℕ, +, ×) with parameters. This is Noskov (Mat. Zametki 33, 1983); see also Aschenbrenner–Khélif–Naziazeno–Scanlon (IMRN 2020), where it is shown that ℕ is interpretable in every infinite f.g. commutative ring. Interpretations compose. ∎

This proves ¬(2) ⇒ ¬(5) and completes Theorem A. ∎

## 4. Theorem B: class-2 nilpotent groups

Let G be f.g. nilpotent of class ≤ 2 with generators x_1, …, x_d. Then G/Z(G) is abelian, [G,G] ≤ Z(G), and the commutator map B_G(x̄, ȳ) = [x, y] is a well-defined ℤ-bilinear map G/Z × G/Z → [G,G]. Its image generates [G,G].

**(1) ⇔ (2).** This is Theorem A, (1) ⇔ (2), with R = ℤ: U = V = G/Z(G) is a f.g. abelian group.

**(2) ⇒ (3).** If [G,G] is finite, every conjugacy class x^G ⊆ x[G,G] is finite. The centraliser of each generator then has finite index, so Z(G) = ⋂_i C(x_i) has finite index. Hence G is centre-by-finite, in particular virtually abelian.

**(3) ⇒ (2).** If G is virtually abelian, let A ≤ G be abelian of finite index. The Mal'cev completion of G/torsion is a nilpotent Lie group containing a lattice with an abelian finite-index subgroup. That lattice is Zariski dense, so the Lie group is abelian. Hence G/T is abelian for the finite torsion subgroup T, so [G,G] ≤ T is finite.

**(2) ⇒ (4).** Z = Z(G) has finite index by the argument above. Fix a transversal {s_1, …, s_n} of Z and write every element uniquely as z·s_a. Then (z s_a)(z' s_b) = z z' c(a, b) s_{a·b}, where s_a s_b = c(a, b) s_{a·b} with c(a, b) ∈ Z, because Z is central. So G is definable in (Z, +) with the finitely many constants c(a, b). Since (Z, +) is stable, G is stable.

**(4) ⇒ (5)** is clear.

**(5) ⇒ (2).** Z(G) = ⋂ C(x_i) is definable with parameters. [G,G] = {Π_i [x_i, w_i] : w_i ∈ G} is definable: in class 2, Π_{i<j} [x_i, x_j]^{n_ij} = Π_i [x_i, Π_j x_j^{n_ij}]. Hence F(B_G) is interpretable in G. If [G,G] were infinite, Theorem A would make F(B_G), and hence G, interpret arithmetic, so G would not be NIP.

**Ershov.** A f.g. nilpotent group has a decidable elementary theory iff it is virtually abelian (Ershov 1972). This adds decidability of Th(G) to the list. ∎

## 5. Boundary examples

- **ℝ.** For B = multiplication on ℝ, solvability of Σ a_ij u_i v_j = c over ℝ is decidable (Tarski), but F(B) is bi-interpretable with the real field, which is unstable. Similarly ℤ_p is decidable (Ax–Kochen–Ershov) and unstable (the valuation order). So finite generation is essential.
- **Commutator equations.** For the Heisenberg group H₃, commutator equations are decidable by the programme's commutator law, yet H₃ is unstable. So Theorem A is specific to the Manin (bilinear-value) problem.
