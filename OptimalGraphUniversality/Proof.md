# Finite graphs realizing compact real algebraic sets, their infinitesimal equations and a cohomological stability test

A representation of a simple graph $H$ of multiplicity $m\ge1$ assigns rank-$m$ orthogonal projections in $\mathbb F^{3m}$, with $\mathbb F=\mathbb R$ or $\mathbb C$, satisfying
$$
 P_vP_w=0\qquad (vw\in E(H)).
$$
Write $\mathcal R_m(H)$ for the space modulo simultaneous orthogonal or unitary conjugacy. Nonadjacent vertices have no restrictions, and distinct vertices may coincide as projections.

**Theorem.** Let $Z$ be an affine scheme of finite type over $\mathbb Q$ with nonempty compact real locus $X$. From a presentation by polynomial equations one can construct a finite graph $H$ of absolutely bounded maximum degree, containing a triangle, with the following properties.

1. Over both fields there are homeomorphisms
$$
 \mathcal R_m(H)\cong\operatorname{Sym}^m X
$$
for every $m$. Direct sum is multiset union. There are no prescribed projections, angles or scalar parameters. The complement has independence number, Shannon capacity and Lovász number three.
2. In coordinates fixed by a distinguished frame, the real equations give the functor of commuting symmetric matrix solutions of the equations of $Z$ over every local Artin real algebra with residue field $\mathbb R$. In particular at $m=1$ the completed local rings of the frame slice at its real points are those of $Z_{\mathbb R}$, including nilpotents.
3. The graph relations are stable in normalized Hilbert–Schmidt norm over both fields. In operator norm over $\mathbb C$ they are stable **if and only if**
$$
 \dim X\le2 \qquad\text{and}\qquad \check H^2(X;\mathbb Q)=0 .
$$

Stability in a norm means that for every $\epsilon>0$ there exists $\delta>0$ independent of $m$ such that, if rank-$m$ orthogonal projections in dimension $3m$ have all edge products of norm below $\delta$, they can be moved by less than $\epsilon$ per vertex to an exact representation at the same multiplicity. Use $\|T\|_2^2=m^{-1}\operatorname{Tr}(T^*T)$ for the normalized Hilbert–Schmidt norm. Dimension in the criterion is covering dimension.

