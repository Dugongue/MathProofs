import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# A precision threshold for monomial copying on three binary wires

Each output row at each site reads one ordered pair of wire bits, with
an arbitrary integral weight. Divide the resulting tensor by D. As in
OpenAI, *Arithmetic tensor geometry*, §1, an arbitrary multiple of q
may be discarded at each entry. We measure squared error in units of
1 / D², so it is an integer.

For three shared labels the optimum is zero precisely when q divides
D². Otherwise it is one. In particular, at D = 2^b and q = 2^s, the
transition occurs at s = 2b. The monomial restriction applies to the
local maps. There is no bound on their integral weights.
-/

namespace ArithmeticMonomial

open Finset

private theorem repeated (f : Fin 3 → Bool) : f 0 = f 1 ∨ f 1 = f 2 ∨ f 2 = f 0 := by
  cases h0 : f 0 <;> cases h1 : f 1 <;> cases h2 : f 2 <;> simp

private theorem corner (x y z : Fin 3 → Bool) :
    ∃ i j k, ¬ (i = j ∧ j = k) ∧ x i = x k ∧ y i = y j ∧ z j = z k := by
  by_contra! h
  have h01 := h 0 0 1 (by decide)
  have h12 := h 1 1 2 (by decide)
  have h20 := h 2 2 0 (by decide)
  have h02 := h 0 1 0 (by decide)
  have h10 := h 1 2 1 (by decide)
  have h21 := h 2 0 2 (by decide)
  have ha := h 0 1 1 (by decide)
  have hb := h 1 2 2 (by decide)
  have hc := h 2 0 0 (by decide)
  have hd := h 0 1 2 (by decide)
  have he := h 0 2 1 (by decide)
  have hf := h 1 0 2 (by decide)
  have hg := h 1 2 0 (by decide)
  have hh := h 2 0 1 (by decide)
  have hi := h 2 1 0 (by decide)
  have hx := repeated x
  have hy := repeated y
  have hz := repeated z
  clear h
  grind

private theorem factor (a : Fin 3 → ℤ) (i : Fin 3) : a i ∣ a 0 * a 1 * a 2 := by
  have cases3 : ∀ n : Fin 3, n = 0 ∨ n = 1 ∨ n = 2 := by decide
  rcases cases3 i with rfl | rfl | rfl
  · exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _
  · exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _
  · exact dvd_mul_left _ _

