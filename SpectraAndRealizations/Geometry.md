# Universal flag Quot schemes in every characteristic

## 1. The theorem

For each prime field $k_0$ there is one smooth geometrically connected polarized projective surface $(S,H)$ over $k_0$ with the following properties. The characteristic-zero surface is simply connected over the complex numbers. The surfaces and polarizations for $\mathbb Q$ and all but finitely many $\mathbb F_p$ may be taken from a single smooth polarized model over $\mathbb Z[1/N_0]$ for some positive integer $N_0$.

**Absolute realization.** Let $k$ be **any** field extending $k_0$, with no algebraicity or perfectness hypothesis. Let $X,Y$ be nonempty projective $k$-schemes and $R\subset X\times_k Y$ any closed subscheme. There is a geometrically slope-stable bundle $G$ on $S_k$ such that for two Hilbert polynomials

$$
\operatorname{Quot}^{P_X}(G)\simeq X,\qquad
\operatorname{Quot}^{P_Y}(G)\simeq Y,\qquad
\operatorname{FlagQuot}^{P_X,P_Y}(G)\simeq R.
$$

Here the flag is $G\twoheadrightarrow E\twoheadrightarrow F$. These are the entire schemes allowing all coherent quotients, with both projections as prescribed. All geometric targets are slope-stable bundles. The morphisms sending quotients to their targets identify $X,Y$ with closed subschemes of stable sheaf moduli. The determinantal locus of $\operatorname{Hom}(E,F)\ne0$ on their product is exactly $R$. Every nonzero geometric map there is surjective and unique up to scalar. In particular the result applies to arbitrary complex projective schemes on the same surface over $\mathbb Q$.

**Prime-field refinement.** When $k=k_0$, one may in addition take $G$ rigid and the two moduli embeddings open and closed in the projective Gieseker moduli schemes. For general $k$ we can require $G$ to lie on a smooth open and closed moduli locus isomorphic to a product of projective spaces. Its choice on that locus remembers the coefficients of the equations.

**Families.** Over $k_0$, let $B$ be any nonempty projective scheme and $X,Y$ nonempty projective schemes equipped with morphisms to $B$. Take a closed $R\subset X\times_B Y$. There is one rigid geometrically stable bundle $G_0$ with three whole Quot schemes $B,X,Y$, all identified by the target maps with open and closed stable loci in their respective projective moduli schemes. The flags between $B$ and either of $X,Y$ are the graphs of the given projections. The flag for $X,Y$ is $R$, and so is the three-step flag. All three pairwise flags are the full determinantal Hom schemes on the indicated products. In particular, for the universal quotient $\mathcal G$ over $B$, the two relative Quot schemes of $\mathcal G$ and their relative flag scheme are $X,Y,R$ over $B$. This description is compatible with arbitrary changes of base, including nonflat specializations.

In each assertion the quotient kernels have maximal degree among subsheaves of their respective sources of the same rank. All bundle slopes can be taken arbitrarily close from above to a common constant of the construction.

**Sharp parameter count.** Over an algebraically closed field the least possible $\dim\operatorname{Ext}^1(G,G)$ for a stable source realizing $X,Y,R$ is exactly the least transcendence degree of a field of definition of the triple over its prime field. Section 11 proves both inequalities and shows that allowing unstable or even arbitrary coherent sources cannot lower this minimum.

The prime-field qualification matters. On a fixed complex polarized surface only countably many projective schemes can occur up to isomorphism as connected moduli components. Already elliptic curves have uncountably many isomorphism classes. The family assertion places arbitrary coefficients in fibres while keeping the total spaces open and closed.

