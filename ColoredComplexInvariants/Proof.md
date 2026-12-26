# All skeleta and finite products in one colored flag complex

Fix an integer $d\ge2$. A single construction on finite posets has the following simultaneous properties.

* It sends Cartesian products to simplicial Segre products **by isomorphisms**, preserves finite limits, and realizes the full automorphism groups by color-preserving automorphisms.
* On any $k$ colors there is a natural simple homotopy equivalence to the $(k-1)$-skeleton of the order complex. This holds simultaneously for all color selections, diagrams of maps and fixed-point spaces of group actions.
* For every other properly colored test complex, the simple homotopy type of its Segre product with the construction is given by an uncolored incidence poset.

Thus a finite diagram of finite simplicial complexes and arbitrary simplicial maps, even maps collapsing simplices, admits a diagram of balanced flag complexes with color-preserving nondegenerate maps of a fixed rank. The same diagram models all its Cartesian powers by simplicial Segre powers up to an explicit dimension bound.

## 1. Construction and exact algebra

Write $\Delta P$ for the order complex of a finite poset $P$, whose nonempty faces are the nonempty chains. Write $\mathcal F K$ for the poset of nonempty faces of a simplicial complex $K$. We permit the empty complex as a zero-vertex object. A $d$-colored complex has each vertex labeled by one of $[d]$, with distinct colors in each face. A balanced complex here uses all $d$ colors on each facet. A flag complex is determined by its graph, with all cliques faces.

