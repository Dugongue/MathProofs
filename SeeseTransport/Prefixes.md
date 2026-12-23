# Disjoint layers of a linkage and simultaneous recovery

All ranks and sums are binary. In a graph with disjoint terminal sets $X,Y$ of size $k$ and remaining vertices $I$, let the separation rank be the minimum rank of $A[S,V\setminus S]$ for $X\subseteq S\subseteq V\setminus Y$. A minimal linkage has separation rank $k$ and loses this equality on deletion of any internal vertex. Its mixed matrix $P=A[X\cup I,Y\cup I]$ is nonsingular by the [diagonal determinant argument](../SeeseBalance/Flow.md).

## Exact expansion

**Lemma.** Suppose $P$ is nonsingular and every path from $X$ to $Y$ has length greater than $d$. There are pairwise disjoint lists $L_0=X,L_1,\ldots,L_d$ of size $k$, all subsequent ones internal, such that every matrix $A[L_i,L_{i+1}]$ is nonsingular and
$$
 A[L_d\cup J,Y\cup J]\quad\text{is nonsingular},\qquad
 J=I\setminus\bigcup_{i=1}^d L_i.
$$
These assertions hold also on taking any nonempty subset $X'$ of the initial set for $L_0$, with all subsequent lists of size $|X'|$ and with $X\setminus X'$ added to the rows of the last matrix.

Indeed a nonzero permutation term of $P$ has one successor for every vertex outside $Y$ and one predecessor for every vertex outside $X$. The paths out of $X'$ cannot merge or enter cycles. They run at least $d$ steps before reaching $Y$. Group terms by the sets of vertices visited simultaneously on these paths at steps $1,\ldots,d$. For fixed sets the choices are independent bijections between successive lists followed by a bijection of the remaining rows and columns. Conversely these choices force the indicated lists. Hence
$$
 1=\sum_{L_1,\ldots,L_d}
   \left(\prod_{i=0}^{d-1}\det A[L_i,L_{i+1}]\right)
   \det A[(X\setminus X')\cup L_d\cup J,Y\cup J].
$$
Some summand is one. This also shows that the chosen prefix can be extended by a permutation of the remaining matrix. Cycles disjoint from the paths cause no problem. The proof needs no deletion minimality. $\square$

## Returning to the supplied matrix

The expansion may be applied to a hidden graph $H$. Let $A$ now be the actual supplied adjacency and assume that the change from $H$ to $A$ has rank at most $r$ on each of the consecutive rectangles of the chosen lists. For $L_0=X$ the product of these $d$ actual matrices has rank at least $k-dr$. Each factor has nullity at most $r$, and composing another map loses at most its nullity. When $k>dr$ expand a nonzero minor of size $k-dr$ of the product by Cauchy–Binet. This selects sublists of size $k-dr$ on all levels with every consecutive actual matrix nonsingular. It uses no names for the changed entries or for the lists. This conclusion concerns the consecutive factors only.

## Extraction

**Theorem.** Fix a nonuniversal host and a supplied adjacency. There is a constant $b$ and a fixed formula with unary advice, both independent of distance, with the following property. For any $d\ge1$ and $s\ge b$ there is a finite $K(d,s)$. In the setting above, if $k-dr\ge K(d,s)$, one can retain $s$ vertices on each level and arrange them as $s$ tracks. The formula supplies exactly the track partition on the retained points. Between consecutive levels the retained tables are equality or a triangular comparison, up to complementation. In particular every retained point of $X$ is matched simultaneously to one retained point at **each** level after that level is marked. The two strict entries of every adjacency table are determined by at most $b$ colors on the levels.

Here are details of the thinning. Start with a large enough system of disjoint lists and nonsingular consecutive matrices in the actual adjacency. Order the first list arbitrarily. Given an ordered selection on one level, its rows are distinct on the entire next level. Choose a distinguishing column for each increasing pair. Use finite Ramsey on pairs and triples to keep many indices with constant but different endpoint bits, a constant bit on earlier rows and a constant bit on later rows. The triple coloring includes both possible exterior tests. Group consecutive disjoint pairs. If the exterior bits agree, keep the endpoint disagreeing with them. Otherwise keep the endpoint agreeing with the bit on later rows. Use each pair's chosen column for the next point of its retained track. The resulting table is equality or weak triangular up to complementation, so these columns are distinct. Restrict all preceding lists to the same indices. Repeat through all $d$ steps, with the entire next list still available each time.

Finally thin indices by singleton and pair Ramsey for all the tables between positions, including each position against itself. The resulting array has the comparison form of the [array theorem](Arrays.md). Its graph on positions is connected because consecutive tables remain nonconstant. All initial size requirements are finite by working backwards from $s$. Apply that theorem. Only the formula for the final recovery is used on the host. It has no parameter for an unbounded number of positions. $\square$

## What this forces at unbounded width

Suppose a nonuniversal host has unbounded clique-width. Choose arbitrarily large fully linked sets as in the [terminal lemma](../SeeseTransfer/Terminals.md). Fix $d,s$ as above. The [distance theorem](../SeeseLinks/Distance.md) gives arbitrarily large pools $X_0,Y_0$ of the same size $m$ which can be placed more than $d$ apart by deleting edges of total binary adjacency rank bounded by $r(d)$, independently of $m$. The separation rank remains at least $m-r(d)$. The [subshore argument](../SeeseLinks/Reduction.md) gives a nonsingular mixed matrix on subshores of size at least $m-r(d)$ and some internal set. For clarity, put variables on all nonterminal diagonals. The generic mixed rank is the interior size plus the minimum cut-rank. Eliminate the generically invertible interior, choose a nonsingular minor of the terminal Schur complement and expand the corresponding bordered determinant in the diagonal variables. A nonzero coefficient gives the required mixed matrix by discarding those internal points whose variables appear.

Thus $m$ can be taken so large that $m-(d+1)r(d)\ge K(d,s)$. The original host then supplies the tracks uniformly from the first pool to $d$ successive lists even though the distance was obtained after a hidden deletion. This works also for every sufficiently large inherited minimal linkage at that same distance and rank bound. The theorem concerns path prefixes in the expansion. The later thinning need not preserve an actual path in the hidden graph.

## A sufficient condition for the full implication

In the [terminal synchronization criterion](../SeeseTransfer/Terminals.md), suppose each sufficiently large required split permits disjoint levels ending at the opposite shore with compatible nonsingular actual matrices of size at least $K(d,s)$ for the number $d$ of transitions chosen for this split. The length can vary. Then the host is universal. Indeed under nonuniversality the same extraction and recovery gives the forbidden size-$s$ matchings. The same applies when the hidden matrices lose a total of at most their size minus $K(d,s)$ in rank on the actual rectangles.

The expansion alone ends at an interior list. The suffix can contain arbitrarily many more points. Thinning at successive steps may use an initial size growing with their number, so this argument does not give a uniform terminal matching across arbitrary suffixes.
