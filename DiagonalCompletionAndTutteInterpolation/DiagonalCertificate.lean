import DiagonalCuts
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Diagonal completion from a matroid matching certificate

The quotient-and-partition certificate used here is the one furnished classically by
Geelen and Iwata, Theorem 4.4. This module proves the implication from that certificate.
-/

open Finset Function Matrix Module

namespace DiagonalRank

variable {F : Type*} [Field F] {N : ℕ} {K : Type*}

private theorem exists_one_functional {I V : Type*} [Fintype I]
    [AddCommGroup V] [Module F V] (v : I → V) (hv : LinearIndependent F v) :
    ∃ ell : V →ₗ[F] F, ∀ i, ell (v i) = 1 := by
  classical
  let B := Pi.basisFun F I
  let f := B.constr F v
  let g := B.constr F (fun _ => (1 : F))
  have hf : Injective f := B.injective_constr_of_linearIndependent hv
  refine ⟨g.comp f.leftInverse, fun i => ?_⟩
  have hfi : f (B i) = v i := B.constr_basis F v i
  have hgi : g (B i) = 1 := B.constr_basis F _ i
  rw [LinearMap.comp_apply, ← hfi, f.leftInverse_apply_of_inj (LinearMap.ker_eq_bot.mpr hf)]
  exact hgi