theorem precision_threshold (D q e : ℕ) (hD : 0 < D) (hq : 1 < q) :
    (∃ (x y y' z z' x' : Fin 3 → Bool) (a b c : Fin 3 → ℤ)
       (G : Fin 3 → Fin 3 → Fin 3 → ℤ),
     (∑ i, ∑ j, ∑ k, ((if i = j ∧ j = k then (D : ℤ) else 0) -
       (if x i = x' k ∧ y i = y' j ∧ z j = z' k then a i * b j * c k else 0) -
       (q : ℤ) * D * G i j k).natAbs ^ 2) ≤ e) ↔
      q ∣ D ^ 2 ∨ 1 ≤ e := by
  constructor
  · rintro ⟨x, y, y', z, z', x', a, b, c, G, he⟩
    by_cases he1 : 1 ≤ e
    · exact Or.inr he1
    left
    let E := fun i j k => (if i = j ∧ j = k then (D : ℤ) else 0) -
      (if x i = x' k ∧ y i = y' j ∧ z j = z' k then a i * b j * c k else 0) -
      (q : ℤ) * D * G i j k
    have hz (i j k) : E i j k = 0 := by
      have he0 : (∑ u, ∑ v, ∑ w, (E u v w).natAbs ^ 2) = 0 :=
        Nat.eq_zero_of_le_zero (he.trans (by omega))
      simp only [sum_eq_zero_iff, mem_univ, forall_const] at he0
      simpa using he0 i j k
    let t := fun i => 1 - (q : ℤ) * G i i i
    have ht (i) : (t i : ZMod q) = 1 := by simp [t]
    have diag (i) :
        (if x i = x' i ∧ y i = y' i ∧ z i = z' i then a i * b i * c i else 0) =
        (D : ℤ) * t i := by
      have h := hz i i i
      simp only [E, and_self, if_true, sub_eq_zero] at h
      unfold t
      rw [mul_sub, mul_one, ← mul_assoc, mul_comm (D : ℤ) (q : ℤ)]
      omega
    have agree (i) : x i = x' i ∧ y i = y' i ∧ z i = z' i := by
      by_contra hn
      have h := diag i
      rw [if_neg hn] at h
      have ht0 := (mul_eq_zero.mp h.symm).resolve_left (by omega)
      have : Fact (1 < q) := ⟨hq⟩
      have h1 := ht i
      simp [ht0] at h1
    have val (i) : a i * b i * c i = (D : ℤ) * t i := by
      simpa [agree i] using diag i
    obtain ⟨i, j, k, hne, hx, hy, hz'⟩ := corner x y z
    have hd : (q : ℤ) * D ∣ a i * b j * c k := by
      have h := hz i j k
      unfold E at h
      rw [if_neg hne, if_pos ⟨hx.trans (agree k).1, hy.trans (agree j).2.1,
        hz'.trans (agree k).2.2⟩] at h
      refine ⟨-G i j k, ?_⟩
      rw [mul_neg]
      omega
    have hprod : (q : ℤ) * D ∣ (D : ℤ) * ((D : ℤ) ^ 2 * t 0 * t 1 * t 2) := by
      have hm := hd.trans (mul_dvd_mul (mul_dvd_mul (factor a i) (factor b j)) (factor c k))
      have hx : (D : ℤ) * ((D : ℤ) ^ 2 * t 0 * t 1 * t 2) =
          a 0 * a 1 * a 2 * (b 0 * b 1 * b 2) * (c 0 * c 1 * c 2) := by
        calc
          _ = ((D : ℤ) * t 0) * (D * t 1) * (D * t 2) := by ring
          _ = _ := by rw [← val, ← val, ← val]; ring
      rw [hx]
      exact hm
    rw [mul_comm (q : ℤ), mul_dvd_mul_iff_left (by omega : (D : ℤ) ≠ 0)] at hprod
    have hm := (ZMod.intCast_zmod_eq_zero_iff_dvd _ q).mpr hprod
    rw [← ZMod.natCast_eq_zero_iff]
    simpa [ht] using hm
  · intro h
    obtain ⟨u, v, l, huv, hl⟩ :
        ∃ u v l : ℤ, u * v = D ∧ (u ^ 3 - (q : ℤ) * D * l).natAbs ^ 2 ≤ e := by
      rcases h with hd | he
      · obtain ⟨l, hl⟩ := hd
        have ht : (q : ℤ) * D * l = (D : ℤ) ^ 3 := by
          have hx : (D : ℤ) ^ 2 = (q : ℤ) * l := by exact_mod_cast hl
          rw [mul_right_comm, ← hx]
          ring
        exact ⟨D, 1, l, by simp, by simp [ht]⟩
      · exact ⟨1, D, 0, by simp, by simpa using he⟩
    let x := fun i : Fin 3 => decide (i ≠ 0)
    let y := fun i : Fin 3 => decide (i ≠ 1)
    let z := fun i : Fin 3 => decide (i ≠ 2)
    let a := fun i : Fin 3 => if i = 2 then u else if i = 0 then v else 1
    let b := fun i : Fin 3 => if i = 0 then u else if i = 1 then v else 1
    let c := fun i : Fin 3 => if i = 1 then u else if i = 2 then v else 1
    let G := fun i j k : Fin 3 => if i = 2 ∧ j = 0 ∧ k = 1 then -l else 0
    refine ⟨x, y, y, z, z, x, a, b, c, G, ?_⟩
    have value (i j k : Fin 3) :
        (if i = j ∧ j = k then (D : ℤ) else 0) -
          (if x i = x k ∧ y i = y j ∧ z j = z k then a i * b j * c k else 0) -
          (q : ℤ) * D * G i j k =
        if i = 2 ∧ j = 0 ∧ k = 1 then -(u ^ 3 - (q : ℤ) * D * l) else 0 := by
      fin_cases i <;> fin_cases j <;> fin_cases k <;>
        simp +decide [a, b, c, x, y, z, G, ← huv] <;> ring
    simp_rw [value]
    rw [Fintype.sum_eq_single 2 (fun i hi => by simp [hi]),
      Fintype.sum_eq_single 0 (fun j hj => by simp [hj]),
      Fintype.sum_eq_single 1 (fun k hk => by simp [hk])]
    simpa only [if_pos, and_self, Int.natAbs_neg] using hl

end ArithmeticMonomial

