# A parity test with two kinds of composite errors

## The arithmetic identity

Let $X/2<n\le X$ be even and let $I=[X/8,5X/8]$. Use ordered pairs $p+m=n$ with both entries in $I$, $p$ prime and $m\ge2$. For this test the cutoffs depend on **the complement itself**. Take $a=17/100$ and $b=191/500$. Retain $m$ if all its prime factors exceed $m^a$. Count with multiplicity the factors at most $m^b$ by $k$, the remaining ones by $j$. Let $S$ count retained pairs and $R$ count prime pairs. Predict the sign of $\lambda(m)=(-1)^{k+j}$ by
$$
f(k)=\begin{cases}-1&k\equiv2\pmod 3,\\+1&\text{otherwise}.\end{cases}
$$
Let $E$ count disagreements. Let $C_{kj}$ count retained composite complements with the indicated factors. Then exactly
$$
2E=S-\sum_{p+m=n\ \mathrm{retained}}\lambda(m)f(k),
\qquad E=R+C_{12}+C_{30}. \tag{1}
$$
Indeed all primes have $(k,j)=(0,1)$. For composites we have $ka+jb<1$ and $j\le2$. When $j=0$ we need $kb\ge1$. This gives the complete table.

| $j$ | Possible composite $k$ | Wrong predictions |
|---:|---|---|
| 2 | 0, 1 | 1 |
| 1 | 1, 2, 3 | none |
| 0 | 3, 4, 5 | 3 |

For a finite lower bound, replace the prime test on the **first** coordinate of the two error classes by the weaker requirement $p\ge2$ with least prime factor exceeding $p^{1/3}$. Call that switched count $W_*$. Then
$$
R\ge E-W_*.
$$
The slack is exactly the number of switched errors with first coordinate a semiprime. This proof works even when $X$ is small. Each retained pair uses extensive arithmetic information about $m$. The sign alone already partly detects primes.

The finite calculation uses three ordinary polynomial products with coefficients zero or one. Multiply the prime indicator by each of the roughness and disagreement indicators, and the weaker first-coordinate indicator by the triple-error indicator. For $X=2^e$ the entries start at $X/8$ and the coefficient for $n$ is at $n-X/4$. Packing in base $2^{32}$ is exact since a coefficient is at most $X/2+1$ and $3\le e\le21$. Integer powers implement the cutoffs including equality. The masks also check (1) on individual integers. Direct trial division tests the products through 1024.

## An asymptotic implication using ordinary distribution

Use $M=\mathfrak S(n)|I\cap(n-I)|/\log^2 X$ as in [the product calculation](Prior_Products.md). Here the interval length is at least $X/4$. We use the following two inputs, uniformly for these targets.

1. The rough population has $S/M\ge4\log((1/2-a)/a)-o(1)$.
2. For a composite cell with $k+j=r$, its count divided by $M$ is at most $4V_{kj}+o(1)$. Here $V_{kj}$ integrates $1/\prod_i t_i$ on the share simplex $\sum_i t_i=1$ with the last coordinate eliminated, divided by $k!j!$. The first $k$ shares lie in $[a,b]$, the others in $[b,1]$.

For the first estimate it suffices to sift the prime side at $X^a$ since $m<X$. Use [the lower linear sieve](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/) with distribution level tending to $1/2$ from below. At $2<s=1/(2a)\le4$ the limiting coefficient is $e^{-\gamma}f_{\rm low}(s)/a=4\log(s-1)$. For the second estimate partition the factors into fixed boxes. The [convolution distribution theorem, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) applies with one prime variable and the bounded product coefficients of the others. The upper sieve at ratio three on the reflected prime gives multiplier four. Sections 1–2 of the linked product calculation detail the interval separation, unit restriction, local factors and prime number theorem integral. Repeated factors cost $o(M)$ by summing $O(X/q^2)$ over possible repeated primes $q\gg X^a$. The difference between shares relative to $\log m$ and $\log X$ is $O(1/\log X)$, absorbed by outer boxes followed by refinement. The program checks arithmetic after these analytic inputs.

The exact rational bounds at the indicated cutoffs are
$$
S/M\ge 2.6531768-o(1),\qquad
4V_{12}<0.139777,\quad4V_{30}<0.195131.
$$
Using the unrounded values in [the transcript](Transcript.md), a target with $R=0$ has
$$
E/S\le 0.126229+o(1).
$$
Consequently **$E/S\ge0.1263$ suffices for every sufficiently large individual target**. Equivalently the signed sum in (1) need only be at most $0.7474S$. This is one-sided. There is no proof here that every large target meets it.

