import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Ring

/-!
# The denominator cannot buy a third label on a square

Four integer matrices of rank at most two give the corner products
Xᵢⱼ Yⱼₖ Zₖₗ Wₗᵢ. This is the edge product model of a square with
separable local rows. We ask how many labels can be exactly
shared among the four sites, after division by a common denominator D
and reduction modulo q as in OpenAI, *Arithmetic tensor geometry*, §1.

Two labels are possible and three are impossible for every D > 0 and
q > 1. The reason involves the order of the four sites. At a prime
dividing q, each singular three-label edge offers a nonidentity permutation
of cost at most the diagonal cost, where cost is the valuation of the
product of the selected entries. A nonempty ordered subsequence of the
four permutations composes to the identity. Its three closed paths include
a mixed corner, contradicting the total valuation bound.
-/

namespace ArithmeticSquare

open Matrix Finset

private abbrev T := Fin 3
private abbrev M := Matrix T T ℤ

private def σ : Fin 5 → T → T :=
  ![![0,2,1], ![1,0,2], ![1,2,0], ![2,0,1], ![2,1,0]]

private def move (x : Fin 5) (a : Bool) (i : T) : T :=
  if a then σ x i else i

private theorem bij (x : Fin 5) (a : Bool) : Function.Bijective (move x a) := by
  apply Finite.injective_iff_bijective.mp
  exact (show ∀ u b i j, move u b i = move u b j → i = j by decide +kernel) x a

set_option maxHeartbeats 2000000 in
private theorem close_path : ∀ x y z w : Fin 5, ∃ a b c d : Bool,
    (∀ i, move w d (move z c (move y b (move x a i))) = i) ∧
    (∃ i, ¬ (i = move x a i ∧ move x a i = move y b (move x a i) ∧
      move y b (move x a i) = move z c (move y b (move x a i)))) := by
  decide +kernel

private def loadOf (A : M) (f : T → T) := ∏ i, A i (f i)

private def Cheap (p : ℕ) (u v : ℤ) :=
  u ≠ 0 ∧ v ≠ 0 ∧ padicValInt p u ≤ padicValInt p v

private theorem Cheap.mul {p : ℕ} [Fact p.Prime] {a b c d : ℤ}
    (h : Cheap p a b) (g : Cheap p c d) : Cheap p (a * c) (b * d) := by
  refine ⟨mul_ne_zero h.1 g.1, mul_ne_zero h.2.1 g.2.1, ?_⟩
  rw [padicValInt.mul h.1 g.1, padicValInt.mul h.2.1 g.2.1]
  exact Nat.add_le_add h.2.2 g.2.2

private theorem cheap_switch (p : ℕ) [Fact p.Prime] (A : M)
    (ha : A.det = 0) (h : loadOf A id ≠ 0) :
    ∃ x, ∀ b, Cheap p (loadOf A (move x b)) (loadOf A id) := by
  let m := (p : ℤ) ^ (padicValInt p (loadOf A id) + 1)
  have hm : ¬ m ∣ loadOf A id := by
    unfold m
    rw [padicValInt_dvd_iff]
    simp [h]
  obtain ⟨x, hx⟩ : ∃ x, ¬ m ∣ loadOf A (σ x) := by
    by_contra! hd
    apply hm
    have hh := dvd_add (dvd_sub (dvd_sub (dvd_add (hd 0) (hd 1)) (hd 2)) (hd 3)) (hd 4)
    have he : loadOf A id = loadOf A (σ 0) + loadOf A (σ 1) -
        loadOf A (σ 2) - loadOf A (σ 3) + loadOf A (σ 4) := by
      rw [det_fin_three] at ha
      change A 0 0 * A 1 1 * A 2 2 - A 0 0 * A 1 2 * A 2 1 -
        A 0 1 * A 1 0 * A 2 2 + A 0 1 * A 1 2 * A 2 0 +
        A 0 2 * A 1 0 * A 2 1 - A 0 2 * A 1 1 * A 2 0 = 0 at ha
      simp only [loadOf, Fin.prod_univ_three]
      change A 0 0 * A 1 1 * A 2 2 = A 0 0 * A 1 2 * A 2 1 +
        A 0 1 * A 1 0 * A 2 2 - A 0 1 * A 1 2 * A 2 0 -
        A 0 2 * A 1 0 * A 2 1 + A 0 2 * A 1 1 * A 2 0
      omega
    rw [he]
    exact hh
  refine ⟨x, fun b => ?_⟩
  cases b
  · exact ⟨h, h, le_rfl⟩
  · unfold m at hx
    rw [padicValInt_dvd_iff, not_or] at hx
    exact ⟨hx.1, h, Nat.le_of_lt_succ (lt_of_not_ge hx.2)⟩

