import OddCompleteSeries

/-!
# Exterior principal avoidance for a series class

Every outside vertex of a series class has a full-rank exterior principal
minor avoiding that vertex, provided no original vertex is a coloop.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

omit [DecidableEq n] in
private theorem exists_killed_of_nonproportional {V : Type*} [AddCommGroup V] [Module F V]
    (f g : V →ₗ[F] F) (hf : f ≠ 0) (hg : g ≠ 0)
    (h : ¬∃ c : F, c ≠ 0 ∧ g = c • f) :
    ∃ v : V, f v = 0 ∧ g v ≠ 0 := by
  classical
  obtain ⟨u,hu⟩ : ∃ u, f u ≠ 0 := by
    by_contra! hh
    exact hf (LinearMap.ext hh)
  by_contra! hzero
  let c := g u / f u
  have he : g = c • f := by
    ext v
    have hh := hzero (v - (f v / f u) • u) (by
      rw [map_sub,map_smul,smul_eq_mul,div_mul_cancel₀ _ hu,sub_self])
    rw [map_sub,map_smul,smul_eq_mul,sub_eq_zero] at hh
    change g v = (g u / f u) * f v
    rw [hh]
    ring
  exact h ⟨c,fun hz => hg (by rw [he,hz,zero_smul]),he⟩

/-- A nonzero coordinate on the right kernel admits a full-rank principal
minor omitting that coordinate for a skew matrix. -/
theorem exists_avoiding_principal_of_kernelCoordinate_ne_zero
    (A : Matrix n n F) (hs : ∀ i j, A i j = -A j i)
    (y : n) (hy : kernelCoordinate A y ≠ 0) :
    ∃ s : Finset n, y ∉ s ∧ s.card = A.rank ∧ (principal A s).det ≠ 0 := by
  classical
  let P := ({y} : Finset n)ᶜ
  have hnr := mt (kernelCoordinate_eq_zero_iff_column_deletion_rank_lt A y).mpr hy
  let B := A.submatrix id (Subtype.val : ↥P → n)
  let e₀ : {i // i ∉ ({y} : Finset n)} ≃ ↥P :=
    Equiv.subtypeEquivRight (fun _ => Finset.mem_compl.symm)
  have hEq : (A.submatrix id (Subtype.val : {i // i ∉ ({y} : Finset n)} → n)).rank =
      B.rank := Matrix.rank_submatrix B (Equiv.refl n) e₀
  have hB : B.rank = A.rank := le_antisymm (Matrix.rank_submatrix_le A id Subtype.val)
    (hEq ▸ (not_lt.mp hnr))
  have hC : (principal A P).rank = A.rank :=
    (principal_rank_eq_full_iff_column_rank_eq_full A hs P).mpr hB
  obtain ⟨s,_,hr,hd⟩ := exists_full_rank_principal_superset (principal A P)
    (fun i j => hs i.val j.val) ∅ (by rw [Matrix.det_isEmpty]; exact one_ne_zero)
  let f : ↥P ↪ n := ⟨Subtype.val,Subtype.val_injective⟩
  let t := s.map f
  have hy' : y ∉ t := by
    intro hmem
    obtain ⟨v,_,hv⟩ := Finset.mem_map.mp hmem
    have hm : v.val ∉ ({y} : Finset n) := Finset.mem_compl.mp v.property
    exact hm (Finset.mem_singleton.mpr hv)
  let e : ↥s ≃ ↥t := Finset.equivMap f s
  have he : (principal A t).submatrix e e = principal (principal A P) s := by
    apply Matrix.ext
    intro i j
    rfl
  rw [← he, Matrix.det_submatrix_equiv_self] at hd
  exact ⟨t,hy',by rw [Finset.card_map,hr,hC],hd⟩

/-- A vertex outside a full proportionality class can be omitted in some
full-rank principal minor of the exterior block. -/
theorem exists_exterior_avoiding_principal_of_series_class
    (A : Matrix n n F) (hs : ∀ i j, A i j = -A j i)
    (x y : n) (hx : kernelCoordinate A x ≠ 0) (hy : kernelCoordinate A y ≠ 0)
    (X : Finset n)
    (hX : ∀ a, a ∈ X ↔ Quotient.mk (kernelSeriesSetoid A) a =
      Quotient.mk (kernelSeriesSetoid A) x) (hyX : y ∉ X) :
    ∃ s : Finset ↥Xᶜ, (⟨y,Finset.mem_compl.mpr hyX⟩ : ↥Xᶜ) ∉ s ∧
      s.card = (principal A Xᶜ).rank ∧
      (principal (principal A Xᶜ) s).det ≠ 0 := by
  have hyp : ¬∃ c : F, c ≠ 0 ∧
      kernelCoordinate A y = c • kernelCoordinate A x := by
    intro h
    exact hyX ((hX y).mpr (Quotient.sound (s := kernelSeriesSetoid A) h).symm)
  obtain ⟨v,hvx,hvy⟩ := exists_killed_of_nonproportional
    (kernelCoordinate A x) (kernelCoordinate A y) hx hy hyp
  have hvzero (a : n) (ha : a ∈ X) : v.val a = 0 := by
    obtain ⟨c,_,hc⟩ := Quotient.exact ((hX a).mp ha).symm
    change kernelCoordinate A a v = 0
    rw [hc]
    change c * kernelCoordinate A x v = 0
    rw [hvx,mul_zero]
  let C := principal A Xᶜ
  let b : ↥Xᶜ → F := fun i => v.val i.val
  have hb : b ∈ LinearMap.ker C.mulVecLin := by
    rw [LinearMap.mem_ker]
    funext i
    change (∑ j : ↥Xᶜ, A i.val j.val * v.val j.val) = 0
    calc
      _ = ∑ j ∈ Xᶜ, A i.val j * v.val j :=
        (Finset.sum_subtype Xᶜ (fun _ => Iff.rfl) (fun j => A i.val j * v.val j)).symm
      _ = ∑ j : n, A i.val j * v.val j := by
        apply Finset.sum_subset (Finset.subset_univ _)
        intro j _ hj
        rw [Finset.mem_compl,not_not] at hj
        rw [hvzero j hj,mul_zero]
      _ = 0 := congrFun (LinearMap.mem_ker.mp v.property) i.val
  let yi : ↥Xᶜ := ⟨y,Finset.mem_compl.mpr hyX⟩
  have hyi : kernelCoordinate C yi ≠ 0 := by
    intro he
    exact hvy (DFunLike.congr_fun he ⟨b,hb⟩)
  exact exists_avoiding_principal_of_kernelCoordinate_ne_zero C
    (fun i j => hs i.val j.val) yi hyi

end MatchingRank
