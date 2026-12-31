# A sharp trace threshold for one velocity component of a three-dimensional fluid

Start an unforced, viscosity-one incompressible Navier–Stokes flow on $\mathbb R^3$ with **horizontal** velocity, $f_3=0$. Ask whether the vertical velocity at the origin returns continuously to its initial value,

$$
\lim_{t\downarrow0} u_3(t,0)=0 .
\tag{1}
$$

This is an ordinary point value at positive time. There is no rescaling, subtraction, differentiation, or choice of sampling times. The corresponding heat observation is identically zero. The examples in Theorems A and B give global regular solutions for positive times from arbitrarily small data supported in an arbitrarily small ball about the origin and smooth off the origin. The vertical initial component is the identically zero function, including at the observation point.

We prove a threshold in both analysis and topology. At $H^1$ every horizontal input passes. At the critical Besov bound $B^1_{2,\infty}$ arbitrary compact spaces of passing directions occur, but existence under restrictions on the permitted fields has a countable compactness bound. Under **any diverging loss**, however slowly increasing, every Polish space occurs, and the existence problem ranges over all increasing analytic sets. A single sequence of fields suffices at each bound by allowing different subsets. The conclusions concern actual solutions at unit parameter amplitude.

Theorem C in §8 describes how large the exceptional set of observation points can be for a single field. For $1/2<s<1$ its sharp Hausdorff dimension bound is $2(1-s)$. In the weighted spaces below, oscillation can occur on a dense countable intersection of open sets despite a dimension bound of zero.

## 1. Statements

Let $\Delta_k$ be the sharp Fourier restriction to $2^k\le|\xi|<2^{k+1}$ for $k\ge0$, and $P$ the restriction to $|\xi|<1$. For a nondecreasing sequence $w_k\ge1$ with $\log w_k=o(k)$ use the norms

$$
\|f\|_{B_w}=\|Pf\|_2+\sup_{k\ge0}\frac{2^k}{w_k}\|\Delta_k f\|_2,\qquad
\|f\|_{\mathcal H_w}^2=\|Pf\|_2^2+\sum_{k\ge0}\frac{2^{2k}}{w_k^2}\|\Delta_k f\|_2^2 .
$$

For $w=1$ these give equivalent norms on $B^1_{2,\infty}$ and $H^1$ respectively. The two weighted spaces embed continuously into every $H^s$ with $s<1$. We use real Hilbert parameters $E=\ell^2$ or a coordinate space of finite dimension. A direction is a unit vector modulo sign, with the norm quotient topology.

**Theorem A (trace and quadratic forms).**

1. Every horizontal solenoidal datum in $B_1$ with $2^k\|\Delta_k f\|_2\to0$ satisfies (1), in particular every such $H^1$ datum. For any bounded linear family $L:E\to B_1$ of horizontal solenoidal fields, the directions satisfying (1) are the common zeros of countably many quadratic forms given by self-adjoint trace-class operators of uniformly bounded trace norm.
2. Conversely every countable system of homogeneous real quadratic equations, each using finitely many coordinates, is realized exactly by (1) for a bounded linear embedding with closed image in $B_1$.
3. For every $w_k\to\infty$ as above and **any sequence** of finite-coordinate homogeneous quadratic forms $Q_n$, there is a linear isometry up to a positive scalar into $\mathcal H_w$ such that for each unit input the cluster set of the observation in the extended real line is

$$
[-A(x),A(x)],\qquad A(x)=\limsup_{n\to\infty}|Q_n(x)|.
\tag{2}
$$

In particular (1) is equivalent to $Q_n(x)\to0$, and also to the existence of a finite right limit. Every countable system of **bounded** homogeneous quadratic forms on the Hilbert space, with no compactness requirement on their operators, is realized as a common zero test. A closed embedding into $B_w$ is available separately.

In both constructions the fields have the support and smoothness properties in the introduction. The operator norm in the indicated ambient space can be arbitrarily small. For the upper bounds one only needs the local regular evolution from the datum. In the constructions all inputs in the parameter unit ball give global regular evolutions.

**Theorem B (directions and permissions).** Permit a subset $M\subset\mathbb N$ of the input fields, meaning all square summable combinations supported there. Give the space of permits the product topology. An increasing family is closed under adding permissions. An analytic set here means a projection of a Borel subset of a product of Polish spaces.

* At $B_1$ every compact metric space occurs as the entire space of passing directions. Allowing fixed auxiliary permissions as below, the possible families of permits admitting any passing direction are precisely the increasing $F_\sigma$ sets, meaning countable unions of closed sets.
* At every $\mathcal H_w$ and $B_w$ with $w_k\to\infty$, every Polish space occurs as the entire space of passing directions. The possible permit families are precisely the increasing analytic sets. For instance the question can already be whether a tree on the natural numbers has an infinite branch.

