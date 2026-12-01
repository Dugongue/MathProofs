# A complexity boundary for prescribed lattice triangle areas

An instance gives finitely many labelled points and observations
\[
\mathcal A(P,Q,R)=\det(Q-P,R-P)\in\mathbb Z
\]
on selected ordered triples. The task is to place the points in \(\mathbb Z^2\). The observations are signed doubled areas. Zero is allowed, equality of positions of different labels is allowed, and there is no planar embedding requirement. An affine change of coordinates with determinant one preserves the data.

**Theorem.**

1. When all observed triangles share one vertex, integer feasibility is NP-complete, including when the observed areas are all \(0\) and \(1\). It has ordinary coordinate certificates of polynomial bit size for arbitrary binary-encoded areas.
2. Without the shared-vertex restriction, integer feasibility is computably enumerable complete using only \(0\) and \(1\). Exactly thirteen observations of \(1\) fix an affine frame and twelve distinguished grid points in every instance. Every observation involving a nondistinguished point is a collinearity, and the nondistinguished points can have at most seven observations each. The instances can be promised to admit rational realizations and a compatible family of realizations modulo every positive integer.
3. Before making that promise, the construction gives the normalized realization scheme of any polynomial equation system over \(\mathbb Z[1/2]\), with no extra affine factors. Its normalized integer points correspond bijectively to the integer solutions.

This is a result for partial area data on arbitrary triples, as can arise in a discrete calibration model. Dobbins, Kleist, Miltzow and Rzążewski prove hardness of real Prescribed Area Extension with fixed locations for vertices of a plane graph and positive face areas. Their Open Problem 2 concerns the plane-graph model without fixed locations. The present zero-area measurements and arbitrary triples give a different geometric problem. Shitov's rank-three theorem uses an ordinary partial matrix and is another algebraic precedent. [Prescribed Area Extension and Open Problem 2](https://doi.org/10.1007/s00454-022-00381-0) · [Shitov, Theorem 7](https://arxiv.org/pdf/1611.01559)

## The shared-vertex problem

Translate the shared vertex to the origin. The data become prescribed determinants \(d_{ij}\) of pairs of lattice vectors \(v_i,v_j\). Every vertex touching a nonzero observation has positive content dividing all its incident nonzero labels. Divide by guessed contents, rejecting nondivisible labels. Vertices incident only to zeros may be set to zero. The remaining primitive determinant problem is exactly the signed edge-transfer formulation from integer rank-two completion, now on an arbitrary graph. The following explains why its NP upper bound retains that scope.

Let \(G=\mathrm{SL}_2(\mathbb Z)\), \(T=\begin{psmallmatrix}1&1\\0&1\end{psmallmatrix}\), \(H=\langle T\rangle\). Lift each primitive vector to the first column of an element of \(G\). A determinant \(d\) between two vectors is the lower-left matrix entry of the relative group element. For \(d\ne0\) its allowable group elements are the double cosets \(H A H\), where \(A\) has first column \((a,d)^{\mathsf T}\) and \(a\) ranges over the units modulo \(|d|\). This follows because left shears shift \(a\) by multiples of \(d\) and right shears fix the first column. For \(d=0\), use \(A=\pm I\). Guess the representatives and choose them with polynomially many bits by extended Euclid.

