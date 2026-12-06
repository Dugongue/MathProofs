import SymbolicSeparation
import CubicUpper
import Mathlib.Topology.Order

/-! The finite language of the shift closure of the two-coordinate itinerary. -/

open Set

namespace Manin.SymbolicOrbit

open Manin.ParabolicFourier ManinSymbolic.Upper

abbrev Symbol := Bool × Bool
abbrev Itinerary := ℤ → Symbol

noncomputable def itinerary (θ : ℝ) : Itinerary :=
  fun j => (decide (1-θ ≤ Int.fract ((j : ℝ)*θ)),
    decide (1/2 ≤ Int.fract ((j : ℝ)^2*θ)))

def shift (j : ℤ) (s : Itinerary) : Itinerary := fun i => s (j+i)

def block (n : ℕ) (s : Itinerary) (j : ℤ) : Word n := fun k => s (j+k.val)

noncomputable def subshift (θ : ℝ) : Set Itinerary :=
  closure (range fun j => shift j (itinerary θ))

noncomputable def language (θ : ℝ) (n : ℕ) : Finset (Word n) := by
  classical
  exact Finset.univ.filter (fun w => ∃ s ∈ subshift θ, ∃ j, block n s j = w)

theorem mem_language_iff {θ : ℝ} {n : ℕ} {w : Word n} :
    w ∈ language θ n ↔ ∃ j, block n (itinerary θ) j = w := by
  classical
  simp only [language, Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨s, hs, j, rfl⟩
    let f : Itinerary → Word n := fun t => block n t j
    have hf : Continuous f := continuous_pi fun k => continuous_apply (j+(k.val : ℤ))
    have hhit := image_closure_subset_closure_image hf ⟨s, hs, rfl⟩
    rw [IsClosed.closure_eq (isClosed_discrete _)] at hhit
    obtain ⟨t, ⟨l, rfl⟩, h⟩ := hhit
    refine ⟨l+j, ?_⟩
    funext k
    have hk := congrFun h k
    change itinerary θ (l + (j + (k.val : ℤ))) = s (j+(k.val : ℤ)) at hk
    change itinerary θ (l+j+(k.val : ℤ)) = s (j+(k.val : ℤ))
    rw [add_assoc]
    exact hk
  · rintro ⟨j, rfl⟩
    refine ⟨itinerary θ, subset_closure ?_, j, rfl⟩
    refine ⟨0, ?_⟩
    funext k
    change itinerary θ (0+k) = _
    rw [zero_add]

private theorem firstPhase_fract (θ : ℝ) (j : ℤ) (k : ℕ) :
    Int.fract (Int.fract ((j : ℝ)*θ) + k*θ) = Int.fract (((j : ℝ)+k)*θ) := by
  have heq : ((j : ℝ)+k)*θ =
      Int.fract ((j : ℝ)*θ) + k*θ + (⌊(j : ℝ)*θ⌋ : ℤ) := by
    rw [Int.fract]
    ring
  rw [heq, Int.fract_add_intCast]

private theorem secondPhase_fract (θ : ℝ) (j : ℤ) (k : ℕ) :
    Int.fract (Int.fract ((j : ℝ)^2*θ) + 2*k*Int.fract ((j : ℝ)*θ) + (k : ℝ)^2*θ) =
      Int.fract (((j : ℝ)+k)^2*θ) := by
  let z : ℤ := ⌊(j : ℝ)^2*θ⌋ + 2*(k : ℤ)*⌊(j : ℝ)*θ⌋
  have heq : ((j : ℝ)+k)^2*θ =
      Int.fract ((j : ℝ)^2*θ) + 2*k*Int.fract ((j : ℝ)*θ) + (k : ℝ)^2*θ + z := by
    simp only [z, Int.fract, Int.cast_add, Int.cast_mul, Int.cast_ofNat, Int.cast_natCast]
    ring
  rw [heq, Int.fract_add_intCast]

private theorem orbit_block_eq (θ : ℝ) (n : ℕ) (j : ℤ) :
    halfOpenWord θ n (Int.fract ((j : ℝ)*θ), Int.fract ((j : ℝ)^2*θ)) =
      block n (itinerary θ) j := by
  funext k
  unfold halfOpenWord block itinerary
  push_cast
  have h₂ : (2*Int.fract ((j : ℝ)^2*θ) + 4*k.val*Int.fract ((j : ℝ)*θ)
      + 2*(k.val : ℝ)^2*θ)/2 =
      Int.fract ((j : ℝ)^2*θ) + 2*k.val*Int.fract ((j : ℝ)*θ) + (k.val : ℝ)^2*θ := by ring
  congr 1
  · exact congrArg (fun t : ℝ => decide (1-θ ≤ t)) (firstPhase_fract θ j k.val)
  · change decide (1/2 ≤ Int.fract
      ((2*Int.fract ((j : ℝ)^2*θ) + 4*k.val*Int.fract ((j : ℝ)*θ)
        + 2*(k.val : ℝ)^2*θ)/2)) = _
    apply congrArg (fun t : ℝ => decide (1/2 ≤ t))
    exact (congrArg Int.fract h₂).trans (secondPhase_fract θ j k.val)

/-- Shift closure and boundary points are both covered by the finite word bound. -/
theorem language_subset_fullWords (θ : ℝ) (n : ℕ) : language θ n ⊆ fullWords θ n := by
  intro w hw
  obtain ⟨j, rfl⟩ := mem_language_iff.mp hw
  refine mem_fullWords.mpr ⟨(Int.fract ((j : ℝ)*θ), Int.fract ((j : ℝ)^2*θ)), ?_,
    orbit_block_eq θ n j⟩
  exact ⟨Int.fract_nonneg _, Int.fract_lt_one _, Int.fract_nonneg _, Int.fract_lt_one _⟩

theorem language_card_le (θ : ℝ) {n : ℕ} (hn : 0 < n) :
    (language θ n).card ≤ 37*n^3 :=
  (Finset.card_le_card (language_subset_fullWords θ n)).trans (fullWords_card_le_cubic θ hn)

private theorem codingBit_eq_fract (t : ℝ) :
    codingBit (t : Torus) = decide (1/2 ≤ Int.fract t) := by
  rw [← AddCircle.coe_fract t]
  unfold codingBit
  rw [AddCircle.equivIco_coe_eq
    (show Int.fract t ∈ Ico (0 : ℝ) (0+1) by
      simpa using And.intro (Int.fract_nonneg t) (Int.fract_lt_one t))]

def parabolicStep (θ : Torus) (p : Torus × Torus) : Torus × Torus :=
  (p.1 + θ, p.2 + 2 • p.1 + θ)

def orbitPoint (θ : ℝ) (j : ℤ) : Torus × Torus :=
  ((((j : ℝ)*θ : ℝ) : Torus), ((((j : ℝ)^2*θ : ℝ) : Torus)))

theorem orbitPoint_zero (θ : ℝ) : orbitPoint θ 0 = (0, 0) := by
  simp [orbitPoint]

theorem orbitPoint_succ (θ : ℝ) (j : ℤ) :
    orbitPoint θ (j+1) = parabolicStep (θ : Torus) (orbitPoint θ j) := by
  apply Prod.ext
  · change ((((↑(j+1) : ℝ)*θ : ℝ) : Torus)) = (((j : ℝ)*θ : ℝ) : Torus) + (θ : Torus)
    rw [← AddCircle.coe_add]
    congr 1
    push_cast
    ring
  · change (((((↑(j+1) : ℝ)^2*θ : ℝ) : Torus))) =
      ((((j : ℝ)^2*θ : ℝ) : Torus)) + 2 • (((j : ℝ)*θ : ℝ) : Torus) + (θ : Torus)
    rw [← AddCircle.coe_nsmul, ← AddCircle.coe_add, ← AddCircle.coe_add]
    congr 1
    push_cast
    simp only [nsmul_eq_mul, Nat.cast_ofNat]
    ring

/-- The two half-open symbols of the torus point on the integer orbit. -/
theorem itinerary_eq_read_orbit (θ : ℝ) (j : ℤ) :
    itinerary θ j =
      (decide (1-θ ≤ (AddCircle.equivIco (1 : ℝ) 0 (orbitPoint θ j).1).val),
        codingBit (orbitPoint θ j).2) := by
  apply Prod.ext
  · have hrep (t : ℝ) : (AddCircle.equivIco (1 : ℝ) 0 (t : Torus)).val = Int.fract t := by
      rw [← AddCircle.coe_fract t, AddCircle.equivIco_coe_eq
        (show Int.fract t ∈ Ico (0 : ℝ) (0+1) by
          simpa using And.intro (Int.fract_nonneg t) (Int.fract_lt_one t))]
    exact congrArg (fun t : ℝ => decide (1-θ ≤ t)) (hrep _).symm
  · exact (codingBit_eq_fract _).symm

/-- The second-coordinate projection of a forward block is its normalized
parabolic word, with the horizontal parameter doubled. -/
theorem orbit_block_snd (θ : ℝ) (n j : ℕ) :
    (fun k => (block n (itinerary θ) (j : ℤ) k).2) =
      word (θ : Torus) n (2 • (j • (θ : Torus))) (j^2 • (θ : Torus)) := by
  funext k
  simp only [block, itinerary, word, phase, Int.cast_add, Int.cast_natCast]
  have heq : ((((j : ℝ)+(k.val : ℝ))^2 * θ : ℝ) : Torus) =
      j^2 • (θ : Torus) + k.val • (2 • (j • (θ : Torus))) + k.val^2 • (θ : Torus) := by
    rw [← AddCircle.coe_nsmul, ← AddCircle.coe_nsmul, ← AddCircle.coe_nsmul,
      ← AddCircle.coe_nsmul, ← AddCircle.coe_nsmul, ← AddCircle.coe_add, ← AddCircle.coe_add]
    congr 1
    simp only [nsmul_eq_mul, Nat.cast_pow]
    ring
  rw [← heq, codingBit_eq_fract]

end Manin.SymbolicOrbit
