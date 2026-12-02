import Lean

namespace ProductPersistence

/- The exponents of the even generators are a,b. The three odd generators
   have exponents i,j,k in {0,1}. -/
def suDegree (a b i j k : Nat) : Nat :=
  4*a + 6*b + 7*i + 9*j + 11*k

theorem suDegree7 (a b i j k : Nat) (hi : i ≤ 1) (hj : j ≤ 1) (hk : k ≤ 1) :
    suDegree a b i j k = 7 ↔ a = 0 ∧ b = 0 ∧ i = 1 ∧ j = 0 ∧ k = 0 := by
  obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
  all_goals obtain rfl | rfl : j = 0 ∨ j = 1 := by omega
  all_goals obtain rfl | rfl : k = 0 ∨ k = 1 := by omega
  all_goals simp [suDegree]
  all_goals omega

theorem suDegree9 (a b i j k : Nat) (hi : i ≤ 1) (hj : j ≤ 1) (hk : k ≤ 1) :
    suDegree a b i j k = 9 ↔ a = 0 ∧ b = 0 ∧ i = 0 ∧ j = 1 ∧ k = 0 := by
  obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
  all_goals obtain rfl | rfl : j = 0 ∨ j = 1 := by omega
  all_goals obtain rfl | rfl : k = 0 ∨ k = 1 := by omega
  all_goals simp [suDegree]
  all_goals omega

theorem suDegree12 (a b i j k : Nat) (hi : i ≤ 1) (hj : j ≤ 1) (hk : k ≤ 1) :
    suDegree a b i j k = 12 ↔
      i = 0 ∧ j = 0 ∧ k = 0 ∧
        ((a = 3 ∧ b = 0) ∨ (a = 0 ∧ b = 2)) := by
  obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
  all_goals obtain rfl | rfl : j = 0 ∨ j = 1 := by omega
  all_goals obtain rfl | rfl : k = 0 ∨ k = 1 := by omega
  all_goals simp [suDegree]
  all_goals omega

theorem suDegree13 (a b i j k : Nat) (hi : i ≤ 1) (hj : j ≤ 1) (hk : k ≤ 1) :
    suDegree a b i j k = 13 ↔
      k = 0 ∧
        ((a = 1 ∧ b = 0 ∧ i = 0 ∧ j = 1) ∨
         (a = 0 ∧ b = 1 ∧ i = 1 ∧ j = 0)) := by
  obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
  all_goals obtain rfl | rfl : j = 0 ∨ j = 1 := by omega
  all_goals obtain rfl | rfl : k = 0 ∨ k = 1 := by omega
  all_goals simp [suDegree]
  all_goals omega

theorem suDegree14 (a b i j k : Nat) (hi : i ≤ 1) (hj : j ≤ 1) (hk : k ≤ 1) :
    suDegree a b i j k = 14 ↔ a = 2 ∧ b = 1 ∧ i = 0 ∧ j = 0 ∧ k = 0 := by
  obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
  all_goals obtain rfl | rfl : j = 0 ∨ j = 1 := by omega
  all_goals obtain rfl | rfl : k = 0 ∨ k = 1 := by omega
  all_goals simp [suDegree]
  all_goals omega

/- In degree 13 the ordered monomial basis is (xv,uy). The ordered
   degree 12 basis is (x^3,y^2) and the degree 14 basis is (x^2 y).
   The differential matrices below use du=x^2 and dv=xy. -/
def suBoundary (_ : Int × Int) : Int × Int := (0, 0)
def suDifferential (v : Int × Int) : Int := v.1 + v.2

theorem suMasseyCoordinates :
    suDifferential (1, -1) = 0 ∧ ∀ p, suBoundary p ≠ (1, -1) := by
  constructor
  · decide
  · intro p
    change (0, 0) ≠ (1, -1)
    decide

#print axioms suDegree7
#print axioms suDegree9
#print axioms suDegree12
#print axioms suDegree13
#print axioms suDegree14
#print axioms suMasseyCoordinates

end ProductPersistence
