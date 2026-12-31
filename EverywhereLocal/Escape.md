# Five bodies and six bodies have the same law of escape exponents up to bounded reweighting

Take five equal masses in the plane with independent standard Gaussian positions and velocities. Observe growth at infinite time. In a separate experiment take six equal masses in space and observe growth at a finite-time explosion. Restrict each experiment to a compact interval with rational endpoints of interior powers and rescale that interval to $[0,1]$.

**The two joint laws of lower and upper powers bound one another by constant multiples on every Borel set.** This includes arbitrary null sets, individual atoms, the diagonal of exact limiting powers and the diffuse law left on that diagonal after deleting every atom. When the masses vary, absolute continuity of these laws is exactly Turing reducibility between the jumps of the mass ratios. This order already appears in the diffuse distribution of a single limiting power.

The joint law also detects a geometric structure. View a pair of powers as the endpoints of an interval. Among effective homeomorphisms, the ones preserving the null sets in both directions are **exactly those induced by a change of coordinates on the underlying line**. This rigidity persists after removing every atom.

These are conditional results. The dynamical input is OpenAI, [*Universal computation and algorithmic randomness in Newtonian gravity*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf), December 29, 2026, called Paper IV below. We use in particular its Propositions 10.6 and 14.1. Paper IV, Theorems 10.1 and 13.1, treats individual atoms and prescribed laws up to equivalence on selected families. Our comparison concerns the whole retained ensemble and is uniform over Borel targets. The [upstream three-body scattering construction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Symplectic-approximation-and-scattering-in-the-Newtonian-three-body-problem-December-29-2026/paper.pdf) reports computer assistance. The deductions here are measure-theoretic and use no numerical evidence.

## The experiments

Use Newtonian gravity with total mass and gravitational constant one, in dimension two or three. Let $R$ be the joined binary expansions of the positive normalized masses, choosing terminating expansions at dyadics. Let $D(t)$ be the diameter and $T$ the maximal forward lifetime. Take the lower and upper limits $u,v$ of the indicated quotient in one row.

| Regime | Bodies | Quotient | Allowed compact interval $I=[a,b]$ |
| --- | --- | --- | --- |
| Complete | $N\ge5$ | $\log D(t)/\log t$ as $t\to\infty$ | $1<a<b$, with $b<6/5$ for five bodies in space |
| Explosion | $N\ge6$ | $\log D(t)/\log(1/(T-t))$ as $t\uparrow T$ | $0<a<b$, with $a>3$ for six bodies in space |

Require $T=\infty$ in the first row and $T<\infty$, $D(t)\to\infty$ in the second. The endpoints of $I$ are rational. For example, $[17/16,9/8]$ and $[4,5]$ work in the opening comparison. Use any probability computable relative to $R$ with strictly positive continuous density for one of the volumes of Paper IV, Section 15.1. These are full laboratory or centered phase volume, laboratory energy-shell volume, regular laboratory joint volume at fixed energy and angular momentum, and centered nonzero energy-shell volume. In particular both Gaussian examples above qualify. We do not include fixed centered joints.

Retain launches of the chosen type with both powers in $I$. Optionally require a normal past (complete backward motion with all positions divided by elapsed time converging to finite vectors), or survival and unanimous decoding of a fixed word by a finite observation list as in Paper IV, Section 14.1, or both. Write $\nu$ for the unnormalized law on the triangle

$$
\Delta=\{(x,y):0\le x\le y\le1\},\qquad
(x,y)=\left(\frac{u-a}{b-a},\frac{v-a}{b-a}\right).
$$

Write $\delta$ for its diagonal measure on $[0,1]$, so $\delta(B)=\nu\{x=y\in B\}$, and $\delta_{\rm c}$ for this measure with every point mass removed. For finite measures let $\rho\lesssim\tau$ mean $\rho(B)\le C\tau(B)$ for all Borel $B$ and a single finite $C$. Write $\asymp$ for comparison in both directions and $\ll$ for absolute continuity.

**Theorem 1.** All three measures are nonzero. For two experiments, let $R_1,R_2$ be their mass oracles. For each of $\theta=\nu,\delta,\delta_{\rm c}$,

$$
\theta_1\ll\theta_2
\quad\Longleftrightarrow\quad
\theta_1\lesssim\theta_2
\quad\Longleftrightarrow\quad
R_1'\le_T R_2'.
\tag{1}
$$

