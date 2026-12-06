import FourCellTopology
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# Finite signed sphere attaching words

A letter is a product-cell attaching map on a pair of wedge coordinates,
or the folded Whitehead square in a marked coordinate. A signed word is
represented by concatenating the corresponding based three-cubes and
descending to the Euclidean three-sphere.
-/

open Set Function Topology ContinuousMap Submodule
open scoped unitInterval InnerProductSpace

noncomputable section

namespace SphereWord

open SphereProductCell

universe u

/-- The coordinate wedge of two-spheres. At most one coordinate leaves the basepoint. -/
abbrev Wedge (V : Type u) :=
  {p : V → Sphere 2 // ∀ i j, p i ≠ basepoint 2 → p j ≠ basepoint 2 → i = j}

def wedgeBase (V : Type u) : Wedge V :=
  ⟨fun _ => basepoint 2, fun _ _ h _ => (h rfl).elim⟩

variable {V R : Type u} [DecidableEq V]

/-- The marked inclusion of the sphere in coordinate `i`. -/
def includeSphere (i : V) : C(Sphere 2, Wedge V) := by
  let k (x : Sphere 2) : V → Sphere 2 := Function.update (fun _ => basepoint 2) i x
  have hk (x : Sphere 2) (j : V) (hj : k x j ≠ basepoint 2) : j = i := by
    by_contra h
    exact hj (Function.update_of_ne h _ _)
  refine ⟨fun x => ⟨k x, fun j l h₁ h₂ => (hk _ _ h₁).trans (hk _ _ h₂).symm⟩, ?_⟩
  apply Continuous.subtype_mk
  apply continuous_pi
  intro j
  by_cases e : j = i
  · subst j
    have e : (fun x => k x i) = (fun x : Sphere 2 => x) := by
      funext x
      simp [k]
    rw [e]
    exact continuous_id
  · simpa [k, Function.update_of_ne e] using
      (continuous_const : Continuous (fun _ : Sphere 2 => basepoint 2))

@[simp] theorem includeSphere_apply (i : V) (x : Sphere 2) :
    (includeSphere i x).val i = x := by
  change Function.update (fun _ : V => basepoint 2) i x i = x
  simp

@[simp] theorem includeSphere_base (i : V) :
    includeSphere i (basepoint 2) = wedgeBase V := by
  apply Subtype.ext
  funext j
  by_cases h : j = i
  · subst j
    exact includeSphere_apply i (basepoint 2)
  · change Function.update (fun _ : V => basepoint 2) i (basepoint 2) j = basepoint 2
    exact Function.update_of_ne h _ _

theorem includeSphere_embedding (i : V) : IsEmbedding (includeSphere i) :=
  (show LeftInverse (fun p : Wedge V => p.val i) (includeSphere i) from
    includeSphere_apply i).isEmbedding ((continuous_apply i).comp continuous_subtype_val)
      (includeSphere i).continuous


theorem includeSphere_other (i j : V) (x : Sphere 2) (h : j ≠ i) :
    (includeSphere i x).val j = basepoint 2 := by
  change Function.update (fun _ : V => basepoint 2) i x j = basepoint 2
  exact Function.update_of_ne h _ _

private def allInclusions : C((Σ _ : V, Sphere 2), Wedge V) :=
  ⟨fun p => includeSphere p.1 p.2, continuous_sigma (fun j => (includeSphere j).continuous)⟩

private theorem inclusions_surjective (pin : V) : Surjective (allInclusions (V := V)) := by
  classical
  intro w
  by_cases h : ∃ i, w.val i ≠ basepoint 2
  · obtain ⟨i,hi⟩ := h
    refine ⟨⟨i,w.val i⟩, Subtype.ext ?_⟩
    funext j
    change (includeSphere i (w.val i)).val j = w.val j
    by_cases e : j = i
    · subst j
      exact includeSphere_apply i _
    · rw [includeSphere_other i j _ e]
      by_contra hj
      exact e (w.property j i (Ne.symm hj) hi)
  · refine ⟨⟨pin,basepoint 2⟩, ?_⟩
    change includeSphere pin (basepoint 2) = w
    rw [includeSphere_base]
    apply Subtype.ext
    funext j
    by_contra hj
    exact h ⟨j,Ne.symm hj⟩

private theorem inclusions_quotient [Finite V] (pin : V) :
    IsQuotientMap (allInclusions (V := V)) :=
  IsQuotientMap.of_surjective_continuous (inclusions_surjective pin) allInclusions.continuous

variable {Y : Type*} [TopologicalSpace Y]

private def familyMap (f : V → C(Sphere 2, Y)) : C((Σ _ : V, Sphere 2), Y) :=
  ⟨fun p => f p.1 p.2, continuous_sigma (fun j => (f j).continuous)⟩

private theorem family_factors (pin : V) (f : V → C(Sphere 2, Y))
    (h : ∀ i, f i (basepoint 2) = f pin (basepoint 2)) :
    FactorsThrough (familyMap f) allInclusions := by
  rintro ⟨i,x⟩ ⟨j,y⟩ e
  change f i x = f j y
  change includeSphere i x = includeSphere j y at e
  by_cases eq : i = j
  · subst j
    have ex : x = y := by
      simpa only [includeSphere_apply] using congrArg (fun p : Wedge V => p.val i) e
    rw [ex]
  · have ex : x = basepoint 2 := by
      simpa only [includeSphere_apply, includeSphere_other j i _ eq] using
        congrArg (fun p : Wedge V => p.val i) e
    have ey : y = basepoint 2 := by
      simpa only [includeSphere_apply, includeSphere_other i j _ (Ne.symm eq)] using
        congrArg (fun p : Wedge V => p.val j) e.symm
    rw [ex,ey,h i,h j]

/-- A family of based maps on a finite set of spheres glues to a map on the wedge. -/
def wedgeRec [Finite V] (pin : V) (f : V → C(Sphere 2, Y))
    (h : ∀ i, f i (basepoint 2) = f pin (basepoint 2)) : C(Wedge V, Y) :=
  (inclusions_quotient pin).lift (familyMap f) (family_factors pin f h)

@[simp] theorem wedgeRec_include [Finite V] (pin : V) (f : V → C(Sphere 2, Y))
    (h : ∀ i, f i (basepoint 2) = f pin (basepoint 2)) (i : V) (x : Sphere 2) :
    wedgeRec pin f h (includeSphere i x) = f i x :=
  DFunLike.congr_fun ((inclusions_quotient pin).lift_comp (familyMap f) (family_factors pin f h))
    (⟨i,x⟩ : Σ _ : V, Sphere 2)

theorem wedgeRec_unique [Finite V] (pin : V) (f : V → C(Sphere 2, Y))
    (h : ∀ i, f i (basepoint 2) = f pin (basepoint 2)) (g : C(Wedge V, Y))
    (hg : ∀ i x, g (includeSphere i x) = f i x) : g = wedgeRec pin f h := by
  ext w
  obtain ⟨⟨i,x⟩,rfl⟩ := inclusions_surjective pin w
  change g (includeSphere i x) = wedgeRec pin f h (includeSphere i x)
  rw [hg, wedgeRec_include]

private def corner : productBoundary 2 2 :=
  ⟨(fun _ => 0, fun _ => 0), Or.inl ⟨0, Or.inl rfl⟩⟩

private def equatorBase : Sphere 3 := topCellBoundarySphere 2 2 corner

private def twoBase : wedge 2 2 := ⟨(basepoint 2, basepoint 2), Or.inl rfl⟩

private theorem attaching_equatorBase : sphereAttaching 2 2 equatorBase = twoBase := by
  change attaching 2 2 ((topCellBoundarySphere 2 2).symm (topCellBoundarySphere 2 2 corner)) = _
  rw [Homeomorph.symm_apply_apply]
  apply Subtype.ext
  apply Prod.ext
  · exact (sphereProjection_basepoint_iff 2 _).mpr ⟨0, Or.inl rfl⟩
  · exact (sphereProjection_basepoint_iff 2 _).mpr ⟨0, Or.inl rfl⟩

/-- Change the marked point on the Euclidean sphere using an orthogonal reflection. -/
private def normalize : Sphere 3 ≃ₜ Sphere 3 :=
  let e := Submodule.reflection (ℝ ∙ ((basepoint 3).val - equatorBase.val))ᗮ
  e.toHomeomorph.subtype (fun _ => by simp)

private theorem normalize_base : normalize (basepoint 3) = equatorBase := by
  apply Subtype.ext
  have h₁ : ‖(basepoint 3).val‖ = 1 := by
    simp
  have h₂ : ‖equatorBase.val‖ = 1 := by
    simp
  exact reflection_sub (h₁.trans h₂.symm)

private def pairMap (i j : V) : C(wedge 2 2, Wedge V) :=
  wedgeMap 2 2 (includeSphere i) (includeSphere j) (by simp)

inductive Letter (V : Type u) where
  | pair (i j : V)
  | markedSquare

structure SignedLetter (V : Type u) where
  negative : Bool
  letter : Letter V

private def normalizationMap : C(Sphere 3, Sphere 3) := ⟨normalize, normalize.continuous⟩

/-- The continuous map represented by one positive letter. -/
def letterMap (pin : V) : Letter V → C(Sphere 3, Wedge V)
  | .pair i j => (pairMap i j).comp ((sphereAttaching 2 2).comp normalizationMap)
  | .markedSquare => (includeSphere pin).comp (whiteheadSquare.comp normalizationMap)

@[simp] theorem letterMap_based (pin : V) (l : Letter V) :
    letterMap pin l (basepoint 3) = wedgeBase V := by
  cases l with
  | pair i j =>
      change pairMap i j (sphereAttaching 2 2 (normalize (basepoint 3))) = _
      rw [normalize_base, attaching_equatorBase]
      simp [pairMap, twoBase]
  | markedSquare =>
      change includeSphere pin (foldTwoSpheres (sphereAttaching 2 2 (normalize (basepoint 3)))) = _
      rw [normalize_base, attaching_equatorBase]
      simp [foldTwoSpheres, twoBase]

abbrev Loop (V : Type u) := GenLoop (Fin 3) (Wedge V) (wedgeBase V)
abbrev Pi3 (V : Type u) := HomotopyGroup (Fin 3) (Wedge V) (wedgeBase V)

def letterLoop (pin : V) (l : Letter V) : Loop V :=
  ⟨(letterMap pin l).comp (sphereProjection 3), fun t ht => by
    change letterMap pin l (sphereProjection 3 t) = _
    rw [(sphereProjection_basepoint_iff 3 t).mpr ht, letterMap_based]⟩

def signedLoop (pin : V) (l : SignedLetter V) : Loop V :=
  if l.negative then GenLoop.symmAt (0 : Fin 3) (letterLoop pin l.letter) else letterLoop pin l.letter

/-- The order of cubical concatenation follows Mathlib's convention for `π₃`. -/
def wordLoop (pin : V) : List (SignedLetter V) → Loop V
  | [] => GenLoop.const
  | l :: ls => GenLoop.transAt (0 : Fin 3) (wordLoop pin ls) (signedLoop pin l)

def loopClass (l : Loop V) : Pi3 V := Quotient.mk _ l

def signedClass (pin : V) (l : SignedLetter V) : Pi3 V :=
  if l.negative then (loopClass (letterLoop pin l.letter))⁻¹ else loopClass (letterLoop pin l.letter)

theorem signedLoop_class (pin : V) (l : SignedLetter V) :
    loopClass (signedLoop pin l) = signedClass pin l := by
  unfold signedLoop signedClass
  split
  · exact (HomotopyGroup.inv_spec (i := (0 : Fin 3))).symm
  · rfl

/-- The class of the compiled cube is exactly the signed product of the letter classes. -/
theorem wordLoop_class (pin : V) (ls : List (SignedLetter V)) :
    loopClass (wordLoop pin ls) = (ls.map (signedClass pin)).prod := by
  induction ls with
  | nil => exact HomotopyGroup.one_def.symm
  | cons l ls ih =>
      change loopClass (GenLoop.transAt (0 : Fin 3) (wordLoop pin ls) (signedLoop pin l)) =
        signedClass pin l * (ls.map (signedClass pin)).prod
      rw [← signedLoop_class, ← ih]
      exact (HomotopyGroup.mul_spec (i := (0 : Fin 3))).symm

private theorem sphereProjection_quotient : IsQuotientMap (sphereProjection 3) :=
  IsQuotientMap.of_surjective_continuous (sphereProjection_surjective 3) (sphereProjection 3).continuous

omit [DecidableEq V] in
private theorem loop_factors (l : Loop V) :
    FactorsThrough l.val (sphereProjection 3) := by
  intro x y e
  rcases (sphereProjection_eq_iff 3 x y).mp e with h | ⟨hx,hy⟩
  · exact congrArg l.val h
  · exact (l.property x hx).trans (l.property y hy).symm

/-- A signed word defines an actual continuous map of Euclidean spheres. -/
def compileWord (pin : V) (word : List (SignedLetter V)) : C(Sphere 3, Wedge V) :=
  sphereProjection_quotient.lift (wordLoop pin word).val (loop_factors _)

theorem compileWord_projection (pin : V) (word : List (SignedLetter V)) :
    (compileWord pin word).comp (sphereProjection 3) = (wordLoop pin word).val :=
  sphereProjection_quotient.lift_comp _ _

@[simp] theorem compileWord_based (pin : V) (word : List (SignedLetter V)) :
    compileWord pin word (basepoint 3) = wedgeBase V := by
  let t : Cell 3 := fun _ => 0
  have ht : t ∈ Cube.boundary (Fin 3) := ⟨0, Or.inl rfl⟩
  rw [← (sphereProjection_basepoint_iff 3 t).mpr ht]
  exact (DFunLike.congr_fun (compileWord_projection pin word) t).trans
    ((wordLoop pin word).property t ht)

def compileRows (pin : V) (rows : R → List (SignedLetter V)) : R → C(Sphere 3, Wedge V) :=
  fun r => compileWord pin (rows r)

abbrev CompiledSpace (pin : V) (rows : R → List (SignedLetter V)) :=
  CellAttachment.BallAttachment (compileRows pin rows)

def markedSphere (pin : V) (rows : R → List (SignedLetter V)) :
    C(Sphere 2, CompiledSpace pin rows) :=
  (CellAttachment.skeleton (CellAttachment.ballAttachers (compileRows pin rows))).comp
    (includeSphere pin)

theorem markedSphere_embedding (pin : V) (rows : R → List (SignedLetter V)) :
    IsEmbedding (markedSphere pin rows) :=
  (CellAttachment.skeleton_isClosedEmbedding_ball (compileRows pin rows)).isEmbedding.comp
    (includeSphere_embedding pin)

def fourCells (pin : V) (rows : R → List (SignedLetter V)) :=
  CellAttachment.CertifiedFourCells.attachFourCells (compileRows pin rows)

/-- The marked sphere is kept exact. A simultaneous extension is equivalent
to finding one map on the wedge that nullhomotopes every compiled row. -/
theorem marked_extension_iff (pin : V) (rows : R → List (SignedLetter V)) :
    (∃ f : C(CompiledSpace pin rows, Sphere 2), f.comp (markedSphere pin rows) = .id _) ↔
      ∃ g : C(Wedge V, Sphere 2), g.comp (includeSphere pin) = .id _ ∧
        ∀ r, (g.comp (compileRows pin rows r)).Nullhomotopic :=
  CellAttachment.marked_ball_extension_iff (compileRows pin rows) (includeSphere pin) (.id _)

end SphereWord
