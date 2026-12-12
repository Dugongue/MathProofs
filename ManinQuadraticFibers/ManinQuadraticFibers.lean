import Mathproof.ManinKPFinal
import Mathlib.Algebra.Group.Int.Units
import Mathlib.Tactic.Ring

/-!
# Integral inversion of symmetric quadratic maps

Bullo, Cortés, Lewis and Martínez (arXiv:math/0204068, question 2) ask about
inversion under a surjectivity promise. The real slack construction discussed
in kolinhuang0427/open-math-results, target bullo-math0204068-quadratic-surjectivity,
motivates a different integral problem. Here the promise is that every integral
target has a nonzero square multiple in the image. The input code is a Manin
raw system. No complexity or hardness statement over the reals is used.

At anchor 2 the factorization ta = 1 kills the slack (a - t)z over the integers.
Allowing a square dilation frees it again, even for that same anchor.
-/

namespace ManinBilinear.QuadraticFiber

abbrev Rows (S : RawSystem) (p : ℕ) := Fin S.length → Fin p → ℤ

abbrev Space (S : RawSystem) (m n p : ℕ) :=
  ℤ × ℤ × (Fin (variableBound S) → Fin m → ℤ) ×
    (Fin (variableBound S) → Fin n → ℤ) × Rows S p

