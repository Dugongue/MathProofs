# A full family of logarithmic laws with a hard budget decision

For the fixed cubic graphs of [the spectrum theorem](Spectra.md) consider the best normalized score up to a dimension budget, and its rescaled error,
$$
 F(m)=\max_{1\le u\le m}M_X(u)/u,\qquad
 Z_m=m(Q-F(m)),\qquad
 \nu_N=\frac{\sum_{m=1}^N m^{-1}\delta_{Z_m}}{\sum_{m=1}^N m^{-1}} .
$$
Here $\delta_z$ denotes unit mass. Use weak convergence. For $0\le a\le1$ write
$$
 \mu_a=\operatorname{Law}\big(\min(24\cdot 2^{aU},32)\big),\qquad U\sim\mathrm{Uniform}[0,1].
$$
Let $\mathcal K$ be the closed convex hull of this curve and $\delta_{32}$. Call a measure limit computable if it is a weak limit of a computable sequence of finitely supported rational probability measures with rational locations, with no convergence rate required.

**Theorem.** Among the spectrum constructions the possible limits of $\nu_N$ are **exactly** the limit computable members of $\mathcal K$. Every such limit can be realized while the language $Z_m\le24$ on binary budgets is NEXP-complete. We may require arbitrary fixed minimum girth and use the same graph in all four orthogonal fields of the spectrum theorem.

This extends the one-parameter family in [Logarithmic distributions](../BoundaryProfilesAndQueries/Distribution.md). The new family has unbounded affine dimension. Indeed for $0<a<\log_2(4/3)$ the nonconstant part of the law has right endpoint $24\cdot2^a$. Any finite collection with distinct such endpoints is linearly independent by inspecting the successive outermost intervals.

## 1. A necessary law for the whole family

Call $s=8t^d$ an event if its odd side $t$ is accepted. Up to a uniform $O(1/m)$ error for large $m$,
$$
 Z_m=\min(32,24m/s)
$$
where $s$ is the last event at or before $m$, taking just 32 if there is none. In fact outside event windows the large deficits are at least 32, and an order within 15 below $m$ has deficit at most 32 by the residue formula. Within any event window the smallest deficit divided by order occurs at the start, since $s>24$. Finitely many exceptional small orders eventually do not compete. In particular $Z_m\le24$ eventually holds **exactly** at events.

Use time $v=\log_2 m$. The ideal value resets to 24 at events, grows exponentially and stops at 32. Continuous uniform time averages up to $\log_2 N$ have the same weak limits as the discrete logarithmic averages. Indeed on $[\log_2 m,\log_2(m+1))$ there is no interior reset, the variation is $O(1/m)$, and the interval length is $(1/m+O(m^{-2}))/\log 2$ with natural logarithm in the denominator. Boundary terms vanish. Over a gap of length $a\le1$, starting with a reset, uniform time gives exactly $\mu_a$. Longer gaps give a mixture of $\mu_1$ and the capped point mass. This also holds for the final partial gap. Initial waiting gives the capped mass. Thus all subsequential limits belong to $\mathcal K$, and if the limit exists it is limit computable by the spectrum formula and decidability of NE languages.

## 2. Scheduling any prescribed limit

Take a computable sequence tending to the desired law. We may assume its terms are finite rational mixtures of $\delta_{32}$ and $\mu_a$ with rational $a\in[0,1]$. Here are details of this replacement. Work in Wasserstein distance of order one on $[1,47]$, clipping input atoms to this interval. The curve is Lipschitz by coupling with the same $U$. Discretize the parameter on a mesh $1/i$ and the weights on a mesh $1/i^3$, rounding with total weight error $O(1/i)$, and include the capped atom. These finite lists approximate the whole closed hull within $O(1/i)$. Distances to the input term are computable to within $1/i$ by elementary Riemann sums and sorting rational atoms for the one-dimensional transport distance. Selecting an approximate nearest mixture gives the required sequence.

We specify an acceptance rule on odd $t$ with the exponent $d$ available as a fixed parameter. In side time $u=\log_2 t$ the physical time is $v=3+du$. Use blocks
$$
 j^2\le u<(j+1)^2,\qquad j\ge1.
