# Removing every timestamp

A scalar record can be sampled without knowing the sample times if we retain its derivative at the same instant. For the mean velocity records below, even the origin of time is encoded in the resulting plane curve. There is no prescribed set of possible times. Simultaneous sampling of the two channels is essential to this argument.

## 1. The observation theorem

Use the families in [An unknown continuum of clock speeds](Speed.md), with the sequence there chosen at least $1/\log(d+2)$. In the moving case use bounded velocities. Write $V_\mu$ for the record of a visible law. For stationary sensors visibility means positive probability of nonzero input. More generally two laws are equivalent if their difference fails condition (6) there, so they give identical joint laws of speed, input and current position away from zero input at every real time. This means equality of the entire joint laws away from zero input in the stationary and scalar drift cases by [Motion, §7](Motion.md).

Allow an additional unknown real function $b$, analytic in a neighborhood of each point of $[0,\infty)$. The measured signal is

$$
F(t)=V_\mu(t)+b(t).
$$

We observe the unordered set of simultaneous pairs

$$
\mathcal C_F(T)=\{(F(t),F'(t)):t\in T\},
$$

where the two coordinates are identified, but the times are lost. The derivative is with respect to displayed time and includes the derivative of the additive disturbance.

**Theorem 1.** Let $T$ be any infinite bounded set of distinct positive real times. Among visible laws, the set $\mathcal C_F(T)$ determines the law up to equivalence and determines $b$ exactly. More strongly, two inequivalent explanations, including different disturbances, have only finitely many common pairs on any two bounded time intervals. Arbitrarily many sample times can be discarded as long as infinitely many distinct times survive.

For a zero record without disturbance the unique observed pair is $(0,0)$. The determination of the disturbance in the theorem assumes visibility. For instance two translated analytic disturbances alone could describe the same arc.

## 2. Why even a singular contact determines the clock

A visible signal is smooth from the right at zero and analytic at positive times by Speed, §§1 and 5. Its Taylor series at zero has radius zero by the lower bound there, which is unaffected by an analytic summand. In fact a bound by $C^{d+1}(d!)^\sigma$ with $\sigma<2$ would imply $g_d\log(d+2)\to0$ for the underlying record. Thus at every finite nonnegative time some derivative of strictly positive order is nonzero. At positive times this follows by analytic continuation, since local constancy would imply constancy down to zero. Every level set is finite on a compact time interval by Taylor expansion and compactness. In particular infinitely many sample times give infinitely many different pairs.

Consider two such functions $F,G$ with infinitely many distinct common pairs on bounded intervals. Pass to a subsequence of distinct matching values with times tending to $t_0,s_0\ge0$. Take a fixed side at each limit and discard occurrences of the limits themselves. Let $c=F(t_0)=G(s_0)$ and let $p,q$ be the first strictly positive orders with nonzero derivatives. On the chosen sides the differences from $c$ have the same sign $\sigma$. In the nonnegative distance $h$ from $t_0$ we have

$$
F(t_0\pm h)-c=\sigma h^p A(h)
$$

with $A$ smooth and positive near zero by Taylor's integral formula. Invert the smooth coordinate $h A(h)^{1/p}$, whose derivative is positive at zero, and do the same for $G$. With $g=\gcd(p,q)$ this gives smooth one-sided parametrizations $t(r),s(r)$, starting at $t_0,s_0$, of respective leading displacement orders $q/g,p/g$, such that

$$
F(t(r))=G(s(r))=c+\sigma r^{pq/g}.
$$

The matched pairs correspond to a sequence of common $r$ tending to zero, since the value fixes $r$ and each branch is injective. Hence $F'(t(r))-G'(s(r))$ is flat at zero, meaning that all derivatives vanish. Indeed a first nonzero Taylor coefficient would exclude such a sequence of zeros. Differentiating the exact value identity gives

$$
F'(t(r))(t'(r)-s'(r))=
(G'(s(r))-F'(t(r)))s'(r).
$$

The first factor on the left has finite order $(p-1)q/g$, so $t'-s'$ is flat. Thus $t-t_0$ and $s-s_0$ agree to all orders, in particular on their leading sign and power. The Taylor series of $F$ at $t_0$ and $G$ at $s_0$ agree coefficient by coefficient. Otherwise the first differing term composed with this common displacement would still have finite order.

Exactly one zero endpoint is impossible, by the different Taylor radii. If both endpoints are positive the translated analytic germs coincide. They continue along the real line until the first argument reaches zero. If the other argument were still positive, the coincidence would give an analytic extension at zero, again impossible. Thus the translation is zero. Whether we started at two zero endpoints or reached them by continuation, the Taylor series at zero agree.

Now the jets of the difference of the fluid records have an analytic bound, since the difference of the disturbances is analytic at zero. The growth assertion of Speed applied to the signed difference forces equivalence. The records therefore coincide, and the disturbances agree first by their convergent Taylor series and then by analytic continuation.

Visibility of each competing signal matters with arbitrary analytic disturbance. A visible $F$ restricted to $t>1$ has the same pairs as the disturbance $G(s)=F(1+s)$ with zero fluid record at $s=t-1$. For the undisturbed model, or for polynomial disturbances, one can include zero fluid records as competitors to a visible one. The proof works unchanged at a nonconstant polynomial competitor since it continues in both directions indefinitely. A constant competitor gives only a single pair.

## 3. Two sharp distinctions

**A single coordinate.** Even in a fixed positive time window of nonempty interior with no disturbance, observing the values alone cannot identify all laws. Fix unit speed, a site, and a nonzero input. Mix this input with zero using any weight in $(0,1)$. The records are distinct scalar multiples of one nonconstant analytic function. Take a closed subinterval where its derivative has strict sign. The interiors of the ranges for two sufficiently close distinct weights overlap on an open interval. Every infinite subset of that overlap has two realizations by distinct times inside the prescribed window. The same proof works on the unit sphere by varying the mixing weights between two different unit inputs and using a subinterval of strict monotonicity for an interior weight.

**Uncalibrated derivative units.** Suppose the second reading is $a_0 F'(t)$ for one unknown constant $a_0>0$. This is the ordinary pair of the function $F(a_0 s)$ at $s=t/a_0$. Dilation multiplies both the trial speed and the sensor velocity by $a_0$ and replaces the disturbance by $b(a_0 s)$. The theorem identifies exactly this rescaled explanation modulo equivalence. Conversely an inverse change of units leaves the pairs unchanged. If the conditional mean speed on nonzero trials is known, its observed rescaled value gives $a_0$ and the ambiguity disappears. There is no remaining free shift of the time origin.

## 4. A finite guarantee away from the initial time

Fix a finite-dimensional input subspace, an atom count bound $l$, compact bounds on locations and velocities, a compact positive interval of speeds, a compact positive observation interval and an integer $D\ge0$. Allow arbitrary probability laws on at most $l$ atoms within those bounds in the stationary or planar model. Allow any polynomial disturbance of degree at most $D$.

**Theorem 2.** There exists an integer $M$ depending only on these bounds and the family such that **any** $M$ distinct observation times in the interval suffice among visible explanations. This holds even if repetitions of the same pair are collapsed. No spacing or lower weight bound is required. Every individual law has a finite speed set, so the entire interval of possible speeds is allowed in specifying the parameter bounds.

Indeed the positive-time solution and its time derivative in the readings are jointly real analytic in the finite-dimensional input coordinates, time, position, speed and velocity on a neighborhood of the compact parameter range. To see this use the sector contraction in [the stationary sensor proof, §2](../UnlabelledSampling/Sensor.md). The iteration is polynomial in the input at each stage and converges locally uniformly also for complex input near the real ball by strict smallness. On a small disk about a positive time the Fourier exponential weight allows a fixed neighborhood of complex positions and hence of the affine moving positions, uniformly on compacta. This gives the joint assertion by holomorphic convergence, including derivatives by shrinking neighborhoods.

Enlarge the location and velocity bounds to boxes in their respective spaces. Cover the compact ranges by finitely many closed boxes of analyticity. Thus all the reading functions are definable in the real field with restricted analytic functions, including arbitrary polynomial coefficients as extra parameters. For the facts used here see [Gabrielov on projections](https://www.math.purdue.edu/~gabriea/ProjectionsOfSemianalyticSets.pdf) and [Valette on uniform finiteness](https://guillaume-valette.u.matinf.uj.edu.pl/images/articles/subanalytic.pdf).

For each pair of explanations consider the set of times $t$ in the interval for which there exists a time $s$ in the interval at which the second pair equals the first pair at $t$. These sets form a definable family by projection. The number of connected components of each fiber has a common finite bound by cell decomposition with parameter coordinates first. For two distinct visible explanations modulo equivalence, the fiber is finite by Theorem 1 and finiteness of individual level sets. Its cardinality is therefore bounded by that same integer. Take $M$ one larger. The argument counts matched **times** on the first curve, so coincident readings need no separate multiplicity rule. The bound is existential. It gives no tolerance to perturbations of the measurements.

## 5. Two applications with identical radial spectra

Choose the radial version of Speed. The following two conclusions hold for this **same** family. In each trial the initial velocity is chosen on the unit input sphere, so the kinetic energy in each radial band is fixed. We can also impose zero mean initial velocity in every experiment.

**Four-coordinate mixtures.** Use as inputs a finite set of orthonormal four-coordinate vectors with entries $\pm1/2$, each with both signs equally likely, and choose the vector uniformly. From any observations in Theorem 1 with scalar drift we recover the input marginal, hence its second moment

$$
X=\int x\otimes x\,d\mu=P/r,
$$

where $P$ is the projection onto their span and $r$ its dimension. Speed, location and drift can be arbitrarily dependent on the choice within the stated bounds. In particular, for a graph take a center on a full four-coordinate Hadamard basis in dimension $D$, and at each vertex a subset of size $r$ of a possibly different such block basis in the same dimension. Require distance one on edges for the recovered second moments, using half trace norm. This is equivalent to edge orthogonality, since the positive spectral test for the difference of two states achieves distance one precisely when it accepts one with certainty and the other with probability zero. The distance from the center is $1-r/D$.

Thus at every rational $q>2$ on the graphs of [Projective rank with four coordinates per vector](Rank.md), attainment of radius $1-1/q$ and equality of the infimum to that value realize any prescribed nested enumerable and $\Pi^0_2$ predicates. This is true with a single family of fluid inputs and no timestamps across the entire sequence of graphs, even when the clocks and disturbances differ from vertex to vertex. The metric is on the recovered moments. It is essential here that no fixed bound on $D$ is imposed.

**Counting with a bounded number of pairs.** Use four orthogonal unit inputs. The first two, chosen uniformly with independent uniform sign, give one probability law, the last two chosen in the same manner give another. Mix the two laws with probability $p$ from [Choosing between two counts, §2](Choice.md). For clarity take the same fixed site, speed one and zero drift. Theorem 2 supplies a single finite sample count on any prescribed compact positive interval of nonempty interior, uniform over all circuit lengths, even with polynomial disturbances of fixed bounded degree. Each such observation set uniquely specifies $p$ because it determines the marginal, and the two component laws are disjoint. Thus equality of the recovered input laws on these finite descriptions has exactly the two-member classes and singleton classes in that note. The complexity statements concern processing the descriptions. They do not assign a cost to inverting real measurements. The same construction works with a common finite atomic sensor law within the bounds of Theorem 2 by increasing the atom bound accordingly.
