# Smooth intersections of quadrics preserving bounded-degree maps in every genus

## Theorem

Let $B$ be a projective scheme over $\mathbb Q$ and $V\subset B\times\mathbb P^q$ a closed subscheme. Assume that a finite list of bihomogeneous equations of relative degree two cuts out $V$ scheme-theoretically over $B$, in some projective embedding of the base. Different base degrees are allowed. No smoothness, reducedness or flatness of $V$ is required. Fix $D\ge1$.

There exist a linear inclusion $\mathbb P^q\subset\mathbb P^N$, a closed family $H\subset B\times\mathbb P^N$ defined by $r$ relative quadrics and an open $U\subset B$ containing **every real point** of $B$, with the following properties.

1. Over $U$ the family $H$ is smooth, with geometrically integral complete-intersection fibres of arbitrarily large dimension $N-r$ and ample canonical bundle.
2. Over $U$ its scheme-theoretic intersection with the original linear space is $V$. The given embedding of $V$ is preserved.
3. Over $U$ the inclusion induces isomorphisms on the full relative schemes of linear spaces of every positive dimension. For every genus $g\ge0$, every number of markings $n\ge0$ and every $1\le e\le D$ it also induces isomorphisms of relative classical stable-map stacks
$$
 \overline{\mathcal M}_{g,n}(V_U/U,e)
 \ \simeq
 \overline{\mathcal M}_{g,n}(H_U/U,e).
$$
   Degrees are measured by the displayed projective embeddings. These identifications commute with arbitrary base change, including nonreduced tests.

The construction requires no height inequality. It controls positive-degree curves in the indicated range. There is no assertion that every rational point of $H$ lies in $V$.

## 1. Two linear estimates

Work over an algebraically closed extension of $\mathbb Q$. On an integral proper curve, a line bundle of degree $d\ge0$ has at most $d+1$ independent sections. Indeed pull back to the normalization, where a nonzero section cannot vanish at $d+1$ distinct points.

For spaces of sections of two line bundles, of respective dimensions $u,v\ge1$, the products span a space of dimension at least $u+v-1$. The kernel of multiplication on the tensor product contains no nonzero decomposable tensor since the curve is integral. Its projectivization thus misses the Segre variety of dimension $u+v-2$. The projective dimension inequality gives the bound, also immediate for zero kernel.

## 2. Quadrics vanishing on a fixed linear space

Write $\mathbb P^N=\mathbb P(Q\oplus W)$ with $\dim Q=q+1$ and $\dim W=N-q$. Use coordinates $(x,y)$ in these two summands. A quadric vanishing on $\mathbb P(Q)$ has the form
$$
 B_j(x,y)+C_j(y),
$$
where the first term is bilinear and the second quadratic. These terms vary freely and independently.

Fix a nonnegative integer $a$ before taking $N$ large. Choose a rational number $\lambda$ with
$$
 \frac{D+1}{D+2}<\lambda<1,\qquad r=\lfloor\lambda N\rfloor .
$$
We claim that for $N$ sufficiently large the last $r-a$ of $r$ general such quadrics have both properties below.

* Every nonconstant map from a smooth integral projective curve to their common zero locus, of hyperplane degree at most $D$, has image in $\mathbb P(Q)$.
* For every nonconstant map $x$ from such a curve $C$ to $\mathbb P(Q)$ with $L=x^*\mathcal O(1)$ of degree at most $D$, the only $h\in H^0(C,L)\otimes W$ satisfying $B_j(x,h)=0$ for every one of these quadrics is zero.

Here the same letter $x$ also denotes the coordinate sections of $L$. There is no genus bound.

For the first assertion suppose the outside coordinates $y$ of a map span a space of sections of dimension $k>0$. Then $k\le D+1$ and they take values in a $k$-dimensional subspace $W'\subset W$, the image of the dual of the section space under the tensor $y$. The full coordinate sections span a space of dimension at least two by nonconstancy. On restricting quadrics vanishing on $\mathbb P(Q)$ to this map, their images include every product of one outside coordinate with one arbitrary coordinate. By Section 1 the rank of restriction is at least $k+1$.

For the second assertion take a hypothetical nonzero $h$ of rank $k$ and form $W'$ in the same way. The products of coordinates of $x$ and $h$ span a space of dimension at least $k+1$. Thus evaluation of the bilinear part on $(x,h)$ also has rank at least $k+1$.

For clarity, neither count needs a parameter space of source curves. For fixed $W'$, first restrict the quadrics to $Q\oplus W'$ in the first case, or their bilinear parts to $Q\times W'$ in the second case. Both linear restriction maps onto the corresponding coefficient spaces are surjective. The dimensions of the resulting spaces are at most
$$
 M_k=(q+1)k+k(k+1)/2.
$$
In each case the kernel of the subsequent evaluation is contained in a linear subspace of codimension exactly $k+1$ of the corresponding coefficient space. If the space has smaller dimension the hypothetical map is already impossible. Allow **all** subspaces of this codimension. They cost at most $M_k^2$ parameters. Choosing $W'$ costs $k(N-q-k)$ more. For a fixed pair of choices every one of the last $r-a$ quadrics incurs $k+1$ independent linear conditions. For every $1\le k\le D+1$ we have, for sufficiently large $N$,
$$
 (r-a)(k+1)>k(N-q-k)+M_k^2
