import Mathproof.ManinEquivalenceGraph
import Mathproof.ManinUniversalLine

/-!
# A single polynomial graph for all enumerable equivalence relations

One polynomial works for all recursively enumerable equivalence
relations on the natural numbers. Each relation is read on a full
arithmetic progression of the same affine ray. No point of a selected
progression can reach a marked point of any other progression.

The universal edge predicate also runs programs that do not describe
equivalence relations. To prevent such programs from affecting the
answer, we track membership in one class of the selected progression.
Every edge preserves this membership, including edges of unrelated
programs.
-/

namespace ManinBilinear.UniversalComponents
open _root_.ManinBilinear.EquivalenceGraph _root_.ManinBilinear.FixedMachine MvPolynomial
open _root_.ManinBilinear.ProductEdit (Chain)
open CubicEdits (pack)
open SelectorEdit (data)
open Nat.Partrec (Code)
open Encodable (encode)

def edge (x y : ℕ) :=
  ∃ t : (ℕ × Code) × ℕ × ℕ, x = slot (encode t.1.2) t.2.1 ∧
    y = slot (encode t.1.2) t.2.2 ∧
    Code.evaln t.1.1 t.1.2 (Nat.pair t.2.1 t.2.2) = some 0

theorem edge_re : REPred (Function.uncurry edge) := by
  let Z := (ℕ × ℕ) × (ℕ × Code) × ℕ × ℕ
  have hc : Primrec (fun z : Z => z.2.1.2) :=
    Primrec.snd.comp (Primrec.fst.comp Primrec.snd)
  have hm : Primrec (fun z : Z => z.2.2.1) :=
    Primrec.fst.comp (Primrec.snd.comp Primrec.snd)
  have hn : Primrec (fun z : Z => z.2.2.2) :=
    Primrec.snd.comp (Primrec.snd.comp Primrec.snd)
  have p : PrimrecPred (fun z : Z =>
      z.1.1 = slot (encode z.2.1.2) z.2.2.1 ∧
      z.1.2 = slot (encode z.2.1.2) z.2.2.2 ∧
      Code.evaln z.2.1.1 z.2.1.2 (Nat.pair z.2.2.1 z.2.2.2) = some 0) :=
    (Primrec.eq.comp (Primrec.fst.comp Primrec.fst)
      (primrec_slot.comp (Primrec.encode.comp hc) hm)).and
    ((Primrec.eq.comp (Primrec.snd.comp Primrec.fst)
      (primrec_slot.comp (Primrec.encode.comp hc) hn)).and
    (Primrec.eq.comp (Code.primrec_evaln.comp ((Primrec.fst.comp Primrec.snd).pair
      (Primrec₂.natPair.comp hm hn))) (Primrec.const (some 0))))
  exact Hilbert10.ComputablePred.rePred_exists p.computablePred

theorem on_row (e m n : ℕ) :
    edge (slot e m) (slot e n) ↔ U (slot e (Nat.pair m n)) := by
  constructor
  · rintro ⟨⟨⟨k,c⟩,a,b⟩,ha,hb,h⟩
    obtain ⟨he,hm⟩ := slot_eq ha
    have hn : n = b := (slot_eq hb).2
    change m = a at hm
    subst a; subst b
    exact ⟨((k,c),Nat.pair m n),congrArg (fun i => slot i (Nat.pair m n)) he,h⟩
  · rintro ⟨⟨⟨k,c⟩,a⟩,ha,h⟩
    obtain ⟨he,hm⟩ := slot_eq ha
    change Nat.pair m n = a at hm
    subst a
    exact ⟨((k,c),m,n),congrArg (fun i => slot i m) he,congrArg (fun i => slot i n) he,h⟩

variable {R : ℕ → ℕ → Prop} (he : Equivalence R) {e : ℕ}
    (row : ∀ m n, edge (slot e m) (slot e n) ↔ R m n)

def member (R : ℕ → ℕ → Prop) (e m x : ℕ) :=
  ∃ n, x = slot e n ∧ R m n