private theorem exists_supported_in_quotient_ker (U : Submodule F (Fin N → F))
    (p : Fin N → K) (j : K)
    (hdep : ¬ LinearIndependent F
      (fun i : {i // p i = j} => U.mkQ (Pi.single i.val (1 : F)))) :
    ∃ (w : U) (k : Fin N), p k = j ∧ (w : Fin N → F) k ≠ 0 ∧
      ∀ i, p i ≠ j → (w : Fin N → F) i = 0 := by
  classical
  obtain ⟨a, ha, k, hk⟩ := Fintype.not_linearIndependent_iff.mp hdep
  let x : Fin N → F := ∑ i : {i // p i = j}, a i • Pi.single i.val (1 : F)
  have hx : x ∈ U := by
    rw [← U.ker_mkQ, LinearMap.mem_ker]
    simp only [x, map_sum, map_smul]
    exact ha
  have eval (i : Fin N) :
      x i = if hi : p i = j then a ⟨i, hi⟩ else 0 := by
    simp only [x, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    split
    · rename_i hi
      rw [Finset.sum_eq_single (⟨i, hi⟩ : {x // p x = j})]
      · simp
      · intro b _ hb
        have hne : i ≠ b.val := fun h => hb (Subtype.ext h.symm)
        simp [hne]
      · simp
    · rename_i hi
      apply Finset.sum_eq_zero
      intro b _
      have hne : i ≠ b.val := fun h => hi (h.symm ▸ b.property)
      simp [hne]
  refine ⟨⟨x, hx⟩, k.val, k.property, ?_, ?_⟩
  · change x k.val ≠ 0
    rwa [eval, dif_pos k.property]
  · intro i hi
    change x i = 0
    rw [eval, dif_neg hi]

private theorem finrank_finset_sup_le {V : Type*} [AddCommGroup V] [Module F V]
    [FiniteDimensional F V] (T : K → Submodule F V) (s : Finset K) :
    finrank F (s.sup T : Submodule F V) ≤ ∑ j ∈ s, finrank F (T j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    rw [Finset.sup_insert, Finset.sum_insert hj]
    exact (Submodule.finrank_add_le_finrank_add_finrank _ _).trans (Nat.add_le_add_left ih _)

private theorem finrank_le_map_quotient_add (X U : Submodule F (Fin N → F)) :
    finrank F X ≤ finrank F (X.map U.mkQ) + finrank F U := by
  let q := U.mkQ.domRestrict X
  let f : LinearMap.ker q →ₗ[F] U :=
    (X.subtype.comp (LinearMap.ker q).subtype).codRestrict U (fun x => by
      change x.val.val ∈ U
      have hx : x.val.val ∈ LinearMap.ker U.mkQ := x.property
      simpa only [U.ker_mkQ] using hx)
  have hf : Injective f := by
    intro a b h
    apply Subtype.ext
    apply Subtype.ext
    exact congrArg (fun x : U => (x : Fin N → F)) h
  have h₁ := LinearMap.finrank_le_finrank_of_injective hf
  have h₂ := LinearMap.finrank_range_add_finrank_ker q
  rw [show LinearMap.range q = X.map U.mkQ from LinearMap.range_domRestrict _ _] at h₂
  omega

/-- The span in the quotient of all coordinate and matrix columns in one part. -/
def quotientBlockSpan (A : Matrix (Fin N) (Fin N) F) (U : Submodule F (Fin N → F))
    (p : Fin N → K) (j : K) : Submodule F ((Fin N → F) ⧸ U) :=
  Submodule.span F
    (Set.range (fun i : {i // p i = j} => U.mkQ (Pi.single i.val (1 : F))) ∪
     Set.range (fun i : {i // p i = j} => U.mkQ (A.col i.val)))

private theorem column_add_diagonal (A : Matrix (Fin N) (Fin N) F)
    (d : Fin N → F) (i : Fin N) :
    (A + Matrix.diagonal d).col i = A.col i + d i • Pi.single i (1 : F) := by
  funext j
  by_cases h : j = i
  · subst j
    simp [Matrix.col]
  · simp [Matrix.col, h]

/-- Construct a completion of rank at most twice the cost of the given quotient-partition
certificate. The data U and p are explicit input, independently of how they are found. -/
theorem exists_completion_rank_le_twice_certificate [Fintype K]
    (A : Matrix (Fin N) (Fin N) F) (U : Submodule F (Fin N → F))
    (p : Fin N → K) :
    ∃ x : Fin N → F, (A + Matrix.diagonal x).rank ≤
      2 * (finrank F U + ∑ j, finrank F (quotientBlockSpan A U p j) / 2) := by
  classical
  let V := quotientBlockSpan A U p
  let d : K → ℕ := fun j => finrank F (V j)
  let v (j : K) (i : {i // p i = j}) := U.mkQ (Pi.single i.val (1 : F))
  let good (j : K) : Prop := LinearIndependent F (v j)
  let B : Finset K := univ.filter fun j => Odd (d j) ∧ ¬ good j
  have hbad (j : {j // j ∈ B}) : ¬ good j.val := ((mem_filter.mp j.property).2).2
  choose w pivot hpivot hnonzero hsupp using fun j : {j // j ∈ B} =>
    exists_supported_in_quotient_ker U p j.val (hbad j)
  have hli : LinearIndependent F w := by
    rw [Fintype.linearIndependent_iff]
    intro a ha j
    let eval : U →ₗ[F] F := (LinearMap.proj (pivot j)).comp U.subtype
    have he := congrArg eval ha
    simp only [map_sum, map_smul, map_zero, smul_eq_mul] at he
    rw [Finset.sum_eq_single j] at he
    · exact (mul_eq_zero.mp he).resolve_right (hnonzero j)
    · intro i _ hij
      have hn : p (pivot j) ≠ i.val := by
        rw [hpivot j]
        exact fun h => hij (Subtype.ext h.symm)
      have hz : eval (w i) = 0 := hsupp i _ hn
      rw [hz, mul_zero]
    · simp
  have hB : B.card ≤ finrank F U := by simpa using hli.fintype_card_le_finrank
  have hchoose (j : K) : ∃ ell : ((Fin N → F) ⧸ U) →ₗ[F] F,
      good j → ∀ i, ell (v j i) = 1 := by
    by_cases h : good j
    · obtain ⟨ell, hl⟩ := exists_one_functional (v j) h
      exact ⟨ell, fun _ => hl⟩
    · exact ⟨0, fun h' => (h h').elim⟩
  choose ell hell using hchoose
  let x : Fin N → F := fun i => -ell (p i) (U.mkQ (A.col i))
  let C := A + Matrix.diagonal x
  let T (j : K) : Submodule F ((Fin N → F) ⧸ U) :=
    Submodule.span F (Set.range (fun i : {i // p i = j} => U.mkQ (C.col i.val)))
  have hV₁ (j : K) (i : {i // p i = j}) : v j i ∈ V j :=
    Submodule.subset_span (Or.inl ⟨i, rfl⟩)
  have hV₂ (j : K) (i : {i // p i = j}) : U.mkQ (A.col i.val) ∈ V j :=
    Submodule.subset_span (Or.inr ⟨i, rfl⟩)
  have hTle (j : K) : T j ≤ V j := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    change U.mkQ ((A + Matrix.diagonal x).col i.val) ∈ V j
    rw [column_add_diagonal, map_add, map_smul]
    exact (V j).add_mem (hV₂ j i) ((V j).smul_mem _ (hV₁ j i))
  have hTker (j : K) (h : good j) : T j ≤ LinearMap.ker (ell j) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    change U.mkQ (C.col i.val) ∈ LinearMap.ker (ell j)
    rw [LinearMap.mem_ker]
    change ell j (U.mkQ ((A + Matrix.diagonal x).col i.val)) = 0
    rw [column_add_diagonal, map_add, map_smul, map_add, map_smul]
    change ell j (U.mkQ (A.col i.val)) + x i.val • ell j (v j i) = 0
    rw [hell j h i]
    simp [x, i.property]
  have hTlt (j : K) (hj : Odd (d j)) (h : good j) : T j < V j := by
    have hne : Nonempty {i // p i = j} := by
      by_contra! he
      have : IsEmpty {i // p i = j} := he
      have hb : V j = ⊥ := by simp [V, quotientBlockSpan]
      have hz : d j = 0 := by simp [d, hb]
      simp [hz] at hj
    obtain ⟨i⟩ := hne
    refine lt_of_le_not_ge (hTle j) (fun hle => ?_)
    have hz := hTker j h (hle (hV₁ j i))
    rw [LinearMap.mem_ker, hell j h i] at hz
    exact one_ne_zero hz
  have hTdim (j : K) : finrank F (T j) ≤ 2*(d j/2) + (if j ∈ B then 1 else 0) := by
    have hle : finrank F (T j) ≤ d j := Submodule.finrank_mono (hTle j)
    by_cases hodd : Odd (d j)
    · by_cases hg : good j
      · have hlt : finrank F (T j) < d j := Submodule.finrank_lt_finrank_of_lt (hTlt j hodd hg)
        have hmem : j ∉ B := by simp [B, hodd, hg]
        rw [if_neg hmem]
        obtain ⟨k, hk⟩ := hodd
        omega
      · have hmem : j ∈ B := by simp [B, hodd, hg]
        rw [if_pos hmem]
        omega
    · have hev : Even (d j) := Nat.not_odd_iff_even.mp hodd
      have hmem : j ∉ B := by simp [B, hodd]
      rw [if_neg hmem]
      obtain ⟨k, hk⟩ := hev
      omega
  let X := Submodule.span F (Set.range C.col)
  let Y : Submodule F ((Fin N → F) ⧸ U) := univ.sup T
  have hmap : X.map U.mkQ ≤ Y := by
    rw [show X = Submodule.span F (Set.range C.col) from rfl, Submodule.map_span]
    apply Submodule.span_le.mpr
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    exact (Finset.le_sup (f := T) (mem_univ (p i)))
      (Submodule.subset_span ⟨⟨i, rfl⟩, rfl⟩)
  have hY : finrank F Y ≤ 2 * (∑ j, d j/2) + B.card := by
    have hsum : (∑ j : K, (if j ∈ B then 1 else 0)) = B.card := by simp
    calc
      finrank F Y ≤ ∑ j, finrank F (T j) := finrank_finset_sup_le T univ
      _ ≤ ∑ j, (2*(d j/2) + (if j ∈ B then 1 else 0)) :=
        Finset.sum_le_sum fun j _ => hTdim j
      _ = _ := by rw [Finset.sum_add_distrib, ← Finset.mul_sum, hsum]
  have h₁ := finrank_le_map_quotient_add X U
  have h₂ := Submodule.finrank_mono hmap
  refine ⟨x, ?_⟩
  change C.rank ≤ 2 * (finrank F U + ∑ j, d j / 2)
  rw [Matrix.rank_eq_finrank_span_cols]
  change finrank F X ≤ 2 * (finrank F U + ∑ j, d j / 2)
  omega

/-- Combine the certificate bound with the universal singular completion. -/
theorem exists_completion_rank_le_min_certificate [Fintype K]
    (A : Matrix (Fin N) (Fin N) F) (hN : 0 < N)
    (U : Submodule F (Fin N → F)) (p : Fin N → K) :
    ∃ x : Fin N → F, (A + Matrix.diagonal x).rank ≤
      min (N-1) (2 * (finrank F U + ∑ j, finrank F (quotientBlockSpan A U p j) / 2)) := by
  by_cases h : N-1 ≤ 2 * (finrank F U + ∑ j, finrank F (quotientBlockSpan A U p j) / 2)
  · rw [min_eq_left h]
    exact exists_completion_rank_le_pred A hN
  · rw [min_eq_right (le_of_not_ge h)]
    exact exists_completion_rank_le_twice_certificate A U p

/-- A certificate whose cost is at most the rank of a disjoint submatrix gives Helfgott's
balanced cut with the sharper half-defect lower bound. -/
theorem exists_balanced_cut_of_certificate [Fintype K] (n k : ℕ)
    (A : Matrix (Fin (2*n)) (Fin (2*n)) F)
    (h : ∀ d : Fin (2*n) → F, 2*n-k ≤ (A + Matrix.diagonal d).rank)
    (I J : Finset (Fin (2*n))) (hIJ : Disjoint I J)
    (U : Submodule F (Fin (2*n) → F)) (p : Fin (2*n) → K)
    (hcert : finrank F U + (∑ j, finrank F (quotientBlockSpan A U p j) / 2) ≤
      (cut A I J).rank) :
    ∃ S : Finset (Fin (2*n)), S.card = n ∧ n-k/2 ≤ (cut A S Sᶜ).rank := by
  obtain ⟨d, hd⟩ := exists_completion_rank_le_twice_certificate A U p
  exact exists_balanced_cut_ge_half_defect n k A h
    ⟨I, J, d, hIJ, hd.trans (Nat.mul_le_mul_left 2 hcert)⟩

end DiagonalRank
