# The feasible ladder: cancellation, absorption, order and interaction

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md). The two dichotomy theorems used as black boxes (Bulatov–Zhuk for decision, Bulatov / Dyer–Richerby for counting) are cited, not re-proved.

## The question

The Manin / Hexagon programme produced many local complexity laws on the feasible side: the Clifford law for linear monoid equations, the positive-shadow law, the feasible shadow of undecidability thresholds, constant-box NP-completeness for every nonzero bilinear map, the parity obstruction to parsimony, the "real place decides" table for quadric families, the mean-payoff falsifier, the average-case results (bilinear hashes are SIS; NP-hard Manin families are generically easy). Is there one statement that predicts, from the same interface data, whether a problem is in P, NP-complete, #P-complete, or easy on average, and that also explains where the undecidable rung sits?

A natural first guess is: "the decidability threshold, boxed, is the NP-completeness threshold, and the counting threshold is one port lower". The first half is **false** over integer boxes (linear systems are decidable in polynomial time unboxed and NP-complete boxed). The second half is **true** in a precise sense, and it is the visible part of a four-rung ladder.

## The law

Four ingredients are read off a format (a language of atomic relations over a structure, with its box shadows):

- **C, cancellation.** Every pp-definable binary relation is rectangular; equivalently (Dyer–Richerby, Lemma 5) the box template has a Mal'tsev polymorphism. Model: cosets of abelian groups.
- **A, absorption.** A semilattice polymorphism (idempotent closure, a greatest solution). Model: (B, ∨), the idempotents of a Clifford monoid, max.
- **O, order (positivity).** The 1-in-3 relation on a two-element set is pp-constructible. Model: a box on an additive read-out, a weight-one element (a homomorphism onto T = {0, 1, ∞}), a definite real place.
- **I, interaction.** A pp-definable biadditive map of infinite order on an infinite finitely generated additive read-out (the product gate of the universality side).

> **Ladder law.**
> 1. *Counting rung.* Counting is in FP only if C holds; one non-rectangular relation, already binary (two ports), makes counting #P-complete. With C, counting is in FP exactly under strong balance (Bulatov; Dyer–Richerby, Theorem 28), and always for coset templates of abelian groups.
> 2. *Decision rung.* Decision is in P iff the box template is Taylor (Bulatov; Zhuk). C alone or A alone gives P; O gives NP-completeness, and needs a three-port gate.
> 3. *Universality rung.* Unboxed, I gives Σ⁰₁-completeness (Manin 7.2 and its universality-side generalisations); interface degree ≤ 1 stays decidable.
> 4. *Average rung (conjecture).* Natural distributions are hard only where C and O meet (short vectors in cosets: SIS/LWE). Families whose worst-case hardness comes from I or from O alone are generically easy.
>
> **Descent.** Each rung down needs one ingredient less, and the boxed rungs cannot see I: Σ⁰₁ needs C + I on an infinite read-out; NP needs O with a three-port additive gate (I is irrelevant once a box is present); #P needs one non-rectangular two-port gate, supplied by A or by O; FP is C (plus balance). In every ring the zero of multiplication is an A-type gate (xy = 0 is not rectangular), so **every ring shadow is counting-hard one port below where it becomes decision-hard**.

## New results proved here