Here $A'$ is the halting set relative to the oracle $A$, and $B\le_T A$ means $A$ suffices to compute $B$. In particular the equivalences hold after normalizing each law to a probability. The same statement for $\nu$ holds if one removes all its atoms, or restricts to any nondegenerate rational line segment of strictly positive slope inside the triangle, including after removing all atoms on the segment.

**Theorem 2.** Write $X=R'$. Up to bounded reweighting, $\delta$ is the output measure of a universal partial sampler with oracle $X$ and a fair random tape. A partial sampler may fail to give an infinite output. It emits nested closed rational intervals in $[0,1]$ of lengths at most $2^{-n}$ at step $n$, and a tape counts only if every step succeeds. The common point is the output. Thus for every Borel target $B$,

$$
\delta(B)>0
\quad\Longleftrightarrow\quad
\text{some partial } X\text{-sampler outputs a point of }B
\text{ with positive probability}.
\tag{2}
$$

The comparison is simultaneous for all $B$. In particular the null ideal on real outputs realizes the randomized computability notion associated with Levin and V'yugin, relative to the jump. For the degree-theoretic background see Hölzl and Porter, [*Degrees of Randomized Computability*](https://arxiv.org/abs/1907.07815). For binary sequence outputs one may use the usual computable Cantor embedding with computable inverse on its range.

## Two monotone coordinates

The key is to retain the **joint** distribution of $x$ and $1-y$. Put $P=[0,1]^2$ with coordinatewise order and $L=\{(s,t)\in P:s+t\le1\}$. A real is left-c.e. in an oracle if it can be approximated from below by an increasing sequence of rationals using that oracle. For right-c.e. use decreasing approximations. A computable probability in the stated oracle convention has uniformly left-c.e. probabilities on effectively open sets.

A lower sampler, with oracle $X$ and random tape $\omega$, starts at $(0,0)$ and increases its coordinates by rational lower bounds, clipping to the square. Count every tape by taking the coordinatewise supremum, even if only finitely many bounds are emitted. A universal lower sampler chooses among all programs by a prefix code of positive weight for each, ignoring malformed instructions. Denote its law by $M_X$. It dominates the law of every lower sampler up to a constant depending only on the program. All the measures and success sets used here are Borel by countable tests on finite computations.

We prove the stronger simultaneous comparison, with $J(x,y)=(x,1-y)$,

$$
J_*\nu\asymp M_X|_L .
\tag{3}
$$

Separate one-dimensional sampling of the marginals would lose the diagonal entirely.

**Sampling lemma.** A probability $m$ on $P$ is the law of a lower sampler in $X$ if the measures of finite unions of rational strict upper rectangles are uniformly approximable from below in $X$. Each rectangle can constrain either or both coordinates by strict lower bounds.

For $p\in P$ let $O_p$ require strict improvement over every positive coordinate of $p$, leaving zero coordinates free. Enumerate dyadic finite probability laws $\alpha$ on dyadic points of $P$ satisfying

$$
\alpha(S)<m\left(\bigcup_{p\in S}O_p\right)
\tag{4}
$$

for every nonempty subset $S$ of their support omitting the origin. The tests are finite strict comparisons of lower approximations. Include the point mass at the origin.

Write $\uparrow S$ for the points coordinatewise above at least one member of $S$. Any two listed laws have a common listed upper bound for stochastic order, meaning each can be coupled below it coordinatewise. Here is a proof giving the required approximation property as well. Round a point of $P$ down in each positive coordinate to the largest strictly smaller nonnegative multiple of $2^{-n}$, leaving zero fixed. In the resulting law, first multiply the mass at each nonzero grid point by $1-2^{-n}$ and round down to a multiple of $2^{-4n}$. Assign the remainder to the origin. Call the result $\beta_n$. Each preimage of a nonzero grid point $p$ lies in $O_p$. Strict thinning gives (4), and the total alteration after rounding the coordinates tends to zero. For any fixed finite $S$ as above,

$$
\liminf_n\beta_n(\uparrow S)\ge m\left(\bigcup_{p\in S}O_p\right),
$$

since each point in the union rounds above some member of $S$ eventually. Thus for every fixed listed law $\alpha$ and all sufficiently large $n$, $\alpha(S)\le\beta_n(\uparrow S)$ for every subset of its support, including those containing the origin. These inequalities are sufficient for a monotone coupling by Hall's marriage theorem after splitting dyadic masses into equal units.

