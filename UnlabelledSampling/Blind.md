# The sharp sampling bound survives loss of every time and location label

Suppose a sensor reports only a bag of real numbers. The sampling times have been lost. The sensor may even have moved between readings, and its positions have been lost too. What can one recover about a random initial velocity?

For a family of unforced three-dimensional Navier–Stokes flows the cost of losing **all** this information is zero in the exact sampling problem below. One can fix the representation of the state space once, before the number of atoms or any of the sample labels are known.

## 1. The results

Fix a countably infinite set $T$ of positive times and a nonempty countable set $Z$ of points in $\mathbb R^3$. For instance take all positive rational times and all points with rational coordinates. Write

$$
N(d,s)=2s(d+1)-1 .
$$

**Theorem 1.** There is one linear family $L$ of horizontal solenoidal initial velocities with these properties.

* The fields extend holomorphically in space to $\mathbb C^3$. On the parameter unit sphere they have the same radial energy spectrum, and can be arbitrarily small in any prescribed finite collection of Sobolev norms. The map is a scaled isometry for kinetic norm.
* For every compact metric space $K$ of covering dimension at most $d<\infty$ one can select a copy of $K$ on the parameter sphere by coordinate permissions and the fixed decay test below. Write $u_x$ for the global regular viscosity-one flow from the corresponding field, $x\in K$.
* For **every** $s\ge1$ the following holds. Let $\mu$ be any probability law on at most $s$ points of $K$, with arbitrary real weights. At distinct times $t_i\in T$ and arbitrary points $z_i\in Z$ form the numbers

$$
\int_K u_{x,3}(t_i,z_i)\,d\mu(x).
\tag{1}
$$

The multiset of any $N(d,s)$ such readings determines $\mu$. Neither the selected times, their order, nor any of the locations have to be given. The bound is worst-case sharp over $K$, even against continuous observations of the whole law with all labels supplied.

With at most $e$ arbitrary replacements and $b$ erasures the sharp cost is $N(d,s)+2e+b$. Repetitions of **values** count with multiplicity. There is no claim that the labels themselves can be reconstructed.

We may also use unlabelled time averages at one fixed known site from a prescribed countable linearly independent family of compactly supported measures on positive time, taking distinct members.

**Theorem 2.** Allow a different unknown nonnegative delay for every atom. The law is now a probability $\nu$ on at most $s$ pairs $(x,a)\in K\times[0,\infty)$ and the sample at nominal time $t_i$ and point $z_i$ is

$$
\int u_{x,3}(t_i+a,z_i)\,d\nu(x,a).
\tag{2}
$$

Take $N(d+1,s)$ samples. The following conclusions hold simultaneously on the same copy of $K$.

1. With the nominal time attached to each reading, the entire joint law is determined. Locations can still be missing.
2. With all labels lost, the marginal law on $K$ is determined.
3. If $T$ has unique unordered pair sums, the entire joint law is determined even with all labels lost. Here $t+u=t'+u'$ must imply equality of the unordered pairs including repetitions. For instance a countable dense rationally independent clock has this property.

The bound in Theorem 2 is sufficient. We do not assert its optimality. The distinction between 2 and 3 matters. On the positive rational clock, moving every nominal time back by a common small rational amount and increasing all delays by that amount leaves every reading unchanged.

**Location variants.** For point readings each theorem also works with the same arbitrary point of $\mathbb R^3$ throughout a run. Add three readings if the point is known and the assertion is to hold simultaneously at all points. Add six if the point is unknown. In the latter case the conclusion concerns the indicated law, with no requirement to recover the point. The countable-site result needs no surcharge and permits moving sensors.

All these are exact identifications. In particular a dense clock with missing labels does not give a uniform numerical error bound. The observations come from one fixed differential equation. The permitted coordinates representing $K$ may depend on $K$ and $d$, but are common to all schedules, all orders and all support sizes.

### Why a new argument is needed

[Universal sampling, Theorems B and C](../UniversalSampling/Sampling.md) allows a choice of representation after a finite schedule is specified, or a fixed representation for generic labelled times. Generic times can miss an entire prescribed clock. And diagonal separation within each schedule would still allow collisions between two different schedules.

The [joint experiment](Joint.md) gives another version in which even the unknown joint law of state and observation point can be recovered, after cancellation through any prescribed moment order.

