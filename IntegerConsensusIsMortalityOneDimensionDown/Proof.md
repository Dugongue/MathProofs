# Proofs

## Definitions

R is ℤ or ℚ, d ≥ 2, and **1** ∈ R^d is the all-ones column vector. A matrix M ∈ M_d(R) is *row-stochastic* if M**1** = **1**. Negative entries are allowed. Every product of row-stochastic matrices is row-stochastic, and no row-stochastic matrix is 0.

* **STOCH_R(d, m).** Input: row-stochastic M_1, …, M_m ∈ M_d(R). Question: is there a nonempty word w = i_1⋯i_k with rank(M_w) = 1, where M_w = M_{i_1}⋯M_{i_k}? Such a w is a *consensus word*. A row-stochastic matrix has rank one iff all of its rows are equal: if M = uvᵀ and M**1** = **1**, then u(vᵀ**1**) = **1**, so u is a multiple of **1**.
* **MORT_R(n, m).** Input: A_1, …, A_m ∈ M_n(R). Question: is there a nonempty word w with A_w = 0? Such a w is a *killing word*.

## Lemma 1 (quotient)

Let L = R^d and N = R**1**. Since **1** is primitive in ℤ^d, the quotient L/N is free of rank d − 1, with basis the images ē_1, …, ē_{d−1} of e_1, …, e_{d−1}, where ē_d = −(ē_1 + ⋯ + ē_{d−1}). A row-stochastic M fixes N, so it induces an R-linear map Q(M) on L/N. Its matrix in this basis lies in M_{d−1}(R), and Q(MM′) = Q(M)Q(M′).

**Claim.** For row-stochastic M, rank M = 1 iff Q(M) = 0.

*Proof.* Q(M) = 0 iff im M ⊆ N. If rank M = 1, then im M is a line containing M**1** = **1**, so im M = N. Conversely, if im M ⊆ N then rank M ≤ 1, and rank M ≠ 0 since M**1** = **1**. (For R = ℤ we use that ℤ^d/N is torsion-free, so Q(M) = 0 over ℤ iff it is 0 over ℚ.) ∎

*Explicit form.* Q(M)_{ij} = M_{ij} − M_{dj} for 1 ≤ i, j ≤ d − 1. To see this, write Me_j = Σ_q M_{qj} e_q and reduce e_d ≡ −Σ_{i<d} e_i. The coefficient of e_i is M_{ij} − M_{dj}.

## Theorem A

**(⇒) STOCH_R(d,m) ≤ MORT_R(d−1,m).** Map (M_i) to (Q(M_i)). Q is multiplicative, so Q(M_w) = Q(M)_w for every word w. By Lemma 1, w is a consensus word for (M_i) iff w is a killing word for (Q(M_i)). The map is computed entrywise in polynomial time.

**(⇐) MORT_R(d−1,m) ≤ STOCH_R(d,m).** Given A_i ∈ M_{d−1}(R), put c_i = **1** − A_i**1** ∈ R^{d−1} and

M_i = [[A_i, c_i], [0, 1]] ∈ M_d(R).

Then M_i**1** = **1**. Block upper-triangular matrices with corner 1 multiply as [[A, c],[0,1]]·[[A′, c′],[0,1]] = [[AA′, Ac′ + c],[0,1]]. So M_w = [[A_w, c_w],[0,1]] for some c_w.

* If A_w = 0, every row of M_w has the form (0, …, 0, x). The last row is (0, …, 0, 1). So rank M_w = 1.
* If A_w ≠ 0, pick a row r ≤ d − 1 whose first d − 1 entries are not all zero. That row and the last row (0, …, 0, 1) are linearly independent, so rank M_w ≥ 2.

So w kills (A_i) iff w is a consensus word for (M_i). Both reductions preserve m and send each word to itself, so shortest-witness lengths are equal. ∎

## Corollary B

**(1) The nonnegative case is the DFA case.** A row of nonnegative integers summing to 1 has exactly one entry 1 and the rest 0. So a nonnegative integer row-stochastic M is the matrix T_τ with (T_τ)_{q,τ(q)} = 1 of a map τ: [d] → [d]. One checks (T_a T_b)_{q,r} = [τ_b(τ_a(q)) = r], so the word w corresponds to reading w left to right in the DFA with letters τ_i. The rank of T_τ is |im τ|, so rank one means that w collapses every state to one state. That is, w is a synchronizing word.

