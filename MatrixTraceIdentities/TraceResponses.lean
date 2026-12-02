import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.NormNum

theorem trace_response_four_probes (n : ℕ) (P0 P1 P2 P3 P4 P5 R0 R1 R2 R3 : Matrix (Fin n) (Fin n) ℚ)
    (h0_0 : Matrix.trace (P0 * R0) = (1 : ℚ))
    (h0_1 : Matrix.trace (P1 * R0) = (1 : ℚ))
    (h0_2 : Matrix.trace (P2 * R0) = (1 : ℚ))
    (h0_3 : Matrix.trace (P3 * R0) = (0 : ℚ))
    (h0_4 : Matrix.trace (P4 * R0) = (0 : ℚ))
    (h0_5 : Matrix.trace (P5 * R0) = (1 : ℚ))
    (h1_0 : Matrix.trace (P0 * R1) = (1 : ℚ))
    (h1_1 : Matrix.trace (P1 * R1) = (0 : ℚ))
    (h1_2 : Matrix.trace (P2 * R1) = (0 : ℚ))
    (h1_3 : Matrix.trace (P3 * R1) = (0 : ℚ))
    (h1_4 : Matrix.trace (P4 * R1) = (0 : ℚ))
    (h1_5 : Matrix.trace (P5 * R1) = (1 : ℚ))
    (h2_0 : Matrix.trace (P0 * R2) = (0 : ℚ))
    (h2_1 : Matrix.trace (P1 * R2) = (0 : ℚ))
    (h2_2 : Matrix.trace (P2 * R2) = (0 : ℚ))
    (h2_3 : Matrix.trace (P3 * R2) = (1 : ℚ))
    (h2_4 : Matrix.trace (P4 * R2) = (1 : ℚ))
    (h2_5 : Matrix.trace (P5 * R2) = (0 : ℚ))
    (h3_0 : Matrix.trace (P0 * R3) = (0 : ℚ))
    (h3_1 : Matrix.trace (P1 * R3) = (1 : ℚ))
    (h3_2 : Matrix.trace (P2 * R3) = (0 : ℚ))
    (h3_3 : Matrix.trace (P3 * R3) = (1 : ℚ))
    (h3_4 : Matrix.trace (P4 * R3) = (0 : ℚ))
    (h3_5 : Matrix.trace (P5 * R3) = (1 : ℚ))
    : ∃ c0 c1 c2 c3 c4 c5 : ℤ, Int.natAbs c0 ≤ 3 ∧
      Int.natAbs c1 ≤ 3 ∧
      Int.natAbs c2 ≤ 3 ∧
      Int.natAbs c3 ≤ 3 ∧
      Int.natAbs c4 ≤ 3 ∧
      Int.natAbs c5 ≤ 3 ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5) * R0) = (1 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5) * R1) = (-1 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5) * R2) = (0 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5) * R3) = (1 : ℚ) := by
  refine ⟨(-1 : ℤ), (1 : ℤ), (1 : ℤ), (0 : ℤ), (0 : ℤ), (0 : ℤ), ?_⟩
  simp only [Matrix.add_mul, Matrix.smul_mul, Matrix.trace_add, Matrix.trace_smul, smul_eq_mul, *] <;> norm_num

