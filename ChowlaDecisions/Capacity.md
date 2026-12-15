# Optimizing zero-error capacity on arithmetic graphs

A designer sees the entire Liouville and squarefree data on an interval and chooses a color at every site. A fixed local rule then builds a confusability graph. How much can the designer gain by using a global optimization for every new interval, compared with committing once to a finite table of arithmetic tests?

**The asymptotic gain per site is zero.** This holds even for codes of arbitrary growing block length. The limiting game has a minimax formula in which the opponent chooses a distribution over graph spectral points. We also prove a general uniform convergence theorem for finite powers on hyperfinite families. Only the application to arithmetic data uses Dirichlet GRH, through [the affine partition theorem](Affine.md).

## 1. A uniform theorem for finite powers

Write $+$ for disjoint union and multiplication for strong product of simple graphs. In a strong product two distinct words are adjacent exactly when their entries in each position coincide or are adjacent. Let $\alpha$ denote independence number. Set

$$
 B_k(G)=\alpha(G^k)^{1/k},\qquad
 \Theta(G)=\sup_{k\ge1} B_k(G)=\lim_{k\to\infty} B_k(G).
$$

The limit follows by taking products of independent sets. These quantities are zero on the empty graph. A family is hyperfinite here if for every $\delta>0$ each graph can be reduced by deleting at most $\delta |V|$ vertices to components of size at most $M(\delta)$.

**Theorem 1.** On any such family, for every $\varepsilon>0$ and all sufficiently large $k$ independent of $G$,

$$
 0\le\Theta(G)-B_k(G)\le\varepsilon |V(G)|.
$$

This is a uniform existence theorem. It gives no algorithm for the required block length. In particular it does not give an algorithm for the Shannon capacity of an arbitrary finite graph.

**Proof.** For a fixed finite list of nonempty graphs $H_i$, define on nonnegative real multiplicities $x_i$ the function

$$
 b_k(x)=\left(\sum_{i_1,\ldots,i_k}
 \alpha(H_{i_1}\cdots H_{i_k})\,x_{i_1}\cdots x_{i_k}\right)^{1/k}.
$$

On integer vectors this is the exact $B_k$ of the disjoint union by distributivity. For real vectors, products of codes give $b_{k+l}^{k+l}\ge b_k^k b_l^l$ pointwise. Hence $b_k$ converges pointwise to its supremum $b$, bounded by $\sum_i |V(H_i)|x_i$.

The limit is continuous. Indeed adding weight $u$ of a single graph $H$ contributes at most $u|V(H)|$ more to $b$. Expand by the number $j$ of added factors, bound the enlarged independent set for a fixed product by $|V(H)|^j$ times that for the remaining factors by fixing the added coordinates, then bound the remaining homogeneous sum by $b(x)^{k-j}$ with the empty term one. The binomial theorem gives the claim. Monotonicity gives a weighted Lipschitz bound in both directions. On the compact domain $\sum_i |V(H_i)|x_i\le1$ convergence is uniform. Otherwise take $k_j\to\infty$ and $x_j\to x$ contradicting uniformity. For any $0<\rho<1$, eventually $x_j\ge (1-\rho)x$ coordinatewise, so $\liminf b_{k_j}(x_j)\ge (1-\rho)b(x)$ by homogeneity, while $b(x_j)\to b(x)$. Let $\rho$ decrease to zero.

For an induced subgraph obtained by deleting $a$ vertices, capacity drops by at most $a$ by the same expansion, splitting words according to the deleted positions and fixing their entries. Also $B_k$ cannot increase on deletion. Apply uniform convergence to the finite list of all graphs through size $M(\delta)$ with component counts divided by the original vertex count. This costs at most $\delta$ plus an arbitrarily small uniform error after normalization. This proves Theorem 1.

The hyperfinite hypothesis is significant. It rules out using the size of the graph to postpone a fixed positive gap per vertex to ever higher powers. For graphs of bounded degree it also yields relative convergence, since greedy selection gives $\alpha(G)\ge |V(G)|/(\Delta+1)$.

