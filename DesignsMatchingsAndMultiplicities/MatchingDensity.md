# Perfect matching witnesses with few repeated labels

[Grochow, Question 5.1](https://arxiv.org/pdf/1510.08417#page=9) asks about Boolean monotone projections from the permanent. We prove an exponential bound under a condition on a fraction of the positive witnesses. Multiplicities on exceptional edges are unlimited. The [earlier projection bound](../BooleanMatchingProjections/PROOF.md) selects individual source edges for repeated labels. Here restricting to a random set of matched pairs avoids that cost and permits a linear number of repeated labels even for circuits with nested permanent gates.

**Theorem.** There are absolute constants $\epsilon,\gamma>0$ with the following property for all sufficiently large $n$. A monotone Boolean circuit with binary OR and AND and arbitrary Boolean permanent gates takes the edges of $K_{2n}$ as inputs. Suppose it accepts only graphs with a perfect matching. For at least a $2^{-\gamma n}$ fraction of all perfect matchings $M$, suppose there exists an accepting expansion on $M$ in which at most $\epsilon n$ distinct edges occur more than once. Then, with $s$ nodes and permanent orders $m_g$,

$$
s+\sum_g m_g^2 \ge 2^{\gamma n}.
$$

An expansion chooses one branch at each OR, both at each AND, and all entries of one permutation at each permanent, continuing independently on each visit until reaching true inputs. The theorem includes a single permanent of order $m$ with entries given by arbitrary disjunctions of edge variables and Boolean constants. Its cost is $O(m^2 n^2)$ after removing duplicate alternatives, so $m=2^{\Omega(n)}$.

Thus in a subexponential circuit deciding perfect matching, for all but an exponentially small fraction of the minimal positive inputs **every** expansion must repeat a linear number of distinct edges. This leaves the unrestricted question open.

## Density inside the matching dominant

Write $P_V$ for the perfect matching polytope on $V$ of size $2n$. Let $Q$ be any polytope in $P_V+\mathbb R_{\ge0}^{E(V)}$ with a bounded extended formulation using $L$ inequalities. Equations are free. For a perfect matching $M$, call a pair $(M,T)$ clean if $T$ consists of $t$ edges of $M$ and some $y\in Q$ agrees with the incidence vector of $M$ on all edges incident to the endpoints of $T$.

Choose $M$ uniformly and then a uniform $t$-subset $T$ of its edges. If the probability of cleanliness is $\rho>0$, then

$$
\operatorname{xc}(P_{[2t]})
\le (L+1)\left\lceil\frac{1+\log((2t-1)!!)}{\rho}\right\rceil .
\tag{1}
$$

Here $\log$ is natural. Conditional on the endpoint set $U$ of $T$, the matching $T$ is uniform on $U$. Fix $U$ with conditional probability of cleanliness at least $\rho$. In $Q$ impose the equations

$$
y_e=0\quad(e\in \delta(U)),\qquad \sum_{e\in E(U)}y_e=t .
$$

Each point dominates a convex combination of perfect matchings. Every matching with positive coefficient has no edge leaving $U$, so the sum on $E(U)$ for the combination is already $t$. Domination is therefore equality on $E(U)$. Projecting onto those coordinates gives a polytope $B\subseteq P_U$ containing at least a fraction $\rho$ of the vertices of $P_U$, with a bounded lift using at most $L$ inequalities.

A random vertex relabeling of $B$ contains each given perfect matching with probability at least $\rho$. For $r$ independent copies the expected number missed is at most $(2t-1)!!\exp(-r\rho)$, less than one at the ceiling in (1). Thus some copies have convex hull $P_U$. To lift this hull give each copy a nonnegative weight, sum the weights to one, scale the right sides of its lift by its weight, and sum the outputs, scaling any affine offsets too. Boundedness forces zero contribution at weight zero. This proves (1).

Suppose a fraction $\delta$ of the matchings admit points agreeing with the matching on all edges incident to at least $n-k$ of its matched pairs. Conditioning first on such a matching gives

$$
\rho\ \ge\ \delta\,\frac{\binom{n-k}{t}}{\binom nt}
=\delta\prod_{j=0}^{k-1}\frac{n-t-j}{n-j}.
$$

For $t=\lfloor n/2\rfloor$ and $k\le n/4$ this is at least $\delta\,3^{-k}$. By [Rothvoß’s exponential lower bound](https://arxiv.org/abs/1311.2369) and (1), for an absolute $c>0$ and large $n$,

$$
L+1\ \ge\ \frac{2^{cn}\delta\,3^{-k}}{O(n\log n)} .
\tag{2}
$$

Even arbitrary excess coordinates among the exceptional vertices are allowed.

## From expansions to polytopes

Replace OR and AND by formal addition and multiplication over the nonnegative integers and each Boolean permanent by the formal permanent. The exponent vectors are exactly the occurrence vectors of successful expansions on the all-ones graph. Every such vector dominates a perfect matching, since its support alone is accepted. Their convex hull $Q$ satisfies the geometric hypothesis. An accepting expansion on $M$ must use every edge of $M$ by minimality. The edges used once give clean pairs.

A bounded lift of $Q$ uses $O(s+\sum_g m_g^2)$ inequalities. Prune gates false on the all-ones input. In a permanent gate put zeros at the pruned entries. Give the output mass one. Each gate distributes its incoming mass to its ports according to its rule, adding masses at shared children.

* OR splits the mass arbitrarily among surviving ports.
* AND passes the whole mass to each port.
* A permanent passes a nonnegative matrix with all row and column sums equal to the mass, zero in forbidden entries.

Sum masses arriving at leaves by edge label, ignoring constant ones. The acyclic order bounds all masses. Each expansion yields such a flow by counting visits. Conversely at a gate of positive mass normalize its rule by this mass. The normalized matrix is a convex combination of permitted permutation matrices by the doubly stochastic matrix theorem. Use the resulting distribution at every visit, and similarly for OR. Induction down the circuit gives the specified masses as expected visit counts. Thus every output of the lift belongs to $Q$. See also the [general port formulation](../AlgebraicComplexityFrontiers/PermanentOracles.md).

Now take $\epsilon<1/4$ and $\gamma>0$ so small that $\epsilon\log_2 3+2\gamma<c$. Equation (2) gives the theorem.

**Arbitrary baseline multiplicities.** Fix positive integers $r_e$. Suppose every expansion on the all-ones graph uses each edge of some perfect matching at least $r_e$ times on that edge. Then the same bound holds when the exceptional labels on $M$ are those used more than $r_e$ times. Divide each coordinate of the lift by $r_e$. The resulting polytope lies in the dominant and the same proof applies. This hypothesis can be stronger than Boolean soundness.

## Exponential order is achievable

There are single permanent projections of order $2^{O(n)}$ with no repetitions on any witness. Split a set of $2n$ vertices into even parts of sizes $2\lfloor n/2\rfloor$ and $2\lceil n/2\rceil$ in all possible ways. Take the disjunction of the products of the recursive perfect matching formulas on the two parts, with a single edge as base case. Every perfect matching admits such a split into pairs, and every resulting term is a matching. The logarithm of formula size is bounded by $O(n)$ plus the corresponding bound at $\lceil n/2\rceil$, hence is $O(n)$.

Represent the formula by a directed acyclic two-terminal graph, with a labeled arc for a leaf and disjoint series or parallel compositions for products or sums. Subdivide arcs with unit labels as needed to avoid parallel arcs. Add a unit return arc from sink to source and unit loops at all internal vertices. Every cycle cover consists of a terminal path closed by the return arc and loops elsewhere. This gives the claimed permanent with the same variable occurrences on each path.
