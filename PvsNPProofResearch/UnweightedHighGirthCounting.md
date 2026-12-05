# Exact unweighted counting on sparse bipartite graphs

Given a Boolean circuit \(C\), an integer \(h\geq 0\), and access to an oracle that counts all independent sets in an unweighted graph, one can compute the number of accepting inputs to \(C\) with polynomial work and a single oracle query in \(|C|+h\). Every queried graph is simple, bipartite, has maximum degree three, and has no cycle of length less than \(3(6h+4)\). Complexity here includes all bit arithmetic. In particular exact counting of independent sets in bipartite graphs of maximum degree three and any prescribed fixed girth is \(\#P\)-complete under polynomial-time metric reductions.

Take the Boolean circuit to have fan-in at most two and use one wire variable per primary input and gate output. For each gate make a row listing the satisfying truth tuples on its distinct incident wires. Add one unary row with both bit values for each primary input, including unused inputs, and one unary row pinning the output wire to one. Make one vertex per entry, join all pairs of vertices in each row, and join entries of different rows that assign opposite bits to a common wire. Let \(G\) be the resulting conflict graph and \(K\) its number of rows. An independent set of size \(K\) selects exactly one entry per row. Its consistent wire values specify an accepting primary input, and each accepting input gives exactly one such set because all gate values are determined.

Replace each vertex \(v\) of \(G\) by a fresh even cycle of length \(2\max(2,\deg_G(v))\), designating one parity class as the ports. Assign separate ports to its incident edges and form the external edges between the assigned endpoint ports. Call the resulting simple subcubic graph \(H\). In each cycle mark one edge and orient it from a nonport to a port. The remaining edges may be oriented arbitrarily.


## Implementing the desired edge interactions

For fixed binary endpoint states of an edge, let \(A=\left(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\right)\) be the ordinary compatibility matrix and \(D(w)=\operatorname{diag}(1,w)\). The path replacing an edge has \(6h+3\) internal vertices, the first \(6h\) of weight \(-1\) and the last three of weights \(a,-1,c\). Because \((AD(-1))^3=-I\), its effective matrix is
\[
A D(a) A D(-1) A D(c) A
=\begin{pmatrix}a+(1+a)c&a\\c&0\end{pmatrix}.
\]
The entry indexed by the two fixed endpoint states is the sum of the weights over all compatible choices of the internal vertices. All old vertices have weight one. Make the following assignments to the two parameters of each path.

| Edge of \(H\) | \(a\) | \(c\) | Effective matrix |
|---|---:|---:|---|
| External edge | \(-1\) | \(-1\) | \(-A\) |
| Unmarked cycle edge | \(-2\) | \(-2\) | \(-2\begin{pmatrix}0&1\\1&0\end{pmatrix}\) |
| Marked cycle edge | \(-1-u\) | \(-1-1/u\) | \((-1-1/u)\begin{pmatrix}0&u\\1&0\end{pmatrix}\) |

Take \(u\) to be any positive integer for evaluations. All scalars displayed in front of the matrices are nonzero. Strip off their product \(c_*(u)\). The remaining cycle interactions force alternation. The marked edge contributes \(u\) exactly when the port state is selected, since that edge is oriented from a nonport to a port. The external hard-core interactions say that port states can be selected only at the vertices of an independent set of \(G\). Consequently the weighted independence sum of the graph after path replacement is
\[
c_*(u)\, P_G(u),\qquad
P_G(u)=\sum_{I\subseteq V(G):\,I\text{ independent}}u^{|I|}.
\]
Recover the desired count as \([u^K]P_G\). The degree of \(P_G\) is at most \(|V(G)|\), and all of it could instead be recovered.

## Implementing every weighted query with unweighted graphs

Every vertex that has a weight other than one is internal to a replacement path. These vertices each have degree two. In the fixed path graph partition the potentially weighted vertices into four classes, according to the expression \(-1\), \(-2\), \(-1-u\), or \(-1-1/u\) assigned in the above construction. Keep structural classes distinct even when numerical values coincide. Let \(Z(y_1,y_2,y_3,y_4)\) be the independence polynomial specialized to weight \(y_i\) on class \(i\) and one elsewhere. Its degree in \(y_i\) is at most the number \(n_i\) of vertices in class \(i\).

For each class \(i\), append to every vertex in it a new pendant path of \(k_i\geq 1\) vertices. That is, add a path of \(k_i\) new vertices and one edge from its first vertex to the old vertex. Use distinct fresh paths for all old vertices. Give every vertex weight one. A path on \(k\) vertices has \(F_{k+2}\) independent sets, where \(F_0=0,F_1=1\) are the Fibonacci numbers. If the old vertex is selected, the first path vertex is excluded, leaving \(F_{k+1}\) choices. Thus the oracle value for the new graph is exactly
\[
\left(\prod_{i=1}^4 F_{k_i+2}^{n_i}\right)
Z\left(\frac{F_{k_1+1}}{F_{k_1+2}},\frac{F_{k_2+1}}{F_{k_2+2}},
        \frac{F_{k_3+1}}{F_{k_3+2}},\frac{F_{k_4+1}}{F_{k_4+2}}\right).
\]
Each pair of consecutive Fibonacci numbers is coprime by the Euclidean algorithm. The displayed positive fractions for \(k\geq1\) are therefore pairwise distinct, since their reduced denominators are strictly increasing. Querying the tensor grid \(1\leq k_i\leq n_i+1\) gives all values needed for rational interpolation of \(Z\). The four-dimensional grid has polynomial size. Evaluate the resulting \(Z\) at the four specified rational weights for each positive integer \(u\) from 1 through \(|V(G)|+1\). Divide by \(c_*(u)\), interpolate \(P_G\), and return \([u^K]P_G\).

Each pendant path adds one to the degree of an internal vertex, preserving the maximum degree three, and introduces no cycle. The uniform replacement of every edge by an even path gives bipartiteness. Every cycle uses whole edge paths before any tails are added, giving the claimed girth.

For bit complexity, graphs are polynomial-size and every oracle answer is at most \(2^{\#\text{vertices}}\). A Fibonacci number at a chosen index has bit length linear in that index. Grid-node differences, normalization factors, and weighted evaluation points have polynomial bit length. Univariate Lagrange factors are products of polynomially many differences and linear polynomials, and the tensor interpolation uses a fixed four factors per summand. Computing a sum over polynomially many such rational terms, using numerator and denominator integers, keeps polynomial bit length. The final univariate interpolation has the same bound. Counting independent sets belongs to \(\#P\), and the reduction from circuit witness counting proves the stated completeness.

The proof uses signed weights only as intermediate rational evaluations. The queries themselves ask for ordinary exact unweighted counts. For historical context, Greenhill proves subcubic counting hardness and uses Fibonacci-based edge-path interpolation to pass between degree classes. [The complexity of counting colourings and independent sets in sparse graphs and hypergraphs](https://web.maths.unsw.edu.au/~csg/papers/complexity.pdf).


## Using a single unweighted oracle query

The tensor grid can be replaced by a polynomial-size single graph. Let \(N\) be the number of vertices in the graph before pendant paths are attached and continue to use \(n_i\) for the class sizes. Choose the four tail lengths in reverse order. Set \(p_i=F_{k_i+1}\) and \(q_i=F_{k_i+2}\). Choose \(k_i\geq1\) as the smallest index with
\[
q_i> 2^N\prod_{j>i}q_j^{n_j}.
\]
These choices can be made by the Fibonacci recurrence. Their bit lengths are polynomial in \(N\), since consecutive Fibonacci numbers differ by at most a factor of two and there are only four classes. Each \(k_i\) is itself polynomial in \(N\), since Fibonacci numbers grow exponentially in the index. The graph with these attached tails therefore has polynomial size.

Read its unweighted independent-set count \(M\). Expand its integer expression in the exponent of the first variable:
\[
M=\sum_{a=0}^{n_1} C_a p_1^a q_1^{n_1-a}.
\]
Here \(C_a\) is the expression for the slice of \(Z\) with exponent \(a\) in the first class, evaluated at the three remaining fractions and multiplied by the three remaining denominators raised to their whole class sizes. Every \(C_a\) is a nonnegative integer. It is at most \(2^N\prod_{j>1}q_j^{n_j}\), because the sum of the graph's independence polynomial coefficients is at most \(2^N\) and \(0<p_j\leq q_j\). By construction \(C_a<q_1\). The residue of \(M(p_1^{n_1})^{-1}\) modulo \(q_1\) gives \(C_{n_1}\) exactly. The inverse exists because \(\gcd(p_1,q_1)=1\). Subtract \(C_{n_1}p_1^{n_1}\) and divide the remaining value by \(q_1\). Apply the same residue step with exponent \(n_1-1\), and repeat down to zero. This recovers every \(C_a\).

For each \(C_a\), repeat the argument at the second class, then the third and fourth. At every step the nonnegative coefficients of the relevant fixed-exponent slice have sum at most \(2^N\). The bound used to choose each \(q_i\) still applies. The procedure visits at most \(\prod_i(n_i+1)\) leaves and polynomially many intermediate coefficient slices, and the integers have polynomial bit length. It recovers every coefficient of \(Z\) from \(M\). The remaining rational evaluations and the final interpolation in \(u\) are ordinary polynomial-time postprocessing. The reduction therefore proves \(\#P\)-completeness under polynomial-time metric reductions, with a single constructed graph and a single count oracle response. The graph has the same bipartiteness, degree bound, and girth as before.

If the input is an unweighted counting instance on an explicitly constructed graph and the desired output is its whole independent-set polynomial, a related one-variable encoding uses no interpolation. For a class of vertices all having available degree for one pendant path, one tail length chosen with \(F_{k+2}>2^N\) suffices to recover the independence enumerator by the same residue extraction. The four-class construction above applies this argument only to internal path vertices, where the degree budget is available.

