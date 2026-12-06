import Mathlib.Analysis.Convex.GaugeRescale
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Topology.Category.TopCat.Sphere
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push

/-!
A finite simplicial extension input with target the boundary of the tetrahedron.
The target is identified with the Euclidean unit two-sphere, and the continuous
boundary map is the barycentric realization of the input vertex labeling.
-/

namespace SphereExtensionInput

open Set Metric Bornology
open scoped BigOperators

abbrev S2 := ↥(TopCat.sphere.{0} 2)
abbrev Simplex (n : ℕ) := stdSimplex ℝ (Fin n)
abbrev E := EuclideanSpace ℝ (Fin 3)

abbrev Boundary := {p : Simplex 4 // ∃ j : Fin 4, p j = 0}

private noncomputable def coord (i : Fin 3) : E →L[ℝ] ℝ := PiLp.proj 2 _ i

@[simp] private theorem coord_apply (i : Fin 3) (x : E) : coord i x = x i := rfl

private noncomputable def total : E →L[ℝ] ℝ := ∑ i : Fin 3, coord i

@[simp] private theorem total_apply (x : E) : total x = ∑ i, x i := by
  simp [total]

private theorem coord_surj (i : Fin 3) : Function.Surjective (coord i) := by
  intro z
  exact ⟨WithLp.toLp 2 (Pi.single i z), by simp⟩

private theorem total_surj : Function.Surjective total := by
  intro z
  exact ⟨WithLp.toLp 2 (Pi.single (0 : Fin 3) z), by simp⟩

private noncomputable def tetra : Set E :=
  (⋂ i : Fin 3, coord i ⁻¹' Ici 0) ∩ total ⁻¹' Iic 1

private theorem mem_tetra (x : E) :
    x ∈ tetra ↔ (∀ i, 0 ≤ x i) ∧ (∑ i, x i) ≤ 1 := by simp [tetra]

private theorem tetra_closed : IsClosed tetra := by
  unfold tetra
  exact (isClosed_iInter fun i => isClosed_Ici.preimage (coord i).continuous).inter
    (isClosed_Iic.preimage total.continuous)

private theorem tetra_convex : Convex ℝ tetra := by
  unfold tetra
  exact (convex_iInter fun i => (convex_Ici (𝕜 := ℝ) 0).linear_preimage (coord i).toLinearMap).inter
    ((convex_Iic (𝕜 := ℝ) 1).linear_preimage total.toLinearMap)

private theorem mem_interior_tetra (x : E) :
    x ∈ interior tetra ↔ (∀ i, 0 < x i) ∧ (∑ i, x i) < 1 := by
  rw [tetra, interior_inter, interior_iInter_of_finite]
  simp only [ContinuousLinearMap.interior_preimage _ (coord_surj _),
    ContinuousLinearMap.interior_preimage _ total_surj, interior_Ici, interior_Iic]
  simp

private theorem interior_tetra_nonempty : (interior tetra).Nonempty := by
  refine ⟨WithLp.toLp 2 (fun _ : Fin 3 => (1 / 4 : ℝ)), (mem_interior_tetra _).2 ⟨?_,?_⟩⟩
  · intro i
    norm_num
  · change (∑ _ : Fin 3, (1 / 4 : ℝ)) < 1
    norm_num

private noncomputable def dropFirst (p : Simplex 4) : E :=
  WithLp.toLp 2 (fun i : Fin 3 => p i.succ)

private theorem dropFirst_mem (p : Simplex 4) : dropFirst p ∈ tetra := by
  refine (mem_tetra _).2 ⟨fun j => stdSimplex.zero_le p _, ?_⟩
  have h := stdSimplex.sum_eq_one p
  rw [Fin.sum_univ_succ] at h
  change (∑ j : Fin 3, p j.succ) ≤ 1
  linarith [stdSimplex.zero_le p 0]

private noncomputable def restore (x : tetra) : Simplex 4 :=
  ⟨Fin.cons (1 - (∑ i, (x : E) i)) (fun j => (x : E) j), by
    obtain ⟨hp, hs⟩ := (mem_tetra _).1 x.property
    refine ⟨?_, ?_⟩
    · intro j
      refine Fin.cases ?_ (fun k => ?_) j
      · simpa using sub_nonneg.mpr hs
      · exact hp k
    · rw [Fin.sum_univ_succ]
      simp⟩

private noncomputable def simplexTetra : Simplex 4 ≃ₜ tetra where
  toFun p := ⟨dropFirst p, dropFirst_mem p⟩
  invFun := restore
  left_inv p := by
    apply stdSimplex.ext
    funext j
    refine Fin.cases ?_ (fun _ => rfl) j
    have h := stdSimplex.sum_eq_one p
    rw [Fin.sum_univ_succ] at h
    change 1 - (∑ i : Fin 3, p i.succ) = p 0
    linarith
  right_inv x := by
    apply Subtype.ext
    rfl
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply (PiLp.continuous_toLp 2 _).comp
    exact continuous_pi fun j => (continuous_apply j.succ).comp continuous_subtype_val
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro j
    refine Fin.cases ?_ (fun i => ?_) j
    · change Continuous (fun x : tetra => 1 - (∑ i, (x : E) i))
      have hc : Continuous (fun x : tetra => total x.val) :=
        total.continuous.comp continuous_subtype_val
      simp only [total_apply] at hc
      exact continuous_const.sub hc
    · exact (coord i).continuous.comp continuous_subtype_val

private theorem tetra_bounded : IsBounded tetra := by
  have hr : tetra = range (fun p : Simplex 4 => (simplexTetra p : E)) := by
    ext x
    constructor
    · intro hx
      refine ⟨simplexTetra.symm ⟨x, hx⟩, ?_⟩
      exact congrArg Subtype.val (simplexTetra.apply_symm_apply ⟨x, hx⟩)
    · rintro ⟨p, rfl⟩
      exact (simplexTetra p).property
  rw [hr]
  exact (isCompact_range (continuous_subtype_val.comp simplexTetra.continuous)).isBounded

private theorem frontier_dropFirst (p : Simplex 4) :
    dropFirst p ∈ frontier tetra ↔ ∃ i : Fin 4, p i = 0 := by
  rw [frontier, tetra_closed.closure_eq, mem_sdiff]
  refine ⟨fun h => ?_, fun h => ⟨dropFirst_mem p, ?_⟩⟩
  · have hp : ∑ i : Fin 3, p i.succ = 1 - p 0 := by
      have h' := stdSimplex.sum_eq_one p
      rw [Fin.sum_univ_succ] at h'
      linarith
    by_contra h'
    push Not at h'
    apply h.2
    refine (mem_interior_tetra _).2 ⟨fun i => lt_of_le_of_ne (stdSimplex.zero_le p i.succ) (Ne.symm (h' i.succ)), ?_⟩
    change (∑ i : Fin 3, p i.succ) < 1
    linarith [lt_of_le_of_ne (stdSimplex.zero_le p 0) (Ne.symm (h' 0))]
  · intro hi
    obtain ⟨hn, hs⟩ := (mem_interior_tetra _).1 hi
    obtain ⟨i, hi⟩ := h
    revert hi
    refine Fin.cases ?_ (fun j => ?_) i
    · intro hz
      have hsum := stdSimplex.sum_eq_one p
      rw [Fin.sum_univ_succ, hz, zero_add] at hsum
      change (∑ i : Fin 3, p i.succ) < 1 at hs
      linarith
    · intro hz
      specialize hn j
      change 0 < p j.succ at hn
      rw [hz] at hn
      exact (lt_irrefl _ hn)

private noncomputable def boundaryFrontier : Boundary ≃ₜ frontier tetra := by
  let e : Boundary ≃ₜ {x : tetra // (x : E) ∈ frontier tetra} :=
    simplexTetra.subtype fun p => (frontier_dropFirst p).symm
  refine e.trans ?_
  let hs (x : frontier tetra) : x.val ∈ tetra := by
    have hx := frontier_subset_closure x.property
    rwa [tetra_closed.closure_eq] at hx
  exact
    { toFun := fun x => ⟨x.val.val, x.property⟩
      invFun := fun x => ⟨⟨x.val, hs x⟩, x.property⟩
      left_inv := fun x => rfl
      right_inv := fun x => rfl
      continuous_toFun := (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
      continuous_invFun := (continuous_subtype_val.subtype_mk hs).subtype_mk (fun x => x.property) }

private theorem existsTetraRadial : ∃ e : E ≃ₜ E,
    e '' interior tetra = ball 0 1 ∧ e '' closure tetra = closedBall 0 1 ∧
      e '' frontier tetra = sphere 0 1 :=
  exists_homeomorph_image_interior_closure_frontier_eq_unitBall
    tetra_convex interior_tetra_nonempty tetra_bounded

private noncomputable def tetraRadial : E ≃ₜ E := Classical.choose existsTetraRadial

private theorem tetraRadial_ball : tetraRadial '' tetra = closedBall 0 1 := by
  simpa only [tetraRadial, tetra_closed.closure_eq] using (Classical.choose_spec existsTetraRadial).2.1

private theorem tetraRadial_sphere : tetraRadial '' frontier tetra = sphere 0 1 :=
  (Classical.choose_spec existsTetraRadial).2.2

/-- The barycentric closed tetrahedron realizes the Euclidean three-ball. -/
noncomputable def tetrahedronBall : Simplex 4 ≃ₜ closedBall (0 : E) 1 :=
  simplexTetra.trans (tetraRadial.sets (by
    rw [← tetraRadial_ball]
    exact (tetraRadial.preimage_image _).symm))

/-- The barycentric boundary of the tetrahedron realizes the standard two-sphere. -/
noncomputable def tetrahedronSphere : Boundary ≃ₜ S2 :=
  boundaryFrontier.trans ((tetraRadial.sets (by
    rw [← tetraRadial_sphere]
    exact (tetraRadial.preimage_image _).symm)).trans Homeomorph.ulift.symm)

theorem tetrahedron_ball_boundary (p : Boundary) :
    (tetrahedronBall p.val).val = (tetrahedronSphere p).down.val := rfl

theorem tetrahedron_realizes_sphere : Nonempty (Boundary ≃ₜ S2) :=
  ⟨tetrahedronSphere⟩

abbrev Faces (n : ℕ) := Finset (Finset (Fin n))

noncomputable def support {n : ℕ} (p : Simplex n) : Finset (Fin n) :=
  haveI := Classical.decEq ℝ
  Finset.univ.filter (fun i => p i ≠ 0)

@[simp] theorem mem_support {n : ℕ} (p : Simplex n) (i : Fin n) :
    i ∈ support p ↔ p i ≠ 0 := by simp [support]

/-- The usual barycentric realization of the listed nonempty faces. -/
abbrev Realization {n : ℕ} (K : Faces n) := {p : Simplex n // support p ∈ K}

def inclusion {n : ℕ} {A X : Faces n} (h : A ⊆ X) :
    C(Realization A, Realization X) :=
  ⟨fun p => ⟨p.val, h p.property⟩, continuous_subtype_val.subtype_mk _⟩

def ValidLabels {n : ℕ} (K : Faces n) (f : Fin n → Fin 4) : Prop :=
  ∀ σ ∈ K, σ.image f ≠ Finset.univ

theorem support_map_subset {m n : ℕ} (f : Fin n → Fin m) (p : Simplex n) :
    support (stdSimplex.map f p) ⊆ (support p).image f := by
  intro j hj
  rw [mem_support] at hj
  by_contra h
  apply hj
  simp only [stdSimplex.map_coe, FunOnFinite.linearMap_apply_apply]
  apply Finset.sum_eq_zero
  intro i hi
  have hi' := (Finset.mem_filter.mp hi).2
  by_contra hnz
  exact h (Finset.mem_image.mpr ⟨i, (mem_support p i).mpr hnz, hi'⟩)

noncomputable def realizedLabels {n : ℕ} (K : Faces n) (f : Fin n → Fin 4)
    (h : ValidLabels K f) : C(Realization K, Boundary) where
  toFun p := ⟨stdSimplex.map f p.val, by
    have hm : ∃ j, j ∉ (support p.val).image f := by
      classical
      by_contra hn
      apply h (support p.val) p.property
      ext j
      simp only [Finset.mem_univ, iff_true]
      by_contra hj
      exact hn ⟨j, hj⟩
    obtain ⟨j, hj⟩ := hm
    refine ⟨j, ?_⟩
    by_contra hz
    exact hj (support_map_subset f p.val ((mem_support _ _).mpr hz))⟩
  continuous_toFun := ((stdSimplex.continuous_map (S := ℝ) f).comp
    continuous_subtype_val).subtype_mk _

noncomputable def sphereLabels {n : ℕ} (K : Faces n) (f : Fin n → Fin 4)
    (h : ValidLabels K f) : C(Realization K, S2) :=
  (⟨tetrahedronSphere, tetrahedronSphere.continuous⟩ : C(Boundary, S2)).comp
    (realizedLabels K f h)

structure Input (n : ℕ) where
  faces : Faces n
  marked : Faces n
  label : Fin n → Fin 4

def Complex {n : ℕ} (X : Faces n) : Prop :=
  ∀ σ ∈ X, σ.Nonempty ∧ ∀ τ ⊆ σ, τ.Nonempty → τ ∈ X

def Input.WellFormed {n : ℕ} (I : Input n) : Prop :=
  Complex I.faces ∧ Complex I.marked ∧ I.marked ⊆ I.faces ∧ ValidLabels I.marked I.label

def Input.DimLE {n : ℕ} (I : Input n) (d : ℕ) : Prop :=
  ∀ σ ∈ I.faces, σ.card ≤ d + 1

def Input.DimEq {n : ℕ} (I : Input n) (d : ℕ) : Prop :=
  I.DimLE d ∧ ∃ σ ∈ I.faces, σ.card = d + 1

def Input.Extends {n : ℕ} (I : Input n) : Prop :=
  ∃ h : I.WellFormed, ∃ F : C(Realization I.faces, S2),
    F.comp (inclusion h.2.2.1) = sphereLabels I.marked I.label h.2.2.2

/-- An actual continuous extension induced by the same vertex labels. -/
theorem extends_of_labels {n : ℕ} (I : Input n) (h : I.WellFormed)
    (hX : ValidLabels I.faces I.label) : I.Extends := by
  refine ⟨h, sphereLabels I.faces I.label hX, ?_⟩
  ext x
  rfl

theorem small_face_labels {n : ℕ} (f : Fin n → Fin 4) (σ : Finset (Fin n))
    (h : σ.card ≤ 3) : σ.image f ≠ Finset.univ := by
  intro e
  have hc := Finset.card_image_le (s := σ) (f := f)
  rw [e] at hc
  simp at hc
  omega

/-- Every prescribed simplicial boundary map into the two-sphere extends
when the unmarked simplices have dimension at most two. -/
theorem extends_of_relative_dim_le_two {n : ℕ} (I : Input n) (h : I.WellFormed)
    (hrel : ∀ σ ∈ I.faces, σ ∉ I.marked → σ.card ≤ 3) : I.Extends := by
  apply extends_of_labels I h
  intro σ hσ
  by_cases hm : σ ∈ I.marked
  · exact h.2.2.2 σ hm
  · exact small_face_labels I.label σ (hrel σ hσ hm)

theorem extends_of_dim_le_two {n : ℕ} (I : Input n) (h : I.WellFormed)
    (hd : I.DimLE 2) : I.Extends :=
  extends_of_relative_dim_le_two I h (fun σ hs _ => hd σ hs)

end SphereExtensionInput
