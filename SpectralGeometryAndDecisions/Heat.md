# The word problem in one value of the heat kernel

## Statement

Give a compact connected nonsingular real algebraic submanifold $M$ of Euclidean space its induced metric. Take rational defining data, or real algebraic data with isolations. We assume a finite atlas by regular equations of full normal rank, as one has in particular for a nonsingular hypersurface. Write $X$ for its universal Riemannian cover, $G$ for its deck group, $p_t$ for the minimal heat kernel on $X$ with generator $\Delta$ (nonpositive sign), and $dx$ for volume on $M$. Choose any computable point $x$ in $M$ and any positive computable time $t$. Write

$$
d_t(x)=p_t(\widetilde x,\widetilde x),\qquad
\tau_t=\int_M d_t(y)\,dy.
$$

**Theorem.** Each of these two positive real numbers has exactly the Turing degree of the word problem of $G$. Each is left computably enumerable. The comparison is with ordinary Cauchy names with certified absolute error. It holds for a single time and, for the first number, a single basepoint. The integral is the von Neumann heat trace with the unnormalized fundamental-domain convention.

More generally let $A$ be any nonempty computably enumerable list of words in the deck group. Repetitions in the image are discarded. The two conclusions about degree hold with the word problem replaced by membership of a word in the image of $A$, and the integrand replaced by

$$
d^A_t(x)=\sum_{g\in \overline A}p_t(\widetilde x,g\widetilde x).
$$

For this generalization choose the lift by a path from a fixed marked point. For integration, use a finite partition by coordinate pieces and one path to each piece, continued within that chart. For a single point take a fixed computable marking. Here $\overline A$ denotes the set of elements represented by the list, with no topological closure intended. For $A$ consisting of the identity we recover the theorem. For a normal subgroup given by enumerated generators one may enumerate the normal closure and obtain the heat kernel on the intermediate regular cover.

The mechanism is that an extra sheet contributes a strictly positive amount at every positive time. One needs a one-sided computation that does not double count the same sheet under different words. We compute events on the base path space before forming densities.

## 1. What is computable on the compact base

Here are details for making the proof independent of an algorithm for constructing balls in a Cayley graph. Fix a finite semialgebraic triangulation and paths to its vertices. Use open stars in a subdivision as a good cover. The nerve and a maximal tree give an ordinary finite presentation of the fundamental group. A finite chain of stars traversed by a path on successive closed time intervals gives its groupoid word with prescribed chart paths at the ends. This is the edge-path description of the fundamental group. Homotopy of different choices follows by subdivision and the simplex relations. All required combinatorial data are finite. One can also fix them once for the individual manifold.

Use coordinate balls strictly inside the graph charts given by the implicit function theorem. Smaller such sets cover the compact base. On these patches we can compute derivatives of the chart maps, positive bounds for metric eigenvalues, inverse bounds, and bounds for the second fundamental form. One way is to isolate compact semialgebraic graphs and test rational bounds using real closed field decision. The Gauss equation gives a lower bound for Ricci curvature, inherited by the cover. A computable tubular radius follows by testing injectivity and differential nonsingularity of the normal addition map on successively smaller normal disks. Compactness and the tubular neighborhood theorem ensure termination. Nearest point projection there is computable with bounded derivatives on a smaller closed tube.

Volumes of coordinate balls and of the base are computable. Integrate the smooth volume factor in finitely many disjoint chart pieces with semialgebraic boundaries of lower dimension. Inner and outer finite box sums converge together. A finite partition can be made by assigning overlapping patches in order and ignoring their null boundaries. Retain the interiors of the resulting full-dimensional pieces. On the patch containing $x$ let $B_r(x)$ be the image of a Euclidean coordinate ball of radius $r$ about the coordinates of $x$. Its volume is computable also for computable centers by continuity and the uniform bounds on densities. Take a single $L$ so that for all sufficiently small $r$, all points in this ball have a path to $x$ of length at most $Lr$ within the larger graph patch. Use patches with a buffer so the range of $r$ is uniform. No cut locus needs to be computed.

These facts use standard semialgebraic triangulation and projection, for example Bochnak, Coste and Roy, *Real Algebraic Geometry*, Chapters 2 and 9.

## 2. Lower approximation of path events