Whether a DFA is synchronizing is decidable in polynomial time, and in NL: it is synchronizing iff every pair of states can be merged (Černý; Eppstein 1990). Shitov's theorem, PALOMAR-2026-12-11-000042, `CernyConjecture.shitov_upper_bound`, gives a synchronizing word of length ≤ (7/48 + 2·15625/1597536)d³ + f(d) with f = o(d³), and f(x) = 3x² per the entry's abstract. Note 2·15625/1597536 = 15625/798768, and the constant is ≈ 0.16539.

**(2) d = 3.** By Theorem A, STOCH_ℤ(3,m) and MORT_ℤ(2,m) reduce to each other, with the same m and polynomial overhead.

* Bournez–Branicky (Theory Comput. Syst. 35 (2002)) decide mortality of two rational 2×2 matrices. So STOCH_ℤ(3,2) is decidable.
* Heckman (arXiv:1912.09991) decides mortality for finite sets of rational 2×2 matrices containing at most one invertible matrix. In the reduction (⇒), det M = det Q(M), because in a basis of ℚ^d adapted to N the matrix M is block-triangular with corner 1. So the hypothesis transfers verbatim to "at most one invertible generator".
* NP-hardness of 2×2 integer mortality (Bell–Hirvensalo–Potapov, 2012) transfers through (⇐).
* Decidability of STOCH_ℤ(3,m) for all m is equivalent to decidability of 2×2 integer mortality, which is open.

**(3) d ≥ 4.** Cassaigne–Halava–Harju–Nicolas (arXiv:1404.0644) prove MORT_ℤ(3,6), MORT_ℤ(5,4), MORT_ℤ(9,3) and MORT_ℤ(15,2) undecidable. By (⇐), STOCH_ℤ(4,6), STOCH_ℤ(6,4), STOCH_ℤ(10,3) and STOCH_ℤ(16,2) are undecidable. Padding with an identity block (A ↦ diag(A, I)) would not preserve mortality. Padding with a zero block does: MORT_ℤ(n,m) ≤ MORT_ℤ(n+1,m) via A ↦ diag(A, 0), since diag(A_w, 0) = 0 iff A_w = 0. So undecidability propagates upward: STOCH_ℤ(d, 6) is undecidable for all d ≥ 4, and likewise for the other three pairs.

**(4) No computable Černý function.** Fix an undecidable pair (d,m) from (3). Suppose g is computable and every positive instance of bit size ≤ s has a consensus word of length ≤ g(s). Then the following procedure decides STOCH_ℤ(d,m): compute g(s), enumerate all words of length ≤ g(s), and test each product for rank one by exact integer arithmetic. That contradicts (3). So C(s) eventually exceeds every computable function. By (1), C(s) is O(d³) on nonnegative instances.

**(5) d = 2.** Here Q(M) is the 1×1 matrix (M_11 − M_21), and Q(M_w) is the product of the scalars Q(M_i) over the letters of w. That product is 0 iff some letter has Q(M_i) = 0, iff some generator already has rank one. ∎

## Corollary C

For a DFA with transformations τ_1, …, τ_m on [n], put A_i = Q(T_{τ_i}) ∈ M_{n−1}(ℤ). By the explicit form, (A_i)_{jk} = [τ_i(j) = k] − [τ_i(n) = k], which lies in {−1, 0, 1}. By Theorem A and (1), (A_i) is mortal iff the DFA is synchronizing, with the same words. Shitov's bound is therefore a killing-word bound of 0.1654n³ + 3n² for this class. By (4), no computable bound exists for all integer matrices of dimension 3 with six generators: these are the quotients of STOCH_ℤ(4,6) instances. ∎

## Remarks and open problems

* **Q1, probabilistic automata.** Nonnegative rational row-stochastic matrices have quotients with signed entries. Rank one is an exact algebraic coincidence, unlike the eventual or limit synchronization studied for Markov decision processes. Neither the DFA argument nor the CHHN constructions apply. Is exact consensus decidable here?
* **Q2.** Decide STOCH_ℤ(3,m) for m ≥ 3. This is the same problem as 2×2 integer mortality.
* **Q3.** Decide STOCH_ℤ(4,m) for 2 ≤ m ≤ 5.
* **Manin-style reading.** The wall separates instances whose semigroup is finite from the general case. A nonnegative integer row-stochastic semigroup is a transformation monoid, so it is finite, and the witness bound there is polynomial (Shitov), not merely finite. Once a single sign is allowed, the full mortality problem appears one dimension down. This matches the pattern of D. Ganz's Manin 7.2 dichotomy (Hexagon 2612.00484): decidable when the relevant image is finite, universal once infinite-order behaviour is available. Here, though, the universal side needs dimension ≥ 4 rather than two terms.
