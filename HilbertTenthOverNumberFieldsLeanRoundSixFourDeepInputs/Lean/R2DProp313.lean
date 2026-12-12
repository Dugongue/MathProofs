import Mathproof.H10NumberFields.L3Section3
import Mathproof.H10NumberFields.L4LemmaA3

/-!
# reduction of `Gap_Prop313` (arXiv 2612.08971, Lemma 3.3 + Proposition 3.13)

K1 check (BRIEF2): `Gap_Prop313` is *existential* in the curve data (`∃ D : CurveData K, ∃ C, …`),
so weak `CurveData` fields cannot make it false; its four conclusions match Proposition 3.13
(contacts containing `N(δ)` = "residue characteristic divides `N(δ)`"; the witness clause includes
`δ = 0`, which Lemma 3.6(2) covers). No structure change is needed.

Here `Gap_Prop313` is reduced to strictly smaller, separately named statements:

* `Gap_KMM20`   : [KMM+20, Thm. 1.4] (constellations in prime elements of positive relative upper
  density), published (arXiv 2012.15669).
* `Lemma310`    : Lemma 3.10 (simultaneous congruences at odd valuations), with its proof
  `Gap_Lemma310_proof : L4.LemmaA3 → Gap_Rumely → Lemma310` (§A.2), so that the unpublished
  [BB26-Th, Thm. A] enters only through `L4.Gap_BB26Th_ThmA`.
* `Gap_Rumely`  : valuation rings are Diophantine [Rum80, §3].
* `Gap_Siegel4` : totally positive elements are sums of four squares [Sie21].
* `Gap_Sec3Setup` : given the three Diophantine tools, Lemma 3.3 (§A.1), the §3.1 coding, Lemma 3.6,
  the Chebotarev half of Lemma 3.8 and Definition 3.11 produce a `Sec3Setup`: a Diophantine `C`
  squeezed between "strongly admissible with good contacts dividing `δ`" and Prop. 3.13's
  conclusions, with the good prime elements of positive relative upper density.

Proved here (standard axioms): Lemma 3.8 from `Gap_KMM20` + density, **Lemma 3.9** and the
witness half of **Proposition 3.13** (`witness`), and `gap_Prop313_of_subgaps`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2D

open NumberField IsDedekindDomain

/-! ## Valuation helpers -/

section ordHelpers

variable {K : Type} [Field K] [NumberField K]

theorem ord_mul (v : HeightOneSpectrum (𝓞 K)) {x y : K} (hx : x ≠ 0) (hy : y ≠ 0) :
    ord K v (x * y) = ord K v x + ord K v y := by
  unfold ord
  rw [map_mul, WithZero.log_mul ((Valuation.ne_zero_iff _).mpr hx)
    ((Valuation.ne_zero_iff _).mpr hy)]
  ring

theorem ord_div (v : HeightOneSpectrum (𝓞 K)) {x y : K} (hx : x ≠ 0) (hy : y ≠ 0) :
    ord K v (x / y) = ord K v x - ord K v y := by
  rw [div_eq_mul_inv, ord_mul v hx (inv_ne_zero hy)]
  have h1 : ord K v y⁻¹ = - ord K v y := by
    unfold ord
    rw [map_inv₀, WithZero.log_inv]
  rw [h1]; ring

theorem ord_pow (v : HeightOneSpectrum (𝓞 K)) {x : K} (hx : x ≠ 0) (n : ℕ) :
    ord K v (x ^ n) = n * ord K v x := by
  induction n with
  | zero => simp [ord]
  | succ n ih =>
    rw [pow_succ, ord_mul v (pow_ne_zero _ hx) hx, ih]
    push_cast; ring

theorem ord_alg_nonneg (v : HeightOneSpectrum (𝓞 K)) (r : 𝓞 K) :
    0 ≤ ord K v (algebraMap (𝓞 K) K r) := by
  unfold ord
  by_cases hr : r = 0
  · simp [hr]
  · have hne : v.valuation K (algebraMap (𝓞 K) K r) ≠ 0 := by
      rw [Ne, map_eq_zero]
      exact (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 K) K)).mpr hr
    have hle : v.valuation K (algebraMap (𝓞 K) K r) ≤ 1 :=
      HeightOneSpectrum.valuation_le_one (K := K) v r
    have := (WithZero.log_le_log hne one_ne_zero).mpr hle
    simp only [WithZero.log_one] at this
    omega

