# Two elliptic-surface conjectures make ℤ Diophantine in every unirational function field over a number field: proofs

Status: written proof, not independently audited. The main theorem assumes two named hypotheses, (H1) and (H2) below. Neither is implied by (★) or by the confirmed Alpöge statements. Everything else is unconditional.

## 0. Setting

Conventions are those of the companion package NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields (cited as [Cores]). We use its Theorem 2.1, the core criterion. That theorem rests on (★): ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).

Let F be a number field. A field L is **F-unirational** if F ⊆ L ⊆ F(z_1, …, z_n) for some n, with z_1, …, z_n algebraically independent over F. Examples are F(z), F(z_1, …, z_n), and every intermediate field between F and these. Fix an embedding F ⊆ ℂ, which gives F(z̄) ⊆ ℂ(z̄). Elements of L that are algebraic over F lie in F, since F is algebraically closed in F(z̄). We call them *constants*.

An **elliptic surface** π: X → P¹ over ℚ is a relatively minimal smooth projective surface with a section, whose generic fibre is an elliptic curve. Fix an affine Weierstrass model W: y² = x³ + A(t)x + B(t) with A, B ∈ ℚ[t], and let Δ(t) = 4A(t)³ + 27B(t)². For any field M ⊇ ℚ and f ∈ M with Δ(f) ≠ 0, write E_f for the elliptic curve y² = x³ + A(f)x + B(f) over M.

**Hypotheses** (Garcia-Fritz–Pasten, arXiv 2208.11616).
- **(H2)** = their Conjecture 1.4. There is an elliptic surface X over ℚ with a fibre of multiplicative reduction over a point of A¹(ℂ), such that X_ℂ contains only finitely many rational curves. By their Lemma 7.6 it follows from Ulmer's conjecture (their Conjecture 1.2) for a single base change y² = x(x+1)(x + f(t)^d) of the Legendre family with d ≥ 5.
- **(H1)** = their Conjecture 1.1, for the surface of (H2). The set {n ∈ ℕ : Δ(n) ≠ 0, rank E_n(ℚ) > 0} has positive lower density. By their Lemma 4.5 it follows from the parity implication "root number −1 ⇒ positive rank" together with Helfgott-type equidistribution of root numbers.

The parity implication is a consequence of BSD, which is not among the confirmed statements. In our convention (H1) and (H2) therefore stay hypotheses.

Fix X, A, B as in (H2) for the rest of the document.

## 1. Points over unirational fields

**Lemma 1.1 (non-constant parameters).** Let L be F-unirational and f ∈ L non-constant with Δ(f) ≠ 0. Then E_f(L) is finite.

*Proof.* E_f(L) ⊆ E_f(ℂ(z̄)). Let P = (u, v) be an affine point of E_f(ℂ(z̄)). The rational map s_P: A^n ⇢ W, w ↦ (f(w), u(w), v(w)), is defined on a dense open set. Let Z_P be the closure of its image in X, taken through the birational map W ⇢ X, which is an isomorphism over the open set U ⊆ A¹ of smooth fibres.

Since π ∘ s_P = f is non-constant, Z_P dominates P¹. So Z_P is irreducible of dimension 1 or 2. It is the image of a rational variety, hence unirational.
- If dim Z_P = 2, then X is unirational, hence rational (Castelnuovo, characteristic 0), and contains infinitely many rational curves. This contradicts (H2).
- So Z_P is a unirational curve, hence rational (Lüroth). It is not contained in a fibre, so it is one of the finitely many rational curves C_1, …, C_k of (H2) that dominate P¹. Let e_i be the degree of π restricted to C_i.

Suppose e_i + 1 distinct affine points P_0, …, P_{e_i} all have Z_{P_j} = C_i. Distinct rational maps disagree on a dense open set, so for generic w the points s_{P_j}(w) are pairwise distinct. They all lie in C_i ∩ π^{-1}(f(w)), which has at most e_i points. This is a contradiction. Hence #E_f(ℂ(z̄)) ≤ 1 + Σ_i e_i. ∎

**Lemma 1.2 (constant parameters).** Let L be F-unirational and c ∈ F with Δ(c) ≠ 0. Then E_c(L) = E_c(F).

*Proof.* Let P ∈ E_c(L) have a non-constant coordinate. Then P defines a non-constant rational map A^n ⇢ E_c over ℂ. Restrict it to a general line on which it is defined and non-constant: a non-constant map is non-constant on the line through two general points where its values differ. This gives a non-constant rational map P¹ ⇢ E_c, which extends to a morphism and contradicts genus 1. So the coordinates of P are constants of L, that is, elements of F. ∎

**Lemma 1.3 (bounded torsion).** There is B = B([F:ℚ]) such that, for every F-unirational L and every f ∈ L with Δ(f) ≠ 0, every torsion point of E_f(L) has order at most B.

*Proof.* Let B be Merel's bound for torsion of elliptic curves over number fields of degree [F:ℚ]. If f = c is constant, Lemma 1.2 gives E_c(L) = E_c(F), and Merel applies.

If f is non-constant, E_f(L) is a finite group T (Lemma 1.1). Its points are given by finitely many rational functions on A^n. Choose w ∈ F^n outside the proper Zariski-closed set where:
- one of these functions or f is undefined;
- Δ(f(w)) = 0;
- two distinct points of T agree;
- one of the finitely many addition formulas needed for T has a vanishing denominator.

F^n is Zariski dense, so such w exists. Evaluation at w is then an injective homomorphism T → E_{f(w)}(F). So #T ≤ B. ∎

