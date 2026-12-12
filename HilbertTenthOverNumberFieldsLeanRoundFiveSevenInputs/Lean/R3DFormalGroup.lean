import Mathproof.H10NumberFields.R2CFormalGroup
import Mathproof.H10NumberFields.R2DProp313
import Mathproof.Manin72Full.ApproxGlobal

/-!
# `R2C.Gap_Prop42_FormalGroupCore` proved; `R2D.Gap_KMM20` audited

## The formal-group core (arXiv 2612.08971 §4.2, l.1540–1548; Silverman AEC IV.2.3, VII.2.2, VII.3.1)

`gap_prop42_formalGroupCore_proved : R2C.Gap_Prop42_FormalGroupCore`, standard axioms.

No power series are needed. The Manin 7.2 stack already contains the valuation-theoretic formal
group of an integral short Weierstrass curve (`Manin72Full/ApproxValuation.lean`,
`ApproxLocal.lean`, `ApproxGlobal.lean`, namespace `ManinKP.Approx`):
* `InE1 v` (`1 < v y`), closed under the group law, with `t = x / y` additive up to
  `max(v t₁, v t₂)⁴ · v t₂` (`val_add`), hence `v(t(k • R) - k t(R)) ≤ v(t R)⁵` (`nsmul_congr`);
* `exists_nsmul_inE1`: pigeonhole on residues modulo a power of `𝔭` plus the discriminant identity
  gives a positive multiple of a point of infinite order in `E1(𝔭)`.

Here: `Z = -t` (`zCoord_eq_neg_tCoord`); the place `w` is a maximal ideal containing `n + 1`,
where `n > 0` clears the denominator of `a` (so `a` is `w`-integral, the model `y² = x³ + a²`
is integral at `w`); `p = n + 1` (so `v(p) < 1`); `N` from `exists_nsmul_inE1`. The bound
`w(Z(V_j)) ≥ j` comes from `v(t(pʲ R)) ≤ ρʲ v(t R)` with `ρ = max(v p, v(t R)⁴) < 1` in `ℤᵐ⁰`,
so `ρ ≤ exp(-1)`; the congruence from `nsmul_congr` (and `t(-Q) = -t(Q)` for negative `z`),
since `v(t)⁵ ≤ v(t)²`. The gap does not require `w ∤ 6a`; the paper's choice of `w` is not
needed downstream (`R2C.gap_prop42_formalGroup_of_core` and `R2C.gap_prop42_of_core` consume
exactly this statement).

## `Gap_KMM20` (Kai–Mimura–Munemasa–Seki–Yoshino, arXiv 2012.15669v2, Thm. 1.4)

K1: the statement matches Thm. 1.4 (constellation `α + kS` with `k` a positive integer, p. 1;
density = `limsup_M #(A ∩ O_K(β, M)) / #(P_K ∩ O_K(β, M)) > 0` with the `ℓ∞` length in an
integral basis, Definition 2.2, p. 7), minus the non-associate clause. `posRelUpperDensity_primes`
below is the (weak) inhabitation check of the density hypothesis. It does not follow from the
Manin72Full `PrimeAP3NumberField` stack: see R3-D.md.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3D

open WeierstrassCurve WeierstrassCurve.Affine NumberField IsDedekindDomain ManinKP.Approx
open scoped WithZero

/-! ## `Z = -t` -/

theorem zCoord_eq_neg_tCoord {M : Type} [Field M] {a : M} (Q : (curveE a).Point) :
    R2C.zCoord Q = -tCoord Q := by
  cases Q with
  | zero => show (0 : M) = -(0 : M); rw [neg_zero]
  | some x y h => show -x / y = -(x / y); rw [neg_div]

theorem isShort_curveE {M : Type} [Field M] (a : M) : IsShort (curveE a) := ⟨rfl, rfl, rfl⟩

