# A sharp joint bound for cuts and singleton entropies

Work over $\mathbb C$ with $d\ge2$ parties. A hypergraph tensor is a product of diagonal tensors of dimensions $n_e\ge1$ on subsets $e$ of at least two parties, grouped by party. Missing edges have dimension one. Take a nonempty finite direct sum $T=\bigoplus_{i=1}^s T_i$ of such products, with separate summand labels at every party. Put $w_{ie}=\log n_{ie}$ and $c_i(C)=\sum_{e\text{ split by }C}w_{ie}$ for nontrivial bipartitions. All logarithms are natural.

Write $A$ for the least flattening rank and $B$ for the least singleton quantum functional. Explicitly,

$$
A=\min_C\sum_i e^{c_i(C)},\qquad
B=\min_{\theta}\sum_i\exp\left(\sum_v\theta_v c_i(\{v\})\right)
$$

where $\theta$ ranges over vertex probabilities. For the second equality use the definition by maximizing weighted singleton entropy over normalized local orbit closures, then exponentiating. Every block has maximally mixed one-party marginals on its support. Scaling blocks to probabilities $p$ gives weighted entropy $H(p)+\sum_{iv}p_i\theta_v c_i(\{v\})$. For the reverse inequality use the direct-sum law of the upper quantum functional and the dimension bound on each block, as in [Christandl, Vrana and Zuiddam](https://arxiv.org/abs/1709.07851).

**Theorem.** With $m=\lfloor d/2\rfloor$,

$$
\min(A,B)\le \widetilde Q(T)^m .
$$

The exponent is optimal for every $d$. There is no factor depending on the number of summands. More precisely, writing $a=\log A$, $b=\log B$, $L=\log\widetilde Q(T)$, if $b\ge a>0$ then

$$
1\le L/b+(m-1)L/a .
$$

## The cut mixture

The following identity supplies both sides of the argument, with $\lambda$ ranging over cut probabilities.

$$
L=\max_p\left(H(p)+\min_C\sum_i p_i c_i(C)\right)
=\min_\lambda\log\sum_i\exp\left(\sum_C\lambda_C c_i(C)\right).
$$

For the upper bound expand the $N$th power by words in the summands. Each word of frequency $p$ has partition rank at most $\exp(N\min_C\sum_i p_i c_i(C))$, choosing a cut separately for each word. Partition rank counts terms simple across any bipartition. It bounds subrank by [Naslund's diagonal theorem](https://arxiv.org/abs/1701.04475). Sum over at most $\exp(NH(p))$ words per type and polynomially many types.

For the lower bound every single hypergraph product has asymptotic log subrank equal to its least cut weight by [Vrana and Christandl](https://arxiv.org/abs/1603.03964). For arbitrary dimensions, restrict each edge of its $j$th power to $\lfloor j\log_2 n_e\rfloor$ binary edges and let $j$ grow. A disconnected product has subrank one. For rational $p$ choose $N$ clearing denominators and form the product $W$ of a word of that type. At length $Nk$ the words of type $p$ give a direct sum of multinomially many copies of $W^{\otimes k}$. Restrict each separately and take roots, using Stirling's formula. Continuity gives all $p$. Concave minimax and the entropy variational formula give the second equality.

## From fractional coverage to a cut certificate

Take an optimal $\lambda$ and let $\delta_e$ be the probability that a random cut splits $e$, including for pairs. Write $h=\min(a,b)$. If $h=0$ the first bound is immediate. For the refined bound when $b\ge a>0$ use $u=L/a$, $v=L/b$. Otherwise use $u=v=L/h$. We may assume $L<h$ since $m\ge2$ makes the refined inequality immediate for $L\ge a$, and for $m=1$ every cut is a singleton cut, so $L=b$. Thus $0<v\le u<1$ (positivity follows from the mixture formula when $h>0$).

Every proper nonempty vertex set has a crossing pair of separation probability at most $u$. Otherwise each crossing hyperedge of positive weight has $\delta_e>u$. Some such weight exists since $a\ge h>L\ge\log s$. Thus

$$
e^L=\sum_i\exp(\sum_e w_{ie}\delta_e)>
\sum_i e^{u c_i(C)}\ge(\sum_i e^{c_i(C)})^u\ge e^L,
$$

a contradiction.

Singleton minimax gives a probability $p$ with $H(p)+\sum_i p_i c_i(\{x\})\ge b$ at every vertex $x$. The weights

$$
z_e=\frac{\sum_i p_i w_{ie}}{b-H(p)}
$$

cover each vertex to weight at least one, at total cost $\sum_e z_e\delta_e\le(L-H(p))/(b-H(p))\le v$. Delete edges costing more than $v$ per unit. Their total weight $w$ is less than one. Dividing surviving weights by $1-w$ preserves coverage and cost at most $v$.

Greedily mark disjoint groups of four vertices inside surviving edges until impossible. Let there be $g$ groups. Each has split probability at most $v$. Each surviving edge meets the unmarked set $U$ in at most three vertices. Project its weight to a cover of $U$ as follows.

* For three vertices use the triangle with half the weight on each pair. A split triangle cuts exactly two sides.
* For two use that pair.
* For one use a link to a marked vertex in the edge, with only the unmarked endpoint constrained.
* For zero discard it.

Costs are separation probabilities. Coverage on $U$ is preserved and cost does not increase. Choose an optimal extreme fractional cover on these links of cost at most $v$.

Here is the needed structure argument. The positive columns of the unsigned incidence matrix restricted to tight rows are independent, or small perturbations in both directions contradict extremality. In each connected component of ordinary links there are therefore at most as many links, including one-ended links, as tight vertices. A one-ended link forces a tree with all vertices tight. A leaf away from its attachment forces weight one on its incident link, excluding any further positive link at its neighbor. Hence such components are single vertices attached to marked groups. Without a one-ended link a component is a tree with at most one slack vertex or a unicyclic graph with all vertices tight. In a nonsingle-edge tree a slack leaf would force a slack neighbor, so leaves are tight and their neighbors slack. This forces a star with unit links. In the unicyclic case leaves are impossible, and an even cycle admits alternating perturbations. An odd cycle has all weights one half. An isolated ordinary edge has weight one.

Consequently the probability of splitting any of these stars, cycles or attachment links is at most their combined cost $v$, since each split costs at least one in the cover. Together with the marked groups and their attachments we now have $k\le g+\lfloor(d-4g)/2\rfloor$ connected groups. Join them by $k-1$ pairs of cost at most $u$ using the crossing property successively. Every nontrivial cut must split some group or joining pair. The union bound yields

$$
1\le (g+1)v+(k-1)u\le v+(m-1)u .
$$

This proves both assertions, including cases with no unmarked vertices.

## Sharpness

Partition the vertices into $m$ blocks of size at least two. Choose a tree inside each and join the blocks by a tree. The first summand has all internal tree edges of dimension $n$, and each of the $m-1$ bridges gets its own single-edge summand of dimension $n$. All other dimensions are one. Every cut crosses an edge, and every vertex has internal degree at least one. Thus $A,B\ge n+m-1$. A cut through any single tree edge exists, so mixing one such cut per summand uniformly and applying the arithmetic-geometric mean lower bound gives $\widetilde Q=m n^{1/m}$. Sending $n$ to infinity proves optimality.

More generally use internal dimension $\lceil n^\beta\rceil$ and bridge dimension $\lceil n^\alpha\rceil$ with $\beta\ge\alpha>0$ and $m\ge2$. Then $a/\log n\to\alpha$ and $b/\log n\to\beta$ by a bridge cut and an internal leaf. The mixture minimizes the largest weighted cut frequency up to additive $\log m$ in log value. Each cut charges at least one color and individual colors can be isolated, so equalizing weighted frequencies gives $L/\log n\to(1/\beta+(m-1)/\alpha)^{-1}$.
