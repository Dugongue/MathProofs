# Threshold counting near a block product

Let \(G\) be a simple graph with maximum degree at most three. Suppose the input includes a partition of its \(n\) vertices into blocks of size at most \(b\). If \(M_i\) is the number of independent sets in the graph restricted to block \(i\), write \(P=\prod_iM_i\). Given a positive integer threshold \(T\) in binary, there is an exact algorithm for deciding whether \(\#\operatorname{IS}(G)\ge T\). It rejects when \(T>P\). For \(T\le P\) its running time is
\[
 2^{O(b(1+\log(P/T)))}\operatorname{poly}(n+\log T).
\]
In particular, any partition into the endpoint pairs of a matching and singleton vertices gives \(P=3^{|M|}2^{n-2|M|}\). Thresholds within a fixed polynomial factor of that baseline are decidable in polynomial time, even when the baseline itself is exponentially smaller than \(2^n\). The theorem requires no girth restriction.

## Bound the loss from inter-block edges

Choosing an independent set uniformly and independently inside every block gives the \(P\) possible assignments before enforcing the inter-block edges. A fixed vertex \(v\) is included with probability at least \(1/9\) in the uniform local independent set. To see this for a vertex of local degree \(d\), delete all its neighbors from every independent set avoiding \(v\). The image is an independent set outside the closed neighborhood of \(v\), and each image has at most \(2^d\) preimages, specified by the reinserted neighbors. The number of independent sets containing \(v\) is exactly the number of independent sets outside its closed neighborhood, by adding \(v\) back. Its inclusion probability is therefore at least \(1/(1+2^d)\ge1/9\).

Form the interaction graph on the blocks, placing an edge when some edge of \(G\) joins the two blocks. Take a greedy maximal matching with \(k\) edges. For each matched pair, fix one edge \(uv\) of \(G\) connecting it. At least \(1/81\) of the independently drawn block choices violate that edge, since selecting its two endpoints uses distinct blocks. These \(k\) violation events depend on disjoint blocks and are independent. It follows that
\[
 \#\operatorname{IS}(G)\ \le\ P(80/81)^k.
\]
If \(T>P(80/81)^k\), reject. This is an exact integer comparison of \(81^kT\) with \(80^kP\). Otherwise the inequality gives \(k\le\log(P/T)/\log(81/80)\).

## Count the surviving assignments

The \(2k\) blocks covered by the matching form a vertex cover of the interaction graph because the matching was maximal. Enumerate all chosen subsets in these blocks and discard those violating any edge whose endpoints are already decided. For each surviving choice, delete its neighbors from each other block. No two of the other blocks interact. Count their independent sets separately by at most \(2^b\) local trials per block and multiply the counts. Sum these products over the choices on the \(2k\) blocks. The result is the exact total, so compare it to \(T\). Computing the original \(M_i\), the matching and all integer arithmetic fits the running time bound. Intermediate counts have polynomial bit length because they count subsets or are products of the polynomially many small constants \(80,81\) used for comparisons.

The same proof works with any fixed maximum degree \(\Delta\), replacing the violation factor \(1/81\) with \(1/(1+2^\Delta)^2\). If the blocks are only singleton vertices and endpoint pairs of a matching, their occupancy probabilities are \(1/2\) and \(1/3\), so the stronger violation factor \(1/9\) works for this partition without a bound on the degree of \(G\).

A related width-two SAT threshold algorithm uses a matching of disjoint original clauses and the normalization \(2^n\). The independent block choices here retain the constraints within each block before bounding the additional loss from interactions. [Akmal and Williams, MAJORITY-3SAT (and Related Problems) in Polynomial Time](https://arxiv.org/abs/2107.02748).
