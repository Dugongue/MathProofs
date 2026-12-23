# Divisor equations and reciprocal covers for sets of multiples

Write $M_A$ for the multiples of a set $A$ of positive integers. Call $A$ Behrend if $M_A$ has natural density one. Erdős asked for a characterization [1]. Howe, Huffman, Kohlmeyer and Kruer [2] give a criterion by pruning divisor-closed sets on consecutive prime blocks. We give a different criterion by linear equations with a quadratic norm, derive a divisor-cover test under a local gcd bound and show why fractional covers cannot give that test in general.

## A norm identity

Assign real labels $h_n$ to the positive integers with $h_1=1$. For each $a\in A$ impose

$$
\sum_{\substack{d\mid a\\(d,m)=1}}h_{dm}=0
$$

for all $m\ge1$ such that at every prime $p\mid a$ either $v_p(m)=0$ or $v_p(m)>v_p(a)$.

**Theorem 1.** With the empty infimum interpreted as infinity,

$$
\inf_h\sum_{n\ge1}\frac{h_n^2}{\varphi(n)}
=\frac{1}{1-\underline d(M_A)}.
$$

Here $\varphi$ is Euler's totient and the density on the right is lower natural density. Thus $A$ is Behrend precisely when no solution has finite energy. A finite infimum is attained uniquely.

**Proof.** Take independent nonnegative integer variables $V_p$ with $\Pr(V_p\ge i)=p^{-i}$. Write $n\mid V$ for coordinatewise divisibility and $C$ for the event that no member of $A$ divides $V$. For finite families the hit probability equals the density of their multiples by the Chinese remainder theorem. Taking increasing finite families and applying Davenport–Erdős [3] gives $\Pr(C)=1-\underline d(M_A)$.

Put $u_1=1$ and extend the following functions multiplicatively across distinct primes.

$$
u_{p^i}=p^i\mathbf{1}_{V_p\ge i}-p^{i-1}\mathbf{1}_{V_p\ge i-1},\qquad i\ge1.
$$

Each increment is centered, has squared norm $\varphi(p^i)$ and is orthogonal to earlier increments at the same prime since those are constant on its support. Independence gives an orthogonal system with squared norms $\varphi(n)$. It is complete since the increments telescope to all tail indicators and products of these span a dense space of cylinder functions.

Finite energy therefore identifies the labels uniquely with $h_n=\mathbb E(fu_n)$ for a real function $f\in L^2$, with energy $\|f\|_2^2$ and mean one. For admissible $m$ let $a_0$ be the product of the full prime powers in $a$ whose primes do not divide $m$. Then

$$
\sum_{\substack{d\mid a\\(d,m)=1}}u_{dm}
=a_0\mathbf{1}_{a_0\mid V}u_m=a_0\mathbf{1}_{a\mid V}u_m.
$$

The last equality uses support of the higher increments at shared primes. On $a\mid V$, increments of orders at most $v_p(a)$ at primes dividing $a$ are constant. Thus every basis element restricted to this event is a constant times a restricted admissible element by dropping these low factors. The equations are equivalent to $f\mathbf{1}_{a\mid V}=0$ for every $a$. Hence $f$ must be supported on $C$. Cauchy–Schwarz gives the minimum $1/\Pr(C)$ attained only by $\mathbf{1}_C/\Pr(C)$ if $\Pr(C)>0$. Otherwise no such $f$ exists.

## Bounded numbers of distinct gcd values

Suppose $1\notin A$. A cover is a set $D$ of integers greater than one such that each $a\in A$ has a divisor in $D$. A fractional cover consists of nonnegative numbers $z_d$ for $d>1$ with $\sum_{d\mid a,\ d>1}z_d\ge1$ for each $a$. Define

$$
G_a=\{\gcd(a,b): b\in A,\ \gcd(a,b)>1\}.
$$

This includes $a$ itself.

**Theorem 2.** Suppose $|G_a|\le H$ uniformly. The following are equivalent.

1. $A$ is not Behrend.
2. A cover exists with $\sum_{d\in D}1/d<\infty$.
3. A fractional cover exists with $\sum_{d>1}z_d/d<\infty$.

In (2) the cover can be chosen from the union of the $G_a$. The hypothesis includes bounded numbers of prime factors counted with multiplicity, by the divisor bound. It also permits arbitrarily many factors. For instance take products of disjoint prime blocks, each product multiplied in turn by distinct new primes unique to its members. Only the common product and the member itself can occur in its list.

