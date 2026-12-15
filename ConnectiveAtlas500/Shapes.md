# A polygon criterion for independent planar passage shapes

A compact convex set can be tested against explicit finite families of rational polygons at increasing scales. The condition below uses only its support function, integer lists and minima and averages on finite graphs. There is no unknown probability law in the test. The criterion is countable and provides neither a finite decision procedure nor a classification by smoothness or curvature.

## 1. Finite families

Use the square lattice with unoriented nearest-neighbor edges. Fix integers $k\ge3$ and $n\ge1$, and put $s=2kn$. Take all nondecreasing lists $a=(a_1,\ldots,a_s)$ with entries in
$$
 \left\{0,\frac1{kn},\frac2{kn},\ldots,n\right\}
$$
satisfying the two rational inequalities
$$
 \#\{i:a_i<1/k\}\le (k-2)n,\qquad
 \sum_{i_1,i_2,i_3,i_4=1}^s \min(a_{i_1},a_{i_2},a_{i_3},a_{i_4})^2
 \le k s^4 .
$$
The constant list of ones qualifies.

In the induced lattice graph on $[-n^2-2,n^2+2]^2$ write $E_n$ for its edges. Color each edge by an index between $1$ and $s$. For a coloring $c$ and a vertex $x$, let $D_c(x)$ be the minimum of $\sum_{e\in\gamma}a_{c(e)}$ over simple paths $\gamma$ from $0$ to $x$ in this graph. For
$$
 V_n=\{v\in\mathbb Z^2:0<\|v\|_\infty\le n\}