We use the pressure created by a disturbance very far from the sensor. The second variation in a translated horizontal direction has a universal first term involving the heat energy of that disturbance. A local correction is the linearized effect of translating the background flow. This gives Hessians of arbitrarily large rank even at a nonzero background. They let us eliminate singular coincidences as well as ordinary ones. The time labels enter only through linear relations between signed measures.

## 2. A supply of independent initial vectors

We recall precisely the ingredients used from [Universal sampling, §§4–6](../UniversalSampling/Sampling.md). Write $Q=[-1,1]^{\mathbb N}$ with metric $\sum_j2^{-j}|y_j-y_j'|$. There is a Lipschitz map $X$ of $Q$ into the unit sphere of real $\ell^2$ of the form

$$
X(y)=(w_f f(y))_{f\in\mathcal A}/D(y),
$$

where $D$ normalizes the vector. The countable rational algebra $\mathcal A$ contains coordinate polynomials and smooth cylinder bumps for basic open boxes. Every finite set of distinct $X(y)$ is linearly independent. Indeed a linear relation gives a signed measure with coefficients divided by the positive $D(y)$ annihilating all polynomials, and polynomials separate any finite set by interpolation.

There is one list of finite-coordinate homogeneous quadratics whose common unit zeros with positive constant coordinate are exactly $X(Q)$. To recall the mechanism, divide each coordinate by its weight. The equations enforce additivity and multiplicativity after further division by the constant coordinate. Power weights $w_{g^n}\ge c_g n^{-3}$ for $\|g\|_\infty\le1$ force the resulting character to be bounded. Polynomial density gives evaluation at a point. Deleting bump coordinates vanishing on a closed subset of $Q$ selects precisely that subset. Unused auxiliary coordinates are forced to vanish by their squares.

One consequence will be used repeatedly. On a finite set of distinct states any one parameter vector can be selected by a bounded linear functional $\ell$ which is one there and zero on all the others.

Use the low-frequency realization of [Sampling, §6](../UniversalSampling/Sampling.md), supported at Fourier radii at most one. We fix it once. At radii above two allow the full space of sufficiently small linear perturbations with the radial norm property in the topology of [Entire, §7](../UniversalSampling/Entire.md). This is a Baire space. The seminorms are the operator norms from parameter space into Fourier $L^2$ with weights $e^{n|\xi|}$ for positive integers $n$. Equality of angular norms on the unit sphere is a closed condition, imposed first on integrals over rational radial intervals. Smallness in finitely many norms, including enough for the prescribed Sobolev bounds, defines a relatively open set.

The low-frequency equations are equivalent on the unit sphere to $u_3(t,0)=O(t^{-2})$ as $t\to\infty$. Indeed the leading periodic quadratic expansion of [the low-frequency theorem](../OneCubicAndOneSensor/Sensor.md) is unchanged up to $O(t^{-2})$ by the added band, by [Law, §8](../ContrastThresholds/Law.md). This is the fixed decay test. Orientation means positivity of the constant coordinate. All finite-time measurements below are independent of the use of this test to specify the input set.

## 3. The remote second variation

