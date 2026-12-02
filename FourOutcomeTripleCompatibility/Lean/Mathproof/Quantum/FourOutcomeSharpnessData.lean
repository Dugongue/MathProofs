import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.ConjTranspose

/-!
# Sharpness witness for three four-outcome measurements

The dimension-eight Hadamard–Clifford witness is due to Sébastien Designolle and
Máté Farkas, arXiv:2609.20728, Theorem 7 and equation (14). We check its
Gaussian-integer matrices after scaling by four, then derive the trace bound.
-/

set_option maxRecDepth 12000
set_option maxHeartbeats 3000000

open Matrix
open scoped BigOperators Matrix 

namespace FourOutcomeTriple.Sharpness

abbrev Outcome := Fin 4 × Fin 4 × Fin 4

def pick (x : Fin 3) (o : Outcome) : Fin 4 :=
  if x = 0 then o.1 else if x = 1 then o.2.1 else o.2.2

private def had (a b : Fin 4) : GaussianInt :=
  !![1, 1, 1, 1; 1, -1, 1, -1; 1, 1, -1, -1; 1, -1, -1, 1] a b

private def qi : GaussianInt := ⟨0, 1⟩

private def cliff (a : Fin 4) : Matrix (Fin 2) (Fin 2) GaussianInt :=
  if a = 0 then 1 else if a = 1 then !![0, qi; qi, 0]
  else if a = 2 then !![0, -1; 1, 0] else !![qi, 0; 0, -qi]

private def mode (i : Fin 8) : Fin 4 := ⟨i.val / 2, by omega⟩

private def spin (i : Fin 8) : Fin 2 := ⟨i.val % 2, by omega⟩

private abbrev Small := Matrix (Fin 2) (Fin 2) GaussianInt

private def frame (x : Fin 3) (a : Fin 4) : Matrix (Fin 8) (Fin 2) GaussianInt :=
  fun i j =>
    if x = 0 then if mode i = a ∧ spin i = j then 2 else 0
    else
      let h := had (mode i) a
      if x = 1 then h * (if spin i = j then 1 else 0)
      else h * cliff (mode i) (spin i) j

def intP (x : Fin 3) (a : Fin 4) : Matrix (Fin 8) (Fin 8) GaussianInt :=
  frame x a * (frame x a)ᴴ

def intS (o : Outcome) : Matrix (Fin 8) (Fin 8) GaussianInt :=
  intP 0 o.1 + intP 1 o.2.1 + intP 2 o.2.2

private def finiteGaussEq {ι : Type} [Fintype ι] (f g : ι → GaussianInt) :
    Decidable (∀ i, f i = g i) :=
  @Fintype.decidableForallFintype ι _ (fun _ => instDecidableEqZsqrtd _ _) _

private def gram (x : Fin 3) (a : Fin 4) (y : Fin 3) (b : Fin 4) : Small :=
  (frame x a)ᴴ * frame y b

private def diagGram (x : Fin 3) (a : Fin 4) : Small := gram x a x a

private lemma diagGram_four (x : Fin 3) (a : Fin 4) : diagGram x a = 4 := by
  apply Matrix.ext
  intro i j
  fin_cases x <;> fin_cases a <;> fin_cases i <;> fin_cases j <;> decide +kernel

lemma intP_hermitian (x : Fin 3) (a : Fin 4) : (intP x a)ᴴ = intP x a := by
  simp [intP]

lemma intP_sum (x : Fin 3) : ∑ a, intP x a = 4 := by
  apply Matrix.ext
  intro i j
  fin_cases x <;> fin_cases i <;> fin_cases j <;> decide +kernel

private lemma middle_nat {n : ℕ} (k : ℕ)
    (P : Matrix (Fin 8) (Fin n) GaussianInt) (Q : Matrix (Fin n) (Fin 8) GaussianInt) :
    P * (k : Matrix (Fin n) (Fin n) GaussianInt) * Q =
      (k : Matrix (Fin 8) (Fin 8) GaussianInt) * (P * Q) := by
  have hn (m : ℕ) : (k : Matrix (Fin m) (Fin m) GaussianInt) =
      (k : GaussianInt) • (1 : Matrix (Fin m) (Fin m) GaussianInt) := by
    rw [Matrix.smul_one_eq_diagonal]
    rfl
  calc
    _ = (k : GaussianInt) • (P * Q) := by
      rw [hn n, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one]
    _ = _ := by rw [hn 8, Matrix.smul_mul, Matrix.one_mul]