## 2. The design game

Use the interval graphs, arithmetic marks and tables of [Theorems A and B](Affine.md), assuming the indicated primitive Dirichlet GRH hypothesis. Allow any fixed finite color alphabet. A fixed isomorphism-invariant rule reads marked colored balls of radius $r$ at their centers and selects some of the edges incident to each center. Keep an undirected edge if selected at either end, ignoring loops and repetitions. Write $G_N(c)$ for the resulting graph, on all $N$ vertices. Thus one can mix additive and multiplicative edges, inspect signs, squarefreeness, colors and residues, and use different decoding rules on different rational subintervals.

Let $\mathcal X$ be the graph spectrum. Its points $\phi$ are nonnegative, additive on unions, multiplicative on strong products, one on a singleton and monotone for homomorphisms of complements. They satisfy $\alpha(H)\le\phi(H)\le |V(H)|$ by comparison with edgeless graphs. The space is compact metrizable in pointwise convergence by the closed conditions on countably many finite graphs. We use [Zuiddam's duality theorem](https://arxiv.org/abs/1807.00169), $\Theta(H)=\min_{\phi\in\mathcal X}\phi(H)$. For the uniform distance on evaluation functions see [de Boer, Buys and Zuiddam](https://arxiv.org/abs/2404.16763).

**Theorem 2.** In the uniform norm on continuous functions on $\mathcal X$, the sets

$$
 \mathcal K_N=\{\,\phi\mapsto \phi(G_N(c))/N : c\text{ arbitrary}\,\}
$$

converge in Hausdorff distance to a compact convex set $\mathcal K$. Each fixed table $a$ has a limiting function $f_a$ and these functions are dense in $\mathcal K$. For every sequence $k_N\to\infty$,

$$
\begin{aligned}
 \lim_N\max_c B_{k_N}(G_N(c))/N
 &=\lim_N\max_c\Theta(G_N(c))/N\\
 &=\sup_a\min_{\phi\in\mathcal X} f_a(\phi)\\
 &=\min_{\nu}\sup_a\int_{\mathcal X} f_a(\phi)\,d\nu(\phi),
\end{aligned}
$$

where $\nu$ ranges over Borel probability measures on $\mathcal X$. A single table for each error tolerance achieves that tolerance for all sufficiently large $N$ and all sufficiently large block lengths. The same optimum over unrestricted colorings holds almost surely for the random substitute in Theorem A.

**Proof.** Deleting $a$ vertices reduces every $\phi$ by between zero and $a$. Indeed the remaining induced graph is below the original in the preorder, and the original is below the disjoint union of the remaining graph and $a$ isolated vertices, by the identity on vertices. Consequently two graphs agreeing after removing the same $a$ vertices have evaluations differing by at most $a$, uniformly on the spectrum.

Use the deterministic partition of Section 4 of the affine proof. Evaluate the design rule on its induced parts in isolation. After removing all vertices within distance $r+1$ of a cut endpoint in the original graph, the designed graphs with and without cuts agree. The cost divided by $N$ is at most $C_{r+1}\delta+o(1)$ in uniform norm, independently of the colors. For each marked part type $T$ and coloring $c$ write $H(T,c)$ for the designed graph on that part. The cut problem has limiting set

$$
 \sum_T w_T\,\operatorname{conv}
 \{\,\phi\mapsto \phi(H(T,c))/|T| : c\text{ colors }T\,\}.
$$

Indeed evaluations are additive, all summands are bounded by one, and the part counts can be rounded as in the affine proof. Thus the uncut sets are Cauchy for Hausdorff distance as $\delta$ can be made arbitrarily small. Completeness gives a compact limit, convex by arbitrarily good convex approximations. This argument also proves uniform convergence for any fixed table. For each fixed cut construction the joint colored part frequencies for that table converge by finite observations, regardless of dependencies between the table and the partition. Taking the cut error to zero gives convergence of the uncut function. Conversely the extra independent bits at the least vertex of each part in the affine proof realize any dyadic mixture, giving density of table limits.

The normalized maxima of capacity now converge by duality and the Lipschitz continuity of taking a minimum. All the output graphs form a hyperfinite family. For each tolerance one cut construction works for every coloring at all sufficiently large sizes by removing cut endpoints, and finitely many small sizes can be absorbed in the size bound. Theorem 1 thus gives the assertion about block lengths. For the final equality apply the continuous bilinear minimax theorem to the compact convex sets $\mathcal K$ and the probability measures with weak topology, pairing by integration. For a fixed function the minimum is attained at a point mass. Density permits replacing the maximum over $\mathcal K$ by the supremum over tables on either side. Finally the permutations in Theorem A transport arbitrary colorings in both directions. Away from the bounded neighborhoods of the $o(N)$ errors the designs agree, which suffices by the deletion bound and Theorem 1. This completes the proof.

## 3. Why evaluating components separately can fail

Even when the partition is exact, summing the component capacities can give the wrong optimization problem. Consider complementary graphs $G,H$ on the 63 nonzero vectors in the even-weight subspace of $\mathbb F_2^7$. Distinct vertices are adjacent in $G$ when their dot product is zero. This example uses the symplectic pair discussed by G. Mergen in [Shannon capacity of a disjoint union](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html) and the mixed-power calculation in D. Ganz, *A graph with rational nonintegral Shannon capacity*.

Here are the details needed for the example. The seven complements of singletons are independent in $G$, and the binary fitting matrix $1+x\cdot y$ has rank at most seven by using vectors $\mathbf1+x$. Tensor powers restrict to identities on independent sets. Thus $\Theta(G)=7$. In $H$ the nonzero vectors in the span of three disjoint coordinate pairs give seven independent vertices. The adjacency matrix $A$ of $H$ has row sums 32 and $A^2=16I+16J$ by nondegeneracy of the alternating form on the even-weight space. Thus $I+A/4$ is a positive semidefinite Gram matrix, one on the diagonal and zero on distinct nonedges. Each unit vector has squared overlap $1/7$ with the normalized sum by the row sums. Bessel's inequality on tensor powers gives $\Theta(H)=7$.

Both graphs have seven-cliques and are vertex transitive by extension to symplectic bases. A uniformly translated clique covers each vertex with probability $1/9$. Thus when $i\ge j$, restricting the last $j$ factors of $G^i H^j$ to independently translated cliques and projecting to $G^i$ gives $\alpha(G^i H^j)\le 7^i9^j$. The diagonal code of size 63 on $GH$ gives equality by pairing, and exchanging graphs gives the reverse case. Therefore

$$
 \alpha(G^iH^j)=63^{\min(i,j)}7^{|i-j|}.
$$

Partition the interval into consecutive blocks of 63 using residues and translations of absolute size at most 62. Leave the last incomplete block isolated. Give each full block type $G$ or $H$ according to the sign at its first site. The rule can read the whole block, and the two block proportions tend to one half by the progression case. The graph has independence density tending to $7/63$. Yet its capacity density tends to $\sqrt{63}/63$. Indeed for equal counts $m$ the mixed formula gives an upper bound $(2m\sqrt{63})^k$ on independence in power $k$. At even $k$ the central term alone gives $\binom{k}{k/2}m^k63^{k/2}$, yielding equality of capacities after taking roots and limits. Discarding the excess $o(N)$ vertices changes capacity by $o(N)$.

If the designer may flip the block types, balanced counts remain optimal. For counts $u,v$, the same upper bound becomes $((u+v)\sqrt{63})^k$ by the binomial theorem. A table using no flips attains the limiting bound. In contrast, replacing every component by its individual capacity gives only $7/63$ for every design. The common spectral point in Theorem 2 retains the interaction between different components.
