# One simultaneous flip for the three cuts at a rank-decomposition fork

Let $D$ be a rooted full binary rank decomposition of a nonempty finite vertex-colored simple graph $G$. Write $w$ for the largest cut rank over $\mathbf F_2$, and $\ell$ for the largest sum of the three ranks at an internal node, using the node and its two children. Use zero for an empty maximum. These conventions are those of [Kalampakas, Section 2](https://arxiv.org/abs/2610.10800).

**Theorem.** Weisfeiler–Leman refinement in dimension
$$
 d=\max\{\ell,\,2w+2\}
$$
identifies $G$ against arbitrary nonisomorphic vertex-colored graphs. In particular the bound is $3k$ for rank-width at most $k\ge2$. In particular every rank-width-two graph is identified in dimension six.

When $\ell\ge 2w+2$ this subtracts one from the decomposition bound of [Kalampakas, Theorem 6.5](https://arxiv.org/abs/2610.10800). We use the split pairs and flips of [Grohe and Neuen](https://arxiv.org/abs/1901.10330) and the shared carrier and remote color principle of Kalampakas. The change is to use **one** flip agreeing with all three cut flips on their respective shores. We match whole components for this common relation before restoring the parent relation. The transition uses the carrier and one vertex at a time. A separate connectivity check uses just one split pair and three vertices.

## 1. Anchors and flips

For a cut with chosen shore $X$, take a basis of the rows of the crossing matrix indexed by vertices of $X$, and a basis of its columns indexed by vertices outside $X$. Together, in a fixed order, these vertices form the split pair $S$ of length $2\rho(X)$. All choices are in the source graph.

Write $\lambda_S$ for stable one-dimensional color refinement starting from input colors together with the indicators of equality to the individual entries of $S$. Use common color names across two graphs, for instance the sequence of all finite-round codes, where a new code contains the old code and the multiset of neighbor codes. The partition stabilizes on any finite collection of graphs, and equality of stable codes entails equality of neighbor counts to each stable code.

There is a symmetric table $f_S$ of bits on pairs of these colors such that toggling adjacency between **distinct** vertices according to this table removes all edges across the cut. Indeed two vertices on the same shore of equal color agree on adjacency across the cut, by their incidences with the opposite basis. Thus between color $c$ inside and color $e$ outside the adjacency is constant whenever both sets are nonempty. We check compatibility with the reverse orientation when both colors occur on both shores. If the constants disagree, exchange names so that $c$ inside sees all $e$ outside and $c$ outside sees no $e$ inside. The colors must be distinct. Equal counts into color $e$ force the $c$ vertices inside to see no $e$ inside and the $c$ vertices outside to see every $e$ outside. Now the $e$ vertices inside see no $c$ and those outside see all $c$, impossible. This proves compatibility. Use zero where there is no prescription.

Call the resulting graph the $S$-flip. Its components lie on the respective shores. We use the same table in a target graph with corresponding anchors, setting unspecified entries to zero. No target cut is needed.

At a fork write $X=X_1\sqcup X_2$, $X_3=V(G)\setminus X$. Suppose the split pair $S_3$ for the parent is already chosen, with its bases in $X$ and $X_3$. Denote the latter basis by $A_3$. For $i=1,2$, extend the parent basis vertices in $X_i$ to a basis $A_i$ of the rows from $X_i$ to its complement. This is possible since their restrictions to $X_3$ are independent. Opposite $A_i$, a column basis may be chosen among the other two $A_j$. Indeed the vertices of $A_3$ span the required columns from $X_3$ by restriction. The basis in the sibling spans the columns from that sibling by symmetry and restriction. Form the resulting child split pairs $S_1,S_2$.

Thus the set
$$
 P=A_1\cup A_2\cup A_3
$$
contains all three split pairs, has size at most $\ell$, and satisfies
$$
 P\setminus S_i\ \subseteq\ V(G)\setminus X_i\qquad(i=1,2,3)
 \tag{1}
$$
where tuples in set expressions denote their entries. At the root use an empty split pair with zero table. This recursively fixes all split pairs and tables.

## 2. Joint colors and component transport

Use the bijective pebble game with $d+1$ pairs, equivalent to indistinguishability by $d$-dimensional Weisfeiler–Leman refinement in the usual counting-logic convention. See [Kalampakas, Section 2](https://arxiv.org/abs/2610.10800) and [Grohe and Neuen](https://arxiv.org/abs/1901.10330). Call a position winning if Duplicator can play indefinitely. Forgetting pairs preserves this property. With a free pair, Duplicator can announce a bijection such that **every** matched extension is winning. We work only with winning positions, hence all placed pairs preserve equality, adjacency and input colors.

With anchors $S_i$ held and a vertex pair $z,z'$ in a winning position, we have equality of their $\lambda_{S_i}$ codes. Indeed $|S_i|+2\le d+1$, so at least one further pair can be used to compare neighbors. Induct on the finite number of refinement rounds, using a winning bijection with the vertex held and then forgetting that vertex when comparing the codes of its neighbors. Duplicate roles on the same vertex need only one pair. When more pairs are initially present one can forget all those not required for the indicated comparison.

Fix a winning position on $P$, with corresponding images in the target $H$. Abbreviate the three colors by $\lambda_i$ on either side. Write
$$
 \chi=(\lambda_1,\lambda_2,\lambda_3).
$$
The histograms of $\chi$ on the two graphs agree. Indeed $|P|+1\le d+1$. Use a winning bijection from $P$ and apply the preceding observation separately to each of the three coordinates after the response. The same color equality holds for every winning extension by a single vertex, whether or not chosen by this particular bijection.

There is a symmetric table $J$ on pairs of $\chi$-colors such that
$$
 J(c,e)= f_{S_i}(c_i,e_i)
 \quad\text{whenever }c\text{ or }e\text{ occurs on }X_i
 \text{ in the source}.
 \tag{2}
$$
To see this let $I_c,I_e$ be the sets of shores where the two colors occur. For each $i\in I_c$, $j\in I_e$ with $i\ne j$, take a source pair witnessing those memberships. Its adjacency equals both table bits for $i$ and $j$. The incidence graph on $I_c\cup I_e$ joining all such distinct indices is connected unless there is only one index, when there is nothing to compare. Indeed any two indices in one set are connected via an index of the other, or directly if this index is one of them. All prescribed bits therefore agree. This argument includes $c=e$.

In particular the $J$-flip and the $S_i$-flip agree **on every row** of $X_i$. Their full components there coincide.

Here is a transport fact for use in the target as well. Suppose $x\in X_i$ and the extension of $P$ by $x,x'$ is winning. Let $C,C'$ be the full $S_i$-flip components containing $x,x'$ respectively. Suppose there is a rooted isomorphism
$$
 \psi:(G[C],x)\longrightarrow (H[C'],x')
$$
of the original induced graphs preserving $\lambda_i$. Then $\psi$ preserves $\chi$, and $C'$ is also a full $J$-flip component.

First, $\psi$ respects all the anchor indicators of $P$. This holds for entries of $S_i$ by the colors. The remaining entries are outside $C$ by (1). To see that their mates are outside $C'$, fix one such entry $y$ at a time and forget all pairs except $S_i,x,y$. Connectivity in the $S_i$-flip agrees between the two matched endpoint pairs. Indeed adjacency in the flip agrees by the base colors, equality and adjacency. Inductively, paths of length at most $2^b$ can be compared by splitting at a midpoint, using a winning bijection with both endpoints held and then forgetting the unneeded endpoint to test either half. This works in either direction, and $|S_i|+3\le d+1$. Consequently $y'$ is outside $C'$.

Now compare the refinement rounds for another split pair $S_j$. Round zero is preserved by the anchor indicators and input colors. Suppose the current codes are preserved. For $z\in C$, its neighbors inside $C$ and those of $\psi(z)$ inside $C'$ match with these codes. Outside the respective components the original adjacency to $z$ or $\psi(z)$ is exactly the $f_{S_i}$ bit on the two $\lambda_i$ colors, since no flipped edge leaves a full component. The joint counts of $\lambda_i$ and the current $S_j$ codes outside agree, by subtracting the matching inside counts from the global $\chi$ histograms. Therefore the next neighbor multisets match as well. Induction gives all three stable colors. Finally (2) now holds for every row in $C'$ on the target, since its color occurs in $X_i$ in the source. Thus $C'$ is a full component also for $J$. This proves the transport fact.

## 3. Rooted component induction

We prove the following statement for each tree node with shore $X$ and split pair $S$. For every $x\in X$ and every winning position on $S,x$, the full $S$-flip components containing $x,x'$ have a rooted isomorphism of their original induced graphs preserving $\lambda_S$.

At a leaf the source component is a singleton. The mate has no flipped neighbor because a winning bijection with $S,x$ held compares all potential neighbors by input adjacency and the $\lambda_S$ colors. This proves the base case.

At an internal node, denote $S$ by $S_3$ and extend the winning position on $S_3,x$ through the whole carrier $P$, retaining $x$. This is possible since $|P|+1\le d+1$. Fix the resulting anchor mates. By the inductive assertions applied to the respective children and by Section 2, **every** winning one-vertex extension of this $P$ with source vertex in $X=X_1\sqcup X_2$ gives a rooted $\chi$-preserving isomorphism on the full $J$-flip components, in original adjacency. Indeed restrict the position first to the appropriate child split pair and the vertex, and then apply transport to the isomorphism obtained. This conclusion applies to the prescribed $x,x'$ as well.

Call a joint color exclusive if it occurs in the source only in $X$. Say a $J$-component is selected when it contains any vertex of exclusive color. The multisets of selected components in the two graphs agree up to $\chi$-preserving isomorphism. To see this, forget $x$ while retaining $P$ and take a winning bijection on vertices. It preserves joint colors and hence matches all exclusive vertices onto the exclusive vertices, since exclusivity is a fixed set of color names from the source. Every such match gives a rooted component isomorphism by the preceding paragraph. For each unrooted colored type of a selected component the number of exclusive vertices of that type agrees globally. Dividing by their positive number per component gives agreement of the multiplicities.

The parent flip and $J$ can differ only on pairs of exclusive colors. Indeed if either color occurs in $X_3$, equation (2) gives equality. The union of selected $J$-components therefore stays separated from its complement in the parent flip, and on each unselected component the flip is unchanged, in both graphs.

If the component of $x$ for $J$ is unselected then so is that of $x'$, by their rooted isomorphism. This already proves the assertion. Otherwise match those two selected components by their prescribed rooted isomorphism and the remaining selected components by multiset equality. These component isomorphisms preserve the $J$-flip by the joint colors. There are no edges between the components in that flip. Thus the combined map also preserves original adjacency and the parent flip on the whole selected union by undoing and reapplying the color tables. Restrict to the parent components containing $x,x'$. This completes the induction.

At the root the flip has zero table and the entire source is the shore. If Duplicator wins from the empty position, her initial bijection matches each vertex with one in a rooted isomorphic component. Counting by component types and dividing by their sizes gives a global color-preserving isomorphism. This proves identification. The rank-width assertion follows from $\ell\le3w$ and $2k+2\le3k$ for $k\ge2$.

The comparison uses unrestricted stabilization. It does not give a bound on the number of refinement rounds or a matching lower bound on dimension.
