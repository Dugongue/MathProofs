import SkewPrincipal

/-!
A two-row determinant pencil that stays alternating over the ground field cannot be
strictly linear in its parameter. The root of a putative linear determinant would
have even rank deficit, so the first-order determinant variation at that root vanishes.
-/

open Matrix

namespace MatchingRank

section Expansion

variable {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]

def twoRowPencil (A : Matrix ι ι R) (a b : ι) (u v : ι → R) (t : R) : Matrix ι ι R :=
  (A.updateRow a (A a + t • u)).updateRow b (A b + t • v)

theorem det_twoRowPencil (A : Matrix ι ι R) {a b : ι} (hab : a ≠ b) (u v : ι → R) (t : R) :
    (twoRowPencil A a b u v t).det =
      A.det + t * ((A.updateRow a u).det + (A.updateRow b v).det) +
        t ^ 2 * ((A.updateRow a u).updateRow b v).det := by
  unfold twoRowPencil
  rw [det_updateRow_add, det_updateRow_smul]
  have hbase : (A.updateRow a (A a + t • u)).updateRow b (A b) =
      A.updateRow a (A a + t • u) := by
    rw [Matrix.updateRow_comm _ hab, updateRow_eq_self]
  rw [hbase, Matrix.updateRow_comm _ hab (A a + t • u) v]
  rw [det_updateRow_add, det_updateRow_smul, det_updateRow_add, det_updateRow_smul,
    updateRow_eq_self]
  have hres : (A.updateRow b v).updateRow a (A a) = A.updateRow b v := by
    rw [Matrix.updateRow_comm _ hab.symm, updateRow_eq_self]
  rw [hres, ← Matrix.updateRow_comm _ hab u v]
  ring

end Expansion

section Rank

variable {F ι : Type*} [Field F] [Fintype ι] [DecidableEq ι]

theorem det_polynomial_twoRowPencil (A : Matrix ι ι F) {a b : ι} (hab : a ≠ b)
    (u v : ι → F) :
    (twoRowPencil (A.map (Polynomial.C : F →+* Polynomial F)) a b
      (Polynomial.C ∘ u) (Polynomial.C ∘ v) Polynomial.X).det =
      Polynomial.C A.det +
        Polynomial.X * Polynomial.C ((A.updateRow a u).det + (A.updateRow b v).det) +
        Polynomial.X ^ 2 * Polynomial.C ((A.updateRow a u).updateRow b v).det := by
  rw [det_twoRowPencil _ hab]
  simp only [← Matrix.map_updateRow]
  simp only [← RingHom.mapMatrix_apply, ← RingHom.map_det, map_add]


private theorem rank_update_row_le (A : Matrix ι ι F) (a : ι) (u : ι → F) :
    (A.updateRow a u).rank ≤ A.rank + 1 := by
  let U := Submodule.span F (Set.range A.row)
  let V := F ∙ u
  have hs : Submodule.span F (Set.range (A.updateRow a u).row) ≤ U ⊔ V := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    by_cases hi : i = a
    · subst i
      have he : (A.updateRow a u).row a = u := by ext j; simp [Matrix.row, updateRow_apply]
      rw [he]
      exact Submodule.mem_sup_right (Submodule.subset_span (Set.mem_singleton u))
    · have he : (A.updateRow a u).row i = A.row i := by ext j; simp [Matrix.row, updateRow_apply, hi]
      rw [he]
      exact Submodule.mem_sup_left (Submodule.subset_span ⟨i, rfl⟩)
  rw [Matrix.rank_eq_finrank_span_row, Matrix.rank_eq_finrank_span_row A]
  have hh := (Submodule.finrank_mono hs).trans (Submodule.finrank_add_le_finrank_add_finrank U V)
  have hv : Module.finrank F V ≤ 1 := by
    simpa [V] using (finrank_span_le_card ({u} : Set (ι → F)))
  exact hh.trans (Nat.add_le_add_left hv _)

