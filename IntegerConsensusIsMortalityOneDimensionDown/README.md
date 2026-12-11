# Integer consensus is mortality one dimension down: a sign wall for the Černý problem

## Summary

A synchronizing word of a DFA with n states is exactly a product of its transition matrices that has rank one. These matrices are row-stochastic 0/1 matrices. The natural extension is to an arbitrary finite set of integer row-stochastic matrices M_i ∈ M_d(ℤ) with M_i·**1** = **1**, negative entries allowed: does some product have rank one, so that all rows are equal ("exact consensus")? We prove that this problem, in dimension d and with m generators, is the same problem as matrix mortality in dimension d − 1 with m generators. This holds in both directions, with integrality, dimension and generator count all preserved. So the integer Černý problem splits sharply at the sign:

* **Nonnegative entries.** These are exactly DFAs. Consensus is decidable in polynomial time, and Shitov's bound, Lean-verified per the Palomar entry, gives a witness of length at most 0.1654 d³ + 3d². Read through our equivalence, Shitov's bound is a cubic mortality theorem for the quotient matrices of transformations.
* **Signed entries, d = 3.** The problem is exactly the 2×2 integer mortality problem, a well-known open problem. It is decidable for two generators (Bournez–Branicky) and for at most one invertible generator (Heckman).
* **Signed entries, d ≥ 4.** The problem is undecidable for six 4×4, four 6×6, three 10×10 and two 16×16 matrices (from Cassaigne–Halava–Harju–Nicolas). There is no computable Černý function: no computable bound on the shortest consensus word in terms of the input size.

## Main theorems

**Theorem A (consensus ≡ mortality, one dimension down).** Let R be ℤ or ℚ and d ≥ 2. Write STOCH_R(d, m) for the problem: given M_1, …, M_m ∈ M_d(R) with M_i**1** = **1**, does the semigroup they generate contain a rank-one matrix? Write MORT_R(d−1, m) for the problem: given A_1, …, A_m ∈ M_{d−1}(R), does the semigroup they generate contain 0? There are polynomial-time reductions both ways. They preserve m, preserve the length of every witnessing word, and send the word w to the same word w.

**Corollary B (sign wall).**
1. Integer row-stochastic matrices with nonnegative entries are exactly DFA transition matrices. Consensus is in P (indeed NL). A consensus word exists of length ≤ (7/48 + 15625/798768)d³ + 3d², by Shitov, Lean-verified per the Palomar entry.
2. STOCH_ℤ(3, m) is MORT_ℤ(2, m). It is decidable for m = 2 and for generator sets with at most one invertible matrix. Its general decidability is equivalent to the open 2×2 mortality problem, and it is NP-hard (Bell–Hirvensalo–Potapov).
3. STOCH_ℤ(4, 6), STOCH_ℤ(6, 4), STOCH_ℤ(10, 3) and STOCH_ℤ(16, 2) are undecidable.
4. For each of the undecidable cases in (3), let C(s) be the largest length of a shortest consensus word over all positive instances of bit size ≤ s. Then C is not bounded by any computable function. By contrast, item (1) gives a cubic bound for nonnegative instances.
5. STOCH_ℤ(2, m) is decidable: a product is rank one iff some generator is rank one.

**Corollary C (Shitov as a mortality theorem).** For a transformation τ of {1,…,n}, let Q(τ) ∈ M_{n−1}(ℤ) be the induced map on ℤⁿ/ℤ**1** in the basis e_1, …, e_{n−1}. Its entries lie in {−1, 0, 1}. A finite set of such matrices is mortal iff the DFA is synchronizing, and in that case it has a killing word of length ≤ 0.1654 n³ + 3n². So the quotient-of-transformation class has polynomially bounded killing words. Corollary B(4) shows that no such bound survives for general integer matrices in dimension ≥ 3.

## Relation to the Palomar entry

