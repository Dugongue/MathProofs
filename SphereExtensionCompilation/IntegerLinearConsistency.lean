import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.Algebra.EuclideanDomain.Int
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Computability.RE
import Mathlib.Data.List.GetD
import Mathlib.Tactic.Ring

/-!
# Finite integer linear consistency

A positive certificate supplies an integral preimage. A negative certificate
supplies a linear functional and an integer divisor that divides its value
on every column and fails to divide its value on the target.
-/


namespace IntegerLinearConsistency.IntegerEncoding

/- The signed-natural encoding lemmas are adapted from
Ripple.BoundedUniversality.BGP.IntComputable, revision
e9ce148d3975f9e75bb9724e01ec763ad9b368a9, by the Ripple contributors.
The original Apache-2.0 license applies to the adapted lemmas.
https://github.com/zinan-huang/Ripple/blob/e9ce148d3975f9e75bb9724e01ec763ad9b368a9/LICENSE
-/

@[simp] private theorem ofNat_even (n : ℕ) : Denumerable.ofNat ℤ (2 * n) = (n : ℤ) := by
  rw [show Denumerable.ofNat ℤ (2 * n) = Equiv.intEquivNat.symm (2 * n) from rfl]
  simp [Equiv.intEquivNat, Equiv.intEquivNatSumNat,
    Equiv.natSumNatEquivNat_symm_apply, Nat.div2_bit0]

@[simp] private theorem ofNat_odd (n : ℕ) : Denumerable.ofNat ℤ (2 * n + 1) = Int.negSucc n := by
  rw [show Denumerable.ofNat ℤ (2 * n + 1) = Equiv.intEquivNat.symm (2 * n + 1) from rfl]
  simp [Equiv.intEquivNat, Equiv.intEquivNatSumNat, Equiv.natSumNatEquivNat_symm_apply]

@[simp] private theorem decode_nat_even (n : ℕ) :
    Equiv.intEquivNat.symm (2 * n) = (n : ℤ) :=
  ofNat_even n

@[simp] private theorem decode_nat_odd (n : ℕ) :
    Equiv.intEquivNat.symm (2 * n + 1) = Int.negSucc n :=
  ofNat_odd n

private def pos (n : ℕ) : ℕ := bif n.bodd then 0 else n.div2
private def neg (n : ℕ) : ℕ := bif n.bodd then n.div2 + 1 else 0

private theorem primrec_pos : Primrec pos :=
  Primrec.cond Primrec.nat_bodd (Primrec.const 0) Primrec.nat_div2

private theorem primrec_neg : Primrec neg :=
  Primrec.cond Primrec.nat_bodd (Primrec.succ.comp Primrec.nat_div2) (Primrec.const 0)

private theorem decode_parts (n : ℕ) : Denumerable.ofNat ℤ n = (pos n : ℤ) - (neg n : ℤ) := by
  have hn := (Nat.bit_bodd_div2 n).symm
  cases hb : n.bodd
  · rw [hn, hb]
    simp [pos, neg, Nat.bit, Nat.div2_bit0]
  · rw [hn, hb]
    simp [pos, neg, Nat.bit]
    omega

private def encodeDifference (p n : ℕ) : ℕ :=
  if n ≤ p then 2 * (p - n) else 2 * (n - p - 1) + 1

private theorem decode_difference (p n : ℕ) :
    Denumerable.ofNat ℤ (encodeDifference p n) = (p : ℤ) - (n : ℤ) := by
  unfold encodeDifference
  split
  · rw [ofNat_even]
    omega
  · rw [ofNat_odd]
    omega

private theorem primrec_encodeDifference : Primrec₂ encodeDifference := by
  have hle : PrimrecPred (fun p : ℕ × ℕ => p.2 ≤ p.1) :=
    Primrec.nat_le.comp Primrec.snd Primrec.fst
  exact Primrec.ite hle (Primrec.nat_double.comp (Primrec.nat_sub.comp Primrec.fst Primrec.snd))
    (Primrec.nat_double_succ.comp
      (Primrec.nat_sub.comp (Primrec.nat_sub.comp Primrec.snd Primrec.fst) (Primrec.const 1)))

private def addCode (m n : ℕ) : ℕ :=
  encodeDifference (pos m + pos n) (neg m + neg n)

