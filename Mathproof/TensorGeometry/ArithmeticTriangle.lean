import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fintype.BigOperators

/-!
# Integral copying on a triangle with one nearly saturated cut

Three sites share independent wires of dimensions a, b, c. The maps at
the three sites have arbitrary integer coefficients. The target copies
one n-valued index to all three sites. As in OpenAI, *Arithmetic tensor
geometry*, §1, arbitrary multiples of q may be discarded at each entry.

If a b ≤ c + 1, the exact minimum squared error is n − min(a b, c)
with subtraction truncated at zero. For a,b ≥ 2 and c = a b − 1, the
three individual flattenings allow a b labels. One label is lost because
saturation of the first flattening forces orthogonality on the opposite
wire. This argument is finite and uses no asymptotic cost estimates.
-/

namespace ArithmeticTriangle

open Matrix Finset

private theorem field_bound {I K : Type} [Fintype I] [DecidableEq I] [Field K] [Fintype K]
    {a b c : ℕ} (hsize : a * b ≤ c + 1)
    (L : I → Fin a × Fin b → K) (B : I → Fin a → Fin c → K)
    (C : I → Fin b → Fin c → K)
    (h : ∀ i j k, (∑ x, L i x * ∑ w, B j x.1 w * C k x.2 w) =
      if i = j ∧ j = k then 1 else 0) :
    Fintype.card I ≤ min (a * b) c := by
  classical
  let U : Matrix I (Fin a × Fin b) K := Matrix.of L
  let v (j k : I) (x : Fin a × Fin b) := ∑ w, B j x.1 w * C k x.2 w
  let V : Matrix (Fin a × Fin b) I K := Matrix.of fun x j => v j j x
  have hUV : U * V = 1 := by
    ext i j
    simpa [U, V, v, Matrix.mul_apply, one_apply] using h i j j
  have hdim : Fintype.card I ≤ a * b := by
    have hz := (rank_mul_le_left U V).trans U.rank_le_card_width
    simpa [hUV] using hz
  refine le_min hdim ?_
  by_cases hsat : Fintype.card I = a * b
  · have hinj : Function.Injective U.mulVec := by
      have hsurj : Function.Surjective U.mulVec := by
        intro y
        exact ⟨V *ᵥ y, by rw [mulVec_mulVec, hUV, one_mulVec]⟩
      exact ((Fintype.bijective_iff_surjective_and_card _).mpr
        ⟨hsurj, by simp [hsat]⟩).1
    have orth (j k : I) (hne : j ≠ k) : v j k = 0 := by
      apply hinj
      rw [mulVec_zero]
      funext i
      simpa [Matrix.mulVec, dotProduct, U, v, hne] using h i j k
    have pick (j : I) : ∃ x, v j j x ≠ 0 := by
      by_contra! hz
      have h1 : (∑ x, L j x * v j j x) = 1 := by simpa [v] using h j j j
      simp [hz] at h1
    choose x hx using pick
    let P : Matrix I (Fin c) K := Matrix.of fun j w => B j (x j).1 w
    let Q : Matrix (Fin c) I K := Matrix.of fun w k => C k (x k).2 w
    have hPQ : P * Q = diagonal (fun j => v j j (x j)) := by
      ext j k
      by_cases heq : j = k
      · subst k
        simp [P, Q, v, Matrix.mul_apply]
      · have h0 := congrFun (orth j k heq) ((x j).1, (x k).2)
        simpa [P, Q, v, Matrix.mul_apply, diagonal_apply, heq] using h0
    have hd : (P * Q).det ≠ 0 := by
      rw [hPQ, det_diagonal]
      exact prod_ne_zero_iff.mpr fun i _ => hx i
    rw [← rank_of_det_ne_zero hd]
    simpa using (rank_mul_le_left P Q).trans P.rank_le_card_width
  · omega

