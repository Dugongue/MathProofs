# Multiple reachability is the existential theory of an orbit

**Status:** informal, not independently audited. Theorem 2 uses the effective Laurent theorem and the decision procedures of Goel (Hexagon 2612.00955), which rest on the effective Subspace theorem announced by Alpöge (2026). It holds under that announced statement. Theorems 1 and 3 are unconditional.

## Summary

For M ∈ Q^{d×d} let P_M = {M^n : n ∈ N} ⊂ R^{d×d}, and consider the structure (R̄, P_M), where R̄ = (R, +, ·, <).

**Theorem 1.** As M ranges over rational matrices, the following three problems are equivalent:
- ordered multiple reachability OMR;
- multiple reachability MR;
- the positive existential theory of (R̄, P_M), which consists of the existential sentences in which the orbit predicate occurs only positively.

The reductions are explicit. They preserve diagonalizability, real spectrum and modulus rank, and need only linear targets.

**Theorem 2.** Allowing negated orbit atoms adds nothing in Goel's decidable classes. Assume the announced effective Subspace theorem, and let M be diagonalizable with modulus rank at most one, or with real spectrum and modulus rank at most two. Then the full existential theory of (R̄, P_M) is decidable.

**Theorem 3.** Goel's results, the companion package and Theorem 2 give the following picture for each class of matrices. The positive existential and existential fragments are decidable exactly where Goel's methods reach. The full theory is decidable only for one scale with torsion arguments. A nontrivial Jordan block at a nonzero eigenvalue makes N positive-existentially definable. This explains logically why the Karimov–Kelmendi–Ouaknine–Worrell undecidability needs a non-diagonalizable matrix. The sharp dimension count for this side is in the sibling package UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets: dimension 9 with a fixed matrix and nine hyperplane targets.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | OMR(M), MR(M) and Th_{∃+}(R̄, P_M) are equivalent, uniformly in M. OMR_m and MR_m are many-one reducible to Th_{∃+}. Conversely, Th_{∃+} for M disjunctive truth-table reduces to OMR, and to MR, for M′ = (I_d ⊗ M) ⊕ I_{kd²}. Here M′ has the eigenvalues of M together with 1, and all targets are linear subspaces | PROVED |
| 1′ | Consequently the positive existential theory of the orbit is decidable for every M covered by Goel's Theorems 1.1 and 1.2(1). The dimension of M′ grows, so Theorem 1.2(2) for d = 2 transfers through Theorem 1.2(1) and Theorem 1.1 | PROVED under the announced effective Subspace theorem (Goel's input) |
| 2 | The existential theory of (R̄, P_M), with negated orbit atoms, is decidable when M is diagonalizable and either has modulus rank ≤ 1 or has real spectrum and modulus rank ≤ 2 | PROVED under the announced effective Subspace theorem: uses Goel's Theorem 3.4 (effective Laurent) and Propositions 5.2 and 6.2 |
| 3 | If M has a Jordan block of size ≥ 2 at a nonzero eigenvalue, then N is positive-existentially definable in (R̄, P_M), and Th_{∃+}(R̄, P_M) is Σ⁰₁-complete | PROVED |
| 4 | Theorem 3 at the level of single matrices: dimension 9 with a fixed matrix and a fixed union of hyperplanes | see the sibling package UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets (stronger than the hypersurface version in Proof.md §4, which is kept only as a remark) |
| 5 | The tier table below | Assembly of 1–4, the companion package and Goel's theorems |

### The tier table (M diagonalizable unless stated)

