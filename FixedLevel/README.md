# Fixed smooth projective levels and ellipsoids of parameter degree two

The [sphere construction](../SphereTerminal/README.md) encodes projective point tests by intersecting one smooth affine cubic level with moving ellipsoids. We give a bound on the parameter degree, explain an obstruction to smoothness of the projective cubic and construct a smooth projective ambient variety using fixed quadratic equations. All point comparisons over ordered fields are unconditional.

## 1. Bounding the variation

Let $W\subset B\times\mathbf P^{d-1}$ be a projective family over a closed affine parameter scheme $B\subset\mathbb A^h$ over the rationals. Write $b=(b_1,\ldots,b_h)$. One can embed this family in a possibly larger relative projective space by equations quadratic in its homogeneous coordinates and affine linear in $b$.

First use a relative Veronese and complementary monomial multiples of generators as in [the sphere construction, §6](../SphereTerminal/README.md). Lift the resulting coefficients to polynomials on the ambient affine space, of degree at most $a$. For each current coordinate $x_i$ introduce $x_{\alpha,i}$ for $|\alpha|\le a$, retaining $x_{0,i}=x_i$. Impose
$$
 x_{\alpha+e_j,i}=b_j x_{\alpha,i}
$$
for every allowed step, multiplied by every homogeneous coordinate. These quadrics recover the linear equations on each projective chart. Replace each term $b^\alpha x_i x_k$ in the original equations by $x_{\alpha,i}x_{0,k}$. The recurrences force $x_{\alpha,i}=b^\alpha x_{0,i}$ and the zeroth block has no base points. This gives an isomorphism of families on all tests.

Rename the resulting homogeneous coordinate count $d$. Write $E$ for the space of $d$ by $d$ matrices and $J$ for a space with one coordinate for each equation. Linearizing the quadrics on symmetric matrices and extending by symmetrization gives
$$
 H_b:E\longrightarrow J,\qquad H_b=H_0+\sum_j b_j H_j.
$$
Thus [§5 of the sphere construction](../SphereTerminal/README.md) works with a **fixed smooth affine cubic level** and a moving ellipsoid whose matrix entries are polynomials of degree at most two in $b$. The linear map carrying the ellipsoid to the unit sphere has entries of degree at most one. This applies in particular to the single integer parameter in the arithmetic specialization there. A nonconstant affine-linear pencil of symmetric matrices cannot stay positive definite along an entire real affine line. Indeed each evaluation on a fixed nonzero vector would be a positive affine-linear function on the line, hence constant. Thus degree two is optimal for nonconstant polynomial variation with global positivity on that line.

## 2. The projective contact obstruction

Let a smooth projective quadric and a smooth cubic hypersurface meet in the expected codimension. Their geometric tangency locus is finite. Otherwise take a complete integral curve in that locus. The gradients of the two forms have no zeros there. Writing
$$
 dF=\lambda\,dQ
$$
along the curve, the ratios on charts where a component of $dQ$ is nonzero glue to a nowhere zero section of $\mathcal O(1)$, impossible by positive degree. The same proof works for any two different positive degrees with the higher one in the numerator.

In particular this pair of smooth projective hypersurfaces cannot give a positive-dimensional locus of singular real witnesses. There is also a direct defect in the projective closure of the fixed affine cubic from the sphere construction for $d\ge2$. At infinity take $y=aa^{\mathsf T}$ for a nonzero complex isotropic $a$, and set the remaining coordinates to zero. Then $y^2=0$. All derivatives of the trace cubic vanish, as do the first derivatives of the added terms with at least two auxiliary factors and of the homogenizing cube. This obstruction concerns the projective hypersurface model and does not preclude other smooth compactifications.

## 3. A fixed smooth projective complete intersection

**Theorem.** Given $W$ as in §1 and $l\ge2$, there is a smooth geometrically integral projective Fano complete intersection $Y$ of fixed quadrics, with one varying ellipsoid section $X_b$ having all the following properties.

* The defining positive definite form has coefficients of degree at most two in $b$, and is linearly equivalent over every ordered field to the standard sum of squares by a matrix affine linear in $b$.
* Over every ordered field the points of $X_b$ correspond bijectively on rational charts to the points of $W_b$. Every real point of $X_b$ is singular.
* Every rational parameter gives a geometrically integral terminal Fano complete intersection $X_b$. On it and on its affine cone the singular locus has codimension and minimal log discrepancy at least $l$ when nonempty. At every finite place there is a smooth local point in the affine chart.

Here $Y$ is a new ambient variety. The earlier affine cubic construction is retained separately in §1.

Use coordinates $y\in E$, $u\in J$, $w,z$ in two spaces of dimension $s$, and $t$ for homogenization in $\mathbf P^N$. All squared norms denote standard polynomial sums of squares. Define
$$
 \begin{aligned}
 F_0&=\|y\|^2+\tfrac12\|u\|^2+\tfrac12\|w\|^2+\tfrac13\|z\|^2-t^2,\\
 Q_b&=\|y-H_b^{\mathsf T}u\|^2+\|u+H_b y\|^2+\|w\|^2+\|z\|^2-t^2.
 \end{aligned}
$$
On the subspace $w=z=0$ choose fixed quadrics $D_1,\ldots,D_k$ cutting out the rank-one model
$$
 u=0,\qquad y=y^{\mathsf T},\qquad \operatorname{rank}y\le1,\qquad t=\operatorname{tr}y .
$$
Use the minors and all products of the linear equations by coordinates of this subspace. The model is the second Veronese with the trace coordinate included. It lies on $F_0=0$ since $\operatorname{tr}(y^2)=(\operatorname{tr}y)^2$ for rank one.

Let $U_0$ be the ten-dimensional vector subspace supported on the first five coordinates of each of $w,z$. Take
$$
 F_i=D_i+G_i\quad(1\le i\le k)
