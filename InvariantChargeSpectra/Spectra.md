# Which joint probabilities can computable events realize?

Work in ZF with one charge, a finitely additive probability on all subsets of the naturals vanishing on finite sets. For uniformly decidable events $A_i\subseteq\mathbb N$ let

$$
S(A)=\{(\mu(A_i))_{i\ge0}:\mu\text{ is a shift-invariant finitely additive probability}\}.
$$

One $\mu$ must work for all coordinates. Separate scalar ranges cannot even distinguish equal events from complementary ones when both ranges are the unit interval.

## Exact characterization

**Theorem.** The possible spectra are precisely the nonempty intersections in the countable unit cube of a $\Sigma^0_2$ family of closed rational halfspaces on finitely many coordinates. In other words, impose inequality $j$ in a computable list just when $\exists u\,\forall v\,R(j,u,v)$ for a decidable predicate. Both translations are uniform on the stated domains.

Moreover the realizing system for any such $K$ has a computable label $\pi \colon \mathbb N\to\mathbb N$. Given **any** finitely additive probability $\lambda$ on the labels, including one with atoms, and any sequence $x^a\in K$, there is one invariant $\mu$ satisfying, for every label set $B$ and every $i$,

$$
\mu(\pi^{-1}B)=\lambda(B),\qquad
\mu(A_i\cap\pi^{-1}B)=\int_B x_i^a\,d\lambda(a).
$$

Conversely for every invariant $\mu$ and every positive-mass label event the conditioned vector belongs to $K$. Prescribing the whole label marginal leaves the spectrum unchanged. The formula works even when all individual labels have mass zero.

Integrate finite-range functions by their level sets and bounded functions by uniform dyadic approximation. The sup norm estimate for the finite sums proves independence of approximation, linearity and positivity. Integration against a charge agrees with the ordinary limit of a convergent sequence.

### From observations to inequalities

Write $z(n)=(1_{A_i}(n))_i$. Impose $c\cdot x\le q$ whenever for some length $L\ge1$ every length-$L$ interval has average of $c\cdot z$ at most $q$, with $c$ rational of finite support and $q$ rational. This is the required quantifier pattern. Invariance proves each bound by averaging the first $L$ translates.

Suppose $x$ satisfies all bounds. Project onto the first $d$ coordinates and fix $L$. The set of interval averages there is finite, even if one cannot decide when it has been fully enumerated. Its convex hull contains the projection of $x$. Otherwise strict separation from a compact polytope gives a rational separating inequality by perturbation, contradicting the bounds.

For $d=L=t+1$ take the first coded rational convex combination of such intervals approximating the coordinates within $1/L$. Existence follows by rational approximation of the coefficients. Let $\rho_t$ be the corresponding mixture of uniform interval probabilities. For every set $E$ the successor discrepancy is at most $1/L$. Integrating $\rho_t(E)$ against the given charge on $t$ yields an invariant probability with all prescribed coordinates. Using intervals starting at zero already proves nonemptiness without constraints.

### From inequalities to observations

Expand the list by pairing each inequality with each proposed witness $u$. Renumber these copies by $j$. Each copy is active unless a decidable search eventually refutes it. Normalize its coefficient vector to have $\ell^1$ norm at most one by dividing both sides by a positive rational.

At level $s\ge1$ take $d_s\ge s$ large enough to cover the first $s$ supports. Consider all vectors in the first $d_s$ coordinates on the grid of step $1/s$ in the cube, extended by zeros. For each such $y$ and each label $a\le s$, emit $(s,y,a)$ once all of the first $s$ copies violated by more than $1/s$ have been refuted. Dovetail all searches fairly with deterministic ties. Emit each triple only once.

For every $x\in K$, rounding down its first $d_s$ coordinates gives a vector that passes this test eventually for each allowed label. Hence the stream is infinite and computable. Its levels tend to infinity since each level emits only finitely many triples. For each permanently active copy $c\cdot x\le q$, every sufficiently late output satisfies $c\cdot y\le q+1/s$.

Give output number $b=1,2,\ldots$ a consecutive block of length $b$, labeled $a$. At offset $h=0,\ldots,b-1$ set

$$
1_{A_i}=\lfloor(h+1)y_i\rfloor-\lfloor h y_i\rfloor .
$$

This defines uniformly decidable events. Every subinterval of a block has count error less than one per coordinate by telescoping. Uniformly in its start, a length-$L$ interval meets $o(L)$ blocks. After the first $M$ blocks all lengths exceed $M$, giving at most $M+2+L/M$ pieces.

Thus for each active inequality the supremum of the length-$L$ averages of $c\cdot z$ has limsup at most $q$. The finitely many early blocks contribute bounded total error. Later blocks contribute at most an arbitrarily small error per site plus one per piece. Invariance gives the inequality. Labels change only at block boundaries, which by the same estimate have mass zero for every invariant probability. Consequently restriction to any positive-mass label event followed by normalization preserves invariance.

### Prescribing the marginal

Fix a charge $\eta$. For label $a$ and precision $t\ge1$ use the first block of length at least $t$ with label $a$ and slopes within $1/t$ of $x^a$ on the first $t$ coordinates. Rounded grids at arbitrarily high levels ensure existence. Write $p_{a,t}$ for uniform probability on that block. Define

$$
\mu(E)=\int_a\left(\int_{n}p_{a,n+1}(E)\,d\eta(n)\right)d\lambda(a).
$$

The inner probability is invariant by the endpoint estimate, has label $a$ with certainty and gives each event mass $x_i^a$ by the discrepancy bound. This proves both formulas without interchanging finitely additive integrals. In particular taking a constant sequence realizes every point. The map $B\mapsto\pi^{-1}B$ embeds the label algebra modulo null sets isometrically for symmetric difference, with each embedded event invariant modulo null sets.

### A sharp scalar consequence

A real $\alpha\in[0,1]$ is the maximum mass of a decidable event precisely when its strict rational upper cut is $\Sigma^0_2$. Indeed if the maximum is below $r$, some common length gives a uniform bound strictly below $r$. Otherwise for every length there would be an interval of average at least $r$ (the possible counts are finite), and integrating the first such intervals against a charge would attain at least $r$. Conversely impose $x_0\le q$ for all rationals in the upper cut. This realizes the entire interval $[0,\alpha]$.

For example let $H$ be the halting set relative to the halting problem. Then $\alpha=1-\sum_{j\in H}2\cdot3^{-j-1}$ has such a cut by finite partial sums and the $\Sigma^0_2$ normal form for $H$. From $\alpha$ one can recover $H$ by the gaps between the two possible Cantor subintervals at each digit. Thus even decidable observations can have a maximum computing the second jump.

See [the arithmetic applications](Diophantine.md), [the geometric realization](Geometry.md) and [the source and finite rounding argument](Guide.md).
