import Mathlib.GroupTheory.FiniteAbelian.Duality
import Mathlib.GroupTheory.Coset.Card
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Ring

/-!
# Exact size of a coset block in a group tensor decomposition

The nonnormal subgroup reduction for the Alexeev, Forbes and Tsimerman
question suggests asking for an exact optimum when channels are assigned
to pairs of cosets. See the Open Math repository kolinhuang0427/open-math-results
at 313fcff443d5470f67193aefae7e4f8baecf1ca0,
targets/alexeev-1102.0072-nonabelian-grouptensor.

For an abelian subgroup H and a splitting field, each block needs exactly
|H| channels. Each channel is a fixed product of two scalar functions.
The same channels express every output functional. We also construct the
global decomposition, with |G|² / |H| channels. The minimum below concerns
blocks evaluated separately. It leaves unrestricted tensor rank open.
-/

namespace CosetTensor

open scoped IsMulCommutative

variable {G : Type*} [Group G] (H : Subgroup G) (K : Type*) [Field K]

/-- One block takes its inputs from rH and the inverses of elements of sH. -/
def Covers (r s : G) (D : Type*) [Fintype D] : Prop :=
  ∃ A B : D → H → K, ∀ f : G → K, ∃ c : D → K, ∀ x y : H,
    f (r * (x : G) * (s * (y : G))⁻¹) = ∑ d, c d * (A d x * B d y)

/-- The equality test on a block has matrix rank |H| over any field. -/
theorem block_lower [Fintype H] {r s : G} {D : Type*} [Fintype D]
    (h : Covers H K r s D) : Fintype.card H ≤ Fintype.card D := by
  classical
  obtain ⟨A,B,h⟩ := h
  obtain ⟨c,hc⟩ := h (fun t => if t = r * s⁻¹ then 1 else 0)
  let U : Matrix H D K := Matrix.of fun x d => c d * A d x
  let V : Matrix D H K := Matrix.of fun d y => B d y
  have hid : U * V = 1 := by
    ext x y
    have e : r * (x : G) * (s * (y : G))⁻¹ = r * s⁻¹ ↔ x = y := by
      rw [mul_inv_rev, ← mul_assoc, mul_right_cancel_iff, mul_assoc,
        mul_eq_left, mul_inv_eq_one, Subtype.val_inj]
    simp only [Matrix.mul_apply, U, V, Matrix.of_apply, mul_assoc]
    rw [← hc x y, e, Matrix.one_apply]
    by_cases hh : x = y <;> simp [hh]
  have bound := (Matrix.rank_mul_le_left U V).trans U.rank_le_card_width
  rwa [hid, Matrix.rank_one] at bound

section Fourier

variable [Fintype H] [IsMulCommutative H] [HasEnoughRootsOfUnity K (Monoid.exponent H)]

private theorem characters :
    ∃ χ : H → H →* K, ∀ f : H → K, ∃ c : H → K, ∀ t,
      f t = ∑ i, c i * χ i t := by
  classical
  let e := (CommGroup.monoidHom_mulEquiv_of_hasEnoughRootsOfUnity H K).some.symm
  let χ : H → H →* K := fun i => (Units.coeHom K).comp (e i)
  have inj : Function.Injective χ := by
    intro i j h
    apply e.injective
    ext t
    exact DFunLike.congr_fun h t
  have lin : LinearIndependent K (fun i => (χ i : H → K)) :=
    (linearIndependent_monoidHom H K).comp χ inj
  let b := basisOfPiSpaceOfLinearIndependent lin
  refine ⟨χ, fun f => ⟨fun i => b.repr f i, fun t => ?_⟩⟩
  have hb : (⇑b) = (fun i => (χ i : H → K)) := coe_basisOfPiSpaceOfLinearIndependent lin
  simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, hb] using
    congrFun (b.sum_repr f).symm t

