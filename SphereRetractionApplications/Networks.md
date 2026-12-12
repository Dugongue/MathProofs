# Signed vertex labels, graph multicoloring and noncomputable limiting costs

Use six labels $+1,-1,+2,-2,+3,-3$. Adjacent vertices can have the same label but cannot have opposite labels. Several such labelings on the same triangulation are allowed. Each labeling contributes an integer on each specified two-cycle by a signed count of triangles. Require the contributions at each cycle to sum to one.

On a family of six-dimensional complexes the minimum number of labelings, allowing arbitrary barycentric subdivision, is **exactly a graph multicoloring number**. Each demand is either one or two. Deciding which demand applies can encode any computably enumerable set. On complete graphs the normalized costs even realize a precise class of noncomputable real numbers.

## The finite counting rule

Orient the boundary of the regular octahedron with vertices $\pm e_1,\pm e_2,\pm e_3$ so that $(e_1,e_2,e_3)$ is a positive face. In a finite simplicial complex $X$, specify integral simplicial two-cycles $z_i$. At subdivision depth $s\ge 0$, replace each cycle by its subdivided chain.

For a legal labeling $L$, define $d_i(L)$ by counting the triangles of this chain whose three labels are $+1,+2,+3$ in some order, with the sign of the permutation and the chain coefficient. Every simplex has labels in some octahedral face, since opposite labels never occur together. Thus $L$ is a simplicial map to the octahedral sphere, and $d_i(L)$ is exactly the coefficient of the fundamental class in the image of $z_i$. Indeed the image chain is a two-cycle and every two-cycle of the octahedral sphere is a multiple of its fundamental chain.