lemma intP_sq (x : Fin 3) (a : Fin 4) : intP x a ^ 2 = 4 * intP x a := by
  rw [pow_two]
  calc
    _ = frame x a * diagGram x a * (frame x a)ᴴ := by
      simp only [intP, diagGram, gram, Matrix.mul_assoc]
    _ = _ := by
      rw [diagGram_four]
      exact middle_nat 4 _ _

lemma intP_trace (x : Fin 3) (a : Fin 4) : (intP x a).trace = 8 := by
  rw [intP, Matrix.trace_mul_comm]
  change (diagGram x a).trace = 8
  rw [diagGram_four]
  decide

private def gramPair (x : Fin 3) (a : Fin 4) (y : Fin 3) (b : Fin 4) : Small :=
  if x = y then 4 else gram x a y b * gram y b x a

private lemma gramPair_four (x y : Fin 3) (a b : Fin 4) : gramPair x a y b = 4 := by
  apply Matrix.ext
  intro i j
  fin_cases x <;> fin_cases y <;> fin_cases a <;> fin_cases b <;> fin_cases i <;>
    fin_cases j <;> decide +kernel

private lemma intP_pair {x y : Fin 3} (hxy : x ≠ y) (a b : Fin 4) :
    intP x a * intP y b * intP x a = 4 * intP x a := by
  calc
    _ = frame x a * (gram x a y b * gram y b x a) * (frame x a)ᴴ := by
      simp only [intP, gram, Matrix.mul_assoc]
    _ = _ := by
      have h := gramPair_four x y a b
      rw [gramPair, if_neg hxy] at h
      rw [h]
      exact middle_nat 4 _ _

private def gramTriple (x : Fin 3) (a : Fin 4) (y : Fin 3) (b : Fin 4)
    (z : Fin 3) (c : Fin 4) : Small :=
  gram x a y b * gram y b z c * gram z c x a +
    gram x a z c * gram z c y b * gram y b x a

private lemma gramTriple_zero (a b c : Fin 4) : gramTriple 0 a 1 b 2 c = 8 := by
  apply Matrix.ext
  intro i j
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases i <;> fin_cases j <;> decide +kernel

private lemma gramTriple_one (a b c : Fin 4) : gramTriple 1 a 2 b 0 c = 8 := by
  apply Matrix.ext
  intro i j
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases i <;> fin_cases j <;> decide +kernel

private lemma gramTriple_two (a b c : Fin 4) : gramTriple 2 a 0 b 1 c = 8 := by
  apply Matrix.ext
  intro i j
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases i <;> fin_cases j <;> decide +kernel

private lemma intP_triple {x y z : Fin 3} {a b c : Fin 4}
    (h : gramTriple x a y b z c = 8) :
    intP x a * intP y b * intP z c * intP x a +
    intP x a * intP z c * intP y b * intP x a = 8 * intP x a := by
  calc
    _ = frame x a * gramTriple x a y b z c * (frame x a)ᴴ := by
      simp only [intP, gramTriple, gram, Matrix.mul_add, Matrix.add_mul, Matrix.mul_assoc]
    _ = _ := by rw [h]; exact middle_nat 8 _ _

def quartic {R : Type*} [Ring R] (T : R) : R :=
  (((T - 12) * T + 36) * T - 24) * T