/-- An integer `m ≥ 2` is not a unit of `𝓞 L` (norm argument, as `ManinKP.Approx.not_isUnit_two`). -/
theorem not_isUnit_natCast {L : Type} [Field L] [NumberField L] {m : ℕ} (hm : 2 ≤ m) :
    ¬ IsUnit (m : 𝓞 L) := by
  intro h
  have h' := h.map (Algebra.norm ℤ (S := 𝓞 L))
  rw [show (m : 𝓞 L) = algebraMap ℤ (𝓞 L) (m : ℤ) by simp, Algebra.norm_algebraMap] at h'
  rw [isUnit_pow_iff (Module.finrank_pos (R := ℤ) (M := 𝓞 L)).ne'] at h'
  rw [Int.isUnit_iff] at h'
  omega

/-! ## Deep multiples with an explicit rate -/

section Deep

variable {F : Type*} [Field F] [DecidableEq F] (v : Valuation F ℤᵐ⁰)
variable {W : WeierstrassCurve.Affine F}

/-- The `key` step of `ManinKP.Approx.exists_deep_multiple`, kept with its rate:
`v(t(qʲ • R)) ≤ ρʲ · v(t R)` with `ρ = max(v q, v(t R)⁴)`. -/
theorem deep_rate (hW : IsShort W) (ha : v W.a₄ ≤ 1) (hb : v W.a₆ ≤ 1)
    {R : W.Point} (hR : InE1 v R) (hnt : ∀ k : ℕ, 0 < k → k • R ≠ 0) {q : ℕ}
    (hq0 : q ≠ 0) (j : ℕ) :
    InE1 v (q ^ j • R) ∧
      v (tCoord (q ^ j • R)) ≤ max (v (q : F)) (v (tCoord R) ^ 4) ^ j * v (tCoord R) := by
  set ρ := max (v (q : F)) (v (tCoord R) ^ 4) with hρ
  have hnt' : ∀ j : ℕ, ∀ k : ℕ, 0 < k → k • (q ^ j • R) ≠ 0 := by
    intro j k hk
    rw [smul_smul]
    exact hnt _ (Nat.mul_pos hk (pow_pos (Nat.pos_of_ne_zero hq0) j))
  induction j with
  | zero => simp [hR]
  | succ j ih =>
    obtain ⟨ih1, ih2⟩ := ih
    have hc := nsmul_congr v hW ha hb ih1 (hnt' j) q
    have hle := nsmul_val_le v hW ha hb hR hnt (q ^ j)
    have hj : q ^ (j + 1) • R = q • (q ^ j • R) := by rw [smul_smul, pow_succ, mul_comm]
    rw [hj]
    refine ⟨hc.1, ?_⟩
    set τ := tCoord (q ^ j • R)
    have h1 : v (tCoord (q • (q ^ j • R))) ≤ v τ * ρ := by
      have : tCoord (q • (q ^ j • R)) = (tCoord (q • (q ^ j • R)) - q * τ) + q * τ := by ring
      rw [this]
      apply v.map_add_le
      · refine hc.2.trans ?_
        rw [show v τ ^ 5 = v τ * v τ ^ 4 from pow_succ' (v τ) 4]
        exact mul_le_mul_right ((pow_le_pow_left₀ zero_le hle 4).trans (le_max_right _ _)) _
      · rw [map_mul, mul_comm]
        exact mul_le_mul_right (le_max_left _ _) _
    calc v (tCoord (q • (q ^ j • R))) ≤ v τ * ρ := h1
      _ ≤ ρ ^ j * v (tCoord R) * ρ := mul_le_mul_left ih2 _
      _ = ρ ^ (j + 1) * v (tCoord R) := by rw [mul_right_comm, ← pow_succ]

end Deep

/-! ## The formal-group core -/

/-- **`R2C.Gap_Prop42_FormalGroupCore` is proved** (standard axioms). -/
theorem gap_prop42_formalGroupCore_proved : R2C.Gap_Prop42_FormalGroupCore := by
  intro M _ _ _ a ha P htf
  have hW : IsShort (curveE a) := isShort_curveE a
  -- clear the denominator of `a`
  obtain ⟨n, hn0, hn⟩ := R2D.exists_nat_integral_multiple (K := M) ({a} : Finset M)
  have hna : IsIntegral ℤ ((n : M) * a) := hn a (Finset.mem_singleton_self a)
  -- a maximal ideal containing `n + 1`
  have hmu : ¬ IsUnit (((n + 1 : ℕ) : 𝓞 M)) := not_isUnit_natCast (by omega)
  obtain ⟨I, hImax, hmI⟩ := Ideal.exists_le_maximal (Ideal.span {((n + 1 : ℕ) : 𝓞 M)})
    (by rw [Ne, Ideal.span_singleton_eq_top]; exact hmu)
  have hmem : ((n + 1 : ℕ) : 𝓞 M) ∈ I := hmI (Ideal.subset_span (Set.mem_singleton _))
  have hIbot : I ≠ ⊥ := by
    intro h
    rw [h, Ideal.mem_bot] at hmem
    have h1 : (((n + 1 : ℕ) : 𝓞 M) : M) = 0 := by rw [hmem]; rfl
    have h2 : ((n + 1 : ℕ) : M) = 0 := by exact_mod_cast h1
    exact (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n)) h2
  let w : HeightOneSpectrum (𝓞 M) := ⟨I, hImax.isPrime, hIbot⟩
  have hnI : ((n : ℕ) : 𝓞 M) ∉ w.asIdeal := by
    intro h
    have h1 : (1 : 𝓞 M) ∈ I := by
      have := I.sub_mem hmem h
      rwa [show ((n + 1 : ℕ) : 𝓞 M) - (n : 𝓞 M) = 1 by push_cast; ring] at this
    exact hImax.ne_top ((Ideal.eq_top_iff_one I).mpr h1)
  have hvn : w.valuation M (n : M) = 1 := by
    have := (HeightOneSpectrum.valuation_eq_one_iff_notMem (K := M) w).mpr hnI
    simpa using this
  have hva : w.valuation M a ≤ 1 := by
    have h1 : w.valuation M ((n : M) * a) ≤ 1 := valuation_le_one_of_isIntegral w hna
    rwa [map_mul, hvn, one_mul] at h1
  have ha4 : w.valuation M (curveE a).a₄ ≤ 1 := by
    show w.valuation M 0 ≤ 1; rw [map_zero]; exact zero_le
  have ha6 : w.valuation M (curveE a).a₆ ≤ 1 := by
    show w.valuation M (a ^ 2) ≤ 1; rw [map_pow]; exact pow_le_one₀ zero_le hva
  have hΔ : (4 * (4 * (curveE a).a₄ ^ 3 + 27 * (curveE a).a₆ ^ 2) : M) ≠ 0 := by
    show (4 * (4 * (0 : M) ^ 3 + 27 * (a ^ 2) ^ 2) : M) ≠ 0
    have : (a ^ 2) ^ 2 ≠ 0 := pow_ne_zero _ (pow_ne_zero _ ha)
    simp [this]
  have hnt : ∀ k : ℕ, 0 < k → k • P ≠ 0 := by
    intro k hk h
    have := htf k (by rw [natCast_zsmul]; exact h)
    omega
  -- a multiple in `E1(w)`
  obtain ⟨N, hN, hNE⟩ := exists_nsmul_inE1 w hW ha4 ha6 hΔ hnt
  have hntR : ∀ k : ℕ, 0 < k → k • (N • P) ≠ 0 := by
    intro k hk; rw [smul_smul]; exact hnt _ (Nat.mul_pos hk hN)
  have hτ1 : w.valuation M (tCoord (N • P)) < 1 := tCoord_val_lt_one _ hW ha4 ha6 hNE
  have hvm : w.valuation M ((n + 1 : ℕ) : M) < 1 := by
    have := (HeightOneSpectrum.valuation_lt_one_iff_mem (K := M) w ((n + 1 : ℕ) : 𝓞 M)).mpr hmem
    simpa using this
  set ρ := max (w.valuation M ((n + 1 : ℕ) : M)) (w.valuation M (tCoord (N • P)) ^ 4) with hρ
  have hρ1 : ρ < 1 := max_lt hvm (pow_lt_one₀ zero_le hτ1 (by norm_num))
  have hρe : ρ ≤ WithZero.exp (-1 : ℤ) := by
    rw [← WithZero.lt_mul_exp_iff_le WithZero.exp_ne_zero, ← WithZero.exp_add]
    simpa using hρ1
  have hV : ∀ j : ℕ, ((((n + 1) ^ j * N : ℕ) : ℤ) • P) = (n + 1) ^ j • (N • P) := by
    intro j; rw [natCast_zsmul, smul_smul]
  have hnt' : ∀ j : ℕ, ∀ k : ℕ, 0 < k → k • ((n + 1) ^ j • (N • P)) ≠ 0 := by
    intro j k hk
    rw [smul_smul]
    exact hntR _ (Nat.mul_pos hk (pow_pos (Nat.succ_pos n) j))
  refine ⟨w, n + 1, N, Nat.succ_pos n, hN, ?_, ?_⟩
  · intro j
    rw [hV j, zCoord_eq_neg_tCoord, Valuation.map_neg]
    have key := (deep_rate (w.valuation M) hW ha4 ha6 hNE hntR (Nat.succ_ne_zero n) j).2
    calc w.valuation M (tCoord ((n + 1) ^ j • (N • P)))
        ≤ ρ ^ j * w.valuation M (tCoord (N • P)) := key
      _ ≤ ρ ^ j * 1 := mul_le_mul_right hτ1.le _
      _ = ρ ^ j := mul_one _
      _ ≤ (WithZero.exp (-1 : ℤ)) ^ j := pow_le_pow_left₀ zero_le hρe j
      _ = WithZero.exp (-(j : ℤ)) := by rw [← WithZero.exp_nsmul]; simp
  · intro j z
    rw [hV j]
    have hVE : InE1 (w.valuation M) ((n + 1) ^ j • (N • P)) :=
      (deep_rate (w.valuation M) hW ha4 ha6 hNE hntR (Nat.succ_ne_zero n) j).1
    have hτV : w.valuation M (tCoord ((n + 1) ^ j • (N • P))) ≤ 1 :=
      (tCoord_val_lt_one _ hW ha4 ha6 hVE).le
    have hcong : ∀ k : ℕ, w.valuation M (tCoord (k • ((n + 1) ^ j • (N • P))) -
        k * tCoord ((n + 1) ^ j • (N • P))) ≤
          w.valuation M (tCoord ((n + 1) ^ j • (N • P))) ^ 2 := by
      intro k
      refine (nsmul_congr _ hW ha4 ha6 hVE (hnt' j) k).2.trans ?_
      rw [show (5 : ℕ) = 2 + 3 from rfl, pow_add]
      exact mul_le_of_le_one_right' (pow_le_one₀ zero_le hτV)
    simp only [zCoord_eq_neg_tCoord]
    rw [Valuation.map_neg]
    rcases Int.eq_nat_or_neg z with ⟨k, rfl | rfl⟩
    · rw [natCast_zsmul, Int.cast_natCast,
        show -tCoord (k • ((n + 1) ^ j • (N • P))) - (k : M) * -tCoord ((n + 1) ^ j • (N • P)) =
          -(tCoord (k • ((n + 1) ^ j • (N • P))) - (k : M) * tCoord ((n + 1) ^ j • (N • P)))
          by ring, Valuation.map_neg]
      exact hcong k
    · rw [neg_smul, natCast_zsmul, tCoord_neg hW, Int.cast_neg, Int.cast_natCast,
        show - -tCoord (k • ((n + 1) ^ j • (N • P))) -
            -(k : M) * -tCoord ((n + 1) ^ j • (N • P)) =
          tCoord (k • ((n + 1) ^ j • (N • P))) - (k : M) * tCoord ((n + 1) ^ j • (N • P))
          by ring]
      exact hcong k

/-! ## `Gap_KMM20`: inhabitation of the density hypothesis -/

/-- The set of all prime elements has positive relative upper density (`c = 1`). -/
theorem posRelUpperDensity_primes (K : Type) [Field K] [NumberField K] :
    R2D.PosRelUpperDensity K {π : 𝓞 K | Prime π} := by
  refine ⟨1, one_pos, fun X₀ => ⟨X₀, le_rfl, ?_⟩⟩
  have hsub : R2D.primeBox K X₀ ⊆ {π : 𝓞 K | Prime π} := fun x hx => by
    simp only [R2D.primeBox, Set.mem_setOf_eq] at hx ⊢
    exact hx.1
  rw [Set.inter_eq_right.mpr hsub, one_mul]

end R3D
end H10NumberFields

#print axioms H10NumberFields.R3D.gap_prop42_formalGroupCore_proved
#print axioms H10NumberFields.R3D.posRelUpperDensity_primes
