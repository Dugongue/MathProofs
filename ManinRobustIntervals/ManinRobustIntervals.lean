import Mathproof.ManinUniversalLine
import Mathlib.Data.Nat.Find
import Mathlib.Tactic.Linarith
import Mathlib.Order.WellFounded

/-!
# Linear and polynomial agreement intervals for a fixed quadratic image

Fortnow and Santhanam's robust simulations motivate comparing agreement
on linear stretches with agreement on polynomial stretches. See target
fortnow-1012.2034-linear-robust-simulations in
kolinhuang0427/open-math-results, revision
313fcff443d5470f67193aefae7e4f8baecf1ca0.

Here the index is the natural coordinate on the target line. There is
no time bound on the predictor. Every computable predictor is entirely
right and entirely wrong on arbitrarily long multiplicative intervals
inside every sufficiently late power interval of exponent 1 + 1/p.
-/

namespace ManinBilinear.RobustIntervals

open FixedMachine FixedImage
open Nat.Partrec (Code)
open Encodable (encode)

def cut (k : ℕ) := 2^(k^2)

theorem cut_mono : StrictMono cut := fun _ _ h =>
  Nat.pow_lt_pow_right (by decide : 1 < 2) (Nat.pow_lt_pow_left h (by decide : 2 ≠ 0))

theorem cut_primrec : Primrec cut :=
  Primrec.nat_pow.comp (Primrec.const 2) (Primrec.nat_pow.comp Primrec.id (Primrec.const 2))

def B (k a : ℕ) : Prop := cut k ≤ a ∧ a < cut (k+1)

theorem unique {j k a : ℕ} (hj : B j a) (hk : B k a) : j = k := by
  rcases lt_trichotomy j k with h|h|h
  · exact False.elim (not_lt_of_ge ((cut_mono.monotone h).trans hk.1) hj.2)
  · exact h
  · exact False.elim (not_lt_of_ge ((cut_mono.monotone h).trans hj.1) hk.2)

def T (a : ℕ) : Prop :=
  ∃ t : (ℕ × Code) × ℕ, B (slot (encode t.1.2) t.2) a ∧
    Code.evaln t.1.1 t.1.2 a = some 0

theorem T_re : REPred T := by
  have hs : Primrec (fun z : ℕ × (ℕ × Code) × ℕ => slot (encode z.2.1.2) z.2.2) :=
    primrec_slot.comp (Primrec.encode.comp (Primrec.snd.comp (Primrec.fst.comp Primrec.snd)))
      (Primrec.snd.comp Primrec.snd)
  have hp : PrimrecPred (fun z : ℕ × (ℕ × Code) × ℕ =>
      B (slot (encode z.2.1.2) z.2.2) z.1 ∧ Code.evaln z.2.1.1 z.2.1.2 z.1 = some 0) :=
    ((Primrec.nat_le.comp (cut_primrec.comp hs) Primrec.fst).and
      (Primrec.nat_lt.comp Primrec.fst (cut_primrec.comp (Primrec.succ.comp hs)))).and
    (Primrec.eq.comp (Code.primrec_evaln.comp
       ((Primrec.fst.comp Primrec.snd).pair Primrec.fst)) (Primrec.const (some 0)))
  exact Hilbert10.ComputablePred.rePred_exists hp.computablePred