[Ganz](https://hexagonmath.org/2612.01901v1) realizes complex projective schemes using stable bundles on varying surfaces. For quiver Grassmannians see [Reineke](https://arxiv.org/abs/1204.5730) and [Hille](https://arxiv.org/abs/1505.06008). Two issues here are keeping all the geometric data fixed and controlling every quotient at a chosen polynomial. In positive characteristic a further difficulty is that the integer eigenvalues of an ordinary counting operator eventually collide. We use squaring on roots of unity and a quotient by Frobenius differences to construct arbitrarily many rigid coordinates over each finite prime field with one fixed list of equations.

We first prove the families assertion. Subspaces on a test scheme mean locally direct summands with locally free quotient. Calculations of stability and deformations may be made over an algebraic closure $\Omega$ of $k_0$.

## 2. Three ranks and all incidences

Embed $B,X,Y$ in projective spaces of lines in $U_B,U_X,U_Y$. After high Veronese embeddings their own equations can be taken quadratic and those of the three desired pairwise relations bilinear. Indeed, choose homogeneous equations and use the Segre embedding for equations in a product. Multiply each by all monomials needed to reach the chosen degrees in its blocks. This preserves ideal sheaves because on each standard open one multiplier is a unit in the local trivialization. The resulting equations become linear or bilinear in the new coordinates. Replace each linear equation by all its products with coordinates. The Veronese ideal is generated by quadrics since products of degree-$d$ monomials with the same multidegree are related by exchanges between pairs of factors, and grouping by multidegree gives every relation.

### Lines, dual lines and the graph over the base

For a scheme in $\mathbf P(U)$ given by quadrics take the subspace $Z\subset U\otimes U$ of symmetric arrays killed by the equations. Represent each quadratic by a linear functional on the tensor square evaluating to it on $v\otimes v$, with no division by two. Include arrows $Z\to U$ contracting against each first-factor coordinate. Rank one at both vertices forces the two lines to be $x^{\otimes 2},x$. Indeed the first line lies in $U\otimes x$ and by symmetry in $x\otimes U$. Their intersection is $x\otimes x$ by splitting locally. An inclusion of subbundles of the same rank is equality. This proves the description scheme-theoretically, including in characteristic two.

Use this construction for $B,X$. For each bilinear graph equation of $X\to B$ add a vertex in $U_B\otimes U_X$ equal to the kernel of its linear functional, with contractions to both original spaces. When both variables are active the new vertex has rank one and is forced to be the tensor product of their lines by the same argument. The added spaces are nonzero since the graph is nonempty. For $Y$ use the dual of the two-vertex construction, reversing the arrows. Hyperplanes there describe $Y$ by annihilators.

For both $i=B,X$ add $P_i=U_i\oplus U_Y^*$ with arrow $U_i\hookrightarrow P_i$. Also add $Q_i^*$ with $Q_i=U_Y\oplus U_i^*$ and arrow $Q_i^*\twoheadrightarrow U_Y^*$ dual to the natural inclusion. For each bilinear equation $b$ on $i\times Y$ defining the graph of $Y\to B$ or the relation $R$ respectively, introduce a fresh copy of $P_i$ with arrows

$$
Q_i^*\xrightarrow{T_b^{-1}}P_i^{\rm copy}\xrightarrow{1}P_i,\qquad
T_b(u,\alpha)=(b(u,-)+\alpha,u)\in U_Y^*\oplus U_i.
$$

This is invertible even when $b=0$. Use three rank vectors.

* At level $B$ activate only the $B$ lines and their added line in $P_B$ and all its copies. Give every other vertex rank zero.
* At level $X$ activate both the $B,X$ lines, the graph lines joining them and their added lines in both $P_i$ and all copies. Use rank zero on the dual side.
* At level $Y$ use the full spaces on the $B,X$ side including both $P_i$, apart from the fresh copies. Use hyperplanes at the dual vertices including $Q_i^*$ and at all fresh copies.

At either lower level each active copy is forced equal to its line by the identity arrow. At the top level the subspace at $Q_i^*$ is the inverse image of the hyperplane $y^\perp\subset U_Y^*$, and each copy has exactly its image under $T_b^{-1}$. Thus inclusion at that copy imposes $b(x_i,y)=0$. The three subrepresentation schemes are $B,X,Y$. Containment from $B$ to $X$ imposes the graph by equality of the shared lines. From $B$ to $Y$ it imposes exactly the graph equations. From $X$ to $Y$ it imposes $R$ and equality of the two base images, already true on $R$ as a scheme. The middle point of a compatible pair at levels $X,Y$ determines a unique base point. All arguments work in families. Add isolated one-dimensional vertices of subranks $(0,1,1),(0,0,1),(0,0,0)$ to make all rank increases strict and leave an unused dimension.

### From many vertices to two operators

Order the vertices. For each vertex space $V_i$ take a distinct prime $\ell_i$, set $w_i=\ell_i-1$ and require

$$
w_i>\sum_{j<i} w_j\dim V_j .
$$

Also require $w_i$ at least the number of arrows from $i$ to any single other vertex. There are no loops. On the direct sum of $V_i\otimes C_i$ with

$$
C_i=k_0[t]/(1+t+\cdots+t^{\ell_i-1})
$$

let $A_0$ be multiplication by $t$. For $B_0$ use the diagonal block which takes the last coefficient in the power basis to the first position. On an off-diagonal block assign the different arrows distinct input positions and add their outputs in the first target position.

The polynomials are pairwise comaximal. In a common quotient $t$ has both prime powers $t^{\ell_i},t^{\ell_j}$ equal to one, hence $t=1$ and both distinct primes vanish. The Chinese remainder projections split every invariant subbundle, including its quotient. On each block the powers of $t$ applied to the first vector give a basis. The last-coordinate functional precomposed with those powers gives a dual-space basis by triangularity after reversing order. Thus the diagonal block and powers generate every matrix unit on $C_i$ by projection and composition. The invariant pieces are exactly $W_i\otimes C_i$ for subbundles $W_i\subset V_i$. The off-diagonal blocks say exactly that the arrows preserve the $W_i$. The total rank determines all the subranks by inspecting the last differing digit. These operations preserve and reflect inclusions. Write $d$ for the ambient dimension and $0<a_0<a_1<a_2<d$ for the three total ranks. Over $\mathbb F_p$ lift both matrices entrywise to integer matrices. Over $\mathbb Q$ first multiply $A_0$ and $B_0$ by a common positive integer clearing all denominators and use these scaled matrices from now on. The multiplier is a unit over every $\mathbb Q$-algebra, so this preserves the invariant subbundles and all their inclusions functorially.

## 3. Rigid coordinates in all characteristics

A system is a finite directed graph with equations between integer linear combinations of paths, allowing identities. We use one fixed system independent of the prime field and of all inputs. The dimensions and discrete choices in a representation may vary. Let $o$ be a distinguished line and $W$ a space in which we need $N$ ordered coordinates. We describe two sets of vertices for supplying these coordinates. Use the first in characteristic zero and the second in positive characteristic. The unused set of auxiliary vertices has dimension zero, and we specify below how the two are joined without any change of equations. Rigidity here means that, after choosing a generator of $o$, the indicated objects have unique frames and all matrices in the frames stay fixed under every deformation to a local Artin $\Omega$-algebra $R$ with residue field $\Omega$.

### Characteristic zero

Write $V$ for the first auxiliary space. When used it has dimension $N$.

Use a column $e:o\to V$, a row $f:V\to o$ and endomorphisms $S_+,S_-,D$ of $V$. In matrix identities $1$ denotes the identity of the indicated space. Impose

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

When unused, set $V=0$. In the equation $fe=1$ above, understood on $o$, replace the identity by a variable $\epsilon:o\to o$ satisfying $\epsilon^2=\epsilon$. Use $\epsilon=1$ in characteristic zero and $\epsilon=0$ otherwise. This idempotent cannot deform. All equations on the zero space now hold.

### Positive characteristic

Take a second space $L$ with a column $v:o\to L$, row $h:L\to o$ and operators $S,D_2,C$ with $S,D_2$ invertible. Impose

$$
D_2 S=S^2D_2,\qquad D_2 v=v,\qquad
SC-CS=1-vh,\qquad Cv=0 .
$$

These equations cause no restrictions when $L=0$. Suppose the characteristic is $p>0$. Choose as many distinct odd primes $b_j$ as desired. If $p$ is odd, choose them coprime to the multiplicative order of $2$ modulo $p$, which is larger than one. For each $j$ take a prime $q_j$ dividing $2^{b_j}-1$. Then $2$ has order $b_j$ modulo $q_j$, so the $q_j$ are distinct odd primes different from $p$. Put $m=\prod_j q_j$ and $u=\prod_j b_j$. We have

$$
m\mid 2^u-1,\qquad p\nmid 2^u-1 .
$$

Use $L=k_0[t]/(\Phi_m(t))$, where $\Phi_m$ is the cyclotomic polynomial, and $S$ multiplication by $t$, $v=1$. Over $\Omega$ use the evaluation coordinates at the primitive $m$th roots $\zeta$. They are distinct, $S$ has simple spectrum and $v$ is the all-ones column. Use for $D_2$ the permutation whose output in row $\zeta$ reads the entry at $\zeta^2$. It commutes with the Frobenius permutation on labels and hence descends. The diagonal of the commutator equation forces every $h_\zeta=1$. The off-diagonal entries of $C$ are then uniquely fixed by dividing by the eigenvalue differences and the diagonal by $Cv=0$. These choices also descend. In particular the columns $S^i v$ for $0\le i<\dim L$ span, and the rows $h S^i$ span the dual.

On any local Artin deformation the characteristic polynomial of $S$ has unique lifted roots labelled by the original roots, by simple-root lifting. The polynomial projectors split off free eigenlines, each framed by the corresponding projection of $v$. In these coordinates the selected permutation entries of $D_2$ are units. The intertwining equation forces the eigenvalue in position $\zeta^2$ to equal the square of the eigenvalue in position $\zeta$. Iterating $u$ times gives $s^{2^u-1}=1$ for each lifted eigenvalue $s$. This equation has simple roots by the choice of $u$. Hence the eigenvalues are unchanged. The remaining entries of $D_2$ vanish by unit eigenvalue differences and $D_2v=v$ fixes the selected entries. The commutator then fixes $h,C$ as above.

As in the characteristic-zero case any desired diagonal subset projection can be fixed using idempotence and commutation with $S$, and a permutation $P$ by

$$
[PSP^{-1},S]=0,\qquad Pv=v .
$$

Use only choices equivariant for the Frobenius permutation of the labels, so that the matrices descend to $k_0$. The same unit-entry proof establishes rigidity.

### Why arbitrarily many coordinates descend

Every orbit of $\zeta\mapsto\zeta^p$ on the primitive roots has the same length $\operatorname{ord}_m(p)$. For $s$ distinct prime factors of $m$ the number of orbits is at least $2^{s-1}$. Indeed the length divides the least common multiple of the $q_j-1$, which is at most their product divided by $2^{s-1}$ since each is even. We can therefore choose exactly $N$ of the orbits. Use a rigid diagonal projection $J$ onto their union and a rigid permutation $F$ cycling the labels by Frobenius. Here $F$ denotes the linear permutation matrix on the split space. It commutes with semilinear descent.

For a further vertex $U$ of dimension $N$ impose on $\sigma:L\to U$

$$
\sigma J=\sigma,\qquad \sigma F=\sigma.
$$

Use the quotient by the unselected coordinates and by all differences inside the chosen orbits. In split coordinates its rows take sums over these orbits. The common class of any coordinate vector of an orbit is one basis vector, and these basis vectors are fixed by descent. This is a quotient by differences even when an orbit length vanishes in the field. No division by its length occurs. On Artin deformations these orbit classes still give a basis of $U$ by reduction, forcing the same matrix for $\sigma$.

Any prescribed permutation of the $N$ classes lifts to a permutation commuting with $F$, by choosing matching cyclic identifications between the orbits of equal length. Any subset lifts to a union of orbits. Extend the former by the identity and the latter by zero on unselected labels. For each required permutation or projection use one rigid lift $P$ on $L$ and the equation $P_U\sigma=\sigma P$ on $U$. This fixes $P_U$. Use $L=U=0$ in characteristic zero.

### Joining the two constructions

On $W$ impose an isomorphism $W=V\oplus U$ by inclusions and projections with their product identities and the sum of the two projectors equal to the identity. These are equations between sums of paths. For each of a fixed finite list of required permutations and projections on $W$, take the direct sum of the corresponding operators on $V,U$, by equations with the inclusions. Thus precisely the same system works in both cases. The frames are canonical up to the common scalar on $o$. The auxiliary vertices and $W$ are generated by $o$. Also any subrepresentation zero at $o$ vanishes on $V,L$ by the spanning rows $fS_-^j$ and $hS^j$, but it need not vanish at a quotient vertex simply by surjectivity. To ensure it vanishes also at $U$, we include the following extra arrow.

### A return map even in wild characteristic

Use $\tau:U\to L$ satisfying $J\tau=\tau$, $F\tau=\tau$, with the normalization specified next. Send an orbit class to the sum of its coordinate vectors. To force this particular embedding introduce an operator $Z$ on $L$ subject to

$$
SZ-ZS=\tau\sigma-J,\qquad Zv=0 .
$$

The diagonal entries in split coordinates force the coefficient of each selected coordinate in the image under $\tau$ of its own class to be one. Off-orbit mixing must also be ruled out. For this purpose rigidly lift one cyclic permutation $P$ of the $N$ selected orbits and one projection $E$ selecting just the first orbit. Require

$$
P\tau=\tau P_U,\qquad E\tau=\tau E_U.
$$

Their conjugate projectors select each orbit, so the images are supported on their own orbits. The equations with $F$ then give constant coefficients there. Hence $\tau$ is exactly the indicated injective map even on Artin deformations. The remaining entries of $Z$ are uniquely determined by eigenvalue differences and $Zv=0$. The choices are equivariant and descend. With this arrow included every subrepresentation missing $o$ vanishes at $U$ and hence at $W$ by the projections.

### Producing matrices

The ordered forward and backward shifts on $W$ are obtained by a cyclic permutation and its inverse, killing the last or first input respectively by a subset projection. In the next calculation we write $S_+,S_-$ for these shifts on $W$ in either characteristic.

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

Apply the formula twice on $W$ to integer lifts of $A_0,B_0$, taking $N>2d$ sufficiently large. The same integer identity works by reduction over $k_0$. For a rigid projection $J_0$ onto the final $N-d$ coordinates, use as our list of five operators

$$
A_1,\quad B_1,\quad J_0,\quad J_0 S_+J_0,\quad J_0 S_-J_0 ,
$$

where the first two are the computed matrices padded by zeros. The projection splits an invariant subbundle and the two shifts on the last block generate all matrix units there. Indeed one minus the forward shift times the backward shift on the block selects its first position. Thus this block is either absent or full on each fibre. At the three ranks in Section 2 it must be absent, including over nonreduced tests by local freeness of the summands.

Include one final vertex $Z'$ with an arrow $\pi:W\to Z'$ and five loops. For each operator $A$ in the list and its loop $A'$ require $\pi A=A'\pi$. For an invariant space $K$ let $M_K$ be the representation with $Z'=W/K$, $\pi$ the natural quotient, and the induced loops. All choices outside this vertex are the same. In particular $M_0$ uses the identity. The representations are generated by $o$.

The map $\pi$ stays surjective on deformations, so the only data left after fixing the frame are its invariant kernel. This gives a natural bijection between isomorphism classes of deformations of $M_K$ over local Artin rings and deformations of $K$ as invariant subspace. In particular $M_0$ is rigid. The universal quotients give actual families over $k_0$. In a common frame a morphism $M_K\to M_{K'}$ over such a ring is exactly a scalar $z$ satisfying

$$
zK\subset K'.
$$

Indeed the map on $o$ determines all others by generation, and conversely that scalar induces the required maps. A unit scalar gives a surjection at each vertex and exists exactly for an inclusion. Every subrepresentation of $M_0$ missing $o$ is zero except at $Z'$, by the return maps above. It is precisely the kernel of $M_0\to M_K$ for an invariant space $K$.

The list of operators requested on $W$ has fixed length. Every expression involved uses fixed equations, even though their chosen solutions depend on the input. In particular the exponents of the cyclotomic construction and the lengths of paths used in proving generation never enter the defining equations.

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

### Morphisms and subobjects

Each change of diagram so far preserves and reflects all morphisms between the objects under consideration, also over local Artin rings. In the addition step commuting with the inclusions forces the direct sum of the old maps on the extra vertex. All composites commute automatically. In the remaining steps the isomorphisms to chosen copies or last vertices force the maps on those copies, and commutation on the remaining edges is exactly the original requirement. In particular all steps preserve vertexwise surjections and their kernels. For subdiagrams the same reverse procedure works provided the identifications restrict to isomorphisms, including the inverses of the marked arrows. At an addition vertex the projections and inclusions then force exactly the direct sum of the two subspaces.

### Weights on chains

First give each triangle weight $-2$ and each edge weight $-4$. Assign positive contributions to the singleton weights as follows.

* For each triangle add two to its last vertex.
* For each edge $x<y$ unmarked in $P$, add four to $y$.
* For each marked edge add two to each endpoint.
* Add one to the distinguished vertex $o_0$.

Call the resulting singleton weights $t_x$, allowing zero. The total weight times dimension, summed over all chains, is one by cancellation on the indicated isomorphisms.

For a subdiagram, pair each negative contribution of two with its positive counterpart at a singleton. Each pair gives a nonpositive sum. Indeed the indicated map from the singleton to the chain is an isomorphism on the full spaces. If the weighted sum of subdimensions is positive, integrality forces the distinguished line to be present and every paired dimension to agree. The subspaces on chains are then identified with their last vertices. Subspaces at vertices respect all arrows of $P$ and the inverses of its marked maps, since both endpoints of each marked edge give equalities. Generation implies fullness. Thus every proper subdiagram has weighted sum at most zero. Moreover every pair has even contribution. Equality at zero therefore requires absence of the distinguished line and equality in every pair. Equivalently we have a subrepresentation of the original system missing $o$, pulled through the steps above.

### Making the weights affine on a Boolean lattice

The surface construction will allow only weights of the form $\theta_I=\theta_*+\sum_{i\in I}u_i$. We enlarge the lattice by a fixed finite number of coordinates. Choose an integer $l$ so large that

$$
4l+2-2\deg(x)\ge t_x+2
$$

for every singleton, where $\deg(x)$ counts incident edges of $\mathcal K$. On the original coordinates use the weight $6l+4-(2l+2)|I|$, giving $4l+2,2l,-2$ on the three sizes.

For each edge $e=\{x,y\}$ introduce a fresh coordinate $k_e$ of coefficient $-(4l+4)$. Add copies of $\{x\},\{y\},e$ with $k_e$ adjoined, copying their diagram and using identity vertical arrows. The weights in the copy are $-2,-2,-2l-4$. This changes the effective edge weight to $-4$ and lowers the singleton weights by twice their degrees. For each singleton add one more private coordinate and just the copy of that singleton with identity vertical arrow. Choose the coefficient so that the copy has weight $t_x-(4l+2-2\deg(x))\le -2$. The effective weights are now precisely those above.

The enlarged set of indices is order-convex. An interval ending at a copy and starting at an original index lies entirely in the original downset of that cell and its copy. Indices with distinct private coordinates are incomparable. Extend the diagram by zero everywhere else in the full Boolean lattice. Order-convexity ensures functoriality. No new deformation parameters occur. Zero spaces stay zero and each vertical isomorphism persists, forcing the copied maps by commutativity. This gives one fixed number $m$ of Boolean coordinates and fixed integral affine weights. Neither depends on the input. Morphisms and vertexwise surjections are preserved and reflected as before via the identity vertical maps.

For any subdiagram the dimensions on a copy dominate those below it, and every copy weight is strictly negative. Hence its weighted sum is bounded above by that on the original chains with the effective weights. If the original part is full then so are all copies. We conclude, for every diagram $V$ constructed above,

$$
\sum_I\theta_I\dim V_I=1,\qquad
\sum_I\theta_I\dim W_I\le0\quad\text{for every proper subdiagram }W_\bullet.
$$

Equality at zero for a proper subdiagram requires equality also in every comparison with a copy, since all copy weights are negative. Thus the equality subdiagrams of $M_0$ are exactly the kernels of $M_0\to M_K$ from Section 3 transported through the diagram construction.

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
\Omega & I\subseteq J,\ k=|J|-|I|,\\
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
\Omega & I=J,\\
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

Let $R$ be a local Artin $\Omega$-algebra with residue field $\Omega$, and write $S_R=S\times\operatorname{Spec} R$. For a flat deformation $\mathcal E$ of $\Phi(V)$ to $S_R$ set

$$
N=\operatorname{Hom}_{S_R}(\mathcal P_R,\mathcal E).
$$

Then $N$ is a right $\Lambda\otimes_{\Omega}R$-module, free over $R$, with reduction $V$. To see this, induct on the length of $R$. For a small extension $R\to R'$ with kernel $J$ annihilated by the maximal ideal, flatness gives kernel $J\otimes_{\Omega}\Phi(V)$ in $\mathcal E\to\mathcal E_{R'}$. Applying Hom from $\mathcal P_R$ gives an exact sequence

$$
0\longrightarrow J\otimes_{\Omega}V\longrightarrow N\longrightarrow N'\longrightarrow0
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

Fix one reference order. For each order take the subspaces $W_I\subseteq V_I$ obtained by evaluating the corresponding $U_I$ at a common general geometric point of $\Gamma$, so $\dim W_I=r_I$. We compare the subspaces on swapping adjacent incomparable vertices $I,J$. In the quotient by the filtration portion preceding this pair the two-step piece is the direct sum $L_I\otimes V_I\oplus L_J\otimes V_J$, since the diagram on this pair is a direct sum. Inside it the induced sheaf from $F$ is the same for both orders. The two possible subsheaves at $I$ after untwisting are the intersection $U_I^-$ with that summand and the projection $U_I^+$ onto it. Thus $U_I^-\subseteq U_I^+$, and likewise for $J$.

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

Suppose a nonempty projective scheme $W$ carries local families of diagrams of one dimension vector, agreeing up to isomorphism locally on overlaps. Suppose distinct closed points give nonisomorphic diagrams, and at each closed point the family identifies maps from local Artin $\Omega$-schemes centered there with isomorphism classes of diagram deformations, naturally in the base. Assume the associated bundles on $S$ are slope-stable for the chosen polarization. Their class in $K_0(S)$ is fixed by the dimension vector because $\Phi$ is exact and the simples have fixed images. The families hence define a morphism

$$
f:W\longrightarrow \mathcal M
$$

into the projective Gieseker moduli scheme for their Hilbert polynomial. It lands in the stable locus because slope stability implies Gieseker stability. It is injective on closed points by full faithfulness.

At a stable bundle the completed local ring of $\mathcal M$ represents isomorphism classes of deformations on local Artin $\Omega$-algebras. Here is the precise reason. The stable part of the framed Quot presentation is a principal $\operatorname{PGL}(V)$-bundle over the stable locus, where $V$ models sections of a sufficiently positive twist. See [Huybrechts and Lehn, *The Geometry of Moduli Spaces of Sheaves*, second edition, Corollary 4.3.5](https://doi.org/10.1017/CBO9780511711985). One may take a very ample multiple of the polarization without changing stability. Over a local Artin base with algebraically closed residue field such a torsor has a section by smooth lifting. Two lifts differ by a projective change of frame which lifts to a linear one because every line bundle on this base is trivial. Conversely, every flat deformation admits a frame by vanishing and base change for the positive twist, and changing the frame leaves the moduli map unchanged. Flat deformations of a bundle remain locally free, as is seen by lifting local bases and using flatness to kill the kernel. If one includes an identification of the special fibre, its choice does not change the isomorphism class since automorphisms of a stable bundle are scalars and these lift.

By the inverse on deformations and the hypothesis on $W$, the maps on completed local rings at all closed points of $W$ are isomorphisms. For clarity, $f$ is proper by projectivity of $W$ and separatedness of $\mathcal M$. Its closed fibres are finite, so by upper semicontinuity of fibre dimension all fibres are zero-dimensional or empty. Hence it is finite. For each closed point $y$ of the image, the completion of $(f_*\mathcal O_W)_y$ is the completed local ring of the unique point above $y$, by finiteness. The map $\mathcal O_{\mathcal M}\to f_*\mathcal O_W$ is therefore an isomorphism in a neighbourhood of every such $y$ by faithful flatness of completion and coherence. Since $f$ is finite, over that neighbourhood it is an isomorphism. These neighbourhoods cover the closed image because every nonempty closed subset has a closed point. Thus $f$ is an open and closed immersion, and when $W$ is connected its image is one entire connected component with its full scheme structure. This applies to each of $B,X,Y$ by the invariant-space description in Section 2 and the deformation comparisons above.

### Uniform choice over prime fields

Take the blowup at three rational coordinate points. Over the complex numbers this blowup of the plane and its products are simply connected. Each cut down to dimension two preserves the fundamental group by the homotopy Lefschetz hyperplane theorem. In characteristic zero we can choose smooth cuts over $\mathbb Q$ by density. Over a finite prime field choose cuts successively by [Poonen's Bertini theorem](https://arxiv.org/abs/math/0204002) in a very ample embedding by a multiple of the indicated class, increasing the degrees to obtain the finite list of vanishings. The restriction of constants at each cut ensures geometric connectedness. All choices of a general curve for the stability argument are over the algebraic closure. The extension defining $Q$ can be taken over the prime field since its one-dimensional extension space commutes with field extension.

In fact begin with the choices over $\mathbb Q$. Spread the product, cuts, extension and polarizations over a localization $\mathbb Z[1/N_0]$. Smoothness of all fibres of all cuts, very ampleness of the indicated multiples, ampleness of $D$ and nonvanishing of the extension class persist after excluding finitely many primes, by openness, properness and cohomology and base change. More explicitly the extension line is locally free after shrinking, and a nonzero section over the generic point is a basis after shrinking further. Include all finitely many negative-twist vanishings used in Section 6 by upper semicontinuity, including those on the surface for the chosen $b$. The intersection numbers are unchanged by the product computation. Thus the same integer $M$ works because the Boolean lattice and weights are fixed independently of the characteristic. This gives one model for all but finitely many characteristics. The remaining finite fields use the preceding separate choices.

## 9. The equality case and the entire Quot scheme

Use $G_0=\Phi(M_0)$, denoting also by $M_K$ its diagram after Sections 4 and 5. For $\dim K=t$ the bundle $\Phi(M_K)$ has a Hilbert polynomial $P_t$ depending only on $t$. Indeed the dimension vector is a fixed vector minus $t$ times a fixed nonnegative vector $\rho$. Before the diagram construction only the dimension of $Z'$ changes. Each new vertex is a copy, a direct sum or zero. Some copy of $Z'$ remains, so $w=\sum_I\rho_I>0$. The class of the bundle is the sum of the classes of the lines with their respective multiplicities. The natural quotient from $G_0$ has kernel of rank $wt$ and weighted degree zero, where we write

$$
\partial F=\deg_H F+\lambda\theta_*\operatorname{rk} F .
$$

Indeed $\partial G_0=\partial\Phi(M_K)=\lambda$. Every subsheaf of intermediate rank has $\partial F\le0$ by Section 7. This proves maximal degree and gives the slope formula $-\lambda\theta_*+\lambda/\operatorname{rk}$ for all four bundles. As $N$ increases the coordinate vertex $W$ alone forces their ranks to infinity. The fixed surface and all constants of Section 7 are unchanged.

We show that these are **all** quotients of polynomial $P_t$ for $t=a_0,a_1,a_2$. Work first at a geometric point and let $F\subset G_0$ be the kernel of any such quotient. Rank and $H$-degree are determined by the two highest coefficients of the Hilbert polynomial by Riemann–Roch on a smooth surface. Thus $\operatorname{rk}F=wt$ and $\partial F=0$. The strict choice of $M$ in Section 7 forces the total loss $d$ of that section to vanish. Each graded subsheaf $U_I\subset V_I\otimes\mathcal O_S$ is therefore a constant subspace $W_I$ off a finite set. In detail, the nonzero coordinate of the determinant inclusion has an effective zero divisor of $C$-degree zero, hence no zeros. It trivializes the determinant. All Plücker coordinates are then constant regular functions, and the inclusion has full rank wherever $U_I$ is locally free. This proves the assertion, with the zero rank case automatic.

The subspaces $W_I$ form a subdiagram by the arrow estimate at $d=0$ and their weighted sum is zero by the degree formula. The equality analysis of Section 5 identifies this subdiagram with the kernel diagram of $M_0\to M_K$ for an invariant subspace $K$. Comparing ranks gives $\dim K=t$.

There is no freedom to move the filtration inside $G_0$. In fact the composite

$$
F\longrightarrow G_0\longrightarrow\Phi(M_K)
$$

is filtered with zero associated graded, by the definition of the $W_I$ and exactness on diagrams. Induct on the filtration steps of $F$. If the preceding step maps to zero, the next graded piece maps to the preceding portion of the target filtration. Such a map vanishes since its source is a sum of copies of $L_I$ off a finite set, whereas every earlier target factor is a sum of copies of a different $L_J$. A map between these lines off finitely many points extends by normality and is zero by Section 6. The target is torsion-free, so vanishing on that open suffices. This proves the induction. Thus $F$ lies in the indicated bundle kernel. Their Hilbert polynomials agree. A nonzero coherent cokernel would have positive Hilbert polynomial for large twists, so they coincide. In particular no torsion quotient or point modification was discarded.

### Deformations and flags

Each of $B,X,Y$ maps to its Quot scheme by the universal family, bijectively on geometric points by the preceding argument and the uniqueness of $K$. Over a local Artin base any deformation of a quotient has target a deformation of the target bundle. By Sections 3–6 it is isomorphic to the bundle from a unique deformed invariant space. The map from $G_0$ is a scalar times the canonical quotient, since its source corresponds to $M_0$. The scalar must be a unit by reduction and is absorbed by an automorphism of the target. Conversely every such invariant space gives that quotient. This is a natural identification on local Artin tests. The finite morphism and completion argument of Section 8 now gives isomorphisms onto the entire Quot schemes.

Over the product the flag condition is the vanishing of the map from the first kernel to the second quotient. On local Artin tests it says precisely that a map of the two targets compatible with the maps from $G_0$ exists. By Section 3 this is the scalar $1$ condition, or $K\subset L$. Thus each flag subscheme equals the corresponding incidence from Section 2. Here equality on all local Artin tests at closed points suffices for equality of closed subschemes, by testing the successive maximal-ideal thickenings inside each subscheme and using the Krull intersection theorem.

### The determinantal scheme

On the product for any two of the three moduli loci, in order, take the universal bundles supplied by the two quotients. Locally the derived direct image of $E^\vee\otimes F$ from the product with $S$ is represented by a complex of finite free modules starting in degree zero, compatible with derived base change. This is the standard cohomology and base change complex for a projective flat family and a vector bundle. Equivalently use perfection for smooth proper projection and split off any negative terms locally by fibrewise vanishing. The determinantal locus uses the maximal minors of the first differential, of size the rank of its source, and is unchanged by invertible row and column operations or adjoining contractible summands. Trivializing any parameter line twists gives the same ideals.

At a geometric point the kernel has dimension zero or one by the scalar formula. In the former case the ideal is the unit ideal. In the latter case an invertible minor splits off an identity block leaving a single column, possibly with zero rows. The determinantal ideal is generated by the remaining entries. On a local Artin test these entries vanish exactly when the kernel contains a vector nonzero modulo the maximal ideal. By base change this means that some morphism of bundles reduces to a nonzero map. Under full faithfulness and Section 3 its scalar must be a unit, so the condition is exactly $K\subset L$. Therefore this determinantal scheme, with all its nilpotents, is again the prescribed incidence. In particular one must distinguish a map with nonzero reduction from a nonzero map killed by the maximal ideal.

### Descent and composition

The constructions of the diagrams, the bundle families and the classifying maps are over $k_0$. Isomorphisms and open and closed immersions descend by faithful flatness. We use the usual Gieseker moduli schemes over the prime field, with projectivity in positive characteristic as in [Langer](https://annals.math.princeton.edu/2004/159-1/p04). Equivalently in verifying descent one can work on the stable locus, whose framed presentation is a principal projective linear group bundle, hence remains a quotient after extending the field. The family map into the whole projective scheme is proper, so an open immersion into this stable open has closed image in the whole scheme as well. Equality of the flag and determinantal ideals also descends. Rigidity of $G_0$ follows by the same comparison of deformations for $M_0$, giving $\operatorname{Ext}^1(G_0,G_0)=0$.

Consequently the entire two-step flags recover the three inclusions of Section 2. In a chain of three quotients the intermediate maps are unique because the maps from $G_0$ are surjective. Thus the whole three-step flag is the fibre product of the two consecutive flags over the middle Quot scheme. This gives $R$ with its specified map to $B$.

On any test scheme over $B$ a quotient of the pulled-back universal bundle $\mathcal G$ is exactly the second step of a flag starting at $G_0$ with prescribed first step. The corresponding statement holds for longer flags. This proves the relative assertions, without assuming any flatness of $X,Y,R$ over $B$. The determinantal complexes and their minors commute with base change as well. The relative product over $B$ is closed in the absolute product and already contains $R$ scheme-theoretically. For the degree assertion, if a source bundle has $\partial=\lambda$ then any quotient target in the construction also has $\partial=\lambda$. Its kernel has $\partial=0$, maximal by Section 7 applied to the source. This includes quotients of the intermediate sources.

For prime-field inputs use $B=\operatorname{Spec}k_0$. Its unique quotient $G$ is rigid by the open and closed moduli assertion, and all the desired absolute properties follow.

## 10. Arbitrary fields via specialization

Now let $X,Y,R$ be the prescribed data over $k$. Choose projective embeddings and finite lists of homogeneous and bihomogeneous equations cutting out the schemes, using the Segre embedding for the relation. Discard zero equations. For each remaining equation take the projective space of its coefficients over the prime field, and let $B$ be the product of these spaces. The empty product is a point. The coefficient lines determine a $k$-point $b$ of $B$. On the two products of $B$ with the ambient projective spaces let $\mathcal X,\mathcal Y$ be the schemes cut out by the corresponding universal equations. In $\mathcal X\times_B\mathcal Y$ impose the universal relation equations, obtaining $\mathcal R$. These schemes are projective over the prime field and specialize exactly to the given schemes, with all nilpotents. The first two total spaces are nonempty since their prescribed fibres are nonempty.

Apply the families result over the prime field and base change along $b$. The bundle $G=\mathcal G_b$ is geometrically stable and belongs to the smooth moduli locus $B_k$. The two Quot schemes and the flag are exactly the prescribed schemes. Their maps into stable moduli are closed immersions because they are the inclusions of fibres over a rational point of $B_k$ into the respective total loci after extension to $k$. Here the stable loci themselves commute with field extension by the framed torsor description. The product of the two fibre inclusions pulls back the determinantal ideal to the one defining $R$, so this is still the full Hom locus on their product. This finishes the realization theorem. $\square$

**Example.** Choose an elliptic curve $X$ over $\mathbb C$ with transcendental $j$-invariant, let $Y=X$ and let $R$ be the $m$th thickening of the diagonal, cut out by the $m$th power of its ideal. On the fixed surface, two entire Quot schemes of one stable bundle are copies of this elliptic curve and the whole flag scheme is that thickened diagonal. Both classifying maps are closed immersions. The geometric points admitting nonzero maps do not distinguish $m$, whereas the flag and determinantal schemes do.

**Consequence for morphisms.** For any morphism $f:Y\to X$ between nonempty projective schemes over any field, use its graph in $X\times Y$. The relative Quot projection from the family of first targets over $X$, with polynomial $P_Y$, is exactly $f$. More generally the projection of every prescribed relation is such a relative Quot projection. This includes families with empty fibres and jumps in dimension.

## 11. The exact number of deformation parameters

There is a sharp converse to the coefficient construction. Suppose $k$ is algebraically closed. Define $\delta(X,Y,R)$ as the minimum transcendence degree over $k_0$ of a subfield $k_0\subset K\subset k$ over which the entire triple has a projective model. Isomorphisms of triples must respect both projections. This is finite, and one may take $K$ finitely generated by descending a finite list of equations for a model.

**Theorem.** On the fixed surface $S_k$,

$$
\min_G\dim_k\operatorname{Ext}^1(G,G)=\delta(X,Y,R).
$$

The minimum ranges over slope-stable bundles with two entire Quot schemes and their flag scheme realizing the triple. The same minimum holds even if arbitrary coherent sources are allowed. One can attain the minimum with a smooth moduli point, stable quotient targets, maximal-degree kernels and the prescribed determinantal Hom locus.

**Proof of the upper bound.** Choose a model over a finitely generated field $K$ attaining $\delta$. In Section 10 take equations of this model, and replace the product of coefficient spaces by the reduced closure $B'$ of the image of its $K$-valued point over the prime field. Restrict the universal equations to this projective integral scheme before applying the families theorem. Its function field is a subfield of $K$. Thus $\dim B'\le\delta$. The point maps to the generic point of $B'$, where the structure morphism to the perfect prime field is smooth. After passing to $k$, the chosen source lies at a smooth $k$-point of the open and closed locus $B'_k$. Its moduli tangent dimension is $\dim B'$. The tangent space of stable sheaf moduli there is $\operatorname{Ext}^1(G,G)$ by the deformation description of Section 8 and the identification of first-order flat deformations with self-extensions. In the latter identification multiplication by the infinitesimal parameter on an extension is the quotient map followed by the inclusion.

**Proof of the lower bound.** We allow even an arbitrary coherent source $G$ on $S_k$. Write $k_1\subset k$ for the algebraic closure of $k_0$ in $k$. Take $n$ sufficiently large that $G(n)$ is generated by global sections and $H^1(G(n))=0$. A basis of $H^0(G(n))$ gives an exact sequence

$$
0\to D\to\mathcal O_{S_k}(-n)^a\longrightarrow G\to0
$$

and hence a $k$-point of the projective Quot scheme $Q$ over $k_1$ for this presentation and Hilbert polynomial of $G$. The change-of-basis orbit $O$ in $Q_k$ has dimension

$$
h=a^2-\dim_k\operatorname{Hom}(G,G).
$$

Indeed its stabilizer identifies with the automorphisms of $G$ through their action on global sections, an open subset of the endomorphism space. The reduced orbit is irreducible and locally closed. At any of its closed points the Zariski tangent space of $Q_k$ has dimension

$$
\dim_k\operatorname{Hom}(D,G)
=h+\dim_k\operatorname{Ext}^1(G,G).
$$

Here we use the Quot tangent formula and apply $\operatorname{Hom}(-,G)$ to the presentation. The terminal term $\operatorname{Ext}^1(\mathcal O(-n)^a,G)$ vanishes by the twist choice. See [Huybrechts and Lehn, Section 2.2](https://doi.org/10.1017/CBO9780511711985) for the tangent formula.

Embed $Q$ projectively over $k_1$. Choose $h$ hyperplanes defined over $k_1$ whose intersection meets $O$ and cuts every component of $Q_k$ properly, missing those of dimension below $h$. To justify the simultaneous choice, a general tuple over $k$ cuts every component and the orbit closure in the expected dimension, and misses the boundary of the orbit since that boundary has dimension below $h$. This follows by successive avoidance of components, upper semicontinuity of projective fibre dimensions and the projective dimension theorem. The orbit closure has dimension $h$, so the intersection with it is nonempty. The parameter space is a product of dual projective spaces and its $k_1$-points are Zariski dense even over $k$, since $k_1$ is infinite. For $h=0$ no cuts are needed.

Take a $k$-point of the intersection with $O$. Every component of $Q_k$ through it has dimension at most $h+\dim_k\operatorname{Ext}^1(G,G)$ by the tangent computation. Consequently the cut scheme at this point has dimension at most $\dim_k\operatorname{Ext}^1(G,G)$. The residue field of its image in the cut scheme over $k_1$ has transcendence degree at most this dimension. Indeed the reduced closure of that image has dimension equal to the transcendence degree, and after extension to $k$ is integral of the same dimension, since $k_1$ is algebraically closed. It contains the chosen closed point.

The universal quotient over that residue field becomes isomorphic to $G$ over $k$, since the point was chosen on the orbit. Its two Quot schemes and their flag scheme therefore give a model of the triple over the residue field. As $k_1/k_0$ is algebraic, this proves the required lower bound. $\square$

In the elliptic example of Section 10 the minimum is exactly one. The $j$-invariant of the curve, equivalently of its Jacobian, must belong to any field of definition. A Weierstrass equation over an algebraic extension of $\mathbb Q(j)$ gives a model of the curve and the diagonal thickening. More generally a rigid stable source exists over an algebraically closed field exactly when the triple descends to the algebraic closure of the prime field.
