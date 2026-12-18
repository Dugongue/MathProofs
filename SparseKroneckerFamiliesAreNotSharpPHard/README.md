# Sparse Kronecker families are not #P-hard unless P^{#P} = MA

Status: informal, for review. Barrier result; the three target questions (polynomial root selection, #P-hardness on the density-one family, root-in-law sampler) remain open. Proofs use standard arguments (advice tables, Adleman, LFKN, Toda). Crossover of V. Nwabuisi, hexagon:2612.02414v2, with D. Ganz, hexagon:2612.02507 and the repository folders PolynomialKroneckerWitnessesWithExponentialHighestVectorSupport and KroneckerLawOfRandomMultipartiteStatesIsNearPlancherel.

Sources: V. Nwabuisi, "All character-table row sums and almost all Kronecker coefficients are in #P", hexagon:2612.02414v2 (cited as [N]); D. Ganz, "Relabeling three-way tables and counting Kronecker coefficients", hexagon:2612.02507 (cited as [G]; repository folder KroneckerTilings). Earlier results from the repository folders PolynomialKroneckerWitnessesWithExponentialHighestVectorSupport (cited as [W1]), KroneckerLawOfRandomMultipartiteStatesIsNearPlancherel ([W3]) and VietaEvaluationOfRectangularKroneckerCoefficients ([W4]).

## Headline

The square coefficients g((m^m)^3), proposed in [W1] as the test case for #P-hardness on Nwabuisi's density-one cube A_n^3, cannot be #P-hard unless P^{#P} = MA, and hence PH collapses to MA. The same holds for every family with polynomially many triples per size: all rectangle triples, the Vieta family of [W4], stretched fixed triples, and any family described by O(log n) bits. So a #P-hardness proof for g·1_{A_n^3}, if one exists, must query super-polynomially many distinct shape triples per size. The root-selection questions ([W1] open question 1, [W3] open question 3) remain open. We record exactly what any positive answer must supply beyond [N].

## New results

| # | Statement | Status |
|---|---|---|
| 1 | Sparse barrier. If F ⊆ ⋃_n P_n^3 has at most s(n) triples of size n, then g·1_F ∈ FP/O(s(q)·q log q) for every polynomial bound q on query size. If s is polynomial and g·1_F is #P-hard under polynomial-time Turing or BPP reductions, then #P ⊆ FP/poly, so P^{#P} = MA and PH = MA. | PROVED |
| 2 | Corollary: square coefficients g((m^m)^3), all triples of rectangles, the Vieta family Q_k = 1 of [W4], the window rectangles of [W1] Thm 4, every stretching family (kα, kβ, kγ), and every family indexed by O(log n) bits are not #P-hard under the hypothesis of Theorem 1. This answers [W1] open question 2's test case negatively. | PROVED (conditional only on the complexity-collapse hypothesis named) |
| 3 | Shape of any hardness proof for [W1] open question 2. A polynomial-time Turing reduction from a #P-hard function to g·1_{A_n^3} must query, for infinitely many sizes, a set of triples that is not contained in any polynomially sparse family fixed in advance. | PROVED (restatement of 1, unless P^{#P} = MA) |
| 4 | Decomposition of [W3] open question 3. A sampler that outputs a uniform table together with its root in a fixed tiling exists if and only if one can (a) sample a uniform root of a given shape and (b) evaluate the output of a given place of a given root, both in expected polynomial time on random inputs. [N]'s witnesses, which are integer ranks, supply neither (a) nor (b). | PROVED (reformulation); [W3] open question 3 itself OPEN |
| Q1 | Polynomial-time information set (root selection) on a density-one Cartesian family. | OPEN |
| Q2 | g·1_{A_n^3} #P-hard? | OPEN (Theorem 1 rules out every sparse route) |
| Q3 | Root-in-law sampler. | OPEN (Theorem 4 isolates its two ingredients) |

### Conventions

Partitions are in unary. P_n is the set of partitions of n, and a triple of size n is an element of P_n^3. The input length of a triple of size n is Θ(n). The function g·1_F is the Kronecker coefficient on F and 0 off F. FP/a(N) is the class of functions computable in polynomial time with an advice string of length a(N) that depends only on the input length N.

### Theorem 1 (sparse barrier)

**Statement.** Let F ⊆ ⋃_n P_n^3, with F_n = F ∩ P_n^3 and |F_n| ≤ s(n). Membership in F is not assumed decidable.

(a) For every polynomial q, there is a polynomial-time machine with advice of length O(Σ_{n≤q(N)} s(n)·n log n) that answers every query (λ, μ, ν) of size at most q(N) to g·1_F correctly.

(b) Suppose s is polynomially bounded and some #P-hard function f (for example the permanent of 0/1 matrices) reduces to g·1_F by a deterministic or bounded-error randomized polynomial-time Turing reduction. Then #P ⊆ FP/poly, and consequently P^{#P} = MA and PH = MA.

**Proof.**

(a) Write a_N for the list of all pairs (x, g(x)) with x ∈ F_n and n ≤ q(N), sorted. By hook lengths and the bound g(λ, μ, ν) ≤ min(f^λ, f^μ, f^ν) ≤ √(n!), each value has O(n log n) bits, and each triple has O(n log n) bits in a sorted list encoding. So |a_N| = O(Σ_{n≤q(N)} s(n) n log n). Given a query x of size n ≤ q(N), binary-search a_N. If x is listed, return its value. Otherwise x ∉ F, so return 0. Both steps take polynomial time.

(b) Let M be the reduction on inputs of length N. It makes queries of size at most q(N) for a polynomial q. Replace the oracle by the procedure in (a). The advice has polynomial length because s and q are polynomial. This gives f ∈ FP/poly for the deterministic case. For a bounded-error reduction, amplify the success probability to 1 − 2^{−2N} by majority vote. Then fix, by Adleman's averaging argument, one random string that is correct for all 2^N inputs of length N, and add it to the advice. Since f is #P-hard and FP/poly is closed under polynomial-time Turing reductions with advice, #P ⊆ FP/poly.

For the collapse, use the theorem of Lund, Fortnow, Karloff and Nisan. The permanent of integer matrices has an interactive proof whose honest prover is computable in FP^{#P}. If the permanent has polynomial-size circuits, Merlin can send the circuit for the relevant input length. Arthur then runs the LFKN verifier and answers the prover's questions by evaluating the circuit. Every query of the verifier is a permanent of a matrix of the given size, by downward self-reducibility, so a wrong circuit is caught with high probability. Hence P^{#P} ⊆ MA. Toda's theorem gives PH ⊆ P^{#P}, and MA ⊆ PH, so PH = MA = P^{#P}. ∎

**Remark.** "#P ⊄ FP/poly", equivalently "the permanent of 0/1 matrices has no polynomial-size Boolean circuits", is the standard nonuniform hardness hypothesis. The algebraic separation VP ≠ VNP, treated as established here, does not imply it, so Theorem 1 is stated conditionally on P^{#P} ≠ MA.

### Corollary 2 (natural sparse test cases are not hard)

Each of the following families F has |F_n| ≤ n^{O(1)}. Under the hypothesis that P^{#P} ≠ MA, none of them is #P-hard by Theorem 1.

1. **Squares.** F = {((m^m), (m^m), (m^m))}. There is at most one triple of each size, and it lies in [N]'s exterior window, since El(m^m) = 0 when m = √n ≤ n^{51/100}. This is the test case proposed in [W1] open question 2.
2. **All rectangle triples** ((a_1^{b_1}), (a_2^{b_2}), (a_3^{b_3})) of size n. There are at most d(n)^3 = n^{o(1)} of them, where d is the divisor function. This includes the window rectangles of [W1] Thm 4 and the Vieta family λ = ((yt)^{xs}), ν = ((xt)^{ys}), μ = ((n/k)^k) of [W4].
3. **Stretched triples** {(kα, kβ, kγ)} for one fixed triple, or for polynomially many fixed triples, and more generally any union of polynomially many one-parameter families.
4. **Any family indexed by O(log n) bits**, for example shapes with a bounded number of distinct parts of polynomially bounded multiplicity and length. Here |F_n| ≤ 2^{O(log n)}.

In each case [N] gives #P membership for large n wherever the family lies in a window, and Theorem 1 forbids #P-hardness. So these are natural sparse families on which the Kronecker coefficient is in #P and, under the standard collapse hypothesis, of intermediate difficulty: in FP/poly but not known to be in FP.

**Proof.** Count the parameters in each case, then apply Theorem 1(b). ∎

### Theorem 3 (shape of any hardness proof for [W1] open question 2)

**Statement.** Assume P^{#P} ≠ MA. Suppose a polynomial-time Turing reduction R reduces a #P-hard function to g·1_{A_n^3}. Then for every polynomial s, and every family F with |F_n| ≤ s(n), there are infinitely many input lengths N at which some run of R queries a triple of A^3 outside F that has nonzero value.

**Proof.** Suppose not. Then for all large N, every query that R makes to a triple of A^3 outside F has value 0. So R works equally well with the oracle g·1_{F ∩ A^3}, which is #P-hard. Since F ∩ A^3 is polynomially sparse, Theorem 1 gives P^{#P} = MA. ∎

Thus a positive answer to [W1] open question 2 needs an infinite, super-polynomially dense supply of queries in A_n^3 whose values carry information. Every hardness construction in [G] (Thms 5.3 and 10.1) and in the literature quoted in [N] §1 instead uses triples of excess O(n^{1/3}) or with a first row of length n − O(n^{1/3}). By [W1] Thm 1, all of these lie outside A_n^3 for large n. An answer must therefore come from a new reduction that sends one hard instance to many generic triples. Examples are Young-lattice identities such as Σ_{ν⊃ν^−} g(λ, μ, ν) = Σ_{α⊂λ, β⊂μ} g(α, β, ν^−), applied along long chains, or interpolation in a parameter that varies over super-polynomially many shapes.

### Theorem 4 (decomposition of [W3] open question 3)

**Setup.** Fix alphabet sizes and a degree n, and a tiling 𝔗 in the sense of [G] §3.1. Each root R of shape x has places (P, Q, S), triples of semistandard tableaux of shapes x over the alphabets, and the tile assigns each place an output table out_𝔗(R; P, Q, S). The outputs of all tiles partition the set 𝒯 of tables ([G] Thm 3.1). Let r_𝔗(T) be the root of the tile containing T.

**Statement.** The following are equivalent, with expected polynomial time throughout.

(i) There is a sampler that outputs (T, r_𝔗(T)) with T uniform in 𝒯.

(ii) There are samplers for (a) the root-shape law K(x) = g_x·#places(x)/|𝒯|, (b) a uniform root of 𝔗 of shape x given x, and (c) an algorithm that, given a root R and a place (P, Q, S), returns out_𝔗(R; P, Q, S), where R is drawn uniformly among roots of its shape and (P, Q, S) uniformly among its places.

Part (a) is already available unconditionally ([W3] Theorem 4, via [N] Theorem 7.1). Neither (b) nor (c) follows from [N]. [N]'s witnesses at x are integer ranks in [0, h + B^+), transported to standard tableaux of the least-dimensional shape by [N] Lemma 2.3, not to tables of content x. A table-valued image of them would have to be an information set of the highest-weight code ([W1] Thm 5) to give (b).

**Proof.** The tiling is a bijection between 𝒯 and the set of pairs (root, place) with nonempty output. Each place of each root has exactly one output, by [G] §3.1 and the partition property. So a uniform table corresponds to a uniform pair (R, place). The pair is uniform iff shape(R) ~ K, then R is uniform among the g_x roots of that shape, and then the place is uniform among the places of R. Places are triples of semistandard tableaux, and uniform semistandard tableaux of a given shape and alphabet are sampled exactly in polynomial time by the hook-content formula and sequential removal of the largest letter. Hence (ii) ⇒ (i): sample the shape, then the root, then the place, then output. Conversely (i) ⇒ (ii): conditioning the output of (i) on the root shape gives (b) by rejection, and the shape marginal gives (a). Inverting the tile on a sampled T recovers (R, place, T) with (R, place) uniform, which is (c) on random inputs. ∎

Consequence: [W3] open question 3 is at least as hard as producing uniform roots, and it also requires the tile matching, which [G] constructs only through Hall's theorem.

## What is new relative to the sources

- **Theorem 1 / Corollary 2.** [N] proves #P membership on the windows and the cube A_n^3. [G] proves #P-hardness on thin low-energy families. [W1] proposed the square coefficients as the test case for hardness inside A_n^3. We show that this test case, and every polynomially sparse family, cannot be #P-hard unless P^{#P} = MA.
- **Theorem 3.** This turns Theorem 1 into a structural requirement on any reduction answering [W1] open question 2.
- **Theorem 4.** [W3] samples the root-shape law without a tiling. We prove that a root-in-law sampler is equivalent to two further ingredients, uniform roots and tile outputs. Neither is supplied by [N] or [G].

## Errors or gaps found in the sources

- **[W1], open question 2.** The suggested test case g((m^m)^3) cannot decide [W1] open question 2 in the hard direction: by Theorem 1 it is not #P-hard unless P^{#P} = MA. The question itself stands.
- No errors were found in [N] §§2.1, 5.2 (Lemma 2.1, Lemma 2.3, Theorem A) or [G] §§3.1–3.6, which were re-read for this note.
- **[G].** Prop. 3.5 and Example 3.6 show that tiling roots need not be projection-admissible. So the information-set formulation of root selection in [W1] Thm 5 covers projection-admissible tilings only. A general root-selection rule may use Hall-admissible roots, which are bases of the dual of a transversal matroid at each content: the complements of the attainable occupied sets of [G] Lemma 3.4. This widens Q1 slightly without making it easier, since Hall's condition in Prop. 3.5 ranges over exponentially many sets B.

## Enumeration-only data

None. No computation was needed for these results.

## Open questions

1. **(Q1)** A polynomial-time information set, or a Hall-admissible root set, of V_x for x in a density-one Cartesian family. A route through [N] needs an injection from accepted ranks into tables of content x whose image is independent on V_x. Any such image must meet the support of every nonzero highest vector, which has size at least 2^{(n/3)(1−o(1))} on window rectangles ([W1] Thm 5).
2. **(Q2)** Is g·1_{A_n^3} #P-hard? By Theorems 1 and 3, a proof must use super-polynomially many query triples per size. Candidate mechanisms are long chains of Young-lattice induction/restriction identities from a hard instance outside A_n to generic triples, or interpolation over a dense parameter.
3. **(Q3)** Ingredients (b) and (c) of Theorem 4 on a density-one family.
4. Are the square coefficients g((m^m)^3) in FP? By Corollary 2 they are in FP/poly, and they are in #P for large m by [N] Thm 1.2. A polynomial-time algorithm in m would be a strong structural result about the tensor cube of the square.