$$
where the $G_i$ are general quadrics vanishing both on $w=z=0$ and on $U_0$. Put
$$
 Y=V(F_0,F_1,\ldots,F_k),\qquad X_b=Y\cap V(Q_b).
$$
For all ordered fields the decisive equality is
$$
 Q_b-F_0=\tfrac12\|u\|^2+\|H_b y\|^2+\|H_b^{\mathsf T}u\|^2+
           \tfrac12\|w\|^2+\tfrac23\|z\|^2 .
$$
Hence $u=w=z=0$ and $H_b y=0$. There are no points at $t=0$ over such fields. At $t=1$ we obtain exactly $y=xx^{\mathsf T}/(x^{\mathsf T}x)$ for $[x]\in W_b$, with inverse the image line of $y$. The displayed sum of squares also shows that the two gradients agree at every real solution. The change of coordinates in $Q_b$ is invertible since its sum of squares is positive definite.

## 4. Smoothness of the fixed ambient variety

Choose $s$ sufficiently large, keeping $k$ and the original coordinate spaces fixed. On the smooth quadric $F_0=0$ outside the two subspaces where all variations vanish, the $G_i$ have independent free evaluations. Indeed one can multiply a nonzero auxiliary coordinate by a coordinate outside $U_0$ which is nonzero at the point. The universal zero locus there is smooth by those variations, so generic smoothness in characteristic zero gives smoothness of expected dimension for general parameters there, discarding nondominant components as needed.

On $w=z=0$ each $G_i$ has arbitrary gradient in the auxiliary directions at any fixed projective point, by varying products with a nonzero original coordinate. The gradient of $F_0$ is nonzero in the original directions. Failure of the $k$ auxiliary rows to have rank $k$ costs $2s-k+1$ conditions, exceeding the dimension of this fixed subspace for $s$ large. On $\mathbf P(U_0)$ impose the stronger condition that the $k$ rows of derivatives in the remaining $2s-10$ auxiliary directions be independent everywhere. At a fixed point their entries vary freely by cross products, so failure costs $2s-10-k+1>9$ for $s$ large. The gradient of $F_0$ there is nonzero in $U_0$. These incidence estimates give simultaneous nonempty open conditions. The projective variety $Y$ is nonempty by the rank-one model, smooth of expected positive dimension and geometrically connected by connectedness of projective complete intersections, hence geometrically integral. Adjunction gives the Fano assertion for $N$ sufficiently large.

At any finite completion choose nonzero isotropic vectors separately for the five squares in each block of $U_0$, possible by the local quadratic form theorem. With all other coordinates zero these solve all equations. The gradients of $F_0,Q_b$ in $U_0$ are independent because the two coefficients $1/2,1/3$ differ. The complementary derivative condition makes the whole Jacobian surjective, even when restricted to $t=0$. Thus $t$ in a suitable projective chart has surjective differential on $X_b$, and the local implicit function theorem supplies smooth affine points.

## 5. Uniform rank and terminality

Put $c=k+2$ and $R=2(c+l)$. We can require every nonzero combination of the $c$ quadrics of $X_b$ to have geometric matrix rank at least $R$, simultaneously for all $b$. Restrict to the $2s-10$ auxiliary directions complementary to $U_0$. The restriction of $Q_b$ is constant there. For a combination involving some $F_i$ with $i\ge1$ the symmetric block varies freely via its $G_i$. The codimension of rank below $R$ in symmetric matrices of size $m'=2s-10$ is
$$
 (m'-R+1)(m'-R+2)/2>c-1
$$
for large $s$. For combinations of $F_0,Q_b$ alone at least one whole block of size $s-5$ survives, since their two coefficient pairs are independent. Taking $s-5\ge R$ proves the claim by incidence over the projective space of combinations. The open conditions in §§4–5 have a common rational choice by density.

For completeness, over finite fields of odd characteristic preserving this geometric rank bound, take length $a$ in one jet variable. Use the trace extracting the last coefficient on the truncated polynomial ring. For a nonzero tuple of multipliers with maximal conductor $h$ the associated quadratic character sum, normalized by the ambient count, has absolute value at most $q^{-Rh/2}$. Indeed after removing the common power of the jet variable the combined form has a unit minor of size $R$ modulo length $h$. One difference and character orthogonality bound the squared absolute value by the kernel probability, at most $q^{-Rh}$. There are at most $q^{ch}$ tuples at this conductor. Thus with $D=N+1-c$ the affine cone count is
$$
 q^{aD}+O(q^{aD-l}).
$$
The deficient-centre locus in length one has dimension at most $N+1-R+c-1\le D-l$ by taking a projective relation among the gradients. The [specialization and smooth-centre subtraction of the junction proof](../JunctionFano/README.md) now apply directly. In detail the rank condition spreads by projective incidence. Lang–Weil along splitting extensions and the equation count give one geometric component of expected dimension at each length. Smooth centres each contribute exactly $q^{(a-1)D}$ lifts, so the remainder above deficient centres has dimension at most $aD-l$. These assertions transfer by constructibility, and the complete intersections are generically smooth, hence reduced. The jet criterion and inversion of adjunction as in the cited proof give terminality and the discrepancy bound. Removing the vertex and the smooth scaling factor gives the projective conclusions. Here $-K_{X_b}=(N+1-2c)H$ is ample for the chosen size.

Finally the arithmetic specialization in [the sphere theorem, §6](../SphereTerminal/README.md) applies verbatim under its integer-definition hypothesis. In particular a single fixed smooth projective Fano complete intersection admits a one-parameter quadratic family of mutually linearly equivalent ellipsoids for which rational solubility of the section is computably enumerable complete, even with real witnesses and smooth points over every finite completion.