| # | Statement | Status |
|---|---|---|
| 1 | **Counting Clifford law.** For a finite commutative monoid M, counting solutions of linear systems over M is in FP if M is a group and #P-complete otherwise, already for the one equation shape x + y = e (e a nonzero idempotent), and parsimoniously from independent sets for two-sided systems. Decision is in P iff M is Clifford (Klíma–Tesson–Thérien). So exactly the Clifford non-groups (semilattices, groups with zero, (ℤ/n, ·) for squarefree n) have P decision and #P-complete counting | proved |
| 2 | **Ring shadows.** For every finite ring R ≠ 0, counting solutions of homogeneous one-product systems x_i y_j = 0 is #P-complete, while every such system is solvable. Over a fixed finite field F_q, one-product systems x_i y_j = c_ij are decided in polynomial time, and two-product systems are NP-complete | proved |
| 3 | **Box creates order.** If a structure pp-defines x + y = z on an infinite cancellative read-out containing 0 and 1, every box [0, N] (N ≥ 1) and every symmetric box pp-defines 1-in-3 on {0, 1}; boxed decision is NP-complete and boxed counting #P-complete although the unboxed problem may be in P | proved (elementary) |
| 4 | **Absorption plus cancellation on a discrete order creates order.** In (ℤ; +, max, 0, 1) the positive cone and {0, 1} are pp-definable, so the ∃-problem is NP-complete even though (ℤ; +) and (ℤ; max, x ↦ x + c) are each in P / NP ∩ coNP | proved (recovers Theorem 3 of MeanPayoffGamesAndTheOperationLaws) |
| 5 | **Separation table.** Each adjacent pair of rungs is separated by an explicit natural format: Clifford non-groups (P, #P-c); ring one-product systems (P, #P-c); boxed linear systems (decidable unboxed, NP-c boxed); unboxed degree 2 (Σ⁰₁-c, NP-c boxed, #P-c counts) | proved from 1–4 and cited packages |

## Verdict on the candidate statements

| Candidate | Verdict |
|---|---|
| "The decidability threshold, boxed, is the NP-completeness threshold" | **False** over integer boxes: degree 1 is decidable (in P) unboxed and NP-complete boxed (Theorem 3). The box adds O and lowers the threshold by one degree. **True** for positivity-free residue shadows: over F_q, degree ≤ 1 is in P and degree-2 systems are NP-complete, matching the unboxed degree threshold |
| "The counting threshold is one port lower" | **True** in the Boolean shadow (Schaefer: binary Boolean relations are bijunctive, so decision needs three ports; Creignou–Hermann: one binary non-affine relation is #P-complete) and in every ring shadow (Theorem 2). **False** for thresholds measured in unknowns: two-unknown quadratics are both NP-complete (Manders–Adleman) and #P-complete (PointCountsOfTwoUnknownQuadraticsAndTodasTheorem) |
| "Polymorphisms see complexity, not decidability" (TermConditionsVersusPolymorphismConditions) | **Sharpened**: the two boxed rungs are clone invariants (Taylor, Mal'tsev); the universality rung (I) is not, because a box collapses it |

## Recovery table

| Earlier local law (package) | Rung and ingredient | How it follows |
|---|---|---|
| Clifford law (CliffordLawForLinearMonoidEquations) | decision; C ⊔ A vs O | union of groups = C glued to A along a semilattice ⇒ Taylor; weight-one element = O |
| Positive shadow (PositiveShadowCancellationLaw) | O vs C | positive semirings map onto 𝔹 (O); rings have no such map, and cancellation gives determinant-type algorithms |
| Idempotence caps only through closure (IdempotenceCapsOnlyThroughClosure) | A | absorption helps only as a polymorphism; products of unknowns are never closed |
| Term vs polymorphism conditions (TermConditionsVersusPolymorphismConditions) | boxed rungs are clone invariants | Taylor / Mal'tsev; I invisible to clones |
| Interface degree law (InterfaceDegreeLawForCombinedOperationTheories) | universality | degree ≤ 1 = no I |
| Feasible Manin (FeasibleManinBilinearSystems) | decision, counting | B-systems contain an additive read-out; the constant box adds O (Theorem 3); counts κ·#SAT |
| Parity obstruction (FeasibleManinBilinearSystems, Thm 3.2) | modular counting | torsion units of C act on O-stable boxes (OneTermBilinearSystemsSeparateCountingFromDecision, §units) |
| Feasible shadow (FeasibleShadowOfUndecidabilityThresholds) | box threshold below undecidability threshold | O enters with the box, I is not needed; the hidden-rank criterion is the bounded-dimension case of C + O (Lenstra) |
| Box shadows are not invariants (BoxShadowsAreNotInvariantsOfTheProblem) | consistency | the rungs are properties of templates (formats), not of the c.e. set |
| Locally finite congruence-modular dichotomy (repository) | decision | the abelian/nilpotent side is C; the rest is non-Taylor |
| Boolean gadget transfer law (BooleanGadgetTransferLaw) | O | both of its sources (self-bounding 3-CNF gadget, idempotent retract onto 𝔹) are pp-constructions of O |
| Archimedean compactness (ArchimedeanCompactnessLaw), definite vs indefinite quadrics (QuadricFibresDefiniteVersusIndefinite, IndefiniteTernaryQuadricFamiliesAndTheQuadricDichotomy) | O at the real place | a compact (definite) real locus is a built-in box: NP-complete; indefinite rank ≥ 3 has strong approximation (adelic cancellation): NP ∩ coNP |
| Mean-payoff games (MeanPayoffGamesAndTheOperationLaws) | A + C on an infinite chain | finite shadow ⇒ P; the infinite chain ℤ ∪ {−∞} with translations sits between rungs; adding + creates O (Theorem 4) |
| Point counts: (2 unknowns, degree 2) #P threshold; Barvinok for fixed dimension (PointCountsOfTwoUnknownQuadraticsAndTodasTheorem) | counting | fixed dimension = bounded C + O (FP); growing dimension = O |
| Average case: B-hash = SIS (SISHashesFromFixedBilinearMaps); generic Hasse principle at wide shapes (GenericDecidabilityOfManinSystemsAtFixedShape); NP-hard Manin families generically easy (RandomPellTypeEquationsOnAverage, DefiniteQuadricFamiliesOnAverage) | average rung | hardness on average only at C + O; I-rung and O-only families generically easy |
| Normal-subgroup orbit law and scalar absorption (NormalSubgroupOrbitLaw, ScalarAbsorptionLawForSpecialLinearOrbitProblems) | C | the charge lives in an abelian group: its part of the problem is Smith-form linear algebra; the residual hardness is orbit search, not charge |

## Stress tests

| Test | Outcome |
|---|---|
| Mean-payoff games | Not a counterexample: the template is infinite; the law's finite-shadow clauses do not apply, and the problem sits in NP ∩ coNP between the rungs. Adding + creates O and NP-completeness, as predicted |
| Planar perfect matchings (Kasteleyn) | Not a counterexample: "exactly one" at every vertex is O, yet counting is in FP on planar graphs. The law is about formats with free reuse of variables (CSP); holographic and planar Holant problems escape it |
| Hard hexagons (Baxter) | Not a counterexample: an A-type model with an exactly solvable lattice entropy. The law is a worst-case statement over arbitrary interaction graphs, not about translation-invariant lattices |
| Stabiliser states (Gottesman–Knill) | Consistent: affine supports with quadratic phases are the weighted form of the C rung (Cai–Lu–Xia) |
| Pell family x² − b y² = a (NP-hard, Las Vegas) | Partial: no box and no compact real place, yet NP-hard. The hardness is a subset-product in a growing class group; the law reads the archimedean size of units as O only heuristically. Recorded as the main gap |

## Consequences outside the source fields

1. **Arithmetic geometry of binomial schemes.** Over a fixed F_q, a system of binomial equations c·x^a = d·x^b (exponents in binary) has an F_q-point decidable in polynomial time (the multiplicative monoid of F_q is Clifford), the number of points on the torus (F_q^×)^n is computable in polynomial time (Smith form), but the full point count is #P-complete already for x_i x_j = 0. The whole difficulty of counting F_q-points of binomial schemes is the zero pattern (the A ingredient), never the torus. (Folklore in substance for monomial ideals; the clean three-way split is stated here.)
2. **Statistical mechanics.** For zero-temperature models whose local constraints are equations in a finite commutative monoid M, the ground-state degeneracy on arbitrary interaction graphs is computable in polynomial time iff M is a group (abelian gauge and stabiliser-type models), and #P-hard for every non-group M, although for Clifford M a ground state with prescribed boundary values is always found in polynomial time.

These are complexity statements about objects of other fields; no new structural theorem outside complexity is claimed.

## Prior art

Bulatov (counting dichotomy), Dyer–Richerby (arXiv 1003.3879: Lemma 5 rectangular ⇔ Mal'tsev, Lemma 24 after Bulatov–Dalmau, Theorem 28), Bulatov–Dalmau (Mal'tsev necessity), Bulatov and Zhuk (CSP dichotomy, arXiv 1703.03021, 1704.01914), Schaefer, Creignou–Hermann, Klíma–Tesson–Thérien (equations over finite monoids), Dyer–Greenhill (graph homomorphism counting), Provan–Ball and Valiant (independent sets), Lenstra, Barvinok, Cai–Lu–Xia, Kasteleyn, Baxter, Manders–Adleman. The ladder as a single statement covering the universality rung, and Theorems 1–2 as stated, were not found in the literature checked; Theorem 1 is an easy consequence of Bulatov–Dalmau once stated.

## Open questions

1. Necessity on the average rung: is there a natural distribution on an O-only or I-rung family that is hard on average without a lattice (C + O) inside it?
2. Infinite shadows: classify the complexity of finitely generated but infinite commutative Clifford templates with operators (the MPG cell).
3. Modular counting rung: is mod-p counting hard exactly when no order-p symmetry of C stabilises the box (see the companion package)?
4. Pell: is there a box-free O-ingredient (a growing obstruction group) that makes the law exact for tori?

## Credits

Source packages of this repository named in the recovery table; A. Bulatov, V. Dalmau, M. Dyer, D. Richerby, D. Zhuk, T. J. Schaefer, N. Creignou, M. Hermann, O. Klíma, P. Tesson, D. Thérien, C. Greenhill, J. S. Provan, M. O. Ball, L. G. Valiant, H. W. Lenstra, A. Barvinok, J.-Y. Cai, P. Lu, M. Xia, P. W. Kasteleyn, R. J. Baxter, K. Manders, L. Adleman. Manin 7.2 and D. Ganz, Hexagon 2611.00954 for the programme.
