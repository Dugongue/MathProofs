import Mathproof.ProbeSynthesisFinite
import Mathlib.Logic.Encodable.Pi

/-!
# One sequence of finite tests for every strict placement comparison

Enumerate the finite sums of positive paths and form successive tensor
products. Once a factor certifies a comparison, further factors preserve
it. The integer margin at stage n is fixed in advance. Each strict
comparison eventually passes every test, and no non-strict pair can pass
even once. There is no asserted stopping bound for a negative answer.
-/

namespace UniversalCatalyst

open Finset Filter PathTilt JointCapacity PathUniform

structure Device where
  U : Type
  fin : Fintype U
  ne : Nonempty U
  x : U → ℕ
  y : U → ℕ
  hx : ∀ i, 0 < x i
  hy : ∀ i, 0 < y i

attribute [local instance] Device.fin Device.ne

def tensor (D E : Device) : Device where
  U := D.U × E.U
  fin := inferInstance
  ne := inferInstance
  x := wires D.x E.x
  y := wires D.y E.y
  hx := fun i => Nat.mul_pos (D.hx i.1) (E.hx i.2)
  hy := fun i => Nat.mul_pos (D.hy i.1) (E.hy i.2)

abbrev Profile := Σ n : ℕ, Fin (n+1) → ℕ × ℕ

def asDevice (v : Profile) : Device where
  U := Fin (v.1+1)
  fin := inferInstance
  ne := inferInstance
  x := fun i => (v.2 i).1 + 1
  y := fun i => (v.2 i).2 + 1
  hx := fun _ => Nat.succ_pos _
  hy := fun _ => Nat.succ_pos _

def entry (n : ℕ) : Device :=
  asDevice ((Encodable.decode n : Option Profile).getD ⟨0, fun _ => (0,0)⟩)

def sequence : ℕ → Device
  | 0 => entry 0
  | n+1 => tensor (sequence n) (entry (n+1))

variable {I J : Type} [Fintype I] [Fintype J]

private noncomputable def score (D : Device) (a b : I → ℕ) (p q : ℝ) :=
  ∑ k : D.U, test a b 1 (p * D.x k) (q * D.y k)

private lemma one (a b : I → ℕ) (p q : ℝ) :
    test a b 1 p q = ∑ i, min (p * a i) (q * b i) := by
  unfold test dims
  rw [← Equiv.sum_comp (Fin.consEquiv (fun (_ : Fin (0+1)) => I)), Fintype.sum_prod_type]
  simp [Fin.consEquiv]

private lemma score_eq (D : Device) (a b : I → ℕ) (p q : ℝ) :
    score D a b p q = test (wires a D.x) (wires b D.y) 1 p q := by
  rw [one, Fintype.sum_prod_type, sum_comm]
  simp only [score, one, wires, Nat.cast_mul, ← mul_assoc]
  refine sum_congr rfl fun k _ => sum_congr rfl fun i _ => ?_
  rw [mul_right_comm p, mul_right_comm q]

private lemma left (D E : Device) (a b : I → ℕ) (p q : ℝ) :
    score (tensor D E) a b p q =
      ∑ k : D.U, score E a b (p * D.x k) (q * D.y k) := by
  unfold score
  simp only [tensor, wires, Nat.cast_mul, mul_assoc]
  exact Fintype.sum_prod_type (fun k : D.U × E.U =>
    test a b 1 (p * (D.x k.1 * (E.x k.2 : ℝ))) (q * (D.y k.1 * (E.y k.2 : ℝ))))

private lemma right (D E : Device) (a b : I → ℕ) (p q : ℝ) :
    score (tensor D E) a b p q =
      ∑ k : E.U, score D a b (p * E.x k) (q * E.y k) := by
  rw [left]
  unfold score
  rw [sum_comm]
  refine sum_congr rfl fun k _ => sum_congr rfl fun i _ => ?_
  rw [mul_right_comm p, mul_right_comm q]

private def Pass (a b : I → ℕ) (c d : J → ℕ) (m : ℕ) (D : Device) :=
  ∀ p q : ℝ, 0 < p → 0 < q →
    (m+1 : ℝ) * score D a b p q ≤ m * score D c d p q

private lemma persist (a b : I → ℕ) (c d : J → ℕ) (m k : ℕ)
    (h : Pass a b c d m (entry k)) :
    ∀ n, k ≤ n → Pass a b c d m (sequence n) := by
  intro n hn
  induction n, hn using Nat.le_induction with
  | base =>
    cases k with
    | zero => exact h
    | succ k =>
      intro p q hp hq
      rw [sequence, left, left, mul_sum, mul_sum]
      exact sum_le_sum fun i _ => h _ _
        (mul_pos hp (Nat.cast_pos.mpr ((sequence k).hx i)))
        (mul_pos hq (Nat.cast_pos.mpr ((sequence k).hy i)))
  | succ n hn ih =>
    intro p q hp hq
    rw [sequence, right, right, mul_sum, mul_sum]
    exact sum_le_sum fun i _ => ih _ _
      (mul_pos hp (Nat.cast_pos.mpr ((entry (n+1)).hx i)))
      (mul_pos hq (Nat.cast_pos.mpr ((entry (n+1)).hy i)))