private def mulCode (m n : ℕ) : ℕ :=
  encodeDifference (pos m * pos n + neg m * neg n) (pos m * neg n + neg m * pos n)

private theorem primrec_addCode : Primrec₂ addCode :=
  primrec_encodeDifference.comp₂
    (Primrec.nat_add.comp₂ (primrec_pos.comp₂ Primrec₂.left) (primrec_pos.comp₂ Primrec₂.right))
    (Primrec.nat_add.comp₂ (primrec_neg.comp₂ Primrec₂.left) (primrec_neg.comp₂ Primrec₂.right))

private theorem primrec_mulCode : Primrec₂ mulCode := by
  have hm := primrec_pos.comp₂ (Primrec₂.left : Primrec₂ (fun (a b : ℕ) => a))
  have hn := primrec_neg.comp₂ (Primrec₂.left : Primrec₂ (fun (a b : ℕ) => a))
  have hp := primrec_pos.comp₂ (Primrec₂.right : Primrec₂ (fun (a b : ℕ) => b))
  have hq := primrec_neg.comp₂ (Primrec₂.right : Primrec₂ (fun (a b : ℕ) => b))
  exact primrec_encodeDifference.comp₂
    (Primrec.nat_add.comp₂ (Primrec.nat_mul.comp₂ hm hp) (Primrec.nat_mul.comp₂ hn hq))
    (Primrec.nat_add.comp₂ (Primrec.nat_mul.comp₂ hm hq) (Primrec.nat_mul.comp₂ hn hp))

private theorem decode_add (m n : ℕ) :
    Denumerable.ofNat ℤ (addCode m n) = Denumerable.ofNat ℤ m + Denumerable.ofNat ℤ n := by
  rw [addCode, decode_difference, decode_parts m, decode_parts n]
  simp only [Nat.cast_add]
  ring

private theorem decode_mul (m n : ℕ) :
    Denumerable.ofNat ℤ (mulCode m n) = Denumerable.ofNat ℤ m * Denumerable.ofNat ℤ n := by
  rw [mulCode, decode_difference, decode_parts m, decode_parts n]
  simp only [Nat.cast_add, Nat.cast_mul]
  ring

theorem primrec2_int_add : Primrec₂ ((· + ·) : ℤ → ℤ → ℤ) := by
  rw [Primrec₂.ofNat_iff, ← Primrec₂.encode_iff]
  refine primrec_addCode.of_eq fun m n => ?_
  rw [← Denumerable.encode_ofNat (α := ℤ) (addCode m n), decode_add]

theorem primrec2_int_mul : Primrec₂ ((· * ·) : ℤ → ℤ → ℤ) := by
  rw [Primrec₂.ofNat_iff, ← Primrec₂.encode_iff]
  refine primrec_mulCode.of_eq fun m n => ?_
  rw [← Denumerable.encode_ofNat (α := ℤ) (mulCode m n), decode_mul]

theorem primrec_int_natAbs : Primrec (fun z : ℤ => z.natAbs) := by
  rw [Primrec.ofNat_iff]
  refine (Primrec.cond Primrec.nat_bodd
    (Primrec.succ.comp Primrec.nat_div2) Primrec.nat_div2).of_eq ?_
  intro n
  rw [decode_parts]
  cases hb : n.bodd
  · simp [pos, neg, hb]
  · simp only [pos, neg, hb, Bool.cond_true, Int.natCast_zero, zero_sub,
      Int.natAbs_neg, Int.natAbs_natCast]

end IntegerLinearConsistency.IntegerEncoding

namespace IntegerLinearConsistency

open scoped BigOperators
open IntegerLinearConsistency.IntegerEncoding

/-- A list of columns and a target vector. The target fixes the row count.
Missing column entries are zero and entries beyond that row count are discarded. -/
abbrev Input := List (List ℤ) × List ℤ

def vector (m : ℕ) (l : List ℤ) (i : Fin m) : ℤ := l.getD i.val 0

def column (P : Input) (j : Fin P.1.length) : Fin P.2.length → ℤ :=
  vector _ (P.1.getD j.val [])

def Solvable (P : Input) : Prop :=
  ∃ x : Fin P.1.length → ℤ, ∑ j, x j • column P j = vector _ P.2

def dot (m : ℕ) (a b : List ℤ) : ℤ :=
  ((List.range m).map (fun i => a.getD i 0 * b.getD i 0)).sum

