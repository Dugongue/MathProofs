import Mathproof.ManinCubicEdits
import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.Computability.Primrec.List

/-!
# A cubic path test for every binary enumerable relation

A finite list of quadratic errors in two parameters and an arbitrary
integer witness is compiled into one cubic equation. Two fixed endpoints
lie on every fiber. Unit-step connectivity within a fiber is equivalent
to simultaneous vanishing of all the errors for some witness.

We apply this construction to a gate list, a quadratic pairing code and
two four-square identities to restrict the two inputs to natural numbers.
-/

namespace BinaryCubic

open MvPolynomial ManinBilinear ManinBilinear.CubicEdits ManinBilinear.ProductEdit
open ManinBilinear.ChecksumEdit ManinBilinear.SelectorEdit
open ManinBilinear.FixedImage (Program)
open ManinBilinear.FixedEdits (accepts accepts_iff)

noncomputable section

section Compiler

variable {I J : Type} [Fintype I] [Fintype J]

private abbrev Bits (J : Type) := Option (Option J)
private abbrev StateOf (J I : Type) := Bits J ⊕ Option I
private abbrev RingP (J I : Type) := MvPolynomial (Bool ⊕ StateOf J I) ℤ

private def move : Bool ⊕ I → Bool ⊕ StateOf J I
  | .inl b => .inl b
  | .inr i => .inr (.inr (some i))

variable (Q : J → MvPolynomial (Bool ⊕ I) ℤ)

private def paddedQ : Option J → RingP J I
  | none => 0
  | some j => rename move (Q j)

private def row (j : Option J) : RingP J I :=
  (∑ i : Option I, X (.inr (.inr i))) + C (modulus (Option J)) * paddedQ Q j

private def coeffQ : Bits J → RingP J I
  | none => -(∑ j, row Q j)
  | some j => row Q j

private def bitQ (j : Bits J) : RingP J I := X (.inr (.inl j))

private def scoreQ : RingP J I :=
  ∑ j : Bits J, (bitQ j * (bitQ j - 1) + C 4 * bitQ j * coeffQ Q j)

private theorem bound (h : ∀ j, (Q j).totalDegree ≤ 2) : (scoreQ Q).totalDegree ≤ 3 := by
  have hp (j : Option J) : (paddedQ Q j).totalDegree ≤ 2 := by
    cases j with
    | none => simp [paddedQ]
    | some j => exact (totalDegree_rename_le _ _).trans (h j)
  have hr (j : Option J) : (row Q j).totalDegree ≤ 2 := by
    unfold row
    apply (totalDegree_add _ _).trans
    refine max_le ?_ ((totalDegree_mul _ _).trans ?_)
    · apply totalDegree_finsetSum_le
      intro i _
      simp
    · rw [totalDegree_C,zero_add]
      exact hp _
  have hc (j : Bits J) : (coeffQ Q j).totalDegree ≤ 2 := by
    cases j with
    | none =>
      rw [coeffQ,totalDegree_neg]
      apply totalDegree_finsetSum_le
      exact fun j _ => hr j
    | some j => exact hr _
  apply totalDegree_finsetSum_le
  intro j _
  have hb : (bitQ j : RingP J I).totalDegree ≤ 1 := by simp [bitQ]
  have ht : (bitQ j - 1 : RingP J I).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (max_le hb (by simp))
  have h4 : (C 4 * bitQ j : RingP J I).totalDegree ≤ 1 :=
    (totalDegree_mul _ _).trans (by rw [totalDegree_C,zero_add]; exact hb)
  exact (totalDegree_add _ _).trans (max_le
    (((totalDegree_mul _ _).trans (Nat.add_le_add hb ht)).trans (by decide : 1+1 ≤ 3))
    ((totalDegree_mul _ _).trans (Nat.add_le_add h4 (hc j))))

private def errors (a b : ℤ) (x : I → ℤ) (j : J) := eval (pack a b x) (Q j)

private theorem eval_score (a b : ℤ) (x : StateOf J I → ℤ) :
    eval (pack a b x) (scoreQ Q) =
      score (tests (padded (errors Q a b))) (switches x) (data x) := by
  have hp (j : Option J) :
      eval (pack a b x) (paddedQ Q j) = padded (errors Q a b) (data x) j := by
    cases j with
    | none => simp [paddedQ,padded]
    | some j =>
      rw [paddedQ,eval_rename]
      have e : (pack a b x) ∘ move = pack a b (fun i => data x (some i)) := by
        funext i
        cases i <;> rfl
      rw [e]
      rfl
  have hr (j : Option J) : eval (pack a b x) (row Q j) =
      checksum (data x) + modulus (Option J) * padded (errors Q a b) (data x) j := by
    rw [row,map_add,map_sum,map_mul,eval_C,hp]
    simp only [eval_X,checksum]
    rfl
  have hc (j : Bits J) : eval (pack a b x) (coeffQ Q j) =
      tests (padded (errors Q a b)) (data x) j := by
    cases j with
    | none => simp only [coeffQ,map_neg,map_sum,hr,tests,balance]
    | some j => exact hr _
  have hb (j : Bits J) : eval (pack a b x) (bitQ j) = switches x j := by
    rw [bitQ,eval_X]
    rfl
  simp only [scoreQ,map_sum,map_add,map_mul,map_sub,map_one,eval_C,hb,hc,score,term]

