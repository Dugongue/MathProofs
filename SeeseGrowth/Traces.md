# External functions on local traces

Here a supplied relation is given by fixed ordinary MSO formulas with unary advice and bounded copying. The sets used to read a trace must be supplied. The rule applied to each trace can be different and completely arbitrary.

**Theorem.** Suppose a host supplies sets $P_i$ indexed by individual names of a sort $I$ and a bit matrix $D(x,m)$ on the ground set of those sets and a marker sort. Let each point belong to at most a fixed $d$ of the sets. On displays with arbitrarily many indices suppose there are markers $m_{jk}$ for all unordered pairs and external functions $f_i$ such that
$$
 f_i(D[P_i,m_{jk}])=[i\in\{j,k\}].
$$
Then the host transduces every finite graph by ordinary MSO, and has the [sharp Busy Beaver growth](Tower.md). The same conclusion holds for a complete bipartite array of pairs with both dimensions arbitrarily large when the sets are disjoint.

## A common-column bound

Assume nonuniversality. For disjoint supplied parts there is a constant $s$ such that no $s$ parts distinguish the same $s$ columns, meaning that within each part all $s$ traces are pairwise different. We recall [the common-column argument](../SeeseCovers/Blocks.md).

Otherwise start with any prescribed number of disjoint parts and sufficiently many such columns in some external order. In one part choose for each pair of columns a row distinguishing them. By finite pair Ramsey thin the columns to make the two endpoint bits constant and different. By triple Ramsey make the bit of this row at a column strictly to the left constant, and likewise strictly to the right. Repeat for all prescribed parts, choosing the initial size by composing the finite bounds backwards. Keep arbitrarily many parts with the same four bits.

Use disjoint successive column pairs. If the exterior bits agree, retain the endpoint with different bit from each pair. In each part the witnessing rows now detect singletons on these targets, after a possible bit reversal. Marking arbitrary such rows independently in disjoint parts gives arbitrary bipartite incidence. If the exterior bits differ, retain the endpoint with the right bit. The witnesses now detect suffixes starting at the successive retained targets, after a possible bit reversal. Use one extra part with all its witnesses marked to order the targets by strict inclusion of their sets of positive marked rows. In the other parts mark any chosen witnesses and recover the first positive target for each. Again this gives arbitrary incidence. The formulas need only a fixed bit choice by passing to an unbounded subsequence. Reading a graph from its vertex-edge incidence structure gives universality, a contradiction.

## Making the rule unnecessary

First suppose the parts disjoint. Split indices into two arbitrarily large ordered lists $A,B$ and keep the markers with one endpoint on each side. The orders are external. Work with equality of two traces within a part, a single bit of information.

By finite product Ramsey thin both lists to arbitrarily large lengths so the truth of
$$
 D[P_i,m_{jk}]=D[P_i,m_{j'k'}],\qquad j,j'\in A,\quad k,k'\in B
$$
depends only on the order and equality pattern on each side, including $i$ on its own side. Indeed color each pair of triples, one triple per side, by the entire finite table on those entries. Fix sufficiently many elements on the first side for triple Ramsey. Thin the second side by triple Ramsey for the vector of tables indexed by first-side triples. Then thin the first side for the common tables. Reserve two larger elements on both sides to pad smaller patterns consistently.

For $i\in A$, on the region $j<i$ all the traces in $P_i$ are equal. First, if varying $k$ at a fixed $j$ gave different traces, homogeneity would give $s$ parts to the right of one $j$ distinguishing the same $s$ choices of $k$. Next, if varying $j$ with $k$ fixed gave different traces, take $s$ choices of $j$ left of $s$ parts, again impossible. Varying one coordinate at a time proves the assertion. The same proof works for $j>i$ and on the other shore by interchanging the roles of the lists. Thus there are at most two nonincident traces for each part.

Record those two traces by two unary marks, taking their unions across the disjoint parts. Duplicate the single trace if only one occurs. Every incident trace differs from both, since $f_i$ sends it to a different value. Hence testing disagreement with both marked words identifies incidence, without computing $f_i$. Marking arbitrary pair witnesses gives all bipartite graphs. This contradiction proves the disjoint version.

## Bounded multiplicity

For general pair displays join two indices whenever their sets meet. If arbitrarily large cliques occur, choose for each pair in an $n$-clique a point in their intersection. It lies in at most $d-2$ other sets. Retain indices independently with probability $p=n^{-2/3}$ and delete one retained index per surviving triple consisting of a pair and one such additional index. Expected survivors are at least
$$
 np-\binom n2(d-2)p^3,
$$
unbounded. Each remaining pair now has a point lying in exactly its two sets among the retained indices. Marking any collection of those points gives arbitrary graphs. Otherwise clique size is bounded, and Ramsey gives arbitrarily large independent sets. Restrict to them by a mark and use the disjoint case.

## Application to hidden inverse responses

Take the pair-chord display and site matrices of [the pivot calculation](Pivots.md). Suppose the exact inverse responses satisfy
$$
 X_i=p_i+\sum_{h=1}^r \alpha_{ih}z_h,\qquad
 \operatorname{supp}(p_i)\subseteq P_i
$$
where the sets $P_i$ are supplied with bounded point multiplicity, the $z_h$ are arbitrary common vectors, and $r$ is fixed. No description of the $p_i$ or $z_h$ is required. Then the host is universal if the number of terminals is unbounded.

Indeed the second coordinate of $M(X_i,AX_i)$ at a marker $m$ equals
$$
 B_{mi}=\sum_x X_i(x)D(x,m),\qquad
 D(x,m)=c_m[x=m]+d_m A(m,x).
$$
The bit matrix is supplied. Color each pair by the $r$ bits $z_h^\top D[\cdot,m]$. Ramsey gives arbitrarily large subsets with one color. On that subset the correction is constant per terminal, so the output is an external function of its trace as in the theorem. In particular arbitrary common reference responses may be subtracted before asking for small overlap. One source of supplied parts is [recovery of connected parts](../SeeseTensors/Connected.md) under its stated transversal biclique exclusion on a nonuniversal host.

This argument does not assert that a disjoint external grouping can always be marked. For an example take one marker per pair and two distinct private rows for that marker, each adjacent only to it. Put one private row in the part of each endpoint. The disjoint parts read incidence by nonemptiness, while the underlying graphs are disjoint unions of paths on three vertices. These have decidable common MSO theory by the disjoint sum argument in [the saturation lemma](Sums.md) and cannot be universal.