| class of M | Th_∃+ (= OMR/MR) | Th_∃ | full Th(R̄, P_M) |
|---|---|---|---|
| one scale, torsion arguments (e.g. diag(2, −4)) | decidable, ExpSpace for fixed d, unconditional | decidable, unconditional | decidable (van den Dries) |
| one scale, non-torsion rotation part (Goel Fig. 2 map, 2R_θ) | decidable* (Goel 1.1) | decidable* (Thm 2) | defines Z |
| rank 0, non-torsion (rotations) | decidable* (Goel 1.1; m = 1 and d ≤ 3 by Almagor–Ouaknine–Worrell) | decidable* (Thm 2) | open here |
| real spectrum, rank 2 (diag(2, 3)) | decidable* (Goel 1.2) | decidable* (Thm 2) | defines Z (Hieronymi) |
| real spectrum, rank 3 (diag(2, 3, 5)) | OPEN (Goel Q 8.1(1)) | OPEN | defines Z |
| complex, rank 2 (diag(2) ⊕ 3R_θ) | OPEN (Goel Q 8.1(2)) | OPEN | defines Z |
| non-diagonalizable (Jordan block at λ ≠ 0) | Σ⁰₁-complete (Thm 3); KKOW: fixed matrix at d = 10; d = 9 in the sibling unipotent package | Σ⁰₁-complete | defines Z |

\* under the announced effective Subspace theorem.

The table is the logical form of Goel's Figure 1. The boundary of the full theory is a single line, a second independent scale or a non-torsion rotation. It lies strictly inside the region where the existential fragment is decidable. The open cells of Question 8.1 are exactly the classes where the existential fragment is undetermined.

## Corollaries

- Many semialgebraic conditions on visits that look stronger than OMR are still OMR instances. Examples: "visits at times n_1 < n_2 with n_2 − n_1 itself a visit time of another orbit", or "M^{n_2} = A·M^{n_1}·B for given algebraic A, B" (all positive orbit conditions).
- Under Theorem 2, conditions with negated orbit membership are decidable in Goel's classes. An example: "some x ∈ S reaches T at a time n at which M^n x does not lie in the orbit of a given algebraic point y".
- The positive existential theory needs only linear targets: the whole difficulty can be moved into the source set.

## Prior art

- T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell, arXiv:2403.06515: MR_9 undecidable in dimension 10 with a hyperplane target and a non-diagonalizable matrix; decidable in the plane for rotations and halfplanes. The sibling package UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets lowers their dimension to 9.
- D. Goel, Hexagon 2612.00955: Theorems 1.1–1.3, Theorem 3.4 (effective Laurent), Propositions 5.2 and 6.2, Question 8.1.
- P. Hieronymi, arXiv:0906.4972; P. Hieronymi, E. Walsberg, S. Xu, arXiv:1809.02273, Corollary 4.3 (non-diagonalizable cyclic groups define Z; Theorem 3 is the positive existential refinement of their argument).
- S. Almagor, J. Ouaknine, J. Worrell, The semialgebraic orbit problem (STACS 2019), cited via Goel.
- Companion package: OneScaleMultipleReachabilityIsUnconditionallyDecidable (full-theory dichotomy). Related: SingleOccurrenceExistentialPresburgerWithPowersIsDecidable. With Theorem 1, its power sentences ∃a ∈ N^k W(γ_1^{a_1}, …, γ_k^{a_k}) are OMR instances for diag(γ_1, …, γ_k) ⊕ I_k. So its box sentences for {2, 3, 5} are rank-3 OMR instances.

## Open questions

1. Is the positive existential theory for a single Jordan block J_2(λ), |λ| ≠ 1, equivalent to a natural exponential-Diophantine problem (unknowns n with both n and λ^n available)? For λ = 1 it is integer points on semialgebraic sets (sibling package).
2. Is there a fragment strictly between Th_∃ and the full theory, for example ∀∃⁺ (universal reachability) or ∃∀∃⁺ (MR_∞), that is decidable in all of Goel's classes? MR_∞ is decided by Goel's Theorem 1.3 only for d = 2, unit modulus and real spectrum.
3. Theorem 2 for the open classes: it reduces to the positive existential case whenever effective Laurent and a G-instance procedure are available. So any solution of Question 8.1(1) or 8.1(2) by Goel's method automatically extends to the full existential theory.

## Credits

D. Goel (Hexagon 2612.00955); T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell; P. Hieronymi; E. Walsberg, S. Xu; S. Almagor; Yu. Matiyasevich and J. P. Jones (nine unknowns, cited by name); M. Laurent (exponential equations); L. Alpöge (announced effective Subspace statement, used as a named hypothesis).

Proofs: [Proof.md](Proof.md).
