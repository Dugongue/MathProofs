import Mathlib.Algebra.DualNumber
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace ManinPostPaper.DualFrame

abbrev V := ℤ × ℤ

def cube (x y z : V) : ℤ :=
  x.1 * y.1 * z.2 + x.1 * y.2 * z.1 + x.2 * y.1 * z.1

def basis (i : Bool) : V := if i then (0, 1) else (1, 0)

def expand (p h v : V) : V :=
  (p.1 * v.1 + h.1 * v.2, p.2 * v.1 + h.2 * v.2)

@[simp] theorem expand_basis (p h : V) (i : Bool) :
    expand p h (basis i) = if i then h else p := by
  cases i <;> ext <;> simp [expand, basis]

theorem cube_rotate (x y z : V) : cube x y z = cube y z x := by
  unfold cube
  ring

def GoodFrame (p₁ h₁ p₂ h₂ p₃ h₃ : V) : Prop :=
  ∀ i j k : Bool,
    cube (expand p₁ h₁ (basis i)) (expand p₂ h₂ (basis j))
      (expand p₃ h₃ (basis k)) = cube (basis i) (basis j) (basis k)

theorem frame_expand {p₁ h₁ p₂ h₂ p₃ h₃ : V}
    (hf : GoodFrame p₁ h₁ p₂ h₂ p₃ h₃) (x y z : V) :
    cube (expand p₁ h₁ x) (expand p₂ h₂ y) (expand p₃ h₃ z) = cube x y z := by
  have h000 := hf false false false
  have h001 := hf false false true
  have h010 := hf false true false
  have h011 := hf false true true
  have h100 := hf true false false
  have h101 := hf true false true
  have h110 := hf true true false
  have h111 := hf true true true
  simp [basis, cube, expand] at h000 h001 h010 h011 h100 h101 h110 h111
  unfold expand
  simp only [cube]
  linear_combination
    (x.1 * y.1 * z.1) * h000 + (x.1 * y.1 * z.2) * h001 +
    (x.1 * y.2 * z.1) * h010 + (x.1 * y.2 * z.2) * h011 +
    (x.2 * y.1 * z.1) * h100 + (x.2 * y.1 * z.2) * h101 +
    (x.2 * y.2 * z.1) * h110 + (x.2 * y.2 * z.2) * h111

def read (p q r v : V) : V := (cube v q r, cube v p r)

-- An integral left inverse for a square frame also reconstructs every vector.
private theorem reconstruct (p h u w v : V)
    (h₁ : p.1*u.1 + p.2*u.2 = 1) (h₂ : h.1*u.1 + h.2*u.2 = 0)
    (h₃ : p.1*w.1 + p.2*w.2 = 0) (h₄ : h.1*w.1 + h.2*w.2 = 1) :
    expand p h (u.1*v.1+u.2*v.2,w.1*v.1+w.2*v.2) = v := by
  let d := p.1*h.2-p.2*h.1
  have hu₁ : d*u.1 = h.2 := by
    dsimp [d]
    linear_combination h.2*h₁ - p.2*h₂
  have hu₂ : d*u.2 = -h.1 := by
    dsimp [d]
    linear_combination p.1*h₂ - h.1*h₁
  have hw₁ : d*w.1 = -p.2 := by
    dsimp [d]
    linear_combination h.2*h₃ - p.2*h₄
  have hw₂ : d*w.2 = p.1 := by
    dsimp [d]
    linear_combination p.1*h₄ - h.1*h₃
  have hd : d ≠ 0 := by
    intro hn
    simp [hn] at hw₁ hw₂
    simp [hw₁, hw₂.symm] at h₁
  apply Prod.ext
  · apply mul_left_cancel₀ hd
    simp only [expand]
    dsimp [d] at *
    linear_combination p.1*v.1*hu₁ + p.1*v.2*hu₂ + h.1*v.1*hw₁ + h.1*v.2*hw₂
  · apply mul_left_cancel₀ hd
    simp only [expand]
    dsimp [d] at *
    linear_combination p.2*v.1*hu₁ + p.2*v.2*hu₂ + h.2*v.1*hw₁ + h.2*v.2*hw₂

