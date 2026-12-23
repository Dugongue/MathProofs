# Exact deletion in minimal terminal linkages

Let $X,Y$ be disjoint sets of $k$ vertices with separation rank $k$ in a finite simple graph. Delete other vertices while preserving this equality until no further deletion is possible. Write $H$ for the induced graph obtained, $I$ for its remaining internal vertices and $A$ for adjacency. All ranks here are binary. A separating cut is oriented with $X$ on the left. A left side is tight if the cut has rank $k$.

**Theorem.** The tight left sides are exactly $X$ extended by the ideals of a partial order on $I$. For nonempty $S\subseteq I$,

* deleting $S$ costs exactly one unit of separation rank if and only if $S$ is a chain,
* deleting $S$ costs exactly $|S|$ units if and only if $S$ is an antichain.

After deleting **any maximal chain**, one can discard one terminal on each side to obtain an induced minimal linkage of order $k-1$ with all surviving internal points still present. Thus the deletion can be repeated, with the order recomputed after each step.

## The order and the inverse

Cut-rank is submodular by the dimension argument in [the two-color proof](Colors.md). Tight sides contain $X$, lie inside $V(H)\setminus Y$ and are closed under unions and intersections. The two extremes are tight. For every $v\in I$ there is a cut $L,R$ of $H-v$ of rank $k-1$ by minimality and the loss of at most one row or column. Both $L$ and $L+v$ are tight in $H$, writing $+v$ for adjoining $v$. In particular the relation $u\le v$ meaning that every tight side containing $v$ contains $u$ is antisymmetric. The smallest tight side containing each $v$ realizes its principal ideal. Taking unions gives all ideals.

Whenever $B,B+v$ are tight, the cut from $B$ to $V(H)\setminus(B+v)$ has rank $k-1$. Indeed at $L$ the column of $v$ is independent of the columns toward $R$. This persists at $L\cup B$ by adding coordinates and discarding competitors. Both $L\cup B$ and $(L\cup B)+v$ are tight. Removing the independent column drops the rank to $k-1$, so the row of $v$ added on the left is independent. This latter independence persists on shrinking $L\cup B$ to $B$, by the same coordinate argument. This proves the assertion.

Allow arbitrary diagonal entries on $I$ and put
$$
 P=A[X\cup I,Y\cup I],\qquad N=P^{-1}[I,I].
$$
To see invertibility, consider a dependence in the columns of $P$. Order internal points by a linear extension and take the earliest participating one $v$. Restrict to the rows of $X$ and its earlier points. The consecutive tight sides at this step show that the column of $v$ is independent of all later columns including $Y$. The columns of $Y$ alone are independent by tightness at the final side.

For any row and column sets $L,R$ of this square matrix of order $n$, complementary rank gives
$$
 \operatorname{rk}P[L,R]=|L|+|R|-n+\operatorname{rk}P^{-1}[R^c,L^c].
$$
Indeed $P$ bijects the vectors supported on $R$ mapped into $L^c$ with vectors supported on $L^c$ mapped back into $R$. Consequently $X\cup B$ is tight precisely when $N[B,I\setminus B]=0$. Draw an arc $j\to i$ for each nonzero $N[i,j]$. Its predecessor-closed sets are exactly the ideals, so reachability gives the order, since the vertices reaching a given point form its smallest predecessor-closed set. The diagonal of $N$ is zero since toggling one diagonal entry of $P$ preserves invertibility, by cofactor expansion over the binary field. Thus the digraph is acyclic.

## Deletion formula

For $S\subseteq I$, complementary rank gives
$$
 \lambda_{H-S}(X,Y)=k-|S|+
 \min_{B\subseteq I\setminus S}\operatorname{rk}N[S\cup B,I\setminus B].
$$
A zero block means that every immediate predecessor by an arc of a point in $S\cup B$ belongs to $B$, hence so does every strict predecessor. This forces $S$ to be an antichain. Conversely take all strict predecessors of an antichain as $B$.

For a chain $S$ follow a directed path through its elements in order. In each gap between successive elements use the first arc along the gap whose head lies in $S\cup B$. Its tail lies outside $B$. The heads and tails so obtained give a triangular submatrix of order $|S|-1$ with ones on the diagonal. Indeed a later tail cannot point back to an earlier head, even in case of equality since loops are absent. The formula gives a loss of at most one. Every nonempty deletion costs at least one by minimality, and a nonchain contains an incomparable pair already costing two. This proves both equivalences.

## Restoring a balanced minimal linkage

Let $S$ be a maximal nonempty chain. Each remaining internal point is incomparable to some point of $S$, so deleting it as well leaves separation rank at most $k-2$. Consecutive points on $S$ are covers, necessarily arcs. Thus $N[S,S]$ has rank $|S|-1$ by strict triangularity and the cover entries. With $J=I\setminus S$, complementary rank gives
$$
 \operatorname{rk}P[X\cup J,Y\cup J]=|J|+k-1 .
$$
A maximum nonsingular minor must use both copies of every $v\in J$. Otherwise deleting both copies would cost at most one rank. But the mixed rank after that deletion is at most $|J|-1+k-2$, by deleting one row or column per remaining internal point according to a minimizing cut. Hence the minor uses exactly $k-1$ terminals on each side. On the induced graph retaining these terminals and $J$, the same cut bound gives full separation rank. Removing any $v\in J$ still costs at least one, by restricting a witnessing cut from the larger graph. This proves minimality. When $I$ is empty and $k>0$, just take a nonsingular minor of size $k-1$ on the terminals. $\square$
