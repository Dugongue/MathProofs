# A finite experiment for a random moving sensor

A trial has four hidden quantities. They are a state $x$, a starting point $z\in\mathbb R^3$, a sensor velocity $w\in\mathbb R^3$ and a clock speed $a>0$. At displayed time $t$ the fluid has evolved for time $at$ and the sensor is at $z+tw$. We allow any dependence between the four variables.

We show that a single unknown instant suffices to identify a finitely supported joint distribution, with no compact bounds required on the numerical parameters. The sensor can move in **all three dimensions** and can pass through the same point at the same time as arbitrarily many other sensors. Even the orders of differentiation can be lost.

## 1. Statement

Let $K$ be any compact metric space of covering dimension at most $d<\infty$. Use small horizontal, solenoidal, spatially entire initial data for unforced viscosity-one Navier–Stokes on $\mathbb R^3$. There is a fixed randomized preparation conditional on each state $x\in K$. Write $V(x,y,\tau)$ for its mean vertical velocity at location $y$ and physical time $\tau$. The internal randomness of this preparation is known. The unknown probability law $\mu$ on $(x,z,w,a)$ has at most $s$ atoms. Observe the scalar function

$$
F_\mu(t)=\int V(x,z+tw,at)\,d\mu .
$$

**Theorem.** At any one unknown time $t>0$ take any

$$
H=2s(d+8)+1
\tag{1}
$$

distinct nonnegative derivative orders. The multiset of the corresponding values $F_\mu^{(j)}(t)$ determines both $\mu$ and $t$. Only the multiset and the model are needed. In particular one may take orders $0,\ldots,H-1$ and discard the labels. With $e$ arbitrary scalar replacements and $b$ erasures, $H+2e+b$ orders suffice by matching the remaining good occurrences.

One common linear family of initial fields works for all $K,d,s$ using the state selection of [Unlabelled sampling, §2](../UnlabelledSampling/Blind.md), abbreviated U. All unit inputs have identical radial energy spectra. The conclusion also holds if $V$ is the difference of two prescribed conditional mean readings with initial moments equal through any specified order $m-1$, $m\ge2$. These can use the same state selection simultaneously. Sparsity refers to the four hidden variables before the known preparation randomness. Formula (1) is an upper bound.

## 2. The independent rows

First let the states be the unit vectors $X(y)$ of U, §2 with $y$ in a finite union of rational simplices of dimension at most $d$ in the Hilbert cube. For a law and a time, annotate each atom of mass $p$ with

$$
b=(x,Y,\tau)=(x,z+tw,at),\qquad v=w/a.
$$

A row of order $j$ at this atom acts on a smooth test $V$ by

$$
p(\tau/t)^j(\partial_\tau+v\cdot\nabla_Y)^j V(b).
\tag{2}
$$

In the coordinates $t,b,v,p$ the original atom is recovered by $a=\tau/t$, $w=av$, $z=Y-\tau v$. Write $\lambda$ for the probability on $(b,v)$, omitting $t$.

Compare two experiments at $t,t'$ using a proposed matching of their order lists. Regard each matched difference as a functional on arbitrary smooth tests, allowing independent tests at distinct states. The base points $b$ and homogeneous derivative orders can be treated independently by prescribing finite jets with local polynomials and cutoffs. At a fixed order $j$ the array of coefficients of (2), after division by the multinomial factors and by $\tau^j$, is precisely

$$
t^{-j}\left(\sum_{v}p_{b,v} v^\alpha\right)_{b,\ |\alpha|\le j}.
\tag{3}
$$

Write $M_j(\lambda)$ for the parenthesized array, using the union of bases and zero masses where necessary. Its constant coordinates sum to one.

Suppose a combination of rows vanishes with coefficients $c_i$. Each side uses distinct orders. By (3), the active orders on the two sides must be identical, since each array is nonzero. For a given active order $j$ with coefficients $c_i,c_l$ on the two sides, summing constant coordinates gives

$$
c_i t^{-j}=c_l(t')^{-j}.
$$

The two lists of active coefficients are permutations. Multiplication around each permutation cycle shows that if $t\ne t'$ every active order is zero. In all cases every active order satisfies $M_j(\lambda)=M_j(\lambda')$.

Here is the dimension count including all collisions. Before any coincidences the two experiments together have at most

$$
2s(d+7)+2(s-1)+2=H-1
$$

parameters, counting the independent times. Use positive weights and distinct atoms within each law, treating smaller supports separately. If the rows are independent this suffices.