/-- A family of quadratic error tests becomes a cubic path query. -/
theorem compile_errors (h : ∀ j, (Q j).totalDegree ≤ 2) :
    ∃ (K : Type) (_ : Fintype K) (P : MvPolynomial (Bool ⊕ K) ℤ) (u v : K → ℤ),
      P.totalDegree ≤ 3 ∧ (∀ a b : ℤ, eval (pack a b u) P = 0 ∧ eval (pack a b v) P = 0) ∧
      ∀ a b : ℤ, Chain (fun x => eval (pack a b x) P = 0) u v ↔
        ∃ z : I → ℤ, ∀ j, eval (pack a b z) (Q j) = 0 := by
  refine ⟨StateOf J I,inferInstance,scoreQ Q,point 0 0,point 1 0,bound Q h,?_,?_⟩
  · intro a b
    rw [eval_score,eval_score]
    let B := tests (padded (errors Q a b))
    change score B 0 0 = 0 ∧ score B 1 0 = 0
    have hz : ∑ j, B 0 j = 0 := balanced _
    simp [score,term,← Finset.mul_sum,hz]
  · intro a b
    simp only [eval_score]
    exact ChecksumEdit.path_iff (errors Q a b)

end Compiler

private def decode (n : ℕ) : ℕ × ℕ :=
  (n - n.sqrt * n.sqrt, n.sqrt - (n - n.sqrt * n.sqrt))

private theorem decode_code (a b : ℕ) : decode ((a+b)^2+a) = (a,b) := by
  have hs : Nat.sqrt ((a+b)^2+a) = a+b :=
    (Nat.eq_sqrt.mpr ⟨by nlinarith,by nlinarith⟩).symm
  simp only [decode,hs]
  simp [sq]

private theorem decode_prim : Primrec decode := by
  have h := Primrec.nat_sub.comp Primrec.id
    (Primrec.nat_mul.comp Primrec.nat_sqrt Primrec.nat_sqrt)
  exact h.pair (Primrec.nat_sub.comp Primrec.nat_sqrt h)

variable (G : Program)

private abbrev J (G : Program) := Vars (Sel G) (Input G)
private abbrev Aux (G : Program) := J G ⊕ (Bool × Fin 4)
private abbrev T (G : Program) := Bool ⊕ Aux G
private abbrev P (G : Program) := MvPolynomial (T G) ℤ
private def slot (i : J G) : T G := .inr (.inl i)
private def input (b : Bool) : P G := X (.inl b)
private def digit (b : Bool) (k : Fin 4) : P G := X (.inr (.inr (b,k)))
private def four (f : Fin 4 → ℤ) := f 0 ^ 2 + f 1 ^ 2 + f 2 ^ 2 + f 3 ^ 2
private def check (b : Bool) : P G := input G b -
  (digit G b 0 ^ 2 + digit G b 1 ^ 2 + digit G b 2 ^ 2 + digit G b 3 ^ 2)
private def codeError : P G := X (slot G (.inl false)) -
  ((input G false + input G true)^2 + input G false)

private def residual : Test G ⊕ Option Bool → P G
  | .inl j => rename (slot G) (paddedPoly G (some j))
  | .inr none => codeError G
  | .inr (some b) => check G b

private theorem residual_degree (j : Test G ⊕ Option Bool) :
    (residual G j).totalDegree ≤ 2 := by
  have hd (b : Bool) (k : Fin 4) : (digit G b k ^ 2).totalDegree ≤ 2 :=
    (totalDegree_pow _ _).trans (by simp [digit])
  have hi (b : Bool) : (input G b).totalDegree ≤ 2 := by simp [input]
  have hc (b : Bool) : (check G b).totalDegree ≤ 2 := by
    apply (totalDegree_sub _ _).trans
    exact max_le (hi b) ((totalDegree_add _ _).trans (max_le
      ((totalDegree_add _ _).trans (max_le
        ((totalDegree_add _ _).trans (max_le (hd b 0) (hd b 1))) (hd b 2))) (hd b 3)))
  have he : (codeError G).totalDegree ≤ 2 := by
    apply (totalDegree_sub _ _).trans
    refine max_le (by simp) ((totalDegree_add _ _).trans (max_le ?_ (hi false)))
    apply (totalDegree_pow _ _).trans
    have h : (input G false + input G true).totalDegree ≤ 1 :=
      (totalDegree_add _ _).trans (by simp [input])
    exact Nat.mul_le_mul_left 2 h
  rcases j with j|(_|b)
  · exact (totalDegree_rename_le _ _).trans (padded_deg G (some j))
  · exact he
  · exact hc _

