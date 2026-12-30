# Smooth affine cubic levels on one sphere and terminal Fano intersections

Fix a projective family $W\hookrightarrow B\times\mathbf P^{d-1}$ over the rationals, presented by quadrics in the projective coordinates with coefficients regular on an affine parameter chart. Fix $l\ge2$. There is a fixed unit sphere in $\mathbb A^N$ and a family of homogeneous cubic forms $P_b$ in its coordinates, rational in the parameters and defined at every real parameter, with the following properties.

* Over every ordered field and at every parameter there, the solutions of
$$
 \sum_{i=1}^N x_i^2=1,\qquad P_b(x)=1
$$
are in natural bijection with the points of $W_b$ in that field. The bijection and its inverse use rational formulas on charts.
* The affine hypersurface $P_b(x)=1$ is smooth over the algebraic closure. Its projective intersection with the sphere, meaning
$$
 X_b: \quad \sum x_i^2=t^2,\qquad P_b(x)=t^3
 \quad\text{in }\mathbf P^N ,
$$
is a geometrically integral terminal Fano complete intersection for every rational parameter. Its singular locus has codimension and minimal log discrepancy at least $l$ when nonempty. The same bounds hold on the affine cone.
* Every real point of $X_b$ is singular. At every finite place of the rationals the affine system has a smooth local solution for every rational parameter, independent of any solubility of $W_b$.

Thus the smoothness of the affine cubic, and even terminal singularities on the projective intersection, are compatible with arbitrary projective point tests. Smoothness of the intersection at real solutions would be a different requirement.

## 1. The trace maximum and an orthogonal reflection

Write the forms defining $W_b$ as linear forms on rank-one symmetric matrices $uu^{\mathsf T}$. Denote their joint linear map on symmetric matrices by $H_b$. Use the vector space $E$ of all $d$ by $d$ matrices with the sum of squares of entries as norm squared. The orthogonal projection $\pi$ to the symmetric subspace is symmetrization. Extend $H_b$ to $E$ by $\pi$. Add a standard Euclidean space $J$ with one coordinate per equation and set $V=E\oplus J$. Write $\Pi:V\to\operatorname{Sym}_d$ for projection to the symmetric part of the matrix.

On $V$ take the reflection $R_b$ fixing the graph of $H_b:E\to J$ and negating its orthogonal complement. Explicitly with $A_b y=(y,H_b y)$,
$$
 R_b=2 A_b(I+H_b^{\mathsf T}H_b)^{-1}A_b^{\mathsf T}-I .
$$
The inverse exists over every ordered field by positive definiteness. For $y\in E$ the $J$ component of $R_b(y,0)$ is
$$
 2(I+H_b H_b^{\mathsf T})^{-1}H_b y .
$$
In particular this vanishes exactly when $H_b y=0$, in which case the vector is fixed.

Set
$$
 P_b^0(v)=\tfrac12\left(\operatorname{tr}((\Pi v)^3)
                  +\operatorname{tr}((\Pi R_bv)^3)\right).
$$
For a symmetric matrix $Y$ one has $\operatorname{tr}(Y^3)\le\|Y\|^3$. For nonzero $Y$ equality holds precisely for positive semidefinite rank one. Indeed pass to a real closure and use the eigenvalues, bounding each cube by the square times the Euclidean norm of the eigenvalue list. Equality forces every nonzero eigenvalue to equal this norm.


Consequently $P_b^0(v)\le\|v\|^3$. On the unit sphere equality requires both projections to preserve length, so $v=(Y,0)$ with $Y$ symmetric and $R_b v$ also in the symmetric summand. The reflection test gives $H_bY=0$. Now $Y$ has rank one and trace one. Conversely these conditions give equality. Such matrices over the original ordered field are precisely
$$
 Y=\frac{uu^{\mathsf T}}{u^{\mathsf T}u},\qquad [u]\in W_b .
$$
The inverse takes the image line, using any nonzero column. This avoids extracting square roots in the field of definition. The trace argument is related to [the quadratic label inequality](../EveryEnumerableGraphOnOneSmoothCubic/README.md).

## 2. Adding variables without changing the maximum

Add $s$ further standard coordinates $z$ in a space $Z$, with $s$ sufficiently large. Write $x=(v,z)$, $N=\dim V+s$. Take a rational cubic
$$
 P_b(x)=P_b^0(v)+G(v,z)
$$
where every term of $G$ has at least two factors in $z$ and $G$ is independent of $b$. Require the sum of the absolute values of its monomial coefficients to be less than $1/2$. On the unit sphere this gives
$$
 P_b(x)\le\|v\|^3+\tfrac12\|z\|^2
 \le1-\tfrac12\|z\|^2 .
$$
So equality is exactly the test of §1 with $z=0$. Over an ordered field the projective quadric has no points at $t=0$. This proves the claimed bijections. Euler's identity for the homogeneous cubic $P_b$ proves smoothness of its affine level one in characteristic zero.


## 3. Uniform polar rank and the finite places

Let $Z_0$ be the first five coordinate directions of $Z$. Impose only the additional linear condition $G(0,z)=0$ on $Z_0$. At the points $v=0,z\in Z_0$ require the derivatives in the complementary $Z$ directions to have no common nonzero geometric zero in $Z_0$. This is a nonempty open condition for $s\ge10$, by the example $\sum_{j=1}^5 z_j^2z_{5+j}$ and projectivity.

