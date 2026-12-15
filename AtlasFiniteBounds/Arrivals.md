# A three-pool upper bound for random-order bipartite matching

**Partial result for Atlas 499.** The supremum competitive ratio is **strictly below 0.816736**. This holds even on balanced graphs with perfect matchings. Separately it holds on balanced graphs of online degree at most 5000. The exact supremum remains open.

We use the model in which labeled offline vertices are known and a uniform permutation of online vertices reveals their neighborhoods one at a time. A policy may randomize and matches are irrevocable. The ratio compares expected matches with the maximum matching size of the fixed input.

The construction and limiting equations are adapted from the [three-pool argument curated by OpenAI Codex and Cinna Davis](https://itsdavis.com/solved-conjectures/results/random-order-online-matching/) (14 December 2026), which gives 0.8169. The changes here are the law, an exact zero-deficiency certificate by stationary point exclusion, and an order-preserving upper integration bound. We rely on the [nested-pool policy theorem](https://itsdavis.com/solved-conjectures/results/random-order-online-matching/policy/) from the same work and on [Dütting, Feldman and Molina, Theorem 3.1](https://arxiv.org/pdf/2610.19866#page=11). The bound here concerns a hidden law. These authors also study known laws and report numerical work on unknown laws. We make no claim of numerical optimality.

## Instance

For $n$ divisible by $10^9$, assign the offline labels to $A,B,C$ by a uniform permutation. Their proportions $a,b,c$ and the request probabilities are given by

$$
10^9(a,b,c)=(908947000,60920465,30132535),\qquad l=a+b,
$$

$$
10^9 F(x)=454473500x^2+129370790x^3+150784500x^4+
99027160x^9+20335820x^{10},
$$

$$
10^9 G(x)=106094200x^{24},\qquad p=1-F(1)-G(1)=0.039914030.
$$

Conditional on the partition, independently generate $n$ requests. A term $v x^j$ of $F$ gives probability $v$ of drawing $j$ labels uniformly with replacement from $A$. Use $A\cup B$ for $G$. Keep distinct neighbors. With probability $p$ offer all labels. We may reveal request types and degrees. A uniform arrival permutation preserves the conditional iid law, and the order of the online names carries no information about the resulting samples.

By the nested-pool theorem, after updating each label's smallest observed pool (initially the full pool), using a free neighbor with largest such pool is optimal. The hypotheses hold even conditional on the schedule since the three sets are nested, their sizes are known, and their assignment is uniform. Universal requests are deterministic full-pool samples without replacement. Use uniform ties.

## Offline value

Put $\Psi(x)=x+(1-x)\log(1-x)$, continuously extended. We show

$$
 H(x,y)=F(x)+G(h)-a\Psi(x)-b\Psi(y)\le0,\qquad
 h=(ax+by)/l,\quad 0\le x,y\le1.
$$

This implies $\mathbb E\,\mathrm{OPT}=n-o(n)$. Indeed, Poissonize the request count with mean $n$ so each neighborhood count is independent Poisson. By Theorem 3.1 cited above the expected optimum equals that for divisible capacities equal to these means and independent unit exponential demands at labels. By max flow and min cut the shortfall from $n$ is the maximum over label subsets of total capacity confined to the subset minus total demand there. The full subset contributes $o(n)$ in mean absolute value. For proper subsets there is no universal capacity, and normalized confined capacity is $F(x)+G(h)$ for the fractions taken from $A,B$. The smallest normalized demands at these counts converge in mean uniformly to $a\Psi(x)+b\Psi(y)$, omitting $C$. Indeed the sum of the smallest $k$ demands normalized by the whole stratum size $m$ is represented samplewise by integrating $(k/m-\widehat F_m(t))_+$ over $t\ge0$ for the empirical CDF. Replacing it by the exponential CDF has expected uniform error at most $K/(2\sqrt m)+2e^{-K}$ by variance up to $K$ and tail integration. The resulting integral is $\Psi(k/m)$. Finally coupling back to exactly $n$ requests changes the expected optimum by at most $\sqrt n$.

A positive maximum of $H$ would be interior. At coordinate one the inward gain from the entropy term dominates the bounded polynomial slope. At coordinate zero with the other coordinate positive the inward derivative is positive. The origin has value zero. At an interior maximum put $f=F'(x), g=G'(h)$. Then

$$
 x=1-e^{-f/a-g/l},\qquad y=1-e^{-g/l},\qquad y\le h\le x.
$$

For $0<x\le1/16$ we have $f/a+g/l<x+x^2/2$ by bounding $g$ at $x$, using $2[x^2]F=a$, and evaluating the remaining terms divided by $x^2$ at $1/16$. This contradicts $-\log(1-x)\ge x+x^2/2$.

For larger $x$, the integer routine `offline` in [the matching certificate](Checks.md) starts with the remaining rectangle. It intersects each box with the image bounds from the two increasing fixed point equations. It discards empty intersections and boxes where the upper interval endpoint of

$$
 F(x)+G(h)+(1-x)f+(1-h)g-ax-by
$$

is nonpositive. This expression equals $H$ at stationary points. Old enclosures for $h,f,g$ stay valid after intersection. Otherwise bisect the longer side. There are 13,563 boxes processed and none left. Arithmetic uses scale $10^{20}$, coefficients in billionths, outward integer division and repeated squaring of $1-t/2^{28}$ and $(1+t/2^{28})^{-1}$ to enclose $e^{-t}$ for $0\le t\le10$.

## Online value

Let $w,y,z$ be matched fractions in $C,B$ and the whole offline set, respectively. Scale time by $n$. Put

$$
 d=F'(1)/a,\quad \eta=G'(1)/l,\quad
 M=b+ae^{-dt},\quad U=c+M\exp(-\eta t).
$$

Starting at zero, the limiting equations are

$$
 w'=p/U,\qquad
 y'=p\exp(-\eta t)/U+\frac{G(1)-G(1-M(1-y)/l)}M,
$$

$$
 z'=1-F((z-by-cw)/a)-G((z-cw)/l).
$$

For clarity, the justification of these equations for the new law follows. Let $D$ consist of labels in $A\cup B$ unseen by $F$, and $E$ of all labels unseen by both $F,G$. Their sizes divided by $n$ are uniformly $M,U$ up to errors vanishing in probability, from the individual hit rates $d/n+O(n^{-2}),\eta/n+O(n^{-2})$ and bounded differences over requests followed by a union bound over times. Conditional on history, $C$ is uniform in $E$. Given also $A\cup B$, $B$ is uniform in $D$. This follows because all assignments compatible with past samples have equal likelihood. Thus by hypergeometric concentration uniformly over times, free counts in $E,D$ divided by $n$ are $U(1-w), M(1-y)$ up to vanishing errors. The free count in $E\cap B$ divided by $n$ is $b\exp(-\eta t)(1-w)$ by subtracting free $C$ from free $E$ and multiplying by $b/M$.

Stop if $w$ or $y$ reaches 0.8. Conditioning now on partition and past, universal requests take a uniform free label of $E$ while a $G$ request takes one uniformly from free $D$ if it hits any there, and otherwise cannot use $B$. This gives the first two drifts. Failure on the smaller pools requires every draw to hit matched labels, giving the third. The scaled martingale differences are bounded by a constant times $1/n$, so maximal cumulative noise vanishes in probability by the martingale maximal inequality. On the stopped interval the drifts are Lipschitz (clip polynomial arguments to the unit interval), hence discrete Gronwall gives uniform convergence up to stopping. The bounds below keep the limit away from stopping, so expected normalized matches converge to $z(1)$.

## Upper integration certificate

Use $N=400000$ steps of length $s=1/N$. All three trajectories increase weakly. Bound $w'$ by $p/U$ at the right endpoint. For the first term of $y'$ use the same bound multiplied by the left exponential $\exp(-\eta t)$. The second term decreases with $M$ by concavity of $r\mapsto G(1)-G(1-r)$, so use right-endpoint $M$ and left-endpoint $y$. In $z'$ use right bounds for $y,w$ and left $z$. These updates preserve upper bounds by induction. Indeed each exact Euler update is increasing in its own initial value since the magnitudes of negative slopes are bounded by $\eta$ and $d+\eta$, respectively, both below $N$. This handles the potentially adverse effect of overestimating the left value.

The routine `online` rounds outward, using $1-rs$ and $1/(1+rs)$ to bound each step's exponential factor at rate $r$. Running `python -B match3cert.py` gives

$$
 w(1)<0.483,\qquad y(1)<0.547,\qquad
 z(1)\le0.81673560272334003378.
$$

For each policy the ratio of expectations averages the fixed-graph ratios with weights proportional to their offline optima. Its limit superior is at most 0.81673560272334003378. Hence the worst-case ratio is bounded by that number, with some fixed graph below 0.816736 for each policy.

## Two restrictions

For perfect matchings, let $k=o(n)$ be deterministic with $\Pr(n-\mathrm{OPT}>k)=o(1)$, possible by Markov's inequality. Add $k$ universal vertices to each shore. Whenever the original deficiency is at most $k$, match the deficient vertices to new vertices and pair the remaining new vertices. The augmented policy can be simulated online on the old graph by inserting the new requests at uniformly chosen positions and supplying the extra neighbors. Ignore matches involving new vertices, losing at most $2k$. Extend policies arbitrarily on histories outside the promise. The expected augmented size conditional on perfection is therefore at most $(nz(1)+o(n)+2k)/(1-o(1))$. Averaging over perfect graphs proves the claim.

Separately replace each universal offer by 5000 independent uniform draws from all labels. The online upper bound persists by simulation, sampling the smaller offer at each universal arrival and restricting the original policy to the sampled neighbors. For an offline cut containing overall fraction $u$, its limiting normalized excess is at most both $pu^{5000}$ by the proved inequality and $1-p+pu^{5000}-\Psi(u)$ by convexity. If $1-u\ge0.003$ the first is below $2\cdot10^{-8}$. Otherwise write $r=1-u$. For $1/5000\le r<0.003$ the second is at most $0.003(1-\log 0.003)-p(1-\exp(-1))<0$. For smaller $r$, use $1-u^{5000}\ge2500r$, giving at most $\max_{r\ge0}r(1-\log r-2500p)=\exp(-2500p)$. Hence dividing the online bound by $1-2\cdot10^{-8}$ still gives less than 0.816736.
