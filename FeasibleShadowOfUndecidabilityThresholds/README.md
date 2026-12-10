# The feasible shadow of an undecidability threshold

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

## The question

Many results of this repository are sharp thresholds: a Diophantine-type problem is decidable below a small parameter and Σ⁰₁-complete from it on (Manin's Conjecture 7.2 for every nonzero B; the rank law for integral bilinear forms, rank ≤ 2 against rank ≥ 3; prescribed commutators, H₃(ℤ) against H₅(ℤ); the concurrence wall at Δ = 3; few unknowns). Many others are bounded versions of the same problems that came out NP-complete (feasible Manin, bounded integral tensor isomorphism, binary quadratics, bounded nilpotent equations). Is there one law relating the two: does an undecidability threshold cast an NP-completeness threshold on bounded boxes, at the same parameter, and does decidability cast polynomial time?

## Answer in one paragraph

Upward, yes, and the exact hypothesis is a *witness-honest compiler*; NP = D enters exactly when the compiler only accepts a fixed shape. Downward, no: the box threshold sits at or below the undecidability threshold, strictly below it in every integral family we checked, and what decides the decidable side is a *hidden rank*, not decidability. The Boolean shadow at the threshold ("the box problem is not in P") is equivalent to P ≠ NP; the algebraic shadow (box enumerators are not in VP) is unconditional, given VP ≠ VNP.

## Setting

A *format* Φ: instances are finite systems over a computable structure R (here mostly ℤ), each with a *shape* k (number of unknowns, rank of a form, nilpotent group, concurrence bound), and solution sets Sol(I) ⊆ R^{m(I)} checkable in polynomial time. Degrees are written in unary. Two box conventions:
- **bit box** BOX(I, 1^s): a solution with every coordinate of bit length ≤ s; its generalisation, the **binary box**, is a product of intervals with endpoints in binary (used in Theorems 5 and 6);
- **value box** VBOX(I, N), N in unary: a solution in [−N, N]^{m(I)}.

A **compiler** into shape k is a polynomial-time map C from a source format (all H10(ℤ) systems, or the slices F(a, ·) of one fixed polynomial F) with
- (C1) J solvable ⟺ C(J) solvable;
- (C2) *honesty*: if J has a solution of bit length ≤ s then C(J) has one of bit length ≤ q(|J| + s), q a fixed polynomial;
- (C3) *backward honesty* (optional): if C(J) has a solution of bit length ≤ s then J has one of bit length ≤ q′(|J| + s).

A system is *Boolean* if all of its integer solutions lie in {0,1}^m, e.g. the standard encoding B_φ of a 3-CNF φ (x² = x, one cubic per clause).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Transfer.** If shape k has a compiler from H10(ℤ) satisfying (C1) everywhere and (C2) on Boolean systems, then BOX at shape k is NP-complete and the problem is Σ⁰₁-complete, both through the same compiler. NP = D is not used | PROVED |
| 2 | **Fixed shape: where NP = D enters.** If the compiler accepts only the slices of a fixed polynomial (a fixed object with parameters), then applying it to the NP = D polynomial F_SAT gives a fixed object whose bit-box slices are NP-complete and (with F = b·U + (1−b)·F_SAT) whose unbounded slices realise every c.e. set | PROVED modulo ShortProofNPEqualsD, Theorem 2 with soundness over ℤ (informal there); with (C3), modulo its budgeted Lean-checked form and the budget fixed point, not re-checked |
| 3 | **Arity law.** For a fixed number m of unknowns, VBOX (N in unary) is in P. With a growing number of unknowns VBOX is NP-complete already at N = 1, degree 2. So for fixed-shape families a feasible shadow exists only in the bit-box convention | PROVED |
| 4 | **W-lift.** If the unbounded problem at shape k is NP-hard and every solvable instance has a solution of polynomial bit length, then BOX at shape k is NP-hard | PROVED |
| 5 | **The threshold does not descend.** Few unknowns over ℤ, bit box: one unknown is in P, two unknowns NP-complete (one equation), while two-unknown H10(ℤ) is not known to be undecidable and the known undecidability starts at 11 unknowns. Rank law: rank 1 one-term box ≡ divisor-in-interval (new, both directions); rank 2 NP-hard unboxed | PROVED (n = 2: Manders–Adleman; rank 1: here) |
| 6 | **Downward criterion.** If shape-k instances have polynomial-time computable semilinear lifts of rank ≤ d_k (Sol(I) a polynomial union of A_j(ℤ^d ∩ P_j) + b_j), the box problem at shape k is in P | PROVED (Lenstra) |
| 7 | **Hidden rank of every decidable-side hardness in the table**: knapsack (rank n − 1), quadratic congruence in an interval (rank ω(b) + 1: a CRT sign cube), divisor in an interval (rank ω(M), log-linear), binary quadratics x² + 9^k y² (ideal sign choices). Conjecture: for natural families, box hardness on the decidable side requires unbounded hidden rank | lifts PROVED; converse CONJECTURE |
| 8 | **Algebraic shadow.** If the compiler is exact on Boolean systems (a fixed κ_n ≠ 0 box solutions per Boolean solution, Boolean values carried by designated unknowns), the box enumerators of the compiled permutation systems are κ_n·perm_n, hence VNP-complete and not in VP. With a fixed number of unknowns and a value box the enumerator has polynomially many monomials | PROVED (uses VP ≠ VNP and Valiant's completeness) |
| 9 | **Boolean shadow at the threshold ⟺ P ≠ NP.** Under (1) or (2), "BOX at the first undecidable shape is not in P" is equivalent to P ≠ NP | PROVED (immediate) |

## Corollary table

| Prior result | How it follows |
|---|---|
| FeasibleManinBilinearSystems (0eaa0f3): every nonzero B NP-complete in a constant box | Theorem 1 with the frame-and-centre compiler, whose Theorem 2.1(a) is (C1) + (C2) on Boolean systems (with a constant bound) |
| commit ec53b35: unbounded Manin problems p-isomorphic to K, bounded ones to SAT | Theorems 1 and 2: one compiler, both completeness statements |
| BooleanGadgetTransferLaw (5671756), source (G) | Theorem 1 is the same mechanism stated for any format; source (L) is the rank-unbounded case of Theorem 7 |
| NoDichotomyForBoundedExistentialProblems (4bd2f9a): dichotomy for bounded existential problems ⟺ P = NP | Theorem 9 is its threshold version: at the first undecidable shape, box hardness is exactly P ≠ NP |
| ShortProofNPEqualsD (70a32ae) | Theorem 2: its exact role is to supply short-witness NP-complete slices inside a fixed shape |
| Binary quadratics n = x² + 9^k y² NP-complete; Kantor–Luks problems and bounded integral TI NP-complete | Theorem 7: decidable-side hardness with unbounded hidden rank |
| RankLawForIntegralBilinearForms; OneCommutatorSystemsInClassTwoGroups; FixedObjectUniversalityForDecisionProblems | Theorem 2 applied to their fixed universal objects (replace the universal polynomial by F_SAT): one fixed table / one fixed commutator system / one fixed object whose bit-box slices are NP-complete (value-faithfulness of those compilers checked only at the level of their stated construction) |
| **New** | rank-1 one-term box ≡ divisor in an interval (Theorem 5); the arity law (Theorem 3); the downward criterion and hidden-rank table (Theorems 6, 7); the exact place of NP = D (Theorem 2); the unconditional algebraic shadow (Theorem 8) |

## Honest assessment

For bilinear systems the upward half collapses to FeasibleManinBilinearSystems plus BooleanGadgetTransferLaw: those packages already contain the mechanism. What is new is that the law is format-free, that NP = D has a precise and limited role, that the conjectured downward half is false with a named replacement (hidden rank), and the rank-1 cell. The law is an organising theorem with two new cells, not a new deep result.

## Open questions

1. **Rank 1.** Is divisor-in-an-interval NP-hard (with or without the factorisation of M)? The rank-1 shadow of the rank law is exactly this problem.
2. **Rank 2 and H₃(ℤ).** Is rank-two integer completion in NP by polynomial-size witnesses (route W)? Then Theorem 4 makes its bit box NP-complete.
3. **Concurrence.** For point–line configurations with every point on ≤ 2 lines, realisable configurations have realisations with O(log n)-bit integer coordinates (lines with normals (1, t, t²) on the moment curve, points by cross products or by small generic parameters; compare ConcurrenceTwoStratumFieldFreeAndFeasible, db9d776), so BOX(I, 1^s) equals realisability for s ≥ C log n. Is BOX in P for all s, including constant s, where it becomes a finite injective homomorphism problem? If so the concurrence wall at Δ = 3 is the one known family where box and undecidability thresholds coincide (a field, where Theorem 7 predicts no hidden lattice).
4. **Converse of Theorem 6** for a natural class (e.g. one equation in two unknowns, or exponent-free systems in class-2 nilpotent groups).
5. **Over ℚ.** The ℤ-in-ℚ definition is not known to be honest; Theorem 1 still applies via Boolean systems, but for fixed-shape ℚ-families (Theorem 2) the transfer is open.

## Credits

F. Manin (Conjecture 7.2); J. Yu (NP = D); K. Manders and L. Adleman (NP-complete binary quadratic problems); H. W. Lenstra Jr. (integer programming in fixed dimension); A. K. Lenstra, H. W. Lenstra Jr. and L. Lovász (factoring polynomials over ℚ); L. G. Valiant (VNP-completeness of the permanent); Y. Matiyasevich, J. Robinson, M. Davis, H. Putnam (DPRM); Y. Shitov (rank-three completion); B. Koymans and C. Pagano; the prior packages of this repository listed above.
