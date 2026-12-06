import IndependentFill
import RouteTransfer

open scoped symmDiff

namespace EightBridge

open EightGeometry

def sevenCenters : List (BitVec 8) := [4,11,52,59,84,91,100,107,112,115,117,118,121,122,124,127]

def SevenFacet (G : BitVec 8 → Prop) (x : BitVec 8) : Prop := G x ∧ x.toNat < 128

private instance decidableOdd8 (x : Finset (Fin 8)) : Decidable (odd x) :=
  inferInstanceAs (Decidable (x.card % 2 = 1))

private def sevenAxis (i : Fin 7) : Fin 8 := ⟨i.val, i.isLt.trans (by decide)⟩

set_option maxRecDepth 30000

theorem seven_projected_class_lifts {G : BitVec 8 → Prop} (independent : IndependentOpposite G)
    (centers : ∀ z, z.toNat < 128 → odd (CubeModel.row z) → (G z ↔ sevenCenters.contains z = true)) :
    Reach (SevenFacet G) 0 3 ∧ ¬ CubeModel.Short (SevenFacet G) 0 3 := by
  classical
  have everyEven {z : BitVec 8} (inFacet : z.toNat < 128) (even : ¬ odd (CubeModel.row z))
      (ne116 : z ≠ 116) (ne123 : z ≠ 123) : G z := by
    by_contra no
    have small (i : Fin 7) : (flip z (sevenAxis i)).toNat < 128 := by
      have tab : ∀ (x : Fin 256) (i : Fin 7), x.val < 128 →
          (flip ⟨x⟩ (sevenAxis i)).toNat < 128 := by decide +kernel
      exact tab z.toFin i inFacet
    have all : ∀ i : Fin 7, sevenCenters.contains (flip z (sevenAxis i)) = true := by
      intro i
      let j := sevenAxis i
      have par : odd (CubeModel.row (flip z j)) := by
        change odd (CubeModel.row (CubeModel.flip z j))
        rw [CubeModel.row_flip, odd_flip]
        exact even
      exact (centers _ (small i) par).mp (independent _ _ no)
    have only : ∀ x : Fin 256, x.val < 128 →
        (CubeModel.row (⟨x⟩ : BitVec 8)).card % 2 ≠ 1 →
        (∀ i : Fin 7, sevenCenters.contains (flip ⟨x⟩ (sevenAxis i)) = true) →
        (⟨x⟩ : BitVec 8) = 116 ∨ (⟨x⟩ : BitVec 8) = 123 := by decide +kernel
    exact (only z.toFin inFacet even all).elim ne116 ne123
  let path : List (BitVec 8) := [4,20,52,53,117,119,115,99,107,75,11]
  have pathSpec : ∀ z ∈ path, z.toNat < 128 ∧ z ≠ 116 ∧ z ≠ 123 ∧
      ((CubeModel.row z).card % 2 = 1 → sevenCenters.contains z = true) := by
    intro z hz
    simp only [path,List.mem_cons,List.mem_nil_iff,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  have all (z : BitVec 8) (hz : z ∈ path) : SevenFacet G z := by
    obtain ⟨small,a,b,red⟩ := pathSpec z hz
    refine ⟨?_, small⟩
    by_cases o : odd (CubeModel.row z)
    · exact (centers z small o).mpr (red o)
    · exact everyEven small o a b
  have a : SevenFacet G 0 := ⟨everyEven (by decide) (by decide) (by decide) (by decide), by decide⟩
  have b : SevenFacet G 3 := ⟨everyEven (by decide) (by decide) (by decide) (by decide), by decide⟩
  have walk := (trail_of_chain a b all (by decide : CoreTileLean.chain 0 path 3 = true)).reach
  refine ⟨walk,?_⟩
  intro short
  have ab : (0 : Fin 8) ≠ 1 := by decide
  have diff : CubeModel.row (0 : BitVec 8) ∆ CubeModel.row (3 : BitVec 8) = {0,1} := by decide
  rcases shape_of_short ab diff short with one | two | ⟨i,ine,jne,one,two,_⟩
  · exact (by decide : sevenCenters.contains 1 ≠ true) ((centers 1 one.2 (by decide)).mp one.1)
  · exact (by decide : sevenCenters.contains 2 ≠ true) ((centers 2 two.2 (by decide)).mp two.1)
  · have helper : ∀ i : Fin 8, i ≠ 0 → i ≠ 1 → (flip 0 i).toNat < 128 →
        ¬ ((sevenCenters.contains (flip 0 i) = true) ∧ (sevenCenters.contains (flip 3 i) = true)) := by decide
    have odd0 : ∀ i : Fin 8, (CubeModel.row (flip 0 i)).card % 2 = 1 := by decide
    have odd3 : ∀ i : Fin 8, (CubeModel.row (flip 3 i)).card % 2 = 1 := by decide
    exact helper i ine jne one.2 ⟨(centers _ one.2 (odd0 i)).mp one.1,(centers _ two.2 (odd3 i)).mp two.1⟩

end EightBridge
