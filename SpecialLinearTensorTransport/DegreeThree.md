# Degree three already contains graph isomorphism

**Theorem.** Over every fixed finite field, on concise tensors with at most three nonzero entries through any index in some bases, ordinary TI and special-linear TI are each polynomial-time Turing equivalent to graph isomorphism. The reduction **from** graph isomorphism is deterministic many-one. It outputs tensors already in sparse bases, with coefficients in $\{0,1,-1\}$, and with degrees bounded respectively by $2,3,2$ on the three sides. All three dimensions can be required to be multiples of $q-1$.

The upper bound, including when the sparse bases are unknown, is [Sparse](Sparse.md). Here is the matching lower bound. It shows why the polynomial algorithm there for supports with no repeated index pairs does not immediately apply to all sparse tensors.

## 1. Graph preparation

Start with finite simple graphs. Different numbers of vertices or edges can be rejected directly, using any fixed negative pair produced below. Join each graph to a clique on four new vertices, including all edges between old and new vertices. An isomorphism can permute universal vertices, but deleting any four universal vertices gives isomorphic graphs since they are interchangeable. Thus joining preserves and reflects isomorphism and gives minimum degree at least four.

Subdivide each edge once. The resulting graph $G$ is bipartite with one part of minimum degree at least four and one part of degree two. These parts are distinguished by degrees and the original joined graph is recovered by suppressing the degree-two vertices. We allow a disjoint union of identical copies of $G$ in the proof.

## 2. The sparse tensor

Let $E$ be the edge set, $I$ the set of incidences $(v,e)$, and $S_v$ the set of edges incident to $v$. Use
$$
 X=\{x\in k^I\mid\sum_{e\in S_v}x_{v,e}=0\text{ for every }v\},
 \qquad Y=k^E,\qquad Z=k^I .
$$
Define
$$
               T_G(x,y,z)=\sum_{(v,e)\in I}x_{v,e} y_e z_{v,e}.
$$
Choose any ordering of each star. In its zero-sum subspace take differences of successive coordinate vectors. They are independent by examining the coordinates in order and have the correct number, including in characteristic two. Each basis vector of $X$ thus participates in two entries. Each $Z$ index participates in at most two. Each $Y$ index is on an edge with a degree-two endpoint, so the two endpoints contribute at most two and one entries respectively. This proves the degree bounds.

Every incidence functional on $X$ is nonzero since its vertex has degree at least two. The tensor is concise on $X$ by coordinate evaluation, and on $Y$ by the nonzero incidence functionals. If $z$ is in the third contraction kernel, isolate an edge via $y$ and one endpoint via a zero-sum vector in its star. This gives $z_{v,e}=0$ for every incidence. Graph isomorphisms induce tensor comparisons by coordinate permutation and restriction to $X$.

## 3. Recovering the graph up to isomorphism

Let $y$ have support $S\subseteq E$. The contraction is a matrix with one column for each incidence, equal to the corresponding incidence functional times the edge coefficient. On each star the only linear relation among the functionals is a multiple of their full sum. The different stars are independent summands. Consequently the matrix rank is
$$
          r(S)=2|S|-|\{v:S_v\subseteq S\}|.
$$
For a single edge it is two. For $|S|\ge2$ the number of full stars in the first part is at most $|S|/4$, and in the second part at most $|S|/2$. Hence $r(S)\ge5|S|/4>2$. The rank-two directions are exactly the coordinate lines of $Y$.

Any tensor comparison therefore induces a bijection of edge sets preserving $r(S)$ for every subset, since the map on $Y$ is monomial. The minimal subsets with $r(S)<2|S|$ are exactly the stars. Indeed two different stars intersect in at most one edge and each contains at least two. A bijection preserving the star family induces a graph isomorphism by taking stars as vertices and using the two stars containing each edge. No algorithm enumerating subsets is required for this implication.

## 4. All three determinants

Use $q-1$ disjoint copies of each subdivided graph, with identical ordered bases within repeated copies. This gives the direct sum of $q-1$ copies of the same tensor. Any isomorphism of the initial graphs gives a comparison on one copy, which we repeat on all copies. Each resulting determinant is the $(q-1)$-st power of a nonzero field element, hence one. Conversely even an ordinary comparison gives an isomorphism of the disjoint unions by Section 3. Cancel the common multiplicity in the multiset of connected components, suppress subdivisions and delete the four universal vertices. The result is an isomorphism of the initial graphs.

For a fixed negative pair in Section 1 use a path on four vertices and a three-leaf star, which have the same numbers of vertices and edges but different degree sequences. Their constructed tensors have equal formats. The construction is polynomial in dense size for fixed $q$.

Thus, for the degree-three class the two tensor decisions are equivalent under deterministic polynomial-time Turing reductions even with the stated concision and divisibility conditions. For larger fixed degree bounds the same equivalence follows by inclusion and the same upper bound. This result alone does not address unbounded degree.