For each converse about permits one fixed system has distinguished coordinates indexed by $\mathbb N$ and auxiliary coordinates. Vary the permissions on the distinguished coordinates. The auxiliary permissions are fixed once for the family to be represented. The examples for Polish spaces have closed sets of passing directions in the norm topology. The analytic upper bound applies even without that closure.

The proof develops the azimuthal cancellation in [*A single velocity observation with arbitrary quadratic equations at infinity*](../OneCubicAndOneSensor/Sensor.md), called S. The change to time zero lets us localize the entire initial state, while the critical radial power removes the normalization of the reading. Two further points are essential. At the endpoint a uniform trace norm bound turns a continuum of times into compact quadratic constraints. With any additional spectral allowance we can let the equations themselves change across scales and pass to noncompact quadratic constraints.

## 2. The only surviving term at short times

Write $H_t=e^{t\Delta}$ and

$$
\mathcal B(v,z)(t)=-\int_0^t H_{t-s}\mathbb P\operatorname{div}(v\otimes z)(s)\,ds ,
$$

where $\mathbb P$ is the Leray projection. Fix $s_0=9/10$ and $\beta_*=3/2-s_0=3/5$. For data bounded in $H^{s_0}$ one has, uniformly on a short time interval,

$$
\begin{aligned}
v(t)&=H_t f,\qquad \|v(t)\|_\infty+\|u(t)\|_\infty=O(t^{-\beta_*/2}),\\
\|u(t)-v(t)\|_\infty&=O(t^{1/2-\beta_*}),\\
\|u(t)-v(t)-\mathcal B(v,v)(t)\|_\infty&=O(t^{1-3\beta_*/2})=o(1).
\end{aligned}
\tag{3}
$$

Indeed the free estimate follows by Fourier Cauchy–Schwarz with the Sobolev weight. The heat-projected derivative kernel has $L^1$ norm $O(t^{-1/2})$, since it is a sum of first derivatives of the heat kernel and integrals of third derivatives from time $t$ to infinity. Contraction in $\sup_{0<t\le T} t^{\beta_*/2}\|u(t)\|_\infty$ gains $T^{(1-\beta_*)/2}$. Substitution once and then subtraction of the quadratic term give the two further estimates by integration against $(t-s)^{-1/2}$. These arguments work as well in the Fourier $L^1$ norm by the multiplier estimate.

For precision about regularity, the same forward Picard iterates converge locally in $C_tH^{s_0}$ by the product estimate

$$
\|v z\|_{H^{s_0}}\le C\big(\|\widehat v\|_1\|z\|_{H^{s_0}}+\|\widehat z\|_1\|v\|_{H^{s_0}}\big)
$$

and the integrable heat derivative bound, contracting in the sum with the weighted Fourier norm. Small $H^{s_0}$ data give the global smooth positive-time solution by the forward Fourier argument of [the relative heat theorem, §4](../EverywhereLocal/Heat.md). Explicitly the envelope with weight $e^{\sqrt t|\xi|}$ obeys the bilinear bound $C|\xi|^{-1}$ times convolution of the two input envelopes. This follows by the triangle inequality and absorption of $e^{\sqrt{t-s}|\xi|}$ by half the heat decay. The bound in homogeneous order $1/2$ is a product of the two norms of order $1/2$, by $\dot H^{1/2}\hookrightarrow L^3$ and its dual. In order zero use $L^2\cdot L^3\subset L^{6/5}\hookrightarrow\dot H^{-1}$. These bounds give contraction for small $H^{s_0}$ and smoothing at positive times. The common Picard limits agree. In particular (1) is governed exactly by the limit of the quadratic term. Replacing $f$ by $-f$ leaves that term unchanged.

## 3. A trace-class bound at the endpoint

Suppose $L:E\to B_1$ is bounded. Under the change of variables $y=\sqrt t\,\xi$, $s=t\sigma$, set

$$
F_t(x,y)=t^{-5/4}\widehat{Lx}(y/\sqrt t).
$$

Then $\mathcal B(H_\cdot Lx,H_\cdot Lx)_3(t,0)$ is the corresponding time-one quadratic expression with Fourier data $F_t$. The powers cancel because the two integrations in three spatial frequencies cost $t^{-3}$ in total, time gives $t$, the derivative gives $t^{-1/2}$, and the inputs give $t^{5/2}$. On any dyadic annulus $R\le|y|<2R$, now with $R=2^j$ for any integer $j$, we have

$$
\|F_t(x,\cdot)\|_{L^2(\mathrm{annulus})}\le C R^{-1}\|L\|\,\|x\|.
$$

