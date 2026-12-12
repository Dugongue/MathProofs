import Mathproof.ManinUniversalLine
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Factorization.Basic

/-!
# Simultaneous control of residue classes in a fixed quadratic image

The tally encoding in the Open Math treatment of Allender, Buhrman and
Koucký separates computations by powers of two. See the target
allender-tr04-044-dtt-rc-decidable in kolinhuang0427/open-math-results,
revision 313fcff443d5470f67193aefae7e4f8baecf1ca0.
The odd part of a modulus supplies independent residue
classes. A complication is that the program index permutes these classes.
Rogers' fixed point theorem lets the program recover its own index and
select its predicate by the actual residue of the target coordinate.

The predicate in each residue class may depend on the odd modulus, the
requested depth, the residue, and the position in its progression.
-/

namespace ManinBilinear.FixedMachine

open Nat.Partrec (Code)
open Encodable (encode)

private def address (z : Code × ℕ) : ℕ × ℕ × ℕ × ℕ :=
  let p := z.2.unpair.1
  let d := p.unpair.1
  let k := p.unpair.2
  let x := z.2.unpair.2
  (d, k, slot (encode (z.1.curry p)) x % d, x / d)

private theorem address_primrec : Primrec address := by
  have hp : Primrec (fun z : Code × ℕ => z.2.unpair.1) :=
    Primrec.fst.comp (Primrec.unpair.comp Primrec.snd)
  have hx : Primrec (fun z : Code × ℕ => z.2.unpair.2) :=
    Primrec.snd.comp (Primrec.unpair.comp Primrec.snd)
  have hd := Primrec.fst.comp (Primrec.unpair.comp hp)
  have hk := Primrec.snd.comp (Primrec.unpair.comp hp)
  exact hd.pair (hk.pair ((Primrec.nat_mod.comp
    (primrec_slot.comp (Primrec.encode.comp (Code.primrec₂_curry.comp Primrec.fst hp)) hx)
    hd).pair (Primrec.nat_div.comp hx hd)))

private theorem index_bound (c : Code) (m : ℕ) : m < encode (c.curry m) := by
  have h (n : ℕ) : n ≤ encode (Code.const n) := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih =>
      exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (Code.encode_lt_comp Code.succ (Code.const n)).2)
  exact lt_of_le_of_lt (h m) (lt_trans (Code.encode_lt_pair (Code.const m) Code.id).1
    (Code.encode_lt_comp c (Code.pair (Code.const m) Code.id)).2)

theorem self_indexed {R : ℕ × ℕ × ℕ × ℕ → Prop} (h : REPred R) :
    ∃ f : ℕ × ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
      (∀ d k, d + k < f (d,k)) ∧
      ∀ d k x, U (slot (f (d,k)) x) ↔ R (d, k, slot (f (d,k)) x % d, x / d) := by
  have he : REPred (fun z => R (address z)) := Partrec.comp h address_primrec.to_comp
  have hf : Partrec fun z : Code × ℕ =>
      (Part.assert (R (address z)) fun _ => Part.some ()).map fun _ => (0 : ℕ) :=
    he.map (Computable.const (0 : ℕ)).to₂
  obtain ⟨c,hc⟩ := Code.fixed_point₂ hf.to₂
  refine ⟨fun t => encode (c.curry (Nat.pair t.1 t.2)), ?_, ?_, ?_, ?_⟩
  · exact Primrec.encode.comp (Code.primrec₂_curry.comp (Primrec.const c)
      (Primrec₂.natPair.comp Primrec.fst Primrec.snd))
  · rintro ⟨i,k⟩ ⟨j,l⟩ hxy
    have hp : Nat.pair i k = Nat.pair j l :=
      (Code.curry_inj (Encodable.encode_injective hxy)).2
    exact Prod.ext (Nat.pair_eq_pair.mp hp).1 (Nat.pair_eq_pair.mp hp).2
  · exact fun d k => lt_of_le_of_lt (Nat.add_le_pair d k) (index_bound c _)
  · intro d k x
    rw [slot_eval, Code.eval_curry, hc]
    simp [address]

