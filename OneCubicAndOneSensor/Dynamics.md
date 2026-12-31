# Which dynamics can a decaying Navier–Stokes flow hide from its spectrum?

At any prescribed power of energy decay, the rescaled velocity can have an arbitrary compact internally chain transitive flow as its limit dynamics, while the entire matrix of two-point correlations converges to a single universal answer. Even two-time correlations can have this property. We classify the possible successive losses of information from velocity to spectral tensor to spectral intensity to energy history. The classification includes the joint limit statistics of all four observations. In §7 a single compact family of initial data with common limiting statistics realizes the homeomorphism problem for all compact metric spaces as conjugacy of periodic limit flows.

## 1. The classification

Use the unforced incompressible equations on $\mathbb R^3$ with viscosity one and the unitary Fourier transform. Fix $p>0$. With $t=e^\tau$ consider

$$
U_\tau(x)=t^{3/4+p/2}u(t,\sqrt t\,x),\qquad
Q_\tau(\xi)=\widehat U_\tau(\xi)\widehat U_\tau(\xi)^*,\qquad
P_\tau(\xi)=\operatorname{tr} Q_\tau(\xi),
$$

$$
R_\tau(r)=r^2\int_{S^2}P_\tau(r\theta)\,d\theta,\qquad
E_\tau=\int_0^\infty R_\tau(r)\,dr=t^p\|u(t)\|_2^2 .
$$

The star means conjugate transpose. Use $H^1$ for velocity and $L^1$ with weight $1+|\xi|^2$ or $1+r^2$ for the three spectra, using Lebesgue measure in each case. Each arrow $U\mapsto Q\mapsto P\mapsto R$ is continuous by Cauchy–Schwarz and polar integration. A limit set consists of all subsequential limits as $\tau\to\infty$.

A flow is a continuous action $(T_s)_{s\in\mathbb R}$ on a nonempty compact metrizable space. A factor map is a continuous equivariant surjection. Internal chain transitivity means that for every $x,y$, $\epsilon>0$ and $L>0$ there are $x=x_0,\ldots,x_m=y$, $m\ge1$, and $s_i\ge L$ with

$$
d(T_{s_i}x_i,x_{i+1})<\epsilon\qquad(0\le i<m).
$$

**Theorem.** Consider finite-energy Leray–Hopf solutions with relatively compact late $U_\tau$ in $H^1$ and $\liminf E_\tau>0$. On each of the four limit sets the rule taking a limit along $\tau_j$ to the limit along $\tau_j+s$ is well-defined and gives a flow. The diagrams of limit sets, up to simultaneous topological conjugacy respecting all arrows, are exactly the diagrams of factor maps

$$
X \xrightarrow{\ \pi\ } Y \xrightarrow{\ \sigma\ } W
\xrightarrow{\ \rho\ } Z
\qquad\text{corresponding to}\qquad
U \longrightarrow Q \longrightarrow P \longrightarrow R
\tag{1}
$$

for which

1. $X$ is internally chain transitive,
2. the fixed point set of $Z$ embeds topologically in $[0,1]$.

The last system is equivalently the limit system of scalar histories $s\mapsto E_{\tau+s}$ with locally uniform convergence and translation. In fact values on any open interval determine a limiting history.

The possible sets of weak limits of

$$
\frac1S\int_{\tau_0}^{\tau_0+S}\delta_{U_\tau}\,d\tau,\qquad S\to\infty ,
\tag{2}
$$

for fixed sufficiently late $\tau_0$, are exactly the nonempty compact connected subsets $K$ of the invariant probability measures of $X$. Any such $K$ can be prescribed with (1). The joint laws at all levels are their images by the diagram, also for any finite list of log-time offsets.

Every realization can be taken global regular with arbitrarily small $H^4$ datum, or arbitrarily close in $H^4$ to any given global regular $H^4$ datum and identical to it on any given bounded region. One can arrange $1\le\liminf E_\tau\le\limsup E_\tau\le2$.

These are dynamics under dilation and logarithmic time at infinity. The original velocity tends to zero in $L^2$.

## 2. The limiting action and the inverse observation

We use both directions of the [relative heat profile theorem, §§1–5](../EverywhereLocal/Heat.md). For each solution there is a real solenoidal $g\in L^2$ such that for $j=0,1$,

$$
\|u(t)-e^{t\Delta}g\|_{\dot H^j}
\le o(t^{-1/4})\|e^{t\Delta}g\|_{\dot H^j}.
\tag{3}
$$