def applyAt (P : Input) (x : List ℤ) (i : ℕ) : ℤ :=
  dot P.1.length x (P.1.map (fun c => c.getD i 0))

def positiveCheck (P : Input) (x : List ℤ) : Bool :=
  (List.range P.2.length).all (fun i => applyAt P x i == P.2.getD i 0)

def divides (d z : ℤ) : Bool :=
  z.natAbs % d.natAbs == 0

def negativeCheck (P : Input) (w : List ℤ) (d : ℤ) : Bool :=
  (P.1.all (fun c => divides d (dot P.2.length w c))) &&
    !(divides d (dot P.2.length w P.2))

theorem divides_spec (d z : ℤ) : divides d z = true ↔ d ∣ z := by
  rw [divides, beq_iff_eq, ← Nat.dvd_iff_mod_eq_zero, Int.natAbs_dvd_natAbs]

theorem dot_eq (m : ℕ) (a b : List ℤ) :
    dot m a b = ∑ i : Fin m, vector m a i * vector m b i := by
  unfold dot vector
  rw [Fin.sum_univ_eq_sum_range (fun i : ℕ => a.getD i 0 * b.getD i 0)]
  rw [← List.sum_toFinset _ List.nodup_range, List.toFinset_range]

theorem applyAt_eq (P : Input) (x : List ℤ) (i : Fin P.2.length) :
    applyAt P x i.val = (∑ j, vector _ x j • column P j) i := by
  rw [applyAt, dot_eq, Finset.sum_apply]
  simp [vector, column]

theorem positiveCheck_spec (P : Input) (x : List ℤ) :
    positiveCheck P x = true ↔ ∑ j, vector _ x j • column P j = vector _ P.2 := by
  simp only [positiveCheck, List.all_eq_true, List.mem_range, beq_iff_eq]
  constructor
  · intro h
    funext i
    rw [← applyAt_eq]
    exact h i.val i.isLt
  · intro h i hi
    rw [applyAt_eq P x ⟨i,hi⟩]
    exact congrFun h (⟨i,hi⟩ : Fin P.2.length)

theorem list_representation {m : ℕ} (v : Fin m → ℤ) : vector m (List.ofFn v) = v := by
  funext i
  simp [vector, List.getD_eq_getElem?_getD, i.isLt]

theorem exists_positiveCheck (P : Input) :
    (∃ x, positiveCheck P x = true) ↔ Solvable P := by
  constructor
  · rintro ⟨x,h⟩
    exact ⟨vector _ x, (positiveCheck_spec P x).1 h⟩
  · rintro ⟨x,h⟩
    exact ⟨List.ofFn x, (positiveCheck_spec P _).2 (by simpa [list_representation] using h)⟩

def pairing {m : ℕ} (w : Fin m → ℤ) : (Fin m → ℤ) →ₗ[ℤ] ℤ where
  toFun x := ∑ i, w i * x i
  map_add' x y := by simp [mul_add, Finset.sum_add_distrib]
  map_smul' a x := by
    simp [Pi.smul_apply, Finset.mul_sum, mul_left_comm]

theorem pairing_of_basis {m : ℕ} (f : (Fin m → ℤ) →ₗ[ℤ] ℤ) (v : Fin m → ℤ) :
    pairing (fun i => f ((Pi.basisFun ℤ (Fin m)) i)) v = f v := by
  let b := Pi.basisFun ℤ (Fin m)
  calc
    _ = ∑ i, v i • f (b i) := by simp [pairing, b, mul_comm]
    _ = f (∑ i, b.repr v i • b i) := by
      rw [map_sum]
      simp only [map_smul, b, Pi.basisFun_repr]
    _ = f v := by rw [b.sum_repr]

theorem dot_pairing (m : ℕ) (w v : List ℤ) :
    dot m w v = pairing (vector m w) (vector m v) := by
  rw [dot_eq]
  rfl

