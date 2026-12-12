import Mathproof.H10NumberFields.R8SDGenusPoint
import Mathproof.H10NumberFields.R7DZTorsion2

/-!
# the TYZ genus-point input made official

`R8SD.Gap_TYZGenusPt5a` (spike `R8SDGenusPoint`) replaces `R7D.Gap_TYZ5a`, `R7D.Gap_RootNumber`
and `R7D.Gap_GZ`. This file records the source check and proves non-vacuity at `l = 21`.

## Source check (TYZ17 text: arXiv 1411.4728v1, saved at
arXiv 1411.4728v1; single arXiv version;
journal Asian J. Math. 21 (2017) 721–774, where arXiv Thm 1.2 is Thm 1.4)

In TYZ's notation (§3.1): `A : 2y² = x³ + x`, `E : y² = x³ − x`, `K_n = ℚ(√−n)`, `P(n) ∈ A(ℍ_n)` the
genus point defined by the recursion of §3.1, `g(d) = #2Cl(ℚ(√−d)) mod 2`.

* **Thm 3.5 (2)** (txt l.1381–1405): *if `P(n) ∈ A(K_n)^- + A[4]` and `n ≡ 5, 7 (mod 8)`, then
  `Σ_{n = d₀⋯d_ℓ, d_i ≡ 1 (8), i > 0} Π_i g(d_i) ≡ 0` and the second sum `≡ 0`.* For `n ≡ 5` the
  first sum is exactly our `R7D.T5a n`: set partitions of the primes of `n` with one block of class
  5 (`d₀`, forced since the other blocks are `≡ 1`) and all other blocks of class 1, product of `g`
  over **all** blocks including `d₀`. The partition `{n}` is included under every reading (here
  `d₀ = n > 1`), so the "all `d_i > 1`" defect that makes the *second* sum false for
  `n = 26565, 33117` (Deicyde nt-tyz §1.3–1.4) does not touch the first sum. In the proof of
  Thm 3.5(2) (txt l.2829–2860) the first bracket is `c₁ = i^{(n−1)/2} Σ_{d₀≡5, d₁≡1} ε Π g(d_i)`,
  `ε = ±1`, and the final step forces `c₁ ∈ (1+i)ℤ[i]`, i.e. this sum even (Deicyde nt-tyz §2.3,
  `C₁ = a + bi`, `a ≡ b`). Caveat, as for the old `Gap_TYZ5a`: the coefficient is read off
  Proposition 3.4, whose proof is a sketch; Deicyde's Proposition N argument (nt-tyz §4.3,
  `P(n) ≡ Σ_{e ≡ 5,7} 𝓛(n/e) Z(e)`, unrefereed) recomputes it and gives the class-5 coefficient
  `Σ_{e≡5} g(e) 𝓛₁(n/e) = T5a(n)` directly.
* **Lemma 3.18** (txt l.2436): `A(ℍ_n)_tor = A[(1+i)³] ⊆ A[4]` for odd `n`. So if `P(n)` were
  torsion it would lie in `A[4] ⊆ A(K_n)^- + A[4]`; hence `T5a(n)` odd ⇒ `P(n)` non-torsion.
* **Thm 3.5 (1)** (txt l.2623–2643): the image of `2P(n)` under a 2-isogeny `A → E` lies in
  `E(K_n)^-`. An isogeny has finite kernel, so this image is non-torsion; and `E(K_n)^- ≅ E^{(−n)}(ℚ)
  ≅ E^{(n)}(ℚ)` (twist by `−1` is trivial for `y² = x³ − x`), i.e. `C_n : y² = x³ − n²x`, which is
  `R7D.curveE n`.

So `Gap_TYZGenusPt5a` (`l ≡ 5 (8)` squarefree, `T5a l = 1` ⇒ a point of infinite order on `E_l(ℚ)`)
is exactly what TYZ's proof gives, for the first sum. This is the same chain that
Bhargava–Burungale, arXiv 2611.16130 v2 §2 ("The genus-point criterion", (2.4), lit/2611.16130.txt
l.426–455) record for the second sum. No Waldspurger, Yuan–Zhang–Zhang, Gross–Zagier,
Bump–Friedberg–Hoffstein/Murty–Murty or root-number input enters (those serve only TYZ's analytic
statement about `𝓛(n)`).