If $\lambda\ne\lambda'$ and there is dependence, the base marginals coincide. At some base the two velocity measures differ. Let $l$ be the number of atoms there from both experiments together. A nonzero signed difference on at most $l$ points is detected by a polynomial of degree at most $l-1$, by interpolation after a separating linear projection. All active orders in any relation are therefore at most $l-2$. At most $l-1$ rows are lost. But having the same $(Y,\tau)$ for those $l$ atoms already saves $4(l-1)$ parameters in the new coordinates, even ignoring equality of their states.

If $\lambda=\lambda'$ but the targets differ then $t\ne t'$. At most one row is lost and some cross coincidence of $(Y,\tau)$ saves four parameters. In every case the number of independent rows strictly exceeds the parameter dimension needed on that patch.

More explicitly, fix all list orders and the matching. On the independent locus use compact patches of the full parameter space. For each other case choose the indicated atom indices, impose only the stated linear equalities of $(Y,\tau)$, and restrict to the open set where a chosen subset of the required number of rows is independent. Independence is open since an invertible evaluation matrix on finitely many fixed tests persists, taking continuous state factors separating the finitely many states. These sets have countable compact exhaustions within the parameter charts by boundedness cutoffs and positive margins. They suffice even if an imposed coincidence later results in no actual dependence. The dimension bounds mean countable covers by Lipschitz images of bounded Euclidean subsets as in U, §4.

## 3. Space-time derivative tests from pressure

We will need the following extension of [Losing the labels while matching lower moments, §3](../UnlabelledSampling/Joint.md), abbreviated J.

**Lemma.** Let $T$ be any nonzero finite linear combination of space and time derivative evaluations at finitely many points $(Y,\tau)$ with $\tau>0$. The degree $m$ mixed vertical solution coefficient at zero data, tested by $T$, is nonzero for some horizontal solenoidal Schwartz arguments with Fourier support in any prescribed open annulus, for every $m\ge2$.

**Proof.** As in J use two waves of frequencies $k,l$ with nonparallel horizontal projections and total $\xi=k+l$ having nonzero horizontal and vertical components. Take polarizations $(-k_2,k_1,0)$ and $(-l_2,l_1,0)$. Their two-wave vertical multiplier is nonzero. Indeed the two longitudinal dot products with $\xi$ are opposite nonzero numbers, and projection off $\xi$ gives a nonzero multiple of their product times $\xi_3/|\xi|^2$. For $m>2$ use $m-2$ constant horizontal arguments with nonzero dot product with $\xi$. By Galilean translation the relevant coefficient up to a nonzero constant is

$$
e^{i\xi\cdot Y}\tau^{m-2}
\frac{e^{-r\tau}-e^{-|\xi|^2\tau}}{|\xi|^2-r},
\qquad r=|k|^2+|l|^2 .
$$

At fixed $\xi$ we can vary $r$ in an open interval away from $|\xi|^2$. This freedom is important for derivative tests, since the single heat exponential alone satisfies a differential equation.

If all these tests vanished then $T(e^{i\xi\cdot Y}\tau^{m-2}e^{-r\tau})$ would be constant in $r$ by analyticity. It tends to zero as $r\to+\infty$, even after the derivatives, because all physical times are positive. It thus vanishes identically, and then for all $\xi$ by continuity. Continuing $r$ to the imaginary axis and using Fourier uniqueness for compactly supported distributions gives $\tau^{m-2}T=0$. Equivalently, integrate the vanishing Fourier tests against the rapidly decreasing transforms of smooth compactly supported functions. Since the multiplier is nonzero on the support, this is impossible.

The passage to an arbitrary fresh annulus in J, §3 works with these derivative tests. Approximate constant arguments by waves of small frequency perpendicular to the chosen horizontal polarization. For the polynomial choices of horizontal polarizations remove any nonzero scalar normalizations. The mixed coefficient and its prescribed derivatives are real analytic in the frequencies away from zero partial sums by the finite time integrals, and continuous across zero sums by continuity of the projected derivative symbol. Time derivatives can also be taken on the unit time simplex after dilation. Removing the finite union of codimension-three subspaces leaves a connected set, so a nonzero coefficient exists in any product of open frequency balls in the annulus. Approximate these waves by bumps and use complex multilinearity to pass to real fields with reflected support. This proves the lemma.

## 4. Realizing the independent rows