Indeed the change of variables costs $t^{-1/2}$ in this norm and the original annulus bound costs $\sqrt t/R$, also valid on low frequencies.

Use two annuli of radii $R,S$. At a fixed spatial point and time $\sigma$ the two heated evaluations on $E$ have operator norms bounded respectively by $C\|L\| R^{1/2}e^{-\sigma R^2}$ and the analogous expression for $S$, by Fourier Cauchy–Schwarz. Their product defines a rank-one bilinear form per component with trace norm at most the product of these bounds. Integrate against the physical kernel at time $1-\sigma$ and then over $\sigma$. The resulting trace norm is at most

$$
C\|L\|^2 (RS)^{1/2}
\int_0^1(1-\sigma)^{-1/2}e^{-\sigma(R^2+S^2)}\,d\sigma
\le C'\|L\|^2\frac{(RS)^{1/2}}{1+R^2+S^2}.
\tag{4}
$$

The kernel has finitely many components and the trace-class integrals are absolutely convergent. For fixed annuli the functionals depend continuously in norm on the point and positive time. The bound sums over all dyadic pairs, by summing the smaller radius first. Symmetrizing gives uniformly bounded self-adjoint trace-class operators $T_t$ representing the quadratic observation.

For a single datum with vanishing scaled dyadic tail the bound on each fixed rescaled annulus tends to zero as $t\downarrow0$. Dominated convergence in (4) proves the first assertion. For the operator assertion, take the weak-star cluster set of $T_t$ as $t\downarrow0$ in the dual of the compact operators. The trace-class ball is compact metrizable for this topology by separability. Evaluation against $x\otimes x$ is continuous there. Thus (1) holds precisely when the quadratic forms of a countable dense subset of that cluster set all vanish at $x$. Each is weakly continuous on the Hilbert unit ball by compactness of its operator. This proves the endpoint upper bound.

## 4. A scale-invariant interaction

Here is the adjustment of S, §§3–4 needed at the critical power. In spherical Fourier variables write $r=|\xi|$, $p=\xi_3/r$, $\theta$ for the azimuth and $e_\theta=(-\sin\theta,\cos\theta,0)$. Use complex profiles

$$
r^{-5/2+i\alpha} a_m(p)e^{im\theta}e_\theta,\qquad
r^{-5/2+i\lambda} b_m(p)e^{-im\theta}e_\theta ,
\tag{5}
$$

where $m$ is a positive odd multiple of three and $a_m,b_m$ are smooth, real, supported away from the poles and respectively even and odd. Rotation $R$ by $\pi/3$ about the vertical, acting on the argument and vector, has character $-1$ on both. Let $D_m(\alpha,\lambda)$ be the vertical value at $(1,0)$ from the two ordered cross terms in the quadratic expression. This is an integral for homogeneous profiles, with no use of these profiles alone as actual initial data.

Absolute Fourier integrals converge even after multiplying each input by any fixed power of $1+|\log r|$. Indeed the heated absolute profiles at $\sigma\in(0,1)$ have Fourier $L^1$ norms bounded by $C\sigma^{-1/4}(1+|\log\sigma|)^N$ for the corresponding power $N$. The remaining multiplier costs $C(1-\sigma)^{-1/2}$. Angular $L^2$ bounds suffice by Cauchy–Schwarz on the sphere. Small changes to either real power preserve strict integrability near zero radius and near zero time, giving analyticity in the real frequencies by holomorphic extension.

We recall the nonvanishing argument because the radial power has changed. Take input radii $r,l$, vertical cosines $p,q$, azimuthal difference $\psi$, horizontal radii $r',l'$ and output frequency $k=\xi+\eta$. Up to a nonzero factor the vertical multiplier on the two tangential vectors is

$$
-i(rp+lq)\frac{r'l'\sin^2\psi}{|k|^2}
\int_0^1 e^{-(1-\sigma)|k|^2-\sigma(r^2+l^2)}\,d\sigma .
$$

Only the pressure correction contributes. At $p=0$, $q=1/2$, $r=\epsilon$, $l=2\epsilon$, division by $\epsilon$ gives in the limit a nonzero multiple of $\sin^2\psi/(a+b\cos\psi)$ with $a>b>0$. The reciprocal denominator has Fourier coefficients $C(-d)^{|j|}$ with $0<d<1$ by the geometric series. Multiplication by $\sin^2\psi$ multiplies the coefficient of order $m\ge2$ by $(2-d^2-d^{-2})/4\ne0$. Reversing $q$ reverses the multiplier. Hence for fixed sufficiently small $\epsilon$, an even bump near zero and opposite bumps near $\pm1/2$ give a nonzero angular integral on an open set of radius pairs by continuity. Including all real powers and volume elements, the resulting function of the log radii is nonzero in $L^1$. Fourier uniqueness proves $D_m\not\equiv0$.

