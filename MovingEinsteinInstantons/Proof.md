# Prescribing the projection of a family of instantons to the metric parameters

*Research argument using [1, 2]. Independent verification is pending.*

## 1. Statement

Let $M$ be a connected closed smooth manifold and let $f:M\to\mathbb R^m$ be a smooth map with image inside an open ball $V$ of finite radius. Write $K=\overline V$. For a smooth family of metrics $g_v$ on a closed oriented four-manifold $X$ and a fixed principal bundle $P$, consider the parametrized moduli space
$$
\mathcal I(g)=\{(v,[A]):v\in K,\ F_A^{+,g_v}=0\}
$$
with the full gauge group and its projection to $K$.

**Theorem.** For every neighbourhood of $f$ in the smooth topology there exists a map $a:M\to V$ in that neighbourhood with the following realization. One can choose $X$ with $\pi_1(X)=\mathbb Z/2$, a principal bundle $P$ with compact group $\mathrm{PU}(r)\rtimes\mathbb Z/2$ acting by conjugation of complex matrices, a negative Einstein metric $g_*$ on $X$ and a smooth family $g_{\epsilon,v}$, $0\le\epsilon\le\epsilon_0$, $v\in K$, such that

* $\operatorname{Ric}(g_{\epsilon,v})=-g_{\epsilon,v}$ and $g_{0,v}=g_*$ for every $v$,
* for every $\epsilon>0$ in this range a compact connected component of $\mathcal I(g_{\epsilon,\cdot})$ is diffeomorphic to $M$, with projection **exactly $a$** in that identification,
* the solutions on this component have trivial stabilizers, and the parametrized virtual dimension can be made less than any prescribed negative number.

In particular the maps realized this way are dense among all smooth maps. If $m=1$ and $f$ is Morse with distinct critical values, one can realize $a=f$ itself. The path of metrics can be arbitrarily close in $C^\infty$ to a constant path. The entire prescribed component lies away from the endpoints. Its changes of level sets occur along a compact smooth family of connections modulo gauge, with no loss of energy to bubbling along that component.

Smoothness refers to the solution locus in local gauge slices. There is no assertion of regularity of the linearized equations or of persistence under a generic perturbation. The bundle, four-manifold and central metric may depend on the approximation.

## 2. A simultaneous degeneration of the equations

As in [2], take a smooth real projective model $W\subset\mathbf P^p$ of $M$, so $W(\mathbb R)\simeq M$. We can approximate $f$ in the indicated neighbourhood by
$$
a_i=P_i/Q,\qquad Q=(x_0^2+\cdots+x_p^2)^b,\qquad
\deg P_i=2b,\qquad b\ge1.
$$
Indeed the entries $x_jx_k/\sum x_l^2$ embed real projective space in a Euclidean space as orthogonal projections onto lines. Extend each function on the compact embedded submanifold to a compactly supported smooth function. Convolution with a Gaussian of small width approximates it in any fixed finite number of derivatives on a compact ball. Each convolution extends to an entire function of the complexified coordinates by integration against the compactly supported function. Taylor polynomials then approximate in the same derivatives. Clearing denominators gives the formula. The image can be kept inside $V$ by compactness.

Use $m+1$ algebraic parameters $z=(z_0,\ldots,z_m)$ and the projective family
$$
T\subset W\times\mathbb A^{m+1},\qquad
z_0P_i(x)-z_iQ(x)=0,\quad 1\le i\le m.
\tag{1}
$$
The central fibre is all of $W$. For $z=(\epsilon,\epsilon v_1,\ldots,\epsilon v_m)$ with $\epsilon\ne0$, its pullback over $v$ on the open $Q\ne0$ is the graph $v=a(x)$. This open contains every real point. In particular for fixed $\epsilon\ne0$ the total pullback is complex smooth near the real graph, including above critical values. The fibres there need not be smooth.

Apply [1] to (1) over the complex numbers with all choices defined over $\mathbb R$. We recall why this fits the additional requirements of [2]. All equations and redundant generators used in the linear construction can be taken real. The multipliers range over a nonempty Zariski open, so a real choice exists. We take one of the additional cuts of high even degree with polynomial strictly positive on the unit sphere. The Euclidean open condition is compatible with the general choices as proved in [2, §2]. Thus the conjugations on the surfaces have no fixed points. Choose the last evaluation twist to give rank $r\ge3$ and determinant coefficient $k$ satisfying $0<2|k|<r$, as in [2]. Choose the last cut sufficiently high that the negative real virtual dimension downstairs in [2] exceeds in absolute value the prescribed bound plus $m$. All universal operations are defined over the reals.