private theorem rank_lt_of_det_zero (A : Matrix ι ι F) (h : A.det = 0) :
    A.rank < Fintype.card ι := by
  have he := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  change A.rank + Module.finrank F (LinearMap.ker A.mulVecLin) = Module.finrank F (ι → F) at he
  rw [Module.finrank_pi] at he
  by_contra! hk
  have hzero : Module.finrank F (LinearMap.ker A.mulVecLin) = 0 := by omega
  have hker : LinearMap.ker A.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp hzero
  have hunit : IsUnit A := Matrix.mulVec_injective_iff_isUnit.mp (LinearMap.ker_eq_bot.mp hker)
  exact (isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det A).mp hunit)) h

/-- If the quadratic term of an alternating two-row pencil vanishes, then so
does the linear term. The two rows may be arbitrary provided the pencil is
alternating for every value of its parameter. -/
theorem alternating_two_row_linear_zero (A : Matrix ι ι F) {a b : ι} (hab : a ≠ b)
    (u v : ι → F)
    (hdiag : ∀ t i, twoRowPencil A a b u v t i i = 0)
    (hskew : ∀ t i j, twoRowPencil A a b u v t i j = -twoRowPencil A a b u v t j i)
    (hq : ((A.updateRow a u).updateRow b v).det = 0) :
    (A.updateRow a u).det + (A.updateRow b v).det = 0 := by
  let s := (A.updateRow a u).det + (A.updateRow b v).det
  change s = 0
  by_contra hs
  have hd (t : F) : (twoRowPencil A a b u v t).det = A.det + t * s := by
    rw [det_twoRowPencil _ hab, hq, mul_zero, add_zero]
  have he : Even (Fintype.card ι) := by
    by_contra hh
    have hodd := Nat.not_even_iff_odd.mp hh
    have hz (t : F) : (twoRowPencil A a b u v t).det = 0 := by
      let e := (Fintype.equivFin ι).symm
      rw [← Matrix.det_submatrix_equiv_self e]
      exact det_alternating_eq_zero_of_odd _ hodd (fun i => hdiag t (e i))
        (fun i j => hskew t (e i) (e j))
    have h0 := hz 0
    have h1 := hz 1
    rw [hd, zero_mul, add_zero] at h0
    rw [hd, h0, one_mul, zero_add] at h1
    exact hs h1
  let t := -A.det / s
  let B := twoRowPencil A a b u v t
  have hB0 : B.det = 0 := by
    change (twoRowPencil A a b u v t).det = 0
    rw [hd]
    dsimp only [t]
    field_simp
    ring
  have hrlt := rank_lt_of_det_zero B hB0
  obtain ⟨k, hk⟩ := even_rank_of_alternating B (hdiag t) (hskew t)
  obtain ⟨l, hl⟩ := he
  have hr : B.rank + 1 < Fintype.card ι := by omega
  have hu0 : (B.updateRow a u).det = 0 := by
    by_contra h
    have hb := rank_update_row_le B a u
    rw [Matrix.rank_of_det_ne_zero h] at hb
    omega
  have hv0 : (B.updateRow b v).det = 0 := by
    by_contra h
    have hb := rank_update_row_le B b v
    rw [Matrix.rank_of_det_ne_zero h] at hb
    omega
  have hu : (B.updateRow a u).det = (A.updateRow a u).det := by
    change (((A.updateRow a _).updateRow b _).updateRow a u).det = _
    rw [Matrix.updateRow_comm _ hab.symm, Matrix.updateRow_idem, det_updateRow_add,
      det_updateRow_smul, hq, mul_zero, add_zero]
    have hA : (A.updateRow a u).updateRow b (A b) = A.updateRow a u := by
      rw [Matrix.updateRow_comm _ hab, updateRow_eq_self]
    rw [hA]
  have hv : (B.updateRow b v).det = (A.updateRow b v).det := by
    change (((A.updateRow a _).updateRow b _).updateRow b v).det = _
    rw [Matrix.updateRow_idem, Matrix.updateRow_comm _ hab, det_updateRow_add,
      det_updateRow_smul, ← Matrix.updateRow_comm _ hab u v, hq, mul_zero, add_zero]
    have hA : (A.updateRow b v).updateRow a (A a) = A.updateRow b v := by
      rw [Matrix.updateRow_comm _ hab.symm, updateRow_eq_self]
    rw [hA]
  exact hs (by dsimp only [s]; rw [← hu, ← hv, hu0, hv0, add_zero])

end Rank

section Edge

