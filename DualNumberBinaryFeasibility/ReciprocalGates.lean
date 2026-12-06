import Mathlib.Tactic

namespace DualCubeNine

def cube (x y z : ℤ × ℤ) : ℤ :=
  x.1*y.1*z.2 + x.1*y.2*z.1 + x.2*y.1*z.1

def reg (n : ℤ) : ℤ × ℤ := (n, 1)

theorem reader_iff (n w : ℤ) :
    (∃ f : ℤ × ℤ, cube f (reg n) (1,0) = 1 ∧
      cube f (reg n) (reg (-w)) = 0) ↔ n^2 ∣ w-n := by
  constructor
  · rintro ⟨⟨a,b⟩, h, k⟩
    simp [cube, reg] at h k
    refine ⟨-b, ?_⟩
    linear_combination k * (-1) + (n-w) * h
  · rintro ⟨k, hk⟩
    refine ⟨(1+n*k,-k), ?_, ?_⟩
    · simp [cube, reg]
      ring
    · simp [cube, reg]
      linear_combination -hk

theorem guarded_zero_impossible (n x : ℤ)
    (hd : n^2 ∣ x*(x-1)-n) (h0 : x ≠ 0) (h1 : x ≠ 1) : n ≠ 0 := by
  rintro rfl
  simp at hd
  rcases hd with h | h <;> omega

theorem reciprocal_square (n w : ℤ) :
    cube (reg (1+n)) (reg (1-n)) (reg w) = 1 ↔ 2*w = n^2 := by
  simp [cube, reg]
  constructor <;> intro h <;> nlinarith

theorem polarized_product {a b c u : ℚ} :
    (a+b)^2+c^2+u^2 = (c+u)^2+a^2+b^2 ↔ a*b=c*u := by
  constructor <;> intro h <;> nlinarith

theorem decode_product {a b c u : ℚ} (hu : u ≠ 0) :
    (a+b)^2+c^2+u^2 = (c+u)^2+a^2+b^2 ↔
    a/u*(b/u) = c/u := by
  rw [polarized_product]
  constructor <;> intro h
  · field_simp
    linear_combination h
  · field_simp at h
    linear_combination h

end DualCubeNine