## How the verifier bounds the cells

The program allows $1/8\le a\le1/5$, $1/3\le b<1/2$. It bounds the population coefficient below by the first 32 positive terms of $8\operatorname{atanh}(1-4a)$. The simplex above the lower limits has width $h=1-ka-jb$ and projected volume $h^{r-1}/(r-1)!$. A minimum of the product of shares occurs at a vertex by concavity of the log. With $j>0$ it is at least $a^k b^{j-1}(b+h)$, since the smallest product adds all slack to a largest lower limit. With $j=0$ use $a^{k-1}(a+h)$ and also the reflected simplex of width $kb-1$ with product bound $b^{k-1}(1-(k-1)b)$ when positive. Take the smaller volume and larger product lower bound, then divide by $k!j!$.

For the two important triangles, use the affine image of the unit simplex with offset $(a,b,b)$ and scale $1-a-2b$, or offset $(b,b,b)$ and scale $1-3b$. Each contains the required region. Subdivide each side into 32 equal parts. The reciprocal product is convex since its log is convex. The integral on a subtriangle is bounded above by its projected area times the average of the three vertex values. Each corner is used once, each open edge vertex three times and each interior vertex six times. Round every reciprocal product up at precision $10^{-12}$.

For a chosen period $d\le8$, the solver selects signs on residues of $k$ modulo $d$ with $f(0)=1$ to ensure prime detection. The relaxation has zero prime mass, nonnegative cell masses bounded by the above caps and total at least the rational floor $s_0$. For each free residue, predicting the parity with greater total cap minimizes the remaining error cap. If the sum of error caps is $B$, the worst fraction is exactly $\min(1,B/s_0)$ whenever the full caps sum to at least $s_0$. Fill error cells first up to $s_0$, then fill other cells. The verifier checks the masses and searches all $2^{d-1}$ sign assignments. Each transcript row gives $k,j$, the cap and the allocated mass. Optimality concerns this particular relaxation only.

At the displayed cutoffs periods one and two allow fraction one. Period three gives the predictor in (1). A zero-pair allocation attaining about 12.62288% is explicit. The allocation witnesses insufficiency of these inequalities alone. It need not be realized by integers. No assumption of independence of prime events is used.

## Combining the stronger estimates

The sharper statement below depends on the dispersion and switching argument in [the sieve search](SieveSearch.md), including its earlier dependencies. This part especially needs independent mathematical review. On the ordinary side use the starting calculation in Section 3 there through $a=0.17<25/128$. The level $153/256$ does not cap the first branch there. We have $u_0=(1-a)/(2a)=83/34<3$, hence $P(v)=1$ throughout the remaining integral from 1 to $u_0$. This uses the integral itself, outside the narrower parameter range of the marked-weight optimizer. It gives
$$
S/M\ge4\log(83/34)-0.56145949-o(1)>3.00846-o(1).
$$
Both error populations are triples. Partition by a smallest factor, resolving ties in a fixed order. Its share is at most $1/3$, so the switched estimate applies with multiplier $3.44006$ in place of four. Summing the partition preserves the volume and the ordering divisors. Thus the stronger conditional upper bound at zero pairs is
$$
\frac{E}{S}\le
\frac{3.44006\,(V_{12}+V_{30})}{4\log(83/34)-0.56145949}+o(1)
<0.09574
$$
for sufficiently large $X$. The computed upper coefficient before losses is below $0.095739$. This would allow a signed sum as large as $0.80852S$.

There is also a separate improvement for the **original** $X$-based cutoffs $0.115,0.357$. Use the notation of [the rescue calculation](Rescue.md), distinct from (1). Its equality gives $2R=S-T/2-D+Z-U$. The first row of the sieve search gives $S-T/2\ge0.94287M$ with room. The switched sieve for $V$ removes primes only up to exponent $19/96<1/5$, so it bounds the same enlarged population as in that calculation. Using $U\le W=V-C$ and the unrounded values for both estimates gives
$$
2R\ge Z-D+\max\{0.05056M+C,\ 0.94287M-W\}
$$
for sufficiently large targets under those inputs. The constants are rounded down after subtraction. Neither test proves a pointwise sign estimate. A uniform estimate with an effective start, together with complete coverage below that start, would suffice.
