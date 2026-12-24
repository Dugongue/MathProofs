# Random codebooks, matching and an exact range on the three-vertex path

All logarithms are binary. In a finite simple graph $`G`$ equal or adjacent letters are confusable. Two words are confusable if their letters are confusable in every coordinate. A code has no distinct confusable words, so its maximum size at length $`n`$ is the independence number of the strong power $`G^n`$.

Let $`\mu`$ be a stationary ergodic law on two-sided sequences of vertices. Write $`h`$ for its entropy rate. Among stationary pairs with both marginal laws $`\mu`$ and confusable letters at every time, put

```math
H_*=\max h(X,Y),\qquad D=2h-H_*.
```

The maximum exists by compactness and upper semicontinuity of entropy rate, the infimum of normalized finite-block entropies. The diagonal pair is allowed.

For $`R\ge0`$ draw $`M=\lceil 2^{nR}\rceil`$ independent words with law $`\mu_n`$, the length-$`n`$ marginal. Let $`A_n`$ denote the largest number of sampled indices forming a code, with repeated words permitted only once.

**Theorem 1.** In probability,

* if $`R<D`$, then $`A_n/M\to1`$,
* if $`R>D`$, then for every $`\epsilon>0`$ we have $`A_n/M\le1/2+\epsilon`$ with probability tending to one.

In the second case an arbitrary split into two equal halves, discarding one index if necessary and made before sampling, admits a matching of confusable pairs covering a fraction tending to one in probability. There is no assumption that the samples within a word are independent. In particular, for every fixed deletion allowance strictly between zero and one half the supremum of achievable random coding rates is exactly $`D`$. We make no assertion at positive rate $`R=D`$.

**Theorem 2.** The supremum of these thresholds over stationary ergodic laws is $`\log\Theta(G)`$ for every $`G`$. On the path $`0`$–$`*`$–$`1`$ alone, the thresholds for computable stationary ergodic laws of computable entropy rate are exactly the lower semicomputable reals in $`[0,1]`$. In particular a fixed source on the path has threshold of halting degree. The unrestricted supremum on this path is one bit, with ordinary Shannon capacity two.

## Sparse conflicts below the threshold

For every $`\delta>0`$ there are sets $`U_n`$ with $`\mu_n(U_n)\to1`$ on which

```math
\sup_{x\in U_n}\mu_n\{y\in U_n:y\text{ is confusable with }x\}
\le 2^{-n(D-\delta)}
\tag{1}
```

for all large $`n`$.

To see this choose $`U_n`$ consisting of words whose empirical distributions of all fixed-length windows converge uniformly over $`U_n`$ to the corresponding marginals of $`\mu`$, and with individual probabilities at most $`2^{-n(h-\delta/3)}`$. Such sets of asymptotically full probability follow from the ergodic theorem, the Shannon–McMillan–Breiman theorem and diagonal choice of increasingly many window lengths with decreasing tolerances. Windows may wrap cyclically since for any fixed length the boundary fraction tends to zero.

For fixed $`x\in U_n`$ draw $`Y`$ uniformly among its confusable neighbors in $`U_n`$, including itself. Let $`\lambda_n`$ be the stationary pair law obtained by repeating $`(x,Y)`$ periodically and taking a uniform cyclic shift. For any fixed $`k\le n`$,

```math
\frac{\log|\{y\in U_n:y\text{ confusable with }x\}|}{n}
\le \frac{H_{\lambda_n}(Y_{[1,k]}\mid X_{[1,k]})}{k}.
```

Indeed the sum of the entropies of all $`n`$ cyclic length-$`k`$ windows of the random word before shifting is at least $`kH(Y)`$ by the chain rule, ordering positions in their original order within each subset and conditioning on all earlier positions for a lower bound. The average window entropy is the entropy conditional on the shift, which determines the corresponding first window.

Along any subsequence realizing the largest limiting normalized log neighborhood size, choose maximizing words and pass to a weak limit $`\lambda`$ of $`\lambda_n`$. It is a stationary confusable pair with the prescribed marginals. The upper bound holds at every fixed $`k`$ in the limit, hence the limiting size exponent is at most $`h(\lambda)-h\le H_*-h`$. Combining with the individual probability bound proves (1).

Discard samples outside $`U_n`$ and one endpoint of each confusable pair inside. The expected fraction discarded is bounded by

```math
1-\mu_n(U_n)+M 2^{-n(D-\delta)}.
```

Taking $`0<\delta<D-R`$ proves the first assertion.

## Almost perfect matchings above the threshold

Choose an ergodic maximizing pair $`\lambda`$. Indeed in the ergodic decomposition of a maximizing law, almost every component has both marginals $`\mu`$ by extremality of $`\mu`$, and the confusability condition persists. Entropy rate is affine under ergodic decomposition, so almost every component maximizes.

Fix $`0<\delta<R-D`$ and put $`L_n=2^{n(D+\delta)}`$. For words of positive marginal mass form the kernel

