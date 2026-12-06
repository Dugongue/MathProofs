import CenterInput
import ArrayRoute

namespace EightBridge

open EightGeometry

theorem CenterObstruction.segment_minimal {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {x y : BitVec 8} {a b c k : Nat} (fore : Trail (Edge G) 4 x a)
    (aft : Trail (Edge G) y 11 c) (len : n = a+b+c)
    (shorter : Trail (Edge G) x y k) : b ≤ k := by
  have start : Edge G 0 4 := ⟨⟨2, by decide⟩,(h.core.left 2).1,h.core.p.1⟩
  have stop : Edge G 11 3 := ⟨⟨3, by decide⟩,h.core.q.1,(h.core.right 3).1⟩
  have route := ((((Trail.single start).append fore).append shorter).append aft).step stop
  have lower := h.minimum _ _ _ (bad_iff.mpr ⟨h.original.distTwo,h.original.path,h.original.notShort⟩) route
  omega

theorem CenterObstruction.segment_two_apart {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {x y : BitVec 8} {a b c : Nat} (fore : Trail (Edge G) 4 x a)
    (mid : Trail (Edge G) x y b) (aft : Trail (Edge G) y 11 c)
    (len : n = a+b+c) (two : CubeModel.dist x y = 2) : b ≤ 4 := by
  by_contra! long
  have no : ¬ CubeModel.Short G x y := by
    intro yes
    obtain ⟨k,small,path⟩ := tooShort_of_short two yes
    have lower := h.segment_minimal fore aft len path
    omega
  have bound := h.minimum _ _ _ (bad_iff.mpr ⟨two,mid.reach,no⟩) mid
  omega

theorem CenterObstruction.index_bounds {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {r : Array (BitVec 8)} (path : ArrayRoute G 0 4 11 n r) {i j : Nat} {x y : BitVec 8}
    (hi : r[i]? = some x) (hj : r[j]? = some y) (order : i ≤ j) :
    (x = y → i = j) ∧ (CoreTileLean.adj x y = true → j - i ≤ 1) ∧
      (CubeModel.dist x y = 2 → j - i ≤ 4) := by
  have member : ∀ a z, r[a]? = some z → G z := fun a z m => (path.selected a z m).1
  have lastBound := (Array.getElem?_eq_some_iff.mp hj).1
  rw [path.size] at lastBound
  have jn : j ≤ n := by omega
  have fore : Trail (Edge G) 4 x i := by
    simpa using trail_of_array_segment member path.edges path.first hi (Nat.zero_le _)
  have mid := trail_of_array_segment member path.edges hi hj order
  have aft := trail_of_array_segment member path.edges hj path.last jn
  have len : n = i + (j-i) + (n-j) := by omega
  refine ⟨?_,?_,?_⟩
  · rintro rfl
    have min := h.segment_minimal fore aft len (Trail.refl : Trail (Edge G) x x 0)
    omega
  · intro adj
    have step : Edge G x y := ⟨unit_of_adj adj, member _ _ hi, member _ _ hj⟩
    exact h.segment_minimal fore aft len (Trail.single step)
  · exact fun two => h.segment_two_apart fore mid aft len two

end EightBridge
