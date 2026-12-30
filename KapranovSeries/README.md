# Independent coefficients and derivatives of Kapranov series

Fix a degree bound $B\ge1$ and any finite number $r\ge2$ of labels. There are smooth projective geometrically integral varieties $X_1,\ldots,X_r$ over $\mathbb Q$, all full extension schemes on one smooth rational cubic, with the following properties over every number field $E$ of degree at most $B$. Write $K(E)=K_0(\operatorname{Var}_E)$, let $\mathbb L$ denote the affine line and put
$$
 x_{i,m}=[\operatorname{Sym}^m X_{i,E}],\qquad
 Z_i(t)=1+\sum_{m\ge1}x_{i,m}t^m .
$$

1. All $x_{i,m}$ for $m\ge1$ together are algebraically independent over $\mathbb Z$, even modulo $\mathbb L$.
2. The $Z_i$ coincide coefficient by coefficient after base change to any one completion, after base change to an algebraic closure and under the integral Chow motivic measure.
3. In the fraction field $F$ of their joint polynomial coefficient ring, the series are differentially algebraically independent over $F(t)$ for $d/dt$. In particular no nonzero polynomial relation over $F(t)$ holds among any finite list of distinct derivatives, including order zero.
4. All positive-degree coefficients of the ratios $Z_i/Z_1$ for $2\le i\le r$ are jointly algebraically independent even modulo $\mathbb L$. Every one belongs to all the comparison kernels in assertion 2.

The field in assertion 3 is formed from the indicated subring. No domain property of the full Grothendieck ring is assumed.

## 1. Recovering a symmetric factor

We adapt the canonical divisor comparison of [Cyclic powers](../CyclicPowers/README.md). Work over a number field $E$. Let the factors $X$ be smooth projective geometrically integral varieties of dimension $n\ge2$ with ample canonical bundle. Consider a product $Z$ of positive symmetric powers of such varieties, allowing repetitions.

Each $\operatorname{Sym}^m X$ has ample rational canonical divisor and canonical singularities. Indeed the permutation quotient of $X^m$ is étale in codimension one, so its rational canonical divisor pulls back to $K_{X^m}$. At a fixed tuple a permutation of cycle lengths $l_j$ acts by permutations of tangent blocks along its cycles. Its age is
$$
 \frac n2\sum_j(l_j-1).
$$
This is at least one for each nonidentity stabilizer element and there are no pseudoreflections. The same argument applies to products by adding ages, using the Reid–Tai criterion as in the cyclic case. Thus a smooth projective resolution of $Z$ has canonical model $Z$.

For each factor $\operatorname{Sym}^m X$ with $m\ge2$ there is one irreducible component $T$ of the reduced singular locus, given by cycles having a repeated point in this factor, with all other factors unrestricted. To justify the singularity test, pass to the complex numbers. An analytic germ at a tuple is a ball in the tangent representation modulo the stabilizer, by local linearization using averaged coordinates. The nonfree locus in the ball is a finite union of linear spaces of complex codimension at least two. Its complement is simply connected by general position for disks. At each point with nontrivial stabilizer the quotient is singular, by the Chevalley–Shephard–Todd criterion. Thus the local topological fundamental group of the smooth locus of this germ is the stabilizer, by the free covering of the complement. These groups can be read on arbitrarily small balls since radial contraction between radii preserves the complement up to homotopy.

Write $R$ for the product of all factors except the selected one. The normalization of $T$, with its map to $Z$, is
$$
 \nu: \widetilde T=X\times\operatorname{Sym}^{m-2}X\times R\longrightarrow Z,
 \qquad (x,D,y)\longmapsto(2x+D,y).
$$
Here $\operatorname{Sym}^0 X$ is a point. The map is proper with finite fibres, generically one-to-one over cycles with a single double point and otherwise distinct support, and its source is normal. This also proves the irreducibility assertion.

On this normalization there is an intrinsic rational divisor class
$$
 \nu^*K_Z-K_{\widetilde T}\ \sim_{\mathbb Q}\ \operatorname{pr}_X^*K_X .
$$
Indeed pull back to $X\times X^{m-2}\times R$ and use the coordinate repetition map to $X^m\times R$. The repeated coordinate contributes twice to the first canonical class and once to the second. The other coordinates and the entire product $R$ cancel. The ordering maps used here are étale in codimension one. The equality descends for rational divisor classes by taking norms of rational functions after clearing denominators. The projective image given by a sufficiently divisible multiple is exactly $X$ over $E$, with map the indicated projection, since the remaining factors are proper geometrically integral and $K_X$ is ample.

The order $m$ is intrinsic to $T$ as well. Over the complex numbers take the largest order of the local group above on $T$ away from all other singular components. All other factors are smooth there. The group for multiplicities $a_1,\ldots,a_s$ in the selected cycle has order $\prod_j a_j!$. Its maximum is $m!$, attained exactly when the support is a single point. Consequently both $m$ and the closure $D_T$ of this maximum locus are intrinsic. That closure is the small diagonal times $R$, defined over $E$. The reduced inverse image of $D_T$ in $\widetilde T$ maps isomorphically to $D_T$. Indeed it is the graph of $x\mapsto(m-2)x$ times $R$. The small diagonal itself is a copy of $X$ since the diagonal embedding descends to a closed immersion into the quotient, by exactness of finite group invariants in characteristic zero.