## Non-vacuity (proved here, standard axioms)

* `T5a_21 : T5a 21 = 1` (the only admissible partition of `{3, 7}` is `{{3,7}}`, and
  `g(21) = κ_3 = [3/7] = 1`).
* `exists_nonTorsion_21`: `(28, 98) ∈ E_21(ℚ)` has infinite order. Proof: the Kummer map
  `κ = kummerAt (−21²) 0` (`x ↦ x mod ℚ^{×2}`) is a homomorphism killing `2E`; on `E[2] ∖ 0` it takes
  the values `−1, 21, −21` (non-squares), and `κ(28, 98) = 7` is none of `1, −1, 21, −21`; a strong
  induction on the order (`not_isOfFinAddOrder_of_kummer`) excludes finite order.
* `gap_TYZGenusPt5a_at_21`: the hypotheses of `Gap_TYZGenusPt5a` hold at `l = 21` and so does its
  conclusion. Hence the gap is not vacuous and is not refuted by its first instance.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8A

open R7D Finset Matrix

/-! ## A torsion criterion from a Kummer homomorphism -/

section Torsion

variable {G H : Type*} [AddCommGroup G] [AddCommGroup H]

theorem nsmul_eq_of_two (hH : ∀ h : H, h + h = 0) (m : ℕ) (h : H) :
    m • h = (m % 2) • h := by
  conv_lhs => rw [← Nat.mod_add_div m 2]
  rw [add_nsmul, mul_nsmul, two_nsmul, hH, nsmul_zero, add_zero]

/-- If `κ : G →+ H` with `2H = 0` is non-zero on `G[2] ∖ 0` and `κ P ∉ κ(G[2])`, then `P` has
infinite order. -/
theorem not_isOfFinAddOrder_of_kummer (hH : ∀ h : H, h + h = 0) (κ : G →+ H) (P : G)
    (h1 : ∀ x : G, 2 • x = 0 → x ≠ 0 → κ x ≠ 0) (h2 : ∀ x : G, 2 • x = 0 → κ P ≠ κ x) :
    ¬ IsOfFinAddOrder P := by
  have hP0 : κ P ≠ 0 := by simpa using h2 0 (by simp)
  have key : ∀ n : ℕ, ∀ X : G, 0 < n → κ X = κ P → n • X = 0 → False := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro X hn hX hnX
      rcases Nat.even_or_odd n with ⟨m, rfl⟩ | ⟨k, rfl⟩
      · -- n = m + m
        have hm : 0 < m := by omega
        have h2Y : 2 • (m • X) = 0 := by rw [← mul_nsmul', ← hnX, two_mul]
        rcases Nat.even_or_odd m with ⟨j, hj⟩ | ⟨j, hj⟩
        · have hY : κ (m • X) = 0 := by
            have hm2 : m % 2 = 0 := by omega
            rw [map_nsmul, nsmul_eq_of_two hH, hm2, zero_nsmul]
          by_cases hY0 : m • X = 0
          · exact ih m (by omega) X hm hX hY0
          · exact h1 _ h2Y hY0 hY
        · have hY : κ (m • X) = κ X := by
            have hm2 : m % 2 = 1 := by omega
            rw [map_nsmul, nsmul_eq_of_two hH, hm2, one_nsmul]
          exact h2 _ h2Y (by rw [hY, hX])
      · -- n = 2k + 1: X = 2 • (−(k • X))
        have hXe : X = 2 • (-(k • X)) := by
          have : 2 • (k • X) + X = 0 := by rw [smul_smul, ← succ_nsmul]; exact hnX
          rw [smul_neg]
          exact eq_neg_of_add_eq_zero_right this
        have : κ X = 0 := by rw [hXe, map_nsmul, two_nsmul, hH]
        exact hP0 (hX ▸ this)
  intro hfin
  obtain ⟨n, hn, hnP⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp hfin
  exact key n P hn rfl hnP

end Torsion

/-! ## The point `(28, 98)` on `E_21` has infinite order -/

section E21

open ZInQ ZInQ.Descent ZInQ.RouteK.Rank WeierstrassCurve WeierstrassCurve.Affine

theorem sqclass_add_self (h : Additive (SqClass ℚ)) : h + h = 0 := SqClass.mul_self _

theorem not_isSquare_int_cast {z : ℤ} (h : ¬ IsSquare z) : ¬ IsSquare (z : ℚ) :=
  fun h' => h (Rat.isSquare_intCast_iff.mp h')