theorem track {R : ℕ → Prop} (h : REPred R) :
    ∃ e, ∀ x a, B (slot e x) a → (T a ↔ R a) := by
  have hf : Partrec fun a : ℕ =>
      (Part.assert (R a) fun _ => Part.some ()).map fun _ => (0 : ℕ) :=
    h.map (Computable.const (0 : ℕ)).to₂
  obtain ⟨c,hc⟩ := Code.exists_code.mp (Partrec.nat_iff.mp hf)
  refine ⟨encode c,fun x a hB => ?_⟩
  have he : 0 ∈ c.eval a ↔ R a := by rw [hc]; simp
  rw [← he]
  constructor
  · rintro ⟨⟨⟨k,d⟩,y⟩,h',he'⟩
    have hcd : c = d := Encodable.encode_injective (slot_eq (unique hB h')).1
    subst d
    exact Code.evaln_sound (k := k) he'
  · intro h'
    obtain ⟨k,hk⟩ := Code.evaln_complete.mp h'
    exact ⟨((k,c),x),hB,hk⟩

private theorem growth {j w p : ℕ} (hw : w ≤ j) (hp : 3*p*w ≤ j) :
    cut (j+w)^p ≤ (cut j)^(p+1) := by
  unfold cut
  rw [← pow_mul,← pow_mul]
  apply Nat.pow_le_pow_right (by decide)
  have h1 := Nat.mul_le_mul_left (w*p) hw
  have h2 := Nat.mul_le_mul_left j hp
  nlinarith only [h1,h2]

private theorem span {c k : ℕ} (hc : c ≤ k) : cut k * (c+1) < cut (k+1) := by
  have ht : c+1 < 2^(2*k+1) := lt_of_le_of_lt (by omega : c+1 ≤ 2*k+1)
    (Nat.lt_pow_self (by decide : 1 < 2))
  unfold cut
  rw [show (k+1)^2 = k^2 + (2*k+1) by ring, pow_add]
  exact Nat.mul_lt_mul_of_pos_left ht (pow_pos (by decide) _)

/-- The exponential square cuts grow fast enough to contain arbitrarily
large linear stretches, but slowly enough that each fixed progression of
cuts recurs inside all sufficiently late power stretches. -/
theorem recurrence (e c p : ℕ) :
    ∃ N, ∀ n ≥ N, ∃ x b, n ≤ b ∧ (b*(c+1))^p ≤ n^(p+1) ∧
      ∀ a : ℕ, b ≤ a → a ≤ b*(c+1) → B (slot e x) a := by
  let d := 2^e * 2
  let L := c + (d+1) + 3*p*(d+1)
  refine ⟨cut (L+d),fun n hn => ?_⟩
  have ex : ∃ x, n ≤ cut (slot e x) := by
    refine ⟨n,?_⟩
    have hs : n ≤ slot e n :=
      le_trans (by omega : n ≤ 2*n+1) (Nat.le_mul_of_pos_left _ (pow_pos (by decide) _))
    exact le_trans hs (cut_mono.id_le _)
  have hx := Nat.find_spec ex
  have hk := cut_mono.le_iff_le.mp (le_trans hn hx)
  cases he : Nat.find ex with
  | zero =>
    rw [he] at hk
    simp only [slot,d,L,Nat.mul_zero,Nat.zero_add,Nat.mul_one] at hk
    omega
  | succ x =>
    rw [he] at hx hk
    have hj : cut (slot e x) < n := lt_of_not_ge (Nat.find_min ex (by omega : x < Nat.find ex))
    have heq : slot e (x+1) = slot e x + d := by unfold slot d; ring
    rw [heq] at hk
    have hL : L ≤ slot e x := by omega
    have hg : cut (slot e (x+1)+1)^p ≤ n^(p+1) := by
      rw [heq, Nat.add_assoc]
      apply le_trans _ (Nat.pow_le_pow_left hj.le _)
      unfold L at hL
      exact growth (by omega) (by omega)
    have hspan := span (show c ≤ slot e (x+1) by rw [heq]; unfold L at hL; omega)
    exact ⟨x+1,cut (slot e (x+1)),hx,(Nat.pow_le_pow_left hspan.le p).trans hg,
      fun a ha ha' => ⟨ha,lt_of_le_of_lt ha' hspan⟩⟩

def stretch (H R : ℕ → Prop) (n c p : ℕ) :=
  ∃ b : ℕ, n ≤ b ∧ (b*(c+1))^p ≤ n^(p+1) ∧
    ∀ a : ℕ, b ≤ a → a ≤ b*(c+1) → (H a ↔ R a)

theorem copy {R : ℕ → Prop} (h : REPred R) (c p : ℕ) :
    ∃ N, ∀ n ≥ N, stretch T R n c p := by
  obtain ⟨e,he⟩ := track h
  obtain ⟨N,hN⟩ := recurrence e c p
  refine ⟨N,fun n hn => ?_⟩
  obtain ⟨x,b,hb,hb',ha⟩ := hN n hn
  exact ⟨b,hb,hb',fun a h₁ h₂ => he x a (ha a h₁ h₂)⟩

theorem fixed_intervals :
    ∃ G : Program,
      (∀ k : ℤ, 2 ≤ k → ∀ y : Rows G, ∃ x, form G x x = (k,y)) ∧
      REPred (Hit G) ∧ ¬ ComputablePred (Hit G) ∧
      (∀ R : ℕ → Prop, REPred R → ∀ c p : ℕ, ∃ N, ∀ n ≥ N, stretch (Hit G) R n c p) ∧
      ∀ D : ℕ → Prop, ComputablePred D → ∀ c p : ℕ, ∃ N, ∀ n ≥ N,
        stretch (Hit G) D n c p ∧ stretch (Hit G) (fun a => ¬D a) n c p := by
  obtain ⟨G,hf,hg,_⟩ := universal_line T_re
  have he : Hit G = T := funext fun a => propext (hg a)
  refine ⟨G,hf,?_⟩
  rw [he]
  refine ⟨T_re,?_,fun _ h => copy h,?_⟩
  · intro h
    obtain ⟨N,hN⟩ := copy h.not.to_re 0 1
    obtain ⟨b,_,_,hb⟩ := hN N le_rfl
    exact iff_not_self (hb b le_rfl (by simp))
  · intro D h c p
    obtain ⟨N,hN⟩ := copy h.to_re c p
    obtain ⟨M,hM⟩ := copy h.not.to_re c p
    exact ⟨max N M,fun n hn => ⟨hN n (le_trans (le_max_left _ _) hn),
      hM n (le_trans (le_max_right _ _) hn)⟩⟩

end ManinBilinear.RobustIntervals