At every finite place we first produce a smooth point at infinity. Over every $\mathbb Q_p$ the sum of five squares is isotropic. For odd $p$, the sets of squares and of minus one minus squares each have $(p+1)/2$ elements in the residue field, so a zero with third coordinate one lifts by Hensel. At two use $2,1,1,1,\sqrt{-7}$ since $-7$ is one modulo eight. Take a nonzero isotropic $z\in Z_0$ with $t=0,v=0$. This solves both projective equations. The quadric gradient is nonzero in $Z_0$ and the cubic has nonzero derivative in a complementary direction. Thus this is a smooth point and the coordinate $t$ in a projective chart has surjective differential on the intersection, since both equations have zero $t$ derivative there. The local implicit function theorem supplies smooth points with $t\ne0$, as required.

To control geometric singularities replace the projective cubic equation by
$$
 F_b(v,z,t)=P_b(v,z)-t(\|v\|^2+\|z\|^2).
$$
This changes it by a linear multiple of the quadric. The change is important because $P_b-t^3$ alone has a low-rank polar at the pure $t$ direction. From now on all norm squares denote polynomial quadratic forms, including over the algebraic closure.


Put $R=6(2+l)$. For sufficiently large $s$ a nonempty Zariski open of the allowed $G$ gives Hessian rank at least $R$ at every nonzero geometric vector, uniformly in the original cubic on $V$. Indeed consider only the Hessian block on the last $s-5$ directions of $Z$. At $v\ne0$ one may vary a coordinate of $v$ times an arbitrary quadric in those directions, so the block varies freely. For $v=0,z\ne0$ the same is true. If one of the first five coordinates is nonzero, use that coordinate times the quadric. Otherwise evaluation of the Hessian of a general cubic on the last $s-5$ variables at a fixed nonzero vector there is surjective, by putting that vector first in a basis and using monomials containing its coordinate. All these variations respect $G|_{Z_0}=0$. At $v=z=0,t\ne0$ the block equals $-2tI$.

The codimension of rank less than $R$ in the symmetric block is $(s-5-R+1)(s-5-R+2)/2$, exceeding $N$ for large $s$ since $\dim V$ is fixed. Incidence dimension and projectivity give the open condition. The block is independent of $b$. Intersect with the derivative open at $Z_0$ and choose rational coefficients in the small real neighbourhood of §2 by density. These choices are effective if needed: search for small rational coefficients with finite homogeneous ideal certificates of emptiness for the two projective failure loci. Existence of certificates follows from the homogeneous Nullstellensatz.

## 4. Geometric conclusion

The proof of [the junction theorem, §§1–3](../JunctionFano/README.md) uses only a cubic whose polar contractions have rank at least $6(c+l)$ and a system of $c-1$ quadrics whose nonzero combinations have at least that rank. Here take $c=2$, the changed cubic $F_b$ and the nondegenerate quadric in $N+1$ variables. Enlarge $s$ so $N+1\ge R$.


This proves the assertions on integrality, terminality and singular loci, with anticanonical bundle $\mathcal O(N-4)$ by adjunction. Every real point is singular since the real locus lies in $z=0$, of smaller dimension than the expected real manifold at a smooth point. Equivalently the defining level is a maximum on the sphere, so its tangential derivative vanishes there.

## 5. One fixed affine cubic

There is a second realization in which the cubic is **fixed** and the unit sphere is replaced by quadrics rationally linearly isomorphic to it. Keep $E,J,Z$ and now write $v=(y,u)\in E\oplus J$. Use the quadratic forms
$$
 q_b=\|y-H_b^{\mathsf T}u\|^2+\|u+H_b y\|^2+\|z\|^2
     =\|y\|^2+\|u\|^2+\|H_b y\|^2+\|H_b^{\mathsf T}u\|^2+\|z\|^2 .
$$
The displayed linear substitution is invertible over every ordered field by the second expression. Use the single homogeneous cubic
$$
 P(y,u,z)=\operatorname{tr}((\pi y)^3)+G(v,z).
$$
On $q_b=1$ the estimate of §2 gives
$$
 P\le1-\|u\|^2-\|H_b y\|^2-\|H_b^{\mathsf T}u\|^2-\tfrac12\|z\|^2 .
$$
Equality at one therefore means exactly $u=z=0$ and $y$ a symmetric trace-one projector with $H_b y=0$. Again this is precisely the given projective point test. For the projective intersection replace the cubic by $P-tq_b$. The Hessian block used in §3 is unchanged, as are the local construction and the geometric argument. Thus all preceding conclusions persist. In particular even the varying quadratic forms belong to one rational linear equivalence class.


## 6. Arithmetic consequence

Assume a [Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130). Take a fixed projective family testing a complete computably enumerable set of integer parameters, for example the one-level [exact image family](../FixedPlaneImages/README.md) for such a subset of the rational line. Restrict the parameter to its affine chart. Adjoin a disjoint constant block $\operatorname{Spec}\mathbb Q(\sqrt2)$ to ensure real points without adding rational witnesses. Embed the resulting projective family into a relative projective space. After a sufficiently high relative Veronese it is cut out by quadrics as required. Indeed on the affine chart take finitely many homogeneous ideal generators, multiply them to twice the embedding degree by all complementary monomials and include the Veronese quadrics. The resulting equations recover the ideal sheaf on every coordinate chart.

Hence even for the fixed smooth affine cubic level of §5, testing whether its intersection with the varying ellipsoid has a rational point is computably enumerable complete on the indicated parameter codes. Equivalently one may keep the standard unit sphere fixed and vary the homogeneous cubic defining a smooth affine level. Every instance has real points and smooth points over all finite completions. The projective intersections are terminal Fano complete intersections with the prescribed discrepancy lower bound. There is no computable bound in the parameter height on the least rational solution height on positive instances, since a finite height search would decide membership.

Only this last arithmetic specialization uses the integer-definition hypothesis. The geometric construction itself applies to arbitrary given projective families.
