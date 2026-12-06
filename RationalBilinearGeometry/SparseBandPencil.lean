import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! A rational polynomial is given as a finite sum of coefficient-word pairs.
The right-hand unknowns appear in chronological order. Each pivot reads at
most the third and fourth preceding coordinates. -/

namespace SparseBandPencil

abbrev Poly (ι : Type*) := List (ℚ × List ι)

def word (x : ι → ℚ) : List ι → ℚ
  | [] => 1
  | i :: is => x i * word x is

def value (x : ι → ℚ) : Poly ι → ℚ
  | [] => 0
  | (c, w) :: p => c * word x w + value x p

inductive Tap (ι : Type*)
  | copy
  | zero
  | load (c : ℚ)
  | scale (i : ι)
  | add

@[ext] structure Window where
  oldest : ℚ
  seed : ℚ
  term : ℚ
  total : ℚ
  deriving DecidableEq

def readTap (x : ι → ℚ) (w : Window) : Tap ι → ℚ
  | .copy => w.seed
  | .zero => 0
  | .load c => c * w.oldest
  | .scale i => x i * w.seed
  | .add => w.oldest + w.seed

def push (w : Window) (a : ℚ) : Window :=
  ⟨w.seed, w.term, w.total, a⟩

def tailRows (x : ι → ℚ) : List (Tap ι) → Window → List ℚ → Prop
  | [], w, ys => ys = [] ∧ w.total = 0
  | _ :: _, _, [] => False
  | t :: ts, w, y :: ys => y = readTap x w t ∧ tailRows x ts (push w y) ys

def factors : List ι → List (Tap ι)
  | [] => []
  | i :: is => [.copy, .scale i, .copy] ++ factors is

def compile : Poly ι → List (Tap ι)
  | [] => []
  | (c, w) :: p =>
    [.copy, .load c, .copy] ++ factors w ++ [.copy, .zero, .add] ++ compile p

/-- Initial coordinates are the free seed, zero term, and zero accumulator. -/
def kernelRows (x : ι → ℚ) (p : Poly ι) (z : ℚ) (ys : List ℚ) : Prop :=
  tailRows x (compile p) ⟨0,z,0,0⟩ ys

def trajectory (x : ι → ℚ) : List (Tap ι) → Window → List ℚ
  | [], _ => []
  | t :: ts, w =>
    let a := readTap x w t
    a :: trajectory x ts (push w a)

def run (x : ι → ℚ) : List (Tap ι) → Window → Window
  | [], w => w
  | t :: ts, w => run x ts (push w (readTap x w t))

theorem rows_iff (x : ι → ℚ) (ts : List (Tap ι)) (w : Window) (ys : List ℚ) :
    tailRows x ts w ys ↔ ys = trajectory x ts w ∧ (run x ts w).total = 0 := by
  induction ts generalizing w ys with
  | nil => rfl
  | cons t ts ih =>
    cases ys with
    | nil => simp [tailRows, trajectory]
    | cons a as =>
      simp only [tailRows, trajectory, List.cons.injEq, run]
      constructor
      · rintro ⟨rfl, hr⟩
        obtain ⟨h₁,h₂⟩ := (ih _ _).mp hr
        exact ⟨⟨rfl,h₁⟩,h₂⟩
      · rintro ⟨⟨rfl,h₁⟩,h₂⟩
        exact ⟨rfl,(ih _ _).mpr ⟨h₁,h₂⟩⟩

theorem run_append (x : ι → ℚ) (a b : List (Tap ι)) (w : Window) :
    run x (a ++ b) w = run x b (run x a w) := by
  induction a generalizing w with
  | nil => rfl
  | cons _ _ ih => exact ih _

theorem factor_block (x : ι → ℚ) (is : List ι) (a z m s : ℚ) :
    (run x (factors is) ⟨a,z,m,s⟩).seed = z ∧
    (run x (factors is) ⟨a,z,m,s⟩).term = m * word x is ∧
    (run x (factors is) ⟨a,z,m,s⟩).total = s := by
  induction is generalizing a z m s with
  | nil => simp [factors, word, run]
  | cons i is ih =>
    simp only [factors, List.cons_append, List.nil_append, run, readTap, push, word]
    obtain ⟨h₁,h₂,h₃⟩ := ih s z (x i * m) s
    exact ⟨h₁,h₂.trans (by ring),h₃⟩

