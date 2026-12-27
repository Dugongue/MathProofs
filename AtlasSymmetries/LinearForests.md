# Linear arboricity at odd degree by simultaneous path extensions

**Theorem.** Let $d\ge5$ be odd. Every finite simple graph of maximum degree at most $d$ and girth at least $3d-1$ decomposes into $(d+1)/2$ linear forests, allowing empty parts. If the graph is $d$-regular with a perfect matching, girth $3d-3$ suffices, and any specified perfect matching can be kept together in one part.

In particular, at maximum degree seven the first statement applies from girth twenty, including graphs with no perfect matching. At maximum degree exactly $d$ the bound is sharp since a linear forest has maximum degree two.

[Alon](https://www.tau.ac.il/~nogaa/PDFS/Publications/The%20linear%20arboricity%20of%20graphs.pdf) treated the odd regular case with a perfect matching and girth at least $100d$. [Mishra](https://arxiv.org/abs/2512.11240) treats even regular degree with girth at least the degree. The recent preprint of [Chen, Folz and Shan](https://arxiv.org/abs/2612.40224) proves the conjectured bound for sufficiently large maximum degree without a girth condition. The result here targets odd degrees with an explicit girth condition and leaves the unrestricted conjecture open.

The main issue is joint compatibility. Choosing one edge from each cycle to add to a fixed path forest can fail even when all pairs of choices are compatible. We retain all such obstructions in a simplicial complex and prove a homology bound for each restriction. This is an elementary use of the principle of retaining classes under comparison, as in [OpenAI, *Synthetic arithmetic cohomology II*](https://github.com/openai/math/blob/main/history.md#december-25-2026). The argument uses ordinary augmented chains over $\mathbb F_2$.

## A transversal lemma

Let $P$ be a disjoint union of nontrivial paths. Let $E$ be a simple set of additional edges joining endpoints of distinct paths. Assume at most $D\ge1$ additional edges meet any endpoint. Let $K(P,E)$ consist of all $S\subseteq E$ such that $P\cup S$ is a linear forest.

**Lemma.** If $E$ is partitioned into classes of size at least $3D$, there is a face containing exactly one edge from each class.

We prove the stronger homological estimate

$$
 |E|>3D(j+1)\quad\Longrightarrow\quad
 \widetilde H_j(K(P,E);\mathbb F_2)=0
 \qquad(j\ge -1).
 \tag{1}
$$

For a face $S$ of size $t$, the link is of the same form with base $P\cup S$. To obtain its options, remove edges touching the $2t$ used endpoints and edges now internal to a merged path. The former cost at most $(2D-1)t$ since each selected edge was counted twice. The latter cost at most $t$ because each merged component has only two free ends and the options are simple. Thus at most $2Dt$ options are lost.

Here is the chain operation used below. In a current complex $L$ one can remove a nonempty face $S$ of size $t$ and all its cofaces from the support of a $j$-cycle, up to homology, if the link has zero reduced homology in degree $j-t$. Indeed, when $t\le j+1$, write the terms containing $S$ as $S*z$ using the simplicial join. The boundary equations containing $S$ say that $z$ is an augmented cycle in the link. If $z=\partial w$, adding $\partial(S*w)$ eliminates exactly these terms and introduces only faces missing some member of $S$. For $t>j+1$ there is nothing to remove.

Induct on $j$, the case $-1$ following from nonemptiness. Fix a pivot option $a=xy$, and write $x',y'$ for the other ends of the two base paths. At each stage of the following removals work in the subcomplex left by the preceding stages.

1. Remove the option $x'y'$ if present. Its link loses at most $2D$ options from the original set.
2. Remove the options other than $a$ incident with $x$ or $y$, one at a time. For an option incident with $x$, all earlier deletions at $x$ are already absent from its original link. There were at most $D-1$ earlier deletions at $y$ and at most one opposite option. The current link thus loses at most $3D$ options in total. The same count holds with $x,y$ reversed.
3. The remaining obstruction to adjoining $a$ to a face without it is a path joining $x$ to $y$ in the augmented forest. Remove every minimal set $S$ of options realizing such a path, with all its cofaces. It has size $t\ge2$ because the opposite option is gone. No face contains two different such sets, by uniqueness of paths in a forest. Consequently previous removals in this stage do not affect the link of $S$. The two earlier stages deleted at most $2D-1$ options, so this link loses at most $2Dt+2D-1\le3Dt$ options in total.

At every removal with $t\le j+1$ the current link has the path-extension form with more than $3D(j-t+1)$ options. Induction justifies the chain operation. What remains is a cone with apex $a$, so the resulting cycle bounds. This proves (1).

For completeness, the homological colorful simplex argument is short. For every subset $I$ of the classes, recursively choose a chain $c_I$ of dimension $|I|-1$ supported on their union, starting with the empty simplex for $I=\varnothing$, such that

$$
\partial c_I=\sum_{i\in I}c_{I\setminus\{i\}}
\quad(I\ne\varnothing).
$$

The right side is a cycle by cancellation in pairs. It bounds by (1) since there are at least $3D|I|$ options. The simplicial map taking each option to its class sends $c_I$ to the simplex $I$ on augmented chains. This follows inductively from the boundary formula since in top dimension on $I$ there is just one simplex and it has nonzero augmented boundary for nonempty $I$. Taking all classes gives the desired face.

## A matching leaving widely separated vertices

Let $G$ be $d$-regular of girth at least $g=3d-1$. We construct a matching whose uncovered vertices have pairwise distance at least $2R$, where $R=\lfloor(g-1)/2\rfloor$.

Choose $X\subseteq V(G)$ maximizing the number of odd components of $G-X$ minus $|X|$, breaking ties by larger $|X|$. Every component is odd, since deleting one vertex of an even component would yield at least one odd component. Every component $C$ is factor-critical. Indeed if $C-v$ has no perfect matching, Tutte's theorem gives $Y\subseteq V(C)\setminus\{v\}$ such that $C-v-Y$ has at least $|Y|+2$ odd components by parity. Adding $\{v\}\cup Y$ to $X$ contradicts the choice of $X$.

In the bipartite incidence graph between $X$ and these components, a matching covers $X$ by Hall's theorem. Otherwise restoring a deficient subset of $X$ to $G-X$ would lose fewer odd components than the decrease in $|X|$. There is also a matching covering every component with at least $d$ edges to $X$, by counting those edges against the degree bound on $X$. Both requirements hold simultaneously. In the union of the two matchings use alternating components, choosing on each path the matching covering its required ends. Conflicting requirements would force the ends to lie on opposite sides and to be covered by different matchings, impossible on an odd-length alternating path. Common edges are retained.

Realize the matched incidences by graph edges and use factor-criticality to match the remaining vertices inside every assigned component. Each unassigned $C$ has fewer than $d$ boundary edges. We can leave any one vertex of $C$ uncovered. We now locate one at distance at least $R$ from $X$.

The component has at least $d+1$ vertices, since a set of $1\le b\le d$ vertices has cut at least $b(d-b+1)\ge d$. There are at most $d-1$ boundary vertices in $C$, so choose a root incident with no boundary edge. The nonbacktracking paths from it of lengths up to $R$ form a tree of distinct vertices since $2R<g$. Put $B_j=1+(d-1)+\cdots+(d-1)^j$. At most $d-1$ first exits occur in this tree, each at depth at least two, losing at most $B_{R-2}$ descendants including the exit itself. Thus

$$
|C|\ge1+dB_{R-1}-(d-1)B_{R-2}
=2+(d-1)B_{R-1}
>(d-1)(1+dB_{R-3}).
$$

The last quantity bounds the union of the radius-$(R-2)$ balls about the boundary vertices. Choosing an uncovered vertex outside these balls gives distance at least $R$ from $X$. Vertices in distinct unassigned components are therefore at distance at least $2R$ from one another. For a component disjoint from $X$ the distance is interpreted as infinite.

## Breaking all cycles

Attach every uncovered vertex to an arbitrary neighbor by one edge. The neighbor is matched and the chosen neighbors belong to distinct matching edges by separation. The matching and attachments form a spanning forest $P$ of paths of lengths one and two. The internal vertices of these paths have pairwise distances at least $2R-2\ge g-4$.

Write $d=2k+1$. The remaining graph has maximum degree at most $2k$ and splits into $k$ graphs of maximum degree two. Indeed, take two copies and join corresponding vertices of degree below $2k$, repeating until regular, and restrict a Petersen 2-factorization to the original graph.

For every cycle of every part use as its class all cycle edges avoiding internal vertices of $P$. Their endpoints belong to distinct paths since a chord joining the two ends of a length-two path would make a triangle. The options have maximum degree $D=d-1$. A cycle containing at most one internal vertex offers at least $g-2=3D$ choices. If it contains $b\ge2$ internal vertices, successive ones are separated along it by at least $g-4$ edges. Thus at least $b(g-6)\ge g-2$ choices remain since $g\ge14$.

The lemma simultaneously moves one edge from each cycle into $P$ while keeping it a linear forest. Every remaining part is a linear forest as well. With a specified perfect matching, use it as $P$ directly, so all edges of every cycle are available and $3D$ girth suffices.

## Removing regularity

We include a girth-preserving completion argument. Given a graph of maximum degree at most $d$, label its deficient vertices by distinct symbols from $1$ through $b$. If $b>0$, take a finite simple $b$-regular graph of girth at least $g$ with a proper edge coloring by those symbols. Replace its vertices by copies of the given graph, joining corresponding deficient vertices along the edges of their symbol. Every deficient degree increases by one. A cycle using joining edges projects to a nonempty closed trail in the indexing graph because each indexing edge was used only once. It therefore has length at least $g$. Iteration gives the required regular supergraph.

For existence of the colored indexing graph, take the finite set of words of length at most $g$ on the symbols with no consecutive repetitions, including the empty word. For each symbol use the involution pairing a word with that word extended by the symbol whenever allowed, fixing unpaired words. In the finite group generated by the involutions no nonempty word of length below $g$ without consecutive repetitions acts trivially, as seen on the empty word by applying its letters in sequence. Its Cayley graph on these involutions has the required colors, degree and girth. Restricting the decomposition of the supergraph proves the theorem.
