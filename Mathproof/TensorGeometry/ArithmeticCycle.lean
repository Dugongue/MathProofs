import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.Ring

/-!
# Exact integral sharing on long cycles

Place n labels at each vertex of a cycle. Each edge contributes an
integer matrix of rank at most r. The coefficient of a labeling is the
product of its edge entries. This includes edge contractions for local
rows separable in the two incident indices. We divide by D and allow
arbitrary multiples of q, as in OpenAI, *Arithmetic tensor geometry*, §1.

For every length at least (r + 1)!, this network shares exactly up to r
labels, regardless of the denominator. The length bound is sufficient.
The proof combines a determinant comparison at one prime with the
pigeonhole principle on prefix products of permutations. Only the first
L matrices are used. A labeling closes when its values at 0 and L agree.
-/

namespace ArithmeticCycle

open Finset Matrix Equiv

private def weight {m : ℕ} (A : Matrix (Fin m) (Fin m) ℤ) (σ : Perm (Fin m)) :=
  ∏ i, A i (σ i)

private theorem switching {m p : ℕ} [Fact p.Prime] (A : Matrix (Fin m) (Fin m) ℤ)
    (hs : A.det = 0) (hn : weight A 1 ≠ 0) :
    ∃ σ : Perm (Fin m), σ ≠ 1 ∧ weight A σ ≠ 0 ∧
      padicValInt p (weight A σ) ≤ padicValInt p (weight A 1) := by
  let u := (p : ℤ) ^ (padicValInt p (weight A 1) + 1)
  have hu : ¬ u ∣ weight A 1 := by
    unfold u
    rw [padicValInt_dvd_iff]
    simp [hn]
  obtain ⟨σ, hσ, hv⟩ : ∃ σ : Perm (Fin m), σ ≠ 1 ∧ ¬ u ∣ weight A σ := by
    by_contra! h
    have hd : Aᵀ.det = 0 := by rw [det_transpose, hs]
    rw [det_apply', ← add_sum_erase _ _ (mem_univ 1)] at hd
    simp only [map_one, Units.val_one, Int.cast_one, one_mul, transpose_apply] at hd
    have hv : u ∣ ∑ σ ∈ (univ.erase (1 : Perm (Fin m))),
        (Perm.sign σ : ℤ) * ∏ i, A i (σ i) := by
      refine dvd_sum fun σ hσ => ?_
      exact (h σ (mem_erase.mp hσ).1).mul_left _
    apply hu
    unfold weight
    exact (eq_neg_of_add_eq_zero_left hd).symm ▸ dvd_neg.mpr hv
  unfold u at hv
  rw [padicValInt_dvd_iff, not_or] at hv
  exact ⟨σ, hσ, hv.1, Nat.le_of_lt_succ (lt_of_not_ge hv.2)⟩

private theorem cost_prod {I : Type} {p : ℕ} [Fact p.Prime]
    (s : Finset I) (f : I → ℤ) (h : ∀ i ∈ s, f i ≠ 0) :
    padicValInt p (∏ i ∈ s, f i) = ∑ i ∈ s, padicValInt p (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    have hs (j) (hj : j ∈ s) := h j (mem_insert_of_mem hj)
    rw [prod_insert hi, padicValInt.mul (h i (mem_insert_self _ _)) (prod_ne_zero_iff.mpr hs),
      ih hs, sum_insert hi]

private theorem paths {m L : ℕ} (hL : m.factorial ≤ L) (σ : ℕ → Perm (Fin m))
    (hn : ∀ t < L, σ t ≠ 1) :
    ∃ P : ℕ → Perm (Fin m), P 0 = P L ∧
      (∀ t, P (t + 1) = P t ∨ P (t + 1) = σ t * P t) ∧
      ∃ i, ¬ ∀ t ∈ range L, P t i = P (t + 1) i := by
  let F : ℕ → Perm (Fin m) := Nat.rec 1 (fun t v => σ t * v)
  have step (t) : F (t + 1) = σ t * F t := rfl
  obtain ⟨a, b, hab, he⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun j : Fin (L + 1) => F j.val) (by
      rw [Fintype.card_perm, Fintype.card_fin, Fintype.card_fin]
      omega)
  obtain ⟨l, u, hlu, hub, heq⟩ : ∃ l u : ℕ, l < u ∧ u ≤ L ∧ F l = F u := by
    rcases lt_or_gt_of_ne hab with h | h
    · exact ⟨a.val, b.val, h, by omega, he⟩
    · exact ⟨b.val, a.val, h, by omega, he.symm⟩
  let P := fun t => F (max l (min t u))
  refine ⟨P, ?_, ?_, ?_⟩
  · simpa [P, min_eq_right hub, max_eq_right hlu.le] using heq
  · intro t
    by_cases ht : l ≤ t ∧ t < u
    · right
      simpa [P, min_eq_left ht.2.le, min_eq_left (show t + 1 ≤ u from ht.2), max_eq_right ht.1,
        max_eq_right (by omega : l ≤ t + 1)] using step t
    · left
      unfold P
      congr 1
      omega
  · by_contra! hf
    have he' : F l = F (l + 1) := by
      apply Equiv.ext
      intro i
      simpa [P, min_eq_left hlu.le, min_eq_left (show l + 1 ≤ u from hlu), max_eq_right (by omega : l ≤ l + 1)]
        using hf i l (mem_range.mpr (by omega))
    rw [step] at he'
    exact hn l (by omega) (mul_right_cancel (show σ l * F l = 1 * F l by rw [one_mul, ← he']))

private theorem obstruction {m L D q : ℕ} (hL : m.factorial ≤ L)
    (hD : 0 < D) (hq : 1 < q)
    (A : ℕ → Matrix (Fin m) (Fin m) ℤ) (hs : ∀ t < L, (A t).det = 0)
    (h : ∀ x : ℕ → Fin m, x 0 = x L →
        (q : ℤ) * D ∣ (∏ t ∈ range L, A t (x t) (x (t + 1))) -
          (if ∀ t ∈ range L, x t = x (t + 1) then (D : ℤ) else 0)) : False := by
  classical
  let p := q.minFac
  have hp : p.Prime := Nat.minFac_prime (by omega)
  have : Fact p.Prime := ⟨hp⟩
  have hpq : (p : ℤ) ∣ q := by exact_mod_cast Nat.minFac_dvd q
  have hd : (D : ℤ) ≠ 0 := by omega
  let base := fun i => ∏ t ∈ range L, A t i i
  have diag (i) : base i ≠ 0 ∧ padicValInt p (base i) = padicValInt p D := by
    obtain ⟨s, ht⟩ := h (fun _ => i) rfl
    have he : base i = D * (1 + (q : ℤ) * s) := by
      simp only [forall_const, if_true, implies_true] at ht
      unfold base
      rw [sub_eq_iff_eq_add.mp ht]
      ring
    have hn : ¬ (p : ℤ) ∣ 1 + (q : ℤ) * s := by
      intro hh
      have hu := dvd_sub hh (hpq.mul_right s)
      rw [add_sub_cancel_right] at hu
      have hn : p ∣ 1 := by exact_mod_cast hu
      exact hp.ne_one (Nat.dvd_one.mp hn)
    have h1 : 1 + (q : ℤ) * s ≠ 0 := by intro hh; exact hn (hh ▸ dvd_zero _)
    have hv : padicValInt p (1 + (q : ℤ) * s) = 0 := by
      by_contra ha
      apply hn
      have hr := (padicValInt_dvd_iff (p := p) 1 (1 + (q : ℤ) * s)).mpr
        (Or.inr (Nat.one_le_iff_ne_zero.mpr ha))
      simpa using hr
    rw [he, padicValInt.mul hd h1, hv, add_zero]
    exact ⟨mul_ne_zero hd h1, rfl⟩
  have clean (t) (ht : t < L) : weight (A t) 1 ≠ 0 := by
    apply prod_ne_zero_iff.mpr
    intro i _
    exact prod_ne_zero_iff.mp (diag i).1 t (mem_range.mpr ht)
  have ex (t) : ∃ σ : Perm (Fin m), t < L → σ ≠ 1 ∧ weight (A t) σ ≠ 0 ∧
      padicValInt p (weight (A t) σ) ≤ padicValInt p (weight (A t) 1) := by
    by_cases ht : t < L
    · obtain ⟨σ, hσ⟩ := switching (p := p) _ (hs t ht) (clean t ht)
      exact ⟨σ, fun _ => hσ⟩
    · exact ⟨1, fun h => (ht h).elim⟩
  choose σ hσ using ex
  obtain ⟨P, hc, step, j, hj⟩ := paths hL σ (fun t ht => (hσ t ht).1)
  let E := fun t i => A t (P t i) (P (t+1) i)
  let cut := fun t => ∏ i, E t i
  have good (t) (ht : t ∈ range L) : cut t ≠ 0 ∧
      padicValInt p (cut t) ≤ padicValInt p (weight (A t) 1) := by
    rcases step t with he | he
    · have heq : cut t = weight (A t) 1 := by
        unfold cut E weight
        rw [he]
        exact (P t).bijective.prod_comp (fun i => A t i i)
      rw [heq]
      exact ⟨clean t (mem_range.mp ht), le_rfl⟩
    · have heq : cut t = weight (A t) (σ t) := by
        unfold cut E weight
        rw [he]
        exact (P t).bijective.prod_comp (fun i => A t i (σ t i))
      rw [heq]
      exact (hσ t (mem_range.mp ht)).2
  let path := fun i => ∏ t ∈ range L, E t i
  have total : padicValInt p (∏ i, path i) ≤ padicValInt p (∏ i, base i) := by
    have hc' : (∏ i, path i) = ∏ t ∈ range L, cut t := prod_comm
    have hb : (∏ i, base i) = ∏ t ∈ range L, weight (A t) 1 := prod_comm
    rw [hc', hb, cost_prod _ _ (fun t ht => (good t ht).1),
      cost_prod _ _ (fun t ht => clean t (mem_range.mp ht))]
    exact sum_le_sum fun t ht => (good t ht).2
  have nn (i) : path i ≠ 0 := by
    refine prod_ne_zero_iff.mpr fun t ht => ?_
    exact prod_ne_zero_iff.mp (good t ht).1 i (mem_univ _)
  have hg (i) : (q : ℤ) * D ∣ path i -
      (if ∀ t ∈ range L, P t i = P (t+1) i then (D : ℤ) else 0) :=
    h (fun t => P t i) (congrArg (fun τ : Perm (Fin m) => τ i) hc)
  have ge (i) (_ : i ∈ univ) : padicValInt p (base i) ≤ padicValInt p (path i) := by
    rw [(diag i).2]
    have hb := (dvd_mul_left (D : ℤ) q).trans (hg i)
    have hdiv : (D : ℤ) ∣ path i := by
      rw [dvd_sub_left] at hb
      · exact hb
      · split <;> simp
    exact ((padicValInt_dvd_iff _ _).mp ((padicValInt_dvd _).trans hdiv)).resolve_left (nn i)
  have gt : padicValInt p (base j) < padicValInt p (path j) := by
    rw [(diag j).2]
    have ha := hg j
    rw [if_neg hj, sub_zero] at ha
    have hh : (p : ℤ) ^ (padicValInt p D + 1) ∣ path j := by
      rw [pow_succ, mul_comm]
      exact (mul_dvd_mul hpq (padicValInt_dvd _)).trans ha
    exact ((padicValInt_dvd_iff _ _).mp hh).resolve_left (nn j)
  rw [cost_prod _ _ (fun i _ => nn i), cost_prod _ _ (fun i _ => (diag i).1)] at total
  exact (sum_lt_sum ge ⟨j, mem_univ _, gt⟩).not_ge total

theorem long_cycle (n r L D q : ℕ) (hL : (r + 1).factorial ≤ L)
    (hD : 0 < D) (hq : 1 < q) :
    (∃ A : ℕ → Matrix (Fin n) (Fin n) ℤ,
      (∀ t < L, (A t).rank ≤ r) ∧
      ∀ x : ℕ → Fin n, x 0 = x L →
        (q : ℤ) * D ∣ (∏ t ∈ range L, A t (x t) (x (t + 1))) -
          (if ∀ t ∈ range L, x t = x (t + 1) then (D : ℤ) else 0)) ↔ n ≤ r := by
  constructor
  · rintro ⟨A, hr, hv⟩
    by_contra! hn
    let f : Fin (r + 1) ↪ Fin n := Fin.castLEEmb hn
    refine obstruction hL hD hq (fun t => (A t).submatrix f f) ?_ ?_
    · intro t ht
      by_contra hne
      have hc := (rank_submatrix_le (A t) f f).trans (hr t ht)
      rw [rank_of_det_ne_zero hne, Fintype.card_fin] at hc
      omega
    · intro x hx
      simpa using hv (fun t => f (x t)) (congrArg f hx)
  · intro hn
    let A := fun (t : ℕ) =>
      (if t = 0 then (D : ℤ) else 1) • (1 : Matrix (Fin n) (Fin n) ℤ)
    refine ⟨A, fun t _ => (A t).rank_le_width.trans hn, ?_⟩
    intro x _
    have hp := lt_of_lt_of_le (Nat.factorial_pos _) hL
    by_cases he : ∀ t ∈ range L, x t = x (t + 1)
    · rw [if_pos he, prod_eq_single_of_mem 0 (mem_range.mpr hp)]
      · simp only [A, Matrix.smul_apply, smul_eq_mul, one_apply]
        simp [he 0 (mem_range.mpr hp)]
      · intro t ht hne
        simp [A, one_apply, he t ht, hne]
    · rw [if_neg he]
      push Not at he
      obtain ⟨t, ht, hne⟩ := he
      rw [prod_eq_zero ht (by simp only [A, Matrix.smul_apply, smul_eq_mul, one_apply, if_neg hne, mul_zero]), sub_zero]
      exact dvd_zero _

end ArithmeticCycle

