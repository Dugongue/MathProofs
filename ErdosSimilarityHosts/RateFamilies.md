# A compact nowhere dense host for prescribed decay in every dimension

[Tongou Yang, Theorem 1.2 and section 1.3.2](https://arxiv.org/pdf/1901.06429) gives a one-dimensional prescribed-decay theorem and asks about a planar extension. For mere existence, a product with an interval is already useful. We prove a version with no line segments, with many scales at almost every base, and with independent control in the opposite direction on translations. We make no priority claim for the planar existence statement.

**Theorem.** Prescribe countably many positive null envelopes $\beta$, a Hausdorff gauge $g$ with $g(r)/r\to\infty$ at zero and $\epsilon>0$. Also prescribe countably many compact families $\mathcal K_j$ of infinite compact subsets of $\mathbb R^{d_j}$ in Hausdorff distance. There is a compact nowhere dense $E\subseteq[0,1]$ of measure greater than $1-\epsilon$ and a subset $X\subseteq E$ of full measure in $E$ such that both assertions hold.

1. For any finite list of bases $x_l\in X$ and any sequences of real displacements $v_{li}$, each sequence satisfying $|v_{li}|=O(\beta_i)$ for some prescribed envelope, the set
$$
 \{0<t<\eta:x_l+t v_{li}\in E\ \text{for all }l,i\}
$$
has infinite Hausdorff $g$-measure and Hausdorff dimension one, for every $\eta>0$. All choices can be made after seeing $E,X$. Zero entries are allowed.
2. For every $A\in\mathcal K_j$ and every fixed nonzero $t$, the set of $x$ with $x+tA\subset E^{d_j}$ is Lebesgue null in $\mathbb R^{d_j}$.

For example one may take all configurations consisting of zero and a sequence satisfying prescribed two-sided bounds $0<\alpha_i\le |v_i|\le\beta_i$ with $\beta_i\to0$. Indeed the product of the closed coordinate ranges is compact and its map to configurations is continuous for Hausdorff distance by the uniform tail bound. These configurations are infinite. Assertion 2 does not require a common exceptional set of translations. Rotations may be included by taking the continuous image of the product with the compact orthogonal group.

**Cartesian consequence.** For every $d\ge1$ the same $E$ gives a compact totally disconnected host $E^d$ of volume $|E|^d$ satisfying assertion 1 for bases in $X^d$ and arbitrary vector sequences of the specified decay. Simply list all the coordinates as scalar tests, using the **same** $t$. This includes arbitrary linear images because they preserve the upper rate. A connected subset of $E^d$ projects to a point on every axis. In a fixed dimension the volume can be made arbitrarily close to one.

## Proof

We use two successive grids inside each stage. The first restricts where the second grid may remove points. This gives a finite bound on the probes relevant to a typical base before the fine mesh is chosen. Compare [the cross-section argument](../ErdosSimilarityFibres/CrossSections.md). Here we only need null translation sections. We give the proof without a periodic scale-projection requirement.

We can add the singleton family containing $\{0\}\cup\{1/i:i\ge1\}$ to the translation tests. Assertion 2 then implies that $E$ contains no interval since an interval would contain translates of a sufficiently small fixed dilation over a set of positive length. Replace $g$ by $\min(g(r),r\log(1/r))$ near zero to obtain the dimension conclusion as well.

### Two finite tests

Work on the unit circle with normalized length. For mesh $\delta=1/k$ independently mark half-open cells with probability $p\in(0,1/100)$. For $n$ specified circle points $z_i$, each base $x$ visits the cells containing $x+z_i$. If the points have separation at least $\lambda>0$ and $\delta<\lambda/4$, the visits use distinct cells. The expected measure of bases with fewer than $L$ marks is therefore the lower tail of the binomial distribution with parameters $n,p$.

Changing one mark changes this measure by at most $n\delta$. Consequently the probability of exceeding its expectation by a fixed $a>0$ is at most
$$
 \exp(-2a^2/(n^2\delta)).
$$
Indeed exposing the marks in order gives martingale differences whose conditional ranges have lengths at most $n\delta$. Apply Hoeffding's lemma and optimize the exponential moment. For a fixed $n$ a net of all tuples at distance at most $\delta/4$ in each coordinate needs at most $O_n(\delta^{-n})$ representatives, which can be chosen among the separated tuples themselves by partitioning into boxes. Passing to the open $\delta$-neighborhoods of marked cells transfers the hit conclusion to the actual tuples. This proves a uniform assertion with probability tending to one as the mesh tends to zero. The expected length of these neighborhoods is at most $3p$.

At stage $h\ge2$ put $a=2^{-h-4}$ and take $p=p_h$ with $\sum_h 8p_h<\epsilon$. Choose $L$ with $(1-p)^L<a$, then $n$ with lower tail at $L$ less than $a$. For the first $h$ compact families and $1/h\le|t|\le h$, there is a uniform $\lambda>0$ such that at least one coordinate projection of $tA$ modulo one has $n$ points separated by $\lambda$. Indeed some projection is infinite and remains so after reduction modulo one by boundedness. A finite separated selection persists at half the separation under small Hausdorff perturbations. Use compactness in the pattern and scale, then the finite list of families.

Apply the preceding grid estimate and Markov's inequality to take a finite open union $V$ of length at most $7p$ such that every $\lambda$-separated tuple has fewer than $L$ visits inside $V$ on a set of bases of length at most $2a$. Fix $\gamma>0$ so the closed $\gamma$-neighborhood of $V$ has length at most $8p$.

For the second grid, of mesh $\Delta$, use fresh independent marks of probability $p$. Delete only their open $\Delta$-neighborhoods intersected with $V$. For every fixed separated tuple the expected length of bases with no hit in a marked cell inside $V$ is at most $2a+(1-p)^L<3a$. The same concentration and net argument gives, with probability tending to one, at most $5a$ surviving length uniformly over the tuples. In transferring from the net, allow an extra loss $a$ for bases where a position crosses the boundary of $V$. This costs at most a constant times $n\Delta$ times the finite number of endpoints. For actual copies in $E^{d_j}$ the projection test bounds the volume of possible translations by $5a$, since in each coordinate the translations are restricted by one point of $tA$ to an interval of length one, and on that interval reduction modulo one preserves length. Letting $h$ tend to infinity proves assertion 2 once we have made the remaining choices.

### Uniform retention for arbitrary displacements

At stage $h$ handle lists of at most $h$ bases using the first $h$ envelopes with $|v_{li}|\le h\beta_i$. A fixed finite list eventually meets these bounds since all envelope values are positive. For bases outside the closed $\gamma$-neighborhood of $V$, positions with $|v_{li}|<\gamma$ cannot reach $V$ when $0\le t\le1$. The number of remaining velocities is bounded by some finite $N$ and their magnitudes lie in $[\gamma,A_0]$ with $A_0$ finite. These choices precede the second grid. Set
$$
 \sigma_h=\tfrac12(1-p)^{9N}.
$$

Choose a large integer $b$ as specified below. For $1\le j\le b$, let $t=2^{-j}u$ with $u$ in a depth-$b$ dyadic interval $J\subset[1,2]$. For each fixed list, the expected length of $u\in J$ for which all remaining positions avoid the closed $3\Delta$-neighborhoods of all marked cells is at least $2\sigma_h |J|$. For each $u$ at most nine cells per position must be unmarked. The change from one mark has size at most $C\Delta$ in length by the lower speed $2^{-b}\gamma$ and the upper bound on the number of wraps. The constant is finite at fixed stage and $b$. The same exponential concentration beats the polynomial count of boxes of mesh $\Delta/100$ in the base and velocity coordinates, simultaneously for all the finitely many $j,J$ and lengths up to $N$. Thus with probability tending to one, every actual list has a set of length at least $\sigma_h|J|$ giving distance greater than $2\Delta$ by transfer from a representative. Take a realization meeting this and the uniform translation test. At some sufficiently large common depth $d>b$, all closed descendant cells meeting this successful set still have distance greater than $\Delta$, by the uniform speed bound. Their fraction is at least $\sigma_h$.

### The common host

Choose $b=b_h$ larger than all previous ending depths and require
$$
 \inf_{0<r\le2^{-b_h}}g(r)/r\ \ge\ h\prod_{k=2}^h \sigma_k^{-1}.
$$
Also require the $2^{-b_h/2}$-neighborhoods of all endpoints of earlier deletions and of 0 and 1 to have total length below $2^{-h}$. We can do both before choosing $\Delta$ and $d=d_h$. Use the compact complement in $[0,1]$ of all the open deletions. This is $E$, and its measure is greater than $1-\epsilon$. Take $X$ to consist of the points in $E$ eventually outside the endpoint neighborhoods and the closed enlarged sets $V$. Summability gives full measure in $E$.

Fix any lists in assertion 1. Starting sufficiently late at stage $H$ take $j=b_H$ and keep it fixed. Positions in the band $2^{-j}[1,2]$ stay inside the interval and miss earlier deletions by the endpoint distances and boundedness of the lists. At each stage $h\ge H$ extend by independent fair bits up to depth $b_h$, then choose uniformly among the successful descendants to depth $d_h$. This probability on paths gives each cylinder of length $2^{-l}$, $b_h\le l<b_{h+1}$, mass at most $2^{-l}\prod_{k=H}^h \sigma_k^{-1}$ by counting its possible continuations. The image of every path is a good scale since success holds on closed cells. A physical scale interval of length $2^{-l-1-j}<r\le2^{-l-j}$ meets at most three such cells. Its mass is at most $6\cdot2^j g(r)/h$. For fixed $H$ this is uniformly $o(g(r))$, proving infinite $g$-measure by summation over covers. Take $H$ arbitrarily late to finish. $\square$

## Why the upper envelope matters

For any closed nowhere dense subset of the line one can choose a null sequence with no nonconstant affine copy inside it. Here is a short proof for compact hosts. In each compact parameter box $|x|\le m$, $1/m\le|t|\le m$, each parameter admits some $v\in(0,1/m)$ with $x+tv$ outside the host by empty interior. These open conditions in parameter space have a finite subcover. Take the union of the finite lists over all $m$. Its distinct elements form a decreasing sequence tending to zero, and no copy fits. This is the obstruction behind Yang's other direction.

Consequently for a bounded nonnegative envelope $\beta$, existence of a compact nowhere dense host containing a nonconstant affine copy of every null sequence with $|v_i|\le\beta_i$ is equivalent to $\beta_i\to0$. For sufficiency enlarge it by $1/i$ and apply the theorem. Otherwise place a suitably rescaled avoiding sequence on infinitely many indices where the envelope is bounded below and use zero elsewhere. This quantifier distinction also applies to the Erdős problem. A different host for each prescribed rate does not imply that any fixed sequence occurs in every positive-measure host.
