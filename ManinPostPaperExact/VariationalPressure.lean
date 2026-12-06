import Mathlib.Topology.Semicontinuity.Basic
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Variational pressure and ground states

The real variational formula is defined directly on the state space. The
compact-space theorem applies to decreasing upper-semicontinuous
approximations to the free energy, including continuous majorants of a
closed-set indicator when the entropy map is upper semicontinuous.
-/

open Filter Set
open scoped Topology

namespace ManinVariational

/-- A decreasing sequence of bounded upper-semicontinuous objectives on
a compact space has no gap between the maximum of the pointwise infimum
and the infimum of the stage maxima. A single state attains the value. -/
theorem exists_maximizer_iInf_iSup {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [Nonempty X] (F : ℕ → X → ℝ) (lo hi : ℝ)
    (hbound : ∀ n x, lo ≤ F n x ∧ F n x ≤ hi)
    (husc : ∀ n, UpperSemicontinuous (F n))
    (hdec : ∀ n x, F (n + 1) x ≤ F n x) :
    ∃ x₀ : X, (⨅ n, F n x₀) = (⨅ n, ⨆ x, F n x) ∧
      ∀ x : X, (⨅ n, F n x) ≤ (⨅ n, F n x₀) := by
  let q : ℕ → ℝ := fun n => ⨆ x, F n x
  let c : ℝ := ⨅ n, q n
  have upper (n : ℕ) : BddAbove (Set.range (F n)) :=
    ⟨hi, fun _ ⟨x, hx⟩ => hx ▸ (hbound n x).2⟩
  have lower (x : X) : BddBelow (Set.range fun n => F n x) :=
    ⟨lo, fun _ ⟨n, hn⟩ => hn ▸ (hbound n x).1⟩
  have lowerQ : BddBelow (Set.range q) := by
    obtain ⟨x⟩ := ‹Nonempty X›
    refine ⟨lo, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (hbound n x).1.trans (le_ciSup (upper n) x)
  let S : ℕ → Set X := fun n => (F n) ⁻¹' Set.Ici c
  have Sclosed (n : ℕ) : IsClosed (S n) := (husc n).isClosed_preimage c
  have Snonempty (n : ℕ) : (S n).Nonempty := by
    obtain ⟨x, _, hx⟩ :=
      UpperSemicontinuousOn.exists_isMaxOn Set.univ_nonempty isCompact_univ
        ((husc n).upperSemicontinuousOn Set.univ)
    refine ⟨x, (ciInf_le lowerQ n).trans ?_⟩
    exact ciSup_le (fun y => hx (Set.mem_univ y))
  obtain ⟨x₀, hx₀⟩ :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
      (fun n x hx => le_trans hx (hdec n x)) Snonempty (Sclosed 0).isCompact Sclosed
  have hupper (x : X) : (⨅ n, F n x) ≤ c :=
    le_ciInf fun n => (ciInf_le (lower x) n).trans (le_ciSup (upper n) x)
  have heq : (⨅ n, F n x₀) = c :=
    le_antisymm (hupper x₀) (le_ciInf (fun n => Set.mem_iInter.mp hx₀ n))
  exact ⟨x₀, heq, fun x => heq.symm ▸ hupper x⟩


/-- Variational coherence for a family of majorants containing a bounded
decreasing approximation. Apply this to the free energies obtained by
adding entropy to the target potential and its continuous majorants. -/
theorem iSup_eq_iInf_majorants {X ι : Type*} [TopologicalSpace X]
    [CompactSpace X] [Nonempty X] (target : X → ℝ) (majorant : ι → X → ℝ)
    (j : ℕ → ι) (lo hi : ℝ)
    (habove : ∀ a x, target x ≤ majorant a x)
    (hub : ∀ a, BddAbove (Set.range (majorant a)))
    (hbound : ∀ n x, lo ≤ majorant (j n) x ∧ majorant (j n) x ≤ hi)
    (husc : ∀ n, UpperSemicontinuous (majorant (j n)))
    (hdec : ∀ n x, majorant (j (n + 1)) x ≤ majorant (j n) x)
    (hpoint : ∀ x, (⨅ n, majorant (j n) x) = target x) :
    (⨆ x, target x) = (⨅ a, ⨆ x, majorant a x) := by
  obtain ⟨x₀, heq, hmax⟩ :=
    exists_maximizer_iInf_iSup (fun n => majorant (j n)) lo hi hbound husc hdec
  have : Nonempty ι := ⟨j 0⟩
  simp only [hpoint] at heq hmax
  have ht : BddAbove (Set.range target) :=
    ⟨target x₀, by rintro _ ⟨x, rfl⟩; exact hmax x⟩
  have hvalue : (⨆ x, target x) = target x₀ :=
    le_antisymm (ciSup_le hmax) (le_ciSup ht x₀)
  have hstage (a : ι) : target x₀ ≤ (⨆ x, majorant a x) :=
    (habove a x₀).trans (le_ciSup (hub a) x₀)
  have hlow : BddBelow (Set.range fun a => ⨆ x, majorant a x) :=
    ⟨target x₀, by rintro _ ⟨a, rfl⟩; exact hstage a⟩
  rw [hvalue]
  refine le_antisymm (le_ciInf hstage) ?_
  rw [heq]
  exact le_ciInf fun n => ciInf_le hlow (j n)

noncomputable def pressure {X : Type*} (entropy energy : X → ℝ) (β : ℝ) : ℝ :=
  ⨆ x, entropy x + β * energy x

theorem pressure_bounds {X : Type*} (entropy energy : X → ℝ)
    {α H β : ℝ} (hβ : 0 ≤ β)
    (hH : ∀ x, 0 ≤ entropy x ∧ entropy x ≤ H)
    (hα : ∀ x, energy x ≤ α) (hattain : ∃ x, energy x = α) :
    β * α ≤ pressure entropy energy β ∧ pressure entropy energy β ≤ β * α + H := by
  obtain ⟨x₀, hx₀⟩ := hattain
  have : Nonempty X := ⟨x₀⟩
  have hu (x : X) : entropy x + β * energy x ≤ β * α + H := by
    have hh := (hH x).2
    have he := mul_le_mul_of_nonneg_left (hα x) hβ
    linarith
  have hb : BddAbove (Set.range fun x => entropy x + β * energy x) :=
    ⟨_, by rintro _ ⟨x, rfl⟩; exact hu x⟩
  refine ⟨?_, ciSup_le hu⟩
  calc
    β * α = β * energy x₀ := by rw [hx₀]
    _ ≤ entropy x₀ + β * energy x₀ := by linarith [(hH x₀).1]
    _ ≤ pressure entropy energy β := le_ciSup hb x₀

/-- Scaling variational pressure yields the maximal energy at zero temperature. -/
theorem tendsto_pressure_div {X : Type*} (entropy energy : X → ℝ)
    {α H : ℝ} (hH : ∀ x, 0 ≤ entropy x ∧ entropy x ≤ H)
    (hα : ∀ x, energy x ≤ α) (hattain : ∃ x, energy x = α) :
    Tendsto (fun β : ℝ => pressure entropy energy β / β) atTop (𝓝 α) := by
  have hlim : Tendsto (fun β : ℝ => α + H / β) atTop (𝓝 α) := by
    have ht : Tendsto (fun β : ℝ => β) atTop atTop := tendsto_id
    simpa using tendsto_const_nhds.add (ht.const_div_atTop H)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlim ?_ ?_
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with β hβ
    apply (le_div_iff₀ hβ).mpr
    rw [mul_comm α β]
    exact (pressure_bounds entropy energy hβ.le hH hα hattain).1
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with β hβ
    apply (div_le_iff₀ hβ).mpr
    calc
      pressure entropy energy β ≤ β * α + H :=
        (pressure_bounds entropy energy hβ.le hH hα hattain).2
      _ = (α + H / β) * β := by rw [add_mul, div_mul_cancel₀ _ hβ.ne', mul_comm β α]

/-- Even for approximate maximizers, the energy deficit is at most the
sum of the entropy bound and the pressure tolerance divided by β. -/
theorem approximate_equilibrium_deficit {X : Type*} (entropy energy : X → ℝ)
    {α H β ε : ℝ} (hβ : 0 < β) (hH : ∀ x, 0 ≤ entropy x ∧ entropy x ≤ H)
    (hα : ∀ x, energy x ≤ α) (hattain : ∃ x, energy x = α)
    {x : X} (hx : pressure entropy energy β ≤ entropy x + β * energy x + ε) :
    0 ≤ α - energy x ∧ α - energy x ≤ (H + ε) / β := by
  refine ⟨sub_nonneg.mpr (hα x), (le_div_iff₀ hβ).mpr ?_⟩
  have hl := (pressure_bounds entropy energy hβ.le hH hα hattain).1
  have hh := (hH x).2
  nlinarith


/-- A limit of equilibrium states with any fixed finite pressure error
is a ground state, provided energy is upper semicontinuous at the limit. -/
theorem groundState_of_limit {X I : Type*} [TopologicalSpace X]
    (entropy energy : X → ℝ) {α H ε : ℝ}
    (hH : ∀ x, 0 ≤ entropy x ∧ entropy x ≤ H)
    (hα : ∀ x, energy x ≤ α) (hattain : ∃ x, energy x = α)
    {f : Filter I} [f.NeBot] {β : I → ℝ} (hβ : Tendsto β f atTop)
    {states : I → X} {x₀ : X} (hstate : Tendsto states f (𝓝 x₀))
    (husc : UpperSemicontinuousAt energy x₀)
    (happrox : ∀ᶠ i in f, pressure entropy energy (β i) ≤
      entropy (states i) + β i * energy (states i) + ε) :
    energy x₀ = α := by
  have hlower : Tendsto (fun i => α - (H + ε) / β i) f (𝓝 α) := by
    simpa using tendsto_const_nhds.sub (hβ.const_div_atTop (H + ε))
  have he : Tendsto (fun i => energy (states i)) f (𝓝 α) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlower tendsto_const_nhds ?_ ?_
    · filter_upwards [happrox, hβ.eventually (eventually_gt_atTop (0 : ℝ))]
          with i hi hpos
      have hgap := (approximate_equilibrium_deficit entropy energy hpos hH hα hattain hi).2
      linarith
    · exact Filter.Eventually.of_forall (fun i => hα (states i))
  apply le_antisymm (hα x₀)
  by_contra! hbad
  obtain ⟨q, hq₁, hq₂⟩ := exists_between hbad
  have hsmall : ∀ᶠ i in f, energy (states i) < q := hstate.eventually (husc q hq₁)
  have hlarge : ∀ᶠ i in f, q < energy (states i) := he.eventually (eventually_gt_nhds hq₂)
  obtain ⟨i, hi, hj⟩ := (hsmall.and hlarge).exists
  exact lt_asymm hi hj

end ManinVariational
