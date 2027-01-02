# A single limiting average determines the field's existential theory

The full finite-order sequence in [Fields](Fields.md) can be replaced by a single real. In fact a two-point limiting distribution suffices, with both locations fixed in advance. This also gives examples with noncomputable distribution weights while the normalized supremum is a known integer.

Fix a computable enumeration $(x_i)_{i\ge0}$ of all binary strings ordered by length and then lexicographically. Use the equation language and truth rules in [Universal](Universal.md). For a given packing model write $\chi_i$ for the truth bit of $x_i$ and
$$
 \theta=\sum_{i\ge0}3\cdot4^{-i-1}\chi_i .
$$

**Theorem.** For every prescribed minimum girth there is one connected cubic graph $Y$ with an integer cap $Q$, the same for all fields and models of Universal, such that, with $p$ denoting the optimal total rank,
$$
 Z_m=m\left(Q-\max_{1\le v\le m}\frac{p(v)}{v}\right),\qquad
 \frac{1}{H_N}\sum_{m=1}^N\frac{\delta_{Z_m}}{m}
 \ \xrightarrow{\rm weakly}\
 \theta\delta_1+(1-\theta)\delta_2 .
$$
Here $\delta_z$ denotes unit mass and $H_N$ the harmonic sum. The $Z_m$ are uniformly bounded and at least one. In particular the logarithmic average tends to $2-\theta$. The limiting supremum of normalized scores is $Q$ in every model. The test $Z_m\le1$ on binary budgets still has the polynomial-time equivalences of Fields §1.

For idempotents in characteristic different from two this single limiting mean computes the full existential theory of the field and conversely. In particular as the field varies among computable algebraic extensions of a fixed odd prime field the means have exactly the right-c.e. degrees, meaning the Turing degrees of right-c.e. reals. Without the computability restriction all Turing degrees occur. For orthogonal projections over either rational field, computability of the mean is equivalent to decidability of Hilbert's tenth problem over the rationals.

## 1. Giving each sentence a frequency

Use the construction of Universal with one change to its deterministic tableau program. For each odd side $t\ge3$, choose the equation instance as follows.

* In side time $u=\log_2 t$ take the unique $j\ge1$ with $j^2\le u<(j+1)^2$. Use $x_i$ where $i$ is the largest integer with $4^i\mid j$.
* Reserve an exception for each binary string $x$ of length $n$. Its side has binary expansion one followed by $x$, then zeroes and a final one to reach length $(n+3)^2$. At this side use $x$ instead.

Use no acceptance at $t=1$. The reserved string and its length are unambiguous. Both rules are computable in polynomial time in the bit length of $t$ by using the integer part of $u$. In both cases the number of variable indices and equation addresses is at most $t$. Thus the same tableau proof works, with new fixed constants $L,d,Q$ if necessary. In the resulting formula, an event is $s=Lt^d$ with the chosen instance true. At $m\ge L$ the deficit is one exactly at an event, and otherwise at least two. At every multiple of $L$ it is at most two. The finitely many earlier deficits equal the order. Therefore $Z_m\ge1$, with equality exactly when the current order has deficit one, since every earlier positive order is multiplied by a strictly larger ratio. Computing the chosen instance or mapping a given instance to its reserved budget is polynomial time on binary strings. This proves the stated equivalences.

## 2. Reading the average

Use physical time $v=\log_2 m$. By the same estimate as in [Logarithmic laws, §1](../FixedGraphSpectra/Laws.md), uniformly for large $m$,
$$
 Z_m=\min(2,m/s)+O(1/m),
$$
where $s$ is the most recent event, using 2 if none exists. Indeed the last multiple of $L$ gives the upper bound $2+O(1/m)$, and among the unit losses only the most recent can minimize the ratio. The initial unit loss at order one has no effect for large orders. The continuous trajectory at time $v$ is the minimum of two and $2^{v-\log_2 s}$. Uniform time averages and logarithmically weighted discrete averages have the same limits for continuous tests. On the interval from $\log_2 m$ to $\log_2(m+1)$ excluding the right endpoint, there is no interior reset and variation is $O(1/m)$. The length is $(1/m+O(m^{-2}))/\log 2$ with natural logarithm in the denominator.

First ignore the reserved exceptions. Physical time runs as $\log_2 L+du$ at side time $u$. Each block has length $d(2j+1)$. In false blocks there is no event, so the trajectory is 2 after at most one unit of time. In true blocks the event spacing tends uniformly to zero as $j\to\infty$, since successive odd integers differ by two and $t\ge 2^{j^2}$. The first event is within a vanishing distance of the start. Hence these blocks contribute asymptotically unit mass at 1. Up to block $J$ all boundary costs are $O(J)$ against time of order $J^2$, and a partial final block is negligible.

For each $i$ the condition $4^i\mid j,\ 4^{i+1}\nmid j$ is periodic of density $3\cdot4^{-i-1}$. The same limiting frequency holds with weights $2j+1$ by summing arithmetic progressions. The tail $i\ge h$ has limiting frequency $4^{-h}$. Finite truncation followed by $h\to\infty$ proves the claimed law for an arbitrary sequence of truth bits.

All exceptions at a given reserved bit length lie in one interval of physical length $d$. They can affect the trajectory for at most one additional unit beyond the interval, since a common reset restores agreement and otherwise both trajectories saturate. Up to physical time $V$ there are only $O(\sqrt V)$ such intervals. Their total contribution vanishes in the average. This proves the theorem.

## 3. Recovering the bits

After the first $i$ digits have been removed, a zero at position $i$ leaves at most $4^{-i-1}$, while a one leaves at least $3\cdot4^{-i-1}$. These separated intervals allow uniform recovery from arbitrarily accurate rational approximations, without a convention on ambiguous expansions. The other reduction uses the geometric tail. Now apply Fields §§1–3. For computable fields truth bits can be enumerated on the positive side, so the mean is right-c.e. A right-c.e. real has c.e. degree by its upper cut, with the rational case computable. Conversely each c.e. degree occurs by the tower construction there. This is a degree assertion, since the displayed mean values themselves lie in a translate and reflection of a Cantor set.

In the complex orthogonal model the same budget law applies to the fixed extremal measurement network of [Logarithmic distributions, final section](../BoundaryProfilesAndQueries/Distribution.md) at physical budget $8m$. Its optimal score is exactly the best normalized packing score through order $m$ by the multiplicity-space upper bound and eight-dimensional lift there.
