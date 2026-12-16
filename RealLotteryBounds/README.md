# Uniform random seeds with unlimited free measurements

Fix a nonnegative paid budget in the [semialgebraic measurement model](../FreeRealStrategies/README.md). Choose a permitted global design with nonempty legal world set. The adversary chooses the world, then the observer draws a private seed and uses a finite adaptive tree for that seed. Every branch respects the same paid budget. Zero-price questions are available in arbitrary finite number. Binary observations are deterministic. The goal is to maximize the smallest probability of a valid answer. The design is fixed across seeds.

**Result.** The design set achieving at least $k$ successes among $n$ equally likely seeds is effectively semialgebraic. Moreover the supremum $V$ over designs and arbitrary finite lotteries of trees is a computable real whenever a legal procedure exists. The approximation has a uniform seed bound that does not depend on how many free measurements are used. The [implementation](Source.md) gives both the exact seed decision and a finite approximation algorithm.

For instance, guess a hidden $x\in[0,1]$ to within $1/4$ without a measurement. The two guesses $1/4,3/4$ with equal probability guarantee success at least half the time. No lottery does better because the sets of successful guesses for the two endpoints are disjoint. The [circle example](../CircleLottery/README.md) shows why the supremum need not be attained in general.

## Synchronizing random choices across free fibers

Use the compact closure of legal records of every question bit and every reply validity bit. Write $\pi$ for projection to the free bits. For a fixed finite lottery and a fixed success threshold, the success condition is clopen, since only finitely many bits are used. Thus its worst-case guarantee extends to the closure.

For each limiting record $v$ ask whether some tuple of $n$ paid-only trees has at least $k$ successes at each record $w$ with $\pi(w)=\pi(v)$. A valid original ensemble gives these tuples by pruning its free nodes according to the fixed word. Conversely a tuple that works on one fiber fails on a compact set whose projection avoids that word. It works on some finite free neighborhood. Finitely many such neighborhoods cover all possible words. Use one common finite scan, select a matching neighborhood, and run that neighborhood's tree of index $i$ when the seed is $i$. Indices in distinct tuples need no probabilistic coupling beyond sharing their uniform marginal. In particular the number of seeds stays $n$ regardless of the cover size.

Apply [finite sign flags](../FiniteRealStrategies/README.md) to represent the legal records. Paid-only shapes form a finite set, since each paid measurement costs at least one. For each tuple of shapes quantify all of its real parameters before the universal test over $w$. Evaluate validity through the tree and test the Boolean threshold on its outputs. Domains are enforced separately, including in branches of zero probability. Quantify over $v$ outside this disjunction, and eliminate real quantifiers. If no free probes exist, use ordinary legal worlds directly. This proves the exact assertion. A test at $k=0$ checks that some admissible procedure exists.

## An explicit uniform error estimate

Let $d$ count distinct world monomials in paid observation and reply tests, including the constant when present. Let $M$ bound the total number of atomic polynomial tests used by one entire paid tree. For example, if the paid depth is at most $h$, multiply the largest number of atoms per node by $2^{h+1}-1$. Domains are already fixed when evaluating a tree. Set
$$
P(s)=\sum_{j=0}^{\min(d,sM)}2^j\binom{sM}{j}.
$$

On any list of $s$ paid trees the number of possible success vectors across records is at most $P(s)$. Indeed every finite vector on the closure occurs at an ordinary world. Each evaluated atom is a sign on the $d$-dimensional monomial vector. For $N$ affine hyperplanes in dimension $d$, the number of sign cells including lower-dimensional cells is bounded by $\sum_{j\le d}2^j\binom{N}{j}$. Adding a proper hyperplane creates at most two extra sign cells per old cell meeting it, by convexity. The number meeting it is bounded by the arrangement count on that hyperplane in dimension $d-1$. Constant tests create no increase. The recurrence with the empty arrangement and dimension zero gives the bound.

Let $\varepsilon\in(0,1]$ be rational. Choose $n$ with
$$
n\varepsilon^2\ge2,\qquad
4P(2n)2^{-\lfloor n\varepsilon^2/8\rfloor}<1.
$$
Such an $n$ is found by doubling, since $P$ grows at most polynomially. For **any** finite distribution on paid trees there is an equally weighted sample of $n$ trees approximating its success probability within $\varepsilon$ at every record.

Here is a direct proof. Draw two independent samples of size $n$. If the first deviates by more than $\varepsilon$ somewhere, select a witnessing record. This selection involves only finitely many success patterns on the original finite support. Conditional on the witness, the second sample has variance at most $1/(4n)$ for its success average there. With probability at least half its error is at most $\varepsilon/2$. The bad probability for the first sample is therefore at most twice the probability that the samples differ by more than $\varepsilon/2$ somewhere.

Independently swap each pair of draws with probability half. This preserves their joint law. For fixed draws and a particular success vector, the difference of sample means after swapping is $n^{-1}\sum_i \sigma_i a_i$ with independent uniform signs and $|a_i|\le1$. The exponential moment of the numerator is at most $\exp(nt^2/2)$ at parameter $t$, by $\cosh u\le\exp(u^2/2)$ from the power series. Applying the exponential bound with $t=\varepsilon/2$ on each tail gives probability at most $2\exp(-n\varepsilon^2/8)$. Union over at most $P(2n)$ vectors and include the earlier factor of two. The stated condition makes the bad probability less than one.

## Putting the estimates together

Take any finite lottery of admissible full trees with guarantee $q$. Prune it on each free fiber. Apply the sample bound on that fiber, with the **same** $n$ on every fiber. Synchronization gives one finite ensemble with guarantee at least $q-\varepsilon$. Consequently if $k$ is the greatest feasible success count at $n$ seeds, then
$$
k/n\le V\le\min(1,k/n+\varepsilon).
$$
This uses no assumption that an optimal lottery exists. When the paid-only menu has at most $m$ deterministic trees, one can instead round the probabilities of the first $m-1$ down to multiples of $1/n$ and assign the remainder to the last. No event loses more than $(m-1)/n$. The program uses this shortcut for parameter-free paid templates and replies.

The result is an effective approximation theorem. The general bound can be far too large for direct elimination. Small exact seed counts and parameter-free games are the practical cases. The verifier recomputes the decision. No comparison of an arbitrary computable supremum with an exact threshold is assumed.
