import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Ring

theorem idempotent_trace_sum_diff_sum_diff : ∃ c0 c1 c2 c3 : ℤ, ∀ (n : ℕ) (P Q : Matrix (Fin n) (Fin n) ℚ),
    P * P = P → Q * Q = Q → Matrix.trace ((P + Q) * (P - Q) * (P + Q) * (P - Q)) = (c0 : ℚ) * Matrix.trace (P) + (c1 : ℚ) * Matrix.trace (Q) + (c2 : ℚ) * Matrix.trace (P * (Q)) + (c3 : ℚ) * Matrix.trace (P * (Q * (P * (Q)))) := by
  refine ⟨(1 : ℤ), (1 : ℤ), (-4 : ℤ), (2 : ℤ), ?_⟩
  intro n P Q hp hq
  have pp (X : Matrix (Fin n) (Fin n) ℚ) : P * (P * X) = P * X := by rw [← mul_assoc, hp]
  have qq (X : Matrix (Fin n) (Fin n) ℚ) : Q * (Q * X) = Q * X := by rw [← mul_assoc, hq]
  have cycQP : Matrix.trace (Q * (P)) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P)] <;> simp only [mul_assoc, hp, hq, pp, qq]
  have cycPQP : Matrix.trace (P * (Q * (P))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm P (Q * (P))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP]
  have cycQPQ : Matrix.trace (Q * (P * (Q))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P * (Q))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP]
  have cycQPQP : Matrix.trace (Q * (P * (Q * (P)))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P)))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ]
  simp only [add_mul, sub_mul, mul_add, mul_sub, Matrix.trace_add, Matrix.trace_sub, mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP] <;> ring