theorem trace_response_five_probes (n : ℕ) (P0 P1 P2 P3 P4 P5 P6 R0 R1 R2 R3 R4 : Matrix (Fin n) (Fin n) ℚ)
    (h0_0 : Matrix.trace (P0 * R0) = (1 : ℚ))
    (h0_1 : Matrix.trace (P1 * R0) = (0 : ℚ))
    (h0_2 : Matrix.trace (P2 * R0) = (0 : ℚ))
    (h0_3 : Matrix.trace (P3 * R0) = (1 : ℚ))
    (h0_4 : Matrix.trace (P4 * R0) = (1 : ℚ))
    (h0_5 : Matrix.trace (P5 * R0) = (0 : ℚ))
    (h0_6 : Matrix.trace (P6 * R0) = (1 : ℚ))
    (h1_0 : Matrix.trace (P0 * R1) = (1 : ℚ))
    (h1_1 : Matrix.trace (P1 * R1) = (0 : ℚ))
    (h1_2 : Matrix.trace (P2 * R1) = (1 : ℚ))
    (h1_3 : Matrix.trace (P3 * R1) = (1 : ℚ))
    (h1_4 : Matrix.trace (P4 * R1) = (0 : ℚ))
    (h1_5 : Matrix.trace (P5 * R1) = (1 : ℚ))
    (h1_6 : Matrix.trace (P6 * R1) = (0 : ℚ))
    (h2_0 : Matrix.trace (P0 * R2) = (0 : ℚ))
    (h2_1 : Matrix.trace (P1 * R2) = (0 : ℚ))
    (h2_2 : Matrix.trace (P2 * R2) = (1 : ℚ))
    (h2_3 : Matrix.trace (P3 * R2) = (0 : ℚ))
    (h2_4 : Matrix.trace (P4 * R2) = (0 : ℚ))
    (h2_5 : Matrix.trace (P5 * R2) = (0 : ℚ))
    (h2_6 : Matrix.trace (P6 * R2) = (0 : ℚ))
    (h3_0 : Matrix.trace (P0 * R3) = (0 : ℚ))
    (h3_1 : Matrix.trace (P1 * R3) = (1 : ℚ))
    (h3_2 : Matrix.trace (P2 * R3) = (0 : ℚ))
    (h3_3 : Matrix.trace (P3 * R3) = (0 : ℚ))
    (h3_4 : Matrix.trace (P4 * R3) = (1 : ℚ))
    (h3_5 : Matrix.trace (P5 * R3) = (1 : ℚ))
    (h3_6 : Matrix.trace (P6 * R3) = (0 : ℚ))
    (h4_0 : Matrix.trace (P0 * R4) = (0 : ℚ))
    (h4_1 : Matrix.trace (P1 * R4) = (0 : ℚ))
    (h4_2 : Matrix.trace (P2 * R4) = (0 : ℚ))
    (h4_3 : Matrix.trace (P3 * R4) = (1 : ℚ))
    (h4_4 : Matrix.trace (P4 * R4) = (0 : ℚ))
    (h4_5 : Matrix.trace (P5 * R4) = (1 : ℚ))
    (h4_6 : Matrix.trace (P6 * R4) = (0 : ℚ))
    : ∃ c0 c1 c2 c3 c4 c5 c6 : ℤ, Int.natAbs c0 ≤ 3 ∧
      Int.natAbs c1 ≤ 3 ∧
      Int.natAbs c2 ≤ 3 ∧
      Int.natAbs c3 ≤ 3 ∧
      Int.natAbs c4 ≤ 3 ∧
      Int.natAbs c5 ≤ 3 ∧
      Int.natAbs c6 ≤ 3 ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6) * R0) = (1 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6) * R1) = (-1 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6) * R2) = (0 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6) * R3) = (1 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6) * R4) = (-1 : ℚ) := by
  refine ⟨(0 : ℤ), (2 : ℤ), (0 : ℤ), (0 : ℤ), (0 : ℤ), (-1 : ℤ), (1 : ℤ), ?_⟩
  simp only [Matrix.add_mul, Matrix.smul_mul, Matrix.trace_add, Matrix.trace_smul, smul_eq_mul, *] <;> norm_num

