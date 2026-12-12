import Mathproof.ManinScalarSlice

/-!
# Rank-one slices after an adjoint and rectangular matrix multiplication

The integral convolution criterion of ManinScalarSlice extends to slices
of a bilinear map after precomposition by the left half of an adjoint.
This permits the contraction over an inner matrix index to be split at
one intermediate coordinate.

This connects Manin systems to the multiplication tensors studied by
Alexeev, Forbes and Tsimerman and Pospelov. See the Open Math targets
alexeev-1102.0072-nonabelian-grouptensor and
pospelov-1003.4679-modular-group-algebra-rank at revision
313fcff443d5470f67193aefae7e4f8baecf1ca0 of kolinhuang0427/open-math-results.
-/

namespace ManinBilinear.CompressedSlice
open ScalarSlice

section Character

variable {U V W : Type*} [AddCommGroup U] [AddCommGroup V] [AddCommGroup W]


/-- Central adjoints act on a bilinear map compressed by any adjoint,
even if the compressing operator is not central or idempotent. -/
theorem compression_character (B : U →ₗ[ℤ] V →ₗ[ℤ] W)
    (a : Adjoint B) (ℓ : W →ₗ[ℤ] ℤ) (h : RankOne (B.comp (left a)) ℓ) :
    Nonempty (Center B →+* ℤ) := by
  let C := B.comp (left a)
  have lift (z : Center B) : IsAdjoint C z.val.val := by
    intro x y
    have hz : a * z.val = z.val * a := Subring.mem_center_iff.mp z.property a
    change B (left (a * z.val) x) y = B (left a x) (right z.val y)
    rw [hz, left_mul, Module.End.mul_apply, adjoint_spec z.val]
  let ι : Center B →+* Adjoint C := {
    toFun := fun z => ⟨z.val.val, lift z⟩
    map_zero' := rfl
    map_one' := rfl
    map_add' := fun _ _ => rfl
    map_mul' := fun _ _ => rfl }
  obtain ⟨φ⟩ := adjoint_character C ℓ h
  exact ⟨φ.comp ι⟩

end Character

section Reduction

variable {m n p : ℕ}
    (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))

/-- An adjoint preserves both radicals. Its induced maps form an adjoint
of the reduced pairing. -/
theorem descend (a : Adjoint B) :
    ∃ b : Adjoint (reduced B), ∀ x,
      left b (Submodule.Quotient.mk x) = Submodule.Quotient.mk (left a x) := by
  have hl : B.ker ≤ Submodule.comap (left a) B.ker := by
    intro x hx
    change left a x ∈ B.ker
    apply LinearMap.mem_ker.mpr
    apply LinearMap.ext
    intro y
    rw [adjoint_spec a]
    exact LinearMap.congr_fun (LinearMap.mem_ker.mp hx) (right a y)
  have hr : B.flip.ker ≤ Submodule.comap (right a) B.flip.ker := by
    intro y hy
    change right a y ∈ B.flip.ker
    apply LinearMap.mem_ker.mpr
    apply LinearMap.ext
    intro x
    change B x (right a y) = 0
    rw [← adjoint_spec a]
    exact LinearMap.congr_fun (LinearMap.mem_ker.mp hy) (left a x)
  let L := Submodule.mapQ B.ker B.ker (left a) hl
  let R := Submodule.mapQ B.flip.ker B.flip.ker (right a) hr
  have ha : IsAdjoint (reduced B) (L, MulOpposite.op R) := by
    intro u v
    obtain ⟨x,rfl⟩ := (Submodule.Quotient.mk_surjective B.ker) u
    obtain ⟨y,rfl⟩ := (Submodule.Quotient.mk_surjective B.flip.ker) v
    exact adjoint_spec a x y
  exact ⟨⟨(L,MulOpposite.op R),ha⟩,fun _ => rfl⟩

theorem center_after_compression (a : Adjoint B) (ℓ : (Fin p → ℤ) →ₗ[ℤ] ℤ)
    (h : RankOne (B.comp (left a)) ℓ) :
    Nonempty (Center (reduced B) →+* ℤ) := by
  obtain ⟨b,hb⟩ := descend B a
  apply compression_character (reduced B) b ℓ
  obtain ⟨⟨x,y,hxy⟩,hm⟩ := h
  constructor
  · refine ⟨Submodule.Quotient.mk x, Submodule.Quotient.mk y, ?_⟩
    simp only [LinearMap.comp_apply,hb,reduced_mk]
    exact hxy
  · intro u v s t
    obtain ⟨u,rfl⟩ := (Submodule.Quotient.mk_surjective B.ker) u
    obtain ⟨v,rfl⟩ := (Submodule.Quotient.mk_surjective B.flip.ker) v
    obtain ⟨s,rfl⟩ := (Submodule.Quotient.mk_surjective B.ker) s
    obtain ⟨t,rfl⟩ := (Submodule.Quotient.mk_surjective B.flip.ker) t
    simp only [LinearMap.comp_apply,hb,reduced_mk]
    exact hm u v s t

