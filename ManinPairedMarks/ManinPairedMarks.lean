import Mathproof.ManinFixedMarks
import Mathlib.RingTheory.Coprime.Lemmas

/-!
# Equal degrees at two distinct markings

The degree image for a single marking in section 2 of SharpSixRetractions
suggests the corresponding simultaneous question. For the smaller cone
an integral midpoint recovers the original degree spectrum, multiplied
by one plus the square of the half-distance. A half-integral midpoint
instead forces a factor of sixteen in the leading coordinate. The resulting
common degrees depend only on the distance, with no exceptional cases.
-/

namespace ManinBilinear.FixedMarks

open FixedImage

variable (G : Program)

def paired (j k d : ℤ) :=
  ∃ x : Ambient G, system G x x = 0 ∧ mark G j x = d ∧ mark G k x = d

private theorem coordinates {j k d : ℤ} (hjk : j ≠ k) (x : Ambient G)
    (h : system G x x = 0) (hj : mark G j x = d) (hk : mark G k x = d) :
    2*x.2.1 = (j+k)*x.1 ∧ 4*x.2.2.1 = (j+k)^2*x.1 ∧
      4*d = (4+(j-k)^2)*x.1 ∧ (16 : ℤ) ∣ (j+k)^4*x.1 := by
  rcases x with ⟨a,t,u,w,x⟩
  change equations G (a,t,u,w,x) (a,t,u,w,x) = 0 at h
  change (1+j^2)*a - 2*j*t + u = d at hj
  change (1+k^2)*a - 2*k*t + u = d at hk
  have e₁ : a*u - t*t = 0 := congrArg Prod.fst h
  have e₂ : a*w - u*u = 0 := congrArg (fun q : Out G => q.2.1) h
  have ht : 2*t = (j+k)*a := by
    have he : (j-k)*(2*t-(j+k)*a) = 0 := by linear_combination hk - hj
    exact sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left (sub_ne_zero.mpr hjk))
  have hu : 4*u = (j+k)^2*a := by
    by_cases ha : a = 0
    · subst a
      have : u = 0 := by simpa using e₂
      simp [this]
    · have he : a*(4*u-(j+k)^2*a) = 0 := by
        linear_combination 4*e₁ + (2*t+(j+k)*a)*ht
      exact sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left ha)
  have hd : 4*d = (4+(j-k)^2)*a := by
    linear_combination -4*hj - 4*j*ht + hu
  refine ⟨ht,hu,hd,?_⟩
  change (16 : ℤ) ∣ (j+k)^4*a
  by_cases ha : a = 0
  · simp [ha]
  · have he : a*(16*w-(j+k)^4*a) = 0 := by
      linear_combination 16*e₂ + (4*u+(j+k)^2*a)*hu
    exact ⟨w,(sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left ha)).symm⟩

private theorem aligned {n : ℕ} {a : ℤ} (h : realizes G n a) :
    ∃ x : Space G, form G x x = (a^2,a*a,a*(a*n),0) := by
  by_cases hp : a = 1
  · subst a
    obtain ⟨x,hx⟩ := (unit_iff G n).mp h
    exact ⟨x,by simpa [v,output] using hx⟩
  by_cases hn : a = -1
  · subst a
    obtain ⟨y,hy,hm⟩ := h
    have h' : realizes G n 1 := ⟨-y,by simp [hy],by simp [hm]⟩
    obtain ⟨x,hx⟩ := (unit_iff G n).mp h'
    exact ⟨x,by simpa [v,output] using hx⟩
  by_cases hz : a = 0
  · subst a
    exact ⟨0,by simp; rfl⟩
  apply full
  rcases (show a ≤ -2 ∨ 2 ≤ a by omega) with ha | ha <;> nlinarith

