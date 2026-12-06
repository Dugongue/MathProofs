import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Topology.CWComplex.Abstract.Basic
import Mathlib.Topology.Category.TopCat.Limits.Products
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import Mathlib.Analysis.Convex.GaugeRescale
import Mathlib.Topology.Compactification.OnePoint.Sphere
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.Category.TopCat.Basic
import Mathlib.Tactic.NormNum

/-!
# Four-cell topology for extension into the two-sphere

This file constructs the adjunction of a family of actual Euclidean four-balls,
proves its marked extension criterion, and gives the Mathlib cell attachment
structure. It also constructs the product-cell attaching map and identifies the
resulting one-cell adjunction with the product of two two-spheres.

The product-cell construction uses the classical Whitehead attaching map.
For its role in extension problems, see Martin Čadek, Marek Krčál,
Jiří Matoušek, Lukáš Vokřínek, and Uli Wagner, *Extendability of Continuous
Maps Is Undecidable*, Sections 4.2 and 5 (arXiv:1302.2370).
-/

noncomputable section

section DiskAttachments

/-!
# Simultaneous disk attachments and extension of maps

A family of disks is attached along its specified boundary maps. A map on the
skeleton extends precisely when every boundary composite is nullhomotopic.
-/

open Set Topology
open scoped Topology unitInterval

namespace CellAttachment

section Adjunction