$$
because $\lambda>k/(k+1)$. The incidences are closed over Grassmann bundles with projective parameter spaces. Their projections are proper closed subsets of the coefficient space by the displayed inequality. Avoiding the finite union proves both properties simultaneously over all algebraically closed extensions.

## 3. Families and infinitesimal directions

Let $Z$ denote the intersection of the last $r-a$ quadrics. We show that every family of stable maps to $Z$ of positive degree at most $D$ factors scheme-theoretically through $\mathbb P(Q)$. On a geometric fibre, normalize each nonconstant component and apply Section 2. Contracted components map into the same linear space by connectedness and agreement at the nodes. The geometric curve is reduced.

Now work over a local Artin base with algebraically closed residue field. Induct along small extensions with kernel $I$ killed by the maximal ideal. Suppose the outside coordinate sections vanish modulo $I$. Flatness of the source curve and invertibility of the pulled-back hyperplane bundle identify the kernel sheaf for these sections with $I$ tensored with the hyperplane bundle on the special fibre. Thus the outside sections give a tuple of first-order displacements on that fibre, one for each basis element of $I$. The pure outside quadratics vanish since $I^2=0$. The equations for each displacement are exactly $B_j(x,h)=0$. The second property of Section 2 kills every displacement on the normalizations of the nonconstant components. On contracted components the sections are constant in a trivialization, and vanishing propagates along the nodes. Thus the sections vanish on the entire reduced special fibre as displacements. This proves the induction.

To pass to arbitrary bases use the universal family on finite-type charts of the classical stable-map stack of the projective target $Z$ for fixed $g,n,e$. One may first extend scalars to an algebraic closure by faithful flatness. At closed points of the charts all Artin thickenings by powers of the maximal ideal have the stated factorization. At a closed point of the universal curve over such a point the outside sections therefore belong to every power of the extended base ideal in the local bundle. Krull intersection gives zero. These local vanishings imply global vanishing on the charts since the curve is of finite type over a field. Descent and pullback give the result for all families. This uses the usual finite-type algebraicity theorem for stable maps to a projective target, equivalently the construction for projective space with closed equations imposed on the universal map.

In particular families of lines in $Z$ lie in $\mathbb P(Q)$ scheme-theoretically, by applying the assertion to their universal degree-one maps. For any higher-dimensional family of linear spaces, locally trivialize its vector bundle and take the lines spanned by pairs of basis vectors. Their containment forces every basis vector to have zero outside coordinates. This gives confinement for all the positive-dimensional linear-space functors.

## 4. Smoothness and simultaneous perturbation

Embed the base in a projective space with homogeneous coordinates $b_i$. Raise all prescribed equations to the same even positive base degree $2c$ by taking all complementary monomial multiples. On every base chart the relevant power of an invertible coordinate recovers each original equation. Call the resulting list $f_1,\ldots,f_a$. This fixes $a$ before the construction of Section 2.

The $r$ general quadrics through $\mathbb P(Q)$ can also be required to have smooth complete intersection. At a point of $\mathbb P(Q)$ their gradients in the $W$ directions are arbitrary independent choices of covectors. Rank loss has codimension $N-q-r+1>q$ for $N$ large. Away from $\mathbb P(Q)$ the system supplies arbitrary first jets since it includes all linear forms multiplied by an outside coordinate nonvanishing there. At a fixed such point, vanishing costs $r$ conditions and rank loss of the differentials another $N-r+1$. The total exceeds $N$. Incidence dimension excludes both kinds of singular points for general choices. The intersection contains $\mathbb P(Q)$ and the Jacobian test gives codimension $r$ everywhere. Intersecting with the open conditions of Section 2 still leaves rational choices by Zariski density. Fix such quadrics $G_1,\ldots,G_r$.

Set $P(b)=(\sum b_i^2)^c$. Define $H$ over $B$ by
$$
 \begin{aligned}
 P(b)G_j(x,y)+\epsilon f_j(b,x)&=0 &&(1\le j\le a),\\
 P(b)G_j(x,y)&=0 &&(a<j\le r).
 \end{aligned}
$$
The real points of the projective base form a compact set. On this set $P$ never vanishes and the coefficient tuples of $f_j/P$ are bounded. The locus of tuples defining smooth complete intersections of codimension $r$ is Zariski open by the projective Jacobian incidence. Its real points contain a Euclidean neighbourhood of the fixed tuple. A sufficiently small **nonzero rational** $\epsilon$ therefore works at all real parameters simultaneously, including geometric smoothness of those fibres. If the real locus is empty we may take any nonzero rational $\epsilon$.

Take $U$ to be the open where $P$ is nonzero and the fibre tuples are in this smooth complete-intersection locus. The relative Jacobian criterion gives smoothness over $U$ even for nonreduced base. Positive-dimensional geometric complete intersections are connected by the Koszul resolution and projective-space cohomology, hence integral here by smoothness. Adjunction gives canonical bundle $\mathcal O(2r-N-1)$, ample for $N$ large. Also $N-r$ tends to infinity.

Over $U$ the last equations force all the families of Section 3 into the original space. There the first equations cut out exactly $V_U$ since $\epsilon$ is invertible. Factorization through a closed immersion is unique and preserves both degrees and stability. This proves all the claimed functorial identifications.