theorem integral_midpoint (n : ℕ) (s d : ℤ) (hs : s ≠ 0) :
    paired G (n+s) (n-s) d ↔ ∃ a : ℤ, d = (1+s^2)*a ∧ realizes G n a := by
  constructor
  · rintro ⟨x,h,hj,hk⟩
    obtain ⟨ht,hu,hd,_⟩ := coordinates G (by omega : (n : ℤ)+s ≠ n-s) x h hj hk
    refine ⟨x.1,?_,x,h,?_⟩
    · apply mul_left_cancel₀ (by decide : (4 : ℤ) ≠ 0)
      linear_combination hd
    · change (1+(n:ℤ)^2)*x.1 - 2*n*x.2.1 + x.2.2.1 = x.1
      apply mul_left_cancel₀ (by decide : (4 : ℤ) ≠ 0)
      linear_combination -4*(n:ℤ)*ht + hu
  · rintro ⟨a,rfl,ha⟩
    obtain ⟨x,hx⟩ := aligned G ha
    refine ⟨(a,a*n,a*(n:ℤ)^2,a*(n:ℤ)^4,x),?_,?_,?_⟩
    · change equations G _ _ = _
      simp [equations,hx,sq]
      constructor <;> ring
    · change (1+((n:ℤ)+s)^2)*a - 2*(n+s)*(a*n) + a*(n:ℤ)^2 = _
      ring
    · change (1+((n:ℤ)-s)^2)*a - 2*(n-s)*(a*n) + a*(n:ℤ)^2 = _
      ring

theorem half_integral_midpoint (j k d : ℤ) (hodd : Odd (j+k)) :
    paired G j k d ↔ 4*(4+(j-k)^2) ∣ d := by
  obtain ⟨r,hr⟩ := hodd
  constructor
  · rintro ⟨x,h,hj,hk⟩
    obtain ⟨_,_,hd,hv⟩ := coordinates G (by omega : j ≠ k) x h hj hk
    have hc : IsCoprime (2 : ℤ) (j+k) := ⟨-r,1,by rw [hr]; ring⟩
    have hc' : IsCoprime (16 : ℤ) ((j+k)^4) := by
      rw [show (16 : ℤ) = 2^4 by decide]
      exact hc.pow
    obtain ⟨b,hb⟩ := hc'.dvd_of_dvd_mul_left hv
    refine ⟨b,?_⟩
    rw [hb] at hd
    apply mul_left_cancel₀ (by decide : (4 : ℤ) ≠ 0)
    linear_combination hd
  · rintro ⟨b,rfl⟩
    by_cases hb : b = 0
    · subst b
      exact ⟨0,by simp,by simp,by simp⟩
    have hpos : 2 ≤ (16*b)^2 := by
      rcases (show b ≤ -1 ∨ 1 ≤ b by omega) with h | h <;> nlinarith
    obtain ⟨x,hx⟩ := full G ((16*b)^2) hpos (16*b*(16*b),16*b*(8*b*(j+k)),0)
    refine ⟨(16*b,8*b*(j+k),4*b*(j+k)^2,b*(j+k)^4,x),?_,?_,?_⟩
    · change equations G _ _ = _
      simp [equations,hx,sq]
      constructor <;> ring
    · change (1+j^2)*(16*b) - 2*j*(8*b*(j+k)) + 4*b*(j+k)^2 = _
      ring
    · change (1+k^2)*(16*b) - 2*k*(8*b*(j+k)) + 4*b*(j+k)^2 = _
      ring

/-- For any nonzero fixed half-distance s, requesting degree 1+s² on
both marks simultaneously has exactly the prescribed difficulty. -/
theorem paired_spectrum {R : ℕ → Prop} (h : REPred R) :
    ∃ G : Program,
      (∀ n : ℕ, ∀ s d : ℤ, s ≠ 0 →
        (paired G (n+s) (n-s) d ↔
          ∃ a : ℤ, d = (1+s^2)*a ∧ ((a ≠ 1 ∧ a ≠ -1) ∨ R n))) ∧
      (∀ n : ℕ, ∀ s : ℤ, s ≠ 0 → (paired G (n+s) (n-s) (1+s^2) ↔ R n)) ∧
      ∀ j k d : ℤ, Odd (j+k) → (paired G j k d ↔ 4*(4+(j-k)^2) ∣ d) := by
  obtain ⟨G,_,hg⟩ := realization h
  refine ⟨G,?_,?_,half_integral_midpoint G⟩
  · intro n s d hs
    rw [integral_midpoint G n s d hs]
    simp only [hg]
  · intro n s hs
    rw [integral_midpoint G n s _ hs]
    have hn : 1+s^2 ≠ 0 := by nlinarith [sq_nonneg s]
    constructor
    · rintro ⟨a,ha,hr⟩
      have h1 : a = 1 := mul_left_cancel₀ hn (by rw [← ha,mul_one])
      subst a
      simpa [hg] using hr
    · intro hr
      exact ⟨1,by ring,(hg n 1).mpr (.inr hr)⟩

end ManinBilinear.FixedMarks
