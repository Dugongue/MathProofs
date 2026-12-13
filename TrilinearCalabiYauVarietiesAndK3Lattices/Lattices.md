# Picard and Mordell–Weil lattices of the four-vertex surface

## Statement

Let $P=(\mathbb P^1)^6$ have its factors indexed by the six edges of a complete graph with vertices $A,B,C,D$. Let $F_e$ denote the pullback of a point of the $e$-th factor, and write $D_v=\sum_{e\ni v}F_e$. For each vertex choose a form $q_v$ of class $D_v$, trilinear in the three coordinates at that vertex. Consider the geometric generic surface
$$
 Y=\bigcap_v\{q_v=0\}\subset P
$$
in characteristic zero. Geometric generic means working over the algebraic closure of the function field of the coefficient space. The same letter denotes a divisor class and its restriction to $Y$.

**Theorem.** The Néron–Severi group of $Y$ has rank ten and determinant $-320$. Each of the six projections is an elliptic K3 fibration with four fibres of type $I_2$, sixteen of type $I_1$ and no other singular fibres. Its Mordell–Weil group over the rational function field of the projection line is free of rank four. Its height lattice has determinant 20 and a basis with matrix
$$
 \begin{pmatrix}
 7&6&2&9\\
 6&7&2&9\\
 2&2&2&2\\
 9&9&2&14
 \end{pmatrix}.
$$

For the surfaces over the exterior field in *The Hilbert property and simultaneous rank jumps from four branch vertices*, all these lattice generators and the four reducible fibres of each projection are defined over the exterior field itself. In particular each of the six theta fibrations has generic rank **exactly four**, and that rank stays four on extending the constant field of the projection line to its algebraic closure. The assertion concerns a generic family. Picard numbers and ranks can change under specialization.

