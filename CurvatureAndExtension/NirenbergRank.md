# The Nirenberg curvature image is complete at the second additive Borel level

## 1. Statement

Let $g_0$ be the unit round metric on $S^2$, let $\Delta=\operatorname{div}\nabla$, and give $C^\infty(S^2,\mathbb R)$ its usual smooth topology. The Nirenberg curvature image is

$$
 \mathcal R=\{K: \ 1-\Delta u=Ke^{2u}
             \text{ for some }u\in C^\infty(S^2,\mathbb R)\}.
$$

This is the set of Gaussian curvatures of $e^{2u}g_0$ in the given coordinates. Put $x$ equal to height on the sphere and set

$$
 K_0=2+x^3-\tfrac12 x^4.
$$

**Theorem.** The set $\mathcal R$ is $F_\sigma$-complete under continuous reductions. More precisely, in every smooth neighbourhood of $K_0$ there is a family of strictly positive smooth curvatures $K_b$ parametrized homeomorphically by the Cantor space $\{0,1\}^{\mathbb N}$, with

$$
 K_b\in\mathcal R\quad\Longleftrightarrow\quad
 b\text{ has only finitely many ones}.
 \tag{1}
$$

Identifying $b$ with its point in the ternary Cantor set, the family can be extended to a jointly smooth positive function on $[0,1]\times S^2$, still taking values in the prescribed neighbourhood.

Here $F_\sigma$ means a countable union of closed sets. Completeness means that every $F_\sigma$ subset of Cantor space is the inverse image under a continuous map. In particular $\mathcal R$ is **not** a countable intersection of open sets, even locally around $K_0$ inside the strictly positive functions.

