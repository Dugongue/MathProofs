# Exact symbolic compilation from adaptive one-way communication cuts

Suppose a Boolean evaluator has an adaptive decomposition with bounded one-way communication at every split. A SAT oracle can recover the local Boolean factors and check a supplied decomposition. Assuming P=NP, the same bounds permit finding an undisclosed decomposition in polynomial time. The output includes both the exact multilinear extension and a nonnegative generating polynomial of accepting assignments.

## Recovering local factors using SAT

Let g(a,b) be a Boolean circuit on disjoint blocks A and B. A row is the function of b obtained by fixing a. If there are k different rows, choose a representative a_i for each and set R_i(b)=g(a_i,b). Let L_i(a) test whether a has row R_i. Then
\[
g(a,b)=\sum_{i=1}^{k}L_i(a)R_i(b).
\]
The Boolean factors have disjoint variables, and the terms have disjoint accepting assignments.

Given representatives a_1,...,a_j, query
\[
\exists a,b_1,\ldots,b_j\quad
\bigwedge_{i=1}^{j}\bigl(g(a,b_i)\ne g(a_i,b_i)\bigr).
\]
A witness yields a new row. An unsatisfiable answer certifies completeness. To fix the row order, take the lexicographically first feasible a by standard SAT self-reduction. If the query still succeeds at j=r, reject the stated row bound r. For j≤r the query circuit has polynomial size in r and the length of the evaluator.