## 2. A Diophantine set of constants

Let ψ_k ∈ ℤ[u, v, a, b] be the k-th division polynomial of y² = x³ + ax + b. For an affine point P = (u, v) and k ≥ 2, [k]P = O iff ψ_k(u, v, a, b) = 0 (with ψ_2 = 2v). Define the parameter-free Diophantine set

  R := {f ∈ L : Δ(f) ≠ 0 ∧ ∃u, v ∈ L (v² = u³ + A(f)u + B(f) ∧ ∏_{k=2}^{B} ψ_k(u, v, A(f), B(f)) ≠ 0)}.

**Proposition 2.1 (unconditional given (H2)).** For every F-unirational L,

  R = {c ∈ F : Δ(c) ≠ 0, rank E_c(F) > 0}.

In particular R ⊆ F, and R does not depend on L.

*Proof.* f ∈ R iff E_f(L) has an affine point that is not torsion of order ≤ B. By Lemma 1.3 this happens iff E_f(L) has a point of infinite order. For non-constant f this never happens (Lemma 1.1). For constant c, it happens iff rank E_c(F) > 0 (Lemma 1.2). ∎

This is Garcia-Fritz–Pasten's set (their Theorem 8.2), extended from ℚ(z) to every F-unirational field. Merel's bound replaces Mazur's, and the unirational argument of Lemma 1.1 replaces the one-variable base change of their Lemma 6.1.

## 3. The main theorem

**Theorem 3.1.** Assume (H1) and (H2). Let F be any number field (totally imaginary allowed) and L any F-unirational field, for example F(z_1, …, z_n). Then:
1. ℤ is Diophantine in L, by a parameter-free definition that is the same for all F-unirational L with the same F;
2. ℚ and F are Diophantine in L, parameter-free;
3. every listable subset of F^k is Diophantine in L.

*Proof.* By Proposition 2.1, R is a parameter-free Diophantine subset of L with R ⊆ F. For n ∈ ℕ with Δ(n) ≠ 0, rank E_n(F) ≥ rank E_n(ℚ). So R ∩ ℕ contains the set in (H1) and has positive lower density.

Theorem 2.1 of [Cores], in the direction 7 ⇒ 6 ⇒ 1, now gives a definition of ℤ. The steps are:
- T′ = R ∪ {0, 1};
- D = h-fold sums of T′, where h is the Schnirelmann order;
- D′ = D ∪ (−D);
- the sandwich lemma with F_F.

All of these are parameter-free, and none depends on L. This proves 1.

For 2, ℚ = {a/b : a, b ∈ ℤ, b ≠ 0}. For F, let θ be a primitive element of F with minimal polynomial μ ∈ ℤ[x]. Every root of μ in L is a constant, so it lies in F and generates F. Hence F = {Σ_i q_i t^i : μ(t) = 0, q_i ∈ ℚ} with i < [F:ℚ], which is parameter-free. Part 3 is [Cores] Corollary 2.2. ∎

**Remarks.**
1. Over ℚ(z) this is Garcia-Fritz–Pasten's Theorem 1.3. Their passage from ℚ to ℤ goes through Denef's formally-real argument. Here the passage from a dense set of constants to ℤ goes through (★), so the conclusion holds over every number field. No hypothesis over F is needed: (H1) over ℚ and (H2) over ℂ suffice for all F at once.
2. By [Cores] Corollary 3.2(c), the case F = ℚ is the hardest among the fields F(z): a parameter-free definition in F(z) descends to ℚ(z). Theorem 3.1 goes in the other direction. Under (H1) and (H2), one definition of ℤ works in every F(z_1, …, z_n) with the same F.
3. Function fields of curves of positive genus are not covered. Their points on E_f may come from maps of a positive-genus curve to X, and (H2) does not control these.

## 4. What survives without (H1)

**Corollary 4.1 (assuming (H2) only).** For every number field F the following are equivalent:
1. the integers n with rank E_n(F) > 0 contain, together with 0 and 1, an additive basis of ℕ of finite order;
2. one, equivalently every, F-unirational L has ℤ Diophantine by the definition of Theorem 3.1.

Moreover, if R_F ∩ ℕ has positive lower density, then ℤ is Diophantine in F(z_1, …, z_n) for all n. Here R_F is the set of positive-rank fibres over F, so this is a statement about ranks over F, not over ℚ.

*Proof.* Proposition 2.1 and the proof of Theorem 3.1. Since R ⊆ F, the set D built from R contains ℕ iff condition 1 holds. ∎

So the only arithmetic input still missing in our convention is a density statement for positive-rank fibres in one elliptic family. The geometric input (H2) is a finiteness statement for rational curves on one elliptic surface of Kodaira dimension 1.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2612.08971. N. Garcia-Fritz, H. Pasten, A Diophantine definition of the constants in ℚ(z), arXiv 2208.11616 (Conjectures 1.1, 1.2, 1.4; Lemmas 2.3, 4.5, 6.1, 7.6; Theorems 1.3, 8.2). D. Ulmer, Rational curves on elliptic surfaces, J. Algebraic Geom. 26 (2017). H. Helfgott, On the behaviour of root numbers in families of elliptic curves, arXiv math/0408141. L. Merel, Bornes pour la torsion des courbes elliptiques sur les corps de nombres, Invent. Math. 124 (1996). J. Denef, Trans. AMS 242 (1978). G. Castelnuovo (rationality of unirational surfaces); J. Lüroth. Companion package: NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields.
