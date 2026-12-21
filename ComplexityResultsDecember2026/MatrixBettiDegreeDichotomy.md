# Fixed-degree versus variable-degree homology of matrix sublevels

**Status:** Informal, for review. The variable-degree hardness transfers the known facet-complex Euler-characteristic hardness; no originality claim is made.

Let $C\in\{0,1\}^{a\times b}$ and $Y(C)=\{(p,q)\in\Delta_{a-1}\times\Delta_{b-1}:p^{\mathsf T}Cq=0\}$. For a finite field $\mathbb F_\ell$, define $\beta_k(C)=\dim_{\mathbb F_\ell}H_k(Y(C);\mathbb F_\ell)$, with ordinary homology and $\beta_k(\varnothing)=0$.

**Theorem.** For every fixed $k\ge0$, $\beta_k(C)$ is computable in deterministic polynomial time in the binary matrix size and $\log\ell$, even with no sparsity bound. When $k$ is part of the input, computing $\beta_k(C)$ is #P-hard under polynomial-time Turing reductions, already for $\ell=2$. If each column has at most a fixed $s$ zeros, all $\beta_k(C)$ are computable together in polynomial time even with variable $k$.

**Proof.** Let $F_j=\{i:C_{ij}=0\}$ and discard empty $F_j$. The good-cover argument contracts each nonempty intersection of $U_j=\{(p,q)\in Y(C):q_j>0\}$ and identifies its nerve with that of the facet cover of $K(C)=\{S:S\subseteq F_j\text{ for some }j\}$. Thus $Y(C)\simeq|K(C)|$. If every $F_j$ is empty, output zero.

To compute a fixed $\beta_k$, enumerate all row subsets of sizes $k+1$ and $k+2$ (and size $k$ when $k\ge1$), retaining a nonempty subset exactly when it is contained in some $F_j$. For $k=0$, use the ordinary boundary $\partial_0=0$. There are $O(a^{k+2})$ candidates, each test scanning at most $b$ columns. These faces give the simplicial boundary maps $\partial_k:C_k\to C_{k-1}$ and $\partial_{k+1}:C_{k+1}\to C_k$. Gaussian elimination over $\mathbb F_\ell$ yields $\beta_k=\dim C_k-\mathrm{rank}\partial_k-\mathrm{rank}\partial_{k+1}$ in polynomial time for fixed $k$.

For variable $k$, suppose an oracle computes $\beta_k(C)$ in polynomial time. Query it for $k=0,\ldots,a-1$ and take $\sum_k(-1)^k\beta_k(C)=\chi(Y(C))$. By [Roune and Sáenz-de-Cabezón](https://doi.org/10.1016/j.jsc.2012.07.003), computing Euler characteristic from a facet-list complex is #P-hard, and any such complex is encoded as $K(C)$ by one matrix column per facet. Hence the variable-degree Betti oracle is #P-hard under polynomial-time Turing reductions. Euler–Poincaré holds over $\mathbb F_2$ just as over any field, so fixed coefficients suffice.

With a fixed $s$, $K(C)$ has at most $b2^s$ faces. Enumerate them all, build every boundary map, and compute all ranks. ∎

**Scope.** The variable-degree statement uses a Turing reduction through the alternating sum of all Betti numbers. It does not assert a parsimonious reduction to one Betti number or #P membership for the Betti-value function. The fixed-degree algorithm is polynomial for each fixed $k$, with an exponent that depends on $k$.
