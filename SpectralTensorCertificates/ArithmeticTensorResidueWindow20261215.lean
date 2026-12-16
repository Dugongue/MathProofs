import Mathlib.Algebra.Order.ToIntervalMod
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.FieldTheory.Finite.Basic

/-!
# Exact residue readings on a logarithmic period

For an exact reading that transports under Frobenius, equality on one period
is equivalent to equality at all frequencies. The radial version uses the
half-open band from a positive cutoff to that cutoff times the field size.

This is the algebraic periodicity step in the residue saturation argument of
OpenAI, *Simultaneous adelic comparison and arithmetic tensor geometry*,
Section I. The hypotheses here concern exact readings.
-/

namespace ArithmeticTensorResidueWindow

variable {K V : Type*} [Field K] [Fintype K]

/-- The logarithmic length of a fundamental band for residue field K. -/
noncomputable def period (K : Type*) [Fintype K] : ℝ :=
  Real.log (Fintype.card K : ℝ)

theorem period_pos : 0 < period K := by
  apply Real.log_pos
  exact_mod_cast (Fintype.one_lt_card : 1 < Fintype.card K)

/-- Frobenius covariance implies ordinary periodicity on residue labels. -/
theorem periodic_of_frobenius_step (read : ℝ → K → V)
    (step : ∀ t x, read (t + period K) (x ^ Fintype.card K) = read t x) (x : K) :
    Function.Periodic (fun t => read t x) (period K) := by
  intro t
  simpa only [FiniteField.pow_card] using step t x

/-- Evaluate an exact reading at the canonical representative of any
log-frequency. This gives an explicit extension rule from one band. -/
theorem read_toIcoMod (read : ℝ → K → V)
    (step : ∀ t x, read (t + period K) (x ^ Fintype.card K) = read t x)
    (a t : ℝ) (x : K) :
    read (toIcoMod (period_pos (K := K)) a t) x = read t x := by
  rw [toIcoMod]
  exact (periodic_of_frobenius_step read step x).sub_zsmul_eq _

/-- Any window meeting every orbit of integral period translations suffices
to determine the full exact reading. -/
theorem eq_of_eqOn_orbit_cover (read : ℝ → K → V)
    (step : ∀ t x, read (t + period K) (x ^ Fintype.card K) = read t x)
    {window : Set ℝ} (cover : ∀ t, ∃ m : ℤ, t - m • period K ∈ window)
    {x y : K} (agree : Set.EqOn (fun t => read t x) (fun t => read t y) window) :
    (fun t => read t x) = fun t => read t y := by
  funext t
  obtain ⟨m, hm⟩ := cover t
  calc
    read t x = read (t - m • period K) x :=
      ((periodic_of_frobenius_step read step x).sub_zsmul_eq (x := t) m).symm
    _ = read (t - m • period K) y := agree hm
    _ = read t y := (periodic_of_frobenius_step read step y).sub_zsmul_eq (x := t) m

/-- A half-open interval of one period suffices to determine the full exact
reading. Its position can be chosen independently of the label. -/
theorem eqOn_log_band_iff (read : ℝ → K → V)
    (step : ∀ t x, read (t + period K) (x ^ Fintype.card K) = read t x)
    (a : ℝ) (x y : K) :
    Set.EqOn (fun t => read t x) (fun t => read t y) (Set.Ico a (a + period K)) ↔
      (fun t => read t x) = (fun t => read t y) := by
  constructor
  · intro agree
    apply eq_of_eqOn_orbit_cover read step _ agree
    intro t
    exact (existsUnique_sub_zsmul_mem_Ico (period_pos (K := K)) t a).exists
  · intro agree t _
    exact congrFun agree t

/-- An exact Frobenius-covariant radial reading is determined on all positive
radii by its restriction to any full multiplicative band. -/
theorem eqOn_radial_band_iff (read : ℝ → K → V)
    (step : ∀ r > 0, ∀ x, read ((Fintype.card K : ℝ) * r) (x ^ Fintype.card K) = read r x)
    {L : ℝ} (hL : 0 < L) (x y : K) :
    Set.EqOn (fun r => read r x) (fun r => read r y)
      (Set.Ico L ((Fintype.card K : ℝ) * L)) ↔
    ∀ r > 0, read r x = read r y := by
  have card_pos : 0 < (Fintype.card K : ℝ) := by exact_mod_cast Fintype.card_pos
  have log_step :
      ∀ t z, read (Real.exp (t + period K)) (z ^ Fintype.card K) =
        read (Real.exp t) z := by
    intro t z
    rw [Real.exp_add, period, Real.exp_log card_pos, mul_comm]
    exact step _ (Real.exp_pos t) z
  constructor
  · intro agree r hr
    have log_agree : Set.EqOn (fun t => read (Real.exp t) x)
        (fun t => read (Real.exp t) y)
        (Set.Ico (Real.log L) (Real.log L + period K)) := by
      intro t ht
      apply agree
      constructor
      · rw [← Real.exp_log hL]
        exact Real.exp_le_exp.mpr ht.1
      · calc
          Real.exp t < Real.exp (Real.log L + period K) := Real.exp_lt_exp.mpr ht.2
          _ = (Fintype.card K : ℝ) * L := by
            rw [Real.exp_add, Real.exp_log hL, period, Real.exp_log card_pos, mul_comm]
    have agree_everywhere := (eqOn_log_band_iff (fun t z => read (Real.exp t) z)
      log_step (Real.log L) x y).mp log_agree
    simpa only [Real.exp_log hr] using congrFun agree_everywhere (Real.log r)
  · intro agree r hr
    exact agree r (hL.trans_le hr.1)

/-- When the full exact reading separates labels, each complete radial band
already separates them. -/
theorem label_eq_of_radial_band (read : ℝ → K → V)
    (step : ∀ r > 0, ∀ x, read ((Fintype.card K : ℝ) * r) (x ^ Fintype.card K) = read r x)
    (separates : ∀ x y, (∀ r > 0, read r x = read r y) → x = y)
    {L : ℝ} (hL : 0 < L) {x y : K}
    (agree : Set.EqOn (fun r => read r x) (fun r => read r y)
      (Set.Ico L ((Fintype.card K : ℝ) * L))) :
    x = y :=
  separates x y ((eqOn_radial_band_iff read step hL x y).mp agree)

end ArithmeticTensorResidueWindow

#print axioms ArithmeticTensorResidueWindow.periodic_of_frobenius_step
#print axioms ArithmeticTensorResidueWindow.read_toIcoMod
#print axioms ArithmeticTensorResidueWindow.eq_of_eqOn_orbit_cover
#print axioms ArithmeticTensorResidueWindow.eqOn_log_band_iff
#print axioms ArithmeticTensorResidueWindow.eqOn_radial_band_iff
#print axioms ArithmeticTensorResidueWindow.label_eq_of_radial_band