Intersecting all $D_T$ with reduced structure gives a product of one copy of each recovered $X$ and the remaining smooth factors of order one. The recovered maps to the individual $X$ on this intersection are intrinsic by the normalization construction. Their joint map is projection to the product of the recovered copies. If each recovered $X$ has an $E$-point, any fibre over an $E$-point recovers the product of all the order-one factors up to $E$-isomorphism. With no singular components this product is $Z$ itself. This avoids any cancellation assumption for products.

## 2. From canonical models to independent classes

Use [Exact companions, §6](../ExactCompanions/README.md) with the counts given by $r$ distinct primes $p_i$ and take dimension at least two. The resulting $X_i$ have ample canonical bundle and exactly $p_i$ points over each $E$ under consideration. Thus §1 recovers the label of every higher symmetric factor by its point count. It also recovers the product of the order-one factors, whose point count determines their multiplicities by unique factorization.

For each monomial in the $x_{i,m}$ take the product of smooth projective resolutions of the symmetric factors. Its class equals the monomial modulo $\mathbb L$ by [Shein, Theorem 1.4](https://arxiv.org/pdf/2508.15065), which gives $\mathbb L$-rational singularities of symmetric powers of smooth varieties over characteristic zero fields. In particular this step concerns the actual coefficients of the Kapranov series.

The products of resolutions are of general type and hence geometrically non-uniruled. As in [the stable birational test, §1](../GrothendieckCompanions/README.md), stable birationality then implies birationality by factoring the projections through the non-uniruled bases. Birational smooth projective varieties have identical pluricanonical rings. Taking Proj recovers the products of singular symmetric powers by §1, so distinct monomials cannot be stably birational. The empty product is separated by dimension after cancellation of the projective spaces. The additive stable birational measure modulo $\mathbb L$ sends these smooth products to distinct basis elements. This proves assertion 1.

## 3. Comparing singular symmetric powers

The underlying varieties are isomorphic over every completion and over the algebraic closure, which gives the corresponding series comparisons. For integral Chow motives it is important to compare the singular classes directly. We use the group actions in the construction.

Before twisting there is a common projective variety with a finite group $G$ acting, and the twisting homomorphisms from the splitting group are intertwined by units of $\mathbb Z[G]$. For every smooth projective $G$-variety the corresponding twists therefore have isomorphic integral Chow motives by [descent of graph cycles](../FiniteCorrespondences/README.md). This argument also works for disconnected smooth projectives, separating dimension strata as necessary.

For any reduced projective $G$-variety $U$ the integral Chow measures of its twists agree. Indeed take an equivariant projective resolution $V\to U$ by functorial resolution in characteristic zero, isomorphic over an invariant smooth open dense in each component. Write $A$ for the reduced complement and $D$ for its reduced inverse image. Each twist satisfies
$$
 [U^{\rm tw}]=[V^{\rm tw}]-[D^{\rm tw}]+[A^{\rm tw}].
$$
The last two terms have smaller dimension, proving the assertion by induction. Apply this to the symmetric powers of the common variety with diagonal $G$-action. Twisting commutes with forming the symmetric power since both constructions agree with their descent data over the splitting field. Base change then gives assertion 2 over $E$. No division by the order of a symmetric group occurs.

In fact the local and algebraic closure kernels on the polynomial coefficient ring are exactly the ideal generated by $x_{i,m}-x_{1,m}$ for $i>1$ and $m\ge1$. After identifying the labels the monomials remain independent by the same geometric argument with one variety. In that argument the multiplicity of the sole order-one factor follows from dimension. Over a completion or an algebraic closure one can still use the complex germ test for isomorphisms by descending the varieties and any proposed isomorphism to a finitely generated characteristic zero subfield and embedding it in $\mathbb C$. The stable birational test and Shein's theorem apply over the original field. We make no such kernel equality claim for the Chow measure.

## 4. Differential independence and ratios

By assertion 1 the field $F$ is a rational function field in all the $x_{i,m}$ over $\mathbb Q$. Suppose a nonzero polynomial in finitely many jet variables over $F(t)$ vanishes when evaluated at the indicated derivatives of the $Z_i$. Choose such a polynomial $P$ of least total degree. Its coefficients involve only finitely many of the independent parameters. For each fixed $i$ and every sufficiently large $N$, apply the coefficient derivation $\partial/\partial x_{i,N}$ on $F((t))$ to the relation. This derivation commutes with $d/dt$ and kills the coefficients of $P$. After dividing by $t^N$ the chain rule gives
$$
 \sum_{j=0}^h N(N-1)\cdots(N-j+1)t^{-j}
       P_{i,j}\big((Z_a^{(b)})_{a,b}\big)=0 ,
$$
where $P_{i,j}$ is the partial derivative with respect to jet $(i,j)$, the empty product is one and $h$ bounds the jet orders. This is a polynomial identity in $N$ over $F((t))$ since it holds for infinitely many integers. Falling factorials have distinct degrees, so every displayed partial derivative vanishes upon evaluation. In characteristic zero some partial derivative is a nonzero polynomial of smaller degree, a contradiction. This proves assertion 3.

Finally writing $Z_i=Z_1(1+\sum_{m\ge1}u_{i,m}t^m)$ for $i>1$ is an invertible triangular change of polynomial generators over the integers, retaining all $x_{1,m}$. At each order the new coefficient is $x_{i,m}-x_{1,m}$ plus a polynomial in lower orders. Assertion 4 follows together with the same differential independence for $Z_1$ and the ratios, either by the coefficient derivation argument in these new coordinates or by the product rule. All ratios become the constant series one under every comparison of assertion 2.
