import Mathproof.ManinFixedImage
import Mathlib.Tactic.LinearCombination

/-!
# A fixed quadratic cone with variable primitive markings

The selector (1+j²)a − 2jt + u comes from the Manin extension program,
section 2 of SharpSixRetractions. Combining it with the fixed quadratic
image gives one homogeneous system for each recursively enumerable set.
Only the linear functional depends on the input.
-/

namespace ManinBilinear.FixedMarks
open FixedImage
abbrev Ambient (G : Program) := ℤ × ℤ × ℤ × ℤ × Space G
abbrev Out (G : Program) := ℤ × ℤ × (ℤ × Rows G)
variable (G : Program)

def equations (x y : Ambient G) : Out G :=
  (x.1 * y.2.2.1 - x.2.1 * y.2.1,
   x.1 * y.2.2.2.1 - x.2.2.1 * y.2.2.1,
   form G x.2.2.2.2 y.2.2.2.2 - (x.1 * y.1, x.1 * y.1, x.1 * y.2.1, 0))

private theorem left_add (x y z : Ambient G) :
    equations G (x+y) z = equations G x z + equations G y z := by
  simp only [equations, Prod.fst_add, Prod.snd_add, add_mul, map_add, LinearMap.add_apply,
    add_sub_add_comm]
  simp [Prod.mk_add_mk]
  rw [← add_sub_add_comm]
  simp [Prod.mk_add_mk]

private theorem right_add (x y z : Ambient G) :
    equations G x (y+z) = equations G x y + equations G x z := by
  simp only [equations, Prod.fst_add, Prod.snd_add, mul_add, map_add, add_sub_add_comm]
  simp [Prod.mk_add_mk]
  rw [← add_sub_add_comm]
  simp [Prod.mk_add_mk]

def system : Ambient G →ₗ[ℤ] Ambient G →ₗ[ℤ] Out G :=
  (AddMonoidHom.mk'
    (fun x => (AddMonoidHom.mk' (equations G x) (right_add G x)).toIntLinearMap)
    (fun x y => LinearMap.ext fun z => left_add G x y z)).toIntLinearMap

def mark (j : ℤ) : Ambient G →ₗ[ℤ] ℤ :=
  (AddMonoidHom.mk' (fun x : Ambient G => (1+j^2)*x.1 - 2*j*x.2.1 + x.2.2.1)
    (by intro x y; simp only [Prod.fst_add, Prod.snd_add]; ring)).toIntLinearMap

theorem primitive (j : ℤ) : Function.Surjective (mark G j) := by
  intro z
  refine ⟨(0,0,z,0,0),?_⟩
  change (1+j^2)*0 - 2*j*0 + z = z
  ring

def realizes (n : ℕ) (d : ℤ) := ∃ x, system G x x = 0 ∧ mark G n x = d

theorem unit_iff (n : ℕ) :
    realizes G n 1 ↔ ∃ x, form G x x = v G n := by
  constructor
  · rintro ⟨⟨a,t,u,w,x⟩, h, h1⟩
    change (1+(n : ℤ)^2)*a - 2*n*t + u = 1 at h1
    change equations G (a,t,u,w,x) (a,t,u,w,x) = 0 at h
    have e₁ : a*u - t*t = 0 := congrArg Prod.fst h
    have e₂ : a*w - u*u = 0 := congrArg (fun q : Out G => q.2.1) h
    have e₃ : form G x x - (a*a, a*a, a*t, 0) = 0 :=
      congrArg (fun q : Out G => q.2.2) h
    have he : a * (a-1) + (t - n*a)^2 = 0 := by
      linear_combination a * h1 - e₁
    have hn : 0 ≤ a * (a - 1) := by
      by_cases h0 : a ≤ 0
      · exact mul_nonneg_of_nonpos_of_nonpos h0 (by omega)
      · exact mul_nonneg (by omega) (by omega)
    have hs := sq_nonneg (t - n*a)
    have ht : t = n*a := by
      apply sub_eq_zero.mp
      apply sq_eq_zero_iff.mp
      linarith
    have ha : a*(a-1) = 0 := by linarith
    rcases mul_eq_zero.mp ha with h0 | h0
    · subst a
      simp at ht
      subst t
      simp at h1
      subst u
      simp at e₂
    · have hao : a = 1 := by omega
      subst a
      exact ⟨x, by simpa [v,output,ht] using sub_eq_zero.mp e₃⟩
  · rintro ⟨x,hx⟩
    refine ⟨(1,n,(n:ℤ)^2,(n:ℤ)^4,x), ?_, ?_⟩
    · change equations G _ _ = _
      simp [equations,hx,v,output,show (n:ℤ)^4 = (n:ℤ)^2 * (n:ℤ)^2 by ring, sq]
    · change (1+(n:ℤ)^2)*1 - 2*n*n + (n:ℤ)^2 = 1
      ring

theorem large (n : ℕ) (d : ℤ) (hd : 2 ≤ d^2) : realizes G n d := by
  obtain ⟨x,hx⟩ := full G (d^2) hd (d*d,d*(d*n),0)
  refine ⟨(d,d*n,d*(n:ℤ)^2,d*(n:ℤ)^4,x), ?_, ?_⟩
  · change equations G _ _ = _
    simp [equations,hx,sq]
    constructor <;> ring
  · change (1+(n:ℤ)^2)*d - 2*n*(d*n) + d*(n:ℤ)^2 = d
    ring

theorem realization {R : ℕ → Prop} (h : REPred R) :
    ∃ G : Program, (∀ j, Function.Surjective (mark G j)) ∧
      ∀ n d, realizes G n d ↔ (d ≠ 1 ∧ d ≠ -1) ∨ R n := by
  obtain ⟨G,_,hr,_⟩ := universal_line h
  refine ⟨G,primitive G,fun n d => ?_⟩
  have one := (unit_iff G n).trans (hr n)
  have neg (k : ℤ) : realizes G n k → realizes G n (-k) := by
    rintro ⟨x,hx,hm⟩
    exact ⟨-x,by simp [hx],by simp [hm]⟩
  by_cases hp : d = 1
  · simp [hp,one]
  by_cases hm : d = -1
  · subst d
    have e : realizes G n (-1) ↔ realizes G n 1 :=
      ⟨fun x => by simpa using neg (-1) x,neg 1⟩
    simp [e,one]
  have ok : realizes G n d := by
    by_cases hz : d = 0
    · subst d; exact ⟨0,by simp,by simp⟩
    · apply large
      rcases (show d ≤ -2 ∨ 2 ≤ d by omega) with h' | h' <;> nlinarith
  exact iff_of_true ok (.inl ⟨hp,hm⟩)

end ManinBilinear.FixedMarks
