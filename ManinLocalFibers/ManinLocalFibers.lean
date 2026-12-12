import Mathlib.Data.Int.ModEq
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathproof.ManinKPFinal
import Mathlib.Algebra.Group.Int.Units
import Mathlib.Tactic.Ring

/-!
# Integral inversion with solutions at every modulus

The inversion question of Bullo, Cortés, Lewis and Martínez (math/0204068)
motivates this variant of the Manin quadratic construction. See the Open Math
target bullo-math0204068-quadratic-surjectivity at revision
313fcff443d5470f67193aefae7e4f8baecf1ca0 of kolinhuang0427/open-math-results.

Multiplying the equations by 24 leaves the integral test unchanged. It also
makes the slack equation soluble modulo every positive integer. The two
choices of first coordinate, 2 and 3, cover odd moduli and powers of 2.
Over the integers the anchor still forces the slack coefficient to vanish.
-/

namespace ManinBilinear.LocalFiber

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
    (24 : ℤ) • evalTerms B (extendAssignment x.2.2.1) (extendAssignment y.2.2.2.1) (S.get i).1 +
      (x.2.1 - x.1) • y.2.2.2.2 i)

private theorem cross_left (x y z : Space S m n p) :
    cross B S (x + y) z = cross B S x z + cross B S y z := by
  apply Prod.ext
  · exact add_mul _ _ _
  · funext i
    simp only [cross, Prod.fst_add, Prod.snd_add, Pi.add_apply, evalTerms,
      extend_add, map_add, LinearMap.add_apply, smul_add, List.sum_map_add,
      add_sub_add_comm, add_smul]
    exact add_add_add_comm _ _ _ _

private theorem cross_right (x y z : Space S m n p) :
    cross B S x (y + z) = cross B S x y + cross B S x z := by
  apply Prod.ext
  · exact mul_add _ _ _
  · funext i
    simp only [cross, Prod.fst_add, Prod.snd_add, Pi.add_apply, evalTerms,
      extend_add, map_add, smul_add, List.sum_map_add]
    exact add_add_add_comm _ _ _ _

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
  (2, fun i => (24 : ℤ) • rhsVector (S.get i).2 + (24 : ℤ) • rhsVector (S.get i).2)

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
      zero_smul, add_zero, Pi.smul_apply, Int.zsmul_eq_mul] at hj
    omega
  · rintro ⟨u, v, h⟩
    refine ⟨(1, 1, u, v, 0), ?_⟩
    rw [diagonal]
    apply Prod.ext
    · rfl
    · funext i
      simp [cross, target]
      exact congrArg (fun x : Fin p → ℤ => (24 : ℤ) • x + (24 : ℤ) • x) (h _ (List.get_mem S i))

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

private theorem combine_parameters {r s : ℤ} (h : IsCoprime r s) (u v : ℤ) :
    ∃ x : ℤ, u ≡ x [ZMOD r] ∧ v ≡ x [ZMOD s] := by
  obtain ⟨a,b,hab⟩ := h
  refine ⟨u + r * (a * (v - u)), Int.modEq_iff_add_fac.mpr ⟨a * (v - u), rfl⟩,
    Int.modEq_iff_add_fac.mpr ⟨b * (u - v), ?_⟩⟩
  linear_combination (v - u) * hab

