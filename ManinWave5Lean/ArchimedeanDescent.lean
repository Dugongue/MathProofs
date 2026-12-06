import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Maps.Basic

open Set

namespace ManinWave5.Descent

variable {B : Type*} {A : Type*} [TopologicalSpace A]
variable {Test : Type*} {Twist : Test → Type*}

/-- A tuple consists of its finite-place coordinates and its real coordinate.
For each test one twist must lift all coordinates at once. -/
def survives (finiteImage : (i : Test) → Twist i → Set B)
    (realImage : (i : Test) → Twist i → Set A) : Set (B × A) :=
  {x | ∀ i, ∃ j, x.1 ∈ finiteImage i j ∧ x.2 ∈ realImage i j}

def modified (x : B × A) : B × ConnectedComponents A :=
  (x.1, ConnectedComponents.mk x.2)

theorem compact_open_cover_has_clopen_image [T2Space A] {W : Type*}
    [TopologicalSpace W] [CompactSpace W] {f : W → A}
    (hc : Continuous f) (ho : IsOpenMap f) : IsClopen (range f) :=
  ⟨(isCompact_range hc).isClosed, ho.isOpen_range⟩

variable {finiteImage : (i : Test) → Twist i → Set B}
variable {realImage : (i : Test) → Twist i → Set A}

/-- The same global twist works after replacing the real coordinate
by any point in its connected component. -/
theorem survives_on_real_component
    (hclopen : ∀ i j, IsClopen (realImage i j))
    {x : B × A} (hx : x ∈ survives finiteImage realImage)
    {a : A} (ha : a ∈ connectedComponent x.2) :
    (x.1, a) ∈ survives finiteImage realImage := by
  intro i
  obtain ⟨j, hjf, hjr⟩ := hx i
  exact ⟨j, hjf, (hclopen i j).connectedComponent_subset hjr ha⟩

theorem survives_eq_pullback_of_modified
    (hclopen : ∀ i j, IsClopen (realImage i j)) :
    survives finiteImage realImage =
      modified ⁻¹' (modified '' survives finiteImage realImage) := by
  ext x
  constructor
  · intro hx
    exact ⟨x, hx, rfl⟩
  · rintro ⟨y, hy, heq⟩
    have hf : y.1 = x.1 := congrArg (fun z : B × ConnectedComponents A => z.1) heq
    have hr : x.2 ∈ connectedComponent y.2 :=
      ConnectedComponents.coe_eq_coe'.mp (congrArg Prod.snd heq).symm
    have h := survives_on_real_component hclopen hy hr
    rwa [hf, Prod.eta] at h

/-- A singleton descent set on modified tuples pulls back to a full real
component at the specified finite tuple. -/
theorem survives_of_modified_singleton
    (hclopen : ∀ i j, IsClopen (realImage i j)) (p : B × A)
    (hp : modified '' survives finiteImage realImage = {modified p}) :
    survives finiteImage realImage = {x | x.1 = p.1 ∧ x.2 ∈ connectedComponent p.2} := by
  rw [survives_eq_pullback_of_modified hclopen, hp]
  ext x
  change modified x ∈ ({modified p} : Set (B × ConnectedComponents A)) ↔ _
  rw [mem_singleton_iff]
  exact Prod.mk_inj.trans (and_congr_right fun _ => ConnectedComponents.coe_eq_coe')

/-- If a known survivor has a nontrivial real component, full descent cannot
be the singleton consisting of that survivor. -/
theorem survives_ne_raw_singleton
    (hclopen : ∀ i j, IsClopen (realImage i j))
    {p : B × A} (hp : p ∈ survives finiteImage realImage)
    {a : A} (ha : a ∈ connectedComponent p.2) (hne : a ≠ p.2) :
    survives finiteImage realImage ≠ {p} := by
  intro hs
  have hv := survives_on_real_component hclopen hp ha
  rw [hs, mem_singleton_iff] at hv
  exact hne (congrArg Prod.snd hv)

end ManinWave5.Descent

