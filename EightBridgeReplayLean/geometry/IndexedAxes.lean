import LengthGuard
import ArrayRoute

open scoped symmDiff

namespace EightBridge

open EightGeometry

def axisMask (p : Array (BitVec 8)) (i : Nat) : Nat → BitVec 8
  | 0 => 0
  | k+1 => axisMask p i k ||| (p[i+k]?.getD 0 ^^^ p[i+k+1]?.getD 0)

theorem row_union (a b : BitVec 8) :
    CubeModel.row (a ||| b) = CubeModel.row a ∪ CubeModel.row b := by
  ext i
  simp [Bool.or_eq_true]

private theorem step_mask {x y : BitVec 8} {i : Fin 8} (h : y = flip x i) :
    CubeModel.row (x ^^^ y) = {i} := by
  have diff := show x ^^^ y = BitVec.ofNat 8 (2 ^ i.val) by
    rw [h]
    change x ^^^ (x ^^^ BitVec.ofNat 8 (2 ^ i.val)) = _
    rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]
  rw [diff]
  have tab : ∀ j : Fin 8, CubeModel.row (BitVec.ofNat 8 (2 ^ j.val)) = {j} := by decide
  exact tab i

theorem used_trail_of_array_segment {G : BitVec 8 → Prop} {p : Array (BitVec 8)}
    (member : ∀ (i : Nat) x, p[i]? = some x → G x)
    (edges : ∀ (i : Nat) x y, p[i]? = some x → p[i+1]? = some y → CoreTileLean.adj x y = true)
    {i k : Nat} {x y : BitVec 8} (start : p[i]? = some x) (stop : p[i+k]? = some y) :
    UsedTrail G x y k (CubeModel.row (axisMask p i k)) := by
  induction k generalizing y with
  | zero =>
    have hx : x = y := Option.some.inj (start.symm.trans stop)
    subst y
    change UsedTrail G x x 0 (CubeModel.row (0 : BitVec 8))
    have zero : CubeModel.row (0 : BitVec 8) = ∅ := by decide
    rw [zero]
    exact .refl
  | succ k ih =>
    cases atK : p[i+k]? with
    | none =>
      have lo := Array.getElem?_eq_none_iff.mp atK
      have hi := (Array.getElem?_eq_some_iff.mp stop).1
      omega
    | some z =>
      have link : EightGeometry.Unit z y := unit_of_adj (edges _ _ _ atK stop)
      obtain ⟨a, endForm⟩ := link
      have axis : CubeModel.row (z ^^^ y) = {a} := step_mask endForm
      have stop' : p[i+k+1]? = some y := by simpa [Nat.add_assoc] using stop
      simp only [axisMask,atK,stop',Option.getD_some,row_union,axis]
      have result := (ih atK).step a (member _ _ atK) (endForm ▸ member _ _ stop)
      rw [← endForm] at result
      simpa [Finset.union_singleton] using result

end EightBridge
