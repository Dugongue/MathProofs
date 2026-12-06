import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.RingTheory.Ideal.Quotient.Operations

namespace MarkedConicChart

noncomputable section

variable {R : Type*} [CommRing R]

/-- The chart T = 1 in the conic XY = cT², over an arbitrary coefficient ring. -/
def relation (c : R) : Ideal (MvPolynomial Bool R) :=
  Ideal.span {MvPolynomial.X false * MvPolynomial.X true - MvPolynomial.C c}

def coefficients (c : R) : R →+* MvPolynomial Bool R ⧸ relation c :=
  (Ideal.Quotient.mk (relation c)).comp MvPolynomial.C

def atSection (c : R) : MvPolynomial Bool R →+* R :=
  MvPolynomial.eval₂Hom (RingHom.id R) (fun i => if i then c else 1)

theorem relation_le_ker (c : R) : relation c ≤ RingHom.ker (atSection c) := by
  apply (Ideal.span_singleton_le_iff_mem _).2
  change atSection c _ = 0
  simp [atSection]

def readback (c : R) : MvPolynomial Bool R ⧸ relation c →+* R :=
  Ideal.Quotient.lift (relation c) (atSection c)
    (fun _ h => relation_le_ker c h)

theorem readback_coefficients (c a : R) : readback c (coefficients c a) = a := by
  change atSection c (MvPolynomial.C a) = a
  simp [atSection]

/-- Even an ideal with nilpotent elements is recovered by extension and contraction. -/
theorem contract_extended_ideal (c : R) (I : Ideal R) :
    Ideal.comap (coefficients c) (Ideal.map (coefficients c) I) = I := by
  apply le_antisymm
  · have h : Ideal.map (coefficients c) I ≤ Ideal.comap (readback c) I := by
      apply Ideal.map_le_iff_le_comap.mpr
      intro x hx
      change readback c (coefficients c x) ∈ I
      simpa only [readback_coefficients] using hx
    intro x hx
    have hx' := h hx
    change readback c (coefficients c x) ∈ I at hx'
    simpa only [readback_coefficients] using hx'
  · exact Ideal.le_comap_map

end

end MarkedConicChart
