import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.LinearAlgebra.Matrix.RowCol
import Mathlib.Data.Matrix.Block
import Mathlib.Data.Nat.Squarefree

/-!
# the Monsky matrices of arXiv 2611.16130v1 §3.3–3.4 and Lemmas 3.5, 3.8, 3.9

Burungale, "A Diophantine definition of ℤ in ℚ", arXiv 2611.16130v1 (text:
arXiv 2611.16130v1 (text), l.1010–1135).

For a finite set `S` of odd primes (`Q` in the paper) the bits are
* `y_q = 1 ↔ (-1/q) = -1 ↔ q ≡ 3 (mod 4)`, `z_q = 1 ↔ (2/q) = -1 ↔ q ≡ ±3 (mod 8)`;
* `A_{qr} = 1 ↔ (r/q) = -1` for `q ≠ r`, with the diagonal chosen so that `A·1 = 0` (Definition 3.4);
* `N(l) = ker M₀`, `M₀ = [[A, D_y], [D_z, A + D_y]]` (Definition 3.4; the row form is the one of the
  proof of Proposition 3.6, l.1060–1066);
* `M₁ = [[A + Aᵀ, Aᵀ], [A, D_z]]`, `w = (y + z, 0)`, and the bordered matrix `[[M₁, w], [wᵀ, 0]]`
  of Theorem 3.7 (l.1076–1090).

Proved here (standard axioms):
* Lemma 3.5: `A·1 = 0` (`amat_mulVec_one`), `A + Aᵀ = y yᵀ + D_y` by quadratic reciprocity
  (`amat_add_transpose_mulVec`), and `yᵀ1 = 0`, `zᵀ1 = 1` when `∏ S ≡ 5 (mod 8)` (`prod_cls`).
* Lemma 3.8 (`lemma38`): for symmetric `M` over `𝔽₂` whose kernel is `{0, ξ}` and `wᵀξ = 1`, the
  bordered determinant is non-zero.
* Lemma 3.9 (`m1_ker_iff`): `M₁ (a, b) = 0 ↔ (b, T(a + b)) ∈ N(l)`, `T = I + 1 yᵀ`.
* The algebraic half of Corollary 3.10 (`bord_det_ne_zero`): if `N(l)` is spanned by `(u, v)` with
  `yᵀu + zᵀv = 1`, the bordered determinant of Theorem 3.7 is non-zero.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7D

open Matrix Finset

/-! ## Bits -/

/-- `(-1/q) = (-1)^{ybit q}` for odd primes `q`. -/
def ybit (q : ℕ) : ZMod 2 := if q % 4 = 3 then 1 else 0

/-- `(2/q) = (-1)^{zbit q}` for odd primes `q`. -/
def zbit (q : ℕ) : ZMod 2 := if q % 8 = 3 ∨ q % 8 = 5 then 1 else 0

/-- `(r/q) = (-1)^{lbit q r}` (Jacobi symbol `J(r | q)`). -/
def lbit (q r : ℕ) : ZMod 2 := if jacobiSym (r : ℤ) q = -1 then 1 else 0

/-- The class in `(ℤ/8)^×` with bits `(y, z)`. -/
def cls (a b : ZMod 2) : ZMod 8 :=
  if a = 0 then (if b = 0 then 1 else 5) else (if b = 0 then 7 else 3)

theorem cls_mul (a b c d : ZMod 2) : cls a b * cls c d = cls (a + c) (b + d) := by
  revert a b c d; decide

theorem natCast_eq_cls {n : ℕ} (hn : n % 2 = 1) : (n : ZMod 8) = cls (ybit n) (zbit n) := by
  have h8 : (n : ZMod 8) = ((n % 8 : ℕ) : ZMod 8) := (ZMod.natCast_mod n 8).symm
  rw [h8]
  have h4 : n % 4 = n % 8 % 4 := (Nat.mod_mod_of_dvd n (by norm_num)).symm
  unfold ybit zbit
  rw [h4]
  have : n % 8 = 1 ∨ n % 8 = 3 ∨ n % 8 = 5 ∨ n % 8 = 7 := by omega
  rcases this with h | h | h | h <;> rw [h] <;> decide

