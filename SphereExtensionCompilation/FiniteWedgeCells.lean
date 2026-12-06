import SphereWord
import Mathlib.Topology.CWComplex.Abstract.Basic
import Mathlib.Topology.Category.TopCat.Limits.Products

/-!
# Two-cell attachment for a finite coordinate wedge of spheres
-/

open CategoryTheory CategoryTheory.Limits HomotopicalAlgebra Topology
open scoped Topology unitInterval

noncomputable section

namespace SphereWord.WedgeCells

open SphereProductCell

universe u

variable {V : Type u} [DecidableEq V]

abbrev Point := TopCat.of PUnit.{u+1}
abbrev Boundary := TopCat.diskBoundary.{u} 2
abbrev Disk := TopCat.disk.{u} 2

private abbrev boundarySum (V : Type u) := TopCat.of (Σ _ : V, Boundary.{u})
private abbrev diskSum (V : Type u) := TopCat.of (Σ _ : V, Disk.{u})

/-- The chosen single vertex of the coordinate wedge. -/
def inclusion : Point ⟶ TopCat.of (Wedge V) :=
  TopCat.ofHom (ContinuousMap.const _ (wedgeBase V))

private def boundariesToPoint : boundarySum V ⟶ Point :=
  TopCat.ofHom (ContinuousMap.const _ PUnit.unit)

private def boundariesToDisks : boundarySum V ⟶ diskSum V :=
  TopCat.ofHom ⟨fun z => ⟨z.1, TopCat.diskBoundaryInclusion 2 z.2⟩,
    continuous_sigma fun _ => continuous_sigmaMk.comp (TopCat.diskBoundaryInclusion 2).hom.continuous⟩

def collapseDisk : C(Ball 2, Sphere 2) :=
  (sphereProjection 2).comp ⟨(ballChart 2).1.symm, (ballChart 2).1.symm.continuous⟩

/-- The characteristic map of the two-cell in coordinate i. -/
def characteristic (i : V) : C(Ball 2, Wedge V) :=
  (includeSphere i).comp collapseDisk

private def disksToWedge : diskSum V ⟶ TopCat.of (Wedge V) :=
  TopCat.ofHom ⟨fun z => characteristic z.1 z.2.down,
    continuous_sigma fun i => (characteristic i).continuous.comp continuous_uliftDown⟩

private theorem commutes :
    (boundariesToPoint (V := V)) ≫ inclusion = boundariesToDisks ≫ disksToWedge := by
  apply TopCat.ext
  rintro ⟨i, z⟩
  change wedgeBase V = includeSphere i (collapseDisk ((TopCat.diskBoundaryInclusion 2 z).down))
  let x := (TopCat.diskBoundaryInclusion 2 z).down
  let t := (ballChart 2).1.symm x
  have ht : t ∈ Cube.boundary (Fin 2) := by
    apply ((ballChart 2).2 t).mpr
    rw [(ballChart 2).1.apply_symm_apply]
    exact z.down.property
  change wedgeBase V = includeSphere i (sphereProjection 2 t)
  rw [(sphereProjection_basepoint_iff 2 t).mpr ht, includeSphere_base]

private abbrev Cocone (V : Type u) :=
  PushoutCocone (boundariesToPoint (V := V)) (boundariesToDisks (V := V))

private def mapsOnCubes (s : Cocone V) (i : V) : C(Cell 2, s.pt) :=
  ⟨fun t => s.inr ⟨i, ULift.up ((ballChart 2).1 t)⟩,
    s.inr.hom.continuous.comp (continuous_sigmaMk.comp
      (continuous_uliftUp.comp (ballChart 2).1.continuous))⟩

omit [DecidableEq V] in
private theorem cube_boundary (s : Cocone V) (i : V) (t : Cell 2)
    (ht : t ∈ Cube.boundary (Fin 2)) : mapsOnCubes s i t = s.inl PUnit.unit := by
  let w : BallBoundary 2 :=
    ⟨((ballChart 2).1 t).val, ((ballChart 2).2 t).mp ht⟩
  have h := congrArg (fun g : boundarySum V ⟶ s.pt => g ⟨i, ULift.up w⟩) s.condition
  change s.inl PUnit.unit = s.inr ⟨i, ULift.up ((ballChart 2).1 t)⟩ at h
  exact h.symm

private theorem sphereQuotient : IsQuotientMap (sphereProjection 2) :=
  IsQuotientMap.of_surjective_continuous (sphereProjection_surjective 2)
    (sphereProjection 2).continuous

omit [DecidableEq V] in
private theorem cubes_factor (s : Cocone V) (i : V) :
    Function.FactorsThrough (mapsOnCubes s i) (sphereProjection 2) := by
  intro x y h
  rcases (sphereProjection_eq_iff 2 x y).mp h with he | ⟨hx, hy⟩
  · exact congrArg (mapsOnCubes s i) he
  · exact (cube_boundary s i x hx).trans (cube_boundary s i y hy).symm

private def mapsOnSpheres (s : Cocone V) (i : V) : C(Sphere 2, s.pt) :=
  sphereQuotient.lift (mapsOnCubes s i) (cubes_factor s i)

