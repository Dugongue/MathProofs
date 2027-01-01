# The first Steklov eigenvalue in genus two

For the compact connected orientable surface of genus $g$ with $b\ge1$ boundary components write

$$
 \Sigma(g,b)=\sup_h \sigma_1(h)\,\ell_h(\partial N),
$$

where $h$ is a smooth metric and $\sigma_1$ is the first positive Steklov eigenvalue.

**Theorem.** For every $b\ge1$,

$$
 \Sigma(2,b)>\Sigma(1,b+1)
$$

and a smooth metric attains $\Sigma(2,b)$. In particular there is a branched free boundary minimal immersion of that topology by first eigenfunctions.

We prove a separation result for boundary curves in a space of dimension at most six. The restriction is on the span of the coordinates of all the maps under consideration. We then give a direct variational proof of the implication from separation to a strict inequality. This addresses the genus-two existence issue in [ProofAtlas 485](https://www.proofatlas.ai/open-problems/#problem-maximization-of-the-first-steklov-eigenvalue-on-surfaces). It does not determine the optimal surfaces in all genera.

## 1. Separation of two curves

Let $x,y$ be smooth periodic curves in $\mathbb R^m$, $m\le6$, each spanning $\mathbb R^m$ on **every** open parameter interval. Suppose they have unit norm and unit speed. Consider the convex set $\mathcal P$ of positive semidefinite real symmetric matrices $P$ satisfying

$$
 z^tPz=(z')^tPz'=1,\qquad z=x,y .
 \tag{1}
$$

**Separation lemma.** Some $s,t$ satisfy

$$
 P(x(s)-y(t))\ne0\qquad(P\in\mathcal P).
 \tag{2}
$$

Write $\mathcal T$ for the space given by the homogeneous equations in (1), so the affine space is $I+\mathcal T$. For $S\in\mathcal T$ use $S(u,v)=u^tSv$. Differentiation gives

$$
 S(z,z^{(j)})=0\qquad(0\le j\le3).
 \tag{3}
$$

Indeed $S(z',z')=0$ also gives $S(z',z'')=0$.

We use two elementary observations about a smooth locally spanning curve. On a dense open set its consecutive derivatives from order zero to order $m-1$ are linearly independent. Otherwise restrict to an interval and choose the longest initially independent list attained there. On a subinterval where this list stays independent the next derivative is a smooth linear combination of the list. Uniqueness for linear ordinary differential equations confines the curve to a fixed proper subspace, a contradiction. The same argument applies to a surjective linear projection of the curve. Also the first derivatives on an interval span a space of dimension at least $m-1$, by integration.

Every nonzero $S\in\mathcal T$ has rank at least five. To see this, project along its radical to the nondegenerate quotient, of dimension $r$. If $r\le4$, at a point of independence (3) says that the projected position pairs to zero with an entire basis, which is impossible.

First suppose $m\le5$. Fix a point $s$ of independence for $x$. The vectors $P x(s)$ lie on an affine space of dimension at most one by (3). The set $\mathcal P$ is compact since $|P^{1/2}x|=1$ bounds the images of a fixed basis selected on the curve. Thus the vectors form a point or closed segment. If $P x(s)=P y(t)$, then $x(s)^tP y(t)=1$, the largest possible value by Cauchy–Schwarz. One of the at most two endpoints already attains this value. For a matrix at that endpoint, $P^{1/2}y(t)=P^{1/2}x(s)$. A compact regular curve has only finitely many preimages of a point per period, and (1) gives unit speed. This proves (2) for $m\le5$.

For $m=6$ we prove below that $\dim\mathcal T\le3$. We first treat dimensions at most two, then identify the curves forced by equality in the dimension bound.

## 2. A plane of quadratic forms

Assume $m=6$ and that for every pair $s,t$ some $P$ kills $v=x(s)-y(t)$. We may work on an open rectangle where $v,x'(s),y'(t)$ are independent. Indeed, fix $s$ and project $y(t)-x(s)$ modulo $x'(s)$. If everywhere dependent with its derivative, the projected curve on any interval where nonzero lies on a line through zero, contrary to local spanning. Shrink the rectangle as needed below.

For $\dim\mathcal T\le1$, the compact interval of matrices has at most two singular endpoints since it contains $I$ in its relative interior. Only these can kill $v$, impossible by the regular-curve argument. Suppose therefore $\dim\mathcal T=2$.

On a smaller open rectangle $S\mapsto S v$ on $\mathcal T$ has rank two. Otherwise its rank is always one, since $v\ne0$ and some $S v=-v$. Its kernel gives a smoothly varying projective line coordinate $[S]\in\mathbb P(\mathcal T)$. Each such $S$ has rank five by Section 1. Hence $[v]$ is recovered smoothly from $[S]$ locally, using a nonzero column of the adjugate. This would give rank at most one for $(s,t)\mapsto[v]$, contrary to the three independent vectors above.

There is now a unique solution $P=P(s,t)$ in $I+\mathcal T$ to $Pv=0$, depending smoothly on $s,t$ by a nonsingular minor. It belongs to the relative boundary of $\mathcal P$. Its differential has rank at most one by the inverse function theorem, and both partial derivatives are everywhere nonzero by differentiating $Pv=0$ and using (1). Along a level curve of $P$ we have

$$
 P^{1/2}x'(s)\,ds=P^{1/2}y'(t)\,dt,
$$

so $dt=\pm ds$ with a locally fixed sign. Reverse the second parameter if necessary. Locally we have a regular curve $P_c$ of matrices with

$$
 P_c(x(s)-y(s+c))=0
 \tag{4}
$$

on a product of open intervals in $s,c$. Shrink to constant rank by taking a point of maximal rank.

Let $k$ be the nullity. For fixed $c$, differentiating (4) in $c$ places all $y'(s+c)$ in the preimage under $P_c$ of $P'_c\ker P_c$, of dimension at most $2k$. These derivatives span at least five dimensions, so $k\ge3$.


The curve of matrices cannot lie on a line on any open subinterval. On a line segment of positive semidefinite matrices the kernel at every interior point is the common kernel of the endpoints. Equation (4) at fixed $s$ would put $y(s+c)$ in an affine translate of this kernel. Its dimension is at most four, since (1) makes the transformed position and velocity orthonormal. This contradicts local spanning.

Select two members $P,Q$ with positive definite sum. Indeed, at a fixed member $P$ the only supporting line of the convex set in the plane is the tangent to the two-sided regular curve. If $P+Q$ is singular, a common null vector gives a supporting line containing both, since $I$ is in the plane. Take $Q$ off that line. Consequently the common rank is at least three, and the nullity bound gives rank exactly three.

In linear coordinates on the ambient space, $P,Q$ have matrices $\operatorname{diag}(I_3,0)$ and $\operatorname{diag}(0,I_3)$. Indeed the two rank-three square roots, written with three rows each, stack to an isomorphism. These changes of coordinates are by congruence and we still use (1) for the forms in the family. The tangent at $P$ has lower diagonal block zero, by differentiating on the nullspace at a two-sided minimum. It is independent of $Q-P$, so all lower diagonal blocks in the plane are scalar. At $Q$ the same argument makes all upper diagonal blocks scalar. Thus we can write the plane as

$$
 \begin{pmatrix}
 a I_3 & h C\\
 h C^t & (1-a+\lambda h)I_3
 \end{pmatrix}.
$$

Here $h=0$ on the line $PQ$, and $\lambda$ is constant. A third rank-three member off the line has both scalar blocks positive and $h^2 C^t C=a(1-a+\lambda h)I_3$ by the Schur complement. Rotate one block and rescale $h$ to make $C=I_3$.

Write the transformed first curve as $(u,w)$. Then $u,w$ are unit vectors, and so are $u',w'$, by (1) at $P,Q$. Their respective inner products are the same constant $-\lambda/2$ by the third member, using the rescaled $\lambda$. Its modulus is strictly less than one by local spanning. Subtract this constant times $u$ from $w$ and divide by the resulting constant norm. Now $u,w$ are orthonormal and so are $u',w'$. In the frame $u,w,n=u\times w$ write $u'=a w+b n$, $w'=-a u+c n$. We have $b^2=c^2$ and $bc=0$, so $b=c=0$. The frame plane is constant. Even the projection onto the first three coordinates fails to span, a contradiction.


## 3. The dimension bound and its equality case

Work on an interval where the six jets of $x$ through order five form a basis. A change of parameter and multiplication by a nowhere-zero scalar preserve the homogeneous equations for $\mathcal T$, by (3). Locally we can thus use a lift $z$ satisfying

$$
 z^{(6)}=a_3 z'''+a_2 z''+a_1 z'+a_0 z .
 \tag{5}
$$

First divide by the sixth root of the absolute determinant of the six jets. The new determinant is constant, so the coefficient of the fifth derivative vanishes. If the coefficient of the fourth derivative is $A$, change the old parameter to $t=t(u)$ with $r=t'>0$, multiplying the lift by $r^{-5/2}$ to maintain the determinant. The new fourth coefficient is

$$
 r^2 A(t)-\tfrac{35}{2} r''/r+\tfrac{105}{4}(r'/r)^2 .
$$

Indeed the contributions besides $r^2 A(t)$ are
$20 r''/r+45(r'/r)^2+60(r'/r) f'/f+15 f''/f$
for $f=r^{-5/2}$ by the product rule. Set the coefficient to zero and solve locally for $t,r,r'$ with initial $r=1$. This gives (5).

For a fixed $S\in\mathcal T$ set $g_{ij}=S(z^{(i)},z^{(j)})$ and $h=g_{22}$. Use $g_{ij}'=g_{i+1,j}+g_{i,j+1}$, symmetry, and (5). All entries of total order at most three vanish. The next three diagonals are

$$
 \begin{aligned}
 (g_{04},g_{13},g_{22})&=(h,-h,h),\\
 (g_{05},g_{14},g_{23})&=(5h'/2,-3h'/2,h'/2),\\
 (g_{06},g_{15},g_{24},g_{33})&=(0,5h''/2,-4h'',9h''/2).
 \end{aligned}
$$

Now $g_{16}=-a_3 h$, $g_{25}=5h'''/2+a_3 h$, $g_{34}=9h'''/4$. Differentiating $g_{24}$ gives

$$
 h'''=-4a_3h/35 .
 \tag{6}
$$

If $h$ vanishes identically, all the entries displayed vanish. The remaining entries through index five vanish successively by differentiating $g_{25},g_{34},g_{35},g_{45}$ and reducing index six by (5). Thus $S=0$. Equation (6) proves $\dim\mathcal T\le3$.


Suppose the dimension is three. Then $h,h',h''$ can be prescribed freely at each point. We have

$$
 \begin{aligned}
 g_{25}&=5a_3h/7,\qquad g_{34}=-9a_3h/35,\\
 g_{35}&=(5a_3'/7-a_2)h+3a_3h'/14,\\
 g_{44}&=(a_2-34a_3'/35)h-33a_3h'/70,\\
 g_{36}&=9a_3h''/2+a_2h'/2-a_1h .
 \end{aligned}
$$

In $g_{35}'=g_{44}'/2+g_{36}$ the coefficients of $h''$ give
$3a_3/14=(-33/140+9/2)a_3$, so $a_3=0$. Comparing $h'$ and then $h$ gives $-a_2=a_2$ and $a_1=0$. Finally $g_{45}=0$ gives $g_{55}=-a_0h$, whereas $g_{55}'=2g_{56}=5a_0h'$. Thus $a_0=0$.

Consequently in fixed linear coordinates the local lift is $Z(t)=(1,t,\ldots,t^5)^t$. In those coordinates the pairings $S(Z(s),Z(t))$ are exactly

$$
 (s-t)^4(A+B(s+t)+Cst).
 \tag{7}
$$

Divisibility follows from (3), the quotient from symmetry and the degree in each variable, and equality of spaces from dimension three.

The only possible projective kernels of singular nonzero forms in (7) lie on the rational normal quintic $[Z(t)]$, including $t=\infty$. To see this, homogenize separately in each variable. The fourth power becomes the fourth power of the determinant of two binary vectors. The remaining factor is a symmetric bilinear form on those vectors. An invertible simultaneous binary change induces an invertible change on degree-five monomials. Over the complex numbers a nonsingular bilinear factor can thus be taken to $s+t$. The six antidiagonal coefficients of $(s-t)^4(s+t)$ are $1,-3,2,2,-3,1$, so the matrix is invertible. A rank-one factor can be taken to $1$, giving a rank-five matrix killing $Z(\infty)$. Real rank-one factors give real projective points.

For either original curve at every point of jet independence, (3) puts all three images $Sx$ or $Sy$ in a two-dimensional space. Hence some nonzero form kills the position. By density and closedness both full curves project to this same real quintic. Its inverse image on the original unit sphere is one smooth circle. Indeed normalize the degree-five monomials on the binary unit circle in the original norm. The projective map is an embedding of the projective line and opposite lifts give opposite vectors by odd degree. Each original curve has open and closed image in this circle by regularity and compactness. Choose opposite points on the two curves. They satisfy (2) by (1). This proves the lemma.


## 4. What failure of strict improvement would imply

Normalize the boundary length of a smooth metric $g$ on $N$ to one. Write $\mu=ds_g$, $\sigma=\sigma_1(g)$ and $E$ for its real first positive Steklov eigenspace, with norm from $L^2(\mu)$. Attach an orientable strip between two boundary arcs centered at distinct points $p,q$. Write $N'$ for the resulting topological surface.

If the normalized supremum on $N'$ is at most $\sigma$, we claim there exist finitely many $u_i\in E$ such that $U=(u_i)$ satisfies

$$
 |U|=1\text{ on }\partial N,\qquad
 \sum_i du_i\otimes du_i=\tfrac12 |dU|_g^2 g,\qquad U(p)=U(q).
 \tag{8}
$$

This is a version of the strip-attachment implication of [Petrides, Section 3 and Conjecture 0.1](https://arxiv.org/abs/2410.13347). We give a proof for the first eigenvalue to specify exactly which family of maps occurs.

Use any smooth symmetric tensor $H$ compactly supported in the interior and any smooth boundary function $\phi$ with $\int\phi\,d\mu=0$. Write $D_\tau$ for the energy for $g+\tau H$. Uniformly on bounded subsets of $H^1$,

$$
 D_\tau(u)=D_0(u)+\tau B_H(u)+O(\tau^2),
 \quad B_H(u)=\int_N
  \left(\tfrac12\operatorname{tr}_g H\,|du|_g^2
   - H(\nabla u,\nabla u)\right)\,dv_g .
$$


For small $a>0$ take intervals of coordinate length $a$ centered at $p,q$ in disjoint smooth boundary isothermal charts. Attach two opposite sides of a Euclidean square of side $a$ isometrically in the chart coordinates, respecting orientability. Use the sum of $D_\tau$ and the flat square energy. The measure is $(1+\tau\phi)\mu$ on retained old boundary, zero on new sides, normalized by its mass $1+O(a)$. Set $\tau=a^{1/4}$.

This test is legitimate for the smooth supremum. In the fixed charts flatten the base metric by a smooth conformal change before joining, with no change of energy. The only singularities are four boundary angles $3\pi/2$, straightened in complex coordinates by the power $2/3$. Take a smooth metric in the resulting conformal structure. The prescribed boundary probability has bounded density because in the straightened chart the inverse derivative vanishes like the square root of distance to the corner. Smooth positive probability densities approximate it in boundary $L^2$, and each can be realized by a smooth conformal change. For each fixed joined surface the boundary variances converge uniformly on the Dirichlet unit ball modulo constants, by fixing a mean and using the trace bound into $L^4$. Thus their suprema converge, and reciprocals give convergence of the first eigenvalue. The weighted minimum is attained by trace compactness and the Poincaré inequality modulo constants. In the original pieces a minimizer has matching traces along the seams and the indicated additive energy by conformal invariance. The corner changes preserve finite energy and pullback from the smooth chart preserves local $L^2$ since the inverse Jacobian is bounded.

By the assumed bound take a minimizer with weighted boundary mean zero and second moment one. Write $u$ for its restriction to $N$ and $D_\square$ for its square energy. Then $D_\tau(u)+D_\square\le\sigma$. The $H^1(N)$ norms are uniformly bounded, since gradients are bounded by ellipticity and the trace norm on a fixed retained interval controls the additive constant by Poincaré and the trace theorem.


On the removed intervals integrals of $|u|$ and $u^2$ are $O(\sqrt a)$ by the uniform boundary $L^4$ bound. Thus

$$
 \int u\,d\mu=O(\tau),\qquad
 \operatorname{Var}_\mu(u)=1-\tau\int \phi u^2\,d\mu+o(\tau).
$$

It follows that

$$
 0\le D_0(u)-\sigma\operatorname{Var}_\mu(u)+D_\square
 \le -\tau\left(B_H(u)-\sigma\int \phi u^2\,d\mu\right)+o(\tau).
 \tag{9}
$$

Let $v$ be the projection of $u$ on $E$ in boundary $L^2$. Then $\|u-v\|_{H^1}=O(\sqrt\tau)$. Indeed after also subtracting the constant mean the spectral gap to the next distinct Steklov eigenvalue bounds the remaining energy by a fixed multiple of the Rayleigh deficit in (9), by energy orthogonality to $E$. Boundary Poincaré and the mean bound give the assertion.

Use the continuous trace bound $H^1(N)\to L^{16}(\partial N)$. On each attachment interval the coordinate average of $u-v$ is $O(a^{-1/16}\sqrt\tau)=o(1)$. The two coordinate averages of $u$ differ by at most $\sqrt{D_\square}$ by integrating the transverse derivative in the square. Pass to a subsequence with $v$ converging smoothly to $f\in E$. It follows from (9) that

$$
 \int f^2\,d\mu=1,\qquad f(p)=f(q),\qquad
 B_H(f)-\sigma\int \phi f^2\,d\mu\le0 .
$$


As $f$ ranges over the compact set defined by the first two conditions, the linear functionals of $(H,\phi)$ in the last condition span a finite-dimensional space, since they are quadratic in $f$. Zero lies in their convex hull. Otherwise strict separation gives one variation positive on every member, impossible by the preceding argument. Here evaluations by variations exhaust the dual of this span since they separate its elements. Write the zero combination with weights $c_i$ and use $u_i=\sqrt{c_i} f_i$. The $\phi$ variations give constant boundary norm squared, necessarily one by integration. The interior variations $H$ give the tensor equation pointwise and then by continuity up to the boundary. This proves (8).

## 5. Application to the first Steklov eigenspace

Suppose $N$ has at least two boundary components and $\dim E\le6$. If the supremum after joining two given components is at most $\sigma$, (8) holds for **every** pair on these components. Let $V\subset E$ be the span of all coordinate functions in all these maps. Take finitely many maps whose coordinates span $V$ and concatenate them, dividing by the square root of their number. The resulting map still has boundary norm one and satisfies the tensor equation. After an orthogonal change and removal of zero coordinates its coordinates form a basis of $V$.

Its two boundary curves $x,y$ have speed $\sigma$ in original arclength, since the outward normal derivative is $\sigma$ times the map and the tensor equation equates tangential and normal speeds. Use arclength multiplied by $\sigma$ as parameter. Each curve spans on every interval. Otherwise a nonzero eigenfunction in $V$ vanishes on an open boundary arc along with its normal derivative. In an isothermal chart its zero extension across the arc is weakly harmonic, so unique continuation gives a contradiction.


Every map (8) is a linear transformation of this basis map. Its Gram matrix satisfies (1), and an identified pair is killed in the sense $P(x(s)-y(t))=0$. This contradicts the separation lemma. The normalized supremum therefore strictly increases above the value of any such starting metric.

By [Jammes, proof of Theorem 1.10, Section 5.3](https://arxiv.org/pdf/1304.4559#page=22), on a torus with boundary the multiplicity is at most six. The proof of the upper bound starts from multiplicity at least seven at an interior point and contracts every boundary component to a point. It applies also with two boundary components. The requirement of at least three in the equality statement concerns the matching lower bound.

We use the existence and gap results in [Karpukhin, Kusner, McGrath and Stern](https://arxiv.org/abs/2402.13121), abbreviated KKMS. By Corollary 1.11 start with a maximizing metric on the genus-one surface with $b+1$ boundary components. Here and throughout, an induced metric with interior branch points may be replaced by a smooth representative in the underlying conformal structure having the same boundary length element. The free boundary map has nonzero normal derivative on the boundary by the Hopf lemma applied to its squared norm. Extend the positive boundary factor smoothly into the interior. The energy and boundary measure, hence the spectrum, are unchanged.

Joining the two distinct boundary components by an orientable strip increases genus by one and reduces the boundary count by one. We have proved the claimed strict inequality. For $b=1$ it is the only gap needed in KKMS Theorem 1.9 (Petrides). Induct on $b$. Given attainment for $(2,b-1)$, strict increase on adding a boundary component follows from KKMS Proposition 1.10 and the discussion preceding its Corollary 1.11. Both gaps of Theorem 1.9 now hold, proving the result for $(2,b)$.

The argument for different boundary components uses the dimension bound only in the separation lemma. No corresponding assertion for arbitrary multiplicity is made here.