theorem compile_total (x : ι → ℚ) (p : Poly ι) (a z m s : ℚ) :
    (run x (compile p) ⟨a,z,m,s⟩).total = s + z * value x p := by
  induction p generalizing a z m s with
  | nil => simp [compile, run, value]
  | cons h p ih =>
    obtain ⟨c,is⟩ := h
    rw [compile]
    simp only [run_append, run, readTap, push, value]
    rw [ih]
    obtain ⟨h₁,h₂,h₃⟩ := factor_block x is s z (c*z) s
    rw [h₁,h₂,h₃]
    ring

theorem fiber (x : ι → ℚ) (p : Poly ι) (z : ℚ) (ys : List ℚ) :
    kernelRows x p z ys ↔
      ys = trajectory x (compile p) ⟨0,z,0,0⟩ ∧ z * value x p = 0 := by
  simpa [kernelRows, compile_total] using rows_iff x (compile p) ⟨0,z,0,0⟩ ys

theorem zero_iff_unique_normalized_lift (x : ι → ℚ) (p : Poly ι) :
    value x p = 0 ↔ ∃! ys, kernelRows x p 1 ys := by
  constructor
  · intro h
    refine ⟨trajectory x (compile p) ⟨0,1,0,0⟩, (fiber ..).mpr ⟨rfl, by simp [h]⟩, ?_⟩
    intro ys hys
    exact ((fiber ..).mp hys).1
  · rintro ⟨ys, h, _⟩
    simpa using ((fiber ..).mp h).2


/-- A window of four consecutive right coordinates. -/
def win (u : ℕ → ℚ) (k : ℕ) : Window := ⟨u k, u (k+1), u (k+2), u (k+3)⟩

def shift (u : ℕ → ℚ) : ℕ → ℚ := fun k => u (k+1)

def localRows (x : ι → ℚ) : List (Tap ι) → (ℕ → ℚ) → Prop
  | [], u => u 3 = 0
  | t :: ts, u => u 4 = readTap x (win u 0) t ∧ localRows x ts (shift u)

theorem exists_localRows (x : ι → ℚ) (ts : List (Tap ι)) (w : Window) :
    (∃ u, win u 0 = w ∧ localRows x ts u) ↔ (run x ts w).total = 0 := by
  induction ts generalizing w with
  | nil =>
    constructor
    · rintro ⟨u,rfl,h⟩
      exact h
    · intro h
      exact ⟨fun | 0 => w.oldest | 1 => w.seed | 2 => w.term | _ => w.total,
        by cases w; rfl, h⟩
  | cons t ts ih =>
    constructor
    · rintro ⟨u,rfl,hu,hs⟩
      apply (ih _).mp
      exact ⟨shift u, by rw [← hu]; rfl, hs⟩
    · intro h
      obtain ⟨v,hv,hs⟩ := (ih _).mpr h
      let u : ℕ → ℚ := fun | 0 => w.oldest | k+1 => v k
      have hwin : win u 0 = w := by
        cases w
        exact Window.ext (by rfl) (congrArg Window.oldest hv)
          (congrArg Window.seed hv) (congrArg Window.term hv)
      refine ⟨u,hwin,?_,hs⟩
      rw [hwin]
      exact congrArg Window.total hv

theorem localRows_iff (x : ι → ℚ) (ts : List (Tap ι)) (u : ℕ → ℚ) :
    localRows x ts u ↔
      (∀ k (hk : k < ts.length), u (k+4) = readTap x (win u k) ts[k]) ∧
      u (ts.length+3) = 0 := by
  induction ts generalizing u with
  | nil => simp [localRows]
  | cons t ts ih =>
    rw [localRows, ih]
    constructor
    · rintro ⟨h,hs,he⟩
      refine ⟨?_, he⟩
      intro k hk
      cases k with
      | zero => exact h
      | succ k => exact hs k (by simpa using hk)
    · rintro ⟨h,he⟩
      exact ⟨h 0 (by simp),fun k hk => h (k+1) (by simpa using hk),he⟩

def lagFour (t : Tap ι) : ℚ := match t with
  | .load c => c
  | .add => 1
  | _ => 0

def lagThree (x : ι → ℚ) (t : Tap ι) : ℚ := match t with
  | .copy | .add => 1
  | .scale i => x i
  | _ => 0

theorem tap_linear (x : ι → ℚ) (w : Window) (t : Tap ι) :
    readTap x w t = lagFour t * w.oldest + lagThree x t * w.seed := by
  cases t <;> simp [readTap,lagFour,lagThree]

