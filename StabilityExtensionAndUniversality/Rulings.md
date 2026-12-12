# Ambient isotopy and the rulings of real line loci

The lines on a single smooth hypersurface can distinguish smooth structures on four-manifolds even when the subsets swept out by the lines are smoothly ambient-isotopic. The distinction persists inside a hypersurface of nearly constant positive sectional curvature.

**Status.** This is a written proof. The realization and classification below use classical topology and algebraic geometry. The final application to a homotopy four-sphere depends on an external manuscript. Its scalar-curvature hypothesis goes beyond the statement of the accompanying Lean theorem.

## Two permutation groups

Let $M_1,\ldots,M_r$ be any finite nonempty list of closed, simply connected smooth four-manifolds. For every sufficiently large odd degree there is a smooth hypersurface $X\subset\mathbb P^{20}$ over $\mathbb Q$ with the following properties.

* The real locus $X(\mathbb R)$ is diffeomorphic to $\mathbb{RP}^{19}$. Its sectional curvatures in the metric induced from round projective space can all be made arbitrarily close to $1$.
* The scheme of lines is smooth. Its real locus is the disjoint union of the $M_i$, up to diffeomorphism. Distinct lines are disjoint, and the lines parametrized by $M_i$ sweep an embedded $E_i\cong M_i\times\mathbb{RP}^1$. The induced metric on $E_i$ is a product, and every ruling circle is a geodesic of $X(\mathbb R)$.
* A permutation $\sigma$ of the $E_i$ occurs at the end of a smooth ambient isotopy of $X(\mathbb R)$ exactly when $M_i\simeq M_{\sigma(i)}$ for all $i$. If the endpoint must also send lines to lines, the criterion is $M_i\cong_{\mathrm{diff}} M_{\sigma(i)}$ for all $i$.

The isotopy starts at the identity. Only its endpoint has to preserve the union of the $E_i$. No algebraicity or metric preservation is required of that endpoint.

## Realizing the lines