theorem ord_alg_eq_zero (v : HeightOneSpectrum (𝓞 K)) {r : 𝓞 K} (hr : r ∉ v.asIdeal) :
    ord K v (algebraMap (𝓞 K) K r) = 0 := by
  unfold ord
  rw [(HeightOneSpectrum.valuation_eq_one_iff_notMem (K := K) v).mpr hr]
  simp

theorem one_le_ord_alg (v : HeightOneSpectrum (𝓞 K)) {r : 𝓞 K} (hr0 : r ≠ 0)
    (hr : r ∈ v.asIdeal) : 1 ≤ ord K v (algebraMap (𝓞 K) K r) := by
  have hne : v.valuation K (algebraMap (𝓞 K) K r) ≠ 0 := by
    rw [Ne, map_eq_zero]
    exact (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 K) K)).mpr hr0
  have hlt : v.valuation K (algebraMap (𝓞 K) K r) < 1 :=
    (HeightOneSpectrum.valuation_lt_one_iff_mem (K := K) v r).mpr hr
  have : WithZero.log (v.valuation K (algebraMap (𝓞 K) K r)) < 0 := by
    rw [WithZero.log_lt_iff_lt_exp hne]; simpa using hlt
  unfold ord
  omega

theorem mem_of_ord_pos (v : HeightOneSpectrum (𝓞 K)) {r : 𝓞 K}
    (h : 0 < ord K v (algebraMap (𝓞 K) K r)) : r ∈ v.asIdeal := by
  by_contra hr
  rw [ord_alg_eq_zero v hr] at h
  exact lt_irrefl _ h

theorem ord_natCast_nonneg (v : HeightOneSpectrum (𝓞 K)) (n : ℕ) : 0 ≤ ord K v (n : K) := by
  have := ord_alg_nonneg v (n : 𝓞 K)
  rwa [map_natCast] at this

end ordHelpers

/-! ## The named sub-gaps -/

section defs

variable (K : Type) [Field K] [NumberField K]

/-- `π` is totally positive. -/
def IsTotPos (π : 𝓞 K) : Prop := ∀ τ : K →+* ℝ, 0 < τ (algebraMap (𝓞 K) K π)

/-- Prime elements of `𝓞 K` in the box of side `X` (sup norm of the coordinates in the fixed
`ℤ`-basis `RingOfIntegers.basis K`). -/
def primeBox (X : ℕ) : Set (𝓞 K) :=
  {x | Prime x ∧ ∀ i, |(RingOfIntegers.basis K).repr x i| ≤ (X : ℤ)}

/-- Positive relative upper density among prime elements, counted in boxes
(`limsup_X #(P ∩ box_X) / #(primes ∩ box_X) > 0`), as in [KMM+20]. -/
def PosRelUpperDensity (P : Set (𝓞 K)) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ X₀ : ℕ, ∃ X : ℕ, X₀ ≤ X ∧
    c * ((primeBox K X).ncard : ℝ) ≤ ((P ∩ primeBox K X).ncard : ℝ)

/-- `x ∈ m_v` (with `0 ∈ m_v`; `ord` has junk value `0` at `0`). -/
def InMax (v : HeightOneSpectrum (𝓞 K)) (x : K) : Prop := x = 0 ∨ 0 < ord K v x

/-- The condition of Lemma 3.10 on `g = x_last ∈ K^×` and a `q × r` array `t_{ij}`: at every
`v ∉ Sc` with `v(g)` odd, some row has all its entries in `m_v`. -/
def Lemma310Cond (Sc : Set (HeightOneSpectrum (𝓞 K))) (q r : ℕ) (x : Fin (q * r + 1) → K) :
    Prop :=
  x (Fin.last _) ≠ 0 ∧ ∀ v, v ∉ Sc → Odd (ord K v (x (Fin.last _))) →
    ∃ i : Fin q, ∀ j : Fin r, InMax K v (x (Fin.castSucc (finProdFinEquiv (i, j))))

