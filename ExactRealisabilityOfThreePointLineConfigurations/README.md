# Exact realisability of three-point-line configurations

Status: informal, not independently audited.

## Question

Prescribe which triples of n points are collinear, with any two prescribed triples sharing at most one point (a partial Steiner triple system). Is there a point configuration in P²(K) whose collinear triples are **exactly** the prescribed ones? Such a configuration never has four collinear points. Equivalently:
- realise a simple rank-3 matroid all of whose lines have ≤ 3 points;
- dually, find a line arrangement with prescribed triple points and only double points otherwise.

The concurrence-wall theorem (DesarguesForcingAndTheConcurrenceWallAtThree, Theorem A) proves universality only for *faithful* realisations. There, undeclared lines may carry many points, and every realisation of its hard instances does have four or more collinear points (its "virtual lines"). Projective duality turns that theorem into Theorem B, not into a "no four collinear" statement. So the strict version was open in that package.

## Answer

The strict version is universal too.

| | Statement | Status |
|---|---|---|
| Lemma 1.2 | **Concurrency gadget.** Six old points and three new ones with seven 3-point lines (Desargues minus its centre) force three lines to be concurrent at a point that is *not* a point of the configuration. Only faithfulness is used. | proved |
| Lemma 2.6 | **Compilation.** A "typed scheme" whose many-line points are all virtual compiles to a triple system. Generic placement of the private points yields an exact realisation (case analysis; specialisation arguments valid in every characteristic). | proved |
| Lemmas 3.2–3.6 | Translation and homothety gadgets on a virtual number line: values are never points of the configuration. | proved |
| Lemma 4.1 | Offset normal form: every side condition (summands ≠ 0, factors ∉ {0,1}) holds for generic offsets, in every characteristic. | proved |
| **Thm 5.2** | For the instances T(S_F): F has a zero in K ⟺ exact realisation ⟺ faithful realisation. | proved |
| **Thm 5.3** | For every infinite field K, **exact realisability of 3-point-line configurations (no four collinear) is equivalent to Th_∃⁰(K)**, by polynomial-time reductions independent of K. The same holds for every notion between faithful and exact. | proved |
| Cor 6.1 | Over ℚ: Σ⁰₁-complete (uses Bhargava–Burungale). Same over totally real number fields. | proved |
| Cor 6.2 | Over ℝ: ∃ℝ-complete; so is realisability of rank-3 matroids with all lines of size ≤ 3. | proved |
| Cor 6.4 | Dual: arrangements with only double and triple points and prescribed triple points are universal (∃ℝ-complete over ℝ, undecidable over ℚ). | proved |
| Remark 2.9 | Naive gadget chains at points of degree ≥ 5 force an undeclared Desargues collinearity (parity argument), which is why degree is capped at 4 | proved for the stated schedule |

**How it works.** Exactness polices only the points of the configuration. The meet of two lines spanned by configuration points (a *virtual point*) is unconstrained and may lie on any number of such lines. So:
- all number points live as virtual points on one number line;
- every line of the construction is spanned by its own two private points (plus at most one helper);
- every incidence of a virtual point with a third line is forced by the dual Desargues gadget.

Long lines never occur, and four collinear configuration points never occur. The genericity of the private points makes every undeclared triple non-collinear. The only forced collinearities are Desargues' theorem itself, and the schedule of gadgets is chosen so that every forced Desargues line is declared.

## Relation to the Desargues Δ = 3 theorem

- The source package forces *collinearity* by Desargues and pays with undeclared long lines. This package forces *concurrency* by the dual gadget and pays with undeclared multiple points, which exactness allows.
- The construction is self-contained. It does not use the degree-4 input of the source.
- On the hard instances, faithful and exact realisability coincide (Thm 5.2), so the virtual lines were an artefact of the method.
- What is lost: point degree is unbounded here, while Theorem A has degree ≤ 8.

## On the claim "dualizing gives ∃K-completeness of no-four-collinear configurations"

- Dualizing Theorem A gives Theorem B (every point on 3 lines), which allows many collinear points. The claimed corollary does **not** follow by duality.
- The exact statement is nevertheless true, by the different construction given here.
- "Breaks dozens of open problems": no.
  - Extremal questions (no-four-in-line, orchard, general-position subsets) are not decision problems.
  - Oriented versions were already hard: uniform order types, with no three collinear at all, are ∃ℝ-complete (Mnëv; Shor).

## Prior art

- N. Mnëv, P. Shor: universality / ∃ℝ-completeness of order types, including uniform ones.
- B. Sturmfels: Diophantine problems in combinatorial geometry (rank-3 matroids over ℚ).
- E. J. Kim, A. de Mesmay, T. Miltzow (arXiv 2301.03221, opened): rank-3 matroid realisability is ∃ℝ-complete, via von Staudt constructions on a number line that carries all variables, so their matroids have long lines.
- A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg (arXiv 2411.13985): Pappus forcing and ∃ℝ-hardness of faithful rank-3 line representations.
- The source package and its dual gadget (Lemma 1.1 there).

Our search found no published universality theorem for matroids whose lines all have ≤ 3 points, or for arrangements with only double and triple points (there is classification work, e.g. ten-line arrangements, and work on arrangements with only triple points over ℂ).

**Independent same-day proof.** ExactUniversalityOfTriplePointArrangements proves the same main theorem by a different method. It uses three direction points of unbounded degree, "rungs" carrying the values, and no forcing gadgets. It also proves a Murphy's law for the realisation spaces. The two proofs share no lemma. This package contributes:
- the virtual-point / dual-Desargues mechanism;
- the general compilation lemma (Lemma 2.6), which turns any typed scheme into an exact one;
- the fact that faithful and exact realisability coincide on its hard instances;
- the parity obstruction to longer gadget chains.

## Open questions

1. Exactness **and** bounded point degree. Here the helper I and the private points of the number line have unbounded degree; the independent proof also needs points of unbounded degree.
2. Bidegree (3, 3): geometric (n₃)-configurations (question attributed to Pisanski).
3. Stable equivalence over ℝ for these realisation spaces. The fibres of our construction over the solution variety are open dense subsets of affine spaces; for Murphy's law over Spec ℤ, see the independent proof.
4. Is degree ≥ 5 at virtual points possible with two private points per line under some other schedule?

## Credits

G. Desargues; K. G. C. von Staudt; N. Mnëv; P. Shor; B. Sturmfels; E. J. Kim, A. de Mesmay, T. Miltzow; A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg; T. Pisanski; M. Bhargava and A. Burungale (ℤ Diophantine in ℚ). Builds on DesarguesForcingAndTheConcurrenceWallAtThree.