The $\beta_n$ need not be found from $m$ directly. Search the enumeration for successive common upper bounds of the current law and the next listed law, testing finite dyadic couplings exactly. One can use the list discovered through each successive time stage, so repetitions or a finite list pose no problem. Realize this increasing chain on a single tape by refining dyadic cylinders and matching the equal units in each coupling. This is a lower sampler. For every finite union $U$ of strict upper rectangles, each listed law gives it mass at most $m(U)$ by applying (4) to support points in $U$, unless $U=P$ when this is automatic. Meanwhile $\beta_n(U)\to m(U)$ by eventual inclusion of every point of $U$ under rounding and the vanishing alteration. The chain dominates every $\beta_n$ eventually for each fixed $n$. An increasing sequence enters $U$ if its supremum belongs to $U$. Consequently the law of the supremum agrees with $m$ on all these upper sets, which determine the distribution. This proves the lemma.

## The upper comparison

We need an extension of the two normalized coordinates to **all** launches whose strict upper tests are effectively $\Sigma^0_2$ relative to $R$. Using the retention event itself in those tests would introduce an unnecessary extra jump.

For complete motion consider all rational observations $t>n$ before the endpoint and use the quotient in the table. For explosions choose an integer $k>b/a$. Use all rational pairs $0<t<t'<T$ with

$$
D(t)>n,\qquad D(t')>D(t)^k,\qquad 0<t'-t<1,
$$

and use the observed value

$$
w(t,t')=\frac{\log D(t)}{\log(1/(t'-t))}.
$$

On every retained explosion the lower and upper limits of these observations, with cutoff $n\to\infty$, are exactly $u,v$. Indeed choose $\epsilon>0$ such that $k(a-\epsilon)>b+\epsilon$. All first times tend uniformly to $T$ since the diameter is bounded on earlier compact time intervals. Near $T$ the diameter lies between $(T-t)^{-(a-\epsilon)}$ and $(T-t)^{-(b+\epsilon)}$. Hence

$$
T-t'<(T-t)^{k(a-\epsilon)/(b+\epsilon)}=o(T-t).
$$

This gives uniform vanishing error in the quotient. Conversely any sufficiently late rational first time admits a qualifying later rational time once its diameter passes the cutoff. Continuity supplies rational times near both extremes. This uses the passage-time idea of Paper IV, Lemma 15.5, with a power gap adapted to the whole interval.

Normalize each observed value $w$ to $z=(w-a)/(b-a)$. For each of $z$ and $1-z$ take the supremum of rational $r\in(0,1)$ for which **some** integer cutoff $n\ge2$ admits **no** observation with the indicated value strictly below $r$. Include zero as default. On retained launches the answers are $x,1-y$. For each fixed $n,r$ a violating observation is effectively open relative to $R$ by finite-time flow evaluation (Paper IV, Lemma 2.6). Thus each strict upper test on the extended coordinates is a countable effective union of effectively closed sets. Finite unions and intersections retain this form. Their probabilities are uniformly left-c.e. in $R'$ by Paper IV, Lemma 9.1, or by taking increasing finite unions and using the jump to compute their closed-set probabilities.

The sampling lemma now represents the extended law by a lower sampler in $X$. Restriction to retained launches only decreases its values on Borel sets. This proves $J_*\nu\lesssim M_X|_L$.

## The lower comparison

We spell out the dynamical input used here. In the specified launch settings Paper IV, Proposition 14.1, supplies a rational affine normalization of an interval of the conserved scalar $H_c|J_c|^2$ to $(0,1)$, using centered energy and angular momentum. Use the binary digits $\omega$ of that normalized number as an operand. For one fixed admissible forward schedule there is a constant $c>0$ such that every Borel set of nondyadic inputs contributes at least $c$ times its length to the launch probability of the prescribed behavior, provided the schedule realizes that behavior there. The behavior can be a Borel relation between the input, the type and the powers. This bound is inside a compact region and includes a normal past and the optional observation requirement. Dyadic inputs have zero length, so ordinary fair-tape probabilities can be used in this lower bound.

