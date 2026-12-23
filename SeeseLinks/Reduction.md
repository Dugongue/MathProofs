# A reduction to distant bipartite minimal linkages

We combine the results using one fixed matching formula. This uniformity matters because the cost of forcing distance can grow without bound.

**Theorem.** Fix a nonnegative integer $a$ and a nonuniversal class of unbounded rank-width. For every positive integer $d$ there is a bound $R$ such that for every integer $h\ge 1$ there are bipartite minimal linkages $H$ of arbitrarily large order $k$ with the following properties.

1. Start with an induced subgraph of a host graph and erase monochromatic edges for one vertex two-coloring. The resulting graph $G'$ differs from $H$ just by further edge deletions of binary adjacency rank at most $R$. All terminals come from a fully linked set of the original graph.
2. The two terminal shores of $H$ are at distance greater than $d$. Its internal points admit the tight order and recursive chain deletion of [the minimal linkage theorem](Critical.md).
3. The internal adjacency of $H$ cannot be written off the diagonal as the sum over the binary field of a graph of degeneracy at most $a$ and a symmetric matrix having at most $hk$ distinct rows, even allowing arbitrary diagonal completion.

In particular a sufficient way to prove Seese's conclusion for a decidable class is to establish that the witnesses in items 1 and 2 always admit the decomposition excluded in item 3 for some fixed $a$ and some coefficient depending only on distance, for at least one distance beyond any prescribed threshold. The theorem allows the distance to be fixed before sending $k$ to infinity.

## A rank deficit variant

The [approximate inverse theorem](Sparse.md) still gives growing matchings if the supplied mixed matrix has rank at least $|I|+k-t$ with $t\le k/4$. The internal diagonal can be chosen as long as this rank bound holds for the chosen diagonal. To verify this, use the same $D,E$ and series $S(u)$. At $u=1$ the bordered matrix has a nonsingular minor of order $|I|+k-t$. The corresponding polynomial minor has degree at most $\operatorname{rk} E$ and is nonzero. Over the series ring, invertible row and column operations reduce the bordered matrix to the direct sum of identity on $I$ and $S(u)$, since the internal block has unit determinant. If all minors of the original size in the reduced matrix were divisible by $u^{\operatorname{rk}E+1}$ then Cauchy–Binet applied to the inverse operations would give that divisibility before reduction. Some minor of $S(u)$ of order at least $k-t$ thus has order of vanishing at most $\operatorname{rk}E$. If the sum of the first $L+1$ coefficient ranks were below $k/2$, at least $k/4$ independent row combinations in this minor would vanish through degree $L$. Taking $L=\lceil24c\rceil+1$ contradicts $\operatorname{rk}E\le6ck$ as before. The matching test still depends only on the fixed factor predicates.

## Proof of the reduction

Fix the following two matching procedures in advance.

* Use the [distance test](Distance.md) on the original graph.
* Use the rank deficit test on an arbitrary marked two-colored induced subgraph with monochromatic edges omitted. Its inverse factor comes from the [hidden decomposition](Hidden.md) with fixed degeneracy $a$. The recovered sparse graph, whenever the marks give such a decomposition, has a uniform width bound. Indeed the first-order recovery formula is fixed independently of the number of types. For arbitrary guesses it can be restricted to graphs excluding the biclique of side $a+1$ (or side two when $a=0$), by a fixed check. The [sparse graph theorem](../SeeseOverlap/Foundations.md) thus supplies the bound for this host. Consequently the expression tree and inverse tests can be fixed before $d$ or any error coefficient is specified.

By [terminal synchronization](../SeeseTransfer/Terminals.md) and nonuniversality there is a single $s$ such that for every $m$ all sufficiently large fully linked sets have disjoint subsets of size $m$ on which both procedures fail to give a matching of size $s$ on restrictions. Indeed otherwise arbitrarily large sets good for each separate target $s$ would suffice for the Ramsey argument. Fully linked sets of unbounded size exist by the rank tree argument in [the rectangle theorem](Colors.md).

