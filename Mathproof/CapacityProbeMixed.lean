import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic.Ring

/-!
# Shannon capacity by pairing weighted matrix certificates

A block at vertex v has its own number of labels. Distinct nonadjacent
vertices have orthogonal blocks in the sense of a left/right pairing.
Two such representations may use unrelated finite commutative semirings.
We combine their local multiplicities *before* taking the worst vertex.

This is a weighted form of the fractional Haemers method of Blasiak and
Bukh–Cox (arXiv:1802.00476). All numerical tests below use natural numbers.
A matching code decides the entire rational lower cut of graph capacity.
There is no assertion that all graphs have matching certificates.
-/

namespace CapacityProbeMixed

/-- An encoder into independent words of a strong graph power.
The adjacency relation E need not include the diagonal. -/
def Separated {V : Type} (E : V → V → Prop) {n m : ℕ}
    (e : Fin m → Fin n → V) : Prop :=
  ∀ i j, i ≠ j → ∃ t, e i t ≠ e j t ∧ ¬ E (e i t) (e j t)

/-- For b positive, the strict inequality a / b < Θ(E), written without radicals.
The supremum in the definition of Shannon capacity runs over positive lengths. -/
def Beats {V : Type} (E : V → V → Prop) (a b : ℕ) : Prop :=
  ∃ n m : ℕ, 0 < n ∧ (∃ e : Fin m → Fin n → V, Separated E e) ∧ a^n < m * b^n

/-- Finite tables of left and right features. No positivity is imposed on entries. -/
def Probe {V : Type} (E : V → V → Prop) (K : Type) [CommSemiring K]
    (w : V → ℕ) (r : ℕ) : Prop :=
  ∃ left right : ∀ v, Fin (w v) → Fin r → K,
    (∀ v i j, (∑ a, left v i a * right v j a) = if i = j then 1 else 0) ∧
    (∀ x y, x ≠ y → ¬ E x y → ∀ i j, (∑ a, left x i a * right y j a) = 0)

/-- A coefficient vector can be recovered by pairing with the dual columns.
Counting vectors works even when the finite semiring is not a field. -/
private theorem count_rows {K J A : Type} [CommSemiring K] [Nontrivial K]
    [Fintype K] [Fintype J] [Fintype A] [DecidableEq J]
    (l r : J → A → K)
    (h : ∀ i j, (∑ a, l i a * r j a) = if i = j then 1 else 0) :
    Fintype.card J ≤ Fintype.card A := by
  classical
  let pack (f : J → K) (a : A) := ∑ i, f i * l i a
  have recover (f : J → K) (j : J) : (∑ a, pack f a * r j a) = f j := by
    simp only [pack, Finset.sum_mul, mul_assoc]
    rw [Finset.sum_comm]
    simp [← Finset.mul_sum, h]
  have inj : Function.Injective pack := by
    intro f g he
    funext j
    rw [← recover f j, he, recover]
  have bound := Fintype.card_le_of_injective pack inj
  simp only [Fintype.card_fun] at bound
  exact le_of_not_gt fun hlt =>
    (Nat.pow_lt_pow_right (Fintype.one_lt_card (α := K)) hlt).not_ge bound

/-- The labels of different letters need not have the same cardinality. -/
theorem weighted_packing {V K : Type} [CommSemiring K] [Nontrivial K]
    [Fintype K] {E : V → V → Prop} {w : V → ℕ} {r n m : ℕ}
    (P : Probe E K w r) (e : Fin m → Fin n → V) (he : Separated E e) :
    (∑ i, ∏ t, w (e i t)) ≤ r^n := by
  classical
  obtain ⟨left, right, diag, off⟩ := P
  let J := Σ i : Fin m, ∀ t : Fin n, Fin (w (e i t))
  let l (j : J) (x : Fin n → Fin r) := ∏ t, left (e j.1 t) (j.2 t) (x t)
  let b (j : J) (x : Fin n → Fin r) := ∏ t, right (e j.1 t) (j.2 t) (x t)
  have dual (i j : J) : (∑ x, l i x * b j x) = if i = j then 1 else 0 := by
    simp only [l, b, ← Finset.prod_mul_distrib]
    rw [← Fintype.prod_sum (κ := fun _ : Fin n => Fin r)
      (fun t a => left (e i.1 t) (i.2 t) a * right (e j.1 t) (j.2 t) a)]
    obtain ⟨i, u⟩ := i
    obtain ⟨j, v⟩ := j
    by_cases hij : i = j
    · subst j
      by_cases huv : u = v
      · subst v
        simp [diag]
      · have hne : (⟨i,u⟩ : J) ≠ ⟨i,v⟩ := by simpa using huv
        rw [if_neg hne]
        obtain ⟨t, ht⟩ := Function.ne_iff.mp huv
        apply Finset.prod_eq_zero (Finset.mem_univ t)
        exact (diag (e i t) (u t) (v t)).trans (if_neg ht)
    · have hne : (⟨i,u⟩ : J) ≠ ⟨j,v⟩ := fun h => hij (congrArg Sigma.fst h)
      rw [if_neg hne]
      obtain ⟨t, hxy, hE⟩ := he i j hij
      apply Finset.prod_eq_zero (Finset.mem_univ t)
      exact off _ _ hxy hE _ _
  have h := count_rows l b dual
  simpa [J, Fintype.card_pi, Fintype.card_fun] using h