theorem exact_block (r s : G) : Covers H K r s H := by
  obtain ⟨χ,hχ⟩ := characters H K
  refine ⟨fun i x => χ i x, fun i y => χ i y⁻¹, ?_⟩
  intro f
  obtain ⟨c,hc⟩ := hχ (fun t => f (r * (t : G) * s⁻¹))
  refine ⟨c, fun x y => ?_⟩
  simpa only [map_mul, Subgroup.coe_mul, Subgroup.coe_inv, mul_inv_rev, mul_assoc] using
    hc (x * y⁻¹)

/-- Exact criterion including arbitrary channel budgets. -/
theorem block_iff (r s : G) (D : Type*) [Fintype D] :
    Covers H K r s D ↔ Fintype.card H ≤ Fintype.card D := by
  classical
  refine ⟨block_lower H K, fun h => ?_⟩
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le h
  let p : D → H := Function.invFun e
  have hp (i : H) : p (e i) = i := Function.leftInverse_invFun e.injective i
  obtain ⟨A,B,hab⟩ := exact_block H K r s
  refine ⟨fun d => A (p d), fun d => B (p d), ?_⟩
  intro f
  obtain ⟨c,hc⟩ := hab f
  refine ⟨fun d => if d ∈ Set.range e then c (p d) else 0, ?_⟩
  intro x y
  rw [hc]
  exact Fintype.sum_of_injective e e.injective _ _ (fun d hd => by simp [hd])
    (fun i => by simp [hp])

/-- The block bases combine without normality of H. -/
theorem global_plan [Fintype G] [Fintype (G ⧸ H)] :
    Fintype.card ((G ⧸ H) × (G ⧸ H) × H) * Fintype.card H = Fintype.card G ^ 2 ∧
    ∃ A B : ((G ⧸ H) × (G ⧸ H) × H) → G → K, ∀ f : G → K,
      ∃ c : ((G ⧸ H) × (G ⧸ H) × H) → K, ∀ x y : G,
        f (x * y) = ∑ d, c d * (A d x * B d y) := by
  classical
  constructor
  · have hc := H.card_eq_card_quotient_mul_card_subgroup
    simp only [Nat.card_eq_fintype_card] at hc
    simp only [Fintype.card_prod,hc]
    ring
  let q : G → G ⧸ H := QuotientGroup.mk
  let a : G → H := fun x => (QuotientGroup.mk_out_eq_mul H x).choose⁻¹
  have rep (x : G) : (q x).out * ↑(a x) = x := by
    have hh : (q x).out = x * ↑(QuotientGroup.mk_out_eq_mul H x).choose :=
      (QuotientGroup.mk_out_eq_mul H x).choose_spec
    rw [hh]
    unfold a
    rw [Subgroup.coe_inv, mul_inv_cancel_right]
  let h (i j : G ⧸ H) := exact_block H K i.out j.out
  let A (i j : G ⧸ H) := (h i j).choose
  let B (i j : G ⧸ H) := (h i j).choose_spec.choose
  refine ⟨fun d x => if d.1 = q x then A d.1 d.2.1 d.2.2 (a x) else 0,
    fun d y => if d.2.1 = q y⁻¹ then B d.1 d.2.1 d.2.2 (a y⁻¹) else 0, ?_⟩
  intro f
  let t (i j : G ⧸ H) := (h i j).choose_spec.choose_spec f
  refine ⟨fun d => (t d.1 d.2.1).choose d.2.2, fun x y => ?_⟩
  rw [Fintype.sum_prod_type, Finset.sum_eq_single (q x)]
  · rw [Fintype.sum_prod_type, Finset.sum_eq_single (q y⁻¹)]
    · simp only [if_true]
      simpa only [A, B, rep, inv_inv] using
        (t (q x) (q y⁻¹)).choose_spec (a x) (a y⁻¹)
    · intro j _ hj
      simp [hj]
    · simp
  · intro i _ hi
    simp [hi]
  · simp

end Fourier
end CosetTensor
