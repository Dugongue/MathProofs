# Harmonic pencils and splitting in the Goldberg problem

ProofAtlas 448 asks whether any compact Einstein almost Kähler manifold is Kähler. The negative Einstein case is unresolved here. We establish restrictions that use an auxiliary Kähler structure on all or part of the tangent bundle. Throughout, compact manifolds are connected without boundary. The fundamental form of an orthogonal complex structure $I$ is $g(I\cdot,\cdot)$.

**Theorem.** Let $\operatorname{Ric}=\lambda g$ with $\lambda\ne0$ on a compact manifold, and let $J$ be orthogonal almost complex with closed fundamental form $\omega$.

1. If $I$ is a parallel orthogonal complex structure, then $J$ commutes with $I$.
2. For any parallel orthogonal splitting $TM=E\oplus F$ with a parallel orthogonal complex structure on $E$, the structure $J$ preserves both summands. The restriction to $E$ commutes with its parallel structure. No compactness of the leaves is required.
3. If $I$ is global, write $\Omega$ for its form and $n$ for the complex dimension. Unless $J=\pm I$, there are nonzero classes $a,b$ in the closure of the Kähler cone of $I$, with positive integers $p+q=n$, such that

$$
[\Omega]=a+b,\qquad [\omega]=a-b,\qquad
a^{p+1}=b^{q+1}=0,\qquad \int_M a^p b^q>0.
$$

Thus the absence of such a decomposition proves rigidity. This includes $h^{1,1}=1$. For $h^{1,1}=2$ the top intersection polynomial on real $(1,1)$ classes must be a monomial in some linear coordinates if $J\ne\pm I$.