Conversely each nonzero such $g$ occurs with arbitrarily small data as above, and the local prescription is available if the essential support of its Fourier transform reaches frequency zero. In the forward direction use the eventual regular part of the solution. Write $V_\tau$ for the rescaling of $e^{t\Delta}g$. Whenever either rescaled family is bounded in $H^1$, (3) applied separately to both terms of the norm gives

$$
\|U_\tau-V_\tau\|_{H^1}=o(e^{-\tau/4}).
\tag{4}
$$

The heat evolution $V_{\tau+s}=A_s V_\tau$ for $s\ge0$ is given by

$$
\widehat{A_s f}(\xi)=
 e^{(p/2-3/4)s}e^{-(1-e^{-s})|\xi|^2}\widehat f(e^{-s/2}\xi).
\tag{5}
$$

For $Q,P$ the same dilation acts with the square of the multiplier. For $R$ the formula is $e^{(p-1/2)s}e^{-2(1-e^{-s})r^2}R(e^{-s/2}r)$. These are injective strongly continuous semigroups, bounded on bounded time intervals by change of variables, with continuity first on dense smooth test functions. By (4) the actual observations obey the same rules up to an error tending to zero uniformly on each bounded forward time interval.

Thus on each compact limit set every positive time map acts continuously and onto, by extracting a subsequence at the earlier times $\tau_j-s$. Injectivity gives a homeomorphism. The inverses are jointly continuous in time and state by compactness and joint forward continuity. This proves the assertion about shifted limits, including negative shifts. Convergence of the translates is uniform on compact time intervals by starting at their left endpoints. Compactness also gives surjectivity of the observation arrows.

For a limiting shell density $R$ the future energy is

$$
E(s)= e^{ps}\int_0^\infty e^{-2(e^s-1)r^2}R(r)\,dr,\qquad s>0.
\tag{6}
$$

If two such functions agree on a positive open interval, analyticity of the Laplace transform gives equality for all $s>0$. One may then test the difference against $e^{-nr^2}$ for every positive integer $n$ and against $1$ by continuity. Push forward under $r\mapsto e^{-r^2}$ and use polynomial density on $[0,1]$ to get equality of shell densities. Starting earlier proves the same for any open interval. Consequently the compact shell system is conjugate to the scalar history system. Extend the original signal continuously to earlier times if needed, which does not affect any limit. Fixed histories are constant, so their values embed the fixed point set into a compact interval.

The distance of $U_\tau$ to its limit set tends to zero by relative compactness. For two limit points take an arbitrarily late visit near the first and a subsequent visit near the second separated by at least $L$. Divide the intervening interval into lengths in $[L,2L]$, and replace the intermediate observations by nearby limit points. The uniform approximation by (5) and its uniform boundedness on these times make every jump arbitrarily small. This proves internal chain transitivity.

Finally the averages (2) lie in the probability space of a compact tail closure. Their cluster set is nonempty, compact and connected by continuity in $S>0$ and intersection of nested compact connected tail closures. Each limit is supported on $X$ and invariant by (5), since a fixed forward shift changes time averages of bounded tests by a vanishing amount. The shifted-limit property proves the joint assertion by continuity, or by starting at the earliest offset. This proves necessity.

## 3. Four observations of one model