The schedules needed here are those in Paper IV, Propositions 10.3 and 10.6 and Lemma 10.5. Around a given interior power one can take a sufficiently small closed dyadic interval and realize the lower and upper limits of a single infinite stream of dyadics there, generated with oracle $Y=R\oplus\omega$. Around two distinct ordered interior powers one may use two sufficiently small disjoint ordered intervals and realize the lower limit of the first stream and the upper limit of the second. Supply fixed dyadic mass components by finite advice as in Lemma 10.5. In both cases the schedules are uniform for fixed programs and intervals. These are precisely the nonzero slope cases, and each row of the table stays strictly inside the corresponding available range. In the two-interval case the period list is chosen for the two powers together.

Let $(s,t)$ be the output of the universal lower sampler in $X$ on tape $\omega$. On the event $s+t\le1$ we want the two powers

$$
l=a+(b-a)s,\qquad r=b-(b-a)t .
$$

The lower bounds on $l$ and upper bounds on $r$ are enumerable in $Y'$ since that oracle uniformly computes $R'$ and the input tape. We next turn these into streams using $Y$ alone.

For targets in disjoint local intervals use the one-sided limit lemma of Paper IV, Lemma 10.4, after clipping the values to the respective intervals. A lower enumeration in $Y'$ gives a $Y$-computable dyadic stream with that lower limit, and an upper enumeration gives one with that upper limit. We need some care when both targets are in the same local interval, especially at equality.

**Synchronizing two bounds.** Let $[c,d]$ be that dyadic interval. Clip the target bounds into it. At stage $n$ approximate $Y'$ by the increasing finite stage enumeration using $Y$. Run a joint enumeration of the lower and upper bounds from the beginning for $n$ steps with these answers. Stop before any query exceeding the least index newly added at stage $n$, using $n$ as threshold if none was added. Maintain a closed interval starting from $[c,d]$. Intersect with each further closed bound, stopping before the first empty intersection. Use dyadic bounds, obtainable by outward rounding at increasing precision. Emit both endpoints of the resulting interval in order.

On a tape where $c\le l\le r\le d$, each fixed finite correct computation is eventually reproduced at every stage. The thresholds tend to infinity and no correct prefix conflicts. Thus both emitted endpoints eventually lie within any prescribed enlargement of $[l,r]$. Furthermore there are arbitrarily late stages at which every oracle answer used is correct. Indeed, after any stage choose the least index that will ever enter later and take its entry stage. All smaller indices then have their final status, as does this one. If the enumeration stabilizes, use all sufficiently late stages. On those correct stages the emitted interval contains $[l,r]$. Its endpoint stream therefore has lower and upper limits exactly $l,r$, including when $l=r$. This avoids spurious excursions caused by combining two independently approximated bounds.

The local intervals and ordered pairs of intervals just described cover the compact triangle $a\le l\le r\le b$ by relative interiors of their regions of applicability. They may extend beyond $I$ within the available open power range. Take a finite subcover and partition the successful tapes into Borel pieces by the first applicable region. Fix a Borel set $B\subset L$. Inside each piece further restrict to tapes whose output belongs to $B$. The stream construction and the uniform comparison of Proposition 14.1 give a lower bound for $(J_*\nu)(B)$ by a fixed positive constant times the fair probability of this restricted piece. The constants depend only on the finitely many programs and regions. Taking the maximum of these bounds, hence at least their average, gives

$$
(J_*\nu)(B)\ge c_* M_X(B)
$$

with one $c_*>0$ for every $B$. No disjointness of the physical realizations across different schedules is required. This completes (3). In fact the lower bound holds inside a single compact subset of the chosen launch manifold by taking the finite union of the compact regions.

## Exact limiting powers and partial samplers

Let $P_X$ denote the output subprobability of a universal partial sampler, obtained by assigning positive prefix weights to all programs and enforcing the interval convention. It dominates each such output law. On the diagonal the lower sampler has coordinates $(z,1-z)$. A partial sampler can run the lower sampler and use successive lower estimates $s_n,t_n$ to enclose $z$ in $[s_n,1-t_n]$. Wait for each requested precision and reject inconsistent intervals. On the diagonal this always works, so the restriction of $M_X$ to that edge, projected to $z$, is dominated by a constant times $P_X$. Conversely every successful nested-interval sample gives increasing lower bounds for $z,1-z$ from the two endpoints. The same procedure with defaults on failure defines a lower sampler on all tapes. Equation (3) proves