[Zhang and Yang, Theorem 1.1](https://hexagonmath.org/pdf/2612.02305v1) give an explicit spherical moment characterization of the form $\exists m\,\forall n,\ P_{m,n}(K)\ge0$. The theorem here shows that its Borel level is sharp. No equivalent test of the form $\forall m\,\exists n,\ Q_{m,n}(K)>0$ with continuous real tests can work on the indicated neighbourhoods. The result concerns the topological complexity of the curvature image. It gives no computational hardness statement about rationally encoded inputs and no finite geometric test for all smooth data.

For background on the Nirenberg problem, [ProofAtlas](https://www.proofatlas.ai/open-problems/) number 236 in the December 17 list, see [Anderson](https://www.math.stonybrook.edu/~anderson/nirenbfinal.pdf) on properness and degree and [Struwe](https://link.springer.com/article/10.1007/s00032-022-00370-1) on bubbling. The analysis below uses standard elliptic theory and the [Chen–Li classification](https://doi.org/10.1215/S0012-7094-91-06325-8). We give the estimates for the concentrating solutions because uniformity at a curve of flat critical points is important here.

### Strategy

The initial curvature $K_0$ is obstructed by the Kazdan–Warner identity, yet has a whole equator where both gradient and Laplacian vanish. Inside a small unused longitude interval we insert a perturbation depending on one parameter. One endpoint still has no solution. At the other, an explicit three-dimensional sign test gives a concentrating solution. For each fixed perturbation size, solutions along this arc are compact. Consequently the first transition to existence occurs at a realizable curvature approached by nonrealizable ones. Unused equatorial arcs let us repeat the construction arbitrarily often.

## 2. First harmonic estimates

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

## 3. Necessary conditions for escape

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

## 4. An arc with a change of solvability

The identity $\int\langle\nabla K,\nabla x\rangle e^{2u}\,d\sigma=0$ for a realization is the Kazdan–Warner obstruction. To see it, integrate by parts and substitute the equation to obtain twice the integral of $(1-\Delta u)(x-\langle\nabla u,\nabla x\rangle)$. The linear terms cancel since $\Delta x=-2x$. The remaining quadratic integral vanishes by integrating $\Delta u$ by parts and using $\nabla^2 x=-xg_0$. For $K_0$, the integrand before weighting is $x^2(3-2x)(1-x^2)$, so $K_0\notin\mathcal R$.

At every point of the equator, (2) for $K_0$ is strictly negative. The cubic term has zero circular mean by reflection and the quartic contributes negatively. Fix a smooth open neighbourhood $\mathcal U$ of $K_0$ in which all functions are positive and

$$
 J_K(p)<-j_0<0\qquad (|x(p)|\le\delta)
 \tag{8}
$$

for some $j_0,\delta>0$ with $\delta<1/4$. This is possible by continuity and compactness.

Use height and longitude coordinates $(x,y)$ in this strip. The metric and Laplacian are

$$
 \frac{dx^2}{1-x^2}+(1-x^2)dy^2,\qquad
 \Delta F=\partial_x((1-x^2)F_x)+(1-x^2)^{-1}F_{yy}.
$$

Choose infinitely many disjoint longitude intervals with disjoint closures. Each interval will be used at most once in any finite construction, and we use its centred longitude $y$, taking the interval to be $(-5r,5r)$ for its own $r>0$.

Take smooth cutoffs as follows.

* $\chi$ is one on $|x|\le\delta/3$ and supported on $|x|<2\delta/3$.
* $f=y^2/2$ on $|y|\le2r$, and $f$ vanishes on $|y|\ge3r$.
* $h$ takes values in $[0,1]$, equals one on $|y|\le r/2$ and vanishes on $|y|\ge r$.
* $g$ is nonnegative, strictly positive on $3r/2<|y|<4r$ and zero elsewhere.

Given a function $K$ already equal to $K_0$ on this interval, put

$$
 K_{\epsilon,s}
 = K + \epsilon\chi(x)\big(f(y)+xg(y)+s\epsilon xh(y)\big),
 \qquad -1/100\le s\le1 .
 \tag{9}
$$

The increment is extended by zero off the patch. We call a finite modification a function obtained from $K_0$ by finitely many such changes in distinct intervals, remaining in $\mathcal U$. At each step take $\epsilon>0$ sufficiently small for the local estimates below. The unmodified function is included.

### Critical points and uniform estimates

We record three properties of (9).

1. For fixed small $\epsilon$, jointly over $s$, near every point where both the gradient and Laplacian vanish, the estimate $|\Delta K_{\epsilon,s}|\le C|\nabla K_{\epsilon,s}|^{1/2}$ holds in a spatial and parameter neighbourhood. Every such point is in the strip of (8).
2. For $s=1$ the same estimate holds uniformly near the equator in the new interval as $\epsilon\downarrow0$.
3. For $s=-1/100$ the patch contains a small rectangle where the two orthonormal gradient components have opposite signs on their corresponding opposite faces and the Laplacian is between $\epsilon/2$ and $2\epsilon$.

Here is the verification. In the transition region of $\chi$, $K_0'(x)=x^2(3-2x)$ is bounded below away from zero, so no critical point appears for small $\epsilon$. Off the patches the poles have nonzero Laplacian, and near the equator the original derivative controls $x^2$, while the Laplacian is $O(|x|)$.

Where $\chi=1$, write $F=K_{\epsilon,s}$. Then

$$
 F_x=x^2(3-2x)+\epsilon g+s\epsilon^2 h,\qquad
 F_y=\epsilon(f'+xg'+s\epsilon x h').
 \tag{10}
$$

On $|y|\ge3r$ the estimate follows uniformly from $F_x\ge 2x^2$ and $\Delta F=O(|x|)$, including at $g=0$. On $r/2\le |y|\le3r$ there are no critical points for small $\epsilon$. Otherwise along a sequence $\epsilon\to0$ one has $x\to0$, $g\to0$ and $f'\to0$, impossible on that compact band. For $s=1$ one even has $|\nabla F|\ge c_1(x^2+\epsilon^2)$ throughout $|y|\le3r$ for some $c_1>0$. Indeed $F_x\ge 2x^2$, and a sequence with gradient $o(\epsilon^2)$ would force $x\to0$, $g,h,f'\to0$, which have no common zero there. Since $|\Delta F|\le C(|x|+\epsilon)$ this proves the uniform estimate.

Finally on $|y|\le r/2$, the critical equations are $y=0$ and $x^2(3-2x)=-s\epsilon^2$. All such roots satisfy $|x|<0.07\epsilon$ for small $\epsilon$. At these points,

$$
 \Delta F=6x+\epsilon+O(\epsilon^2)>\epsilon/2.
$$

Thus none is a critical point with zero Laplacian for fixed $\epsilon$, even across the change in the number of critical points. This proves property 1 since older patches are fixed. For property 3 use the rectangle

$$
 0.04\epsilon\le x\le0.08\epsilon,\qquad |y|\le0.04\epsilon .
 \tag{11}
$$

Equation (10) gives the two signs with magnitudes at least a fixed positive multiple of $\epsilon^2$ on each face, and the same Laplacian expansion holds throughout the rectangle. The two frame vectors are $\sqrt{1-x^2}\partial_x$ and $(1-x^2)^{-1/2}\partial_y$.

### Changing solvability

**Lemma 2.** Let $K$ be a nonrealizable finite modification. In every smooth neighbourhood of $K$ there is a realizable finite modification which is a limit of nonrealizable finite modifications.

**Proof.** Use any unused interval. As $\epsilon\downarrow0$, the functions (9) converge smoothly to $K$ uniformly in $s$.

At $s=1$ and sufficiently small $\epsilon$ there is no solution. Otherwise take solutions along $\epsilon_j\to0$. A convergent subsequence would realize $K$. For an escaping subsequence the limiting point in Lemma 1 has zero gradient and Laplacian. Properties 1 and 2 on the old and new patches and the unmodified estimates give (7). Condition (8) contradicts (6).

At $s=-1/100$ and sufficiently small $\epsilon$ there is a solution. Apply the defect test (5) to the centres in (11) with

$$
 L=\ell/\epsilon,\qquad d=\exp(-\ell/\epsilon),
 \qquad \ell_-\le\ell\le\ell_+
$$

for fixed positive endpoints to be chosen. On the rectangle $|\nabla F|=O(\epsilon^2)$. By (3) and (5), the last two components of $D/d$ have the signs from (11) on the respective faces, since $d=o(\epsilon^2)$ uniformly. Also

$$
 d^{-2}D_0=-2(\ell\,\Delta F/\epsilon+J_F(p))+o(1)
$$

uniformly on the whole box. The error estimate here uses $\Delta F=O(\epsilon)$ and $d^{-2}(d|\nabla F|+d^{4/3})^2=o(1)$. The quantity $J_F(p)$ is bounded and at most $-j_0$. Choose $\ell_-$ with $2\ell_-<j_0$ and $\ell_+$ with $\ell_+/2>\sup |J_F(p)|+1$, using the family for small $\epsilon$. The first component has opposite signs on those faces. By the Poincaré–Miranda theorem the three continuous components have a common zero. The defect construction then gives a smooth realization.

Fix one such $\epsilon$. The set of $s$ with solutions is closed in the parameter interval. For a converging sequence $s_i$, escaping solutions are impossible by Lemma 1, property 1 and (8), so a converging subsequence gives a solution at the limit. The set is nonempty and misses $1$. At its largest point we have the required realizable finite modification, approached from the right by nonrealizable ones. $\square$

## 5. The Cantor family and completeness

For each positive integer $m$ let $F_m$ be the set of curvatures having a solution with $\|u\|_\infty\le m$. This set is closed in the smooth topology by the equation, elliptic estimates and bootstrapping. Clearly $\mathcal R=\bigcup_m F_m$. Work in a convex open neighbourhood of $K_0$ inside $\mathcal U$ and the given neighbourhood, and fix a complete metric inducing the smooth topology.

For each finite binary word $w$ we will choose a realizable finite modification $A_w$ which is a limit of nonrealizable finite modifications, and an open neighbourhood $V_w$ containing $A_w$. Start with Lemma 2 applied to $K_0$ to get $A_\varnothing$, and choose $V_\varnothing$ with closure contained in our convex open set. At a word of length $n$ proceed as follows.

* Put $A_{w0}=A_w$.
* Take a nonrealizable finite modification close to $A_w$, then apply Lemma 2 arbitrarily close to that modification, staying outside $F_{n+1}$ and inside $V_w$. This gives $A_{w1}$ of the required type, distinct from $A_w$. Require also
$$
 \|A_{w1}-A_w\|_{C^n}<2^{-(n+1)^2}.
$$
* Choose $V_{w0},V_{w1}$ with disjoint closures inside $V_w$, both of diameter at most $2^{-n-1}$, with $\overline V_{w1}$ disjoint from $F_{n+1}$.

The nested closures along each infinite word give a unique $K_b$, and the map is continuous and injective. Compactness of Cantor space makes this a homeomorphism onto its image. A tail of zeros produces exactly the realization at a finite node. Infinitely many ones exclude membership in $F_m$ for arbitrarily large $m$, hence for all $m$ by monotonicity. This proves (1).

For the smooth extension, identify the bits with ternary digits $0,2$. If two Cantor points first differ at position $n+1$, their distance is at least $3^{-n-1}$ while the difference of their curvatures in any fixed $C^k$ norm for $n\ge k$ is bounded by $2\sum_{i\ge n}2^{-(i+1)^2}$. Thus for every $k,m$ these differences are $o(|t-t'|^m)$ as the points approach each other. On a complementary interval $(a,b)$ interpolate the endpoint functions using a fixed smooth scalar step on $[0,1]$, rescaled to the interval, taking values in $[0,1]$ and constant near each endpoint. The interpolants stay in the convex open set. Their derivatives of any positive parameter order $l$ in the $C^k$ norm are bounded by $C_l (b-a)^{-l}\|K_b-K_a\|_{C^k}$, tending to zero faster than every power of the gap length. These derivatives extend by zero to the Cantor set. To see differentiability there at each successive order, compare with the nearer endpoint of a gap and use the next derivative bound on the interval to that endpoint. This distance is at most the distance to the Cantor point under consideration, and between Cantor points all the required differences are flat. This proves smoothness in all the spatial norms, hence joint smoothness.

Finally let $B=\bigcup_m B_m$ be any increasing union of closed subsets of Cantor space, indexed from one. At step $n\ge1$ for an input $b$, let $l_n$ be the first $m\le n$ such that $B_m$ meets the cylinder with the first $n$ bits of $b$, or $n+1$ if none exists. The sequence is nondecreasing, and is bounded exactly when $b\in B$, by closedness. Output a one at position $n$ when $l_{n+1}>l_n$, and a zero otherwise. This map is continuous and reduces $B$ to the finite-ones condition. Composing with (1) proves completeness. The finite-ones set is countable and dense, so cannot be a countable intersection of open sets by the Baire category theorem. The same obstruction therefore holds for the local curvature image. $\square$
