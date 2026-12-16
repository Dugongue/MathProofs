# Goldbach, signed correlations and concentration

**Goldbach remains open.** These are research arguments and reproducible finite checks. They have not been independently refereed or formally verified. The estimates below refer to sufficiently large even integers. The notes give no effective cutoff covering all remaining integers.

## What the estimates establish and what is missing

For $X/2<n\le X$, count ordered prime pairs summing to $n$ with both primes in $I=[X/8,5X/8]$. Write $M=\mathfrak S(n)|I\cap(n-I)|/\log^2 X$ for the usual local normalization. The [signed sieve](Signed.md) gives $R\ge cM-A/2+B/4$. The first signed sum pairs primes with a divisor-weighted Liouville function. The second pairs products of three primes with a different divisor-weighted Liouville function.

* [Simultaneous bounds](Arcs.md) give a choice of weights for which $2A-B<0.732M$ would suffice. The weights change with the parameters, so the threshold alone cannot be compared with the earlier $0.128M$. Both sums admit pointwise estimates for the contribution near rationals with small denominator, isolating a possible exceptional real character. The remaining estimates allow exceptional targets. With a different choice of weights, the number of exceptions to each full bound $X/(\log X)^D$ is $O_{D,\epsilon}(X^{0.613+\epsilon})$ under GRH for Dirichlet $L$-functions. Only the minor arc part of this last estimate is unconditional.
* [The first sum](First.md) can be large if a real zero is sufficiently close to one. For an even character in this regime, [the sign argument](Sign.md) gives $R>0.367M$ at multiples of the conductor. Both the zero assumption and the divisibility restriction matter.
* [Unsigned switching](Switched.md) trades the second signed sum for a lower bound on an explicit count $N$ of composite pairs. With its own weights, $A\le0$ and $N\ge1.35JM$ suffice, where $J$ is the triple-volume integral in the signed sieve. The typical coefficient of $JM$ exceeds $2.71$. The required lower bound at **every** target is missing.
* [The concentration argument](ImprovedMean.md) uses a separate central interval and the mean of the sum of squared logarithmic factor shares of $n-p$, with all its prime factors at least $n^{1/4+o(1)}$. The lower estimate increases from $0.337$ to $0.387$. If no prime complement occurs, the mean is at most $0.6064$. A lower bound of $0.607$ would therefore suffice, improving the earlier sufficient threshold $0.619$. The present bounds leave room for an entirely composite population.

See [the literature comparison](Literature.md) for the distinction between fixed shifts, a reflected sum with a growing target, and the classical parity obstruction. No priority is asserted.

## Reproduction

[The new checks](Tests.md) contain three programs. The fourth is in [the concentration note](ImprovedMean.md). The eleven earlier programs appear in [the earlier signed checks](Checks.md), [the previous concentration estimate](Concentration.md), [the bilinear calculation](Bilinear.md), [the hybrid sieve](Hybrid.md), [the forced-factor bound](ForcedFactors.md) and [the earlier model checks](EarlierChecks.md). Run the Python blocks individually with assertions enabled. These programs test constants, identities or finite examples. The validity of the analytic estimates depends on the proofs and their cited hypotheses.

The earlier arguments are included for the definitions, reductions and estimates used here. Their numerical targets refer to their original parameter choices.