theorem negativeCheck_spec (P : Input) (w : List ℤ) (d : ℤ) :
    negativeCheck P w d = true ↔
      (∀ j, d ∣ pairing (vector _ w) (column P j)) ∧
        ¬d ∣ pairing (vector P.2.length w) (vector P.2.length P.2) := by
  simp only [negativeCheck, Bool.and_eq_true, Bool.not_eq_true', Bool.eq_false_iff, List.all_eq_true]
  constructor
  · rintro ⟨h1,h2⟩
    constructor
    · intro j
      have hc : P.1.getD j.val [] ∈ P.1 := by
        rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem j.isLt]
        exact List.getElem_mem _
      have h := (divides_spec _ _).1 (h1 _ hc)
      rw [dot_pairing] at h
      exact h
    · intro hd
      apply h2
      apply (divides_spec _ _).2
      rw [dot_pairing]
      exact hd
  · rintro ⟨h1,h2⟩
    constructor
    · intro c hc
      apply (divides_spec _ _).2
      obtain ⟨i, hi, hci⟩ := List.mem_iff_getElem.mp hc
      have h := h1 ⟨i,hi⟩
      rw [dot_eq]
      simpa [pairing, column, List.getD_eq_getElem?_getD, hi, hci] using h
    · intro hd
      have hh := (divides_spec _ _).1 hd
      rw [dot_pairing] at hh
      exact h2 hh

/-- A submodule of an integer lattice separates every outside point by one
coordinate divisibility test in a Smith basis. The divisor may be zero. -/
theorem separation {m : ℕ} (N : Submodule ℤ (Fin m → ℤ)) (v : Fin m → ℤ)
    (hv : v ∉ N) :
    ∃ (f : (Fin m → ℤ) →ₗ[ℤ] ℤ) (d : ℤ), (∀ x ∈ N, d ∣ f x) ∧ ¬d ∣ f v := by
  classical
  obtain ⟨n, s⟩ := N.smithNormalForm (Pi.basisFun ℤ (Fin m))
  by_contra hn
  have h1 (j : Fin n) : s.a j ∣ s.bM.repr v (s.f j) := by
    by_contra hj
    refine hn ⟨s.bM.coord (s.f j), s.a j, ?_, hj⟩
    intro x hx
    change s.a j ∣ s.bM.repr (⟨x,hx⟩ : N) (s.f j)
    rw [s.repr_apply_embedding_eq_repr_smul]
    refine ⟨s.bN.repr ⟨x,hx⟩ j, ?_⟩
    change s.bN.repr (s.a j • (⟨x,hx⟩ : N)) j = s.a j * s.bN.repr ⟨x,hx⟩ j
    rw [map_smul]
    rfl
  have h2 (i : Fin m) (hi : i ∉ Set.range s.f) : s.bM.repr v i = 0 := by
    by_contra hj
    refine hn ⟨s.bM.coord i, 0, ?_, by simpa using hj⟩
    intro x hx
    change (0 : ℤ) ∣ s.bM.repr (⟨x,hx⟩ : N) i
    simp [s.repr_eq_zero_of_notMem_range ⟨x,hx⟩ hi]
  choose q hq using h1
  let z : N := s.bN.repr.symm (Finsupp.equivFunOnFinite.symm q)
  have hz : (z : Fin m → ℤ) = v := by
    apply s.bM.repr.injective
    ext i
    by_cases hi : i ∈ Set.range s.f
    · obtain ⟨j,rfl⟩ := hi
      rw [s.repr_apply_embedding_eq_repr_smul]
      simpa [z, map_smul, Finsupp.smul_apply, smul_eq_mul] using (hq j).symm
    · rw [s.repr_eq_zero_of_notMem_range z hi, h2 i hi]
  exact hv (hz ▸ z.property)

theorem exists_negativeCheck (P : Input) :
    (∃ w d, negativeCheck P w d = true) ↔ ¬ Solvable P := by
  constructor
  · rintro ⟨w,d,h⟩ ⟨x,hx⟩
    obtain ⟨hc,ht⟩ := (negativeCheck_spec P w d).1 h
    apply ht
    rw [← hx, map_sum]
    apply Finset.dvd_sum
    intro j _
    rw [map_smul, smul_eq_mul]
    exact dvd_mul_of_dvd_right (hc j) _
  · intro h
    let N := Submodule.span ℤ (Set.range (column P))
    have hv : vector _ P.2 ∉ N := fun hx =>
      h ((Submodule.mem_span_range_iff_exists_fun ℤ).1 hx)
    obtain ⟨f,d,hc,ht⟩ := separation N (vector _ P.2) hv
    let w : Fin P.2.length → ℤ := fun i => f ((Pi.basisFun ℤ _) i)
    refine ⟨List.ofFn w,d,(negativeCheck_spec P _ d).2 ?_⟩
    simp only [list_representation, show pairing w = f from
      LinearMap.ext fun v => pairing_of_basis f v]
    exact ⟨fun j => hc _ (Submodule.subset_span (Set.mem_range_self j)), ht⟩