/-- On the power of two use the inverse of three. On the odd part use
the inverse of two. Both lead to the same slack coefficient 24. -/
theorem local_parameters (m : ℤ) (hm : 0 < m) :
    ∃ t a z : ℤ, m ∣ t * a - 1 ∧ m ∣ (a - t) * z - 24 := by
  obtain ⟨k,d,⟨j,hj⟩,he⟩ := Nat.exists_eq_two_pow_mul_odd
    (show m.toNat ≠ 0 by omega)
  have hm' : m = (2 : ℤ)^k * (d : ℤ) := by
    calc
      m = (m.toNat : ℤ) := by omega
      _ = _ := by rw [he]; simp
  have hd : IsCoprime (2 : ℤ) (d : ℤ) := ⟨-(j : ℤ), 1, by omega⟩
  have hc : IsCoprime ((2 : ℤ)^k) (d : ℤ) := hd.pow_left
  have h₃ : IsCoprime (3 : ℤ) ((2 : ℤ)^k) :=
    (show IsCoprime (3 : ℤ) 2 from ⟨1, -1, by decide⟩).pow_right
  obtain ⟨u,v,hu⟩ := h₃
  obtain ⟨w,b,hw⟩ := hd
  obtain ⟨t,ht₃,ht₂⟩ := combine_parameters hc 3 2
  obtain ⟨a,ha₃,ha₂⟩ := combine_parameters hc u w
  obtain ⟨z,hz₃,hz₂⟩ := combine_parameters hc (-9) (-16)
  refine ⟨t,a,z,?_ ,?_⟩ <;> rw [hm'] <;> apply hc.mul_dvd
  · apply Int.modEq_iff_dvd.mp
    refine Int.ModEq.trans ?_ (ht₃.mul ha₃)
    exact Int.modEq_iff_dvd.mpr ⟨-v, by linear_combination hu⟩
  · apply Int.modEq_iff_dvd.mp
    refine Int.ModEq.trans ?_ (ht₂.mul ha₂)
    exact Int.modEq_iff_dvd.mpr ⟨-b, by linear_combination hw⟩
  · apply Int.modEq_iff_dvd.mp
    refine Int.ModEq.trans ?_ ((ha₃.sub ht₃).mul hz₃)
    exact Int.modEq_iff_dvd.mpr ⟨3 * v, by linear_combination -3 * hu⟩
  · apply Int.modEq_iff_dvd.mp
    refine Int.ModEq.trans ?_ ((ha₂.sub ht₂).mul hz₂)
    exact Int.modEq_iff_dvd.mpr ⟨8 * b, by linear_combination -8 * hw⟩

def locallySoluble (S : RawSystem) : Prop :=
  ∀ q : ℤ, 0 < q → ∃ x : Space S m n p,
    q ∣ (form B S x x).1 - (target S p).1 ∧
    ∀ i j, q ∣ (form B S x x).2 i j - (target S p).2 i j

theorem every_modulus : locallySoluble B S := by
  intro q hq
  obtain ⟨t, a, z, ⟨u, hu⟩, ⟨v, hv⟩⟩ := local_parameters q hq
  let y : Rows S p := fun i => rhsVector (S.get i).2
  refine ⟨(t, a, 0, 0, fun i j => z * y i j), ?_, ?_⟩
  · rw [slack]
    refine ⟨2 * u, ?_⟩
    change t * a + t * a - 2 = _
    linear_combination 2 * hu
  · intro i j
    rw [slack]
    refine ⟨2 * v * y i j, ?_⟩
    change (a - t) * (z * y i j) + (a - t) * (z * y i j) -
      ((24 : ℤ) • y i j + (24 : ℤ) • y i j) = _
    simp only [Int.zsmul_eq_mul]
    linear_combination 2 * y i j * hv

theorem local_global {m n p : ℕ}
    (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
    (φ : Center (reduced B) →+* ℤ) :
    (∀ S : RawSystem, locallySoluble B S) ∧
    (∀ (S : RawSystem) (x y : Space S m n p), form B S x y = form B S y x) ∧
    (∀ S : RawSystem, (∃ x, form B S x x = target S p) ↔ rawSat B S) ∧
    ¬ ComputablePred (fun S : RawSystem => ∃ x, form B S x x = target S p) := by
  refine ⟨every_modulus B, symmetric B, fiber_iff B, ?_⟩
  intro hd
  exact manin_bilinear_of_center_integer_quotient B φ
    (hd.of_eq fun A => fiber_iff B A)

/-- The very same target is reached after either of two coprime square
dilations, with witnesses supported entirely on the slack coordinates. -/
theorem coprime_dilations :
    (∃ x, form B S x x = (4 : ℤ) • target S p) ∧
    (∃ x, form B S x x = (9 : ℤ) • target S p) := by
  let y : Rows S p := fun i => rhsVector (S.get i).2
  constructor
  · refine ⟨(4, 1, 0, 0, fun i j => -32 * y i j), ?_⟩
    rw [slack]
    apply Prod.ext
    · rfl
    · funext i j
      simp only [target, Prod.smul_snd, Pi.smul_apply, Pi.add_apply, Int.zsmul_eq_mul, y]
      ring
  · refine ⟨(9, 1, 0, 0, fun i j => -27 * y i j), ?_⟩
    rw [slack]
    apply Prod.ext
    · rfl
    · funext i j
      simp only [target, Prod.smul_snd, Pi.smul_apply, Pi.add_apply, Int.zsmul_eq_mul, y]
      ring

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
  exact (local_global B (cyclic_character B hB u gen).some).2.2.2

end ManinBilinear.LocalFiber
