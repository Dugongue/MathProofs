# A Hilbert cube of globally minimal graph bounds at one optimum

A graph spectral point $f$ is a real graph parameter normalized at the one-vertex graph, additive for disjoint union, multiplicative for the strong product $\boxtimes$, and monotone for maps preserving distinct nonadjacent pairs. Graphs are finite and simple. We use the topology of pointwise convergence. Say $f$ is **minimal** if the only spectral point $g$ with $g(X)\le f(X)$ for every graph is $f$ itself.

**Theorem.** There is a fixed connected graph $H$ of independence number and Shannon capacity twelve for which the globally minimal spectral points attaining $f(H)=12$ contain a topological copy of $[0,1]^{\mathbb N}$. Some spectral points have $f(H)>12$.

In fact every probability distribution on the primes greater than three can be encoded in the normalized logarithmic evaluations of a minimal optimizer, using just Cayley graphs of binary groups. The code survives replacing the original upper bound by **any** smaller spectral point.

The distinction between optimality at one graph and minimality on all graphs is essential here. The earlier argument in *One optimizer with no extra information in any finite list of prices* gives a proper infinite-dimensional optimizer set by separating field evaluations. Passing to smaller bounds could in principle destroy that separation. Complementary graphs will preserve it, and an order-preserving interpolation argument will give a continuous choice on a Hilbert cube.

## 1. Ingredients and the fixed graph

