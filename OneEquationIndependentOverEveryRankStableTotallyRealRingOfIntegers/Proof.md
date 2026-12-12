# One equation independent over every rank-stable totally real ring of integers: proofs

Status: written proof, not independently audited.

## 0. Setting

Fix an elliptic curve E/ℚ of positive rank. Let C_E be the class of totally real algebraic fields L (finite or infinite degree over ℚ) with E(L)/E(ℚ) torsion. ℚ ∈ C_E.

T ranges over consistent theories with c.e. axioms interpreting Robinson's Q. For a c.e. presented algebraic field L, Solv_L(P) is the Σ⁰₁ sentence "P has a zero in O_L^N" (read through the presentation).

**Inputs.**
- [MRS] Mazur–Rubin–Shlapentokh, arXiv 2208.09963, Remark 3.2(3) with Remark 3.6, extended to infinite L in DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet, Proposition 4.1. One system F_E(t, y_1, …, y_{m_E}) with integer coefficients satisfies, for every L ∈ C_E and t ∈ O_L: t ∈ ℤ ⟺ ∃y ∈ O_L^{m_E} F_E(t, y) = 0. For t ∈ ℤ the witnesses can be taken in ℤ.
- [SX] Z.-W. Sun and J. Xie, Hexagon 2612.00568, Theorem 1.1: for every r.e. A ⊆ ℕ there is Q_A ∈ ℤ[a, z_1, …, z_5], effectively, with a ∈ A ⟺ ∃z ∈ ℤ⁵ Q_A(a, z) = 0.

## 1. One reduction for the whole class

**Proposition 1.1.** For every r.e. A there is a computable map a ↦ H_a ∈ ℤ[u_1, …, u_{N_E}], N_E = 5(1 + m_E), such that for every L ∈ C_E simultaneously:

  a ∈ A ⟺ H_a has a zero in O_L ⟺ H_a has a zero in ℤ.

*Proof.* Unknowns z_1, …, z_5 and witnesses y^{(1)}, …, y^{(5)}. Put

  H_a = Q_A(a, z)² + Σ_k Σ_i F_{E,i}(z_k, y^{(k)})²,

summing over the equations F_{E,i} of the system. In a totally real field a sum of squares vanishes only if every term does. If a ∈ A, take z ∈ ℤ⁵ from [SX] and integer witnesses y^{(k)} (Remark 3.6), which gives a zero in ℤ ⊆ O_L. If H_a has a zero in O_L, then F_E forces z ∈ ℤ⁵ and Q_A(a, z) = 0, so a ∈ A. ∎

For fields, the corresponding uniform statement fails along every tower cofinal in a large field (UniformDiophantineIntegersAcrossNumberFields; Bhargava–Burungale, Remark 4.4). For rings of integers, rank stability of one curve gives uniformity across a class that contains infinitely many number fields of unbounded degree (cyclic stable extensions of every large prime degree, Mazur–Rubin) and 2^ℵ₀ infinite fields (the towers L_D of RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump).

## 2. Independence

**Theorem 2.1.** For every T there is P_T ∈ ℤ[u_1, …, u_{N_E}], computable from an index of T, such that:
(a) P_T has no zero in O_L for any L ∈ C_E;
(b) for every L ∈ C_E with a c.e. presentation, and every such presentation, T ⊬ ¬Solv_L(P_T);
(c) if T is Σ⁰₁-sound, then T ⊬ Solv_L(P_T) for every such L.

*Proof.* Let r(e) = H_e from Proposition 1.1 with A = K₀ = {e : e ∈ W_e}. Put

  B = {e : T proves ¬Solv_π(r(e)) for some c.e. presentation index π of an algebraic field}.

B is c.e. (search through proofs and indices). Let B = W_{e₀} and P_T = r(e₀).

Suppose e₀ ∈ B. Then e₀ ∈ K₀, so P_T has a zero in ℤ (Proposition 1.1). For every presentation index π of an algebraic field, ℤ is contained in the presented ring of integers, so Solv_π(P_T) is a true Σ⁰₁ sentence and T proves it. But e₀ ∈ B means T proves ¬Solv_π(P_T) for some π, so T is inconsistent. Contradiction.

So e₀ ∉ B, which is (b), and also e₀ ∉ K₀, so P_T has no zero in O_L for any L ∈ C_E, which is (a). For (c): T ⊢ Solv_L(P_T) and Σ⁰₁-soundness would give a zero, contradicting (a). ∎

T is not required to know anything about elliptic curves. Note that (b) quantifies over all presentations of all algebraic fields, not only those in C_E. Outside C_E the polynomial may have zeros, but T still cannot refute solvability anywhere.

**Theorem 2.2 (provable form).** Let T ⊇ ZFC. There is Q_T with

  T ⊢ ∀L ∈ C_E (Q_T has a zero in O_L ↔ ¬Con(T)).

*Proof.* Take E_T ∈ ℤ[z] whose integer solvability is EFA-provably equivalent to ¬Con(T), and force its unknowns into ℤ with F_E. ZFC proves [MRS] and Proposition 1.1, so the equivalence is provable in T. ∎

## 3. Where this sits

- Over each number field F separately, OneEquationIndependentOverEverySubringOfANumberField gives one P_T for all subrings of F. It notes that one equation for all number fields at once is blocked for fields. Here one equation serves the rings of integers of all of C_E, of unbounded and infinite degree.
- The count N_E = 5(1 + m_E) depends on the unknown count m_E of the Mazur–Rubin–Shlapentokh definition, which is not published. No explicit count is claimed.
- The class C_E depends on E. Taking a finite set of curves does not obviously help: the conjunction of their definitions would only be uniform over the intersection of the classes.

## References

B. Mazur, K. Rubin, A. Shlapentokh, arXiv 2208.09963. B. Mazur, K. Rubin, Diophantine stability (2018). Z.-W. Sun, J. Xie, On Hilbert's tenth problem with 4 or 5 unknowns (Hexagon 2612.00568). M. Davis, Hilbert's tenth problem is unsolvable (1973), diagonal argument. Companion packages: OneEquationIndependentOverEverySubringOfANumberField, DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet, RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump, UniformDiophantineIntegersAcrossNumberFields.
