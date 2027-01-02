# Logarithmic distributions of optimal dimension costs

For the connected cubic graphs in [the programmable graph theorem](Clock.md) take the largest complex packing score with **any** dimension up to the budget. Write
$$
 F(m)=\max_{1\le d\le m}M_X(d)/d,\qquad Z_m=m(Q-F(m)),\qquad
 \nu_N=\frac{1}{H_N}\sum_{m=1}^N\frac{1}{m}\delta_{Z_m},\qquad H_N=\sum_{m=1}^N1/m ,
$$
where $\delta_x$ denotes unit mass. We have $1\le Z_m\le47$.

**Theorem.** Let $\sigma$ be the law of $\min(24y,32)$ for $1\le y\le2$ with measure $dy/(y\log 2)$. Across this construction, with any fixed minimum girth, the possible weak limits are exactly
$$
 (1-p)\delta_{32}+p\sigma
$$
as $p$ ranges over limits in $[0,1]$ of computable rational sequences. Convergence of the logarithmic mean of $Z_m$, and separately weak convergence, are each $\Pi^0_3$-complete on the promised family. The constructed profiles agree over all four coefficient fields of Theorem 1.

For background on the relation of densities to computability see [Downey, Jockusch and Schupp](https://arxiv.org/abs/1307.0040). Here the signal must occur at one spatial location of a fixed local rule with every tick counted.

## One observation per scale

Put $s_k=8(2^k-1)$. For $s_k\le m<s_{k+1}$, uniformly at large $k$,
$$
 Z_m=
 \begin{cases}
 32+O(1/m)&b_k=0,\\
 \min(24m/s_k,32)+O(1/m)&b_k=1.
 \end{cases}
$$
Indeed $Z_m=m\min_{d\le m}\delta(d)/d$ in the notation of (1) in Theorem 1. The last $d\le m$ congruent to eight modulo sixteen always gives an upper bound $32+O(1/m)$. Outside accepted windows all large deficits are at least 32. Inside a window the smallest ratio is at its start since $(24+j)/(s_k+j)\ge24/s_k$. Earlier windows give scaled errors at least $24s_k/s_{k-1}>32$ and finitely many small dimensions have no effect.

For a continuous test function on the compact interval, summing with weights $1/m$ over this block is a Riemann sum for $\log 2$ times its expectation under the corresponding law. The error tends uniformly to zero for both choices. A final incomplete block contributes bounded weight. Hence the subsequential laws are precisely the displayed mixtures with $p$ ranging over subsequential limits of the averages of $b_k$. The mean separates these mixtures since $\sigma$ gives positive mass below 32. The limiting parameter when it exists is a limit of computable rationals.

## Producing the averages

Given a total computable sequence of rationals $a_i\in[0,1]$, we build an origin signal whose lower and upper Cesàro limits equal the lower and upper pointwise limits of $a_i$.

A one-sided tape program successively computes these rationals. Two independent tracks alternate between playing a periodic word at the origin and preparing the next word. At stage $i\ge1$ use a word of length $2i$ with $\lfloor2ia_i\rfloor$ ones. Use a line of $i$ cells with two lanes shifting in opposite directions, reflecting from one lane to the other at the ends. This permutes the $2i$ slots in one cycle.

On the standby track set the endpoint marks for length $i$, erasing earlier marks, and allow arbitrary stale bits. For the desired word $u_0,\ldots,u_{2i-1}$ the head writes paired stationary bits $(u_{2j},u_{2j+1})$ at sites $0\le j<i$ and returns to the origin. Send a unit-speed pulse rightward through this array. When it visits site $j$ at time $j$ it launches the pair leftward on a separate channel. The pair arrives at time $2j$. Inject its bits at the origin on consecutive ticks into the cycle in place of feedback. Stop the pulse at the last pair, marked in advance. Thus $2i$ consecutive inputs overwrite the whole cycle. Restore feedback and select this track for output. The other track plays throughout preparation. These channels, delays and tape head have finite local states and use only neighbour steps. Initialization at the origin and an inactive exterior give a radius-one rule with quiescent blank.

After each switch wait at least $i$ successive pulse round trips to a marker travelling outward one cell every two ticks since initialization. Use separate tracks for timing. Coincidence is detected locally since relative outward speed is zero or one. A trip started at $t\ge4$ takes at least $\lfloor t/2\rfloor$ ticks and terminates. Thus the fraction of time before the switch at the end of this wait tends to zero. While the next word is prepared the same periodic word continues. At the end of each wait the cumulative average differs from $a_i$ by $o(1)$. At arbitrary times in stage $i$ the discrepancy of that segment from its word frequency is at most $2i$ in total count. The combined discrepancy through stage $i$ is $O(i^2)$, negligible compared to elapsed time by the waits. The averages are therefore up to vanishing error convex combinations of the word frequencies, with vanishing weight on each finite prefix. This proves the limit assertions. Suppressing finitely many early outputs has no effect.

## Completeness

Cauchy convergence of the rational means is $\Pi^0_3$ since fixed-dimensional real and complex maxima are decidable. For weak convergence use all monomials on the promised compact interval, absorbing the degree in the first universal quantifier. Polynomial approximation suffices.

Write a general $\Pi^0_3$ predicate as $\forall j\,\exists i\,\forall h\,R(j,i,h)$ for decidable $R$ with instance parameter understood. At each stage $s$ track the least $i\le s$ passing all tests through $s$ for each $j\le s$, defaulting to $s+1$. Output zero followed by $1/(1+j)$ for the least previously tracked index whose candidate changed, or zero if none changed. If the predicate holds each finite prefix stabilizes and the rationals converge to zero. Otherwise the least failing index changes infinitely often and all smaller indices stabilize, so the lower and upper limits differ. Apply the signal construction and Theorem 1. No assumption on general rational matrix feasibility is required.

## Extremal measurements

These same distributions occur with physical dimension budget $8m$ in a fixed network for each graph. Use [the four-outcome projection encoding](../MeasurementExtremaAndRankProfiles/bridge.md) with two shared measurements, the selected-sum cap for every triple with them, and the exact forbidden pairs for the vertices and edges of $X$. Score the sum of the shifted event frequencies in (5) of that encoding. The best score equals $F(m)$. Indeed the encoded projections belong to the commutant of the reference triple. In its finite-dimensional decomposition each irreducible block has size at least eight. Thus every multiplicity space has dimension at most $m$, and the score is a convex combination of normalized packing scores on those spaces. Tensoring a maximizing packing with the eight-dimensional reference triple attains the reverse bound. The logarithmic distribution and both complexity results follow unchanged. Here $Q$ and the score are those for the graph before encoding.