Brownian motion on $M$ with generator $\Delta$ is obtained by projecting Euclidean Stratonovich noise of amplitude $\sqrt2$ onto tangent planes. In fact for the tangent projection $P$ and ambient coordinate vectors $e_i$, the fields $V_i=P e_i$ have principal symbol the metric inverse and $\sum_i\nabla_{V_i} V_i=0$. At a point rotate the ambient basis to tangent and normal directions. The tangential projection of the derivative of $P$ between tangent directions vanishes by differentiating $P^2=P$, and for a normal basis vector the differentiating direction is zero. Thus the sum of squares is $\Delta$. The solution stays on $M$ by tangency and uniqueness.

Extend the fields by composition with tubular projection and a smooth cutoff in squared normal distance, zero outside the tube. Use a computable cutoff constant on a smaller tube with effective bounds through order two, for instance a piecewise polynomial with two matching derivatives. In Itô form the diffusion columns are $\sqrt2 V_i$ and drift is $\sum_i D V_i V_i$. They have a computable common bound and Lipschitz constant on the entire ambient space.

For precision we give the needed effectivity argument. On a bounded interval $[0,T]$, take the continuous Euler process $Y$ with coefficients frozen at left grid points $\eta(s)$ of step $h$. Use the same driving Brownian motion as for the true solution $Z$. With a bound $B$ on the drift norm and Hilbert-Schmidt diffusion norm,

$$
\mathbb E|Y_s-Y_{\eta(s)}|^2\le 2 B^2(h^2+h).
$$

Cauchy–Schwarz for the drift and Doob's square inequality for the martingale difference give, for a common Lipschitz bound $K$,

$$
E(u):=\mathbb E\sup_{s\le u}|Z_s-Y_s|^2
\le (4T+16)K^2\int_0^u(E(v)+2B^2(h^2+h))\,dv.
$$

Gronwall supplies a computable error tending to zero. The polygon joining the Euler grid values differs from $Y$ on a step by at most twice the diffusion bound times the maximum Brownian increment from its left endpoint. The fourth moment of this maximum is at most $(4/3)^4 m(m+2)h^2$ in ambient dimension $m$, by Doob and the Gaussian fourth moment. A union bound therefore gives a computable probability of error tending to zero at each fixed tolerance. For a computable duration one can rescale to $[0,1]$.

Thus the law of a path admits coupled polygonal approximations of error at most $\epsilon$ in supremum distance outside a set of probability at most $\epsilon$, with computable meshes. Their inputs are independent standard normals and possibly the initial point, distributed by normalized volume. Probabilities of effectively open conditions on these inputs are lower semicomputable by enumeration of contained boxes, integrating disjoint refinements. The same holds for effectively open path events. Enumerate finite unions of certified open balls or tubes contained in the event, shrink by an error margin and subtract the exceptional probability for that margin. Take running maxima with zero. Every path in an open event eventually lies inside a finite subunion with positive margin, which proves convergence by continuity from below. Relative open conditions on $M$ may be tested on the ambient path followed by nearest point projection inside the tube. This argument also handles a fixed computable start.

## 3. An enumerated set of endpoint sheets

For a start $x$ and duration $v$ let $P_A(v,x,r)$ be the probability that the endpoint lies in $B_r(x)$ and the path closed by the short coordinate segment represents a word whose image lies in $\overline A$. Choose the convention for the deck action so that this is the label of the lifted endpoint. One can equivalently reverse all words under the opposite convention.

This event is effectively open in continuous path space. Certify the endpoint by a strict inequality. Certify a finite chain of open stars by rational subdivisions of time and containment of the corresponding closed subintervals in the indicated stars. Compactness gives a certificate for every participating path. Membership of the computed label is semidecidable by dovetailing over the list and proofs of equality in the finite presentation. Distinct certificates describe a union of events. This is why an equality test between labels is unnecessary. The same reasoning applies when the initial point is integrated over the interiors of the fixed partition pieces. The omitted initial boundaries have volume zero.

Consequently $P_A$ and its integral in $x$ are lower semicomputable. Relative to a membership oracle they are computable. Indeed apply the same argument to the opposite label condition and to the event of an endpoint strictly outside the closed ball. The remaining endpoint boundary has zero probability because the transition measure on the base has a smooth density. Normalizing the initial volume and then multiplying by the computable total volume gives the stated integral.

