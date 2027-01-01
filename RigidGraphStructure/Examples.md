# A classical spectral consequence and a rigid family

**Theorem.** For every fixed rational $R\ge0$, isomorphism and full automorphism group recovery are in deterministic polynomial time on all simple graphs whose adjacency eigenvalues outside $[-R,R]$ are simple. There is no multiplicity condition inside the band. The graph class is recognizable in polynomial time.

**Proof.** Check the characteristic polynomial and the multiplicities of its real roots by square-free decomposition and real-root isolation. For each root outside the band use the associated rank-one projector as in [Spectra, Section 5](Spectra.md). Its cloud is contained in a real line. The group of isometries on the distinct points has order at most two. In the nonsingleton case the images of the two endpoints determine every other point. Maps can be found and checked by exact distance comparisons, including for irrational eigenvalues. Thus the classical argument of Spectra applies directly. The rationality assumption in its case 1 was only used to bound the group order for higher-dimensional clouds.

Indeed for equal codes $w=e_x-e_y$ lies in the omitted spectral space and $\|Aw\|^2\le 2R^2$. Equitable refinement, block complementation and [Components](Components.md) therefore use constant branching. The name group at each refinement is a subgroup of a product of groups of order at most two. [Cosets, Theorem 1](Cosets.md) handles the unordered lists, including all the connected components of the remaining exception graph. The only string algorithm needed is [Luks's bounded-composition-factor algorithm](https://doi.org/10.1016/0022-0000(82)90009-5). $\square$

This proof also works for individually named rectangular blocks with all singular values greater than $R$ simple, by [Spectra, Section 7](Spectra.md). The relevant one-dimensional clouds then come from left singular spaces.

**Bounded algebraic degree for the repeated exterior roots.** One may also allow repeated eigenvalues outside the band if their multiplicities and their degrees over $\mathbb Q$ are both bounded by constants. There is still no degree bound on simple roots. The Gram matrix of a repeated exterior cloud has entries in $\mathbb Q(\lambda)$ by the projector formula. In a basis of differences from its centroid the isometry group embeds in $\mathrm{GL}_d(\mathbb Q(\lambda))$ for bounded $d$, by the Gram equations. Restriction of scalars embeds this in a rational linear group of bounded dimension. The lattice argument in [Spectra, Section 4](Spectra.md) now bounds the group order uniformly. Find the cloud maps by trying all images of an affine basis in the fixed dimension. For the domain test one may check degrees by rational polynomial factorization. Alternatively just compute and test the group order on each bounded-dimensional cloud, which suffices regardless of algebraic degree.

## Unbounded multiplicities of both signs on rigid graphs

Let $H_0$ be a connected rigid cubic graph, available by [Frucht's construction](https://doi.org/10.4153/CJM-1949-033-6). Obtain $H_{j+1}$ from $H_j$ by replacing each vertex $v$ by a triangle on its three incident edges and joining the two occurrences of each old edge by a matching edge. This is a connected simple cubic graph of triple the order. Its only triangles are the inserted triangles. Indeed a matching edge has no common neighbor at its ends. Contracting the triangles recovers $H_j$, and fixing every triangle setwise fixes every matching edge and its individual endpoints since the old graph is simple. Thus all the $H_j$ are rigid.

If the old graph has order $m$, assign a real variable to each oriented edge, antisymmetric under reversal and with zero sum at each vertex. The space has dimension at least $3m/2-m=m/2$. With the value at new vertex $(v,vw)$ equal to the variable on $v\to w$, the two triangle neighbors sum to its negative and the matching neighbor gives another negative. Thus $-2$ has multiplicity at least $m/2$ in the new graph.

If $x$ is a $-2$ eigenvector on the old graph, set
$$
 z_{(v,vw)}=(\alpha+1)x_v+x_w,\qquad \alpha=(1+\sqrt5)/2.
$$
The sum over the two triangle neighbors is $2\alpha x_v-x_w$, and the matching neighbor contributes $(\alpha+1)x_w+x_v$. This totals $\alpha z_{(v,vw)}$ since $\alpha^2=\alpha+1$. The assignment is injective by the two orientations of each edge, since $(\alpha+1)^2\ne1$. Thus both $-2$ and $\alpha$ have multiplicities tending to infinity in $H_j$.

For odd $l\ge3$ let $T$ be the tree with one vertex of degree three and arms of lengths $1,2,l$. The distinct lengths give rigidity, its order is odd and it has no equal open neighborhoods. Its spectrum is simple. To verify this, if a putative eigenspace has dimension at least two, it contains a nonzero vector vanishing at the center. Each nonzero arm must carry a path eigenvector with nonzero first coordinate by the path recurrence. At least two arms must be nonzero by the equation at the center. The paths of lengths $1$ and $2$ have disjoint spectra, so at most two arms can be active for any eigenvalue. Moreover, when an arm has that eigenvalue, **every** full eigenvector vanishes at the center. Taking the inner product of the arm equation with that path eigenvector forces this, since the first coordinate is nonzero. Hence the space is confined to at most two one-dimensional arm spaces with the nontrivial center equation, giving dimension at most one. The tree has eigenvalue zero by bipartiteness and odd order.

Write $m=|V(H_j)|$. On $V(T)\times V(H_j)$ use adjacency
$$
 A=A_T\otimes(J_m-I_m)+I_{|V(T)|}\otimes A_{H_j}.
$$
Thus a tree edge gives a complete bipartite graph with a matching removed. On vectors constant within fibers the matrix is $(m-1)A_T+3I$, of simple spectrum. On the orthogonal complement it is the restriction of $-A_T\otimes I+I\otimes A_{H_j}$, of norm at most six by the degree bounds. This proves the theorem's hypothesis with $R=6$. Tensoring a zero eigenvector of $T$ with the indicated eigenvectors of $H_j$, which are perpendicular to constants, retains the two unbounded multiplicities.

Finally two rows from one fiber differ in at most $6+2\deg_T(v)\le12$ places. Different fibers have distinct tree neighbor sets. In a fiber indexed by their symmetric difference one row has $m-1$ ones and the other has at most three. Their distance is therefore at least $m-4$. For $m>16$ the fibers are recovered by the threshold $12$. Every automorphism induces a tree automorphism, then fixes each fiber and restricts to an automorphism of its rigid cubic graph. Consequently the whole graph is rigid. The minimum degree is at least $m+2$, and both the number and size of the fibers can tend to infinity.

The family illustrates the spectral scope. It does not give a lower bound for other isomorphism algorithms.