variable {F ι : Type*} [Field F] [Fintype ι] [DecidableEq ι]

private def edgeRow0 (F : Type*) [Zero F] [One F] (ι : Type*) [DecidableEq ι] :
    Fin 2 ⊕ ι → F := fun j => if j = Sum.inl 1 then 1 else 0

private def edgeRow1 (F : Type*) [Zero F] [One F] [Neg F] (ι : Type*) [DecidableEq ι] :
    Fin 2 ⊕ ι → F := fun j => if j = Sum.inl 0 then -1 else 0

private theorem edgeQuadratic (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) F) :
    ((A.updateRow (Sum.inl 0) (edgeRow0 F ι)).updateRow (Sum.inl 1) (edgeRow1 F ι)).det =
      A.toBlocks₂₂.det := by
  have hm :
      (A.updateRow (Sum.inl 0) (edgeRow0 F ι)).updateRow (Sum.inl 1) (edgeRow1 F ι) =
      Matrix.fromBlocks !![0, 1; -1, 0] 0 A.toBlocks₂₁ A.toBlocks₂₂ := by
    ext i j
    rcases i with i | i
    · rcases j with j | j
      · fin_cases i <;> fin_cases j <;> simp [Matrix.updateRow_apply, edgeRow0, edgeRow1]
      · fin_cases i <;> simp [Matrix.updateRow_apply, edgeRow0, edgeRow1]
    · rcases j with j | j <;> simp [Matrix.updateRow_apply, Matrix.toBlocks₂₁,
        Matrix.toBlocks₂₂]
  rw [hm, Matrix.det_fromBlocks_zero₁₂, Matrix.det_fin_two_of]
  simp

omit [Fintype ι] in
private theorem edgePencil {R : Type*} [CommRing R] (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) R) (t : R) :
    twoRowPencil A (Sum.inl 0) (Sum.inl 1) (edgeRow0 R ι) (edgeRow1 R ι) t =
      Matrix.fromBlocks (A.toBlocks₁₁ + t • !![0, 1; -1, 0])
        A.toBlocks₁₂ A.toBlocks₂₁ A.toBlocks₂₂ := by
  ext i j
  rcases i with i | i
  · rcases j with j | j
    · fin_cases i <;> fin_cases j <;> simp [twoRowPencil, Matrix.updateRow_apply,
        Matrix.toBlocks₁₁, vecHead, vecTail, edgeRow0, edgeRow1]
    · fin_cases i <;> simp [twoRowPencil, Matrix.updateRow_apply, Matrix.toBlocks₁₂,
        edgeRow0, edgeRow1]
  · rcases j with j | j <;> simp [twoRowPencil, Matrix.updateRow_apply, Matrix.toBlocks₂₁,
      Matrix.toBlocks₂₂]

/-- The coefficient of t² for a single skew edge is the principal determinant
obtained by deleting its endpoints. If this determinant is zero, the complete
determinant pencil is constant. -/
theorem alternating_edge_pencil (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) F)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i) :
    ∃ s : F, (A.toBlocks₂₂.det = 0 → s = 0) ∧
      ∀ t : F, (Matrix.fromBlocks (A.toBlocks₁₁ + t • !![0, 1; -1, 0])
        A.toBlocks₁₂ A.toBlocks₂₁ A.toBlocks₂₂).det =
        A.det + t * s + t^2 * A.toBlocks₂₂.det := by
  let u := edgeRow0 F ι
  let v := edgeRow1 F ι
  have hab : (Sum.inl (0 : Fin 2) : Fin 2 ⊕ ι) ≠ Sum.inl 1 := by simp
  let s := (A.updateRow (Sum.inl 0) u).det + (A.updateRow (Sum.inl 1) v).det
  have hq : ((A.updateRow (Sum.inl 0) u).updateRow (Sum.inl 1) v).det =
      A.toBlocks₂₂.det := edgeQuadratic A
  refine ⟨s, ?_, ?_⟩
  · intro hbot
    apply alternating_two_row_linear_zero A hab u v _ _ (hq.trans hbot)
    · intro t i
      rw [show twoRowPencil A (Sum.inl 0) (Sum.inl 1) u v t = _ from edgePencil A t]
      rcases i with i | i
      · fin_cases i <;> simp [Matrix.toBlocks₁₁, vecHead, vecTail, hdiag]
      · exact hdiag (Sum.inr i)
    · intro t i j
      rw [show twoRowPencil A (Sum.inl 0) (Sum.inl 1) u v t = _ from edgePencil A t]
      rcases i with i | i <;> rcases j with j | j
      · fin_cases i <;> fin_cases j <;> simp [Matrix.toBlocks₁₁, vecHead, vecTail, hdiag]
        all_goals
          try rw [hskew]
          ring
      · exact hskew (Sum.inl i) (Sum.inr j)
      · exact hskew (Sum.inr i) (Sum.inl j)
      · exact hskew (Sum.inr i) (Sum.inr j)
  · intro t
    rw [← edgePencil A t, det_twoRowPencil A hab, edgeQuadratic]

