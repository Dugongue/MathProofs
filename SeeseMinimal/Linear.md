# A finite local test using linear rank-width

We prove a local sufficient condition for the transduction version of Seese's conjecture. The width in the hypothesis is tested only on graphs of **bounded size**. There is no linear layout hypothesis on the full input.

Write $\operatorname{lrw}(G)$ for the least, over linear orders of the vertices, of the maximum binary rank between a prefix and its complement. A half-graph of length $h$ here consists of disjoint lists of distinct vertices $a_1,\ldots,a_h$ and $b_1,\ldots,b_h$ with $a_i b_j$ adjacent exactly for $i\le j$. Edges within either list are irrelevant.

**Theorem.** For each $k\ge 0$ and $h\ge 1$ there is a computable integer $m=m(k,h)$ with the following property. Suppose a class contains induced witnesses of unbounded clique-width avoiding the half-graph of length $h$, with every induced subgraph on at most $m$ vertices of each witness having linear rank-width at most $k$. Then the class transduces all finite graphs by ordinary vertex-set MSO. In particular its common MSO theory is undecidable.

Equivalently, in a nonuniversal class at fixed $k,h$, all sufficiently wide graphs have either the indicated half-graph or a bounded-size induced subgraph of linear rank-width greater than $k$. The width threshold may depend on the class. The size bound does not.

For context [Nešetřil, Ossona de Mendez, Rabinovich and Siebertz](https://arxiv.org/abs/1911.07748) study stability with a global linear rank-width bound. We give an order argument for the infinite limit of a finite deletion process. Neither a supplied layout nor a definable order is used in that process.

## An infinite order lemma

Let $H$ be an infinite simple graph with a total order in which every finite matrix on rows strictly preceding all its columns has rank at most $k$. If $H$ avoids the half-graph of length $h$, two distinct vertices have neighborhoods with **finite** symmetric difference.

Suppose otherwise. Declare two points equivalent when the interval between them is finite, giving convex classes. Each such class has at most $2^{2k}$ points. Indeed for any finite nonempty sample in the class, the rows on the points strictly to its left have at most $2^k$ patterns, by transposition, and likewise to its right. The rank statement applies even with infinite test sets since a finite list of differing patterns can be distinguished on finitely many coordinates. The span from the first to last sampled point contains only finitely many points. Two equal pairs of patterns would therefore give a finite neighborhood difference.

Choose ordered finite lists $L,R$, the first entirely before the second, giving a nonsingular matrix $M=H[L,R]$ of largest possible size $r$ subject to the intervening open interval $I$ being infinite. Here $H$ also denotes adjacency. The empty matrix with $I$ the whole order is permitted, so $0\le r\le k$. For $x<y$ in $I$ with infinitely many points between, adjoining row $x$ and column $y$ leaves an infinite gap. Maximality and the Schur complement give
$$
 H[x,y]=H[x,R]M^{-1}H[L,y].
$$
For $r=0$ the right side is zero. Thus across distinct convex classes in $I$ adjacency depends only on the two finite labels $(H[x,R],H[L,x])$ in their order of appearance.

The quotient of $I$ by the finite-interval equivalence is infinite and dense. Indeed two distinct classes have infinitely many intervening points and each class is finite. In this quotient take a nonempty open interval with a minimum number of labels occurring in its classes. Each occurring label occurs in every nonempty open subinterval. If two such labels give different adjacency values in opposite orders, choose $2h$ classes in increasing order with those labels alternating, starting with the label that gives one when first. The odd and even positions give the forbidden half-graph. Hence the label rule is symmetric there.

Lift this open interval to a convex set $J$ of vertices in $I$. Infinitely many points of one label occur in different classes. There are at most $2^{2k}$ pairs of patterns on the two exterior sides of $J$. Choose two such points with equal exterior patterns. Within $J$ their adjacencies agree off their two finite classes by symmetry of the label rule. This contradicts the assumption on differences and proves the lemma.

## From the order lemma to a computable stopping bound

Start with a set $S_0$ of two vertices. At step $i\ge1$ enlarge $S_{i-1}$ to $S_i$ by adding exactly $i$ fresh vertices for each unordered pair in $S_{i-1}$, all additions mutually distinct. Require that each added vertex distinguish its assigned pair, being adjacent to exactly one endpoint. Let $n_0=2$ and
$$
 n_i=n_{i-1}+i\binom{n_{i-1}}2 .
$$
Call this a tower of length $i$. Use fixed numbered positions for the additions. Require the graph on the final set to avoid the half-graph of length $h$ and have a witnessing order for linear rank-width at most $k$.

Some finite length $d\ge1$ admits no such tower. Otherwise take the finitely branching tree of all these finite graphs with their witnessing orders, with restriction to preceding stages as parent and a dummy root. Restrictions preserve the width bound, since any split of a restricted order extends to a split of the original. By König's lemma there is an infinite branch. Its union is an infinite ordered graph satisfying the infinite order lemma's rank bound and half-graph exclusion, since any finite violation occurs at a finite stage. Every pair has infinitely many distinguishers by the fresh additions. This is impossible. Exhaustive enumeration in increasing length computes a suitable $d$ since all finite tests are decidable. This is a termination argument with no practical size estimate.

Set $m=n_d$. Choose $D=2m$. In any witness $G$ put $V_0=V(G)$. On $V_i$ join pairs whose neighborhoods in $G[V_i]$ differ on at most $D$ positions, and let $V_{i+1}$ contain one arbitrary representative per connected component of this auxiliary graph. If $V_d$ contains two vertices, build a tower starting with these two. At step $i$ use $S_{i-1}\subseteq V_{d-i+1}$. Every pair there has more than $D$ distinguishers in $V_{d-i}$ since the pair came from different components. Select the additions greedily in $V_{d-i}$, avoiding all previously used points. Fewer than $m$ points are forbidden before every choice. This constructs the impossible tower, because the graph on its $m$ points has the two required properties. Therefore $|V_d|\le1$.

## Logical conclusion

If the original class were nonuniversal, [the principal reduction](Critical.md) would preserve unbounded rank-width in passing from each $G[V_i]$ to $G[V_{i+1}]$. Use the checks indexed by the joined pairs. Their two-point supports and the corresponding neighborhood differences have bounded size and admit parity tests by fixed formulas. The starting rank-width is unbounded by its equivalence in boundedness to clique-width. Every selected stage is available to the same ambient logic by naming its vertices. There are only the fixed $d$ steps, so no uniform bound over an infinite iteration is needed. The singleton bound contradicts unbounded rank-width, proving the theorem.

In [the recurrence reduction](Minimal.md), if the eventual pattern class has bounded linear rank-width and excludes a fixed half-graph, the theorem applies. For the computed $m$, only finitely many patterns of order at most $\max(m,2h)$ exist. All patterns outside the eventual class in that size range disappear on a common tail. Consequently this case of the reduction is impossible in a nonuniversal class of unbounded width.

The argument needs a linear layout on the small tests. A rank decomposition by a branching tree gives no such bound in general. The exclusion of long half-graphs in the order lemma is also substantive. On two disjoint dense interleaved subsets of the rationals, join a left-sort point to a right-sort point exactly when the former precedes the latter. All prefix cuts have rank at most one, while every pair has infinitely many distinguishers.
