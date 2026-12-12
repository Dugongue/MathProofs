import Mathproof.H10NumberFields.R2AMultipleHeight

/-!
# preliminaries for Proposition 4.2 (arXiv 2612.08971, §4.2)

General tools used in `R2CProp42`, all proved:

* `isPolyFun_sum`, `diophPred_subst` : `DiophPred` is closed under substitution of polynomial
  expressions.
* `diophPred_weilRes` : **restriction of scalars**. A predicate on `M`-values cut out by a
  polynomial system over `M` with witnesses in `M` becomes, in `K`-coordinates for a fixed
  `K`-basis of `M`, a polynomial system over `K` with witnesses in `K`.
* `liouville` : the product-formula ("Liouville") inequality
  `w(x) ≥ j ⇒ j · log 2 ≤ logHeight₁ x` for `x ≠ 0` in a number field.
* `logHeight₁_intCast_le` : `logHeight₁ z ≤ [F:ℚ] log |z|` for `z ∈ ℤ`.
* `diophPred_int_nonneg` : `0 ≤ x` is Diophantine over `ℤ` (Lagrange's four squares).
* `exists_m0` : the elementary growth estimate behind "one choice of `m₀` excludes this for every
  `m ≥ m₀`".
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2C

open Manin72Full.Dioph MvPolynomial

/-! ## Substitution -/

section Subst

variable {R : Type} [CommRing R]

theorem isPolyFun_sum {α ι : Type} (s : Finset ι) (f : ι → (α → R) → R)
    (h : ∀ i, IsPolyFun (f i)) : IsPolyFun (fun v => ∑ i ∈ s, f i v) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (IsPolyFun.const (α := α) (0 : R))
  | insert a s ha ih =>
    simp only [Finset.sum_insert ha]
    exact (h a).add ih

/-- Substituting polynomial expressions into a Diophantine predicate. -/
theorem diophPred_subst {α β : Type} [Finite β] {P : (β → R) → Prop} (hP : DiophPred P)
    (f : β → (α → R) → R) (hf : ∀ b, IsPolyFun (f b)) :
    DiophPred (fun v : α → R => P (fun b => f b v)) := by
  classical
  choose g hg using hf
  have h1 : DiophPred (fun v : α ⊕ β → R => ∀ b, v (Sum.inr b) - f b (v ∘ Sum.inl) = 0) := by
    refine ⟨β, Empty, inferInstance, inferInstance,
      fun b => rename Sum.inl (X (Sum.inr b) - rename Sum.inl (g b)), fun v => ?_⟩
    simp only [eval_rename, Sum.elim_comp_inl, map_sub, eval_X, hg]
    exact ⟨fun h => ⟨Empty.elim, h⟩, fun ⟨_, h⟩ => h⟩
  have h2 : DiophPred (fun v : α ⊕ β → R => P (v ∘ Sum.inr)) := L4.diophPred_comap Sum.inr hP
  have h3 := DiophPred.exists_ (β := β) (h1.and h2)
  refine DiophPred.congr (fun v => ?_) h3
  simp only [Sum.elim_inr, Sum.elim_comp_inl, Sum.elim_comp_inr, sub_eq_zero]
  constructor
  · rintro ⟨u, hu, hPu⟩
    have : u = fun b => f b v := funext hu
    subst this
    exact hPu
  · intro h
    exact ⟨fun b => f b v, fun b => rfl, h⟩

end Subst

/-! ## Restriction of scalars -/

section WeilRes

variable {K M : Type} [Field K] [CommRing M] [Algebra K M] {m : ℕ}
  (β : Module.Basis (Fin m) K M)

theorem repr_mul (x y : M) (k : Fin m) :
    β.repr (x * y) k = ∑ i, ∑ j, β.repr x i * β.repr y j * β.repr (β i * β j) k := by
  conv_lhs => rw [← β.sum_repr x, ← β.sum_repr y]
  rw [Finset.sum_mul_sum]
  simp only [smul_mul_smul_comm, map_sum, map_smul, Finsupp.finsetSum_apply,
    Finsupp.smul_apply, smul_eq_mul]

/-- The element of `M` with `K`-coordinates `c (s, ·)`. -/
noncomputable def ofCoords {σ : Type} (c : σ × Fin m → K) (s : σ) : M := ∑ i, c (s, i) • β i

theorem repr_ofCoords {σ : Type} (c : σ × Fin m → K) (s : σ) (j : Fin m) :
    β.repr (ofCoords β c s) j = c (s, j) := by
  unfold ofCoords
  rw [β.repr_sum_self (fun i => c (s, i))]

theorem isPolyFun_repr_eval {σ : Type} (q : MvPolynomial σ M) :
    ∀ k : Fin m, IsPolyFun (R := K) (fun c : σ × Fin m → K => β.repr (eval (ofCoords β c) q) k) := by
  induction q using MvPolynomial.induction_on with
  | C a =>
    intro k
    simpa [eval_C] using IsPolyFun.const (α := σ × Fin m) (β.repr a k)
  | add p q hp hq =>
    intro k
    simpa [map_add] using (hp k).add (hq k)
  | mul_X p s hp =>
    intro k
    have e : ∀ c : σ × Fin m → K, β.repr (eval (ofCoords β c) (p * X s)) k =
        ∑ i, ∑ j, β.repr (eval (ofCoords β c) p) i * c (s, j) * β.repr (β i * β j) k := by
      intro c
      rw [eval_mul, eval_X, repr_mul]
      simp only [repr_ofCoords]
    simp only [e]
    exact isPolyFun_sum _ _ fun i => isPolyFun_sum _ _ fun j =>
      ((hp i).mul (IsPolyFun.var (s, j))).mul (IsPolyFun.const _)

theorem ofCoords_sumElim {α W : Type} (c : α × Fin m → K) (d : W × Fin m → K) :
    ofCoords β (fun x : (α ⊕ W) × Fin m => Sum.elim (fun a => c (a, x.2)) (fun t => d (t, x.2)) x.1)
      = Sum.elim (ofCoords β c) (ofCoords β d) := by
  funext s
  rcases s with a | t <;> rfl

/-- **Restriction of scalars.** -/
theorem diophPred_weilRes {α : Type} {P : (α → M) → Prop} (hP : DiophPred P) :
    DiophPred (R := K) (fun c : α × Fin m → K => P (ofCoords β c)) := by
  classical
  obtain ⟨E, W, hE, hW, p, hp⟩ := hP
  have hq := fun (j : E) (k : Fin m) => isPolyFun_repr_eval β (p j) k
  choose q hq using hq
  let e : (α ⊕ W) × Fin m → (α × Fin m) ⊕ (W × Fin m) :=
    fun x => Sum.elim (fun a => Sum.inl (a, x.2)) (fun t => Sum.inr (t, x.2)) x.1
  refine ⟨E × Fin m, W × Fin m, inferInstance, inferInstance,
    fun jk => rename e (q jk.1 jk.2), fun c => ?_⟩
  have key : ∀ d : W × Fin m → K, (Sum.elim c d ∘ e) =
      (fun x : (α ⊕ W) × Fin m => Sum.elim (fun a => c (a, x.2)) (fun t => d (t, x.2)) x.1) := by
    intro d; funext x; rcases x with ⟨a | t, i⟩ <;> rfl
  have ev : ∀ (d : W × Fin m → K) (j : E) (k : Fin m),
      eval (Sum.elim c d) (rename e (q j k)) =
        β.repr (eval (Sum.elim (ofCoords β c) (ofCoords β d)) (p j)) k := by
    intro d j k
    rw [eval_rename, key, ← hq j k]
    beta_reduce
    rw [ofCoords_sumElim]
  show P (ofCoords β c) ↔ _
  rw [hp]
  constructor
  · rintro ⟨w, hw⟩
    refine ⟨fun x => β.repr (w x.1) x.2, fun jk => ?_⟩
    rw [ev]
    have hw' : ofCoords β (fun x : W × Fin m => β.repr (w x.1) x.2) = w := by
      funext t; exact β.sum_repr (w t)
    rw [hw', hw jk.1]
    simp
  · rintro ⟨d, hd⟩
    refine ⟨ofCoords β d, fun j => ?_⟩
    apply β.repr.injective
    ext k
    have := hd (j, k)
    rw [ev] at this
    simpa using this

end WeilRes

/-! ## The Liouville inequality -/

section Liouville

open NumberField IsDedekindDomain Real

theorem liouville {F : Type} [Field F] [NumberField F] (w : HeightOneSpectrum (𝓞 F)) {x : F}
    (hx : x ≠ 0) (j : ℕ) (hj : w.valuation F x ≤ WithZero.exp (-(j : ℤ))) :
    (j : ℝ) * Real.log 2 ≤ Height.logHeight₁ x := by
  rw [← Height.logHeight₁_inv, NumberField.logHeight₁_eq]
  have hinf : 0 ≤ ∑ v : InfinitePlace F, (v.mult : ℝ) * log⁺ (v x⁻¹) :=
    Finset.sum_nonneg fun v _ => mul_nonneg (by positivity) Real.posLog_nonneg
  have hfs : (Function.mulSupport fun v : FinitePlace F => v x⁻¹).Finite :=
    FinitePlace.hasFiniteMulSupport (inv_ne_zero hx)
  have hfin : log⁺ (FinitePlace.mk w x⁻¹) ≤ ∑ᶠ v : FinitePlace F, log⁺ (v x⁻¹) := by
    refine single_le_finsum (FinitePlace.mk w) (hfs.subset fun v hv => ?_)
      fun v => Real.posLog_nonneg
    rw [Function.mem_mulSupport]
    rw [Function.mem_support] at hv
    intro h1
    apply hv
    rw [h1]
    simp
  have hle : (FinitePlace.mk w x : ℝ) ≤
      ((Ideal.absNorm w.asIdeal : NNReal) : ℝ) ^ (-(j : ℤ)) := by
    rw [FinitePlace.mk_apply, FinitePlace.norm_embedding']
    have := (WithZeroMulInt.toNNReal_strictMono (HeightOneSpectrum.one_lt_absNorm_nnreal w)).monotone hj
    rw [WithZeroMulInt.toNNReal_neg_apply _ WithZero.exp_ne_zero, WithZero.log_exp] at this
    exact_mod_cast this
  have hpos : 0 < (FinitePlace.mk w x : ℝ) := FinitePlace.pos_iff.mpr hx
  have hN : (2 : ℝ) ≤ ((Ideal.absNorm w.asIdeal : NNReal) : ℝ) := by
    exact_mod_cast HeightOneSpectrum.two_le_absNorm_nnreal w
  have hval : (2 : ℝ) ^ j ≤ FinitePlace.mk w x⁻¹ := by
    rw [map_inv₀]
    have h1 : ((Ideal.absNorm w.asIdeal : NNReal) : ℝ) ^ (-(j : ℤ)) =
        (((Ideal.absNorm w.asIdeal : NNReal) : ℝ) ^ j)⁻¹ := by
      rw [zpow_neg, zpow_natCast]
    rw [h1] at hle
    have h2 : ((Ideal.absNorm w.asIdeal : NNReal) : ℝ) ^ j ≤ (FinitePlace.mk w x)⁻¹ := by
      rw [le_inv_comm₀ (by positivity) hpos]
      exact hle
    exact le_trans (pow_le_pow_left₀ (by norm_num) hN j) h2
  have hlog : (j : ℝ) * Real.log 2 ≤ log⁺ (FinitePlace.mk w x⁻¹) := by
    have h2j : (0 : ℝ) < 2 ^ j := by positivity
    calc (j : ℝ) * Real.log 2 = Real.log (2 ^ j) := by rw [Real.log_pow]
      _ ≤ Real.log (FinitePlace.mk w x⁻¹) := Real.log_le_log h2j hval
      _ ≤ log⁺ (FinitePlace.mk w x⁻¹) := by rw [Real.posLog_apply]; exact le_max_right _ _
  linarith

/-- `logHeight₁ z ≤ [F:ℚ] · log |z|` for a rational integer `z`. -/
theorem logHeight₁_intCast_le {F : Type} [Field F] [NumberField F] (z : ℤ) :
    Height.logHeight₁ (z : F) ≤ Module.finrank ℚ F * Real.log |(z : ℝ)| := by
  have hn : ∀ n : ℕ, Height.logHeight₁ (n : F) ≤ Module.finrank ℚ F * Real.log (n : ℝ) := by
    intro n
    have h1 : (n : F) = ∑ _i ∈ Finset.range n, (1 : F) := by simp
    have h2 := Height.logHeight₁_sum_le (Finset.range n) (fun _ => (1 : F))
    rw [← h1, NumberField.totalWeight_eq_finrank F] at h2
    simpa [Height.logHeight₁_one] using h2
  rcases le_or_gt 0 z with hz | hz
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hz
    have := hn n
    simpa using this
  · have hz' : z = -((-z).toNat : ℤ) := by
      rw [Int.toNat_of_nonneg (by omega)]; ring
    rw [hz']
    have := hn (-z).toNat
    push_cast
    rw [Height.logHeight₁_neg, abs_neg, Nat.abs_cast]
    exact this

end Liouville

/-! ## Integers -/

/-- `0 ≤ x` is Diophantine over `ℤ`: Lagrange's four-square theorem. -/
theorem diophPred_int_nonneg : DiophPred (R := ℤ) (fun v : Unit → ℤ => 0 ≤ v ()) := by
  refine ⟨Unit, Fin 4, inferInstance, inferInstance, fun _ => X (Sum.inl ()) -
    (X (Sum.inr 0) ^ 2 + X (Sum.inr 1) ^ 2 + X (Sum.inr 2) ^ 2 + X (Sum.inr 3) ^ 2),
    fun v => ?_⟩
  simp only [map_sub, map_add, map_pow, eval_X, Sum.elim_inl, Sum.elim_inr, sub_eq_zero]
  constructor
  · intro h
    obtain ⟨a, b, c, d, hs⟩ := Nat.sum_four_squares (v ()).toNat
    refine ⟨![(a : ℤ), b, c, d], fun _ => ?_⟩
    have : ((v ()).toNat : ℤ) = v () := Int.toNat_of_nonneg h
    rw [← this, ← hs]
    simp
  · rintro ⟨w, hw⟩
    have := hw ()
    nlinarith [sq_nonneg (w 0), sq_nonneg (w 1), sq_nonneg (w 2), sq_nonneg (w 3)]

theorem diophPred_int_le {α : Type} {f g : (α → ℤ) → ℤ} (hf : IsPolyFun f) (hg : IsPolyFun g) :
    DiophPred (R := ℤ) (fun v : α → ℤ => f v ≤ g v) :=
  DiophPred.congr (fun v => sub_nonneg) (DiophPred.of_unary diophPred_int_nonneg (hg.sub hf))

/-! ## Growth -/

theorem log_le_two_sqrt {x : ℝ} (hx : 0 < x) : Real.log x ≤ 2 * Real.sqrt x := by
  have hs : 0 < Real.sqrt x := Real.sqrt_pos.mpr hx
  have h1 := Real.log_le_sub_one_of_pos hs
  have h2 : Real.log x = 2 * Real.log (Real.sqrt x) := by
    rw [← Real.log_rpow hs, Real.rpow_two, Real.sq_sqrt hx.le]
  linarith

/-- For every `E`, `E · √m < m · log 2` for all large `m`. -/
theorem exists_m0 (E : ℝ) : ∃ m₀ : ℕ, 1 ≤ m₀ ∧ ∀ m : ℕ, m₀ ≤ m →
    E * Real.sqrt m < m * Real.log 2 := by
  refine ⟨⌈4 * E ^ 2⌉₊ + 1, by omega, fun m hm => ?_⟩
  have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast le_trans (by omega) hm
  have hmE : 4 * E ^ 2 < m := by
    have := Nat.le_ceil (4 * E ^ 2)
    have h2 : ((⌈4 * E ^ 2⌉₊ + 1 : ℕ) : ℝ) ≤ m := by exact_mod_cast hm
    push_cast at h2
    linarith
  have hs : 0 < Real.sqrt m := Real.sqrt_pos.mpr (by linarith)
  have hss : Real.sqrt m * Real.sqrt m = m := Real.mul_self_sqrt (by linarith)
  have hE : 2 * E < Real.sqrt m := by
    rcases le_or_gt E 0 with h | h
    · linarith
    · rw [← Real.sqrt_sq (by linarith : (0 : ℝ) ≤ 2 * E)]
      exact Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
  have hl : (1 : ℝ) / 2 < Real.log 2 := by
    have := Real.log_two_gt_d9; linarith
  have : E * Real.sqrt m ≤ (Real.sqrt m / 2) * Real.sqrt m := by
    apply mul_le_mul_of_nonneg_right _ hs.le; linarith
  calc E * Real.sqrt m ≤ (Real.sqrt m / 2) * Real.sqrt m := this
    _ = m * (1 / 2) := by rw [div_mul_eq_mul_div, hss]; ring
    _ < m * Real.log 2 := by apply mul_lt_mul_of_pos_left hl; linarith

end R2C
end H10NumberFields
