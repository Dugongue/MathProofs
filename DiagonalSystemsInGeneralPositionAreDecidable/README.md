# Diagonal systems in general position are decidable

**Summary.** Consider a system of R diagonal equations Σ_j a_{ij} x_j^k = n_i (i = 1,…,R) in s integer unknowns, with coefficient matrix M ∈ ℤ^{R×s}. Call M *k-spread* if its columns contain 2k+1 pairwise disjoint sets of R linearly independent columns. We prove the following. For a k-spread M whose homogeneous system has a real zero with all coordinates nonzero (automatic for odd k), the system has an integer solution with all x_j ≠ 0 if and only if it has such a solution over ℤ_p for every p in an explicit finite set S(M). The number of such solutions in a box of size P is ≍ P^{s−kR}. Hence strict solvability is decidable on this class. The mean-value input is Hypothesis K* for k-th powers, derived by Davidson and Wooley (Hexagon 2612.01182) from weak Bombieri–Lang; we use the qualitative Bombieri–Lang theorem announced by Alpöge et al., as in Hexagon 2612.01182. For k = 2 the result is unconditional. Without the announced input the same proof needs (2^k+1)R or (k(k+1)+1)R suitably spread columns. So the input turns a number of variables per equation that grows exponentially or quadratically in k into one that is linear in k.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Block bound for the singular series: for k-spread M, \|A_n(q)\| ≪_M q^{−1−1/k+ε}, uniformly in n. | PROVED, unconditional |
| 2 | Asymptotic: for k-spread M, a real strict zero ξ of the homogeneous system, and any n ∈ ℤ^R, the number of x ∈ ℤ^s ∩ P·B(ξ) with Mx^k = n is 𝔖(n)·J·P^{s−kR} + o(P^{s−kR}), with J > 0. | PROVED for k = 2 unconditionally; for k ≥ 3 via the announced Bombieri–Lang theorem through Hexagon 2612.01182 |
| 3 | Strict Hasse principle with a finite explicit set S(M) of primes to check. | PROVED (inputs of 2) |
| 4 | Decidability of strict integral solvability on the class {k-spread M, plus for even k: ker M contains a positive vector}. | PROVED (inputs of 2) |
| 5 | For odd k, k-spread implies that a real strict zero exists. | PROVED, unconditional |
| 6 | Unconditional analogues with (2^k+1)R or (k(k+1)+1)R columns, partitioned into nonsingular blocks. | PROVED, unconditional |
| 7 | Plain solvability (zeros allowed) of k-spread systems; Büchi-type sparse systems. | OPEN |

Status line: written proof, not independently audited.

## Context
For k = 2 the circle method for diagonal quadratic systems goes back to Cook and to Brüdern–Cook, under rank conditions of the same kind; we do not claim novelty there. We include k = 2 because it gives the unconditional half of the contrast with Büchi's problem. A positive answer to Büchi's problem, which follows from Bombieri–Lang by Vojta's theorem, implies through Büchi's reduction that systems of diagonal quadratic equations are undecidable in general. The undecidable systems that come from that reduction are sparse, with few variables per equation. Theorem 4 shows that undecidability of strict solvability cannot occur among k-spread matrices whose kernel contains a positive vector.

## Open questions
1. Plain solvability. Solutions with zero coordinates restrict the system to column subsets, which need not be spread. Is plain solvability decidable for every M all of whose column subsets of size ≥ s − c are k-spread?
2. Sharpness for k = 2. Is there an undecidable family of diagonal quadratic systems whose matrices contain 4 disjoint nonsingular R-blocks? Büchi's systems contain far fewer.
3. Degree k ≥ 3: are there undecidable families of diagonal degree-k systems at all? Büchi-type sequences of k-th powers (Garcia-Fritz) give finiteness under Bombieri–Lang, but no definability of x ↦ x^k is known.
4. A padding dichotomy for systems, extending the companion package DiagonalPaddingDichotomyForHilbertsTenthProblem.

## Credits
- M. Davidson and T. D. Wooley, *Bombieri–Lang, Hypothesis K\*, and Waring's problem*, Hexagon 2612.01182 (Theorem 4.3).
- L. Alpöge and a collaborator, announced qualitative Bombieri–Lang theorem, used as in Hexagon 2612.01182.
- R. C. Vaughan, *The Hardy–Littlewood method* (Weyl's inequality, Theorem 4.1, Theorem 4.2, Hua's lemma); Bourgain–Demeter–Guth (Vinogradov mean value theorem); Ax–Kochen and Ershov (decidability of ℚ_p); Stiemke's theorem of the alternative.
- R. J. Cook; J. Brüdern and R. J. Cook (diagonal systems, classical ranges).
- J. R. Büchi (the reduction); P. Vojta (Büchi's problem from Bombieri–Lang); N. Garcia-Fritz (power sequences).