On each observed edge write \(T^p A T^q\) for the relative transfer. Set the root of a spanning tree in each component to the identity. The product along a root path defines the endpoint frame. The conditions on the remaining edges are precisely that the fundamental loop words equal the identity. This proof works on any graph. Expanding the edge transfers and using positive and negative parts of the exponents gives a polynomial-size system of compressed exponent equations. The constants have polynomial-size straight-line representations by the Euclidean algorithm. With loop words \(W_1,\ldots,W_k\), the single word \(tW_1tW_2\cdots tW_kt^{-k}\) over \(G*\langle t\rangle\) is the identity exactly when every \(W_i\) is. Indeed any surviving \(G\)-syllables are separated by positive powers of \(t\). The group is fixed and virtually free, hence virtually special. The compressed exponent-equation theorem puts this test in NP. Its polynomial-bit exponent witness also gives original coordinate witnesses. One way to see the witness transfer is to fix residues of exponents modulo the index of a fixed normal free subgroup and use Reidemeister–Schreier rewriting. The resulting free-group equation has polynomial-size compressed constants and a polynomial-bit exponent witness. Tree multiplication then gives the lattice vectors in polynomial bit size. [Lohrey–Zetzsche, Theorems 15 and 18](https://arxiv.org/pdf/1509.05957)

For NP-hardness, use any graph \(G_0\) as a 3-colorability instance. Introduce a lattice vector \(u_v\) for each vertex and private \(w'_v\) with \(\det(u_v,w'_v)=1\). For each undirected edge choose an orientation \(uv\), introduce \(w_{uv}\), and require
\[
\det(u_u,w_{uv})=1,\qquad \det(u_v,w_{uv})=0.
\]
The private test makes \(u_v\) primitive. Therefore \(w_{uv}\) is an integer multiple of \(u_v\), and the first test implies \(|\det(u_u,u_v)|=1\). Reducing the \(u_v\) modulo \(2\) gives a proper assignment of the three nonzero colors. Conversely the three color representatives \((1,0),(0,1),(1,1)\) have pairwise determinants of magnitude one, so the prescribed edge tests and private tests are realizable. All tests are \(0\) or \(1\) and they share the origin.

## Fixed calibration grid

Set \(\mathcal A(O,E,F)=1\). There is a unique affine normalization of determinant one taking \(O,E,F\) to \((0,0),(1,0),(0,1)\), also over any commutative ring with identity. Use \(X_0=Y_0=O,X_1=E,Y_1=F\).

Introduce \(X_a=(a,0)\) and \(Y_a=(0,a)\) for \(a=-2,-1,2\). Here and below a displayed coordinate for a labelled point describes what the constraints force. Require the \(X_a\) to lie on \(OE\), and the \(Y_a\) on \(OF\). For \(a=-2,-1,1\), use
\[
\mathcal A(F,X_a,X_{a+1})=1,\qquad
\mathcal A(E,Y_{a+1},Y_a)=1.
\]
Each is a unit increment along the appropriate axis. Introduce \(I=(1,1),J=(1,2),K=(2,1)\) with
\[
\begin{aligned}
\mathcal A(O,I,F)&=\mathcal A(O,E,I)=1,\\
\mathcal A(O,J,F)&=\mathcal A(F,I,J)=1,\\
\mathcal A(O,E,K)&=\mathcal A(E,K,I)=1.
\end{aligned}
\]
Together these are the thirteen unit observations, all among the twelve grid labels. They force the stated coordinates by linear equations with coefficient \(1\) or \(-1\). In particular there are pairs of fixed grid points on every horizontal line \(y=0,1,2\) and every vertical line \(x=0,1,2\), with first- or second-coordinate differences one respectively.

## An integer coordinate copy

Represent the scalar \(x\) by a point \(P_x=(x,0)\). Make \(R_x\) lie on the fixed line \(y=1\) and \(S_x\) on \(y=2\), and impose
\[
\mathcal A(Y_{-2},P_x,S_x)=0,\qquad
\mathcal A(O,S_x,R_x)=0.
\]
If their horizontal coordinates are \(r,s\), the two equations are \(4x-2s=0\) and \(s-2r=0\). Over \(\mathbb Z\) they force \(S_x=(2x,2)\) and \(R_x=(x,1)\). No divisibility assumption on \(x\) is needed. Conversely these assignments always work. The line through \(P_x,R_x\) is vertical at first coordinate \(x\).

Apply the coordinate-swapped copy independently to three points \(Q_x,W_x,T_x\) fixed to \(x\)-coordinates \(0,2,1\) respectively. The apex in the first projection is \(X_{-2}\), and in the second it is \(O\). The constraints make these points \((0,y),(2,2y),(1,y)\) for some scalar \(y\). Now introduce \(D_x\) with
\[
\mathcal A(P_x,R_x,D_x)=
\mathcal A(Q_x,T_x,D_x)=
\mathcal A(O,I,D_x)=0.
\]
The first two set \(D_x=(x,y)\) and the third gives \(y=x\). Thus the same scalar also has a horizontal line \(Q_xT_x\) at height \(x\). All point coordinates in the copy are determined by \(x\). The reversal of the algebra in this construction uses only cancellation of \(2\), and the forward construction consists of polynomial formulas valid over every commutative ring.