We establish a pressure lemma on the whole space. The appearance of a third derivative of the Newton potential is related to the far-field expansion of [Brandolese and Vigneron](https://arxiv.org/abs/0706.1489). Here the background flow need not have that spatial localization. Its response to a translated perturbation contributes an additional term which we compute.

Fix a smooth small solution $u$ as above, a time horizon $T_0<\infty$ and a real horizontal solenoidal Schwartz field $f$ with Fourier support in a prescribed open annulus. Put $f_R(y)=f(y-Re_3)$, $R\to\infty$, and expand the solution from $u(0)+\lambda f_R$ as $u+\lambda w_R+\lambda^2 v_R+\cdots$. All variations are at zero. The convergent small-data series and smooth-data regularity of [Entire, §2](../UniversalSampling/Entire.md) justify differentiation. Let

$$
A_f(s)=\|\exp(s\Delta)f\|_2^2,\quad
F(t)=\kappa e_3\int_0^t A_f(s)\,ds,\quad
G(t)=\int_0^t F(s)\,ds ,
$$

where $\kappa=3/(4\pi)$. We claim, uniformly on bounded spatial sets for $0\le t\le T_0$,

$$
R^4 v_R(t,y)\ \longrightarrow\ F(t)-(G(t)\cdot\nabla)u(t,y).
\tag{3}
$$

Use the mild bilinear operator $\mathcal B$ with kernel $K_t$ for $-e^{t\Delta}\mathbb P\operatorname{div}$. If $H_t$ denotes the heat kernel and $N(y)=1/(4\pi|y|)$, its entries are

$$
(K_t)_{ijk}=-\delta_{ij}\partial_k H_t-\partial_i\partial_j\partial_k(N*H_t).
$$

Thus $|K_t(y)|\le C(\sqrt t+|y|)^{-4}$, and at large distances the leading term is $-\nabla^3 N$, uniformly for $0<t\le T_0$. Indeed $N*H_t=\int_t^\infty H_a\,da$, and for the far-field assertion the omitted derivatives integrated from zero to $t$ are exponentially small there. At $-e_3$ the latter homogeneous tensor $-\nabla^3 N$ applied to a horizontal tensor gives $\kappa e_3$ times its horizontal trace.

Write $W_R(y)=(1+|y-Re_3|)^{-4}$. We use

$$
|K_t|*W_R\le C_{T_0}t^{-1/2}W_R .
\tag{4}
$$

Within distance one use the $L^1$ kernel bound and comparability of the weights. Outside, convolve two fourth-power tails, splitting according to which distance is at least half the total distance. Both tails are integrable in dimension three.

Put $\mathcal A w=\mathcal B(u,w)+\mathcal B(w,u)$. Then

$$
w_R=e^{t\Delta}f_R+\mathcal A w_R,\qquad
v_R=\mathcal B(w_R,w_R)+\mathcal A v_R .
$$

Both are bounded by $C W_R$ by (4). Indeed the linear Volterra iterates in the weighted supremum norm have bounds $C^j T_0^{j/2}/\Gamma(1+j/2)$ by successive convolution with $t^{-1/2}$. The background is uniformly bounded and vanishes uniformly at spatial infinity on the time interval by continuity in a Sobolev space above the embedding index. Thus $w_R(t,Re_3+y)$ converges locally uniformly to $e^{t\Delta}f(y)$. For the integral term in that frame, first restrict the convolution to a bounded region and then use the integrable spatial tail.

For $y$ bounded, split the source $\mathcal B(w_R,w_R)$ into the region within $R/2$ of $Re_3$ and its complement. In the first region $R^4K_{t-s}$ is uniformly bounded and locally converges in the translated variables to $-\nabla^3 N(-e_3)$. The bound $C W_R^2$ and the preceding translated limit give exactly $F(t)$ after multiplication by $R^4$. In the complement the squared field is $O(R^{-8})$, and the integrated kernel is bounded in $L^1$. All limits are uniform as claimed.

If $|h_R|\le C W_R$ and $R^4 h_R$ has a locally uniform limit $h$, then $R^4\mathcal A h_R\to\mathcal A h$ locally uniformly. On bounded integration regions this follows from the integrable time singularity. The tail is bounded by a constant times the supremum of $u$ on that tail by (4), since $R^4W_R$ is bounded locally. The limit $h$ is globally bounded by the same weight estimate taken at each fixed point. The summable Volterra estimates therefore pass the limit through the series, giving the unique bounded solution of $v=F+\mathcal A v$.

That solution is the right side of (3). To check this, the spatially constant term contributes $-(F\cdot\nabla)u$ to the linearized nonlinearity, since the directional derivative is divergence free. The spatial derivatives of $u$ solve the homogeneous linearized equation. Differentiating $-(G\cdot\nabla)u$ supplies precisely the extra term $-(F\cdot\nabla)u$. Equivalently substitute into the mild equation using $G'=F$ and zero initial value. This proves (3).

We need also a mixed estimate. For two translations $R,S$ the polarized quadratic coefficient is bounded by

$$
C(1+|R-S|)^{-4}(W_R+W_S).
\tag{5}
$$

Indeed the first variations have product bounded by this expression by the triangle inequality. Apply (4) and sum the linearized iterates again.

### Infinite rank

Apply a finite signed space-time measure $\sigma$ supported on a compact subset of $\mathbb R^3\times(0,T_0]$ to the vertical reading. The limit of the scaled quadratic response, divided by $\kappa$, is

$$
\int_0^{T_0} A_f(s) B(s)\,ds,\qquad
B(s)=\int_{t\ge s}\left(1-(t-s)\partial_3 u_3(t,y)\right)d\sigma(y,t).
\tag{6}
$$

It is nonzero for some $f$ in **any** prescribed open annulus in each of two cases.

* For a discrete finite list of point measurements with nonzero aggregate signed weight at some time, the first term in $B$ has a jump there. The second term is continuous. One may enlarge $T_0$ slightly to keep the jump in the interior.
* For a nonzero time measure at one fixed site, write $g(t)=\partial_3 u_3(t,y)$. If $B=0$ almost everywhere, the tail of the measure equals the continuous function $\int(t-s)_+g(t)\,d\sigma(t)$ almost everywhere. Distributional differentiation shows that the measure has a density $b$ with $|b(s)|\le\|g\|_\infty\int_s^{T_0}|b(t)|\,dt$. Extend the time interval past the support at both ends for this argument. Iteration gives $b=0$, a contradiction.

In either case $B$ is nonzero in $L^1$. If all integrals in (6) vanished, concentrating real horizontal solenoidal Fourier bumps in opposite balls around frequencies of length $r$ and normalizing kinetic norm would give $\int e^{-2r^2s}B(s)\,ds=0$ on an interval. Choose frequencies away from the vertical axis for the horizontal polarizations. Analyticity and polynomial density then give $B=0$, impossible.

For such an $f$ take any finite number of translations with $R_i=2^i R$ and multiply the corresponding directions by $R_i^2$. By (3) the diagonal entries of the quadratic form tend to the same nonzero number. By (5) the off-diagonal entries tend to zero. Consequently the Hessian of the observation functional on horizontal solenoidal inputs in that annulus has arbitrarily large rank. The rescalings are only used to test rank. No large perturbation of an actual solution is needed.

## 4. Removing coincidences by varying the initial-field map

Say a parameter set has size at most $a$ if covered by countably many Lipschitz images of bounded subsets of $\mathbb R^a$. Restricting the set preserves this property. We use compact patches with this bound.

On one such patch let $F(L,p)\in\mathbb R^r$ be a vector of differences of measurements with $r>a$. The functions and their first two derivatives along finite sets of smooth field variations are continuous and locally Lipschitz in the parameter coordinates. This follows from the convergent small-data series with room to differentiate in the data, bounded time and spatial derivatives on compact positive time ranges, and Lipschitz dependence of the initial vectors. Weights enter through finite sums.

Suppose that at a bounded-frequency starting map $L_0$, the Hessian of **every** scalar $c\cdot F(L_0,p)$ for $|c|=1$ has arbitrarily high rank using finite-rank map variations with smooth Fourier support in a fresh annulus. Then arbitrarily small perturbations in that annulus eliminate every zero on the patch.

Indeed choose $k>a+r-1$. Nonvanishing of a $k$-rowed Hessian minor persists locally in $(p,c)$. By compactness take the combined span of finitely many sets of variation directions. In coordinates $b\in\mathbb R^M$ on this span write the perturbed function as $F(b,p)$. All Hessians retain rank at least $k$ for small $b$. The incidence

$$
\nabla_b(c\cdot F(b,p))=0
$$

is covered by countably many graphs in which $k$ coordinates of $b$ are Lipschitz functions of the rest and of parameters of total size at most $a+r-1$, including the unit vector $c$. Choose an invertible minor, solve the selected equations by the implicit function argument and use second countability. For parameters belonging only to subsets of Euclidean space freeze the inverse minor at the base point and use the resulting uniform contraction on a small closed ball. Its fixed point varies Lipschitzly by subtraction of the two contraction equations. The projection to $b$ is null since $M-k+a+r-1<M$, using the elementary covering estimate for Lipschitz images from lower-dimensional bounded sets.

Elsewhere the $b$-derivative of $F$ has full row rank. At a zero solve for $r$ coordinates of $b$ in the same fashion. Now $M-r+a<M$. Thus almost every sufficiently small $b$ works, without any assumption of regularity of the original coincidence equations.

**Restoring the spectrum.** First truncate any starting map above a sufficiently high radius. This stays in any prescribed neighborhood by the stronger exponential bounds. Take the new annulus above that radius, with all smooth profiles supported away from two latitude bands reserved for later use. The two opposite Fourier balls of §3 may be chosen near the equator, and translation does not change support.

Write $T_r$ for the angular map of the perturbation at radius $r$, and $\tau(r)=\|T_r\|$. As in [Sampling, (6)](../UniversalSampling/Sampling.md), replace it by

$$
T_r+J_H(\tau(r)^2 I-T_r^*T_r)^{1/2}.
\tag{7}
$$

Here $J_H$ is an angular isometry into horizontal solenoidal profiles in the reserved bands with azimuthal orders at least $H$ and Fourier reality. The summands have disjoint support. The angular norm is now $\tau(r)\|x\|$ and all required seminorms can still be made arbitrarily small. Indeed the added band is bounded in frequency and $\tau$ is bounded by a fixed constant times $|b|$ for the finite set of smooth directions.

At fixed $b$ the completion term tends weakly to zero in Fourier $L^2$, uniformly on the parameter unit ball, by the angular tail of each test function. The readings converge uniformly on compact spatial sets and compact positive time intervals to the readings without completion. For bounded Fourier support every fixed tree of the mild series has a bounded Fourier kernel on the product of the input bands, continuous in $L^2$ in the observation parameters. On a compact set uniformly approximate those kernels by finite sums of products of one-variable factors using a finite net. Every term of the difference then tests the completion against a fixed vector. The remaining series is uniformly small by [Entire, §§2 and 8](../UniversalSampling/Entire.md). Thus the positive minimum of $|F|$ on the patch survives completion. Absence of zeros is open by compactness. This proves open density in the space with radial constraints.

## 5. Which combinations of rows can disappear?

Start with any finite union $A\subset Q$ of closed simplices of dimension at most $d$ with rational finite-coordinate vertices. There are countably many such sets. Compare two candidate laws on this alphabet, using $h$ observations on each side. To account for an unknown matching, order the two lists in all possible ways. Each list uses distinct nominal times. Let the difference vector of the two ordered lists be $F$.

For a row combination with coefficients $c_i$, collect the **time measure** at each state $y$, ignoring the locations. If this is nonzero for any $y$, the Hessian condition of §4 holds for this scalar. Indeed vary $L$ by maps $x\mapsto\ell(x)f$ selecting that $y$ by §2. The scalar variation is now precisely that of §3 for the signed list of point observations on one background. Grouping by time gives the jumps in (6). The different spatial points in this list need not agree.

**No delays.** If the two laws differ, at some $y$ the two masses $p,q$ are unequal. Write $C=\sum_i c_i\delta_{t_i}$ and $D=\sum_i c_i\delta_{t_i'}$ for the chosen nominal times. Then $pC-qD\ne0$ for $c\ne0$ by comparing the Euclidean norms of their coefficient vectors on the union of the two lists. The same argument holds with a linearly independent alphabet of time measures, by comparing coefficients in this alphabet. For these averages use the single-site case of (6).

**Delays.** Write $\rho_y,\rho'_y$ for the measures on delays at $y$, including the masses of that state. The time measures are

$$
\rho_y*C-\rho'_y*D .
\tag{8}
$$

If the nominal times are known we may set $C=D$ after matching. A nonzero finitely supported signed measure on the line cannot be a zero divisor under convolution, by considering its leftmost atom. Thus $c\ne0$ gives a nonzero measure in (8) whenever the joint laws differ.

Even with unknown times, simultaneous vanishing in (8) for nonzero $c$ forces the state marginals to agree. Write $\rho=\sum_y\rho_y$, $\rho'=\sum_y\rho'_y$. Sum (8) and eliminate $D$ by convolution and cancellation, obtaining $\rho_y*\rho'=\rho'_y*\rho$. Taking total masses proves the assertion.

**Unknown times with unique pair sums.** Suppose the joint laws differ. The space of relations $c$ annihilating all of (8) has dimension at most one. For a nonzero relation, $C,D$ cannot be proportional. Otherwise cancellation and total mass one imply equality of the laws. For another relation producing $C',D'$, summing over $y$ and cancelling gives

$$
C*D'=C'*D .
$$

Regard $C,D,C',D'$ as linear forms in indeterminates indexed by the nominal times. Unique pair sums turn the last identity into ordinary polynomial equality of their products. The independent linear forms $C,D$ are coprime, so $C',D'$ are the same scalar multiple of the first pair. Distinct times within a list give the assertion for $c$.

Moreover, wherever a nonzero relation exists there must be a cross coincidence

$$
t_i+a_j=t'_{i'}+a'_{j'}
\tag{9}
$$

