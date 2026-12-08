# Exponential isomorphisms of class-2 nilpotent groups: proofs

Written proof, not independently audited.

## 0. Groups from alternating maps

Let φ : Z^n × Z^n → Z^r be Z-bilinear and alternating. Choose any bilinear β with β(x, y) − β(y, x) = φ(x, y), for instance the strictly upper-triangular part of φ in the standard basis. Put

  G_φ = Z^n × Z^r,  (x, z)(x', z') = (x + x', z + z' + β(x, x')).

Then G_φ is torsion-free nilpotent of class ≤ 2 and Hirsch length n + r, with commutator [(x,0), (y,0)] = (0, φ(x, y)) up to a fixed sign convention. It is given by a consistent nilpotent (Mal'cev) presentation whose structure constants are the entries of φ.

**Lemma 0.1.** Suppose φ is nondegenerate (φ(x, ·) = 0 only for x = 0).

1. Z(G_φ) = 0 × Z^r and G_φ/Z(G_φ) ≅ Z^n.
2. Every isomorphism Θ : G_φ → G_ψ (with ψ also nondegenerate) induces A ∈ GL_n(Z) on the quotients and C ∈ GL_r(Z) on the centres, with ψ(Ax, Ay) = C φ(x, y).
3. Conversely, every such pair (A, C) is induced by an isomorphism (x, z) ↦ (Ax, Cz + q(x)) for a suitable integer-valued q.

*Proof.* (1) (x, z) is central iff φ(x, ·) = 0. (2) The centre is characteristic, and commutators are computed on the quotient. (3) δ(x, x') := Cβ_φ(x, x') − β_ψ(Ax, Ax') is bilinear and symmetric, because the alternating parts agree. Put q(x) = Σ_i δ_{ii} x_i(x_i − 1)/2 + Σ_{i<j} δ_{ij} x_i x_j. This is integer-valued with q(x + x') − q(x) − q(x') = δ(x, x'), which is exactly the cocycle condition. ∎

(3) is the standard fact that central extensions of Z^n by Z^r are classified by their commutator form.

## 1. Heisenberg groups over lattices in a quadratic field

Keep the notation of the companion package (ExponentialWitnessesForIntegralTensorIsomorphism):
- K = Q(√2), ε = 1 + √2;
- p ≡ ±3 (mod 8);
- O = Z[p√2], with O^× = ±ε^{kZ};
- m = ⌊k/2⌋.

For lattices M_1, M_2 ⊂ K, let L = M_1 ⊕ M_2 ⊂ K², and let V = M_1M_2 be the Z-span of all products. Define

  φ_L : L × L → V,  ((x, y), (x', y')) ↦ xy' − x'y,

the K-determinant restricted to L. It is Z-bilinear and alternating. Its values span V (take y = 0, x' = 0). It is nondegenerate: if (x, y) pairs to zero with everything, test against (x', 0) to get y = 0, and against (0, y') to get x = 0.

Fix bases and write φ_L as an alternating map Z^4 × Z^4 → Z^2.

- **G_1:** M_1 = M_2 = O, V = O, with bases (1, p√2). G_1 is the unitriangular group UT_3(O) of 3 × 3 upper unitriangular matrices over O, a group of Hirsch length 6. Its structure constants are ≤ 2p² in absolute value.
- **G_2:** M_1 = ε^mO, M_2 = O, V = ε^mO, with the small basis (f_1, f_2) of ε^mO from the companion's Lemma 1.2 used for M_1 and for V. Its structure constants are ≤ 6p² in absolute value (same estimate as there).

**Lemma 1.1.** G_1 ≅ G_2.

*Proof.* A = (x, y) ↦ (ε^m x, y) maps L_1 = O ⊕ O onto L_2 = ε^mO ⊕ O, and φ_{L_2}(A·, A·) = ε^m φ_{L_1}. So (A, C) with C = multiplication by ε^m : O → ε^mO satisfies Lemma 0.1(3). ∎

## 2. The Pfaffian pencil

For a Z-linear functional ℓ on V, the form ℓ ∘ φ_L is an integral alternating form on L ≅ Z^4. Its Pfaffian P_L(ℓ) is a binary quadratic form in ℓ.

Every functional is ℓ_μ(z) = Tr_{K/Q}(μz) for a unique μ in the trace dual V^∨. Let D_μ(x, y) = (μx, y), a Q-linear map of K² with determinant N(μ). Then

  ℓ_μ ∘ φ_L = (ℓ_1 ∘ φ) ∘ (D_μ × D_μ)

(computed in a fixed Q-basis of K² ⊇ L). Hence P_L(ℓ_μ) = N(μ)·c_L, where c_L ≠ 0 is the Pfaffian of ℓ_1 ∘ φ in the chosen basis of L.

If (A, C) is a pseudo-isometry as in Lemma 0.1(2), then ℓ ∘ C ∘ φ_1 = ℓ ∘ φ_2 ∘ (A × A). Taking Pfaffians, P_1(ℓ ∘ C) = det(A)·P_2(ℓ) = ±P_2(ℓ).

## 3. Theorem 2

**Theorem 2.** For the groups G_1 = UT_3(Z[p√2]) and G_2 of §1 (Hirsch length 6, class 2, structure constants ≤ 6p²), every isomorphism G_1 → G_2 restricts on the centres to a map C : O → ε^mO of the form C = λ'·φ, with φ ∈ {id, σ} and λ' = ±ε^j, |j| ≥ m. In the Mal'cev bases, C has an entry ≥ (ε^m − 1)/(4p).

So for infinitely many p, every isomorphism sends some central generator to an element whose Mal'cev coordinates exceed exp(c(p/log p)^{1/2}). The presentation size is O(log p).

*Proof.*

1. **Pfaffians force a similitude.** Let Θ be an isomorphism with induced (A, C). By §2, the Z-isomorphism Ψ : V_2^∨ → V_1^∨ dual to C (defined by ℓ_μ ∘ C = ℓ_{Ψμ}) satisfies c_1 N(Ψμ) = ±c_2 N(μ). Extended Q-linearly, Ψ is a similitude of the norm form of K.
2. **Similitudes of the norm form.** They are x ↦ λx and x ↦ λσ(x). Indeed, Ψ' := Ψ(1)^{−1}Ψ fixes 1 and is an isometry of N. So it preserves the orthogonal complement Q√2 of 1, and N(t√2) = N(√2) forces t = ±1, so Ψ' ∈ {id, σ}.
3. **C is a similitude too.** From Tr(μ C(v)) = Tr(Ψ(μ) v) for all μ, v:
   - if Ψ = λ·, then C(v) = λv;
   - if Ψ = λσ, then Tr(λσ(μ)v) = Tr(μ σ(λ)σ(v)), so C(v) = σ(λ)σ(v).

   In both cases C = λ'φ with λ' ∈ K^×, φ ∈ {id, σ}.
4. **λ' is in a unit coset.** C maps V_1 = O onto V_2 = ε^mO, and φ(O) = O, so λ'O = ε^mO and λ' = ±ε^j with j ∈ m + kZ. As in the companion's Theorem 1, |j| ≥ m.
5. **Size.** C(1) = λ' = a + b√2 with |a| ≥ (ε^m − 1)/2. Its coordinates in the basis (f_1, f_2) of V_2, whose (1, √2)-coordinates are ≤ p, satisfy |v_1| + |v_2| ≥ |a|/p.

The asymptotic form follows from the companion's Lemma 1.3. ∎

## 4. Remarks

- **Known context.** Grunewald, Segal and Sterling classify the torsion-free class-2 groups with centre and derived group of Hirsch length 2 and Hirsch length 6 by λ-equivalence of binary quadratic forms. The Pfaffian argument above is the elementary piece of that correspondence we need. Through it, Theorem 2 is the group-side form of the Pell phenomenon (compare Dietmann's lower bound for binary forms).
- **Z versus Q.** Over Q the groups become isomorphic as rational Mal'cev completions via C = multiplication by 1 on K, of height ≤ p. The Mal'cev completions G_i ⊗ Q are isomorphic with polynomial-height data. Only the integral isomorphism is exponentially large.
- **What is not shown.**
  - An upper bound on the least isomorphism for these groups, and for torsion-free class-2 groups in general beyond computability. Isomorphism of f.g. nilpotent groups is decidable (Grunewald–Segal), so a computable bound exists.
  - Whether isomorphism of such groups given by Mal'cev presentations is in NP.