include he row in
theorem invariant (m : ℕ) {x y : ℕ} (h : edge x y) :
    member R e m x ↔ member R e m y := by
  obtain ⟨⟨⟨k,c⟩,a,b⟩,rfl,rfl,hk⟩ := h
  have h' : edge (slot (encode c) a) (slot (encode c) b) := ⟨((k,c),a,b),rfl,rfl,hk⟩
  constructor
  · rintro ⟨n,hn,hr⟩
    obtain ⟨ec,en⟩ := slot_eq hn
    change a = n at en
    change encode c = e at ec
    subst n
    rw [ec] at h'
    exact ⟨b,congrArg (fun i => slot i b) ec,he.trans hr ((row a b).mp h')⟩
  · rintro ⟨n,hn,hr⟩
    obtain ⟨ec,en⟩ := slot_eq hn
    change b = n at en
    change encode c = e at ec
    subst n
    rw [ec] at h'
    exact ⟨a,congrArg (fun i => slot i a) ec,he.trans hr (he.symm ((row a b).mp h'))⟩

theorem single_graph :
    ∃ (I : Type) (_ : Fintype I) (F : MvPolynomial (Board I) ℤ),
      F.totalDegree ≤ 5 ∧ (∀ x, ∃! c : ℤ, eval (put c x) F = 0) ∧
      (∀ n : ℕ, eval (start I n) F = 0) ∧
      ∀ R : ℕ → ℕ → Prop, Equivalence R → REPred (Function.uncurry R) →
        ∃ e : ℕ, ∀ f m n : ℕ, Chain (fun v => eval v F = 0)
          (start I (slot e m)) (start I (slot f n)) ↔ e = f ∧ R m n := by
  obtain ⟨I,fin,P,hp,hpos,h⟩ := BinaryWitness.quartic edge_re
  let Q := fun x => eval x P
  have hs (v : Bool ⊕ I → ℤ) (hv : Q v = 0) :
      edge (v (.inl false)).toNat (v (.inl true)).toNat := by
    have eq : pack (v (.inl false)) (v (.inl true)) (data v) = v := by
      funext j
      rcases j with (_|_)|j <;> rfl
    apply ((h _ _).mp ⟨data v,?_⟩).2.2
    change Q (pack _ _ _) = 0
    rw [eq]
    exact hv
  have link (m n : ℕ) (hmn : edge m n) :
      Chain (valid Q) (start I m) (finish I n) := by
    obtain ⟨x,hx⟩ := (h m n).mpr ⟨by omega,by omega,by simpa using hmn⟩
    exact cross Q m n x hx
  refine ⟨I,fin,equation P,degree P hp,single_output P,?_,?_⟩
  · intro n
    apply (Iff.of_eq (congrFun (equation_iff P) _)).mpr
    exact left_ok Q rfl rfl rfl rfl
  intro R he hr
  have hc : REPred (fun n => Function.uncurry R (Nat.unpair n)) :=
    Partrec.comp hr Computable.unpair
  obtain ⟨e,heq⟩ := universal hc
  have row (m n : ℕ) : edge (slot e m) (slot e n) ↔ R m n := by
    rw [on_row, ← heq, Nat.unpair_pair]
    rfl
  refine ⟨e,fun f m n => ?_⟩
  rw [equation_iff]
  constructor
  · intro path
    let rel (x y : ℕ) := member R e m x ↔ member R e m y
    have eq : Equivalence rel := ⟨fun _ => Iff.rfl,fun h => Iff.symm h,
      fun h k => Iff.trans h k⟩
    have h₀ : good (start I (slot e m)) := ⟨rfl,.inl rfl,.inl rfl⟩
    have h₁ := ((transport Q hpos
      (fun v hv => invariant he row m (hs v hv)) eq path).1 h₀).2
    change rel (slot e m : ℤ).toNat (slot f n : ℤ).toNat at h₁
    rw [Int.toNat_natCast,Int.toNat_natCast] at h₁
    obtain ⟨j,hj,hrj⟩ := h₁.mp ⟨m,rfl,he.refl _⟩
    obtain ⟨hf,hn⟩ := slot_eq hj
    exact ⟨hf.symm,hn.symm ▸ hrj⟩
  · rintro ⟨rfl,hR⟩
    exact (link _ _ ((row m n).mpr hR)).join (link _ _ ((row n n).mpr (he.refl n))).rev

end ManinBilinear.UniversalComponents