private theorem path_product (X Y Z W : M) (f g h u : T → T)
    (hf : Function.Bijective f) (hg : Function.Bijective g) (hh : Function.Bijective h)
    (hc : ∀ i, u (h (g (f i))) = i) :
    loadOf X f * loadOf Y g * loadOf Z h * loadOf W u =
    ∏ i, X i (f i) * Y (f i) (g (f i)) * Z (g (f i)) (h (g (f i))) * W (h (g (f i))) i := by
  unfold loadOf
  rw [← hf.prod_comp (fun i => Y i (g i)),
    ← (hg.comp hf).prod_comp (fun i => Z i (h i)),
    ← (hh.comp (hg.comp hf)).prod_comp (fun i => W i (u i))]
  simp only [Function.comp_apply, hc, prod_mul_distrib]

private theorem obstruction (X Y Z W : M)
    (hx : X.det = 0) (hy : Y.det = 0) (hz : Z.det = 0) (hw : W.det = 0)
    (D q : ℕ) (hD : 0 < D) (hq : 1 < q)
    (h : ∀ i j k l, (q : ℤ) * D ∣ X i j * Y j k * Z k l * W l i -
      (if i = j ∧ j = k ∧ k = l then (D : ℤ) else 0)) : False := by
  let p := q.minFac
  have hp : p.Prime := Nat.minFac_prime (by omega)
  have : Fact p.Prime := ⟨hp⟩
  have hpq : (p : ℤ) ∣ q := by exact_mod_cast Nat.minFac_dvd q
  have hd : (D : ℤ) ≠ 0 := by omega
  let base := fun i => X i i * Y i i * Z i i * W i i
  have diag (i) : base i ≠ 0 ∧ padicValInt p (base i) = padicValInt p D := by
    obtain ⟨t, ht⟩ := h i i i i
    have he : base i = D * (1 + (q : ℤ) * t) := by
      simp only [and_self, if_true] at ht
      unfold base
      rw [sub_eq_iff_eq_add.mp ht]
      ring
    have hn : ¬ (p : ℤ) ∣ 1 + (q : ℤ) * t := by
      intro hh
      have hu := dvd_sub hh (hpq.mul_right t)
      rw [add_sub_cancel_right] at hu
      have hn : p ∣ 1 := by exact_mod_cast hu
      exact hp.ne_one (Nat.dvd_one.mp hn)
    have h1 : 1 + (q : ℤ) * t ≠ 0 := by intro hh; exact hn (hh ▸ dvd_zero _)
    have hv : padicValInt p (1 + (q : ℤ) * t) = 0 := by
      by_contra ha
      apply hn
      have hr := (padicValInt_dvd_iff (p := p) 1 (1 + (q : ℤ) * t)).mpr
        (Or.inr (Nat.one_le_iff_ne_zero.mpr ha))
      simpa using hr
    rw [he, padicValInt.mul hd h1, hv, add_zero]
    exact ⟨mul_ne_zero hd h1, rfl⟩
  have hid := path_product X Y Z W id id id id Function.bijective_id
    Function.bijective_id Function.bijective_id (fun _ => rfl)
  change _ = ∏ i, base i at hid
  have h0 : loadOf X id * loadOf Y id * loadOf Z id * loadOf W id ≠ 0 := by
    rw [hid]
    exact prod_ne_zero_iff.mpr fun i _ => (diag i).1
  obtain ⟨⟨⟨hX, hY⟩, hZ⟩, hW⟩ : ((loadOf X id ≠ 0 ∧ loadOf Y id ≠ 0) ∧
      loadOf Z id ≠ 0) ∧ loadOf W id ≠ 0 := by simpa only [mul_ne_zero_iff] using h0
  obtain ⟨x, cx⟩ := cheap_switch p X hx hX
  obtain ⟨y, cy⟩ := cheap_switch p Y hy hY
  obtain ⟨z, cz⟩ := cheap_switch p Z hz hZ
  obtain ⟨w, cw⟩ := cheap_switch p W hw hW
  obtain ⟨a, b, c, d, hc, ⟨r, hr⟩⟩ := close_path x y z w
  have bound := (((cx a).mul (cy b)).mul (cz c)).mul (cw d)
  let f := move x a
  let g := move y b
  let u := move z c
  let path := fun i => X i (f i) * Y (f i) (g (f i)) *
    Z (g (f i)) (u (g (f i))) * W (u (g (f i))) i
  rw [path_product X Y Z W _ _ _ _ (bij x a) (bij y b) (bij z c) hc, hid] at bound
  change Cheap p (∏ i, path i) (∏ i, base i) at bound
  have nn (i) := prod_ne_zero_iff.mp bound.1 i (mem_univ i)
  have ge (i) : padicValInt p (base i) ≤ padicValInt p (path i) := by
    rw [(diag i).2]
    have hdiv : (D : ℤ) ∣ path i := by
      have ha := h i (f i) (g (f i)) (u (g (f i)))
      have hb := (dvd_mul_left (D : ℤ) q).trans ha
      unfold path
      rw [dvd_sub_left] at hb
      · exact hb
      · split <;> simp
    exact ((padicValInt_dvd_iff _ _).mp ((padicValInt_dvd _).trans hdiv)).resolve_left (nn i)
  have gt : padicValInt p (base r) < padicValInt p (path r) := by
    rw [(diag r).2]
    have ha := h r (f r) (g (f r)) (u (g (f r)))
    rw [if_neg hr, sub_zero] at ha
    have hh : (p : ℤ) ^ (padicValInt p D + 1) ∣ path r := by
      rw [pow_succ, mul_comm]
      exact (mul_dvd_mul hpq (padicValInt_dvd _)).trans ha
    exact ((padicValInt_dvd_iff _ _).mp hh).resolve_left (nn r)
  have add (t : T → ℤ) (ht : ∀ i, t i ≠ 0) :
      padicValInt p (∏ i, t i) = ∑ i, padicValInt p (t i) := by
    rw [Fin.prod_univ_three, Fin.sum_univ_three, padicValInt.mul (mul_ne_zero (ht 0) (ht 1)) (ht 2),
      padicValInt.mul (ht 0) (ht 1)]
  have hb := bound.2.2
  rw [add path nn, add base (fun i => (diag i).1)] at hb
  exact (sum_lt_sum (fun i _ => ge i) ⟨r, mem_univ _, gt⟩).not_ge hb

