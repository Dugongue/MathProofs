import Mathproof.Manin72Full.Kai.MinorTypeICount

/-! # K3: `TypeICountUniform` (sup over convex sets inside) and `typeICount_of_uniform`

`TypeICountUniform` has the same range `U ≤ N^{2n/3}` as `TypeICount`, but it provides one bound `T 𝔡`
per ideal, valid for every convex `S`. This is the form F2's `typeII_ideal_sq_le_typeI` consumes.
`typeICount_of_uniform` is the implication. `TypeICountUniform` is a statement only, not proved
here. The proved version is `typeICountHalf` (range `N^{n/2}`) in `MinorTypeIMain`.
-/

namespace ManinKP.Kai

open ManinKP.PrimeAP3 NumberField Module Finset

open Classical in
/-- **Uniform Type I count, `N^{2n/3}` range** (statement). -/
def TypeICountUniform : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] {ι : Type} [Fintype ι] [DecidableEq ι]
    (CK : ℝ), 1 < CK → ∀ (a : Ideal (𝓞 K)), a ≠ ⊥ → ∀ (β : Basis ι ℤ a),
    NormLengthCompatible CK β → ∀ A : ℝ, 0 < A → ∃ B C N₀ : ℝ, 0 < B ∧ ∀ N : ℝ, N₀ ≤ N →
      ∀ U : ℝ, U ≤ N ^ (2 * (Fintype.card ι : ℝ) / 3) →
      ∀ θ : ι → ℝ, ¬ MajorArc (Real.log N ^ B) N θ →
      ∃ T : Ideal (𝓞 K) → ℝ,
        (∀ d ∈ idealsNormLe K U, ∀ S : Set (ι → ℝ), Convex ℝ S →
          ‖∑ v ∈ (boxPts N S 1 0).filter (fun v => pt β v ∈ d * a), eC (dot θ v)‖ ≤ T d) ∧
        ∑ d ∈ idealsNormLe K U, T d ≤ C * N ^ Fintype.card ι * Real.log N ^ (-A)

theorem typeICount_of_uniform (h : TypeICountUniform) : TypeICount := by
  intro K _ _ ι _ _ CK hCK a ha β hβ A hA
  obtain ⟨B, C, N₀, hB, hmain⟩ := h K CK hCK a ha β hβ A hA
  refine ⟨B, C, N₀, hB, fun N hN U hU S hS _ θ hθ => ?_⟩
  obtain ⟨T, hT, hsum⟩ := hmain N hN U hU θ hθ
  exact (sum_le_sum fun d hd => hT d hd S hS).trans hsum

end ManinKP.Kai
