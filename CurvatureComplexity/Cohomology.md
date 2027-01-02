# The complexity of comparing triangulated six-manifolds

A description by a cup product table can be much shorter than a triangulation produced by repeating a basic block once per unit of a structure constant. We give a polynomial bit construction of **actual triangulations**, including for binary coefficients. This makes the earlier [triple cup construction](../GeometricIsomorphism/Tensors.md) a two-way complexity comparison.

## 1. The comparisons

Use finite abstract simplicial complexes, with vertex numbers and maximal simplices listed. Let $\mathcal M$ consist of smooth triangulations of closed connected simply connected spin six-manifolds with torsion-free integral homology, $b_3=0$ and $p_1=0$. Here the promise is existence of a compatible smooth manifold with these properties. The diffeomorphism statement applies to any such compatible smooth structures. No algorithm for recognizing this promise is needed.

Write $\mathrm{TI}_R$ for comparison of dense trilinear forms on three ordered finite free modules of positive ranks over $R$, with independent invertible mode maps. Integers and primes are binary. For $\mathrm{TI}_{\rm fin}$ the common field is presented as $\mathbb F_p[t]/(h)$ with $h$ monic irreducible of positive degree, listed densely, and coefficients in the power basis. For each cohomology comparison the input is two triangulations in $\mathcal M$, and the coefficient prime when variable. The base ring is fixed by every algebra map.

**Theorem.** Under deterministic polynomial-time many-one reductions respecting the input promises, one has the following equivalences.

| Tensor comparison | Equivalent comparisons on $\mathcal M$ |
| --- | --- |
| $\mathrm{TI}_{\mathbb Z}$ | Diffeomorphism, oriented diffeomorphism, homeomorphism, homotopy equivalence, or integral cohomology ring isomorphism |
| $\mathrm{TI}_{\mathbb F_p}$ for a fixed prime | Cohomology algebra isomorphism over that prime field |
| $\mathrm{TI}_{\rm fin}$ | Cohomology algebra isomorphism over a variable prime field |

In each row the algebra may be compared with the grading retained or forgotten. In the last row the reduction uses the characteristic of the given field. It also works for extensions of a fixed prime field using just that prime. The integral and prime-field reductions **to** triangulations use the same family, with prime-field entries lifted to ordinary integers. The graph comparison reduces to each row by [the diagonal pencil, §3](../GeometricIsomorphism/Tensors.md), using a separate trivial decision if a graph is empty.

