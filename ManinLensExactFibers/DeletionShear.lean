import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Data.Set.Basic

namespace GuardedMappingSpaces

variable {ι G H : Type*} [Group G] [Group H]

/-- Values for each private pair that satisfy the guard and any retained row. -/
def Guarded (p : G →* H) (E : Set ι) :=
  { x : ι → G × G //
      (∀ i, p ((x i).1 * (x i).2) = 1) ∧
      (∀ i, i ∈ E → p (x i).1 = 1) }

/-- Independent guard values and optional row values. -/
def Separated (p : G →* H) (E : Set ι) :=
  { x : ι → G × G //
      (∀ i, p (x i).2 = 1) ∧ (∀ i, i ∈ E → p (x i).1 = 1) }

/-- A simultaneous shear that separates the guards from the optional rows. -/
def separate (p : G →* H) (E : Set ι) : Guarded p E ≃ Separated p E where
  toFun x := ⟨fun i => ((x.1 i).1, (x.1 i).1 * (x.1 i).2), x.2⟩
  invFun y := ⟨fun i => ((y.1 i).1, (y.1 i).1⁻¹ * (y.1 i).2),
    ⟨fun i => by simpa [← mul_assoc] using y.2.1 i, y.2.2⟩⟩
  left_inv x := by
    apply Subtype.ext
    funext i
    simp [← mul_assoc]
  right_inv y := by
    apply Subtype.ext
    funext i
    simp [← mul_assoc]

def guardedRestrict (p : G →* H) {E D : Set ι} (h : D ⊆ E) :
    Guarded p E → Guarded p D :=
  fun x => ⟨x.1, x.2.1, fun i hi => x.2.2 i (h hi)⟩

def separatedRestrict (p : G →* H) {E D : Set ι} (h : D ⊆ E) :
    Separated p E → Separated p D :=
  fun x => ⟨x.1, x.2.1, fun i hi => x.2.2 i (h hi)⟩

theorem separate_natural (p : G →* H) {E D : Set ι} (h : D ⊆ E)
    (x : Guarded p E) :
    separate p D (guardedRestrict p h x) = separatedRestrict p h (separate p E x) := by
  rfl

end GuardedMappingSpaces
