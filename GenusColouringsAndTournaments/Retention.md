# Colour retention by coupling two random subgraphs

Let $G$ be a finite simple graph of maximum degree $\Delta\ge1$. The graph $G_{1/2}$ keeps each edge independently with probability $1/2$. [Bukh's question](https://www.openproblemgarden.org/op/coloring_random_subgraphs) asks for a lower bound of order $k/\log k$ on the expected chromatic number of $G_{1/2}$ when $\chi(G)=k\ge2$. The known order-dependent bound has $\log |V(G)|$ in the denominator, as in [Colouring random subgraphs, Proposition 3.1](https://arxiv.org/abs/2312.08340). We give a degree-dependent bound via a coupling that works simultaneously on all induced subgraphs.

**Theorem.** Put $t=\lceil 2\log_2(64\Delta)\rceil$. There is a joint distribution of $H_1,H_2$, each marginally distributed as $G_{1/2}$, such that almost surely
$$
\chi(G[S])\le t\big(\chi(H_1[S])+\chi(H_2[S])\big)
\qquad\text{for every }S\subseteq V(G).
$$
In particular $\mathbb E\chi(G_{1/2})\ge k/(2t)$. More generally any subgraph $F$ of $G$ with an edge gives
$$
\mathbb E\chi(G_{1/2})\ge
\frac{\chi(F)}{2\lceil 2\log_2(64\Delta(F))\rceil}
$$
by restricting the retained edges to $F$. This proves the requested order whenever $G$ contains a subgraph with chromatic number at least $ck$ and maximum degree at most $k^C$ for fixed $c,C>0$, without any restriction on the order of either graph. It leaves the unrestricted conjecture open.

## Local witnesses

For $H$ distributed as $G_{1/2}$ call a nonempty set $W$ a witness if $G[W]$ is connected with minimum degree at least $t$, and $H[W]$ has no edges. Our objective is to cover every witness by hitting it with a random vertex set $X$ whose marginal distribution consists of independent fair bits. In this coupling $H$ and $X$ can be dependent.

List all candidate sets satisfying the two deterministic requirements in any fixed order. Inspect candidates successively, skipping any meeting an already accepted set. Accept a candidate if it is a witness. The union $B$ of accepted sets meets every witness. We first couple $B$ to a larger union $U$ in which every candidate $W$ is included independently with probability
$$
q_W=2^{-e(G[W])}\le 2^{-t|W|/2}.
$$

Indeed, given a possible history of acceptances and rejections, the internal edges of accepted sets have been forced absent. After fixing those bits the other constraints, from rejected candidates, are increasing events in the remaining retention bits. Skips are determined by the history. The current unskipped candidate is disjoint from every accepted set, so before conditioning on the increasing events its witness probability is $q_W$. By the Harris inequality, conditioning on their intersection cannot increase this decreasing event's probability.

Consequently independent uniform variables, one for each candidate, can generate the acceptance process by thresholding at its conditional probabilities, taking threshold zero for skips. Thresholding the same variables at $q_W$ gives the independent inclusions for $U$ with $B\subseteq U$. To recover $H$ sample it conditionally on the resulting acceptance history. This preserves its required marginal law.

## From unions to independent vertex bits

Add to $U$ an independent set of noise bits, one per vertex with success probability $1/4$, and denote the union by $Y$. For each vertex $v$, conditional on any pattern of $Y$ away from $v$ having positive probability, the probability that a particular candidate $W\ni v$ was included in $U$ by its own inclusion bit is at most
$$
q_W 4^{|W|-1}.
$$

To see this, compare the likelihood of the pattern given that bit is one to the likelihood with the bit unconditioned. If the pattern requires a zero in $W\setminus\{v\}$ the former is zero. Otherwise the likelihood given inclusion is just the probability of the specified pattern outside $W$. In the unconditioned law, the outside pattern together with successful noise bits throughout $W\setminus\{v\}$ suffices, and these two events are independent. Bayes' rule gives the claim.

There are at most $(4\Delta)^{s-1}$ connected sets of size $s$ containing $v$. Choose a rooted ordered spanning tree with root $v$. Its depth-first walk encodes the shape by $2(s-1)$ up or down steps, and each child is specified by its index in the parent's neighbour list. The noise bit at $v$ is independent of the pattern away from $v$. Thus for every such pattern,
$$
\Pr(v\in Y\mid\text{pattern})\le
\frac14+\sum_{s\ge1}(4\Delta)^{s-1}4^{s-1}(64\Delta)^{-s}
=\frac14+\frac{1}{48\Delta}<\frac12 .
$$
By averaging, the same bound holds given any earlier vertex bits in a fixed order. Generate the bits of $Y$ successively from fresh independent uniforms by their conditional thresholds. Thresholds $1/2$ on the same uniforms give an independent fair vertex set $X\supseteq Y$. Sample the earlier variables conditionally on $Y$ to glue the couplings. In particular $X$ meets every witness.

## Two complementary vertex sets

Sample the fair set $X$ and then use the conditional law just proved to sample $H_1$ given $X$ and $H_2$ given its complement. Both have the correct marginal because the complement is also fair. Every independent set of $H_1$ outside $X$ induces a $(t-1)$-degenerate graph in $G$. Otherwise a connected component of an induced subgraph of minimum degree at least $t$ would be a witness missing $X$. The same holds for $H_2$ inside $X$.

For any $S$, colour $S\setminus X$ using a colouring of $H_1[S]$ and refine each class with $t$ colours by the degeneracy bound. Use a disjoint palette inside $S\cap X$ using $H_2[S]$ in the same way. This proves the simultaneous inequality and hence the expectation bound.