$$
form the positive rational numbers
$$
 U_{n,a}(v)=\min_{1\le m\le n}\frac{\sum_c D_c(mv)}{m s^{\#E_n}}.
$$
The sum ranges over all colorings. A constant coloring by a positive entry gives a strictly positive summand for each endpoint. Put
$$
 P_{n,a}=\operatorname{conv}\{v/U_{n,a}(v):v\in V_n\},\qquad
 \mathcal P_{k,n}=\{P_{n,a}:a\text{ qualifies}\}.
$$
Each polygon has all square symmetries, by relabeling the graph. Its interior contains the origin, since the axial directions occur.

For a nonempty compact convex set $B\subset\mathbb R^2$, let $h_B(w)=\max_{x\in B}w\cdot x$. Define
$$
 d_{k,n}(B)=\min_a\max_{w\in V_n}
 \frac{1}{\|w\|_1}
 \left|h_B(w)-\max_{v\in V_n}\frac{w\cdot v}{U_{n,a}(v)}\right|.
$$
All data other than the finitely many support values of $B$ are rational. Equivalently the condition $d_{k,n}(B)\le\epsilon$ for rational $\epsilon$ is a finite union of rational boxes in the support coordinates.

**Theorem.** Consider independent identically distributed nonnegative finite edge times on $\mathbb Z^2$, with probability of zero less than $1/2$ and finite second moment of the minimum of four independent times. Then $B$ is a deterministic limit shape for such a law exactly when
$$
 \boxed{\quad\text{For some integer }k\ge3,\qquad
      \lim_{n\to\infty}d_{k,n}(B)=0.\quad}
$$
For each fixed $k$ this limit always exists, and may equivalently be tested by requiring that for every integer $j\ge1$ some $n\ge j$ satisfies $d_{k,n}(B)\le1/j$.

More precisely, the finite polygon families converge in Hausdorff distance on the space of compact convex bodies to nested compact path-connected families $\mathcal S_k$. The realizable set is their union. The limit of $d_{k,n}(B)$ is the distance from $B$ to $\mathcal S_k$, using the Hausdorff metric induced by the ambient maximum norm.

## 2. Compact classes of laws

For a probability law $\nu$ on $[0,\infty)$ write
$$
 M(\nu)=\mathbb E\min(\tau_1,\tau_2,\tau_3,\tau_4)^2,
 \qquad
 \mathcal K_k=\{\nu:M(\nu)\le k,\ \nu([0,1/k))\le1/2-1/k\},
$$
where the four variables are independent with law $\nu$. These classes increase and exhaust the admissible laws. For exhaustion use continuity of measure from above at the singleton zero. The classes are weakly closed by lower semicontinuity of mass on an open subset of $[0,\infty)$ and of the nonnegative continuous integrand in the product measure. They are tight since
$$
 t^2\nu((t,\infty))^4\le M(\nu).
$$
Hence they are compact. They are convex as well, since the tail integral
$$
 M(\nu)=\int_0^\infty 2t\,\nu((t,\infty))^4\,dt
$$
is convex under mixtures.

We use two established inputs for this model.

* The shape and subadditive theorems identify the limit body $B_\nu$ with the unit ball of the norm $\mu_\nu$ satisfying
$$
 \mu_\nu(v)=\inf_{m\ge1}\frac{\mathbb E_\nu T(0,mv)}{m}
 \qquad(v\in\mathbb Z^2).
$$
Here $T$ is the infimum over all finite paths in the entire lattice. The square lattice has bond threshold $1/2$. The assumed moment is precisely the planar shape-theorem moment. See Auffinger, Damron and Hanson, [50 years of first passage percolation](https://arxiv.org/abs/1511.03262), Chapter 2.
* Weak convergence inside $\mathcal K_k$ implies uniform convergence of the norms on the Euclidean unit circle and Hausdorff convergence of their unit balls. This is the finite-time case of Garet, Marchand, Procaccia and Théret, [Continuity of the time and isoperimetric constants in supercritical percolation](https://arxiv.org/abs/1512.00742), Theorem 1.2 and Corollary 1.3. All laws here give full mass to finite weights and the limit has subcritical mass at zero.

Thus $\mathcal S_k=\{B_\nu : \nu\in\mathcal K_k\}$ is compact and path-connected. In particular all its members lie inside a common bounded square. Equivalent norms induce the same Hausdorff topology here.

## 3. A uniform approximation from the inside

Extend $U_{n,a}$ to $U_{n,\nu}$ by replacing the coloring average by the expectation for independent edge times of law $\nu$ in the same box. For the empirical law of a list these agree, including repetitions. Denote the corresponding convex hull by $P_{n,\nu}$.

For fixed $x\ne0$ each sufficiently large box contains four pairwise edge-disjoint paths joining $0$ to $x$. In fact a margin of two beyond $\|x\|_\infty$ suffices. By symmetry write $x=(a,b)$ with $a>0$, $b\ge0$. When $b>0$ take the two boundary routes of the rectangle and the two exterior routes through the successive corners
$$
 (-1,0),\ (-1,b+1),\ (a,b+1)
 \qquad\text{and}\qquad
 (0,-1),\ (a+1,-1),\ (a+1,b).
$$
When $b=0$ take the segment, the detours at heights $1,-1$, and the exterior route through $(-1,0),(-1,2),(a+1,2),(a+1,0)$.

Let $L$ bound the lengths of these paths. The box distance $D(x)$ exceeding $t$ requires each path to have an edge time exceeding $t/L$. Independence across the four paths and a union bound within each imply
$$
 \mathbb P_\nu(D(x)>t)\le L^4\nu((t/L,\infty))^4,\qquad
 \mathbb E_\nu D(x)^2\le L^6 k .
$$
This gives uniform integrability on $\mathcal K_k$ for each fixed endpoint. A finite graph distance is a minimum of finitely many continuous sums, so weak convergence of the product laws and uniform integrability yield continuity of its expectation. In particular $U_{n,\nu}(v)$ is continuous in $\nu$ for each permitted $n,v$.

For fixed $v\ne0$ these quantities decrease to $\mu_\nu(v)$ as $n$ increases. They are bounded below by the full-lattice infimum. For each fixed $m$ the expanding box distances to $mv$ decrease to the full-lattice distance because each finite path eventually fits. Their expectations converge by domination by the distance in a first sufficiently large box. Taking the infimum over $m$ proves the limit.

Consequently $P_{n,\nu}$ increase inside $B_\nu$. The closure of their union contains $v/\mu_\nu(v)$ for every nonzero lattice vector $v$. These points are dense in the boundary by continuity of the norm and density of lattice directions. Convexity therefore gives the entire body as the closure. The Hausdorff distances to $B_\nu$ decrease to zero, by compactness of the body. Each such distance is continuous in $\nu$ because the vertices vary continuously with strictly positive denominators and the limiting body varies continuously. Dini’s theorem on $\mathcal K_k$ now gives
$$
 \sup_{\nu\in\mathcal K_k}d_H(P_{n,\nu},B_\nu)\longrightarrow0 .
$$
This uniformity is needed because the list is allowed to change with $n$.

## 4. Approximating laws while keeping both inequalities

The uniform empirical law of each permitted list is in $\mathcal K_k$. Conversely, fix $\nu\in\mathcal K_k$ and use its nondecreasing quantile
$$
 Q(p)=\inf\{t\ge0:\nu([0,t])>p\},\qquad 0\le p<1 .
$$
Use the $s$ values $Q(i/s)$ for $0\le i<s$, cap at $n$ and round down to the indicated mesh. For a uniform parameter $p\in[0,1)$ the value selected by $i=\lfloor sp\rfloor$ is at most $Q(p)$. Since $Q(p)$ has law $\nu$, the moment condition is preserved by coupling four independent copies. A value below $1/k$ requires $i/s<\nu([0,1/k))$ by the strict inequality in the quantile and the fact that $1/k$ is a mesh point. Because $s(1/2-1/k)=(k-2)n$ is an integer, the list also passes the strict-threshold count, even at equality.

At almost every $p$, continuity of the monotone function $Q$ at $p$ gives convergence of the selected values to $Q(p)$. Hence these empirical laws converge weakly to $\nu$. By continuity their bodies converge to $B_\nu$, and by Section 3 the finite polygons converge to the same body.

This proves approximation of each member of $\mathcal S_k$ at every sufficiently large index, for any prescribed tolerance. Covering $\mathcal S_k$ by a finite net makes it uniform. Conversely every polygon in $\mathcal P_{k,n}$ is within the uniform error of Section 3 of a member of $\mathcal S_k$. This proves the claimed Hausdorff convergence of families.

## 5. Recovering the criterion from support values

For nonempty compact convex sets the Hausdorff metric for the maximum norm equals the supremum of the absolute support-function difference on $\|w\|_1=1$. Indeed an error bound $\epsilon$ is equivalent by separation to mutual inclusion in the sums with $[-\epsilon,\epsilon]^2$. All the comparison polygons at fixed $k$ lie in a common bounded square by Section 3. Thus their support functions, and that of the fixed test body $B$, have a common Lipschitz bound in the one-norm. The normalized directions $w/\|w\|_1$ for $w\in V_n$ form increasing finite sets with dense union in that unit sphere. Restricting the supremum to them costs an error tending to zero uniformly over these polygons.

Taking the minimum over the finite family and using the Hausdorff convergence of families gives
$$
 \lim_n d_{k,n}(B)=\min_{C\in\mathcal S_k} d_H(B,C).
$$
The right side vanishes precisely on $\mathcal S_k$, proving the theorem. In particular, if a body fails to belong to a fixed class, its finite support comparisons with that class are eventually bounded away from zero. A target may have small distances for increasing $k$, so the same $k$ must be retained throughout a successful test. No rate of convergence is asserted.