private lemma quartic_of_relations {R : Type*} [Ring R] (p q r : R)
    (hpp : p*p = 4*p) (hqq : q*q = 4*q) (hrr : r*r = 4*r)
    (hpqp : p*q*p = 4*p) (hprp : p*r*p = 4*p)
    (hqpq : q*p*q = 4*q) (hqrq : q*r*q = 4*q)
    (hrpr : r*p*r = 4*r) (hrqr : r*q*r = 4*r)
    (hp : p*q*r*p + p*r*q*p = 8*p)
    (hq : q*r*p*q + q*p*r*q = 8*q)
    (hr : r*p*q*r + r*q*p*r = 8*r) :
    quartic (p+q+r) = 0 := by
  let T := p+q+r
  let B := p*q+p*r+q*p+q*r+r*p+r*q
  let C := p*q*r+p*r*q+q*p*r+q*r*p+r*p*q+r*q*p
  have h2 : T*T = 4*T+B := by
    calc
      _ = p*p+q*q+r*r+B := by dsimp [T,B]; noncomm_ring
      _ = _ := by rw [hpp,hqq,hrr]; dsimp [T]; noncomm_ring
  have hB : B*T = 8*T+4*B+C := by
    calc
      _ = (p*q*p+p*r*p+q*p*q+q*r*q+r*p*r+r*q*r) +
          (p*(q*q)+p*(r*r)+q*(p*p)+q*(r*r)+r*(p*p)+r*(q*q)) + C := by
        dsimp [T,B,C]; noncomm_ring
      _ = _ := by rw [hpqp,hprp,hqpq,hqrq,hrpr,hrqr,hqq,hrr,hpp]; dsimp [T,B]; noncomm_ring
  have hC : C*T = 8*T+4*B+4*C := by
    calc
      _ = (p*q*r*p+p*r*q*p) + (q*r*p*q+q*p*r*q) + (r*p*q*r+r*q*p*r) +
          (p*(q*r*q)+p*(r*q*r)+q*(p*r*p)+q*(r*p*r)+r*(p*q*p)+r*(q*p*q)) +
          (p*q*(r*r)+p*r*(q*q)+q*p*(r*r)+q*r*(p*p)+r*p*(q*q)+r*q*(p*p)) := by
        dsimp [T,C]; noncomm_ring
      _ = _ := by
        rw [hp,hq,hr,hqrq,hrqr,hprp,hrpr,hpqp,hqpq,hrr,hqq,hpp]
        dsimp [T,B,C]; noncomm_ring
  have h3 : (T*T)*T = 24*T+8*B+C := by
    calc
      _ = 4*(T*T)+B*T := by
        conv_lhs => rw [h2]
        noncomm_ring
      _ = _ := by rw [h2,hB]; noncomm_ring
  have h4 : ((T*T)*T)*T = 168*T+60*B+12*C := by
    calc
      _ = 24*(T*T)+8*(B*T)+C*T := by rw [h3]; noncomm_ring
      _ = _ := by rw [h2,hB,hC]; noncomm_ring
  change quartic T = 0
  calc
    _ = ((T*T)*T)*T-12*((T*T)*T)+36*(T*T)-24*T := by unfold quartic; noncomm_ring
    _ = _ := by rw [h4,h3,h2]; noncomm_ring

lemma intS_quartic (o : Outcome) : quartic (intS o) = 0 := by
  unfold intS
  apply quartic_of_relations
  · simpa only [pow_two] using intP_sq 0 o.1
  · simpa only [pow_two] using intP_sq 1 o.2.1
  · simpa only [pow_two] using intP_sq 2 o.2.2
  · exact intP_pair (by decide : (0 : Fin 3) ≠ 1) _ _
  · exact intP_pair (by decide : (0 : Fin 3) ≠ 2) _ _
  · exact intP_pair (by decide : (1 : Fin 3) ≠ 0) _ _
  · exact intP_pair (by decide : (1 : Fin 3) ≠ 2) _ _
  · exact intP_pair (by decide : (2 : Fin 3) ≠ 0) _ _
  · exact intP_pair (by decide : (2 : Fin 3) ≠ 1) _ _
  · exact intP_triple (gramTriple_zero _ _ _)
  · exact intP_triple (gramTriple_one _ _ _)
  · exact intP_triple (gramTriple_two _ _ _)

#print axioms intS_quartic

end FourOutcomeTriple.Sharpness

#print axioms FourOutcomeTriple.Sharpness.intP_trace
#print axioms FourOutcomeTriple.Sharpness.intP_sum
#print axioms FourOutcomeTriple.Sharpness.intP_hermitian
#print axioms FourOutcomeTriple.Sharpness.intP_sq