The proof uses only the harmonic powers of the given form and Kähler identities. Related arguments under geometric formality appear in [Nagy, Theorem 1.1 and Proposition 4.2](https://arxiv.org/abs/math/0406341). The geometry of the commuting case and its relation to metrics with two Ricci eigenvalues are developed in [Apostolov, Drăghici and Moroianu](https://arxiv.org/abs/math/0007122).

## A leaf argument

We first record a fact on a complete Kähler manifold with structure $I$ and form $\Omega$. Suppose the tangent bundle splits orthogonally into $I$-invariant integrable distributions $H,V$, and the restrictions $\Omega_H,\Omega_V$, extended by zero, are closed. Suppose also the $H$ metric in local product coordinates is independent of the $V$ coordinates and its leaves are Ricci flat. Then the splitting is parallel.

Indeed $H$ is totally geodesic by the metric formula for the connection. Its leaves are complete since geodesics initially tangent to $H$ remain tangent by local uniqueness and continuity. In product charts the vertical symplectic form is independent of the horizontal coordinates by closedness. Along any horizontal leaf the vertical bundle has a flat symplectic trivialization on the universal cover, given by the vertical coordinate frames with changes constant along that leaf. Equivalently use the normal bundle and its Bott connection. The horizontal complex structure is independent of vertical coordinates by the hypotheses on the metric and $\Omega_H$.

In this trivialization the vertical complex structure $L$ maps the universal cover of the leaf to the space of compatible linear complex structures. The mixed component of $N_I=0$ gives

$$
\partial_{IX}L=L\partial_X L
$$

for horizontal $X$, by taking a product vertical vector field. Thus the map is holomorphic for the complex structure $A\mapsto LA$ on the target. To see bounded holomorphic coordinates directly, take the $-i$ eigenspace of $L$ as a graph over a fixed $-i$ eigenspace for a reference compatible structure, using its conjugate as complement. The Hermitian form from the symplectic pairing with conjugation, with sign chosen positive on the reference space, is positive on every such eigenspace and negative on the complement. Hence the graph matrix has norm less than one. The derivative of the eigenspace on a vector $v$ in it is $-(2i)^{-1}(\partial_X L)v$ modulo that space, so replacing $X$ by $IX$ multiplies this derivative by $i$.

Bounded holomorphic functions on a complete Ricci-flat Kähler manifold are constant by the positive harmonic Liouville theorem applied to shifted real and imaginary parts. Thus $L$ is constant along $H$, and so is the vertical metric. The local metric is a product, as claimed.

In particular, on a complete nonzero Einstein Kähler manifold, a real one-form $\theta$ with both $\theta$ and $\theta\circ I$ closed and with constant norm vanishes. Otherwise normalize to unit length and take $H$ spanned by its dual and the $I$ transform of the dual. Then $\Omega_H=-\theta\wedge(\theta\circ I)$ and $\Omega_V=\Omega-\Omega_H$ are closed. Their kernels give the two foliations. The horizontal metric is the sum of the squares of two closed one-forms annihilating $V$, hence independent of vertical coordinates and flat on each horizontal leaf. The resulting product would have a flat factor.

## Resolving the angles

Assume first that $I$ is global. All powers $\omega^k$ are harmonic by the formula for their Hodge duals in terms of complementary powers. Wedge multiplication by $\Omega$ commutes with the Hodge Laplacian. Thus for every real $t$ the forms $(\omega+t\Omega)^k$ are harmonic. In particular the top power has constant coefficient against volume. With

$$
B=-\tfrac12(IJ+JI),\qquad -(J+tI)^2=1+2tB+t^2,
$$

the eigenvalues of $B$ lie in $[-1,1]$ and are constant with multiplicities. Indeed the determinant of $J+tI$ is the square of that top coefficient after dividing the power by $n!$. Factoring the determinant of its negative square recovers the spectrum, since different quadratic factors have disjoint root sets. The symmetric $B$ commutes with both structures.

For small $t$, the two-form corresponding to $-(J+tI)^{-1}$ is harmonic. In an orthonormal skew block frame it is the star of $(\omega+t\Omega)^{n-1}/(n-1)!$ divided by the signed top coefficient of $(\omega+t\Omega)^n/n!$. For the spectral projections $P_c$ we have

$$
-(J+tI)^{-1}=\sum_c\frac{JP_c+tIP_c}{1+2ct+t^2}.
$$

All coefficient forms $IP_c,JP_c$ are therefore harmonic. Indeed applying the Laplacian and clearing denominators leaves, modulo each quadratic, a linear numerator times a unit, so that both coefficients vanish. This also works at a repeated root.

Suppose $|c|<1$ and put $H=\operatorname{im}P_c$, $V=H^\perp$. The forms $\Omega_H,\Omega_V$ are closed and give complementary foliations by their kernels. On $H$ the structure

$$
K=(J-cI)/\sqrt{1-c^2}
$$

anticommutes with $I$. Its extended form $\beta$ is harmonic and $I$-anti-invariant. Its $I$ rotation $\gamma=g(IK\cdot,\cdot)$ on $H$, extended by zero, is closed since the $(2,0)$ and $(0,2)$ parts are separately harmonic by Kähler identities. The three forms $\Omega_H,\beta,\gamma$ are independent of vertical coordinates in product charts by closedness. They recover the horizontal metric since $\gamma(X,Y)=-\beta(IX,Y)$ determines $I$ there, and $\Omega_H$ then determines the metric.

The horizontal leaves are Kähler, being complex submanifolds. On them $\beta+i\gamma$ is closed of type $(2,0)$ and nondegenerate, so its top exterior power is a holomorphic volume form of constant norm by the orthogonal quaternionic relations. Hence their Ricci form vanishes. The leaf argument now produces a Ricci-flat factor, impossible for $\lambda\ne0$. The remaining angles $c=\pm1$ give $J=\pm I$ on the individual eigenspaces, proving commutation.

## Local products and cohomology

For the splitting in part 2, use the local Riemannian product charts. Write $\omega=\omega_E+\mu+\omega_F$ in bidegrees $(2,0),(1,1),(0,2)$ by the two real factors. The Hodge Laplacian is the sum of the two partial Laplacians, each preserving bidegrees and nonnegative upon global integration, since each is $d_i d_i^*+d_i^*d_i$ for the corresponding component of exterior differentiation. Consequently each component is closed and coclosed separately in each variable. In particular $\omega_E$ is constant in the $F$ directions and conversely. Rotating the $E$ covector of $\mu$ by the parallel complex structure leaves it harmonic, by the Kähler identities on $E$ and the product description on $F$. The same integration applies to this rotation.

Pull back to the complete simply connected Riemannian product supplied by de Rham splitting. Fix an $F$ point and tangent vector $v$ there. Contraction of $\mu$ with $v$ gives a one-form on the entire $E$ factor, closed along with its rotation. Its squared length is $|v|^2-|\iota_v\omega_F|^2$, constant on that factor by orthogonality of $J$. The one-form consequence above forces zero. Hence $\mu=0$. To obtain commutation on $E$, repeat the angle argument for $\omega_E$ and $\Omega_E$ in the $E$ directions. The partial star and Lefschetz operations there commute with the full Laplacian in product charts. The partial top coefficient is thus a global harmonic function on the compact manifold. All harmonicity conclusions descend to closedness by global integration before passing to complete factors. This proves part 2.

For part 3 take the classes of the extended restrictions of $\Omega$ to the two sign distributions, of complex dimensions $p,q$. These forms are closed and semipositive, so adding any positive multiple of $\Omega$ gives a Kähler form. Their ranks and complementary supports give the stated products. They are independent since the mixed top product is positive and the next powers vanish. In a two-dimensional space this gives the asserted monomial by expansion.

For example, every compatible almost Kähler structure on a compact quotient locally modeled on a product of hyperbolic planes of the same curvature is parallel. Pass to a finite cover preserving the individual factors and their orientations, possible since isometries permute the irreducible de Rham factors and can reverse their orientations. Part 2 forces preservation of each plane, where only two orthogonal choices exist. Parallelism descends.

The argument leaves open the commuting case with complementary distributions that need not be parallel, and gives no general reduction to metrics carrying a parallel complex structure.
