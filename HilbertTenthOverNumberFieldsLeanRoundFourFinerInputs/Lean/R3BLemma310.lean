import Mathproof.H10NumberFields.R3BPheidas

/-!
# the proof of Lemma 3.10 (arXiv 2612.08971, §A.2), reduced to its
class-group/CRT half

`R2D.Gap_Lemma310_proof : L4.LemmaA3 → Gap_Rumely → Lemma310` is reduced here to the strictly
smaller, purely algebraic statement `Gap_Lemma310_CRT` (the "Conversely, …" paragraph of the proof,
l.1912–1925: class-group representatives `J_a`, the integer `c`, scaling `g` by a square, and the
Chinese remainder theorem for the `e_i`). Everything about Diophantine definability is proved:

* `cert_cond` : the "Suppose these conditions hold" direction (l.1897–1910), a valuation argument
  using only that `D` has no element of negative odd valuation;
* `diophPred_cert` : the certificate (`g = g' s²`, `∑ eᵢ = 1`, `g'`, `c² e₀² / g'`,
  `c² (eᵢ tᵢⱼ)² / g'` in `D`) is a positive existential condition;
* `diophPred_local` : the local alternatives at the places of `S_c` ("`v(g)` even or some row in
  `m_v`") are Diophantine from Rumely's valuation rings (l.1926–1930);
* `lemma310_of_CRT : L4.LemmaA3 → R2D.Gap_Rumely → Gap_Lemma310_CRT → R2D.Lemma310`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3B

open NumberField IsDedekindDomain Manin72Full.Dioph MvPolynomial

section Defs

variable {k : Type} [Field k] [NumberField k]

/-- `x ∈ 𝓞 k`. -/
def IsInt (x : k) : Prop := ∃ a : 𝓞 k, algebraMap (𝓞 k) k a = x

/-- The entry `t_{ij}` of the array coded by `x`. -/
def ent {q r : ℕ} (x : Fin (q * r + 1) → k) (i : Fin q) (j : Fin r) : k :=
  x (Fin.castSucc (finProdFinEquiv (i, j)))

/-- The certificate of the proof of Lemma 3.10 (l.1890–1895), for a set `Dset`, the integer `c`, an
array `x` (last coordinate `g`), square-class representative `g'` (`g = g' s²`) and coefficients
`e₀, …, e_q` with `∑ eᵢ = 1`. -/
def Cert (Dset : k → Prop) (c : k) {q r : ℕ} (x : Fin (q * r + 1) → k) (g' s : k)
    (e : Fin (q + 1) → k) : Prop :=
  s ≠ 0 ∧ g' ≠ 0 ∧ x (Fin.last _) = g' * s ^ 2 ∧ ∑ i, e i = 1 ∧ Dset g' ∧
    Dset (c ^ 2 * e 0 ^ 2 / g') ∧ ∀ i : Fin q, ∀ j : Fin r, Dset (c ^ 2 * (e i.succ * ent x i j) ^ 2 / g')

theorem Cert.mono {Dset Dset' : k → Prop} (h : ∀ y, Dset y → Dset' y) {c : k} {q r : ℕ}
    {x : Fin (q * r + 1) → k} {g' s : k} {e : Fin (q + 1) → k} (hc : Cert Dset c x g' s e) :
    Cert Dset' c x g' s e := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := hc
  exact ⟨h1, h2, h3, h4, h _ h5, h _ h6, fun i j => h _ (h7 i j)⟩

end Defs

/-- **Gap: the class-group / CRT half of the proof of Lemma 3.10** (arXiv 2612.08971, §A.2,
l.1912–1925). There are a non-zero `c ∈ 𝓞 k` and a finite set `S_c` of places, containing the
places dividing `c`, such that whenever every place `v ∉ S_c` with `v(g)` odd has a row of the
array in `m_v`, there are `g' ∈ g k^{×2}` and `e₀ + ⋯ + e_q = 1` with `g'`, `c² e₀² / g'` and all
`c² (eᵢ tᵢⱼ)² / g'` integral. (Proof in the paper: `(g) = I J²`, `J ∼ J_a`, `v(c) > max v(J_a)`,
CRT for the `eᵢ`.) Purely algebraic: no Diophantine definability is involved. -/
def Gap_Lemma310_CRT : Prop :=
  ∀ (k : Type) [Field k] [NumberField k], ∃ (c : 𝓞 k) (Sc : Finset (HeightOneSpectrum (𝓞 k))),
    c ≠ 0 ∧ (∀ v ∉ Sc, ord k v (algebraMap (𝓞 k) k c) = 0) ∧
    ∀ q r : ℕ, 0 < q → ∀ x : Fin (q * r + 1) → k, R2D.Lemma310Cond k (↑Sc) q r x →
      ∃ g' s : k, ∃ e : Fin (q + 1) → k, Cert IsInt (algebraMap (𝓞 k) k c) x g' s e

section Valuation

variable {k : Type} [Field k] [NumberField k]

theorem inMax_iff_val (v : HeightOneSpectrum (𝓞 k)) (x : k) :
    R2D.InMax k v x ↔ v.valuation k x < 1 := by
  unfold R2D.InMax
  by_cases hx : x = 0
  · simp [hx]
  · have hne : v.valuation k x ≠ 0 := (Valuation.ne_zero_iff _).mpr hx
    have : WithZero.log (v.valuation k x) < 0 ↔ v.valuation k x < 1 := by
      rw [WithZero.log_lt_iff_lt_exp hne]; simp
    unfold ord
    constructor
    · rintro (h | h)
      · exact absurd h hx
      · exact this.mp (by omega)
    · intro h; right; have := this.mpr h; omega

/-- **The "Suppose these conditions hold" direction of Lemma 3.10** (l.1897–1910). -/
theorem cert_cond {Dset : k → Prop}
    (hD : ∀ y, Dset y → ∀ v : HeightOneSpectrum (𝓞 k), ¬ (ord k v y < 0 ∧ Odd (ord k v y)))
    {c : k} (hc : c ≠ 0) (Sc : Set (HeightOneSpectrum (𝓞 k))) (hcS : ∀ v ∉ Sc, ord k v c = 0)
    {q r : ℕ} {x : Fin (q * r + 1) → k} {g' s : k} {e : Fin (q + 1) → k}
    (h : Cert Dset c x g' s e) : R2D.Lemma310Cond k Sc q r x := by
  obtain ⟨hs, hg', hg, hsum, hDg, hD0, hDij⟩ := h
  refine ⟨by rw [hg]; exact mul_ne_zero hg' (pow_ne_zero 2 hs), fun v hv hodd => ?_⟩
  have hcv := hcS v hv
  rw [hg, R2D.ord_mul v hg' (pow_ne_zero 2 hs), R2D.ord_pow v hs] at hodd
  have hodd' : Odd (ord k v g') := by
    obtain ⟨m, hm⟩ := hodd; exact ⟨m - ord k v s, by push_cast at hm; omega⟩
  have hpos : 0 < ord k v g' := by
    have h1 := hD _ hDg v
    obtain ⟨m, hm⟩ := hodd'
    by_contra hle
    exact h1 ⟨by omega, ⟨m, hm⟩⟩
  -- a non-zero `c² y² / g'` in `D` forces `v(y) ≥ 1`
  have key : ∀ y : k, Dset (c ^ 2 * y ^ 2 / g') → R2D.InMax k v y := by
    intro y hy
    by_cases hy0 : y = 0
    · exact Or.inl hy0
    right
    have hne : c ^ 2 * y ^ 2 ≠ 0 := mul_ne_zero (pow_ne_zero 2 hc) (pow_ne_zero 2 hy0)
    have ho : ord k v (c ^ 2 * y ^ 2 / g') = 2 * ord k v y - ord k v g' := by
      rw [R2D.ord_div v hne hg', R2D.ord_mul v (pow_ne_zero 2 hc) (pow_ne_zero 2 hy0),
        R2D.ord_pow v hc, R2D.ord_pow v hy0, hcv]
      push_cast; ring
    have h1 := hD _ hy v
    rw [ho] at h1
    obtain ⟨m, hm⟩ := hodd'
    by_contra hle
    exact h1 ⟨by omega, ⟨ord k v y - m - 1, by omega⟩⟩
  have h0 : R2D.InMax k v (e 0) := key _ hD0
  have hrows : ∀ i : Fin q, ∀ j : Fin r, R2D.InMax k v (e i.succ * ent x i j) :=
    fun i j => key _ (hDij i j)
  -- some `e_i`, `i ≥ 1`, is not in `m_v`
  have hex : ∃ i : Fin q, ¬ R2D.InMax k v (e i.succ) := by
    by_contra hall
    push_neg at hall
    have hlt : v.valuation k (∑ i, e i) < 1 := by
      rw [Fin.sum_univ_succ]
      refine Valuation.map_add_lt _ ((inMax_iff_val v _).mp h0) ?_
      exact Valuation.map_sum_lt _ one_ne_zero (fun i _ => (inMax_iff_val v _).mp (hall i))
    rw [hsum, map_one] at hlt
    exact lt_irrefl _ hlt
  obtain ⟨i, hi⟩ := hex
  refine ⟨i, fun j => ?_⟩
  unfold R2D.InMax at hi
  push_neg at hi
  obtain ⟨hei, hle⟩ := hi
  rcases hrows i j with h | h
  · exact Or.inl ((mul_eq_zero.mp h).resolve_left hei)
  · by_cases ht : ent x i j = 0
    · exact Or.inl ht
    · right
      rw [R2D.ord_mul v hei ht] at h
      simp only [ent] at h
      omega

end Valuation

/-! ## Diophantine closure of the certificate -/

section Dioph

variable {k : Type} [Field k] [NumberField k]

theorem diophPred_unary {Dset : k → Prop} {S : Set (Fin 1 → k)} (hS : IsDiophantine k S)
    (hDS : ∀ y, Dset y ↔ (fun _ => y) ∈ S) : DiophPred (fun v : Unit → k => Dset (v ())) := by
  have := L4.diophPred_comap (fun _ : Fin 1 => ()) (L4.diophPred_of_isDiophantine hS)
  exact DiophPred.congr (fun v => (hDS (v ())).symm) this

theorem diophPred_cert {Dset : k → Prop} (hD : DiophPred (fun v : Unit → k => Dset (v ())))
    (c : k) (q r : ℕ) :
    DiophPred (fun x : Fin (q * r + 1) → k => ∃ g' s : k, ∃ e : Fin (q + 1) → k,
      Cert Dset c x g' s e) := by
  classical
  -- witnesses: inl 0 = g', inl 1 = g'⁻¹, inl 2 = s, inl 3 = s⁻¹, inr i = eᵢ
  have hv : ∀ a, IsPolyFun (fun y : Fin (q * r + 1) ⊕ (Fin 4 ⊕ Fin (q + 1)) → k => y a) :=
    fun a => IsPolyFun.var a
  have hQ : DiophPred (fun y : Fin (q * r + 1) ⊕ (Fin 4 ⊕ Fin (q + 1)) → k =>
      y (Sum.inr (Sum.inl 2)) * y (Sum.inr (Sum.inl 3)) = 1 ∧
      y (Sum.inr (Sum.inl 0)) * y (Sum.inr (Sum.inl 1)) = 1 ∧
      y (Sum.inl (Fin.last _)) = y (Sum.inr (Sum.inl 0)) * y (Sum.inr (Sum.inl 2)) ^ 2 ∧
      ∑ i, y (Sum.inr (Sum.inr i)) = 1 ∧
      Dset (y (Sum.inr (Sum.inl 0))) ∧
      Dset (c ^ 2 * y (Sum.inr (Sum.inr 0)) ^ 2 * y (Sum.inr (Sum.inl 1))) ∧
      ∀ i ∈ (Finset.univ : Finset (Fin q)), ∀ j ∈ (Finset.univ : Finset (Fin r)),
        Dset (c ^ 2 * (y (Sum.inr (Sum.inr i.succ)) *
          y (Sum.inl (Fin.castSucc (finProdFinEquiv (i, j))))) ^ 2 *
          y (Sum.inr (Sum.inl 1)))) := by
    have c1 := DiophPred.eq ((hv (Sum.inr (Sum.inl 2))).mul (hv (Sum.inr (Sum.inl 3))))
      (IsPolyFun.const (1 : k))
    have c2 := DiophPred.eq ((hv (Sum.inr (Sum.inl 0))).mul (hv (Sum.inr (Sum.inl 1))))
      (IsPolyFun.const (1 : k))
    have c3 := DiophPred.eq (hv (Sum.inl (Fin.last _)))
      ((hv (Sum.inr (Sum.inl 0))).mul ((hv (Sum.inr (Sum.inl 2))).pow 2))
    have c4 := DiophPred.eq (R2C.isPolyFun_sum (Finset.univ : Finset (Fin (q + 1)))
      (fun i (y : Fin (q * r + 1) ⊕ (Fin 4 ⊕ Fin (q + 1)) → k) => y (Sum.inr (Sum.inr i)))
      (fun i => hv _)) (IsPolyFun.const (1 : k))
    have c5 := DiophPred.of_unary (Ψ := Dset) hD (hv (Sum.inr (Sum.inl 0)))
    have c6 := DiophPred.of_unary (Ψ := Dset) hD
      (((IsPolyFun.const (c ^ 2)).mul ((hv (Sum.inr (Sum.inr 0))).pow 2)).mul
        (hv (Sum.inr (Sum.inl 1))))
    have c7 := diophPred_finset_forall (Finset.univ : Finset (Fin q)) (fun i _ =>
      diophPred_finset_forall (Finset.univ : Finset (Fin r)) (fun j _ =>
        DiophPred.of_unary (Ψ := Dset) hD
          (((IsPolyFun.const (c ^ 2)).mul (((hv (Sum.inr (Sum.inr i.succ))).mul
            (hv (Sum.inl (Fin.castSucc (finProdFinEquiv (i, j)))))).pow 2)).mul
            (hv (Sum.inr (Sum.inl 1))))))
    exact c1.and (c2.and (c3.and (c4.and (c5.and (c6.and c7)))))
  have hE := DiophPred.exists_ (β := Fin 4 ⊕ Fin (q + 1)) hQ
  refine DiophPred.congr (fun x => ?_) hE
  simp only [Sum.elim_inl, Sum.elim_inr, Finset.mem_univ, true_implies]
  constructor
  · rintro ⟨u, h1, h2, h3, h4, h5, h6, h7⟩
    have hs : u (Sum.inl 2) ≠ 0 := left_ne_zero_of_mul_eq_one h1
    have hg : u (Sum.inl 0) ≠ 0 := left_ne_zero_of_mul_eq_one h2
    have hinv : u (Sum.inl 1) = (u (Sum.inl 0))⁻¹ := eq_inv_of_mul_eq_one_right h2
    refine ⟨u (Sum.inl 0), u (Sum.inl 2), fun i => u (Sum.inr i), hs, hg, h3, h4, h5, ?_, ?_⟩
    · rw [div_eq_mul_inv, ← hinv]; exact h6
    · intro i j
      rw [div_eq_mul_inv, ← hinv]
      exact h7 i j
  · rintro ⟨g', s, e, hs, hg, h3, h4, h5, h6, h7⟩
    refine ⟨Sum.elim ![g', g'⁻¹, s, s⁻¹] e, ?_⟩
    simp only [Sum.elim_inl, Sum.elim_inr]
    refine ⟨by simp [hs], by simp [hg], by simpa using h3, h4, by simpa using h5, ?_, ?_⟩
    · simpa [div_eq_mul_inv] using h6
    · intro i j
      have := h7 i j
      simpa [div_eq_mul_inv, ent] using this

end Dioph

/-! ## Local alternatives at the places of `S_c` (Rumely) -/

section Local

variable {k : Type} [Field k] [NumberField k]

theorem exists_ord_one (v : HeightOneSpectrum (𝓞 k)) : ∃ π : k, π ≠ 0 ∧ ord k v π = 1 := by
  obtain ⟨π, hπ⟩ := v.valuation_exists_uniformizer k
  refine ⟨π, ?_, ?_⟩
  · intro h; rw [h, map_zero] at hπ; exact WithZero.exp_ne_zero hπ.symm
  · unfold ord; rw [hπ]; simp

theorem ord_zpow (v : HeightOneSpectrum (𝓞 k)) (x : k) (n : ℤ) :
    ord k v (x ^ n) = n * ord k v x := by
  unfold ord
  rw [map_zpow₀, WithZero.log_zpow]
  simp only [smul_eq_mul]; ring

/-- `v(g)` even, existentially: `g = u y²` with `u` a unit at `v`. -/
def EvenP (v : HeightOneSpectrum (𝓞 k)) (g : k) : Prop :=
  ∃ y y' u u' : k, y * y' = 1 ∧ u * u' = 1 ∧ 0 ≤ ord k v u ∧ 0 ≤ ord k v u' ∧ g = u * y ^ 2

theorem evenP_iff (v : HeightOneSpectrum (𝓞 k)) {g : k} (hg : g ≠ 0) :
    EvenP v g ↔ Even (ord k v g) := by
  constructor
  · rintro ⟨y, y', u, u', hy, hu, hu1, hu2, rfl⟩
    have hy0 : y ≠ 0 := left_ne_zero_of_mul_eq_one hy
    have hu0 : u ≠ 0 := left_ne_zero_of_mul_eq_one hu
    have hu0' : u' ≠ 0 := right_ne_zero_of_mul_eq_one hu
    have h1 := congrArg (ord k v) hu
    rw [R2D.ord_mul v hu0 hu0', ord_one'] at h1
    rw [R2D.ord_mul v hu0 (pow_ne_zero 2 hy0), R2D.ord_pow v hy0]
    exact ⟨ord k v y, by push_cast; omega⟩
  · rintro ⟨m, hm⟩
    obtain ⟨π, hπ0, hπ⟩ := exists_ord_one v
    have hy0 : π ^ m ≠ 0 := zpow_ne_zero m hπ0
    have hy2 : (π ^ m) ^ 2 ≠ 0 := pow_ne_zero 2 hy0
    refine ⟨π ^ m, (π ^ m)⁻¹, g / (π ^ m) ^ 2, (g / (π ^ m) ^ 2)⁻¹, mul_inv_cancel₀ hy0,
      mul_inv_cancel₀ (div_ne_zero hg hy2), ?_, ?_, (div_mul_cancel₀ g hy2).symm⟩
    · rw [R2D.ord_div v hg hy2, R2D.ord_pow v hy0, ord_zpow, hπ]; push_cast; omega
    · rw [← one_div, R2D.ord_div v one_ne_zero (div_ne_zero hg hy2), ord_one',
        R2D.ord_div v hg hy2, R2D.ord_pow v hy0, ord_zpow, hπ]; push_cast; omega

theorem inMax_iff_ord (v : HeightOneSpectrum (𝓞 k)) {π : k} (hπ0 : π ≠ 0) (hπ : ord k v π = 1)
    (x : k) : R2D.InMax k v x ↔ 0 ≤ ord k v (x * π⁻¹) := by
  by_cases hx : x = 0
  · simp [hx, R2D.InMax, R2D.ord_zero']
  · rw [← div_eq_mul_inv, R2D.ord_div v hx hπ0, hπ]
    unfold R2D.InMax
    constructor
    · rintro (h | h)
      · exact absurd h hx
      · omega
    · intro h; right; omega

/-- The local alternatives at the places of `S_c` (l.1926–1930) are Diophantine. -/
theorem diophPred_local (gR : R2D.Gap_Rumely) (Sc : Finset (HeightOneSpectrum (𝓞 k)))
    (q r : ℕ) :
    DiophPred (fun x : Fin (q * r + 1) → k => ∀ v ∈ Sc,
      EvenP v (x (Fin.last _)) ∨ ∃ i ∈ (Finset.univ : Finset (Fin q)),
        ∀ j ∈ (Finset.univ : Finset (Fin r)), R2D.InMax k v (ent x i j)) := by
  classical
  refine diophPred_finset_forall _ (fun v _ => ?_)
  have hR : DiophPred (fun y : Unit → k => 0 ≤ ord k v (y ())) :=
    diophPred_unary (gR k v) (fun y => Iff.rfl)
  obtain ⟨π, hπ0, hπ⟩ := exists_ord_one v
  -- `EvenP`
  have hEv : DiophPred (fun x : Fin (q * r + 1) → k => EvenP v (x (Fin.last _))) := by
    have hv : ∀ a, IsPolyFun (fun y : Fin (q * r + 1) ⊕ Fin 4 → k => y a) :=
      fun a => IsPolyFun.var a
    have hQ : DiophPred (fun y : Fin (q * r + 1) ⊕ Fin 4 → k =>
        y (Sum.inr 0) * y (Sum.inr 1) = 1 ∧ y (Sum.inr 2) * y (Sum.inr 3) = 1 ∧
        0 ≤ ord k v (y (Sum.inr 2)) ∧ 0 ≤ ord k v (y (Sum.inr 3)) ∧
        y (Sum.inl (Fin.last _)) = y (Sum.inr 2) * y (Sum.inr 0) ^ 2) :=
      (DiophPred.eq ((hv _).mul (hv _)) (IsPolyFun.const 1)).and
        ((DiophPred.eq ((hv _).mul (hv _)) (IsPolyFun.const 1)).and
          ((DiophPred.of_unary (Ψ := fun t => 0 ≤ ord k v t) hR (hv _)).and ((DiophPred.of_unary (Ψ := fun t => 0 ≤ ord k v t) hR (hv _)).and
            (DiophPred.eq (hv _) ((hv _).mul ((hv _).pow 2))))))
    have hE := DiophPred.exists_ (β := Fin 4) hQ
    refine DiophPred.congr (fun x => ?_) hE
    unfold EvenP
    simp only [Sum.elim_inl, Sum.elim_inr]
    constructor
    · rintro ⟨z, h⟩; exact ⟨z 0, z 1, z 2, z 3, h⟩
    · rintro ⟨y, y', u, u', h⟩; exact ⟨![y, y', u, u'], by simpa using h⟩
  have hRow : DiophPred (fun x : Fin (q * r + 1) → k => ∃ i ∈ (Finset.univ : Finset (Fin q)),
      ∀ j ∈ (Finset.univ : Finset (Fin r)), R2D.InMax k v (ent x i j)) := by
    refine diophPred_finset_exists _ (fun i _ => diophPred_finset_forall _ (fun j _ => ?_))
    have := DiophPred.of_unary (Ψ := fun t => 0 ≤ ord k v t) hR (α := Fin (q * r + 1))
      ((IsPolyFun.var (Fin.castSucc (finProdFinEquiv (i, j)))).mul (IsPolyFun.const π⁻¹))
    exact DiophPred.congr (fun x => (inMax_iff_ord v hπ0 hπ _).symm) this
  exact diophPred_or hEv hRow

end Local

/-! ## Lemma 3.10 -/

theorem lemma310_of_CRT (hA3 : L4.LemmaA3) (gR : R2D.Gap_Rumely) (gC : Gap_Lemma310_CRT) :
    R2D.Lemma310 := by
  intro k _ _
  classical
  obtain ⟨S, hSd, hSint, hSno⟩ := hA3 k
  obtain ⟨c, Sc, hc0, hcS, hconv⟩ := gC k
  let Dset : k → Prop := fun y => (fun _ => y) ∈ S
  have hDd : DiophPred (fun v : Unit → k => Dset (v ())) := diophPred_unary hSd (fun _ => Iff.rfl)
  have hDno : ∀ y, Dset y → ∀ v : HeightOneSpectrum (𝓞 k), ¬ (ord k v y < 0 ∧ Odd (ord k v y)) :=
    fun y hy v => hSno _ hy v
  have hDint : ∀ y, IsInt y → Dset y := by
    rintro y ⟨a, rfl⟩; exact hSint a
  have hcF : (algebraMap (𝓞 k) k c) ≠ 0 :=
    (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 k) k)).mpr hc0
  -- `Cond S_c` = existence of a certificate
  have hcond : ∀ q r : ℕ, 0 < q → ∀ x : Fin (q * r + 1) → k,
      R2D.Lemma310Cond k (↑Sc) q r x ↔
        ∃ g' s : k, ∃ e : Fin (q + 1) → k, Cert Dset (algebraMap (𝓞 k) k c) x g' s e := by
    intro q r hq x
    constructor
    · intro h
      obtain ⟨g', s, e, hce⟩ := hconv q r hq x h
      exact ⟨g', s, e, hce.mono hDint⟩
    · rintro ⟨g', s, e, hce⟩
      exact cert_cond hDno hcF (↑Sc) (fun v hv => hcS v hv) hce
  refine ⟨Sc, fun q r hq => ⟨?_, ?_⟩⟩
  · refine L4.isDiophantine_of_diophPred (DiophPred.congr (fun x => (hcond q r hq x).symm) ?_)
    exact diophPred_cert hDd _ q r
  · refine L4.isDiophantine_of_diophPred
      (DiophPred.congr (fun x => ?_) ((diophPred_cert hDd (algebraMap (𝓞 k) k c) q r).and
        (diophPred_local gR Sc q r)))

    rw [← hcond q r hq x]
    constructor
    · rintro ⟨⟨hg, hS⟩, hloc⟩
      refine ⟨hg, fun v _ hodd => ?_⟩
      by_cases hv : v ∈ Sc
      · rcases hloc v hv with he | ⟨i, -, hi⟩
        · exact absurd ((evenP_iff v hg).mp he) (Int.not_even_iff_odd.mpr hodd)
        · exact ⟨i, fun j => hi j (Finset.mem_univ _)⟩
      · exact hS v hv hodd
    · rintro ⟨hg, hall⟩
      refine ⟨⟨hg, fun v _ hodd => hall v (Set.notMem_empty v) hodd⟩, fun v _ => ?_⟩
      by_cases he : Even (ord k v (x (Fin.last _)))
      · exact Or.inl ((evenP_iff v hg).mpr he)
      · obtain ⟨i, hi⟩ := hall v (Set.notMem_empty v) (Int.not_even_iff_odd.mp he)
        exact Or.inr ⟨i, Finset.mem_univ _, fun j _ => hi j⟩

/-- `R2D.Gap_Lemma310_proof` with its Diophantine part proved: only the class-group/CRT half
remains. -/
theorem gap_Lemma310_proof_of_CRT (gC : Gap_Lemma310_CRT) : R2D.Gap_Lemma310_proof :=
  fun hA3 gR => lemma310_of_CRT hA3 gR gC

end R3B
end H10NumberFields

#print axioms H10NumberFields.R3B.lemma310_of_CRT
#print axioms H10NumberFields.R3B.gap_Lemma310_proof_of_CRT