Starting with no probe columns, find a column distinguishing any two representatives still sharing a signature. Each added column increases the number of distinct signatures, so at most k−1 probes suffice. A class evaluator L_i(a) is a conjunction of comparisons g(a,b)=R_i(b) at those probes. Completeness of the representative list makes probe equality equivalent to equality on the whole cube. R_i substitutes constants into a single copy of g, and the sole class at k=1 is identically one. The row identity is the optimal deterministic one-way communication message. [Kushilevitz and Nisan, *Communication Complexity*](https://doi.org/10.1017/CBO9780511574948)

## Adaptive decomposition and symbolic output

At every occurrence of a subproblem on a variable set S of size greater than two, choose a proper ordered split S=A ⊔ B. Recursively decompose the 2k Boolean subproblems L_i on A and R_i on B. Each occurrence may choose its own split. Stop on sets of size at most two. A decomposition structure specifies each split and the children in canonical row order. Let s be the total number of occurrences.

On each path, multiply max(1,k−1) for the steps that enter left children, using the actual row counts k at the preceding nodes. Suppose each product is at most b and all row counts are at most r. Every intermediate Boolean evaluator has gate count O(b(|C|+n)), where C is the input circuit and n the number of variables. Right children substitute constants. Each left child with t≥1 probes uses t≤k−1 copies of its parent and O(t) extra gates, while a left child with no probes is constant one. Dividing by the accumulated product shows that each step adds O(1) to the normalized gate bound. Each path has at most n splits. Variable indices and query encodings add at most polynomial overhead.

Given a decomposition structure and polynomial bounds s,b,r, a deterministic polynomial-time SAT-oracle algorithm reconstructs its evaluators and checks all bounds. The row bound can be tested before building any children and the product bound before duplicating their gate circuits. If only existence is promised, nondeterministically guess the structure and run this verifier. The existence predicate with a prescribed encoding prefix lies in NP^NP. Under P=NP it is in P, so bit-prefix search yields a valid structure in polynomial time. With fixed r and each side at most two thirds of the parent variables, s and b are polynomial because depth is O(log n) and branching is at most 2r.

For a Boolean function h on a set T put
\[
E_h(x)=\sum_{\alpha\in\{0,1\}^T}h(\alpha)
 \prod_{\alpha_j=1}x_j\prod_{\alpha_j=0}(1-x_j),
\qquad
W_h(x)=\sum_{\alpha\in\{0,1\}^T}h(\alpha)\prod_{\alpha_j=1}x_j .
\]
E_h is the unique multilinear extension. W_h contains each accepting assignment monomial with coefficient one. Tabulate both polynomials at leaves of at most two variables. At an internal node use
\[
E_g=\sum_i E_{L_i}E_{R_i},\qquad W_g=\sum_i W_{L_i}W_{R_i}.
\]
These identities follow by expansion because every assignment to A ⊔ B is a unique pair and each left assignment belongs to one row class. Thus both formulas have size O(s) and work over any field. The formula for W_g uses only addition, multiplication, zero and one. Evaluating it at all ones gives an exact integer count, with intermediate integers of polynomial bit length because each subexpression counts subsets of its assignments. Annotating each gate with degrees 0 through d gives the degree-d homogeneous output with size O(s(d+1)^2). If no assignment of weight below d is accepted, the degree-d layer also agrees between E_g and W_g because each accepted assignment's contribution to E_g has minimum degree equal to its weight.

Disjoint rectangles and model counting through deterministic decomposable forms are established. The claims here concern SAT recovery of both Boolean factor evaluators, explicit evaluator-size bounds under repeated recursion, and choosing individual variable splits for the recovered factors. [Darwiche, *On the Tractable Counting of Theory Models*](https://arxiv.org/abs/cs/0003044) · [Bova, Capelli, Mengel and Slivovsky, *Knowledge Compilation Meets Communication Complexity*](https://ijcai.org/proceedings/2016/147) · [de Colnet, *On the Relative Efficiency of Dynamic and Static Top-Down Compilation to Decision-DNNF*](https://doi.org/10.4230/LIPIcs.SAT.2024.11)

## Balanced local splits with exponential global cut ranks

Use d=16 perfect matchings M_0,...,M_{d−1} on N=2q² data vertices for q≥4. They are the bipartite double cover of the eight Margulis–Gabber–Galil permutations on (Z/qZ)², augmented with eight copies of the identity matching. The four forward permutations are (x,y)↦(x+2y,y), (x,y)↦(x+2y+1,y), (x,y)↦(x,y+2x), and (x,y)↦(x,y+2x+1). Take these and their inverses. For each permutation join every vertex in the left copy to its image in the right copy. If A is the symmetric adjacency of the eight permutations, the augmented double cover has off-diagonal adjacency blocks A+8I. These blocks have nonnegative eigenvalues and second eigenvalue at most 8+5√2, so the double cover's second eigenvalue has the same bound. The degree is 16. Applying the Laplacian Rayleigh inequality to the centered indicator of a cut S gives at least (8−5√2)|S|(1−|S|/N) crossing edges in the union, counted with multiplicity. For |S| between N/3 and 2N/3, some matching therefore has at least (8−5√2)N/72 crossing edges. The expander matching rank method is due to Kayal, Nair and Saha. [Gabber and Galil, *Explicit Constructions of Linear-Sized Superconcentrators*](https://doi.org/10.1016/0022-0000(81)90040-4) · [Karayel, *Expander Graphs*, formalization of the spectral bound](https://isa-afp.org/entries/Expander_Graphs.html) · [Kayal, Nair and Saha, STACS 2016, Section 3](https://doi.org/10.4230/LIPIcs.STACS.2016.46)

Use m=N/2 control pairs (a_t,b_t), and require exactly one true bit per pair. For valid controls set j=Σ_t a_t mod d. Accept precisely when the true data vertices cover M_j, and reject invalid controls. The Boolean evaluator has linear size for fixed d.

Split control variables from data variables at the root. There are at most d+1 rows including the zero row. A nonzero row class checks validity and membership in a subset of residues, because equal rows merge their residues. The zero row class is the complement of a validity-and-residue check. Recursively split each such control check or its complement by dividing the whole pairs as evenly as possible. A right row depends only on validity and residue on the left. Invalid left inputs share one constant row. Each right residual is a validity-and-residue check or its complement, or a constant. Each left class is also such a check or its complement, the latter if it includes invalid inputs. This closes the recursion with at most d+1 rows. In a data branch, split by whole edges of its matching into groups of as equal size as possible. The right row depends on whether the whole left group is covered. Both factors are coverage checks, complements, or constants. These decompose the same way with at most two rows. Constants decompose with one row using any balanced split. Thus all splits satisfy the two-thirds bound and all counts are at most d+1.

The first accepting assignments have weight m+N/2 and choose one endpoint per control pair and one endpoint of each selected matching edge. There are 2^(m+N/2) distinct such assignments. Their polynomial sums, over each residue, its control polynomial times the product of matching endpoint sums. The control polynomials can be computed together in linear size for fixed d by maintaining d running residue classes.

In any global tree with a leaf for each variable, descend to the child with more data leaves until its data count first drops to at most 2N/3. That count is more than N/3, so some matching M_j crosses this cut at t≥(8−5√2)N/72 edges. Fix valid control bits of residue j, possible because m≥d−1, and set endpoints of noncrossing matching edges to one. The resulting evaluation submatrix on crossing endpoints is a tensor product of t two-by-two OR tables, each with determinant −1. It has rank 2^t over every field. Invertible Boolean zeta transforms on the two sides give the same lower bound on the multilinear extension's coefficient cut. For the first accepting layer coefficient matrix, instead fix control exponents to the valid assignment and prescribe exactly one endpoint of each noncrossing edge. The remaining coefficient submatrix is the tensor product of t two-by-two swap matrices, also of rank 2^t. This proves exponential rank at a cut of every global tree for both symbolic outputs at their indicated scopes.

## Directed Hamiltonian-cycle specialization

Fix an allowed set of arcs on v≥2 vertices, without loops. The Boolean evaluator accepts when the indicated arcs contain a spanning directed cycle. No accepted arc set has size below v, and each accepted set of size v is exactly the arc set of one spanning directed cycle. Thus the degree-v layer of either symbolic output is the Hamiltonian-cycle polynomial on the allowed arcs. Assuming P=NP supplies a polynomial-size Boolean evaluator uniformly. The theorem supplies a polynomial-time exact compiler and count on graph families satisfying the adaptive decomposition promise with polynomial budgets. The matching control example establishes the promise for its own Boolean family. The promise for unrestricted directed Hamiltonicity remains open.

This is a written mathematical proof. Lean verification remains open.