```math
K_n(x,y)=\frac{\lambda_n(x,y)}{\mu_n(x)\mu_n(y)}
\mathbf 1_{\{\lambda_n(x,y)\le L_n\mu_n(x)\mu_n(y)\}},
```

now with $`\lambda_n`$ denoting the length-$`n`$ marginal of this maximizing pair. Extend by zero on null words. The row and column means against $`\mu_n`$ are at most one. The overall mean against the product measure tends to one. Indeed by Shannon–McMillan–Breiman applied to the pair and each marginal, under $`\lambda`$ the normalized log likelihood ratio tends to $`2h-H_*=D`$.

Write $`m=\lfloor M/2\rfloor`$ and $`X_i,Y_j`$ for the two independent lists of length $`m`$. Put $`W_{ij}=K_n(X_i,Y_j)/m`$. Its total mass divided by $`m`$ has expectation tending to one. Trim every row of mass greater than one down to mass one by scaling, then do the same for columns. The expected removed mass is $`o(m)`$. For an untrimmed row, conditional on its word, the row sum has mean at most one and variance at most $`L_n/m`$ since $`K_n^2\le L_n K_n`$. Its expected excess is at most $`\sqrt{L_n/m}`$. The untrimmed column estimate is identical, and row trimming only decreases column excess.

The trimmed matrix has mass at most $`m`$, with mean $`m-o(m)`$, hence mass $`(1-o(1))m`$ in probability. It is a fractional matching supported on confusable pairs. By the bipartite matching theorem an ordinary matching has at least this size, since any vertex cover must cover this mass. Every code omits at least one index from each matched pair. This proves Theorem 1.

## Taking the unrestricted supremum

The lower-rate statement implies $`D\le\log\Theta(G)`$ since each surviving code has size at most $`\alpha(G^n)`$. If $`G`$ is complete this settles the claim. Otherwise choose two distinguished letters. On the period $`N=L^2`$ put one letter at residues $`0,\ldots,L-1`$ and the other at $`L,2L,\ldots,(L-1)L`$. The differences between the two sets and their negatives cover every nonzero residue, since the positive differences fill $`1,\ldots,L^2-L`$. These markers therefore force equal origins modulo $`N`$ in any confusable pair.

Fill the $`(L-1)^2`$ remaining positions in each period with independent uniform choices from a maximum code of that length. Randomize the origin uniformly modulo $`N`$. The resulting process is stationary ergodic by ergodicity of the independent block shift and cyclic permutation of the origins. Its entropy rate is $`\log\alpha(G^{(L-1)^2})/N`$. Any two confusable sequences in its support must have equal origins by the markers, then identical words in every period. Its only confusable joining is diagonal, so $`D`$ equals that entropy rate. Send $`L`$ to infinity and use convergence of the normalized log independence numbers by concatenation.

## The range on a path

Two letters on the path are confusable unless they are the opposite endpoints $`0,1`$. The two endpoints are an independent set, and two cliques cover the graph, so its ordinary code sizes are $`2^n`$.

First, for a computable law of computable entropy the quantity $`D`$ is lower semicomputable. Here computability of a law means uniform approximation of its finite cylinder probabilities. To verify the assertion let $`J_n`$ be the maximum entropy of a confusable coupling of two copies of $`\mu_n`$, with no stationarity requirement. It is upper semicomputable uniformly in $`n`$. The probability simplex is effectively compact and violations of the marginal equations, support requirements and an entropy lower bound are effectively open. For any rational threshold, infeasibility is detected by a finite open cover of the simplex. The entropy function is computable even at zero using continuity of $`-t\log t`$ there.

We have $`H_*=\inf_n J_n/n`$. One inequality follows by restriction. For the other, concatenate independent draws of an optimizing coupled block and choose a uniform origin. This stationary pair has entropy rate $`J_n/n`$. As $`n`$ grows its marginals converge to $`\mu`$ because boundary windows have vanishing frequency. Any limit along a subsequence realizing the upper limit of $`J_n/n`$ is a confusable joining, and upper semicontinuity proves the reverse inequality. This proves the asserted semicomputability.

### A source for a prescribed value

Fix a lower semicomputable real $`a`$ with $`0<a<1`$. Use the preceding markers on a large period $`N=L^2`$. Reserve two further distinct positions, one for a clock and one for a test. Choose $`L`$ so that the remaining fraction $`d=((L-1)^2-2)/N`$ exceeds $`a`$. Choose a rational

```math
a/d<p<(1+a/d)/2,\qquad r=p-a/d.
```

Then $`0<r<\min(p,1-p)`$ and $`r`$ is upper semicomputable. The choices of $`L,p`$ are existential for each $`a`$, with no assertion of uniform selection from arbitrary increasing names.

On the circle $`\mathbb R/\mathbb Z`$ let $`\|u\|`$ be the distance to zero. Choose a computable sequence of tests indexed by $`j\ge0`$, each either inactive or specified by rational $`t_j,w_j`$ with $`0<w_j<1/4`$. Require

```math
\{u : \|u\|>r\}
=\bigcup_{j\ {\rm active}}\{u : \|u-t_j\|<w_j\}.
```

