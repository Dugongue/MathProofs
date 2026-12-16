# A transfer with an explicit starting point

This argument uses only elementary arithmetic and the [aligned transfer](Transfer.md). It supplies a precise conditional way to join a finite proof to a statement over infinitely many scales.

For integers $h\ge2$ and $d\ge3$ put $Y=2^{dh}$. Let $B_d(h)$ count the indices $Y\le s<2Y$ for which $2s$ admits **no** prime pair with one summand at most $h^2$.

**Implication.** If even $N\ge8$ fails Goldbach and $h=\lfloor\sqrt{N-3}\rfloor$, then
$$
B_d(h)\ \ge\ 2^{(d-2)h}.
$$

Indeed take $t=N/2$ and $P$ the product of the odd primes at most $h$. Every $s$ in this interval exceeds $t$ since $N\le (h+1)^2+2$ and $2^{3h}>( (h+1)^2+2)/2$ for $h\ge2$ by induction. For $s\equiv t\bmod P$, any successful small summand $p$ would be odd, $3\le p\le h^2\le N-3$. If $N-p$ is composite it has an odd prime factor at most $h$, which would divide the larger prime $2s-p$. This is impossible. Hence every such index contributes a failure.

The product of **all** primes through $h$ is at most $4^h$. To see this, use induction starting at 1 and 2. An even $h>2$ contributes no new prime. At $h=2m+1$ the primes above $m+1$ through $2m+1$ divide $\binom{2m+1}m$, which is at most $2^{2m}$ since two middle terms are equal. Multiplying by $4^{m+1}$ proves the induction. Thus at least $\lfloor Y/P\rfloor\ge2^{(d-2)h}$ indices are aligned.

## An executable implication

Suppose one has a **proved** estimate $B_d(h)\le 2^{d\alpha h+c}$ for every integer $h\ge h_0$, where $c\ge0$. With $\delta=d-2-d\alpha>0$, set
$$
H=\max(h_0,\lfloor c/\delta\rfloor+1).
$$
Every potential failure with $h\ge H$ contradicts the two inequalities. The preceding range needs checking through the largest even number at most $H^2+2$. The verifier checks both minimality and the first unchecked value. Equality of exponents cannot give a contradiction. If $\delta\le0$ this particular comparison never works.

At $d=8$, $\alpha=7/10$, $c=289$, $h_0=724$ the required endpoint is 524178. The finite audit through 524288 overlaps it. Changing $c$ to 290 requires $H=726$ and leaves a gap. These parameters exercise the strict inequality and the boundary of the calculation. **There is no bound on $B_8(h)$ of this strength established here.** The Boolean answer of the module tests the overlap conditional on that estimate. The unbounded Goldbach question remains unresolved.

## Why this may be a poor analytic target

An exceptional-set theorem for unrestricted summands gives a lower bound on the number of restricted failures, in the wrong direction. There is another issue even under a crude random model. There are about $h^2/(2\log h)$ candidate primes and each reflected label has prime probability of order $1/h$ at the lifted scale. Independent trials in this model suggest a failure fraction of size $\exp(-O(h/\log h))$. The displayed sufficient bound would demand exponential decay in $h$. Independence is only a heuristic, but this calculation warns against treating the illustrative hypothesis as a plausible consequence of a standard mean estimate.

A more targeted sufficient condition is to exclude **entire missing residue classes**. In each shell only test the classes of $s$ modulo $P$ represented by $N/2$ with $h^2+3\le N\le(h+1)^2+2$. One successful restricted pair anywhere in each required class suffices, regardless of the number of failures elsewhere. This avoids the global decay requirement. Uniform control of those specific classes is still missing.
