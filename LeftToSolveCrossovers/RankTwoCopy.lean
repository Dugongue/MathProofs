import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace RankTwoCopy

variable {R : Type*} [CommRing R]

def dot (x u : R × R) : R := x.1 * u.1 + x.2 * u.2

def det (x u : R × R) : R := x.1 * u.2 - x.2 * u.1

/-- Two shared pins identify the ports when a private unit pairing anchors the zero column. -/
theorem copy_ports (x y u v t : R × R)
    (hxu : dot x u = 1) (hxv : dot x v = 0)
    (hyu : dot y u = 1) (hyv : dot y v = 0) (htv : dot t v = 1) :
    x = y := by
  have hb : det x t * det u v = 1 := by
    calc
      _ = dot x u * dot t v - dot x v * dot t u := by unfold det dot; ring
      _ = 1 := by rw [hxu, htv, hxv]; simp
  have hu : dot x u - dot y u = 0 := by rw [hxu, hyu, sub_self]
  have hv : dot x v - dot y v = 0 := by rw [hxv, hyv, sub_self]
  have h1 : (x.1 - y.1) * det u v = 0 := by
    unfold dot at hu hv
    unfold det
    linear_combination v.2 * hu - u.2 * hv
  have h2 : (x.2 - y.2) * det u v = 0 := by
    unfold dot at hu hv
    unfold det
    linear_combination u.1 * hv - v.1 * hu
  apply Prod.ext
  · apply sub_eq_zero.mp
    linear_combination det x t * h1 - (x.1 - y.1) * hb
  · apply sub_eq_zero.mp
    linear_combination det x t * h2 - (x.2 - y.2) * hb

/-- Every port admitting a unit pairing extends to the copying equations. -/
theorem extend_port (x u : R × R) (h : dot x u = 1) :
    ∃ v t : R × R, dot x v = 0 ∧ dot t v = 1 := by
  refine ⟨(-x.2, x.1), (-u.2, u.1), ?_, ?_⟩
  · unfold dot
    ring
  · calc
      _ = dot x u := by unfold dot; ring
      _ = 1 := h

end RankTwoCopy

#print axioms RankTwoCopy.copy_ports
#print axioms RankTwoCopy.extend_port