private theorem residual_zero (a b : ℤ) (x : Aux G → ℤ) :
    (∀ j, eval (pack a b x) (residual G j) = 0) ↔
    accepts G ((a+b)^2+a) (readData G (fun i => x (.inl i))) ∧
    x (.inl (.inl false)) = (a+b)^2+a ∧
    a = four (fun k => x (.inr (false,k))) ∧ b = four (fun k => x (.inr (true,k))) := by
  let v := fun i : J G => x (.inl i)
  have gates (j : Test G) :
      eval (pack a b x) (residual G (.inl j)) =
        errorAt G (key v) (readData G v) j := by
    rw [residual,eval_rename,eval_padded]
    rfl
  have code : eval (pack a b x) (residual G (.inr none)) = 0 ↔
      key v = (a+b)^2+a := by
    rw [residual,codeError,map_sub,sub_eq_zero,map_add,map_pow,map_add]
    simp only [input,eval_X]
    rfl
  have digitEq (i : Bool) : eval (pack a b x) (residual G (.inr (some i))) = 0 ↔
      (if i then b else a) = four (fun k => x (.inr (i,k))) := by
    rw [residual,check,map_sub,sub_eq_zero]
    simp only [input,digit,map_add,map_pow,eval_X]
    rfl
  constructor
  · intro h
    have hc := code.mp (h (.inr none))
    have hg := (errors_iff G (key v) (readData G v)).mp
      (fun j => (gates j).symm.trans (h (.inl j)))
    rw [hc] at hg
    exact ⟨hg,hc,(digitEq false).mp (h _),(digitEq true).mp (h _)⟩
  · rintro ⟨hg,hc,ha,hb⟩ (j|(_|i))
    · rw [gates,show key v = _ from hc]
      exact (errors_iff G _ _).mpr hg j
    · exact code.mpr hc
    · apply (digitEq i).mpr
      cases i
      · exact ha
      · exact hb

private theorem four_iff (a : ℤ) : (∃ f, a = four f) ↔ 0 ≤ a := by
  constructor
  · rintro ⟨f,rfl⟩
    exact add_nonneg (add_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _))
      (sq_nonneg _)) (sq_nonneg _)
  · intro h
    obtain ⟨w,x,y,z,he⟩ := Nat.sum_four_squares a.toNat
    refine ⟨![w,x,y,z],?_⟩
    change a = (w : ℤ)^2 + (x : ℤ)^2 + (y : ℤ)^2 + (z : ℤ)^2
    rw [← Int.toNat_of_nonneg h]
    exact_mod_cast he.symm

private theorem projection_iff (a b : ℤ) :
    (∃ x : Aux G → ℤ, ∀ j, eval (pack a b x) (residual G j) = 0) ↔
      0 ≤ a ∧ 0 ≤ b ∧ ∃ z, accepts G ((a+b)^2+a) z := by
  rw [← four_iff,← four_iff]
  constructor
  · rintro ⟨x,hx⟩
    obtain ⟨hv,_,ha,hb⟩ := (residual_zero G a b x).mp hx
    exact ⟨⟨_,ha⟩,⟨_,hb⟩,_,hv⟩
  · rintro ⟨⟨f,ha⟩,⟨g,hb⟩,z,hz⟩
    let v : J G → ℤ := pack ((a+b)^2+a) 0 (point 0 (fun o => o.elim 0 z))
    let x : Aux G → ℤ := Sum.elim v (fun p => if p.1 then g p.2 else f p.2)
    exact ⟨x,(residual_zero G a b x).mpr ⟨hz,rfl,ha,hb⟩⟩

end

theorem cubic {R : ℕ → ℕ → Prop} (h : REPred (Function.uncurry R)) :
    ∃ (I : Type) (_ : Fintype I) (P : MvPolynomial (Bool ⊕ I) ℤ) (u v : I → ℤ),
      P.totalDegree ≤ 3 ∧ (∀ a b : ℤ, eval (pack a b u) P = 0 ∧ eval (pack a b v) P = 0) ∧
      ∀ a b : ℤ, Chain (fun x => eval (pack a b x) P = 0) u v ↔
        0 ≤ a ∧ 0 ≤ b ∧ R a.toNat b.toNat := by
  have hr : REPred (fun n => Function.uncurry R (decode n)) :=
    Partrec.comp h decode_prim.to_comp
  obtain ⟨G,hG⟩ := FixedMachine.tape hr
  obtain ⟨I,fi,F,u,v,hf,hu,hc⟩ := compile_errors (residual G) (residual_degree G)
  refine ⟨I,fi,F,u,v,hf,hu,fun a b => ?_⟩
  rw [hc,projection_iff,accepts_iff]
  refine and_congr_right fun ha => and_congr_right fun hb => ?_
  have ht := hG ((a.toNat+b.toNat)^2+a.toNat)
  rw [decode_code] at ht
  push_cast at ht
  rw [Int.toNat_of_nonneg ha,Int.toNat_of_nonneg hb] at ht
  exact ht.symm

end BinaryCubic
