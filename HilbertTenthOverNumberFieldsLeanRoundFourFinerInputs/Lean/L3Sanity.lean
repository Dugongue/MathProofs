import Mathproof.H10NumberFields.L3Section3

/-!
# L3: non-vacuity checks for the §3 interfaces

* `Prop313Holds` is not a tautology: the empty relation never satisfies it, and any relation
  satisfying it produces admissible parameters (so the Gap carries the content of Lemma 3.9).
* In a `Sec3Handoff`, the bound `T_two` applies to pairs with `δ ≠ 0` (it is not vacuous): `T_one`
  puts `([0]P₀, [N]P₀, b)` into `T_t`, with `δ = N ≠ 0`; and `Λ` is infinite.
-/

set_option autoImplicit false

namespace H10NumberFields

open NumberField

variable {K : Type} [Field K] [NumberField K]

theorem not_prop313Holds_false (H : Type) [Field H] [Algebra K H] (M : Marks K)
    (B : PoleBounds K M) (D : CurveData K) :
    ¬ Prop313Holds H M B D (fun _ _ _ => False) := by
  rintro ⟨_, _, _, hw⟩
  obtain ⟨s, N, _, hN⟩ := hw {0} (Finset.mem_singleton_self 0)
  exact hN 0 0 ⟨by simp [eisDelta, eisMul], by simp [eisDelta, eisMul]⟩ 0
    (Finset.mem_singleton_self 0)

theorem exists_admissible_of_prop313Holds (H : Type) [Field H] [Algebra K H] (M : Marks K)
    (B : PoleBounds K M) (D : CurveData K) (C : ℤ × ℤ → ℤ × ℤ → K → Prop)
    (hC : Prop313Holds H M B D C) : ∃ T, Admissible H M B T := by
  obtain ⟨_, hadm, _, hw⟩ := hC
  obtain ⟨s, N, _, hN⟩ := hw {0} (Finset.mem_singleton_self 0)
  exact ⟨s + 0, hadm 0 0 _ (hN 0 0 ⟨by simp [eisDelta, eisMul], by simp [eisDelta, eisMul]⟩ 0
    (Finset.mem_singleton_self 0))⟩

theorem eisDelta_zero_left (N : ℤ) : eisDelta 0 (N, 0) = (N, 0) := by
  simp [eisDelta, eisMul]

/-- `T_two` is not vacuous: every `b` occurs in `T_t` with a pair of non-zero `δ`. -/
theorem Sec3Handoff.exists_T_delta_ne_zero (S : Sec3Handoff K) (t : ℕ) (b : Fin t → K) :
    ∃ n₁ n₂, eisDelta n₁ n₂ ≠ 0 ∧ S.T t n₁ n₂ b := by
  obtain ⟨N, hN, hT⟩ := S.T_one t b
  refine ⟨0, ((N : ℤ), 0), ?_, hT _ _ ?_⟩
  · rw [eisDelta_zero_left]
    intro h
    have := congrArg Prod.fst h
    simp at this
    omega
  · rw [eisDelta_zero_left]
    exact ⟨dvd_refl _, dvd_zero _⟩

/-- `Λ` (in the point coding) is infinite. -/
theorem Sec3Handoff.codes_infinite (S : Sec3Handoff K) :
    Set.Infinite (Set.range S.toCurveData.ptCode) :=
  Set.infinite_range_of_injective S.toCurveData.ptCode_injective

end H10NumberFields
