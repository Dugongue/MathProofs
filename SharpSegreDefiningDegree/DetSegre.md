# An explicit tensor point with exponential separator cost

**Theorem.** For all sufficiently large $r$ there is a polynomial-time constructible integral tensor in format $13\times r\times r$ with border rank greater than $r$ such that any polynomial separating it from the complex border rank at most $r$ locus satisfies
$$
                            s+L\ge 2^{\Omega(r)}
$$
if it is a coefficientwise limit of sums of $s$ products of arbitrary powers of polynomial bases of total degree $L$ in the sense of [the debordering theorem](../OrbitAndSecantEquations/DetBorder.md). The point also requires separator degree $2^{\Omega(r)}$. The conclusions persist in cubic format by zero extension.

The proof adapts [the invariant-subspace pencil](../OrbitAndSecantEquations/SecLinear.md), recording two linear observations of a vector from each invariant plane. We specify the point explicitly, even though the observations used in its proof can be generic.

## 1. Specifying the endomorphism

Use the notation and construction of Section 3 of the pencil, with $k=\lfloor c r\rfloor$ for a sufficiently small absolute $c>0$. In $H_1=X_1\oplus Y_1$ take the $2k$ vectors
$$
                        v_j=(1,j,\ldots,j^{2k-1})^{\mathsf T},
                     \qquad 1\le j\le 2k.
$$
Let $M v_j=jv_j$, let $U:H_1\to H_2$ interchange the coordinate blocks, and put $V=M U^{-1}$. The lower left block of $V$ is $M_{YY}$, invertible. Indeed $M$ shifts each coordinate to its predecessor and computes the last output by the coefficients expressing $z^{2k}$ modulo $\prod_{j=1}^{2k}(z-j)$. The coefficient at $z^k$ is nonzero since all roots are positive.
 The corresponding lower left block of $U$ is the identity. Give the four distinct scalar labels in the pencil the values $0,1,2,3$ in order $0,*,2,\infty$, using the star label for summand $1$. Take identity maps on the first two identifications $X_0\to Y_*$ and $X_*\to Y_\infty$ for the desired lower left blocks, with the other two given by $U,V$ as above.

The invariant $k$-planes $Z$ of $M$ are exactly the spans of $k$ eigenvectors. Projection to either coordinate block is invertible on each such plane by Vandermonde, so both $Z$ and $UZ$ have the graph properties of the pencil. Set $y_0=(1,0,\ldots,0)^{\mathsf T}\in Y_1$, and write $w_Z=(x_Z,y_0)$ for its unique lift in $Z$. In the eigenbasis this vector has support exactly the subset defining $Z$. Indeed the coordinates for a subset $J$ are the coefficients for interpolating evaluation at zero from the $k$ nodes of $J$, divided respectively by $j^k$. None vanish.

No affine line contains more than $2k$ of the $x_Z$. Lift such a line by appending $y_0$ and take eigenbasis coordinates. If the line contains at least two of the lifted vectors the union of their supports has size greater than $k$. Each point of support $k$ must therefore have a zero in some coordinate not identically zero on the line. Each of these coordinates accounts for at most one point.

## 2. The section and the exterior point

Keep the auxiliary map $(x,b)\mapsto(x,by_0)$ and replace the last scalar test of the pencil by
$$
                        (x,b)\longmapsto Tb-X\ell(x)-Y\ell'(x)
$$
with output in $X_0$. Here $T,X,Y$ are scalar parameters and $\ell,\ell'$ are arbitrary covectors on the $k$-space.
 The map still has lower right block zero. The alternating array and the resulting tensor depend affinely on the three parameters, since the varying $e_i,f_i$ in this one auxiliary operator occur only linearly in the array formulas, with all $h_j$ fixed. The counting argument of the pencil, unchanged through the determination of $W_*=\langle (x_Z,1)\rangle$, now gives membership exactly on the planes
$$
                       T=\ell(x_Z)X+\ell'(x_Z)Y.
$$
The point $(1,0,0)$ is outside and independent of both covectors. All required changes of basis to realize the displayed lower left blocks use invertible matrices of polynomial dimension and polynomial bit length. In detail, one may take the $X$ coordinates of the four paired blocks as the common $K$ coordinates. Identify each corresponding $Y$ block with these coordinates by the inverse of its desired lower left map times the difference of the corresponding $Y$ and $X$ labels. Then $a-d_0$ gives precisely the desired map. The coefficients of $M$ have $O(k\log k)$ bits by the product formula. The rational changes of coordinates, their inverses and the array operations have polynomial bit complexity by the determinant formula. Clear all denominators by a single nonzero scaling of the tensor family, preserving membership since the locus is a cone.

For general $\ell,\ell'$ the $\binom{2k}{k}$ pairs of slopes are distinct and no line contains more than $2k$ of them. Indeed a general linear projection preserves distinctness and the affine independence of every noncollinear triple in a finite configuration. Thus no line in the three-dimensional parameter space lies in more than $2k$ of the planes, since the projective normals are represented by these slope pairs in an affine chart.