omit [DecidableEq V] in
private theorem spheres_from_cube (s : Cocone V) (i : V) (t : Cell 2) :
    mapsOnSpheres s i (sphereProjection 2 t) = mapsOnCubes s i t :=
  DFunLike.congr_fun (sphereQuotient.lift_comp (mapsOnCubes s i) (cubes_factor s i)) t

omit [DecidableEq V] in
private theorem spheres_at_base (s : Cocone V) (i : V) :
    mapsOnSpheres s i (basepoint 2) = s.inl PUnit.unit := by
  have h : (fun _ : Fin 2 => (0 : I)) ∈ Cube.boundary (Fin 2) := ⟨0, Or.inl rfl⟩
  rw [← (sphereProjection_basepoint_iff 2 _).mpr h, spheres_from_cube]
  exact cube_boundary s i _ h

variable [Finite V]

private def desc (pin : V) (s : Cocone V) : TopCat.of (Wedge V) ⟶ s.pt :=
  TopCat.ofHom (wedgeRec pin (mapsOnSpheres s)
    (fun i => (spheres_at_base s i).trans (spheres_at_base s pin).symm))

private theorem desc_include (pin : V) (s : Cocone V) (i : V) (x : Sphere 2) :
    desc pin s (includeSphere i x) = mapsOnSpheres s i x :=
  wedgeRec_include pin (mapsOnSpheres s)
    (fun j => (spheres_at_base s j).trans (spheres_at_base s pin).symm) i x

private theorem desc_left (pin : V) (s : Cocone V) :
    inclusion ≫ desc pin s = s.inl := by
  ext ⟨⟩
  change desc pin s (wedgeBase V) = s.inl PUnit.unit
  rw [← includeSphere_base pin, desc_include, spheres_at_base]

private theorem desc_right (pin : V) (s : Cocone V) :
    disksToWedge ≫ desc pin s = s.inr := by
  ext ⟨i, x⟩
  change desc pin s (includeSphere i (sphereProjection 2 ((ballChart 2).1.symm x.down))) =
    s.inr ⟨i, x⟩
  rw [desc_include, spheres_from_cube]
  change s.inr ⟨i, ULift.up ((ballChart 2).1 ((ballChart 2).1.symm x.down))⟩ =
    s.inr ⟨i, x⟩
  rw [Homeomorph.apply_symm_apply]
  rfl

private theorem desc_uniq (pin : V) (s : Cocone V) (m : TopCat.of (Wedge V) ⟶ s.pt)
    (_ : inclusion ≫ m = s.inl) (hr : disksToWedge ≫ m = s.inr) : m = desc pin s := by
  have he : m.hom = wedgeRec pin (mapsOnSpheres s)
      (fun i => (spheres_at_base s i).trans (spheres_at_base s pin).symm) := by
    apply wedgeRec_unique
    intro i x
    obtain ⟨t, rfl⟩ := sphereProjection_surjective 2 x
    have h := congrArg (fun g : diskSum V ⟶ s.pt => g ⟨i, ULift.up ((ballChart 2).1 t)⟩) hr
    change m (includeSphere i
      (sphereProjection 2 ((ballChart 2).1.symm ((ballChart 2).1 t)))) = mapsOnCubes s i t at h
    rw [Homeomorph.symm_apply_apply] at h
    rw [spheres_from_cube]
    exact h
  ext x
  exact DFunLike.congr_fun he x

/-- The coordinate wedge attaches exactly one Euclidean two-cell per index. -/
def attachTwoCells (pin : V) :
    AttachCells (TopCat.RelativeCWComplex.basicCell.{u} 2) (inclusion (V := V)) where
  ι := V
  π := fun _ => ()
  cofan₁ := TopCat.sigmaCofan (fun _ : V => Boundary.{u})
  cofan₂ := TopCat.sigmaCofan (fun _ : V => Disk.{u})
  isColimit₁ := TopCat.sigmaCofanIsColimit (fun _ : V => Boundary.{u})
  isColimit₂ := TopCat.sigmaCofanIsColimit (fun _ : V => Disk.{u})
  m := boundariesToDisks
  hm _ := by ext; rfl
  g₁ := boundariesToPoint
  g₂ := disksToWedge
  isPushout := ⟨⟨commutes⟩, ⟨PushoutCocone.IsColimit.mk commutes
    (desc pin) (desc_left pin) (desc_right pin) (desc_uniq pin)⟩⟩

theorem exact_index_type (pin : V) : (attachTwoCells pin).ι = V := rfl

theorem cell_apply (pin i : V) (z : Ball 2) :
    (attachTwoCells pin).cell i (ULift.up z) = characteristic i z := rfl

/-- The signed row compiler gives the stated two-cell and four-cell
attachments in succession on the same coordinate wedge. -/
theorem compiled_cell_counts {R : Type u} (pin : V) (rows : R → List (SignedLetter V)) :
    ∃ (two : AttachCells.{u} (TopCat.RelativeCWComplex.basicCell 2) (inclusion (V := V)))
      (four : AttachCells.{u} (TopCat.RelativeCWComplex.basicCell 4)
        (CellAttachment.CertifiedFourCells.inclusion (compileRows pin rows))),
      Nonempty (two.ι ≃ V) ∧ Nonempty (four.ι ≃ R) :=
  ⟨attachTwoCells pin, fourCells pin rows, ⟨Equiv.refl _⟩, ⟨Equiv.refl _⟩⟩

end SphereWord.WedgeCells
