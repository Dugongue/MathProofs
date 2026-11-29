import MatchedUnion
import PrincipalSets

/-!
# The maximal-class odd block for mixed alternating matrices

A partition of the vertices into marked cliques supplies the maximal odd-class
selection in Geelen–Iwata, Proposition 3.2. The ranks are taken over the fraction
field of the natural ring of independent edge indeterminates.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Fintype n] [Field F]

/-- Evaluate the mixed matrix in the fraction field of all its edge variables. -/
noncomputable def mixedFractionMatrix (A : Matrix n n F) (es : List (n × n)) :
    Matrix n n (FractionRing (MvPolynomial (EdgeVariables es) F)) :=
  (mixedEdgeMatrix A es).map (algebraMap _ _)

omit [Fintype n] in
private theorem mixed_fraction_principal_det_iff (A : Matrix n n F) (es : List (n × n))
    (s : Finset n) :
    (principal (mixedFractionMatrix A es) s).det ≠ 0 ↔
      (principal (mixedEdgeMatrix A es) s).det ≠ 0 := by
  let j : MvPolynomial (EdgeVariables es) F →+*
      FractionRing (MvPolynomial (EdgeVariables es) F) := algebraMap _ _
  change (j.mapMatrix (principal (mixedEdgeMatrix A es) s)).det ≠ 0 ↔ _
  rw [← RingHom.map_det]
  exact map_ne_zero_iff j (IsFractionRing.injective (MvPolynomial (EdgeVariables es) F)
    (FractionRing (MvPolynomial (EdgeVariables es) F)))

omit [Fintype n] in
private theorem disjoint_pair_erase_left (s : Finset n) {a b : n} (hb : b ∉ s) :
    Disjoint ({a,b} : Finset n) (s.erase a) := by
  rw [Finset.disjoint_left]
  intro x hpair hxs
  rcases Finset.mem_insert.mp hpair with (rfl | hpair)
  · exact (Finset.mem_erase.mp hxs).1 rfl
  · exact hb ((Finset.mem_singleton.mp hpair) ▸ (Finset.mem_erase.mp hxs).2)

omit [Fintype n] in
private theorem even_card_erase_of_odd (s : Finset n) (a : n) (ha : a ∈ s)
    (h : Odd s.card) : Even (s.erase a).card := by
  rw [Finset.card_erase_of_mem ha]
  obtain ⟨k,hk⟩ := h
  exact ⟨k,by omega⟩

omit [Fintype n] in
private theorem union_pair_erase_eq (Y X Z : Finset n) {a b : n} (ha : a ∈ X) (hb : b ∈ Z) :
    ((Y ∪ {a,b}) ∪ X.erase a) ∪ Z.erase b = Y ∪ (X ∪ Z) := by
  have hs₁ : ({a} : Finset n) ∪ X.erase a = X := by rw [Finset.singleton_union, Finset.insert_erase ha]
  have hs₂ : ({b} : Finset n) ∪ Z.erase b = Z := by rw [Finset.singleton_union, Finset.insert_erase hb]
  calc
    ((Y ∪ {a,b}) ∪ X.erase a) ∪ Z.erase b =
        Y ∪ ((({a} : Finset n) ∪ X.erase a) ∪ (({b} : Finset n) ∪ Z.erase b)) := by
      ext x
      simp only [Finset.mem_union, Finset.mem_insert, Finset.mem_singleton]
      tauto
    _ = _ := by rw [hs₁,hs₂]

