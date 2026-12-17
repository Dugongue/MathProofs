# Query complexity over F_2: rank, forms and invariant properties

**Status.** Written proofs, not independently audited. Every exact formula below was also compared with exhaustive enumeration on small sizes (about 3.17 million comparisons, no mismatch). Items marked PARTIAL or OPEN in the files are not claimed.

**What this is.** 59 numbered results that continue the companion package [ExactQueryComplexity](../ExactQueryComplexity/). That package computed the query measures of individual Boolean functions; this one proves the general statements behind those values. The measures are the standard ones: decision-tree depth D, sensitivity s (s_0, s_1), block sensitivity bs, certificate complexity C (C_0, C_1), real degree deg and F_2-degree deg_2. A function on N bits is *evasive* if D = N. Matrices and tensors are over F_2 and each query reads one entry.

## Files

| File | Contents | Items |
|---|---|---|
| [RankDegreeOverF2.md](RankDegreeOverF2.md) | the F_2-degree of every function of the rank of an m x n matrix; the F_2-polynomial of [rank <= r]; bounds for symmetric and alternating matrices | 10 |
| [SymmetricAndAlternatingMatrices.md](SymmetricAndAlternatingMatrices.md) | character sums over symmetric and alternating matrices of given rank against an arbitrary quadratic form; full degree and evasiveness of functions of the rank; sensitivity, block sensitivity and certificates of the rank thresholds | 16 |
| [QuadraticPolynomials.md](QuadraticPolynomials.md) | all Boolean functions of F_2-degree 2: hardness of computing each measure, decision-tree depth, and inequalities between the measures under a bound on the F_2-degree | 18 |
| [InvariantTensorProperties.md](InvariantTensorProperties.md) | properties of k-tensors invariant under GL x ... x GL: parity and degree theorems, multilinear rank, the complete answer for 2 x 2 x n, signed counts of strata | 15 |

## Selected results

| Result | Where |
|---|---|
| deg_2 [rank A <= r] = max(m,n)·(min(m,n) - r) for all m, n, r. This was open in the companion package. The proof shows that the number of r-dimensional subspaces of F_2^m with all m cyclically consecutive Plücker coordinates nonzero is odd for every (r, m), by counting chains of flags modulo 2. | Rank degree, 1–3 |
| For every function g of the rank, deg_2 g(rank A) = max(m,n)·(min(m,n) - k), where k is the least index with g(k) ≠ g(k+1). | Rank degree, 4 |
| The top-degree monomials of [rank <= 2] on m x m matrices are exactly those whose column complements form a Hamiltonian cycle on the rows, each edge once: m!(m-1)!/2 monomials. | Rank degree, 7 |
| For a quadratic form Q on F_2^n, the sum of (-1)^{<Q,A>} over symmetric A of rank at most K is given in closed form by the polar rank of Q, the restriction of Q to its radical, and Σ_x (-1)^{Q(x)}. The Arf invariant enters only the odd partial sums. Proof by one-row bordering. | Symmetric, 1–3 |
| Signed counts by rank and type for the weight sign, for every n; the period 8 of the companion result ε_n 2^{floor(n^2/4)} is the period of Re (1+i)^{n+1}. | Symmetric, 4 |
| Every nonconstant function of the rank of an alternating matrix has full real degree and is evasive. For symmetric matrices the same holds when n ≡ 2 (mod 4); for n ≡ 1 (mod 4) the degree is full iff the function separates some pair of ranks {2h, 2h+1}; for n ≡ 4 (mod 8) the rank-n/2 matrices have signed count 0. | Symmetric, 6–7 |
| s_1 of symmetric singularity is floor((n+1)^2/3). In general s_1 [rank <= r] on symmetric matrices is an explicit maximum over balanced partitions, and equals N iff n <= 2^{n-r+1} - 2. For alternating matrices s_1 [rank <= 2t] is the Turán number t(n, 2^{n-2t} - 1). | Symmetric, 10, 11, 13 |
| Symmetric [rank <= r], zero side: s_0 = (r+1)(r+2)/2; for even r <= n-2, bs_0 = s_0 + floor((r+2)/3) and C_0 = s_0 + r. | Symmetric, 14 |
| For functions of F_2-degree 2 (given by a graph G and a set S), deciding s >= k, deg >= k, bs >= k is NP-complete, and C >= k, D >= k are both NP-hard and coNP-hard. Each measure is approximable within factor 2 by counting relevant variables and NP-hard to approximate within 2 - ε. | Quadratic, 2–6 |
| If G is a forest then D = C = bs for every S, computable in linear time, and the form is evasive iff s = n. The same holds for every graph that can be dismantled by deleting vertices p with e_p in the column space of the adjacency matrix. | Quadratic, 8–10 |
| If deg_2(f) <= d, every minimal sensitive block has at most d elements, so C_x <= d·bs_x - (d-1)·s_x at every input; this is the strongest pointwise linear inequality. For d = 2, C <= 2bs - 1 globally. Also D <= 2^{d-1}·s. | Quadratic, 14–18 |
| For every format and every GL x ... x GL-invariant property f of tensors: the number of tensors with the property is ≡ f(0) + f(rank one) (mod 2). So deg_2 f = N iff f separates the zero tensor from rank-one tensors, and then f is evasive with full real degree. | Tensors, 4 |
| Every nonconstant function of the multilinear rank of a 3-tensor has s = N, hence is evasive. This covers conciseness, slice rank at most one, and all Boolean combinations of flattening-rank conditions. | Tensors, 5–6 |
| Every nonconstant invariant property of 2 x 2 x n tensors is evasive, for every n: each has s = N or deg = N. The 11 orbit types have signed counts that are explicit polynomials in 2^n. | Tensors, 8–9 |
| Every nonconstant invariant property has deg > N/2^k. | Tensors, 3 |

