# Exact blow-up loci for one prescribed smooth positive curvature on the two-sphere

Let $K$ be strictly positive and smooth on the unit sphere. Write $\mathcal B(K)$ for the set of points $p$ such that for a sequence of solutions of the **same equation**

$$
 1-\Delta u_j=K e^{2u_j}
$$

there are maximum points $p_j$ of $u_j$ with $p_j\to p$ and $u_j(p_j)\to+\infty$.

**Theorem.** The possible sets $\mathcal B(K)$ are exactly the whole sphere and the closed nowhere dense subsets of the sphere.

* The whole sphere occurs exactly for constant $K$.
* Each closed nowhere dense set $F$ can occur with $K$ arbitrarily close to $1$ in the smooth topology. One can require $K$ to have trivial conformal stabilizer, including orientation-reversing transformations, and all solutions to be nondegenerate.
* In particular if $F\ne\varnothing$ in the second assertion, one fixed smooth positive curvature can have infinitely many pairwise nonisometric realizations, each isolated, with the exact set of limiting concentration points prescribed in advance. This includes closed nowhere dense sets of positive area.

The result concerns loss of compactness in the Nirenberg problem. See [Anderson](https://www.math.stonybrook.edu/~anderson/nirenbfinal.pdf) on properness for classes of prescribed curvatures and [Platt](https://arxiv.org/abs/2603.29544) on multiplicity and symmetries. We work with actual smooth solutions throughout. Approximating the curvature by a different function for each concentration scale would give a different question.

## 1. Why an open set of concentration forces constancy

The set $\mathcal B(K)$ is closed by diagonal selection. By the escape estimate (6) proved below, every point of $\mathcal B(K)$ satisfies $\nabla K=\Delta K=0$. If $\mathcal B(K)$ contains an open disk, then $K$ is a constant $c$ on this disk. For each $p$ in the disk the maximizing points eventually lie in it, so (6) also gives $J_K(p)=0$.

At such a point, using stereographic polar coordinates about $p$ in (2), we have

$$
 0=J_K(p)=2\int_{S^2}\frac{K(q)-c}{(1-p\cdot q)^2}\,d\sigma(q),
$$

where $\sigma$ is normalized area. Now fix a single stereographic chart around a point of the disk. In complex coordinates $z,w$ for $p,q$, respectively,

$$
 1-p\cdot q=\frac{2|z-w|^2}{(1+|z|^2)(1+|w|^2)}.
$$

Thus with $H(w)=K(q)-c$, vanishing on $|w|<r$ for some $r>0$,

$$
 \int_\mathbb C H(w)|w-z|^{-4}\,dA(w)=0\quad (|z|<r).
$$

Here $dA$ is plane area. Expand $(1-z/w)^{-2}(1-\bar z/\bar w)^{-2}$ against $H(w)|w|^{-4}$. The series converges absolutely under the integral on smaller disks. All coefficients of $z^m\bar z^n$ vanish by differentiation, so

$$
 \int_\mathbb C H(w) w^{-m}\bar w^{-n}|w|^{-4}\,dA(w)=0
 \qquad(m,n\ge0).
$$

After inversion these are all mixed polynomial moments of the compactly supported continuous density $H(1/\zeta)$, extended at zero by the value at infinity. Polynomial approximation gives $H=0$, and $K$ is constant everywhere. Conversely the Möbius dilations of the constant-curvature metric give concentration at any chosen point when $K$ is constant.

## 2. Negative wells with specified accumulation set

Let $F$ be closed and nowhere dense. Choose four distinct points outside $F$ not lying on a common circle, with disjoint small closed geodesic disks missing $F$. In these disks put four smooth radial wells below the background value $1$. In a round normal coordinate $z$ about the centre use

$$
 1-a\psi(|z|^2/r^2),\qquad
 \psi(t)=
 \begin{cases}
 \exp(-1/(1-t)),&t<1,\\
 0,&t\ge1 .
 \end{cases}
$$

Take the disk radius $r$ below the injectivity radius. Use distinct positive amplitudes $a$ as small as necessary. Each well has exactly one interior critical point, a nondegenerate minimum at its centre. The curvature equals one outside the disks.

If $F$ is nonempty, take a sequence $q_n$ in its complement with set of subsequential limits exactly $F$, and pairwise disjoint closed normal disks of radii $r_n\to0$ about them, missing $F$ and the four original disks. To do this use successive finite $1/k$-nets in $F$ and for each net point choose a nearby point off $F$ at distance less than $1/k$ from it. Any finite collection of previously chosen closed disks has positive distance from $F$, so each new choice and its disk can avoid them. We can require $r_n<2^{-n}$.

Inside the $n$-th new disk insert the same well with

$$
 \epsilon_n=\exp(-1/r_n),\qquad a_n=\epsilon_n r_n^2 .
$$

The resulting $K$ is smooth and flat relative to $1$ at every point of $F$. Indeed derivatives of order $m$ of each added term are bounded by $C_m\epsilon_n r_n^{2-m}$ uniformly in the centre. The series converges in every smooth norm. By making the original amplitudes and then the extra radii small, we obtain a positive $K$ in any prescribed smooth neighbourhood of $1$. Take the extra amplitudes smaller than all four original ones. For $F=\varnothing$ omit the extra disks.

We allow a further smooth perturbation supported in a fixed closed disk with nonempty interior strictly inside the annular region of the first original well, away from its bottom and boundary. Require it small enough in $C^1$ to keep $0<K\le1$ and to create no new critical point. All arguments that follow apply to every such perturbation.

The four smallest local minimum values single out their centres. A conformal symmetry of $K$ must fix all four centres. An orientation-preserving Möbius transformation fixing three points is the identity. After mapping three of the points to $0,1,\infty$, an orientation-reversing conformal transformation fixing those three is conjugation, whose fixed set is a circle on the sphere. The fourth point excludes this case.

## 3. No other limiting blow-up points

Away from $F$ the family of disks is locally finite. The only possible limiting blow-up points there are on the plateau $K=1$, since every critical point strictly below it is a nondegenerate minimum with positive Laplacian. At a plateau point $p$, the integral $J_K(p)$ is strictly negative since $K\le1$ everywhere and is lower on an open set. In a neighbourhood of $p$ one has

$$
 |\Delta K|\le C|\nabla K|^{1/2}.
$$

This is immediate off the closed disks. Near a disk boundary it follows from the profile, since $|\psi''(t)|/|\psi'(t)|^{1/2}$ and $|\psi'(t)|^{1/2}$ are bounded as $t\uparrow1$, and the gradient of the squared radial coordinate does not vanish there. The constant here may depend on the disk. By (6) this excludes escape at $p$. Thus $\mathcal B(K)\subseteq F$.

## 4. A solution in every sufficiently small well

Suppose $F\ne\varnothing$. The continuous function $J_K$ is strictly negative on $F$, so $-C\le J_K\le-c<0$ near $F$. Use normal coordinates $z$ at $q_n$ and a square $|z_i|\le\kappa r_n$, $i=1,2$, with a sufficiently small fixed $\kappa>0$. In the orthonormal frame obtained by orthonormalizing these coordinates, throughout this square one has

$$
 c_1\epsilon_n\le\Delta K\le C_1\epsilon_n,\qquad
 |\nabla K|\le C_2\epsilon_n r_n .
$$

On the two faces $z_i=\pm\kappa r_n$ the $i$-th gradient component has the respective sign and magnitude at least $c_2\epsilon_n r_n$. Indeed the Euclidean gradient equals $-2\epsilon_n z\,\psi'(|z|^2/r_n^2)$ and the Euclidean Laplacian at zero is $-4\epsilon_n\psi'(0)>0$. In scaled coordinates the normalized derivatives are a fixed smooth profile. Normal-coordinate metric errors tend to zero in these estimates.

Use centres $p$ in this square in the first harmonic defect (5), and take

$$
 d=\exp(-\ell/\epsilon_n),\qquad
 0<\ell_-\le\ell\le\ell_+.
$$

Choose $\ell_-C_1<c$ and $\ell_+c_1>C$. The estimates (3) and (5) give

$$
 (D_1,D_2)/d=\nabla K(p)+O(d),
 \qquad D_0/d^2=-2(\ell\,\Delta K(p)/\epsilon_n+J_K(p))+o(1).
$$

All estimates are uniform on the box. In the radial equation the nonlinear error after division by $d^2$ is $O((|\nabla K|+d^{1/3})^2)=o(1)$. Because $d=o(\epsilon_n r_n)$ the tangential signs persist. The radial component changes sign between the two $\ell$ faces. The Poincaré–Miranda theorem produces a zero of the defect for every sufficiently large $n$.

In the dilated coordinates the resulting exponent $W$ is uniformly bounded by the small-solution construction. In the original coordinates the exponent satisfies

$$
 u(dz)=W(z)-\log d+\log\frac{1+d^2|z|^2}{1+|z|^2}.
$$

Its value at $p$ tends to infinity. Outside any fixed spherical neighbourhood of $p$, $|z|\gtrsim 1/d$, so $u\le \log d+O(1)$ there. Hence maximizing points approach the respective $q_n$, proving $F\subseteq\mathcal B(K)$.

## 5. Making every solution nondegenerate

Use the allowed perturbations inside the first well. In the Fréchet space of smooth functions supported in the chosen closed disk, restrict to a sufficiently small open neighbourhood of zero. For each positive integer $m$ consider perturbations for which all solutions with $\|u\|_\infty\le m$ are nondegenerate, meaning

$$
 \ker(-\Delta-2Ke^{2u})=0
$$

at every such solution. This is an open condition. Under smooth convergence of curvatures, any sequence of such bounded solutions has a smoothly convergent subsequence by elliptic estimates. Normalized $L^2$ kernel elements likewise have a smoothly convergent subsequence, so degeneracy cannot disappear at the limit of a sequence of degenerate solutions in that bound.

For density, fix a perturbation. Its bounded solution set is compact. At each of these solutions the displayed linearization from $H^2$ to $L^2$ is Fredholm of index zero with cokernel represented by its smooth kernel. Curvature variations $\phi$ supported in the interior of the disk give derivatives $-e^{2u}\phi$. Their projections span the cokernel, since an element annihilating all of them would vanish in that open set and hence everywhere by [elliptic unique continuation](https://sites.math.washington.edu/~blwilson/Nodal/Aronszajn.pdf).

Choose finitely many smooth variations spanning at that solution. Surjectivity is open, and a finite subcover gives one finite-dimensional space $V$ of variations working at every bounded solution of the fixed problem. The joint equation on $H^2\times V$ is smooth by Sobolev embedding and the multiplication theorem. Near these pairs with parameter zero its zero set is a smooth manifold of dimension $\dim V$. For all sufficiently small parameters all solutions with the specified bound lie in this neighbourhood, by compactness as above. Regular values of projection to $V$ are dense by Sard's theorem. At a regular value the partial linearization in $u$ is surjective, since the joint derivative is surjective and parameter directions lift to tangent vectors in its kernel. Index zero then gives invertibility. If the starting bounded solution set is empty the required property already holds. This proves density.

The Baire category theorem gives a perturbation satisfying all the bounds simultaneously. All solutions are then isolated by the implicit function theorem. An isometry between two realizations is conformal for the round metric and preserves the prescribed curvature, hence is the identity by Section 2. Thus distinct solutions give nonisometric metrics, completing the proof. $\square$

## Appendix. The two analytical estimates used above

Use $\Delta=\operatorname{div}\nabla$ for the round metric and use the term realization for a smooth solution of the displayed equation in the theorem. The concentration argument uses the [Chen–Li classification](https://doi.org/10.1215/S0012-7094-91-06325-8). For clarity we supply both estimates here.


Centre stereographic coordinates at $p$, sending $p$ to zero and writing the round metric as $4|dz|^2/(1+|z|^2)^2$. Use normalized area $d\sigma=dz/(\pi(1+|z|^2)^2)$ and coordinate harmonics

$$
 Y_0(z)=\frac{1-|z|^2}{1+|z|^2},\qquad
 Y_i(z)=\frac{2z_i}{1+|z|^2}\quad (i=1,2).
$$

A smooth frame near $p$ fixes the axes. Write $K_p(z)$ for the prescribed function in these coordinates, $\bar K_p(r)$ for its circular mean, and $c=K(p)$. Define

$$
 J_K(p)=\int_0^\infty
 \frac{\bar K_p(r)-c-\mathbf1_{r<1}\Delta K(p)\,r^2}{r^3}\,dr.
 \tag{2}
$$

The circular mean has expansion $c+\Delta K(p)r^2+O(r^3)$, since the Euclidean Laplacian at zero is four times the round one. Thus $J$ is continuous in $p,K$ for $C^3$ convergence. At points with zero Laplacian it is simply the integral of the circular mean difference divided by $r^3$.

Let $0<d<1/2$, $L=\log(1/d)$ and $q(z)=K_p(dz)-c$, using $dz$ in the argument to mean dilation. Write $g=\nabla K(p)$ in the chosen orthonormal frame. Uniformly for $K$ in compact smooth families,

$$
\begin{aligned}
 \|q\|_{3/2}&=O(d|g|+d^{4/3}),\\
 \int (Y_1,Y_2)q\,d\sigma&=d g+O(d^2),\\
 d^{-2}\int Y_0 q\,d\sigma
 &=-2\Delta K(p)L-2J_K(p)+O(|\Delta K(p)|)+o(1).
 \tag{3}
\end{aligned}
$$

For the first two estimates use $q=2d\,g\cdot z+O(d^2|z|^2)$ up to radius $1/d$, and boundedness of $q$ on the tail. The linear term is integrable to power $3/2$, the truncated quadratic remainder has $L^{3/2}$ norm $O(d^{4/3})$, and the tail has area $O(d^2)$. The tangential harmonics decay as $1/|z|$ on the tail, and direct integration gives $\int 2z_iY_j\,d\sigma=\delta_{ij}$ for $i,j\in\{1,2\}$. For the radial estimate, changing variable to $r=d|z|$ gives the kernel

$$
 2r(d^2-r^2)/(d^2+r^2)^3
$$

against $\bar K_p(r)-c$. Its integral against $r^2\mathbf1_{r<1}$ is $-2L+O(1)$, by separating at $r=d$ and using $-2/r^3+O(d^2/r^5)$ above $d$. On the subtracted remainder in (2), domination by $2/r^3$ gives the stated uniform limit.

### Small solutions in the dilated coordinates

Suppose $c$ stays in a compact subinterval of $(0,\infty)$. In the coordinates of the dilated sphere put the exponent equal to $-\frac12\log c+v$. The curvature equation becomes

$$
 -c(\Delta+2)v=q+N(v,q),\quad
 N(v,q)=2qv+(c+q)(e^{2v}-1-2v).
 \tag{4}
$$

Write $P$ for the projection onto the three first harmonics, given by integration. The equation after applying $I-P$ has a small solution with $Pv=0$ for all sufficiently small $\|q\|_{3/2}$. Indeed $-c(\Delta+2)$ is invertible on the complementary spaces from $W^{2,3/2}$ to $L^{3/2}$, and $W^{2,3/2}$ embeds into $C^0$. The implicit function theorem gives a continuous branch with $\|v\|_\infty=O(\|q\|_{3/2})$. Define its continuous defect

$$
 D(p,d;K)=\int (Y_0,Y_1,Y_2)(q+N(v,q))\,d\sigma .
$$

A zero gives a genuine solution by (4), elliptic regularity and undoing the conformal change of coordinates. On this branch

$$
 D=\int Yq\,d\sigma+O((d|g|+d^{4/3})^2).
 \tag{5}
$$

### Necessary conditions for escape

**Lemma 1.** Suppose $K_j\to K$ smoothly, $K>0$, and there are solutions $u_j$ with no smoothly convergent subsequence. After passage to a subsequence there exist $p_j\to p$ and $d_j\to0$ such that

$$
\begin{aligned}
 |\nabla K_j(p_j)|&=O(d_j),\\
 \Delta K_j(p_j)&\to0,\\
 \Delta K_j(p_j)\log(1/d_j)+J_K(p)&\to0 .
 \tag{6}
\end{aligned}
$$

**Proof.** If the maxima were bounded above along a subsequence, the equations would bound the Laplacians, and hence the oscillations by elliptic estimates. Integration of the equations gives $\int K_j e^{2u_j}\,d\sigma=1$, bounding the maxima from below. Bootstrapping gives compactness. Thus take $p_j$ maximizing $u_j$, with $u_j(p_j)\to\infty$. Write $c_j=K_j(p_j)$ and $d_j=e^{-u_j(p_j)}/\sqrt{c_j}$. In coordinates centred at $p_j$ set

$$
 U_j(z)=u_j(d_j z)+\log\frac{2d_j}{1+d_j^2|z|^2}.
$$

Then $-\Delta_{\mathbb R^2} U_j=(K_j)_{p_j}(d_j z)e^{2U_j}$, the total mass of the right side is $4\pi$, and $U_j(z)\le U_j(0)=\log(2/\sqrt{c_j})$. On any fixed disk, boundedness of the right side, the upper bound and the value at zero yield local two-sided bounds by subtracting the zero-boundary Poisson solution and applying Harnack to the harmonic remainder subtracted from a constant. Local elliptic compactness and the Chen–Li classification give the unique possible limit

$$
 U(z)=\log\frac{2}{\sqrt{K(p)}(1+|z|^2)}.
$$

Indeed the limiting equation has constant positive coefficient and finite total mass, and the centre and scale of the classified solution are fixed by the maximum and its value. Its mass is exactly $4\pi$.

The exponents $W_j=U_j-\log(2/(1+|z|^2))$ on the dilated round spheres thus converge locally off infinity to $-\frac12\log K(p)$. The convergence is uniform on the sphere. Here are details near infinity. In the inverted chart write the Euclidean exponents as $\widetilde U_j$, so $-\Delta_{\mathbb R^2}\widetilde U_j=f_j$ with $f_j$ the transformed curvature times $e^{2\widetilde U_j}$. For a sufficiently small fixed disk about zero the masses $m_j=\int f_j$ on this disk are less than $\pi/2$ for large $j$, by the full mass of the limiting solution away from infinity. Boundary values are uniformly bounded. Write $\widetilde U_j=h_j+w_j$ with $h_j$ harmonic and $w_j$ the zero-boundary Green potential. The kernel is bounded above by $(2\pi)^{-1}\log(C/|z-y|)$ for some fixed $C$. Jensen's inequality with $f_j/m_j$ gives

$$
 e^{4w_j(z)}\le
 \frac1{m_j}\int \left(\frac{C}{|z-y|}\right)^{2m_j/\pi} f_j(y)\,dy .
$$

The right side has bounded integral since the exponent is less than one. Thus $f_j$ is bounded in $L^2$, and $w_j$ in $W^{2,2}$. Compactness in $C^0$ on a smaller disk and the known limit off its centre give the assertion.

Write $v_j=W_j+\frac12\log c_j$, so $\|v_j\|_\infty\to0$, $v_j(0)=0$ and $\nabla v_j(0)=0$. We need a rate, because these normalized solutions need not have zero first harmonic projection. Suppress $j$ and put $a=d|g|+d^{4/3}$, $b=\|v\|_\infty$. Equation (4) gives

$$
 \|(I-P)v\|_{W^{2,3/2}}\le C(a+b^2).
$$

In the unit coordinate disk, $q$ has sup norm $O(a)$ and $P(q+N)=0$ by the equation. Thus the right side for $(\Delta+2)(I-P)v$ is bounded there by $C(a+b^2)$. Interior elliptic estimates bound the value and gradient of $(I-P)v$ at zero by this same order. Since $v$ and its gradient vanish there and the value and gradient determine a first harmonic, $\|Pv\|_\infty=O(a+b^2)$. Absorb $b^2$ to get $b=O(a)$.

We can now use (5) with zero left side for this sequence as well. Tangentially, (3) gives $|g|=O(d)$ since $g$ is bounded. The error in (5) is then $O(d^{8/3})=o(d^2)$. The radial estimate first gives $\Delta K_j(p_j)=O(1/\log(1/d_j))$ and then the last limit of (6). $\square$

In particular escape at $p$ is impossible if $J_K(p)\ne0$ and along the sequence

$$
 |\Delta K_j(p_j)|\le C|\nabla K_j(p_j)|^{1/2}.
 \tag{7}
$$
