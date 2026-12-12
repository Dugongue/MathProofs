# Four symmetric rate matrices can execute a finite program

The [continuous clock](../TensorMethodsR14/Geometry.md) used one generator per directed edge. Four suffice for any finite directed graph whose underlying graph is simple and of maximum degree three, with one orientation and one unimodular integral data update per edge. The clock remains exact under [measurable convex mixing](../TensorMethodsR15/Geometry.md). Applied to the two-branch program, this gives undecidability with four fixed symmetric rational Markov rate matrices and arbitrary positive real dwell times.

## Assigning four colors

Replace each edge by a directed path of six edges, carrying its update on the first and identity elsewhere. Assign the incident ends at each original vertex distinct colors from $1,2,3$. For endpoint colors $a,b$, color that path in order by

$$a,\ 4,\ x,\ y,\ 4,\ b,$$

where $x,y\in\{1,2,3\}$, $x\ne a$, $y\ne b$ and $x\ne y$. There are always choices. Edges up to distance two in the line graph have different colors. Within a path this follows from the list, and at a junction only first edges and a second against a first must be compared. Thus each color class is an [induced matching](https://www.sciencedirect.com/science/article/pii/S0012365X18302875). In particular two endpoints of one edge cannot both belong to the endpoint set of another color.

Three colors cannot work for this particular induced-matching method at an edge joining vertices of degrees three and two. The edge and the other three incident edges must all receive different colors. This is a limitation of the method, not an impossibility theorem for three rate matrices.

## Parallel data maps

As in the [moment construction](../TensorMethodsR14/Geometry.md), assign integral embeddings $W_i$ at all vertices with $W_i^\top W_i=pI$, $W_i^\top W_j=G_{ij}^{-1}$ on a directed edge, and zero blocks on nonadjacent distinct vertices. Choose $p$ sufficiently large. For one color concatenate the matrices $W_i$ at its tails to form $X$ and the corresponding $W_jG_{ij}$ at its heads to form $Z$ in the same order. The induced matching property gives

$$X^\top X=pI,\qquad X^\top Z=I,\qquad Z^\top Z=\bigoplus_{i\to j}pG_{ij}^\top G_{ij}.$$

These are exactly the three required moments. The rational symmetric generator for this color sends each $W_i$ to $W_jG_{ij}$ at time $\log 2$. A missing color, if any, needs no data action.

## Parallel clocks

Use independent integral markers $v_i$ having Gram diagonal $65$, entries $16$ on adjacent vertices and zero otherwise. The matrix is positive definite by strict diagonal dominance. For example give each edge sixteen private rows with ones at its ends, then add private unit rows to reach the diagonal. This choice makes the endpoint planes within each color orthogonal.

For edge $e=(i,j)$ put $w_e=8v_j-v_i$ and $M_e=6 w_e w_e^\top/63^2$. For color $c$ use $M_c=\sum_{e\in c}M_e$, and let $P_c$ project off the span of all its endpoint markers. Average the pairs $(M_c,P_c)$ with the measurable control to obtain $(M,P)$. Use

$$Y'=MY+YM+zP,\qquad z'=\operatorname{tr}(PY).$$

As before start at $(v_0v_0^\top,0)$ and require $z=0$ and return to the starting line. Positivity forces $Y=vv^\top$, $v'=Mv$, and the current vector lies in the span of each positive-weight color almost everywhere. The orthogonal plane decomposition gives the following flows on each edge when its color is pure. With $r=(e^{6t}-1)/63$,

$$v_i\longmapsto v_i+r w_e,\qquad v_j\longmapsto v_j+8r w_e.$$

This follows from $\|w_e\|^2=63^2$, $w_e^\top v_i=63$ and $w_e^\top v_j=504$. The first flow reaches $8v_j$ at $t=\log 2$. The second never returns to an endpoint at positive time.

## Why parallelism cannot change a legal trajectory

The span of all markers is invariant. Use its unique coefficient coordinates. Suppose that at time $t_0$ the vector is a nonzero multiple of $v_i$. In a sufficiently short right neighborhood its coefficient there stays nonzero. Only colors incident to $i$ can be active. For each neighbor $j$ let $c$ be the color of edge $ij$. No other color incident to $i$ contains $j$, by induced matching. Therefore the coefficient at $j$ must vanish almost everywhere that another incident color is active. Its derivative is zero almost everywhere on this zero set by absolute continuity.

On times when $c$ is pure, the derivative of this coefficient has a fixed strict sign sufficiently near $t_0$. Indeed $M_c$ at the starting marker has nonzero $j$ coefficient by the displayed formulas, and the vector field is continuous. On a positive-measure set with a mixture of two incident colors this argument requires one further check. At almost every such time all neighbor coefficients vanish and have zero derivative. For the coefficient at $j$, other active colors have range in spans excluding $j$. Its derivative would therefore be the positive weight of $c$ times the nonzero $j$ coefficient of $M_cv$ whenever $c$ participates. This is impossible. Thus only pure colors occur almost everywhere near $t_0$.

For each incident color the corresponding neighbor coefficient is now monotone on this short interval, moving strictly on the set of times that color occurs. Once it becomes nonzero, only that color remains possible. Two distinct colors cannot both occur on sets of positive measure, since their neighbor coefficients would both be nonzero near the end of the interval. Hence a single pure edge starts, even without a first switch time assumption.

As soon as both endpoint coefficients are nonzero, only that color is possible. The formula therefore continues until the next vertex line or the terminal time. A wrong-way departure never returns. Every successful passage is forward and lasts $\log 2$. Induction gives a finite legal walk for any hit, and all such walks can be realized. The data test and the symmetric Markov embedding are unchanged from the [five-letter proof](../TensorMethodsR14/Geometry.md).

**Consequence.** The four maps also give a one-parameter polynomial family of degree at most six by squared Lagrange interpolation on four nodes and the bounded speed change of the [measurable-control proof](../TensorMethodsR15/Geometry.md). The exact distinction between measurable and continuous scalar control persists. The graph coloring is elementary. Priority of its application to these clocks is unverified.