theorem triangle_capacity (a b c n e q : ℕ) (hq : 1 < q) (hsize : a * b ≤ c + 1) :
    (∃ (L : Fin n → Fin a × Fin b → ℤ)
       (B : Fin n → Fin a → Fin c → ℤ) (C : Fin n → Fin b → Fin c → ℤ)
       (G : Fin n → Fin n → Fin n → ℤ),
      (∑ i, ∑ j, ∑ k, ((if i = j ∧ j = k then 1 else 0) -
        (∑ x, L i x * ∑ w, B j x.1 w * C k x.2 w) -
        (q : ℤ) * G i j k).natAbs ^ 2) ≤ e) ↔ n ≤ min (a * b) c + e := by
  constructor
  · rintro ⟨L, B, C, G, he⟩
    let E := fun i j k => (if i = j ∧ j = k then 1 else 0) -
      (∑ x, L i x * ∑ w, B j x.1 w * C k x.2 w) - (q : ℤ) * G i j k
    let cost := fun i => ∑ j, ∑ k, (E i j k).natAbs ^ 2
    let s := univ.filter fun i => cost i = 0
    have hs : (sᶜ).card ≤ e := by
      calc
        _ = ∑ _i ∈ sᶜ, 1 := by simp
        _ ≤ ∑ i ∈ sᶜ, cost i := by
          refine sum_le_sum fun i hi => Nat.one_le_iff_ne_zero.mpr ?_
          simpa [s] using hi
        _ ≤ ∑ i, cost i := sum_le_sum_of_subset (subset_univ _)
        _ ≤ e := he
    let p := q.minFac
    have : Fact p.Prime := ⟨Nat.minFac_prime (by omega)⟩
    have hq0 : (q : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff _ _).mpr (Nat.minFac_dvd _)
    have hcard : s.card ≤ min (a * b) c := by
      rw [← Fintype.card_coe]
      refine field_bound hsize (fun i x => (L i.val x : ZMod p))
        (fun j u w => (B j.val u w : ZMod p)) (fun k u w => (C k.val u w : ZMod p)) ?_
      intro i j k
      have hz : cost i.val = 0 := (mem_filter.mp i.property).2
      have hj : (∑ l, (E i.val j.val l).natAbs ^ 2) ≤ cost i.val :=
        single_le_sum (f := fun a => ∑ l, (E i.val a l).natAbs ^ 2)
          (fun _ _ => Nat.zero_le _) (mem_univ _)
      have hk : (E i.val j.val k.val).natAbs ^ 2 ≤ cost i.val :=
        (single_le_sum (f := fun l => (E i.val j.val l).natAbs ^ 2)
          (fun _ _ => Nat.zero_le _) (mem_univ _)).trans hj
      rw [hz, Nat.le_zero] at hk
      have heq : E i.val j.val k.val = 0 := by simpa using hk
      have hc := congrArg (fun x : ℤ => (x : ZMod p)) heq
      symm
      simpa [E, hq0, sub_eq_zero] using hc
    rw [card_compl, Fintype.card_fin] at hs
    omega
  · intro h
    obtain ⟨s, _, hcard⟩ := exists_subset_card_eq
      (s := (univ : Finset (Fin n))) (n := min n (min (a * b) c)) (by simp)
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card ↥s ≤ Fintype.card (Fin a × Fin b) by simp [hcard])
    obtain ⟨g⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card ↥s ≤ Fintype.card (Fin c) by simp [hcard])
    let L := fun i x => if hi : i ∈ s then (if f ⟨i, hi⟩ = x then (1 : ℤ) else 0) else 0
    let B := fun j u w => if hj : j ∈ s then
      (if g ⟨j, hj⟩ = w then (if (f ⟨j, hj⟩).1 = u then (1 : ℤ) else 0) else 0) else 0
    let C := fun k v w => if hk : k ∈ s then
      (if g ⟨k, hk⟩ = w then (if (f ⟨k, hk⟩).2 = v then (1 : ℤ) else 0) else 0) else 0
    have value (i j k : Fin n) (hi : i ∈ s) :
        (∑ x, L i x * ∑ w, B j x.1 w * C k x.2 w) =
          if i = j ∧ j = k then 1 else 0 := by
      rw [Fintype.sum_eq_single (f ⟨i, hi⟩) (fun x hx => by simp [L, hi, Ne.symm hx])]
      by_cases hj : j ∈ s
      · rw [Fintype.sum_eq_single (g ⟨j, hj⟩) (fun w hw => by simp [B, hj, Ne.symm hw])]
        by_cases hk : k ∈ s
        · by_cases hjk : j = k
          · subst k
            by_cases hij : i = j
            · subst j
              simp [L, B, C, hi]
            · have hn : f ⟨j, hj⟩ ≠ f ⟨i, hi⟩ :=
                fun hh => hij (congrArg Subtype.val (f.injective hh)).symm
              by_cases h1 : (f ⟨j, hj⟩).1 = (f ⟨i, hi⟩).1
              · have h2 : (f ⟨j, hj⟩).2 ≠ (f ⟨i, hi⟩).2 := fun hh => hn (Prod.ext h1 hh)
                simp [C, hj, h2, hij]
              · simp [B, hj, h1, hij]
          · have hn : g ⟨k, hk⟩ ≠ g ⟨j, hj⟩ :=
              fun hh => hjk (congrArg Subtype.val (g.injective hh)).symm
            simp [C, hk, hn, hjk]
        · have hjk : j ≠ k := by rintro rfl; contradiction
          simp [C, hk, hjk]
      · have hij : i ≠ j := by rintro rfl; contradiction
        simp [B, hj, hij]
    refine ⟨L, B, C, fun _ _ _ => 0, ?_⟩
    calc
      _ = ∑ i : Fin n, if i ∈ sᶜ then 1 else 0 := by
        refine sum_congr rfl fun i _ => ?_
        by_cases hi : i ∈ s
        · simp [value i _ _ hi, hi]
        · rw [Fintype.sum_eq_single i (fun j hj => by simp [L, hi, Ne.symm hj])]
          simp [L, hi, apply_ite Int.natAbs]
      _ = (sᶜ).card := by rw [sum_boole]; simp only [Nat.cast_id, filter_mem_eq_inter, univ_inter]
      _ ≤ e := by rw [card_compl, Fintype.card_fin]; omega

end ArithmeticTriangle