set_option maxHeartbeats 950000 in
/-- Every class omitted by a largest nonsingular union of marked clique classes is odd,
and omitting that class's rows preserves the rank on the exterior columns. -/
theorem omitted_class_is_odd_and_preserves_exterior_rank
    {c : Type*} [DecidableEq c] (P : c → Finset n)
    (hdis : Pairwise fun i j => Disjoint (P i) (P j))
    (hcover : ∀ x : n, ∃ i, x ∈ P i)
    (A : Matrix n n F) (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i)
    (es : List (n × n)) (hclique : ∀ i, MarkedClique es (P i))
    (T : Finset c) (hT : (principal (mixedEdgeMatrix A es) (T.biUnion P)).det ≠ 0)
    (hmax : ∀ U : Finset c,
      (principal (mixedEdgeMatrix A es) (U.biUnion P)).det ≠ 0 → U.card ≤ T.card)
    (i : c) (hi : i ∉ T) :
    Odd (P i).card ∧
    ( (mixedFractionMatrix A es).submatrix id (Subtype.val : ↥(P i)ᶜ → n)).rank =
      (principal (mixedFractionMatrix A es) (P i)ᶜ).rank := by
  let Y := T.biUnion P
  let G := mixedFractionMatrix A es
  have hGY : (principal G Y).det ≠ 0 := (mixed_fraction_principal_det_iff A es Y).mpr hT
  have hout (j : c) (hj : j ∉ T) : Disjoint Y (P j) := by
    rw [Finset.disjoint_left]
    intro a ha hab
    obtain ⟨k,hk,hak⟩ := Finset.mem_biUnion.mp ha
    have hkj : k ≠ j := fun h => hj (h ▸ hk)
    exact Finset.disjoint_left.mp (hdis hkj) hak hab
  have hodd (j : c) (hj : j ∉ T) : Odd (P j).card := by
    by_contra! hnot
    have heven : Even (P j).card := Nat.not_odd_iff_even.mp hnot
    obtain ⟨M,hM,hcov⟩ := exists_perfect_markedMatching_of_even_clique es (P j)
      (hclique j) heven
    have hm := mixed_det_union_ne_zero_of_perfect_matching A hdiag hskew es Y (P j)
      (hout j hj) hT M hM hcov
    have hdet : (principal (mixedEdgeMatrix A es) ((insert j T).biUnion P)).det ≠ 0 := by
      rw [Finset.biUnion_insert, Finset.union_comm]
      exact hm
    have hh := hmax _ hdet
    rw [Finset.card_insert_of_notMem hj] at hh
    omega
  refine ⟨hodd i hi, ?_⟩
  have hYsub : Y ⊆ (P i)ᶜ := by
    intro x hx
    exact Finset.mem_compl.mpr fun h => Finset.disjoint_left.mp (hout i hi) hx h
  apply exterior_rank_eq_of_border_rank_le G (P i) Y hYsub hGY
  by_contra! hr
  let Z := (Y ∪ P i)ᶜ
  have hYZ : Y ∪ Z = (P i)ᶜ := by
    ext x
    simp only [Z, Finset.mem_union, Finset.mem_compl]
    have hd : ¬(x ∈ Y ∧ x ∈ P i) := fun h => Finset.disjoint_left.mp (hout i hi) h.1 h.2
    tauto
  have hb : Y.card <
      (G.submatrix (Subtype.val : ↥(Y∪P i) → n) (Subtype.val : ↥(Y∪Z) → n)).rank := by
    rwa [hYZ]
  have hdz : Disjoint (Y ∪ P i) Z :=
    Finset.disjoint_left.mpr fun _ h₁ h₂ => Finset.mem_compl.mp h₂ h₁
  have hGdiag (a : n) : G a a = 0 := by
    change algebraMap _ _ (mixedEdgeMatrix A es a a) = 0
    rw [mixedEdgeMatrix_diag A hdiag es a, map_zero]
  have hGskew (a b : n) : G a b = -G b a := by
    change algebraMap _ _ (mixedEdgeMatrix A es a b) = -algebraMap _ _ (mixedEdgeMatrix A es b a)
    rw [mixedEdgeMatrix_skew A hskew es a b, map_neg]
  obtain ⟨a,ha,b,hbZ,hdet⟩ := exists_principal_extension_finset G hGdiag hGskew
    Y (P i) Z (hout i hi) (Finset.disjoint_union_left.mp hdz).1
      (Finset.disjoint_union_left.mp hdz).2 hGY hb
  have hbY : b ∉ Y := fun hb => Finset.disjoint_left.mp hdz
    (Finset.mem_union_left _ hb) hbZ
  have hbi : b ∉ P i := fun hb => Finset.disjoint_left.mp hdz
    (Finset.mem_union_right _ hb) hbZ
  obtain ⟨j,hbj⟩ := hcover b
  have hji : j ≠ i := fun h => hbi (h ▸ hbj)
  have hj : j ∉ T := fun ht => hbY (Finset.mem_biUnion.mpr ⟨j,ht,hbj⟩)
  let Y' := Y ∪ ({a,b} : Finset n)
  let A' := (P i).erase a
  let B' := (P j).erase b
  have hY' : (principal (mixedEdgeMatrix A es) Y').det ≠ 0 :=
    (mixed_fraction_principal_det_iff A es Y').mp hdet
  have ha' : a ∉ P j := fun h => Finset.disjoint_left.mp (hdis hji.symm) ha h
  have hY'A : Disjoint Y' A' := Finset.disjoint_union_left.mpr
    ⟨(hout i hi).mono_right (Finset.erase_subset _ _), disjoint_pair_erase_left _ hbi⟩
  have hY'B : Disjoint Y' B' := Finset.disjoint_union_left.mpr
    ⟨(hout j hj).mono_right (Finset.erase_subset _ _), by
      rw [Finset.pair_comm a b]
      exact disjoint_pair_erase_left _ ha'⟩
  have hAB : Disjoint A' B' := (hdis hji.symm).mono
    (Finset.erase_subset _ _) (Finset.erase_subset _ _)
  have hA'c : MarkedClique es A' := fun a ha b hb hab =>
    hclique i a ((Finset.mem_erase.mp ha).2) b ((Finset.mem_erase.mp hb).2) hab
  have hB'c : MarkedClique es B' := fun a ha b hb hab =>
    hclique j a ((Finset.mem_erase.mp ha).2) b ((Finset.mem_erase.mp hb).2) hab
  obtain ⟨M,hM,hMc⟩ := exists_perfect_markedMatching_of_even_clique es A'
    hA'c (even_card_erase_of_odd (P i) a ha (hodd i hi))
  obtain ⟨N,hN,hNc⟩ := exists_perfect_markedMatching_of_even_clique es B'
    hB'c (even_card_erase_of_odd (P j) b hbj (hodd j hj))
  have hfirst := mixed_det_union_ne_zero_of_perfect_matching A hdiag hskew es
    Y' A' hY'A hY' M hM hMc
  have hsecond := mixed_det_union_ne_zero_of_perfect_matching A hdiag hskew es
    (Y' ∪ A') B' (Finset.disjoint_union_left.mpr ⟨hY'B,hAB⟩) hfirst N hN hNc
  have hsets : (Y' ∪ A') ∪ B' = (insert i (insert j T)).biUnion P := by
    change ((Y ∪ {a,b}) ∪ (P i).erase a) ∪ (P j).erase b = _
    rw [union_pair_erase_eq Y (P i) (P j) ha hbj, Finset.biUnion_insert, Finset.biUnion_insert]
    change Y ∪ (P i ∪ P j) = P i ∪ (P j ∪ Y)
    ac_rfl
  have hd : (principal (mixedEdgeMatrix A es) ((insert i (insert j T)).biUnion P)).det ≠ 0 := by
    rw [← hsets]
    exact hsecond
  have hcontra := hmax _ hd
  have hijT : i ∉ insert j T := by simp [hi,hji.symm]
  rw [Finset.card_insert_of_notMem hijT, Finset.card_insert_of_notMem hj] at hcontra
  omega