$$
At block $j$ simulate the sequence printer for $j$ steps from the beginning. Use its last completed mixture with at most $\lfloor\sqrt j\rfloor$ summands, or the capped atom by default. The selected indices tend to infinity since every fixed output eventually qualifies.

Divide the block into $j(2j+1)$ equal ticks in side time. Give each summand a consecutive segment in the listed order, rounding cumulative endpoints to ticks according to its weight. For the capped atom prescribe no resets. For $\mu_a$ prescribe one at the first tick of the segment and then at intervals of
$$
 h=\max(1,\lceil ja/d\rceil)
$$
ticks while still inside it. Ignore empty segments. These are **starts** of ticks. The corresponding physical gap $dh/j$ differs from $a$ by at most $d/j$, also when $a=0$. Extend the curve formula to slightly larger parameters when needed.

Uniform physical time in this block now gives the selected law up to an error tending to zero. Whole gaps contribute the approximating curve laws. Each incomplete final gap and the initial part of each capped segment before saturation have bounded length depending only on $d$. There are at most $\sqrt j$ segments and the block has length $d(2j+1)$. Rounding lengths changes proportions by $O(\sqrt j/(j(2j+1)))$. Thus full block averages converge to the desired limit. An incomplete last block is negligible relative to all earlier blocks.

Accept the first odd integer whose logarithm reaches each prescribed start. This delays physical resets by $O(d2^{-j^2})$ in the block, negligible even summed over the ticks. For instance discard the delay intervals and use the Lipschitz bound for the growth curve in elapsed time elsewhere. The last reset from an earlier block can affect at most a bounded initial portion. For large blocks every tick contains odd integers. Detect tick crossings using $\lfloor j\log_2 t\rfloor$, the binary length of $t^j$ minus one, comparing also the preceding odd integer. A block boundary can be handled by comparing directly with the first tick. All decisions so far take polynomial time in the binary length of $t$ for fixed $d$. In particular no time bound on the original convergent printer is needed.

## 3. Reserving a hard test

For a string $y$ of length $n$, reserve the odd integer whose binary expansion is a leading one followed by $y$, then enough zeroes and a final one to give length $(n+3)^2$. At reserved sides override the rule, accepting exactly when $y$ belongs to the NE language of bounded nondeterministic acceptance used in [Spectra, §3](Spectra.md). The format is unambiguous, and the test still belongs to NE on the binary side. The encoding has polynomial length. All modifications in a given reserved bit length lie in a side-time interval of length one. A discrepancy in the physical trajectory disappears by $\log_2(4/3)$ after the interval ends, since either a common reset intervenes or both values saturate. There are only $O(\sqrt U)$ such intervals up to side time $U$. The limiting distribution is unchanged.

For clarity, supplying $d$ to the schedule involves no fixed-point assumption. First use a single machine with an extra marked position $e<t$ on the unary input, applying the rule with parameter $e$ (reject zero). The time is polynomial in $t$ uniformly, including the simulated nondeterminism on reserved sides. Use [Grid, §4](Grid.md) with one extra input mark as in its tuple construction and require acceptance for a specified marked position. For a nondeterministic machine only this position needs an accepting tableau. Allocate all axes including the marking axis and the spare axis. After their number $d$ is fixed, specify the mark on the marking axis $i$ by the word $V_i^d B_i V_i^{-d}$. This introduces no new axes. The mark is $d\bmod t$, hence exactly $d$ for all sufficiently large sides. The finitely many changes are immaterial. Applying the packing construction gives the asserted graph.

The map $y\mapsto 8t^d$ on reserved sides now reduces bounded acceptance to $Z_m\le24$ up to finitely many exceptions, removable by hardwiring two constant yes and no budgets. Both exist since the source has infinitely many yes and no strings. Membership follows from the event test in §1 with a finite initial table. This proves completeness.

Finally the same statements hold for the fixed measurement networks in [Logarithmic distributions, final section](../BoundaryProfilesAndQueries/Distribution.md) with physical dimension budget $8m$. Its proof uses only the score $F(m)$, by decomposing the commutant into multiplicity spaces of dimension at most $m$ and attaining the converse with the eight-dimensional reference triple.