Fix $d$ and choose such shores $X,Y$ with $m$ arbitrarily large. The first failure gives a deletion of rank at most $K=K(s,d)$ making their distance greater than $d$. Set $R=2K$ and now fix $h$. The separation rank in the resulting graph is at least $m-K$. We explain why there are subshores of size $k=m-K$ with full rank even after the unused terminals are discarded. On all nonterminals $I_0$ add independent diagonal variables. The generic mixed rank is at least $|I_0|+k$ by the [diagonal identity](Colors.md). Its internal block is generically invertible, so the terminal Schur complement has rank at least $k$. A nonsingular minor of size $k$ selects the subshores. Restoring the internal block gives a generically nonsingular mixed matrix on those subshores, which implies full separation rank there.

Use [two colors](Colors.md) to keep full rank while erasing monochromatic edges. Delete internal points to minimality, obtaining $H$. Distances have only increased. On the same remaining vertices use the same coloring on the original graph to form $G'$. The deleted matrix between $G'$ and $H$ has rank at most $2K$, since retaining just the two color rectangles costs a factor at most two. Thus the mixed matrix for $G'$ has rank at least $|I|+k-2K$ on **every** internal diagonal, by [critical invertibility](Critical.md) for $H$.

Suppose item 3 failed. The extra deleted matrix on internal points has at most $2^{2K}$ different rows. Adding it to the hypothesized symmetric summand would give the internal graph of $G'$ a hidden decomposition with at most
$$
 2^{2K}hk
$$
row types and the very same sparse part. The hidden recovery proof uses only the decomposition up to the step choosing the diagonal. Here the rank deficit bound holds on every diagonal, so it yields an admissible approximation with error at most $c(d,h)k$ for a finite coefficient independent of $m$. For large enough $m$ one has $2K\le k/4$. The rank deficit result now supplies a matching of size $s$ on restrictions of the original $X,Y$ by the second fixed procedure, a contradiction. This works for every sufficiently large $m$ at the chosen $d$. $\square$

## What is uniform

No MSO formula in this proof has to describe the distance deletion with a parameter budget independent of $d$. Its rank enters the deficit estimate and the number of row types, both numerical bounds. The procedure producing the matching sees only the marked two-colored graph before the distance deletion. An argument that introduced a new predicate for every distance layer in that procedure would not justify the same quantifier order.

## A simultaneous recursive conclusion

One can require the following additional property in the theorem. Fix a positive integer $b$ and a fixed MSO menu for recovering the sibling equivalence. After deleting **any** $hk$ or fewer internal vertices, the remaining internal graph of $G'$ admits no [recursive decomposition](Recursion.md) with leakage bound $b$, sample rank-width at most $b$ and the three sibling alternatives there, taking the bounded branching option to mean at most $b$ children and the recovery option to use the fixed menu. The bound on the rank of the distance deletion may now also depend on these fixed choices.

Indeed consider all induced restrictions of the internal two-colored graphs that do admit the indicated decompositions. They are supplied by marking the restriction. The recursive theorem gives a uniform bound on their width before any choice of $d$. This only uses the theorem on instances admitting the decomposition, since all its applications of joint width permit external selection of instances. Include in the initial matching menu the inverse test for this width bound, padding by isolates. Any successful restriction gives an error of rank at most $2hk$ by discarding the rows and columns meeting deleted points. The diagonal can be chosen as before. The rank deficit proof now gives exactly the same contradiction.

In particular one may rule out **every** induced remainder of rank-width at most $b$ with that many vertices discarded, by using a single root bag. The structural conclusion concerns $G'$, the graph visible to the formula. The hidden sparse conclusion concerns $H$ itself. Conflating them would require a recovery argument for the distance deletion.

As a consequence, a sufficient condition for a nonuniversal class to have bounded width is that for fixed sibling tests and bounds, every such pair $G',H$ at some fixed distance threshold admit at least one of the following reductions, with fixed linear coefficients in $k$.

* The internal graph of $G'$ admits the recursive decomposition after discarding at most that many points.
* The internal graph of $H$ is a sum of a bounded-degeneracy graph and a matrix with at most that many distinct rows.

It suffices to impose this on the indicated pairs for every fixed rank bound on the deletion, with both the linear coefficients and the minimum required order $k$ allowed to depend on that rank bound. The width bounds and menus in this assertion must be fixed before the deletion bound. Under decidability the nonuniversality hypothesis holds automatically.