We have a smooth projective surface family $S_z$ in a neighbourhood of $0$, and an open and closed copy of $T$ there in the relative moduli of slope-stable bundles. It carries an actual universal bundle, also over nilpotent test schemes. The neighbourhood contains a small real ball about $0$, hence contains $(\epsilon,\epsilon v)$ for every $v\in K$ and all sufficiently small $\epsilon$. The same neighbourhood works through the entire compact parameter range because the central fibre of (1) was kept in the construction.

## 3. The metrics and the bundle

Choose smooth differentiable trivializations of the real parameter family of surfaces over a smaller ball by transport in an invariant horizontal distribution, obtained by averaging under conjugation. This identifies the involutions with one fixed free orientation-preserving involution $\tau$ on $S=S_0$. The normalized Kähler–Einstein metrics vary smoothly. To see this locally, choose a smooth family of positive canonical bundle curvatures as reference Kähler forms, possible by ampleness and openness. Solve the scalar complex Monge–Ampère equation for the potential in this class. Its linearization at a solution is the nonpositive Laplacian minus the identity, so smooth dependence follows from the implicit function theorem and elliptic regularity. Existence and uniqueness are the negative Kähler–Einstein theorem used in [2]. Uniqueness also gives invariance under $\tau$. The metrics descend to $X=S/\langle\tau\rangle$. Pullback in the parameter variables by $z=(\epsilon,\epsilon v)$ gives the required $g_{\epsilon,v}$, converging smoothly on $X\times K$ to the constant family at $\epsilon=0$.

Restrict the universal bundle along $(x,\epsilon)\mapsto(x,\epsilon,\epsilon a(x))$ for $x\in W(\mathbb R)$. Its real involution on projective unitary frames gives principal bundles on $X$ by [2, §4]. The family over $M\times[0,\epsilon_0]$ has a single differentiable isomorphism type $P$ by transport along paths. Local identifications with $P$ differ by gauge transformations. The rule assigning the descended Hermite–Einstein connection thus gives smooth maps to local gauge slices, by the invertible trace-free metric linearization of [2, §3], now with parameters. Equivariance follows by uniqueness of the projective metric. For each $\epsilon>0$ this defines
$$
j:M\longrightarrow\mathcal I(g_{\epsilon,\cdot}),\qquad
x\longmapsto(a(x),[A_x]).
\tag{2}
$$
Here and below the dependence on $\epsilon$ is suppressed. As in [2], any gauge transformation downstairs preserves the double cover pointwise in the induced action on $S$. The other possibility would identify the upstairs projective bundle with its conjugate, forcing divisibility of twice its first Chern coefficient by $r$. The class of the hyperplane bundle is primitive at the centre by [2] and remains so by transport. Thus (2) is injective by the stable moduli comparison upstairs. The projective stabilizers upstairs and the full stabilizers downstairs are trivial.

## 4. The parametrized slice at a critical point

A fibre can be singular. We give the tangent argument for the **total** solution space to justify the component assertion even at such points. Work first on the cover, and fix $x$ in (2). Write $v=a(x)$ and let $E$ be the corresponding bundle. Use a Coulomb condition at the reference connection. An infinitesimal parametrized solution consists of a parameter derivative $u\in\mathbb R^m$ and a connection derivative $b$ satisfying the linearized moving anti-self-dual equation and the slice condition. Infinitesimal solutions downstairs identify with the invariant ones upstairs. Pullback of the linearized equation and the slice condition gives this identification directly.

With $u=0$, the real-linear map
$$
b\longmapsto [b^{0,1}]\in H^1(S_z,\operatorname{End}_0 E)
\tag{3}
$$
is injective by the Kähler identities, as in [2, §3]. This map intertwines the involution upstairs with conjugation on the stable-moduli tangent space, using the real structure on $E$. Since the fibre moduli is scheme-theoretically the corresponding fibre of the graph near $x$, this space is the complexification of $\ker d a_x$. Here the determinant contributes no tangent since $H^1(\mathcal O_{S_z})=0$. The invariant kernel at $u=0$ therefore has real dimension at most $\dim_{\mathbb R}\ker d a_x$.

We claim that every possible $u$ lies in $\operatorname{im}d a_x$. A first-order solution on the cover yields a holomorphic deformation of the bundle on the first-order deformation of the surface in parameter direction $u$. Here is the verification with moving complex structure.