We use the standard facts on deformations and periods in [Huybrechts, *Lectures on K3 surfaces*](https://www.math.uni-bonn.de/people/huybrech/K3.html), and the elliptic surface formulas of [Schütt and Shioda, Corollary 6.13 and §§11.6–11.8](https://arxiv.org/abs/0907.0298).

## The elliptic fibrations and their singular curves

The surface is a smooth K3 by adjunction, Bertini and the product Koszul computation in the companion proof. Consider the projection $t=z_{AB}$, with the other coordinates
$$
 x=z_{AC},\quad y=z_{AD},\quad z=z_{BC},\quad w=z_{BD},\quad u=z_{CD}.
$$
The four forms use $(t,x,y),(t,z,w),(x,z,u),(y,w,u)$ respectively.

At any vertex the general form can be written
$$
 a_1a_2a_3+b_1b_2b_3,
$$
where $(a_i,b_i)$ is a choice of linear coordinates on the $i$-th incident factor, local to this vertex. This follows by slicing in one factor. The two singular members of the resulting matrix pencil have rank one, with independent left factors and independent right factors. Using the two slices as a basis gives the expression. It is unique up to scalings of the factors and simultaneous interchange of the two summands, by uniqueness of the two singular slices. Thus each incident edge has two distinguished coordinate values at the vertex. The two vertices at either end of an edge have disjoint pairs of distinguished values by generality.

Outside the four distinguished $t$-values for $A,B$, the first two forms identify $y$ with a projectivity of $x$ and $w$ with a projectivity of $z$. The fibre becomes a complete intersection of two trilinears on the three factors $(x,z,u)$. For fixed such $t$ and fixed first two forms, the two remaining forms vary independently over the full trilinear systems. The generic curve is smooth, geometrically integral and of genus one by Bertini, adjunction and the Koszul sequence. Thus the morphism has connected fibres by Stein factorization. The following count rules out non-nodal singularities at all these ordinary parameter values on the generic surface.

At a specified point of $(\mathbb P^1)^3$ the two forms must vanish and their two gradients must have rank at most one. The first jets are arbitrary, so this costs four conditions in the rank-one case, eight for rank zero. In the rank-one case a combination with zero gradient must have degenerate quadratic term on the common tangent plane for the singularity to be worse than a node. This costs at least one more condition. Indeed the three mixed quadratic monomials are freely available after prescribing the first jet. On any two-plane two coordinate functions are independent, and their product is a nondegenerate quadratic form there. Allowing the three parameters of the point and the single parameter $t$ still leaves positive codimension. Hence at all such $t$ only ordinary nodes can occur.

At either distinguished value of $t$ for $A$, the first equation becomes a product of two linear forms, giving $x=x_0$ or $y=y_0$, while the second still identifies $z,w$ projectively. On the first component the third equation identifies $z,u$ projectively. The last equation then solves for $y$ on all of $\mathbb P^1_u$, since its two coefficients are general binary quadratics without a common zero. Indeed restriction of bilinear forms to a projective graph of bidegree $(1,1)$ gives the full system of quadratics. This component is a smooth rational curve. The second component is likewise a smooth rational curve. They meet at two distinct reduced points, obtained by imposing $y=y_0$ on the first component. Thus the fibre is of type $I_2$. These open conditions hold simultaneously for the four distinguished values, including the analogous values at $B$.

This description works for all six projections. At a vertex $v$, denote by $C_{v;ef}$ the curve fixing $a_e=0,b_f=0$ on two distinct incident factors $e,f$, using the local coordinates from the displayed decomposition. These are exactly the six components just described at this vertex across its three incident projections. For instance $C_{A;AB,AC}$ is one component at a distinguished $t$. Each $C_{v;ef}$ is a section for every projection on an edge not incident to $v$. In the example $v=A$ the three variables $z,w,u$ are related projectively on the component fixing $t,x$, as proved above. Thus every genus-one fibration under consideration has sections.

## A bound on the Picard number

The parameter space of the four projective forms has dimension $4\cdot 7=28$. The family has variation of dimension at least ten. We give an infinitesimal verification.

For every $v$ we have $h^0(P,\mathcal I_Y(D_v))=1$. In the twisted Koszul resolution of this ideal the summand for a nonempty vertex subset $I$ is
$$
 \mathcal O_P\left(D_v-\sum_{i\in I}D_i\right)
$$
in degree $1-|I|$. For $I=\{v\}$ the bundle is trivial. If $v\in I$ and $|I|>1$, a cut edge of $I\setminus\{v\}$ gives degree $-1$, hence acyclicity. If $v\notin I$ and $I$ is a proper nonempty subset of the other three vertices, use an edge of their triangle crossing that subset. The remaining possibility, all three other vertices, gives degree $-2$ on their triangle and zero elsewhere, with cohomology only in degree three. This last term has total degree one. The only contribution in total degree zero is therefore the indicated trivial summand, and the defining form itself gives a nonzero section.

The tangent space of the parameter space consequently injects into
$H^0(Y,N_{Y/P})$, since the normal bundle is the direct sum of the four restricted equation bundles and the only vanishing forms of each corresponding class are multiples of the chosen one. The kernel of the map from these embedded deformations to $H^1(Y,T_Y)$ is contained in the image of $H^0(Y,T_P|_Y)$ by the normal sequence. Its dimension is at most 18, since the latter tangent bundle splits into six summands $\mathcal O_Y(2F_e)$, each having three sections by connectedness of the projection fibres and the projection formula. Thus the Kodaira–Spencer map has rank at least ten.

For completeness, if the geometric generic Picard number is $\rho$, choose $\rho$ independent classes including an ample class. After a generically finite base change and restriction to a nonempty open we may spread out their line bundles, keeping the cover étale there. Their intersection matrix is nonsingular by the Hodge index theorem and stays so on this open. Over $\mathbb C$, the period is orthogonal to the resulting $\rho$ independent algebraic classes. By local Torelli, the rank of the deformation map is at most $20-\rho$. Equivalently, the $\rho$ first Chern classes impose independent linear conditions by the perfect pairing of $H^1(\Omega^1)$ and $H^1(T_Y)$ on a K3 surface. Thus $\rho\le10$.

## Ten divisor classes

Use the perfect matching $AB,CD$. At each vertex $v$, let $C_v$ be one of the two curves $C_{v;ef},C_{v;fe}$ fixing the two incident edges outside this matching. Order the fibre classes as
$$
 F_{AB},F_{AC},F_{AD},F_{BC},F_{BD},F_{CD}
$$
and then use $C_A,C_B,C_C,C_D$. The Gram matrix of these ten classes is
$$
 G=
 \begin{pmatrix}
  2(J_6-I_6)&M\\
  M^{\mathsf T}&-2I_4
 \end{pmatrix},
 \qquad
 M=\begin{pmatrix}
 2&2&1&1\\
 0&1&0&1\\
 0&1&1&0\\
 1&0&0&1\\
 1&0&1&0\\
 1&1&2&2
 \end{pmatrix}.
$$
Here $J_6$ is the all-ones matrix.

Indeed distinct fibre classes meet twice. In the product intersection ring multiply the four equation classes by the two fibre classes. The coefficient of the square-free product of all six edge classes counts ways to assign each vertex a distinct incident edge from the four remaining edges. The remaining graph is a four-cycle or a triangle with a leaf, giving two assignments in either case. The entries of $M$ follow from the fibre description. A fixed edge gives zero, a nonincident one gives degree one, and the third incident edge has degree two by the quadratic expression above.

Each $C_v$ has square $-2$ by adjunction. Two of the chosen curves with a common fixed edge are disjoint because their distinguished values on it disagree. If no fixed edge is shared, the two vertices form a matching pair, say $A,B$. All four cross edges have been fixed, so the two remaining equations at $C,D$ prescribe independent values on $CD$. These values disagree for general forms. Thus the four curves are pairwise disjoint.

Direct elimination gives $\det G=-320$. Consequently the ten classes span a full-rank sublattice $\Lambda$ and $\rho=10$. Moreover $\Lambda$ contains **all** six component classes at each vertex. For incident edges $e,f,g$ write $C_{ef}=C_{v;ef}$, and observe
$$
 C_{ef}+C_{eg}=F_e=C_{fe}+C_{ge},
 \qquad
 C_{ef}+C_{fe}=F_e+F_f-F_g.
$$
The first equality is fibre splitting. The second follows by using the first equality at the other two edges. These identities recover all six classes from one of them and the fibre classes.

## Fibre types, ranks and torsion

We first justify that the four distinguished reducible fibres exhaust the reducible fibres on the generic surface. One may use the four independent sections in the separated-theta argument after passing to the dominant presentation in the companion proof. Here is a direct verification from the equations instead.

For $t$ outside the four distinguished values, the two trilinears on $(\mathbb P^1)^3$ are unrestricted for fixed $t$ and fixed first two forms. The locus where their common curve contains a component constant in one of the three coordinates has codimension at least two. Indeed, at a given value of that coordinate the resulting two bilinear forms on $(\mathbb P^1)^2$ must have a common factor. Proportional bilinear forms cost three conditions, including the lower-dimensional cases with a zero form. A common linear factor in one of the two coordinates also costs three conditions, since a specified factor costs two on each form and varies in one parameter. Allowing the fixed coordinate value to vary gives the claimed bound. Thus such a component does not occur even after varying $t$ on the generic surface.

Every coordinate has total degree two on the complete intersection. A reducible curve without constant coordinates must therefore have two components of multidegree $(1,1,1)$. Either one is the graph of two projectivities from the first line to the others, by normalizing it and using degree one. Such graphs form a six-dimensional family. Containing a prescribed graph costs four conditions on each trilinear, since restriction gives the full system of binary cubics. This again costs at least two conditions before varying $t$. The earlier node argument excludes nonreduced fibres. All remaining singular fibres are therefore integral with a single ordinary node by arithmetic genus one. The Euler number of a K3 surface is 24. Subtracting the contributions of four $I_2$ fibres leaves sixteen $I_1$ fibres.

The Shioda–Tate formula now gives rank $10-2-4=4$. For a nonzero section $P'$ and zero section $O$, the height satisfies
$$
 \langle P',P'\rangle=4+2(P'\cdot O)-\sum_v\operatorname{contr}_v(P')\ge2,
$$
because the only nonzero corrections come from the four $I_2$ fibres and are each $1/2$. Thus there is no nonzero torsion.

## Saturation

Write $i=[\operatorname{NS}(Y):\Lambda]$. Then $i^2$ divides 320, so $i$ is a power of two. The trivial lattice of an elliptic projection is generated by the fibre, the zero section and one nonidentity component at each of the four $I_2$ fibres. Its absolute determinant is 16. The height determinant, by orthogonal projection and triviality of torsion, is
$$
 \frac{320}{16i^2}=\frac{20}{i^2}.
$$
In Euclidean dimension four the open balls of radius $1/\sqrt2$ about the lattice points are disjoint by the height bound. Hence a fundamental region has volume at least $\pi^2/8$, the volume of such a ball. This gives $20/i^2\ge\pi^4/64>5/4$ and rules out $i\ge4$.

Suppose $i=2$ and consider a nonzero half-class in the quotient. We may write it as half a sum of some of our ten basis elements. We use the symmetries of the **generic coefficient family** to constrain this class.

At each vertex the two summands of $q_v$ can be interchanged by a Galois action fixing the choices at the other vertices. In fact the ordering is given by adjoining the square root of the discriminant of the binary quadratic determinant of the matrix pencil. This discriminant is nonsquare for a generic form. On the affine coefficient space, specialize the matrix pencil to
$$
 \begin{pmatrix} u&cv\\v&u\end{pmatrix}.
$$
The result has discriminant $4c$, a nonsquare. A polynomial square in the rational function field over an algebraically closed constant field would already be a polynomial square by unique factorization. The four discriminants involve disjoint sets of independent coefficients, so their square classes are independent. We may use affine coefficients throughout, since overall scalings are immaterial. Thus the four independent interchanges act on the geometric generic Néron–Severi lattice.

If the half-class includes $C_v$, subtracting its conjugate under the interchange at $v$ would make
$$
 \tfrac12(F_e+F_f-F_g)
$$
integral by the component identities, with $e,f$ the two edges fixed on $C_v$. Its square is $-1$, impossible in the even intersection lattice of a K3 surface. Thus the half-class uses only fibre classes.

Let $R$ be the selected set of edges. Pairing with each $C_v$ shows that the number of members of $R$ in each triangle opposite $v$ is even. Such a set is a cut. Indeed, label $A$ by zero and every other vertex by the indicator of membership of its edge to $A$. The triangle conditions give membership of any edge as the difference of its labels modulo two. A nonempty cut has size three or four. The square of the half-sum equals $\binom{|R|}{2}$, so evenness forces size four.

A permutation of the four vertices permutes the independent generic coefficients and the six projective lines. It therefore transports integral classes on the geometric generic surface to integral classes, and preserves $\Lambda$ by the component identities. The three four-edge cuts are permuted transitively, so integrality for one gives three distinct nonzero cosets modulo $\Lambda$. This contradicts $i=2$. We conclude that $i=1$.

## The height matrix and descent

For the projection $AB$ take the origin $O=C_C$, using the convention that $C_A$ fixes $a_{AC}=b_{AD}=0$ and $C_B$ fixes $a_{BC}=b_{BD}=0$. Abbreviate the six ordered fibre classes by $a,b,c,d,e,f$ respectively. A basis of the trivial lattice is
$$
 T=(a,C_C,b-C_A,a-c+C_A,d-C_B,a-e+C_B).
$$
Indeed the last four vectors are the four components with a fixed $AC$ or $BC$ coordinate in the distinguished fibres at $A,B$. The component identities give these expressions, and their intersections with $C_C$ vanish. Append
$$
 V=(C_A,C_B,C_D,f).
$$
This gives a basis of the full lattice, as the ten original generators are recovered integrally. By restriction to the generic fibre and subtraction of the appropriate multiples of $O$ to get degree zero, the four appended classes give a Mordell–Weil basis. With $T,V$ viewed as column matrices, the negative product after orthogonal projection is
$$
 -V^{\mathsf T}\left(G-GT(T^{\mathsf T}GT)^{-1}T^{\mathsf T}G\right)V.
$$
This is the matrix in the statement. The other five projections follow by permuting vertices.

For the configuration family with exterior field $\mathbb Q(W)$, allowing independent changes of the six path coordinates makes the map to the trilinear coefficient space dominant, as proved in the companion note. Consequently, after adjoining these coordinate changes as parameters we obtain a geometric generic surface of the above kind up to field extension. The geometric Néron–Severi lattice is unchanged by extending algebraically closed fields in characteristic zero. All the numerical conclusions therefore apply to the surface over the algebraic closure of $\mathbb Q(W)$.

Finally the concurrence construction supplies the two summands of each trilinear **over $\mathbb Q(W)$**. At each vertex the three distinct rational pencil centres form a triangle, and a rational change of plane coordinates sends them to the coordinate vertices. The determinant then splits into the two products of three linear coordinates without a field extension. Thus all the fibre classes, the components used above and the chosen zero sections are defined over the exterior field. The four generator classes give rational sections there. Changing the origin to a different rational section transports the group by translation, so the exact rank and torsion conclusions apply to the original theta presentations.