/-- The row equations of a square affine pencil with an explicit zero padding
coordinate. A pivot row numbered k+3 uses columns k, k+1 and k+4. -/
def bandKernel (x : ι → ℚ) (ts : List (Tap ι)) (u : ℕ → ℚ) : Prop :=
  u 0 = 0 ∧ u 2 = 0 ∧ u 3 = 0 ∧
  (∀ k (hk : k < ts.length),
    u (k+4) - lagFour ts[k] * u k - lagThree x ts[k] * u (k+1) = 0) ∧
  u (ts.length + 3) = 0

theorem band_realization (x : ι → ℚ) (p : Poly ι) (z : ℚ) :
    (∃ u, u 1 = z ∧ bandKernel x (compile p) u) ↔ z * value x p = 0 := by
  have char := exists_localRows x (compile p) (⟨0,z,0,0⟩ : Window)
  rw [compile_total, zero_add] at char
  rw [← char]
  constructor
  · rintro ⟨u,hz,h₀,h₂,h₃,hr,he⟩
    refine ⟨u,by simp [win,h₀,hz,h₂,h₃], (localRows_iff ..).mpr ⟨?_,he⟩⟩
    intro k hk
    rw [tap_linear]
    dsimp [win]
    linarith only [hr k hk]
  · rintro ⟨u,hw,hs⟩
    obtain ⟨hr,he⟩ := (localRows_iff ..).mp hs
    refine ⟨u,congrArg Window.seed hw,congrArg Window.oldest hw,
      congrArg Window.term hw,congrArg Window.total hw,?_,he⟩
    intro k hk
    have hh := hr k hk
    rw [tap_linear] at hh
    dsimp [win] at hh
    linarith only [hh]


def unitEntry (k j : ℕ) : ℚ := if k = j then 1 else 0

/-- Matrix entries. The finite square matrix has order `ts.length + 4`. -/
def entry (x : ι → ℚ) (ts : List (Tap ι)) (r j : ℕ) : ℚ :=
  if r = 0 then unitEntry 0 j else if r = 1 then unitEntry 2 j else
  if r = 2 then unitEntry 3 j else
  if h : r-3 < ts.length then
    unitEntry (r+1) j - lagFour ts[r-3] * unitEntry (r-3) j -
      lagThree x ts[r-3] * unitEntry (r-2) j
  else unitEntry (ts.length+3) j

theorem four_diagonals (x : ι → ℚ) (ts : List (Tap ι)) {r j : ℕ}
    (hr : r < ts.length + 4) (hn : entry x ts r j ≠ 0) :
    j = r ∨ j = r+1 ∨ j+2 = r ∨ j+3 = r := by
  by_contra! bad
  unfold entry at hn
  split at hn <;> rename_i h₀
  · simp [unitEntry,show 0 ≠ j by omega] at hn
  split at hn <;> rename_i h₁
  · simp [unitEntry,show 2 ≠ j by omega] at hn
  split at hn <;> rename_i h₂
  · simp [unitEntry,show 3 ≠ j by omega] at hn
  split at hn <;> rename_i h₃
  · simp [unitEntry,show r+1 ≠ j by omega,show r-3 ≠ j by omega,show r-2 ≠ j by omega] at hn
  · simp [unitEntry,show ts.length+3 ≠ j by omega] at hn

def dot (n : ℕ) (row u : ℕ → ℚ) : ℚ := ∑ j ∈ Finset.range n, row j * u j

private theorem dot_unit (u : ℕ → ℚ) {k n : ℕ} (h : k < n) :
    dot n (unitEntry k) u = u k := by
  simp [dot,unitEntry,ite_mul,Finset.mem_range.mpr h]

private theorem dot_pivot (u : ℕ → ℚ) (a b : ℚ) {k l m n : ℕ}
    (hk : k < n) (hl : l < n) (hm : m < n) :
    dot n (fun j => unitEntry k j - a * unitEntry l j - b * unitEntry m j) u =
      u k - a*u l - b*u m := by
  simp only [dot,sub_mul,mul_assoc,Finset.sum_sub_distrib,← Finset.mul_sum]
  change dot n (unitEntry k) u - a * dot n (unitEntry l) u -
    b * dot n (unitEntry m) u = _
  rw [dot_unit u hk,dot_unit u hl,dot_unit u hm]