## Enumeration-only data (not theorems)

- All 2^20 - 2 nonconstant invariant properties of 2 x 3 x 3 tensors (21 orbits) have s = N or deg = N.
- For quadratic forms of bipartite graphs, D = C = bs in every enumerated case (about 1.9 million), including all graphs on at most 6 vertices with every S.
- deg_2 [rank <= n - c] on symmetric n x n matrices equals (c+1)n/2 for odd c and c(n+1)/2 for even c, for n <= 6. On alternating matrices it equals (c-1)n/2 for n <= 7.
- A graph on 8 vertices with s = bs = 6 and C = 7, so the pointwise inequality C_x <= 2bs_x - s_x has no global analogue.
- For n ≡ 1 (mod 4), [rank <= r] on symmetric matrices with r odd has deg < N; for n = 5 it has deg = 14 and D = 15.

## Main open questions

1. Is every nonconstant GL x GL x GL-invariant property of tensors over F_2 evasive? Stronger: does each have s = N or deg = N? Proved for matrices, for 2 x 2 x n, for functions of multilinear rank, and when f(0) ≠ f(rank one).
2. Is [rank <= 7] on symmetric 9 x 9 matrices evasive? It has deg < N and s < N, and is the first function of the rank of a symmetric matrix for which neither argument applies.
3. Is D = C = bs for the quadratic form of every bipartite graph?
4. Is D >= k PSPACE-complete for quadratic forms, and is evasiveness of a quadratic form decidable in polynomial time?
5. The exact F_2-degree of [rank <= r] on symmetric and alternating matrices.
6. Which families of m r-subsets of [m] have an odd number of F_2-representations? For r = 2 these are the Hamiltonian cycles; for (m, r) = (6, 3) there are two classes.

## Known results used

Cited by name where used: Rivest–Vuillemin; Nisan (s = bs = C for monotone functions); the signed-count criterion for full degree; Marsaglia–Styan (rank additivity); Jacobi's complementary minor identity; Turán's theorem; the classification of quadratic forms in characteristic 2; Delsarte–Goethals (eigenvalues of the alternating forms scheme, used only for a general closed form that is otherwise determined by the recursions in the file); NP-hardness of nearest codeword and of MAX-E3-LIN-2 with Håstad's gap; multiplicativity of D under composition. The character sums of the symmetric-matrices file are eigenvalues of the association schemes of symmetric bilinear forms and quadratic forms; the proofs given here are self-contained.