def covector (y z : V) : V :=
  (y.1*z.2+y.2*z.1, y.1*z.1)

theorem cube_covector (x y z : V) :
    cube x y z = x.1*(covector y z).1+x.2*(covector y z).2 := by
  unfold cube covector
  ring

theorem reconstruct_first {p₁ h₁ p₂ h₂ p₃ h₃ : V}
    (hf : GoodFrame p₁ h₁ p₂ h₂ p₃ h₃) (v : V) :
    expand p₁ h₁ (read p₂ h₂ p₃ v) = v := by
  have h00 := hf false true false
  have h01 := hf true true false
  have h10 := hf false false false
  have h11 := hf true false false
  simp [basis, expand, cube_covector, covector] at h00 h01 h10 h11
  have q := reconstruct p₁ h₁ (covector h₂ p₃) (covector p₂ p₃)
    (v.1, v.2) h00 h01 h10 h11
  change expand p₁ h₁ (cube v h₂ p₃, cube v p₂ p₃) = v
  simpa only [cube_covector, mul_comm] using q


theorem frame_rotate {p₁ h₁ p₂ h₂ p₃ h₃ : V} (hf : GoodFrame p₁ h₁ p₂ h₂ p₃ h₃) :
    GoodFrame p₂ h₂ p₃ h₃ p₁ h₁ := by
  intro i j k
  have h := hf k i j
  rw [cube_rotate (expand p₁ h₁ (basis k)), cube_rotate (basis k)] at h
  exact h

theorem cube_read {p₁ h₁ p₂ h₂ p₃ h₃ : V} (hf : GoodFrame p₁ h₁ p₂ h₂ p₃ h₃)
    (x y z : V) :
    cube (read p₂ h₂ p₃ x) (read p₃ h₃ p₁ y) (read p₁ h₁ p₂ z) = cube x y z := by
  have h := frame_expand hf (read p₂ h₂ p₃ x) (read p₃ h₃ p₁ y) (read p₁ h₁ p₂ z)
  rw [reconstruct_first hf, reconstruct_first (frame_rotate hf),
    reconstruct_first (frame_rotate (frame_rotate hf))] at h
  exact h.symm

theorem read_basis_value {p₁ h₁ p₂ h₂ p₃ h₃ : V}
    (hf : GoodFrame p₁ h₁ p₂ h₂ p₃ h₃) (i : Bool) :
    read p₂ h₂ p₃ (if i then h₁ else p₁) = basis i := by
  have h0 := hf i true false
  have h1 := hf i false false
  exact Prod.ext (by cases i <;> simpa [read, basis, cube, expand] using h0)
    (by cases i <;> simpa [read, basis, cube, expand] using h1)

-- All original edge equations, on any number of vertices, survive one normalization.
theorem feasible_iff_pinned {L M R : Type*} (edge : L → M → R → Bool → Prop)
    (pins : Bool → L) (pinm : Bool → M) (pinr : Bool → R)
    (frames : ∀ i j k, edge (pins i) (pinm j) (pinr k) ((i && !j && !k) ||
      (!i && j && !k) || (!i && !j && k))) :
    (∃ l : L → V, ∃ m : M → V, ∃ r : R → V,
      ∀ i j k b, edge i j k b → cube (l i) (m j) (r k) = (if b then 1 else 0)) ↔
    (∃ l : L → V, ∃ m : M → V, ∃ r : R → V,
      (∀ b, l (pins b) = basis b) ∧ (∀ b, m (pinm b) = basis b) ∧
      (∀ b, r (pinr b) = basis b) ∧
      ∀ i j k b, edge i j k b → cube (l i) (m j) (r k) = (if b then 1 else 0)) := by
  constructor
  · rintro ⟨l, m, r, hlmr⟩
    have hf : GoodFrame (l (pins false)) (l (pins true)) (m (pinm false))
        (m (pinm true)) (r (pinr false)) (r (pinr true)) := by
      intro i j k
      have h := hlmr _ _ _ _ (frames i j k)
      cases i <;> cases j <;> cases k <;> simpa [basis, cube, expand] using h
    refine ⟨read (m (pinm false)) (m (pinm true)) (r (pinr false)) ∘ l,
      read (r (pinr false)) (r (pinr true)) (l (pins false)) ∘ m,
      read (l (pins false)) (l (pins true)) (m (pinm false)) ∘ r, ?_, ?_, ?_, ?_⟩
    · intro b
      cases b <;> first | exact read_basis_value hf false | exact read_basis_value hf true
    · intro b
      cases b <;> first | exact read_basis_value (frame_rotate hf) false | exact read_basis_value (frame_rotate hf) true
    · intro b
      cases b <;> first | exact read_basis_value (frame_rotate (frame_rotate hf)) false | exact read_basis_value (frame_rotate (frame_rotate hf)) true
    · intro i j k b h
      exact (cube_read hf (l i) (m j) (r k)).trans (hlmr i j k b h)
  · rintro ⟨l, m, r, _, _, _, h⟩
    exact ⟨l, m, r, h⟩