theorem square_capacity (n D q : ℕ) (hD : 0 < D) (hq : 1 < q) :
    (∃ X Y Z W : Matrix (Fin n) (Fin n) ℤ,
      X.rank ≤ 2 ∧ Y.rank ≤ 2 ∧ Z.rank ≤ 2 ∧ W.rank ≤ 2 ∧
      ∀ i j k l, (q : ℤ) * D ∣ X i j * Y j k * Z k l * W l i -
        (if i = j ∧ j = k ∧ k = l then (D : ℤ) else 0)) ↔ n ≤ 2 := by
  constructor
  · rintro ⟨X, Y, Z, W, hx, hy, hz, hw, h⟩
    by_contra! hn
    let f : T ↪ Fin n := Fin.castLEEmb (show 3 ≤ n by omega)
    have sing (A : Matrix (Fin n) (Fin n) ℤ) (ha : A.rank ≤ 2) :
        (A.submatrix f f).det = 0 := by
      by_contra hne
      have hc := (rank_submatrix_le A f f).trans ha
      rw [rank_of_det_ne_zero hne, Fintype.card_fin] at hc
      omega
    refine obstruction _ _ _ _ (sing X hx) (sing Y hy) (sing Z hz) (sing W hw)
      D q hD hq (fun i j k l => ?_)
    simpa using h (f i) (f j) (f k) (f l)
  · intro hn
    have low (A : Matrix (Fin n) (Fin n) ℤ) : A.rank ≤ 2 := A.rank_le_width.trans hn
    refine ⟨(D : ℤ) • 1, 1, 1, 1, low _, low _, low _, low _, ?_⟩
    intro i j k l
    simp only [Matrix.smul_apply, smul_eq_mul, one_apply]
    by_cases hij : i = j
    · subst j
      by_cases hik : i = k
      · subst k
        by_cases hil : i = l
        · subst l; simp
        · simp [hil]
      · simp [hik]
    · simp [hij]

end ArithmeticSquare

