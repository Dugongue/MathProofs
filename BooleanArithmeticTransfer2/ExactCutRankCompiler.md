# Exact counting and symbolic circuits from low-rank witness cuts

Let \(F_x\colon \{0,1\}^m\to K\) be an entry evaluator running in time polynomial in its input length, where the witness length \(m\) is polynomially bounded in \(|x|\) and computable in polynomial time. The output field \(K\) is an explicitly encoded prime field or \(\mathbb Q\) with exact binary arithmetic. A rooted binary tree \(T\) has the \(m\) witness coordinates as its labeled leaves. For a node \(v\), let \(S_v\) be its set of leaves and define the cut matrix

\[
M_v(a,b)=F_x(a,b),\qquad
a\in\{0,1\}^{S_v},\quad b\in\{0,1\}^{[m]\setminus S_v}.
\]

The width of \(T\) is the largest rank of these matrices. Define \(r_*(F_x)\) as the minimum width over all such trees.

**Theorem.** Given a width-\(r\) tree, a deterministic algorithm with an NP oracle constructs a division-free arithmetic circuit of size \(O(m\max(1,r)^3)\) in time polynomial in the input length and \(1+r\). The circuit computes

\[
P_x(X)=\sum_{a\in\{0,1\}^m}F_x(a)\prod_{i=1}^m X_i^{a_i}.
\]

If \(P=NP\), a suitable tree and circuit can be constructed without being supplied the tree or the width bound, in time polynomial in the input length and \(1+r_*(F_x)\). In particular a polynomial bound on \(r_*(F_x)\) suffices for polynomial-time numerical summation and symbolic circuit construction. For integer-valued witnesses and \(K=\mathbb Q\), numerical summation at \(X_i=1\) has polynomial bit complexity and gives the exact integer answer. For a coefficient field \(\mathbb F_p\), the evaluation gives the sum in that field.

## Recovering bases for implicit cut matrices

For a given cut, maintain lists of row and column indices \(R,C\) with \(B=M[R,C]\) invertible. An empty list gives a zero approximation. Ask whether there are row and column indices \(a,b\) with

\[
M(a,b)\ne M[a,C]B^{-1}M[R,b].
\]

The query is in NP. The indices are bit strings of total length \(m\), and the equality check is exact polynomial-time arithmetic in the current list size. If the answer is yes, recover a witnessing pair by testing successive prefixes. By the Schur complement formula, appending that pair produces an invertible submatrix one size larger. If the answer is no, the displayed product represents the entire matrix. Thus for a rank-\(r_v\) cut the procedure stops with \(r_v\) selected rows and columns. For the zero tensor one can stop at the empty root lists and output the constant zero circuit.

For nonzero \(F_x\), denote the selected row assignments at node \(v\) by \(R_v\), the selected outside contexts by \(C_v\), and the invertible matrix by \(B_v\). Put \(Q_v(a)=M_v[a,C_v]\), a row vector. For any outside assignment \(b\) the recovery gives

\[
F_x(a,b)=Q_v(a)B_v^{-1}M_v[R_v,b].
\]

## Compiling the circuits

For each outside context \(c\in C_v\) form the polynomial

\[
P_{v,c}(X)=\sum_{a\in\{0,1\}^{S_v}}F_x(a,c)\prod_{i\in S_v}X_i^{a_i}.
\]

For a leaf these are the two-term polynomials \(F_x(0,c)+F_x(1,c)X_i\). At an internal node \(v\) with children \(u,w\), fix the outside context \(c\) at \(v\) and let \(Z_c\) be the table \((F_x(\alpha,\beta,c))_{\alpha\in R_u,\ \beta\in R_w}\). Using the exact matrix reconstruction first for \(u\) and then for \(w\) gives

\[
F_x(a,b,c)
=Q_u(a)B_u^{-1}Z_c B_w^{-{\mathsf T}}Q_w(b)^{\mathsf T}.
\]

Summing over \(a,b\) with their monomial weights factors because the two children have disjoint variables. With \(D_c=B_u^{-1}Z_cB_w^{-{\mathsf T}}\), this gives the gate recipe

\[
P_{v,c}
=\sum_{i,j}(D_c)_{ij}P_{u,C_u[i]}P_{w,C_w[j]}.
\]

There are at most \(r\) contexts and \(r^2\) products per context. The only outside context at the root is empty, so its output gives \(P_x\). All matrix inverses are used to compute circuit constants. Circuit gates use only addition and multiplication. Allowing arbitrary pairs of leaf weights in place of \(1,X_i\) also computes exact sums after restricting any witness coordinates.

Over \(\mathbb Q\), determinants of the polynomial-bit pivot entries have polynomial bit length by the Hadamard bound. Consequently the constants in \(D_c\), computed by exact linear algebra from those matrices and \(Z_c\), have polynomial bit length. With integer witnesses and all leaf weights equal to one, each complete message \(P_{v,c}(1)\) is an integer sum of at most \(2^m\) polynomial-bit integers. Compute and reduce each complete message before using it at a parent. Summation of \(O(r^2)\) rational terms with polynomial-bit denominators has polynomial bit cost, so the integer evaluation has the asserted bit complexity.

