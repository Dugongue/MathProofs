# A sharp return arc for a connected group of rotations

Let $K$ be a positive multiple of five. Put
$$
 \xi=(3+4i)/5,\qquad
 \theta_m=\operatorname{dist}(m\arg\xi,\pi\mathbb Z)\in[0,\pi/2],
 \qquad \alpha=2\arctan(1/K).
$$
Fix $l\ge2$. There is a smooth projective quartic $Y\subset\mathbf P^{N-1}$ over the rationals such that, for the special orthogonal transformation $T$ applying the **same** planar rotation by $\xi$ to every coordinate pair,
$$
 X_m=Y\cap T^{-m}Y,\qquad
 X_m(\mathbb Q)\ne\varnothing\ \Longleftrightarrow\ \theta_m<\alpha .
$$
The closure of the powers in the real orthogonal group is a circle. The angular distance here is projective because the simultaneous half-turn acts trivially on projective space. The set of return times has density $2\alpha/\pi$ by equidistribution of irrational rotations, so the forced neighbourhood in the [near-identity obstruction](../RotationObstruction/README.md) can be arbitrarily small. The return times need not include any nonzero subgroup of the integers.

For all $m\ne0$ the scheme $X_m$ is a geometrically integral terminal Fano complete intersection of type $(4,4)$ with singular codimension and minimal log discrepancy at least $l$ along its singular locus, also on the cone. Every $X_m$ has real points and simultaneous smooth points at all finite completions. For $m\ne0$ it has the full nonempty étale Brauer–Manin set after any number-field extension. Inside the arc its index is one. Outside the arc all real points are singular and the index is exactly two.

This result is unconditional. It concerns the size of the neighbourhood and does not attempt to encode a computably enumerable set outside the arc.

The number $\xi$ is not a root of unity since its rational trace $6/5$ is not integral. Thus its powers are dense. No power lies on the boundary since $\cos\alpha=(K^2-1)/(K^2+1)$ has nontrivial reduced denominator prime to five, whereas $\operatorname{Re}\xi^m$ has denominator a power of five.

## 1. A binary quartic and two directions

Use the real Euclidean structure on a plane and let $I$ be its quarter-turn. Set
$$
 L=\operatorname{diag}(1,K),\qquad J=L^{-1}IL,
 \qquad Q(a,b)=K^2 b^2-a^2,\qquad
 C(u)=Q(u)\big(\|u\|^2+\tfrac58Q(u)\big).
$$
The factors of $C$ are nondegenerate binary quadrics without common linear factor, so its projective zero scheme is smooth. For a rotation $R$ of projective angle $\theta>\alpha$,
$$
 C(u)+C(Ru)>0\qquad (u\ne0).
 \tag{1}
$$
Indeed $Q+Q\circ R$ has positive trace and determinant $(K^2+1)^2\sin^2\theta-4K^2>0$. For $\theta<\alpha$, a unit bisector $u$ with both $u,Ru$ making projective angle $\theta/2$ with the horizontal satisfies $C(u)=C(Ru)<0$.

At every angle $\theta\ge\alpha$ there is a nonzero vector $c$ with $Rc$ proportional to $Jc$. Equivalently $\langle Lc,LRc\rangle=0$. On the unit circle the quadratic on the left has mean $(1+K^2)\cos\phi/2$ and oscillation amplitude $(K^2-1)/2$, where $\phi$ is the signed rotation angle of $R$. Thus it attains zero precisely when $|\cos\phi|\le(K^2-1)/(K^2+1)$.

## 2. Quadratic conditions and a cubic coupling

Use a tensor $y\in\mathbb R^2\otimes\mathbb R^2\otimes\mathbb R^2$, with the first factor rotating. Thus $y$ is an array of four planar pairs $y_i$. Use rational quadrics $D_j(y)$ cutting out the following projective scheme
$$
 [y]=[a\otimes c\otimes x],\qquad x_1^2=2x_2^2,\qquad
 \det(a,c)\det(a,Jc)=0 .
 \tag{2}
$$
Take the Segre equations. Multiply the equation on $x$ by all monomials of bidegree $(2,2)$ on the first two factors, and the determinant product by all degree-two monomials on $x$. The resulting multidegrees $(2,2,2)$ give quadrics in the tensor entries and recover the equations on charts. Over the reals the directions $[c],[Jc]$ are always distinct by $J^2=-1$. Thus the scheme in (2) is smooth at all real points, with disjoint graphs over the direction $[c]$ and the two choices of $[x]$. Write $D$ for the tuple of these quadrics.

