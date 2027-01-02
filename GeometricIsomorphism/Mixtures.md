# Graph and tensor isomorphisms from weighted scalar curvature

A fixed Schwarzschild exterior can carry families of densities whose admissible mixtures recover **all** isomorphisms between two graphs, or between two ordered tensors over a fixed finite field. We give two versions.

* At the Penrose mass with a strictly outer minimizing horizon, the face lattice alone recovers the isomorphisms. Each is realized by a unique projective equivalence of the polytopes and a unique permutation of the densities. The worst negative weighted scalar curvature already detects the correct permutations on pure densities and equal mixtures of pairs, with a quantitative gap.
* With four densities in dimension three, intrinsic homeomorphisms of the admissible loci modulo isotopy recover the isomorphisms. This works above the Penrose mass, and also at that mass if equal-area enclosures are allowed.

The correspondences preserve identities and composition. They concern geometry in the **parameter simplex**. We do not identify permutations of the parameters with spatial isometries. The tensor result allows arbitrary dimensions, with a size bound depending exponentially on the largest block dimension. We give a smaller presentation than a full trilinear value table by recording bilinear maps into dual blocks.

## 1. A prescribed polyhedral scalar defect

Use the weighted conventions of [Stephen McCormick, Definitions 2.1–2.2 and Theorems 1.2 and 1.5](https://arxiv.org/pdf/2601.19875) as in [the mixture classification, §1](../MassAndCurvature/Mixtures.md). Fix $3\le n\le7$, $a=(n-2)/(n-1)$, $\omega=|S^{n-1}|$ and horizon area $A>0$. On $r=|y|\ge1$ use

$$
g=\ell^2(1+r^{2-n})^{4/(n-2)}\delta,\qquad
\ell^{n-1}\omega\,2^{2/a}=A.
$$

For $K$ positive smooth densities let $\lambda$ range over the barycentric simplex $\Delta^{K-1}$ and put $\rho_\lambda=\sum_i\lambda_i\rho_i$, $f=-\log\rho_\lambda$. We measure the scalar defect by

$$
\mathcal D(\lambda)=\sup_y \max(0,-S_f(y)),\qquad
S_f=R_g+2\Delta_g f-a|df|_g^2,\qquad
\Delta_g=\operatorname{div}_g\nabla .
$$

Admissibility means $S_f\ge0$, $H-\partial_\nu f=0$ at the horizon and outer minimization of weighted area $\int\rho_\lambda\,dA_g$. We use the ADM mass of $\rho_\lambda^{2/(n-1)}g$.

**Lemma.** Fix any interior ball with compact closure. For any finite list of affine functions $r_j$ on the simplex with $|r_j|\le4$ there are densities equal to one off that ball with

$$
\mathcal D(\lambda)=2\epsilon\max_j|r_j(\lambda)|.
\tag{1}
$$

All sufficiently small $\epsilon>0$ work with an upper threshold independent of $K$ and the list. The densities can be made arbitrarily close to one in $C^2$. Every mixture has a strictly outer minimizing minimal horizon, area $A$ and mass $P(A)=\frac12(A/\omega)^a$, whether or not it passes the scalar test.


**Proof.** Construct a smooth compactly supported Euclidean bump $F$ by cutting off $t e^{-t}/(2n)$, $t=|x|^2$, at large radius. Before cutting off,

$$
\Delta F=e^{-t}\left(1-(1+4/n)t+(2/n)t^2\right).
$$

Its absolute value is strictly below one for $t>0$. Indeed the polynomial is bounded above by $1-t+2t^2/3<e^t$ using the cubic Taylor lower bound. It is bounded below by $1-7t/3>-e^t$ by the quadratic Taylor lower bound. Near zero the loss from one is at least a positive constant times $t$. A fixed smooth radial cutoff scaled to a sufficiently large annulus preserves these estimates because the function and its first two derivatives decay exponentially there. Thus, for some $c>0$,

$$
|\Delta F|\le 1-c\min(t,1),\qquad |F|+|dF|^2\le C\min(t,1).
$$

Use disjoint small normal balls in the prescribed ball, two per row. In normal coordinates $z$ take $\phi(z)=h^2 F(z/h)$, with $h>0$ sufficiently small to fit the support. Now $t=|z/h|^2$. The metric coefficients differ from Euclidean ones by $O(|z|^2)$, and first derivatives are $O(|z|)$, uniformly on a compact subball containing all the centres. Thus the Laplacian error on the support is $O(h^2t)$, since the Hessian is bounded and $|d\phi|=O(|z|)$. As $t$ is bounded on the support, we retain

$$
|\Delta_g\phi|\le1-(c/2)\min(t,1),\qquad
|\phi|\le C' h^2\min(t,1).
$$

At the centre $\phi=d\phi=0$, $\Delta_g\phi=1$. Use $1+s\phi$ on the two balls of row $j$, with $s=\pm\epsilon r_j(\lambda)$ respectively, and one elsewhere. This is affine in $\lambda$, so evaluating at the vertices gives the densities. Choosing all scales small and $\epsilon$ small ensures $1+s\phi>0$ and $1+s\phi\ge|\Delta_g\phi|$. Since $g$ is scalar flat,

$$
-S_f=\frac{2s\Delta_g\phi}{1+s\phi}
-(2-a)\frac{s^2|d\phi|^2}{(1+s\phi)^2}
\le 2|s|.
$$

The positive choice of $s$ attains the upper bound at its centre. This proves (1). Disjointness and bounded second derivatives give a uniform $C^2$ perturbation bound $O(\epsilon)$.

The end and horizon are unchanged. In particular the mass is $2\ell^{n-2}=P(A)$. The spherical area density per unit solid angle is $\ell^{n-1}(r^{(n-2)/2}+r^{-(n-2)/2})^{2/a}$, strictly larger than its horizon value for $r>1$. After multiplication by $\rho_\lambda$ it retains this strict inequality by compact support away from the horizon and smallness. The pullback of the horizon area form under radial projection is closed and has pointwise norm strictly below $\rho_\lambda$ off the horizon. Integration over enclosures proves strict outer minimization, also for perimeter competitors by the Gauss–Green formula. This completes the proof.

In particular every finite system of affine equations has a realization after a common normalization of its rows. Equation (1) prescribes the entire defect function in addition to its zero locus.


## 2. A graph recovered from a polytope

Take a finite simple triangle-free graph $G=(V,E)$ of minimum degree at least two, with $v=|V|\ge4$, $e=|E|$, vertex degrees $d_i$ and $K=2v+e$. Section 4 removes all restrictions on the original graph. Consider

$$
Q_G=\left\{x\in[0,1]^V:x_i+x_j\le 3/2\quad(ij\in E)\right\}.
$$

The displayed inequalities give exactly its facets. Denote the lower and upper coordinate facets by $L_i,H_i$ and the sum facets by $B_{ij}$. For the coordinate facets set the other coordinates to $1/4$, and for a sum facet set its two coordinates to $3/4$ and all others to $1/4$. These points make only the selected inequality tight. All coordinates equal to $1/4$ give an interior point.

**Claim.** The isomorphisms $G\to G'$ correspond bijectively to face lattice isomorphisms $Q_G\to Q_{G'}$, to affine equivalences, and to projective equivalences in their projective spans.

