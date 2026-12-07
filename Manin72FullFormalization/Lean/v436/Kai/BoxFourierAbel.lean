import Mathproof.Manin72Full.Kai.BoxDetectInterface
import Mathlib.NumberTheory.AbelSummation

/-! # F5 (step 4): partial summation over ideals by norm

For any `f` on ideals and any differentiable weight `g` with integrable derivative on `[0, X]`,

  `Σ_{N J ≤ X} g(N J) f(J) = g(X) S(X) − ∫_{(0,X]} g'(t) S(t) dt`,  `S(t) = Σ_{N J ≤ t} f(J)`

(`sum_idealsUpTo_weighted`). If `‖S(t) − M(t)‖ ≤ E(t)` on `(0, X]`, then the weighted sum is
`g(X) M(X) − ∫ g' M` up to `‖g(X)‖ E(X) + ∫ ‖g'‖ E` (`weighted_sum_error`).
`heckeSum_weighted_error` is the case `f = Λ_K · ψ`, `S = heckeSum`, `M = heckeMain`: it passes
from the sharp norm cut-off of `HeckePrimeSumError` to an arbitrary `C¹` norm weight.
-/

namespace ManinKP.Kai

open ManinKP.PrimeAP3 NumberField Module Finset MeasureTheory

variable {K : Type*} [Field K] [NumberField K]

lemma BoxFourier.mem_idealsUpTo {X : ℝ} {J : Ideal (𝓞 K)} :
    J ∈ idealsUpTo K X ↔ Ideal.absNorm J ≤ ⌊X⌋₊ := by
  unfold idealsUpTo; simp

/-- `Σ_{N J = k} f(J)`. -/
noncomputable def normLayer (f : Ideal (𝓞 K) → ℂ) (k : ℕ) : ℂ :=
  ∑ J ∈ (idealsUpTo K (k : ℝ)).filter (fun J => Ideal.absNorm J = k), f J

lemma BoxFourier.filter_layer (t : ℝ) {k : ℕ} (hk : k ≤ ⌊t⌋₊) :
    (idealsUpTo K (k : ℝ)).filter (fun J => Ideal.absNorm J = k) =
      (idealsUpTo K t).filter (fun J => Ideal.absNorm J = k) := by
  ext J
  simp only [mem_filter, BoxFourier.mem_idealsUpTo, Nat.floor_natCast]
  constructor
  · rintro ⟨_, h⟩; exact ⟨h ▸ hk, h⟩
  · rintro ⟨_, h⟩; exact ⟨h.le, h⟩

lemma sum_weighted_normLayer (f : Ideal (𝓞 K) → ℂ) (g : ℝ → ℂ) (t : ℝ) :
    ∑ k ∈ Icc 0 ⌊t⌋₊, g k * normLayer f k =
      ∑ J ∈ idealsUpTo K t, g (Ideal.absNorm J) * f J := by
  rw [← Finset.sum_fiberwise_of_maps_to (s := idealsUpTo K t) (t := Icc 0 ⌊t⌋₊)
    (g := fun J => Ideal.absNorm J) (f := fun J => g (Ideal.absNorm J) * f J)
    (fun J hJ => Finset.mem_Icc.2 ⟨Nat.zero_le _, BoxFourier.mem_idealsUpTo.1 hJ⟩)]
  refine Finset.sum_congr rfl fun k hk => ?_
  unfold normLayer
  rw [Finset.mul_sum]
  refine Finset.sum_congr (BoxFourier.filter_layer t (Finset.mem_Icc.1 hk).2) fun J hJ => ?_
  rw [(Finset.mem_filter.1 hJ).2]

lemma sum_normLayer (f : Ideal (𝓞 K) → ℂ) (t : ℝ) :
    ∑ k ∈ Icc 0 ⌊t⌋₊, normLayer f k = ∑ J ∈ idealsUpTo K t, f J := by
  have h := sum_weighted_normLayer f (fun _ => 1) t
  simpa using h

