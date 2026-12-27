# A sharp two-angle inequality and a covering criterion in three dimensions

Consider coverings by unit balls in $\mathbb R^3$ with locally finite centers. The body-centered cubic (BCC) lattice is optimal among lattices, as recalled by [Schürmann and Vallentin](https://arxiv.org/pdf/math/0403272). Here we prove the same density bound under a triangulation condition which allows nonperiodic centers. We also give a test for arbitrary periodic examples. The unrestricted problem remains open in this argument.

**Covering theorem.** Suppose the centers are the vertices of a locally finite face-to-face tetrahedral triangulation of space, and the vertices of each tetrahedron lie together in some closed unit ball. If each tetrahedron has two edges incident to four tetrahedra apiece and four edges incident to six tetrahedra apiece, then
$$
 \liminf_{R\to\infty}\frac{\#(\Lambda\cap RB_3)}{R^3}
 \ \ge\ \frac{5\sqrt5\,\pi}{24}.
$$
The two edges of degree four need not be assumed opposite. There is no bound on the displacements of centers from a reference configuration. A more general criterion using joint incidence weights is given below.

## The local estimate

Put $V_*=16/(15\sqrt5)$. For any two distinct edges in a nondegenerate tetrahedron of volume $V$ contained in a unit ball, let $\alpha,\beta$ denote their interior dihedral angles in radians. Then
$$
 \boxed{\quad V/V_*\le 1+(\pi-\alpha-\beta)/5.\quad} \tag{1}
$$
This is sharp for the two long opposite edges of a BCC tetrahedron with vertices $(\pm2,0,1)/\sqrt5$ and $(0,\pm2,-1)/\sqrt5$. Write $\theta=(\alpha+\beta)/2$ and $x=\theta-\pi/2$.

### Opposite edges and a single-angle bound

Write $a,b$ for the half-lengths of a pair of opposite edges and $h$ for the distance between their lines. The parallelogram identity applied at the two midpoints gives
$$
 a^2+b^2+h^2/2\le2,\qquad V\le 2abh/3.
$$
Indeed each squared half-length plus the squared norm of its midpoint relative to the ball center is at most one, and the midpoint distance is at least $h$. The volume estimate follows by taking a triple product.

For the angle $\alpha$ at the first edge, $h\tan(\alpha/2)\le b$. Project normally to that edge. The projected second edge has length at most $2b$ and is seen from the first edge at angle $\alpha$ at distance $h$ from its line. The angle is maximized when centered, by integrating $h/(h^2+s^2)$ over the projected segment in line coordinates about the perpendicular foot.

If $\beta$ is at the opposite edge we have also $h\tan(\beta/2)\le a$. By convexity, for $t=\tan(\theta/2)$,
$$
 h\le 2/\sqrt{1+4t^2},\qquad
 V\le (2/3) h(1-h^2/4).
$$
The latter cubic peaks at $h=2/\sqrt3$. Thus for $t\ge1/\sqrt2$ we get
$$
 V/V_*\le F(\theta)=5^{3/2} t^2/(1+4t^2)^{3/2}.
$$
For smaller $t$ use the constant value of $F$ at the junction. This extended function is concave. Its derivative above the junction is $5^{3/2}t(1+t^2)(1-2t^2)/(1+4t^2)^{5/2}$, whose derivative in $t$ has the sign of $1-19t^2-2t^4$. The tangent at $\pi/2$ gives (1).

For later use take just one angle $\alpha\ge\pi/2$, and put $u=\tan(\alpha/2)$. Holding $b/h=v\ge u$ fixed gives
$$
 V\le (2/3)vh^2\sqrt{2-(v^2+1/2)h^2}.
$$
Maximization in $h$ and then $v$ gives
$$
 V/V_*\le G(\alpha)=\frac56\sqrt{10/3}\frac{u}{u^2+1/2}.
$$
For $x\ge0.36$ apply this to the larger angle. Indeed $G(\pi/2+0.36)<0.856$ since $u>1.44$ there by $\tan(0.18)>0.18+0.18^3/3$. For $u\ge1.44$ the slope has magnitude greater than $0.4$, as $(u^2-1/2)(1+u^2)/(u^2+1/2)^2$ is increasing there and exceeds $0.6$. This proves (1) on that range irrespective of adjacency.

### Adjacent edges

Write the tetrahedron as the affine image of a regular tetrahedron of circumradius one. Its linear part $A$ has singular values $s_1\ge s_2\ge s_3>0$. Averaging squared distances to the ball center gives $\sum s_i^2\le3$, since the four original unit vectors have mean zero and covariance $I/3$. Set
$$
 v=V/(8/(9\sqrt3))=s_1s_2s_3,\qquad
 r=(s_1^2-s_3^2)/(s_1^2+s_3^2).
$$
Then $v\le\sqrt{1-r^2}$ by applying AM–GM to $s_2^2$ and two copies of $(s_1^2+s_3^2)/2$.

Outward normals transform by $L=A^{-T}$ followed by normalization. An angle with cosine $c$ transforms to one with cosine at least $(c-r)/(1-cr)$. To see this, for unit vectors $u,w$ set $p=L(u+w)/2$, $q=L(u-w)/2$. When $\|p\|\ge\|q\|$ the transformed cosine is at least $(\|p\|^2-\|q\|^2)/(\|p\|^2+\|q\|^2)$, giving the bound. For a proof covering both signs, restrict $L$ to the two-plane of the vectors. With principal lengths $a\ge b$, the derivative of the output angle at direction $z$ measured from the major axis is $ab/(a^2\cos^2 z+b^2\sin^2 z)$. The integral on an arc of the given length at most $\pi$ is largest when centered on the minor axis, by symmetry and monotonicity. The resulting half-angle tangent is multiplied by $a/b\le s_1/s_3$, giving the stated bound.

Choose original outward unit normals $u_0,u_1,u_2$ with face zero common to the two edges. Their pairwise dot products are $-1/3$. Write $w_i=Lu_i/\|Lu_i\|$. The cosine between $-w_0$ and $w_1+w_2$ is bounded below by
$$
 D(r)=\frac{c-r}{1-cr},\qquad
 c=\big(3(1+2p^2)\big)^{-1/2},\quad
 p=\frac{r}{1+\sqrt{1-r^2}}.
$$
Indeed before applying $L$ the second vector is proportional to $a_1u_1+a_2u_2$, $a_i=1/\|Lu_i\|$. The relative imbalance $|a_1-a_2|/(a_1+a_2)$ is at most $p$, giving the lower bound $c$ by direct inner products. Also $\|w_1+w_2\|/2\ge B(r)=\sqrt{(1-(1/3+r)/(1+r/3))/2}$ by the same angle estimate. Both $D$ and $B$ are decreasing. Hence
$$
 \cos\theta\cos((\alpha-\beta)/2)
 =-w_0\cdot(w_1+w_2)/2
 \ge \min\{D(r),D(r) B(r)\}.
$$

Suppose (1) fails. Then $v>\sqrt{108/125}(1-2x/5)$, so $x>-0.20$ and $r<\sqrt{1-(108/125)(1-2x/5)^2}$. The following strict bounds result by substitution at the upper endpoints, using the displayed rounded upper bounds for $r$. All can be checked by squaring positive quantities.

| Range of $x$ | upper bound for $r$ | lower bound for the minimum |
|---|---|---|
| $(-0.20,-0.14]$ | $0.192$ | $0.21$ |
| $(-0.14,-0.09]$ | $0.270$ | $0.16$ |
| $(-0.09,0]$ | $0.369$ | $0.10$ |
| $(0,0.15]$ | $0.487$ | $0.02$ |
| $(0.15,0.36]$ | $0.606$ | $-0.13$ |

The first four rows contradict $\cos\theta=-\sin x$. In the last row each dihedral cosine is at least $(1/3-r)/(1-r/3)>-0.35$, so each angle is less than $\pi/2+0.36$. The half-difference has magnitude at most $0.21$, and the left side is at most $-\sin(0.15)\cos(0.21)<-0.13$. This finishes (1).

## Shared edge charges

Write $d_e$ for the number of incident tetrahedra. In each tetrahedron $T$ assign weights $0\le w_{Te}\le1$ summing to two on its six edges. These weights are a convex combination of indicators of pairs, since at a vertex of the weight polytope two fractional coordinates could be perturbed against one another and just one fractional coordinate is impossible. Equation (1) gives
$$
 V(T)/V_*\le\sum_{e\subset T} w_{Te} (c-\alpha_{Te}/5),
 \qquad c=1/2+\pi/10,
$$
with every charge positive. For each edge let $u_e$ be the minimum of its incident weights and define
$$
 Q_e=c\sum_{T\supset e}w_{Te}-2\pi u_e/5.
$$
This bounds the full charge there since the incident angles sum to $2\pi$. Thus, for all $R>2$,
$$
 \frac{4\pi(R-2)^3}{3V_*}\le
 \sum_{e\ \mathrm{with\ both\ endpoints\ in}\ RB_3} Q_e. \tag{2}
$$
Indeed all tetrahedra meeting the inner ball have vertices within the outer ball by diameter. Completing the edge stars only adds nonnegative terms. This works even if the triangulation has arbitrarily high degrees.

Consequently the BCC bound holds whenever the right side is at most $6\#(\Lambda\cap RB_3)+o(R^3)$. Under the hypotheses of the covering theorem put weight one on degree-four edges and zero elsewhere. The link of each vertex is a triangulated sphere with vertex degrees four or six. Euler's formula gives $\sum(6-d_e)=12$ over edges incident to the vertex, hence six degree-four edges there. Their charges are $4c-2\pi/5=2$ each. The sum in (2) is at most six times the number of centers in the ball. This proves the theorem with the lower asymptotic density convention. It also tolerates exceptional tetrahedra in a triangulation of bounded vertex degrees when only $o(R^3)$ exceptional tetrahedra meet the ball of radius $R$. Assign arbitrary feasible weights to these tetrahedra. Only stars meeting an exception can change the preceding charge or link counts, with uniformly bounded cost per affected vertex or edge.

For a periodic triangulation take a sufficiently large period cell, with opposite sides identified. Let $n,t$ be the vertex and tetrahedron counts on the torus. Then a sufficient purely combinatorial condition is
$$
 \max \sum_e u_e\ \ge\
 \frac{(5+\pi)t-30n}{2\pi},
 \qquad
 0\le u_e\le w_{Te}\le1,\quad
 \sum_{e\subset T}w_{Te}=2 .
$$
Indeed this gives total charge at most $6n$ by summing in the quotient. Equivalently one may eliminate the $w$ variables, retaining $0\le u_e\le1$ and $\sum_{e\subset T}u_e\le2$, since the weights can then be filled independently to two on each tetrahedron. This is where compatibility matters. The same $u_e$ must apply on the entire star even when the local pairs vary.

A periodic unit-ball covering admits such a triangulation in the geometric sense by taking its Delaunay cells and refining by a consistent pulling order on vertices. Empty circumspheres have radius at most one. For periodicity first enlarge the cell so no two vertices of any Delaunay cell are translates, then order the finitely many vertex orbits. The numerical inequality on the optimum is an additional requirement. For example, summing the constraints gives $\sum_e d_e u_e\le2t$, which restricts the available charge when degree-four edges are scarce. The argument does not establish the necessary density estimate for all remaining triangulations.