## Finding the tree

For a guessed tree and a proposed width bound \(s\), any violation has a certificate consisting of a node and an \((s+1)\)-by-\((s+1)\) minor of nonzero determinant. The row and column indices have polynomial-size descriptions in the input and the unary bound \(s\). Thus validity of a proposed tree is in coNP. Searching for a tree meeting that bound and a given prefix of its description is in \(\Sigma_2^P\). Under \(P=NP\) these decisions and the basis searches above are deterministic polynomial-time operations.

Try bounds \(1,2,4,\ldots\) until one succeeds, then recover a tree by testing successive description prefixes. The final bound is at most \(2\max(1,r_*(F_x))\). The search and compilation are polynomial in the input and the minimum cut width, as claimed.

## Exact integer aggregation from modular cut ranks

Suppose \(F_x\) is integer-valued with \(|F_x(a)|\le 2^b\), where \(b\) is a known polynomial input bound. Given polynomial bounds \(N,r\), call a prime \(p\le N\) admissible when the coefficient function \(F_x\bmod p\) has a variable tree of width at most \(r\) over \(\mathbb F_p\). Assume the product of the distinct admissible primes exceeds \(2^{m+b+1}\). A sufficient numerical condition is at least \(m+b+2\) distinct admissible primes. Under \(P=NP\), the exact signed integer sum \(\sum_a F_x(a)\) can then be computed in deterministic polynomial time.

Enumerate the integers from \(2\) to \(N\) and use trial division to keep exactly the primes, at polynomial cost because \(N\) is polynomial in the input length. For each prime, evaluate entries by reducing exact integers modulo \(p\). The nonzero-minor test now uses arithmetic in the corresponding prime field. The \(\Sigma_2^P\) search with bound \(r\) tests admissibility and, on success, recovers a suitable tree. The basis and circuit algorithms yield the residue of the desired sum by evaluation at all ones. The recovered trees can differ across primes.

Maintain the exact product \(Q\) of primes used and the residue of the sum modulo \(Q\) by the extended Euclidean algorithm. Stop when \(Q>2^{m+b+1}\). The true sum is in \([-2^{m+b},2^{m+b}]\), which contains exactly one integer of its computed residue class. Recover it as the centered representative. Before the last prime the product is at most \(2^{m+b+1}\), and that prime is at most \(N\). Thus every CRT operand has \(O(m+b+\log N)\) bits. This corollary uses only modular rank bounds and does not require a rational width bound.

## Permanent and an example with exponentially many orbits

For a bipartite support graph \(G\), take the Boolean evaluator to test whether the edge incidence string is a perfect matching. It is computable in polynomial time. The formal polynomial produced by the theorem is the weighted matching polynomial, with a separate variable for each edge. Over \(\mathbb F_3\), specializing those variables to the entries of a specified matrix evaluates its permanent. The sufficient hypothesis is the stated bound on ranks of the *coefficient* cuts, independently of any assumed permanent evaluator.

Consider the disjoint union of \(k\) copies of \(K_{3,3}\). Put all nine edge variables of each component in its own subtree before joining these subtrees. A node either contains whole components, in which case its matrix factors as an outer product, or cuts only one component. In the second case the other components contribute factors on one side or the other, and the split nine-bit component has matrix rank at most \(2^{\lfloor9/2\rfloor}=16\). This remains true with independent edge weights because the coefficient evaluator still factors across the components.

In the symbolic affine-piece criterion from the first round, every affine piece has to lie inside the matching set. Its projection into a single \(K_{3,3}\) remains affine. At each vertex an affine set of one-hot choices has size at most two, since three one-hot vectors sum to a three-hot vector. The used support in that component therefore consists of forced edges and at most one cycle, and the projection has size at most two. Each affine piece contains at most \(2^k\) matchings in total. Pointwise coefficient agreement requires the pieces to cover all \(6^k\) matchings, so at least \(3^k\) pieces are needed. This family's cut width stays at most \(16\).

Give the edges distinct polynomial-bit prime weights and sum the resulting positive matching weights over \(\mathbb Q\). Unique factorization makes the \(6^k\) nonzero witness weights distinct. Every semantic weight-preserving permutation orbit on the nonzero support is then a singleton. The cut-width argument still applies.

The rank factorizations are instances of standard cross reconstruction and hierarchical tensor formats. The written complexity result here uses polynomial-hierarchy queries to find and certify exact bases and an unknown decomposition tree from a succinct evaluator. It establishes polynomial exact aggregation and symbolic compilation under the explicit cut-rank condition. [Grasedyck, hierarchical tensor format](https://doi.org/10.1137/090764189) [Ballani–Grasedyck, adaptive tree construction](https://doi.org/10.1137/130926328) [Ballani–Grasedyck–Kluge, entrywise hierarchical cross approximation](https://publications.rwth-aachen.de/record/47276)
