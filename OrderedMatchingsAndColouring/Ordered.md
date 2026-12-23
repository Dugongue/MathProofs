# The maximum two-colour ordered Ramsey number of a matching

For an ordered matching $M$, let $r_{<}(M)$ be the least $N$ for which every red-blue colouring of the pairs of $[N]$ contains an order-preserving monochromatic copy of $M$. No conditions are imposed on nonedges.

**Theorem.** For even $n$ tending to infinity,

$$
\max_{M\text{ a perfect matching on }[n]} r_{<}(M)
=\exp\big(\Theta((\log n)^2)\big).
$$

The same order in the exponent holds for almost every perfect matching of even order and for the maximum over matchings allowing isolated vertices at all orders.

This closes the gap in the exponent in [Conlon, Fox, Lee and Sudakov, Problem 6.2](https://arxiv.org/abs/1410.5292). For the previous lower bound with a $\log\log n$ loss in the exponent and the interval-minor method see [Xiangyu Li, Multicolor Ramsey numbers of ordered matchings](https://arxiv.org/abs/2609.08157). We give an informal proof. The main point is to colour only a sparse selection of pairs at each scale. We impose a separate sparsity condition for each possible lowest common ancestor. A test set of $t$ vertices uses fewer than $t$ such conditions at a given scale, even if the entire tree is much larger.

## A tree of partial colourings

Fix $B=4096$. Take a sufficiently large integer $t$ and put

$$
L=\left\lfloor\frac{\log t}{4\log B}\right\rfloor,\qquad p=t^{-1/2}.
$$

Use the complete rooted $t$-ary tree of height $L$, with root at depth zero. The $t^L$ leaves are in lexicographic order. At each depth we partially colour pairs of distinct nodes at that depth. A coloured pair forces the same colour on every pair of their respective descendants at equal depths. A pair newly coloured by choice, rather than by inheritance, is called fresh.

We require the following two properties at each depth.

1. Every $t$-set at this depth contains both a red pair and a blue pair.
2. For each strict ancestor $v$ at distance $i$ above this depth and each set $W$ of at most $B^i$ nodes at this depth below $v$, there are at most $16i|W|$ fresh pairs in $W$ with lowest common ancestor $v$, counting both colours.

First we prove that the second condition alone controls cliques, and then we show that both conditions can be met.

## A bound on cliques of coloured pairs

Suppose condition 2 holds through depth $j$, possibly with only inherited pairs at depth $j$. Let $S$ be a set at depth $j$ with every pair coloured, allowing either colour. We claim $|S|\le B^j$.

If not, for each node $v$ of depth $a\le j$ let $s_v$ count members of $S$ below it, counting the node itself when $a=j$. Choose $v$ maximising $s_v/B^{j-a}$. The root gives a ratio greater than one, so $a<j$. Write $h=j-a$. Choose uniformly a member of $S$ below $v$. At distance $i$ down from $v$, its ancestor has distribution $\mu_i$ with

$$
\mu_i(x)=s_x/s_v\le B^{-i}
$$

by maximality.

Let $E_i$ consist of the fresh pairs at this distance whose lowest common ancestor is $v$. We bound their total weight. Set $m=B^i$ and sample $m$ nodes independently with distribution $\mu_i$. Let $W$ consist of the distinct sampled nodes. For each $\{x,y\}\in E_i$, the probability that $x$ occurs in the first half and $y$ in the second is at least $m^2\mu_i(x)\mu_i(y)/16$. Indeed $1-(1-z)^{m/2}\ge mz/4$ for $0\le z\le1/m$. By condition 2 and expectation,

$$
\sum_{\{x,y\}\in E_i}\mu_i(x)\mu_i(y)\le \frac{256i}{B^i}.
$$

Two independent uniform members of $S$ below $v$ lie under different children with probability at least $1-1/B$, since $\sum_x\mu_1(x)^2\le 1/B$. Whenever this occurs their pair was coloured at some first distance $i$ between 1 and $h$. The two ancestors there form a fresh pair with lowest common ancestor $v$. Counting both orders gives

$$
1-1/B\le 512\sum_{i\ge1} iB^{-i}=\frac{512B}{(B-1)^2},
$$

which is false for $B=4096$. This proves the claim.

## Meeting both conditions

Proceed from the root down, fixing all choices at previous depths. At depth $j$ first inherit every colour already prescribed. The bound just proved applies, since there are no fresh pairs yet at depth $j$. The graph of inherited pairs has clique number at most $B^j\le t^{1/4}$. By Turán's theorem each $t$-set contains at least

$$
\frac{t^2}{2B^j}-\frac t2\ge \frac{t^{7/4}}3
$$

uncoloured pairs.

Independently give each uncoloured pair red with probability $p/2$, blue with probability $p/2$, and leave it uncoloured otherwise. Group these random choices by lowest common ancestor. For each ancestor $v$ at distance $i$ the probability that its group violates condition 2 is less than $1/2$. Indeed for any size $w\le B^i\le t^{1/4}$ there are at most $t^{iw}$ possible sets. For each one, failure requires at least $16iw$ chosen pairs, with probability at most

$$
\binom{\binom w2}{16iw}p^{16iw}
\le (wp)^{16iw}\le t^{-4iw}
$$

by the elementary binomial bound, taking impossible choices as zero. Summing $t^{-3iw}$ over $w\ge1$ suffices.

Condition each group separately on success. The groups remain independent. For a fixed $t$-set, at most $t-1$ groups affect its internal pairs. Indeed their lowest common ancestors are branching nodes of the union of its paths to the root, and a rooted tree with $t$ leaves has at most $t-1$ branching nodes. Conditioning therefore inflates the probability of missing either colour on this set by at most $2^{t-1}$. Before conditioning, that probability is at most $2\exp(-pt^{7/4}/6)$. After a union bound over all sets the failure probability is at most

$$
(t^j)^t 2^t \exp(-t^{5/4}/6)<1
$$

for sufficiently large $t$, since $j=O(\log t)$. This proves existence at each depth. Having finished all depths, arbitrarily colour the still uncoloured leaf pairs. We use condition 2 only before this last completion.

## From intervals to matchings

Consider a family of pairwise disjoint nonempty intervals of leaves such that every two have a red edge between them. Assign each interval to the deepest node whose descendant leaves contain it. At any one depth there are at most $t-1$ distinct assigned nodes. Otherwise condition 1 gives two with a blue pair, forcing every leaf pair across those two nodes to be blue. At a nonleaf node at most $t-1$ intervals can be assigned, since each must cross a boundary between consecutive child blocks and no two disjoint intervals cross the same boundary. At a leaf at most one is assigned. Hence the family has size at most $(L+1)t^2$. The same holds for blue.

Take $t=\lfloor n^{1/5}\rfloor$ and $s=\lfloor\sqrt n\rfloor$. For large $n$, $s>(L+1)t^2$. Make an ordered matching with $s$ consecutive blocks of $s-1$ vertices by assigning the vertices of each block bijectively to the other blocks and joining the two vertices assigned to each other for each pair of blocks. This uses $s(s-1)\le n$ vertices. Pad on the right with disjoint edges to reach even order $n$, or allow one isolated vertex for odd order. In any monochromatic ordered copy, the interval hulls of the first $s$ blocks would be a forbidden family. Consequently the Ramsey number exceeds $t^L=\exp(\Omega((\log n)^2))$.

For completeness, take any ordered matching of order $n$. Every colouring of $n^j$ ordered vertices contains a red copy or a blue clique of order $2^j$. This holds at $j=0$. Split into $n$ consecutive equal parts. If every required pair of parts has a red edge then choosing one such edge per matching edge and arbitrary representatives for isolated vertices gives a red copy. Otherwise two parts are completely blue to one another, and induction within both parts proves the assertion. Taking $j=\lceil\log_2 n\rceil$ gives the upper bound.

## Typical perfect matchings

The same colouring works simultaneously for a proportion tending to one of the perfect matchings on $[n]$. For even $n$, split $[n]$ into $s'=\lfloor n^{9/20}\rfloor$ consecutive blocks as equally as possible, with minimum size $b=\lfloor n/s'\rfloor$. Again $s'>(L+1)t^2$ for large $n$. Choose a uniform perfect matching. For two fixed blocks, reveal the partner of an unmatched vertex in the first block until that block is exhausted. There are at least $\lfloor b/2\rfloor$ steps. As long as the second block has been missed, all its vertices are unmatched and the conditional probability to hit it is at least $b/n$. Thus the probability of missing some pair of blocks is at most

$$
\binom{s'}2\exp\left(-b\lfloor b/2\rfloor/n\right)=o(1).
$$

When no pair is missed the interval argument applies without change. Thus almost every perfect matching also has two-colour ordered Ramsey number $\exp(\Theta((\log n)^2))$.
