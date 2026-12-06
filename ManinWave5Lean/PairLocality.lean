import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Combinatorics.SimpleGraph.Sum
import Mathlib.Logic.Equiv.Set

namespace Manin.PairLocality

open SimpleGraph
open scoped ENat

variable {V : Type*} (G : SimpleGraph V)

def closedBall (x : V) (r : ℕ) : Set V := {v | G.edist x v ≤ r}

abbrev neighborhood (x y : V) (r : ℕ) : Set V :=
  closedBall G x r ∪ closedBall G y r

theorem closedBall_center (x : V) (r : ℕ) : x ∈ closedBall G x r := by
  simp [closedBall]

theorem no_cross_edge {x y a b : V} {r : ℕ}
    (hfar : ((2 * r + 1 : ℕ) : ℕ∞) < G.edist x y)
    (ha : a ∈ closedBall G x r) (hb : b ∈ closedBall G y r) :
    ¬ G.Adj a b := by
  intro edge
  have hae : G.edist x a ≤ r := ha
  have hbe : G.edist b y ≤ r := by simpa only [closedBall, Set.mem_ofPred_eq, G.edist_comm (u := y) (v := b)] using hb
  have hE : G.edist a b ≤ 1 := (G.edist_eq_one_iff_adj.mpr edge).le
  have pathBound := G.edist_triangle (u := x) (v := a) (w := y)
  have pathBound' := G.edist_triangle (u := a) (v := b) (w := y)
  apply (not_le_of_gt hfar)
  calc
    G.edist x y ≤ G.edist x a + (G.edist a b + G.edist b y) :=
      pathBound.trans (add_le_add (le_refl (G.edist x a)) pathBound')
    _ ≤ (r : ℕ∞) + (1 + (r : ℕ∞)) := add_le_add hae (add_le_add hE hbe)
    _ = ((2 * r + 1 : ℕ) : ℕ∞) := by
      norm_cast
      omega

theorem disjoint_balls {x y : V} {r : ℕ}
    (hfar : ((2 * r + 1 : ℕ) : ℕ∞) < G.edist x y) :
    Disjoint (closedBall G x r) (closedBall G y r) := by
  rw [Set.disjoint_left]
  intro a ha hb
  have hae : G.edist x a ≤ r := ha
  have hbe : G.edist a y ≤ r := by simpa only [closedBall, Set.mem_ofPred_eq, G.edist_comm (u := y) (v := a)] using hb
  apply (not_le_of_gt hfar)
  calc
    G.edist x y ≤ G.edist x a + G.edist a y := G.edist_triangle
    _ ≤ (r : ℕ∞) + (r : ℕ∞) := add_le_add hae hbe
    _ ≤ ((2 * r + 1 : ℕ) : ℕ∞) := by
      norm_cast
      omega

/-- The separated induced neighborhood really is the graph sum, including
absence of cross edges. The bound matches PaperLib's Gaifman
SeparatedSplit.separatedSubsets_gaifmanTupleBall_gaifmanBall. -/
noncomputable def neighborhoodSum (x y : V) (r : ℕ)
    (hfar : ((2 * r + 1 : ℕ) : ℕ∞) < G.edist x y) :
    G.induce (neighborhood G x y r) ≃g
      (G.induce (closedBall G x r)).sum (G.induce (closedBall G y r)) := by
  classical
  let hd := disjoint_balls G hfar
  refine ⟨Equiv.Set.union hd, ?_⟩
  intro u v
  rcases u with ⟨u, hu | hu⟩ <;> rcases v with ⟨v, hv | hv⟩
  · rw [Equiv.Set.union_apply_left hd hu, Equiv.Set.union_apply_left hd hv]
    rfl
  · rw [Equiv.Set.union_apply_left hd hu, Equiv.Set.union_apply_right hd hv]
    simpa using (iff_false_intro (no_cross_edge G hfar hu hv)).symm
  · rw [Equiv.Set.union_apply_right hd hu, Equiv.Set.union_apply_left hd hv]
    have h := fun edge : G.Adj u v => no_cross_edge G hfar hv hu edge.symm
    simpa using (iff_false_intro h).symm
  · rw [Equiv.Set.union_apply_right hd hu, Equiv.Set.union_apply_right hd hv]
    rfl

def firstMark (x y : V) (r : ℕ) : neighborhood G x y r :=
  ⟨x, Or.inl (closedBall_center G x r)⟩

def secondMark (x y : V) (r : ℕ) : neighborhood G x y r :=
  ⟨y, Or.inr (closedBall_center G y r)⟩

/-- The repaired gluing claim preserves both named centers, the invariant
required by same-ambient-structure Gaifman locality. -/
theorem marked_neighborhood_iso {x y x' y' : V} {r : ℕ}
    (hfar : ((2 * r + 1 : ℕ) : ℕ∞) < G.edist x y)
    (hfar' : ((2 * r + 1 : ℕ) : ℕ∞) < G.edist x' y')
    (f : G.induce (closedBall G x r) ≃g G.induce (closedBall G x' r))
    (g : G.induce (closedBall G y r) ≃g G.induce (closedBall G y' r))
    (hf : (f ⟨x, closedBall_center G x r⟩).val = x')
    (hg : (g ⟨y, closedBall_center G y r⟩).val = y') :
    ∃ iso : G.induce (neighborhood G x y r) ≃g G.induce (neighborhood G x' y' r),
      iso (firstMark G x y r) = firstMark G x' y' r ∧
      iso (secondMark G x y r) = secondMark G x' y' r := by
  classical
  let e := neighborhoodSum G x y r hfar
  let e' := neighborhoodSum G x' y' r hfar'
  refine ⟨e'.symm.comp ((f.sumCongr g).comp e), ?_, ?_⟩
  · apply e'.injective
    change e' (e'.symm ((f.sumCongr g) (e (firstMark G x y r)))) = _
    rw [e'.apply_symm_apply]
    change (f.sumCongr g) ((Equiv.Set.union (disjoint_balls G hfar)) _)
      = (Equiv.Set.union (disjoint_balls G hfar')) _
    rw [Equiv.Set.union_apply_left _ (closedBall_center G x r),
      Equiv.Set.union_apply_left _ (closedBall_center G x' r)]
    exact congrArg Sum.inl (Subtype.ext hf)
  · apply e'.injective
    change e' (e'.symm ((f.sumCongr g) (e (secondMark G x y r)))) = _
    rw [e'.apply_symm_apply]
    change (f.sumCongr g) ((Equiv.Set.union (disjoint_balls G hfar)) _)
      = (Equiv.Set.union (disjoint_balls G hfar')) _
    rw [Equiv.Set.union_apply_right _ (closedBall_center G y r),
      Equiv.Set.union_apply_right _ (closedBall_center G y' r)]
    exact congrArg Sum.inr (Subtype.ext hg)

end Manin.PairLocality