/-- When the full mixed matrix is singular, a marked-clique partition always gives
an odd class with the exterior-rank equality. If there are no singleton classes,
that odd class has at least three vertices and hence gives a proper rank split. -/
theorem exists_odd_class_preserving_exterior_rank
    {c : Type*} [Fintype c] [DecidableEq c] (P : c → Finset n)
    (hdis : Pairwise fun i j => Disjoint (P i) (P j))
    (hcover : ∀ x : n, ∃ i, x ∈ P i)
    (A : Matrix n n F) (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i)
    (es : List (n × n)) (hclique : ∀ i, MarkedClique es (P i))
    (hsing : (principal (mixedEdgeMatrix A es) Finset.univ).det = 0) :
    ∃ i : c, Odd (P i).card ∧
      ((mixedFractionMatrix A es).submatrix id (Subtype.val : ↥(P i)ᶜ → n)).rank =
        (principal (mixedFractionMatrix A es) (P i)ᶜ).rank := by
  classical
  let Good := (Finset.univ : Finset (Finset c)).filter
    (fun U => (principal (mixedEdgeMatrix A es) (U.biUnion P)).det ≠ 0)
  have h₀ : (principal (mixedEdgeMatrix A es) ((∅ : Finset c).biUnion P)).det ≠ 0 := by
    have he : (∅ : Finset c).biUnion P = ∅ := by simp
    rw [he, Matrix.det_isEmpty]
    exact one_ne_zero
  have hG : Good.Nonempty := ⟨∅, Finset.mem_filter.mpr ⟨Finset.mem_univ _,h₀⟩⟩
  obtain ⟨T,hT,hmax⟩ := Finset.exists_max_image Good Finset.card hG
  have hdT := (Finset.mem_filter.mp hT).2
  have hmax' (U : Finset c) (hU : (principal (mixedEdgeMatrix A es) (U.biUnion P)).det ≠ 0) :
      U.card ≤ T.card := hmax U (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hU⟩)
  have hc : (Finset.univ : Finset c).biUnion P = Finset.univ := by
    apply Finset.eq_univ_iff_forall.mpr
    intro x
    obtain ⟨j,hx⟩ := hcover x
    exact Finset.mem_biUnion.mpr ⟨j,Finset.mem_univ _,hx⟩
  have ho : ∃ i, i ∉ T := by
    by_contra! hall
    have hT' : T = Finset.univ := Finset.eq_univ_iff_forall.mpr hall
    rw [hT',hc] at hdT
    exact hdT hsing
  obtain ⟨i,hi⟩ := ho
  exact ⟨i, omitted_class_is_odd_and_preserves_exterior_rank P hdis hcover A hdiag hskew
    es hclique T hdT hmax' i hi⟩

end MatchingRank
