import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Int.Init
import Mathlib.Tactic.Ring

/-!
# Writing integer products by unit moves subject to a quadratic equation

The surface xy = z ordinarily prevents changing the output by itself.
Add two registers h,w and instead maintain xy − z + (z+h)(y+w) = 0.
When h = −z and w = −y, this enforces the required product.
From any such state we can advance the multiplier by one, changing only
one scalar by one at a time. Reversing the same path handles negative
multipliers. Independent copies can be prepared in any finite array.
-/

namespace ManinBilinear.ProductEdit

variable {I J : Type}

def Step (x y : I → ℤ) : Prop :=
  ∃ i, y i = x i + 1 ∧ ∀ j, j ≠ i → y j = x j

inductive Chain (P : (I → ℤ) → Prop) : (I → ℤ) → (I → ℤ) → Prop
  | stay {x} : P x → Chain P x x
  | step {x y} : P x → P y → Step x y → Chain P x y
  | rev {x y} : Chain P x y → Chain P y x
  | join {x y z} : Chain P x y → Chain P y z → Chain P x z

theorem line (P : (I → ℤ) → Prop) (f : ℤ → I → ℤ)
    (ok : ∀ r, P (f r)) (edge : ∀ r, Step (f r) (f (r+1))) (a b : ℤ) :
    Chain P (f a) (f b) := by
  refine Int.inductionOn' (motive := fun r => Chain P (f a) (f r)) b a (.stay (ok a)) ?_ ?_
  · intro r _ ih
    exact ih.join (.step (ok _) (ok _) (edge r))
  · intro r _ ih
    have e := edge (r-1)
    rw [sub_add_cancel] at e
    exact ih.join (Chain.step (ok _) (ok _) e).rev

inductive Slot where
  | arg
  | mul
  | out
  | aux
  | pad
  deriving DecidableEq

instance : Fintype Slot where
  elems := {.arg,.mul,.out,.aux,.pad}
  complete s := by cases s <;> decide

abbrev Cell := Slot → ℤ

def cell (x y z h w : ℤ) : Cell
  | .arg => x
  | .mul => y
  | .out => z
  | .aux => h
  | .pad => w

def clean (x y : ℤ) := cell x y (x*y) (-(x*y)) (-y)

def valid (u : Cell) : Prop :=
  u .arg * u .mul - u .out + (u .out + u .aux) * (u .mul + u .pad) = 0

theorem valid_clean (x y : ℤ) : valid (clean x y) := by
  simp [valid,clean,cell]

theorem read_product (u : Cell) (h : valid u) (ha : u .aux = -u .out) :
    u .arg * u .mul = u .out := by
  simpa [valid,ha,sub_eq_zero] using h

theorem advance (x k : ℤ) : Chain valid (clean x k) (clean x (k+1)) := by
  let A (r : ℤ) := cell x k (x*k) r (-k)
  let B (r : ℤ) := cell x r (x*k) (-(x*(k+1))) (-k)
  let C (r : ℤ) := cell x (k+1) r (-(x*(k+1))) (-k)
  let D (r : ℤ) := cell x (k+1) (x*(k+1)) (-(x*(k+1))) r
  have a (r) : valid (A r) := by simp [valid,A,cell]
  have b (r) : valid (B r) := by simp only [valid,B,cell]; ring
  have c (r) : valid (C r) := by simp only [valid,C,cell]; ring
  have d (r) : valid (D r) := by simp [valid,D,cell]
  have h₁ := line valid A a (fun r => ⟨.aux,rfl,by
    intro j hj; cases j <;> first | rfl | exact (hj rfl).elim⟩) (-(x*k)) (-(x*(k+1)))
  have h₂ : Chain valid (B k) (B (k+1)) := .step (b k) (b _) ⟨.mul,rfl,by
    intro j hj; cases j <;> first | rfl | exact (hj rfl).elim⟩
  have h₃ := line valid C c (fun r => ⟨.out,rfl,by
    intro j hj; cases j <;> first | rfl | exact (hj rfl).elim⟩) (x*k) (x*(k+1))
  have h₄ := line valid D d (fun r => ⟨.pad,rfl,by
    intro j hj; cases j <;> first | rfl | exact (hj rfl).elim⟩) (-k) (-(k+1))
  exact ((h₁.join h₂).join h₃).join h₄

theorem prepare (x y : ℤ) : Chain valid 0 (clean x y) := by
  have zero : cell 0 0 0 0 0 = 0 := by funext i; cases i <;> rfl
  have w : Chain valid 0 (clean x 0) := by
    have h := line valid (fun r => cell r 0 0 0 0)
      (fun r => by simp [valid,cell]) (fun r => ⟨.arg,rfl,by
        intro j hj; cases j <;> first | rfl | exact (hj rfl).elim⟩) 0 x
    simpa [zero,clean] using h
  refine Int.inductionOn' (motive := fun r => Chain valid 0 (clean x r)) y 0 w ?_ ?_
  · intro r _ ih
    exact ih.join (advance x r)
  · intro r _ ih
    have h := advance x (r-1)
    rw [sub_add_cancel] at h
    exact ih.join h.rev

def spread (f : J → Cell) (i : J × Slot) : ℤ := f i.1 i.2

def validArray (x : J × Slot → ℤ) : Prop := ∀ j, valid (fun i => x (j,i))

private theorem patch [DecidableEq J] (f : J → Cell) (hf : ∀ j, valid (f j)) (j : J)
    {u v : Cell} (w : Chain valid u v) :
    Chain validArray (spread (Function.update f j u)) (spread (Function.update f j v)) := by
  have ok (c : Cell) (hc : valid c) : validArray (spread (Function.update f j c)) := by
    intro i
    change valid (Function.update f j c i)
    by_cases h : i = j
    · subst i; simpa using hc
    · rw [Function.update_of_ne h]; exact hf i
  induction w with
  | stay h => exact .stay (ok _ h)
  | @step a b ha hb e =>
    obtain ⟨s,hs,ht⟩ := e
    refine .step (ok a ha) (ok b hb) ⟨(j,s),?_,?_⟩
    · simpa [spread] using hs
    · rintro ⟨k,t⟩ hn
      by_cases h : k = j
      · subst k
        simpa [spread] using ht t (by simpa using hn)
      · simp [spread,h]
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

theorem prepare_array [Fintype J] (x y : J → ℤ) :
    Chain validArray 0 (spread fun j => clean (x j) (y j)) := by
  classical
  let f (s : Finset J) (i : J) : Cell := if i ∈ s then clean (x i) (y i) else 0
  have ok (s : Finset J) (i : J) : valid (f s i) := by
    unfold f
    split
    · exact valid_clean _ _
    · simp [valid]
  have build (s : Finset J) : Chain validArray 0 (spread (f s)) := by
    induction s using Finset.induction_on with
    | empty =>
      have he : f ∅ = 0 := by funext i; simp [f]
      rw [he]
      exact .stay (by intro j; simp [valid])
    | @insert j s hj ih =>
      have h := patch (f s) (ok s) j (prepare (x j) (y j))
      have e : Function.update (f s) j 0 = f s := by
        rw [Function.update_eq_self_iff]
        simp [f,hj]
      have t : Function.update (f s) j (clean (x j) (y j)) = f (insert j s) := by
        funext i
        by_cases h' : i = j
        · subst i; simp [f]
        · simp [f,h']
      rw [e,t] at h
      exact ih.join h
  simpa [f] using build Finset.univ

end ManinBilinear.ProductEdit