/-- **Partial summation over ideals by norm.** -/
theorem sum_idealsUpTo_weighted (f : Ideal (𝓞 K) → ℂ) {g : ℝ → ℂ} {X : ℝ} (hX : 0 ≤ X)
    (hg : ∀ t ∈ Set.Icc 0 X, DifferentiableAt ℝ g t)
    (hgi : IntegrableOn (deriv g) (Set.Icc 0 X)) :
    ∑ J ∈ idealsUpTo K X, g (Ideal.absNorm J) * f J =
      g X * ∑ J ∈ idealsUpTo K X, f J -
        ∫ t in Set.Ioc 0 X, deriv g t * ∑ J ∈ idealsUpTo K t, f J := by
  have h := sum_mul_eq_sub_integral_mul (normLayer f) hX hg hgi
  rw [sum_weighted_normLayer, sum_normLayer] at h
  rw [h]
  congr 1
  exact setIntegral_congr_fun measurableSet_Ioc (fun t _ => by simp only [sum_normLayer])

/-- **Partial summation with an error term.** -/
theorem weighted_sum_error (f : Ideal (𝓞 K) → ℂ) {g : ℝ → ℂ} {X : ℝ} (hX : 0 < X)
    (hg : ∀ t ∈ Set.Icc 0 X, DifferentiableAt ℝ g t)
    (hgi : IntegrableOn (deriv g) (Set.Icc 0 X)) (M : ℝ → ℂ) (E : ℝ → ℝ)
    (hE : ∀ t ∈ Set.Ioc 0 X, ‖∑ J ∈ idealsUpTo K t, f J - M t‖ ≤ E t)
    (hM : IntegrableOn (fun t => deriv g t * M t) (Set.Ioc 0 X))
    (hEi : IntegrableOn (fun t => ‖deriv g t‖ * E t) (Set.Ioc 0 X)) :
    ‖∑ J ∈ idealsUpTo K X, g (Ideal.absNorm J) * f J -
        (g X * M X - ∫ t in Set.Ioc 0 X, deriv g t * M t)‖ ≤
      ‖g X‖ * E X + ∫ t in Set.Ioc 0 X, ‖deriv g t‖ * E t := by
  have hsub : ∀ t ∈ Set.Ioc 0 X, idealsUpTo K t ⊆ idealsUpTo K X := fun t ht J hJ =>
    BoxFourier.mem_idealsUpTo.2 ((BoxFourier.mem_idealsUpTo.1 hJ).trans (Nat.floor_mono ht.2))
  have hmeas : Measurable (fun t : ℝ => ∑ J ∈ idealsUpTo K t, f J) := by
    have h0 : (fun t : ℝ => ∑ J ∈ idealsUpTo K t, f J) =
        (fun n : ℕ => ∑ k ∈ Icc 0 n, normLayer f k) ∘ (fun t : ℝ => ⌊t⌋₊) := by
      funext t
      simp only [Function.comp, sum_normLayer]
    rw [h0]
    exact measurable_from_nat.comp Nat.measurable_floor
  have hS : IntegrableOn (fun t => deriv g t * ∑ J ∈ idealsUpTo K t, f J) (Set.Ioc 0 X) :=
    Integrable.mul_bdd (c := ∑ J ∈ idealsUpTo K X, ‖f J‖)
      (hgi.mono_set Set.Ioc_subset_Icc_self) hmeas.aestronglyMeasurable
      ((ae_restrict_iff' measurableSet_Ioc).2 (ae_of_all _ fun t ht =>
        (norm_sum_le _ _).trans
          (Finset.sum_le_sum_of_subset_of_nonneg (hsub t ht) (fun _ _ _ => norm_nonneg _))))
  rw [sum_idealsUpTo_weighted f hX.le hg hgi]
  have hI : ∫ t in Set.Ioc 0 X, deriv g t * (∑ J ∈ idealsUpTo K t, f J - M t) =
      (∫ t in Set.Ioc 0 X, deriv g t * ∑ J ∈ idealsUpTo K t, f J) -
        ∫ t in Set.Ioc 0 X, deriv g t * M t := by
    simp only [mul_sub]
    exact integral_sub hS hM
  have e : g X * ∑ J ∈ idealsUpTo K X, f J -
        (∫ t in Set.Ioc 0 X, deriv g t * ∑ J ∈ idealsUpTo K t, f J) -
        (g X * M X - ∫ t in Set.Ioc 0 X, deriv g t * M t) =
      g X * (∑ J ∈ idealsUpTo K X, f J - M X) -
        ∫ t in Set.Ioc 0 X, deriv g t * (∑ J ∈ idealsUpTo K t, f J - M t) := by
    rw [hI]; ring
  rw [e]
  calc ‖g X * (∑ J ∈ idealsUpTo K X, f J - M X) -
        ∫ t in Set.Ioc 0 X, deriv g t * (∑ J ∈ idealsUpTo K t, f J - M t)‖
      ≤ ‖g X * (∑ J ∈ idealsUpTo K X, f J - M X)‖ +
        ‖∫ t in Set.Ioc 0 X, deriv g t * (∑ J ∈ idealsUpTo K t, f J - M t)‖ := norm_sub_le _ _
    _ ≤ ‖g X‖ * E X + ∫ t in Set.Ioc 0 X, ‖deriv g t‖ * E t :=
        add_le_add
          (by
            rw [norm_mul]
            exact mul_le_mul_of_nonneg_left (hE X ⟨hX, le_rfl⟩) (norm_nonneg _))
          (norm_integral_le_of_norm_le hEi
            ((ae_restrict_iff' measurableSet_Ioc).2 (ae_of_all _ fun t ht => by
              rw [norm_mul]
              exact mul_le_mul_of_nonneg_left (hE t ht) (norm_nonneg _))))