Identify a real pair with a complex number just to specify a polynomial map
$$
 H(a)=a(La)^2.
$$
The two real coordinates are cubics with rational coefficients. They have no common geometric projective zero. In complex coordinates they become $(a_1\pm i a_2)(a_1\pm i K a_2)^2$, with disjoint roots for the two signs. We use the array notation $H(y)=(H(y_i))_i$.

We need the following uniform estimate. There is a constant $B$ depending only on the chosen system such that, for every $y$ and $R$ of projective angle at least $\alpha$, one can choose $K^{-2}\le\lambda\le K^2$ with
$$
 \|H(y)+\lambda R^{-1}H(Ry)\|
 \le B\|y\|\big(\|D(y)\|+\|D(Ry)\|\big).
 \tag{3}
$$
All rotations act pairwise. By homogeneity assume $\|y\|=1$. Away from a neighbourhood of simultaneous zeros of $D(y),D(Ry)$ the estimate follows by compactness with $\lambda=1$. Near such a zero write
$$
 y_0=a\otimes c\otimes x,\qquad
 y_1=b\otimes c'\otimes x'
$$
for unit tensors in (2) within $O(\|D(y)\|)$ and $O(\|D(Ry)\|)$ of $y$ and $Ry$ respectively, with unit factors. Such estimates follow from the implicit function theorem on the sphere because the equations in (2) cut out a smooth scheme at every real point. All constants are uniform by finite covers of the compact loci.