between two delayed observations. Indeed $\rho*C=\rho'*D$ is nonzero, so some atom occurs on both sides. This single equality will pay for the possible loss of one row.

## 6. The dimension count

For Theorem 1 take $h=N(d,s)$. Ordered pairs of $s$-atomic laws on $A$ are parametrized by $2s$ points and two weight simplices, of total size at most

$$
2sd+2(s-1)=h-1 .
$$

For arbitrary delays include $2s$ more real parameters and take $h=N(d+1,s)$, again giving size at most $h-1$. Repeated states, zero weights and coincident delays are allowed. Use bounded patches of delay variables. For the location variants add three parameters for a common known point, or six if comparing answers with two potentially different points. Increase $h$ by the same amount. The derivative test in (6) only needs the aggregate over locations.

In each case we want to exclude coincidences for pairs differing in the stated target law. This is an open restriction on the pair space and admits a countable compact exhaustion. When the row measures in §5 are independent, §4 applies with $r=h$. To make the patch assertion explicit, independence is open. Regard the rows as finite signed measures on the product of the state space and time, with the positions forgotten. Independence is witnessed by an invertible matrix of integrals against finitely many continuous functions, which persists under small changes. This also works for the fixed time measures. Thus these parameter subsets can be covered by countably many compact patches inside the independent locus.

