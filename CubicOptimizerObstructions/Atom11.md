# Endpoint atoms in scalar noise games

Let $I=1/K$, where $K$ is the real Grothendieck constant. We use the graded Gaussian formulation of [Heilman, Jones and Malavolta, Theorem 2.2 and Lemmas 3.3–3.5](https://arxiv.org/pdf/2610.10477). Inputs are independent standard Gaussians, each of positive integer grade $r_a$. The projection $\Pi_j$ selects Hermite products of weighted degree $j$. Reversal negates the odd-grade inputs. An odd sign changes sign under reversal. On odd functions write $T_t=\sum_{j\ {\rm odd}}t^j\Pi_j$. A profile $q$ defines $Q=\sum_{j\ {\rm odd}}q_j\Pi_j$ and has value $v(q)=\sup_{f,g}\langle f,Qg\rangle$ over odd signs in arbitrarily many graded inputs, including countably many. The minimum under $q_1=1$, $|q_j|\le1$ is $I$.

**Theorem.** Suppose $q_1=1$ and for all odd $j$
$$
 q_j=\lambda+\int_{(-1,1)}t^j\,d\nu(t)+a_j,
 \qquad \lambda\ne0,\quad \sum_{j\ {\rm odd}} j^2|a_j|^2<\infty ,
$$
where $\nu$ is any finite real signed Borel measure. Then $v(q)>I$. No decay rate of the interior moments is needed. In particular a minimizing profile given by a signed measure on $[-1,1]$ must have equal masses at the two endpoints. Only the difference of these masses contributes on odd degrees.

This extends the continuity argument in *A two-dimensional obstruction at every scale of an optimal Hermite multiplier*. We recall the needed sphere argument below.

## 1. Continuity on the random sphere

For $x\in S^2$ use inputs $X_a(x)=\langle G_a,x^{\otimes r_a}\rangle$ from independent standard Gaussian tensors on the full tensor powers of $\mathbb R^3$. They are standard normal at each point with corresponding correlations $(x\cdot y)^{r_a}$. For every bounded odd $h$ we claim that
$$
 \big((Q-\lambda\,\mathrm{Id})h\big)(X(x))
$$
has a continuous representative on $S^2$ almost surely, meaning equality at almost every spherical point.

For $h_j=\Pi_j h$, the pulled back field has a spherical polynomial representative of degree at most $j$. Indeed this holds for finite Hermite sums by substitution and passes to the limit by approximation in mean square over tensors and uniform spherical probability. The sphere polynomial subspace is finite dimensional. A polynomial of degree at most $j$ has supremum norm at most $(j+1)$ times its spherical $L^2$ norm, by the sum of squares of an orthonormal basis, constant by rotational invariance and equal to the dimension $(j+1)^2$. Hence the expected supremum norm of a grade is at most $(j+1)\|h_j\|_2$. The correction series converges absolutely in supremum norm almost surely by Cauchy–Schwarz. The same holds simultaneously for the noise series on compact subintervals of $(-1,1)$, giving joint continuity there.

For each real $t$ in the open interval the field of $T_th$ is almost everywhere bounded by $\|h\|_\infty$, by conditional expectation with coordinate correlations $t^{r_a}$. By continuity this bound holds everywhere on the sphere simultaneously for rational parameters, almost surely, hence for every interior parameter. The integral of these continuous fields is continuous by dominated convergence against $|\nu|$. It represents the required noise integral by Fubini, or by integration in $L^2$. This use of the uniform contraction bound avoids any weighted integrability hypothesis at the endpoints.

## 2. Why continuity gives a contradiction

There exists a mixture of graded sign pairs with averaged correlation $\mathbb E_\mu\langle f,T_tg\rangle=It$ by the cited representation. Therefore the averaged score is $I$ by coefficient comparison, using absolute summability from Parseval and Cauchy–Schwarz. Suppose $v(q)=I$.

Almost every pair achieves $I$ against $Q$. Thus almost surely $fQg=|Qg|$ and $gQf=|Qf|$, by replacing each sign in turn by a best response.

For $x\in S^2$ put $X_a(x)=\langle G_a,x^{\otimes r_a}\rangle$, with $r_a$ the input grade and $G_a$ independent standard Gaussian tensors on the full tensor powers of $\mathbb R^3$. Each marginal is standard Gaussian and the coordinate correlations between $x,y$ are $(x\cdot y)^{r_a}$. Evaluate the signs and fields on this sphere, using upper case $F,G$ for the signs. By symmetry in the sign of $Q$ in the argument below, put $\sigma=\operatorname{sign}\lambda$, $b=|\lambda|$ and use the oriented pair $f,\sigma g$ and oriented operator $\sigma Q$. Thus $G$ denotes the oriented second sign, and define
$$
 A=(\sigma Q)(\sigma g)=Qg,\qquad B=(\sigma Q)f,\qquad
 U=A-bG,\qquad W=B-bF
$$
on the sphere, with evaluation at $X(x)$ understood. The sign inequalities are $FA=|A|$, $GB=|B|$. All four fields are odd almost everywhere. We use uniform probability on $S^2$, and expectations over the mixture and the tensors. Measurable versions suffice by Fubini.

For fixed $x,y$ at distance $s$ in radians, the coefficient identity gives
$$
 \mathbb E[(|A(x)|+|A(y)|)\mathbf1_{\{F(x)\ne F(y)\}}]
 = I(1-\cos s). \tag{1}
$$
Indeed the contribution at $x$ is half the expectation of $(F(x)-F(y))A(x)$, and the cross term averages to $I\cos s$ since only degree one remains and $q_1=1$.

## 3. A compulsory oscillation on some cap

Let $D_r(Z)$ be the supremum over caps of geodesic radius $r$ of the root mean square deviation of $Z$ from its cap mean. For $0<r\le1/2$ we claim
$$
 \mathbb E[D_r(U)^2+D_r(W)^2]\ge c_b>0. \tag{2}
$$
These suprema are measurable by continuity of the integrals in the cap center. For each realization, the two cap means of $F$ and $U-W$ form an odd continuous map from $S^2$ to $\mathbb R^2$. By Borsuk–Ulam they vanish together on some cap $C$. This special case also follows by normalizing a putative nonvanishing map to the circle. Its restriction to the equator would have odd winding by antipodality and zero winding by extension to the hemisphere.

Fix a positive integer $m$ to be chosen depending only on $b$. Call a point in $C$ good if both residuals differ from their respective cap means by less than $b/4$. If $D_r(U)^2+D_r(W)^2\le\eta b^2/16$, the bad fraction is at most $\eta$. At a good point $F=G$ almost everywhere. In fact $F=-G$ would force $F U\ge b$ and $G W\ge b$, hence $|U-W|\ge2b$. Two good points $x',y'$ with opposite $F$ therefore satisfy
$$
 |A(x')|+|A(y')|\ge |A(x')-A(y')|\ge 3b/2 .
$$

Take two independent uniform points $x,y$ of $C$ and divide their shorter great circle arc into $m$ equal pieces with vertices $z_i$. All vertices lie in the cap by geodesic convexity. At any fixed fraction $s$ of the arc the resulting point has density at most four relative to uniform cap probability. For $s\ge1/2$ fix $x$ and map the other point radially toward $x$ by factor $s$. Its area Jacobian at distance $t$ is $s\sin(st)/\sin t\ge s^2$. For $s<1/2$ exchange the endpoints. Since $F$ is balanced on $C$, the endpoints have opposite signs with probability $1/2$. Taking $\eta=1/(16(m+1))$ ensures probability at least $1/4$ that they are opposite and all vertices are good. Thus the expected sum along the arc of the nonnegative cost on the left of (1), before averaging over fields, is at least $3b/8$.

To handle the dependence of $C$ on the fields, instead sample $x$ uniformly on the sphere and $y$ uniformly in the cap of radius $2r$ around $x$. Write $a_r=(1-\cos r)/2$ for the cap probability. The joint law dominates the independent uniform law on $C\times C$ times $a_r^2/a_{2r}\ge r^2/32$. The inequality uses $a_{2r}\le4a_r$ and $a_r\ge r^2/8$. This comparison is pointwise for each realization and requires no measurable choice of a center. Averaging the resulting lower bound over fields, and using (1) on the other hand, gives
$$
 \frac{3br^2}{256}\,
 \mathbb P\{D_r(U)^2+D_r(W)^2\le\eta b^2/16\}
 \le m I(2r/m)^2/2 .
$$
Choose $m>1024/b$ using $I\le1$. The probability is less than $1/2$, proving (2).

However Section 1 of this note gives simultaneous continuous representatives of $U,W$ almost surely. Uniform continuity implies $D_r(U),D_r(W)\to0$ almost surely. For fixed $m$ the small-oscillation event in the last display must have probability tending to one. This contradicts its upper bound, proving the theorem.

The conclusion leaves open real noise mixtures with zero effective endpoint mass and more general profiles that have no such representation.
