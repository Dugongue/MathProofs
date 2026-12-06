import BridgeCube
import ProperWitness

namespace EightBridge

theorem obstruction_nine : FaceMinimalObstruction 9 := by
  obtain ⟨red, blue, proper, bad⟩ := ObstructionNine.nine_face_minimal
  exact ⟨ObstructionNine.red, red,
    fun x y hx hy d i hi => by simpa only [ObstructionNine.blue] using blue x y hx hy d i hi,
    fun a s h => by
      simpa only [BridgeGood, ObstructionNine.BridgeGood, ObstructionNine.blue] using proper a s h,
    Or.inr (by simpa only [BridgeGood, ObstructionNine.BridgeGood, ObstructionNine.blue] using bad)⟩

def MinimumAboveSeven : Prop :=
  FaceMinimalObstruction 9 ∧ ∀ n, 7 < n → FaceMinimalObstruction n → 9 ≤ n

theorem minimum_nine_iff_eight_excluded :
    MinimumAboveSeven ↔ ¬ FaceMinimalObstruction 8 := by
  constructor
  · intro h eight
    have := h.2 8 (by decide) eight
    omega
  · intro h
    refine ⟨obstruction_nine, ?_⟩
    intro n hn obstruction
    by_contra bound
    have eq : n = 8 := by omega
    exact h (eq ▸ obstruction)

end EightBridge