By [Zuiddam's duality](https://arxiv.org/abs/1807.00169), the Shannon capacity $\Theta(X)=\sup_n\alpha(X^{\boxtimes n})^{1/n}$ is the minimum of $f(X)$ over the graph spectrum. For nonempty $X$ every evaluation lies in $[1,|V(X)|]$. The spectrum is compact metrizable by its defining closed conditions. For a prime $p$ write $h_p$ for the fractional Haemers point over $\mathbb F_p$. It is bounded above by the rank over that field of any matrix indexed by the vertices with diagonal ones and zeros on distinct nonadjacent pairs. See [Bukh and Cox](https://arxiv.org/abs/1802.00476).

Use [Vrana's probabilistic refinements](https://arxiv.org/abs/1903.01857), Theorems 1.1–1.2 and Proposition 4.3. We record the needed consequences, with base-two logarithms.

* A point has a logarithmic refinement $F_f(X,P)$ at vertex distributions $P$, between zero and $\log |V(X)|$. Its maximum is $\log f(X)$, attained at the uniform distribution on vertex-transitive graphs. Refinements admit convex mixtures. Thus on vertex-transitive graphs log evaluation is affine in these coordinates. In general it is convex.
* Domination on all graphs is equivalent to pointwise domination of refinements. In the forward direction use the defining limits on induced subgraphs of powers with prescribed empirical distributions. The converse follows by maximizing. Consequently mixing two ordered pairs of bounds in the same proportions preserves both inequalities.
* Countable probability mixtures also exist. Finite partial mixtures with the remaining mass on one fixed point converge uniformly in $P$ for each graph by the stated bound. The limits satisfy the refinement axioms and recover a spectral point. In particular mixing a fixed point with an arbitrary point of weight tending to zero converges pointwise to the fixed point.
* On the graph join, which adds every edge between the two graphs, $f(X+Y)=\max(f(X),f(Y))$.

On the $2^{10}$ even binary words of length eleven join pairs at distance six to obtain $P_3$. Write $Q_3$ for its complement. This is the distance construction used in [Chen, Chen, Liang, Mao and Zuoning, Section 22](https://arxiv.org/abs/2612.24294). Over each prime $p>3$ the Gram matrix of the corresponding sign words with an extra positive sign appended, divided by twelve, fits $Q_3$. Thus $h_p(Q_3)\le12$. Over characteristic three the matrix $1-D^2$, at Hamming distance $D$, fits $P_3$. Its rank is at most $1+11+\binom{11}2=67$ by multilinearizing in the column bits. Since the diagonal is independent in $X\boxtimes\overline X$,

$$
f(X)f(\overline X)\ge |V(X)|.
\tag{1}
$$

Hence $h_3(Q_3)\ge1024/67>12$. Take $H=Q_3+E_{12}$ with $E_{12}$ edgeless. It has an independent set of size twelve and all $h_p$ with $p>3$ give exactly twelve, proving the claimed capacity. Every mixture of them has the same value by log convexity and the independent set. Every smaller spectral point is also optimal.

## 2. Encoding entire distributions

Let $\mathcal P$ be the primes greater than three. For $m>1$ and each $p\in\mathcal P$, let $r_p$ be the least power of $p$ at least $m^{2/3}$. No positive integer at most $m$ is divisible by two of these moduli. For $S\subseteq\mathcal P$ define $X_{S,m}$ on the $m$-bit cube by adjacency of distinct words when their distance is divisible by $r_p$ for some $p\in S$. Only finitely many moduli matter. Both this graph and its complement are Cayley graphs on the binary group.

For any fixed $p$ the matrix testing $r_p\mid D$ has rank $2^{o(m)}$ over $\mathbb F_p$. Indeed its entries modulo $p$ are

$$
\binom{D-1}{r_p-1}=\sum_{j=0}^{r_p-1}(-1)^{r_p-1-j}\binom Dj .
$$

At $D=0$ the value is one, and for positive $D$ the test follows from Lucas's theorem. Each $\binom Dj$ sums products of $j$ coordinate mismatch indicators, so each row is a polynomial of degree below $r_p$ in the column bits. For fixed $p$, $r_p<p m^{2/3}$, giving the rank bound by counting squarefree monomials.

If $p\in S$ this matrix fits $X_{S,m}$. Otherwise it fits the complement by incompatibility of the moduli. By (1) the two normalized log evaluations at $h_p$ therefore tend to zero and one in the appropriate order. This uses the modular separation idea of [Alon and Lubetzky](https://arxiv.org/abs/math/0608083) with growing powers of each fixed prime.

For a probability distribution $\mu$ on $\mathcal P$ let $h_\mu$ be the mixture of the $h_p$ in logarithmic refinement coordinates. Vertex transitivity and bounded convergence give

$$
\frac{\log h_\mu(X_{S,m})}{m}\longrightarrow 1-\mu(S),\qquad
\frac{\log h_\mu(\overline{X_{S,m}})}{m}\longrightarrow\mu(S).
\tag{2}
$$

The same limits hold at every $g\le h_\mu$. Indeed each upper bound remains valid and the normalized sum is at least one. In particular the nonempty compact sets

$$
C_\mu=\{g\mid g\text{ is spectral and }g\le h_\mu\}
$$

are pairwise disjoint. Even a common lower bound for members of two different sets is impossible.

There is an exact metric consequence. Set

$$
d(f,g)=\sup_{|V(X)|\ge2}\frac{|\log f(X)-\log g(X)|}{\log |V(X)|}.
$$

Then $d(h_\mu,h_\nu)=\sup_S|\mu(S)-\nu(S)|$. The lower bound is (2). For the upper bound use the range of each normalized refinement in $[0,1]$ and then take maxima over the vertex distribution. The lower bound persists between arbitrary members of $C_\mu$ and $C_\nu$.

## 3. A continuous choice of minimal points

Enumerate the nonempty graphs up to isomorphism as $G_1,G_2,\ldots$. Minimize on $C_\mu$ the continuous function

$$
L(g)=\sum_{j\ge1}2^{-j}\left(\frac{g(G_j)}{|V(G_j)|}\right)^2 .
$$

A minimizer $g_\mu$ exists by compactness. Every $C_\mu$ is convex in refinements by order preservation. The minimizer is unique since along any nontrivial mixture log convexity bounds evaluations by the geometric means, and the corresponding quadratic convexity inequality is strict at a graph distinguishing the two points. A strictly smaller spectral point would still belong to $C_\mu$ and decrease $L$. Hence $g_\mu$ is globally minimal.

Suppose $\mu_n\ge(1-\epsilon_n)\mu$ coordinatewise with $\epsilon_n\to0$ and $0\le\epsilon_n\le1$. Then $g_{\mu_n}\to g_\mu$. Indeed $h_{\mu_n}$ mixes $h_\mu$ with the point of the residual probability distribution of weight $\epsilon_n$, ignoring zero weights. Therefore it tends to $h_\mu$. Every subsequential limit of the minimizers belongs to $C_\mu$. For any $g\in C_\mu$, mix $g$ with that same residual point in the same proportions. This gives competitors in $C_{\mu_n}$ tending to $g$. Continuity of $L$ shows every subsequential limit minimizes $L$ on $C_\mu$, proving the claim.

Finally enumerate the primes in $\mathcal P$ in pairs indexed by $j\ge1$. For $x\in[0,1]^{\mathbb N}$ split mass $2^{-j}$ in pair $j$ in the proportions

$$
\tfrac12+2^{-j-2}x_j,\qquad \tfrac12-2^{-j-2}x_j .
$$

Coordinatewise convergence of $x$ gives uniform convergence of the ratios of corresponding masses to one, by the vanishing relative perturbation on the tail. The chosen minimal points thus vary continuously and are distinct by (2). A continuous injection from this compact cube into the Hausdorff spectrum is a topological embedding. In particular every compact metrizable space occurs as a closed subspace of the globally minimal optimizers of this one graph.