/-- `∏ S ≡ cls (Σ y) (Σ z) (mod 8)` for a finite set of odd numbers. -/
theorem prod_cls (S : Finset ℕ) (hS : ∀ q ∈ S, q % 2 = 1) :
    (((∏ q ∈ S, q : ℕ)) : ZMod 8) = cls (∑ q ∈ S, ybit q) (∑ q ∈ S, zbit q) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp [cls]
  | insert a s ha ih =>
    rw [prod_insert ha, sum_insert ha, sum_insert ha, Nat.cast_mul,
      ih (fun q hq => hS q (mem_insert_of_mem hq)), natCast_eq_cls (hS a (mem_insert_self a s)),
      cls_mul]

theorem bits_of_five (a b : ZMod 2) (h : cls a b = 5) : a = 0 ∧ b = 1 := by
  revert a b; decide

theorem bits_of_seven (a b : ZMod 2) (h : cls a b = 7) : a = 1 ∧ b = 0 := by
  revert a b; decide

/-! ## Quadratic reciprocity in bits -/

theorem odd_div_two_iff {q : ℕ} (hq : q % 2 = 1) : Odd (q / 2) ↔ q % 4 = 3 := by
  rw [Nat.odd_iff]; omega

theorem jacobi_pm {q r : ℕ} (hq : q.Prime) (hr : r.Prime) (hqr : q ≠ r) :
    jacobiSym (r : ℤ) q = 1 ∨ jacobiSym (r : ℤ) q = -1 := by
  apply jacobiSym.eq_one_or_neg_one
  have : Nat.Coprime r q := (Nat.coprime_primes hr hq).mpr (Ne.symm hqr)
  simpa [Int.gcd_natCast_natCast] using this