In the last case of Theorem 2, if the rows are dependent, choose $h-1$ independent rows. Work on the open set where those rows are independent, intersected with one of the finitely many hyperplanes (9). It has size at most $h-2$, since the two delay lists are independent parameters before imposing (9). Use §4 with $r=h-1$ on a compact exhaustion. This excludes equality of the full lists there too.

There are only countably many clock and countable-site lists, finite rational polyhedra, support bounds and dimensions to treat. Baire gives **one** map $L$ for all of them. The same argument allows any further countably many open dense conditions in this space, in particular the jet conditions of [Entire, §7](../UniversalSampling/Entire.md).

## 7. All compact state spaces and the sharp lower bound

Fix $K$ of dimension at most $d$ and this map $L$. In $C(K,Q)$ approximate an arbitrary map uniformly by the partition-of-unity interpolation of rational finite-coordinate values on a sufficiently fine open cover of multiplicity at most $d+1$. The image lies in one of the sets $A$ above. For any prescribed $\delta>0$ this approximation can have all fibers of diameter below $\delta$. Indeed first truncate the given map, and in fresh tail coordinates record the individual partition weights, by assigning a different coordinate unit vector to each cover member. Equal images must share an active member. Use mesh below $\delta$.

For each fixed pair of ordered schedules, restrict to compact parameter sets with bounded delays and bounded sites where the two target laws stay a positive distance apart in a metric for weak convergence. The condition of no collision there is open. It is dense by the preceding approximations. More explicitly, push each state forward by an approximation with small fibers, leaving any delay unchanged. If the two pushed-forward target laws agree, pair the corresponding masses inside fibers, splitting atoms if needed and matching delays exactly when comparing joint laws. This gives a coupling with distances less than $\delta$ for the original target laws. Taking the bounded Lipschitz metric and $\delta$ smaller than the stipulated separation rules this out. Hence the two laws on $A$ differ as needed, and §6 precludes a collision.

