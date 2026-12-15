# Nonuniform Hecke limits on a connected compact arithmetic four-manifold

The unrestricted statement at [ProofAtlas 105, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) is false. On a product one can simply fix a nonconstant real Hecke eigenfunction and vary the other factor. We give a connected example **with no global Riemannian product decomposition**, and prove that every simultaneous eigenbasis has a nonuniform subsequential limit.

**Scope.** We use joint eigenfunctions of invariant differential operators and unramified Hecke operators in the setting of [the AIM problem list, §6.1, Conjecture 39](https://aimath.org/WWN/measrigid/measrigid.pdf). The symmetric space has noncompact type. The lattice is reducible, and only one partial Laplace eigenvalue tends to infinity. The example leaves open formulations requiring an irreducible lattice or growth in every factor. It has zero-curvature mixed planes, so it also leaves Conjecture 38 there untouched. The fixed-factor product mechanism already appears in [Humbert, Privat and Trélat, p. 2](https://arxiv.org/pdf/2202.04379#page=2). The argument here adds a free diagonal quotient and a spectral window estimate independent of all basis choices. For the distinction between total and partial energies see [Kelmer](https://arxiv.org/abs/0708.0296) and [Silberman and Venkatesh, pp. 4–5](https://arxiv.org/pdf/math/0407413#page=4).

## The quotient

Use the rational quaternion algebra
$$
D=(-1,3)_{\mathbb Q},\qquad i^2=-1,\quad j^2=3,\quad ij=-ji .
$$
It splits over the reals and is a division algebra over the rationals. Indeed its norm is $a^2+b^2-3(c^2+d^2)$. In a primitive integral zero, reduction modulo three would first force $3\mid a,b$ and then $3\mid c,d$. Take the order with basis $1,i,j,ij$. Write $\Gamma(N)$ for the image in $\mathrm{PSL}_2(\mathbb R)$ of its norm-one elements congruent to one modulo $N$.

We use the classical compactness theorem for indefinite division quaternion orders and strong approximation for the norm-one group, as in [Voight, *Quaternion Algebras*](https://math.dartmouth.edu/~jvoight/quat.html), in particular Main Theorem 28.5.3 for approximation. Our order contains an integer multiple of a maximal order containing it, so its norm-one group contains a principal congruence subgroup of finite index in the maximal order group. Both
$$
A=\Gamma(5)\backslash\mathbb H,\qquad
B=\Gamma(55)\backslash\mathbb H
$$
are closed connected hyperbolic surfaces. A noncentral finite-order lift in the level-five group would have integral trace strictly between $-2$ and $2$ and congruent to $2$ modulo five, an impossibility.

On $A$ let $\alpha$ be induced by $i$, and on $B$ let $\beta$ be induced by $b=(2+j)^{15}$. These units normalize the principal subgroups. The first acts as a nonidentity involution with a fixed point $a_0$, since $i$ is elliptic and is not scalar modulo five. The second acts freely as an involution. Indeed $(2+j)^3=26+15j$ and $(2+j)^5=362+209j$, so $b$ is one modulo five and minus one modulo eleven. Thus $b^2$ belongs to the level subgroup but neither sign of $b$ does. Its action on $B$ is a nonidentity deck transformation over $A$.

Set
$$
X=(A\times B)/\langle(\alpha,\beta)\rangle .
$$
The diagonal action is free. The lattice of $X$ contains the product of the two principal subgroups with index two, hence is congruence. It projects onto the two extensions by the indicated involutions but contains only pairs with matching parities. If $X$ were a nontrivial Riemannian product, uniqueness of the de Rham splitting of the universal cover would identify the lifted factors with the two planes, up to interchange. Its deck group would be the product of its projections, a contradiction.

## Hecke operators

Use $G=\mathrm{SL}_1(D)$ and the product $G\times G$. At finite places take the norm-one order units with the indicated principal levels. The adelic quotients with maximal compact at infinity give $A,B$ by strong approximation away from infinity. Right translation by the finite component of the inverse of a rational normalizing unit acts as left translation by that unit on the plane, by rational left invariance. Thus the two involutions commute with the spherical Hecke algebras at every prime outside the discriminant, order index and levels. Their components there are in the local compact groups and the double coset operators are bi-invariant.

Enlarging the product level by the finite components of $(i,b)$ and the central signs acting trivially at infinity realizes $X$ and identifies its square-integrable functions with the diagonal invariants. At every good prime the local groups are copies of $\mathrm{SL}_2(\mathbb Q_p)$ with maximal compact $\mathrm{SL}_2(\mathbb Z_p)$. The product spherical Hecke algebra acts by the separate factor algebras on these invariants. Inversion fixes every compact double coset by the Cartan decomposition, so the real double coset operators are self-adjoint and commute. They commute with both Laplacians. These Laplacians generate the invariant differential operators, since the principal symbols at a base point are polynomials in the two squared cotangent lengths by rotation invariance, and one can induct on order. All joint diagonalizations below can be made inside finite-dimensional total Laplace eigenspaces.

## A sequence invisible along a surface

Use normalized volume on each compact space and nonnegative Laplacians. The odd subspace for each involution is infinite-dimensional, as one sees by antisymmetrizing functions on a ball disjoint from its translate. Choose a real normalized odd joint eigenfunction $f$ on $A$, and real normalized odd joint eigenfunctions $g_j$ on $B$ with eigenvalues tending to infinity. The products $f\otimes g_j$ descend to normalized joint eigenfunctions on $X$. They change sign under the remaining involution induced by $(\alpha,1)$, so they do not descend further to the product of the two individual quotients.

Since the volume measures are normalized, pullback under the quotient is isometric. The function $F(a,b)=|f(a)|^2$ descends too. Its volume integral is one, while against every probability measure of this sequence the integral is
$$
\int_A |f|^4\,dV_A>1.
$$
Strictness follows from $f(a_0)=0$, continuity and normalization. Compactness gives a weakly convergent subsequence, and the same inequality holds at the limit. More precisely the mass within distance $\epsilon$ of the image of $\{a_0\}\times B$ is $O(\epsilon^4)$, uniformly in $j$, since $|f|^2$ vanishes at least quadratically there and a disk has area $O(\epsilon^2)$. Volume there is of order $\epsilon^2$. This proves the counterexample without any equidistribution theorem.

## Why changing the basis cannot repair the statement

**Theorem.** There are a smooth real test $h$ of volume mean zero on $X$, positive constants $c,\eta$, and a fixed first-factor eigenvalue $\lambda>0$ such that in every orthonormal joint eigenbasis, for all sufficiently large $T$, at least $cT$ members with partial Laplace eigenvalues $(\lambda,\mu)$, $\mu\le T$, satisfy
$$
\int_X h|\psi|^2\,dV_X\ \ge\ \eta .
$$
Here $\lambda$ refers to the first factor. The conclusion holds even for arbitrary bases diagonalizing just the two partial Laplacians.

We first show that some spectral projector on $A$ has nonconstant diagonal. For an eigenspace $E_\lambda$ write $d_\lambda(a)=\sum_{e}|e(a)|^2$ using any orthonormal basis. Choose a point on a shortest closed geodesic of length $\ell$ and a second point on none of the shortest geodesics. There are only finitely many such geodesics by cocompactness and proper discontinuity, by moving a point of each axis into a fixed compact fundamental region. At a lift of the second point every nonidentity displacement is strictly larger than $\ell$, with a positive gap. Equality would place it on the axis of a shortest element.

Take a nonnegative smooth radial kernel on the plane supported in a sufficiently small annulus about distance $\ell$ and positive at $\ell$. Periodize the second variable over the lattice. The smooth kernel downstairs has a positive diagonal value at the first point and zero at the second. Yet it acts by a scalar on each $E_\lambda$. Indeed the circular mean of a lifted eigenfunction about any center satisfies
$$
u''+\coth(r)u'+\lambda u=0
$$
with initial value the eigenfunction at the center and initial derivative zero. The smooth solution is unique, by integrating the equation in divergence form with weight $\sinh r$. Unfolding the kernel and integrating the mean proves scalar action. Its diagonal is therefore a sum of scalar multiples of $d_\lambda$. This expansion converges uniformly by smoothness, for example by applying powers of the product Laplacian to the kernel and then Sobolev embedding. Some $d_\lambda$ must vary, and $\lambda>0$ since $A$ is connected.

Fix such a $\lambda$ and let $d=\dim E_\lambda$. The function $h=d_\lambda-d$ on $A$ is invariant under every isometry and descends to $X$ by ignoring $B$. It has mean zero. Split $E_\lambda$ by parity into $E_\lambda^+$ and $E_\lambda^-$. Similarly split the span of eigenfunctions on $B$ of eigenvalue at most $T$ into $U_T^+$ and $U_T^-$. By [Weyl's law](https://www.math.uni-bonn.de/people/mueller/papers/weyllaw.pdf) applied to $B$ and its quotient by the free involution $B/\langle\beta\rangle$,
$$
\dim U_T^+\sim \dim U_T^-\sim \frac{\operatorname{area}(B)}{8\pi}T,
$$
where area denotes geometric area. The even space is the pullback of the quotient space and the odd dimension follows by subtraction.

The simultaneous spectral window downstairs is isometric under pullback to
$$
(E_\lambda^+\otimes U_T^+)\oplus(E_\lambda^-\otimes U_T^-).
$$
Compute the trace of compressed multiplication by $h$ in a product basis. Dividing by the dimension of this window gives a quantity tending to
$$
\frac1d\int_A h\,d_\lambda\,dV_A=\frac1d\int_A h^2\,dV_A=:v>0 .
$$
Indeed each diagonal contribution from the first factor is repeated the dimension of the matching second space. The average is basis independent. Once it is at least $v/2$, at least a fraction $v/(4\|h\|_\infty)$ of the diagonal entries must be at least $v/4$. The window has dimension asymptotic to a positive constant times $T$. This proves the theorem. Only finitely many members have bounded total energy, so the indicated members yield a nonvolume quantum limit in every such basis.

The trace calculation needs only a closed hyperbolic first surface, an isometric involution on each surface, and a free second involution. Arithmetic enters by making the joint eigenbasis available with the stated Hecke symmetries. The result concerns an exceptional spectral window, with no assertion of positive density in the entire four-dimensional spectrum.

## A metric for which every Laplace basis has the obstruction

The example also works without asking the basis to diagonalize the partial Laplacians. Equip the first plane with its metric divided by $\rho>0$ and leave the second unchanged. These are invariant metrics, the normalized volumes are unchanged and the nonnegative Laplacian becomes $\rho\Delta_A+\Delta_B$. Exclude the countable set of positive ratios
$$
\frac{\mu'-\mu}{\lambda-\lambda'}
$$
over pairs of surface spectra with $\lambda\ne\lambda'$. For any remaining $\rho$ the total eigenvalue determines both partial eigenvalues. Thus every orthonormal Laplace eigenbasis has the nonuniform subsequence established above, including every choice of simultaneous Hecke basis. This last strengthening uses a generic relative scale only. The arithmetic counterexample and the joint-basis theorem already hold at equal scales.