/-- Quadratic reciprocity: `A_{qr} + A_{rq} = y_q y_r` for distinct odd primes. -/
theorem lbit_add_lbit {q r : ℕ} (hq : q.Prime) (hr : r.Prime) (hq2 : q % 2 = 1) (hr2 : r % 2 = 1)
    (hqr : q ≠ r) : lbit q r + lbit r q = ybit q * ybit r := by
  have hQR := jacobiSym.quadratic_reciprocity (a := r) (b := q) (Nat.odd_iff.mpr hr2)
    (Nat.odd_iff.mpr hq2)
  have h1 := jacobi_pm hq hr hqr
  have h2 := jacobi_pm hr hq (Ne.symm hqr)
  have hy : ((-1 : ℤ) ^ (r / 2 * (q / 2)) = -1) ↔ (q % 4 = 3 ∧ r % 4 = 3) := by
    rw [← odd_div_two_iff hq2, ← odd_div_two_iff hr2]
    constructor
    · intro h
      by_contra hc
      have : Even (r / 2 * (q / 2)) := by
        rw [Nat.even_mul]
        by_contra hc'
        push_neg at hc'
        exact hc ⟨hc'.2, hc'.1⟩
      rw [this.neg_one_pow] at h
      norm_num at h
    · rintro ⟨h1, h2⟩
      exact (Nat.odd_mul.mpr ⟨h2, h1⟩).neg_one_pow
  have hy' : ¬ (q % 4 = 3 ∧ r % 4 = 3) → (-1 : ℤ) ^ (r / 2 * (q / 2)) = 1 := by
    intro h
    rcases neg_one_pow_eq_or ℤ (r / 2 * (q / 2)) with h' | h'
    · exact h'
    · exact absurd (hy.mp h') h
  unfold lbit ybit
  by_cases hc : q % 4 = 3 ∧ r % 4 = 3
  · have hs := hy.mpr hc
    rw [hs] at hQR
    rw [if_pos hc.1, if_pos hc.2]
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> simp_all <;> decide
  · have hs := hy' hc
    rw [hs, one_mul] at hQR
    have : ybit q * ybit r = 0 := by
      unfold ybit
      by_cases hq3 : q % 4 = 3
      · rw [if_neg (fun h => hc ⟨hq3, h⟩)]; simp
      · rw [if_neg hq3]; simp
    unfold ybit at this
    rw [this]
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> simp_all <;> decide

/-! ## The matrices of Definition 3.4 and Theorem 3.7 -/

variable (S : Finset ℕ)

/-- `y`. -/
def yv : S → ZMod 2 := fun q => ybit q
/-- `z`. -/
def zv : S → ZMod 2 := fun q => zbit q
/-- The all-ones vector `1`. -/
def one' : S → ZMod 2 := fun _ => 1

/-- `A` of Definition 3.4: `A_{qr} = lbit q r` off the diagonal, diagonal chosen with `A·1 = 0`. -/
def amat : Matrix S S (ZMod 2) := fun q r =>
  if q = r then ∑ s ∈ (univ : Finset S).erase q, lbit q s else lbit q r

/-- `D_c d`. -/
def dg (c d : S → ZMod 2) : S → ZMod 2 := fun q => c q * d q

/-- `(u, v) ∈ N(l) = ker M₀`, `M₀ = [[A, D_y], [D_z, A + D_y]]`. -/
def InN (u v : S → ZMod 2) : Prop :=
  amat S *ᵥ u + dg S (yv S) v = 0 ∧ dg S (zv S) u + (amat S *ᵥ v + dg S (yv S) v) = 0

/-- `M₁ = [[A + Aᵀ, Aᵀ], [A, D_z]]` (§3.4). -/
def m1 : Matrix (S ⊕ S) (S ⊕ S) (ZMod 2) :=
  fromBlocks (amat S + (amat S)ᵀ) (amat S)ᵀ (amat S) (diagonal (zv S))

/-- `w = (y + z, 0)` (§3.4). -/
def wv : S ⊕ S → ZMod 2 := Sum.elim (yv S + zv S) 0

/-- The bordered matrix `[[M₁, w], [wᵀ, 0]]` of Theorem 3.7. -/
def bord : Matrix ((S ⊕ S) ⊕ Unit) ((S ⊕ S) ⊕ Unit) (ZMod 2) :=
  fromBlocks (m1 S) (replicateCol Unit (wv S)) (replicateRow Unit (wv S)) 0

/-- Odd primes. -/
def OddPrimes : Prop := ∀ q ∈ S, q.Prime ∧ q % 2 = 1

/-! ## Lemma 3.5 -/

theorem two_eq_zero' (x : ZMod 2) : x + x = 0 := by revert x; decide

theorem amat_mulVec_one : amat S *ᵥ one' S = 0 := by
  ext q
  simp only [mulVec, dotProduct, one', mul_one, Pi.zero_apply]
  rw [← add_sum_erase _ _ (mem_univ q)]
  have : ∑ x ∈ (univ : Finset S).erase q, amat S q x = ∑ s ∈ (univ : Finset S).erase q, lbit q s :=
    sum_congr rfl fun x hx => by
      unfold amat; rw [if_neg (Ne.symm (ne_of_mem_erase hx))]
  rw [this]
  unfold amat
  rw [if_pos rfl]
  exact two_eq_zero' _

theorem amat_add_transpose_apply (hS : OddPrimes S) (q r : S) :
    (amat S + (amat S)ᵀ) q r = yv S q * yv S r + if q = r then yv S q else 0 := by
  change amat S q r + amat S r q = _
  by_cases h : q = r
  · subst h
    rw [if_pos rfl, two_eq_zero']
    unfold yv; generalize ybit q = x; revert x; decide
  · rw [if_neg h]
    unfold amat
    rw [if_neg h, if_neg (Ne.symm h), add_zero]
    exact lbit_add_lbit (hS q q.2).1 (hS r r.2).1 (hS q q.2).2 (hS r r.2).2
      (fun h' => h (Subtype.ext h'))

/-- Lemma 3.5: `(A + Aᵀ) c = y (yᵀc) + D_y c`. -/
theorem amat_add_transpose_mulVec (hS : OddPrimes S) (c : S → ZMod 2) :
    (amat S + (amat S)ᵀ) *ᵥ c = (yv S ⬝ᵥ c) • yv S + dg S (yv S) c := by
  ext q
  simp only [mulVec, dotProduct, amat_add_transpose_apply S hS, add_mul, sum_add_distrib,
    Pi.add_apply, Pi.smul_apply, smul_eq_mul, dg, ite_mul, zero_mul, sum_ite_eq, mem_univ, if_true]
  rw [mul_comm (∑ i, yv S i * c i), mul_sum]
  congr 1
  exact sum_congr rfl fun r _ => by ring

theorem sum_yv (hS : OddPrimes S) : yv S ⬝ᵥ one' S = ∑ q ∈ S, ybit q := by
  simp only [dotProduct, one', mul_one, yv]
  exact sum_coe_sort S ybit

theorem sum_zv (hS : OddPrimes S) : zv S ⬝ᵥ one' S = ∑ q ∈ S, zbit q := by
  simp only [dotProduct, one', mul_one, zv]
  exact sum_coe_sort S zbit

/-- Lemma 3.5 under (3.5): `yᵀ1 = 0`, `zᵀ1 = 1`. -/
theorem y1_z1 (hS : OddPrimes S) (h5 : (∏ q ∈ S, q) % 8 = 5) :
    yv S ⬝ᵥ one' S = 0 ∧ zv S ⬝ᵥ one' S = 1 := by
  rw [sum_yv S hS, sum_zv S hS]
  apply bits_of_five
  rw [← prod_cls S (fun q hq => (hS q hq).2)]
  have : (((∏ q ∈ S, q : ℕ)) : ZMod 8) = ((((∏ q ∈ S, q) % 8 : ℕ)) : ZMod 8) :=
    (ZMod.natCast_mod _ 8).symm
  rw [this, h5]; rfl

/-! ## Lemma 3.9 -/

/-- `T c = c + (yᵀc) 1`. -/
def tm (c : S → ZMod 2) : S → ZMod 2 := c + (yv S ⬝ᵥ c) • one' S

theorem tm_tm (hy : yv S ⬝ᵥ one' S = 0) (c : S → ZMod 2) : tm S (tm S c) = c := by
  unfold tm
  rw [dotProduct_add, dotProduct_smul, hy, smul_eq_mul, mul_zero, add_zero, add_assoc,
    ← add_smul, two_eq_zero', zero_smul, add_zero]

theorem amat_tm (c : S → ZMod 2) : amat S *ᵥ tm S c = amat S *ᵥ c := by
  unfold tm
  rw [mulVec_add, mulVec_smul, amat_mulVec_one, smul_zero, add_zero]

theorem dg_one (c : S → ZMod 2) : dg S c (one' S) = c := by
  ext q; simp [dg, one']

theorem aat_tm (hS : OddPrimes S) (hy : yv S ⬝ᵥ one' S = 0) (c : S → ZMod 2) :
    (amat S + (amat S)ᵀ) *ᵥ tm S c = dg S (yv S) c := by
  rw [amat_add_transpose_mulVec S hS]
  unfold tm
  have hd : dg S (yv S) (c + (yv S ⬝ᵥ c) • one' S) = dg S (yv S) c + (yv S ⬝ᵥ c) • yv S := by
    ext q; simp only [dg, one', Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  rw [hd, dotProduct_add, dotProduct_smul, hy, smul_eq_mul, mul_zero, add_zero]
  ext q
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  have := two_eq_zero' ((yv S ⬝ᵥ c) * yv S q)
  calc (yv S ⬝ᵥ c) * yv S q + (dg S (yv S) c q + (yv S ⬝ᵥ c) * yv S q)
      = dg S (yv S) c q + ((yv S ⬝ᵥ c) * yv S q + (yv S ⬝ᵥ c) * yv S q) := by ring
    _ = dg S (yv S) c q := by rw [this, add_zero]

theorem m1_mulVec (a b : S → ZMod 2) :
    m1 S *ᵥ Sum.elim a b =
      Sum.elim ((amat S + (amat S)ᵀ) *ᵥ a + (amat S)ᵀ *ᵥ b) (amat S *ᵥ a + dg S (zv S) b) := by
  unfold m1
  rw [fromBlocks_mulVec]
  congr 2
  ext q
  simp [mulVec_diagonal, dg]

/-- **Lemma 3.9** (v1 l.1103–1116): `M₁ (a, b) = 0 ↔ (b, T(a + b)) ∈ N(l)`. -/
theorem m1_ker_iff (hS : OddPrimes S) (hy : yv S ⬝ᵥ one' S = 0) (a b : S → ZMod 2) :
    m1 S *ᵥ Sum.elim a b = 0 ↔ InN S b (tm S (a + b)) := by
  -- (a, b) = P (u, v) with u = b, v = T(a + b): a = u + T v
  set u := b
  set v := tm S (a + b)
  have ha : a = u + tm S v := by
    show a = b + tm S (tm S (a + b))
    rw [tm_tm S hy]; ext q; simp only [Pi.add_apply]
    rw [add_comm (a q), ← add_assoc, two_eq_zero', zero_add]
  rw [ha, m1_mulVec]
  have e1 : (amat S + (amat S)ᵀ) *ᵥ (u + tm S v) + (amat S)ᵀ *ᵥ u =
      amat S *ᵥ u + dg S (yv S) v := by
    rw [mulVec_add, aat_tm S hS hy, add_mulVec]
    ext q; simp only [Pi.add_apply]
    have := two_eq_zero' (((amat S)ᵀ *ᵥ u) q)
    calc (amat S *ᵥ u) q + ((amat S)ᵀ *ᵥ u) q + dg S (yv S) v q + ((amat S)ᵀ *ᵥ u) q
        = (amat S *ᵥ u) q + dg S (yv S) v q + (((amat S)ᵀ *ᵥ u) q + ((amat S)ᵀ *ᵥ u) q) := by ring
      _ = _ := by rw [this, add_zero]
  have e2 : amat S *ᵥ (u + tm S v) + dg S (zv S) u =
      (amat S *ᵥ u + dg S (yv S) v) + (dg S (zv S) u + (amat S *ᵥ v + dg S (yv S) v)) := by
    rw [mulVec_add, amat_tm]
    ext q; simp only [Pi.add_apply]
    have := two_eq_zero' (dg S (yv S) v q)
    calc (amat S *ᵥ u) q + (amat S *ᵥ v) q + dg S (zv S) u q
        = (amat S *ᵥ u) q + (amat S *ᵥ v) q + dg S (zv S) u q + 0 := by rw [add_zero]
      _ = _ := by rw [← this]; ring
  rw [e1, e2]
  unfold InN
  constructor
  · intro h
    have h1 := congrArg (fun f => f ∘ Sum.inl) h
    have h2 := congrArg (fun f => f ∘ Sum.inr) h
    simp only [Sum.elim_comp_inl, Sum.elim_comp_inr] at h1 h2
    refine ⟨?_, ?_⟩
    · ext q; exact congrFun h1 q
    · ext q
      have k1 := congrFun h1 q
      have k2 := congrFun h2 q
      simp only [Pi.add_apply, Function.comp_apply, Pi.zero_apply] at k1 k2 ⊢
      rw [k1, zero_add] at k2; exact k2
  · rintro ⟨h1, h2⟩
    rw [h1, h2, add_zero]
    ext q; cases q <;> rfl

/-! ## Lemma 3.8 -/

/-- **Lemma 3.8** (v1 l.1095–1101): `M` symmetric over `𝔽₂`, `ker M = {0, ξ}`, `wᵀξ = 1` ⇒ the
bordered determinant is non-zero. -/
theorem lemma38 {n : Type} [Fintype n] [DecidableEq n] (M : Matrix n n (ZMod 2)) (hM : Mᵀ = M)
    (w ξ : n → ZMod 2) (hker : ∀ x, M *ᵥ x = 0 ↔ x = 0 ∨ x = ξ) (hw : w ⬝ᵥ ξ = 1) :
    (fromBlocks M (replicateCol Unit w) (replicateRow Unit w) 0).det ≠ 0 := by
  intro hdet
  obtain ⟨v, hv0, hv⟩ := (exists_mulVec_eq_zero_iff).mpr hdet
  rw [fromBlocks_mulVec] at hv
  set x := v ∘ Sum.inl
  set a := v (Sum.inr ())
  have hcol : replicateCol Unit w *ᵥ (v ∘ Sum.inr) = a • w := by
    ext i; simp [mulVec, dotProduct, a, mul_comm]
  have hrow : replicateRow Unit w *ᵥ x = fun _ => w ⬝ᵥ x := by
    ext i; simp [mulVec, dotProduct]
  have h1 := congrArg (fun f => f ∘ Sum.inl) hv
  have h2 := congrArg (fun f => f (Sum.inr ())) hv
  simp only [Sum.elim_comp_inl, hcol, hrow] at h1 h2
  simp only [Sum.elim_inr, zero_mulVec, add_zero, Pi.zero_apply] at h2
  have h1' : M *ᵥ x + a • w = 0 := h1
  clear h1
  have hξ : M *ᵥ ξ = 0 := (hker ξ).mpr (Or.inr rfl)
  -- pair the first equation with ξ
  have hpair : ξ ⬝ᵥ (M *ᵥ x + a • w) = 0 := by
    rw [h1']; exact dotProduct_zero _
  rw [dotProduct_add, dotProduct_mulVec, ← mulVec_transpose, hM, hξ,
    zero_dotProduct, zero_add, dotProduct_smul, dotProduct_comm, hw, smul_eq_mul, mul_one] at hpair
  rw [hpair, zero_smul, add_zero] at h1'
  rcases (hker x).mp h1' with hx | hx
  · apply hv0
    ext i
    rcases i with i | i
    · exact congrFun hx i
    · cases i; exact hpair
  · rw [hx, hw] at h2; exact one_ne_zero h2

theorem m1_transpose : (m1 S)ᵀ = m1 S := by
  unfold m1
  rw [fromBlocks_transpose, transpose_add, transpose_transpose, diagonal_transpose, add_comm]

/-- The vector `P(u, v) = (u + T v, u)` (Lemma 3.9). -/
def pvec (u v : S → ZMod 2) : S ⊕ S → ZMod 2 := Sum.elim (u + tm S v) u

/-- `1ᵀ (A v) = yᵀ v`, i.e. `Aᵀ 1 = y` (Lemma 3.5). -/
theorem one_amat (hS : OddPrimes S) (hy : yv S ⬝ᵥ one' S = 0) (v : S → ZMod 2) :
    one' S ⬝ᵥ (amat S *ᵥ v) = yv S ⬝ᵥ v := by
  have h := amat_add_transpose_mulVec S hS (one' S)
  rw [hy, zero_smul, zero_add, dg_one, add_mulVec, amat_mulVec_one, zero_add,
    mulVec_transpose] at h
  rw [dotProduct_mulVec, h]

/-- **Corollary 3.10, algebraic half**: if `N(l)` is spanned by `(u, v)` with `yᵀu + zᵀv = 1`, the
bordered determinant of Theorem 3.7 is non-zero (via Lemmas 3.5, 3.8, 3.9). -/
theorem bord_det_ne_zero (hS : OddPrimes S) (h5 : (∏ q ∈ S, q) % 8 = 5) (u v : S → ZMod 2)
    (hN : InN S u v) (hspan : ∀ u' v', InN S u' v' → (u' = 0 ∧ v' = 0) ∨ (u' = u ∧ v' = v))
    (h1 : yv S ⬝ᵥ u + zv S ⬝ᵥ v = 1) : (bord S).det ≠ 0 := by
  obtain ⟨hy, hz⟩ := y1_z1 S hS h5
  -- zᵀu = 0: sum the entries of the second row block of M₀
  have hzu : zv S ⬝ᵥ u = 0 := by
    have h2 := congrArg (fun f => one' S ⬝ᵥ f) hN.2
    simp only [dotProduct_add, dotProduct_zero] at h2
    rw [one_amat S hS hy] at h2
    have e1 : one' S ⬝ᵥ dg S (zv S) u = zv S ⬝ᵥ u := by simp [dotProduct, one', dg]
    have e2 : one' S ⬝ᵥ dg S (yv S) v = yv S ⬝ᵥ v := by simp [dotProduct, one', dg]
    rw [e1, e2, two_eq_zero', add_zero] at h2
    exact h2
  apply lemma38 (m1 S) (m1_transpose S) (wv S) (pvec S u v)
  · rintro x
    obtain ⟨a, b, rfl⟩ : ∃ a b, x = Sum.elim a b := ⟨x ∘ Sum.inl, x ∘ Sum.inr, by ext i; cases i <;> rfl⟩
    rw [m1_ker_iff S hS hy]
    constructor
    · intro h
      rcases hspan _ _ h with ⟨hb, ht⟩ | ⟨hb, ht⟩
      · left
        have : a + b = 0 := by rw [← tm_tm S hy (a + b), ht]; unfold tm; simp
        rw [hb, add_zero] at this
        rw [this, hb]; ext i; cases i <;> rfl
      · right
        have : a + b = tm S v := by rw [← ht, tm_tm S hy]
        unfold pvec
        rw [← hb]
        congr 1
        rw [← this]; ext q; simp only [Pi.add_apply]
        rw [add_comm (a q), ← add_assoc, two_eq_zero', zero_add]
    · rintro (h | h)
      · have ha : Sum.elim a b = Sum.elim (0 : S → ZMod 2) 0 := by
          rw [h]; ext i; cases i <;> rfl
        rw [Sum.elim_eq_iff] at ha
        rw [ha.1, ha.2, add_zero]
        have hd0 : ∀ c, dg S c 0 = 0 := fun c => by ext q; simp [dg]
        unfold InN tm; simp [hd0]
      · unfold pvec at h
        rw [Sum.elim_eq_iff] at h
        rw [h.1, h.2]
        have : u + tm S v + u = tm S v := by
          ext q; simp only [Pi.add_apply]
          rw [add_comm (u q), add_assoc, two_eq_zero', add_zero]
        rw [this, tm_tm S hy]
        exact hN
  · -- wᵀ P(u, v) = yᵀu + zᵀu + zᵀv
    have hw : wv S ⬝ᵥ pvec S u v = (yv S + zv S) ⬝ᵥ (u + tm S v) := by
      simp [wv, pvec, dotProduct, Fintype.sum_sum_type]
    rw [hw]
    unfold tm
    simp only [add_dotProduct, dotProduct_add, dotProduct_smul, hy, hz, smul_eq_mul]
    rw [hzu]
    revert h1
    generalize yv S ⬝ᵥ u = p
    generalize yv S ⬝ᵥ v = q
    generalize zv S ⬝ᵥ v = s
    revert p q s
    decide

end R7D
end H10NumberFields
