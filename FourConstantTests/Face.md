# A sharp one-face comparison and its defect for square site percolation

Open the ordinary vertices of a rectangular square grid independently with probability $p$. In each unit face insert a center joined to its four corners, retaining the old grid edges. Open the centers independently with probability $q$. Write $H(p,q)$ for the probability of an open left-to-right crossing, with endpoints on the ordinary side vertices. At $q=0$ this is square site percolation. At $q=1$ it is the eight-neighbor matching model. The centered triangulation is often called the Union Jack lattice.

We give the sharp coefficient available when comparing one center against its four corners in an arbitrary exterior terminal graph. On the square grid the extremal responses of adjacent faces are incompatible. We use the resulting nonnegative defect to express the difference between an elementary comparison value and the true site threshold.

The method is related to the conditional pivotal counts of [Xu](https://hexagonmath.org/pdf/2611.01212v4) and [Hu](https://hexagonmath.org/pdf/2612.01556v2). Their interpolation varies the two parity classes. Here we vary ordinary sites and face centers, and retain both center states in the local comparison. The numerical comparison by itself is weaker than known bounds. The point is to determine exactly what is lost by treating the four-corner observations in isolation.

## Local optimum

Put
$$
 u=p(1-p),\quad s=\sqrt u,\quad h(p)=\min(1+p,1/p),\quad
 \alpha(p,q)=\frac{h(p)+(1-2p)q}{2u},\quad
 \gamma=(\sqrt5-1)/2 .
$$

**Theorem 1.** For $1/2\le p\le3/4$ and $0\le q\le1$,
$$
 H_p\ge\alpha H_q .
$$
In a graph consisting of one four-cycle with its center and arbitrary fixed exterior connections from the corners to each other and to two terminals, the optimal coefficient for comparing the sum of its four corner influences with its center influence is $4\alpha$.

Condition on everything except one center and its four corners. Let $P(p,q)$ be the resulting connection probability between the terminals. The center can matter only when the open corner set is an opposite pair, since in every other case the open corners already form a connected set or are empty. Let $m$ count the opposite pairs on which it matters. Thus $P_q=m u^2$. At $q=0$ let $a_i$ count successful sets of $i$ corners. If $m=0$ the result follows from monotonicity. Otherwise $a_0=0,a_4=1$ and
$$
 P=\sum_{i=1}^4 a_i p^i(1-p)^{4-i}+mqu^2 .
$$

If $m=2$, each corner by itself has access to exactly one terminal through the exterior, with opposite corners touching opposite terminals. Indeed the new path on opening the center must use both open corners and the center between them. Neither corner alone connects the terminals. Adjacent pairs succeed exactly when their terminal labels differ. There are two such pairs, hence $(a_1,a_2,a_3)=(0,2,4)$ and
$$
 P_p/m=2u(1+p+(1-2p)q).
$$

If $m=1$, call the critical pair $A$. Its two supersets of size three succeed. In the derivative at $q=0$ the coefficients of $a_1,a_2$ are nonpositive and that of $a_3$ is nonnegative on the stated interval. The following table lists the possibilities needed for a lower bound.

| $a_3$ | Upper bounds on $(a_1,a_2)$ | Lower bound for $P_p(p,0)$ |
|---|---|---|
| 2 | $(0,0)$ | $2p^2(3-2p)$ |
| 3 | $(0,2)$ | $2(1-p)-3p^2+6p-2$ |
| 4 | $(2,5)$ | $2(1-p)$ |

For the first row a successful pair would have to be contained in both successful triples, hence would be $A$, which fails with the center closed. For the second, the missing triple rules out all its subsets. The remaining singleton lies in $A$ and $A$ also rules out one remaining pair. The third row follows directly from failure of $A$. All entries in the last column are at least $2(1-p)$. Therefore
$$
 P_p/m\ge 2u(1/p+(1-2p)q).
$$
Both bounds are attained in the exterior graph class. For the first attach two consecutive corners to each terminal. For the second attach opposite corners to different terminals and each remaining corner to both. Taking the smaller coefficient proves the sharp local inequality.

By differentiating the product law, a site influence is the probability that changing only that site's status changes the answer. Averaging $P_p$ sums the four corner influences, while averaging $P_q$ gives the center influence. Each ordinary site appears at most four times. Summing proves Theorem 1.

## Adjacent faces prevent equality

For $1/2<p<3/4$, $p\ne\gamma$, $0<q<1$, define $\delta(p,q)$ as the smallest strictly positive value of $P_p-4\alpha P_q$ among the one-face response tables. This is a finite calculation. One may enumerate exterior graphs on the four corners and the two terminals by joining each pair connected through fixed exterior vertices, with paths whose interiors avoid all six marked points. Include the four ordinary cycle edges separately. If the terminals are already connected the response is constant. Deleting the unselected corners and testing connectivity gives all required tables.

**Theorem 2.** On any rectangle with at least two unit faces in each direction,
$$
 H_p\ \ge\ \left(\alpha+
 \frac{\delta(p,q)(1-p)^2\min(q,1-q)}{32u^2}\right)H_q .
$$
The improvement is uniform on compact subsets of either open parameter region.

To see the obstruction, a zero-defect table is constant or has one of the following forms.

* For $p<\gamma$, it has $m=2$, with the two possible adjacent splits of the terminal labels.
* For $p>\gamma$, it has $m=1$. Either corner outside $A$ suffices alone. Without them both corners of $A$ and the center are necessary and sufficient.

These alternatives follow from the strictly signed coefficients in the preceding proof. Within either parameter region distinct nonconstant zero-defect tables are incomparable in pointwise order. For the first region compare adjacent pairs and for the second compare singletons. A table with $m=0$ and zero derivative is constant by strict positivity of the product law.

Fix two edge-adjacent faces $f,g$ and fix all variables outside their six corners and two centers. Suppose every one-face table obtained by freezing the other three variables is of zero defect. If some $f$ table is nonconstant, fix the two corners exclusive to $f$ with just one open, choosing the endpoint of $A$ in the second region. For either state of the center of $f$, having neither shared corner open now fails and having both open succeeds. For a suitable one of the shared corners alone the answer changes when the center of $f$ opens, by the critical opposite pair. Consequently the two $g$ tables obtained by changing the center of $f$ are nonconstant, comparable by monotonicity, and distinct. This contradicts incomparability. Interchanging the faces excludes any nonconstant $g$ table too. Constancy on both families of slices implies constancy of the entire eight-variable response.

Let $E_f$ be the expected one-face defect and $I_f$ the influence of its center. In each nonconstant two-face response some one-face slice has defect at least $\delta$, and its frozen triple has probability at least $(1-p)^2\min(q,1-q)$. The two conditional center influences sum to at most $4u^2$. In a constant response both vanish. Averaging gives
$$
 E_f+E_g\ge \frac{\delta(1-p)^2\min(q,1-q)}{4u^2}(I_f+I_g).
$$
Sum over unordered adjacent pairs. Each face has between two and four neighbors, and $\sum E_f\le4(H_p-\alpha H_q)$. This proves the bound. Uniformity follows because there are finitely many tables and the zero-defect list is constant throughout each region.

## An exact integral of the excess pivotal counts

Put $\Phi(p)=\int_{1/2}^p h(x)/(2\sqrt{x(1-x)})\,dx$ on $[1/2,3/4]$. It is elementary. On the two pieces use primitives
$$
 \tfrac32\arcsin\sqrt p-\tfrac12\sqrt{p(1-p)}
 \quad\text{and}\quad -\sqrt{(1-p)/p},
$$
respectively, adjusting constants to match at $\gamma$. Write $H_n$ for the crossing probability in the vertex square $[0,n]^2$ with the centers above and let $p_c$ denote the usual nearest-neighbor site threshold.

**Theorem 3.** Define
$$
 D_n=\int_{1/2}^{3/4}\int_0^1 s(p)\big((H_n)_p-\alpha(p,q)(H_n)_q\big)\,dq\,dp .
$$
Then
$$
 \boxed{\Phi(p_c)=\tfrac14-\lim_{n\to\infty}D_n},\qquad
 0<\lim_{n\to\infty}D_n\le\tfrac14 .
$$
The integrands are nonnegative. The number $p_*=\Phi^{-1}(1/4)$ exists and is strictly greater than $p_c$. Thus using the sharp one-face coefficient as an equality produces a larger threshold even in the infinite-volume limit.

**Proof.** The ordinary vertices and added centers triangulate the square. For each coloring there is either an open horizontal crossing or a closed vertical crossing, exclusively, by the planar crossing alternative for a triangulation. This follows by tracing the frontier of the open set attached to the left side, whose successive closed neighbors are adjacent across triangular faces if it fails to reach the right side. Rotation and complementation give
$$
 H_n(p,q)+H_n(1-p,1-q)=1.
$$

For the ordinary endpoint $H_n(p,0)$ we use the step limit zero below $p_c$ and one above $p_c$. Indeed subcritical site connectivity decays exponentially, so sum over $n+1$ possible starting points. Above criticality use the complement at $q=1$ and the matching threshold identity. See [Grimmett and Li](https://arxiv.org/abs/2203.00981) for matching and [Zeng](https://arxiv.org/pdf/1309.2273) for the square matching pair and its finite-size criteria. Alternatively critical crossing bounds and the random-column decision tree give the step limit as follows. At criticality an occupied arm of radius $r$ has probability $O(r^{-\eta})$ for some $0<\eta<1$ by opposite-color barriers in independent ratio-four annuli, using four long strip crossings and positive association in each annulus. Below criticality, exploring all occupied components meeting a uniformly chosen column queries each site with probability $O(n^{-\eta})$ by summing the neighbor arm bound over column distances. The decision-tree inequality yields $H(1-H)\le O(n^{-\eta})p(1-p)H_p$ for the horizontal crossing in either endpoint graph. Integrating the log odds up to the critical point, where both crossings are bounded away from zero, yields convergence below criticality. Use complementation for the other tail.

At $p=q=1/2$ the crossing probability is $1/2$, so monotonicity and the step limit imply $p_c\ge1/2$. Since
$$
 \frac{d}{dp}\left(\frac{z-\Phi(p)}{s(p)}\right)
 =-\alpha\left(p,\frac{z-\Phi(p)}{s(p)}\right),
$$
the crossing probability is nondecreasing as $p$ increases on every admissible level $\Phi(p)+s(p)q=z$. Here $\alpha>0$, and $\Phi'\ge4/3$, so the level $z=1/4$ runs from $(1/2,1/2)$ down to $(p_*,0)$ before $p=3/4$. This gives $H_n(p_*,0)\ge1/2$ and $p_c\le p_*<3/4$.

For $\bar H_n(p)=\int_0^1 H_n(p,q)\,dq$, use $s\alpha=\Phi'+s'q$ to integrate by parts. With $a=1/2$, $b=3/4$ this gives the finite identity
$$
 D_n=[s\bar H_n]_a^b-\int_a^b
 \big((\Phi'+s') H_n(p,1)-\Phi' H_n(p,0)\big)\,dp.
$$
By symmetry $\bar H_n(a)=1/2$. The step limit and monotonicity give $\bar H_n(b)\to1$ and $H_n(p,1)\to1$ for every $p>a$. Bounded convergence now gives $D_n\to1/4-\Phi(p_c)$.

If $p_c=1/2$ this limit is positive. Otherwise choose a closed interval $J$ of positive length inside $(1/2,\min(p_c,\gamma))$. The integral of $(H_n)_q$ over $J\times[0,1]$ tends to $|J|$ by the endpoint limits. On each horizontal line its integral over $J$ is at most $1/\min\alpha$, by Theorem 1 and integration of $(H_n)_p$. Removing two sufficiently narrow strips near $q=0,1$ therefore leaves mass at least $|J|/2$ for all large $n$. On this compact remainder Theorem 2 gives a positive uniform lower bound on the coefficient of $(H_n)_q$ in the excess, and $s$ is bounded below. Hence the limit is strictly positive.

The finite identity shows that the integrated defect still depends on endpoint crossing statistics. An independent evaluation of its limit would determine the site threshold. The overlap argument rules out setting it to zero and supplies a strict local improvement. It does not evaluate the remaining contribution.

[Finite checks](face_checks.py) enumerate all exterior graphs on the marked vertices, test the extremal response tables and their incompatibility, and compare two independent calculations of the defect on small squares.
