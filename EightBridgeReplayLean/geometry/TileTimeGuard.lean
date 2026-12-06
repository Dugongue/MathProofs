import TileCaseThree
import TileEnumerationSound

namespace EightGeometry

open EightBridge (CenterObstruction)
open CoreTileLean (distance)
open CoreTileLean.Enumeration (timeOK)

theorem time_ok_of_pole_time {d time bound : Nat} (bounds : PoleTime d time) (le : bound ≤ time) :
    timeOK d bound = true := by
  by_cases dz : d = 0
  · have q := (le.trans (bounds.1 dz))
    simp [timeOK,dz,q]
  by_cases ds : d = 1
  · have q := (le.trans (bounds.2.1 ds))
    simp [timeOK,dz,ds,q]
  by_cases dt : d = 2
  · have q := (le.trans (bounds.2.2 dt))
    simp [timeOK,dz,ds,dt,q]
  simp [timeOK,dz,ds,dt]

theorem case_three_row_time_ok {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (radius : ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {i j k : Nat} {x : Vertex} (lo : 1 ≤ i) (hi : i < M) (atX : r[i]? = some x)
    (lj : j ≤ i) (rk : k ≤ M - i) :
    (HighCount x ≠ 3 ∨
      (((x &&& BitVec.ofNat 8 (2^e.val)) == 0 || timeOK (distance (LowWord x) 4) j) &&
       ((x &&& BitVec.ofNat 8 (2^f.val)) == 0 || timeOK (distance (LowWord x) 11) k)) = true) := by
  by_cases rank : HighCount x = 3
  · right
    obtain ⟨l,r⟩ := case_three_row_time h good lift P radius lo hi atX rank
    apply Bool.and_eq_true_iff.mpr
    constructor
    · by_cases off : x &&& BitVec.ofNat 8 (2^e.val) = 0
      · simp [off]
      · exact Bool.or_eq_true_iff.mpr (.inr (time_ok_of_pole_time (l off) lj))
    · by_cases off : x &&& BitVec.ofNat 8 (2^f.val) = 0
      · simp [off]
      · exact Bool.or_eq_true_iff.mpr (.inr (time_ok_of_pole_time (r off) rk))
  · exact .inl rank

end EightGeometry
