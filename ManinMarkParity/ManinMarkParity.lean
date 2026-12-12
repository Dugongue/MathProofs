import Mathproof.ManinFixedMarks
import Mathlib.Algebra.Group.Int.Even
import Mathlib.LinearAlgebra.Span.Defs

/-!
# The parity obstruction without an extra square

Section 4 of SharpSixRetractions uses an additional parameter in the
quadratic cone to make a common degree-one combination. We compute the
projection of the integral span for the smaller cone. There is a single
parity condition on its first four coordinates. The simultaneous degree
image is exactly the even integers, already forced by the marks 0, 1, 2.
-/

namespace ManinBilinear.FixedMarks

open FixedImage

variable (G : Program)

def coneSpan : Submodule ℤ (Ambient G) :=
  Submodule.span ℤ {x | system G x x = 0}

theorem solution_parity (x : Ambient G) (h : system G x x = 0) :
    Even (x.2.2.1 - x.2.1) := by
  rcases x with ⟨a,t,u,w,x⟩
  change equations G (a,t,u,w,x) (a,t,u,w,x) = 0 at h
  have h₁ : a*u = t*t := sub_eq_zero.mp (congrArg Prod.fst h)
  have h₂ : a*w = u*u := sub_eq_zero.mp (congrArg (fun q : Out G => q.2.1) h)
  change Even (u - t)
  rw [Int.even_sub]
  have e₁ : (Even a ∨ Even u) ↔ Even t := by
    rw [← Int.even_mul,h₁,Int.even_mul,or_self]
  have e₂ : (Even a ∨ Even w) ↔ Even u := by
    rw [← Int.even_mul,h₂,Int.even_mul,or_self]
  exact ⟨fun hu => e₁.mp (.inr hu),
    fun ht => (e₁.mpr ht).elim (fun ha => e₂.mp (.inl ha)) id⟩

theorem span_parity {x : Ambient G} (hx : x ∈ coneSpan G) :
    Even (x.2.2.1 - x.2.1) := by
  unfold coneSpan at hx
  refine Submodule.span_induction (p := fun y _ => Even (y.2.2.1 - y.2.1))
    (fun y hy => solution_parity G y hy) ?_ ?_ ?_ hx
  · change Even ((0 : ℤ) - 0)
    simp
  · intro y z _ _ hy hz
    change Even (y.2.2.1 + z.2.2.1 - (y.2.1 + z.2.1))
    rw [add_sub_add_comm]
    exact hy.add hz
  · intro r y _ hy
    change Even (r • y.2.2.1 - r • y.2.1)
    rw [← smul_sub,smul_eq_mul,Int.even_mul]
    exact .inr hy

private theorem point (r : ℤ) :
    ∃ x ∈ coneSpan G, x.1 = 1 ∧ x.2.1 = r ∧ x.2.2.1 = r^2 ∧ x.2.2.2.1 = r^4 := by
  have hs (d : ℤ) (hd : 2 ≤ d^2) :
      ∃ x : Space G, (d,d*r,d*r^2,d*r^4,x) ∈ coneSpan G := by
    obtain ⟨x,hx⟩ := full G (d^2) hd (d*d,d*(d*r),0)
    refine ⟨x,Submodule.subset_span ?_⟩
    change equations G (d,d*r,d*r^2,d*r^4,x) (d,d*r,d*r^2,d*r^4,x) = 0
    simp [equations,hx,sq]
    constructor <;> ring
  obtain ⟨x,hx⟩ := hs 3 (by decide)
  obtain ⟨y,hy⟩ := hs 2 (by decide)
  refine ⟨_,(coneSpan G).sub_mem hx hy,?_⟩
  change (3 : ℤ) - 2 = 1 ∧ 3*r-2*r = r ∧ 3*r^2-2*r^2 = r^2 ∧ 3*r^4-2*r^4 = r^4
  constructor
  · decide
  exact ⟨by ring,by ring,by ring⟩

theorem span_projection (a t u w : ℤ) :
    (∃ x ∈ coneSpan G, x.1 = a ∧ x.2.1 = t ∧ x.2.2.1 = u ∧ x.2.2.2.1 = w) ↔
      Even (u - t) := by
  constructor
  · rintro ⟨x,hx,_,ht,hu,_⟩
    rw [← hu,← ht]
    exact span_parity G hx
  · rintro ⟨k,hk⟩
    obtain ⟨x,hx,xa,xt,xu,xw⟩ := point G 0
    obtain ⟨y,hy,ya,yt,yu,yw⟩ := point G 1
    obtain ⟨z,hz,za,zt,zu,zw⟩ := point G (-1)
    have hw : ((0,0,0,w-u,0) : Ambient G) ∈ coneSpan G := by
      refine Submodule.subset_span ?_
      change equations G (0,0,0,w-u,0) (0,0,0,w-u,0) = 0
      simp [equations]
    have hm := (coneSpan G).add_mem
      ((coneSpan G).add_mem ((coneSpan G).smul_mem (a-u) hx) ((coneSpan G).smul_mem (t+k) hy))
      ((coneSpan G).add_mem ((coneSpan G).smul_mem k hz) hw)
    refine ⟨_,hm,?_⟩
    change (a-u) • x.1 + (t+k) • y.1 + (k • z.1 + 0) = a ∧
      (a-u) • x.2.1 + (t+k) • y.2.1 + (k • z.2.1 + 0) = t ∧
      (a-u) • x.2.2.1 + (t+k) • y.2.2.1 + (k • z.2.2.1 + 0) = u ∧
      (a-u) • x.2.2.2.1 + (t+k) • y.2.2.2.1 + (k • z.2.2.2.1 + (w-u)) = w
    simp only [xa,xt,xu,xw,ya,yt,yu,yw,za,zt,zu,zw,smul_eq_mul]
    exact ⟨by linarith,by linarith,by linarith,by linarith⟩

theorem three_marks {x : Ambient G} (hx : x ∈ coneSpan G) {d : ℤ}
    (h₀ : mark G 0 x = d) (h₁ : mark G 1 x = d) (h₂ : mark G 2 x = d) :
    Even d ∧ ∀ j : ℤ, mark G j x = d := by
  have f (j : ℤ) : mark G j x = (1+j^2)*x.1 - 2*j*x.2.1 + x.2.2.1 := rfl
  rw [f] at h₀ h₁ h₂
  have ha : x.1 = 0 := by linarith
  have ht : x.2.1 = 0 := by linarith
  have hu : x.2.2.1 = d := by linarith
  constructor
  · simpa [hu,ht] using span_parity G hx
  · intro j
    simp [f,ha,ht,hu]

theorem common_degree (d : ℤ) :
    (∃ x ∈ coneSpan G, ∀ j : ℤ, mark G j x = d) ↔ Even d := by
  constructor
  · rintro ⟨x,hx,h⟩
    exact (three_marks G hx (h 0) (h 1) (h 2)).1
  · intro hd
    obtain ⟨x,hx,ha,ht,hu,_⟩ := (span_projection G 0 0 d 0).mpr (by simpa using hd)
    refine ⟨x,hx,fun j => ?_⟩
    change (1+j^2)*x.1 - 2*j*x.2.1 + x.2.2.1 = d
    simp [ha,ht,hu]

theorem no_common_unit : ¬∃ x ∈ coneSpan G, ∀ j : ℤ, mark G j x = 1 :=
  fun h => Int.not_even_one ((common_degree G 1).mp h)

end ManinBilinear.FixedMarks