/-- A common period for all residues. Every channel is assigned by its
actual residue, with no permutation of the input predicates. -/
theorem residue_program {R : ℕ × ℕ × ℕ × ℕ → Prop} (h : REPred R) :
    ∃ f : ℕ × ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
      (∀ d k, d + k < f (d,k)) ∧
      ∀ d : ℕ, Odd d → ∀ k r : ℕ, r < d →
        let e := f (d,k)
        let A := 2^(e+1) * d
        ∃ b : ℕ, 0 < b ∧ b < A ∧ b % d = r ∧ b % 2^(e+1) = 2^e ∧
          ∀ n : ℕ, U (A*n+b) ↔ R (d,k,r,n) := by
  obtain ⟨f,hf,hi,ht,hs⟩ := self_indexed h
  refine ⟨f,hf,hi,ht,fun d hd k r hr => ?_⟩
  let e := f (d,k)
  let A := 2^(e+1) * d
  have hd' : 0 < d := Nat.zero_lt_of_lt hr
  have hp : 0 < (2 : ℕ) ^ e := pow_pos (by decide) _
  have hp' : 0 < (2 : ℕ) ^ (e+1) := pow_pos (by decide) _
  have hcop : Nat.Coprime (2 ^ (e+1)) d :=
    (Nat.coprime_pow_left_iff (Nat.succ_pos _) 2 d).mpr (Nat.coprime_two_left.mpr hd)
  let b := (Nat.chineseRemainder hcop (2^e) r).val
  have h0 : b ≡ 2^e [MOD 2^(e+1)] := (Nat.chineseRemainder hcop (2^e) r).property.1
  have h1 : b ≡ r [MOD d] := (Nat.chineseRemainder hcop (2^e) r).property.2
  have hb : b < 2^(e+1) * d :=
    Nat.chineseRemainder_lt_mul hcop (2^e) r hp'.ne' hd'.ne'
  have ha : 2^e < 2^(e+1) := by rw [pow_succ]; omega
  have hbin : b % 2^(e+1) = 2^e := Eq.trans h0 (Nat.mod_eq_of_lt ha)
  have hres : b % d = r := Eq.trans h1 (Nat.mod_eq_of_lt hr)
  have hb' : 2^e ≤ b := hbin.symm.le.trans (Nat.mod_le b (2^(e+1)))
  obtain ⟨j,hj⟩ := (Nat.modEq_iff_exists_eq_add hb').mp h0.symm
  have hj' : j < d := by
    apply Nat.lt_of_mul_lt_mul_left (a := 2^(e+1))
    exact lt_of_le_of_lt (by rw [hj]; exact Nat.le_add_left _ _) hb
  refine ⟨b, lt_of_lt_of_le hp hb', hb, hres, hbin, fun n => ?_⟩
  have hslot : A*n+b = slot e (d*n+j) := by
    rw [hj, slot]
    unfold A
    rw [pow_succ]
    ring
  have hdv : (d*n+j)/d = n := by
    rw [Nat.mul_add_div hd', Nat.div_eq_of_lt hj', Nat.add_zero]
  have hr' : (A*n+b) % d = r := by
    rw [show A*n+b = d*(2^(e+1)*n) + b by unfold A; ring]
    exact Eq.trans (Nat.ModEq.modulus_mul_add (m := d) (a := 2^(e+1)*n) (b := b)) hres
  have eq : U (slot e (d*n+j)) ↔ R (d,k,slot e (d*n+j) % d,(d*n+j)/d) :=
    hs d k (d*n+j)
  rw [← hslot,hr',hdv] at eq
  exact eq

/-- For a positive modulus and any residue divisible by its entire
power-of-two part there is a subprogression carrying the given predicate.
One step size works for every such residue. -/
theorem compatible_classes {R : ℕ → Prop} (h : REPred R) (m : ℕ) (hm : m ≠ 0) :
    ∃ A : ℕ, m ∣ A ∧ ∀ r : ℕ, (∀ j : ℕ, 2^j ∣ m → 2^j ∣ r) →
      ∃ b : ℕ, 0 < b ∧ b < A ∧ b ≡ r [MOD m] ∧ ∀ n, U (A*n+b) ↔ R n := by
  obtain ⟨k,d,hd,hmd⟩ := Nat.exists_eq_two_pow_mul_odd hm
  have hd' : 0 < d := by obtain ⟨w,hw⟩ := hd; omega
  have hh : REPred (fun t : ℕ × ℕ × ℕ × ℕ => R t.2.2.2) :=
    Partrec.comp h (Computable.snd.comp (Computable.snd.comp Computable.snd))
  obtain ⟨f,_,_,hf,hprog⟩ := residue_program hh
  have he : k < f (d,k) := lt_of_le_of_lt (Nat.le_add_left _ _) (hf d k)
  refine ⟨2^(f (d,k)+1) * d, ?_, fun r hr => ?_⟩
  · rw [hmd]
    exact mul_dvd_mul (Nat.pow_dvd_pow 2 (by omega)) dvd_rfl
  obtain ⟨b,hb,hb',hres,hbin,hR⟩ := hprog d hd k (r%d) (Nat.mod_lt _ hd')
  refine ⟨b,hb,hb',?_,hR⟩
  have hdv : 2^k ∣ r := hr k (by rw [hmd]; exact dvd_mul_right _ _)
  have h0 : b ≡ 2 ^ f (d,k) [MOD 2 ^ (f (d,k)+1)] := by
    change b % 2 ^ (f (d,k)+1) = 2 ^ f (d,k) % 2 ^ (f (d,k)+1)
    have hp : 0 < 2^f (d,k) := pow_pos (by decide : 0 < (2 : ℕ)) _
    rw [hbin, Nat.mod_eq_of_lt (show 2 ^ f (d,k) < 2 ^ (f (d,k)+1) by
      rw [pow_succ]; omega)]
  have hc : Nat.Coprime (2^k) d := by
    cases k with
    | zero => simp
    | succ j =>
      exact (Nat.coprime_pow_left_iff (Nat.succ_pos j) 2 d).mpr (Nat.coprime_two_left.mpr hd)
  rw [hmd]
  apply (Nat.modEq_and_modEq_iff_modEq_mul hc).mp
  refine ⟨?_,hres⟩
  exact (h0.of_dvd (Nat.pow_dvd_pow 2 (by omega : k ≤ f (d,k)+1))).trans
    ((Nat.modEq_zero_iff_dvd.mpr (Nat.pow_dvd_pow 2 he.le)).trans
      (Nat.modEq_zero_iff_dvd.mpr hdv).symm)

end ManinBilinear.FixedMachine

namespace ManinBilinear.FixedImage

open FixedMachine

/-- One integral quadratic map encodes all the residue programs.
The choice of map precedes both the program and every modulus. -/
theorem simultaneous_line :
    ∃ G : Program, ∀ R : ℕ × ℕ × ℕ × ℕ → Prop, REPred R →
      ∃ f : ℕ × ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
        (∀ d k, d + k < f (d,k)) ∧
        ∀ d : ℕ, Odd d → ∀ k r : ℕ, r < d →
          let e := f (d,k)
          let A := 2^(e+1) * d
          ∃ b : ℕ, 0 < b ∧ b < A ∧ b % d = r ∧ b % 2^(e+1) = 2^e ∧
            ∀ (n : ℕ) (t : ℤ), (∃ x, form G x x = t • v G (A*n+b)) ↔
              0 ≤ t ∧ (t = 1 → R (d,k,r,n)) := by
  obtain ⟨G,_,_,hG⟩ := universal_line U_re
  refine ⟨G,fun R hR => ?_⟩
  obtain ⟨f,hf,hi,ht,hf'⟩ := residue_program hR
  refine ⟨f,hf,hi,ht,fun d hd k r hr => ?_⟩
  obtain ⟨b,hb,hb',hres,hbin,h⟩ := hf' d hd k r hr
  refine ⟨b,hb,hb',hres,hbin,fun n t => ?_⟩
  rw [hG, h n]

end ManinBilinear.FixedImage