At time $t$ the expression is $t^{-i(\alpha+\lambda)/2}D_m$ by §3. A common $\omega>0$ allows a pair of frequencies for each $m$ with $\alpha+\lambda=-2\omega$ and $D_m\ne0$. Fix for each $m$ an $\alpha$ leaving a nonzero analytic function of $\lambda$ and avoid countably many exceptional $\omega$.

Consequently for each finite-coordinate quadratic $Q$ there is a smooth angular profile $A_Q(z)$, a finite trigonometric sum in $z$ with real frequencies, acting linearly on the parameters, such that the quadratic observation of

$$
r^{-5/2} A_Q(\log r)x
$$

is exactly $Q(x)\cos(\omega\log t)$. In fact assign a distinct $m$ to each monomial $d x_i x_j$, weight the two inputs (5) by $c x_i,c' x_j$ with $cc'=d/(2D_m)$ and add their reflected conjugates $\overline{\widehat f(-\xi)}$ for reality. Rotational invariance requires the signed azimuthal orders to sum to zero. Vertical reflection forces two even or two odd inputs to contribute zero. Thus only the designated interactions and their conjugates remain. The profile norms below are operator norms into angular $L^2$.

## 5. Prescribing the sequence of equations

For the diverging weights use $A_n=A_{Q_n}$ without restriction. At the endpoint repeat each required equation infinitely often, first multiplying each by its own fixed positive constant small enough that $\sup_z\|A_n(z)\|\le\epsilon$ for the whole list. This is possible by scaling both inputs of each interaction and reusing the same profile at every repetition. Denote the resulting forms again by $Q_n$.

Take smooth functions $0\le\chi_n\le1$ on disjoint finite intervals in $(1,\infty)$ ordered from left to right with gaps of at least one, each equal to one on an interval of length at least $n$. Put

$$
A(y,z)=\sum_n\chi_n(y)A_n(z),\qquad
\widehat f_x(r\vartheta)=r^{-5/2}\big(A(\log r,\log r)x\big)(\vartheta)
\quad(\vartheta\in S^2).
\tag{6}
$$

