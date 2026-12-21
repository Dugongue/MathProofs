# Capacity gains below the two-to-one order ratio

This answers the order question in Chapter 24 of [Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*](https://hexagonmath.org/pdf/2612.02558v1) for prescribed nonzero real algebraic excess. The order-to-independence ratio can be as close to one as any fixed constant allows. The graph and its complement can both have linearly many common neighbors for every pair of vertices. Thus no complete join or disconnected component is required in the final graph.

**Theorem.** Fix a real algebraic number $\Delta>0$ and $0<\epsilon<1$. For all sufficiently large integers $R$ there is a graph $X$ of order $N\le(1+\epsilon)R$ with an independent set $I$ of size $R$ such that

$$
\alpha(X)=R,\qquad \Theta(X)=R+\Delta.
$$

There are constants $a,b,c>0$ depending only on $\Delta,\epsilon$ with the following properties.

* For every $1\le j\le aR/\Delta$, every code in $X^j$ containing any word outside $I^j$ has size at most $R^j-bR$.
* Every pair of vertices has at least $cR$ common neighbors and at least $cR$ common nonneighbors distinct from the pair.

In particular both the graph and its complement have diameter two and stay connected after deleting fewer than $cR$ vertices. The constants are allowed to deteriorate as $\epsilon$ decreases.

## A padding operation preserving every power

Start with any graph $J$ containing a distinguished independent set $I_0$ and a vertex $v$ outside $I_0$. Take the disjoint union of $J$ and a set $S$ of $t$ isolated vertices. Split $S$ as evenly as possible into seven groups indexed by the points of the Fano plane. Use the seven nonzero vectors of $\mathbb F_2^3$ as points and the triples $\{x,y,x+y\}$ for distinct points as lines. Two distinct lines meet in one point, each point belongs to three lines, and some line avoids any given two points.

Add a clique of $u$ vertices split evenly up to rounding into seven groups indexed by the lines. Each new vertex is adjacent to every vertex of $J$ and to exactly the groups of $S$ whose points lie off its line. Call the resulting graph $X$.

Replacing each new vertex by $v$ and leaving old vertices fixed preserves every distinction. Indeed the only nonneighbors of a new vertex are in $S$, all nonadjacent to $v$. The map fixes the induced old graph and sends every symbol outside $I=I_0\cup S$ outside $I$. Coordinatewise it is injective on any code. Thus all power independence numbers are exactly those of the old graph, and all upper bounds on codes containing outside words persist.

Any two vertices have a common neighboring line group by choosing a line avoiding any points of $S$ represented in the pair. For common nonneighbors choose a point group on both lines represented in the pair, or on the only such line, or any point group when there are no line vertices. Removing the pair itself costs at most two vertices. Both common-neighborhood counts are at least $\lfloor\min(t,u)/7\rfloor-2$.

## Parameters

The companion proof *Sharp edge counts for prescribed Shannon-capacity losses*, Sections 2–6, constructs for every integer $L\ge1$ a graph $J$ before the final two padding steps. Use the constant table with value $\Delta$. The graph has an independent set $I_0$ of size $r$, capacity $r+\Delta$, order at most $CL$ and a deficit of at least $b_0L$ for every code containing an outside word at lengths through $L$. Here $C,b_0>0$ depend only on $\Delta$. This is the graph denoted $J_D$ there. In particular an outside vertex exists.

Increase $C$ if needed so $C\ge1$. Take $L=\lfloor\epsilon R/(4C)\rfloor$, $t=R-r$ and $u=\lfloor\epsilon R/2\rfloor$. Then $t\ge3R/4$ and $|V(X)|\le R+CL+u\le(1+\epsilon)R$. The disjoint union preceding the clique addition has capacity $r+\Delta+t$ by the binomial expansion of powers. At each length its code splits by the placements and identities of the isolated letters. The maximum sizes in the parts sum to $R^j$, and any part with an outside word loses at least $b_0L$. The replacement map transfers both conclusions. For large $R$ one can take $a=\epsilon\Delta/(8C)$, $b=b_0\epsilon/(8C)$ and $c=\epsilon/30$.
