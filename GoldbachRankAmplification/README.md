# Integral rank amplification and Goldbach representations

Two integer tensors that each need one term above their flattening ranks still need both extra terms when combined, even if the decomposition is allowed to mix the two blocks. More generally, let $r$ bound the third flattening ranks and let $b$ be the number of summands that fail to attain those ranks over the integers. The [direct sum theorem](Amplification.md) gives a lower bound on the excess of the combined integral rank of

$$
\left\lceil \left(\frac12+\frac1{8M+2}\right)b\right\rceil,\qquad
M=r+1-\lceil\sqrt{r+1}\rceil .
$$

It also recovers minimum decompositions in the remaining blocks with an explicit bound on the number of failures. The improvement over half a term per failing block is linear in $b$ at fixed $r$.

## What this proves about Goldbach

For an even target $N\ge4$, take the [explicit binary input construction](Goldbach.md) with just that target. Its input bits flag pairs of primes summing to $N$. The tensor has split third flattening rank $r_N$ and integral rank $r_N+1$ exactly when a representation exists. Thus **two copies have rank $2r_N+2$** for every even $N$ in the [checked range](Checks.md) through $2^{22}$ and for the density-one family covered by the [simultaneous deletion theorem](Goldbach.md). Both copies together have rank $2r_N$ over every nonzero commutative local ring. These are unconditional families of strict integral lower bounds.

For the unrestricted problem use a different tensor. Test $N=4,6,\ldots$ in order by checking each $2\le p\le N/2$ for primality of $p$ and $N-p$ by trial division. Output the first failing $N$ and halt. Apply the [integer construction](Construction.md) to this enumerator, ignoring its input parameter. It gives a fixed tensor $T$ of flattening rank $r$ whose integral rank is $r$ if there is a counterexample and $r+1$ otherwise. Every length-$r$ decomposition yields the first counterexample. In particular

$$
R_{\mathbb Z}(T\oplus T)=
\begin{cases}
2r&\text{if Goldbach fails},\\
2r+2&\text{if Goldbach holds}.
\end{cases}
$$

The intermediate value is impossible. For $n$ copies, any decomposition of length strictly below $nr+n(2M+1)/(4M+1)$ yields a counterexample by the recovery algorithm. These are effective constructions without an explicit small array for the unrestricted search.

## A sufficient analytic estimate

The [prime sum criterion](PrimePhase.md) gives a rational number $C_N$ by a single complex evaluation of a completely multiplicative function summed over shifted primes. Proving $C_N\le0$ for every even $N>2^{22}$ would now suffice for Goldbach. A short decomposition in the preceding paragraph would produce a specific violation with a quantitative lower bound on $C_N$. The [computations](Checks.md) prove the sign only up to the stated cutoff. This test uses prime counts for its finite verification and makes no claim to extend the known computational range of Goldbach.

The [simultaneous deletion theorem](Goldbach.md) addresses a different question. For typical targets in a dyadic interval it determines the order of the greatest saving possible by sharing prime deletions across targets. Its hypotheses allow exceptional targets. Neither amplification nor the almost-all estimate proves the required uniform sign or excludes a single exceptional even integer. **Goldbach remains unresolved here.**

The main proofs are written arguments. Lean verifies the final arithmetic combination of the two dimension bounds. The reproducible computations are finite checks.
