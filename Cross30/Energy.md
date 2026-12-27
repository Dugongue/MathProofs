# Analytic completeness for nonzero stable equilibria of energy-preserving quadratic systems

**Theorem.** In some fixed finite dimension the following problem on integer homogeneous quadratic vector fields $Q$ satisfying
$$
 y\cdot Q(y)=0
$$
is lightface $\Sigma^1_1$-complete. Does there exist any nonzero Lyapunov stable equilibrium? Equivalently, is there a stable equilibrium on the unit sphere? The stability test allows all ambient perturbations. Every orbit is complete in both directions and conserves Euclidean norm. The origin is always stable.

We prove an exact transfer for polynomial vector fields tangent to spheres. The transfer controls both the dynamics normal to the embedded sphere and **all** equilibrium candidates in the new space. For related embeddings see [Torres de Lizaur](https://arxiv.org/abs/2104.00647) and [Tao](https://arxiv.org/abs/1707.07807). Existence of an invariant copy alone would not imply this result.

## 1. Preparing the source on a sphere

Use the inhomogeneous quadratic systems in [Existence, Theorem 1](Existence.md), for which existence of a stable equilibrium is analytically complete. This input uses [Escape](Escape.md) and the elementary graph extension of [Resonance](Resonance.md). Append a variable $\dot v=-v$. This preserves exactly the equilibria and their stability, with $v=0$. In particular there is a trajectory line through any original equilibrium that descends from arbitrarily large $|v|$ to zero in forward time.

Compactify by inverse stereographic projection to a unit sphere. Writing $z$ for all old variables, take the first coordinates $2z/(1+|z|^2)$ and last coordinate $(|z|^2-1)/(1+|z|^2)$. The induced field is rational in sphere coordinates $x$, with denominators powers of $1-x_{\rm last}$ by the inverse formula. Multiply by a sufficiently high power of that factor to obtain a polynomial field $V$ vanishing at the north pole. Degree is bounded independently of the input coefficients. Off that pole the positive speed change preserves stability by local compactness. The pole is unstable by the appended contracting coordinate, since each finite segment from a large start to $|v|=1$ survives the time change. Thus no stable point has been added.

Write $A(x)=V(x)x^\top-xV(x)^\top$, so $V(x)=A(x)x$ on the sphere. We first give the transfer for any such rational polynomial skew matrix.

## 2. The lift

Take $m\ge2$ at least the degree of $A$, and put $k=m-1$. Use two scalars $h,z$, a vector $x$, and full tensor powers $Y_j$ of orders $2\le j\le m$ of the same vector space, with $Y_1=x$. Write $C_j$ for contraction of $Y_j$ against $Y_{j-1}$ in the last $j-1$ indices, so $x\cdot C_j=\langle x\otimes Y_{j-1},Y_j\rangle$. Lift $A$ to a linear skew matrix $B$ in these variables by replacing constant terms by multiples of $h$ and monomials by their tensor coordinates. Multiply this lift by a small positive rational speed $\delta$. Denote its infinitesimal action summed over the $j$ slots by $B_j$. It is skew. With a small positive rational $\epsilon$, use
$$
\begin{aligned}
 \dot x&=Bx-zx+\epsilon^2(khx-\textstyle\sum_{j=2}^m C_j),\\
 \dot Y_j&=B_jY_j+x\otimes Y_{j-1}-hY_j,\\
 \dot h&=zh+z^2+\epsilon^2(\textstyle\sum_{j=2}^m|Y_j|^2-k|x|^2),\\
 \dot z&=|x|^2-h^2-hz .
\end{aligned}
$$
Termwise cancellation gives the conserved energy
$$
 h^2+z^2+|x|^2+\epsilon^2\sum_{j=2}^m|Y_j|^2 .
$$
Thus use $\epsilon Y_j$ for the final Euclidean coordinates. The equations are homogeneous quadratic. There is an invariant copy
$$
 h=1,\quad z=0,\quad |x|=1,\quad Y_j=x^{\otimes j}
$$
of the prescribed spherical dynamics at speed $\delta$. All its positive dilates are invariant as well.

## 3. Normal estimates

Work at energy $2+k\epsilon^2$. Near the copy put $v=x/|x|$, $l=|x|-1$, and $D_j=Y_j-v^{\otimes j}$. The variables $w=(l,z,(D_j))$ are normal coordinates since energy determines $h$ by the positive square root. These formulas are smooth even at $\epsilon=0$. At $\epsilon=\delta=0$ the linearization in $w$ has first equations
$$
 l'=-z,\qquad z'=4l-z
$$
since $dh=-dl$. The rest are block lower triangular with diagonal $-I$ and forcing from earlier coordinates, since $v'=0$ at these parameter values. Let $M(v)$ be this stable matrix. The smooth positive definite solution $P(v)$ of $M^\top P+PM=-I$ exists by the convergent integral of $\exp(tM^\top)\exp(tM)$ and depends smoothly on $v$ by linear inversion.

By compactness $w^\top P(v)w$ has derivative at most $-|w|^2/2$ throughout a fixed small tube for sufficiently small parameters, since $w=0$ is invariant, the normal derivative varies continuously and $v'$ is uniformly small. A sufficiently small sublevel is forward invariant with $|w(t)|\le C e^{-\lambda t}|w(0)|$ for fixed $\lambda>0$.

Also $v'=\delta V(v)+O(|w|)$. The sphere flow $\phi_t$ of $\delta V$ has derivative at most $e^{J|t|}$ where we may make $J<\lambda/2$. For $s\ge t$ the curve $\phi_{t-s}(v(s))$ has speed at most $Ce^{J(s-t)-\lambda s}|w(0)|$. Its limit is therefore within $C' e^{-\lambda t}|w(0)|$ of $v(t)$ and follows a true sphere orbit by the flow law. This proves stability transfer, with the converse from invariance. Stability on one energy sphere is equivalent to ambient stability there by homogeneous scaling.

Normalize $A$ first by a positive rational coefficient bound so all inputs belong to one compact coefficient box with fixed dimension and degree. All tube and parameter choices can therefore be common constants independent of the instance.

## 4. Exhausting the equilibria

At $h=0$ stationarity forces $x=0$ by the last equation and then $z=0,Y_j=0$ by the $h$ equation. Negative $h$ is treated by antipodal time reversal. Normalize positive $h$ to one by dilation. Then $z=|x|^2-1$. At $x=0$ all $Y_j=0$ by skewness. Here the $x$ block has positive real part $1+\epsilon^2 k$, while the $Y_j$ blocks have real part $-1$. Thus this equilibrium and its antipode are unstable.

For $x\ne0$, stationarity and skewness give $|Y_j|\le|x|^j$ by induction and
$$
 z|x|^2=\epsilon^2(k|x|^2-\sum |Y_j|^2).
$$
If $|x|<1$ the right side is nonnegative, impossible. Thus $0\le z\le k\epsilon^2$. All candidates stay bounded as both parameters tend to zero. Every limit satisfies $|x|=1,z=0,Y_j=x^{\otimes j}$ by the equations. Uniformly for sufficiently small parameters, all candidates after dilation to the energy of Section 3 therefore lie in its tube. Strict normal decay forces membership in the copy. Its normal linearization has eigenvalues of strictly negative real part by the same Lyapunov inequality. The antipode has an expanding eigenvalue and is unstable.

By Sections 1–3 there is now a stable nonzero equilibrium precisely for affirmative source instances. Clear denominators by a common positive integer speed change in Euclidean coordinates. This proves hardness. Membership follows by quantifying a real unit vector and applying the arithmetical escape test in [Escape, §1](Escape.md) relative to its Cauchy name.

For each resulting system [Tao's embedding theorem](https://arxiv.org/abs/1707.07807) gives a compact Riemannian manifold and a finite-dimensional invariant linear family of incompressible Euler velocities carrying the same dynamics. Hence the stability equivalence also holds **relative to that family** with any norm on it. No assertion about arbitrary perturbations of the fluid or an effective presentation of the manifold is needed.

## 5. Rational witnesses

**Corollary.** In the same class, existence of a nonzero stable equilibrium with rational coordinates is $\Sigma^0_4$-complete. Here the vector need not have unit length.

Stability at a rational equilibrium is $\Pi^0_3$ by the escape test (for each precision some radius works, with violation enumerable). Quantify over rational vectors for the upper bound. Conversely take an arbitrary predicate
$$
 \exists n\ \forall j\ \exists k\ \forall l\ R(i,n,j,k,l)
$$
with recursive matrix. On the line in [Existence, §3](Existence.md) prescribe exactly the points
$x_n=1/3+1/(3(n+1))$ satisfying the inner three quantifiers. This is a uniform intersection of open sets effectively enumerable in the halting oracle. First intersect shrinking open neighborhoods of the closed sequence including its limit (the tail lies within an effectively shrinking interval), and exclude the limit. For each $j$ take the union of disjoint rational isolating intervals around those $x_n$ passing $\exists k\ \forall l\ R(i,n,j,k,l)$, enumerable in that oracle. Thus [Escape, §§1 and 5](Escape.md) supplies the line code, and the guards and equilibrium removal in Existence apply unchanged.

All surviving line points are rational. Their added coordinates in the inhomogeneous lift vanish. Stereographic coordinates are rational there, and the section $h=1$ uses only tensor powers and rational rescalings. Thus each witness gives a nonzero rational stable vector. Conversely even a real nonzero stable vector forces a surviving line point by Section 4. This proves the reduction.