end defs

/-- **[KMM+20, Thm. 1.4]** (W. Kai, M. Mimura, A. Munemasa, S. Seki, K. Yoshino, "Constellations
in prime elements of number fields", arXiv 2012.15669v2), as used in the proof of Lemma 3.8 of
arXiv 2612.08971: a set of prime elements of positive relative upper density contains a copy
`β + k·B` of every finite `B ⊆ 𝓞 K` with `k` a positive integer. (Pairwise non-associateness,
also part of the cited theorem, is not needed downstream and is dropped.) Published; open here
only because it is not in Mathlib. -/
def Gap_KMM20 : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (P : Set (𝓞 K)), (∀ π ∈ P, Prime π) →
    PosRelUpperDensity K P → ∀ B : Finset (𝓞 K), ∃ (β : 𝓞 K) (k : ℕ), 0 < k ∧
      ∀ b ∈ B, β + (k : 𝓞 K) * b ∈ P

/-- **Lemma 3.10** (arXiv 2612.08971, p. 20; proof §A.2): for every number field `k` there is a
finite set `Sc` of finite places such that, for all array dimensions (`q ≥ 1` rows, `r` columns),
the condition `Lemma310Cond` is Diophantine over `k`; so is the condition with no exceptional
places. -/
def Lemma310 : Prop :=
  ∀ (k : Type) [Field k] [NumberField k], ∃ Sc : Finset (HeightOneSpectrum (𝓞 k)),
    ∀ q r : ℕ, 0 < q →
      IsDiophantine k {x | Lemma310Cond k (↑Sc) q r x} ∧
      IsDiophantine k {x | Lemma310Cond k ∅ q r x}

/-- **Rumely** [Rum80, §3, pp. 203–204]: the valuation ring of a finite place is Diophantine. -/
def Gap_Rumely : Prop :=
  ∀ (k : Type) [Field k] [NumberField k] (v : HeightOneSpectrum (𝓞 k)),
    IsDiophantine k {x : Fin 1 → k | 0 ≤ ord k v (x 0)}

/-- **Siegel** [Sie21] (Math. Z. 11 (1921)): every totally positive element of a number field
is a sum of four squares (for `k` with no real place: every element). -/
def Gap_Siegel4 : Prop :=
  ∀ (k : Type) [Field k] [NumberField k] (x : k), (∀ τ : k →+* ℝ, 0 < τ x) →
    ∃ a b c d : k, x = a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2

/-- **Gap: proof of Lemma 3.10** (arXiv 2612.08971, §A.2, l.1876–1935): class-group
representatives `J_a`, the integer `c`, the CRT choice of `e_i`, applied to the set `D` of
Lemma A.3, and Rumely's valuation rings for the unrestricted condition. Elementary given its
inputs. The unpublished [BB26-Th, Thm. A] enters only through `L4.LemmaA3`. -/
def Gap_Lemma310_proof : Prop := L4.LemmaA3 → Gap_Rumely → Lemma310

section setup

variable {K : Type} [Field K] [NumberField K]

/-- Strong admissibility (§3.3): admissible shape (`T ∉ Θ`, positive at real places, original
pole bounds) plus the strengthened poles `v(T) ≤ -b'_v` on the enlarged set `S`. The splitting
condition is not included: it follows from the goodness of the contacts. -/
def StrongAdm (M : Marks K) (B : PoleBounds K M) (S : Finset (HeightOneSpectrum (𝓞 K)))
    (b' : HeightOneSpectrum (𝓞 K) → ℕ) (T : K) : Prop :=
  T ∉ M.Θ ∧ (∀ τ : K →+* ℝ, 0 < τ T) ∧ (∀ v ∈ B.Sp, ord K v T ≤ -(B.b v : ℤ)) ∧
    ∀ v ∈ S, ord K v T ≤ -(b' v : ℤ)

/-- The output of §3.1–§3.4 before Lemma 3.9 (arXiv 2612.08971):
* `D` : Lemma 3.3 and the §3.1 coding;
* `S`, `b'` : the enlarged exceptional set of §3.3 (containing `S₀`) and the deeper poles;
* `good v` : `v ∉ S`, `v` splits completely in `HM`, and `λ = σ(a)/a` is a non-cube at some
  `w | v` (Lemma 3.8), so Lemma 3.6(2) applies at `v`;
* `C` : Definition 3.11, Diophantine (Lemma 3.10, Rumely, Siegel), with the two conclusions of
  Prop. 3.13 that do not need witnesses (`C_adm`, `C_contact`: Lemma 3.6(1) + Frobenius), and the
  converse `C_lower` (Lemma 3.6(2) + weak approximation for `f(y)`): a strongly admissible `T`
  whose contacts are good and contain an `N` with `δ ∈ N·O` satisfies `C`;
* `density` : the totally positive prime elements generating good primes have positive relative
  upper density (Chebotarev + unit adjustment + [KMM+20, Prop. 8.17], proof of Lemma 3.8). -/
structure Sec3Setup (H : Type) [Field H] [Algebra K H] (M : Marks K) (B : PoleBounds K M) where
  D : CurveData K
  S : Finset (HeightOneSpectrum (𝓞 K))
  S₀_sub : M.S₀ ⊆ S
  b' : HeightOneSpectrum (𝓞 K) → ℕ
  good : HeightOneSpectrum (𝓞 K) → Prop
  good_notMem : ∀ v, good v → v ∉ S
  C : ℤ × ℤ → ℤ × ℤ → K → Prop
  C_dioph : IsDiophantine K (D.codedSet (t := 1) (fun n₁ n₂ b => C n₁ n₂ (b 0)))
  C_adm : ∀ n₁ n₂ T, C n₁ n₂ T → Admissible H M B T
  C_contact : ∀ n₁ n₂ T, C n₁ n₂ T → eisDelta n₁ n₂ ≠ 0 → ∀ v, IsContactPrime M T v →
    ((eisNorm (eisDelta n₁ n₂) : ℤ) : 𝓞 K) ∈ v.asIdeal
  C_lower : ∀ n₁ n₂ T, StrongAdm M B S b' T → (∀ v, IsContactPrime M T v → good v) →
    ∀ N : ℕ, eisDvd N (eisDelta n₁ n₂) → (∀ v, IsContactPrime M T v → (N : 𝓞 K) ∈ v.asIdeal) →
      C n₁ n₂ T
  density : PosRelUpperDensity K
    {π : 𝓞 K | Prime π ∧ IsTotPos K π ∧ ∀ v : HeightOneSpectrum (𝓞 K), π ∈ v.asIdeal → good v}

end setup

/-- **Gap: Lemma 3.3 (§A.1, [ABHS26, Prop. 3.1]) + §3.1 coding + Lemma 3.6 + Chebotarev half of
Lemma 3.8 + Definition 3.11 + the first two assertions of Proposition 3.13** (arXiv 2612.08971,
pp. 17–21, 24–26), given Lemma 3.10, Rumely and Siegel. -/
def Gap_Sec3Setup : Prop :=
  Lemma310 → Gap_Rumely → Gap_Siegel4 →
    ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
      [FiniteDimensional K H] [IsGalois K H] (M : Marks K) (B : PoleBounds K M),
      Even M.Θ.card → Nonempty (Sec3Setup H M B)

/-! ## Lemma 3.8, Lemma 3.9 and the witness half of Proposition 3.13 -/

section proofs

variable {K : Type} [Field K] [NumberField K]

/-- **Lemma 3.8** (constellation part) from `Gap_KMM20` and the density field. -/
theorem lemma38 (gK : Gap_KMM20) {H : Type} [Field H] [Algebra K H] {M : Marks K}
    {B : PoleBounds K M} (X : Sec3Setup H M B) (Bs : Finset (𝓞 K)) :
    ∃ (β : 𝓞 K) (k : ℕ), 0 < k ∧ ∀ b ∈ Bs, Prime (β + (k : 𝓞 K) * b) ∧
      IsTotPos K (β + (k : 𝓞 K) * b) ∧
      ∀ v : HeightOneSpectrum (𝓞 K), β + (k : 𝓞 K) * b ∈ v.asIdeal → X.good v :=
  gK K {π : 𝓞 K | Prime π ∧ IsTotPos K π ∧ ∀ v : HeightOneSpectrum (𝓞 K), π ∈ v.asIdeal → X.good v}
    (fun _ hπ => hπ.1) X.density Bs

/-- Clearing denominators: a positive integer `y` with every `y² z` (`z ∈ Z`) integral. -/
theorem exists_nat_integral_multiple (Z : Finset K) :
    ∃ n : ℕ, 0 < n ∧ ∀ z ∈ Z, IsIntegral ℤ ((n : K) * z) := by
  obtain ⟨y, hy0, hy⟩ := exists_integral_multiples ℤ ℚ Z
  refine ⟨y.natAbs ^ 2, by positivity, fun z hz => ?_⟩
  have e : ((y.natAbs ^ 2 : ℕ) : K) * z = (y : K) * (y • z) := by
    have hZ2 : ((y.natAbs ^ 2 : ℕ) : ℤ) = y ^ 2 := by
      rw [Nat.cast_pow, Int.natCast_natAbs, sq_abs]
    have h2 : ((y.natAbs ^ 2 : ℕ) : K) = (y : K) ^ 2 := by
      rw [← Int.cast_natCast, hZ2, Int.cast_pow]
    rw [h2, zsmul_eq_mul]
    ring
  rw [e]
  have hyI : IsIntegral ℤ (y : K) := by
    have := isIntegral_algebraMap (R := ℤ) (A := K) (x := y)
    simpa using this
  exact hyI.mul (hy z hz)

/-- **Lemma 3.9 + the witness assertion of Proposition 3.13** (arXiv 2612.08971, pp. 19–21):
for every finite `U` there are `s` and `N_U > 0` with `δ ∈ N_U O ⇒ C(P₁, P₂; s + u)` for all
`u ∈ U`. Proof as in the paper: `s = β/(Dk)` with `β + k·D(u - θ)` good prime elements. -/
theorem witness (gK : Gap_KMM20) {H : Type} [Field H] [Algebra K H] {M : Marks K}
    {B : PoleBounds K M} (X : Sec3Setup H M B) (U : Finset K) :
    ∃ (s : K) (N : ℕ), 0 < N ∧ ∀ n₁ n₂, eisDvd N (eisDelta n₁ n₂) → ∀ u ∈ U,
      X.C n₁ n₂ (s + u) := by
  classical
  -- denominators
  set Z : Finset K := (U ×ˢ M.Θ).image (fun p => p.1 - p.2) with hZ
  obtain ⟨y, hy0, hy⟩ := exists_nat_integral_multiple Z
  set E : ℕ := ∏ w ∈ X.S, (Ideal.absNorm w.asIdeal) ^ (X.b' w + B.b w) with hE
  have hNv0 : ∀ w : HeightOneSpectrum (𝓞 K), Ideal.absNorm w.asIdeal ≠ 0 := by
    intro w
    rw [Ne, Ideal.absNorm_eq_zero_iff]
    exact w.ne_bot
  have hE0 : E ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun w _ => pow_ne_zero _ (hNv0 w))
  set Dn : ℕ := y * E with hDn
  have hDn0 : Dn ≠ 0 := Nat.mul_ne_zero hy0.ne' hE0
  have hDK : (Dn : K) ≠ 0 := Nat.cast_ne_zero.mpr hDn0
  have hint : ∀ z ∈ Z, IsIntegral ℤ ((Dn : K) * z) := by
    intro z hz
    have : (Dn : K) * z = (E : K) * ((y : K) * z) := by rw [hDn]; push_cast; ring
    rw [this]
    have hEI : IsIntegral ℤ (E : K) := by
      have := isIntegral_algebraMap (R := ℤ) (A := K) (x := (E : ℤ))
      simpa using this
    exact hEI.mul (hy z hz)
  -- valuation of `Dn` on `S`
  have hDord : ∀ v ∈ X.S, ((X.b' v + B.b v : ℕ) : ℤ) ≤ ord K v (Dn : K) := by
    intro v hv
    have hNvmem : ((Ideal.absNorm v.asIdeal : ℕ) : 𝓞 K) ∈ v.asIdeal := Ideal.absNorm_mem _
    have hNvK : ((Ideal.absNorm v.asIdeal : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (hNv0 v)
    have h1 : 1 ≤ ord K v ((Ideal.absNorm v.asIdeal : ℕ) : K) := by
      have := one_le_ord_alg v (r := ((Ideal.absNorm v.asIdeal : ℕ) : 𝓞 K))
        (Nat.cast_ne_zero.mpr (hNv0 v)) hNvmem
      rwa [map_natCast] at this
    set R : ℕ := ∏ w ∈ X.S.erase v, (Ideal.absNorm w.asIdeal) ^ (X.b' w + B.b w) with hR
    have hR0 : R ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun w _ => pow_ne_zero _ (hNv0 w))
    have hEsplit : E = (Ideal.absNorm v.asIdeal) ^ (X.b' v + B.b v) * R := by
      rw [hE, hR]; exact (Finset.mul_prod_erase _ _ hv).symm
    have hDsplit : (Dn : K) = ((Ideal.absNorm v.asIdeal : ℕ) : K) ^ (X.b' v + B.b v) *
        ((y * R : ℕ) : K) := by
      rw [hDn, hEsplit]; push_cast; ring
    have hyR : ((y * R : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.mul_ne_zero hy0.ne' hR0)
    rw [hDsplit, ord_mul v (pow_ne_zero _ hNvK) hyR, ord_pow v hNvK]
    have h2 := ord_natCast_nonneg (K := K) v (y * R)
    have h3 : ((X.b' v + B.b v : ℕ) : ℤ) ≤ ((X.b' v + B.b v : ℕ) : ℤ) *
        ord K v ((Ideal.absNorm v.asIdeal : ℕ) : K) :=
      le_mul_of_one_le_right (by positivity) h1
    linarith
  -- the finite set `B` of Lemma 3.9 and the constellation
  let g : Z → 𝓞 K := fun z => ⟨(Dn : K) * z, hint z.1 z.2⟩
  have hg : ∀ z : Z, algebraMap (𝓞 K) K (g z) = (Dn : K) * z := fun _ => rfl
  obtain ⟨β, k, hk, hβ⟩ := lemma38 gK X (Z.attach.image g)
  have hkK : (k : K) ≠ 0 := Nat.cast_ne_zero.mpr hk.ne'
  have hDk : (Dn : K) * k ≠ 0 := mul_ne_zero hDK hkK
  set s : K := algebraMap (𝓞 K) K β / ((Dn : K) * k) with hs
  have hmemZ : ∀ u ∈ U, ∀ θ ∈ M.Θ, u - θ ∈ Z := fun u hu θ hθ =>
    Finset.mem_image.mpr ⟨(u, θ), Finset.mem_product.mpr ⟨hu, hθ⟩, rfl⟩
  -- the numerators
  let π : (u : K) → (θ : K) → u - θ ∈ Z → 𝓞 K := fun u θ h => β + (k : 𝓞 K) * g ⟨u - θ, h⟩
  have hπB : ∀ u θ (h : u - θ ∈ Z), g ⟨u - θ, h⟩ ∈ Z.attach.image g :=
    fun u θ h => Finset.mem_image_of_mem g (Finset.mem_attach _ _)
  have hπ : ∀ u θ (h : u - θ ∈ Z),
      algebraMap (𝓞 K) K (π u θ h) = (s + u - θ) * ((Dn : K) * k) := by
    intro u θ h
    simp only [π, map_add, map_mul, map_natCast, hg, hs]
    field_simp
    ring
  have hπprime : ∀ u θ (h : u - θ ∈ Z), Prime (π u θ h) := fun u θ h => (hβ _ (hπB u θ h)).1
  have hπ0 : ∀ u θ (h : u - θ ∈ Z), algebraMap (𝓞 K) K (π u θ h) ≠ 0 := by
    intro u θ h
    rw [Ne, map_eq_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 K) K)]
    exact (hπprime u θ h).ne_zero
  -- N_U
  set Nn : ℕ := ∏ b ∈ Z.attach.image g, Ideal.absNorm (Ideal.span {β + (k : 𝓞 K) * b}) with hNn
  have hspan0 : ∀ b ∈ Z.attach.image g, Ideal.absNorm (Ideal.span {β + (k : 𝓞 K) * b}) ≠ 0 := by
    intro b hb
    rw [Ne, Ideal.absNorm_eq_zero_iff, Ideal.span_singleton_eq_bot]
    exact (hβ b hb).1.ne_zero
  have hNnpos : 0 < Nn := Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.mpr hspan0)
  have hNnmem : ∀ b ∈ Z.attach.image g, ∀ v : HeightOneSpectrum (𝓞 K),
      β + (k : 𝓞 K) * b ∈ v.asIdeal → (Nn : 𝓞 K) ∈ v.asIdeal := by
    intro b hb v hv
    have hsplit : Nn = Ideal.absNorm (Ideal.span {β + (k : 𝓞 K) * b}) *
        ∏ c ∈ (Z.attach.image g).erase b, Ideal.absNorm (Ideal.span {β + (k : 𝓞 K) * c}) := by
      rw [hNn]; exact (Finset.mul_prod_erase _ _ hb).symm
    rw [hsplit, Nat.cast_mul]
    apply Ideal.mul_mem_right
    have h1 := Ideal.absNorm_mem (Ideal.span {β + (k : 𝓞 K) * b})
    exact (Ideal.span_singleton_le_iff_mem _).mpr hv h1
  -- contacts of `s + u` are good and contain `Nn`
  have hcontact : ∀ u ∈ U, ∀ v, IsContactPrime M (s + u) v →
      X.good v ∧ (Nn : 𝓞 K) ∈ v.asIdeal := by
    intro u hu v ⟨_, θ, hθ, hpos, _⟩
    have h := hmemZ u hu θ hθ
    have hne : s + u - θ ≠ 0 := by
      intro h0
      apply hπ0 u θ h
      rw [hπ, h0, zero_mul]
    have hord : 0 < ord K v (algebraMap (𝓞 K) K (π u θ h)) := by
      rw [hπ, ord_mul v hne hDk]
      have := ord_natCast_nonneg (K := K) v (Dn * k)
      push_cast at this
      linarith
    have hmem := mem_of_ord_pos v hord
    exact ⟨(hβ _ (hπB u θ h)).2.2 v hmem, hNnmem _ (hπB u θ h) v hmem⟩
  -- strong admissibility of `s + u`
  have hadm : ∀ u ∈ U, StrongAdm M B X.S X.b' (s + u) := by
    intro u hu
    have h0 := hmemZ u hu 0 M.zero_mem
    have hsu : s + u = algebraMap (𝓞 K) K (π u 0 h0) / ((Dn : K) * k) := by
      rw [hπ]; field_simp; ring
    -- `π u 0` is a unit at the places of `S`
    have hS : ∀ v ∈ X.S, ord K v (s + u) ≤ -((X.b' v + B.b v : ℕ) : ℤ) := by
      intro v hv
      have hnot : π u 0 h0 ∉ v.asIdeal := fun hm =>
        X.good_notMem v ((hβ _ (hπB u 0 h0)).2.2 v hm) hv
      have hk0 := ord_natCast_nonneg (K := K) v k
      rw [hsu, ord_div v (hπ0 u 0 h0) hDk, ord_alg_eq_zero v hnot, ord_mul v hDK hkK]
      linarith [hDord v hv]
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro hmem
      have h := hmemZ u hu (s + u) hmem
      apply hπ0 u (s + u) h
      rw [hπ, sub_self, zero_mul]
    · intro τ
      rw [hsu, map_div₀, map_mul, map_natCast, map_natCast]
      have hτ := (hβ _ (hπB u 0 h0)).2.1 τ
      have hD : (0 : ℝ) < (Dn : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hDn0
      have hkR : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk
      exact div_pos hτ (mul_pos hD hkR)
    · intro v hv
      have hvS : v ∈ X.S := X.S₀_sub (B.Sp_sub hv)
      have := hS v hvS
      push_cast at this ⊢
      linarith [Nat.zero_le (X.b' v)]
    · intro v hv
      have := hS v hv
      push_cast at this ⊢
      linarith [Nat.zero_le (B.b v)]
  refine ⟨s, Nn, hNnpos, fun n₁ n₂ hdvd u hu => ?_⟩
  exact X.C_lower n₁ n₂ (s + u) (hadm u hu) (fun v hv => (hcontact u hu v hv).1) Nn hdvd
    (fun v hv => (hcontact u hu v hv).2)

end proofs

/-! ## Assembly -/

/-- **`Gap_Prop313` from the named sub-gaps.** -/
theorem gap_Prop313_of_subgaps (gS : Gap_Sec3Setup) (g310 : Lemma310) (gR : Gap_Rumely)
    (gSi : Gap_Siegel4) (gK : Gap_KMM20) : Gap_Prop313 := by
  intro K _ _ H _ _ _ _ _ M B hev
  obtain ⟨X⟩ := gS g310 gR gSi K H M B hev
  exact ⟨X.D, X.C, X.C_dioph, X.C_adm, X.C_contact, fun U _ => witness gK X U⟩

/-- Lemma 3.10 from [BB26-Th, Thm. A] via Lemma A.3 (L4) and §A.2. -/
theorem lemma310_of_BB26 (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : Gap_Lemma310_proof) (gR : Gap_Rumely) : Lemma310 :=
  gp (L4.lemmaA3 gBB gA3) gR

/-- **`Gap_Prop313` from its sources**: the unpublished [BB26-Th, Thm. A] appears exactly once,
as `L4.Gap_BB26Th_ThmA`. -/
theorem gap_Prop313_of_sources (gS : Gap_Sec3Setup) (gK : Gap_KMM20)
    (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : Gap_Lemma310_proof) (gR : Gap_Rumely) (gSi : Gap_Siegel4) : Gap_Prop313 :=
  gap_Prop313_of_subgaps gS (lemma310_of_BB26 gBB gA3 gp gR) gR gSi gK

/-! ## Non-vacuity -/

/-- `Gap_KMM20`'s conclusion is not automatic: it fails for `P = ∅` and `B ≠ ∅`. -/
theorem kmm_conclusion_fails_empty (K : Type) [Field K] [NumberField K] :
    ¬ ∃ (β : 𝓞 K) (k : ℕ), 0 < k ∧ ∀ b ∈ ({0} : Finset (𝓞 K)), β + (k : 𝓞 K) * b ∈ (∅ : Set (𝓞 K)) :=
  fun ⟨_, _, _, h⟩ => h 0 (Finset.mem_singleton_self 0)

/-- `Lemma310Cond` is not trivially true: `g = 0` is excluded. -/
theorem lemma310Cond_zero (K : Type) [Field K] [NumberField K] (Sc) (q r : ℕ) :
    ¬ Lemma310Cond K Sc q r 0 := fun h => h.1 rfl

/-- `StrongAdm` is not trivially true: marks are excluded. -/
theorem not_strongAdm_zero {K : Type} [Field K] [NumberField K] (M : Marks K) (B : PoleBounds K M)
    (S) (b') : ¬ StrongAdm M B S b' 0 := fun h => h.1 M.zero_mem

end R2D
end H10NumberFields

#print axioms H10NumberFields.R2D.witness
#print axioms H10NumberFields.R2D.gap_Prop313_of_subgaps
#print axioms H10NumberFields.R2D.gap_Prop313_of_sources