**Proof.** Even without the hypothesis, (3) implies (1). The random sum $\sum z_d\mathbf{1}_{d\mid V}$ has finite expectation. Choose a cutoff beyond which the tail has expectation below $1/2$. With positive probability all primes up to the cutoff have valuation zero. Conditioning on this event can only decrease the tail expectation. With positive probability the whole sum is therefore below one, excluding every hit. Clearly (2) implies (3).

Enumerate $A$. When visiting $a$, assign it the largest nonnegative weight $w_a$ consistent with the capacities

$$
\sum_{b \colon g\in G_b} w_b\le 1/g
$$

on the lists, counting only visited entries. At least one $g\in G_a$ becomes or remains saturated because this is a finite nonempty list. If $W=\sum w_a$ is finite, the saturated indices give a cover of cost at most $HW$ by summing their loads.

Otherwise take a finite prefix of total weight $S>0$ and form $Y=\sum w_a a\mathbf{1}_{a\mid V}$ on that prefix. Its mean is $S$. The covariance of the unweighted terms is $\gcd(a,b)-1$, including on the diagonal. For fixed $a$ the inner sum of weighted covariances is bounded by

$$
\sum_{g\in G_a}g\sum_{b \colon \gcd(a,b)=g}w_b
\le |G_a|\le H,
$$

since each group contributes to the corresponding load. Hence $\operatorname{Var}Y\le HS$ and $\Pr(C)\le H/S$. Letting $S$ grow proves the assertion. The argument also gives a cover of cost at most $H^2/\Pr(C)$ when $\Pr(C)>0$.

## Failure of the fractional converse

**Theorem 3.** There is a primitive squarefree non-Behrend set for which every fractional cover has infinite cost.

**Proof.** Put $I=\log 2-1/2>0$. For each sufficiently large integer $k$ take $\lfloor e^{Ik}/k\rfloor$ disjoint finite prime blocks, also disjoint across $k$. In each block require

$$
\min p>e^{3k},\qquad k/2\le\lambda=\sum_p1/p\le k/2+e^{-3k}.
$$

Stop at the first crossing, using divergence of the prime reciprocal sum. Take all products of $k$ different primes from each block. The union is primitive and squarefree.

A hit in one block requires at least $k$ successes in independent Bernoulli trials of parameters $1/p$. The probability differs from the Poisson tail of mean $\lambda$ by $O(\sum p^{-2})=O(ke^{-3k})$. Indeed a Bernoulli variable of parameter $u$ and a Poisson variable of mean $u$ have total variation distance $O(u^2)$ by their probabilities at zero and one, and the distances add as an upper bound under products. The Poisson tail is $O(e^{-Ik}/\sqrt k)$ by Stirling at $k$ and a geometric bound on subsequent terms. Summing over all blocks gives a convergent series. By independence and since no single block hits surely, avoidance has positive probability.

For the cost bound sample $k$ primes independently from one block with probabilities $1/(\lambda p)$ and condition on distinctness. The conditioning event has probability at least $1/2$ for large $k$ by the union bound on pair collisions. A given product $d$ of $j$ distinct primes from this block, $1\le j\le k$, divides the sampled product with probability at most

$$
\frac{2}{d}\frac{k!}{(k-j)!}\left(\frac{2}{k}\right)^j
\le \frac{C_0 e^{Ik}}d.
$$

The consecutive ratio in $j$ of the factorial and power factors is $2(k-j)/k$, so the maximum occurs at a middle index and Stirling gives the absolute constant. Taking expectations of the fractional covering inequality shows that divisors from this block alone must cost at least $C_0^{-1}e^{-Ik}$. No eligible divisor greater than one serves two blocks. Total cost therefore dominates a divergent harmonic series.

## References

1. P. Erdős, *Some unconventional problems in number theory*, Astérisque 61 (1979), p. 77. See [problem 691](https://www.erdosproblems.com/691).
2. W. Howe, G. Huffman, J. Kohlmeyer and L. Kruer, [A divisor-closed criterion for Behrend sequences](https://hexagonmath.org/pdf/2611.00747v1), 2026.
3. H. Davenport and P. Erdős, *On sequences of positive integers*, J. Indian Math. Soc. 15 (1951), 19–24.
4. For earlier specialized criteria see I. Z. Ruzsa and G. Tenenbaum, [A note on Behrend sequences](https://tenenb.perso.math.cnrs.fr/PPP/pq-Behrend.pdf).

