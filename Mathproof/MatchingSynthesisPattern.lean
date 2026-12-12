import Mathproof.MatchingSynthesisExtension
import Mathlib.Tactic.NoncommRing

/-!
# Multiplicative matchings in arbitrary transitive matrix patterns

Only entries in a transitive relation may differ from the identity.
No linear ordering of the underlying indices is needed. Every
nonnegative weight that is superadditive under composition prices the
whole pattern, including simultaneous couplings along all two-step paths.
-/

namespace PrimeMatching

open Finset

abbrev Edge {I : Type} (R : I → I → Prop) := {e : I × I // R e.1 e.2}

variable {p : ℕ} [Fact p.Prime] {I : Type} [Fintype I] [DecidableEq I]
    (R : I → I → Prop) [DecidableRel R]

private def entry (x : Word p (Edge R)) (i j : I) :=
  if h : R i j then x ⟨(i,j), h⟩ else 0

private def read (x : Matrix I I (ZMod p)) (e : Edge R) := (x - 1) e.val.1 e.val.2

omit [Fintype I] in
private theorem entry_read (x : Matrix I I (ZMod p))
    (hx : ∀ i j, ¬ R i j → x i j = (1 : Matrix I I (ZMod p)) i j) (i j : I) :
    entry R (read R x) i j = (x - 1) i j := by
  by_cases h : R i j
  · simp [entry, h, read]
  · simp [entry, h, hx i j h]

private def test (e : Edge R) (x y z : Word p (Edge R)) :=
  x e + y e + (∑ j, entry R x e.val.1 j * entry R y j e.val.2) + (-1) * z e

omit [DecidableEq I] in
private theorem low_test (d : I → I → ℕ)
    (weight : ∀ i j k, R i j → R j k → d i j + d j k ≤ d i k) (e : Edge R) :
    Low (fun l : Edge R => d l.val.1 l.val.2) (d e.val.1 e.val.2) (test (p := p) R e) := by
  let D (l : Edge R) := d l.val.1 l.val.2
  refine (((Low.left D e).add (Low.middle D e)).add ?_).add ((Low.right D e).scale (-1))
  refine Low.sum univ (fun j x y _ => entry R x e.val.1 j * entry R y j e.val.2) ?_
  intro j
  by_cases h : R e.val.1 j
  · by_cases k : R j e.val.2
    · simp only [entry, dif_pos h, dif_pos k]
      exact ((Low.left D ⟨(e.val.1,j), h⟩).mul (Low.middle D ⟨(j,e.val.2), k⟩)).mono
        (weight _ _ _ h k)
    · simp only [entry, dif_neg k, mul_zero]
      exact (Low.const D 0).mono (Nat.zero_le _)
  · simp only [entry, dif_neg h, zero_mul]
    exact (Low.const D 0).mono (Nat.zero_le _)

private theorem product_test (trans : ∀ i j k, R i j → R j k → R i k)
    (x y z : Matrix I I (ZMod p))
    (hx : ∀ i j, ¬ R i j → x i j = (1 : Matrix I I (ZMod p)) i j)
    (hy : ∀ i j, ¬ R i j → y i j = (1 : Matrix I I (ZMod p)) i j)
    (hz : ∀ i j, ¬ R i j → z i j = (1 : Matrix I I (ZMod p)) i j) :
    (∀ e, test R e (read R x) (read R y) (read R z) = 0) ↔ x * y = z := by
  have expand : (x - 1) + (y - 1) + (x - 1) * (y - 1) = x * y - 1 := by noncomm_ring
  have zero (m : Matrix I I (ZMod p)) (i j : I)
      (hm : ∀ i j, ¬ R i j → m i j = (1 : Matrix I I (ZMod p)) i j)
      (h : ¬ R i j) : (m - 1) i j = 0 := by simp [hm i j h]
  have cancel : x * y - 1 = z - 1 ↔ x * y = z := sub_left_inj
  rw [← cancel, ← expand]
  simp only [test, entry_read R x hx, entry_read R y hy]
  simp only [read, neg_one_mul,
    ← sub_eq_add_neg, sub_eq_zero]
  constructor
  · intro h
    ext i k
    rw [Matrix.add_apply, Matrix.add_apply, Matrix.mul_apply]
    by_cases hik : R i k
    · exact h ⟨(i,k), hik⟩
    · rw [zero x i k hx hik, zero y i k hy hik, zero z i k hz hik, zero_add, zero_add]
      refine sum_eq_zero fun j _ => ?_
      by_cases hij : R i j
      · rw [zero y j k hy (fun hjk => hik (trans i j k hij hjk)), mul_zero]
      · rw [zero x i j hx hij, zero_mul]
  · intro h e
    simpa only [Matrix.add_apply, Matrix.mul_apply] using
      congrArg (fun m : Matrix I I (ZMod p) => m e.val.1 e.val.2) h

/-- A weighted matching bound for every transitive matrix pattern.
Along each composable pair the two costs must sum to at most the cost
of the composite edge. -/
theorem pattern_bound {p : ℕ} [Fact p.Prime] {I U : Type}
    [Fintype I] [DecidableEq I] [Fintype U] (R : I → I → Prop) [DecidableRel R]
    (trans : ∀ i j k, R i j → R j k → R i k)
    (d : I → I → ℕ) (weight : ∀ i j k, R i j → R j k → d i j + d j k ≤ d i k)
    (x y z : U → Matrix I I (ZMod p))
    (hx : ∀ u i j, ¬ R i j → x u i j = (1 : Matrix I I (ZMod p)) i j)
    (hy : ∀ u i j, ¬ R i j → y u i j = (1 : Matrix I I (ZMod p)) i j)
    (hz : ∀ u i j, ¬ R i j → z u i j = (1 : Matrix I I (ZMod p)) i j)
    (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w)
    (s t : ℕ) (hst : s ≤ t) :
    Fintype.card U ^ 3 * (s * t ^ 2) ^ ((p - 1) * ∑ e : Edge R, d e.val.1 e.val.2) ≤
      (∏ e : Edge R, ∑ j : Fin p, s ^ (d e.val.1 e.val.2 * j.val) *
        t ^ (d e.val.1 e.val.2 * (p - 1 - j.val))) ^ 3 := by
  let D (e : Edge R) := d e.val.1 e.val.2
  let a : U → Unit := fun _ => ()
  have diag (u v w : U) :
      (∀ e, test R e (read R (x u)) (read R (y v)) (read R (z w)) = 0) ↔ u = v ∧ v = w :=
    (product_test R trans (x u) (y v) (z w) (hx u) (hy v) (hz w)).trans (matching u v w)
  simpa only [D, Fintype.card_unit, one_mul] using
    tagged_bound D a a a (read R ∘ x) (read R ∘ y) (read R ∘ z)
      (fun _ => test R) (fun _ => D) (fun _ => low_test R d weight)
      (fun _ => le_rfl) diag s t hst

end PrimeMatching

#print axioms PrimeMatching.pattern_bound
