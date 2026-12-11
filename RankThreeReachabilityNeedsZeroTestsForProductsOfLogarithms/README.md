# Rank-three reachability needs zero tests for products of logarithms

**Status:** informal, not independently audited. Every theorem is unconditional. Schanuel's conjecture and the four exponentials conjecture appear only in comparison statements, and are labelled there.

## Question

D. Goel (Hexagon 2612.00955) decides multiple reachability for diagonalizable maps with real spectrum and modulus rank two. His Section 6 rests on a "transcendental slope" lemma (Lemma 6.1). With one transcendental ratio κ = log λ_2/log λ_1, the relations produced by clustering split into a rational part and a part in fewer integer variables, so that an apparently transcendental surface collapses to algebraic curves (his Example 6.3). For modulus rank three, e.g. diag(2, 3, 5) (his Question 8.1(1)), he records that the method "would need information … of the kind addressed by the Four Exponentials Conjecture". What exactly is needed?

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1.1 | The Koszul pencil V = [[Y_1, Y_2, Y_3, 0], [Y_2, −Y_1, 0, Y_3], [Y_3, 0, −Y_1, −Y_2]], with Y = (log 2, log 3, log 5), has annihilator lattice Γ = Z·Y/\|Y\|². So U = span Γ = R·Y is **irrational**, and the closure of VZ^4 is the family of parallel planes {Y·ℓ = ν\|Y\|²} | PROVED |
| Prop 1.2 | Accordingly, the closure of the monomial triples (2^{a_1}3^{a_2}5^{a_3}, 3^{a_1}2^{−a_2}5^{a_4}, 5^{a_1}2^{−a_3}3^{−a_4}) is ⋃_ν {z_1^{log 2} z_2^{log 3} z_3^{log 5} = const_ν}, a union of **non-semialgebraic** surfaces | PROVED |
| Cor 1.3 | Goel's Lemma 6.1(1) (rationality of U) has **no rank-three analogue**. The counterexample needs only Q-linear independence of log 2, log 3, log 5, so no transcendence hypothesis (four exponentials, Schanuel) can restore it. The collapse of Example 6.3 fails | PROVED |
| Prop 2.1 | The pencil occurs in real reachability instances. For M′ = diag(2, 3, 5) ⊕ I_15 (diagonalizable, real spectrum, modulus rank 3, d = 18) there are explicit OMR_5 and MR_5 box instances whose answer is "∃ν ≥ 1: Σ_p log p·log b_p^− < ν Σ_p log²p < Σ_p log p·log b_p^+" | PROVED |
| Thm 3.1 | **Converse.** If OMR_5 (or MR_5) is decidable for M′, then zero recognition for F(β) = log 2·log β_2 + log 3·log β_3 + log 5·log β_5, β ∈ Q_{>0}^3, is decidable. The reduction is explicit | PROVED |
| Prop 3.2 | (a) Schanuel's conjecture makes this zero recognition decidable. (b) Its two-term slice β_5 = 1 is a 2×2 four exponentials question. The three-term version is not known to follow from the four exponentials conjecture | PROVED (as implications) |

## Reading

The rank-three wall is not one transcendence statement. It consists of three things.
1. **A geometric failure that no conjecture repairs.** With two slopes the dense directions of a near cluster are rational (Gelfond–Schneider is used only to compute). With three slopes they can be irrational. Then the dense set is a non-semialgebraic surface z^{log 2}·… = const, and Tarski–Seidenberg cannot eliminate it.
2. **A transcendence input stronger than four exponentials.** At least for d = 18 and m = 5, deciding requires recognising zeros of three-term sums Σ log p·log β_p, of which four exponentials covers only the two-term slice.
3. **An unresolved recursion.** Even under Schanuel, the frozen integer coordinates of such clusters may carry non-algebraic bases, and then the S-unit tools of Goel's Section 3 no longer apply. We do not claim decidability under Schanuel.

## Prior art

- D. Goel, Hexagon 2612.00955: Lemma 6.1, Example 6.3, Proposition 6.2, Section 8, Question 8.1(1).
- The memory-coordinate embedding of reachability questions about stored points is the diagonal case of Theorem 1 of the companion package MultipleReachabilityIsTheExistentialTheoryOfAnOrbit.
- The d = 3 encoding of the four exponentials condition R({2, 3, 5}) = 0 by box instances for diag(2, 3, 5) is in the companion package BoxSentencesAreRankThreeReachabilityInstances. That package works at the level of linear relations among 1/log p. This package works at the level of quadratic relations, sums of products of logarithms, and of the failure of the method.
- Our earlier package SingleOccurrenceExistentialPresburgerWithPowersIsDecidable (box sentences, R(L) = 0); our Schanuel packages RealExponentialDecidabilityIsZeroRecognition and SchanuelProvedInstancesLedger (zero recognition as the content of decidability).
- Macintyre–Wilkie: Schanuel's conjecture implies decidability of the real exponential field (cited by name, not opened).

## Open questions

1. Do Koszul-type near clusters occur for diag(2, 3, 5) itself, in d = 3? There the visits are coupled only through the three coordinates of the start point.
2. **Conjecture with evidence.** OMR_2 is decidable for every diagonalizable real-spectrum M of any modulus rank, assuming the four exponentials conjecture for the logarithms of the eigenvalue moduli and the announced effective Subspace theorem. Evidence: with k = 2 integer variables, Goel's clustering produces near clusters of dimension s ≤ 1. A single near row v ∈ Λ^2 and another near vector w ∥ v form a 2×2 matrix of logarithms of rank 1. The four exponentials conjecture makes w a rational multiple of v, or v proportional to a rational vector. These are exactly the two cases that Goel's Steps 3–5 handle with one dense real coordinate or one frozen integer. Sign tests on 2×2 log determinants become decidable under the same conjecture. We have not written the full adaptation.
3. Under Schanuel's conjecture, can the frozen bases y·b_l of rank-three clusters be proved to lie in Q⊗Λ, as in the Koszul example, where they are 2, 3, 5? If so, rank-three decidability would follow from Schanuel plus decidability of the relevant fragment of the real exponential field.
4. Is zero recognition for three-term sums Σ_{i=1}^{3} log α_i log β_i known in any nontrivial infinite family?

## Credits

D. Goel (the question and the rank-two method); A. O. Gelfond, T. Schneider; S. Lang, K. Ramachandra, M. Waldschmidt (four and six exponentials); S. Schanuel; A. Macintyre, A. Wilkie; L. Pontryagin (duality); J.-L. Koszul (the syzygy complex).