Now fix an admissible diagram. Denote the actions at all levels by $T_s$. For $x\in X$ use $y=\pi x$, $w=\sigma y$, $z=\rho w$. By [Gutman, Jin and Tsukamoto, Theorem 1.3](https://arxiv.org/abs/1809.02039), applied to $Z$ using condition 2, there is a continuous $a:Z\to[1,2]$ such that

$$
z\longmapsto \big(s\mapsto a(T_s z)\big)
$$

is injective. Indeed evaluate their equivariant embedding into $[0,1]$-valued functions at zero and add one.

Use continuous coordinates $x_n,y_n,w_n\in[0,1]$, $n\ge1$, separating points of each of the other three spaces, for instance normalized distances to countable dense sets. Choose a measurable partition of the sphere up to null sets into antipodally paired patches $A_{ni}=A_{ni}^+\cup A_{ni}^-$ for $i=0,1$ of positive area, with $A_{ni}^-=-A_{ni}^+$. Let $b,c$ be even measurable real orthonormal tangent vectors almost everywhere, obtained by orthonormalizing the tangent projections of two fixed independent vectors. Define

$$
d_{n0}(w)=2^{-n}(1+w_n)/3,\qquad
d_{n1}(w)=2^{-n}-d_{n0}(w).
$$

On $A_{ni}^\pm$ put

$$
F_x(\theta)=
\sqrt{\frac{a(z)d_{ni}(w)}{|A_{ni}|}}\,
e^{\pm i x_n}\big(\cos(y_n)b(\theta)+\sin(y_n)c(\theta)\big).
\tag{7}
$$

This gives a continuous map to tangential $L^2(S^2;\mathbb C^3)$ by the uniform bound on the squared tails $2\sum_{n>N}2^{-n}$. It has the reality symmetry $F_x(-\theta)=\overline{F_x(\theta)}$ and squared norm $a(z)$.

The intensity $|F_x|^2$ depends only on $w$ and recovers $w$ by integrating over patches and dividing by the total mass. The matrix $F_xF_x^*$ depends only on $y$ and recovers $y$ since its normalized range in the frame $b,c$ determines the angle $y_n\in[0,1]$ modulo $\pi$, hence uniquely. Finally $F_x$ recovers $x$ by the phases on the positive patches. Strict positivity of all weights ensures that none of the coordinates is lost.

Let $C>0$ normalize $C^2\int_0^\infty r^{2p-1}e^{-2r^2}\,dr=1$. Define a real solenoidal field $f_x$ by

$$
\widehat f_x(r\theta)=
 C r^{p-3/2}e^{-r^2}F_{T_{-2\log r}x}(\theta).
\tag{8}
$$

It depends continuously on $x$ in $H^1$ by dominated convergence and satisfies $1\le\|f_x\|_2^2\le2$. Formula (5) gives exactly $A_s f_x=f_{T_s x}$ for $s\ge0$.

For the four observations the maps from $X,Y,W,Z$ given by (8) and its successive spectra are well-defined and continuous. For the last one the formula is

$$
R_z(r)=C^2 r^{2p-1}e^{-2r^2}a(T_{-2\log r}z).
\tag{9}
$$

Equality of two observations gives equality on almost every sphere. After removing the common radial factors the functions of $r>0$ take values continuously in angular $L^2$, angular $L^1$, or the scalars, as appropriate. Thus there is equality at every radius. For the first three observations read (7) at $r=1$. For (9) use every radius and the separating property of $a$. This proves injectivity at each level, hence topological embedding by compactness. All arrows are respected, as are the actions by (5).

## 4. A single path with prescribed limit statistics

We need a possibly discontinuous path $h:[0,\infty)\to X$ with limit set $X$, with empirical limit set $K$, and with

$$
\sup_{|s|\le L} d\big(h(v+s),T_s h(v)\big)\longrightarrow0
\qquad(v\to\infty)
\tag{10}
$$

for each $L<\infty$. We give the construction since $X$ need not have a dense orbit, and $K$ need not be convex.

Use the bounded Lipschitz distance on probabilities, with test functions bounded by one and Lipschitz constant at most one. This metrizes weak convergence on compact $X$ by uniform approximation and compactness of the test family. Choose $\mu_n\in K$ with cluster set $K$ and successive distances tending to zero. For instance traverse a finite $1/n$-net of $K$ by jumps shorter than $1/n$ starting at the previous endpoint. Such finite chains exist because the classes reachable by these jumps are open and closed in $K$.

At stage $n$, chains in $X$ with jumps shorter than $1/n$ and times at least $n$ can connect any ordered pair in total time bounded by some $B_n$. Indeed a chain for one pair works with the same times and intermediate points in an open neighborhood of that pair by continuity and strict inequalities. Use a finite subcover of $X\times X$.

Build a finite cycle of orbit segments with these jump and minimum length bounds, based at a fixed $x_*\in X$ common to all stages. Require visits to a finite $1/n$-net of $X$ and a cycle average within $o(1)$ of $\mu_n$. To see this, choose $M\ge n$ with $B_n/M\le1/n$. The measures

$$
m_M(x)=M^{-1}\int_0^M\delta_{T_sx}\,ds
$$

have barycenter $\mu_n$ under $\mu_n$ by invariance. Approximate this barycenter within $1/n$ by a finite equal-weight average of such measures, by continuity, a finite partition and rational approximation of the weights. Repeat the resulting list of length-$M$ segments sufficiently many times that additional length-$M$ segments starting at $x_*$ and the net points form at most a $1/n$ fraction of the list. Start at $x_*$ and after every segment insert a connecting chain from its exact endpoint to the start of the next, ending back at $x_*$. These connectors cost at most $B_n/M$ times the total listed duration. Boundedness of the tests proves the required average estimate.

Preselect these cycles of lengths $\ell_n$. Repeat cycle $n$ sufficiently often that the cumulative time $S_n$ satisfies $S_n\ge n S_{n-1}$ and $S_n\ge n\ell_{n+1}$, with $S_0=0$. Take $h$ right-continuous at joins. The averages at $S_n$ approach $\mu_n$ in distance. Inside stage $n$ the unfinished cycle has negligible relative length, at most $\ell_n/S_{n-1}$ for $n>1$. What remains is a convex combination of averages close to $\mu_{n-1}$ and $\mu_n$, whose mutual distance vanishes. This gives exactly $K$. The net visits give the whole limit set $X$. Since the segment lengths tend to infinity, each fixed late window meets at most one join. Uniform continuity of the action for bounded positive and negative times and the vanishing jumps give (10).

## 5. Prescribing the velocity

Set

$$
\widehat g(r\theta)
=C\,\mathbf1_{0<r\le1}\,r^{p-3/2}F_{h(-2\log r)}(\theta),
\tag{11}
$$

interpreting the expression as zero outside the indicated region. This real solenoidal datum is in $L^2$ since $p>0$ and the angular norms are bounded. Its spectrum reaches zero by the lower norm bound. The rescaled free heat velocity is exactly

$$
\widehat V_\tau(r\theta)
=C\,\mathbf1_{2\log r\le\tau}\,r^{p-3/2}e^{-r^2}
 F_{h(\tau-2\log r)}(\theta).
$$

On each fixed compact radial interval in $(0,\infty)$, (10) and uniform continuity of $F$ give convergence in angular $L^2$ to the corresponding expression in (8) with $x=h(\tau)$, uniformly in radius. The squared $H^1$ tails are controlled by a constant times the integral of $(1+r^2)r^{2p-1}e^{-2r^2}$. Thus

$$
\|V_\tau-f_{h(\tau)}\|_{H^1}\longrightarrow0.
$$

Apply the converse in (3) with (11), including the stated freedom on initial data. By (4) the same approximation holds for $U_\tau$. Its tail is relatively compact by this approximation, compactness of the model and continuity on bounded late time intervals. The entire model is attained as the limit set. Its time action is (5), and its occupation limits are the images of $K$ since the pointwise error tends to zero and continuous tests are uniformly continuous on the compact closure. This proves the theorem.

## 6. Consequences for inverse problems

**A common answer to all two-point measurements.** Take $Y,W,Z$ singletons, $a=1$, all $y_n=0$, all $w_n=1/2$, and $|A_{ni}|=4\pi\,2^{-n-1}$. This is possible by subdividing a hemisphere and reflecting. Write

$$
Q_*(r\theta)=\frac{C^2}{4\pi}r^{2p-3}e^{-2r^2}b(\theta)b(\theta)^*.
$$

For every admissible $X,K$, uniformly for $s$ in any bounded interval,

$$
\widehat U_{\tau+s}(e^{s/2}\xi)\widehat U_\tau(\xi)^*
=
e^{(p/2-3/4)s}e^{-(e^s-1)|\xi|^2}Q_*(\xi)
+o(e^{-\tau/4})
\tag{12}
$$

in weighted $L^1$. The dilation matches the same physical frequency at both times. For the heat fields the two arguments of $h$ coincide exactly, so the phases cancel and only the cutoff $|\xi|\le e^{\tau/2}$ is missing from the main term. The discarded tail is exponentially small in $e^\tau$, uniformly on bounded lag intervals. For the actual fields (4), boundedness of the dilations on such intervals and Cauchy–Schwarz give (12).

Thus even the full spatial cross-correlations at every fixed time ratio, after rescaling, have universal limits with a common error order. Indeed inverse Fourier transformation gives uniform errors over all spatial shifts. In particular

$$
t^p\|u(t)\|_2^2=1+o(t^{-1/4}),\qquad
t^{p+1}\|\nabla u(t)\|_2^2=p/2+o(t^{-1/4}).
$$

For the second identity integrate the trace against $|\xi|^2$ and integrate by parts in the radial normalization. None of these limits distinguishes even the following choices of velocity dynamics.

* Every nonempty compact connected metric space with the identity action occurs, including the Hawaiian earring. Here every probability is invariant. One can make every probability occur as an occupation limit of the same solution.
* One can also take the unit-roof suspension of the bilateral shift on $[0,1]^{\mathbb Z}$. It has a dense positive orbit, by concatenating all finite rational words with arbitrarily late repetitions in the positive direction and moving through the suspension coordinate. Arbitrarily late visits near each pair of points give internal chain transitivity by continuity of a first fixed time step. The time-one map has infinite topological entropy, since on the zero section it contains the full shifts on arbitrarily large finite alphabets.

**Countably many prescribed angular observations.** In addition to (1), suppose there are countably many factorizations $W\to W_j\to Z$ of $\rho$ by factor maps. One may fix disjoint angular regions in advance, independently of the systems, so that the limit system of the scalar spectrum $P$ restricted to the $j$th region is precisely $W_j$ with the specified map from $W$. Jointly, any subcollection recovers exactly the image of $W$ in the corresponding product.

Indeed partition the positive integers into infinite sets $I_0,I_1,\ldots$ and take region $j\ge1$ to consist of the paired patches for all $n\in I_j$. In (7) reserve $I_0$ for separating coordinates of $W$ and use the indices $I_j$ for separating coordinates of $W_j$ pulled back to $W$. At $r=1$ the paired weights sum to $2^{-n}a(z)$ for each $n$, so the ratios recover the specified coordinates within each region alone. The whole restricted spectrum depends only on $W_j$ by equivariance and its map to $Z$. The same continuity in radius as in §3 gives injectivity on that factor, and compactness gives the simultaneous assertion.

## 7. Classification remains universal in one compact family of initial data

There is a topological strengthening of the example with common correlations. Write $\mathcal H=[0,1]^{\mathbb N}$ and let $\mathcal K(\mathcal H)$ be its nonempty compact subsets with the Hausdorff metric for a compatible metric on $\mathcal H$.

**Theorem.** There is a topological embedding $D\colon\mathcal K(\mathcal H)\to H^4_\sigma$ into global regular data such that

$$
A\text{ and }B\text{ are homeomorphic}
\quad\Longleftrightarrow\quad
\text{the velocity limit flows for }D(A),D(B)\text{ are conjugate}.
\tag{13}
$$

The entire image may lie in any prescribed neighborhood of any global regular datum while agreeing with it on any prescribed bounded region. On this compact image all the limit flows have time-one map equal to the identity, all have the very same limiting correlations (12), and even the velocity averages (2) converge to the same point mass.

Consequently conjugacy on this compact family is Borel bireducible with the complete orbit equivalence relation of Polish group actions by [Zielinski, Theorem 1](https://arxiv.org/abs/1409.5523). In particular every such orbit classification admits a Borel assignment into this family preserving and reflecting equivalence. Here the reductions between compacta and data are themselves continuous. Restricting to nonempty compacta costs nothing in the cited theorem, since one can adjoin an isolated point and cancel it as below.

**Proof.** Form a common compact space $M$ from $[0,1]\times\mathcal H\times(\mathbb R/\mathbb Z)$ by collapsing height zero to a single point $o$ and at height one forgetting just the circle coordinate. The relation is closed, so the quotient is compact metrizable. Equivalently its points have coordinates

$$
(r,ra,r(1-r)e^{2\pi i\theta}),\qquad a\in\mathcal H.
$$

Let $T_s$ add $s$ to $\theta$, and let $M_A$ be the closed invariant subset given by $a\in A$. Any homeomorphism $A\to B$ induces a conjugacy $M_A\to M_B$. Conversely the fixed point set is the disjoint union of $A$ and an isolated point. A homeomorphism of these fixed sets can be made to carry the extra point to the extra point by transposing two isolated points in the target if needed. Hence conjugacy recovers the homeomorphism type of $A$.

Use one choice of (7)–(8) for the entire ambient flow $M$ with singleton spectral factors as in §6. We construct paths $h_A$ varying continuously with $A$ at each fixed time. At stage $n$ visit each point $a$ of a fixed finite $1/n^2$-net of $\mathcal H$ in turn. For each visit wait at $o$ for $n^3$ time units, then take an excursion of duration $2n$ with label $a$, angle equal to the running time modulo one, and height rising linearly from zero to

$$
\max\{0,1-n\,\operatorname{dist}(a,A)\}
$$

and linearly back to zero in equal times. The schedule is independent of $A$. The fraction of elapsed time spent away from $o$ tends to zero, also at intermediate times since each excursion follows its own wait. The height speeds are at most $1/n$, and changes of label pass through $o$. These facts and uniform continuity of the quotient map give (10), including windows meeting endpoints of excursions.

All nonzero heights at stage $n$ have labels within $1/n$ of $A$. Conversely, for any label in $A$, the approximating net labels give peak heights at least $1-1/n$. Every desired height is approached on these excursions with any prescribed angle, since moving a time of at most one within an excursion adjusts the angle and costs at most $1/n$ in height. The exact limit set is therefore $M_A$.

Use (11) with these paths. The map $A\mapsto g_A$ is continuous into $H^4$ by dominated convergence in the radial integral, since the support is bounded. Moreover its $H^4$ mass below frequency $\delta\le1$ is uniformly small, with norm $O(\delta^p)$. For clarity, the local prescription of [§5 of the heat profile theorem](../EverywhereLocal/Heat.md) works with a single cutoff for this whole family. With the reference datum and late time $T$ fixed, that proof solves for a low-frequency correction by a contraction whose Lipschitz constant tends to zero with the cutoff, independently of $g_A$. The only input depending on $A$ in the contraction is the additive term

$$
\mathbf1_{|\xi|\le\delta}\, e^{T|\xi|^2}\widehat g_A(\xi),
$$

of norm $O(e^{T\delta^2}\delta^p)$ in Fourier $H^4$ weights. Thus the residual at zero tends uniformly to zero. A single small cutoff gives a common contraction ball inside the required neighborhood, and fixed points vary continuously by the contraction inequality. The associated initial data $D(A)$ are continuous in $A$ and preserve the prescribed region.

By §§5–6 these solutions have common correlations and empirical limit $\delta_{f_o}$, with velocity limit sets precisely $f(M_A)$ in the same embedding $f$ of $M$. Equality of initial data implies equality of the regular solutions, hence equality of those embedded sets and therefore $A=B$ by their height-one labels. Compactness gives the claimed topological embedding, and the fixed set argument proves (13). $\square$

## 8. All fixed spatial and physical time derivatives

The classification in §1 is unchanged if one assumes relative compactness only in $L^2$ and then observes velocity in all Sobolev orders simultaneously. Moreover in the realizations of §§6–7 no fixed-order differentiated two-point measurement at matched physical frequencies can distinguish the limiting dynamics.

Here is the precise argument. For $k\ge0$ add the observations

$$
U_{\tau,k}(x)=t^{3/4+p/2+k}(\partial_t^k u)(t,\sqrt t\,x).
$$

The derivative is taken **before** spatial rescaling. For any solution with bounded late $E_\tau$, the [full derivative theorem, Theorem 1](Hierarchy.md) gives a heat trajectory with rescaled velocity $V_\tau$ satisfying for every fixed $m,k\ge0$

$$
\|U_{\tau,k}-\Delta^k V_\tau\|_{H^m}=o(e^{-\tau/4}).
$$

Indeed the rescaled heat trajectory is bounded in $L^2$ by the order-zero estimate, hence in every $H^l$ by applying (5) for one unit of logarithmic time. These bounds control the denominators of the relative estimates after rescaling. In particular the actual rescaled velocities are bounded in every Sobolev norm. Interpolation now upgrades $L^2$ precompactness to precompactness in all fixed Sobolev orders, with the very same limits and topology. Every added observation on the limit set is $\Delta^k$ of the velocity. Compactness and the preceding estimates give the same conclusions about empirical measures and time shifts.

For the correlation assertions one can keep exactly the original data of §§6–7. The new heat trajectory in the preceding paragraph and the prescribed heat trajectory of §5 agree to $o(e^{-\tau/4})$ in rescaled $L^2$ by (4) and the order-zero estimate. Applying (5) from time $\tau-1$ gives the same error in every fixed Sobolev norm. Consequently the version of (12) with $U_{\tau+s,k}$ and $U_{\tau,l}$ holds with the leading term multiplied by

$$
(-e^s|\xi|^2)^k(-|\xi|^2)^l .
$$

The error remains $o(e^{-\tau/4})$ in $L^1$ with **any fixed polynomial weight**, uniformly over bounded lag intervals, by weighted Cauchy–Schwarz and the Gaussian tail argument of §6. Spatial derivatives insert only the corresponding frequency factors. Thus the same compact family giving (13) has common limiting spatial correlations even with arbitrary finite orders of differentiation at either time.
