# Terminal matchings and distance after low-rank edge deletions

All graphs in this note are finite, undirected and simple. Distances between disconnected sets are infinite. For disjoint nonempty terminal sets $X,Y$ define
$$
 h_d(X,Y)=\min\{\operatorname{rk}_{2} A_F : F\subseteq G,\ 
             \operatorname{dist}_{G-E(F)}(X,Y)>d\}
$$
for $d\ge1$, using spanning subgraphs. Thus the price of deleting a set of edges is the binary rank of its symmetric adjacency matrix. A dense complete bipartite deletion can be inexpensive.

**Theorem.** There is a fixed ordinary MSO matching test and a function $K(s,d)$ such that $h_d(X,Y)>K(s,d)$ supplies a matching of size $s$ on restrictions of $X,Y$. The formula is independent of the distance and rank bounds. When the matching test fails, the deletion can be chosen to erase all edges in a union of boundedly many rectangles of ordered pairs, with the rectangle count depending only on $d$.

## Proof

Write $A$ for adjacency. On $d+1$ layers with first set $X$, last set $Y$ and all intermediate sets $V$, use the matrices
$$
 T_i=A+D_i
$$
restricted to columns of layer $i$ and rows of layer $i+1$, with fresh algebraically independent diagonal entries at each step. Use also independent diagonal weights between successive matrices. By the [forward rank identity](../SeeseTransfer/Forward.md) the rank $p$ of their weighted product is
$$
 \min_{S_0=X,\ S_d=\varnothing}\ 
 \sum_{i=0}^{d-1}\operatorname{rk}T_i[V_{i+1}\setminus S_{i+1},S_i],
 \qquad S_i\subseteq V_i .
$$
The proof there works over the field of rational functions in the first set of diagonal variables, since the intervening weights are independent over that field.

Expand the product by choosing diagonal or adjacency at each step. Each of the at most $2^d$ products uses just adjacency, identity and diagonal weights. If the [uniform matching test](Anonymous.md) for this menu fails then
$$
 p\le 2^d(N(s,d)-1).
$$
Indeed a product at the threshold has compatible nonsingular minors of the unweighted predicates by Cauchy–Binet. Diagonal weights at the ends can be dropped for this rank bound.

Take minimizing sets. Replace the last set by $S_d=V\setminus Y$ and regard the first as a subset of $V$, so the crossing matrices stay unchanged. Write $p_i$ for their ranks. Each $p_i$ dominates $|S_i\setminus S_{i+1}|$ by its independent diagonal monomial and dominates the rank of the same rectangle of $A$ by specialization. Let $Z$ be the union of the drops $S_i\setminus S_{i+1}$. Thus $|Z|\le p$. Erase all edges incident to $Z$ at cost at most $2p$.

Off $Z$ the sets are nested. Put each vertex in the layer of its first appearance, using $d+1$ if absent throughout. For each $i=0,\ldots,d-1$ erase edges from layer $i$ to layers strictly beyond $i+1$. This costs at most $2p_i$ since the directed rectangle is a restriction of the corresponding crossing and the reverse has the same rank. The surviving edges change layer by at most one. The surviving terminals lie in layers zero and $d+1$, and all other terminals are isolated. Therefore $K(s,d)=4\cdot2^d(N(s,d)-1)$ works. The forbidden ordered positions use at most $2d+2$ rectangles including those at $Z$. $\square$

For comparison, if a symmetric perturbation of rank $r$ leaves distance greater than $d$, any product of $d$ adjacency or identity steps from $X$ to $Y$ with arbitrary intermediate diagonal masks has rank at most $dr$. Substitute the perturbed adjacency at every occurrence. The resulting product vanishes by the walk interpretation. Telescoping the changes bounds each difference by $r$.

## A sufficient criterion and a simultaneous consequence

Suppose a supplied graph family has arbitrarily large terminal sets $W$ such that for each $s$ there are $u(s)$ and $d(s)$ with
$$
 h_{d(s)}(X,Y)>K(s,d(s))
$$
for all disjoint $X,Y\subseteq W$ of size at least $u(s)$ on sufficiently late instances. Then the host is universal by [terminal synchronization](../SeeseTransfer/Terminals.md).

Conversely in a nonuniversal host, for every fixed $d$ and $l$ there is a constant $C$ such that every sufficiently large $W$ contains $l$ disjoint pools of any prescribed size $m$ which become pairwise more than $d$ apart by a **single** edge deletion of rank at most $C$. The threshold on $|W|$ may depend on $m$, while $C$ does not.

To see this, fix the matching test. There is an $s$ such that for every $m$ every sufficiently large $W$ has disjoint subsets of size at least $m$ failing this test for $s$. Otherwise for each $s$ some threshold would allow arbitrarily large $W$ with every pair above the threshold admitting size $s$. The synchronization proof needs just this property with $s=p^2$ for each target $p$, giving universality. Apply this splitting assertion recursively to both subsets for a fixed binary tree of $l$ leaves, increasing the required sizes backwards from $m$. Use the deletion proved above separately for each split in the original graph.

Take the union of the deletions. To bound its rank, the indicator matrix of each forbidden position set has bounded rank depending only on $d$, by the rectangle bound and inclusion-exclusion. Take each deletion matrix entrywise multiplied by the complements of the previous forbidden position indicators and sum the results. Each edge is counted at its first deletion. Entrywise products have rank at most the product of the ranks by expansion into rank-one matrices. Hence the union has a bound depending only on $s,d,l$. Distances cannot decrease under additional deletions.

In particular, if the original $W$ is fully linked, separation rank between two pools of size $m$ remains at least $m-C$ in this same graph, by rank subadditivity on every cut. The deleted graph is also supplied with bounded unary advice for fixed $d,l$ by marking the rectangle sides. Large distance and large separation rank can therefore be imposed simultaneously. The argument gives no uniform bound as $d$ grows.
