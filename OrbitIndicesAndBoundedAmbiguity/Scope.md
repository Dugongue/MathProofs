# Three distinctions in isomorphism arguments

## A quotient action versus an arbitrary constraint

Let $H$ act by automorphisms on an abelian group $A$, with $R\le A$. An instance asks whether $h(y)\in xR$ for some $h\in H$. If $R$ is invariant, $H$ acts on $A/R$, and the solution set is empty or a coset of $\mathrm{Stab}_H(yR)$. With generators for $H$ and polynomial-time equality of represented cosets, one can enumerate the orbit of $xR$ by breadth-first search, testing for $yR$. With a cutoff $s$, one either finishes and decides the problem or exhibits $s+1$ different orbit points, proving the index exceeds $s$. This takes polynomial time in $s$ and input length when representatives are polynomially encoded and group operations and the action take polynomial time. In particular this proves a sufficient polynomial-index condition. It does not give an NP-completeness threshold.

The distinction is visible with three independent swaps in $A=(C_5)^6$, written additively. Let $R$ be the kernel of the sum on odd positions. Let $y=(0,1,0,1,0,1)$ and $x=(1,0,0,0,0,0)$. The test is exactly that **one** pair was swapped, giving three solutions in a group of order eight. No coset has this cardinality. Indeed moving an even coordinate to an odd one need not preserve $R$.

More generally the unrestricted swap test with an arbitrary odd-position sum constraint is NP-complete even for a cyclic group of binary-specified order and elements given by residues. Given nonnegative SUBSET SUM data take modulus $2+t+\sum_i w_i$, pairs $(0,w_i)$ and target sum $t$. No wrap is possible. Assignment bits specify a polynomial certificate. But this reduction supplies neither invariance nor a realization as transporters of a tensor family. A proof in that setting would have to respect composition and inversion of actual isomorphisms. Even an invariant quotient with exponential index can be easy. For $R=0$ and disjoint independent swaps, comparison is just equality of the unordered pairs at each location, and the orbit can have size $2^m$.

## Primary determinant clauses

Here is an elementary width test. Encode an invertible matrix $G$ of size $n$ and its inverse $F$ by entries or one-hot indicators of entry values. Suppose a clause involving fewer than $n$ such entries is true on **every** pair in which $G$ has determinant one and $F=G^{-1}$. Then the clause is true on every inverse pair.

Indeed each observation of $G_{ij}$ marks row $i$, and each observation of $F_{ij}$ marks column $j$. Some index is unmarked. Multiply that row of $G$ by $\det(G)^{-1}$ and the corresponding column of $F$ by $\det(G)$. These changes preserve all observations and produce a determinant-one pair. The argument applies separately to any number of slots. Consequently no collection of such sound clauses, even of exponential size, by itself distinguishes the two types of inverse pair when the field admits a determinant different from one. This applies to soundness on all determinant-one inverse pairs, not just to a particular tensor equation.

A different restriction requires two diagonal blocks to be mutual inverses with an extra scalar one. It guarantees determinant one, but restricts the allowed changes of basis. Substituting the same permutation into both blocks satisfies this restriction only for involutions. Using a permutation and its inverse instead requires checking that the tensor equation and any auxiliary variables are respected.

A degree lower bound for a specified encoding must keep track of extension variables. Even linear growth in side length $n$ concerns a polynomial degree and a dense cube has $n^3$ entries. It neither excludes every polynomial degree nor supplies a running-time lower bound for arbitrary algorithms. For existing degree lower bounds and their encodings see [On the algebraic proof complexity of Tensor Isomorphism](https://arxiv.org/abs/2305.19320). We make no claim here to verify a new full finite-field determinant encoding lower bound.

## Total functions and partial communication problems

Let a total Boolean function have public-coin bounded-error cost $R$ and an exact signed representation by at most $2^s$ rectangles, with each rectangle multiplied by a fixed scalar. Its real $0/1$ matrix has rank at most $2^s$ and its sign matrix has rank at most $1+2^s$. By [Gavinsky and Lovett, as stated in Lovett's Theorem 1.3](https://cseweb.ucsd.edu/~slovett/files/log-rank-advances.pdf#page=3), deterministic communication is $O((1+R)(1+s)^2)$. This also applies under a signed communication convention giving $2^{O(s)}$ terms.

For a partial function let the domain indicator matrix have real rank $r$ and randomized recognition cost $R_D$. Multiply the signed representation entrywise by this indicator. The result extends the function by zero and has rank at most $r2^s$, by multiplying the two rank-one expansions. The extension has randomized cost $O(1+R_D+R)$ by amplification and a domain test, truncating the promised protocol at its cost bound. Its deterministic cost is therefore

$$
 O\big((1+R_D+R)(1+s+\log_2(1+r))^2\big).
$$

The domain factor can be substantial. For the coupled promise in [the oracle construction](Oracle.md), fixing equal codewords and restricting the index bits to the disjointness subproblem makes domain membership exactly disjointness. This submatrix is the tensor power of the invertible two-by-two disjointness matrix, so the domain rank is at least $2^N$. The total-function estimate gives no analogous polynomial-time implication for ordinary machine classes.