Thus the polynomial many-one closures agree within each row. This is a completeness statement about independently specified geometric inputs. It supplies no inference that ordinary graph isomorphism and general tensor isomorphism have the same complexity. For background on tensor isomorphism classes and algebraic encodings see [Grochow and Qiao](https://arxiv.org/abs/1907.00309).

## 2. From triangulations back to ordinary tensors

Under the promise all cohomology is in even degrees, and is free over the coefficient ring in question. Compute bases, cycle representatives and multiplication tables by the simplicial cochain complex and ordered simplicial cup product. In fixed dimension the number of faces is at most a constant times the input list length. Over a prime field this uses linear algebra in polynomial bit length. Over the integers use [Kannan and Bachem's polynomial Smith algorithms with multipliers](https://epubs.siam.org/doi/10.1137/0208040). In each degree first extract an integral kernel basis, then put the image in this basis in Smith form. The free coordinates are quotient coordinates, with the corresponding basis lifts as representatives. Unimodular inverse matrices have polynomial bit length by the minor bound. There are a bounded number of rounds of basis changes and products. Thus this too has polynomial bit cost.

For graded comparison it suffices here to compare the **ungraded** algebras, even for general members of the promise. Indeed the positive ideal $J$ is the nilradical. One must take care if products of degree two fail to span degree four. We give the precise argument next.


By Poincaré duality write the algebra as

$$
R\oplus V\oplus V^*\oplus R\epsilon
$$

in degrees $0,2,4,6$, with $vw=\mu(v,w,-)$ and $v\ell=\ell(v)\epsilon$, where $\mu$ is the symmetric triple cup form in a chosen top generator. The rank of $V$ is determined by the total rank. If $J^3=0$ then $\mu=0$, so that rank suffices. Otherwise the saturation of $J^3$ is $R\epsilon$ (over a field saturation does nothing). Triple multiplication on $J$ takes values there, with radical $\operatorname{rad}(\mu)\oplus V^*\oplus R\epsilon$. Passing to the quotient recovers the form on $V/\operatorname{rad}(\mu)$ up to a unit. The radical in $V$ splits off since it is the kernel of a map between finite free modules over a principal ideal domain. Adding back its known rank recovers $\mu$ up to the same unit. A mode map $B:V\to V'$ with $\mu'(B-,B-,B-)=d\mu$ extends to a graded isomorphism by $d(B^{-1})^*$ in degree four and $d$ in degree six.

Over $\mathbb Z$ the unit is a sign, absorbed by negating $B$ if necessary. Thus graded ring isomorphism is equivalent to orientation-preserving diffeomorphism by [Wall's Theorem 5](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/wclass5.pdf#page=7), since the third Betti number and Pontryagin functional vanish. This includes comparison for given orientations, since one may take the respective oriented top generators in this argument. All intermediate topological equivalences in the first row imply graded ring isomorphism.

Finally the multiplication tensor of a unital associative algebra suffices for ungraded comparison over either ring. An ordinary trilinear equivalence gives three invertible linear maps $a,b,c$ with $a(x)b(y)=c(xy)$ by dualizing the last mode. Put $u=a(1)$ and $v=b(1)$. Left multiplication by $u$ and right multiplication by $v$ are bijective, so both elements are units. Then

$$
x\longmapsto u^{-1}c(x)v^{-1}
=u^{-1}a(x)=b(x)v^{-1}
$$

is a unital algebra isomorphism by the given identity. Conversely an algebra isomorphism gives the three maps at once. This proves the reverse reductions.

## 3. Realizing a binary cubic without repeating its coefficients

We prove a geometric construction with an independent input condition. Let

$$
C(x)=\sum_{\nu} c_\nu x_{i_\nu}x_{j_\nu}x_{k_\nu}
$$

be an integral homogeneous cubic with dimension listed explicitly and coefficients in binary. Repeated indices are allowed. Let $\mu_C$ be the coefficient of $stu$ in $C(sv+tw+uz)$ as a function of $v,w,z$.

**Realization lemma.** There is a polynomial-size triangulation in $\mathcal M$, obtainable in polynomial bit time, with a basis of second cohomology in which the oriented triple cup form is $\mu_C$.

Build a list of formal generators of a free abelian group. Start with one per input coordinate. Use auxiliary generators with defining relations

$$
e_{\rm new}=\pm e_i,\qquad
e_{\rm new}=e_i+e_j
$$

using earlier generators. For each nonzero monomial produce three fresh outputs representing $c_\nu e_{i_\nu}$, $e_{j_\nu}$ and $e_{k_\nu}$ by binary doubling, addition and signed copies. Outputs are never reused. Zero monomials can be discarded. To bound occurrences of any generator, distribute multiple uses via binary trees of copy relations, counting the two terms of a doubling separately. These trees can be placed before the earliest use after their input is defined. Thus each generator occurs in at most three relations counting its own definition. The total size is linear in the number of inputs and total bit length of the monomial list up to a constant. The relation vectors, together with the input generators, form a unimodular basis by triangularity.

Take an oriented connected sum $M$ of one $S^2\times S^2\times S^2$ per output triple and one $S^2\times S^4$ per remaining generator. Use their factor two-spheres as the homology generators. All summands are spin with zero first Pontryagin class by stable triviality of sphere tangent bundles. The connected sum is spin with $p_1=0$ by restriction to punctured summands in degrees two and four. In particular $H_2(M)$ is exactly the free module just described.


Represent each relation vector by an embedded oriented sphere, taking separate signed parallel factor spheres for the occurrences and joining the two or three spheres by tubes along a chain. Parallel copies can be chosen disjoint also across different factors in a triple block, by choosing different constant coordinates in the shared fixed factors. Arcs for the tubes can be chosen mutually disjoint and avoiding the spheres except at prescribed disks, by general position. The connected sums of the oriented spheres represent the required sums of classes. Their oriented normal four-plane bundles are trivial. Indeed $w_2$ vanishes by spin and $w_2(TS^2)=0$, and the clutching class in $\pi_1SO(4)=\mathbb Z/2$ is detected by $w_2$. Choose framings and do simultaneous surgery replacing $S^2\times D^4$ by $D^3\times S^3$. Polynomial control of this construction is given in §4.

Let $W$ be the seven-dimensional trace and $N$ its outgoing boundary. From $M$ the handles are of index three, and their boundary map into $H_2(M)$ lists the relation vectors. Thus $H_2(W)$ is the free quotient on the input generators and $H_3(W)=0$ by independence. From $N$ the handles are of index four, giving $H_2(N)\cong H_2(W)$ and the same fundamental group, which is trivial on both sides. Surgery decreases Euler characteristic by two per sphere. Since $\chi(M)=2+2b_2(M)$ and the second Betti number drops by one per relation, duality gives $b_3(N)=0$. Moreover $H_3(N)$ has no torsion by duality and the universal coefficient theorem since $H_2(N)$ is free. These same theorems give torsion-free homology in all degrees.

The maps from $H^2(W;\mathbb F_2)$ and $H^4(W;\mathbb Z)$ to the corresponding groups of $M$ are injective by the handle indices. The classes $w_2$ and $p_1$ of $W$ therefore vanish and restrict to zero on $N$. Each second cohomology class on $N$ extends uniquely to $W$. On $M$ the extended class is given by substituting the linear expressions of the construction in the input coordinates. The oriented triple evaluations agree on the two boundaries by the relative fundamental class of $W$. On $M$ only the triple blocks contribute and each contributes the full polarization of its product of three coordinates. Substitution gives precisely $\mu_C$ even with repeated indices. This proves the algebraic and smooth claims.

## 4. Polynomial size of the triangulation

We describe the uniformity details since just invoking a classification by integral forms would not bound triangulation size. All dimensions below are fixed. The construction builds the complement of the framed spheres from a fixed finite list of local pieces, then fills its surgery boundaries.

**Routing.** Let $l$ be one plus the total number of generators and occurrences. Use a doubled rectangular six-box as a sphere, reserving one side of the double for the construction. In the interior of this side place disjoint fixed-size box holes in a row. Insert the punctured summands in these holes, identifying their boundary spheres by standard oriented connected sum charts. The bounded number of occurrences per summand permits a fixed finite list of such pieces. Inside each piece take the disjoint factor spheres described above. From each disk used to join two spheres, run a thin tube to a prescribed port on the upper face of the box hole. This is possible for every local pattern by disjoint arcs as above, meeting the designated face normally. All ports have distinct first coordinates over the entire row, with fixed spacing, and the same second coordinate, say zero. Use the third coordinate as height, with zero at the ports. The remaining three coordinates in the routing region can be fixed at the same interior values.

For each link between two ports number it $j\ge1$, and set $h_j=10j$. At each end go vertically from height zero to $h_j$, then in the second coordinate from zero to ten. Join these last points by the straight segment at height $h_j$ in the first coordinate. Vertical segments are separated by the first coordinates of the ports. The joining segments avoid all vertical segments by the second coordinate, and different joining segments and their lateral approaches are separated by height. Taking port spacing at least ten leaves uniform room for rounding the four bends and for thickening. The box dimensions are $O(l)$ and a fixed-mesh subdivision has polynomially many cells. The word of bend types along any link has bounded length independently of the distances traveled.


**Framing and fixed pieces.** In each straight passage the joining surface is a small circle times an interval. Its sufficiently small normal disk neighborhood is a product there. At a bend one carries the circle along the rounded arc using a rotating normal frame, with a fixed adjustment at an end when needed for the oriented tube attachment. Only finitely many directions, endpoint patterns and signs occur. Each complete relation sphere runs through at most two links. Its neighborhood therefore has only finitely many local descriptions up to inserting straight product intervals. In this assertion we keep just that sphere's neighborhood, not its position relative to unrelated blocks. In each occurrence the disk or twice punctured sphere pieces within a summand have disjoint neighborhoods fixed independently of the other links outside that summand.

More explicitly, shorten the straight cylinders in the abstract description of a single relation neighborhood to fixed lengths. Shortening does not change the normal bundle, which was proved trivial above. For each of the finitely many shortened descriptions choose one trivialization of that four-plane bundle. Arrange it to be constant in the length direction on a small central band of each straight cylinder in the local product coordinates. This is done by precomposing its frame function there with a smooth reparametrization constant on the band and unchanged near the ends. The frame may depend on the circle coordinate, so this operation does not require a loop of frames to contract. Restore the actual lengths by inserting copies of these product bands. Thus the framing on the lateral boundary is part of a finite list of local data. A summand can meet only a bounded number of the descriptions, hence still has finitely many possibilities. Distances can all be taken integral multiples of a common spacing with fixed short end segments reserved for the bends.

**Assembly.** Use the same mesh and transverse coordinates throughout the straight runs. Cut the box into ordinary cells, end and bend pieces, summand regions and product strips. Mesh planes transverse to a straight strip cut it in the same cross section. One may take a fixed small square box in each transverse coordinate around its axis, inside the separated corridors, leaving ordinary cells outside. Use product collars at all cuts and round the fixed local corners as needed. Excise the open framed disk neighborhoods. On each new lateral face use the product subdivision of the corresponding part of the relation sphere with a fixed triangulated $S^3$ in the framing just chosen. The sphere parts can be triangulated with common circle cuts and identical subdivisions on repeated intervals.

For precision on the finite choices of triangulations, prescribe the cut triangulations first from lower-dimensional faces upward, using the product charts on their collars. Extend across the compact remaining pieces by the relative smooth triangulation theorem of Whitehead, as stated in [Milnor and Stasheff, *Characteristic Classes*, discussion of smooth triangulations](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/milnstas.pdf#page=236). For faces with corners one can first retain the product subdivision in the boundary collars and round inside those collars, then extend on the smooth remainder. The marked boundary of a normal disk neighborhood is triangulated using its framing charts before extending on the complement. Product cells can be subdivided by face chains so the subdivisions agree on common subproducts. This involves only finitely many fixed choices, including the possible transverse framing patterns, made once for the entire construction. No bound on the size of a triangulation supplied for a varying smooth input by a general existence theorem is used.

For each removed neighborhood triangulate the filling by the same finite choices. The relation sphere consists of two end disks joined by a chain of annuli, since each relation uses a chain of two or three signed spheres. Parameterize the annuli as circle cylinders, matching circular cuts, and use disks at the two ends. A disk cylinder capped off at both ends by rounded three-ball caps fills it by a smooth three-ball. This requires only one disk cylinder per annulus and two caps. More explicitly choose these filling models for the finitely many shortened descriptions, with product bands at the same cuts, and lengthen by inserting disk cylinders. Take their products with the fixed three-sphere, arranging the sphere part of the preceding boundary triangulation from these models. Thus the triangulated filling has exactly the required attaching data in the chosen framing. Subdivision into an abstract simplicial complex costs only a constant factor per cell in fixed dimension by taking face chains of embedded cells. If using cell gluings, keep distinct interior cells separate and subdivide their shared faces identically. The output triangulates the smooth surgery manifold.

The number of pieces, lengths of the strips and number of inserted bands are polynomial in $l$. Face lists, incidence identifications and subdivisions use polynomially many symbols with indices of $O(\log(l+1))$ bits. The finite local triangulations and attaching lists can be fixed as constants in one uniform reduction. This proves polynomial bit complexity and completes the realization lemma.


## 5. Tensor inputs and the coefficient prime

For an integral tensor $T$ take the cubic $C_T$ in [the triple cup construction, §1](../GeometricIsomorphism/Tensors.md). It adds to the trilinear expression the terms

$$
\sum_{i=1}^3\sum_{j=1}^{m_i} t_{ij}\xi_{ij}(x_i),
\qquad (m_1,m_2,m_3)=(2,3,4)
$$

with scalar slots and dual copies of the modes. Its dimension and number of extra monomials are linear in the sum of the mode ranks up to constants. By that theorem and §2 here, the cohomology isomorphisms for the realization lemma project onto exactly the tensor isomorphisms. In particular a unit scaling of the top generator can be absorbed by one mode. The canonical lifts exist for all tensor witnesses. This proves the forward reduction in the first row.

For a prime field take least nonnegative integral representatives in the same construction and compare cohomology over the given prime. Torsion freeness identifies cohomology and its products with reduction of the integral ring. The polarization uses coefficient extraction before reduction, never division by six. The cited recovery applies even at two and three. This proves the second row.

### Allowing extensions

We supply the additional descent to the characteristic so the uniform field presentation incurs no expansion by field cardinality. All vector spaces in the following algebra construction are regarded over $k=\mathbb F_p$. Let $K=k[t]/(h)$ and $\theta=t\bmod h$. Regard the input as a $K$-bilinear product

$$
X\times Y\longrightarrow Z,\qquad (x,y)\longmapsto xy
$$

where $Z$ is the $K$-dual of the third mode. Isomorphism by three $K$-linear maps is exactly the trilinear comparison using inverse transpose in the third mode.

Construct a finite-dimensional unital associative $k$-algebra with orthogonal idempotents labelled by distinct vertices. Their span is a product of copies of $k$. All remaining spaces are in a nilpotent ideal $J$. A space denoted $i\to j$ is acted on by idempotent $i$ on the left and $j$ on the right, with all other idempotent actions zero on those sides. Use the following six initial vertices $A,B,C,D,E,F$, and these spaces in the first layer $J/J^2$, choosing actual copies inside $J$.

| Space | Position |
| --- | --- |
| $X,Y$ | $A\to B,\ B\to C$ |
| $U_X,U_Y,U_Z$, each $k^2$ | $D\to A,\ E\to B,\ A\to F$ |
| $W$, a copy of $Z$ | $F\to C$ |

In the second layer take $Z$ at $A\to C$, $X'$ a copy of $X$ at $D\to B$, and $Y'$ a copy of $Y$ at $E\to C$. Include the input product with values in $Z$. In addition, for $u=(s,t)$ define

$$
U_X X\to X',\qquad U_Y Y\to Y',\qquad U_Z W\to Z
$$

by $(u,v)\mapsto(s+t\theta)v$.


For each $U$ at $i\to j$ and each of the three functions $\ell=s,t,s+t$, take a separate new vertex $a$. Insert a first layer $k$ at $j\to a$ and a second layer $k$ at $i\to a$ with product $u\cdot v=\ell(u)v$. Finally give each vertex a distinct fixed positive number of first-layer loops of dimension one, choosing once and for all the same numbers in both inputs. Set all unspecified products within $J$ to zero, including all products involving its second layer. Multiplication is associative by the matching idempotents and vanishing of triple products in $J$. The displayed second layers are all spanned by products, and $J$ is the Jacobson radical since it is nilpotent with semisimple quotient.

Any algebra isomorphism therefore induces a comparison of both layers with their product and their actions by the quotient. It fixes the vertex labels by their distinct loop dimensions in $J/J^2$. On each $U$ the three kernels of the indicated scalar functions must be preserved, forcing a scalar map by preservation of the coordinate lines and the third line. In the $U_X X$ product, evaluation at $(1,0)$ therefore identifies the induced map of $X'$ with a scalar multiple of the map of $X$. Evaluation at $(0,1)$ then forces the map of $X$ to commute with multiplication by $\theta$. This gives $K$-linearity. The same argument gives $K$-linearity on $Y,W$ and hence $Z$. The product $XY\to Z$ now gives the original tensor comparison. Conversely any such tensor comparison extends using its three maps on the corresponding copies and identity on the remaining data. The argument uses only the associated layers for recovery and permits arbitrary changes of lifts.

Use the multiplication tensor of this algebra over $k$ by §2, followed by the prime-field construction above. Its dimension is bounded by a constant times $1+[K:k] (\dim_K X+\dim_K Y+\dim_K Z)$. Tables of multiplication in the power basis follow by polynomial multiplication and reduction by the dense polynomial $h$, using polynomial bit length. There is no selection of a generator of the multiplicative group. Conversely a variable prime is a degree-one presentation. This proves the last row.

## 6. The same comparison on a common sharp geometric range

Fix a single smoothly triangulated closed oriented hyperbolic six-manifold $B$ of volume $v$ and sectional curvature $-1$. The integral row for diffeomorphism, homeomorphism, homotopy equivalence and **graded** cohomology remains valid on the promise of connected sums $B\mathbin{\#}M$ with $M\in\mathcal M$ and $b_2(M)>0$, even if no decomposition is given. To see the reverse reduction, take the triple cup form on free second cohomology by §2, using Smith form to discard torsion, and build the abstract unital algebra with degrees $0,2,4,6$ from that form. Use its multiplication tensor. This tests precisely that the triple forms agree up to sign. Integral orthogonal cancellation of the common $B$ form by [the cancellation lemma](../GeometricIsomorphism/Tensors.md) and Wall's theorem give an oriented diffeomorphism of the simply connected summands and hence of the sums. A graded ring isomorphism or homotopy equivalence gives the necessary triple form comparison directly.


For the forward reduction perform the one additional connected sum in fixed simplex charts. Removing the interior of a top simplex on each side and joining the two boundary spheres with a triangulated product collar costs polynomial size. The triple cup realization of §5 has positive second Betti number. Thus no promise recognition or extraction of the connected sum is used in either direction. We make no ungraded ring assertion for this last family, which can have odd cohomology.

Assuming [McCormick's comparison theorem, Theorem 1.1](https://hexagonmath.org/pdf/2701.01610v1) as stated, every manifold in this last promise has Yamabe invariant $-30v^{1/3}$, unattained. The exact volume-renormalised mass range for one puncture is $(10v,\infty)$, and the infimum of least slice masses after taking the product with a circle is $v$, unattained, with the scalar and end conditions in [the common range theorem, §5](../GeometricIsomorphism/Tensors.md). Indeed that proof uses only simple connectivity of the extra summand for [Petean's nonnegative Yamabe theorem](https://arxiv.org/abs/math/9808062), the degree-one pinch and the strict increase in the second Betti number. These hypotheses hold throughout the promise. All polynomial comparisons above are independent of the comparison preprint.