For example all nonempty closed smooth manifolds occur as the multiplicity-one spaces by the [rational Nash–Tognoli theorem](https://arxiv.org/abs/2302.04142) of Ghiloni and Savi. The sphere and real projective plane in dimension two give opposite operator-norm answers. At the other extreme, $Z$ given by $x^d=0$ gives a unique class at every multiplicity, with a real scalar slice of local length $d$.

The starting constructions are the frame and subspace arithmetic of *Optimal graph representations at ratio three realize groups, compact diagrams and probability measures* and the matrix approximation problem in *Uniform finite tests for optimal graph representations, with no computable test size*. We give the arguments needed here. The finite construction uses redundant projective directions to keep every variable in one affine chart. This permits a test on the entire representation space. For universality of local singularity types using a direction-injective open locus see [Hsu](https://hexagonmath.org/pdf/2612.00181v1). For the operator-norm criterion we will transfer the theorem of Enders and Shulman.

## 1. A finite system on projective lines

First realize $Z$ inside a rational unit sphere. Write the given equations as $f_i(x)=0$. For a sufficiently large integer $R$ the polynomial $R^2-\sum x_i^2$ is strictly positive on $X$. Apply [Powers' rational positivity theorem](https://arxiv.org/abs/0911.1331) to the inequalities $f_i\ge0,-f_i\ge0$. Reducing the preordering certificate modulo the given ideal gives
$$
 R^2-\sum x_i^2=\sum h_j(x)^2\pmod{(f_i)}
$$
with rational polynomials $h_j$. We can find such an identity by enumerating $R$, the polynomials and ideal membership witnesses. Use $y=(x,h(x))/R$ with its defining equations and include the redundant sphere equation $\sum_{i=1}^n y_i^2=1$. Denote this list by $g(y)=0$. The substitution is a scheme isomorphism, since the inverse reads the original coordinates by scaling. Include a dummy zero coordinate if necessary.

A real projective direction $(a:b)$ is recorded by the rank-one projection
$$
 \begin{pmatrix}u&v\\v&1-u\end{pmatrix},
 \qquad v^2=u(1-u).
$$
Use one direction for each pair of homogeneous linear forms in $t,y$ in the following list.
$$
 (t,y_i),\qquad (2t+y_j,y_i)\quad (1\le i,j\le n).
$$
For every pair $(L,M)$ form the two linear rows
$$
 uM-vL,\qquad vM-(1-u)L
$$
using its own $u,v$. Their vanishing means $(L,M)$ lies in the direction. Stack all rows into $D$ with $n+1$ columns. Impose polynomial equations on the direction coordinates as follows.

* All $(n+1)$-row determinants of $D$ vanish.
* For every selection of $n$ rows, form the vector of signed maximal minors $p=(p_0,\ldots,p_n)$. Require $\sum_{i>0}p_i^2=p_0^2$ and the homogenizations of $g$ evaluated at $p$ to vanish. Use positive degrees, multiplying by powers of $t$ if needed.

**Claim.** The real solutions are precisely the directions of the indicated pairs at $(1,y)$ for $g(y)=0$. This description holds naturally over every commutative local Artin real algebra with residue field $\mathbb R$.

Over the reals $\ker D$ is nonzero. If it is not contained in $t=0$, then the first directions determine every $y_i$ for $t=1$, and the kernel has dimension one. If contained in $t=0$, choose a nonzero kernel vector with $y_j\ne0$. Every pair $(2t+y_j,y_i)$ for this $j$ then has nonzero first coordinate. Its direction fixes $y_i$ as a multiple of $y_j$ throughout the kernel. Again the dimension is one. Some signed minor vector spans the kernel and satisfies the sphere equation, ruling out $t=0$. Thus the normalized kernel vector satisfies $g$, and all the prescribed pairs have first coordinate nonzero since $2+y_j\ge1$. Conversely for such a solution every row vanishes at $(1,y)$, giving all the equations.

Over the local algebra reduce first to this real calculation. Some $p_0$ is a unit. The determinant equations give $Dp=0$, and dividing by $p_0$ yields a solution $(1,y)$ of the same equations as before. For each pair, $L$ and $L^2+M^2$ are units by reduction. The two rows force
$$
 u=L^2/(L^2+M^2),\qquad v=LM/(L^2+M^2).
$$
Conversely these formulas work. The rows kill $(1,y)$, and each signed minor vector is $p_0(1,y)$ by substituting the first column as a combination of the others. This proves the claim. The same calculation works in a finite product of these local algebras.

## 2. Coordinates forced by a graph

We give the graph construction also for use with limits of matrices. In addition to matrices of size $m$ we use algebras
$$
 A=\prod_s M_{m_s}(\mathbb F)\big/\{(T_s):\|T_s\|\longrightarrow0\},
$$
where the product consists of operator-bounded sequences and the norm in the ideal is either of the two norms above. The ideal is operator-norm closed and two-sided. Work in $3$-by-$3$ blocks over $A$. Each vertex is represented by an isometric block column $b$ of height three, meaning $b^*b=1$, with projection $bb^*$. These columns arise from isometries onto the given subspaces. Orthogonality of the projections is equivalent to $b^*c=0$.

In these algebras every square isometry is unitary, including at fixed larger block sizes, and lifts to unitaries. Indeed for a lift $T$ replace the singular values by one using $|x-1|\le|x^2-1|$ for $x\ge0$. Rectangular isometries of height at least their width lift similarly. When two isometric columns have invertible joint Gram matrix, normalize their concatenation by its inverse square root. An isometric column orthogonal to both must project onto the full complement, since the three normalized columns make a square isometry. In this way two independent subspaces determine the new vertex perpendicular to both. Requiring another vertex perpendicular to this normal enforces membership in their sum. For ordinary subspaces independence here means zero intersection.

### Frame

Take the thirteen directions of [Yu and Oh](https://arxiv.org/abs/1109.4396). Start with a triangle of axes $E_i$ and for each $i<j$ an orthogonal pair $D_{ij}^\pm$ perpendicular to the remaining axis. For each of the four sign triples $s$ with $s_1s_2s_3=1$, add a vertex $B_s$ perpendicular to $D_{ij}^{-s_is_j}$ for each pair.

The axes can be made standard by a unitary and each pair splits the corresponding two axes. Let $R_{ij}$ be the reflection with these two eigenspaces of signs $\pm1$, and $\pi_{ij}$ the projection to the two axes. For isometric columns $b_s$ of the $B_s$, take a column of four blocks $c_s$ with
$$
 \sum b_sc_s=0,\qquad \sum c_s^*c_s=1 .
$$
Indeed at every matrix size the concatenation of four lifts has kernel dimension at least the size of one block. Put $w_i=\sum_s s_i b_sc_s$. For the remaining index $k$ we have $R_{ij}\pi_{ij} b_s=s_k\pi_{ij} b_s$. Hence $R_{ij}\pi_{ij}w_k=0$, so each $w_k$ is supported on its own axis. Now $R_{ij} w_i=w_j$. The sign characters and the constant character are orthogonal, giving
$$
 b_sc_s=\tfrac14\sum_i s_i w_i,\qquad
 \sum_i w_i^*w_i=4.
$$
All three inner products $w_i^*w_i$ equal $4/3$, and $c_s^*c_s=1/4$. Thus the $w_i$ identify the axes up to a common scale, and $2c_s$ are unitaries. In these coordinates the pairs are the diagonals $(h,\pm h)$ and $B_s$ are $(s_1h,s_2h,s_3h)$. The formulas give existence as well. Only simultaneous identical basis change on the axes remains.

### Arithmetic

Coordinate pairs are enforced by orthogonality to the spare axis. Two vertices in a pair are forced equal by a shared perpendicular inside that pair. Adding the diagonal $(0,h,\mp h)$ to a plane in the first pair and intersecting the sum with the first and third axes transfers $(x,y,0)$ to $(x,0,\pm y)$. Thus permutations and signs are available via the spare axis. This works in the quotients too. The overlap of the normalized diagonal column with the initial column has operator norm at most $1/\sqrt2$, giving an invertible Gram matrix. The transferred column is isometric. Any other isometric column in the intersection equals this one times a right factor, necessarily unitary.

Write $[X]$ for the vertex given by $(h,Xh,0)$ with $h$ free, normalizing the column when needed. Zero and identity are in the frame.

* Add the planes $(h,Xh,0)$ and $(0,z,Yz)$ and intersect the sum with the first and third axes together. The result is $(h,0,-YXh)$, giving $[YX]$ by transfer.
* Add $(h,Xh,0)$ and $(0,Yz,z)$ and intersect the sum with the perpendicular to $(h,0,-h)$. The result is $(h,(X+Y)h,h)$. Add the last axis and intersect with the first pair to get $[X+Y]$.

All sums have left inverses on their two parameters. For the product read the first coordinate and subtract $Xh$ from the second. For addition read the two outer coordinates, and in the last sum subtract the first from the last. Thus the joint Gram matrices are invertible. Each intersection has the single free parameter displayed with a left inverse reading it. After normalization an isometric column in it has a unitary right factor as before. Every auxiliary projection is therefore uniquely determined. In particular one can impose all integer polynomial equations on graph inputs including commutation, clearing rational denominators beforehand.

### Reading a direction

Use a vertex in the first pair, perpendicular to its transfer under $J(x,y)=(-y,x)$. Their columns fill the pair. Its projection $P$ there satisfies $JPJ^*=I-P$, giving
$$
 P=\begin{pmatrix}U&V\\ V&I-U\end{pmatrix},\qquad
 U=U^*,\quad V=V^*,\quad UV=VU,\quad V^2=U(1-U)
$$
by idempotence. Thus we can use commutative functional calculus for this direction, over the reals by complexification and restriction to real functions.

To read $[U]$ and $[V]$ as graph vertices work at a scalar spectral value with $a^2+b^2=1$, $u=a^2$, $v=ab$. Transfer to the last pair. The two directions $(a,b,0)$ and $(0,a,b)$ have common perpendicular
$$
 N=(b^2,-ab,a^2).
$$
Adding $(h,0,-h)$ to $N$ and intersecting with the first pair gives $(1,-ab,0)$ and hence $[V]$ by a sign. Adding the second axis to $N$ and intersecting with the first and third axes gives $(b^2,0,a^2)$. Add $(h,h,-h)$ from the frame and intersect with the first pair, obtaining $(1,a^2,0)$ and thus $[U]$.

All sums here are independent and all intersections have dimension one on every direction, including $a=0$ and $b=0$. In the quotient, for two projections $P_1,P_2$ of each sum the operator norm of $P_1P_2$ is strictly below one by compactness on the scalar spectrum. Thus their isometric columns have invertible joint Gram matrix. The sum projection is the support of $P_1+P_2$, continuous by the same uniform spectral gap. Each intersection is the complement of the sum of two independent normals by the same scalar tests. Hence the complement rule forces exactly the functional calculus projections at every step.

### Assembly

Require all $U,V$ across all directions to commute and impose the equations of Section 1 on their graph vertices. At ordinary matrix sizes simultaneous diagonalization yields a multiset of $m$ points of $X$. Those points reconstruct every vertex up to common change of basis. Conversely every multiset works. The construction respects direct sum and is continuous by the formulas for projections onto sums and graphs. Thus the bijection from the compact symmetric power to the Hausdorff quotient is a homeomorphism.

In either sequence quotient, after frame normalization the same calculation gives commuting self-adjoint coordinates with joint spectrum in the direction model of $X$. Conversely in the complex case any unital *-homomorphism from $C(X)$ to this quotient gives the graph projections by applying it entrywise to the scalar family. Each scalar family vertex has a continuous real unit column on $X$. Indeed every input direction has nonzero first coordinate by Section 1, each normal can use the cross product of independent columns, and remaining vertices have the displayed formulas. Thus the resulting projections have isometric columns. In either field when the coordinates lift to exact diagonal point multisets in matrix bases the graph construction on these lifts gives the quotient representation by uniqueness in the normalized frame.

For bounded degree use a fresh frame per elementary operation. Match consecutive frames by edges from each axis to the differently indexed axes of the other and each pair diagonal to the opposite diagonal. The formulas force full agreement. Distribute repeated uses in a coordinate pair along a chain with one occurrence per use and equality between successive occurrences, with a separate matched frame for a comparison if needed. Every vertex then participates in boundedly many fixed-size operations.

Finally choose a multiplicity-one real solution with unit columns $b_v$. The vectors $b_v\otimes b_v$ are orthogonal on nonedges of the complement and have overlap $1/\sqrt3$ with the vectorized identity divided by $\sqrt3$. This gives the Lovász upper bound three and hence the Shannon upper bound. The triangle gives the matching independence number.

## 3. Infinitesimal structure

Over a commutative local Artin real algebra $B$ with residue field $\mathbb R$, take symmetric idempotents of size $3m$ with reduction of rank $m$, imposing the edge equations. The frame slice fixes the initial thirteen projections to the standard ones. There is no further quotient in this assertion.

Each image is free of rank $m$ with an orthonormal basis. Lift an orthonormal residue basis using the projection and invert the square root of the Gram matrix by finite binomial expansion in the nilpotent ideal. Two columns independent after reduction have invertible joint Gram matrix. Their perpendicular is the image of the complementary idempotent of rank $m$. Any rank-$m$ column therein spans it by reduction. This verifies the incidence rules of Section 2 and keeps all matched frames fixed. Even the initial frame can always be normalized over $B$. The four-column matrix in the frame proof has full row rank after reduction by the explicit real frame. Its kernel is free of rank $m$ with an orthonormal basis by the same construction, so the sign identities apply.

The formula for $P$ in terms of $U,V$ is algebraic. To justify the reading formulas before assuming commutation across directions, real reduction of a full graph solution already gives invertible $U$ by Section 1. Write $Y=VU^{-1}$, so the plane is $(h,Yh,0)$ and $U=(I+Y^2)^{-1}$. Its normal with its transferred copy is $(Y^2h,-Yh,h)$. Substituting in the remaining operations gives exactly $[V]$ and $[U]$ without inferring any nilpotent identity from real spectral values.

Now the commuting $U,V$ generate a finite-dimensional commutative real algebra in $M_m(B)$. Its reduction consists of simultaneously diagonalizable real symmetric matrices. The kernel of reduction is nilpotent, so this algebra is a product of local Artin algebras with residue fields $\mathbb R$ by Artinian decomposition. Apply Section 1 there. The decoded $x$ are commuting symmetric matrices, since sums, products of commuting matrices and inverses preserve symmetry. Conversely the algebra generated by any commuting symmetric tuple solving the original equations has the same decomposition. The direction formulas and graph construction give the inverse. Both constructions commute with base change since the normalized kernel vector is unique and all indicated units stay units.

For $m=1$ the functor at each fixed residue point therefore agrees on local Artin test rings with the original affine scheme at that point. The completed local rings agree, as is also seen by applying the inverse natural maps to their successive quotients by powers of the maximal ideals.

## 4. Stability

In either norm stability is equivalent to rounding any sequence of graph assignments with edge errors tending to zero to exact assignments at the same sizes with changes tending to zero. Otherwise one takes an obstruction sequence at some fixed positive distance and errors below $1/s$. Such approximate assignments give a representation in the corresponding quotient of Section 2. The frame change lifts to actual unitaries by the singular value argument. We can therefore work in the normalized frame in the quotient and undo the changes at the end.

### Normalized Hilbert–Schmidt norm

Take self-adjoint uniformly operator-bounded matrix lifts of all the commuting direction coordinates. Their pairwise commutators and all the polynomial residuals tend to zero in normalized Hilbert–Schmidt norm. We recall the spectral binning argument for [almost commuting matrices](https://arxiv.org/abs/1002.3082).

For a fixed finite list of such matrices with vanishing commutators one can obtain commuting approximants of uniformly bounded operator norm by induction. Diagonalize the first and divide its spectrum into bins of width $h$ with a common uniform random offset. Replace its eigenvalues by bin midpoints. For every remaining matrix $T$ delete the entries between bins. The expected squared error is at most
$$
 \frac1{mh}\sum_{i,j}|\lambda_i-\lambda_j|\,|T_{ij}|^2
 \le \frac{\|[D,T]\|_2\|T\|_2}{h},
$$
where $D$ is the original diagonal matrix. Use $h$ tending to zero more slowly than the commutator errors and an offset with total error at most its expectation. The remaining matrices keep their operator bounds by block compression. Their commutators still tend to zero. Repeat inside all existing blocks, retaining the global norm and using the same estimate summed over the blocks. The list length is fixed so this proves the claim.

In a common diagonal basis the average squared scalar residual of every equation now tends to zero. Include the direction equations $v^2=u(1-u)$. In a fixed bounded box, points at distance at least $\eta>0$ from the compact solution set have total squared residual bounded below by a positive constant whenever such points exist. Thus a vanishing fraction of entries is that far away for every $\eta$. Moving each joint scalar entry to a nearest solution costs a vanishing normalized Hilbert–Schmidt error. Section 2 now gives the exact graph lifts, proving stability.

### Operator norm

For compact metrizable $X$ of finite covering dimension, [Enders and Shulman, Theorem 4.1](https://arxiv.org/abs/1902.10451), identify the criterion in the theorem with matricial semiprojectivity of $C(X)$. Our $X$ has finite covering dimension as a compact subset of Euclidean space. The lifting property says that every *-homomorphism from $C(X)$ to a product of complex matrix algebras modulo sequences tending to zero in operator norm lifts to a *-homomorphism into the product.

Equivalently one may test unital homomorphisms and require unital lifts. Indeed a lift of a unital map is unital eventually since projections converging to identity in norm are eventually identity. Fill a finite initial segment by point evaluations. Conversely lift the image of the unit of any map to projections by spectral cutoff of a self-adjoint lift at $1/2$. This works since the idempotence defect tends to zero. Compress to their ranges and discard zero ranks. On an infinite remaining sequence the compressed map is unital and a lift there extends by zero. For finitely many nonzero ranks the original map vanishes.

If the lifting property holds, the commuting direction coordinates in the normalized quotient give a unital *-homomorphism by joint functional calculus, since the coordinate model is homeomorphic to $X$. A unital lift is precisely evaluation on point multisets in matrix bases. Section 2 gives rounding of the graph assignments.

Conversely suppose the graph relations are stable and start from a unital *-homomorphism to the quotient. Apply it to the standard scalar graph projections and lift the isometric columns as in Section 2. This gives rank-$m_s$ projections with vanishing edge errors. Stability gives exact representations lifting the same projections. Their initial frames tend to the standard frame in operator norm. We can put them exactly in standard coordinates by unitaries tending to identity. First project each standard axis basis onto its nearby axis and normalize by the inverse Gram square root. After this near-identity alignment, the positive diagonals between the first and each other axis are graphs of unitaries by frame rigidity. Those unitaries tend to identity by reading twice the lower off-diagonal block of their projections. Their inverse changes on the other axes align the complete frame.

The resulting representations therefore give exact commuting matrix solutions lifting the prescribed direction coordinates, read as blocks of the direction projections. Evaluating functions on the corresponding point multisets gives a unital lift of the original homomorphism since these coordinates separate points and generate $C(X)$ by Stone–Weierstrass. This proves the converse and the criterion.
