import UsedAxes
import TileEnumerationSound

open scoped symmDiff

namespace EightBridge

open CoreTileLean (distance xor)
open CoreTileLean.Enumeration (Prefix lengthBound front)

private theorem axis_set_xor (x y : BitVec 8) : CubeModel.row (x ^^^ y) = CubeModel.row x ∆ CubeModel.row y := by
  ext i
  simp only [CubeModel.mem_row, BitVec.getLsbD_xor, Finset.mem_symmDiff]
  cases x.getLsbD i.val <;> cases y.getLsbD i.val <;> decide

private theorem axis_set_unused (used diff : BitVec 8) :
    CubeModel.row (255 &&& ~~~(used ||| diff)) = Finset.univ \ (CubeModel.row used ∪ CubeModel.row diff) := by
  ext i
  simp only [CubeModel.mem_row, BitVec.getLsbD_and, BitVec.getLsbD_not, BitVec.getLsbD_or,
    Finset.mem_sdiff, Finset.mem_union, Finset.mem_univ, true_and]
  have ones : ∀ i : Fin 8, (255 : BitVec 8).getLsbD i.val = true := by decide
  simp only [ones, i.isLt, decide_true, Bool.true_and]
  cases used.getLsbD i.val <;> cases diff.getLsbD i.val <;> decide

private theorem card_distance (w : BitVec 8) : distance 0 w = (CubeModel.row w).card := by
  have table : ∀ i : Fin 256, distance 0 ⟨i⟩ = (CubeModel.row (⟨i⟩ : BitVec 8)).card := by decide +kernel
  exact table w.toFin

theorem geometric_length_bound {G : BitVec 8 → Prop} (s : Prefix) {remaining total : Nat}
    {mid : Finset (Fin 8)}
    (path : UsedTrail G (front s.left) (front s.right) remaining mid)
    (axes : CubeModel.row s.used ∪ mid = Finset.univ)
    (length : s.left.length + s.right.length - 2 + remaining = total) (minimum : 12 ≤ total) :
    lengthBound s ≤ total := by
  have lower := path.lower_of_missing axes
  unfold lengthBound
  dsimp only
  rw [card_distance, card_distance, axis_set_unused]
  unfold CoreTileLean.xor
  rw [axis_set_xor]
  change (CubeModel.row (front s.left) ∆ CubeModel.row (front s.right)).card + _ ≤ remaining at lower
  exact max_le minimum (by omega)

theorem CenterObstruction.prefix_length_bound {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    (s : Prefix) {first mid last : Finset (Fin 8)} {r m t : Nat}
    (before : UsedTrail G 4 (front s.left) r first)
    (between : UsedTrail G (front s.left) (front s.right) m mid)
    (after : UsedTrail G (front s.right) 11 t last)
    (used : CubeModel.row s.used = first ∪ last) (size : s.left.length + s.right.length = r+t+2)
    (total : r+m+t = n) : lengthBound s ≤ n := by
  apply geometric_length_bound s between _ (by omega) h.length
  rw [used]
  have use := h.uses_every_axis ((before.append between).append after)
  calc
    (first ∪ last) ∪ mid = (first ∪ mid) ∪ last := by ac_rfl
    _ = Finset.univ := use

end EightBridge
