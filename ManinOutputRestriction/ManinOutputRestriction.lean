import Mathproof.ManinScalarSlice

/-!
# Restriction by an output subgroup in Manin's problem

Restrict the left argument to those inputs whose entire image lies in a
fixed additive subgroup of outputs. All adjoints preserve that restriction.
A scalar projection need have rank one only on the restriction.

Rectangular Kronecker pencils give examples in every positive width. This
tests the ranks of parts of a tensor in the spirit of the group tensor
target alexeev-1102.0072-nonabelian-grouptensor in
kolinhuang0427/open-math-results at 313fcff443d5470f67193aefae7e4f8baecf1ca0.
-/

namespace ManinBilinear.OutputRestriction

section General

variable {U V W : Type*} [AddCommGroup U] [AddCommGroup V] [AddCommGroup W]
    (B : U →ₗ[ℤ] V →ₗ[ℤ] W) (S : AddSubgroup W) (ℓ : W →ₗ[ℤ] ℤ)

def allowed : AddSubgroup U where
  carrier := {x | ∀ y, B x y ∈ S}
  zero_mem' := by intro y; simp
  add_mem' := by
    intro x x' hx hx' y
    rw [map_add, LinearMap.add_apply]
    exact S.add_mem (hx y) (hx' y)
  neg_mem' := by
    intro x hx y
    rw [map_neg, LinearMap.neg_apply]
    exact S.neg_mem (hx y)

def HasSlice : Prop :=
  (∃ x ∈ allowed B S, ∃ y, ℓ (B x y) ≠ 0) ∧
    ∀ x ∈ allowed B S, ∀ u ∈ allowed B S, ∀ y v,
      ℓ (B x y) * ℓ (B u v) = ℓ (B x v) * ℓ (B u y)

theorem stable (a : Adjoint B) (x : U) (hx : x ∈ allowed B S) :
    left a x ∈ allowed B S := by
  intro y
  rw [adjoint_spec a]
  exact hx (right a y)

theorem character (h : HasSlice B S ℓ) : Nonempty (Adjoint B →+* ℤ) := by
  let A := allowed B S
  let C : A →ₗ[ℤ] V →ₗ[ℤ] W :=
    (AddMonoidHom.mk' (fun x : A => B x.val) (by
      intro x y
      exact map_add B x.val y.val)).toIntLinearMap
  let L (a : Adjoint B) : Module.End ℤ A :=
    (AddMonoidHom.mk' (fun x : A => (⟨left a x.val,stable B S a x.val x.property⟩ : A))
      (by
        intro x y
        exact Subtype.ext (map_add (left a) x.val y.val))).toIntLinearMap
  have lift (a : Adjoint B) : IsAdjoint C (L a, MulOpposite.op (right a)) :=
    fun x y => adjoint_spec a x.val y
  let ι : Adjoint B →+* Adjoint C := {
    toFun := fun a => ⟨(L a, MulOpposite.op (right a)), lift a⟩
    map_zero' := rfl
    map_one' := rfl
    map_add' := fun _ _ => rfl
    map_mul' := fun _ _ => rfl }
  have hs : ScalarSlice.RankOne C ℓ := by
    obtain ⟨⟨x,hx,y,he⟩,hm⟩ := h
    exact ⟨⟨⟨x,hx⟩,y,he⟩,fun x y u v => hm x.val x.property u.val u.property y v⟩
  obtain ⟨φ⟩ := ScalarSlice.adjoint_character C ℓ hs
  exact ⟨φ.comp ι⟩

end General

section Manin

variable {m n p : ℕ}
    (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
    (S : AddSubgroup (Fin p → ℤ)) (ℓ : (Fin p → ℤ) →ₗ[ℤ] ℤ)

theorem allowed_mk_iff (x : Fin m → ℤ) :
    Submodule.Quotient.mk x ∈ allowed (reduced B) S ↔ x ∈ allowed B S := by
  constructor
  · exact fun h y => h (Submodule.Quotient.mk y)
  · intro h y
    obtain ⟨y,rfl⟩ := (Submodule.Quotient.mk_surjective B.flip.ker) y
    exact h y

theorem reduced_slice (h : HasSlice B S ℓ) : HasSlice (reduced B) S ℓ := by
  obtain ⟨⟨x,hx,y,he⟩,hm⟩ := h
  refine ⟨⟨Submodule.Quotient.mk x,(allowed_mk_iff B S x).mpr hx,
    Submodule.Quotient.mk y,he⟩, ?_⟩
  intro a ha b hb c d
  obtain ⟨a,rfl⟩ := (Submodule.Quotient.mk_surjective B.ker) a
  obtain ⟨b,rfl⟩ := (Submodule.Quotient.mk_surjective B.ker) b
  obtain ⟨c,rfl⟩ := (Submodule.Quotient.mk_surjective B.flip.ker) c
  obtain ⟨d,rfl⟩ := (Submodule.Quotient.mk_surjective B.flip.ker) d
  exact hm a ((allowed_mk_iff B S a).mp ha) b ((allowed_mk_iff B S b).mp hb) c d

theorem undecidable (h : HasSlice B S ℓ) : ¬ ComputablePred (rawSat B) := by
  obtain ⟨φ⟩ := character (reduced B) S ℓ (reduced_slice B S ℓ h)
  exact manin_bilinear_of_center_integer_quotient B (φ.comp (centerRing (reduced B)).subtype)

end Manin

section Pencils

variable {n p : ℕ}

/-- A partial weighted dot product as one output suffices. The remaining
components are arbitrary provided they detect the final coordinate. -/
theorem weighted_border
    (B : (Fin (n+1) → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
    (α β : (Fin p → ℤ) →ₗ[ℤ] ℤ) (w : Fin n → ℤ) (hw : ∀ i, w i ≠ 0)
    (hα : ∀ x y, α (B x y) = ∑ i, w i * x i.castSucc * y i)
    (v : Fin n → ℤ) (hv : β (B (Pi.single (Fin.last n) 1) v) ≠ 0) :
    ¬ ComputablePred (rawSat B) := by
  let S := α.toAddMonoidHom.ker
  let e : Fin (n+1) → ℤ := Pi.single (Fin.last n) 1
  have he : e ∈ allowed B S := by
    intro y
    change α (B e y) = 0
    rw [hα]
    simp [e]
  have first (x : Fin (n+1) → ℤ) (hx : x ∈ allowed B S) (i : Fin n) :
      x i.castSucc = 0 := by
    have h : α (B x (Pi.single i 1)) = 0 := hx (Pi.single i 1)
    rw [hα] at h
    have h' : w i * x i.castSucc = 0 := by
      simpa [Pi.single_apply, mul_ite] using h
    exact (mul_eq_zero.mp h').resolve_left (hw i)
  have last (x : Fin (n+1) → ℤ) (hx : x ∈ allowed B S) :
      x = x (Fin.last n) • e := by
    funext i
    induction i using Fin.lastCases with
    | last => simp [e]
    | cast j => simp [first x hx, e]
  apply undecidable B S β
  refine ⟨⟨e,he,v,hv⟩, ?_⟩
  intro x hx u hu y z
  rw [last x hx, last u hu]
  simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
  ring

/-- Consecutive windows of the left input paired with the same right input. -/
def windows (x : Fin (n+1) → ℤ) (y : Fin n → ℤ) (t : Fin 2) : ℤ :=
  ∑ i : Fin n, x (if t = 0 then i.castSucc else i.succ) * y i

def pencil (n : ℕ) : (Fin (n+1) → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin 2 → ℤ) :=
  (AddMonoidHom.mk'
    (fun x => (AddMonoidHom.mk' (windows x) (by
      intro y z
      funext t
      simp only [windows, Pi.add_apply, mul_add, Finset.sum_add_distrib])).toIntLinearMap)
    (by
      intro x y
      apply LinearMap.ext
      intro z
      change windows (x+y) z = windows x z + windows y z
      funext t
      simp only [windows, Pi.add_apply, add_mul, Finset.sum_add_distrib])).toIntLinearMap

theorem pencil_undecidable (n : ℕ) :
    ¬ ComputablePred (rawSat (pencil (n+1))) := by
  refine weighted_border (pencil (n+1)) (LinearMap.proj 0) (LinearMap.proj 1)
    (fun _ => 1) (fun _ => one_ne_zero) ?_ (Pi.single (Fin.last n) 1) ?_
  · intro x y
    change windows x y 0 = _
    simp [windows]
  · change windows (Pi.single (Fin.last (n+1)) 1) (Pi.single (Fin.last n) 1) 1 ≠ 0
    simp [windows, Pi.single_apply, mul_ite]

end Pencils
end ManinBilinear.OutputRestriction
