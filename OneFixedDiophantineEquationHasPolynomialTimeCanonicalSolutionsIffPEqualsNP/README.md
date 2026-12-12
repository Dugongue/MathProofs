# One fixed Diophantine equation has polynomial-time canonical solutions iff P = NP

**Status: informal written proofs, not independently audited.** Theorems A, B, C, D and F are PROVED (unaudited). Theorem B and its relatives use NP = D (J. Yu, Hexagon 2612.00279; short proof in the repository package ShortProofNPEqualsD), cited as proved. Corollary G is CONDITIONAL, as stated in its row.

Self-score: **6/10**. The mechanism (padded anchors) is Ganz's, from Hexagon 2612.00981. What is new is that the whole ladder lives on **one explicit polynomial equation over ℤ**, which is to say on the integral points of the fibres of one fixed affine scheme over ℤ. Before this, the hard instances in Hexagon 2612.00981 were abstract equivalence relations, monoids and truth tables.

## The question

Item 4 of our list (Ganz, Hexagon 2612.00981) shows that, relative to every oracle, P = NP holds exactly when every polynomial-time complete invariant has a polynomial-time canonical form. Item 10 (fixed-object universality) and item 3 (NP = D) show that one fixed equation already carries every NP set, with short solutions.

Put the two together. Fix a polynomial Q(n, y) over ℤ. The solutions of Q(n, ·) = 0 form one class, and "n, together with the bit saying the input is a solution" is a trivial complete invariant. A *canonical solution map* takes any solution and returns a solution that depends only on n. When can such a map be fast?

## Results

Notation. Sol_Q(n) = {y ∈ ℤ^m : Q(n, y) = 0}. A canonical solution map for Q is a function c, defined on the pairs (n, y) with y ∈ Sol_Q(n), such that c(n, y) ∈ Sol_Q(n) and c(n, y) = c(n, y′) for all y, y′ ∈ Sol_Q(n). Equivalently, c is a canonical form for the relation R_Q on ℤ × ℤ^m in which two pairs are related when they share n and both are solutions, or when they are equal. R_Q has a complete invariant computable in logspace.

| # | Statement | Status |
|---|---|---|
| A | If P = NP, then **every** fixed Q ∈ ℤ[n, y] has a polynomial-time canonical solution map, namely the shortlex-least solution. No honesty assumption is needed. | PROVED |
| B | There is **one explicit Q\*** ∈ ℤ[x, d, t, T, u, v] such that every instance (x, d) is solvable, and such that Q\* has a polynomial-time canonical solution map **iff P = NP**. A canonizer for Q\* yields a polynomial-time decision procedure for SAT. | PROVED (uses NP = D) |
| C | Q\* has a canonical solution map in NPSV_t (nondeterministic, single-valued, total) **iff NP = coNP**. If NP = coNP, every Q has one. | PROVED (uses NP = D; Selman's NPSV_t = FP^{NP∩coNP}) |
| D | Q\* has a zero-error randomised (Las Vegas) polynomial-time canonical solution map **iff NP = ZPP**. If NP = ZPP, every Q has one. | PROVED (uses NP = D) |
| E | Rungs above P. Every fixed Q has a **computable** canonical solution map, by search. Over the big Witt vectors with Frobenius, one fixed Σ¹₁-universal equation has solvable instances with no hyperarithmetical solution, so no hyperarithmetical canonical map exists; the Kleene basis theorem gives one recursive in Kleene's O. | first part trivial; second KNOWN (repository package UniversalSigmaOneOneDiophantineEquations, Thm 5.2, from Kleene and Gandy) |
| F | **Index sets on the fixed NP object.** Take the fixed object whose sections are exactly the NP languages (package OneFixedBilinearObjectRealisesExactlyNPWhileFixedAffineObjectsAreAutomatic, Cor 1.1). Then Ix_P = {e : R_e ∈ P} is Σ⁰₂. It equals ℕ if P = NP, and it is Σ⁰₂-complete if P ≠ NP. Similarly, Ix_NPC = {e : R_e is NP-complete} is Σ⁰₁-complete if P = NP and Σ⁰₂-complete if P ≠ NP. Hence **P = NP ⟺ Ix_NPC is c.e. ⟺ Ix_P is decidable**. This answers open question 2 of that package: the right level is Σ⁰₂, not Σ⁰₃, because every section is decidable. | PROVED (standard Ladner–Schöning delayed diagonalisation; the clocked-index form is probably folklore) |
| G | The same statement as B for one fixed partial integer matrix (rank-3 completion with two marked entries), and for one fixed pinned bilinear system over ℤ^r. | CONDITIONAL on the frame change in the compilers of FixedObjectUniversalityForDecisionProblems (Thms 1.2 and 4.3) being polynomial-time computable from a completion. Each step there is integer linear algebra, so this is expected, but it has not been checked line by line. |

## The ladder on one equation

| Kind of canonical solution map for Q\* | Exists iff |
|---|---|
| deterministic polynomial time | P = NP |
| Las Vegas polynomial time | NP = ZPP |
| NPSV_t | NP = coNP |
| computable | always |
| over the Σ¹₁ Witt analogue: hyperarithmetical | never (some instances) |

## Which Top-20 items this combines

- Item 4: invariants versus canonical forms, Hexagon 2612.00981, Thms 2.1 and 2.5 (the anchor mechanism).
- Item 3: NP = D, used with polynomial-time witness construction.
- Item 10: fixed-object universality, including the exactly-NP object (c6f8177) and its index sets.
- Item 18: the Σ¹₁ rung, through the universal Witt equation.

## Prior art

- Fortnow and Grochow (Inform. Comput. 2011), Blass and Gurevich (1984): the classes LexEq ⊆ CF ⊆ Ker ⊆ PEq. Ganz, Hexagon 2612.00981: the anchor construction and the equivalences with P = NP, NP = coNP and NP = ZPP for abstract relations. That paper does not mention Diophantine equations (text searched).
- Selman (1994): NPSV_t = FP^{NP ∩ coNP}.
- Ladner (1975); Schöning (1982), uniform diagonalisation: Theorem F's hardness constructions are instances of these.
- A web search (December 2026) for canonical solutions of fixed Diophantine equations against P = NP found nothing relevant.

## Open questions

1. **The P = UP rung.** Hexagon 2612.00981 shows that classes of size at most two give exactly P = UP. On one equation this would need a Q₂ with at most two solutions per instance **globally**. That is a single-fold Diophantine representation of a UP relation, and single-fold representations remain open in general (Matiyasevich). The parsimonious representations behind D₁ = UP only control solutions inside a box.
2. **Rational lines.** The same theorem for rational lines through a moving point on one fixed smooth hypersurface over ℚ would need short rational witnesses. The Diophantine definition of ℤ in ℚ due to Bhargava–Burungale is not known to be honest. A second obstacle: any projective model of a variety containing an affine line over ℚ has rational points at infinity, so they cannot simply be cut away.
3. **Relativisation.** Diophantine equations do not relativise. Is there an algebraic oracle notion under which Theorem B holds relative to every oracle, as Hexagon 2612.00981, Thm 2.1, does?
4. **Size.** What is the fewest number of unknowns for Q\*?

## Credits

D. Ganz (Hexagon 2612.00981); L. Fortnow, J. A. Grochow; A. Blass, Y. Gurevich; A. L. Selman; J. Yu (NP = D, Hexagon 2612.00279); M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; R. Ladner; U. Schöning; S. C. Kleene; R. O. Gandy.