/-- Over the polynomial ring itself, the same edge pencil has a nonzero
term involving the variable exactly when the complementary principal
determinant is nonzero. -/
theorem polynomial_alternating_edge_pencil (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) F)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i) :
    ∃ s : F, (A.toBlocks₂₂.det = 0 → s = 0) ∧
      (twoRowPencil (A.map (Polynomial.C : F →+* Polynomial F))
        (Sum.inl 0) (Sum.inl 1) (edgeRow0 (Polynomial F) ι)
        (edgeRow1 (Polynomial F) ι) Polynomial.X).det =
        Polynomial.C A.det + Polynomial.X * Polynomial.C s +
          Polynomial.X^2 * Polynomial.C A.toBlocks₂₂.det := by
  obtain ⟨s, hs, hp⟩ := alternating_edge_pencil A hdiag hskew
  let u := edgeRow0 F ι
  let v := edgeRow1 F ι
  have hab : (Sum.inl (0 : Fin 2) : Fin 2 ⊕ ι) ≠ Sum.inl 1 := by simp
  have hc₀ : edgeRow0 (Polynomial F) ι = Polynomial.C ∘ u := by
    funext j
    by_cases hj : j = Sum.inl 1 <;> simp [edgeRow0, u, hj]
  have hc₁ : edgeRow1 (Polynomial F) ι = Polynomial.C ∘ v := by
    funext j
    by_cases hj : j = Sum.inl 0 <;> simp [edgeRow1, v, hj]
  have h₁ := hp 1
  rw [← edgePencil A 1, det_twoRowPencil A hab, edgeQuadratic] at h₁
  have hlinear : (A.updateRow (Sum.inl 0) u).det + (A.updateRow (Sum.inl 1) v).det = s := by
    simpa only [one_pow, one_mul, add_left_inj, add_right_inj, u, v] using h₁
  refine ⟨s, hs, ?_⟩
  rw [hc₀, hc₁, det_polynomial_twoRowPencil _ hab, hlinear, edgeQuadratic]


/-- A single skew edge survives in the determinant exactly when either the
determinant obtained by setting the variable to zero, or the complementary
principal determinant, is nonzero. -/
theorem polynomial_alternating_edge_nonzero_iff (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) F)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i) :
    let B := A.map (Polynomial.C : F →+* Polynomial F)
    (Matrix.fromBlocks (B.toBlocks₁₁ + (Polynomial.X : Polynomial F) • (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) (Polynomial F)))
      B.toBlocks₁₂ B.toBlocks₂₁ B.toBlocks₂₂).det ≠ 0 ↔
      A.det ≠ 0 ∨ A.toBlocks₂₂.det ≠ 0 := by
  dsimp only
  rw [← edgePencil]
  obtain ⟨s, hs, hp⟩ := polynomial_alternating_edge_pencil A hdiag hskew
  rw [hp]
  constructor
  · intro hn
    by_contra! hh
    exact hn (by simp [hh.1, hh.2, hs hh.2])
  · rintro (ha | hb) he
    · apply ha
      simpa [Polynomial.coeff_add, Polynomial.coeff_X_pow_mul']
        using congrArg (fun q : Polynomial F => q.coeff 0) he
    · apply hb
      simpa [Polynomial.coeff_add, Polynomial.coeff_X_pow_mul', Polynomial.coeff_C]
        using congrArg (fun q : Polynomial F => q.coeff 2) he


end Edge


end MatchingRank