## Arithmetic from collinearities

The intersection of the vertical line for \(x\) and the horizontal line for \(z\) is a fresh point \(U_{x,z}=(x,z)\). Impose those two line incidences as zero area equations. Multiplication \(xy=z\) is the further collinearity
\[
 \mathcal A(O,U_{x,z},T_y)=xy-z=0.
\]
The coefficients are fixed because \(T_y=(1,y)\). Doubling \(u=2x\) uses the same test with \(J=(1,2)\) replacing \(T_y\).

For addition \(x+y=z\), double \(x\) into a fresh scalar \(u\), then impose
\[
 \mathcal A(P_u,S_y,R_z)=u+2y-2z=0 .
\]
This is the zero-area condition for the three points \((u,0),(2y,2),(z,1)\). Cancelling \(2\) gives the addition test. A scalar equals \(0\) or \(1\) by requiring its point \(P_x\) to meet the appropriate fixed vertical line. Arbitrary integer constants can be built by binary addition and negation, with negation expressed by an addition equated to zero. A scalar equality \(x=y\) is \(\mathcal A(F,P_x,P_y)=0\).

Compile integer polynomial equations into an arithmetic circuit with named wires and output pins to zero. For a system over \(\mathbb Z[1/2]\), first clear the power-of-two denominators. Every gate value and every geometric auxiliary is then determined by the source variables. Fresh identifiers are used whenever a gate calls for an intersection or an auxiliary scalar. The fixed grid is reused. To bound occurrences away from the grid, make each wire occur in at most two input ports using a binary tree of equality copies. Count a zero test as an output use of its wire and separate its copy if needed. Each coordinate gadget uses a point in at most three internal observations. Each scalar is used in at most one defining gate and two consumer ports, with at most one additional constant or output pin. Each port adds at most one observation at any given point of that scalar. The doubling of an addition input uses the vertical line for \(x\) once and the same addition uses only the doubled wire at that port. Thus at most seven observations meet a nondistinguished point. Each mixed intersection point has at most three observations. The encoding uses polynomially many points and observations.

After normalization the arguments are coordinate eliminations with coefficients \(\pm1,\pm2\); equivalently, over \(\mathbb Z[1/2]\) they give a coordinate-ring isomorphism between the normalized realization scheme and the source polynomial scheme. Over \(\mathbb Z\) cancellation suffices for exactly the same bijection of point sets. Every geometric observation is itself a polynomial equation, giving the converse reduction in the ring language. Matiyasevich's theorem gives computably enumerable hardness over \(\mathbb Z\). Membership follows by enumerating coordinate lists and checking the determinants. Over \(\mathbb R\) the same construction is existential-real complete for this ordered-triple model, without fixed vertex locations. [Matiyasevich](https://www.mathnet.ru/eng/dan35274)

## Rational and compatible modular witnesses

In a polynomial system \(f_i=0\) replace each equation by
\[
 (2t-1)(3t-1)f_i=0
\]
with one common fresh variable \(t\). The factor \((2t-1)(3t-1)\) has no integral zero, so the integer existence predicate is preserved. A rational solution to all the masked equations is \(t=1/2\), with arbitrary source variables, for instance all zero. Over \(\mathbb Z_p\) use \(t=1/2\) at odd \(p\) and \(t=1/3\) at \(p=2\). The forward constructions give a geometric realization over each \(\mathbb Z_p\). Reductions modulo all prime powers are compatible. The Chinese remainder theorem assembles them into a compatible family over every positive modulus. Thus the integer problem remains computably enumerable complete with both promises.

The two rational witnesses constructed from \(1/2\) and \(1/3\) use only powers of their chosen denominator, since all point assignments in the forward direction are polynomial with integral coefficients. They are single explicit witnesses covering every prime. The replay checks signed determinant values for all grid pins, arithmetic gates and compatible modular witnesses over moduli through \(128\). Priority for this exact restriction remains unverified. [Replay checker](check-geometry.py)