theorem trace_response_six_probes (n : ℕ) (P0 P1 P2 P3 P4 P5 P6 P7 R0 R1 R2 R3 R4 R5 : Matrix (Fin n) (Fin n) ℚ)
    (h0_0 : Matrix.trace (P0 * R0) = (0 : ℚ))
    (h0_1 : Matrix.trace (P1 * R0) = (1 : ℚ))
    (h0_2 : Matrix.trace (P2 * R0) = (0 : ℚ))
    (h0_3 : Matrix.trace (P3 * R0) = (1 : ℚ))
    (h0_4 : Matrix.trace (P4 * R0) = (0 : ℚ))
    (h0_5 : Matrix.trace (P5 * R0) = (1 : ℚ))
    (h0_6 : Matrix.trace (P6 * R0) = (1 : ℚ))
    (h0_7 : Matrix.trace (P7 * R0) = (0 : ℚ))
    (h1_0 : Matrix.trace (P0 * R1) = (1 : ℚ))
    (h1_1 : Matrix.trace (P1 * R1) = (0 : ℚ))
    (h1_2 : Matrix.trace (P2 * R1) = (1 : ℚ))
    (h1_3 : Matrix.trace (P3 * R1) = (1 : ℚ))
    (h1_4 : Matrix.trace (P4 * R1) = (0 : ℚ))
    (h1_5 : Matrix.trace (P5 * R1) = (0 : ℚ))
    (h1_6 : Matrix.trace (P6 * R1) = (0 : ℚ))
    (h1_7 : Matrix.trace (P7 * R1) = (0 : ℚ))
    (h2_0 : Matrix.trace (P0 * R2) = (0 : ℚ))
    (h2_1 : Matrix.trace (P1 * R2) = (0 : ℚ))
    (h2_2 : Matrix.trace (P2 * R2) = (0 : ℚ))
    (h2_3 : Matrix.trace (P3 * R2) = (1 : ℚ))
    (h2_4 : Matrix.trace (P4 * R2) = (0 : ℚ))
    (h2_5 : Matrix.trace (P5 * R2) = (1 : ℚ))
    (h2_6 : Matrix.trace (P6 * R2) = (1 : ℚ))
    (h2_7 : Matrix.trace (P7 * R2) = (1 : ℚ))
    (h3_0 : Matrix.trace (P0 * R3) = (1 : ℚ))
    (h3_1 : Matrix.trace (P1 * R3) = (0 : ℚ))
    (h3_2 : Matrix.trace (P2 * R3) = (0 : ℚ))
    (h3_3 : Matrix.trace (P3 * R3) = (1 : ℚ))
    (h3_4 : Matrix.trace (P4 * R3) = (0 : ℚ))
    (h3_5 : Matrix.trace (P5 * R3) = (0 : ℚ))
    (h3_6 : Matrix.trace (P6 * R3) = (1 : ℚ))
    (h3_7 : Matrix.trace (P7 * R3) = (1 : ℚ))
    (h4_0 : Matrix.trace (P0 * R4) = (1 : ℚ))
    (h4_1 : Matrix.trace (P1 * R4) = (0 : ℚ))
    (h4_2 : Matrix.trace (P2 * R4) = (0 : ℚ))
    (h4_3 : Matrix.trace (P3 * R4) = (0 : ℚ))
    (h4_4 : Matrix.trace (P4 * R4) = (0 : ℚ))
    (h4_5 : Matrix.trace (P5 * R4) = (0 : ℚ))
    (h4_6 : Matrix.trace (P6 * R4) = (0 : ℚ))
    (h4_7 : Matrix.trace (P7 * R4) = (1 : ℚ))
    (h5_0 : Matrix.trace (P0 * R5) = (0 : ℚ))
    (h5_1 : Matrix.trace (P1 * R5) = (0 : ℚ))
    (h5_2 : Matrix.trace (P2 * R5) = (0 : ℚ))
    (h5_3 : Matrix.trace (P3 * R5) = (0 : ℚ))
    (h5_4 : Matrix.trace (P4 * R5) = (1 : ℚ))
    (h5_5 : Matrix.trace (P5 * R5) = (0 : ℚ))
    (h5_6 : Matrix.trace (P6 * R5) = (0 : ℚ))
    (h5_7 : Matrix.trace (P7 * R5) = (0 : ℚ))
    : ∃ c0 c1 c2 c3 c4 c5 c6 c7 : ℤ, Int.natAbs c0 ≤ 3 ∧
      Int.natAbs c1 ≤ 3 ∧
      Int.natAbs c2 ≤ 3 ∧
      Int.natAbs c3 ≤ 3 ∧
      Int.natAbs c4 ≤ 3 ∧
      Int.natAbs c5 ≤ 3 ∧
      Int.natAbs c6 ≤ 3 ∧
      Int.natAbs c7 ≤ 3 ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6 + (c7 : ℚ) • P7) * R0) = (1 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6 + (c7 : ℚ) • P7) * R1) = (-1 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6 + (c7 : ℚ) • P7) * R2) = (0 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6 + (c7 : ℚ) • P7) * R3) = (1 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6 + (c7 : ℚ) • P7) * R4) = (-1 : ℚ) ∧
      Matrix.trace (((c0 : ℚ) • P0 + (c1 : ℚ) • P1 + (c2 : ℚ) • P2 + (c3 : ℚ) • P3 + (c4 : ℚ) • P4 + (c5 : ℚ) • P5 + (c6 : ℚ) • P6 + (c7 : ℚ) • P7) * R5) = (0 : ℚ) := by
  refine ⟨(1 : ℤ), (-1 : ℤ), (-3 : ℤ), (1 : ℤ), (0 : ℤ), (0 : ℤ), (1 : ℤ), (-2 : ℤ), ?_⟩
  simp only [Matrix.add_mul, Matrix.smul_mul, Matrix.trace_add, Matrix.trace_smul, smul_eq_mul, *] <;> norm_num