Choose smooth projective fourfolds $W_i$ over $\mathbb Q$ with $W_i(\mathbb R)\cong_{\mathrm{diff}}M_i$. Here are details of the passage to projective varieties. Apply [Ghiloni and Savi, Theorem 1.7](https://arxiv.org/pdf/2302.04142#page=5) to obtain projectively $\mathbb Q$-closed, $\mathbb Q$-nonsingular models in $\mathbb R^9$. Take the projective scheme defined by the homogeneous rational vanishing ideal. There are no additional real points, including at infinity. At every real point the five independent local equations of Definition 1.3 cut out a smooth four-dimensional germ. The real germ is open in its smooth real zero set, so every further vanishing polynomial vanishes on the complex germ by analytic continuation. Thus the scheme is smooth there. Retain the four-dimensional components and resolve singularities over $\mathbb Q$ by a projective resolution that is an isomorphism over the smooth locus. Every real point upstairs maps to a real point downstairs, so the real locus is unchanged.

Embed $W=\coprod_i W_i$ in $\mathbb P^9$ using a general rational projection of a sufficiently ample embedding by the square of a very ample bundle. The closure of the secants, including tangents, has dimension at most $9$, so a general center misses it. The restricted hyperplane bundle remains a square. Consequently $W$ contains no geometric line, since every curve has even degree.

Use the Segre embedding

$$
Y=W\times\mathbb P^1\subset\mathbb P^{19}\subset\mathbb P^{20}.
$$

Every geometric line on $Y$ is a fiber over $W$, by adding the degrees of its projections. Fibers give a closed immersion of $W$ in the line Grassmannian, since their Plücker map is the restriction of a quadratic Veronese embedding. At each fiber $L$, the tangent space to the scheme of lines on $Y$ is $H^0(L,N_{L/Y})=T_wW$.

We give the dimension argument for preserving these lines, following the method of [David Ganz, Theorem 2.1](https://hexagonmath.org/pdf/2612.00619v1#page=8). Let $b$ bound the degrees of homogeneous generators of the ideal of $Y$. Work over an algebraic closure with the linear system $V=H^0(\mathcal I_Y(d))$. On any line outside $Y$, some generator restricts nontrivially. Multiplying by arbitrary complementary forms shows that vanishing on that line costs at least $d-b+1$ linear conditions. The Grassmannian has dimension $38$.

At a fiber $L$ take a nonzero tangent direction in the Grassmannian modulo $T_wW$. Some generator has nonzero first variation along that direction on $L$, since otherwise the infinitesimal line would lie on $Y$. Multiplication again gives at least $d-b+1$ independent conditions for that direction to remain tangent to the line scheme of the hypersurface. Projectivized directions over all fibers have dimension $4+(38-4)-1=37$. Thus when $d-b+1>38$, both bad incidences have images of dimension smaller than $\dim V$. A general member has precisely the given fibers and tangent dimension four there. Its line scheme contains the smooth fourfold $W$ and is regular of dimension four at every geometric closed point, so it equals $W$ scheme-theoretically.

Bertini gives smoothness away from $Y$. On $Y$ the differentials span the conormal fibers by multiplication of the generators, so singularity at a specified point costs $15$ conditions, more than $\dim Y=5$. These arguments give a nonempty Zariski open of good equations defined over $\mathbb Q$.

Write $z=0$ for the hyperplane containing $Y$. For odd $d$ the system contains

$$
z\left(z^2+\sum_{j=0}^{19} x_j^2\right)^{(d-1)/2}.
$$

On the unit sphere this is the height function. Choose a rational good equation arbitrarily close to it, possible by density and the proper algebraic exceptional set. On the sphere the zero set is a small smooth graph over the equator by compactness and the implicit function theorem. The graph is antipodally equivariant, and closeness in $C^2$ gives the curvature assertion by the Gauss equation. The graph fixes $Y(\mathbb R)$ in the equator. The Segre metric is a product because for local unit lifts $u,v$ the terms $du\otimes v$ and $u\otimes dv$ are orthogonal. The ruling circles are projective lines, hence geodesics even in the ambient projective space.

## Which permutations extend?

Any diffeomorphism $E_i\to E_j$ lifts to a diffeomorphism of universal covers $M_i\times\mathbb R\to M_j\times\mathbb R$, giving a homotopy equivalence of the bases. If it sends fibers to fibers, it induces a diffeomorphism of the bases by taking local sections in both directions.

Conversely, homotopy equivalent simply connected smooth closed four-manifolds are smoothly $h$-cobordant by [Wall's theorem](https://webhomes.maths.ed.ac.uk/~v1ranick/books/wall1.pdf#page=11), choosing orientations compatibly. Crossing with a circle gives a six-dimensional $h$-cobordism with fundamental group $\mathbb Z$. Its Whitehead group vanishes, so the smooth $s$-cobordism theorem gives a diffeomorphism $E_i\to E_j$. In the case of diffeomorphic bases we can instead take the product of a base diffeomorphism with the identity.

Choose any such component diffeomorphisms for the proposed permutation. As maps to $X(\mathbb R)$, the original inclusion and the permuted embedding are homotopic. Indeed the graph identifies the target with $\mathbb{RP}^{19}$, which classifies double covers on five-dimensional complexes by cellular approximation into $\mathbb{RP}^{\infty}$. Both maps pull back the nonzero class on each component, since a ruling circle generates its fundamental group and is a projective line, and any diffeomorphism preserves the unique nonzero mod-two class in degree one.

Smooth this homotopy relative to constant end collars and apply relative multijet transversality to the whole disjoint union. Failure of immersion in a time slice has codimension at least $19-5+1=15$ on a six-dimensional parameter space. Same-time double points have codimension $19$ on a space of dimension $5+5+1=11$. Both can be avoided. This gives an isotopy of embeddings, and isotopy extension gives the desired ambient isotopy.

## Two scalar-curvature behaviors on the same smooth product

Assume the conclusion of [Alpöge and Claude, *An exotic 4-sphere*, Corollary 26.2, p. 223](https://github.com/manolesc/ExoticFourSphere/blob/42f406f07f63d6769da9ccfefe877257e7a2a8ec/exotic4sphere.pdf). Their smooth homotopy four-sphere $\Sigma$ admits no metric of everywhere nonnegative scalar curvature. The [released Lean statement](https://github.com/manolesc/ExoticFourSphere/blob/42f406f07f63d6769da9ccfefe877257e7a2a8ec/ExoticFourSphere.lean) asserts existence of an exotic homotopy sphere. It omits the curvature conclusion. The [repository](https://github.com/manolesc/ExoticFourSphere) credits Levent Alpöge at Anthropic using Claude and describes the status of the manuscripts.

Use the list $S^4,\Sigma$. Both swept components are diffeomorphic to $S^4\times S^1$ and can be exchanged by ambient isotopy. No such exchange preserves the rulings. This last assertion already follows from exoticity alone.

The standard component can have **positive induced scalar curvature**. Take the projective quadric $\sum_{j=1}^5 x_j^2=u^2$ for the standard sphere. Use the quadratic embedding on that component and project arbitrarily close to the tuple $(u^2,ux_1,\ldots,ux_5,0,\ldots,0)$ with ten entries. The tuple has no real base point and induces half the unit round metric on the real sphere by the lift $(1,x)/\sqrt 2$. General rational projections of the disjoint union approximate this tuple on the standard component, so positivity persists. The product circle contributes zero scalar curvature.

On the other component **no metric invariant under rotation along the ruling circles can have everywhere nonnegative scalar curvature**, even though the underlying manifold admits positive scalar curvature. To see this, write an invariant metric as $g=h+f^2\theta^2$ with quotient metric $h$, positive orbit radius $f$ and connection $\theta$. The circle submersion scalar-curvature formula gives

$$
R_g\le R_h-2f^{-1}\Delta_h f
$$

with $\Delta=\operatorname{div}\nabla$, since the omitted term is a nonpositive multiple of the squared connection curvature. In base dimension four the conformal change gives

$$
f^{2/3} R_{f^{2/3}h}
=R_h-2f^{-1}\Delta_h f+\tfrac43|\nabla\log f|_h^2.
$$

Thus $R_g\ge0$ would produce a forbidden metric on $\Sigma$. This is the circle case of the quotient method of [Bérard Bergery, as discussed by Wiemeler](https://opus.bibliothek.uni-augsburg.de/opus4/frontdoor/deliver/index/docId/4280/file/Wiemeler_Habilitation.pdf#page=23). In particular the product metric induced on the second swept component has negative scalar curvature somewhere, even with all sectional curvatures of the containing hypersurface arbitrarily close to $1$.