To see this, join facets when disjoint. The entire edge list for this auxiliary graph is

$$
L_iH_i,\qquad H_iH_j\ (ij\in E),\qquad
L_iB_{ij},\ L_jB_{ij}\ (ij\in E).
$$

Indeed all sum facets meet at the constant vector $3/4$. Lower facets meet every nonincident sum facet by setting the lower coordinate to zero there. An upper facet meets each incident sum facet with values $1,1/2$ and the remaining values zero. For a nonincident edge, the vertex fixed at one is adjacent to at most one endpoint by triangle-freeness. Give such an endpoint value $1/2$ and the other value one, putting all unassigned values at zero. If neither endpoint is adjacent either assignment works. The other incidences follow directly from the coordinate inequalities.

The $B$ facets are exactly the vertices of degree two in the disjointness graph. Their neighbours are exactly the $L$ facets, and the remaining vertices are the $H$ facets. Each $L_i$ has a unique $H$ neighbour, and each $B$ has its own pair of $L$ neighbours. Thus the auxiliary graph recovers $G$ on the $H$ vertices, and its action there determines the full action on the facets. Every graph isomorphism acts by a coordinate permutation, and every face is an intersection of facets, proving the face lattice assertion.

A projective transformation fixing all facets fixes their hyperplanes. In homogeneous coordinates $z_0,z_i$ with $x_i=z_i/z_0$, any linear representative must have
$z'_i=c_i z_i$ and $z'_0-z'_i=b_i(z_0-z_i)$.
Comparison for distinct $i$ forces $b_i=c_i$ all equal. Thus the transformation is the identity, proving the remaining assertions.


## 3. Exact and stable recovery at the Penrose mass

Assign one barycentric coordinate per facet. Use the following scaled slacks to embed $Q_G$ in $\Delta^{K-1}$.

$$
\lambda_{L_i}=\frac{(6+2d_i)x_i}{3K},\qquad
\lambda_{H_i}=\frac{6(1-x_i)}{3K},\qquad
\lambda_{B_{ij}}=\frac{3-2x_i-2x_j}{3K}.
$$

The sum is one since each $x_i$ cancels and $6v+3e=3K$. Put $c_i=3/(3+d_i)$. The image $C_G$ is exactly the simplex section with rows