private theorem primrec_all {A B : Type*} [Primcodable A] [Primcodable B]
    {l : A → List B} {g : A → B → Bool} (hl : Primrec l) (hg : Primrec₂ g) :
    Primrec (fun p => (l p).all (g p)) := by
  have h₁ : Primrec₂ (fun (p : A) (q : B × Bool) => g p q.1) :=
    hg.comp₂ Primrec₂.left (Primrec.fst.comp₂ Primrec₂.right)
  apply (Primrec.list_foldr hl (Primrec.const true)
    (Primrec.and.comp₂ h₁ (Primrec.snd.comp₂ Primrec₂.right))).of_eq
  intro p
  induction l p with
  | nil => rfl
  | cons b bs ih => simp [ih]

private theorem primrec_dot : Primrec (fun p : ℕ × List ℤ × List ℤ => dot p.1 p.2.1 p.2.2) := by
  let T := ℕ × List ℤ × List ℤ
  have hx : Primrec₂ (fun (p : T) i => p.2.1.getD i 0) :=
    (Primrec.list_getD (0 : ℤ)).comp₂ ((Primrec.fst.comp Primrec.snd).comp₂ Primrec₂.left)
      Primrec₂.right
  have hy : Primrec₂ (fun (p : T) i => p.2.2.getD i 0) :=
    (Primrec.list_getD (0 : ℤ)).comp₂ ((Primrec.snd.comp Primrec.snd).comp₂ Primrec₂.left)
      Primrec₂.right
  have hl : Primrec (fun p : T =>
      (List.range p.1).map (fun i => p.2.1.getD i 0 * p.2.2.getD i 0)) :=
    Primrec.list_map (Primrec.list_range.comp Primrec.fst) (primrec2_int_mul.comp₂ hx hy)
  exact Primrec.list_foldr hl (Primrec.const 0) (primrec2_int_add.comp₂
    (Primrec.fst.comp₂ Primrec₂.right) (Primrec.snd.comp₂ Primrec₂.right))

private theorem primrec_applyAt : Primrec (fun p : (Input × List ℤ) × ℕ => applyAt p.1.1 p.1.2 p.2) := by
  let T := (Input × List ℤ) × ℕ
  have hc : Primrec (fun p : T => p.1.1.1.map (fun c => c.getD p.2 0)) :=
    Primrec.list_map (Primrec.fst.comp (Primrec.fst.comp Primrec.fst))
      ((Primrec.list_getD (0 : ℤ)).comp₂ Primrec₂.right (Primrec.snd.comp₂ Primrec₂.left))
  exact primrec_dot.comp ((Primrec.list_length.comp
    (Primrec.fst.comp (Primrec.fst.comp Primrec.fst))).pair ((Primrec.snd.comp Primrec.fst).pair hc))

theorem primrec_positiveCheck : Primrec₂ positiveCheck := by
  apply primrec_all (Primrec.list_range.comp (Primrec.list_length.comp (Primrec.snd.comp Primrec.fst)))
  exact Primrec.beq.comp₂ (primrec_applyAt.comp₂ Primrec₂.pair)
    ((Primrec.list_getD (0 : ℤ)).comp₂ ((Primrec.snd.comp Primrec.fst).comp₂ Primrec₂.left)
      Primrec₂.right)

private theorem primrec_divides : Primrec₂ divides := by
  exact Primrec.beq.comp₂ (Primrec.nat_mod.comp₂ (primrec_int_natAbs.comp₂ Primrec₂.right)
    (primrec_int_natAbs.comp₂ Primrec₂.left)) (Primrec.const 0).to₂