theorem undecidable_after_compression (a : Adjoint B) (ℓ : (Fin p → ℤ) →ₗ[ℤ] ℤ)
    (h : RankOne (B.comp (left a)) ℓ) : ¬ ComputablePred (rawSat B) :=
  manin_bilinear_of_center_integer_quotient B (center_after_compression B a ℓ h).some

end Reduction

section Matrix

variable {m n p : ℕ} {I J K : Type*} [Fintype J]
    (e : I × J ≃ Fin m) (f : J × K ≃ Fin n) (g : I × K ≃ Fin p)
    (w : I → J → K → ℤ)

/-- Coordinates of a weighted rectangular matrix contraction. -/
def entry (x : Fin m → ℤ) (y : Fin n → ℤ) (t : Fin p) : ℤ :=
  ∑ j, w (g.symm t).1 j (g.symm t).2 *
    x (e ((g.symm t).1,j)) * y (f (j,(g.symm t).2))

def contraction : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ) :=
  (AddMonoidHom.mk'
    (fun x => (AddMonoidHom.mk' (entry e f g w x) (by
      intro y z
      funext t
      simp only [entry, Pi.add_apply, mul_add, Finset.sum_add_distrib])).toIntLinearMap)
    (by
      intro x y
      apply LinearMap.ext
      intro z
      change entry e f g w (x+y) z = entry e f g w x z + entry e f g w y z
      funext t
      simp only [entry, Pi.add_apply, mul_add, add_mul, Finset.sum_add_distrib])).toIntLinearMap

private def mask [DecidableEq J] {r : ℕ} (v : Fin r → J) (j : J) : Module.End ℤ (Fin r → ℤ) :=
  (AddMonoidHom.mk' (fun (x : Fin r → ℤ) t => if v t = j then x t else 0) (by
    intro x y
    funext t
    by_cases ht : v t = j <;> simp [ht])).toIntLinearMap

theorem isolate (j : J) :
    ∃ a : Adjoint (contraction e f g w), ∀ x y i k,
      contraction e f g w (left a x) y (g (i,k)) =
        w i j k * x (e (i,j)) * y (f (j,k)) := by
  classical
  let L := mask (fun t => (e.symm t).2) j
  let R := mask (fun t => (f.symm t).1) j
  have le (x : Fin m → ℤ) (i : I) (l : J) :
      L x (e (i,l)) = if l = j then x (e (i,l)) else 0 := by
    change (if (e.symm (e (i,l))).2 = j then x (e (i,l)) else 0) = _
    rw [Equiv.symm_apply_apply]
  have re (y : Fin n → ℤ) (k : K) (l : J) :
      R y (f (l,k)) = if l = j then y (f (l,k)) else 0 := by
    change (if (f.symm (f (l,k))).1 = j then y (f (l,k)) else 0) = _
    rw [Equiv.symm_apply_apply]
  have ha : IsAdjoint (contraction e f g w) (L, MulOpposite.op R) := by
    intro x y
    funext t
    change entry e f g w (L x) y t = entry e f g w x (R y) t
    simp [entry, le, re, mul_ite, ite_mul]
  refine ⟨⟨(L,MulOpposite.op R),ha⟩, ?_⟩
  intro x y i k
  change entry e f g w (L x) y (g (i,k)) = _
  simp [entry, le, mul_ite, ite_mul]

/-- Arbitrary integral weights are allowed, even if no weight is a unit. -/
theorem weighted_undecidable (i : I) (j : J) (k : K) (h : w i j k ≠ 0) :
    ¬ ComputablePred (rawSat (contraction e f g w)) := by
  obtain ⟨a,ha⟩ := isolate e f g w j
  apply undecidable_after_compression _ a (LinearMap.proj (g (i,k)))
  constructor
  · refine ⟨fun _ => 1,fun _ => 1,?_⟩
    change contraction e f g w (left a (fun _ => 1)) (fun _ => 1) (g (i,k)) ≠ 0
    simpa only [ha, mul_one] using h
  · intro x y u v
    let z := fun x y => contraction e f g w (left a x) y (g (i,k))
    change z x y * z u v = z x v * z u y
    simp only [z,ha]
    ring

/-- The ordinary rectangular matrix multiplication tensor in any ordering
of the three coordinate sets has an undecidable Manin decision problem. -/
theorem matrix_undecidable [Nonempty I] [Nonempty J] [Nonempty K] :
    ¬ ComputablePred (rawSat (contraction e f g (fun _ _ _ => 1))) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨j⟩ := ‹Nonempty J›
  obtain ⟨k⟩ := ‹Nonempty K›
  exact weighted_undecidable e f g (fun _ _ _ => 1) i j k one_ne_zero

end Matrix
end ManinBilinear.CompressedSlice