private lemma appears (D : Device) :
    ∃ k, ∀ {L : Type} [Fintype L] (a b : L → ℕ) (p q : ℝ),
      score (entry k) a b p q = score D a b p q := by
  let n := Fintype.card D.U - 1
  have h : Fintype.card D.U = n + 1 := by
    have := Fintype.card_pos (α := D.U)
    unfold n
    omega
  let e := (Fintype.equivFinOfCardEq h).symm
  let v : Profile := ⟨n, fun i => (D.x (e i) - 1, D.y (e i) - 1)⟩
  refine ⟨Encodable.encode v, ?_⟩
  intro L fl a b p q
  rw [entry, Encodable.encodek]
  unfold score
  rw [← Equiv.sum_comp e]
  refine sum_congr rfl fun i _ => ?_
  simp only [Option.getD_some, asDevice, v, Nat.sub_add_cancel (D.hx (e i)),
    Nat.sub_add_cancel (D.hy (e i))]

private lemma relax (a b : I → ℕ) (c d : J → ℕ) {m n : ℕ} (hm : 0 < m) (h : m ≤ n)
    (D : Device) (H : Pass a b c d m D) : Pass a b c d n D := by
  intro p q hp hq
  have pos : 0 ≤ score D a b p q := by
    rw [score_eq, one]
    exact sum_nonneg fun _ _ => le_min (by positivity) (by positivity)
  have mn : (m:ℝ) ≤ n := by exact_mod_cast h
  apply le_of_mul_le_mul_left _ (Nat.cast_pos.mpr hm : 0 < (m:ℝ))
  linarith only [mul_le_mul_of_nonneg_left (H p q hp hq) (Nat.cast_nonneg n : 0 ≤ (n:ℝ)),
    mul_le_mul_of_nonneg_right mn pos]

/-- The same fixed sequence works for every pair of finite sums. -/
theorem universal_sequence :
    ∃ (U : ℕ → Type) (f : ∀ n, Fintype (U n)) (x y : ∀ n, U n → ℕ),
      (∀ n, Nonempty (U n)) ∧ (∀ n k, 0 < x n k) ∧ (∀ n k, 0 < y n k) ∧
      ∀ {I J : Type} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
        (a b : I → ℕ) (c d : J → ℕ), (∀ i, 0 < a i) → (∀ i, 0 < b i) →
        (∀ j, 0 < c j) → (∀ j, 0 < d j) →
      ∀ᶠ n : ℕ in atTop, letI := f n;
        (∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t < price c d t) ↔
        ∀ u : I × U n,
          (n+2) * (∑ v : I × U n, min (wires b (y n) u * wires a (x n) v)
            (wires a (x n) u * wires b (y n) v)) ≤
          (n+1) * (∑ v : J × U n, min (wires b (y n) u * wires c (x n) v)
            (wires a (x n) u * wires d (y n) v)) := by
  refine ⟨fun n => (sequence n).U, fun n => (sequence n).fin, fun n => (sequence n).x,
    fun n => (sequence n).y, fun n => (sequence n).ne, fun n => (sequence n).hx,
    fun n => (sequence n).hy, ?_⟩
  intro I J fi fj ni nj a b c d ha hb hc hd
  have iffpass (n : ℕ) :
      Pass a b c d (n+1) (sequence n) ↔
      ∀ u : I × (sequence n).U,
        (n+2) * (∑ v : I × (sequence n).U,
          min (wires b (sequence n).y u * wires a (sequence n).x v)
            (wires a (sequence n).x u * wires b (sequence n).y v)) ≤
        (n+1) * (∑ v : J × (sequence n).U,
          min (wires b (sequence n).y u * wires c (sequence n).x v)
            (wires a (sequence n).x u * wires d (sequence n).y v)) := by
    have e := PathCertificates.finite_probes
      (wires a (sequence n).x) (wires b (sequence n).y)
      (wires c (sequence n).x) (wires d (sequence n).y)
      (fun _ => Nat.mul_pos (ha _) ((sequence n).hx _))
      (fun _ => Nat.mul_pos (hb _) ((sequence n).hy _)) ((n+1)+1) (n+1)
    simpa only [Pass, score_eq, Nat.cast_add, Nat.cast_one] using e
  let P := ∀ t ∈ Set.Icc (0 : ℝ) 1, price a b t < price c d t
  have back (n : ℕ) (H : Pass a b c d (n+1) (sequence n)) : P := by
    apply (PathCatalysis.strict_iff_catalyst a b c d ha hb hc hd).mpr
    refine ⟨_, (sequence n).fin, (sequence n).ne, (sequence n).x, (sequence n).y, n+1,
      (sequence n).hx, (sequence n).hy, Nat.succ_pos _, ?_⟩
    simpa only [Pass, score_eq] using H
  by_cases h : P
  · obtain ⟨U, fu, nu, x, y, m, hx, hy, hm, H⟩ :=
      (PathCatalysis.strict_iff_catalyst a b c d ha hb hc hd).mp h
    let D : Device := ⟨U, fu, nu, x, y, hx, hy⟩
    obtain ⟨k, hk⟩ := appears D
    have hentry : Pass a b c d m (entry k) := by
      intro p q hp hq
      rw [hk, hk, score_eq, score_eq]
      exact H p q hp hq
    filter_upwards [eventually_ge_atTop k, eventually_ge_atTop m] with n hn hn'
    exact ⟨fun _ => (iffpass n).mp (relax a b c d hm (hn'.trans (Nat.le_succ n)) _
      (persist a b c d m k hentry n hn)), fun _ => h⟩
  · exact Eventually.of_forall fun n =>
      ⟨fun hp => (h hp).elim, fun H => back n ((iffpass n).mpr H)⟩

end UniversalCatalyst