Lifting the Brownian paths gives Brownian motion on the complete cover. There is no loss at infinity, since paths on compact time intervals have continuous lifts. Consequently $P_A$ is the integral over the ball of the sum of the corresponding sheet kernels, one copy per distinct deck element. This identity holds for arbitrary lists by monotone convergence.


## 4. From open events to a density at an exact time

Use the parabolic Harnack inequality of P. Li and S.-T. Yau, [On the parabolic kernel of the Schrödinger operator](https://doi.org/10.1007/BF02399203), on the complete cover with Ricci curvature bounded below. The consequence needed for any positive heat solution $u$ is

$$
u(v,z)\le u(v+h,w)
(1+h/v)^{C}\exp\{C d(z,w)^2/h+Ch\}.
$$

Here one can choose a computable integer $C$ from the dimension and curvature bound, fixing the gradient estimate parameter at two. Equivalently integrate its bound for $\lvert\nabla\log u\rvert^2-2\partial_t\log u$ along a constant-speed minimizing path and complete the square. On our fixed manifold even a single sufficiently large hard-coded integer suffices.

Set $r=h$, $0<h<t/2$, small enough to stay inside the buffered charts, and put

$$
H(h)=(1+2h/t)^C\exp(C(L^2+1)h),\qquad
V_h(x)=|B_h(x)|.
$$

Apply Harnack to the endpoint variable within each lift of the coordinate ball. Sum the inequalities and integrate. This gives

$$
\frac{P_A(t-h,x,h)}{H(h)V_h(x)}
\le d_t^A(x)\le
\frac{H(h)P_A(t+h,x,h)}{V_h(x)}.
$$

All sums at the center are finite. Indeed the right hand argument at any one fixed small radius bounds even the full sum uniformly for times near $t$, using total mass at most one and a positive uniform lower volume bound. There is also a uniform summable majorant for the individual terms near a fixed center. Compare each kernel with its value at the center at time $t+\delta$ by Harnack, for one fixed small $\delta>0$ and $h<\delta/2$. The comparison factor is bounded independently of the sheet. These later values sum to a finite number. Continuity term by term now shows both bounds converge to the middle value. For integration the uniform total bound just proved allows dominated convergence. In the integral version include the computable chart weight $1/V_h(x)$ in the path expectations. It is bounded for each fixed $h$ and is computable on the interiors of the pieces. Lower integration by positive simple functions and upper integration by subtracting from a constant give the same conclusions.

Taking the supremum of lower bounds along a computable sequence $h\downarrow0$ proves left enumerability. With a membership oracle compute both bounds to increasing accuracy until their certified separation is small. No effective modulus of continuity of the infinite kernel sum is required.

## 5. Recovering the oracle from one number

Given a word $w$, enumerate the larger list formed by adjoining $w$ to $A$. If it is already represented, the new value equals the old one. Otherwise it is strictly larger, since the cover is connected and every positive-time heat kernel between points is positive. The increase is strict also after integration.

A Cauchy name for the original number supplies upper bounds. In parallel with the semidecision for membership, compute lower bounds for the augmented list. An augmented lower bound exceeding an original upper bound proves nonmembership. Exactly one procedure terminates. This proves the claimed degree equality for either observable. In particular the proof never requires a lower estimate on the probability of following a long prescribed loop.

For a normal subgroup the density just computed is the diagonal on the quotient cover. The lifted process projects to the quotient Brownian motion, hence its transition law is the sheet sum as a measure. The Harnack bounds and continuity above identify its pointwise density. Taking the entire group recovers computability of the compact base heat diagonal and trace without any word oracle.

## 6. Scope

The diagonal of one lift and the trace per fundamental domain differ from the trace of a trace-class operator on the entire noncompact cover. No global trace-class hypothesis is used. A compact base and computable metric data are essential to the stated algorithm. A parameter hidden in a noncomputable metric could itself supply the noncomputable real.

For the related computability of kernel dimensions of matrices over group rings, see C. Löh and M. Uschold, [L²-Betti numbers and computability of reals](https://doi.org/10.3233/COM-220416). Here the observable is a positive-time diffusion kernel. Positivity on each extra sheet replaces an estimate near the spectral threshold zero. See [regular surface covers](Covers.md) for prescribed degrees and [algebraic four-manifolds](Spheres.md) for a fixed universal-cover application.
