import Mathproof.ManinTripleProduct
import Mathlib.Tactic.LinearCombination

/-!
# An extra square and a common degree-one linear combination

This is the lattice calculation for section 4 of SharpSixRetractions.
Adding one square leaves the marked degree spectra unchanged, but produces
a signed sum of four square-zero classes that evaluates to one at every
mark. The signed sum itself need not be square-zero.
-/

namespace ManinBilinear.ExtraSquare
open FixedImage FixedMarks FixedMachine TripleProduct

variable (G : Program)
abbrev V (G : Program) := Ambient G × ℤ

def augmented : V G →ₗ[ℤ] V G →ₗ[ℤ] Out G :=
  (AddMonoidHom.mk' (fun x : V G => (AddMonoidHom.mk'
    (fun y : V G => system G x.1 y.1 - (x.2*y.2,0,0))
    (by
      intro y z
      simp only [Prod.fst_add, Prod.snd_add, map_add, mul_add]
      rw [← add_sub_add_comm]
      simp [Prod.mk_add_mk])).toIntLinearMap)
    (by
      intro x y
      apply LinearMap.ext
      intro z
      change system G (x+y).1 z.1 - ((x+y).2*z.2,0,0) =
        system G x.1 z.1 - (x.2*z.2,0,0) + (system G y.1 z.1 - (y.2*z.2,0,0))
      simp only [Prod.fst_add, Prod.snd_add, map_add, LinearMap.add_apply, add_mul]
      rw [← add_sub_add_comm]
      simp [Prod.mk_add_mk])).toIntLinearMap

def degree (n : ℕ) : V G →ₗ[ℤ] ℤ :=
  (mark G n).comp (LinearMap.fst ℤ _ _)

theorem embed_zero (x : Ambient G) (h : system G x x = 0) :
    augmented G (x,0) (x,0) = 0 := by
  change system G x x - ((0:ℤ)*0,0,0) = 0
  simp [h]

theorem unit_extra (n : ℕ) (x : V G) (hx : augmented G x x = 0)
    (h : degree G n x = 1) : x.2 = 0 := by
  obtain ⟨⟨a,t,u,w,z⟩,s⟩ := x
  change (1+(n:ℤ)^2)*a - 2*n*t + u = 1 at h
  have eq : a*u - t*t - s*s = 0 := congrArg Prod.fst hx
  have identity : a*(a-1) + (t - n*a)^2 + s^2 = 0 := by
    linear_combination a*h - eq
  have nn : 0 ≤ a*(a-1) := by
    by_cases ha : a ≤ 0
    · exact mul_nonneg_of_nonpos_of_nonpos ha (by omega)
    · exact mul_nonneg (by omega) (by omega)
  change s = 0
  exact sq_eq_zero_iff.mp (by linarith [sq_nonneg (t - n*a),sq_nonneg s])

def occurs (n : ℕ) (d : ℤ) :=
  ∃ x, augmented G x x = 0 ∧ degree G n x = d

theorem unchanged (n : ℕ) (d : ℤ) : occurs G n d ↔ realizes G n d := by
  have recover (x : V G) (hx : augmented G x x = 0) (h : degree G n x = 1) :
      system G x.1 x.1 = 0 := by
    have hs := unit_extra G n x hx h
    change system G x.1 x.1 - (x.2*x.2,0,0) = 0 at hx
    rw [sub_eq_zero, hs, zero_mul] at hx
    exact hx
  constructor
  · rintro ⟨x,hx,h⟩
    by_cases hp : d = 1
    · subst hp
      exact ⟨x.1,recover x hx h,h⟩
    by_cases hm : d = -1
    · subst hm
      have hr := recover (-x) (by simp [hx]) (by rw [map_neg,h]; norm_num)
      exact ⟨x.1,by simpa using hr,h⟩
    by_cases hz : d = 0
    · subst hz; exact ⟨0,by simp,by simp⟩
    exact large G n d (by rcases (show d ≤ -2 ∨ 2 ≤ d by omega) with h' | h' <;> nlinarith)
  · rintro ⟨x,hx,h⟩
    exact ⟨(x,0),embed_zero G x hx,h⟩

theorem family (m s : ℤ) (hm : 2 ≤ m^2) :
    ∃ x, augmented G x x = 0 ∧ ∀ n, degree G n x = m*(1+(n:ℤ)^2+s^2) := by
  obtain ⟨z,hz⟩ := full G (m^2) hm (m*m,0,0)
  let x : Ambient G := (m,0,m*s^2,m*s^4,z)
  refine ⟨(x,m*s),?_,fun n => ?_⟩
  · change equations G x x - (m*s*(m*s),0,0) = 0
    rw [sub_eq_zero]
    simp [equations,x,hz,sq]
    all_goals constructor <;> ring
  · change (1+(n:ℤ)^2)*m - 2*n*0 + m*s^2 = _
    ring

theorem common :
    ∃ a b c d, augmented G a a = 0 ∧ augmented G b b = 0 ∧
      augmented G c c = 0 ∧ augmented G d d = 0 ∧
      ∀ n, degree G n ((a-b)-(c-d)) = 1 := by
  obtain ⟨a,ha,ea⟩ := family G 3 1 (by decide)
  obtain ⟨b,hb,eb⟩ := family G 2 1 (by decide)
  obtain ⟨c,hc,ec⟩ := family G 3 0 (by decide)
  obtain ⟨d,hd,ed⟩ := family G 2 0 (by decide)
  refine ⟨a,b,c,d,ha,hb,hc,hd,fun n => ?_⟩
  simp only [map_sub,ea,eb,ec,ed]
  ring

theorem spectrum :
    ∃ G : Program, ∀ n d, occurs G n d ↔ (d ≠ 1 ∧ d ≠ -1) ∨ U n := by
  obtain ⟨G,_,hr⟩ := realization U_re
  exact ⟨G,fun n d => (unchanged G n d).trans (hr n d)⟩

end ManinBilinear.ExtraSquare
