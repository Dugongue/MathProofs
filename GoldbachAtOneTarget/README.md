# Goldbach at a prescribed target and in short intervals

**Status. Binary Goldbach remains open.** These research notes present analytic arguments for partial results. No finite verification of Goldbach enters any proof. The estimates are asymptotic, the results have not been independently refereed, and no priority claim is intended.

## The pointwise problem

Fix an even integer $n$ and take primes $p$ between $n/3$ and $2n/3$. Write $m=n-p$ and let $\mu$ denote the Möbius function. Give each representation with $m$ prime the positive weight $\log m$. The [divisor argument](Sieve.md) expresses the total weight as
$$
R_{\log}(n)=\mathcal M(n)+C_D(n)+O_A(n/\log^A n),\qquad
\mathcal M(n)=\mathfrak S(n)\int_{n/3}^{2n/3}\frac{dt}{\log t},
$$
where $\mathfrak S$ is the Goldbach singular series and
$$
C_D(n)=\sum_p \mu(m)\sum_{\substack{e\mid m\\1<e\le D}}\mu(e)\log e.
$$
For any fixed $A>0$ one can take $D=\sqrt n(\log n)^B$ with $B$ sufficiently large. Every prime complement makes zero contribution to $C_D$ because its only eligible divisor would have to be strictly between one and itself. Nonsquarefree complements also give zero. The unknown signed term therefore concerns squarefree composites alone.

Moving $D$ upward within the specified range changes this statistic by less than any prescribed log-power error, with the starting exponent $B$ chosen accordingly. The estimate gives no such cancellation below the starting cutoff. If $n$ fails Goldbach then the signed term must offset the main term to within that error. A fixed fractional saving on the negative side at every sufficiently large target would rule out all large failures. Even that sufficient condition would leave a separate initial range to handle.

## What the other arguments establish

| Note | Result | Limitation |
|---|---|---|
| [Fixed candidate pools](Pool.md) | A mean square bound for translates of arbitrary large sets, sharp in order for the stated generality. Even a set retaining half of a natural prime pool can miss a whole central interval. | Deleting candidates does not show that the full set misses a target. |
| [Small summands and aligned classes](Transfer.md) | A power saving on restricted failures would force many representations of every large target. A two-sided relative asymptotic with power-saving exceptions is impossible at this cutoff. | The fluctuations do not show that any count is zero. |
| [Three interval scales](Intervals.md) | **Assuming RH**, every sufficiently large interval $(X,X+(99999/100000)\log^2 X]$ contains $\gg\log^2 X$ distinct even targets with $\gg X/\log^2 X$ representations each. | A specified even integer may be missed. |
| [The signed deficit](Joint.md) | The same composite-only statistic is small in mean square over intervals of length $X^\theta$ for $1/3<\theta<1$, uniformly over the indicated progressions and cutoffs. Under RH it clears a sufficient threshold on many targets at the shorter scale above. | Neither estimate excludes an isolated deficit. |

The conditional argument uses three overlapping scales to test whether equality in a reflected variance bound can persist. The literature and proof inputs are given in each note. The two short-interval conclusions concern different scales and have different hypotheses.

The outstanding step is to separate a prescribed target from the exceptional set. In particular, the estimates do not justify substituting the central shift into an average or varying a divisor cutoff down to one.
