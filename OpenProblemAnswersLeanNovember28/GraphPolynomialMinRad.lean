import Mathlib

/-!
# An eight-vertex counterexample to the graph-polynomial minimum conjecture

The question was proposed in the comments of
https://mathoverflow.net/questions/337187/chromatic-number-and-graph-polynomial#comment843286_337289.
For the Möbius ladder on eight vertices, the chromatic number is three, while the
exponent vector (0, 2, 2, 0, 2, 2, 2, 2) has one distinct positive exponent and
coefficient two in the graph polynomial.
-/

open scoped BigOperators

namespace GraphPolynomialMinRad

/-- The graph polynomial with each edge listed from its smaller endpoint. -/
noncomputable def graphPolynomial {n : ℕ} (G : SimpleGraph (Fin n)) :
    MvPolynomial (Fin n) ℤ := by
  classical
  exact ∏ p ∈ (Finset.univ.filter (fun p : Fin n × Fin n => p.1 < p.2 ∧ G.Adj p.1 p.2)),
    (MvPolynomial.X p.1 - MvPolynomial.X p.2)

/-- Count the distinct positive exponents in a monomial. -/
def exponentRad {n : ℕ} (d : Fin n → ℕ) : ℕ :=
  ((Finset.univ.image d).erase 0).card

private def edgePairs : List (Fin 8 × Fin 8) :=
  [(0, 1), (0, 4), (0, 7), (1, 2), (1, 5), (2, 3), (2, 6), (3, 4),
    (3, 7), (4, 5), (5, 6), (6, 7)]

private def ladder : SimpleGraph (Fin 8) where
  Adj u v := (u, v) ∈ edgePairs ∨ (v, u) ∈ edgePairs
  symm := by
    constructor
    intro u v h
    exact h.symm
  loopless := by
    constructor
    intro v
    fin_cases v <;> decide

private instance : DecidableRel ladder.Adj :=
  fun u v => inferInstanceAs (Decidable ((u, v) ∈ edgePairs ∨ (v, u) ∈ edgePairs))

private theorem edgePairs_eq :
    (Finset.univ.filter (fun p : Fin 8 × Fin 8 => p.1 < p.2 ∧ ladder.Adj p.1 p.2)) =
      edgePairs.toFinset := by
  decide

private theorem graphPolynomial_ladder :
    graphPolynomial ladder =
      (edgePairs.map (fun p => MvPolynomial.X p.1 - MvPolynomial.X p.2)).prod := by
  unfold graphPolynomial
  rw [Finset.filter_congr_decidable _ _ _]
  rw [edgePairs_eq]
  exact List.prod_toFinset _ (by decide)

private def coeffRec {n : ℕ} : List (Fin n × Fin n) → (Fin n → ℕ) → ℤ
  | [], d => if ∀ v, d v = 0 then 1 else 0
  | (u, v) :: es, d =>
    (if d u ≠ 0 then coeffRec es (Function.update d u (d u - 1)) else 0) -
    (if d v ≠ 0 then coeffRec es (Function.update d v (d v - 1)) else 0)

private theorem update_exponent {n : ℕ} (d : Fin n →₀ ℕ) (i : Fin n) :
    ((d - Finsupp.single i 1 : Fin n →₀ ℕ) : Fin n → ℕ) =
      Function.update (⇑d) i (d i - 1) := by
  funext j
  by_cases h : j = i
  · subst j
    simp [Finsupp.tsub_apply]
  · simp [Finsupp.tsub_apply, h, Function.update_of_ne]

private theorem coeff_product {n : ℕ} (es : List (Fin n × Fin n)) (d : Fin n →₀ ℕ) :
    MvPolynomial.coeff d
      ((es.map (fun p => MvPolynomial.X p.1 - MvPolynomial.X p.2)).prod :
        MvPolynomial (Fin n) ℤ) = coeffRec es d := by
  induction es generalizing d with
  | nil =>
    simp [coeffRec, MvPolynomial.coeff_one, Finsupp.ext_iff, eq_comm]
  | cons p es ih =>
    obtain ⟨u, v⟩ := p
    simp only [List.map_cons, List.prod_cons, coeffRec]
    rw [mul_comm, mul_sub, MvPolynomial.coeff_sub,
      MvPolynomial.coeff_mul_X', MvPolynomial.coeff_mul_X']
    simp only [Finsupp.mem_support_iff, ih, update_exponent]

private def exponents : Fin 8 → ℕ :=
  fun v => if v = 0 ∨ v = 3 then 0 else 2

private noncomputable def monomialExponents : Fin 8 →₀ ℕ :=
  Finsupp.indicator Finset.univ (fun v _ => exponents v)

private theorem coe_monomialExponents : (⇑monomialExponents) = exponents := by
  funext v
  simp [monomialExponents, Finsupp.indicator_apply]

private theorem ladder_coefficient :
    MvPolynomial.coeff monomialExponents (graphPolynomial ladder) = 2 := by
  rw [graphPolynomial_ladder, coeff_product, coe_monomialExponents]
  decide

private theorem ladder_cubic (v : Fin 8) : Nat.card (ladder.neighborSet v) = 3 := by
  rw [Nat.card_eq_fintype_card, ladder.card_neighborSet_eq_degree, SimpleGraph.degree,
    ladder.neighborFinset_eq_filter]
  exact (show ∀ v : Fin 8, (Finset.univ.filter (ladder.Adj v)).card = 3 by decide) v

private def coloring : Fin 8 → Fin 3 := ![0, 1, 0, 1, 2, 0, 1, 2]

private theorem ladder_chromaticNumber : ladder.chromaticNumber = 3 := by
  change ladder.chromaticNumber = (2 : ℕ) + 1
  apply SimpleGraph.chromaticNumber_eq_iff_colorable_not_colorable.mpr
  constructor
  · refine ⟨SimpleGraph.Coloring.mk coloring ?_⟩
    have valid : ∀ (u v : Fin 8), ladder.Adj u v → coloring u ≠ coloring v := by decide
    exact fun {u v} => valid u v
  · rintro ⟨c⟩
    have h01 := c.valid (show ladder.Adj 0 1 by decide)
    have h12 := c.valid (show ladder.Adj 1 2 by decide)
    have h23 := c.valid (show ladder.Adj 2 3 by decide)
    have h34 := c.valid (show ladder.Adj 3 4 by decide)
    have h04 := c.valid (show ladder.Adj 0 4 by decide)
    simp only [ne_eq, Fin.ext_iff] at h01 h12 h23 h34 h04
    omega

/-- A cubic graph of chromatic number three with a supported monomial of radius one. -/
theorem minRadCounterexample :
    ∃ (G : SimpleGraph (Fin 8)) (d : Fin 8 →₀ ℕ),
      (∀ v, Nat.card (G.neighborSet v) = 3) ∧
        G.chromaticNumber = 3 ∧ MvPolynomial.coeff d (graphPolynomial G) = 2 ∧
        exponentRad d = 1 := by
  refine ⟨ladder, monomialExponents, ladder_cubic, ladder_chromaticNumber,
    ladder_coefficient, ?_⟩
  rw [coe_monomialExponents]
  decide

end GraphPolynomialMinRad
