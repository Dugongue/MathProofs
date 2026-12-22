# Clean multiple intersections in linear projections of the determinant orbit

Work over the complex numbers. Let $n\ge 4$ and $1\le N\le (n-2)^2$. Let $X$ be the closure of the orbit of the determinant in precisely $n^2$ variables. Let $A$ be any matrix with $N$ columns, none zero.

**Theorem.** There is a linear observation on the coefficient space of $X$ whose reduced image closure, locally over a nonempty open set of observed coordinates, is isomorphic to a product of a smooth base and the image of

$$
x\longmapsto (x_1^2,\ldots,x_N^2,Ax).
$$

The isomorphism is induced by a regular coordinate change over the base. Every point with nonzero square coordinates in this description has only smooth branches, and every nonempty collection of its branches meets cleanly, including scheme structure. For a chosen lift $x$ and other lifts $D_j x$ in the collection, where $D_j$ are diagonal signs, the intersection dimension is

$$
\dim(\text{base})+\dim\bigcap_j\ker\big(A(D_j-I)\big).
$$

The construction uses the full coefficients on a subspace of the variables. It does not require extra variables or restriction of the source to a slice. It does not assert this for arbitrary fourth-order readings.

## Recovering the common core

Write the input as $(y,z)$ with $d=n^2-N$ core variables $y$ and $N$ other variables $z_i$. A dense set in $X$ consists of

$$
G=\det\left(L(y)+\sum_i z_i B_i\right),
$$

where $L$ is a general injective map to the space $V$ of square matrices of size $n$ and the $B_i$ are arbitrary. Indeed invertible substitutions are dense in all substitutions. Write $H(y)=\det L(y)$, and let $S$ be the closure of the family of such $H$.

We show that for general $L$ the polynomial $H$ determines $L$ up to a linear change on $V$ preserving the determinant. Let $\Sigma$ be the projective rank-one matrices in the dual space, using the trace pairing. The center of projection of $L^*$ misses matrices of rank at most two in projective space. Indeed their dimension is $4n-5$ by choosing the image plane and a surjection onto it, and the center is general of codimension $d>4n-5$. Consequently projection embeds $\Sigma$. It separates points and tangent vectors since secant and tangent lines consist of matrices of rank at most two, so the very ampleness criterion applies.

The projective closure of the gradients of $H$ at smooth points of its zero hypersurface equals this projected Segre variety. Every nonzero such gradient is the projection of a rank-one cofactor functional. Conversely fix a general pair of right and left kernel lines. Matrices killing those lines on the respective sides form a vector subspace of dimension $(n-1)^2$. Its intersection with a general $L(\mathbb C^d)$ is general in that subspace and has dimension $(n-1)^2-N>0$, so it contains a matrix of rank $n-1$. This general-pair statement holds for general $L$ by taking the open conditions of expected dimension and existence of a nonzero maximal minor in the intersection on the product of the two parameter spaces. At that matrix the cofactor corresponds to the chosen pair and its projection is nonzero. This proves density.

For two general representations of the same $H$, the embeddings thus identify their two copies of $\Sigma$ by an automorphism preserving the hyperplane bundle. Its complete system is the space of all bilinear forms on the two projective factors, so this automorphism extends to a projective linear transformation of the full dual space. For clarity, such a transformation preserving $\Sigma$ acts by changes of the two factors, possibly interchanged. The maximal linear spaces on $\Sigma$ fix one factor, since the sum of two decomposable tensors with both factors independent has rank two. The two rulings are therefore preserved or exchanged. In the preserving case the induced maps of each factor are projective linear by restriction to a fiber of the other projection. Agreement on the Segre determines the projective transformation since an irreducible spanning variety cannot lie in a finite union of proper eigenspaces.

After this change the two projections on $\Sigma$ agree projectively. Their systems of sections differ by one constant scalar, because local ratios glue to a nowhere vanishing regular function on the projective product. Restriction of linear forms to $\Sigma$ is injective. Dualizing gives the claimed relation between the two maps $L$, allowing a scalar in the change of matrices. The change multiplies determinants by a constant, necessarily one by equality of the nonzero polynomials $H$.

## Choosing the linear observations

At a general core the map

$$
B\longmapsto \partial_B\det(L(y))
$$

into degree $n-1$ forms is injective, since the cofactor functionals above are dense projectively in the spanning Segre before projection. Choose $n^2$ fixed linear readings of this form giving coordinates on $V$. They may be chosen so that the last dual basis vector in $V$ is invertible at one general core, hence on an open set. Use the same readings on the coefficient of each $z_i$ of total $z$-degree one. Keep the first $n^2-1$ readings $p_i$ and call the last one $t_i$. Record as base the entire core $H$ and all $p_i$. Record also $At$.

As the final $N$ observations, take for each $i$ the coefficient of $z_i^2$ with other $z$ variables absent, evaluated at one fixed general $y_0$. In the coordinates $(p_i,t_i)$ it is

$$
a_i=c(H)t_i^2+\ell(H,p_i)t_i+q(H,p_i).
$$

Indeed it is quadratic in $B_i$. The leading coefficient can be made nonzero. At one core with $L(y_0)$ invertible choose the last dual basis vector to be $L(y_0)$ itself, giving leading coefficient $\binom n2 H(y_0)$. The same frame is used for every $i$.

Here the coefficients really are rational functions of $H$. The frame and the quadratic form are rational in $L$ and invariant under determinant-preserving matrix changes as above. For each coefficient the closure of the image of $L$ in the pair consisting of $H$ and that coefficient projects generically one-to-one onto $S$. Indeed the constructible image of the good open contains a dense open of this closure, and on that image the value over each core is unique. This gives generic degree one in characteristic zero, hence rational descent. Shrink to a smooth nonempty open of $S$ on which all coefficients are regular and $c$ is a unit.

## Moving the pins

Put $e_i=\ell(H,p_i)/(2c)$ and $x_i=t_i+e_i$. Change the observed coordinates by

$$
a_i\longmapsto (a_i-q(H,p_i))/c+e_i^2,\qquad At\longmapsto At+Ae.
$$

This invertible change gives precisely the claimed product. In detail, general cores occur over a dense open and the $B_i$ vary independently in the frame, giving every $p_i,t_i$. The square and linear map is finite onto its closed image by the monic equations for the $x_i$. Thus this product is closed relative to the chosen open and is the closure there of the dense parametrized image. In particular additional limits of determinant substitutions cannot add any branches. Even the observation retaining all $t_i$ instead of $At$ and the quadratics identifies the source over a possibly smaller core open with a product. Every other coefficient of $G$ descends by the identical argument applied to its polynomial expansion in the frame, so the source there is a graph.

Near any nonzero square tuple take local square roots $v$ near the selected lift $x$. Each sign gives a graph with last output $AD_jv$, and the graphs through the point are exactly the specified lifts. They are distinct because no column vanishes. The scheme intersection with the graph for the selected lift has equations $A(D_j-I)(v-x)=0$ and last output $Av$. This gives the dimension formula and lifts the entire common tangent space. All base directions move freely.

For example take a single row of ones, all squares one and last output $N-2h$ with $0<h<N$. There are $\binom Nh$ branches. Differences of sign vectors span the hyperplane of coordinate sum zero by swapping a negative and positive position. Thus the full intersection has just one free square-root direction besides the base, even when the number of branches is exponential.
