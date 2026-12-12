import Mathproof.ManinUniversalLine
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Sqrt
import Mathlib.Computability.Primrec.List

/-!
# Universal blocks in every congruence class of one quadratic image

We combine square intervals with
the tally encoding from the Allender, Buhrman and Koucký target.
See kolinhuang0427/open-math-results at revision
313fcff443d5470f67193aefae7e4f8baecf1ca0, targets/allender-tr04-044-dtt-rc-decidable.

A single map realizes an arbitrary uniformly enumerable array of width m
in consecutive blocks starting at squares of multiples of m. In particular
the same map is universal in every residue class of every positive modulus,
including even moduli.
-/

namespace ManinBilinear.SquareBlocks

open FixedMachine FixedImage
open Nat.Partrec (Code)
open Encodable (encode)

def blockOffset (a : ℕ) : ℕ := a - a.sqrt ^ 2

def V (a : ℕ) : Prop :=
  ∃ t : (ℕ × Code) × ℕ,
    a.sqrt = slot (encode t.1.2) t.2 ∧
      Code.evaln t.1.1 t.1.2 (Nat.pair t.2 (blockOffset a)) = some 0

theorem V_re : REPred V := by
  have hoff : Primrec blockOffset := Primrec.nat_sub.comp Primrec.id
    (Primrec.nat_pow.comp Primrec.nat_sqrt (Primrec.const 2))
  have p : PrimrecPred (fun z : ℕ × (ℕ × Code) × ℕ =>
      z.1.sqrt = slot (encode z.2.1.2) z.2.2 ∧
        Code.evaln z.2.1.1 z.2.1.2 (Nat.pair z.2.2 (blockOffset z.1)) = some 0) :=
    (Primrec.eq.comp (Primrec.nat_sqrt.comp Primrec.fst) (primrec_slot.comp
      (Primrec.encode.comp (Primrec.snd.comp (Primrec.fst.comp Primrec.snd)))
      (Primrec.snd.comp Primrec.snd))).and
    (Primrec.eq.comp (Code.primrec_evaln.comp ((Primrec.fst.comp Primrec.snd).pair
      (Primrec₂.natPair.comp (Primrec.snd.comp Primrec.snd) (hoff.comp Primrec.fst))))
      (Primrec.const (some 0)))
  exact Hilbert10.ComputablePred.rePred_exists p.computablePred

theorem square_eval (c : Code) (x r : ℕ) (hr : r ≤ slot (encode c) x) :
    V (slot (encode c) x ^ 2 + r) ↔ 0 ∈ c.eval (Nat.pair x r) := by
  have hs := Nat.sqrt_add_eq' (slot (encode c) x) (show r ≤ slot (encode c) x +
    slot (encode c) x from le_trans hr (Nat.le_add_right _ _))
  have ho : blockOffset (slot (encode c) x ^ 2 + r) = r := by
    unfold blockOffset
    rw [hs]
    omega
  constructor
  · rintro ⟨⟨⟨k,d⟩,y⟩,h,he⟩
    rw [hs] at h
    obtain ⟨hc,hx⟩ := slot_eq h
    have hcd : c = d := Encodable.encode_injective hc
    subst d
    change x = y at hx
    subst y
    rw [ho] at he
    exact Code.evaln_sound (k := k) he
  · intro h
    obtain ⟨k,hk⟩ := Code.evaln_complete.mp h
    exact ⟨((k,c),x),hs,by simpa only [ho, Option.mem_def] using hk⟩

private theorem pad {P : ℕ → Prop} (h : REPred P) (k : ℕ) :
    ∃ c : Code, k ≤ encode c ∧ ∀ n, 0 ∈ c.eval n ↔ P n := by
  have h' : REPred (fun a : ℕ => P a.unpair.2) :=
    Partrec.comp h (Computable.snd.comp Computable.unpair)
  have hf : Partrec fun a : ℕ =>
      (Part.assert (P a.unpair.2) fun _ => Part.some ()).map fun _ => (0 : ℕ) :=
    h'.map (Computable.const (0 : ℕ)).to₂
  obtain ⟨c,hc⟩ := Code.exists_code.mp (Partrec.nat_iff.mp hf)
  have sz (n : ℕ) : n ≤ encode (Code.const n) := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih =>
      exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (Code.encode_lt_comp Code.succ (Code.const n)).2)
  refine ⟨c.curry k, le_trans (sz k) ?_, fun n => ?_⟩
  · exact (lt_trans (Code.encode_lt_pair (Code.const k) Code.id).1
      (Code.encode_lt_comp c (Code.pair (Code.const k) Code.id)).2).le
  · rw [Code.eval_curry, hc]
    simp

theorem blocks (m : ℕ) (hm : 0 < m) {R : ℕ × ℕ → Prop} (h : REPred R) :
    ∃ b : ℕ, 0 < b ∧ m ∣ b ∧
      ∀ n r : ℕ, r < m → (V ((b * (2*n+1))^2 + r) ↔ R (r,n)) := by
  obtain ⟨k,d,⟨j,hj⟩,hm'⟩ := Nat.exists_eq_two_pow_mul_odd hm.ne'
  have hd : 0 < d := by omega
  have hp : REPred (fun x : ℕ => R (x.unpair.2, x.unpair.1 / d)) :=
    Partrec.comp h ((Primrec.snd.comp Primrec.unpair).pair
      (Primrec.nat_div.comp (Primrec.fst.comp Primrec.unpair) (Primrec.const d))).to_comp
  obtain ⟨c,hc,he⟩ := pad hp k
  let b := 2 ^ encode c * d
  have hb : 0 < b := Nat.mul_pos (pow_pos (by decide) _) hd
  have hmb : m ∣ b := by
    rw [hm']
    exact mul_dvd_mul (Nat.pow_dvd_pow 2 hc) dvd_rfl
  refine ⟨b,hb,hmb,fun n r hr => ?_⟩
  have hs : b * (2*n+1) = slot (encode c) (d*n+j) := by
    unfold b slot
    rw [hj]
    ring
  have hle : r ≤ slot (encode c) (d*n+j) := by
    rw [← hs]
    exact le_trans hr.le (le_trans (Nat.le_of_dvd hb hmb)
      (Nat.le_mul_of_pos_right b (by omega)))
  have hdiv : (d*n+j)/d = n := by
    rw [Nat.mul_add_div hd, Nat.div_eq_of_lt (show j < d by omega), Nat.add_zero]
  rw [hs, square_eval c _ _ hle, he, Nat.unpair_pair]
  simp only [hdiv]

theorem fixed_blocks :
    ∃ G : Program,
      (∀ k : ℤ, 2 ≤ k → ∀ y : Rows G, ∃ x, form G x x = (k,y)) ∧
      ∀ m : ℕ, 0 < m → ∀ R : ℕ × ℕ → Prop, REPred R →
        ∃ b : ℕ, 0 < b ∧ m ∣ b ∧
          ∀ n r : ℕ, r < m → ∀ t : ℤ,
            (∃ x, form G x x = t • v G ((b * (2*n+1))^2 + r)) ↔
              0 ≤ t ∧ (t = 1 → R (r,n)) := by
  obtain ⟨G,hf,_,hG⟩ := universal_line V_re
  refine ⟨G,hf,fun m hm R hR => ?_⟩
  obtain ⟨b,hb,hmb,h⟩ := blocks m hm hR
  refine ⟨b,hb,hmb,fun n r hr t => ?_⟩
  rw [hG, h n r hr]

end ManinBilinear.SquareBlocks
