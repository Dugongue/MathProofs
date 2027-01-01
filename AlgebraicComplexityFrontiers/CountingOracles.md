# Counting on bits with nested permanent gates

This strengthens the [answer to the counting question](CountingProjections.md) to the circuit model of [Grochow, Questions 5.2 and 5.6](https://arxiv.org/pdf/1510.08417#page=9). Unlike the [formal polynomial argument](PermanentOracles.md), it allows monomials to repeat variables without recording their powers in the output.

**Theorem.** Let a monotone real circuit with nonnegative constants, binary sums and products and arbitrary permanent gates agree on bit inputs with the perfect matching polynomial on $2n$ vertices or the directed Hamiltonian cycle polynomial on $n$ vertices. With $s$ nodes and permanent orders $m_g$,

$$
s+\sum_g m_g^3\ge 2^{\Omega(n)}.
$$

The same conclusion holds for any positive weights on the target monomials. Section 5 extends the conclusion to directed cuts. More generally we bound the extension complexity of the convex hull of the squarefree support vectors whenever the variables are covered by sets of alternatives and every output monomial uses exactly one **distinct** alternative from each set.

The difficulty is that a subcircuit can offer only two alternatives even when the output offers many. A two-color choice can fail to be affine on ordinary matching vectors. We first enlarge those vectors in a way that works simultaneously for every coloring.

## 1. A common lift for all colorings

Let $G$ be a bipartite multigraph of part size $m\ge1$ with a perfect matching, all of whose $E$ edges occur in perfect matchings. There is a vector $\phi(M)$ for each perfect matching, including its incidence vector, with these properties.

* The convex hull of the vectors has a bounded extended formulation with $O(mE)$ inequalities.
* For **any** system of allowed marks and distributions as in the [coloring lemma](CountingProjections.md), requiring exactly one distinct nonblank color per marked matching but imposing **no lower bound** on the total number of colors, the probability vector of that color is affine in $\phi(M)$.

For one color this is constant. For disconnected graphs with at least two possible colors, all active edges must again lie in just one component. Take products of the lifts of the components. For a connected graph use the tight-cut decomposition proved in the coloring lemma whenever two disjoint edges fail to extend. Include both side vectors in $\phi$ and equate the marginal incidence coordinates of the crossing edges. The result projects exactly to the convex hull of paired vectors. Indeed a convex combination on each side gives the same distribution of the unique crossing edge. Condition on that edge and independently couple the two conditional distributions to realize a distribution on original matchings. The affine reassembly by equation (1) of the coloring lemma works verbatim, since it uses the same possible colors on the two smaller graphs and allows arbitrary distributions. All these choices of decomposition are made before any marks are given.

Both contracted graphs are connected, being contractions of a connected graph. Their part sizes are at least two and their sizes minus one sum to the old size minus one. Thus there are $O(m)$ leaves including any original isolated components of part size one. No leaf has more than $E$ edges. It remains to spend $O(E)$ inequalities at each leaf.

## 2. The exceptional squares

At a connected leaf any two disjoint edges extend. Collapse parallel copies temporarily. For part size at most three, include the indicators of the at most six possible underlying matchings. Their convex hull is a simplex. To restore parallel copies use nonnegative coordinates summing to the corresponding underlying edge marginal. This is exact since one can sample copies conditionally on each selected edge. The same restoration works below.

For at least three colors the ordinary incidence vector already suffices. For two colors the star and multicolored parallel class arguments of the coloring lemma still apply. Otherwise each active class has a unique nonblank color, red or blue. If just one class has a given color, its selection exactly detects that outcome. Indeed it excludes all classes of the other color, and a nonblank outcome is required. If two classes of one color share an endpoint, every class of the opposite color must contain this endpoint. If there are at least two of the latter, all active classes form a star.

The only remaining case has two disjoint red classes and two disjoint blue ones. Every blue class must meet both red classes, so these are precisely the four positions of a square, with like colors opposite. No further active class is possible. Every matching hits this square. The red indicator is the sum of its two red position indicators **minus the indicator that both are used**. This works even with optional blanks, as at least one nonblank mark is compulsory. Hence we only need the two indicators for double use on each such square, ignoring parallel copies. For part size at most three we already have them.

Assume now $m\ge4$ at the leaf. For a nonempty set $U$ of at most $m-2$ rows its neighborhood has size at least $|U|+2$. Indeed equality with $|U|$ is ruled out by connectedness and allowedness of all edges. If the size is $|U|+1$, every matching uses exactly one edge from outside $U$ into its neighborhood. Those crossing edges must meet pairwise by extendability, so form a star. If centered at an outside row, that row always crosses and has no other allowed edges, disconnecting the graph. If centered at an inside column, that column always receives a crossing edge, contradicting its membership in the neighborhood. The transposed assertion holds too. In particular every vertex has at least three distinct neighbors.

Delete the four positions of a square hit by every matching. Hall's theorem gives a deficient row set. Its neighborhood lost at most two columns, so the set has size at least $m-1$. It cannot be all rows by the minimum degree. Hence its size is $m-1$, and it lost exactly the two square columns, since originally it saw every column. Each square column therefore has as neighbors precisely the two square rows and the omitted row. By transposition the two square rows also have identical neighborhoods of size three.

Distinct such squares are vertex disjoint. If two share a row, their column pairs lie in the same three neighbors and intersect. Differing row pairs would give three rows with identical neighborhoods of size three. This is impossible in a connected graph with all edges allowed and $m>3$, since a proper balanced neighborhood forbids all crossing edges. Differing column pairs are ruled out symmetrically. The same argument applies starting with a common column.

## 3. Representing all the double uses together

For each of these disjoint squares merge its rows into one row and its columns into one column. Retain a single internal edge and collapse duplicate external edges, whose endpoint choices will be restored by the local patterns. There is just one external neighbor of the row pair and just one external neighbor of the column pair. Neither external neighbor belongs to another square. For instance, a column outside the square adjacent to the two rows would have those rows and both rows of its own disjoint square as neighbors, exceeding three.

A perfect matching has just two possible states on the square.

* It uses both rows and columns internally, choosing one of two diagonals.
* It uses one row and one column externally, choosing which of each in four ways. The remaining internal position is forced.

Indeed no two rows can both match externally to their single external neighbor, and the two external counts must agree. These states correspond respectively to using and avoiding the merged internal edge. Conversely a matching of the merged graph can be expanded by making the local choices independently, since the external endpoints have already been determined.

Use the bipartite matching formulation on the merged graph. At each square add six nonnegative pattern variables with the two diagonal variables summing to the internal edge marginal and the other four summing to one minus it. Recover position incidences by summing the appropriate pattern variables, and take the first two variables as the double-use flags. Conditional sampling as above proves exactness. This costs $O(E)$ inequalities, even after restoring the original parallel copies. Together with the decomposition this proves the common lift assertion.

## 4. From local choices to global presence

Ignore coefficients and prune zero gates and unused branches, as in the [port formulation](PermanentOracles.md). Retain only ports used by some surviving term, so every remaining occurrence can be extended to an output expansion tree. The support of an addition gate in its ports specifies a choice of one child, a product uses both, and a permanent chooses a matching on its surviving positions. Each tree yields a monomial. Denote its squarefree exponent vector by its presence vector.

Give each local choice a feature vector containing its port incidences. Use ordinary incidences for addition and product and the common lift for a permanent gate. Take the scaled local formulations and incoming mass equations of the port formulation, scaling **all** features by the node mass. Since $E\le m_g^2$ for a permanent on distinct ports, the total number of inequalities is $O(s+\sum_g m_g^3)$. The resulting polytope projects exactly onto the convex hull of the node counts and feature sums of trees. Indeed each tree adds its features over occurrences. Conversely use a convex decomposition of the normalized feature vector at each positive-mass node to sample a local choice at each visit. This realizes the prescribed sums in expectation by the same incoming count induction.

Fix one set of alternatives. In a tree give its variables their distinct colors, leaving all other leaves blank. Every full tree sees exactly one distinct color. For a node $v$ let $C_v$ be the set of colors possible somewhere in its expansions. No expansion can contain two distinct colors, since it could be placed in a full tree. If $|C_v|\ge2$, **every** expansion of $v$ must contain a color. Indeed fix a full tree context with one hole at $v$. Everything outside the hole must be blank, since a color there would conflict with one possible filling. A blank filling would then violate the output condition.

For each node choose a reference vector $r_v$, zero for an empty palette and a unit vector for one possible color otherwise. At a node $v$ with $|C_v|\ge2$, label each input port by the reference color of its child, or blank for zero. Every allowed local choice has exactly one distinct nonblank reference color. This follows by filling the selected ports independently with expansions realizing their references. Write $L_v$ for its unit vector as a function of the local choice. This is affine on local features by the common lift for permanents, by direct selection for addition, and by constancy for product.

For an occurrence of such a node, let $h_v$ be the unit vector of its actual expansion color. We have
$$
h_v-r_v=L_v-r_v+
\sum_{\substack{\text{selected child occurrences }w\\ |C_w|\ge2}}(h_w-r_w).
$$
If any selected child has at least two possible colors then all other selected children have empty palettes by independent filling, and the equation just substitutes that child's actual color. Otherwise every nonblank child outcome agrees with the unique reference color of the choice, and there is at least one such outcome. This proves the identity even if some children can be blank.

Assume the output palette has at least two colors, the other case being constant. Every ancestor of a node with at least two colors also has at least two. Thus summing over all such occurrences telescopes. The output color vector equals the output reference plus the sum of $L_v-r_v$ over those occurrences. An affine function summed over occurrences is linear in the feature sum and the occurrence count. Consequently every presence coordinate is affine on the **same** polytope, independent of the set of alternatives. For variables belonging to several sets keep one formula each.

Taking convex hulls proves the asserted extension bound for presence vectors. Exact agreement on bits with the stated counting targets gives precisely their squarefree supports by uniqueness of multilinear representation and positivity. The sets of alternatives are the incident edges at each vertex for perfect matchings and the outgoing arcs at each vertex for directed tours. The [exponential extension bounds of Rothvoß](https://arxiv.org/abs/1311.2369) give the theorem, forgetting tour directions as before. No step passes from Boolean existence alone to a statement about all expansion trees.

## 5. Counting directed cuts

**Corollary.** The same exponential conclusion holds for counting the directed cut polynomial
$$
\sum_{A\subseteq[n]}\prod_{i\in A,\ j\notin A} x_{ij}^{q-1}
$$
on bits for any integer $q\ge2$, with distinct variables for opposite arcs. Positive weights are allowed here too.

For this application one can color several different labels the same color. The argument of §4 recovers the indicator of each color whenever every tree sees exactly one distinct nonblank color under the given coloring. In particular one can recover a variable's presence if its absence is always witnessed by some label in a fixed list and no witness can occur with the variable. Give just that variable color red and all its witnesses blue.

Fix distinct vertices $a,b$. Keep exactly the monomials containing $x_{ab}$, allowing changes in positive coefficients. This costs only polynomial growth in the circuit measure. Indeed retain every old gate and also form a marked version of each whose support consists exactly of its monomials containing this variable. Mark the corresponding variable leaf by itself and all other leaves by zero. A sum adds the marked children, and a product sums the two products with one factor marked at a time. For a permanent of order $m$ with input polynomials $f_{ij}$ take
$$
\sum_{i,j} f_{ij}^{\rm marked}\operatorname{per}(f_{\widehat i,\widehat j}),
$$
using the original matrix with row $i$ and column $j$ deleted in the minor, and empty permanent one. Every retained term has at least one witnessing position, and repeated counting does not affect support. Sharing the old gates gives total measure $O(s+\sum_g m_g^5)$ for the enlarged circuit.

By the squarefree support argument the remaining trees realize precisely the cuts with $a\in A$, $b\notin A$. For $i,j$ distinct and outside $\{a,b\}$, absence of $ij$ is equivalent to presence of at least one of $ai,jb$. Indeed $i\notin A$ or $j\in A$ is exactly the failure of $ij$ to cross in the prescribed direction. Both witnesses can occur together, so it matters that they receive the same color. Applying §4 simultaneously recovers all the directed incidences on the remaining vertices. Their convex hull projects onto the full undirected cut polytope on $n-2$ vertices by adding opposite directions, since membership of every remaining vertex is free. The [cut polytope lower bound](https://arxiv.org/abs/1111.0837) yields
$$
s+\sum_g m_g^5\ \ge\ 2^{\Omega(n)}.
$$
This also forces $s+\sum_g m_g^3\ge 2^{\Omega(n)}$, since the former expression is at most the square of the latter.