## 3. Lower bound

A separating polynomial restricts to a nonzero polynomial vanishing on all these planes, so its degree is at least $\binom{2k}{k}$. For an exact sum of products of powers of cost $(s,L)$ the hyperplane lemma of [the determinant separator bound](../OrbitAndSecantEquations/DetProducts.md) gives here
$$
                      \binom{2k}{k}\le L+k L^2+2s^3L .
$$
Indeed the only change is that a curve in a pairwise intersection of different irreducible bases can be contained in up to $2k$ planes. This changes the Bézout count to at most $2k\sum_{i<j}d_i d_j\le k L^2$. The derivative and component arguments are unchanged, since they use only pairwise coprimality and degree preservation on the remaining planes. The polynomial overhead of the debordering theorem proves the stated lower bound for limits.

## 4. Optimal quadratic exponent with a larger constant number of slices

**Stronger theorem.** For an absolute constant $m$ and all sufficiently large $r$ there is a polynomial-time constructible integral point of format $m\times r\times r$ outside the border rank $r$ locus, at which **every** separating equation requires degree $\exp(\Omega(r^2))$ and satisfies $s+L\ge\exp(\Omega(r^2))$ even for limits as above. The result again persists in cubic format.

Use [the quiver theorem](SecQuadratic.md), Section 2. Its affine dependence on the final linear equations permits multiple parameters. In fact the arrays depend affinely on all entries of those equations jointly, with the arrow maps fixed. We arrange for these entries to depend polynomially on auxiliary parameters $u,H$ and affinely on $T,X,Y$ for fixed $u,H$.

Start with the center $P$ and 64 sources $P_i$ in the polynomial spaces of [the explicit Schubert construction](../OrbitAndSecantEquations/DetExplicit.md), with $k$ a positive multiple of 32. Use the 64 inclusion arrows to the center. Write $U=\mathbb C[z]_{<2k}$ and $D_u(p)=p^{(k-1)}(u)$. Add the following vertices, each of prescribed subspace dimension one.

* A line in $U\oplus\mathbb C^2$ with coordinates $(p,a,b)$, with projection arrow to the center given by $p$. On the line impose the equations
$$
         p^{(j)}(u)=0\quad(0\le j< k-1),\qquad
         a=D_u(p),\qquad b=H(p)
$$
where $H\in U^*$.
* A line in $\mathbb C^2$ receiving $(a,b)$ by projection from the preceding line.
* A line in $\mathbb C^3$ with coordinates $(c_0,c_1,c_2)$, with two arrows to the preceding $\mathbb C^2$ given by projection onto consecutive pairs. On this line impose
$$
                     Tc_0-Xc_1-Yc_2=0 .
$$

Take $u$ outside the 64 flags. For each of the $N\ge\exp(\Omega(k^2))$ central planes, the first added line is forced since $p=0$ would imply $a=b=0$, and the intersection with the specified jet space has dimension one. On its nonzero vectors $a\ne0$ by [the Schubert lemma](../OrbitAndSecantEquations/SchubertLines.md). Thus the second and third lines are forced to be $[1:\beta]$ and $[1:\beta:\beta^2]$ with $\beta=H(p)/D_u(p)$. For general $u,H$ these $\beta$ are all distinct. The last equation imposes exactly $T=\beta X+\beta^2Y$.

Use the transverse spaces of [the explicit construction](../OrbitAndSecantEquations/DetExplicit.md) for the $X$ parts of the center and the 64 sources in the quiver theorem. For the first new line use $\ker D_0$ on the polynomial coordinate, allowing both scalar coordinates, and for the remaining lines use the kernels of their first coordinates. Use any coordinate complements in the monomial and shifted monomial bases there. These choices are transverse for all solutions at $u=0$ before the last equation and hence also for general $u,H$, since there are only finitely many central planes. Thus the resulting parameter section contains every one of the $N$ planes for general $u,H$. At
$$
                     u=0,\quad H=0,\quad (T,X,Y)=(1,0,0)
$$
the last equation is impossible, and the necessary quiver conditions exclude this point from the secant.

All arrow maps are fixed independently of the parameters. The quiver constructions therefore use fixed matched pairs, splittings and labels. Choose successive integer labels, use rational elimination on the fixed arrow blocks to split kernels and images, and take coordinate complements to the images. The matrices have polynomial dimensions and polynomial bit sizes by the monomial and jet formulas and the determinant bounds for rational elimination. The array formulas and compression use polynomially many operations with a bounded number of matrix product and basis-change stages. Thus coefficients have polynomial bit size. As in Section 2 clear denominators of the entire family by one integer. With the graph fixed, take $k=\Theta(r)$ small enough and pad as in the quiver theorem.

A separator at the displayed specialization restricts to a nonzero polynomial in $T,X,Y$ for general $u,H$ by polynomial dependence. The $N$ distinct plane factors give the asserted degree, and [the hyperplane bound](../OrbitAndSecantEquations/DetProducts.md) with [the limit argument](../OrbitAndSecantEquations/DetBorder.md) gives the asserted cost.