private theorem pair_bound {m D : ℕ} (hD : 0 < D) (f g : Fin m → ℕ)
    (h : ∀ i, D ≤ f i * g i) :
    m^2 * D ≤ (∑ i, f i) * (∑ i, g i) := by
  have cs := Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul
    (r := fun _ : Fin m => D) (f := fun i => D * f i) (g := g) Finset.univ
    (fun _ _ => Nat.zero_le _) (fun _ _ => Nat.zero_le _)
    (fun i _ => by rw [sq, mul_assoc]; exact Nat.mul_le_mul_left _ (h i))
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, Nat.nsmul_eq_mul,
    ← Finset.mul_sum] at cs
  apply Nat.le_of_mul_le_mul_left _ hD
  calc
    D * (m^2 * D) = (m * D)^2 := by ring
    _ ≤ (D * ∑ i, f i) * ∑ i, g i := cs
    _ = D * ((∑ i, f i) * ∑ i, g i) := mul_assoc _ _ _

private theorem shift {a b n m d : ℕ} :
    (a^2 * d)^n = (a^n)^2 * d^n ∧
    ((m^2 * d^n) * (b^2)^n) = (m * b^n)^2 * d^n := by
  constructor
  · rw [mul_pow, ← pow_mul, ← pow_mul, Nat.mul_comm 2 n]
  · rw [mul_pow, ← pow_mul, ← pow_mul, Nat.mul_comm 2 n]
    ring

/-- The two tables certify an upper bound on every block length. If a finite
code saturates it, all strict rational comparisons become integer tests. -/
theorem capacity_certificate {V K L : Type} [Fintype V]
    [CommSemiring K] [Nontrivial K] [Fintype K]
    [CommSemiring L] [Nontrivial L] [Fintype L]
    {E : V → V → Prop} {u v : V → ℕ} {r s d : ℕ}
    (P : Probe E K u r) (Q : Probe E L v s)
    (hd : 0 < d) (h : ∀ x, d ≤ u x * v x) :
    (∀ n m (e : Fin m → Fin n → V), Separated E e → m^2 * d^n ≤ (r*s)^n) ∧
    (∀ a b, Beats E a b → a^2 * d < r*s * b^2) ∧
    (∀ k M (c : Fin M → Fin k → V), 0 < k → Separated E c →
      M^2 * d^k = (r*s)^k → ∀ a b, Beats E a b ↔ a^2 * d < r*s * b^2) := by
  have bound (n m : ℕ) (e : Fin m → Fin n → V) (he : Separated E e) :
      m^2 * d^n ≤ (r*s)^n := by
    rw [mul_pow]
    refine le_trans (pair_bound (D := d^n) (Nat.pow_pos hd)
      (fun i => ∏ t, u (e i t)) (fun i => ∏ t, v (e i t)) ?_)
      (Nat.mul_le_mul (weighted_packing P e he) (weighted_packing Q e he))
    intro i
    rw [← Finset.prod_mul_distrib]
    simpa using (Finset.prod_le_prod' (s := Finset.univ)
      (f := fun _ : Fin n => d) (g := fun t => u (e i t) * v (e i t))
      (fun t _ => h (e i t)))
  have upper (a b : ℕ) (hbeat : Beats E a b) : a^2 * d < r*s * b^2 := by
    obtain ⟨n,m,_,⟨e,he⟩,hcode⟩ := hbeat
    have ht := Nat.mul_lt_mul_of_pos_right
      (Nat.pow_lt_pow_left hcode (by decide : 2 ≠ 0)) (Nat.pow_pos hd : 0 < d^n)
    have hs := shift (a := a) (b := b) (n := n) (m := m) (d := d)
    rw [← hs.1, ← hs.2] at ht
    apply lt_of_not_ge
    intro hge
    apply ht.not_ge
    have hc := Nat.mul_le_mul_right ((b^2)^n) (bound n m e he)
    rw [← mul_pow] at hc
    exact hc.trans (Nat.pow_le_pow_left hge n)
  refine ⟨bound, upper, ?_⟩
  intro k M c hk hc eq a b
  refine ⟨upper a b, fun hab => ⟨k, M, hk, ⟨c,hc⟩, ?_⟩⟩
  have hp := Nat.pow_lt_pow_left hab hk.ne'
  have hs := shift (a := a) (b := b) (n := k) (m := M) (d := d)
  rw [hs.1, mul_pow (r*s), ← eq, hs.2] at hp
  exact lt_of_not_ge fun hge => hp.not_ge
    (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hge 2))

end CapacityProbeMixed