variable {m n p : ℕ}
  (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
  (S : RawSystem)

private theorem extend_add {d k : ℕ} (x y : Fin k → Fin d → ℤ) (i : ℕ) :
    extendAssignment (x + y) i = extendAssignment x i + extendAssignment y i := by
  by_cases h : i < k <;> simp [extendAssignment, h]

def cross (x y : Space S m n p) : ℤ × Rows S p :=
  (x.1 * y.2.1, fun i =>
    evalTerms B (extendAssignment x.2.2.1) (extendAssignment y.2.2.2.1) (S.get i).1 +
      (x.2.1 - x.1) • y.2.2.2.2 i)

private theorem cross_left (x y z : Space S m n p) :
    cross B S (x + y) z = cross B S x z + cross B S y z := by
  apply Prod.ext
  · exact add_mul _ _ _
  · funext i
    simp only [cross, Prod.fst_add, Prod.snd_add, Pi.add_apply, evalTerms,
      extend_add, map_add, LinearMap.add_apply, smul_add, List.sum_map_add,
      add_sub_add_comm, add_smul]
    ac_rfl

private theorem cross_right (x y z : Space S m n p) :
    cross B S x (y + z) = cross B S x y + cross B S x z := by
  apply Prod.ext
  · exact mul_add _ _ _
  · funext i
    simp only [cross, Prod.fst_add, Prod.snd_add, Pi.add_apply, evalTerms,
      extend_add, map_add, smul_add, List.sum_map_add]
    ac_rfl

private def paired : Space S m n p →ₗ[ℤ] Space S m n p →ₗ[ℤ] (ℤ × Rows S p) :=
  (AddMonoidHom.mk'
    (fun x => (AddMonoidHom.mk' (cross B S x) (cross_right B S x)).toIntLinearMap)
    (fun x y => LinearMap.ext fun z => cross_left B S x y z)).toIntLinearMap

def form : Space S m n p →ₗ[ℤ] Space S m n p →ₗ[ℤ] (ℤ × Rows S p) :=
  paired B S + (paired B S).flip

theorem symmetric (x y : Space S m n p) : form B S x y = form B S y x := by
  change cross B S x y + cross B S y x = cross B S y x + cross B S x y
  exact add_comm _ _

theorem diagonal (x : Space S m n p) :
    form B S x x = cross B S x x + cross B S x x := rfl

def target (S : RawSystem) (p : ℕ) : ℤ × Rows S p :=
  (2, fun i => rhsVector (S.get i).2 + rhsVector (S.get i).2)

theorem fiber_iff :
    (∃ x, form B S x x = target S p) ↔ rawSat B S := by
  rw [rawSat_iff_finiteAssignment]
  constructor
  · rintro ⟨x, hx⟩
    rw [diagonal] at hx
    have ha : x.1 * x.2.1 + x.1 * x.2.1 = 2 := congrArg Prod.fst hx
    have he : x.2.1 = x.1 := (Int.eq_of_mul_eq_one
      (show x.1 * x.2.1 = 1 by omega)).symm
    refine ⟨x.2.2.1, x.2.2.2.1, ?_⟩
    intro e h
    obtain ⟨i, rfl⟩ := List.mem_iff_get.mp h
    funext j
    have hj := congrFun (congrFun (congrArg Prod.snd hx) i) j
    simp only [cross, target, Prod.snd_add, Pi.add_apply, he, sub_self,
      zero_smul, add_zero] at hj
    omega
  · rintro ⟨u, v, h⟩
    refine ⟨(1, 1, u, v, 0), ?_⟩
    rw [diagonal]
    apply Prod.ext
    · rfl
    · funext i
      simp [cross, target]
      exact congrArg (fun x => x + x) (h _ (List.get_mem S i))

private theorem slack (t a : ℤ) (z : Rows S p) :
    form B S (t, a, 0, 0, z) (t, a, 0, 0, z) =
      (t * a + t * a, fun i j => (a - t) * z i j + (a - t) * z i j) := by
  have hz (i : ℕ) :
      extendAssignment (0 : Fin (variableBound S) → Fin m → ℤ) i = 0 := by
    simp [extendAssignment]
  rw [diagonal]
  apply Prod.ext
  · rfl
  · funext i j
    simp [cross, evalTerms, hz]

/-- Every integral output is attained after a nonzero square dilation. The
dilation depends only on the first coordinate, independently of the system. -/
theorem square_cover (k : ℤ) (y : Rows S p) :
    ∃ d : ℤ, d ≠ 0 ∧ ∃ x, form B S x x = (d ^ 2) • (k, y) := by
  by_cases hk : k = 2
  · subst k
    refine ⟨6, by decide, (3, 12, 0, 0, fun i j => 2 * y i j), ?_⟩
    rw [slack]
    apply Prod.ext
    · change (3 : ℤ) * 12 + 3 * 12 = (6 : ℤ) ^ 2 • (2 : ℤ)
      rw [Int.zsmul_eq_mul]
      ring
    · funext i j
      simp only [Prod.smul_snd, Pi.smul_apply, Int.zsmul_eq_mul]
      ring
  · refine ⟨2 * (k - 2), by omega,
      (2 * (k - 2), k * (k - 2), 0, 0, fun i j => 2 * y i j), ?_⟩
    rw [slack]
    apply Prod.ext
    · simp only [Prod.smul_fst, Int.zsmul_eq_mul]
      ring
    · funext i j
      simp only [Prod.smul_snd, Pi.smul_apply, Int.zsmul_eq_mul]
      ring

/-- Undecidability on the raw-system presentation of this promised family. -/
theorem inversion_undecidable (φ : Center (reduced B) →+* ℤ) :
    ¬ ComputablePred (fun A : RawSystem => ∃ x, form B A x x = target A p) := by
  intro hd
  exact manin_bilinear_of_center_integer_quotient B φ
    (hd.of_eq fun A => fiber_iff B A)

end ManinBilinear.QuadraticFiber

namespace ManinBilinear.QuadraticFiber

/-- A nonzero cyclic left quotient gives an integer character by measuring
the action of each central adjoint on a generator. -/
theorem cyclic_character {m n p : ℕ}
    (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ)) (hB : B ≠ 0)
    (u : LeftReduced B) (gen : ∀ x : LeftReduced B, ∃ z : ℤ, x = z • u) :
    Nonempty (Center (reduced B) →+* ℤ) := by
  let : Nontrivial (LeftReduced B) := leftReduced_nontrivial B hB
  have hu : u ≠ 0 := by
    obtain ⟨x,hx⟩ := exists_ne (0 : LeftReduced B)
    obtain ⟨z,hz⟩ := gen x
    intro h
    exact hx (hz.trans (by rw [h, smul_zero]))
  have cancel : ∀ {x y : ℤ}, x • u = y • u → x = y :=
    fun {_ _} h => smul_left_injective ℤ hu h
  let f : Center (reduced B) → ℤ := fun a => (gen (left a.val u)).choose
  have act (a : Center (reduced B)) : f a • u = left a.val u :=
    (gen (left a.val u)).choose_spec.symm
  refine ⟨{ toFun := f, map_zero' := ?_, map_one' := ?_,
            map_add' := ?_, map_mul' := ?_ }⟩
  · apply cancel
    rw [act, one_smul]
    rfl
  · intro a b
    apply cancel
    rw [act, mul_comm (f a), mul_smul, act]
    change left a.val (left b.val u) = f b • left a.val u
    rw [← act b, map_smul]
  · apply cancel
    rw [act, zero_smul]
    rfl
  · intro a b
    apply cancel
    rw [act, add_smul, act, act]
    rfl

/-- Every nonzero pairing with a single left coordinate gives the promised
undecidable inversion problem, including ordinary integer multiplication. -/
theorem scalar_inversion_undecidable {n p : ℕ}
    (B : (Fin 1 → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ)) (hB : B ≠ 0) :
    ¬ ComputablePred (fun A : RawSystem => ∃ x, form B A x x = target A p) := by
  let e : Fin 1 → ℤ := fun _ => 1
  let u : LeftReduced B := Submodule.Quotient.mk e
  have gen (x : LeftReduced B) : ∃ z : ℤ, x = z • u := by
    obtain ⟨v,rfl⟩ := (Submodule.Quotient.mk_surjective B.ker) x
    refine ⟨v 0, ?_⟩
    have hv : v = v 0 • e := by
      funext i
      rw [Subsingleton.elim i (0 : Fin 1)]
      simp [e]
    exact congrArg (fun w => (Submodule.Quotient.mk w : LeftReduced B)) hv
  exact inversion_undecidable B (cyclic_character B hB u gen).some

end ManinBilinear.QuadraticFiber
