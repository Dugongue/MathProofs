# The complexity of estimating the handicap of a P-matrix

## 1. Results

For a rational $N$ by $N$ matrix $M$, set $p_i=x_i(Mx)_i$ for real $x$ and put
$$
 H(M)=\min\left\{h\ge1:\ \sum_i[-p_i]_+\le h\sum_i[p_i]_+\text{ for every }x\right\},\qquad
 H^*(M)=\inf_{d>0} H(\operatorname{diag}(d)M)
$$
with minimum of the empty set interpreted as infinity and $[s]_+=\max(s,0)$. Thus $H=1+4\widehat\kappa$, and likewise for the optimized handicap, in [E.-Nagy and Végh, Handicap reduction for linear complementarity problems, v2, Definition 1.1 and §7](https://arxiv.org/pdf/2605.10701v2). Positive column scaling is included by change of variables. Their algorithm has running time polynomial in the encoding length and the optimized handicap. They ask about the complexity of estimating these parameters and of testing sufficiency.

A P-matrix has all principal minors positive. For a $P_0$-matrix the minors are nonnegative. [Ma, Végh and Vladu, Theorems 1.3 and 1.4](https://arxiv.org/pdf/2611.07815#page=4) already prove unrestricted coNP-completeness for sufficiency and a Max-Cut approximation reduction for the ordinary handicap on triangular matrices. The refinements here concern the restricted promise classes, the size of the approximation gap and optimization over diagonal scalings. The [logarithmic bounds](Logarithms.md) address their further question about approximating the logarithm. We obtain the following results.

* **Under the P promise**, it is NP-hard to approximate either $H$ or $H^*$ within factor $2^{cN}$ for some constant $c>0$, even allowing that factor in both directions. The same hardness holds for the handicaps themselves. A polynomial upper bound in one case contrasts with an exponential lower bound in the other.
* **Under the $P_0$ promise**, deciding whether the handicap is finite is coNP-complete. This is the sufficiency question. The same holds without the promise.
* Both reductions use matrices $I+A$, where $A$ is the zero-one adjacency matrix of an oriented simple graph of total degree at most three, with in- and outdegrees at most two and any fixed required underlying girth $g\ge3$. Here $c$ can depend on $g$. Even deleting a specified set of three vertices leaves only directed cycles and singleton strongly connected components.
* For P-matrices, a promised gap comparison for the optimized parameter, with arbitrary positive rational separation of polynomial bit length, is in promise-coNP with the low side as YES. Equivalently the high side has a polynomially verifiable certificate. The infimum splits exactly over strongly connected components. Section 6 details these upper bounds.

The size parameter $N$ is the **matrix order**. The exponential bound becomes $2^{\Omega(\sqrt L)}$ for a dense binary encoding of length $L=\Theta(N^2)$. This concerns the conditioning parameters. In fact, the [small interface algorithm](../root/Proof.md) can solve the linear complementarity instances of the promised hard family efficiently. No complexity lower bound for solving [ProofAtlas 309](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) follows.

## 2. Three roots with a controlled return

Use the elementary reduction from 3-SAT to independent set. Make one vertex per literal occurrence. Join vertices in the same clause and occurrences of opposite literals. An independent set chooses at most one per clause, and it chooses one in every clause exactly if the formula is satisfiable. Pad the graph with isolated vertices so that the target size $K$ is a power of two, choosing the next such number above or equal to the positive number of clauses. Call the resulting graph $G$ with $v$ vertices and $e$ edges. Then $\alpha(G)\le K\le v$. Use $m=v+e+3$.

Build a new directed graph with three principal vertices called roots, indexed cyclically. An arc $u\to v$ contributes $+1$ in row $v$, column $u$ of $A$. In eliminating auxiliary vertices of $I+A$, a retained auxiliary with incoming values $u_1,u_2$ has homogeneous output $-u_1-u_2$ (with just one input, $-u_1$). An omitted vertex transmits zero. We will control **all principal submatrices** using this convention.

Make three disjoint identical computations, one from each root signal $a_i$. The only interaction is a positive copy from root $i$ into the row of root $i+1$. Reserve a common initial fork of two unary vertices in series after each root, supplying one such copy by a direct arc from the fork and the other output to its own computation. If the fork is interrupted both signals vanish. The diagonal term in the root row is $a_i$.

In each computation we shall make a return to its root row of the form $-\lambda f a_i$ where
$$
 0\le\lambda\le (1-2^{-m})/K,\qquad f\le\alpha(G).
$$
We shall also use a variant with $0\le\lambda\le1/K$. In either case the two upper bounds are attainable together by keeping a suitable set of auxiliaries. All auxiliary principal blocks are invertible with positive determinant.

## 3. Signed rewards using only unweighted arcs

Unary vertices in pairs copy a signal. Use trees of such pairs for fan-out, with at most two outgoing arcs per split and one incoming arc. Add two quantities by a two-input vertex followed by a unary inverter. A cut in one branch loses that summand. None of these gates require constants.

Distribute the root signal to one chain per vertex $j$ of $G$, with an inverter to obtain $-a_i$. Along chain $j$ provide a tap for each neighbor $u$ of $j$ and then a final port for $j$ itself. A tap is a unary vertex carrying $-a_i$, with the next tap reached by a pair of unary vertices. Each tap has a direct second arc into a receiving addition as specified below. The final port is also reached by a pair after the last tap. In particular, any survival of the final signal requires survival of **every preceding tap** on that chain.

For each $u$ start an accumulator by inverting its own final port. Then add in the taps directed to $u$ in some fixed order using successive two-input additions. The tap arc goes directly to the two-input vertex, without an intermediate copy. Sum the final accumulators in a binary addition tree to obtain $s=f a_i$. The only positive terms in the coefficient $f$ come from intact own-port paths. Let $P$ consist of the vertices giving such terms. Each contributes one. For adjacent $j,u\in P$, the tap on the sending chain $j$ and the receiving operation on accumulator $u$ both survive, including the paths before and after them. Hence the coefficient includes a penalty of one for this ordered pair. Other surviving terms can only decrease the coefficient. Therefore
$$
 f\le |P|-2|E(G[P])|\le\alpha(G),
$$
since deleting one endpoint per induced edge leaves an independent set. Conversely keep all paths for vertices of a maximum independent set, interrupt the sending chains of the others at their first private inverter, and interrupt each excluded accumulator at its output before summation. Use a private copy pair there if needed. This realizes $f=\alpha(G)$.

For halving, use a directed triangle $b\to c\to d\to b$, with external input $u$ to $b$ and output from $d$. Its homogeneous equations give $d=-u/2$. Its determinant is two. Every proper principal block is triangular after ordering, with determinant one. Breaking the triangle kills transmission to $d$ since an intact forward path from $b$ to $d$ uses every vertex. With an inverter first this computes ordinary halving.

Now form $h_0=0$ and $h_\ell=(h_{\ell-1}+s)/2$ for $1\le\ell\le m$ using copies of $s$, addition and halving. Simply omit $h_0$ at the first step. Apply $\log_2 K$ further halves to $h_m$, then invert and feed this into the root row. Every gain from $s$ to the pre-inversion output is nonnegative and decreases or stays put under interruption. The intact gain is $(1-2^{-m})/K$. For the variant omit this recurrence and perform the final halves on $s$ directly.

Every split has indegree one, and every merge has outdegree one. Each root has two incoming arcs and one outgoing. Each triangle output uses one arc for feedback and at most one externally. Use distinct private copy pairs to avoid coincident ports. For girth leave the direct penalty taps and the triangle closing arcs $d\to b$ untouched. These short edges form a matching. Insert an even number of unary vertices on **every other** arc to give it length at least $g$. An odd cycle used in place of a triangle still contributes determinant two, and transmitting to its last vertex requires its entire forward path. Every undirected cycle contains a long path. This proves the size and degree claims, with $N\le C_g m$ for a constant $C_g$, since only $O(v+e+m)$ gates and wires are required. Removing the roots leaves a feedforward computation except for those odd cycles.

## 4. Gap and finiteness

Take any principal submatrix. The auxiliary determinant is positive by the directed ordering of its components. Its Schur complement on the retained roots has diagonal $1-\lambda_i f_i$, with the only other possible entries a subset of the three positive cyclic copies, each with coefficient one. For a proper root subset the determinant is the diagonal product. For all three roots the product gains the nonnegative cyclic term. The recurrence construction is consequently P on **all inputs**, and the variant is $P_0$ on all inputs.

For a satisfiable formula fix one root $i$ at one. Set its computation to the homogeneous values achieving $f_i=K$ and maximal gain, with every omitted vertex set to zero. Set the next root to $-1/2$ and all other roots and computations to zero. Include the full outgoing copy path from root $i$ to $i+1$. Each nonzero auxiliary has zero row residual. Thus the only possibly nonzero products $p_j$ are
$$
 p_i=2^{-m},\qquad p_{i+1}=-1/4
$$
in the recurrence construction, and $p_i=0,\ p_{i+1}=-1/4$ in the variant. For **any** positive scaling, some $i$ has $d_{i+1}\ge d_i$ by cyclicity. Choose that witness. This gives $H^*\ge2^{m-2}$, or infinite handicap in the variant.

For an unsatisfiable formula all the Schur diagonals are at least $1/K$. We record the size estimates behind the polynomial bound in this case. Give each retained row of any restriction a right-hand side bounded in magnitude by one. In each auxiliary computation hold the root inputs fixed, with maximum absolute value $B$.

* Each unary path alters a signed signal by at most $N$ cumulatively, even if interrupted and restarted with zero. In a retained odd cycle the output due to right-hand sides alone is bounded by $2N$ by alternating substitution around the cycle, with division by two for the complete loop. Its transmission coefficient is at most one in absolute value.
* Before the halving recurrence each term comes from one of at most $v+2e$ paths from a sending chain to the collector. Along each such path coefficients have magnitude one. More generally, from any internal vertex to any given vertex of this portion there are at most $1+v+2e$ paths, since fan-out precedes the accumulator merges and paths thereafter are unique. Thus summing all right-hand sides gives a polynomial bound, for example $(1+v+2e)(B+N)$.
* Distributing $s$ to the halves adds at most $N$ error per copy. In the recurrence, each next output has magnitude at most the previous magnitude plus $|s|+10N$ by the preceding bounds and the constant number of paths in one stage. The final halves add at most $10N$ per stage. Thus all auxiliary values have a bound polynomial in $N$ times $1+B$.

Setting the roots to zero first therefore gives polynomially bounded effective right-hand sides on the Schur complement. Its coefficients are polynomially bounded by the same path counts. Its order is at most three and its determinant is at least $1/K^3$, so its inverse has polynomial norm by cofactors. Substituting the resulting polynomially bounded root values proves a uniform polynomial bound on
$$
 C=\max\left(1,\max_{\varnothing\ne S\subseteq[N]}\|M_{SS}^{-1}\|_\infty\right)
$$
for $M=I+A$ on unsatisfiable inputs in either construction. The matrix norm is the maximum absolute row sum.

Normalize $\|x\|_\infty=1$ and let $b=\sqrt{\sum_i[p_i]_+}$. Use the following interpolation to handle negative products. For every $i$, choose $0\le t_i\le1$ minimizing
$$
 |(1-t_i)x_i+t_i(Mx)_i|.
$$
If the endpoints have opposite signs the minimum is zero. Otherwise the smaller magnitude is at most $b$. With $T=\operatorname{diag}(t_i)$, this gives $\|(I-T+TM)x\|_\infty\le b$. Each matrix obtained by choosing entire identity or $M$ rows has positive determinant and inverse norm at most $1+3C$ by eliminating the identity rows, since $\|M\|_\infty\le3$. By multilinearity in rows, the inverse of the interpolated matrix is a convex combination of those inverses, with weights proportional to the Bernoulli row-choice probabilities times their determinants. This follows by Cramer's rule with a fixed right-hand side. Hence $1\le(1+3C)b$, and
$$
 H(M)\le \max(1,3N(1+3C)^2).
$$
The same interpolation shows finiteness for every P-matrix on replacing 3 by a bound on the row norm.

These estimates prove the gap. For instance any $0<c<1/(3C_g)$ works for all sufficiently large orders by comparing a purported two-sided estimate with $2^{m/2}$. Finitely many small cases can be handled directly. This proves hardness of approximation on promised P inputs, including the optimized quantity, with the two cases reversed for the low-side decision.

## 5. The coNP classifications

The variant reduces unsatisfiability to finiteness even on $P_0$ matrices. By the equivalence of sufficiency and finite handicap, see [E.-Nagy and Végh, §§1–3](https://arxiv.org/pdf/2605.10701v2), infinitude admits a certificate consisting of a vector $x$ for $M$ or $M^\top$ with all coordinate products nonpositive and at least one negative. Specify the signs of $x$ and its image. The conditions reduce to homogeneous rational linear inequalities, with strict signs normalized to magnitude at least one by scaling. Thus a witness of polynomial encoding length exists by rational linear programming. Positive row scaling cannot affect finiteness since the extremal weights bound both weighted sums relative to their unweighted counterparts.

For the ordinary parameter the decision $H(M)\le h$ at an input rational $h\ge1$ is also coNP-complete. The gap proves hardness, using for example the threshold $2^{\lfloor m/2\rfloor}$ on large instances. To see membership, a violation is strict negativity of a rational quadratic on one of the closed sign regions for $x$ and $Mx$, intersected with the unit cube $[-1,1]^N$. At a negative minimum take the minimal face containing the minimizer. The gradient vanishes in all directions parallel to its affine hull. These stationarity equations are linear with rational polynomial-size data, using a basis for the kernel of the active rows. Intersect them with that face. Every point of this nonempty polytope has the same quadratic value since along any joining segment the directional derivative is zero. A rational vertex therefore gives a polynomial-size witness.

## 6. Optimized handicap on promised P inputs

For each strongly connected component $S$ of the directed nonzero pattern, the optimized value of $M_{SS}$ is at most that of $M$ by testing vectors supported on $S$. In fact
$$
 H^*(M)=\max_S H^*(M_{SS}).
$$
Order the components so $M$ is block lower triangular. Conjugate by a diagonal matrix having scalar value $\eta^i$ on block $i$, with $0<\eta<1$, then let $\eta$ tend to zero. This conjugation preserves $H^*$ by change of variables. The limit is block diagonal. Fix arbitrary positive scalings within the components before passing to the limit. The scaled limit is P, and the ordinary $H$ is continuous there. Indeed the denominator of the negative-to-positive ratio has strictly positive minimum on the unit sphere by the interpolation argument. Compactness gives uniform convergence. The block diagonal ordinary value is exactly the maximum of the component values. Taking near-optimal scalings proves equality.

Here is a compactness bound on a single component. For $H(\operatorname{diag}(d)M)\le h$ and $M_{ij}\ne0$, $i\ne j$, test $x_i=1$, $x_j=-2M_{ii}/M_{ij}$ with the remaining coordinates zero. Then $p_i=-M_{ii}$, so $d_i\le h(p_j/M_{ii})d_j$. This is the two-coordinate bound of [E.-Nagy and Végh, Lemma 5.5](https://arxiv.org/pdf/2605.10701v2#page=13) in our normalization. Let $B$ be the maximum of one and all these rational factors $p_j/M_{ii}$. Following directed paths and normalizing $\min_i d_i=1$ bounds $\max_i d_i$ by $(Bh)^N$. Hence the infimum is attained in a component, using the bound first with $h=H(M)+1$ and then taking a limit.

Given rational $1\le h<k$, consider the promise $H^*\le h$ or $H^*\ge k$. A high instance has a component with optimized value at least $k$. Restrict to this component and to $1\le d_i\le R=(Bh)^N$, which would contain a good scaling on a low instance. For every $d$ in this box there exists $\|x\|_\infty=1$ with
$$
 \sum_i d_i\big([-p_i]_+-h[p_i]_+\big)
 \ge (k-h)\sum_i d_i[p_i]_+\ge (k-h)\,2^{-\operatorname{poly}(L)} .
$$
Here $L$ is the encoding length of the matrix and thresholds. The uniform lower bound follows from interpolation, since all row-choice inverses have polynomial bit length by Cramer's rule. The expression on the left is uniformly Lipschitz on the unit cube with constant at most $2NRh\|M\|_\infty$. Thus a common rational grid with polynomially many bits per coordinate suffices for strict violation at every $d$.

Each grid vector defines a linear constraint on $d$ requiring the expression to be nonpositive. These constraints together with the box are infeasible. By Helly's theorem at most $N+1$ grid vectors suffice together with the box. Guess these vectors and the component, and check linear infeasibility in polynomial time. A low instance has a feasible scaling in every box and cannot pass the check. This proves the claimed gap certificate.

The [finite checks](Check.py) exercise the combinatorial penalties, cyclic scaling witnesses and restrictions of the sign and halving constructions. The analysis explains a limitation of using a single global rescaling to settle the polynomial-time question. It leaves open algorithms exploiting additional information about the right-hand side or varying the representation during solution.
