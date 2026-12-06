import PhaseTransport
import Mathlib.Data.Fintype.EquivFin

open scoped symmDiff
open Relation

namespace CubeModel

open CoverFaces
variable {n : Nat}

def row (x : BitVec n) : Finset (Fin n) :=
  Finset.univ.filter (fun i => x.getLsbD i.val = true)

def flip (x : BitVec n) (i : Fin n) : BitVec n :=
  x ^^^ BitVec.ofNat n (2 ^ i.val)

def Unit (x y : BitVec n) : Prop := ∃ i, y = flip x i
def PhaseEdge (G : BitVec n → Prop) (x y : BitVec n) : Prop := Unit x y ∧ G x ∧ G y

@[simp] theorem mem_row (x : BitVec n) (i : Fin n) :
    i ∈ row x ↔ x.getLsbD i.val = true := by simp [row]

theorem row_injective : Function.Injective (@row n) := by
  intro x y h
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  let j : Fin n := ⟨i,hi⟩
  have mem : j ∈ row x ↔ j ∈ row y := by rw [h]
  simp only [mem_row, j] at mem
  cases a : x.getLsbD i <;> cases b : y.getLsbD i <;> simp_all

theorem row_surjective : Function.Surjective (@row n) := by
  let r : Fin (2^n) → Finset (Fin n) := fun x => row ⟨x⟩
  have inj : Function.Injective r := by
    intro x y h
    exact congrArg BitVec.toFin (row_injective h)
  have card : Fintype.card (Fin (2^n)) = Fintype.card (Finset (Fin n)) := by
    simp only [Fintype.card_finset,Fintype.card_fin]
  intro s
  obtain ⟨x, hx⟩ := ((Fintype.bijective_iff_injective_and_card r).mpr ⟨inj,card⟩).2 s
  exact ⟨⟨x⟩, hx⟩

theorem row_flip (x : BitVec n) (i : Fin n) :
    row (flip x i) = row x ∆ {i} := by
  ext j
  have bit : (BitVec.ofNat n (2 ^ i.val)).getLsbD j.val = decide (j = i) := by
    rw [BitVec.getLsbD_ofNat, Nat.testBit_two_pow]
    have h : i.val = j.val ↔ j = i :=
      ⟨fun e => Fin.ext e.symm, fun e => congrArg Fin.val e.symm⟩
    simp [j.isLt,h]
  simp only [mem_row,flip,BitVec.getLsbD_xor,bit,Finset.mem_symmDiff,Finset.mem_singleton]
  cases a : x.getLsbD j.val <;> by_cases e : j = i <;> simp_all

theorem row_unit {x y : BitVec n} : EightBridge.step (row x) (row y) ↔ Unit x y := by
  constructor
  · rintro ⟨i,hi⟩
    exact ⟨i, row_injective (hi.trans (row_flip x i).symm)⟩
  · rintro ⟨i,rfl⟩
    exact ⟨i,row_flip x i⟩

theorem flip_cancel (x : BitVec n) (i : Fin n) : flip (flip x i) i = x := by
  apply row_injective
  rw [row_flip,row_flip,EightBridge.flip_flip_same]

theorem flip_comm (x : BitVec n) (i j : Fin n) : flip (flip x i) j = flip (flip x j) i := by
  apply row_injective
  simp only [row_flip]
  exact symmDiff_right_comm _ _ _

def Slice (G : BitVec n → Prop) (a : BitVec n) (s : Finset (Fin n)) (x : BitVec n) : Prop :=
  G x ∧ OnFace (row a) s (row x)

def dist (x y : BitVec n) : Nat := (row x ∆ row y).card

def Short (G : BitVec n → Prop) (x y : BitVec n) : Prop :=
  ∃ t : Finset (Fin n), t.card ≤ 3 ∧ OnFace (row x) t (row y) ∧
    ReflTransGen (PhaseEdge (Slice G x t)) x y

def Good (G : BitVec n → Prop) : Prop :=
  ∀ x y, dist x y = 2 → ReflTransGen (PhaseEdge G) x y → Short G x y

theorem trace_row {G : Finset (Fin n) → Prop} {a x y : BitVec n} {s : Finset (Fin n)}
    (p : ReflTransGen (PhaseEdge (Slice (fun v => G (row v)) a s)) x y) :
    ReflTransGen (EightBridge.phaseEdge G (row a) s) (row x) (row y) := by
  induction p with
  | refl => exact .refl
  | tail _ h ih =>
    exact ih.tail ⟨h.2.1.2,h.2.2.2,(row_unit).mpr h.1,h.2.1.1,h.2.2.1⟩

theorem trace_of_row {G : Finset (Fin n) → Prop} {a : BitVec n} {s : Finset (Fin n)}
    {x : BitVec n} {y : Finset (Fin n)}
    (p : ReflTransGen (EightBridge.phaseEdge G (row a) s) (row x) y) :
    ∃ z : BitVec n, row z = y ∧
      ReflTransGen (PhaseEdge (Slice (fun v => G (row v)) a s)) x z := by
  induction p with
  | refl => exact ⟨x,rfl,.refl⟩
  | @tail u v _ e ih =>
    obtain ⟨u',eu,hu⟩ := ih
    obtain ⟨v',ev⟩ := row_surjective v
    refine ⟨v',ev,hu.tail ?_⟩
    obtain ⟨a',b',step',gu,gv⟩ := e
    simp only [← eu,← ev] at a' b' step' gu gv
    exact ⟨(row_unit).mp step',⟨gu,a'⟩,⟨gv,b'⟩⟩

end CubeModel