-- These are the two bit-labelled probes used in the transition between blocks.
theorem frame_probe_iff (v : V) (i : Bool) :
    cube v (basis true) (basis false) = (if i then 0 else 1) ∧
    cube v (basis false) (basis false) = (if i then 1 else 0) ↔ v = basis i := by
  constructor
  · rintro ⟨h₀, h₁⟩
    exact Prod.ext (by cases i <;> simpa [cube, basis] using h₀)
      (by cases i <;> simpa [cube, basis] using h₁)
  · rintro rfl
    cases i <;> simp [cube, basis]

-- Each equality link has a fresh middle vertex in a different part.
theorem link_iff (x y : V) (hx : x.2 = 1) (hy : y.2 = 1) :
    (∃ v : V, cube v (basis false) (basis false) = 1 ∧
      cube x v (basis false) = 0 ∧ cube y v (basis false) = 0) ↔ x = y := by
  constructor
  · rintro ⟨v, hv, hₓ, hᵧ⟩
    simp [cube, basis] at hv
    apply Prod.ext
    · simp [cube, basis, hv, hx, hy] at hₓ hᵧ
      omega
    · exact hx.trans hy.symm
  · rintro rfl
    exact ⟨(-x.1, 1), by simp [cube, basis, hx]⟩

def asDual (x : V) : DualNumber ℤ := (x.1, x.2)

def dualMul (x y : DualNumber ℤ) : DualNumber ℤ :=
  (TrivSqZeroExt.mul (R := ℤ) (M := ℤ)).mul x y

theorem cube_eq_dualCoefficient (x y z : V) :
    cube x y z = TrivSqZeroExt.snd (dualMul (dualMul (asDual x) (asDual y)) (asDual z)) := by
  change cube x y z = (x.1*y.1)*z.2 + (x.1*y.2 + x.2*y.1)*z.1
  unfold cube
  ring

theorem synchronized_frames (f : ℕ → Fin 3 → Bool → V)
    (start : ∀ i b, f 0 i b = basis b)
    (step : ∀ t i b,
      cube (f (t+1) i b) (f t (i+1) true) (f t (i+2) false) =
        (if b then 0 else 1) ∧
      cube (f (t+1) i b) (f t (i+1) false) (f t (i+2) false) =
        (if b then 1 else 0)) :
    ∀ t i b, f t i b = basis b := by
  intro t
  induction t with
  | zero => exact start
  | succ t ih =>
      intro i b
      apply (frame_probe_iff _ _).mp
      simpa only [ih] using step t i b

theorem synchronized_copies (v : ℕ → V)
    (height : ∀ t, (v t).2 = 1)
    (links : ∀ t, ∃ w : V, cube w (basis false) (basis false) = 1 ∧
      cube (v t) w (basis false) = 0 ∧ cube (v (t+1)) w (basis false) = 0) :
    ∀ t, v t = v 0 := by
  intro t
  induction t with
  | zero => rfl
  | succ t ih =>
      exact ((link_iff _ _ (height t) (height (t+1))).mp (links t)).symm.trans ih

#print axioms cube_eq_dualCoefficient
#print axioms synchronized_frames
#print axioms synchronized_copies

#print axioms frame_expand
#print axioms reconstruct_first
#print axioms feasible_iff_pinned
#print axioms frame_probe_iff
#print axioms link_iff

end ManinPostPaper.DualFrame