Take the real path of parameters $v+s u$ and any smooth path of projective connections representing the specified derivative, so the self-dual curvature is $O(s^2)$ in the moving metric. Lift to unitary connections using the Chern connections of the relative holomorphic determinant $\mathcal O(k)$ with smoothly varying metrics, identifying the determinant with that of $E$ at the centre. The projective connection and determinant uniquely determine the lift on the fixed differentiable unitary bundle under local identifications. The determinant curvature has type $(1,1)$. The trace-free $(0,2)$ curvature is $O(s^2)$ since the real and imaginary parts of $(2,0)$ forms are self-dual on Kähler surfaces.

Take local holomorphic coordinates in the smooth complex surface family over the complex parameter space, and restrict to the real path. Their overlap maps, to first order in $s$, are exactly the coordinate changes of the complex dual-number deformation in direction $u$, by holomorphic dependence. On each chart use a central holomorphic frame extended smoothly along the path. In this frame the vertical $(0,1)$ operator is $\bar\partial+s\beta+O(s^2)$ and the curvature condition gives $\bar\partial\beta=0$. On smaller charts a first-order frame change kills $\beta$ by the Dolbeault lemma. Thus the overlaps in these frames are holomorphic modulo $s^2$ in the moving coordinates and satisfy the cocycle identity modulo $s^2$. This gives a holomorphic bundle on the first-order family, which is algebraic by GAGA for projective schemes [3]. The complex dual-number surface here is projective since the parameter test scheme is finite over $\mathbb C$.

The resulting moduli point over the dual numbers belongs to our open image since its closed point does. By (1) the parameter derivative $u$ must therefore be in the image of the complexified differential of $a$ at $x$. Taking real parts proves the claim.

It follows by rank and nullity that the kernel of the parametrized slice operator downstairs has dimension at most $\dim M$. The derivative of (2) is injective. Indeed a vector in its kernel has $d a_x=0$ on that vector, so it is vertical to first order. Its image under (3) is exactly its vertical Kodaira–Spencer class, which detects it by the scheme isomorphism of the fibre moduli. Thus (2) maps the tangent space isomorphically onto the parametrized kernel.

To pass to actual solutions, the parametrized operator is Fredholm since the fixed-parameter elliptic operator has only acquired finitely many parameter directions. In a Sobolev slice project to its range and solve in a complementary subspace by the implicit function theorem. This gives a graph over the parametrized kernel containing the entire nearby solution locus. The derivative comparison and the inverse function theorem show (2) fills this graph near the point. Hence the image is open, smoothly identified with $M$ there, even at critical levels. It is closed by compactness and the Hausdorff property of the gauge quotient. This proves the compact component assertion. Adding the $m$ parameters adds exactly $m$ to the index, giving the stated estimate.

## 5. Exact Morse functions

Suppose $m=1$ and $f$ is Morse with distinct critical values. Approximate it closely enough in $C^2$ so the interpolation $f_s=(1-s)f+sa$ has smoothly tracked nondegenerate critical points with distinct critical values $c_j(s)$ for $0\le s\le1$. This follows by the implicit function theorem and a gradient lower bound away from small critical neighbourhoods. Choose smooth vector fields $Y_s$ on the line supported inside $V$ with $Y_s(c_j(s))=c'_j(s)$. Solve
$$
\partial_s f_s+d f_s(X_s)=Y_s\circ f_s.
$$
Away from the critical points this is immediate. Near each critical section the coordinate partial derivatives of $f_s$ are local coordinates by nondegeneracy, and the right side minus $\partial_s f_s$ vanishes at their common zero. Integration along radial segments expresses this difference smoothly as a linear combination of those partial derivatives. Partitions of unity give global smooth $X_s$. The time-one flows $\Phi$ of $X_s$ and $\Psi$ of $Y_s$ satisfy $a\circ\Phi=\Psi\circ f$. Reparametrize the metric path by $v=\Psi(t)$ and the component by $\Phi$. Its projection is exactly $f$, and the smooth convergence to a constant path is unchanged.

## References

1. *Every projective morphism in a linear system of surfaces*, companion manuscript.
2. *Every closed manifold as a compact instanton component on an Einstein four-manifold*, companion manuscript.
3. J.-P. Serre, *Géométrie algébrique et géométrie analytique*, Annales de l'Institut Fourier **6** (1955–1956), 1–42. For the projective scheme form see also K. S. Kedlaya, [GAGA](https://kskedlaya.org/18.726/gaga.pdf).