/-- Two classes of non-zero integers that differ by a non-square integer product are distinct. -/
theorem sqc_ne_of_prod {a b : ℤ} (ha : a ≠ 0) (hb : b ≠ 0) (h : ¬ IsSquare (a * b)) :
    sqc (a : ℚ) ≠ sqc (b : ℚ) := by
  intro he
  have ha' : (a : ℚ) ≠ 0 := by exact_mod_cast ha
  have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb
  have h1 : sqc ((a : ℚ) * b) = 1 := by rw [sqc_mul ha' hb', he, SqClass.mul_self]
  rw [sqc_eq_one_iff (mul_ne_zero ha' hb')] at h1
  exact not_isSquare_int_cast h (by exact_mod_cast h1)

theorem not_isSquare_of_between {n : ℤ} (k : ℕ) (h1 : ((k * k : ℕ) : ℤ) < n)
    (h2 : n < (((k + 1) * (k + 1) : ℕ) : ℤ)) : ¬ IsSquare n := by
  rintro ⟨r, rfl⟩
  rw [← Int.natAbs_mul_self' r] at h1 h2
  have h1' : k * k < r.natAbs * r.natAbs := by exact_mod_cast h1
  have h2' : r.natAbs * r.natAbs < (k + 1) * (k + 1) := by exact_mod_cast h2
  have := Nat.mul_self_lt_mul_self_iff.mp h1'
  have := Nat.mul_self_lt_mul_self_iff.mp h2'
  omega

theorem not_isSquare_of_neg {n : ℤ} (h : n < 0) : ¬ IsSquare n := by
  rintro ⟨r, rfl⟩; nlinarith [mul_self_nonneg r]

theorem sqc_ne_one_int {a : ℤ} (ha : a ≠ 0) (h : ¬ IsSquare a) : sqc (a : ℚ) ≠ 1 := by
  intro he
  have ha' : (a : ℚ) ≠ 0 := by exact_mod_cast ha
  rw [sqc_eq_one_iff ha'] at he
  exact not_isSquare_int_cast h he

theorem two_ne_zero_q : (2 : ℚ) ≠ 0 := two_ne_zero
theorem d21_ne_zero : (21 : ℚ) ≠ 0 := by norm_num

/-- The Kummer homomorphism `κ = kummerAt (−21²) 0`. -/
noncomputable abbrev kap21 : (shortCurve (-(21 : ℚ) ^ 2)).toAffine.Point →+ Additive (SqClass ℚ) :=
  kummerAtHom two_ne_zero_q (delta_b_ne_zero d21_ne_zero) (delta_root_zero (21 : ℚ))

theorem kap21_apply (P : (shortCurve (-(21 : ℚ) ^ 2)).toAffine.Point) :
    kap21 P = Additive.ofMul (kummerAt (-(21 : ℚ) ^ 2) 0 P) := rfl

theorem nonsingular_28_98 : (shortCurve (-(21 : ℚ) ^ 2)).toAffine.Nonsingular 28 98 := by
  rw [nonsingular_iff']
  refine ⟨(shortCurve_equation_iff _ _ _).mpr (by norm_num), Or.inr ?_⟩
  simp only [shortCurve_a₁, shortCurve_a₃]; norm_num

/-- The point `(28, 98) ∈ E_21(ℚ)` (Bhargava–Burungale v2, Thm 2.3 example). -/
noncomputable def P21 : (shortCurve (-(21 : ℚ) ^ 2)).toAffine.Point := .some 28 98 nonsingular_28_98

theorem kummer_P21 : kummerAt (-(21 : ℚ) ^ 2) 0 P21 = sqc ((7 : ℤ) : ℚ) := by
  rw [P21, kummerAt_some_of_ne _ (by norm_num)]
  have : (28 : ℚ) - 0 = ((7 : ℤ) : ℚ) * 2 ^ 2 := by norm_num
  rw [this, sqc_mul_sq _ (by norm_num)]

/-- The Kummer values on the non-zero 2-torsion. -/
theorem kummer_two_torsion (x : (shortCurve (-(21 : ℚ) ^ 2)).toAffine.Point) (hx : 2 • x = 0)
    (hx0 : x ≠ 0) :
    kummerAt (-(21 : ℚ) ^ 2) 0 x = sqc ((-1 : ℤ) : ℚ) ∨
      kummerAt (-(21 : ℚ) ^ 2) 0 x = sqc ((21 : ℤ) : ℚ) ∨
      kummerAt (-(21 : ℚ) ^ 2) 0 x = sqc ((-21 : ℤ) : ℚ) := by
  have hmem : x ∈ ((((nsmulAddMonoidHom 2 :
      (shortCurve (-(21 : ℚ) ^ 2)).toAffine.Point →+ _).ker : AddSubgroup _)) :
        Set (shortCurve (-(21 : ℚ) ^ 2)).toAffine.Point) := by
    simpa using hx
  rw [ker_two_nsmul_eq two_ne_zero_q d21_ne_zero] at hmem
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmem
  rcases hmem with h | h | h | h
  · exact absurd h hx0
  · left
    rw [h, kummerAt_tRootPt]
    have : 3 * (0 : ℚ) ^ 2 + -(21 : ℚ) ^ 2 = ((-1 : ℤ) : ℚ) * 21 ^ 2 := by norm_num
    rw [this, sqc_mul_sq _ (by norm_num)]
  · right; left
    obtain ⟨hn, ht⟩ := tRootPt_def two_ne_zero_q (delta_b_ne_zero d21_ne_zero)
      (delta_root_d (21 : ℚ))
    rw [h, ht, kummerAt_some_of_ne _ (by norm_num)]
    norm_num
  · right; right
    obtain ⟨hn, ht⟩ := tRootPt_def two_ne_zero_q (delta_b_ne_zero d21_ne_zero)
      (delta_root_neg_d (21 : ℚ))
    rw [h, ht, kummerAt_some_of_ne _ (by norm_num)]
    norm_num

theorem P21_not_isOfFinAddOrder : ¬ IsOfFinAddOrder P21 := by
  apply not_isOfFinAddOrder_of_kummer sqclass_add_self kap21 P21
  · intro x hx hx0 h0
    have h0' : kummerAt (-(21 : ℚ) ^ 2) 0 x = 1 := h0
    rcases kummer_two_torsion x hx hx0 with h | h | h <;> rw [h] at h0'
    · exact sqc_ne_one_int (by norm_num) (not_isSquare_of_neg (by norm_num)) h0'
    · exact sqc_ne_one_int (by norm_num) (not_isSquare_of_between 4 (by norm_num) (by norm_num)) h0'
    · exact sqc_ne_one_int (by norm_num) (not_isSquare_of_neg (by norm_num)) h0'
  · intro x hx he
    have he' : kummerAt (-(21 : ℚ) ^ 2) 0 P21 = kummerAt (-(21 : ℚ) ^ 2) 0 x := he
    rw [kummer_P21] at he'
    by_cases hx0 : x = 0
    · subst hx0
      exact sqc_ne_one_int (by norm_num) (not_isSquare_of_between 2 (by norm_num) (by norm_num))
        (he'.trans (by simp))
    rcases kummer_two_torsion x hx hx0 with h | h | h <;> rw [h] at he'
    · exact sqc_ne_of_prod (by norm_num) (by norm_num) (not_isSquare_of_neg (by norm_num)) he'
    · exact sqc_ne_of_prod (by norm_num) (by norm_num)
        (not_isSquare_of_between 12 (by norm_num) (by norm_num)) he'
    · exact sqc_ne_of_prod (by norm_num) (by norm_num) (not_isSquare_of_neg (by norm_num)) he'

theorem curveE_21 : R7D.curveE ((21 : ℕ) : ℚ) = shortCurve (-(21 : ℚ) ^ 2) := by
  rw [R7D.curveE_eq]; norm_num

/-- `E_21(ℚ)` has a point of infinite order. -/
theorem exists_nonTorsion_21 :
    ∃ P : (R7D.curveE ((21 : ℕ) : ℚ)).toAffine.Point, ¬ IsOfFinAddOrder P := by
  rw [curveE_21]
  exact ⟨P21, P21_not_isOfFinAddOrder⟩

end E21

/-! ## `T5a 21 = 1` -/

section T21

theorem primeFactors_21 (x : ℕ) : x ∈ (21 : ℕ).primeFactors ↔ x = 3 ∨ x = 7 := by
  have h : (21 : ℕ) = 3 * 7 := by norm_num
  rw [h, Nat.primeFactors_mul (by norm_num) (by norm_num), Nat.Prime.primeFactors (by norm_num),
    Nat.Prime.primeFactors (by norm_num)]
  simp

abbrev S21 := (21 : ℕ).primeFactors

def a3 : S21 := ⟨3, (primeFactors_21 3).mpr (Or.inl rfl)⟩
def a7 : S21 := ⟨7, (primeFactors_21 7).mpr (Or.inr rfl)⟩

theorem a3_ne_a7 : a3 ≠ a7 := by
  intro h; have := congrArg Subtype.val h; simp [a3, a7] at this

theorem S21_cases (x : S21) : x = a3 ∨ x = a7 := by
  rcases (primeFactors_21 x.1).mp x.2 with h | h
  · left; exact Subtype.ext h
  · right; exact Subtype.ext h

theorem univ_S21 : (univ : Finset S21) = {a3, a7} := by
  ext x; simp only [mem_univ, mem_insert, mem_singleton, true_iff]; exact S21_cases x

theorem yv_21 (x : S21) : yv (21 : ℕ).primeFactors x = 1 := by
  rcases S21_cases x with rfl | rfl <;> rfl

theorem zv_a3 : zv (21 : ℕ).primeFactors a3 = 1 := rfl
theorem zv_a7 : zv (21 : ℕ).primeFactors a7 = 0 := rfl

theorem sum_y_eq_card (B : Finset S21) :
    ∑ i ∈ B, yv (21 : ℕ).primeFactors i = (B.card : ZMod 2) := by
  simp [yv_21]

/-- Every admissible partition is `⊤` (one block). -/
theorem adm_eq_top (P : Finpartition (univ : Finset S21))
    (hP : Admissible5a (yv (21 : ℕ).primeFactors) (zv (21 : ℕ).primeFactors) P) : P = ⊤ := by
  obtain ⟨-, hy⟩ := hP
  -- some part contains `a3`, and it has even cardinality, hence is `univ`
  obtain ⟨B, hB, h3⟩ := P.exists_mem (mem_univ a3)
  have hcard : (B.card : ZMod 2) = 0 := by rw [← sum_y_eq_card]; exact hy B hB
  have hB7 : a7 ∈ B := by
    by_contra h7
    have hsub : B ⊆ {a3} := by
      intro x hx
      rcases S21_cases x with rfl | rfl
      · simp
      · exact absurd hx h7
    have : B = {a3} := Finset.Subset.antisymm hsub (by simpa using h3)
    rw [this, card_singleton] at hcard
    exact absurd hcard (by decide)
  have hBu : B = univ := by
    rw [univ_S21]
    apply Finset.Subset.antisymm _ (by simp [insert_subset_iff, h3, hB7])
    intro x _; rcases S21_cases x with rfl | rfl <;> simp
  apply le_antisymm le_top
  intro b hb
  refine ⟨B, hB, ?_⟩
  rw [hBu]; exact Finpartition.le _ hb

theorem top_parts : (⊤ : Finpartition (univ : Finset S21)).parts = {univ} := by
  apply Finset.Subset.antisymm (Finpartition.parts_top_subset _)
  rw [singleton_subset_iff]
  obtain ⟨b, hb⟩ := (⊤ : Finpartition (univ : Finset S21)).parts_nonempty
    (by rw [Finset.bot_eq_empty, ← Finset.nonempty_iff_ne_empty]; exact ⟨a3, mem_univ _⟩)
  have := Finpartition.parts_top_subset (univ : Finset S21) hb
  rw [mem_singleton] at this
  rwa [this] at hb

theorem sum_univ_S21 (f : S21 → ZMod 2) : ∑ i, f i = f a3 + f a7 := by
  rw [univ_S21, sum_pair a3_ne_a7]

theorem adm_top : Admissible5a (yv (21 : ℕ).primeFactors) (zv (21 : ℕ).primeFactors) ⊤ := by
  refine ⟨?_, ?_⟩
  · rw [top_parts, filter_singleton, sum_univ_S21, zv_a3, zv_a7]
    simp
  · intro B hB
    rw [top_parts, mem_singleton] at hB
    subst hB
    rw [sum_univ_S21, yv_21, yv_21]; decide

theorem lbit_7_3 : lbit 7 3 = 1 := by
  unfold lbit
  have : jacobiSym ((3 : ℕ) : ℤ) 7 = -1 := by norm_num
  rw [if_pos this]

theorem kappa_univ_a3 :
    kappa (fun q r : S21 => lbit q r) univ a3 = 1 := by
  unfold kappa
  have hsub : ∀ x : ↥((univ : Finset S21).erase a3), (x : S21) = a7 := by
    intro x
    rcases S21_cases x with h | h
    · exact absurd h (Finset.ne_of_mem_erase x.2)
    · exact h
  haveI : Subsingleton ↥((univ : Finset S21).erase a3) :=
    ⟨fun x y => Subtype.ext ((hsub x).trans (hsub y).symm)⟩
  have h7 : a7 ∈ (univ : Finset S21).erase a3 := mem_erase.mpr ⟨a3_ne_a7.symm, mem_univ _⟩
  rw [Matrix.det_eq_elem_of_subsingleton _ ⟨a7, h7⟩]
  simp only [Matrix.submatrix_apply, lapl, if_true]
  have he : (univ : Finset S21).erase a7 = {a3} := by
    ext x
    simp only [mem_erase, mem_univ, and_true, mem_singleton]
    rcases S21_cases x with rfl | rfl
    · exact ⟨fun _ => rfl, fun _ => a3_ne_a7⟩
    · exact ⟨fun h => absurd rfl h, fun h => absurd h a3_ne_a7.symm⟩
  rw [he, sum_singleton]
  exact lbit_7_3

theorem redeiG_univ_21 :
    redeiG (fun q r : S21 => lbit q r) (yv (21 : ℕ).primeFactors) (zv (21 : ℕ).primeFactors)
      univ = 1 := by
  unfold redeiG
  rw [if_neg (by rw [sum_univ_S21, yv_21, yv_21]; decide), sum_univ_S21, zv_a3, zv_a7,
    kappa_univ_a3]
  simp

/-- **`T_5a(21) = 1`** (hand check of R7-D, now in Lean). -/
theorem T5a_21 : T5a 21 = 1 := by
  unfold T5a
  rw [Finset.sum_eq_single (⊤ : Finpartition (univ : Finset S21))]
  · rw [if_pos adm_top, top_parts, prod_singleton]
    exact redeiG_univ_21
  · intro P _ hP
    rw [if_neg]
    intro hA
    exact hP (adm_eq_top P hA)
  · intro h; exact absurd (mem_univ _) h

end T21

/-! ## Non-vacuity of `Gap_TYZGenusPt5a` -/

theorem squarefree_21 : Squarefree (21 : ℕ) := by
  have h : (21 : ℕ) = 3 * 7 := by norm_num
  rw [h]
  exact Nat.squarefree_mul_iff.mpr ⟨by norm_num, Nat.prime_three.squarefree,
    (by norm_num : Nat.Prime 7).squarefree⟩

/-- The instance `l = 21` of `Gap_TYZGenusPt5a`: hypotheses and conclusion both hold. -/
theorem gap_TYZGenusPt5a_at_21 :
    (21 : ℕ) % 8 = 5 ∧ Squarefree (21 : ℕ) ∧ T5a 21 = 1 ∧
      ∃ P : (R7D.curveE ((21 : ℕ) : ℚ)).toAffine.Point, ¬ IsOfFinAddOrder P :=
  ⟨by norm_num, squarefree_21, T5a_21, exists_nonTorsion_21⟩

end R8A
end H10NumberFields

#print axioms H10NumberFields.R8A.not_isOfFinAddOrder_of_kummer
#print axioms H10NumberFields.R8A.T5a_21
#print axioms H10NumberFields.R8A.exists_nonTorsion_21
#print axioms H10NumberFields.R8A.gap_TYZGenusPt5a_at_21
