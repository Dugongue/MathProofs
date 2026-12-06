import IntegerCupSquareInput
import SphereWord
import FourCellTopology
import Mathlib.Tactic.Ring

/-!
A row of an integral cup-square system gives an actual attaching map.
The arithmetic evaluation of the signed word is recorded separately from the
topological test using nullhomotopy of the map.
-/

namespace CupRowAttachment

open IntegerCupSquareInput
open SphereWord
open scoped Topology

abbrev Axes (S : BilinearSystem) := Option (Fin (supportBound S) ⊕ Fin (supportBound S))

def repeatSigned {V : Type*} (c : ℤ) (g : Letter V) : List (SignedLetter V) :=
  List.replicate c.natAbs ⟨decide (c < 0), g⟩

def termLetter {S : BilinearSystem} {r : Row} (hr : r ∈ S) (t : {t // t ∈ r.1}) :
    Letter (Axes S) :=
  let h := term_lt_supportBound hr t.property
  .pair (some (.inl ⟨t.val.2.1, h.1⟩)) (some (.inr ⟨t.val.2.2, h.2⟩))

/-- A marked square is the right-hand-side generator in square units. -/
def rowWord {S : BilinearSystem} (r : Row) (hr : r ∈ S) : List (SignedLetter (Axes S)) :=
  (r.1.attach.flatMap fun t => repeatSigned t.val.1 (termLetter hr t)) ++
    repeatSigned (-(r.2 / 2)) .markedSquare

def words (S : BilinearSystem) (q : Fin S.length) : List (SignedLetter (Axes S)) :=
  rowWord (S.get q) (List.get_mem _ _)

def evalLetter {S : BilinearSystem} (x y : Fin (supportBound S) → ℤ) : Letter (Axes S) → ℤ
  | .markedSquare => 1
  | .pair (some (.inl i)) (some (.inr j)) => x i * y j
  | _ => 0

def evalSigned {V : Type*} (f : Letter V → ℤ) (g : SignedLetter V) : ℤ :=
  if g.negative then -(f g.letter) else f g.letter

def evalWord {V : Type*} (f : Letter V → ℤ) (w : List (SignedLetter V)) : ℤ :=
  (w.map (evalSigned f)).sum

theorem evalWord_append {V : Type*} (f : Letter V → ℤ) (w v : List (SignedLetter V)) :
    evalWord f (w ++ v) = evalWord f w + evalWord f v := by simp [evalWord]

theorem evalWord_repeat {V : Type*} (f : Letter V → ℤ) (c : ℤ) (g : Letter V) :
    evalWord f (repeatSigned c g) = c * f g := by
  cases c with
  | ofNat n => simp [evalWord, repeatSigned, evalSigned]
  | negSucc n =>
    simp [evalWord, repeatSigned, evalSigned, Int.negSucc_lt_zero]
    rw [Int.negSucc_eq]
    ring

private theorem evalWord_flatMap {V T : Type*} (f : Letter V → ℤ)
    (mk : T → List (SignedLetter V)) (ts : List T) :
    evalWord f (ts.flatMap mk) = (ts.map fun t => evalWord f (mk t)).sum := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [evalWord_append, ih]

theorem rowWord_value {S : BilinearSystem} (r : Row) (hr : r ∈ S)
    (x y : Fin (supportBound S) → ℤ) :
    evalWord (evalLetter x y) (rowWord r hr) = finiteRowValue S r hr x y - r.2 / 2 := by
  rw [rowWord, evalWord_append, evalWord_flatMap]
  simp [evalWord_repeat, termLetter, evalLetter, finiteRowValue, sub_eq_add_neg]

/-- The purely integer interpretation of the very words given to the attaching
map compiler preserves solvability for all even right-hand sides. -/
theorem arithmetic_word_spec (S : BilinearSystem) (h : EvenTargets S) :
    FiniteCupSat S ↔
      ∃ x y : Fin (supportBound S) → ℤ, ∀ q : Fin S.length,
        evalWord (evalLetter x y) (words S q) = 0 := by
  rw [finiteCupSat_iff]
  constructor
  · rintro ⟨x,y,hx⟩
    refine ⟨x,y, ?_⟩
    intro q
    have hm : S.get q ∈ S := List.get_mem _ _
    have hq := hx (S.get q) hm
    change evalWord (evalLetter x y) (rowWord (S.get q) hm) = 0
    rw [rowWord_value]
    omega
  · rintro ⟨x,y,hw⟩
    refine ⟨x,y, ?_⟩
    intro r hr
    obtain ⟨q,rfl⟩ := List.mem_iff_get.mp hr
    have hq := hw q
    have he := h (S.get q) hr
    obtain ⟨v,hv⟩ := he
    change evalWord (evalLetter x y) (rowWord (S.get q) hr) = 0 at hq
    rw [rowWord_value] at hq
    omega

noncomputable def attachers (S : BilinearSystem) :
    Fin S.length → C(SphereProductCell.Sphere 3, Wedge (Axes S)) :=
  compileRows none (words S)

abbrev Space (S : BilinearSystem) := CellAttachment.BallAttachment (attachers S)

/-- There is exactly one genuine relative four-cell for every input equation. -/
theorem attaches_one_cell_per_row (S : BilinearSystem) :
    ∃ cert : HomotopicalAlgebra.AttachCells.{0}
        (TopCat.RelativeCWComplex.basicCell.{0} 4)
        (CellAttachment.CertifiedFourCells.inclusion (attachers S)),
      Nonempty (cert.ι ≃ Fin S.length) :=
  CellAttachment.CertifiedFourCells.exact_finite_cell_count (attachers S)

theorem marked_topological_test (S : BilinearSystem) :
    (∃ F : C(Space S, SphereProductCell.Sphere 2),
        F.comp (SphereWord.markedSphere none (words S)) = .id _) ↔
      ∃ f : C(Wedge (Axes S), SphereProductCell.Sphere 2),
        f.comp (SphereWord.includeSphere none) = .id _ ∧
          ∀ q : Fin S.length, (f.comp (attachers S q)).Nullhomotopic :=
  SphereWord.marked_extension_iff none (words S)

end CupRowAttachment
