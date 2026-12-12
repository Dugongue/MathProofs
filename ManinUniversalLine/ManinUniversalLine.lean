import Mathproof.ManinKPFreerGateAdapter
import Mathproof.ManinFixedImage

/-!
# Disjoint arithmetic progressions for one universal predicate

The clocked tally construction of the Allender, Buhrman and Koucký
target in Open Math motivates the indexing by exact powers of two.
See kolinhuang0427/open-math-results at revision
313fcff443d5470f67193aefae7e4f8baecf1ca0,
targets/allender-tr04-044-dtt-rc-decidable.
We use Mathlib's universal machine and Freer's closure of recursively
enumerable predicates under existential quantification.
-/

namespace ManinBilinear.FixedMachine

open Nat.Partrec (Code)
open Encodable (encode)

def slot (e n : ℕ) := 2 ^ e * (2 * n + 1)

theorem slot_eq {e f n m : ℕ} (h : slot e n = slot f m) : e = f ∧ n = m := by
  unfold slot at h
  induction e generalizing f with
  | zero =>
    cases f with
    | zero => simp only [pow_zero, one_mul] at h; omega
    | succ f => rw [pow_zero, one_mul, pow_succ', mul_assoc] at h; omega
  | succ e ih =>
    cases f with
    | zero => rw [pow_zero, one_mul, pow_succ', mul_assoc] at h; omega
    | succ f =>
      rw [pow_succ', pow_succ' 2 f, mul_assoc, mul_assoc (2 : ℕ) (2 ^ f)] at h
      obtain ⟨rfl, hm⟩ := ih (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) h)
      exact ⟨rfl, hm⟩

theorem primrec_slot : Primrec₂ slot :=
  Primrec.nat_mul.comp (Primrec.nat_pow.comp (Primrec.const 2) Primrec.fst)
    (Primrec.nat_add.comp (Primrec.nat_mul.comp (Primrec.const 2) Primrec.snd)
      (Primrec.const 1))

def U (a : ℕ) : Prop :=
  ∃ t : (ℕ × Code) × ℕ,
    a = slot (encode t.1.2) t.2 ∧ Code.evaln t.1.1 t.1.2 t.2 = some 0

theorem U_re : REPred U := by
  have p : PrimrecPred (fun z : ℕ × (ℕ × Code) × ℕ =>
      z.1 = slot (encode z.2.1.2) z.2.2 ∧ Code.evaln z.2.1.1 z.2.1.2 z.2.2 = some 0) :=
    (Primrec.eq.comp Primrec.fst (primrec_slot.comp
      (Primrec.encode.comp (Primrec.snd.comp (Primrec.fst.comp Primrec.snd)))
      (Primrec.snd.comp Primrec.snd))).and
    (Primrec.eq.comp (Code.primrec_evaln.comp Primrec.snd) (Primrec.const (some 0)))
  exact Hilbert10.ComputablePred.rePred_exists p.computablePred

theorem slot_eval (c : Code) (n : ℕ) :
    U (slot (encode c) n) ↔ 0 ∈ c.eval n := by
  constructor
  · rintro ⟨⟨⟨k,d⟩,m⟩, h, he⟩
    obtain ⟨hc,hn⟩ := slot_eq h
    have hcd : c = d := Encodable.encode_injective hc
    subst d
    change n = m at hn
    subst m
    exact Code.evaln_sound (k := k) he
  · intro h
    obtain ⟨k,hk⟩ := Code.evaln_complete.mp h
    exact ⟨((k,c),n), rfl, hk⟩

/-- Every unary recursively enumerable predicate appears on an entire
arithmetic progression, with its original input as the progression index. -/
theorem universal {R : ℕ → Prop} (h : REPred R) :
    ∃ e : ℕ, ∀ n, R n ↔ U (slot e n) := by
  have hf : Partrec fun a : ℕ =>
      (Part.assert (R a) fun _ => Part.some ()).map fun _ => (0 : ℕ) :=
    h.map (Computable.const (0 : ℕ)).to₂
  obtain ⟨c, hc⟩ := Code.exists_code.mp (Partrec.nat_iff.mp hf)
  refine ⟨encode c, fun n => ?_⟩
  rw [slot_eval, hc]
  simp

/-- The index transformation is injective even on an arbitrary coded domain. -/
theorem U_complete {A : Type*} [Primcodable A] {R : A → Prop} (h : REPred R) : R ≤₁ U := by
  by_cases ha : Nonempty A
  · obtain ⟨a⟩ := ha
    have h' : REPred (fun n : ℕ => R ((Encodable.decode (α := A) n).getD a)) :=
      Partrec.comp h (Computable.option_getD Computable.decode (Computable.const a))
    obtain ⟨e, he⟩ := universal h'
    refine ⟨fun x => slot e (encode x),
      (primrec_slot.comp (Primrec.const e) Primrec.encode).to_comp,
      fun _ _ eq => Encodable.encode_injective (slot_eq eq).2, fun x => ?_⟩
    simpa using he (encode x)
  · exact ⟨encode, Computable.encode, Encodable.encode_injective,
      fun x => (ha ⟨x⟩).elim⟩

theorem U_undecidable : ¬ ComputablePred U := by
  intro h
  exact Hilbert10.not_computablePred_intSolvable
    (ComputablePred.computable_of_manyOneReducible
      (U_complete Hilbert10.rePred_intSolvable).to_many_one h)

end ManinBilinear.FixedMachine

namespace ManinBilinear.FixedMachine

open Nat.Partrec (Code)
open Encodable (encode)

private theorem code_size (c : Code) (m : ℕ) : m < encode (c.curry m) := by
  have h (n : ℕ) : n ≤ encode (Code.const n) := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih =>
      exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (Code.encode_lt_comp Code.succ (Code.const n)).2)
  exact lt_of_le_of_lt (h m) (lt_trans (Code.encode_lt_pair (Code.const m) Code.id).1
    (Code.encode_lt_comp c (Code.pair (Code.const m) Code.id)).2)