Use a countable exhaustion and intersect the open dense sets. Also require injectivity, an intersection of open dense conditions by the same small-fiber construction. This gives a single embedding of $K$ into $Q$ for all conclusions at once. The image is closed and is selected exactly by the permissions of §2.

Finally [the median obstruction, Universal sampling §3](../UniversalSampling/Sampling.md) gives a compact $K_d$ on which even $N(d,s)-1$ labelled continuous scalar observations of the law cannot suffice. For the upper bound with errors, two explanations of the same bag of at least $N(d,s)+2e$ received numbers must have at least $N(d,s)$ matched occurrences that are correct in both explanations. Match equal occurrences with multiplicities before discarding the two sets of at most $e$ corruptions. The unlabelled conclusion applies to those surviving sublists. Conversely drop $2e+b$ positions from any fixed proposed labelled scheme with fewer than the claimed number of tests. There are two distinct laws with identical remaining readings by the continuous obstruction, with the empty list allowed. Erase up to $b$ disagreements and split the others into two sets of at most $e$ to produce identical data. Losing labels cannot improve this lower bound.

The case $d=0,s=1$ illustrates both the strength and the limitation of the result. A single exact number suffices even if the time and location are missing. For a fixed state at a fixed point the readings tend to zero as time tends to zero. If the clock accumulates there, one cannot have a uniformly continuous inverse on the union of these single-sample experiments for a space containing two different states.