theorem idempotent_trace_sum_diff_sum_sum_sum_diff : ∃ c0 c1 c2 c3 c4 : ℤ, ∀ (n : ℕ) (P Q : Matrix (Fin n) (Fin n) ℚ),
    P * P = P → Q * Q = Q → Matrix.trace ((P + Q) * (P - Q) * (P + Q) * (P + Q) * (P + Q) * (P - Q)) = (c0 : ℚ) * Matrix.trace (P) + (c1 : ℚ) * Matrix.trace (Q) + (c2 : ℚ) * Matrix.trace (P * (Q)) + (c3 : ℚ) * Matrix.trace (P * (Q * (P * (Q)))) + (c4 : ℚ) * Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
  refine ⟨(1 : ℤ), (1 : ℤ), (-2 : ℤ), (-2 : ℤ), (2 : ℤ), ?_⟩
  intro n P Q hp hq
  have pp (X : Matrix (Fin n) (Fin n) ℚ) : P * (P * X) = P * X := by rw [← mul_assoc, hp]
  have qq (X : Matrix (Fin n) (Fin n) ℚ) : Q * (Q * X) = Q * X := by rw [← mul_assoc, hq]
  have cycQP : Matrix.trace (Q * (P)) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P)] <;> simp only [mul_assoc, hp, hq, pp, qq]
  have cycPQP : Matrix.trace (P * (Q * (P))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm P (Q * (P))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP]
  have cycQPQ : Matrix.trace (Q * (P * (Q))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P * (Q))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP]
  have cycQPQP : Matrix.trace (Q * (P * (Q * (P)))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P)))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ]
  have cycPQPQP : Matrix.trace (P * (Q * (P * (Q * (P))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm P (Q * (P * (Q * (P))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP]
  have cycQPQPQ : Matrix.trace (Q * (P * (Q * (P * (Q))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP]
  have cycQPQPQP : Matrix.trace (Q * (P * (Q * (P * (Q * (P)))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q * (P)))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ]
  simp only [add_mul, sub_mul, mul_add, mul_sub, Matrix.trace_add, Matrix.trace_sub, mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP] <;> ring

theorem idempotent_trace_sum_diff_sum_sum_sum_diff_diff : ∃ c0 c1 c2 c3 c4 : ℤ, ∀ (n : ℕ) (P Q : Matrix (Fin n) (Fin n) ℚ),
    P * P = P → Q * Q = Q → Matrix.trace ((P + Q) * (P - Q) * (P + Q) * (P + Q) * (P + Q) * (P - Q) * (P - Q)) = (c0 : ℚ) * Matrix.trace (P) + (c1 : ℚ) * Matrix.trace (Q) + (c2 : ℚ) * Matrix.trace (P * (Q)) + (c3 : ℚ) * Matrix.trace (P * (Q * (P * (Q)))) + (c4 : ℚ) * Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
  refine ⟨(1 : ℤ), (-1 : ℤ), (0 : ℤ), (0 : ℤ), (0 : ℤ), ?_⟩
  intro n P Q hp hq
  have pp (X : Matrix (Fin n) (Fin n) ℚ) : P * (P * X) = P * X := by rw [← mul_assoc, hp]
  have qq (X : Matrix (Fin n) (Fin n) ℚ) : Q * (Q * X) = Q * X := by rw [← mul_assoc, hq]
  have cycQP : Matrix.trace (Q * (P)) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P)] <;> simp only [mul_assoc, hp, hq, pp, qq]
  have cycPQP : Matrix.trace (P * (Q * (P))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm P (Q * (P))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP]
  have cycQPQ : Matrix.trace (Q * (P * (Q))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P * (Q))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP]
  have cycQPQP : Matrix.trace (Q * (P * (Q * (P)))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P)))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ]
  have cycPQPQP : Matrix.trace (P * (Q * (P * (Q * (P))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm P (Q * (P * (Q * (P))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP]
  have cycQPQPQ : Matrix.trace (Q * (P * (Q * (P * (Q))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP]
  have cycQPQPQP : Matrix.trace (Q * (P * (Q * (P * (Q * (P)))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q * (P)))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ]
  have cycPQPQPQP : Matrix.trace (P * (Q * (P * (Q * (P * (Q * (P))))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
    rw [Matrix.trace_mul_comm P (Q * (P * (Q * (P * (Q * (P))))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP]
  have cycQPQPQPQ : Matrix.trace (Q * (P * (Q * (P * (Q * (P * (Q))))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q * (P * (Q))))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP, cycPQPQPQP]
  simp only [add_mul, sub_mul, mul_add, mul_sub, Matrix.trace_add, Matrix.trace_sub, mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP, cycPQPQPQP, cycQPQPQPQ] <;> ring

theorem idempotent_trace_diff_sum_sum_sum_diff : ∃ c0 c1 c2 c3 : ℤ, ∀ (n : ℕ) (P Q : Matrix (Fin n) (Fin n) ℚ),
    P * P = P → Q * Q = Q → Matrix.trace ((P - Q) * (P + Q) * (P + Q) * (P + Q) * (P - Q)) = (c0 : ℚ) * Matrix.trace (P) + (c1 : ℚ) * Matrix.trace (Q) + (c2 : ℚ) * Matrix.trace (P * (Q)) + (c3 : ℚ) * Matrix.trace (P * (Q * (P * (Q)))) := by
  refine ⟨(1 : ℤ), (1 : ℤ), (4 : ℤ), (-6 : ℤ), ?_⟩
  intro n P Q hp hq
  have pp (X : Matrix (Fin n) (Fin n) ℚ) : P * (P * X) = P * X := by rw [← mul_assoc, hp]
  have qq (X : Matrix (Fin n) (Fin n) ℚ) : Q * (Q * X) = Q * X := by rw [← mul_assoc, hq]
  have cycQP : Matrix.trace (Q * (P)) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P)] <;> simp only [mul_assoc, hp, hq, pp, qq]
  have cycPQP : Matrix.trace (P * (Q * (P))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm P (Q * (P))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP]
  have cycQPQ : Matrix.trace (Q * (P * (Q))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P * (Q))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP]
  have cycQPQP : Matrix.trace (Q * (P * (Q * (P)))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P)))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ]
  have cycPQPQP : Matrix.trace (P * (Q * (P * (Q * (P))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm P (Q * (P * (Q * (P))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP]
  have cycQPQPQ : Matrix.trace (Q * (P * (Q * (P * (Q))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP]
  simp only [add_mul, sub_mul, mul_add, mul_sub, Matrix.trace_add, Matrix.trace_sub, mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ] <;> ring

theorem idempotent_trace_diff_diff_sum_sum_diff_diff : ∃ c0 c1 c2 c3 c4 : ℤ, ∀ (n : ℕ) (P Q : Matrix (Fin n) (Fin n) ℚ),
    P * P = P → Q * Q = Q → Matrix.trace ((P - Q) * (P - Q) * (P + Q) * (P + Q) * (P - Q) * (P - Q)) = (c0 : ℚ) * Matrix.trace (P) + (c1 : ℚ) * Matrix.trace (Q) + (c2 : ℚ) * Matrix.trace (P * (Q)) + (c3 : ℚ) * Matrix.trace (P * (Q * (P * (Q)))) + (c4 : ℚ) * Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
  refine ⟨(1 : ℤ), (1 : ℤ), (-2 : ℤ), (-2 : ℤ), (2 : ℤ), ?_⟩
  intro n P Q hp hq
  have pp (X : Matrix (Fin n) (Fin n) ℚ) : P * (P * X) = P * X := by rw [← mul_assoc, hp]
  have qq (X : Matrix (Fin n) (Fin n) ℚ) : Q * (Q * X) = Q * X := by rw [← mul_assoc, hq]
  have cycQP : Matrix.trace (Q * (P)) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P)] <;> simp only [mul_assoc, hp, hq, pp, qq]
  have cycPQP : Matrix.trace (P * (Q * (P))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm P (Q * (P))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP]
  have cycQPQ : Matrix.trace (Q * (P * (Q))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P * (Q))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP]
  have cycQPQP : Matrix.trace (Q * (P * (Q * (P)))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P)))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ]
  have cycPQPQP : Matrix.trace (P * (Q * (P * (Q * (P))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm P (Q * (P * (Q * (P))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP]
  have cycQPQPQ : Matrix.trace (Q * (P * (Q * (P * (Q))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP]
  have cycQPQPQP : Matrix.trace (Q * (P * (Q * (P * (Q * (P)))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q * (P)))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ]
  simp only [add_mul, sub_mul, mul_add, mul_sub, Matrix.trace_add, Matrix.trace_sub, mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP] <;> ring

theorem idempotent_trace_sum_diff_sum_sum_sum_sum_diff_diff : ∃ c0 c1 c2 c3 c4 c5 : ℤ, ∀ (n : ℕ) (P Q : Matrix (Fin n) (Fin n) ℚ),
    P * P = P → Q * Q = Q → Matrix.trace ((P + Q) * (P - Q) * (P + Q) * (P + Q) * (P + Q) * (P + Q) * (P - Q) * (P - Q)) = (c0 : ℚ) * Matrix.trace (P) + (c1 : ℚ) * Matrix.trace (Q) + (c2 : ℚ) * Matrix.trace (P * (Q)) + (c3 : ℚ) * Matrix.trace (P * (Q * (P * (Q)))) + (c4 : ℚ) * Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) + (c5 : ℚ) * Matrix.trace (P * (Q * (P * (Q * (P * (Q * (P * (Q)))))))) := by
  refine ⟨(1 : ℤ), (-1 : ℤ), (0 : ℤ), (0 : ℤ), (0 : ℤ), (0 : ℤ), ?_⟩
  intro n P Q hp hq
  have pp (X : Matrix (Fin n) (Fin n) ℚ) : P * (P * X) = P * X := by rw [← mul_assoc, hp]
  have qq (X : Matrix (Fin n) (Fin n) ℚ) : Q * (Q * X) = Q * X := by rw [← mul_assoc, hq]
  have cycQP : Matrix.trace (Q * (P)) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P)] <;> simp only [mul_assoc, hp, hq, pp, qq]
  have cycPQP : Matrix.trace (P * (Q * (P))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm P (Q * (P))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP]
  have cycQPQ : Matrix.trace (Q * (P * (Q))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P * (Q))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP]
  have cycQPQP : Matrix.trace (Q * (P * (Q * (P)))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P)))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ]
  have cycPQPQP : Matrix.trace (P * (Q * (P * (Q * (P))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm P (Q * (P * (Q * (P))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP]
  have cycQPQPQ : Matrix.trace (Q * (P * (Q * (P * (Q))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP]
  have cycQPQPQP : Matrix.trace (Q * (P * (Q * (P * (Q * (P)))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q * (P)))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ]
  have cycPQPQPQP : Matrix.trace (P * (Q * (P * (Q * (P * (Q * (P))))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
    rw [Matrix.trace_mul_comm P (Q * (P * (Q * (P * (Q * (P))))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP]
  have cycQPQPQPQ : Matrix.trace (Q * (P * (Q * (P * (Q * (P * (Q))))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q * (P * (Q))))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP, cycPQPQPQP]
  have cycQPQPQPQP : Matrix.trace (Q * (P * (Q * (P * (Q * (P * (Q * (P)))))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q * (P * (Q)))))))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q * (P * (Q * (P)))))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP, cycPQPQPQP, cycQPQPQPQ]
  simp only [add_mul, sub_mul, mul_add, mul_sub, Matrix.trace_add, Matrix.trace_sub, mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP, cycPQPQPQP, cycQPQPQPQ, cycQPQPQPQP] <;> ring

theorem idempotent_trace_sum_diff_diff_sum_diff : ∃ c0 c1 c2 c3 : ℤ, ∀ (n : ℕ) (P Q : Matrix (Fin n) (Fin n) ℚ),
    P * P = P → Q * Q = Q → Matrix.trace ((P + Q) * (P - Q) * (P - Q) * (P + Q) * (P - Q)) = (c0 : ℚ) * Matrix.trace (P) + (c1 : ℚ) * Matrix.trace (Q) + (c2 : ℚ) * Matrix.trace (P * (Q)) + (c3 : ℚ) * Matrix.trace (P * (Q * (P * (Q)))) := by
  refine ⟨(1 : ℤ), (-1 : ℤ), (0 : ℤ), (0 : ℤ), ?_⟩
  intro n P Q hp hq
  have pp (X : Matrix (Fin n) (Fin n) ℚ) : P * (P * X) = P * X := by rw [← mul_assoc, hp]
  have qq (X : Matrix (Fin n) (Fin n) ℚ) : Q * (Q * X) = Q * X := by rw [← mul_assoc, hq]
  have cycQP : Matrix.trace (Q * (P)) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P)] <;> simp only [mul_assoc, hp, hq, pp, qq]
  have cycPQP : Matrix.trace (P * (Q * (P))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm P (Q * (P))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP]
  have cycQPQ : Matrix.trace (Q * (P * (Q))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P * (Q))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP]
  have cycQPQP : Matrix.trace (Q * (P * (Q * (P)))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P)))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ]
  have cycPQPQP : Matrix.trace (P * (Q * (P * (Q * (P))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm P (Q * (P * (Q * (P))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP]
  have cycQPQPQ : Matrix.trace (Q * (P * (Q * (P * (Q))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP]
  simp only [add_mul, sub_mul, mul_add, mul_sub, Matrix.trace_add, Matrix.trace_sub, mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ] <;> ring

theorem idempotent_trace_sum_sum_diff_sum_diff_diff : ∃ c0 c1 c2 c3 c4 : ℤ, ∀ (n : ℕ) (P Q : Matrix (Fin n) (Fin n) ℚ),
    P * P = P → Q * Q = Q → Matrix.trace ((P + Q) * (P + Q) * (P - Q) * (P + Q) * (P - Q) * (P - Q)) = (c0 : ℚ) * Matrix.trace (P) + (c1 : ℚ) * Matrix.trace (Q) + (c2 : ℚ) * Matrix.trace (P * (Q)) + (c3 : ℚ) * Matrix.trace (P * (Q * (P * (Q)))) + (c4 : ℚ) * Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
  refine ⟨(1 : ℤ), (-1 : ℤ), (0 : ℤ), (0 : ℤ), (0 : ℤ), ?_⟩
  intro n P Q hp hq
  have pp (X : Matrix (Fin n) (Fin n) ℚ) : P * (P * X) = P * X := by rw [← mul_assoc, hp]
  have qq (X : Matrix (Fin n) (Fin n) ℚ) : Q * (Q * X) = Q * X := by rw [← mul_assoc, hq]
  have cycQP : Matrix.trace (Q * (P)) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P)] <;> simp only [mul_assoc, hp, hq, pp, qq]
  have cycPQP : Matrix.trace (P * (Q * (P))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm P (Q * (P))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP]
  have cycQPQ : Matrix.trace (Q * (P * (Q))) = Matrix.trace (P * (Q)) := by
    rw [Matrix.trace_mul_comm Q (P * (Q))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP]
  have cycQPQP : Matrix.trace (Q * (P * (Q * (P)))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P)))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ]
  have cycPQPQP : Matrix.trace (P * (Q * (P * (Q * (P))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm P (Q * (P * (Q * (P))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP]
  have cycQPQPQ : Matrix.trace (Q * (P * (Q * (P * (Q))))) = Matrix.trace (P * (Q * (P * (Q)))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP]
  have cycQPQPQP : Matrix.trace (Q * (P * (Q * (P * (Q * (P)))))) = Matrix.trace (P * (Q * (P * (Q * (P * (Q)))))) := by
    rw [Matrix.trace_mul_comm Q (P * (Q * (P * (Q * (P)))))] <;> simp only [mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ]
  simp only [add_mul, sub_mul, mul_add, mul_sub, Matrix.trace_add, Matrix.trace_sub, mul_assoc, hp, hq, pp, qq, cycQP, cycPQP, cycQPQ, cycQPQP, cycPQPQP, cycQPQPQ, cycQPQPQP] <;> ring