private theorem primrec_negativeCheck : Primrec (fun p : Input × List ℤ × ℤ => negativeCheck p.1 p.2.1 p.2.2) := by
  let T := Input × List ℤ × ℤ
  have hdim : Primrec (fun p : T => p.1.2.length) :=
    Primrec.list_length.comp (Primrec.snd.comp Primrec.fst)
  have hw : Primrec (fun p : T => p.2.1) := Primrec.fst.comp Primrec.snd
  have hd : Primrec (fun p : T => p.2.2) := Primrec.snd.comp Primrec.snd
  have hp : Primrec₂ (fun (p : T) c => divides p.2.2 (dot p.1.2.length p.2.1 c)) :=
    primrec_divides.comp₂ (hd.comp₂ Primrec₂.left)
      (primrec_dot.comp₂ (Primrec₂.pair.comp₂ (hdim.comp₂ Primrec₂.left)
        (Primrec₂.pair.comp₂ (hw.comp₂ Primrec₂.left) Primrec₂.right)))
  exact Primrec.and.comp (primrec_all (Primrec.fst.comp Primrec.fst) hp)
    (Primrec.not.comp (hp.comp Primrec.id (Primrec.snd.comp Primrec.fst)))

abbrev Certificate := List ℤ ⊕ (List ℤ × ℤ)

def accepts (P : Input) : Certificate → Bool
  | .inl x => positiveCheck P x
  | .inr (w,d) => negativeCheck P w d

def isPositive : Certificate → Bool
  | .inl _ => true
  | .inr _ => false

def checkCode (P : Input) (n : ℕ) : Bool :=
  accepts P (Denumerable.ofNat Certificate n)

def positiveCode (n : ℕ) : Bool :=
  isPositive (Denumerable.ofNat Certificate n)

private theorem primrec_accepts : Primrec₂ accepts := by
  refine (Primrec.sumCasesOn Primrec.snd
    (primrec_positiveCheck.comp₂ (Primrec.fst.comp₂ Primrec₂.left) Primrec₂.right)
    (primrec_negativeCheck.comp₂ (Primrec₂.pair.comp₂ (Primrec.fst.comp₂ Primrec₂.left) Primrec₂.right))).of_eq ?_
  rintro ⟨P,x | ⟨w,d⟩⟩ <;> rfl

private theorem primrec_checkCode : Primrec₂ checkCode :=
  primrec_accepts.comp Primrec.fst ((Primrec.ofNat Certificate).comp Primrec.snd)

private theorem primrec_positiveCode : Primrec positiveCode := by
  have h : Primrec isPositive := (Primrec.sumCasesOn Primrec.id
    (Primrec.const true).to₂ (Primrec.const false).to₂).of_eq (fun x => by cases x <;> rfl)
  exact h.comp (Primrec.ofNat Certificate)

theorem exists_accepted_code (P : Input) : ∃ n, checkCode P n = true := by
  classical
  by_cases h : Solvable P
  · obtain ⟨x,hx⟩ := (exists_positiveCheck P).2 h
    exact ⟨Encodable.encode (.inl x : Certificate), by rw [checkCode, Denumerable.ofNat_encode]; exact hx⟩
  · obtain ⟨w,d,hw⟩ := (exists_negativeCheck P).2 h
    exact ⟨Encodable.encode (.inr (w,d) : Certificate), by rw [checkCode, Denumerable.ofNat_encode]; exact hw⟩

theorem checked_result (P : Input) (n : ℕ) (hn : checkCode P n = true) :
    positiveCode n = true ↔ Solvable P := by
  unfold checkCode at hn
  unfold positiveCode
  cases h : Denumerable.ofNat Certificate n with
  | inl x =>
    have hp : positiveCheck P x = true := by simpa [h, accepts] using hn
    simpa [isPositive] using (exists_positiveCheck P).1 ⟨x,hp⟩
  | inr wd =>
    obtain ⟨w,d⟩ := wd
    have hm : negativeCheck P w d = true := by simpa [h, accepts] using hn
    simpa [isPositive] using (exists_negativeCheck P).1 ⟨w,d,hm⟩

/-- Enumerate certificate codes until one of the two exact checks succeeds. -/
def certificateCode (P : Input) : ℕ := Nat.find (exists_accepted_code P)

def decideSolvable (P : Input) : Bool := positiveCode (certificateCode P)

theorem decideSolvable_spec (P : Input) : decideSolvable P = true ↔ Solvable P :=
  checked_result P _ (Nat.find_spec (exists_accepted_code P))

theorem computable_decideSolvable : Computable decideSolvable := by
  have hf : Computable certificateCode :=
    Computable.find (ComputablePred.computable_iff.mpr ⟨_, primrec_checkCode.to_comp, rfl⟩)
      exists_accepted_code
  exact primrec_positiveCode.to_comp.comp hf