variable {ι X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {D : ι → Type*} [∀ i, TopologicalSpace (D i)] {S : ∀ i, Set (D i)}

/-- The quotient represented by skeleton points and the tagged points of the disks
off their boundaries. The quotient topology is given below. -/
structure Space (a : ∀ i, C(S i, X)) where
  point : X ⊕ (Σ i, ↥((S i)ᶜ))

variable (a : ∀ i, C(S i, X))

def skeletonFun (x : X) : Space a := ⟨Sum.inl x⟩

def diskFun (i : ι) (z : D i) : Space a := by
  classical
  exact if h : z ∈ S i then skeletonFun a (a i ⟨z, h⟩) else ⟨Sum.inr ⟨i, ⟨z, h⟩⟩⟩

def presentation : X ⊕ (Σ i, D i) → Space a :=
  Sum.elim (skeletonFun a) (fun z => diskFun a z.1 z.2)

instance : TopologicalSpace (Space a) :=
  TopologicalSpace.coinduced (presentation a) inferInstance

theorem presentation_isQuotientMap : IsQuotientMap (presentation a) := by
  refine ⟨⟨rfl⟩, ?_⟩
  intro z
  obtain ⟨z | ⟨i, y, hy⟩⟩ := z
  · exact ⟨Sum.inl z, rfl⟩
  · have h : y ∉ S i := hy
    exact ⟨Sum.inr ⟨i, y⟩, by simp [presentation, diskFun, h]⟩

def skeleton : C(X, Space a) :=
  ⟨skeletonFun a, (presentation_isQuotientMap a).continuous.comp continuous_inl⟩

def disk (i : ι) : C(D i, Space a) :=
  ⟨diskFun a i,
    (presentation_isQuotientMap a).continuous.comp (continuous_inr.comp continuous_sigmaMk)⟩

@[simp] theorem disk_boundary (i : ι) (z : S i) :
    disk a i z.val = skeleton a (a i z) := by
  change diskFun a i z.val = skeletonFun a (a i z)
  simp [diskFun, z.property]

theorem skeleton_injective : Function.Injective (skeleton a) :=
  fun _ _ h => Sum.inl_injective (congrArg Space.point h)

/-- Closed attaching boundaries make the skeleton an actual closed subspace of
the attachment space. -/
theorem skeleton_isClosedEmbedding (hs : ∀ i, IsClosed (S i)) :
    IsClosedEmbedding (skeleton a) := by
  apply IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
  refine ⟨(skeleton a).continuous, skeleton_injective a, ?_⟩
  intro U hU
  apply (presentation_isQuotientMap a).isCoinducing.isClosed_preimage.mp
  refine isClosed_sum_iff.mpr ⟨?_, isClosed_sigma_iff.mpr ?_⟩
  · change IsClosed (skeleton a ⁻¹' (skeleton a) '' U)
    rw [Set.preimage_image_eq _ (skeleton_injective a)]
    exact hU
  · intro i
    have he : (disk a i) ⁻¹' (skeleton a) '' U = Subtype.val '' ((a i) ⁻¹' U) := by
      ext z
      constructor
      · rintro ⟨x, hx, he⟩
        by_cases hz : z ∈ S i
        · refine ⟨⟨z, hz⟩, ?_, rfl⟩
          have hx' : x = a i ⟨z, hz⟩ :=
            skeleton_injective a (he.trans (disk_boundary a i ⟨z, hz⟩))
          change a i ⟨z, hz⟩ ∈ U
          rwa [← hx']
        · have hf := congrArg Space.point he
          change Sum.inl x = (diskFun a i z).point at hf
          simp [diskFun, hz] at hf
      · rintro ⟨z, hz, rfl⟩
        exact ⟨a i z, hz, (disk_boundary a i z).symm⟩
    change IsClosed ((disk a i) ⁻¹' (skeleton a) '' U)
    rw [he]
    exact (hs i).isClosedEmbedding_subtypeVal.isClosedMap _ (hU.preimage (a i).continuous)

/-- Glue the continuous maps on the skeleton and all disks. -/
def descend (f : C(X, Y)) (g : ∀ i, C(D i, Y))
    (h : ∀ i (z : S i), g i z.val = f (a i z)) : C(Space a, Y) where
  toFun z := Sum.elim f (fun x => g x.1 x.2.val) z.point
  continuous_toFun := by
    apply (presentation_isQuotientMap a).continuous_iff.mpr
    have hSigma : Continuous (fun z : Sigma D => g z.1 z.2) :=
      continuous_sigma (fun i => (g i).continuous)
    have he : (fun z : Space a => Sum.elim f (fun x => g x.1 x.2.val) z.point) ∘
        presentation a = Sum.elim f (fun z : Sigma D => g z.1 z.2) := by
      funext z
      rcases z with x | ⟨i, z⟩
      · rfl
      · by_cases hz : z ∈ S i
        · simpa [presentation, diskFun, hz, skeletonFun] using (h i ⟨z, hz⟩).symm
        · simp [presentation, diskFun, hz]
    rw [he]
    exact f.continuous.sumElim hSigma

@[simp] theorem descend_skeleton (f : C(X, Y)) (g : ∀ i, C(D i, Y))
    (h : ∀ i (z : S i), g i z.val = f (a i z)) :
    (descend a f g h).comp (skeleton a) = f := rfl

@[simp] theorem descend_disk (f : C(X, Y)) (g : ∀ i, C(D i, Y))
    (h : ∀ i (z : S i), g i z.val = f (a i z)) (i : ι) :
    (descend a f g h).comp (disk a i) = g i := by
  ext z
  change Sum.elim f (fun x => g x.1 x.2.val) (diskFun a i z).point = g i z
  by_cases hz : z ∈ S i
  · simpa [diskFun, hz, skeletonFun] using (h i ⟨z, hz⟩).symm
  · simp [diskFun, hz]

/-- The extension problem for the full attachment splits over its disks,
with the skeleton map held fixed. -/
theorem exists_extension_iff (f : C(X, Y)) :
    (∃ F : C(Space a, Y), F.comp (skeleton a) = f) ↔
      ∀ i, ∃ g : C(D i, Y), ∀ z : S i, g z.val = f (a i z) := by
  constructor
  · rintro ⟨F, hF⟩ i
    refine ⟨F.comp (disk a i), fun z => ?_⟩
    change F (disk a i z.val) = f (a i z)
    rw [disk_boundary]
    exact congrFun (congrArg ContinuousMap.toFun hF) (a i z)
  · intro h
    choose g hg using h
    exact ⟨descend a f g hg, descend_skeleton a f g hg⟩

end Adjunction

section Radial

variable {E Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace Y]

abbrev UnitSphere (E : Type*) [NormedAddCommGroup E] := Metric.sphere (0 : E) 1
abbrev UnitDisk (E : Type*) [NormedAddCommGroup E] := Metric.closedBall (0 : E) 1
abbrev DiskBoundary (E : Type*) [NormedAddCommGroup E] :=
  ((↑) : UnitDisk E → E) ⁻¹' Metric.sphere (0 : E) 1

def boundaryMap : C(UnitSphere E, UnitDisk E) :=
  ⟨fun z => ⟨z, Metric.sphere_subset_closedBall z.property⟩, continuous_subtype_val.subtype_mk _⟩

def boundaryHomeomorph : ↥(DiskBoundary E) ≃ₜ UnitSphere E where
  toFun z := ⟨z.val.val, z.property⟩
  invFun z := ⟨boundaryMap z, z.property⟩
  left_inv z := by cases z; rfl
  right_inv z := by cases z; rfl
  continuous_toFun := (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
  continuous_invFun := (boundaryMap (E := E)).continuous.subtype_mk _

omit [NormedSpace ℝ E] in
theorem diskBoundary_closed : IsClosed (DiskBoundary E) :=
  Metric.isClosed_sphere.preimage continuous_subtype_val

private def radialValue (z : I × UnitSphere E) : UnitDisk E :=
  ⟨(z.1 : ℝ) • (z.2 : E), by
    change dist ((z.1 : ℝ) • (z.2 : E)) 0 ≤ 1
    rw [dist_zero_right, norm_smul, Real.norm_of_nonneg z.1.2.1,
      mem_sphere_zero_iff_norm.mp z.2.2, mul_one]
    exact z.1.2.2⟩

def radial : C(I × UnitSphere E, UnitDisk E) where
  toFun := radialValue
  continuous_toFun := by
    apply Continuous.subtype_mk
    have ht : Continuous (fun z : I × UnitSphere E => (z.1 : ℝ)) :=
      continuous_subtype_val.comp continuous_fst
    have hz : Continuous (fun z : I × UnitSphere E => (z.2 : E)) :=
      continuous_subtype_val.comp continuous_snd
    exact ht.smul hz

private theorem radial_norm (z : I × UnitSphere E) : ‖(radial z : E)‖ = (z.1 : ℝ) := by
  change ‖(z.1 : ℝ) • (z.2 : E)‖ = (z.1 : ℝ)
  rw [norm_smul, Real.norm_of_nonneg z.1.2.1, mem_sphere_zero_iff_norm.mp z.2.2, mul_one]

@[simp] theorem radial_one (z : UnitSphere E) : radial (1, z) = boundaryMap z := by
  apply Subtype.ext
  change (1 : ℝ) • (z : E) = (z : E)
  exact one_smul ℝ _

private theorem radial_surjective [Nontrivial E] :
    Function.Surjective (radial (E := E)) := by
  intro x
  by_cases hx : (x : E) = 0
  · obtain ⟨z, hz⟩ := (NormedSpace.sphere_nonempty (E := E) (x := 0) (r := 1)).2 zero_le_one
    refine ⟨(0, ⟨z, hz⟩), Subtype.ext ?_⟩
    change (0 : ℝ) • z = (x : E)
    rw [zero_smul, hx]
  · have hnorm : ‖(x : E)‖ ≠ 0 := norm_ne_zero_iff.mpr hx
    refine ⟨(⟨‖(x : E)‖, norm_nonneg _, ?_⟩,
      ⟨‖(x : E)‖⁻¹ • (x : E), ?_⟩), ?_⟩
    · have hx' : dist (x : E) 0 ≤ 1 := x.property
      simpa only [dist_zero_right] using hx'
    · rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_of_nonneg
        (inv_nonneg.mpr (norm_nonneg _)), inv_mul_cancel₀ hnorm]
    · apply Subtype.ext
      change ‖(x : E)‖ • (‖(x : E)‖⁻¹ • (x : E)) = (x : E)
      rw [smul_smul, mul_inv_cancel₀ hnorm, one_smul]

theorem radial_isQuotientMap [Nontrivial E] [ProperSpace E] :
    IsQuotientMap (radial (E := E)) := by
  let : CompactSpace (UnitSphere E) := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
  exact IsQuotientMap.of_surjective_continuous radial_surjective radial.continuous

private theorem radial_fiber {x y : I × UnitSphere E} (h : radial x = radial y) :
    x = y ∨ (x.1 = 0 ∧ y.1 = 0) := by
  have ht : x.1 = y.1 := Subtype.ext (by
    rw [← radial_norm x, ← radial_norm y, h])
  by_cases h0 : x.1 = 0
  · exact Or.inr ⟨h0, ht.symm.trans h0⟩
  · have h0' : (x.1 : ℝ) ≠ 0 := fun he => h0 (Subtype.ext he)
    have he : (x.1 : ℝ) • (x.2 : E) = (y.1 : ℝ) • (y.2 : E) :=
      congrArg Subtype.val h
    rw [← ht] at he
    refine Or.inl (Prod.ext ht (Subtype.ext ?_))
    have he' := congrArg (fun z : E => (x.1 : ℝ)⁻¹ • z) he
    simpa only [smul_smul, inv_mul_cancel₀ h0', one_smul] using he'

/-- A map on the unit sphere extends across its actual closed ball exactly when
it is nullhomotopic. The inverse construction descends a nullhomotopy along
the compact radial quotient. -/
theorem nullhomotopic_iff_disk_extension [Nontrivial E] [ProperSpace E]
    (g : C(UnitSphere E, Y)) :
    g.Nullhomotopic ↔ ∃ G : C(UnitDisk E, Y), G.comp boundaryMap = g := by
  constructor
  · rintro ⟨y, ⟨H⟩⟩
    let h : C(I × UnitSphere E, Y) := H.symm.toContinuousMap
    have hfiber : Function.FactorsThrough h (radial (E := E)) := by
      intro x y' hxy
      rcases radial_fiber hxy with he | ⟨hx, hy⟩
      · exact congrArg h he
      · obtain ⟨tx, x⟩ := x
        obtain ⟨ty, y'⟩ := y'
        simp only at hx hy
        subst tx
        subst ty
        exact (H.symm.apply_zero x).trans (H.symm.apply_zero y').symm
    refine ⟨(radial_isQuotientMap (E := E)).lift h hfiber, ?_⟩
    ext z
    have he := congrFun (congrArg ContinuousMap.toFun
      ((radial_isQuotientMap (E := E)).lift_comp h hfiber)) (1, z)
    change (radial_isQuotientMap (E := E)).lift h hfiber (boundaryMap z) = g z
    calc
      _ = h (1, z) := by
        change (radial_isQuotientMap (E := E)).lift h hfiber (radial (1, z)) = h (1, z) at he
        rwa [radial_one] at he
      _ = g z := H.symm.apply_one z
  · rintro ⟨G, rfl⟩
    let : ContractibleSpace (UnitDisk E) := Metric.contractibleSpace_closedBall zero_le_one
    exact ((id_nullhomotopic (UnitDisk E)).comp_right G).comp_left boundaryMap

end Radial

section SimultaneousBalls

variable {ι A X Y E : Type*}
  [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E] [ProperSpace E]

def ballAttachers (a : ι → C(UnitSphere E, X)) :
    ∀ _i : ι, C(DiskBoundary E, X) :=
  fun i => (a i).comp ⟨boundaryHomeomorph, boundaryHomeomorph.continuous⟩

/-- The space obtained by attaching one actual unit ball per attaching map. -/
abbrev BallAttachment (a : ι → C(UnitSphere E, X)) :=
  Space (ballAttachers a)

omit [NormedSpace ℝ E] [Nontrivial E] [ProperSpace E] in
theorem skeleton_isClosedEmbedding_ball (a : ι → C(UnitSphere E, X)) :
    IsClosedEmbedding (skeleton (ballAttachers a)) :=
  skeleton_isClosedEmbedding (ballAttachers a) fun _ => diskBoundary_closed

theorem ball_extension_iff (a : ι → C(UnitSphere E, X)) (f : C(X, Y)) :
    (∃ F : C(BallAttachment a, Y), F.comp (skeleton (ballAttachers a)) = f) ↔
      ∀ i, (f.comp (a i)).Nullhomotopic := by
  rw [exists_extension_iff]
  constructor
  · intro h i
    obtain ⟨G, hG⟩ := h i
    apply (nullhomotopic_iff_disk_extension (f.comp (a i))).2
    refine ⟨G, ?_⟩
    ext z
    exact hG ⟨boundaryMap z, z.property⟩
  · intro h i
    obtain ⟨G, hG⟩ := (nullhomotopic_iff_disk_extension (f.comp (a i))).1 (h i)
    refine ⟨G, fun z => ?_⟩
    have hz : boundaryMap (boundaryHomeomorph z) = z.val := Subtype.ext rfl
    change G z.val = f (a i (boundaryHomeomorph z))
    rw [← hz]
    exact congrFun (congrArg ContinuousMap.toFun hG) (boundaryHomeomorph z)

/-- The marked map is kept exact. The only existential choice is the map on
the skeleton, and the disk conditions are checked against this same map. -/
theorem marked_ball_extension_iff (a : ι → C(UnitSphere E, X))
    (j : C(A, X)) (f₀ : C(A, Y)) :
    (∃ F : C(BallAttachment a, Y), F.comp ((skeleton (ballAttachers a)).comp j) = f₀) ↔
      ∃ f : C(X, Y), f.comp j = f₀ ∧ ∀ i, (f.comp (a i)).Nullhomotopic := by
  constructor
  · rintro ⟨F, hF⟩
    exact ⟨F.comp (skeleton (ballAttachers a)), hF,
      (ball_extension_iff a (F.comp (skeleton (ballAttachers a)))).mp ⟨F, rfl⟩⟩
  · rintro ⟨f, hf, ha⟩
    obtain ⟨F, hF⟩ := (ball_extension_iff a f).mpr ha
    exact ⟨F, by rw [← ContinuousMap.comp_assoc, hF, hf]⟩

end SimultaneousBalls

section FourCells

abbrev R4 := EuclideanSpace ℝ (Fin 4)
abbrev S2 := UnitSphere (EuclideanSpace ℝ (Fin 3))
abbrev S3 := UnitSphere R4

variable {ι A X : Type*} [TopologicalSpace A] [TopologicalSpace X]

/-- The marked extension criterion for simultaneous 4-cell attachments in
the extension problem with target the genuine Euclidean two-sphere. -/
theorem marked_S2_four_cell_extension_iff
    (a : ι → C(S3, X)) (j : C(A, X)) (f₀ : C(A, S2)) :
    (∃ F : C(BallAttachment a, S2), F.comp ((skeleton (ballAttachers a)).comp j) = f₀) ↔
      ∃ f : C(X, S2), f.comp j = f₀ ∧ ∀ i, (f.comp (a i)).Nullhomotopic :=
  marked_ball_extension_iff a j f₀

end FourCells

end CellAttachment

end DiskAttachments

section CategoricalFourCells

/-!
# Four-dimensional cell attachment in TopCat

The explicit attachment of Euclidean four-balls is a Mathlib categorical
cell attachment. Its index type is precisely the supplied family.
-/

open CategoryTheory CategoryTheory.Limits HomotopicalAlgebra
open scoped Topology

namespace CellAttachment.CertifiedFourCells

universe u

variable {ι X : Type u} [TopologicalSpace X]

abbrev Boundary := TopCat.diskBoundary.{u} 4
abbrev Disk := TopCat.disk.{u} 4

private abbrev boundarySum (ι : Type u) := TopCat.of (Σ _ : ι, Boundary.{u})
private abbrev diskSum (ι : Type u) := TopCat.of (Σ _ : ι, Disk.{u})

/-- The inclusion of the skeleton as a morphism of topological spaces. -/
def inclusion (a : ι → C(S3, X)) : TopCat.of X ⟶ TopCat.of (BallAttachment a) :=
  TopCat.ofHom (skeleton (ballAttachers a))

private def boundariesToSkeleton (a : ι → C(S3, X)) : boundarySum ι ⟶ TopCat.of X :=
  TopCat.ofHom ⟨fun z => a z.1 z.2.down,
    continuous_sigma fun i => (a i).continuous.comp continuous_uliftDown⟩

private def boundariesToDisks : boundarySum ι ⟶ diskSum ι :=
  TopCat.ofHom ⟨fun z => ⟨z.1, TopCat.diskBoundaryInclusion 4 z.2⟩,
    continuous_sigma fun _ => continuous_sigmaMk.comp (TopCat.diskBoundaryInclusion 4).hom.continuous⟩

private def disksToAttachment (a : ι → C(S3, X)) : diskSum ι ⟶ TopCat.of (BallAttachment a) :=
  TopCat.ofHom ⟨fun z => disk (ballAttachers a) z.1 z.2.down,
    continuous_sigma fun i => (disk (ballAttachers a) i).continuous.comp continuous_uliftDown⟩

variable (a : ι → C(S3, X))

private theorem commutes :
    boundariesToSkeleton a ≫ inclusion a = boundariesToDisks ≫ disksToAttachment a := by
  ext ⟨i, z⟩
  change skeleton (ballAttachers a) (a i z.down) =
    disk (ballAttachers a) i (boundaryMap z.down)
  exact (disk_boundary (ballAttachers a) i ⟨boundaryMap z.down, z.down.property⟩).symm

private def mapsOnDisks (s : PushoutCocone (boundariesToSkeleton a) boundariesToDisks)
    (i : ι) : C(UnitDisk R4, s.pt) :=
  ⟨fun z => s.inr ⟨i, ULift.up z⟩,
    s.inr.hom.continuous.comp (continuous_sigmaMk.comp continuous_uliftUp)⟩

private theorem mapsOnDisks_boundary
    (s : PushoutCocone (boundariesToSkeleton a) boundariesToDisks) (i : ι)
    (z : DiskBoundary R4) :
    mapsOnDisks a s i z.val = s.inl.hom (ballAttachers a i z) := by
  have h := congrArg (fun k : boundarySum ι ⟶ s.pt =>
    k ⟨i, ULift.up (boundaryHomeomorph z)⟩) s.condition
  have hz : boundaryMap (boundaryHomeomorph z) = z.val := Subtype.ext rfl
  change s.inl.hom (ballAttachers a i z) =
    s.inr ⟨i, ULift.up (boundaryMap (boundaryHomeomorph z))⟩ at h
  rw [hz] at h
  exact h.symm

private def desc (s : PushoutCocone (boundariesToSkeleton a) boundariesToDisks) :
    TopCat.of (BallAttachment a) ⟶ s.pt :=
  TopCat.ofHom (descend (ballAttachers a) s.inl.hom (mapsOnDisks a s) (mapsOnDisks_boundary a s))

private theorem desc_left (s : PushoutCocone (boundariesToSkeleton a) boundariesToDisks) :
    inclusion a ≫ desc a s = s.inl := by
  ext x
  rfl

private theorem desc_right (s : PushoutCocone (boundariesToSkeleton a) boundariesToDisks) :
    disksToAttachment a ≫ desc a s = s.inr := by
  ext ⟨i, x⟩
  exact congrFun (congrArg ContinuousMap.toFun
    (descend_disk (ballAttachers a) s.inl.hom (mapsOnDisks a s)
      (mapsOnDisks_boundary a s) i)) x.down

private theorem desc_uniq (s : PushoutCocone (boundariesToSkeleton a) boundariesToDisks)
    (m : TopCat.of (BallAttachment a) ⟶ s.pt)
    (hl : inclusion a ≫ m = s.inl) (hr : disksToAttachment a ≫ m = s.inr) :
    m = desc a s := by
  ext z
  obtain ⟨x, rfl⟩ := (presentation_isQuotientMap (ballAttachers a)).surjective z
  rcases x with x | ⟨i, x⟩
  · exact congrArg (fun n : TopCat.of X ⟶ s.pt => n x) (hl.trans (desc_left a s).symm)
  · exact congrArg (fun n : diskSum ι ⟶ s.pt => n ⟨i, ULift.up x⟩)
      (hr.trans (desc_right a s).symm)

/-- The skeleton inclusion attaches exactly one Mathlib Euclidean 4-cell for
each member of the supplied index type. -/
def attachFourCells : AttachCells (TopCat.RelativeCWComplex.basicCell.{u} 4) (inclusion a) where
  ι := ι
  π := fun _ => ()
  cofan₁ := TopCat.sigmaCofan (fun _ : ι => Boundary.{u})
  cofan₂ := TopCat.sigmaCofan (fun _ : ι => Disk.{u})
  isColimit₁ := TopCat.sigmaCofanIsColimit (fun _ : ι => Boundary.{u})
  isColimit₂ := TopCat.sigmaCofanIsColimit (fun _ : ι => Disk.{u})
  m := boundariesToDisks
  hm _ := by ext; rfl
  g₁ := boundariesToSkeleton a
  g₂ := disksToAttachment a
  isPushout := ⟨⟨commutes a⟩, ⟨PushoutCocone.IsColimit.mk (commutes a)
    (desc a) (desc_left a) (desc_right a) (desc_uniq a)⟩⟩

theorem exact_index_type : (attachFourCells a).ι = ι := rfl

theorem cell_apply (i : ι) (z : UnitDisk R4) :
    (attachFourCells a).cell i (ULift.up z) = disk (ballAttachers a) i z := rfl

/-- A family indexed by Fin k gives a relative construction with exactly k
four-dimensional cells. -/
theorem exact_finite_cell_count {k : ℕ} {X : Type} [TopologicalSpace X]
    (a : Fin k → C(S3, X)) :
    ∃ cert : AttachCells.{0} (TopCat.RelativeCWComplex.basicCell 4) (inclusion a),
      Nonempty (cert.ι ≃ Fin k) :=
  ⟨attachFourCells a, ⟨Equiv.refl _⟩⟩

/-- The marked extension test and the exact relative number of 4-cells
hold for the same finite adjunction space. -/
theorem marked_extension_and_exact_count {k : ℕ} {A X : Type}
    [TopologicalSpace A] [TopologicalSpace X]
    (a : Fin k → C(S3, X)) (j : C(A, X)) (f₀ : C(A, S2)) :
    ∃ cert : AttachCells.{0} (TopCat.RelativeCWComplex.basicCell 4) (inclusion a),
      Nonempty (cert.ι ≃ Fin k) ∧
      ((∃ F : C(BallAttachment a, S2), F.comp ((skeleton (ballAttachers a)).comp j) = f₀) ↔
       ∃ f : C(X, S2), f.comp j = f₀ ∧ ∀ i, (f.comp (a i)).Nullhomotopic) :=
  ⟨attachFourCells a, ⟨Equiv.refl _⟩, marked_S2_four_cell_extension_iff a j f₀⟩

end CellAttachment.CertifiedFourCells

end CategoricalFourCells

section MarkingCylinder

/-!
# Exact extension across the mapping cylinder

The cylinder replaces a homotopy on the marked part by an exact pointwise
extension condition on its outer copy.
-/

open Set
open scoped Topology unitInterval

namespace CellAttachment.MappingCylinder

variable {A X Y : Type*} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]

def bottom (A : Type*) : Set (I × A) := Prod.fst ⁻¹' {(0 : I)}

def cylinderAttacher (j : C(A, X)) : ∀ _ : Unit, C(bottom A, X) :=
  fun _ => j.comp ⟨fun z => z.val.2, continuous_snd.comp continuous_subtype_val⟩

/-- Identify each bottom cylinder point with its prescribed point of the target. -/
abbrev Cylinder (j : C(A, X)) := Space (cylinderAttacher j)

def mark (j : C(A, X)) : C(A, Cylinder j) :=
  (disk (cylinderAttacher j) ()).comp ⟨fun x => (1, x), continuous_const.prodMk continuous_id⟩

/-- A map on the outer cylinder boundary extends exactly when its map into
the target extends up to an ordinary homotopy. -/
theorem exact_extension_iff_homotopic (j : C(A, X)) (f₀ : C(A, Y)) :
    (∃ F : C(Cylinder j, Y), F.comp (mark j) = f₀) ↔
      ∃ f : C(X, Y), (f.comp j).Homotopic f₀ := by
  constructor
  · rintro ⟨F, hF⟩
    refine ⟨F.comp (skeleton (cylinderAttacher j)), ⟨{
      toContinuousMap := F.comp (disk (cylinderAttacher j) ())
      map_zero_left := ?_
      map_one_left := ?_ }⟩⟩
    · intro x
      change F (disk (cylinderAttacher j) () (0, x)) =
        F (skeleton (cylinderAttacher j) (j x))
      exact congrArg F (disk_boundary (cylinderAttacher j) () ⟨(0, x), rfl⟩)
    · intro x
      exact congrFun (congrArg ContinuousMap.toFun hF) x
  · rintro ⟨f, ⟨H⟩⟩
    have hb (i : Unit) (x : bottom A) : H.toContinuousMap x.val = f (cylinderAttacher j i x) := by
      change H x.val = f (j x.val.2)
      obtain ⟨⟨t, z⟩, ht⟩ := x
      change t = 0 at ht
      subst t
      exact H.apply_zero z
    refine ⟨descend (cylinderAttacher j) f (fun _ => H.toContinuousMap) hb, ?_⟩
    change (descend (cylinderAttacher j) f (fun _ => H.toContinuousMap) hb).comp
      ((disk (cylinderAttacher j) ()).comp ⟨fun x => (1, x), _⟩) = f₀
    rw [← ContinuousMap.comp_assoc, descend_disk]
    ext x
    exact H.apply_one x

/-- Attach genuine four-balls, then strictify a marked homotopy by adding
the mapping cylinder of the marked map. -/
theorem marked_S2_extension_iff (a : ι → C(S3, X))
    (j : C(A, X)) (f₀ : C(A, S2)) :
    (∃ F : C(Cylinder ((skeleton (ballAttachers a)).comp j), S2),
      F.comp (mark ((skeleton (ballAttachers a)).comp j)) = f₀) ↔
      ∃ f : C(X, S2), (f.comp j).Homotopic f₀ ∧ ∀ i, (f.comp (a i)).Nullhomotopic := by
  rw [exact_extension_iff_homotopic]
  constructor
  · rintro ⟨F, hF⟩
    exact ⟨F.comp (skeleton (ballAttachers a)), hF,
      (ball_extension_iff a (F.comp (skeleton (ballAttachers a)))).mp ⟨F, rfl⟩⟩
  · rintro ⟨f, hf, ha⟩
    obtain ⟨F, hF⟩ := (ball_extension_iff a f).mpr ha
    exact ⟨F, by rw [← ContinuousMap.comp_assoc, hF]; exact hf⟩

end CellAttachment.MappingCylinder

end MarkingCylinder

section SphereProductConstruction

/-!
# The product-cell attaching map for two spheres

The boundary of the product of two cubes maps into the wedge of the spheres obtained
by collapsing the two cube boundaries. Attaching the product cube along this map
has the continuous-map universal property of the product of the spheres.
-/

open Set Function Topology ContinuousMap
open scoped unitInterval OnePoint

namespace SphereProductCell

section Collapse

variable {X : Type*}

/-- Collapse the complement of an open set to the point at infinity. -/
def collapse (U : Set X) (x : X) : OnePoint U :=
  by classical exact if h : x ∈ U then (⟨x,h⟩ : U) else OnePoint.infty

theorem collapse_interior (U : Set X) (u : U) : collapse U u = (u : OnePoint U) := by
  classical
  simp [collapse, u.property]

theorem collapse_complement (U : Set X) {x : X} (hx : x ∉ U) :
    collapse U x = OnePoint.infty := by
  classical
  simp [collapse, hx]

theorem collapse_infty_iff (U : Set X) (x : X) : collapse U x = OnePoint.infty ↔ x ∉ U := by
  classical
  by_cases hx : x ∈ U <;> simp [collapse, hx, OnePoint.coe_ne_infty]

theorem collapse_eq_iff (U : Set X) (x y : X) :
    collapse U x = collapse U y ↔ x = y ∨ x ∉ U ∧ y ∉ U := by
  classical
  by_cases hx : x ∈ U
  · by_cases hy : y ∈ U
    · simp [collapse, hx, hy, Subtype.ext_iff]
    · have hxy : x ≠ y := fun e => hy (e ▸ hx)
      simp [collapse, hx, hy, hxy]
  · by_cases hy : y ∈ U
    · have hxy : x ≠ y := fun e => hx (e.symm ▸ hy)
      simp [collapse, hx, hy, hxy]
    · simp [collapse, hx, hy]

theorem collapse_surjective (U : Set X) (h : Uᶜ.Nonempty) : Surjective (collapse U) := by
  intro z
  induction z using OnePoint.rec with
  | infty =>
    obtain ⟨x, hx⟩ := h
    exact ⟨x, collapse_complement U hx⟩
  | coe x => exact ⟨x, collapse_interior U x⟩

theorem continuous_collapse [TopologicalSpace X] [T2Space X] (U : Set X) (hU : IsOpen U) :
    Continuous (collapse U) := by
  classical
  refine continuous_def.mpr fun V hV => ?_
  let W : Set U := (fun z : U => (z : OnePoint U)) ⁻¹' V
  have hf (A : Set U) {x : X} (hx : x ∈ U) :
      x ∈ ((↑) : U → X) '' A ↔ (⟨x,hx⟩ : U) ∈ A := by
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact hu
    · intro hu
      exact ⟨⟨x,hx⟩, hu, rfl⟩
  have hn (A : Set U) {x : X} (hx : x ∉ U) : x ∉ ((↑) : U → X) '' A := by
    rintro ⟨u, _, rfl⟩
    exact hx u.property
  by_cases h : OnePoint.infty ∈ V
  · have he : (collapse U ⁻¹' V)ᶜ = ((↑) : U → X) '' Wᶜ := by
      ext x
      by_cases hx : x ∈ U
      · rw [hf _ hx]
        simp only [W, mem_compl_iff, mem_preimage, collapse, dif_pos hx]
      · rw [show x ∈ ((↑) : U → X) '' Wᶜ ↔ False from iff_false_intro (hn _ hx)]
        simp [collapse, hx, h]
    rw [← isClosed_compl_iff, he]
    exact (((OnePoint.isOpen_iff_of_mem' h).mp hV).1.image continuous_subtype_val).isClosed
  · have he : collapse U ⁻¹' V = ((↑) : U → X) '' W := by
      ext x
      by_cases hx : x ∈ U
      · rw [hf _ hx]
        simp only [W, mem_preimage, collapse, dif_pos hx]
      · rw [show x ∈ ((↑) : U → X) '' W ↔ False from iff_false_intro (hn _ hx)]
        simp [collapse, hx, h]
    rw [he]
    exact hU.isOpenMap_subtype_val _ ((OnePoint.isOpen_iff_of_notMem h).mp hV)

end Collapse

abbrev Cell (n : ℕ) := Fin n → I
abbrev Sphere (n : ℕ) := Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1
abbrev Inner (n : ℕ) := (Cube.boundary (Fin n))ᶜ

theorem boundary_closed (n : ℕ) : IsClosed (Cube.boundary (Fin n)) := by
  have e : Cube.boundary (Fin n) = ⋃ i : Fin n, (fun v : Cell n => v i) ⁻¹' ({0,1} : Set I) := by
    ext v
    simp [Cube.boundary]
  rw [e]
  exact isClosed_iUnion_of_finite fun i =>
    (isClosed_singleton.union isClosed_singleton).preimage (continuous_apply i)

theorem boundary_nonempty (n : ℕ) [NeZero n] : (Cube.boundary (Fin n)).Nonempty :=
  ⟨fun _ => 0, ⟨⟨0, Nat.pos_of_ne_zero (NeZero.ne n)⟩, Or.inl rfl⟩⟩

private theorem membrane (n : ℕ) (t : Cell n) :
    t ∈ Inner n ↔ ∀ i, t i ∈ Ioo (0 : I) 1 := by
  simp [Cube.boundary, unitInterval.pos_iff_ne_zero, unitInterval.lt_one_iff_ne_one]

private def intervalChart : Ioo (0 : I) 1 ≃ₜ ℝ := by
  rw [← unitInterval.range_sigmoid]
  exact Topology.isEmbedding_sigmoid.toHomeomorph.symm

private def interiorChart (n : ℕ) : Inner n ≃ₜ (Fin n → ℝ) :=
  (show Inner n ≃ₜ (Fin n → Ioo (0 : I) 1) from
    { toFun := fun t i => ⟨t.1 i, (membrane n t.1).mp t.2 i⟩
      invFun := fun y => ⟨fun i => (y i).1, (membrane n _).mpr fun i => (y i).2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      continuous_toFun := continuous_pi fun i =>
        ((continuous_apply i).comp continuous_subtype_val).subtype_mk _
      continuous_invFun := (continuous_pi fun i =>
        continuous_subtype_val.comp (continuous_apply i)).subtype_mk _ }).trans
    (Homeomorph.piCongrRight fun _ => intervalChart)

def sphereChart (n : ℕ) : OnePoint (Inner n) ≃ₜ Sphere n :=
  (interiorChart n).onePointCongr.trans
    (onePointEquivSphereOfFinrankEq (V := Fin n → ℝ) (ι := Fin (n + 1)) (by simp))

def basepoint (n : ℕ) : Sphere n := sphereChart n OnePoint.infty

def sphereProjection (n : ℕ) : C(Cell n, Sphere n) :=
  ⟨sphereChart n ∘ collapse (Inner n), (sphereChart n).continuous.comp
    (continuous_collapse _ (boundary_closed n).isOpen_compl)⟩

@[simp] theorem sphereProjection_basepoint_iff (n : ℕ) (t : Cell n) :
    sphereProjection n t = basepoint n ↔ t ∈ Cube.boundary (Fin n) := by
  change sphereChart n (collapse (Inner n) t) = sphereChart n OnePoint.infty ↔ _
  rw [(sphereChart n).injective.eq_iff, collapse_infty_iff, Inner, notMem_compl_iff]

theorem sphereProjection_eq_iff (n : ℕ) (s t : Cell n) :
    sphereProjection n s = sphereProjection n t ↔
      s = t ∨ s ∈ Cube.boundary (Fin n) ∧ t ∈ Cube.boundary (Fin n) := by
  change sphereChart n (collapse (Inner n) s) = sphereChart n (collapse (Inner n) t) ↔ _
  rw [(sphereChart n).injective.eq_iff, collapse_eq_iff]
  simp [Inner]

theorem sphereProjection_surjective (n : ℕ) [NeZero n] : Surjective (sphereProjection n) :=
  (sphereChart n).surjective.comp (collapse_surjective _ (by simpa using boundary_nonempty n))

/-- The boundary subspace of the product cell. -/
def productBoundary (m n : ℕ) : Set (Cell m × Cell n) :=
  {p | p.1 ∈ Cube.boundary (Fin m) ∨ p.2 ∈ Cube.boundary (Fin n)}

/-- The usual wedge as the union of the two coordinate spheres in their product. -/
def wedge (m n : ℕ) : Set (Sphere m × Sphere n) :=
  {p | p.1 = basepoint m ∨ p.2 = basepoint n}

def productProjection (m n : ℕ) : C(Cell m × Cell n, Sphere m × Sphere n) :=
  ⟨fun p => (sphereProjection m p.1, sphereProjection n p.2),
    ((sphereProjection m).continuous.comp continuous_fst).prodMk
      ((sphereProjection n).continuous.comp continuous_snd)⟩

@[simp] theorem productProjection_mem_wedge (m n : ℕ) (p : Cell m × Cell n) :
    productProjection m n p ∈ wedge m n ↔ p ∈ productBoundary m n := by
  simp [productProjection, wedge, productBoundary]

theorem productProjection_surjective (m n : ℕ) [NeZero m] [NeZero n] :
    Surjective (productProjection m n) :=
  (sphereProjection_surjective m).prodMap (sphereProjection_surjective n)

/-- The attaching map of the product cell, with its value in the wedge. -/
def attaching (m n : ℕ) : C(productBoundary m n, wedge m n) :=
  ⟨fun p => ⟨productProjection m n p.1, (productProjection_mem_wedge m n p.1).mpr p.2⟩,
    ((productProjection m n).continuous.comp continuous_subtype_val).subtype_mk _⟩

theorem attaching_surjective (m n : ℕ) [NeZero m] [NeZero n] :
    Surjective (attaching m n) := by
  intro w
  obtain ⟨p, hp⟩ := productProjection_surjective m n w.1
  have hb := (productProjection_mem_wedge m n p).mp (hp ▸ w.2)
  exact ⟨⟨p,hb⟩, Subtype.ext hp⟩

/-- The product of spheres is obtained by attaching one product cell to the
wedge. The conclusion is the universal property for continuous maps. -/
theorem product_attachment {Y : Type*} [TopologicalSpace Y] (m n : ℕ) [NeZero m] [NeZero n]
    (f : C(wedge m n, Y)) (d : C(Cell m × Cell n, Y))
    (compat : ∀ p : productBoundary m n, d p.1 = f (attaching m n p)) :
    ∃! g : C(Sphere m × Sphere n, Y),
      (∀ p, g (productProjection m n p) = d p) ∧ ∀ w : wedge m n, g w.1 = f w := by
  have hq : IsQuotientMap (productProjection m n) :=
    IsQuotientMap.of_surjective_continuous (productProjection_surjective m n)
      (productProjection m n).continuous
  have hf : FactorsThrough d (productProjection m n) := by
    intro p q e
    by_cases hp : p ∈ productBoundary m n
    · have he := (productProjection_mem_wedge m n p).mpr hp
      have hq' := (productProjection_mem_wedge m n q).mp (e ▸ he)
      exact (compat ⟨p,hp⟩).trans ((congrArg f (Subtype.ext e)).trans (compat ⟨q,hq'⟩).symm)
    · have hm : p.1 ∉ Cube.boundary (Fin m) := fun h => hp (Or.inl h)
      have hn : p.2 ∉ Cube.boundary (Fin n) := fun h => hp (Or.inr h)
      have em := (sphereProjection_eq_iff m p.1 q.1).mp (congrArg Prod.fst e)
      have en := (sphereProjection_eq_iff n p.2 q.2).mp (congrArg Prod.snd e)
      exact congrArg d (Prod.ext (em.resolve_right fun h => hm h.1) (en.resolve_right fun h => hn h.1))
  let g := hq.lift d hf
  have hg (p) : g (productProjection m n p) = d p :=
    DFunLike.congr_fun (hq.lift_comp d hf) p
  refine ⟨g, ⟨hg, ?_⟩, ?_⟩
  · intro w
    obtain ⟨p, hp⟩ := attaching_surjective m n w
    have eph : productProjection m n p.1 = w.1 := congrArg Subtype.val hp
    rw [← eph, hg, compat p, hp]
  · intro g' hg'
    ext w
    obtain ⟨p, rfl⟩ := productProjection_surjective m n w
    exact (hg'.1 p).trans (hg p).symm

/-- A map from the wedge extends to the product of the spheres exactly
when its pullback along the attaching map extends over the product cell. -/
theorem extends_product_iff {Y : Type*} [TopologicalSpace Y] (m n : ℕ) [NeZero m] [NeZero n]
    (f : C(wedge m n, Y)) :
    (∃ g : C(Sphere m × Sphere n, Y), ∀ w : wedge m n, g w.1 = f w) ↔
      ∃ d : C(Cell m × Cell n, Y), ∀ p : productBoundary m n, d p.1 = f (attaching m n p) := by
  constructor
  · rintro ⟨g,hg⟩
    exact ⟨g.comp (productProjection m n), fun p => hg (attaching m n p)⟩
  · rintro ⟨d,hd⟩
    obtain ⟨g,⟨_,hg⟩,_⟩ := product_attachment m n f d hd
    exact ⟨g,hg⟩

section EuclideanCell

abbrev Ball (n : ℕ) := Metric.closedBall (0 : EuclideanSpace ℝ (Fin n)) 1
abbrev BallBoundary (n : ℕ) := Metric.sphere (0 : EuclideanSpace ℝ (Fin n)) 1

private def box (n : ℕ) : Set (Fin n → ℝ) :=
  univ.pi (fun _ => Icc (0 : ℝ) 1)

private def coordinateBox (n : ℕ) : Cell n ≃ₜ box n where
  toFun t := ⟨fun i => (t i).val, fun i _ => (t i).property⟩
  invFun x i := ⟨x.val i, x.property i (mem_univ i)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_pi fun i => continuous_subtype_val.comp
    (continuous_apply i)).subtype_mk _
  continuous_invFun := continuous_pi fun i =>
    ((continuous_apply i).comp continuous_subtype_val).subtype_mk _

private def coordinates (n : ℕ) : EuclideanSpace ℝ (Fin n) ≃L[ℝ] (Fin n → ℝ) :=
  PiLp.continuousLinearEquiv 2 ℝ (fun _ => ℝ)

private def euclideanBox (n : ℕ) : Set (EuclideanSpace ℝ (Fin n)) :=
  coordinates n ⁻¹' box n

private theorem box_compact (n : ℕ) : IsCompact (box n) :=
  isCompact_univ_pi (fun _ => isCompact_Icc)

private theorem box_interior (n : ℕ) :
    interior (box n) = univ.pi (fun _ => Ioo (0 : ℝ) 1) := by
  unfold box
  rw [interior_pi_set finite_univ]
  simp only [interior_Icc]

private theorem coordinate_frontier (n : ℕ) (t : Cell n) :
    t ∈ Cube.boundary (Fin n) ↔ (coordinateBox n t).val ∈ frontier (box n) := by
  have hi : (coordinateBox n t).val ∈ interior (box n) ↔ t ∈ Inner n := by
    rw [box_interior, membrane]
    simp [coordinateBox, mem_pi]
  rw [← closure_sdiff_interior, (box_compact n).isClosed.closure_eq, mem_sdiff, hi]
  exact ⟨fun h => ⟨(coordinateBox n t).property, fun h' => h' h⟩, fun h => not_not.mp h.2⟩

/-- A continuous change of coordinates between the cube and the Euclidean ball
that matches their full boundaries. -/
def ballChart (n : ℕ) :
    {e : Cell n ≃ₜ Ball n // ∀ t, t ∈ Cube.boundary (Fin n) ↔ (e t).val ∈ BallBoundary n} := by
  let c := (coordinates n).toHomeomorph
  have hC : IsCompact (euclideanBox n) := by
    change IsCompact (c ⁻¹' box n)
    rw [← c.image_symm]
    exact (box_compact n).image c.symm.continuous
  have hbox : Convex ℝ (box n) := by
    apply convex_pi
    intro i _
    exact convex_Icc _ _
  have hV : Convex ℝ (euclideanBox n) := hbox.linear_preimage (coordinates n).toLinearMap
  have hI : (interior (euclideanBox n)).Nonempty := by
    change (interior (c ⁻¹' box n)).Nonempty
    rw [← c.preimage_interior, box_interior]
    refine ⟨c.symm (fun _ => 1/2), ?_⟩
    norm_num [mem_pi]
  let hex := exists_homeomorph_image_interior_closure_frontier_eq_unitBall hV hI hC.isBounded
  let h := Classical.choose hex
  obtain ⟨_, hb, hf⟩ := Classical.choose_spec hex
  have hB : h '' euclideanBox n = Metric.closedBall 0 1 :=
    (congrArg (fun s => h '' s) hC.isClosed.closure_eq).symm.trans hb
  let hBox := h.image (euclideanBox n) |>.trans (Homeomorph.setCongr hB)
  let cBox : euclideanBox n ≃ₜ box n := c.subtype (fun _ => Iff.rfl)
  refine ⟨(coordinateBox n).trans (cBox.symm.trans hBox), fun t => ?_⟩
  let z := (coordinateBox n t).val
  change t ∈ Cube.boundary (Fin n) ↔ h (c.symm z) ∈ BallBoundary n
  have hF : h '' frontier (euclideanBox n) = BallBoundary n := hf
  rw [coordinate_frontier, ← hF]
  constructor
  · intro hz
    exact ⟨c.symm z, by
      change (c.symm z) ∈ frontier (c ⁻¹' box n)
      rw [← c.preimage_frontier]
      simpa using hz, rfl⟩
  · rintro ⟨u, hu, he⟩
    have e : u = c.symm z := h.injective he
    subst u
    change c.symm z ∈ frontier (c ⁻¹' box n) at hu
    rwa [← c.preimage_frontier, mem_preimage, Homeomorph.apply_symm_apply] at hu

private theorem append_boundary (m n : ℕ) (p : Cell m × Cell n) :
    p ∈ productBoundary m n ↔ Fin.appendHomeomorph m n p ∈ Cube.boundary (Fin (m + n)) := by
  change (_ ∨ _) ↔ ∃ i, Fin.append p.1 p.2 i = 0 ∨ Fin.append p.1 p.2 i = 1
  constructor
  · rintro (⟨i,hi⟩ | ⟨j,hj⟩)
    · exact ⟨Fin.castAdd n i, by simpa using hi⟩
    · exact ⟨Fin.natAdd m j, by simpa using hj⟩
  · rintro ⟨i,hi⟩
    obtain ⟨j,rfl⟩ := (finSumFinEquiv : Fin m ⊕ Fin n ≃ Fin (m+n)).surjective i
    cases j with
    | inl j => exact Or.inl ⟨j, by simpa using hi⟩
    | inr j => exact Or.inr ⟨j, by simpa using hi⟩

def topCellBall (m n : ℕ) : (Cell m × Cell n) ≃ₜ Ball (m+n) :=
  (Fin.appendHomeomorph m n).trans (ballChart (m+n)).1

theorem topCellBall_boundary (m n : ℕ) (p : Cell m × Cell n) :
    p ∈ productBoundary m n ↔ (topCellBall m n p).val ∈ BallBoundary (m+n) :=
  (append_boundary m n p).trans ((ballChart (m+n)).2 _)

private def sphereInsideBall (n : ℕ) :
    {z : Ball n // z.val ∈ BallBoundary n} ≃ₜ BallBoundary n where
  toFun z := ⟨z.val.val, z.property⟩
  invFun z := ⟨⟨z.val, Metric.sphere_subset_closedBall z.property⟩, z.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
  continuous_invFun := (continuous_subtype_val.subtype_mk _).subtype_mk _

def topCellBoundarySphere (m n : ℕ) : productBoundary m n ≃ₜ BallBoundary (m+n) :=
  ((topCellBall m n).subtype (topCellBall_boundary m n)).trans (sphereInsideBall (m+n))

/-- The Whitehead attaching map on the Euclidean boundary sphere. -/
def sphereAttaching (m n : ℕ) : C(BallBoundary (m+n), wedge m n) :=
  (attaching m n).comp ⟨(topCellBoundarySphere m n).symm, (topCellBoundarySphere m n).symm.continuous⟩

private theorem boundary_value (m n : ℕ) (p : productBoundary m n) :
    (⟨(topCellBoundarySphere m n p).val, Metric.sphere_subset_closedBall
      (topCellBoundarySphere m n p).property⟩ : Ball (m+n)) = topCellBall m n p.val := by
  apply Subtype.ext
  rfl

/-- Extending across the Euclidean ball along the attaching map is equivalent to
extending across the product of the spheres. At `m = n = 2` the attaching sphere
is the actual Euclidean three-sphere. -/
theorem extends_euclidean_ball_iff {Y : Type*} [TopologicalSpace Y]
    (m n : ℕ) [NeZero m] [NeZero n] (f : C(wedge m n, Y)) :
    (∃ g : C(Sphere m × Sphere n, Y), ∀ w : wedge m n, g w.1 = f w) ↔
      ∃ d : C(Ball (m+n), Y), ∀ s : BallBoundary (m+n),
        d ⟨s.val, Metric.sphere_subset_closedBall s.2⟩ = f (sphereAttaching m n s) := by
  rw [extends_product_iff]
  constructor
  · rintro ⟨d,hd⟩
    refine ⟨d.comp ⟨(topCellBall m n).symm, (topCellBall m n).symm.continuous⟩, fun s => ?_⟩
    obtain ⟨p,rfl⟩ := (topCellBoundarySphere m n).surjective s
    simpa only [ContinuousMap.comp_apply, ContinuousMap.coe_mk, boundary_value, sphereAttaching,
      Homeomorph.symm_apply_apply] using hd p
  · rintro ⟨d,hd⟩
    refine ⟨d.comp ⟨topCellBall m n, (topCellBall m n).continuous⟩, fun p => ?_⟩
    simpa only [ContinuousMap.comp_apply, ContinuousMap.coe_mk, boundary_value, sphereAttaching,
      Homeomorph.symm_apply_apply] using hd (topCellBoundarySphere m n p)

end EuclideanCell

section WhiteheadSquare

variable {Y : Type*} [TopologicalSpace Y]

/-- The fold determined by maps on the two spheres that agree at the basepoint. -/
def wedgeMap (m n : ℕ) (f : C(Sphere m, Y)) (g : C(Sphere n, Y))
    (agree : f (basepoint m) = g (basepoint n)) : C(wedge m n, Y) := by
  classical
  let L : Set (wedge m n) := {w | w.val.2 = basepoint n}
  let R : Set (wedge m n) := {w | w.val.1 = basepoint m}
  let H (w : wedge m n) := if w ∈ L then f w.val.1 else g w.val.2
  have hL : IsClosed L :=
    isClosed_eq (continuous_snd.comp continuous_subtype_val) continuous_const
  have hR : IsClosed R :=
    isClosed_eq (continuous_fst.comp continuous_subtype_val) continuous_const
  have cL : ContinuousOn H L := by
    refine (f.continuous.comp (continuous_fst.comp continuous_subtype_val)).continuousOn.congr ?_
    intro w hw
    exact if_pos hw
  have cR : ContinuousOn H R := by
    refine (g.continuous.comp (continuous_snd.comp continuous_subtype_val)).continuousOn.congr ?_
    intro w hw
    by_cases hl : w ∈ L
    · change w.val.1 = basepoint m at hw
      have he : w.val.2 = basepoint n := hl
      change (if w ∈ L then f w.val.1 else g w.val.2) = g w.val.2
      rw [if_pos hl, hw, he, agree]
    · exact if_neg hl
  have cover : L ∪ R = univ := eq_univ_of_forall fun w => w.property.symm
  refine ⟨H, ?_⟩
  rw [← continuousOn_univ, ← cover]
  exact cL.union_of_isClosed cR hL hR

@[simp] theorem wedgeMap_left {m n : ℕ} (f : C(Sphere m, Y)) (g : C(Sphere n, Y))
    (h : f (basepoint m) = g (basepoint n)) (x : Sphere m) :
    wedgeMap m n f g h ⟨(x, basepoint n), Or.inr rfl⟩ = f x := by
  classical
  simp [wedgeMap]

@[simp] theorem wedgeMap_right {m n : ℕ} (f : C(Sphere m, Y)) (g : C(Sphere n, Y))
    (h : f (basepoint m) = g (basepoint n)) (y : Sphere n) :
    wedgeMap m n f g h ⟨(basepoint m, y), Or.inl rfl⟩ = g y := by
  classical
  by_cases hy : y = basepoint n
  · simpa [hy] using h
  · simp [wedgeMap, hy]

def foldTwoSpheres : C(wedge 2 2, Sphere 2) :=
  wedgeMap 2 2 (ContinuousMap.id _) (ContinuousMap.id _) rfl

/-- A geometric representative of the Whitehead square of the identity of `S²`. -/
def whiteheadSquare : C(BallBoundary 4, Sphere 2) :=
  foldTwoSpheres.comp (sphereAttaching 2 2)

/-- The Whitehead square extends over the four-ball exactly when there is a map
from `S² × S²` to `S²` having the given basepoint as a strict two-sided unit. -/
theorem whiteheadSquare_extends_iff :
    (∃ d : C(Ball 4, Sphere 2), ∀ s : BallBoundary 4,
       d ⟨s.val, Metric.sphere_subset_closedBall s.2⟩ = whiteheadSquare s) ↔
      ∃ μ : C(Sphere 2 × Sphere 2, Sphere 2),
        (∀ x, μ (x, basepoint 2) = x) ∧ ∀ y, μ (basepoint 2, y) = y := by
  refine (extends_euclidean_ball_iff 2 2 foldTwoSpheres).symm.trans ?_
  constructor
  · rintro ⟨μ,h⟩
    exact ⟨μ, fun x => (h ⟨_, Or.inr rfl⟩).trans (wedgeMap_left _ _ _ _),
      fun y => (h ⟨_, Or.inl rfl⟩).trans (wedgeMap_right _ _ _ _)⟩
  · rintro ⟨μ, hL, hR⟩
    refine ⟨μ, fun w => ?_⟩
    rcases w with ⟨⟨x,y⟩, hx | hy⟩
    · change x = basepoint 2 at hx
      subst x
      simpa [foldTwoSpheres] using hR y
    · change y = basepoint 2 at hy
      subst y
      simpa [foldTwoSpheres] using hL x

end WhiteheadSquare

end SphereProductCell

end SphereProductConstruction

section ProductAdjunction

/-!
# The one-four-cell adjunction for the product of two spheres
-/

open Set
open scoped Topology

namespace CellAttachment.SphereProduct

open SphereProductCell

abbrev Wedge := ↥(wedge 2 2)
abbrev Product := S2 × S2

/-- The product attaching map, indexed by a singleton. -/
def productAttacher : Unit → C(S3, Wedge) := fun _ => sphereAttaching 2 2

abbrev Adjunction := BallAttachment productAttacher

def wedgeInclusion : C(Wedge, Product) :=
  ⟨Subtype.val, continuous_subtype_val⟩

/-- Characteristic map of the actual Euclidean four-ball into the product. -/
def productCell : C(UnitDisk R4, Product) :=
  (productProjection 2 2).comp ⟨(topCellBall 2 2).symm, (topCellBall 2 2).symm.continuous⟩

private theorem chart_boundary (p : productBoundary 2 2) :
    boundaryMap (topCellBoundarySphere 2 2 p) = topCellBall 2 2 p.val :=
  Subtype.ext rfl

private theorem compatible (i : Unit) (z : DiskBoundary R4) :
    productCell z.val = wedgeInclusion (ballAttachers productAttacher i z) := by
  cases i
  let p := (topCellBoundarySphere 2 2).symm (boundaryHomeomorph z)
  have hp := chart_boundary p
  have hz : boundaryMap (boundaryHomeomorph z) = z.val := Subtype.ext rfl
  have h : topCellBall 2 2 p.val = z.val := by
    rw [← hp, show topCellBoundarySphere 2 2 p = boundaryHomeomorph z from
      (topCellBoundarySphere 2 2).apply_symm_apply _, hz]
  change productProjection 2 2 ((topCellBall 2 2).symm z.val) = (attaching 2 2 p).val
  rw [← h, Homeomorph.symm_apply_apply]
  rfl

def toProduct : C(Adjunction, Product) :=
  descend (ballAttachers productAttacher) wedgeInclusion (fun _ => productCell) compatible

@[simp] theorem toProduct_skeleton (w : Wedge) :
    toProduct (skeleton (ballAttachers productAttacher) w) = w.val := rfl

@[simp] theorem toProduct_disk (z : UnitDisk R4) :
    toProduct (disk (ballAttachers productAttacher) () z) = productCell z :=
  congrFun (congrArg ContinuousMap.toFun
    (descend_disk (ballAttachers productAttacher) wedgeInclusion (fun _ => productCell) compatible ())) z

private def fromCube : C(Cell 2 × Cell 2, Adjunction) :=
  (disk (ballAttachers productAttacher) ()).comp ⟨topCellBall 2 2, (topCellBall 2 2).continuous⟩

private theorem fromCube_compatible (p : productBoundary 2 2) :
    fromCube p.val = skeleton (ballAttachers productAttacher) (attaching 2 2 p) := by
  let z : DiskBoundary R4 :=
    ⟨topCellBall 2 2 p.val, (topCellBall_boundary 2 2 p.val).1 p.property⟩
  have hz : boundaryHomeomorph z = topCellBoundarySphere 2 2 p := Subtype.ext rfl
  change disk (ballAttachers productAttacher) () z.val = skeleton _ _
  rw [disk_boundary]
  change skeleton (ballAttachers productAttacher)
    (sphereAttaching 2 2 (boundaryHomeomorph z)) = skeleton _ _
  rw [hz]
  simp only [sphereAttaching, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
    Homeomorph.symm_apply_apply]

private theorem exists_fromProduct :
    ∃ g : C(Product, Adjunction),
      (∀ p, g (productProjection 2 2 p) = fromCube p) ∧
      ∀ w : Wedge, g w.val = skeleton (ballAttachers productAttacher) w :=
  (product_attachment 2 2 (skeleton (ballAttachers productAttacher)) fromCube fromCube_compatible).exists

def fromProduct : C(Product, Adjunction) :=
  Classical.choose exists_fromProduct

private theorem fromProduct_cube (p : Cell 2 × Cell 2) :
    fromProduct (productProjection 2 2 p) = fromCube p :=
  (Classical.choose_spec exists_fromProduct).1 p

@[simp] theorem fromProduct_wedge (w : Wedge) :
    fromProduct w.val = skeleton (ballAttachers productAttacher) w :=
  (Classical.choose_spec exists_fromProduct).2 w

@[simp] theorem fromProduct_cell (z : UnitDisk R4) :
    fromProduct (productCell z) = disk (ballAttachers productAttacher) () z := by
  change fromProduct (productProjection 2 2 ((topCellBall 2 2).symm z)) = _
  rw [fromProduct_cube]
  change disk (ballAttachers productAttacher) () (topCellBall 2 2 ((topCellBall 2 2).symm z)) = _
  rw [Homeomorph.apply_symm_apply]

/-- Attaching one Euclidean four-cell to the coordinate wedge of the real
two-spheres gives their product. This homeomorphism preserves both the wedge
inclusion and the four-ball characteristic map. -/
def productHomeomorph : Adjunction ≃ₜ Product where
  toFun := toProduct
  invFun := fromProduct
  left_inv z := by
    obtain ⟨x, rfl⟩ := (presentation_isQuotientMap (ballAttachers productAttacher)).surjective z
    rcases x with w | ⟨i, y⟩
    · change fromProduct (toProduct (skeleton (ballAttachers productAttacher) w)) = _
      rw [toProduct_skeleton, fromProduct_wedge]
      rfl
    · cases i
      change fromProduct (toProduct (disk (ballAttachers productAttacher) () y)) = _
      rw [toProduct_disk, fromProduct_cell]
      rfl
  right_inv z := by
    obtain ⟨p, rfl⟩ := productProjection_surjective 2 2 z
    rw [fromProduct_cube]
    change toProduct (disk (ballAttachers productAttacher) () (topCellBall 2 2 p)) = _
    rw [toProduct_disk]
    change productProjection 2 2 ((topCellBall 2 2).symm (topCellBall 2 2 p)) = _
    rw [Homeomorph.symm_apply_apply]
  continuous_toFun := toProduct.continuous
  continuous_invFun := fromProduct.continuous

@[simp] theorem productHomeomorph_skeleton (w : Wedge) :
    productHomeomorph (skeleton (ballAttachers productAttacher) w) = w.val :=
  toProduct_skeleton w

@[simp] theorem productHomeomorph_disk (z : UnitDisk R4) :
    productHomeomorph (disk (ballAttachers productAttacher) () z) = productCell z :=
  toProduct_disk z

/-- This marked product realization has exactly one actual Mathlib 4-cell. -/
def productCellCertificate :=
  CertifiedFourCells.attachFourCells productAttacher

theorem productCell_count : productCellCertificate.ι = Unit := rfl

end CellAttachment.SphereProduct

end ProductAdjunction
