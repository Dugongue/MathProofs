# From rectangular permanents to design polynomials

For a family of configurations take the sum of the products of the variables for their constituent blocks, one variable per possible block. Write $n$ for the number of blocks in a configuration. In each case below the [collision theorem](Incidences.md) gives both the size–accuracy alternative and the following sharp factor-two law for nonnegative arithmetic circuits on $[e^{-h},e^h]$.
$$
\boxed{\quad s=\exp(\Theta(nh)),\qquad A/\sqrt n\le h\le1.\quad}
$$
All structural parameters and implicit density constants are fixed. The constant $A$ may depend on them.

## A counting shortcut

Suppose there are $M$ block labels and maximum probability of an individual unordered configuration at most $e^{Cn}(n/M)^n$. Suppose also that the fraction $p$ of labels in the union $W$ of the collision theorem tends uniformly to zero as $\beta$ decreases for fixed $\tau$. For configurations with distinct blocks, ordering uniformly gives maximum atom at most $e^{(C+1)n}/M^n$ by $n!\ge(n/e)^n$. Under independent uniform labels the probability of at least $n/8$ hits is at most $2^np^{n/8}$. Choosing $\beta$ sufficiently small proves (1). This permits arbitrary reweighting increasing the largest allowed atom by $e^{O(n)}$, including conditioning on any event of probability at least $e^{-O(n)}$.

## Partial matchings at any fixed positive density

Take all $n$-edge matchings of the complete $r$-uniform hypergraph on $m=\Theta(n)$ points, $m\ge rn$, or the complete $r$-partite version with each class size between $n$ and $Cn$, for fixed $r\ge2$. There are at least $(n!)^{r-1}$ matchings by using fixed disjoint classes of size $n$ and independent bijections from the first to the others. Here $M=\Theta(n^r)$ and $p=O_\tau(\beta^{r-1})$ by counting tuples in each listed set. The shortcut applies.

This includes the rectangular permanent of any $n$ by $m$ matrix with $n\le m\le Cn$, and the sum of all order-$n$ subpermanents of a larger matrix with both dimensions in this range. Neither side needs to be saturated in the latter problem.

## Every bounded regular spanning template

Fix $r\ge2,D\ge1$. Take **any** law on $D$-regular $r$-uniform hypergraphs with $n$ edges on $m=rn/D$ vertices invariant under vertex permutations. Parallel edges are allowed. The polynomial uses the law as coefficients. This includes the uniform orbit of any one template, every mixture of such orbits, undirected Hamilton cycles, triangle factors and all simple regular graphs of fixed positive degree on feasible orders.

Use fixed demands $D$. After sampling, independently relabel by a uniform permutation. Conditional on the template, the expected number of hits is $np$ with $p=O_\tau(\beta^{r-1})$ as above. A transposition changes at most $2D$ occurrences. Revealing the permutation successively gives conditional expectation increments of range at most $2D$ by swapping completions. Thus the upper tail at distance $n/16$ is at most $\exp(-2(n/16)^2/(m(2D)^2))$ by the bounded increment exponential moment estimate proved in [Dense](Dense.md). Choose $p\le1/16$. This verifies (1) even for orbits too small for the counting shortcut.

## Latin squares and partial Latin squares

For order $v$ use variables $x_{ijs}$ and the three disjoint types of points $(i,j),(i,s),(j,s)$. A triple uses its three pair projections. A partial Latin square is precisely a matching. Allow any prescribed number $n$ of filled cells between $cv^2$ and $v^2$, for fixed $c>0$.

There are at least $(v!)^{2v}/v^{v^2}$ full squares. After $j$ rows the allowable column-symbol graph is $(v-j)$-regular, so the van der Waerden permanent bound gives at least $v!((v-j)/v)^v$ next rows. Multiply these bounds. Restricting to any fixed $n$ cells loses at most $v^{v^2-n}$ in the count. Thus both the full family of partial squares and the family on any one fixed shape have at least $v^n e^{-O(n)}$ members. Take $M=v^3$ even if some variables are unused.

A set of $O_\tau(\beta v^2)$ points supports at most $O_\tau(\beta^{3/2}v^3)$ triples by the projection inequality below. Hence $p=O_\tau(\sqrt\beta)$ and the shortcut applies. In particular full Latin squares require $\exp(\Theta(v^2h))$ gates down to $h=A/v$.

## Simple designs of every fixed index

Fix $1\le t<q$ and positive integer $\lambda$. A simple $t$-$(v,q,\lambda)$ design consists of distinct $q$-sets covering every $t$-set exactly $\lambda$ times. Use the $t$-sets as points and the $q$-sets as labels. Thus
$$
r=\binom qt,\quad n=\lambda\binom vt/r,\quad M=\binom vq.
$$
Along sufficiently large admissible orders (where $\binom{q-i}{t-i}$ divides $\lambda\binom{v-i}{t-i}$ for $0\le i<t$), [Keevash, Counting designs, Theorem 6.1](https://people.maths.ox.ac.uk/keevash/papers/count-designs-final.pdf#page=21) gives at least $e^{-O(n)}v^{(q-t)n}$ designs. This is the sole design enumeration input.

A listed set contains $O_\tau(\beta v^t)$ points. Order the elements of each supported block in every possible way. Each projection to $t$ coordinates has at most $O_\tau(\beta v^t)$ possibilities. The projection inequality gives $O_\tau(\beta^{q/t}v^q)$ tuples, so $p=O_\tau(\beta^{q/t-1})$. Apply the shortcut with fixed demands $\lambda$. In particular the Steiner triple system polynomial has size $\exp(\Theta(v^2h))$ for admissible $v$ and $h\ge A'/v$ up to one.

**Projection inequality.** If every projection of a finite set of $q$-tuples onto $t$ coordinates has size at most $L$, its size is at most $L^{q/t}$. For a uniform tuple expand each projected entropy in coordinate order. Conditioning on all preceding coordinates can only decrease each term. Each full chain-rule term occurs $\binom{q-1}{t-1}$ times, while the sum of projected entropies is at most $\binom qt\log L$. This proves the claim, including the three pair projections used above.

The permanent bound used here is due to Egorychev and Falikman. See also [Barvinok, Enumerating Contingency Tables via Random Permanents, Section 5](https://kam.mff.cuni.cz/~matousek/cla/barvinok-samorodnitsky-countingtables.pdf#page=16).
