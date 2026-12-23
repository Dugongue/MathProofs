# Recovering exceptional comparisons in a bipartite table

All structures and lists are finite. Transductions use ordinary vertex-set MSO, bounded copying and unary parameters. A host is nonuniversal if it cannot transduce every finite simple graph. The orders in the hypotheses may be completely external.

## A prefix selection lemma

Let $X,Y$ be disjoint sorts, and for $x\in X$ let $A_x\subseteq Y$ be given by a binary relation. Suppose there is a strict total order on $X\cup Y$ with
$$
 |\{y\in A_x:x<y\}|\le a,\qquad
 |\{x\in X:y<x,\ y\notin A_x\}|\le b
$$
for each $x,y$ respectively. Thus there are few extra positives per row beyond its prefix and few holes per **column** in its expected suffix. The number of holes in one row may be unbounded.

**Lemma.** Fixed MSO formulas with unary advice can simultaneously give bounded-size lists $C_x\subseteq Y$ containing every positive later than $x$. The bounds and formulas depend only on $a,b$. If the instance is transduced from a nonuniversal host then every desired subset of those exceptional positives can be specified simultaneously, with additional unary advice.

The second assertion follows from the first. With correct advice the relation of candidates has bounded degree on the $X$ side. Hence by the [sparse graph lemma](../SeeseOverlap/Foundations.md) its incidences may be flagged arbitrarily. We now prove the first assertion.

### Building ordered samples

Fix $r=b+1$. At the start wait for the first point of $Y$, then the first point of $X$ after that point. This row is the first anchor. Repeat after the anchor to obtain the next anchor, and continue. Use an anchor only if at least $r$ rows remain including it. Thus, after the last retained anchor (or from the start if none are retained), the rows before the first subsequent column are followed by fewer than $r$ further rows. In particular between one retained anchor and the next, every row strictly between them precedes every column strictly between them.

For anchor $s$ take its sample to be $s$ and the next $r-1$ rows in order, ignoring intervening columns. Choose one marker column from the interval after the previous anchor and before $s$, or before $s$ for the first anchor. The marker appears in at least one sample row because $r>b$.

First color the anchors cyclically with $r$ colors. Samples of one color are disjoint, and the marker of a later anchor of that color is after every sample row of the earlier anchor. Within a color join anchors if a sample row of one gives the wrong bit at the marker of the other. Charge each conflict to the earlier endpoint of a witnessing wrong comparison, meaning its sample's anchor or its marker's anchor as appropriate. Each anchor is charged at most $ra+b$ conflicts. Thus every induced subgraph has average degree at most $2(ra+b)$, and a bounded proper refinement of the coloring exists.

For each final color mark its sample rows, its markers, and those of its sample rows positive at their own marker. Among the latter rows, equality of traces on this color's markers recovers the samples restricted to positive rows. Each such trace is precisely the prefix through its own marker, so strict inclusion orders these classes and every sample contributes a nonempty class. A sample row negative on its own marker sees exactly the preceding prefix. Assign it to the first class with a strictly larger trace. Thus the whole sample and the order of the samples of each color are accessible by formulas with one positive row as representative. Overlap between samples of different colors is harmless.

Let $B_s$ be the union of the $A_x$ of all sample rows of $s$. It contains every column before $s$ since $r>b$. Consider a row $x$ at or after $s$. If $y\in B_s$ is positive at $x$ and after $x$, then either $y$ is after the entire sample, accounting for at most $ra$ possibilities, or $x$ is itself one of the sample rows, accounting for at most another $ra$ possibilities over all such $x$. Thus
$$
 E_s=\{y\in B_s \mid \exists x\ge s,\ x<y,\ y\in A_x\}
$$
has size at most $2ra$. This definition uses the external order and will only guide the choice of advice.

### Retaining exceptional columns

Work separately within each color. Replace $B_s$ by $D_s=\bigcap_{u\ge s}B_u$ over later or equal samples of that color. These sets are definable and increasing, and still contain every column before $s$. For any column $y$ consider the samples $s$ where $y\in D_s\cap E_s$. This set of samples is an interval, possibly empty. Indeed once membership in $D_s$ holds it persists, and the existence of a witness $x\ge s$ with $x<y$ and $y\in A_x$ is an initial segment condition. The beginning of each nonempty interval is the first sample with $y\in D_s$.

The intervals overlap at most $2ra$ times. Color the nonempty ones properly with $2ra$ colors by processing left endpoints in order and avoiding all active colors, storing the result on the columns. Leave empty intervals unmarked. At any sample and for each interval color take the marked column whose beginning is latest among beginnings at or before the sample. This is definable because beginnings are the first memberships in $D_s$. No two intervals of the same color start together. This list $L_s$ of at most $2ra$ columns retains every member of $D_s\cap E_s$, since no later interval of its color could have begun during its lifetime.

For a row $x$ include all its positives as candidates if it has at most $a$ of them. For each sample color take its first sample $s$ satisfying $|A_x\setminus D_s|\le a$, if one exists, and include $(A_x\setminus D_s)\cup L_s$. Finally there are fewer than $r$ exceptional tail rows after the first column following the last retained anchor. For each such row mark it and its at most $a$ later positives directly with separate unary flags, and include them in its list. Use the same tail convention from the start if there are no retained anchors.

This works because before the first column a row has only later positives. For every other row outside the exceptional tail, there is a last retained anchor $u$ at or before it, and no column strictly between $u$ and the row. Thus $D_u$ contains all earlier columns of this row. For that color the chosen sample $s$ is at or before $u$, so for every later positive $y$ either $y\notin D_s$ or $y\in D_s\cap E_s$ witnessed by $x$. The claimed bound and containment follow.

## Robust bipartite orientations

Consider an orientation of a complete bipartite graph supplied by an MSO transduction from a nonuniversal host. Suppose some external order has at most $k$ incoming arcs from later vertices at each vertex. Apply the lemma with $A_x$ the incoming neighbors, $a=b=k$. Indeed a hole at $y<x$ means $x\to y$, one of the exceptional arcs charged to $y$. Apply also with sides exchanged. Thus all exceptional arcs can simultaneously be selected by unary advice. Reversing them gives an acyclic orientation, whose directed encoding has bounded clique-width by the [orientation theorem](../SeeseElimination/Orientation.md). The exceptional arcs themselves have bounded outdegree when directed from earlier to later and therefore admit the [one-direction operator test](../SeeseOneSided/Operators.md). More explicitly the bipartite encoding of these arcs on tagged endpoint copies excludes a fixed biclique by bounded degree on the source side, so has bounded clique-width by the sparse graph lemma. The two directed encodings and copy matching together have bounded clique-width by [joint interpretation](../SeeseOneSided/Covers.md). Reversing the marked arcs recovers the original orientation.

The prefix selection proof also applies simultaneously to any definable family of tables where each point occurs in boundedly many tables with available table names. To separate advice at a point, color intersecting tables differently by the [bounded multiplicity coloring argument](../SeeseOverlap/Foundations.md), using the table names as columns and the original points as rows. Unary flags for each color can then be superimposed. If needed, realize a dedicated occurrence of each point per color before applying the exceptional-incidence selection.