Use countably many orthogonal copies of the state parameter space in the auxiliary coordinates of U. For the ordinary preparation choose copy $q\ge1$ with probability $2^{-q}$ and use the given unit state in that copy. For a contrast of order $m$ use a separate collection of copies and the parity rule of J, §2. In a chosen copy there are $m$ orthogonal slots, each with a zero and a one version on disjoint coordinates. Use fixed unit vectors in the first $m-1$ slots and the given unit state in the last. Sum the chosen versions divided by $\sqrt m$, choosing the bits uniformly with even parity in one experiment and odd parity in the other. Every product of fewer than $m$ linear functionals misses a bit in each expanded term, so all lower moments agree. The state selection is made before copying, and the preparation rule is fixed independently of the unknown law.

Fix a compact patch as in §2 with $r$ independent rows and parameter size $a_0<r$. We show that the vector of the $r$ measured differences can be kept away from zero on this patch by arbitrarily small changes of a truncated initial-field map. For any fixed parameter and unit row combination $c$ there is a state with a nonzero combined space-time derivative test $T$. A linear functional can pick out this state among the finitely many states by U, §2.

For the ordinary preparation, at zero background vary the map on a single copy by that functional times a fresh annular field. By the lemma with $m=2$ and real polarization, the second derivative of the scalar row combination can be made nonzero. For the parity pair, vary the zero versions of the first $m-1$ slots by the first arguments of the lemma and the last zero version by the state-selecting functional times its final argument. In degree $m$ exactly the mixed term remains by parity. Hence the $m$th derivative is nonzero. In each case these derivatives contain the copy weight $2^{-q}$.

At a bounded-frequency background the derivatives divided by this weight tend to their zero-background values as $q\to\infty$. Indeed the background fields in successive copies converge weakly to zero on their common bounded Fourier support. For fixed terms in the converging small-data series the multilinear Fourier kernels on that support are bounded and approximable in $L^2$ by finite sums of products. Any remaining background argument forces convergence to zero. This holds also after the indicated differentiations. On a compact positive physical time interval one can take small complex time disks and a common complex spatial neighborhood by the Fourier envelope in [Entire, §2](../UniversalSampling/Entire.md), then use Cauchy's formula. The series converges with room for differentiation in the initial data. The convergence is uniform on compact parameter sets by finite nets and the uniform bounds, as in J, §4.

For completeness choose $k>a_0+r-1$. Cover the compact parameter patch times the unit coefficient sphere by finitely many neighborhoods with such nonvanishing choices, using disjoint groups of $k$ sufficiently late copies for each. The choices persist on a sufficiently small variation box. Each chosen scalar variable affects just one copy. If the variation differential of the measured vector fails to be onto, some unit scalar combination has all first derivatives zero. In the corresponding group of $k$ variables, in each variable separately choose the first nonzero derivative order, at most two or $m$ respectively. The preceding derivative vanishes. These $k$ vanishing equations have diagonal invertible Jacobian in the chosen variables, since different copies do not interact. Their graphs project to a null set in the variation box by the count in U, §4, even allowing $a_0+r-1$ extra parameters. Off that set the $r$ equations at a zero eliminate $r>a_0$ variables and give a null projection as well. All parameter dependences needed here are locally Lipschitz, since the coded states on the simplices are Lipschitz, the time and spatial derivatives are on compact positive-time sets, and the geometric preparation sum has uniform bounds. The countable chart argument of U applies.

Thus arbitrarily small perturbations exclude zeros. Complete the radial spectrum in unused bands by U, (7). As in [Three numbers, §4](Three.md), convergence survives the derivatives by holomorphy, and it survives the preparation average by the uniform bounds. The strict minimum on the patch persists. This gives an open dense requirement in the radial family space.

## 5. Passing to compact state spaces

Intersect over all the countable choices of patches, orders, rational polyhedra, support sizes and preparation rules. The same Baire construction allows the requirements in [Three numbers](Three.md) simultaneously. To select a copy of an arbitrary $K$, apply the small-fiber approximation of U, §7. Here one exhausts pairs of laws and times with a positive lower bound on their separation in the sum of bounded Lipschitz distance and absolute time difference, using bounded closed ranges of all numerical parameters with times and speeds bounded away from zero.

In detail, approximate a map of $K$ into the cube by a map into a rational polyhedron of dimension at most $d$ with fibers of arbitrarily small diameter. The partition-of-unity construction of U gives this by recording the partition weights in fresh coordinates. Push forward just the state, retaining all other variables. Equal pushed laws would give a coupling pairing identical numerical parameters and states within each small fiber, so the original laws would be within the fiber bound. Thus separated targets remain different as pairs of law and time. The polyhedral conclusion excludes every coincidence on the patch. This condition is open on maps by compactness and hence open dense. Intersect with the countably many small-fiber conditions giving an embedding, and use the coordinate permissions of U on its closed image. This proves the theorem.