$$
\delta\asymp P_X .
\tag{5}
$$

This proves Theorem 2. The argument also applies on every rational segment in Theorem 1. In $J$ coordinates the segment has parametrization $(a_0+b_0 z,c_0-d_0 z)$ for $0\le z\le1$ with positive rational $b_0,d_0$. Lower bounds on these two coordinates give lower and upper bounds for $z$ by inversion. Conversely nested enclosures of $z$ give increasing bounds on both coordinates, clipping to the square. The resulting parameter law is again comparable to $P_X$. In particular each such segment has positive diffuse mass, since a partial sampler can simply output a uniform real.

## Recovering the oracle order without atoms

If $X_1\le_T X_2$, simulation of the universal lower sampler for $X_1$ by a program for $X_2$ and (3) give bounded domination of the full joint laws. This passes to restrictions. It also passes to their diffuse parts by removing the countable union of the two sets of atoms before applying the bound.

Conversely fix any binary sequence $A$. Define a compact set of reals by the base-four expansions

$$
C_A=\left\{\sum_{n\ge1}(2A_n+\omega_n)4^{-n}:\omega_n\in\{0,1\}\right\}.
$$

For $A=X_1$ a partial sampler in $X_1$ can use fresh fair bits in this formula. The resulting law is nonatomic, since every real has at most two expansions. Hence $P_{X_1}$ gives $C_A$ positive mass even after all its atoms and all base-four endpoints are deleted.

If $P_{X_2}$ gives positive mass to $C_A$ away from the endpoints, then $A\le_T X_2$. Indeed on a positive measure set of tapes a single program computes every bit of $A$ by refining its output intervals until the relevant base-four digits are forced and reading their high bits. There is a finite input cylinder on which these successful tapes have conditional measure greater than half, by the density theorem. Hardwire that cylinder and, for each requested bit, enumerate the subcylinders on which the program reports either value. The weight of each answer is approximable from below in $X_2$. The first answer to exceed half the cylinder is correct. This argument does not require effective recognition of the successful tapes.

By (5) this proves the reverse implication even from absolute continuity on the diffuse diagonal alone. Absolute continuity of the joint laws implies absolute continuity of the diagonal restrictions, and the diffuse joint laws restrict there to the diffuse diagonal measures. The same reasoning using the segment coordinate proves (1) on each of the stated segments. Whenever reducibility fails, the compact coding set gives positive diffuse mass for the first law and zero diffuse mass for the second. For the laws with atoms, remove the countable base-four endpoints to obtain a Borel witness.

## Which orders occur?

Already five planar masses with standard Gaussian initial data realize every Turing degree above or equal to the ordinary halting degree in (1). Here are the details of the jump inversion argument so that the range of the assertion is explicit.

Let $B\ge_T 0'$. Build a sequence $R_0$ by finite extensions. At stage $e$, ask $0'$ whether some extension of the current prefix forces machine $e$ with that oracle to halt on its own index. This is an existential finite-computation question. If yes, take the first witnessing extension in a fixed search, and otherwise keep the current prefix. Append the bit $B(e)$. The construction in $B$ decides every jump question for $R_0$, so $R_0'\le_T B$. Conversely $R_0'$ computes both $0'$ and $R_0$, hence can replay the extension choices and read the appended bits. Thus $B\equiv_T R_0'$.

Encode $R_0$ in a real $z$ by base-four digits $1+(R_0)_n$. The encoding and its inverse are computable, with gaps between the possible digit cylinders. Use masses

$$
\tfrac15+\tfrac{z}{20},\quad \tfrac15-\tfrac{z}{20},
\quad \tfrac15,\quad\tfrac15,\quad\tfrac15 .
$$

Their joint binary oracle is Turing equivalent to $R_0$. For a noncomputable $R_0$ the varying masses are nondyadic and repeated strict comparisons recover their bits. For a computable $R_0$ any fixed dyadic exceptions have computable expansions as well. This proves the claimed range. The order is visible using only the diffuse distribution of one long-time growth exponent, with all point masses discarded. In fact the five masses above may be replaced by arbitrarily small perturbations of the equal-mass vector by scaling the two opposite perturbations by the same positive rational less than one.

## The law recovers interval inclusion, even without atoms