Write $C$ for the minimum $q$ for which $q$ labelings at some common depth satisfy
$$
\sum_{j=1}^q d_i(L_j)=1\qquad\text{for every }i.
$$
The same minimum results if feasible labelings must exist at every sufficiently large depth. By [simplicial approximation, Hatcher §2.C](https://pi.math.cornell.edu/~hatcher/AT/ATch2.pdf#page=81), finitely many continuous sphere maps admit homotopic simplicial approximations on all sufficiently fine subdivisions. Conversely any finite labeling gives a continuous map. The counts depend only on homology classes.

## A fixed complex for each graph

Use the [fixed six-manifold $M$ and marked spheres](../DecemberTheoremsAndApplications/SphereRetractions.md). Fix a finite triangulation of $M$ with two-skeleton $K$ and a base vertex. For a nonempty finite simple graph $G=(V,E)$, take in $M^V$ the union
$$
X_G=\bigcup_{i\in V}M_i\ \cup\
\bigcup_{\{i,j\}\in E} (K_i\times K_j).
$$
Subscripts indicate coordinate copies, with unused coordinates at the base vertex. Compatible ordered product triangulations give a finite simplicial complex. The edge pieces have dimension four, so the dimension of $X_G$ stays six regardless of the graph. All pieces can be assembled from a fixed finite list of triangulated blocks.

On axis $i$ take a cycle $z_i$ representing the marking $[A_{e_i,t_i}]$ for integers $e_i,t_i\ge 0$. In a fixed homology basis its nonzero block is
$$
(1+e_i^2+t_i^2,-2e_i,-2t_i,1).
$$
Take the corresponding linear combination of fixed basis cycles. Thus the complex and even the available triangles for these cycles are independent of the parameters. Only integer coefficients change.

Define
$$
b_i=\begin{cases}
1 & t_i\in W_{e_i},\\
2 & t_i\notin W_{e_i},
\end{cases}
$$
where $W_e$ enumerates the computably enumerable sets. The graph multicoloring number $\chi(G,b)$ is the least palette size for which vertex $i$ receives $b_i$ distinct colors and adjacent vertices receive disjoint sets.

**Theorem.** For the cycles above,
$$
C=\chi(G,b).
$$
The optimum is unchanged if each individual contribution must lie in $\{0,1,3,-2\}$.

**Proof.** For any one map $F:X_G\to S^2$, its nonzero contributions form an independent set. To see this, represent the marking at each vertex by a sphere map $s_i:S^2\to K_i$ using cellular approximation of the embedded sphere in $M_i$. For an edge, pull the positive generator of $H^2(S^2;\mathbb Z)$ back along
$$
S^2\times S^2\xrightarrow{s_i\times s_j} K_i\times K_j
\hookrightarrow X_G\xrightarrow{F} S^2.
$$
The class is $d_i u+d_j v$ for the two standard generators. For example, fixing the second coordinate at any value gives the same degree as on the first axis by a path in $K_j$ to the base vertex. The square vanishes, so $2d_i d_j uv=0$, hence $d_i d_j=0$. The [cup product calculation](https://pi.math.cornell.edu/~hatcher/AT/ATpage.html) is integral.

Each vertex needs at least one nonzero contribution. If $t_i\notin W_{e_i}$ it needs at least two, since a single nonzero contribution would be one, excluded by the sphere theorem on that axis. Using labeling indices as colors and discarding surplus colors gives the lower bound.

Conversely take a multicoloring. At a vertex with one color use an axis map of degree one on the marking. At a vertex with two colors use maps of degrees $3$ and $-2$. These always exist by the restriction spectrum in the sphere theorem. Rotate their targets to send the base vertex to one common point. For each color use the prescribed map on its assigned axes and the constant map on the others. On an edge piece at most one endpoint uses the color, so extend by projection onto that endpoint followed by its map, or by a constant if neither uses it. These maps agree on intersections. Apply simultaneous simplicial approximation to obtain the desired labelings. This also proves the assertion with restricted contributions. $\square$

## Effective consequences

* The test $C\le q$ is computably enumerable by finite search at successive depths. It is complete under many-one reductions even for the one-vertex graph and $q=1$. No total computable function of the finite input bounds the subdivision depth of an optimal solution, since finite search up to such a bound with $q\le 2|V|$ would compute $C$.
* If every vertex uses the same marking, the two costs are $\chi(G)$ and the two-fold chromatic number $\chi(G,\mathbf 2)$. On a complete graph with $n$ vertices these are $n$ and $2n$. Consequently no algorithm can return an integer $B$ satisfying $C\le B\le cC$ on all these inputs for any fixed $1\le c<2$. The factor two is attainable by computing $\chi(G)$ by finite search and returning $2\chi(G)$.
* For the restricted rule $\{0,1,3,-2\}$ the same construction with closed simply connected smooth manifold axes of dimension at most five and marked embedded two-spheres is decidable. Test degrees $1,3,-2$ separately on each axis by the [low-dimensional extension algorithm](../DecemberTheoremsAndApplications/SphereCutoff.md). A degree-one map gives demand one. In its absence both $3$ and $-2$ are necessary and together sufficient, giving demand two. If one is missing the problem is infeasible. The independent-set and gluing arguments above apply verbatim. This dimension comparison concerns the stated assembly of manifold axes and edge pieces.

## A spectrum of limits on complete graphs

Fix a single $e$. On the complete graph with vertices $0,\ldots,n-1$, mark axis $i$ by $(e,i)$ and denote the cost by $C_e(n)$. Then
$$
\frac{C_e(n)}n=2-\frac{|W_e\cap\{0,\ldots,n-1\}|}{n}.
$$
As $e$ varies, the set of existing limits is exactly
$$
\{2-r:0\le r\le1,\ \{a\in\mathbb Q:a<r\}\text{ is }\Pi^0_2\}.
$$
Indeed the complete graph requires disjoint color sets, so its cost is the sum of the demands. The formula now follows from [Downey, Jockusch and Schupp, Theorem 5.13](https://arxiv.org/pdf/1307.0040#page=31), characterizing densities of computably enumerable sets. Here $\Pi^0_2$ means definability by a universal quantifier followed by an existential quantifier over a computable relation on integer codes. For example any noncomputable lower semicomputable real $r$ in the unit interval gives such a limit, since its strict lower cut is computably enumerable and hence also $\Pi^0_2$. The graph sequence itself is always the same, and the markings vary quadratically with the vertex index.