We specify widths and positions separately. With $D_n'=1+\sup_z\|A_n(z)\|$, stretch fixed smooth transitions so $|\chi_n'|\le1/(n(D_n')^2)$, with every higher derivative uniformly bounded for each order. Then

$$
\sup_z\|\partial_y A(y,z)\|\left(1+\sup_z\|A(y,z)\|\right)\longrightarrow0
\quad (y\to\infty)
\tag{7}
$$

and this product is bounded on the line. The widths are finite. Move each interval far enough right that on it all derivatives in $z$ and on the sphere of $A_n$ through order $n+10$ have uniform pointwise operator bounds $\le1+y$. Require this also for its scalar tangential coefficient divided by $\sqrt{1-p^2}$, possible by support away from the poles.

For the endpoint, integration on each dyadic shell gives $\|f_x\|_{B_1}\le C\epsilon\|x\|$. For diverging weights, each interval meets a bounded number of dyadic shells depending on its width, independently of position. Its contribution in any one shell to the squared $\mathcal H_w$ norm for unit parameters is at most $C(D_n')^2/w_k^2$. Hence the positions can be chosen to give total squared norm at most $\epsilon^2$. This uses only divergence, even if the required gaps are extremely large.

Write $Y=-\tfrac12\log t$. The scaled profiles of §3 have angular factors $A(Y+u,Y+u)$ with $u$ the log of the scaled radius. In the quadratic observation one can replace them by $A(Y,Y+u)$ at cost $o(1)$ uniformly for unit parameters. Indeed with two log radii $u,v$, interpolate the first arguments simultaneously along $Y+\tau u,Y+\tau v$, $0\le\tau\le1$. The derivative of the product of the two factors in angular tensor norm is bounded by

$$
C(|u|+|v|)(1+|u|+|v|).
$$

To see this, compare the supremum norms of $A$ at the two first arguments by their uniform Lipschitz bound times $|u-v|$, then apply (7). The derivative tends uniformly to zero in $\tau$ for each fixed pair by the same estimate with the supremum of (7) over the intervening interval. The absolute integrability with logarithms established in §4 now gives the replacement by dominated convergence.

Only one index can occur after replacement. Applying §4 and (3) yields

$$
u_3(t,0)=\cos(\omega\log t)\sum_n\chi_n(Y)^2 Q_n(x)+o(1).
\tag{8}
$$

On every sufficiently late plateau the cosine runs through its full range. Thus (2) holds, also when $A(x)=+\infty$, by taking a subsequence of plateaus with amplitudes approaching the limsup. At the endpoint the repeated list gives precisely the common zero test.

To test countably many bounded quadratic forms, normalize each operator to norm at most one and repeat each form infinitely often. At position $n$ restrict the chosen form to the first $n$ coordinates by orthogonal projection $P_n$. On a fixed unit vector the error is at most $2\|x-P_nx\|$, tending to zero independently of the chosen form. This proves the bounded-form assertion once the embedding and localization are established.

## 6. Localizing the fields and closing the image

The horizontal stream function $\psi_x$ of (6) is obtained by dividing the tangential Fourier coefficient by $-ir\sqrt{1-p^2}$, so $f_x=(\partial_2\psi_x,-\partial_1\psi_x,0)$. By the choice of positions the symbol of $\psi_x$ has derivatives of order $l$ bounded at large radius by

$$
C_l (1+\log r)r^{-7/2-l}\|x\|.
$$

For each order only finitely many early intervals need a larger constant. Thus $\psi_x$ is smooth off zero and rapidly decreasing there at infinity with all derivatives. In detail, a smooth dyadic partition and $N$ integrations by parts bound a physical derivative of order $j$ of a piece at frequency $R$ by $C_{j,N}(1+\log R)R^{j-1/2}(1+R|z|)^{-N}\|x\|$ at $z$. Multiply $\psi_x$ by a radial smooth cutoff equal to one near zero and supported inside the prescribed ball. The change in velocity is Schwartz uniformly for unit inputs. Its $H^1$ norm is arbitrarily small by starting all intervals far enough right, using the displayed bounds with $j\le2,N=6$ and the uniform derivative controls through order ten. This operation commutes with the rotations used in §4. Any such smooth change contributes $o(1)$ to the quadratic observation since its heated field is bounded, and integration with one other free field costs $O(t^{1/2-\beta_*/2})$ by (3).

Denote the localized map by $L_0$. It has character $-1$ for $R$. We add horizontal solenoidal fields invariant under all vertical rotations and under reflection in the horizontal plane. In the quadratic observation their cross terms with $L_0$ vanish by $R$ and their self-terms vanish by reflection.

In $\mathcal H_w$ take an isometry $J$ from $E$ using such fields. Choose one normalized smooth swirl $(-z_2,z_1,0)b(|z|)$ per spherical annulus in the ball, on disjoint annuli tending to zero. At each step impose orthogonality to all earlier choices in $\mathcal H_w$, possible by infinite dimensionality of the smooth choices on each annulus. The sum is locally finite off zero. Since $R$ is unitary the images of $J$ and $L_0$ are orthogonal. For arbitrarily small $\kappa>\|L_0\|$ take

$$
L=L_0+J(\kappa^2 I-L_0^*L_0)^{1/2}.
$$

This is the required scaled isometry.

For $B_w$, including $w=1$, choose norm-one real linear functionals $\ell_k$ from a countable dense subset of the unit dual sphere, repeating each infinitely often. On sufficiently high shells use the Fourier swirl

$$
i\kappa w_k r^{-5/2}\ell_k(x)\phi(2^{-k}r)a(p)e_\theta ,
$$

with nonzero real smooth $\phi$ supported compactly in $(1,2)$ and nonzero real even smooth $a$ supported away from the poles. This gives a real field with the two invariances. Its scaled shell norms equal $c\kappa|\ell_k(x)|$ for a fixed $c>0$. Apply the same stream localization, now with $1+\log r$ replaced in the symbol bound by $C r^{1/10}$ by subexponential growth. The change is again Schwartz, so the limsup of scaled shell norms is $c\kappa\|x\|$. Projection onto the $+1$ character on this sum and $L_0$ is $(I+R)/2$ of norm at most one. Thus the combined map is bounded below and has arbitrarily small norm by the choices of $\kappa,\epsilon$ and the starting frequencies. In both constructions $R^2$ fixes every datum, so the velocity at the sensor is vertical for all positive times. This completes Theorem A.

## 7. Topological classification

At the endpoint (4) makes the solution equations weakly continuous on the compact weak Hilbert unit ball. The condition $x_i=0$ for $i\notin M$ is jointly closed in this ball and the permit space. Impose in addition $|x_j|\ge1/k$ for some fixed $j,k$. The projection onto permits is compact. Taking the countable union gives the upper bound by homogeneity. In all cases the condition on unit vectors is Borel by taking the limit test on positive rational times in a common short interval, using (3) and continuity in time and data. This gives the analytic upper bound by projection.

Here are the converse constructions with details of the change from compact to Polish spaces. Write $H=[0,1]^{\mathbb N}$. On a compact cube $C=H$ or $H\times H$ take a countable rational unital algebra of continuous functions containing the coordinates and closed under $f\mapsto\sqrt{|f|}$, enlarged by any further countable list needed below. Choose weights $b_f>0$ with $\sum_f b_f^2(1+\|f\|_\infty)^2<\infty$. In Hilbert coordinates $x_f$ put $y_f=x_f/b_f$, $h=y_1$, and impose

$$
h(y_{f+g}-y_f-y_g)=0,\qquad h y_{fg}=y_fy_g .
\tag{9}
$$

As in S, §5, $h=0$ forces all entries zero by the square equations. Otherwise $y_f/h$ defines a positive unital rational homomorphism by the square-root property, bounded by comparison with rational constants. Its coordinate values give a point of the cube. Polynomial density identifies the homomorphism with evaluation there. The weighted evaluation with $h=1$ is norm continuous by summability, and coordinate ratios recover the point continuously from its direction. Deleting all entries for functions vanishing on a closed subset selects exactly that subset, since products of positive parts of rational affine coordinate tests separate a point from the closed set.

This proves compact universality with $C=H$ by Theorem A. For an upward closed family $\bigcup_n K_n$ with each $K_n$ closed in the binary cube, use one block (9) per $K_n$ with these deletions. For the actual entry $x_{n,i}$ of the $i$th coordinate function in block $n$, add variables with $s_{n,i}^2=s_{n+1,i}^2+x_{n,i}^2$ as in S, §6. Permit $s_{1,i}$ exactly for $i\in M$. If every block vanishes, square summability forces all new variables zero. Every nonzero block yields a binary point contained in $M$. Conversely one such block suffices by setting $s_{k,i}=|x_{n,i}|$ for $k\le n$ and zero thereafter. Theorem A applies with only finite-coordinate equations.

Now let $C=H\times H$ with coordinates $(b,z)$, and put $U=H\times(0,1]^{\mathbb N}$. Adjoin to the algebra all functions

$$
a_{j,k}(z)=\sqrt{\min(1,k z_j)-\min(1,(k-1)z_j)}\qquad (j,k\ge1).
$$

Use additional Hilbert entries $p_{j,k}$ and impose

$$
p_{j,k}=2^{-j}y_{a_{j,k}},\qquad
\sum_{k\ge1}p_{j,k}^2=4^{-j}h^2 .
\tag{10}
$$

Square each linear equality to make it homogeneous quadratic. Each row norm is a bounded quadratic form. The telescoping identity enforces precisely $z_j>0$ for all $j$ at a nonzero solution. The new entries with $h=1$ depend continuously in Hilbert norm on $U$, since each row is locally finite and the row norms have a summable square bound. No new solution with $h=0$ is possible. The directions are therefore homeomorphic to $U$, and deletions select any relatively closed subset by using its closure in $C$.

Every Polish space embeds as a closed subset of $U$. Indeed it embeds as a $G_\delta$ subset $\bigcap_j O_j$ of $H$ by the metrization theorem for completely metrizable subspaces. Take the graph of the distances to $H\setminus O_j$ clipped at one, using one for an empty complement. The graph is closed in $U$ because all the extra coordinates there are positive. This proves the Polish assertion by Theorem A. Common zeros of the bounded forms are closed on the parameter sphere, hence also on its sign quotient.

Finally represent any increasing analytic family as the projection of a closed subset of $\{0,1\}^{\mathbb N}\times\mathbb N^{\mathbb N}$ by the closed projection theorem for analytic sets. Both standard descriptive set theory results used here may be found in A. S. Kechris, *Classical Descriptive Set Theory*, §§3 and 14. The second factor embeds closedly into $(0,1]^{\mathbb N}$ by sending each natural number $n$ to $1/(n+1)$. Apply the preceding deletions to this closed subset of $U$. Include separate distinguished entries $s_i=2^{-i}y_{b_i}$ by squared linear equations. These are square summable and continuously determined at $h=1$. Permitting them on $M$ asks exactly whether some projected binary point has support contained in $M$, equivalent to membership by increasingness. In particular the sets of finite strings containing all initial segments of some infinite sequence give the branch example after numbering the strings. This proves Theorem B.

## 8. Sharp size of the exceptional set in space

There is also a sharp spatial bound without any parametrization. In this section the initial field can have more than one nonsmooth point. Let

$$
Z(f)=\{z\in\mathbb R^3\mid u_3(t,z)\ \text{does not tend to zero as }t\downarrow0\}.
$$

**Theorem C.** For horizontal solenoidal $f\in H^s$, $1/2<s<1$,

$$
\dim_{\rm H} Z(f)\le 2(1-s).
\tag{11}
$$

Equality is attained by arbitrarily small compactly supported data, even for the subset with liminf $-\infty$ and limsup $+\infty$. At $B_1$ and at every $\mathcal H_w,B_w$ of §1 the exceptional set has Hausdorff dimension at most zero. Yet at $B_1$ it can contain a dense $G_\delta$ in a prescribed ball, with positive and negative oscillations of fixed size. In $\mathcal H_w$ for diverging weights both oscillations can be infinite on a dense $G_\delta$ there. These examples may be supported inside a slightly larger ball.

**Upper bound.** The local contraction in §2 holds with $\beta=3/2-s$ in place of $\beta_*$ since $\beta<1$. In this larger range we will estimate the full nonlinear term directly. Fix $2(1-s)<\delta<1$, let $g=(1-\Delta)^{s/2}f$ and set

$$
I(z)=\int |z-y|^{-\delta}|g(y)|^2\,dy.
$$

At points where this is finite, the free heat evolution obeys

$$
|H_\tau f(y)|\le C I(z)^{1/2}
\tau^{-\beta/2}(|y-z|+\sqrt\tau)^{\delta/2}.
$$

Indeed the kernel of $H_\tau(1-\Delta)^{-s/2}$ is bounded by $C(|x|+\sqrt\tau)^{s-3}$. Use the integral of the heat kernel at $\tau+a$ against $a^{s/2-1}e^{-a}\,da/\Gamma(s/2)$, splitting at $a=\tau$. Below the split the Gaussian gives the bound and above it one integrates $C a^{(s-3)/2-1}e^{-|x|^2/(8a)}$ from $\tau$ to infinity. Weighted Cauchy–Schwarz now gives the estimate by scaling, since $\delta<3-2s$. The projected heat derivative kernel at time $b$ has absolute moment of order $\delta$ bounded by $C b^{(\delta-1)/2}$. This follows by integrating third Gaussian derivatives from $b$ to infinity, using $\delta<1$. The full solution inherits the free pointwise bound. Indeed equip the Picard iterates with the additional norm

$$
\sup_{0<\tau\le T,y}\ \tau^{\beta/2}(|y-z|+\sqrt\tau)^{-\delta/2}|u(\tau,y)|.
$$

For one factor use this norm, and for the other use the ordinary $\tau^{\beta/2}$ weighted uniform norm. At output $(t,x)$ the spatial weight of the first factor is bounded by $C((|x-z|+\sqrt t)^{\delta/2}+|x-y|^{\delta/2})$. After division by the output weight the kernel costs at most $C(t-\tau)^{-1/2}$ by the moment bound of order $\delta/2$. The time estimate therefore gains $T^{(1-\beta)/2}$. The ordinary norms are uniformly bounded, so on a sufficiently short interval the additional norms stay bounded by twice the free bound by induction. Pass to the limit at each positive time. Since the free vertical component vanishes, the exact vertical observation at $z$ is now bounded by

$$
C I(z)\int_0^t \tau^{-\beta}
\left((t-\tau)^{(\delta-1)/2}+\tau^{\delta/2}(t-\tau)^{-1/2}\right)\,d\tau
=C' I(z)t^{\delta/2+s-1}.
$$

This tends to zero. The set $I=\infty$ has dimension at most $\delta$. Indeed for any $a>\delta$ such a point has arbitrarily small balls of radius $r$ with $|g|^2$ mass at least $r^a$, by dyadic summation. Disjoint selection and fivefold enlargement give a cover at every small scale of bounded total $a$-cost. Let $a$ and $\delta$ decrease to obtain (11). The weighted spaces embed in all these Sobolev spaces.

**A localized interaction.** There exists a smooth compactly supported horizontal solenoidal $h$ with time-one quadratic observation $c>0$ at the origin. Take §4 with $Q(x)=x^2$ at $x=1$, truncate smoothly to annuli exhausting the positive radii and use absolute convergence there. Then truncate the Schwartz stream function in physical space on expanding balls, preserving the observation up to an arbitrarily small error by convergence in Schwartz norms. Vertical reflection reverses its sign.

For $\lambda=2^j$ place copies $\lambda^{1/2} h(\lambda(\cdot-z_i))$ at finitely many centers of mutual distance at least $D/\lambda$. Use either all original or all reflected shapes. If $D$ is sufficiently large the quadratic reading at time $\lambda^{-2}$ has the chosen sign and magnitude at least $c/2$ on balls of radius $\rho/\lambda$ about **all** centers for some fixed $\rho>0$, uniformly in their number. Indeed scaling as in §3 reduces this to time one. The sum in scaled variables has bounded uniform norm by disjointness of the supports. About any chosen center the other copies vanish on a ball of radius tending to infinity with $D$. Their heat evolutions tend uniformly to zero on fixed compact sets through time one by the Gaussian tail. The integrable space-time kernel of the quadratic observation gives uniform convergence on bounded observation sets by truncating its spatial integral. Use continuity for the single copy to choose $\rho$ and then $D$. Multiplying this entire level by $b>0$ multiplies the quadratic reading by $b^2$.

With $N$ copies the level has $H^s$ norm at most $C b\sqrt N\,\lambda^{s-1}$ by disjointness in $L^2,H^1$ and interpolation. Its uniform norm is at most $C b\sqrt\lambda$. Adding the level to a fixed smooth bounded earlier sum changes its own quadratic readings at time $\lambda^{-2}$ by at most

$$
C\lambda^{-1}(M^2+M b\sqrt\lambda)
$$

where $M$ bounds the earlier sum, by the kernel estimate. This tends to zero for fixed $b$ as $\lambda\to\infty$. At the new time, replacing the quadratic observation by the full vertical velocity costs at most $C\lambda^{-2}(M+C b\sqrt\lambda)^3$, which also tends to zero. Indeed the mild contraction on this short interval in the ordinary uniform norm has small parameter $C\lambda^{-1}(M+C b\sqrt\lambda)$, and two substitutions give the stated cubic error. At any previously selected positive time in a common local interval the full velocity depends continuously in uniform spatial norm on the data in $H^s$ by the contraction of §2 with exponent $\beta<1$. Choose all times inside this interval by the initial frequency choice, keeping all sums in one small $H^s$ ball, which also ensures global regularity by the order-$1/2$ argument of §2. Consequently, whenever a new level can be placed with arbitrarily small $H^s$ norm, we may require it to change all previously selected velocity outputs by at most $c2^{-n-5}$ at stage $n$. Require the total error from the earlier sum and cubic estimate at the new time to be below $c/8$. These conditions persist as bounds on total errors by summation and continuity.

**Equality in (11).** Write $d=2(1-s)\in(0,1)$. Use a nested construction on a fixed line segment, starting with one parent interval. At stage $n$ choose $b=n$ with signs alternating. For arbitrarily large dyadic $\lambda_n$ take the same integer number of children per parent so the total $N_n$ is between $\lambda_n^{d-1/n}$ and $2\lambda_n^{d-1/n}$ for $n>1/d$. For the finitely many earlier stages use one child. Place child centers at the midpoints of equal subdivisions of each parent, with child intervals of radius $r_n=\rho/\lambda_n$. All separation requirements hold with arbitrarily large margins since $d<1$. In particular the gaps can exceed four child radii. The level norm can be arbitrarily small since it is at most $C n\lambda_n^{-1/(2n)}$ at late stages. Require a summable norm budget of arbitrarily small total and impose the preceding error conditions. Take $\lambda_n$ increasing to infinity sufficiently fast. The resulting global solution has both infinite oscillations at every point of the nested intersection.

For completeness give each interval at level $n$ mass $1/N_n$ by equal splitting. For $0<a<d$ one has $1/N_n\le C_a r_n^a$. For $r_n\le r<r_{n-1}$ a ball meets at most two parents and at most $C(1+rN_n/(r_{n-1}N_{n-1}))$ children by their spacing. Its mass is at most $C_a(r_n^a+r r_{n-1}^{a-1})\le C_a' r^a$. The mass bound yields dimension at least $d$ as $a\uparrow d$. All supports fit in an arbitrarily small ball by starting with a short segment and sufficiently high frequencies.

**Dense exceptional sets.** Place one copy per level with centers in the ball such that each sign visits every basic open subset infinitely often. At $B_1$ take $b$ fixed arbitrarily small, using the error conditions above with $c$ replaced by $cb^2$. The $H^{9/10}$ norm can be made arbitrarily small at every step. Require strictly increasing dyadic indices $j$. The scaled shell norms of one level are at most $C b\,2^{-|k-j|}$ by $L^2$ for $k\le j$ and the homogeneous order-two norm for $k>j$. Summing gives the required small $B_1$ bound. For diverging weights take $b=n$ and require summably small $\mathcal H_w$ norms, possible by the same shell estimate divided by $w_k$, dominated convergence in $k-j$ and the vanishing low-frequency bound. At either bound the unions of the open observation balls for each sign beyond any given stage are relatively open and dense in the prescribed ball. Their countable intersection has the claimed oscillations by the error estimates and the Baire theorem.

The oscillations concern the right trace of one component from rough data. All flows in the examples are smooth at every strictly positive time.