The simplicial Segre product $X\circ Y$ of two $d$-colored complexes has vertices pairs of the same color. Faces have distinct colors and project to faces on both sides. This is the categorical product for color-preserving simplicial maps. Such maps cannot collapse a simplex. For background see [Björner and Welker](https://arxiv.org/abs/math/0312516).

Define $B_d(P)$ to have a vertex $(i,p)$ in color $i$ for each $p\in P$. Its faces are the lists
$$
(i_1,p_1),\ldots,(i_s,p_s),\qquad
i_1<\cdots<i_s,\qquad p_1\le\cdots\le p_s .
$$
Use the empty list as the empty face. In particular the second list is allowed repetitions. Each order-preserving map $u$ gives the map $(i,p)\mapsto(i,u(p))$.

**Theorem 1.** The functor $B_d$ is faithful and preserves all finite limits. Its values are flag, balanced when nonempty, and have exactly $d|P|$ vertices. For every $P,Q$ all color-preserving isomorphisms $B_d(P)\to B_d(Q)$ arise from unique order isomorphisms $P\to Q$. In particular
$$
B_d\left(\prod_j P_j\right)\cong \mathop{\circ}_j B_d(P_j)
$$
naturally, including permutations of the factors, projections, diagonal maps and repetitions of factors.

**Proof.** The pair conditions on the lists suffice, and a nonempty list extends to all colors by repeating its entries. Identity maps and compositions are respected, and maps can be distinguished on the first color. Simultaneous weak inequalities in the factors are exactly weak inequalities in their product. The one-point poset gives the full colored simplex, the terminal object. Equalizers are the induced subcomplexes on vertices where the two maps agree, which are the constructions on the poset equalizers. This proves preservation of finite limits, including empty equalizers.

Between any two colors $i<j$ the bipartite edge relation is $p\le q$. There is a unique perfect matching, pairing equal elements. Indeed any matching gives a permutation $\pi$ with $p\le\pi(p)$ everywhere. Traversing its cycles forces equality. An isomorphism must preserve these matchings, so induces the same bijection on every color. The edge relation then says precisely that this bijection is an order isomorphism. $\square$

The image of a general order map also preserves the designated matching edges between each pair of colors. Conversely any color-preserving simplicial map between the constructed complexes that preserves these matchings comes from an order map. This follows from the same argument without assuming bijectivity. Thus the class of maps from the poset category can be identified intrinsically.

## 2. Simultaneous simple homotopy equivalences

Write $B_d(P)[J]$ for the induced complex on colors in $J$. Sending $(i,p)$ to $p$ defines a simplicial map
$$
\pi_J:B_d(P)[J]\ \longrightarrow\
\operatorname{sk}_{|J|-1}\Delta P,\qquad \varnothing\ne J\subseteq[d].
\tag{1}
$$
These maps commute strictly with inclusions of color sets and all order maps.

**Theorem 2.** Every map (1) is a simple homotopy equivalence. For any action by color-preserving automorphisms the same is true on the fixed spaces for every subgroup. In particular for $d\ge\dim\Delta P+1$, the full space models $|\Delta P|$, and inclusion of a selection on $k$ colors into the full space is $(k-1)$-connected.

**Proof.** For a chain $T$ with $1\le |T|\le k$ the complex $B_k(T)$ is contractible. Induct on $k$, starting from one vertex. For $k>1$, first cone $B_{k-1}(T)$ to $(k,\max T)$. Each remaining vertex $(k,t)$ adds a cone along $B_{k-1}(T_{\le t})$. All these bases are nonempty contractible by induction, since $|T_{\le t}|\le k-1$ for $t<\max T$. The cones meet only along their bases. Gluing them to the initial contractible cone preserves contractibility.

Put $k=|J|$. The preimage under (1) of any nonempty closed simplex on a chain $T$ is precisely $B_k(T)$ with the colors relabeled in increasing order. Apply the [simple homotopy form of the simplicial fibre theorem due to Barmak](https://arxiv.org/abs/1005.0538). For a group acting on $P$ by order automorphisms, any invariant chain is fixed pointwise, and on $B_d(P)$ any invariant simplex is fixed pointwise by color. Thus for a subgroup $H$ the fixed-space map is (1) on the fixed subposet $P^H$. By Theorem 1 this accounts for all color-preserving actions. The connectivity assertion follows from the corresponding skeleton inclusion, by cellular approximation. $\square$

In particular this is an equivariant homotopy equivalence for actions of finite groups by the equivariant Whitehead theorem. The assertion about simple homotopy is on each fixed space. We make no assertion about equivariant Whitehead torsion.

## 3. An uncolored formula for every test

Given any finite properly $d$-colored complex $X$, form the poset
$$
L(X,P)=
\left\{(\sigma,T)\in\mathcal F X\times\mathcal F(\Delta P)
\ \middle|\ |T|\le|\sigma|\right\}
$$
ordered by inclusion in both entries. This poset uses only the underlying abstract complex of $X$.

**Theorem 3.** There is a natural simple homotopy equivalence
$$
\operatorname{sd}\bigl(X\circ B_d(P)\bigr)\longrightarrow\Delta L(X,P)
\tag{2}
$$
where $\operatorname{sd}$ denotes barycentric subdivision. This equivalence is natural in every order map of $P$ and every color-preserving map of $X$. In particular any two proper colorings, even with different numbers of colors and the corresponding changes of $d$, give the same simple homotopy type. This remains true simultaneously in diagrams on which both colorings are respected.

**Proof.** Map a nonempty face to its projected face $\sigma$ in $X$ and the set $T$ of its distinct poset labels. This is an order map to $L(X,P)$, giving (2). On the target a map of $X$ preserves the size of each face while an order map can shrink the cardinality of a chain. Thus both preserve the defining inequality and the maps commute.

The inverse image of the principal downset at $(\sigma,T)$ consists of all nonempty faces above subfaces of $\sigma$ with labels inside $T$. Since the colors on $\sigma$ are distinct, this is the face poset of $B_{|\sigma|}(T)$. The proof of Theorem 2 gives contractibility. Apply [Barmak's poset theorem](https://arxiv.org/abs/1005.0538). Barycentric subdivision preserves simple homotopy type, giving the claim. $\square$

For a simultaneous action on $X$ preserving colors and on $P$ preserving order, the fixed-point version also follows. An invariant pair $(\sigma,T)$ has each entry fixed pointwise, so the same proof applies on fixed subcomplexes.

## 4. Diagrams, powers and a sharp range

Let $K$ be a finite simplicial complex and put
$$
R_d(K)=B_d(\mathcal F K).
$$
For a simplicial map $f$ use the order map $\sigma\mapsto f(\sigma)$ on nonempty faces. This gives a functor on the entire category of finite simplicial complexes and simplicial maps for each $d$. A vertex of $R_d(K)$ is a color together with a nonempty face of $K$. Choosing the same rank for every object requires no comparison of the number of vertices of those objects.

**Corollary 4.** For any diagram of such complexes with dimensions at most $d-1$ the diagram $R_d$ has the following properties.

* All equations of the original maps hold strictly, and distinct maps remain distinct. Induced inclusions of subcomplexes realize all original inclusions, even when the original subcomplexes were not induced.
* The diagram on colors $J$ has a natural comparison by simple homotopy equivalences with the diagram of $(|J|-1)$-skeleta of the barycentric subdivisions. At the full color set this identifies the original homotopy types and all induced maps. The same comparison works for every fixed-point space of a group acting simplicially.
* The full color-preserving automorphism groups are precisely the original simplicial automorphism groups. Restrictions to invariant subcomplexes realize the original restriction homomorphisms.
* A Segre product of these representatives models the Cartesian product of the originals by simple homotopy equivalences whenever their dimensions sum to at most $d-1$. In any rank the comparison to the Cartesian product is $(d-1)$-connected. The same comparisons are natural under projections, variable identifications, permutations and maps applied to the factors.

Here and below the empty factor case is immediate. For the full-space comparison in the second assertion, the functor of order complexes of face posets is the usual abstract barycentric subdivision functor. Its linear homeomorphism to $|K|$ need only commute **up to homotopy** with a simplicial map collapsing faces. Both composites stay in the same image face and the straight-line homotopy applies. One can obtain a strictly natural comparison of diagrams by the construction below.

**Proof.** Functoriality on faces is exact and singleton faces detect the maps. Original subcomplexes give subposets and hence induced inclusions. Order isomorphisms of face posets are exactly simplicial isomorphisms since each face is determined by the minimal elements below it. Theorems 1 and 2 now apply.

For a strictly natural comparison to the original topological diagram use the compact space of pairs
$$
E(K)=\left\{(u,x)\in|\operatorname{sd}K|\times |K|
\ \middle|\ x\in|\min\operatorname{supp}(u)|\right\},
$$
where $\operatorname{supp}(u)$ is the chain of faces having positive weight. 
This is the union of the closed cells $|T|\times|\sigma|$ for nonempty chains $T$ and nonempty faces $\sigma\subseteq\min T$, with the ordinary product cell structure. An image chain can lose repetitions, but its minimum is the image of the original minimum. Thus both projections are strictly natural. The inverse image of $|T|$ under the first projection contracts onto $|T|$ times the barycenter of $\min T$ by straight-line contraction in the second coordinate. Indeed that barycenter belongs to the minimum face of every subchain of $T$. Applying Barmak's theorem on the face posets of the cells and the target simplices proves that the first projection is a simple homotopy equivalence. The barycentric subdivisions represent this projection since the projection sends cell centers to simplex centers. The second projection is homotopic by straight lines to the first followed by the subdivision homeomorphism, as both points lie in the largest face of the support. Thus it too is a simple homotopy equivalence.

For a fixed subgroup the corresponding comparison also works on fixed spaces. Indeed fixed points in $|K|$ are represented by chains of invariant faces under the subdivision homeomorphism, and the inverse image of an invariant chain simplex in the fixed part of $E(K)$ contracts in the same way. Its cell structure uses in the second factor the simplices of invariant distributions on a face, with one vertex per orbit. The straight-line homotopy also restricts to fixed spaces. This gives a natural zigzag even for collapsing maps.

For products use Theorem 1 followed by (1) on the product poset. The order complex of a product of finite posets triangulates the product of their order complexes, naturally by the projections. To check this directly, describe each point as a probability distribution supported on a chain. Represent each marginal by its increasing step function on $[0,1]$ with interval lengths the masses. Their joint step function gives a distribution on a chain in the product and is the unique one with these marginals, since any chain-supported joint distribution has this representation up to the finitely many endpoints. Thus projection gives a continuous bijection and hence a homeomorphism. This is the usual staircase triangulation, linear on each simplex.

The maximum length of a chain in the product of nonempty face posets is one plus the sum of the dimensions. Every strict step changes at least one coordinate, and changing just one at a time realizes the bound. The inclusion of the $(d-1)$-skeleton of this triangulated product is $(d-1)$-connected, and is the identity within the dimension bound. Finally apply the product of the natural comparisons via $E(K)$ to pass from the subdivided factors to the originals. Finite products preserve simple homotopy equivalences, as follows also by taking elementary expansions and collapses times one cell complex, processing the cells of the latter in decreasing dimension for a collapse. All the comparisons use coordinate projections and hence respect the indicated operations. $\square$

The range is sharp. For any $d\ge2$ take $d$ factors each a triangulated circle. Their product has nonzero homology in dimension $d$, while the Segre product of the representatives has dimension $d-1$. In fact the comparison is not $d$-connected, since a $d$-connected map of connected CW complexes is surjective on integral homology in degree $d$.

Thus the same finite diagrams that supply genuine automorphisms and group restrictions also supply all lower-dimensional skeleton maps and products. Preservation of finite limits in Theorem 1 is a statement about posets. Passing from a complex to its nonempty face poset does not in general preserve categorical products of simplicial complexes.