/-- Every uniformly enumerable sequence of predicates occurs simultaneously
on disjoint arithmetic progressions. The second argument chooses a fresh
copy of a given row at an arbitrarily high power of two. -/
theorem parallel {R : ℕ × ℕ → Prop} (h : REPred R) :
    ∃ f : ℕ × ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
      (∀ i k, i + k < f (i,k)) ∧
      (∀ i k n, R (i,n) ↔ U (slot (f (i,k)) n)) := by
  let g : ℕ → ℕ × ℕ := fun a => (a.unpair.1.unpair.1, a.unpair.2)
  have hg : Primrec g :=
    (Primrec.fst.comp (Primrec.unpair.comp (Primrec.fst.comp Primrec.unpair))).pair
      (Primrec.snd.comp Primrec.unpair)
  have hR : REPred (fun a => R (g a)) := Partrec.comp h hg.to_comp
  have hf : Partrec fun a : ℕ =>
      (Part.assert (R (g a)) fun _ => Part.some ()).map fun _ => (0 : ℕ) :=
    hR.map (Computable.const (0 : ℕ)).to₂
  obtain ⟨c, hc⟩ := Code.exists_code.mp (Partrec.nat_iff.mp hf)
  refine ⟨fun t => encode (c.curry (Nat.pair t.1 t.2)), ?_, ?_, ?_, ?_⟩
  · exact Primrec.encode.comp (Code.primrec₂_curry.comp (Primrec.const c)
      (Primrec₂.natPair.comp Primrec.fst Primrec.snd))
  · rintro ⟨i,k⟩ ⟨j,l⟩ he
    have hp : Nat.pair i k = Nat.pair j l :=
      (Code.curry_inj (Encodable.encode_injective he)).2
    exact Prod.ext (Nat.pair_eq_pair.mp hp).1 (Nat.pair_eq_pair.mp hp).2
  · exact fun i k => lt_of_le_of_lt (Nat.add_le_pair i k) (code_size c _)
  · intro i k n
    rw [slot_eval, Code.eval_curry, hc]
    simp [g]

theorem nested_copies {R : ℕ → Prop} (h : REPred R) :
    ∃ f : ℕ × ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
      (∀ k n, 2 ^ k ∣ f (k,n)) ∧
      (∀ k n, R n ↔ U (f (k,n))) := by
  have hr : REPred (fun p : ℕ × ℕ => R p.2) := Partrec.comp h Computable.snd
  obtain ⟨f,hf,hinj,hgt,he⟩ := parallel hr
  refine ⟨fun t => slot (f (0,t.1)) t.2,
    primrec_slot.comp (hf.comp ((Primrec.const 0).pair Primrec.fst)) Primrec.snd,
    ?_, ?_, fun k n => he 0 k n⟩
  · rintro ⟨k,n⟩ ⟨l,m⟩ hnm
    have hp : f (0,k) = f (0,l) ∧ n = m := slot_eq hnm
    exact Prod.ext (congrArg Prod.snd (hinj hp.1)) hp.2
  · intro k n
    apply dvd_mul_of_dvd_left
    apply pow_dvd_pow
    change k ≤ f (0,k)
    have := hgt 0 k
    omega

end ManinBilinear.FixedMachine

namespace ManinBilinear.FixedImage

open FixedMachine

def Hit (G : Program) (n : ℕ) := ∃ x, form G x x = v G n

/-- The lattices, the coefficients, and the target line are chosen before
the predicate. The progression index alone selects a computation. -/
theorem single_map :
    ∃ G : Program,
      (∀ k : ℤ, 2 ≤ k → ∀ y : Rows G, ∃ x, form G x x = (k,y)) ∧
      REPred (Hit G) ∧ ¬ ComputablePred (Hit G) ∧
      (∀ {A : Type} [Primcodable A] {P : A → Prop}, REPred P → P ≤₁ Hit G) ∧
      (∀ R : ℕ → Prop, REPred R → ∃ e : ℕ, ∀ n : ℕ, ∀ k : ℤ,
        (∃ x, form G x x = k • v G (2^e * (2*n+1))) ↔
          0 ≤ k ∧ (k = 1 → R n)) := by
  obtain ⟨G, hf, hm, hk⟩ := universal_line U_re
  have he : Hit G = U := funext fun n => propext (hm n)
  refine ⟨G,hf,he.symm ▸ U_re,he.symm ▸ U_undecidable,?_,?_⟩
  · intro A inst P hP
    rw [he]
    exact U_complete hP
  · intro R hR
    obtain ⟨e, h⟩ := universal hR
    refine ⟨e,fun n k => ?_⟩
    rw [hk, h n]
    rfl

end ManinBilinear.FixedImage
