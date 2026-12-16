# One polarized surface for all projective schemes over algebraic numbers

**Research manuscript for independent review**

## 1. Statement and strategy

**Theorem.** There is a smooth connected complex projective surface $S$ with a fixed ample integral polarization $H$ having the following property. Let $W_0$ be any nonempty connected projective scheme over $\overline{\mathbb Q}$. Then $W=W_0\times_{\overline{\mathbb Q}}\mathbb C$ is isomorphic, as a scheme, to an entire connected component of a projective Gieseker moduli scheme on $(S,H)$. All its points represent slope-stable vector bundles. The Hilbert polynomial can depend on $W_0$. The surface can be taken simply connected, with $(S,H)$ defined over $\mathbb Q$.

A varying-surface theorem of [Ganz](https://hexagonmath.org/2612.01901v1) realizes arbitrary complex projective schemes and imposes additional geometry on the surface. We ask what can be done with a single polarized surface. The restriction on the field of definition matters. A fixed polarized surface has only countably many Hilbert polynomials and finitely many connected components for each, whereas complex elliptic curves alone have uncountably many isomorphism classes.

The first step builds on the description of projective schemes by quiver Grassmannians. See [Reineke](https://arxiv.org/abs/1204.5730) and [Hille](https://arxiv.org/abs/1505.06008). The extra requirement is to let the matrices in that description be part of a representation while preventing their deformation. A diagonal operator with simple spectrum and a cyclic vector allow discrete choices of permutations and subsets in arbitrarily large dimensions. These choices suffice to specify arbitrary integer matrices using a bounded number of operations.

We convert the resulting fixed system of relations to commutative diagrams on a fixed Boolean lattice. We arrange a stability inequality in which the cost of failing to preserve a subspace is measured by the rank of the failure. This quantitative version permits one polarization to work in all ranks. Finally we realize the diagrams by iterated extensions of finitely many line bundles and give an inverse to the construction on all local Artin deformations.

We work over $\mathbb C$ unless otherwise indicated. A family of representations uses locally free modules at its vertices. Subspaces in families mean locally direct summands of specified ranks. We test deformations on a local Artin $\mathbb C$-algebra $R$ with residue field $\mathbb C$.

## 2. Two operators encoding a projective scheme

Choose a number field $K$ over which a projective embedding and its equations are defined. View the resulting $K$-scheme as a scheme over $\mathbb Q$ by composition with $\operatorname{Spec}K\to\operatorname{Spec}\mathbb Q$. It is projective since the latter morphism is finite. After extension to $\mathbb C$ it is a disjoint union over the embeddings of $K$, with $W$ one open and closed summand. This allows us to use rational equations.

After a Veronese embedding we can use just homogeneous quadrics. Indeed, take the Veronese degree at least the largest generator degree of the homogeneous ideal and at least one. The equations on the Veronese image are then generated as an ideal sheaf by linear forms obtained by multiplying the original generators by monomials up to that degree. On each coordinate chart these recover the original equations. Replace each linear form by all its products with the new coordinates. The Veronese image itself is cut out by quadrics since two products of degree-$d$ monomials of identical total multidegree can be transformed into one another by exchanges between pairs of factors. Such exchanges generate the kernel of the monomial presentation, by grouping terms of a polynomial by multidegree.

Write $U$ for the rational coordinate space, $h=\dim U$, and $Z\subseteq\operatorname{Sym}^2 U\subseteq U\otimes U$ for the common kernel of the functionals corresponding to the quadrics. Use the symmetric tensors convention. The scheme before selecting the summand is parametrized by lines $\ell\subset U$ and $z\subset Z$ subject to

$$
c_i(z)\subseteq\ell\qquad(1\le i\le h),
$$

where $c_i$ contracts the first factor by coordinate $i$. Indeed the contraction conditions put $z$ in $U\otimes\ell$ and symmetry then puts it in $\ell\otimes\ell$. The lines $z$ and $\ell\otimes\ell$ coincide since both are subbundles of the ambient tensor product and inclusion is an isomorphism on fibres. Conversely $\ell\otimes\ell$ lies in $Z$ exactly when the quadrics vanish. This works over arbitrary bases by locally splitting off $\ell$.

Take the direct sum

$$
D_0=U\oplus Z_1\oplus\cdots\oplus Z_h
$$

with copies of $Z$. Let $A_0$ act by distinct positive integer scalars on these blocks. Choose $B_0$ with blocks $Z_i\to U$ given by $c_i$ and $Z_i\to Z_{i+1}$ given by the identity with cyclic indices, all other blocks zero. Clear denominators in $B_0$ by a common nonzero multiple. Invariance under $A_0$ splits an invariant subbundle by its polynomial spectral projectors. Take rank one in each block, a locally constant condition. Invariance under $B_0$ identifies successive lines and imposes precisely the contractions above. Thus we need a common invariant subspace of rank $h+1$ for two integer matrices. Padding both operators by a zero block and requiring rank zero on this extra eigenspace of $A_0$ changes nothing. All these ranks persist on Artin deformations.

### Example with arbitrary nilpotence order

For $m\ge2$ take coordinates $x_0,\ldots,x_{m-1}$ and the quadrics $x_i x_j=x_0 x_{i+j}$ for $0\le i,j<m$, with $x_k=0$ for $k\ge m$. The hyperplane $x_0=0$ misses the scheme since every coordinate would square to zero there. Setting $x_0=1$ gives $x_i=t^i$ for $t=x_1$, and the equation at $(1,m-1)$ gives $t^m=0$. Conversely these relations imply every quadric. The scheme is $\operatorname{Spec}\mathbb C[t]/(t^m)$.

Here $Z$ consists of symmetric arrays with entries $z_{i+j}$, interpreted as zero beyond the range. Over $\mathbb C[t]/(t^m)$ put $z_i=t^i$. Row $j$ is $t^j$ times the line generator $(1,t,\ldots,t^{m-1})$, so all the contraction conditions hold. Over $\mathbb C[t]/(t^{m+1})$ the last entry of row one misses the required value by $-t^m$. Even correcting the coordinate $t$ by a multiple of $t^m$ cannot cancel its $m$-th power in this ring. Thus the distinction between successive orders is already visible in the invariant-subspace equations.

## 3. A fixed finite system of maps

A system here consists of a finite directed graph with equations between sums of paths with integer coefficients. Identities are allowed. We construct **one** such system carrying a family for each $W$. The system has a distinguished one-dimensional vertex $o$. At every point its whole representation is generated from $o$ by following arrows and taking linear spans.

### Rigid shifts, subsets and permutations

Use a space $V$ of dimension $N$, a column $e:o\to V$, a row $f:V\to o$ and endomorphisms $S_+,S_-,D$ of $V$. In matrix identities $1$ denotes the identity of the indicated space. Impose

$$
De=0,\quad DS_+-S_+D=S_+,\quad fe=1,\quad fS_+=0,
$$

$$
DS_--S_-D=-S_-,\qquad S_+S_-=1-ef.
$$

Use the open set where $e,S_+e,\ldots,S_+^{N-1}e$ form a basis after trivializing $o$. In that basis $D$ is diagonal with entries $0,\ldots,N-1$. The next column $S_+^Ne$ vanishes since it would have eigenvalue $N$. The equations now give the forward and backward shifts with zeros at the ends and the first coordinate row. For the backward shift the commutator allows only entries one step above the diagonal, and the product fixes them. These conclusions hold over $R$ because nonzero integer differences are units. Two choices of basis of $o$ change the frame by a common scalar. The cyclic basis condition is automatic on deformations of a point where it holds.

A variable $E$ with $ED=DE$ and $E^2=E$ can be any diagonal zero-one matrix, and is rigid at that choice since a local ring has only trivial idempotents. An invertible variable $P$ with inverse included among the arrows is required to satisfy

$$
(PDP^{-1})D=D(PDP^{-1}),\qquad P u=u,\qquad (1-S_+)u=e.
$$

The column $u$ consists of ones. The first condition makes $PDP^{-1}$ diagonal. On an Artin deformation of a chosen permutation, the entry of $P$ in the chosen position in each row is a unit. The equation $(PDP^{-1})P=PD$ fixes the corresponding diagonal value, forces all other entries of that row to vanish and $Pu=u$ makes the remaining entry one. This proves rigidity. All inverses used below have both inverse identities imposed.

### Integer matrices in a bounded number of operations

Let $C$ be any integer matrix of size $d$ and allow padding to size $N$. Use one position, called a wire, for each of the $|C_{ij}|$ copies of the contribution from coordinate $j$ to coordinate $i$. Order the input positions in $d$ consecutive groups, one per column, and the output positions in $d$ consecutive groups, one per row. Include one unused position for each empty group and add unused positions to reach the same $N$ on each side. We may take $N$ arbitrarily large above these two requirements, assigning extra positions to the last group.

In either ordering let $F$ project onto the first positions of the groups and let $P$ permute the first $d$ standard vectors onto these positions in order. The matrix

$$
R_F=(1-(1-F)S_+)^{-1}FP
$$

repeats the first $d$ input coordinates on their groups and ignores the others. Indeed the defining recursion restarts at each first position and copies the preceding value elsewhere. The inverse exists because the shift with resets is strictly lower triangular. Using $S_-$ and $P^{-1}$ gives the transpose explicitly as $P^{-1}F(1-S_-(1-F))^{-1}$. Choose a permutation $J$ taking input wires to the corresponding output wires, matching the unused positions arbitrarily. Let $E_+,E_-$ be diagonal projections selecting the positive and negative output wires, with no unused positions selected. Then

$$
R_{\rm out}^{\,t}(E_+-E_-)J R_{\rm in}
$$

is $C$ padded by zeros. This formula uses a fixed number of projections, permutations and inverse variables. Every integer in an entry of $C$ is accounted for by repeated wires. Only the dimensions and the rigid choices depend on $C$.

### The variable quotient

Apply the formula twice on one sufficiently large $V$ for $A_0,B_0$ of Section 2, using independent choices and a common padding, to get $A,B$. Use a quotient arrow $\pi:V\to Y$ and two loops $A',B'$ on $Y$ with

$$
\pi A=A'\pi,\qquad \pi B=B'\pi .
$$

Take the family of quotients by the invariant subspaces of Section 2 over the chosen summand $W$. Surjectivity persists on deformations, and the two induced maps are unique. Up to isomorphism a quotient is determined by its kernel. That kernel is unambiguously defined in the cyclic frame since multiplying the whole frame by a scalar preserves each submodule. The only other variables are uniquely determined or rigid at the choices made. It follows that distinct closed points give nonisomorphic representations and that all deformations up to isomorphism over $R$ correspond naturally and bijectively to maps $\operatorname{Spec}R\to W$ with the prescribed closed point. This includes the case of a nonreduced summand. Choosing the standard frame and universal quotient gives an actual family. Generation follows from the cyclic basis and surjectivity of $\pi$.

The open conditions and choices of discrete data describe a neighbourhood for deformation purposes. We need no equations of increasing length to force the cyclic basis and no test excluding other discrete choices globally.

## 4. From equations to a fixed poset

We will use diagrams on finite posets, with one map for each comparable pair, preserving identities and composition. Some maps are marked and required to be isomorphisms. We require the following generation property. A subdiagram preserved also by the inverses of the marked maps and containing the distinguished line is the whole diagram.

### Removing addition

Convert the system of Section 3 to relations $gf=h$ on arrows, allowing identities. Introduce intermediate arrows for products. Move negative terms across each equality and perform addition two terms at a time. For $a,b:U\to V$ use an extra vertex of dimension $2\dim U$ with arrows $i_j:U\to U\oplus U$ and $p_j:U\oplus U\to U$ for $j=1,2$. Impose $p_j i_j=1$ and $p_j i_k=0$ for $j\ne k$. Every zero arrow is represented by a composite through a vertex of dimension zero. The combined inclusions and projections are inverse by the dimension choice, also over local Artin rings since a square matrix with a left inverse is invertible. Impose $p_j\Delta=1$ and $r i_1=a,\ r i_2=b$. Then $r\Delta$ supplies $a+b$. Equality of two arrows is composition with an identity. The extra spaces and maps are determined up to canonical isomorphism given the original representation. The new vertices are generated by the inclusions, so generation is retained.

### Three levels

Make three vertices $x_0,x_1,x_2$ for each vertex $x$. For each arrow $a:x\to y$, including one identity at each vertex, make edges $a_{ij}:x_i\to y_j$ for $0\le i<j\le2$. Mark the identity edges as invertible. For each equation $ba=c$ make a triangle with edges $a_{01},b_{12},c_{02}$ and impose commutativity. Include also triangles for the two unit laws for every arrow, including identities. Identifying the three copies along the marked edges is consistent by the identity triangles. The two unit triangles give equality of the three copies of each arrow. We recover exactly the original system. This construction uses distinct edges even when their endpoints agree.

Let $P$ be the poset of all these vertices, edges and triangles ordered by face inclusion. A triangle has three distinct vertices and three distinct edges, by level. No identification merges two faces of a single triangle. Its lower interval is therefore the usual nonempty face poset of a triangle. Assign to a cell the space of its last vertex, meaning the vertex of largest level. For each face inclusion use the map between the two last vertices in the larger cell, or the identity if they agree. These maps compose by commutativity. Mark all inclusions from the last vertex to its cell and the inclusions from the initial vertex to an identity edge.

Conversely, in a diagram on $P$ identify each cell with its last vertex via the marked map. The other endpoint of an edge supplies its arrow. In particular, for an identity edge both endpoint inclusions are marked, so the recovered arrow is invertible. In a triangle with vertices $x_0,y_1,z_2$ the two edges ending at $z_2$ map by the identity into the triangle after identification. The remaining edge maps by $b_{12}$, as follows by composing from $y_1$. Composing from $x_0$ gives precisely $b_{12}a_{01}=c_{02}$. Thus no additional arrows are free. A subdiagram preserved by marked inverses corresponds to subspaces at the original vertices preserved by the original arrows. The generation property follows, using $o_0$ for the distinguished line.

All identifications above are functorial up to isomorphism, use finite diagrams independent of the dimension choices, and work over $R$. Marked maps remain invertible under any deformation. In particular the point separation and deformation conclusions of Section 3 hold for the diagrams on $P$ even when taking deformations in the category of all diagrams.

## 5. Boolean diagrams and a rank estimate

Write $\mathcal K$ for the poset of nonempty chains in $P$, ordered by inclusion. Its elements have sizes one, two or three and will be called vertices, edges and triangles in this section. It is an order-convex subset of the Boolean lattice on the elements of $P$. Pull back a diagram along the maximum map $\sigma\mapsto\max\sigma$. Thus for a chain $\sigma$ the inclusion of the singleton $\{\max\sigma\}$ into $\sigma$ gives an isomorphism.

This step is reversible on deformations. Identify each chain with its maximum by that isomorphism. From the edge $\{x,y\}$ recover the arrow $x\to y$ when $x<y$ in $P$. Composing into $\{x,y,z\}$ from each vertex for $x<y<z$ forces the maps on its faces and exactly the composition law for this triple, just as in Section 4. In particular marked comparisons of $P$ can be recognized on these edges.

### Weights on chains

First give each triangle weight $-1$ and each edge weight $-2$. Assign positive contributions to the singleton weights as follows.

* For each triangle add one to its last vertex.
* For each edge $x<y$ unmarked in $P$, add two to $y$.
* For each marked edge add one to each endpoint.
* Add one to the distinguished vertex $o_0$.

Call the resulting singleton weights $t_x$, allowing zero. The total weight times dimension, summed over all chains, is one by cancellation on the indicated isomorphisms.

For a subdiagram, split an edge contribution of $-2$ into two contributions of $-1$ and pair each negative unit with the corresponding positive unit at a singleton. Each pair gives a nonpositive sum. Indeed the indicated map from the singleton to the chain is an isomorphism on the full spaces. If the weighted sum of subdimensions is positive, integrality forces the distinguished line to be present and every paired dimension to agree. The subspaces on chains are then identified with their last vertices. Subspaces at vertices respect all arrows of $P$ and the inverses of its marked maps, since both endpoints of each marked edge give equalities. Generation implies fullness. Thus every proper subdiagram has weighted sum at most zero.

### Making the weights affine on a Boolean lattice

The surface construction will allow only weights of the form $\theta_I=\theta_*+\sum_{i\in I}u_i$. We enlarge the lattice by a fixed finite number of coordinates. Choose an integer $l$ so large that

$$
2l+1-\deg(x)>t_x
$$

for every singleton, where $\deg(x)$ counts incident edges of $\mathcal K$. On the original coordinates use the weight $3l+2-(l+1)|I|$, giving $2l+1,l,-1$ on the three sizes.

For each edge $e=\{x,y\}$ introduce a fresh coordinate $k_e$ of coefficient $-(2l+2)$. Add copies of $\{x\},\{y\},e$ with $k_e$ adjoined, copying their diagram and using identity vertical arrows. The weights in the copy are $-1,-1,-l-2$. This changes the effective edge weight to $-2$ and lowers the singleton weights by their degrees. For each singleton add one more private coordinate and just the copy of that singleton with identity vertical arrow. Choose the coefficient so that the copy has weight $t_x-(2l+1-\deg(x))<0$. The effective weights are now precisely those above.

The enlarged set of indices is order-convex. An interval ending at a copy and starting at an original index lies entirely in the original downset of that cell and its copy. Indices with distinct private coordinates are incomparable. Extend the diagram by zero everywhere else in the full Boolean lattice. Order-convexity ensures functoriality. No new deformation parameters occur. Zero spaces stay zero and each vertical isomorphism persists, forcing the copied maps by commutativity. This gives one fixed number $m$ of Boolean coordinates and fixed integral affine weights. Neither depends on $W$.

For any subdiagram the dimensions on a copy dominate those below it, and every copy weight is strictly negative. Hence its weighted sum is bounded above by that on the original chains with the effective weights. If the original part is full then so are all copies. We conclude, for every diagram $V$ constructed above,

$$
\sum_I\theta_I\dim V_I=1,\qquad
\sum_I\theta_I\dim W_I\le0\quad\text{for every proper subdiagram }W_\bullet.
$$

### Arbitrary subspaces

For arbitrary subspaces $W_I\subseteq V_I$ and each cover arrow $I\to J$ put

$$
\delta_{IJ}=\dim((f_{IJ}(W_I)+W_J)/W_J),\qquad
\Delta=\sum_{I\to J}\delta_{IJ}.
$$

Generate a subdiagram $\widehat W$ by taking at each vertex the sum of the images from all smaller or equal vertices. On one directed path the image of the initial subspace modulo the final subspace has dimension at most the sum of the arrow discrepancies along the path. This follows by induction since postcomposition cannot increase the dimension of an error space. There is just one composite for each comparable pair. Thus $\dim\widehat W_I-\dim W_I\le 2^m\Delta$. For a proper collection of subspaces, meaning at least one is proper, we obtain

$$
\sum_I\theta_I\dim W_I\le B\Delta,\qquad
B=1+2^m\sum_I|\theta_I|.
$$

Indeed when $\Delta=0$ we have a proper subdiagram. Otherwise the generated subdiagram has weighted sum at most one, and $1\le\Delta$. This estimate is independent of every vertex dimension.

## 6. A fixed surface for a Boolean diagram

A Boolean diagram consists of spaces $V_I$ indexed by subsets of $\{1,\ldots,m\}$ and maps $f_{IJ}$ along arrows $I\to J=I\cup\{i\}$, with every square commuting. Take $m\ge2$, adding unused coordinates if necessary. The number of axes and the integer weights

$$
\theta_I=\theta_*+\sum_{i\in I}u_i
$$

are fixed. All ranks may vary. We give the geometric construction and a uniform slope estimate.

### The line bundles and the cuts

Let $T$ be the blowup of the plane at three distinct points. Write $P$ for the pullback of a line and $E_i$ for the exceptional curves. Put

$$
L=\mathcal O_T(E_1-E_2-E_3),\qquad A=tP-2E_1-E_2-E_3,
$$

where $t$ is large enough that $A$ is ample, by relative ampleness of the negative weighted exceptional divisor. Then $A\cdot c_1(L)=0$. Neither $L$ nor its inverse has sections. Indeed any effective divisor of zero $P$-degree is supported on the exceptional curves. Serre duality gives vanishing of both second cohomology groups, since $K_T\pm c_1(L)$ have negative $P$-degree. As $T$ is rational, $\chi(\mathcal O_T)=1$ and the higher cohomology of $\mathcal O_T$ vanishes. Using $c_1(L)^2=-3$ and $K_T\cdot c_1(L)=1$, Riemann–Roch gives $\chi(L)=-1$ and $\chi(L^{-1})=0$. Thus $L$ has just one cohomology group of dimension one, in degree one, and $L^{-1}$ is acyclic.

On $X=T^m$ take $A_X=\sum_i\operatorname{pr}_i^* A$ and set $L_I=\bigotimes_{i\in I}\operatorname{pr}_i^*L$. Künneth gives

$$
\operatorname{Ext}^k_X(L_I,L_J)=
\begin{cases}
\mathbb C & I\subseteq J,\ k=|J|-|I|,\\
0 & \text{otherwise}.
\end{cases}
$$

Cut successively by smooth connected divisors of sufficiently large degrees in the indicated ample class to reach a smooth projective surface $S$. Denote the restricted class by $C=A_X|_S$, and continue to write $L_I$ for restrictions. At every cut $Y\subset Z$ down to and including the surface, the groups $H^j(Z,L_I^\vee\otimes L_J(-Y))$ vanish for $j\le2$, by Serre duality and Serre vanishing since $\dim Z\ge3$. Choose the degrees in succession for this finite list and apply Bertini. Thus restriction preserves Hom and $\operatorname{Ext}^1$ and injects $\operatorname{Ext}^2$. One further large degree $b$ with $bC$ very ample can be fixed so that restriction from $S$ to any smooth connected $\Gamma\in|bC|$ preserves Hom and injects $\operatorname{Ext}^1$ for these pairs, using the same argument with $j\le1$.

Put $B_i=c_1(L_{\{i\}})|_S$. On $S$ we have $B_i\cdot C=0$ and $B_i\cdot B_j=0$ for $i\ne j$, while $B_i^2=-\lambda$ for a common positive integer $\lambda$. Indeed the surface class on $X$ is a positive multiple of $A_X^{2m-2}$, so a mixed pairing includes the factor $A\cdot c_1(L)=0$, and the diagonal includes $c_1(L)^2=-3$ with a common positive coefficient. Choose a fixed ample integral class

$$
D=t'C-\sum_i u_i B_i
$$

by taking $t'$ large. For any positive integer $M$, the polarization $H=MC+D$ then satisfies

$$
\deg_H L_I=\lambda(\theta_I-\theta_*).
$$

Indeed $B_i\cdot D=\lambda u_i$ and $B_i\cdot C=0$. The constant shift is common to all factors. The freedom in $M$ will permit a single stability estimate independent of the ranks.

### From diagrams to vector bundles

Write $\mathcal B$ for the Boolean lattice of subsets of $\{1,\ldots,m\}$, with arrows adding a single element and all squares commuting. Use its incidence algebra $\Lambda$ with basis $e_{IJ}$ for $I\subseteq J$, multiplying $e_{IJ}e_{JK}=e_{IK}$ and setting noncomposable products to zero. A diagram is a right $\Lambda$-module $V$, with $V_I=V e_{II}$. Denote the simple supported at $I$ by $D_I$.

Choose a nonsplit extension on $T$

$$
0\longrightarrow L\overset{\iota}{\longrightarrow} Q\longrightarrow\mathcal O_T\longrightarrow0.
$$

On $X=T^m$ let $Q_I$ be the external product with $L$ in the factors indexed by $I$ and $Q$ in the others. On $\mathcal P_X=\bigoplus_I Q_I$ let $e_{IJ}$ act from $Q_J$ to $Q_I$ by $\iota$ in the changed coordinates and the identity elsewhere, acting as zero on the remaining summands. This makes $\mathcal P_X$ a left $\Lambda$-bundle. Define

$$
\Phi_X(V)=V\otimes_{\Lambda}\mathcal P_X,\qquad
\mathcal P=\mathcal P_X|_S,\qquad \Phi(V)=V\otimes_{\Lambda}\mathcal P.
$$

These functors are exact. Indeed, for a single factor the left module is the inclusion $L\hookrightarrow Q$. Locally on $T$ it splits as the sum of the identity arrow on a free rank-one module and the inclusion of zero into a free rank-one module. These are the two indecomposable projectives extended from the ground field. External products of the projectives give projectives for the tensor product algebra $\Lambda$. The same local descriptions hold on restriction to $S$. In particular, the construction takes families of diagrams with locally free vertex spaces to families of bundles and commutes with arbitrary base change. It sends $e_{II}\Lambda$ to $Q_I$ and $D_I$ to $L_I$ on $X$, and likewise on $S$ after restriction. For the latter assertion use $Q/L=\mathcal O_T$ on each coordinate outside $I$. The nonsplit two-vertex diagram on an edge $I\to I\cup\{j\}$ gives the displayed extension in factor $j$ tensored with the unchanged line bundles. Its class is nonzero on $X$ by Künneth and remains nonzero on $S$ by the choice of cuts. For arbitrary vertex spaces the class is this generator tensored with the arrow matrix, by reducing the matrix to identity and zero blocks in suitable bases.

The cohomology of $L$ and $L^{-1}$ and the nonzero connecting map $\operatorname{Hom}(L,L)\to\operatorname{Ext}^1(\mathcal O_T,L)$ give

$$
\operatorname{Hom}_X(Q_I,L_J)=
\begin{cases}
\mathbb C & I=J,\\
0 & I\ne J,
\end{cases}
\qquad
\operatorname{Ext}^k_X(Q_I,L_J)=0\quad(k>0).
$$

Indeed, on one factor $\operatorname{Hom}(Q,\mathcal O_T)$ and $\operatorname{Hom}(L,L)$ are one-dimensional. All other Ext groups, including the other Hom groups for these sources and targets, vanish. Künneth gives the formula. The assertions in degrees zero and one hold on $S$ too. For the negative-twist vanishings in the cuts, $Q_I^\vee\otimes L_J$ has a filtration with factors $L_K^\vee\otimes L_J$, so the same finite list of vanishings suffices.

Consequently, for every finite-dimensional diagram the following adjunction map is an isomorphism and the displayed extension group vanishes

$$
V\overset{\sim}{\longrightarrow}\operatorname{Hom}_S(\mathcal P,\Phi(V)),
\qquad
\operatorname{Ext}^1_S(\mathcal P,\Phi(V))=0.
$$

Here the map sends $v$ to $u\mapsto v\otimes u$, and the right action on the Hom space is by precomposition. For $D_I$ its nonzero component is the natural quotient $Q_I|_S\to L_I|_S$. The general statement follows by induction on a composition series using exactness and the long exact sequence. In particular $\Phi$ is fully faithful by adjunction.

### The inverse on deformations

Let $R$ be a local Artin $\mathbb C$-algebra with residue field $\mathbb C$, and write $S_R=S\times\operatorname{Spec} R$. For a flat deformation $\mathcal E$ of $\Phi(V)$ to $S_R$ set

$$
N=\operatorname{Hom}_{S_R}(\mathcal P_R,\mathcal E).
$$

Then $N$ is a right $\Lambda\otimes_{\mathbb C}R$-module, free over $R$, with reduction $V$. To see this, induct on the length of $R$. For a small extension $R\to R'$ with kernel $J$ annihilated by the maximal ideal, flatness gives kernel $J\otimes_{\mathbb C}\Phi(V)$ in $\mathcal E\to\mathcal E_{R'}$. Applying Hom from $\mathcal P_R$ gives an exact sequence

$$
0\longrightarrow J\otimes_{\mathbb C}V\longrightarrow N\longrightarrow N'\longrightarrow0
$$

by the vanishing of the first extension group. Explicitly, the obstruction to lifting is in $J\otimes H^1(S,\mathcal P^\vee\otimes\Phi(V))=0$ since $\mathcal P_R$ is locally free. The left map sends $j\otimes v$ to $j$ times any lift of $v$. Lifts of a basis of $V$ thus generate $N$, by induction and this sequence. Equality of lengths makes them a free basis. Reduction gives $N'$ by the same sequence.

There is a natural evaluation

$$
N\otimes_{\Lambda\otimes R}\mathcal P_R\longrightarrow\mathcal E.
$$

It is an isomorphism modulo the maximal ideal, hence surjective. Its kernel reduces to zero by flatness of $\mathcal E$ and therefore vanishes by Nakayama. Conversely, for any deformation of $V$ with free vertex modules, the local projective description gives a bundle over $S_R$. Applying Hom recovers that deformation by the adjunction isomorphism above, applied after forgetting the $R$-action and using its naturality. Thus the functors are inverse on deformations with their isomorphisms. The inverses respect base change by evaluation and adjunction. This argument allows arbitrary nilpotents and places no upper bound on the dimension vector.

## 7. Uniform slope stability in all dimensions of the diagram

We use the exact realization $\Phi$ of Boolean diagrams by bundles on $S$. The features needed here are that the simple at $I$ goes to $L_I$, and for an arrow $I\to J$ the corresponding two-vertex representation gives an extension of $L_I\otimes V_I$ by $L_J\otimes V_J$ with class a fixed nonzero element of $\operatorname{Ext}^1(L_I,L_J)$ tensored with $f_{IJ}$.

Suppose the diagrams satisfy $\sum_I\theta_I\dim V_I=1$ and, for all collections of subspaces $W_I\subseteq V_I$ with at least one proper inclusion,

$$
\sum_I\theta_I\dim W_I \le
B\sum_{I\to J}\dim\big((f_{IJ}(W_I)+W_J)/W_J\big)
$$

for one fixed $B\ge0$. We prove that all the realized bundles are slope-stable for a common $M$.

### Filtrations and degree losses

Let $F\subset\Phi(V)$ be a coherent subsheaf of strictly positive rank less than that of $\Phi(V)$. Choose any order of the vertices with larger subsets listed first whenever comparable. Each initial segment is upward closed and determines a subdiagram with the full spaces there and zero elsewhere. Its image under $\Phi$ is a subbundle with bundle quotient. This gives a filtration whose successive terms in the associated graded are $L_I\otimes V_I$. Intersect $F$ with the filtration. Its successive quotients are of the form $L_I\otimes U_I$, with $U_I$ a torsion-free subsheaf of the trivial bundle with fibre $V_I$. Set $r_I=\operatorname{rk} U_I$. The divisor class $-c_1(U_I)$ is effective or zero, by taking a nonzero coordinate of the determinant inclusion off a finite set and extending across that set on the smooth surface. In particular

$$
d_I=-bC\cdot c_1(U_I)\ge0,\qquad
d=\sum_I d_I=-bC\cdot c_1(F).
$$

The total $d$ is independent of the order. The formula for the degrees and the ampleness of $D$ give

$$
\deg_H F+\lambda\theta_*\operatorname{rk}F
\le \lambda\sum_I\theta_I r_I-\frac M b\,d.
$$

Restrict to a general smooth $\Gamma\in|bC|$. This may depend on $F$, but $b$ was fixed beforehand. The filtration intersections and all the induced injections restrict correctly for every order at once. Indeed there are finitely many relevant exact sequences, and one avoids the associated points of all their cokernels when choosing the defining section, so that multiplication by the section on each cokernel is injective. One also avoids the finite sets where torsion-free sheaves in these sequences fail to be locally free. In particular each restricted $U_I$ has degree $-d_I$. Below we suppress the restriction symbol.

For a rank-$r$ subsheaf $U\subset V\otimes\mathcal O_\Gamma$ of degree $-e$, the space of constant sections in $U$ has dimension at least $r-e$. The smallest constant space containing $U$ has dimension at most $r+e$. To see this, saturate $U$ to a subbundle of degree $-e'$ with $0\le e'\le e$. Its dual and its quotient in the trivial bundle are globally generated of degree $e'$. For a globally generated bundle of rank $h$ and degree $e'$ on a smooth connected curve, $h^0\le h+e'$ by choosing $h$ generically independent sections and taking the torsion cokernel. Applying this to the dual bounds the dimension of the constant span, which is the rank of the restriction map on constant linear forms. Applying it to the quotient gives at least $r-e'$ constant sections of the saturation. At most $e-e'$ are lost on passing back to $U$.

### The cost of changing order

Fix one reference order. For each order take the subspaces $W_I\subseteq V_I$ obtained by evaluating the corresponding $U_I$ at a common general complex point of $\Gamma$, so $\dim W_I=r_I$. We compare the subspaces on swapping adjacent incomparable vertices $I,J$. In the quotient by the filtration portion preceding this pair the two-step piece is the direct sum $L_I\otimes V_I\oplus L_J\otimes V_J$, since the diagram on this pair is a direct sum. Inside it the induced sheaf from $F$ is the same for both orders. The two possible subsheaves at $I$ after untwisting are the intersection $U_I^-$ with that summand and the projection $U_I^+$ onto it. Thus $U_I^-\subseteq U_I^+$, and likewise for $J$.

Projection and choice of a lift give the canonical map

$$
L_I\otimes U_I^+ \longrightarrow
L_J\otimes((V_J\otimes\mathcal O_\Gamma)/U_J^-)
$$

with kernel $L_I\otimes U_I^-$. Write $d_I^+,d_J^-$ for the losses in the order giving these two terms. Take the constant sections in $U_I^+$ and project the target modulo the constant span of $U_J^-$. The resulting map is zero by the Hom vanishing between the distinct lines on $\Gamma$. Thus the generic rank of the displayed map is at most $d_I^++d_J^-\le d$. Indeed the constant source has codimension at most $d_I^+$ in the generic fibre, and the target discarded in the projection has generic rank at most $d_J^-$. Interchanging the letters yields the same bound for the change at $J$. The fibres at the general point therefore change by nested inclusions of codimension at most $d$.

Any arrow $I\to J$ can be made consecutive, with $J$ first, in some order. For instance list all strict supersets of $I$ other than $J$ first in an admissible order, then $J,I$, then the rest. Any two orders are connected by at most $N^2$ adjacent incomparable swaps for $N=2^m$, by moving successively the next desired vertex to the front of the remaining list.

### The contribution of an arrow

In the consecutive order just chosen, the two-step piece on $\Gamma$ is the extension for $f_{IJ}$ with nonzero scalar class, by injectivity of restriction on $\operatorname{Ext}^1$. The subsheaf induced by $F$ projects onto $L_I\otimes U_I$ with kernel $L_J\otimes U_J$. Let $P_I\subseteq W_I$ be the constants in $U_I$ and $R_J\supseteq W_J$ the constant span of $U_J$. Pull the extension back to $L_I\otimes P_I$ and push it out modulo $L_J\otimes R_J$. The subsheaf just described gives a splitting, since its local lifts agree modulo the kernel. The resulting class is the same nonzero scalar class tensored with the map $P_I\to V_J/R_J$ induced by $f_{IJ}$. Hence $f_{IJ}(P_I)\subseteq R_J$ and

$$
\dim\big((f_{IJ}(W_I)+W_J)/W_J\big)\le d_I+d_J\le d.
$$

A swap alters this dimension by at most $2d$, since the source and target subspaces each change by a nested inclusion of codimension at most $d$. Consequently in the one reference order every arrow contributes at most $(1+2N^2)d$. With $a$ arrows in the full lattice, the assumed inequality now gives $\sum_I\theta_I r_I\le Ba(1+2N^2)d$ for this order. At least one $W_I$ is proper by the smaller rank of $F$.

Choose $M>b\lambda Ba(1+2N^2)$. Then $\deg_H F+\lambda\theta_*\operatorname{rk}F\le0$ by the degree estimate. In comparison $\deg_H\Phi(V)+\lambda\theta_*\operatorname{rk}\Phi(V)=\lambda>0$. This proves strict slope stability for every diagram in the family, with the same surface and polarization throughout.

## 8. Passage to a whole connected component

Suppose a nonempty connected projective scheme $W$ carries local families of diagrams of one dimension vector, agreeing up to isomorphism locally on overlaps. Suppose distinct closed points give nonisomorphic diagrams, and at each closed point the family identifies maps from local Artin $\mathbb C$-schemes centered there with isomorphism classes of diagram deformations, naturally in the base. Assume the associated bundles on $S$ are slope-stable for the chosen polarization. Their class in $K_0(S)$ is fixed by the dimension vector because $\Phi$ is exact and the simples have fixed images. The families hence define a morphism

$$
f:W\longrightarrow \mathcal M
$$

into the projective Gieseker moduli scheme for their Hilbert polynomial. It lands in the stable locus because slope stability implies Gieseker stability. It is injective on closed points by full faithfulness.

At a stable bundle the completed local ring of $\mathcal M$ represents isomorphism classes of deformations on local Artin $\mathbb C$-algebras. Here is the precise reason. The stable part of the framed Quot presentation is a principal $\operatorname{PGL}(V)$-bundle over the stable locus, where $V$ models sections of a sufficiently positive twist. See [Huybrechts and Lehn, *The Geometry of Moduli Spaces of Sheaves*, second edition, Corollary 4.3.5](https://doi.org/10.1017/CBO9780511711985). One may take a very ample multiple of the polarization without changing stability. Over a local Artin base with algebraically closed residue field such a torsor has a section by smooth lifting. Two lifts differ by a projective change of frame which lifts to a linear one because every line bundle on this base is trivial. Conversely, every flat deformation admits a frame by vanishing and base change for the positive twist, and changing the frame leaves the moduli map unchanged. Flat deformations of a bundle remain locally free, as is seen by lifting local bases and using flatness to kill the kernel. If one includes an identification of the special fibre, its choice does not change the isomorphism class since automorphisms of a stable bundle are scalars and these lift.

By the inverse on deformations and the hypothesis on $W$, the maps on completed local rings at all closed points of $W$ are isomorphisms. For clarity, $f$ is proper by projectivity of $W$ and separatedness of $\mathcal M$. Its closed fibres are finite, so by upper semicontinuity of fibre dimension all fibres are zero-dimensional or empty. Hence it is finite. For each closed point $y$ of the image, the completion of $(f_*\mathcal O_W)_y$ is the completed local ring of the unique point above $y$, by finiteness. The map $\mathcal O_{\mathcal M}\to f_*\mathcal O_W$ is therefore an isomorphism in a neighbourhood of every such $y$ by faithful flatness of completion and coherence. Since $f$ is finite, over that neighbourhood it is an isomorphism. These neighbourhoods cover the closed image because every nonempty closed subset has a closed point. Thus $f$ is an open and closed immersion, and connectedness makes its image one entire connected component with its full scheme structure.

### Conclusion

Sections 2 and 3 supply the required family for $W$. The construction over $\mathbb Q$ in Section 2 is used only to obtain matrices with rational entries. We choose the summand $W$ after base change, where connectedness holds since the original ground field $\overline{\mathbb Q}$ is algebraically closed. Sections 4 and 5 carry the family, with all its deformations, to one fixed Boolean lattice with fixed weights. Section 6 chooses $S$ and the line bundles once for that lattice. The constant $B$ in Section 5 fixes the choice of $M$ in Section 7 independently of $W$, hence also the polarization $H$. The preceding argument applies to this family and proves the theorem. $\square$

**Additional properties of the surface.** We can take the three blown-up points rational and all cutting degrees large enough for very ampleness. At each step rational hyperplanes are Zariski dense in the parameter space and we choose one in the Bertini open set. The divisor classes defining $H$ are then defined over $\mathbb Q$, so the polarized surface can itself be defined over $\mathbb Q$. Moreover $T$ is simply connected, as blowing up a point on a smooth complex surface preserves the fundamental group. The product is simply connected and the [Lefschetz hyperplane theorem](https://people.math.harvard.edu/~mpopa/571/chapter1.pdf) preserves its fundamental group at each cut down to dimension two.

[Finite checks and source](Checks.md)