/-- Integral consistency is decidable uniformly in both dimensions and all entries. -/
theorem computablePred_solvable : ComputablePred Solvable :=
  ComputablePred.computable_iff.mpr
    ⟨decideSolvable, computable_decideSolvable, funext fun P => propext (decideSolvable_spec P).symm⟩

end IntegerLinearConsistency


/-
Upstream Ripple license (the following text is reproduced verbatim).

                                 Apache License
                           Version 2.0, January 2004
                        http://www.apache.org/licenses/

   TERMS AND CONDITIONS FOR USE, REPRODUCTION, AND DISTRIBUTION

   1. Definitions.

      "License" shall mean the terms and conditions for use, reproduction,
      and distribution as defined by Sections 1 through 9 of this document.

      "Licensor" shall mean the copyright owner or entity authorized by
      the copyright owner that is granting the License.

      "Legal Entity" shall mean the union of the acting entity and all
      other entities that control, are controlled by, or are under common
      control with that entity. For the purposes of this definition,
      "control" means (i) the power, direct or indirect, to cause the
      direction or management of such entity, whether by contract or
      otherwise, or (ii) ownership of fifty percent (50%) or more of the
      outstanding shares, or (iii) beneficial ownership of such entity.

      "You" (or "Your") shall mean an individual or Legal Entity
      exercising permissions granted by this License.

      "Source" form shall mean the preferred form for making modifications,
      including but not limited to software source code, documentation
      source, and configuration files.

      "Object" form shall mean any form resulting from mechanical
      transformation or translation of a Source form, including but
      not limited to compiled object code, generated documentation,
      and conversions to other media types.

      "Work" shall mean the work of authorship, whether in Source or
      Object form, made available under the License, as indicated by a
      copyright notice that is included in or attached to the work
      (an example is provided in the Appendix below).

      "Derivative Works" shall mean any work, whether in Source or Object
      form, that is based on (or derived from) the Work and for which the
      editorial revisions, annotations, elaborations, or other modifications
      represent, as a whole, an original work of authorship. For the purposes
      of this License, Derivative Works shall not include works that remain
      separable from, or merely link (or bind by name) to the interfaces of,
      the Work and Derivative Works thereof.

      "Contribution" shall mean any work of authorship, including
      the original version of the Work and any modifications or additions
      to that Work or Derivative Works thereof, that is intentionally
      submitted to Licensor for inclusion in the Work by the copyright owner
      or by an individual or Legal Entity authorized to submit on behalf of
      the copyright owner. For the purposes of this definition, "submitted"
      means any form of electronic, verbal, or written communication sent
      to the Licensor or its representatives, including but not limited to
      communication on electronic mailing lists, source code control systems,
      and issue tracking systems that are managed by, or on behalf of, the
      Licensor for the purpose of discussing and improving the Work, but
      excluding communication that is conspicuously marked or otherwise
      designated in writing by the copyright owner as "Not a Contribution."

      "Contributor" shall mean Licensor and any individual or Legal Entity
      on behalf of whom a Contribution has been received by Licensor and
      subsequently incorporated within the Work.

   2. Grant of Copyright License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      copyright license to reproduce, prepare Derivative Works of,
      publicly display, publicly perform, sublicense, and distribute the
      Work and such Derivative Works in Source or Object form.

   3. Grant of Patent License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      (except as stated in this section) patent license to make, have made,
      use, offer to sell, sell, import, and otherwise transfer the Work,
      where such license applies only to those patent claims licensable
      by such Contributor that are necessarily infringed by their
      Contribution(s) alone or by combination of their Contribution(s)
      with the Work to which such Contribution(s) was submitted. If You
      institute patent litigation against any entity (including a
      cross-claim or counterclaim in a lawsuit) alleging that the Work
      or a Contribution incorporated within the Work constitutes direct
      or contributory patent infringement, then any patent licenses
      granted to You under this License for that Work shall terminate
      as of the date such litigation is filed.

   4. Redistribution. You may reproduce and distribute copies of the
      Work or Derivative Works thereof in any medium, with or without
      modifications, and in Source or Object form, provided that You
      meet the following conditions:

      (a) You must give any other recipients of the Work or
          Derivative Works a copy of this License; and

      (b) You must cause any modified files to carry prominent notices
          stating that You changed the files; and

      (c) You must retain, in the Source form of any Derivative Works
          that You distribute, all copyright, patent, trademark, and
          attribution notices from the Source form of the Work,
          excluding those notices that do not pertain to any part of
          the Derivative Works; and

      (d) If the Work includes a "NOTICE" text file as part of its
          distribution, then any Derivative Works that You distribute must
          include a readable copy of the attribution notices contained
          within such NOTICE file, excluding those notices that do not
          pertain to any part of the Derivative Works, in at least one
          of the following places: within a NOTICE text file distributed
          as part of the Derivative Works; within the Source form or
          documentation, if provided along with the Derivative Works; or,
          within a display generated by the Derivative Works, if and
          wherever such third-party notices normally appear. The contents
          of the NOTICE file are for informational purposes only and
          do not modify the License. You may add Your own attribution
          notices within Derivative Works that You distribute, alongside
          or as an addendum to the NOTICE text from the Work, provided
          that such additional attribution notices cannot be construed
          as modifying the License.

      You may add Your own copyright statement to Your modifications and
      may provide additional or different license terms and conditions
      for use, reproduction, or distribution of Your modifications, or
      for any such Derivative Works as a whole, provided Your use,
      reproduction, and distribution of the Work otherwise complies with
      the conditions stated in this License.

   5. Submission of Contributions. Unless You explicitly state otherwise,
      any Contribution intentionally submitted for inclusion in the Work
      by You to the Licensor shall be under the terms and conditions of
      this License, without any additional terms or conditions.
      Notwithstanding the above, nothing herein shall supersede or modify
      the terms of any separate license agreement you may have executed
      with Licensor regarding such Contributions.

   6. Trademarks. This License does not grant permission to use the trade
      names, trademarks, service marks, or product names of the Licensor,
      except as required for reasonable and customary use in describing the
      origin of the Work and reproducing the content of the NOTICE file.

   7. Disclaimer of Warranty. Unless required by applicable law or
      agreed to in writing, Licensor provides the Work (and each
      Contributor provides its Contributions) on an "AS IS" BASIS,
      WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
      implied, including, without limitation, any warranties or conditions
      of TITLE, NON-INFRINGEMENT, MERCHANTABILITY, or FITNESS FOR A
      PARTICULAR PURPOSE. You are solely responsible for determining the
      appropriateness of using or redistributing the Work and assume any
      risks associated with Your exercise of permissions under this License.

   8. Limitation of Liability. In no event and under no legal theory,
      whether in tort (including negligence), contract, or otherwise,
      unless required by applicable law (such as deliberate and grossly
      negligent acts) or agreed to in writing, shall any Contributor be
      liable to You for damages, including any direct, indirect, special,
      incidental, or consequential damages of any character arising as a
      result of this License or out of the use or inability to use the
      Work (including but not limited to damages for loss of goodwill,
      work stoppage, computer failure or malfunction, or any and all
      other commercial damages or losses), even if such Contributor
      has been advised of the possibility of such damages.

   9. Accepting Warranty or Additional Liability. While redistributing
      the Work or Derivative Works thereof, You may choose to offer,
      and charge a fee for, acceptance of support, warranty, indemnity,
      or other liability obligations and/or rights consistent with this
      License. However, in accepting such obligations, You may act only
      on Your own behalf and on Your sole responsibility, not on behalf
      of any other Contributor, and only if You agree to indemnify,
      defend, and hold each Contributor harmless for any liability
      incurred by, or claims asserted against, such Contributor by reason
      of your accepting any such warranty or additional liability.

   END OF TERMS AND CONDITIONS

   APPENDIX: How to apply the Apache License to your work.

      To apply the Apache License to your work, attach the following
      boilerplate notice, with the fields enclosed by brackets "[]"
      replaced with your own identifying information. (Don't include
      the brackets!)  The text should be enclosed in the appropriate
      comment syntax for the file format. We also recommend that a
      file or class name and description of purpose be included on the
      same "printed page" as the copyright notice for easier
      identification within third-party archives.

   Copyright [yyyy] [name of copyright owner]

   Licensed under the Apache License, Version 2.0 (the "License");
   you may not use this file except in compliance with the License.
   You may obtain a copy of the License at

       http://www.apache.org/licenses/LICENSE-2.0

   Unless required by applicable law or agreed to in writing, software
   distributed under the License is distributed on an "AS IS" BASIS,
   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
   See the License for the specific language governing permissions and
   limitations under the License.

-/