* **Entry.** PALOMAR-2026-12-11-000042, author S. Niedzielski, theorem `CernyConjecture.shitov_upper_bound` (with `OhbaConjecture.ohba_conjecture`). Source repository ChironTheCentaur/formal-conjectures-proofs at commit 66cd921. The statement is taken verbatim from google-deepmind/formal-conjectures.
* **Fidelity check.** We read the Lean statement. It says that for every DFA (Mathlib `DFA α σ`, any alphabet, finite state type) that has a word w with ∃p ∀q, evalFrom q w = p, there is such a word of length ≤ (7/48 + 2·15625/1597536)·n³ + f(n). Here f = o(n³) is chosen uniformly before the automaton; the abstract says f(x) = 3x². The start and accept data of Mathlib's `DFA` play no role. The statement matches Shitov (2019) and carries no extra hypotheses: "standard axioms only" per the entry. We use it only in Corollaries B(1) and C.
* **Prior art.** Mortality: Paterson (1970); Cassaigne–Halava–Harju–Nicolas (arXiv:1404.0644); Bournez–Branicky (Theory Comput. Syst. 2002); Heckman (arXiv:1912.09991); Bell–Hirvensalo–Potapov (2012); Bell–Potapov–Semukhin (arXiv:1902.10188). Linear-algebraic views of synchronization go back to Kari, Ananichev–Volkov and others. Kiefer–Mascle studied killing words for nonnegative integer matrices. The quotient trick ℤⁿ/ℤ**1** is standard linear algebra. Our contribution is the exact two-way equivalence with dimension shift, and the resulting placement of the Černý problem on a sign wall in our sharp-threshold pattern. We expect specialists to regard Theorem A as folklore-level.

## Results table

| Statement | Status |
|---|---|
| A. STOCH_R(d,m) ≡ MORT_R(d−1,m), word-preserving, R = ℤ, ℚ | PROVED |
| B1. Nonnegative integer case = DFA; cubic witness | PROVED (uses Palomar 000042) |
| B2. d = 3 ≡ 2×2 integer mortality; decidable for m = 2 and ≤ 1 invertible; NP-hard | PROVED (transfer of cited results) |
| B3. Undecidable at (4,6), (6,4), (10,3), (16,2), and for every larger d with the same m | PROVED (transfer of CHHN) |
| B4. No computable Černý function for signed integer consensus, d ≥ 4 | PROVED |
| B5. d = 2 decidable | PROVED |
| C. Shitov's bound = cubic killing-word bound for quotient-of-transformation matrices | PROVED (uses Palomar 000042) |
| Q1. Exact consensus for nonnegative *rational* stochastic matrices (probabilistic automata) decidable? | OPEN |
| Q2. STOCH_ℤ(3, m) for m ≥ 3 (= 2×2 mortality) | OPEN |
| Q3. STOCH_ℤ(4, m) for m ≤ 5 | OPEN |

Status: written proof, not independently audited.

## Score

5/10. This is a clean, citable dictionary placing the Černý problem on a sign wall. The equivalence itself is elementary and probably folklore. It would sit just below the current Top-40 (rank ≈ 41–45).

## Open questions

1. (Q1) Probabilistic automata: given nonnegative rational row-stochastic matrices, is exact consensus decidable? The quotient matrices are signed, so the DFA argument does not apply, and none of the mortality undecidability constructions is stochastic and nonnegative.
2. Does every class of integer row-stochastic matrices with polynomially bounded consensus words have consensus decidable in polynomial time? What is the largest such class containing the DFAs?
3. (Q2) The 2×2 mortality problem is now also the 3-state signed Černý problem.

## Credits

Shitov's bound: Y. Shitov (2019), Lean formalization per Palomar entry PALOMAR-2026-12-11-000042 (S. Niedzielski). Mortality results: Paterson; Cassaigne, Halava, Harju, Nicolas; Bournez, Branicky; Heckman; Bell, Hirvensalo, Potapov. Written in the programme of D. Ganz (Manin 7.2, Hexagon 2612.00484; decidability frontier, Hexagon 2612.00860).