/-- **Step 4 for Hecke sums**: from the sharp cut-off `N J ≤ t` (`heckeSum`, with any error
function `E` against `heckeMain` on `(0, X]`) to a `C¹` norm weight `g`. -/
theorem heckeSum_weighted_error {ι : Type*} [Fintype ι] [DecidableEq ι] {a : Ideal (𝓞 K)}
    (β : Basis ι ℤ a) (Φ : (ι → ℤ) → ℂ) (T : InfType K) (q : ℕ) {g : ℝ → ℂ} {X : ℝ}
    (hX : 0 < X) (hg : ∀ t ∈ Set.Icc 0 X, DifferentiableAt ℝ g t)
    (hgi : IntegrableOn (deriv g) (Set.Icc 0 X)) (E : ℝ → ℝ)
    (hE : ∀ t ∈ Set.Ioc 0 X, ‖heckeSum β Φ T t - heckeMain β q Φ T t‖ ≤ E t)
    (hM : IntegrableOn (fun t => deriv g t * heckeMain β q Φ T t) (Set.Ioc 0 X))
    (hEi : IntegrableOn (fun t => ‖deriv g t‖ * E t) (Set.Ioc 0 X)) :
    ‖∑ J ∈ idealsUpTo K X, g (Ideal.absNorm J) * ((vonMangoldtK J : ℂ) * idealVal β Φ T J) -
        (g X * heckeMain β q Φ T X -
          ∫ t in Set.Ioc 0 X, deriv g t * heckeMain β q Φ T t)‖ ≤
      ‖g X‖ * E X + ∫ t in Set.Ioc 0 X, ‖deriv g t‖ * E t :=
  weighted_sum_error (fun J => (vonMangoldtK J : ℂ) * idealVal β Φ T J) hX hg hgi
    (fun t => heckeMain β q Φ T t) E hE hM hEi

end ManinKP.Kai