$$
r_i=c_i\lambda_{L_i}+\lambda_{H_i}-2/K,\qquad
r_{ij}=3\lambda_{B_{ij}}-\lambda_{H_i}-\lambda_{H_j}+1/K
\tag{2}
$$

equal to zero. This follows by substituting $x_i=1-K\lambda_{H_i}/2$. The rows meet the bound in §1. Use (1) with the same $\epsilon$ for all graphs, and write $D_G=\mathcal D/(2\epsilon)$.

By §2 every face lattice isomorphism of admissible loci lifts uniquely to an ambient coordinate permutation carrying one locus onto the other. Indeed the embedding is equivariant under graph isomorphisms and each simplex coordinate vanishes on a distinct facet. Such permutations preserve $D_G$ everywhere by (2).

**Two-density test.** For graphs with equal $K$, let $\pi$ be any bijection of the $K$ coordinates. Then either $\pi$ is induced by a graph isomorphism or

$$
\max_{\lambda\in T_K}
\left|D_G(\lambda)-D_{G'}(\pi\lambda)\right|\ge\frac1{2K},
\qquad
T_K=\{e_u\}_u\ \cup\
\left\{\frac{e_u+e_w}{2}:u\ne w\right\},
\tag{3}
$$

where $e_u$ denotes a simplex vertex. Thus if the error of each unnormalized defect reading is strictly below $\epsilon/(4K)$, the threshold $\epsilon/(2K)$ on the maximum observed difference separates correct from incorrect permutations.

Here are the details. We have $K\ge12$, $3+d_i\le K$, $3/K\le c_i\le3/5$. At pure $B,H,L$ vertices respectively, $D_G$ equals $3+1/K$, equals $1-1/K$, or is at most $3/5$. This identifies the three types with the claimed gap. For the following table each pair means the equal mixture of the indicated distinct densities.


| Pair | Relation | Value if true | Value if false |
| --- | --- | --- | --- |
| $H_i,H_j$ | $ij\in E$ | $1-1/K$ | $1/2-1/K$ |
| $B_{ij},H_k$ | $k\in\{i,j\}$ | $1+1/K$ | $3/2+1/K$ |
| $L_i,H_j$ | $i=j$ | $(1+c_i)/2-2/K$ | $1/2-1/K$ |

For the first row the largest absolute edge residual comes from an edge meeting as many of the selected vertices as possible. The vertex residuals are bounded by $1/2-1/K$. In the second row the selected edge dominates all other rows of (2). In the third row an edge at $j$ supplies $1/2-1/K$, and only the vertex residual with both coordinates selected can exceed this. The excess in that case is $c_i/2-1/K\ge1/(2K)$. Thus a bijection beating the gap must preserve adjacency, edge incidence and the pairing between the two copies of each vertex. This proves (3).

For clarity, the comparison is between functions on parameter sets, even though every admissible parameter at strict equality here gives the same density one. The variation of negative curvature away from the admissible set provides the additional measurements.

## 4. Removing the graph restrictions

We give the details so that the exact correspondence on isomorphisms, including automorphisms, is transparent. Start with any finite relational structure in a fixed finite signature. Ordinary graphs can just be used as graphs in the following first step.

Make a coloured graph with an element vertex for each element and a tuple vertex for each tuple of each relation, coloured by the relation. For every tuple entry use a distinct intermediate vertex coloured by position, joining the tuple vertex to its specified element. These types of colours are disjoint. Repetitions cause no ambiguity. A relation is a set, so any structure isomorphism gives a unique extension, and conversely the element map of a colour-preserving isomorphism is a structure isomorphism. Different sorts of elements can have different colours.

Adjoin a single isolated vertex of a fresh colour, ensuring a nonempty graph even for empty input. Subdivide every edge once with another fresh colour. This preserves the isomorphisms and gives a triangle-free graph. To remove colours, attach to each vertex five disjoint auxiliary graphs by one new bridge each. Each auxiliary graph consists of two endpoints joined by three internally disjoint paths of lengths $2,3,s$ for an integer $s\ge4$. The bridge goes from the original vertex to one of these endpoints. Use five different lengths $s$ assigned to the vertex colour, with disjoint lists for distinct colours.

In the result the old vertices are exactly those of degree at least five. Removing them exhibits the attached graphs, and the bridge root and distinct lengths leave no nonidentity symmetry inside an attachment. Their lengths recover the colours. The result is triangle-free, with minimum degree at least two, and all isomorphisms extend uniquely at each step. For a fixed signature its numbers of vertices and edges are bounded by a constant times one plus the total size of the element and relation lists, counting tuple positions. For ordinary graphs the bound is linear in one plus the number of vertices and edges.


## 5. Ordered tensors and flags

Fix a finite field $F$ with $q$ elements. Take a trilinear form $T:X\times Y\times Z\to F$ with ordered modes. In each mode allow an unordered direct sum of blocks, each with a strictly increasing flag from zero to the whole block. An isomorphism consists of invertible linear maps of the modes carrying blocks to blocks and their flags in order, and preserving the trilinear form. Taking a single block in each mode with only the trivial flag gives ordinary tensor isomorphism. No field automorphisms or permutations of modes are included.

Use a sort of blocks per mode and, for each block, its set of vectors with the membership relation. For the third mode use **dual** blocks and the reversed annihilator flags. Include the addition relation and the graph of multiplication by each scalar within every block. To mark a flag, introduce a linearly ordered set of levels local to its block with the level membership relation for vectors. These are fixed-arity relations with a fixed signature, since the ordering can be recorded by pairs and each level has a block. Isomorphisms on a block are precisely linear isomorphisms carrying the flag in order. Each determines the level map uniquely. On a dual block the map is uniquely $(C^{-1})^*$ for a primal block isomorphism $C$, with the required flag condition by double annihilation.

For every triple of blocks $U\le X$, $V\le Y$, $W\le Z$, include in one further relation all triples

$$
(x,y,\zeta),\qquad x\in U,\quad y\in V,\quad
\zeta=T(x,y,\cdot)|_W\in W^* .
$$

Vectors are tagged by their blocks, including zero vectors. Preservation by $A,B,(C^{-1})^*$ means precisely
$T'(Ax,By,Cz)=T(x,y,z)$ on these blocks. Trilinearity extends the equation to the whole spaces. This proves the correspondence in both directions and the inverse transpose convention respects composition.

For a mode $M$ write $s_M=\sum_{U\text{ in }M}q^{\dim U}$, and let $b_Z$ be the number of third-mode blocks. Assume nonzero blocks. Counting elements and relations gives a number of densities in §3 bounded by

$$
O_q\left(1+\sum_{U\text{ over all blocks}}q^{2\dim U}+b_Z s_Xs_Y\right).
$$

Indeed the addition relation costs the square of the block cardinality, the flag data fit within the same bound, and the evaluation relation has exactly $b_Zs_Xs_Y$ entries. This avoids the factor $s_Z$ in a full value table. The same argument allows any previously designated mode to serve as the output. For three single blocks of dimension $d$ the bound is $O_q(q^{2d})$. For maximum block dimension logarithmic in total dimension the bound is polynomial in total dimension.


## 6. Four densities and intrinsic topology

Fix dimension three, a horizon area $A>0$ and a mass $m>P(A)$, or $m=P(A)$ allowing ties in outer minimization. We now take **four densities** for every input, including the tensor inputs of §5. Using the simultaneous choice of background in [the mixture classification, §1](../MassAndCurvature/Mixtures.md), the scale and common density profile off a prescribed interior ball may be fixed independently of the input. The isomorphisms in this version are intrinsic homeomorphisms of the admissible sets modulo isotopy through homeomorphisms. We impose no extension condition to the surrounding simplex.

Let $G$ be the simple graph already produced by §4, of order $v\ge4$. To avoid any ambiguity from degree-two vertices, take its join with the complement of the tree consisting of three paths of lengths $1,2,v+1$ attached at one common endpoint. A join adds every edge between the two graphs. The complement of the result is the disjoint union of the complement of $G$ and that tree. The tree is rigid by the unique branching point and the different arm lengths. Its order is $v+5$, strictly larger than every other component. Consequently the isomorphisms of the resulting graphs are precisely the extensions of those of $G$. Every vertex now has degree at least three.

Embed this last graph in the interior of $\Delta^3$ by placing vertices at distinct points of a small affine copy of the moment curve $(t,t^2,t^3)$ and using straight edges. The Vandermonde determinant gives affine independence of any four points, excluding intersections of disjoint edges, and no three points are collinear. Thus the resulting closed subset is a topological realization of the abstract graph. By the classification cited above, since the simplex and the exterior both have dimension three, this subset occurs exactly as the admissible locus. Every mixture has mass $m$, area $A$ and the two horizon properties. Above the bound the horizon can be strictly outer minimizing for every mixture.

The vertices of the closed set are exactly the points without an open-interval neighbourhood. The components left after deleting them are the open edges. A homeomorphism therefore gives an abstract graph isomorphism. Its vertex map stays fixed under isotopy because the vertex set is finite. Conversely a graph isomorphism extends linearly on each edge, and any other homeomorphism with the same vertex map is isotopic to this extension. In interval coordinates matching the given endpoints, linearly interpolate each increasing interval homeomorphism with the identity. The interpolations agree on vertices, remain homeomorphisms and give an isotopy. This proves the exact correspondence under composition.

Here the number of parameters is fixed but the locus may have arbitrarily many edges. At strict equality the affine sections of §3 instead record the isomorphisms by their faces and even by the finite scalar measurements in (3).

