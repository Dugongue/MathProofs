import Mathproof.Computability.EngineCoverage
import Mathlib.Topology.Compactness.Compact
import Mathlib.Data.Finset.Union

/-! Finite decision trees over arbitrary families of clopen observations. -/

namespace EngineCoverage
open Set

variable {Q X A : Type} [TopologicalSpace X]

/-- A finite subfamily of observations excludes every invalid world at once. -/
theorem finiteTest {S : Set X} (hs : IsCompact S)
    (read : Q → X → Bool) (bits : ∀ q b, IsOpen {y | read q y = b})
    (U : Set X) (hu : IsOpen U) (x : X)
    (h : ∀ y ∈ S, (∀ q, read q x = read q y) → y ∈ U) :
    ∃ F : Finset Q, ∀ y ∈ S, (∀ q ∈ F, read q x = read q y) → y ∈ U := by
  classical
  let V := fun q => {y | read q x ≠ read q y}
  have ho : ∀ q, IsOpen (V q) := by
    intro q
    have e : V q = {y | read q y = !(read q x)} := by
      ext y
      simp only [V, mem_ofPred_eq]
      cases read q x <;> cases read q y <;> simp
    rw [e]
    exact bits _ _
  have cover : S ∩ Uᶜ ⊆ ⋃ q, V q := by
    intro y hy
    by_contra hn
    exact hy.2 (h y hy.1 (fun q => by
      by_contra hq
      exact hn (mem_iUnion.mpr ⟨q, hq⟩)))
  obtain ⟨F, hf⟩ := (hs.inter_right hu.isClosed_compl).elim_finite_subcover V ho cover
  refine ⟨F, fun y hy e => ?_⟩
  by_contra bad
  obtain ⟨q, hq, hn⟩ := mem_iUnion₂.mp (hf ⟨hy, bad⟩)
  exact hn (e q hq)

/-- Even with infinitely many possible questions, one fixed finite list suffices
when every observational class has a common answer with open validity region. -/
theorem compactCoverage [Nonempty A] {S : Set X} (hs : IsCompact S)
    (read : Q → X → Bool) (bits : ∀ q b, IsOpen {y | read q y = b})
    (cost : Q → Nat) (good : X → A → Prop) (ho : ∀ a, IsOpen {y | good y a}) :
    (∃ b, EngineCoverage.Feasible read cost good (· ∈ S) b) ↔
    (∀ x ∈ S, ∃ a, ∀ y ∈ S, (∀ q, read q x = read q y) → good y a) := by
  classical
  constructor
  · rintro ⟨b, hb⟩ x _
    obtain ⟨t, _, ht⟩ := (exactBudget read cost good (· ∈ S) b).mp hb
    refine ⟨t.run read x, fun y hy he => ?_⟩
    rw [indistinguishable read x y he t]
    exact ht y hy
  intro h
  have localTest : ∀ x : S, ∃ F : Finset Q, ∃ a,
      ∀ y ∈ S, (∀ q ∈ F, read q x = read q y) → good y a := by
    intro x
    obtain ⟨a, ha⟩ := h x x.property
    obtain ⟨F, hf⟩ := finiteTest hs read bits _ (ho a) x ha
    exact ⟨F, a, hf⟩
  choose F a ha using localTest
  let V := fun x : S => ⋂ q ∈ F x, {y | read q y = read q x}
  have hv : ∀ x, IsOpen (V x) :=
    fun x => isOpen_biInter_finset (fun q _ => bits q (read q x))
  have hc : S ⊆ ⋃ x, V x := by
    intro y hy
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, mem_iInter₂.mpr (fun _ _ => rfl)⟩
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover V hv hc
  refine ⟨_, scan read cost good (· ∈ S) (t.biUnion F).toList ?_⟩
  intro y hy
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (ht hy)
  refine ⟨a x, fun z hz e => ha x z hz ?_⟩
  intro q hq
  have eq : read q y = read q x := mem_iInter₂.mp hxy q hq
  exact eq.symm.trans (e q (Finset.mem_toList.mpr (Finset.mem_biUnion.mpr ⟨x, hx, hq⟩)))

end EngineCoverage