Each listed arc can have closure inside the open set. Indeed enumerate rational arcs as soon as $`\|t_j\|-w_j`$ exceeds a current rational upper estimate of $`r`$, using a fair schedule of candidate checks and an inactive test on unsuccessful checks. These arcs cover by density. In particular the two half-open intervals $`[0,w_j)`$ and $`[t_j,t_j+w_j)`$ on the circle are disjoint.

At period boundaries the hidden variables are an independent Haar-uniform two-adic integer $`y`$ and uniform circle point $`\theta`$. Advance them by $`(1,\gamma)`$ per period for a fixed computable irrational $`\gamma`$, for instance $`\sqrt2-1`$. Let $`j`$ be the number of trailing zeros in the binary digits of $`y`$, with the least significant digit indexed by zero. The exceptional $`y=0`$ can be treated arbitrarily.

* The clock position emits the binary digit of index $`j+1`$ of $`y`$.
* For an inactive test at level $`j`$, emit $`*`$. For an active test emit $`0`$ on $`[0,w_j)`$, $`1`$ on $`[t_j,t_j+w_j)`$, and $`*`$ elsewhere according to $`\theta`$.
* At each remaining data position emit an independent fair endpoint if $`\theta\in[0,p)`$, and $`*`$ otherwise. All fair bits are independent over positions and periods and independent of the controls.

Use a uniform origin modulo $`N`$. The hidden period shift is ergodic, since the characters of the odometer have dyadic eigenvalues and no nontrivial rotation character has such an eigenvalue. Products of characters span the square-integrable functions on the two compact groups. Adjoining the mixing independent bit shift preserves ergodicity, and the uniform periodic origin gives an ergodic time-one shift.

The visible law is computable. For a window meeting $`s`$ periods, ignoring levels at least $`k`$ costs at most $`s2^{-k}`$. The truncated clock depends on finitely many digits, and all finite intersections of translated circular intervals have computable lengths by approximation of the endpoints. The control process, including the indicators of data activity, has entropy rate zero. For a fixed truncation, the odometer contributes a bounded number of bits and $`s`$ translates of a finite interval partition have only $`O_k(s)`$ atoms. The recording error per period tends to zero as $`k`$ grows, so the entropy rate of the untruncated finite-valued controls is also zero by the binary error entropy bound plus the error probability times the log alphabet size. Conditioning on these controls now gives $`h=dp`$.

### All confusable joinings

Lift a stationary joining to the hidden variables of each marginal by the conditional laws given the visible tracks. These conditional laws exist on the standard Borel spaces in use. Each marginal still has its original hidden distribution. The marker argument forces equal origins. The clocks force equal odometers almost surely. Indeed, for a difference $`v`$ of valuation $`k\ge1`$, at any time when the first odometer has valuation $`k-1`$ the second also does, and digit $`k`$ flips. Such times occur on every integer orbit. For an odd difference, equality of the clock function on the orbit and its translate would imply invariance under translation by $`v`$ wherever both readings are locally constant, by density. It would then hold almost everywhere under translation by $`2v`$, contradicted by the positive-measure disagreement just proved.

The two phases differ by a fixed $`u`$ from period to period. Each level $`j`$ is visited on an arithmetic progression of periods. The first phase along it is dense, so if $`\|u-t_j\|<w_j`$, the first and second tests would give opposite endpoints at some time. Therefore $`\|u\|\le r`$. Conversely every such displacement keeps the tests compatible, since both the arc about $`t_j`$ and its negative are excluded for an allowed displacement. The half-open convention prevents a conflict at an endpoint.

At each allowed displacement the frequency of simultaneous activity in the data periods is

```math
|[0,p)\cap([0,p)-u)|=p-\|u\|\ge p-r
```

by irrational rotation and $`r<\min(p,1-p)`$. The two controls together have entropy rate zero. Given their words, a simultaneously active site allows at most one bit of joint entropy, and all other sites allow at most the sum of their individual activity indicators. Averaging frequencies and using bounded convergence gives $`H_*\le 2dp-d(p-r)`$. This argument needs only marginally correct hidden variables since the time-average estimates hold for every pair of phases.

Equality is attained by using common origin and odometer, phase displacement $`r`$, and independent fair data bits except that both copies use the same fair bit on simultaneously active sites. Conditional on the controls the choices are independent over sites, and this defines a stationary confusable joining with the stated entropy. Thus

```math
D=d(p-r)=a.
```

The endpoints are realized by the constant process and the independent fair endpoint process. For a halting example take $`a=\sum_{e\in K}4^{-(e+1)}`$, where $`K`$ is the halting set with indices starting at zero. This is lower semicomputable, and its digits decode $`K`$ since the entire later tail is at most one third of the current weight.

The path is smallest among connected graphs supporting this range since smaller connected graphs are complete. The randomness of the codebook remains essential to this version of the result. Every retained word is tested by ordinary graph independence, but the source governs which words are available. Optimizing over all source laws recovers the known one-bit value on the path, leaving the fixed-graph halting question for the unrestricted supremum open.
