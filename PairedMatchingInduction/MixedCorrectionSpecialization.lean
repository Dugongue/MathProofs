import UnorderedMarkSpecialization

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

noncomputable def mixedCorrectionPolynomial
    (A K : Matrix n n F) (X : Finset n) (es : List (n × n)) :
    Matrix n n (MvPolynomial (EdgeVariables es) F) :=
  Matrix.of fun i j =>
    if i ∈ X ∧ j ∈ X then C (K i j) else mixedEdgeMatrix A es i j

noncomputable def mixedCorrectionFraction
    (A K : Matrix n n F) (X : Finset n) (es : List (n × n)) :
    Matrix n n (FractionRing (MvPolynomial (EdgeVariables es) F)) :=
  (mixedCorrectionPolynomial A K X es).map (algebraMap _ _)

/-- Removing extra marks at unchanged total rank preserves both ranks of a
rank-additive split obtained by correcting a constant principal block. -/
theorem mixedCorrection_rank_specializes
    (A K : Matrix n n F) (X : Finset n) {es fs : List (n × n)}
    (hm : ∃ φ : MvPolynomial (EdgeVariables fs) F →ₐ[F] MvPolynomial (EdgeVariables es) F,
      ∀ B : Matrix n n F, (mixedEdgeMatrix B fs).map φ = mixedEdgeMatrix B es)
    (hA : ∀ i j, A i j = -A j i) (hK : ∀ i j, K i j = -K j i)
    (hwhole : (mixedFractionMatrix A es).rank = (mixedFractionMatrix A fs).rank)
    (hadd : (mixedFractionMatrix A fs).rank =
      (mixedCorrectionFraction A K X fs).rank +
        (mixedFractionMatrix A fs - mixedCorrectionFraction A K X fs).rank) :
    (mixedCorrectionFraction A K X es).rank = (mixedCorrectionFraction A K X fs).rank ∧
    (mixedFractionMatrix A es - mixedCorrectionFraction A K X es).rank =
      (mixedFractionMatrix A fs - mixedCorrectionFraction A K X fs).rank ∧
    (mixedFractionMatrix A es).rank =
      (mixedCorrectionFraction A K X es).rank +
        (mixedFractionMatrix A es - mixedCorrectionFraction A K X es).rank := by
  obtain ⟨φ, hφ⟩ := hm
  let P := mixedEdgeMatrix A fs
  let Q := mixedCorrectionPolynomial A K X fs
  have hP : ∀ i j, P i j = -P j i := mixedEdgeMatrix_skew A hA fs
  have hQ (i j : n) : Q i j = -Q j i := by
    change (if i ∈ X ∧ j ∈ X then C (K i j) else P i j) =
      -(if j ∈ X ∧ i ∈ X then C (K j i) else P j i)
    by_cases hi : i ∈ X ∧ j ∈ X
    · rw [if_pos hi, if_pos hi.symm, hK i j, map_neg]
    · rw [if_neg hi, if_neg (fun hj => hi hj.symm), hP i j]
  have hPQ (i j : n) : (P - Q) i j = -(P - Q) j i := by
    simp only [Matrix.sub_apply, hP i j, hQ i j]
    abel
  have hmapQ : Q.map φ = mixedCorrectionPolynomial A K X es := by
    apply Matrix.ext
    intro i j
    change φ (if i ∈ X ∧ j ∈ X then C (K i j) else P i j) =
      if i ∈ X ∧ j ∈ X then C (K i j) else mixedEdgeMatrix A es i j
    split
    · exact algHom_C _ _
    · exact congrArg (fun B : Matrix n n (MvPolynomial (EdgeVariables es) F) => B i j) (hφ A)
  let u := algebraMap (MvPolynomial (EdgeVariables fs) F) (FractionRing (MvPolynomial (EdgeVariables fs) F))
  let v := algebraMap (MvPolynomial (EdgeVariables es) F) (FractionRing (MvPolynomial (EdgeVariables es) F))
  let w := v.comp φ.toRingHom
  have huP : P.map u = mixedFractionMatrix A fs := rfl
  have huQ : Q.map u = mixedCorrectionFraction A K X fs := rfl
  have hwP : P.map w = mixedFractionMatrix A es := by
    change (P.map φ).map v = _
    rw [show P.map φ = mixedEdgeMatrix A es from hφ A]
    rfl
  have hwQ : Q.map w = mixedCorrectionFraction A K X es := by
    change (Q.map φ).map v = _
    rw [hmapQ]
    rfl
  have hmapu : (P - Q).map u = P.map u - Q.map u := by
    apply Matrix.ext
    intro i j
    exact map_sub u (P i j) (Q i j)
  have hmapw : (P - Q).map w = P.map w - Q.map w := by
    apply Matrix.ext
    intro i j
    exact map_sub w (P i j) (Q i j)
  have hsumu : Q.map u + (P - Q).map u = P.map u := by
    rw [hmapu]
    abel
  have hsumw : Q.map w + (P - Q).map w = P.map w := by
    rw [hmapw]
    abel
  have hadd' : (Q.map u + (P - Q).map u).rank = (Q.map u).rank + ((P - Q).map u).rank := by
    rw [hsumu, hmapu, huP, huQ]
    exact hadd
  have hspec' : (Q.map w + (P - Q).map w).rank = (Q.map u + (P - Q).map u).rank := by
    rw [hsumw, hsumu, hwP, huP]
    exact hwhole
  have hout := fraction_rank_pair_eq_of_sum_specialization Q (P - Q) hQ hPQ φ.toRingHom hadd' hspec'
  change (Q.map w).rank = (Q.map u).rank ∧ ((P - Q).map w).rank = ((P - Q).map u).rank ∧
    (Q.map w + (P - Q).map w).rank = (Q.map w).rank + ((P - Q).map w).rank at hout
  rw [hsumw, hmapw, hmapu, hwP, hwQ, huP, huQ] at hout
  exact hout

end MatchingRank