Regard a point $(x,y)$ of $\Delta$ as the interval $[x,y]$. Write $\nu_{\rm c}$ for the measure obtained by removing the point masses of $\nu$. A continuous map is called $X$-computable if arbitrarily accurate evaluations can be obtained uniformly from the oracle $X$ and arbitrary-precision input coordinates.

**Theorem 3.** Suppose $F\colon\Delta\to\Delta$ is an $X$-computable homeomorphism with $X$-computable inverse. For either $\rho=\nu$ or $\rho=\nu_{\rm c}$,

$$
F_*\rho\ll\rho
\quad\Longleftrightarrow\quad
F_*\rho\lesssim\rho
\quad\Longleftrightarrow\quad
I_1\subseteq I_2\ \Longrightarrow\ F(I_1)\subseteq F(I_2).
\tag{6}
$$

In particular $F$ preserves the null sets in both directions exactly when there is a homeomorphism $h$ of $[0,1]$ such that, as sets,

$$
F([x,y])=h([x,y])\qquad (x\le y).
$$

For either choice of $\rho$, the density ratios between $F_*\rho$ and $\rho$ are then bounded in both directions. This classifies even the transformations preserving only the diffuse measure class, among the specified effective homeomorphisms.

**Proof.** Use the coordinates of $L$ from (3) and conjugate $F$ by $J$. Shrinking an interval increases these two coordinates. If the conjugated map is increasing for the coordinatewise order, its value on the successful tapes of the universal lower sampler is itself obtainable by a lower sampler. Evaluate the map on each successive rational lower approximation while it lies in $L$, to increasing precision, and retain running maxima of certified rational lower bounds. Use clock stages so that an approximation is evaluated again even if the input never changes. On tapes with limit in $L$, every approximation lies there and continuity gives the correct result. On other tapes keep the bounds already obtained if the input leaves $L$. Equation (3) gives bounded domination. For the diffuse law use injectivity to see that the pushforward of the diffuse part is nonatomic, so the atoms on the right can be discarded.

Suppose order preservation fails. Some output coordinate $f$ strictly decreases between comparable input points. Moving first along one coordinate and then along the other stays in $L$. Thus there is a decrease along one coordinate separately. By continuity and approximation from the interior there is a closed rectangle inside the interior of $L$ with rational endpoints, written $[a,b]\times[c,d]$ after permuting the input coordinates, such that

$$
\min_{c\le t\le d}f(a,t)>\max_{c\le t\le d}f(b,t).
$$

Choose a real $q$ in this gap that is right-c.e. in $X$ and not left-c.e. in $X$. For instance put the halting bits of $X'$ into ternary digits $0,2$, reflect this left-c.e. noncomputable real and rescale by rational constants into the gap. It cannot have both one-sided approximations because those give a computation, and the separated ternary encoding recovers $X'$.

The measure $M_X$ gives zero mass to the hyperplane where the corresponding output coordinate equals $q$. Otherwise that coordinate would enumerate the strict rational lower cut of $q$ on a positive measure set of tapes. Restrict to a cylinder where more than half succeed. Enumerate a rational once the tapes reporting a lower bound strictly larger than it occupy more than half the cylinder. This recovers the lower cut in $X$, a contradiction.

Nevertheless the inverse image of this hyperplane has positive **diffuse** measure. Use a fair tape to sample $t$ uniformly in $[c,d]$ and take

$$
s(t)=\min\{s\in[a,b]: f(s,t)\le q\}.
$$

The value exists and satisfies $f(s(t),t)=q$. For rational $p\in[a,b]$ the inequality $s(t)>p$ holds exactly when $\min_{a\le s\le p}f(s,t)>q$. This is semidecidable in $X$ and the tape. Indeed strict lower bounds on the minimum are certified by finite covers of the compact interval by evaluation neighborhoods, and $q$ is approximable from above. Thus $(s(t),t)$ is obtainable by a lower sampler. Its distribution has no atoms because of its uniform second coordinate. By (3) the inverse image has positive mass even after deleting the countable set of atoms of the physical law. This contradicts either absolute continuity assertion.

Finally a bijection preserving inclusion both ways permutes the minimal intervals, which are the singletons. Its restriction to the diagonal induces a homeomorphism $h$ of $[0,1]$. The points of each interval are exactly its singleton subintervals, so its image is forced to be the set of their images. Conversely such a map and its inverse preserve inclusion. This proves (6) and the classification.