theorem matrix_kernel_iff (x : ι → ℚ) (ts : List (Tap ι)) (u : ℕ → ℚ) :
    (∀ r < ts.length+4, dot (ts.length+4) (entry x ts r) u = 0) ↔ bandKernel x ts u := by
  let n := ts.length + 4
  have first : dot n (entry x ts 0) u = u 0 := dot_unit u (k := 0) (n := n) (by dsimp [n]; omega)
  have second : dot n (entry x ts 1) u = u 2 := dot_unit u (k := 2) (n := n) (by dsimp [n]; omega)
  have third : dot n (entry x ts 2) u = u 3 := dot_unit u (k := 3) (n := n) (by dsimp [n]; omega)
  have last : dot n (entry x ts (ts.length+3)) u = u (ts.length+3) := by
    have eqrow : entry x ts (ts.length+3) = unitEntry (ts.length+3) := by
      funext j
      simp [entry]
    rw [eqrow, dot_unit u (by dsimp [n]; omega)]
  have pivot (k : ℕ) (hk : k < ts.length) :
      dot n (entry x ts (k+3)) u = u (k+4) - lagFour ts[k]*u k - lagThree x ts[k]*u (k+1) := by
    have eqrow : entry x ts (k+3) = (fun j => unitEntry (k+4) j - lagFour ts[k] * unitEntry k j - lagThree x ts[k] * unitEntry (k+1) j) := by
      funext j
      simp [entry,hk]
    rw [eqrow]
    exact
      (dot_pivot u (lagFour ts[k]) (lagThree x ts[k]) (k := k+4) (l := k) (m := k+1)
        (n := n) (by dsimp [n]; omega) (by dsimp [n]; omega) (by dsimp [n]; omega))
  constructor
  · intro h
    exact ⟨first ▸ h 0 (by omega),second ▸ h 1 (by omega),third ▸ h 2 (by omega),
      fun k hk => pivot k hk ▸ h (k+3) (by omega),last ▸ h _ (by omega)⟩
  · rintro ⟨h₀,h₁,h₂,hp,he⟩ r hr
    change dot n (entry x ts r) u = 0
    rcases r with _ | r
    · exact first.trans h₀
    rcases r with _ | r
    · exact second.trans h₁
    rcases r with _ | k
    · exact third.trans h₂
    by_cases hk : k < ts.length
    · exact (pivot k hk).trans (hp k hk)
    · have hl : k = ts.length := by omega
      subst k
      exact last.trans he

theorem polynomial_iff_matrix (x : ι → ℚ) (p : Poly ι) :
    value x p = 0 ↔ ∃ u : ℕ → ℚ, u 1 = 1 ∧ ∀ r < (compile p).length+4,
      dot ((compile p).length+4) (entry x (compile p) r) u = 0 := by
  simp only [matrix_kernel_iff]
  simpa using (band_realization x p 1).symm


theorem zero_seed (x : ι → ℚ) (ts : List (Tap ι)) (u : ℕ → ℚ)
    (h : bandKernel x ts u) (hz : u 1 = 0) : ∀ j < ts.length+4, u j = 0 := by
  obtain ⟨h₀,h₂,h₃,hp,_⟩ := h
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro hj
    match j with
    | 0 => exact h₀
    | 1 => exact hz
    | 2 => exact h₂
    | 3 => exact h₃
    | k+4 =>
      have row := hp k (by omega)
      rw [ih k (by omega) (by omega), ih (k+1) (by omega) (by omega)] at row
      simpa using row

/-- A specialized finite pencil is singular exactly at a zero of the input polynomial. -/
theorem singular_iff (x : ι → ℚ) (p : Poly ι) :
    (∃ u : ℕ → ℚ, (∃ j < (compile p).length+4, u j ≠ 0) ∧
      ∀ r < (compile p).length+4, dot ((compile p).length+4) (entry x (compile p) r) u = 0)
      ↔ value x p = 0 := by
  constructor
  · rintro ⟨u,⟨j,hj,hne⟩,hr⟩
    have hb := (matrix_kernel_iff ..).mp hr
    have hz : u 1 ≠ 0 := fun h => hne (zero_seed x _ u hb h j hj)
    exact (mul_eq_zero.mp ((band_realization x p (u 1)).mp ⟨u,rfl,hb⟩)).resolve_left hz
  · intro h
    obtain ⟨u,h₁,hu⟩ := (polynomial_iff_matrix x p).mp h
    exact ⟨u,⟨1,by omega,by simp [h₁]⟩,hu⟩

end SparseBandPencil