Put $\eta=\|D(y)\|+\|D(Ry)\|$. Since $\|Ry_0-y_1\|=O(\eta)$, the directions $[Ra],[b]$ differ by $O(\eta)$ and so do $[c],[c']$. Indeed the product of the three corresponding scalar products is $1-O(\eta^2)$, forcing each absolute scalar product to be at least $1-O(\eta^2)$. The choices of graph must be opposite for sufficiently small $\eta$. Otherwise $[a],[b]$ would be $O(\eta)$ apart, contradicting $\theta\ge\alpha>0$. Opposite graphs give $\langle La,LRa\rangle=O(\eta)$ since $Lc$ and $LJc$ are perpendicular and the induced projective action of $J$ is smooth.

Take $\lambda=\|La\|^2/\|LRa\|^2$. For complex numbers $A=La$ and $B'=LRa$ one has
$$
 |A^2+\lambda(B')^2|=2|A|\,|\langle A,B'\rangle|/|B'|.
$$
The factor $R$ in the first slot of $H(Ra)$ is cancelled by $R^{-1}$. Hence the desired bound holds for $y_0$, since each pair is a real scalar multiple of $a$. Passing from $y_0$ to $y$ costs $O(\eta)$ by bounded derivatives, proving (3).

## 3. The fixed smooth quartic

Introduce a second array $z$ of four planar pairs. Choose a rational $\rho>0$ and set $P_\rho(a,b)=a^4+\rho b^4$. For positive coefficients $A_1,A_2$ put
$$
 B(y,z)=\sum_i P_\rho(z_i)+z\cdot H(y)
     +A_1\|D(y)\|^2+A_2\|y\|^2\|z\|^2 .
$$
Take both coefficients sufficiently large. By (3), for every $\theta\ge\alpha$ and every $y$ there is a $\lambda$ in the indicated interval with
$$
 B(y,z)+\lambda B(Ry,Rz)\ge0,
 \tag{4}
$$
with equality exactly for $z=0$, $D(y)=D(Ry)=0$. Indeed the mixed term in absolute value is bounded by a constant times $\|z\|\|y\|\eta$, absorbed with strict slack by the two penalties by $2ab\le a^2+b^2$. The pure fourth powers detect $z=0$ even when $y=0$.

Add a planar pair $u$ and $s\ge\max(150,8(l+2))$ further pairs $w_j$. Define $Y$ by the vanishing of
$$
 F=B(y,z)+C(u)+A_3\|u\|^2(\|y\|^2+\|z\|^2)
       +\sum_j P_1(w_j).
 \tag{5}
$$
For every $\theta>\alpha$ the common real projective zeros of $F$ and its simultaneous rotate satisfy exactly
$$
 u=z=w=0,\qquad D(y)=D(Ry)=0
 \tag{6}
$$
when $A_3$ is sufficiently large. To see this put $r^2=\|y\|^2+\|z\|^2$. If $r\ge\|u\|$ use (4). The weighted sum of the two $C$ terms is bounded below by $-C_1\|u\|^4$ with $C_1$ independent of $\theta,y$. The cross term strictly dominates this possible loss for $u\ne0$. If $r<\|u\|$ use **equal** weights instead. The sum of the two $B$ terms is bounded below by $-C_2r^4$, absorbed by the cross term, and (1) supplies strict positivity. The $w$ terms are positive definite under either weighting. Conversely (6) plainly suffices.

All squared norms in (5) are polynomial quadratic forms. We verify geometric smoothness for a rational choice of coefficients satisfying the inequalities. At $A_1=A_2=A_3=0$ the blocks are independent. For a single block $P_\rho(z)+z\cdot H(y)$ a nonzero critical vector must have $y,z$ both nonzero, by the base-point-free property of $H$ and the diagonal form of $P_\rho$. Differentiation in $y$ forces $z$ to annihilate the image of the Jacobian of $H$ at $y$, hence also $H(y)$ by Euler's identity. This can occur in only finitely many projective directions of $y$. Indeed the cubic pair defines a nonconstant separable map of projective lines, so away from its ramification points the Jacobian has full rank. At an exceptional direction its image contains $H(y)\ne0$, so there is just one possible direction of $z$. Differentiation in $z$ and Euler's identity now force $P_\rho(z)=0$. Avoid those finitely many possibilities by choosing a positive rational $\rho$. All other blocks are smooth binary forms by §1 or by inspection.

Smoothness is therefore a nonempty Zariski open condition in the three coefficients by projectivity. The strict real inequalities above allow a nonempty Euclidean open by first bounding $A_1,A_2$ in small neighbourhoods of sufficiently large choices, then choosing $A_3$ uniformly large there. Intersect these opens and take rational coefficients. This yields a smooth geometrically integral projective quartic.

## 4. Solubility and the exact index

Take $R$ to be multiplication by $\xi^m$ for $m\ne0$. The independent rotating $w$ blocks are exactly those of [the quartic rotation proof, §§3–5](../QuarticRotation/README.md). In particular the gradients of $P_1$ and $P_1\circ R$ at a nonzero horizontal vector are independent. Indeed at $(1,0)$ the second component of the rotated gradient is $4ab(b^2-a^2)$ with $a+ib=\xi^m$, nonzero since otherwise $\xi$ is a root of unity. This also holds over every completion. Taking only horizontal vectors in the $w$ blocks whose fourth powers sum to zero gives simultaneous smooth points over all finite completions as in the cited proof. Over $\mathbb Q(i)$ use four horizontal entries one and a fifth $1+i$, the rest zero. This gives index dividing two.

For clarity the gradients of the two global equations can be dependent only on an affine locus of dimension at most $N-s+1$. Fix a projective relation and each $w$ block lies in the binary critical locus of a nonzero combination, of dimension at most one. Varying the relation adds one dimension. The character-sum proof there gives a saving of $s/8$ per unit of maximal conductor against two multiplier parameters. All other terms of (5) are independent of the $w$ blocks. Thus the same complete intersection, terminality, discrepancy and étale Brauer–Manin arguments apply, including after number-field extension for descent.

For $\theta_m<\alpha$ take the bisector $u$ of §1 and $y=z=0$. Use four pairs $(1,0)$ and a fifth pair $(1,1)$ in $w$, scaling all five by $(-C(u)/6)^{1/4}$ over the reals. Their unscaled fourth-power contribution is six under any common rotation, since
$$
 4(a^4+b^4)+(a-b)^4+(a+b)^4=6(a^2+b^2)^2.
$$
We have a smooth real common point by the horizontal pair test. The affine gradient-defect codimension is at least $s-1>144$. Birch's theorem as in [the near-identity argument](../RotationObstruction/README.md) supplies a nonzero rational common zero. At $m=0$ take $u=(1,0)$ and the same five pairs with scale $1/2$, giving a rational point on $Y$.

For $\theta_m>\alpha$ choose a real $c\ne0$ with $Rc$ proportional to $Jc$ by §1. Take $y=c\otimes c\otimes(\sqrt2,1)$ and the remaining coordinates zero. This solves (6). Conversely every real solution has the shape (6). Its two gradients are dependent, since their only possibly nonzero entries are in $z$ and (3) gives an exact proportionality there. If a closed point had odd degree its residue field would admit a real embedding. In that embedding (6) forces a projective factor $[x]$ satisfying $x_1^2=2x_2^2$. The ratio $x_1/x_2$ is a ratio of entries of $y$ by (2), hence belongs to the residue field itself, contradicting odd degree. Thus every closed point has even degree and the index equals two. This completes the proof.
