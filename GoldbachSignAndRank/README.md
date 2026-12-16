# The Goldbach sign test and a two-thirds tensor bound

The sign test holds for almost all even integers, and the integral rank bound improves to two thirds of an extra term per failing block, rounded up after summation. The analytic estimates still permit isolated sign exceptions. **These results do not prove Goldbach.**

## The sign at an individual target

For even $n\ge4$, put $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$, $z=(D+i)/D^2$, and

$$
C_n=\operatorname{Im}\left((2D-i)\sum_{\substack{p\le n-2\\p\ {\rm prime}}} z^{\Omega(n-p)-1}\right).
$$

Here $\Omega$ counts prime factors with multiplicity. Each ordered representation contributes $-1$. Let $R_n$ count these representations and use the scale

$$
B_n=\frac{2n}{\log^2 n}\prod_{p>2}\left(1-\frac1{(p-1)^2}\right)
\prod_{\substack{p\mid n\\p>2}}\frac{p-1}{p-2}
$$

with products over primes. The [elementary sign criterion](Criterion.md) proves that $C_n\le0$ implies $R_n>0$ for every even $n\ge4$. The converse is not assumed.

* **All large targets.** The [pointwise sieve bound](Pointwise.md) proves $C_n+R_n\le (0.184823+o(1))B_n$. Thus $R_n\ge0.185B_n$ suffices for negativity for sufficiently large $n$. This controls the composite contribution. The lower bound on $R_n$ is still required.
* **Almost all targets.** The [generating function argument](TypicalSign.md) gives $C_n/B_n\to-\kappa$ outside $O_A(X/\log^A X)$ exceptions per dyadic interval for each fixed $A>0$, with $\kappa=(1-2\lambda)e^\lambda\approx0.953794$ and $\lambda=(\log 2)/16$.
* **Every sufficiently long interval.** The [deletion theorem](Intervals.md) gives a negative total on every $(X,X+H]$ with $X^{2/15+\varepsilon}\le H=o(X)$, even under arbitrary deletions of at most $\alpha X/\log X$ primes for fixed $\alpha<\kappa/(1+\kappa)$. This threshold for the total sign is asymptotically sharp.
* **Finite certificate.** An [exact integer convolution](Checks.md) proves strict negativity at all 67,108,863 even targets from four through $2^{27}$. This computation checks the sign test and does not claim a new verification record for Goldbach itself.

The first statement is a sufficient condition in an asymptotic range. Its unspecified threshold need not overlap the finite certificate. Neither the almost-all estimate nor the interval result identifies the sign at each remaining integer.

## Consequences for integral tensor rank

The [two-thirds bound](TwoThirds.md), using the [weighted dimension lemma](Weighted.md), holds for arbitrary integer three-tensors, in all formats. If $b$ of the blocks require more terms than their respective third flattening ranks, every integral decomposition of the direct sum needs at least $\lceil 2b/3\rceil$ terms above the sum of those ranks.

Apply the [enumerator construction](Construction.md) to the program which tries even $n$ in increasing order from four, tests all $2\le p\le n/2$ and $n-p$ for primality by trial division, and prints the first $n$ without a prime pair before stopping. It ignores its input. Write $T$ for the resulting tensor, $r$ for its flattening rank. If the program halts, the direct sum of $m$ copies has integral rank $mr$. Otherwise its rank is in $[mr+\lceil2m/3\rceil,mr+m]$. A decomposition below the latter interval would reveal the least counterexample, necessarily a positive phase above the checked range. No proof that $T$ belongs to the higher interval is supplied.

There is also an unconditional consequence involving **different** targets. Use one enumerator with input $n$ which prints $n$ exactly when $C_n>0$, using Gaussian rational arithmetic. At even inputs the resulting fixed-format tensors have rank $r'$ if $C_n>0$ and $r'+1$ otherwise. In a dyadic interval containing $m$ even inputs, their direct sum therefore has integral rank at least

$$
mr'+2m/3-O_A(X/\log^A X)
$$

for each fixed $A>0$. In each short interval from the deletion theorem, with no deletions, the excess is at least a positive constant times $H$. Over every nonzero commutative local ring these direct sums attain the flattening bound, by the construction and concatenation of local decompositions. These tensor families are effective constructions without small numerical arrays.

The proofs are written arguments. Lean checked the substitution identity and the integer implication combining the counts. The accompanying programs check finite instances. No priority claim is made.
