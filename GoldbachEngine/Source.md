# Reproducible source and supporting notes

Save the raw text of this page as Source.md. Run the first block with Python 3.11 in the same directory. It verifies the embedded SHA-256 manifest and creates a fresh GoldbachEngine folder. From that folder run `python -B regression.py` and `python -B test_goldbach.py`. The numerical and finite tests do not establish the infinite conjecture.

~~~python
from pathlib import Path
import hashlib, re
text = Path('Source.md').read_text(encoding='utf8')
pairs = re.findall(r'^### File ((?:prior/)?[\w.-]+)\n\n~~~~~~\w+\n(.*?)^~~~~~~$', text, re.M | re.S)
data = {name:body.encode('utf8') for name,body in pairs}
if len(pairs) != 57 or len(data) != 57:
    raise ValueError('Incomplete file set')
manifest = data.pop('SHA256SUMS.txt')
expected = ''.join(f'{hashlib.sha256(v).hexdigest()}  {k}\n' for k,v in sorted(data.items()))
if manifest != expected.encode('utf8'):
    raise ValueError('Checksum mismatch')
data['SHA256SUMS.txt'] = manifest
out = Path('GoldbachEngine')
out.mkdir()
for name, content in data.items():
    path = out/name
    path.parent.mkdir(exist_ok=True)
    path.write_bytes(content)
print('Verified and restored 57 files.')
~~~

### File Effective.md

~~~~~~markdown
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
~~~~~~

### File Parity.md

~~~~~~markdown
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

Use $M=\mathfrak S(n)|I\cap(n-I)|/\log^2 X$ as in [the product calculation](prior/Products.md). Here the interval length is at least $X/4$. We use the following two inputs, uniformly for these targets.

1. The rough population has $S/M\ge4\log((1/2-a)/a)-o(1)$.
2. For a composite cell with $k+j=r$, its count divided by $M$ is at most $4V_{kj}+o(1)$. Here $V_{kj}$ integrates $1/\prod_i t_i$ on the share simplex $\sum_i t_i=1$ with the last coordinate eliminated, divided by $k!j!$. The first $k$ shares lie in $[a,b]$, the others in $[b,1]$.

For the first estimate it suffices to sift the prime side at $X^a$ since $m<X$. Use [the lower linear sieve](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/) with distribution level tending to $1/2$ from below. At $2<s=1/(2a)\le4$ the limiting coefficient is $e^{-\gamma}f_{\rm low}(s)/a=4\log(s-1)$. For the second estimate partition the factors into fixed boxes. The [convolution distribution theorem, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) applies with one prime variable and the bounded product coefficients of the others. The upper sieve at ratio three on the reflected prime gives multiplier four. Sections 1–2 of the linked product calculation detail the interval separation, unit restriction, local factors and prime number theorem integral. Repeated factors cost $o(M)$ by summing $O(X/q^2)$ over possible repeated primes $q\gg X^a$. The difference between shares relative to $\log m$ and $\log X$ is $O(1/\log X)$, absorbed by outer boxes followed by refinement. The program checks arithmetic after these analytic inputs.

The exact rational bounds at the indicated cutoffs are
$$
S/M\ge 2.6531768-o(1),\qquad
4V_{12}<0.139777,\quad4V_{30}<0.195131.
$$
Using the unrounded values in [the transcript](status.json), a target with $R=0$ has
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
~~~~~~

### File README.md

~~~~~~markdown
# Universal Engine for Goldbach

**Goldbach remains unresolved.** The Engine now verifies a contiguous finite prefix, optimizes a parity test against explicit zero-pair distributions and checks the arithmetic needed to connect a proposed infinite estimate to finite coverage. It cannot prove the missing uniform estimate.

## What changed

* [Parity](Parity.md) gives an exact sign identity. At the chosen relative cutoffs only two classes of three-prime products imitate a prime. Using ordinary sieve inputs, disagreement on at least 12.63% of retained pairs suffices at a sufficiently large target. Stronger dispersion estimates would reduce this to 9.574%. These are sufficient thresholds, not progress percentages. The counts still contain the unknown prime-pair contribution.
* [Sieve search](SieveSearch.md) and [recovery](Rescue.md) give a separate test for the earlier signed sum. Their combined inequality appears at the end of the parity note. The numerical margins are checked with rational bounds. The analytic arguments require independent review.
* [Transfer](Transfer.md) shows how to certify a parent from a restricted pair at a larger target. [Effective transfer](Effective.md) proves a precise implication from a hypothetical estimate at larger scales. It explains why the example hypothesis may be too strong and identifies the particular residue classes that matter.
* [The transcript](status.json) separates the universal result, conditional calculations and finite coverage. The universal query is deliberately left unresolved. No assumed estimate is registered as a fact.

## Finite audit

For each even integer from 6 through 524288 the program uses the dyadic window containing the target. For 262138 of these it obtains a positive lower bound from the difference between the disagreement count and a switched composite count. The four remaining targets have the following certificates outside that argument. The case 4 is checked separately by 2 + 2. Together these cover all 262143 even targets starting at 4.

| Target | Larger pair | Transferred pair |
|---:|---|---|
| 14 | 56 = 3 + 53 | 3 + 11 |
| 16 | 34 = 3 + 31 | 3 + 13 |
| 62 | 4052 = 3 + 4049 | 3 + 59 |
| 64 | 8254 = 11 + 8243 | 11 + 53 |

This range tests the method. It makes no claim to extend computational records. In a separate replay the earlier 86016 targets include 689 failures and three rounding ambiguities of the old numerical test. All receive positive finite lower bounds from the recovery module. Those windows overlap the contiguous run.

## Run and verify

Use Python 3.11 with the standard library in the extracted directory. Run without optimization so assertion-based tests are active.

~~~text
python -B goldbach.py status
python -B regression.py
python -B test_goldbach.py
python -B goldbach.py solve example.json
~~~

The optional argument after status is the last dyadic exponent from 3 through 21. The default is 19. The first test suite replays the previous Engine. The second checks individual adapters, altered evidence, 72 minimax problems, independent trial division through 1024, every prefix window, the four repairs, the signed replay and the conditional arithmetic. For a single user-selected problem save the JSON produced by solve and pass its path as the second filename to verify. The status file is a collection of reports with its own replay in the second suite.

| Task kind | Meaning of a true answer |
|---|---|
| parity_budget | The worst error fraction in the specified zero-pair relaxation lies strictly below the requested threshold. |
| parity_window | The finite difference bound is positive at every target in this window. |
| signed_rescue | A verified finite lower bound reaches the requested minimum at this target. |
| sieve_margin | A rational enclosure exceeds the requested coefficient. |
| digit_transfer | A restricted lift exists at the specified depth. |
| tail_cover | The given hypothetical estimate would cover the range beyond the specified endpoint. |

The launcher imports the earlier Engine and registers all six tasks. The finite verifier recomputes the window statistics and uses trial division on the lifts. A false result for one method does not assert the existence of a counterexample. Supporting arguments from the earlier work are in the prior directory. Its program listings document those earlier calculations. The files in this directory are the active implementation.

## The next mathematical question

Can one control the upper tail of the signed sum in equation (1) of the parity note at **each** even target, or force a restricted lift at every target where the sign argument fails? A result on average leaves room for isolated failures. The explicit composite allocation in the transcript shows exactly how the current cell bounds can accommodate zero prime pairs. Neither the finite computation nor the optimization supplies that missing arithmetic information. No analytic proof in this package has been formally verified.
~~~~~~

### File Rescue.md

~~~~~~markdown
# Recovering discarded composites in the single signed test

The signed sum of [the single-sum argument](prior/Single.md) uses weights that can become negative. On the prime side we recover exactly the loss from negative weights on odd factor counts. On the switched side we exclude a further disjoint set of composites by a least-factor test. These changes retain the original signed sum. There are two results with different scopes.

* A finite integer inequality certifies every target in the three earlier stress tests, including every failure and every rounding ambiguity. It needs no asymptotic threshold.
* Subject to the unsigned sieve estimates in the single-sum and [product arguments](prior/Products.md), the enlarged sufficient condition below applies uniformly at all sufficiently large targets. An additional simplification has an exceptional set. The results do not prove Goldbach for arbitrary even integers.

## 1. Two corrections

Let $X/2<n\le X$ be even, $I=[X/8,5X/8]$ and $I_n=I\cap(n-I)$. All ordered pairs sum to $n$ and have both entries in $I$. Let $R$ be the ordered prime-pair count. Put $a=0.115$, $b=0.357$, and call $m$ rough if all its prime factors are at least $X^a$. Write $k(m)$ for the number of its prime factors at most $X^b$, and $\Omega(m)$ for their total number without the cutoff, both with multiplicity. Put $\lambda(m)=(-1)^{\Omega(m)}$. On pairs $p+m=n$ with $p$ prime and $m$ rough define
$$
C_0=\sum(2-k(m)),\qquad
D=\tfrac12\sum\lambda(m)(2-k(m)),\qquad
Z=\sum_{\Omega(m)\ {\rm odd}}(k(m)-2)_+,
$$
where $x_+=\max(x,0)$. In particular every positive contribution to $Z$ has a complementary product of at least three primes. The signed observable $D$ is unchanged.

On the switched side take every $j+m=n$ with $m$ rough, $\Omega(m)=3$ and $k(m)=1$. Do not test $j$ for primality in either of these two counts. With $P^-(j)$ its least prime factor, put
$$
V=\#\{P^-(j)\ge X^{1/5}\},\qquad
W=\#\{P^-(j)>X^{1/3}\},\qquad C=V-W.
$$
The count $C$ consists of explicit composites once $X^{1/3}<X/8$. Both $Z$ and $C$ are nonnegative. Their positive contributions are disjoint even as ordered integer pairs, since the first coordinate is prime in one and composite in the other.

**Finite identity and bounds.** Assume $X^b<X/8$ and $X^{1/3}<X/8$. Let $U$ count those switched pairs for which $j$ actually is prime. Then
$$
2R=C_0/2-D+Z-U,\qquad
\boxed{4R\ge C_0-2D+2Z-2W\ge C_0-2D-2V.} \tag{1}
$$
Indeed $C_0/2-D$ selects odd $\Omega$ with weight $2-k$. A prime contributes two. At most two factors can exceed $X^b$ since $3b>1$. Every odd-count composite thus has at least one marked factor. If it has just one, it must be a triple and its contribution is counted in $U$. Two marks contribute zero and larger counts contribute exactly $-Z$ in total. This proves the identity. Every prime on the switched side survives both tests, giving $U\le W\le V$.

The stronger lower bound gains $(Z+C)/2$ in the scale of $R$ before rounding. In fact the stronger bound leaves a loss of exactly $(W-U)/2$. This loss counts products of two primes in the switched first coordinate, each exceeding $X^{1/3}$. Three such factors would already exceed $X$.

## 2. Pointwise sufficient input

Use $L=\log X$ and the earlier normalization
$$
M=\mathfrak S(n)|I_n|/L^2,\qquad
\mathfrak S(n)=2\prod_{q>2}(1-(q-1)^{-2})
             \prod_{q\mid n,\ q>2}\frac{q-1}{q-2},
$$
where $q$ ranges over primes and $|I_n|$ is interval length. In terms of the estimates from the cited arguments, at every sufficiently large even target the new bound is
$$
\boxed{2R\ge Z-D+\max\{0.04M+C,\ 0.935M-W\}.} \tag{2}
$$
Thus positivity follows if $D$ is strictly below $Z$ plus this maximum. This always includes the former sufficient condition $D<0.04M$. It does not require cancellation of a second signed sum.

To justify (2), first note that $C_0/2=S-T/2$ in Section 2 of the [single-sum argument](prior/Single.md). That calculation gives a lower limiting coefficient greater than $4.860784-7.850266/2=0.935651$ in units of $M$. Using $U\le W$ proves the second option. For the first option it is important that the upper estimate extends to $V$. An upper estimate only for $U$ would be insufficient. Section 4 of the [product argument](prior/Products.md) starts its switched upper sieve at exponent $0.1$ and subtracts lower estimates for the least eligible prime up through $19/96<1/5$. Every first coordinate counted by $V$ survives all those exclusions, even if the sieve omits factors dividing $n$. The indicated triple population is the same one used for $U$, and repeated large primes cost $O(X^{1-b})$ by summing $X/q^2$ over $q>X^b$. Consequently
$$
V\le(3.4474 J+o(1))M,\qquad
J=\int_a^{1-2b}\frac{\log((1-b-v)/b)}{v(1-v)}\,dv<0.259426.
$$
Since $U\le V-C$ and $0.935651-3.4474\cdot0.259426>0.04$, the first option follows. The analytic dependency here includes the modulus splitting and the numerical bounds in the two earlier arguments. Finite replay does not verify those inputs.

## 3. A larger allowance outside a numerical exceptional set

For some $c>0$, outside $O(X\exp(-c L^{1/3}))$ targets, we have
$$
W\le(2J+o(1))M.
$$
In particular **$D\le Z+0.416M$ suffices on these targets** for sufficiently large $X$, since $0.935-2\cdot0.259426>0.416$. There is no additional progression exclusion in the estimate for $W$.

Here are the details of the application of the [mixed switching proof](prior/Mixed.md). Split $W=W_1+W_2$ according to $\Omega(j)=1,2$. These counts are used only in the proof of the typical estimate. The finite algorithm never separates them. Since $\log 2<1$,
$$
W\le W_1+W_2/\log 2.
$$
The two populations of $j$ have limiting volumes $1$ and
$\tfrac12\int_{1/3}^{2/3}dt/(t(1-t))=\log 2$.
In particular after weighting, the two volumes agree. The product variable $m$ has volume $J$. Ordered lists for equal-status factors are divided by the appropriate factorial. Ties have power-saving total cost. The continuous densities on $I$ are the volumes divided by $L$, with $O(L^{-2})$ errors and total variation $O(1/L)$. This follows by fixing all but the last prime and writing its value as the product variable divided by the fixed factors. All logarithmic shares are bounded away from zero, so replacing $\log j/L$ or $\log m/L$ by 1 changes the scaled integrals by $O(1/L)$.

Take $Q=\exp(L^{1/3})$ and the arcs of radius $Q/X$ at reduced fractions of denominator at most $Q$. The [bilinear estimate](prior/Arcs.md) for the triple sum applies with the two large factors above $X^b$ and the third at least $X^a$. In particular both grouped variables in the dyadic argument have size $\gg X^b$. Off the arcs the bound is $O(XL^6/\sqrt Q)$. The weighted $j$ sequence has bounded coefficients, so Parseval gives a sum of squared minor-arc errors $O(X^3L^{12}/Q)$, losing $O(XL^{18}/Q)$ targets at threshold $X/L^3$.

On the arcs, use [the prime twist estimate](prior/First.md) and equation (4) of [the mixed argument](prior/Mixed.md) at factor counts one, two and three. For a possible exceptional character with zero $\beta$, the exceptional density of a product of $k$ primes is its ordinary density times $(-1)^k x^{\beta-1}$ at product value $x$. This holds for one factor directly and for the other counts by successive partial summation. All factor scales are at least $X^a$, so the same exponential savings absorb the character and phase losses. Thus the weighted $j$ density has principal part $2/L+O(L^{-2})$ and exceptional part $O(L^{-2})$ because the signs for one and two factors are opposite and $j^{\beta-1}\le1$.

The arithmetic estimates of Section 3 of the mixed argument depend only on the two character coefficients. After numerator summation the absolute mixed factors sum to $o(\mathfrak S(n))$, and the double exceptional factors to $O(\mathfrak S(n))$. The latter multiply a convolution with one density of size $O(L^{-2})$, giving $O(M/L)$. The principal product gives $(2J+o(1))M$ after omitting $O(XLQ^{-1/2})$ targets for the singular-series tail. This proves the stated estimate, for example with $c=1/3$. The numerical exceptional set may still contain an isolated target.

## 4. Exact replay

Run **python -B rescue.py** using the standard library. The function **audit** takes a dyadic exponent and sweeps every even target in the window. To replay one result independently of the packed products use

~~~python
from rescue import Window, verify

c = Window(18).replay(132422)
print(c)
print(verify(18, 132422, c))
~~~

Here $2D=78$, $C_0=2526$, $Z=160$, $V=63$ and $W=39$. The lower bound rounds up to 673 ordered representations. This target had failed the original signed test. The verifier takes the independently expected scale and target, rejects a changed record and recomputes each input sum.

| $X$ | Original failures | Rounding unresolved | Repaired by $Z$ | By $Z+C$ | By either option in (2) |
|---:|---:|---:|---:|---:|---:|
| 16,384 | 100 | 0 | 87 | 91 | 100 |
| 65,536 | 285 | 1 | 279 | 284 | 286 |
| 262,144 | 304 | 2 | 306 | 306 | 306 |

The last three columns count **numerical input tests** on the union of the first two columns. They use $D-Z<0.04M$, $D-Z-C<0.04M$, then the two options together. The asymptotic starting threshold in (2) is unknown. The following independent finite implications use (1) instead. They certify all 86,016 targets, including the 692 failures and ambiguities.

| $X$ | Even targets | Minimum coarse integer lower bound | Minimum stronger integer lower bound |
|---:|---:|---:|---:|
| 16,384 | 4,096 | 47 | 52 |
| 65,536 | 16,384 | 148 | 170 |
| 262,144 | 65,536 | 448 | 548 |

The program packs integer convolutions in base $2^{32}$, shifting each signed or ordinary coefficient by $e=\log_2 X$ and subtracting $e$ times the first-prime population afterward. The other coefficients are nonnegative. No carry is possible since $2eX<2^{32}$ over the supported range. There are three products of the prime mask with the signed, ordinary and excess weights, and two products of a triple mask with least-factor masks. Each failed or ambiguous input is also checked by direct summation. The scale-dependent cutoffs are implemented by integer powers. To reproduce the earlier rounding bands, the prime product is truncated at 10,000 and the omitted factors are bounded below by the telescoping integer product $9999/10000$. The logarithm of 2 is enclosed by the series for $2\operatorname{atanh}(1/3)$ with a geometric tail.

### What the finite computation knows

The prime mask is used only on the first side. No convolution squares that mask, no direct prime-pair count is supplied, and the switched upper counts check only small divisors of the reflected label. In particular the integer cube-root cutoff lies below the square root of every label on these scales. The earlier sufficient test itself includes a prime-pair contribution $-R$ in $D$. Evaluating that sum by factorization gives substantial arithmetic information about each complement. The combined statistics can therefore constrain $R$ very tightly. The computation does not establish any uniform estimate for them. Even the coarse certificate, which discards both improvements before rounding, already gives the positive finite bounds in the table.
~~~~~~

### File SHA256SUMS.txt

~~~~~~text
1fdbc454374b8bfd9d8cc10bc64281eb886cba1af01ca9316b979e24105e9347  Effective.md
9f3388a52b0eef471b6daf58d0f00a50ba6445a15aef339368b4f3e1bbb8138d  Parity.md
55e82cf54e7781c838e0f81c10fadca50f3ef89ac66981cd176c5163cc39790f  README.md
f5bf03c2d834079ef7a56e7e318c4cf207a0d8647515e568b9ac59cb20e928be  Rescue.md
2040815ae8aca5d194ffa80b1200f702d34074f06c9121aab254a70ac3c72587  SieveSearch.md
931bbfd06f40c2672a5de6addcad5adc51016ed16ed5495d78e87249b9848edc  Transfer.md
7efd0953ad72ac38fa83aaea7be9ae8dfa176eb192fa504d3b950dce0e6b628a  alternatives.py
21a8936c4b484230938415143406c1133e17f4783b74417d78c4ea0362ae2282  arithmetic.py
88d5552d0f42827b59f3ffd3a85269ca76c6294c80948e60dd80b189e736d140  audit.py
40acec0db2f0bf8f50f2dafafe7acad112981732245b5c812ff873fe3c732b6a  concentration.py
b3418cc7095dc6830e727814adc351e9096516b3b5313927558939f7923b7b16  engine.py
4ef536eba290677b3c00a374dbb4bb0c4d1d4e556bd2da3055942308984250f0  example.json
f1f27965e9403e8c10965456393556e8de956b80b5d006bef6c7c9d8cc69fbe8  extended.py
ae7213f9d9a8b9a7783668fc4a3c8f91d859d16c5d46ee450f9813016cdfceea  geometry.py
0d64cf7aa5bf8d8c387bec62f94b225b7b058a12b46757bbf9e766ac8d2dbb0e  goldbach.py
fb639f5f3f8c9ddf9f370ecd0255ae54d255c8c0872f5cbbd8fccfd3bafeb364  graphs.py
a6698b38634437cd3288c8118181ccb82b914424bf7b07d793267847210bbb4a  hidden.py
144101497e70c35306c23c1977e5f315b1caf7b73d23da9e0d5b5955b9b0b68a  jets.py
af0c0457eb10fd1cde7f7cf876bd05e1a137a232a7df3790390aeb30b034f4a7  menus.py
be829bf8a75431cfec13c0ecf2c1166d2711667f43c4f53815266515bc532bc4  parity.py
42db5e35b54c438940b13776371afc949c2ccf1b239acc340933858fdc0338fd  polynomial.py
67a231b5ff9503911b8adf7f4eb7af6c86df91497367f1faeec6f19d9df1aa4b  prior/Arcs.md
24e3d06f283c68326731132bd0b24d0d511689e2e5ed6ead527b6946a2e8955f  prior/Bilinear.md
b9fbd8eb9cda13269217ba6eb95569e9b8fb085b9313df08955f40ad407be33a  prior/Checks.md
faf779ea67d9f28e132f22713ac6b12e6c145fc486885c0190c4c6e73f727fe0  prior/Concentration.md
8197ae767085766686e79323c9b5b2212b99faa5ad779ece3540a8cb71fb4a66  prior/Criterion.md
545004aea95f0a396354a997d802502f17f9d4fa5eaacab4d1d66b20faf2fd7b  prior/EarlierChecks.md
e6be7f2405309f5cdf789e0cbdd189223d9432da3f30e5eea441c6ecc750462b  prior/First.md
af56060378e5b325c73df4183377de020a2fcd8d1263698a4c97ce011a9c5d0f  prior/ForcedFactors.md
0cc5fb8f241951efe9de7750736d0d9cea4da242f402b1f07c0327f0f5a2e21f  prior/Hybrid.md
7bba13af8d002e0dcc9562dd8f877a140951c0514decd742e89c35e59d86fa0f  prior/ImprovedMean.md
be9fb44c962b91aebc28f4919e112375c58fb4ca375d3d317bbb29997bab90da  prior/LocalFactors.md
1a70a5b88d9ac4857e0b8aa0d1ad5204997dc9eccbbe18bd1db2007058e77fce  prior/Mixed.md
8f885f8e7db69daa86b58510f80f57bee6eadb223ba4e120f48c41923b3a90df  prior/Model.md
e1a2d9a3ac7d0f0f0b40a06be5532bb398ce19c4a9e0f8e2f5b5a1308fffa5ba  prior/Pointwise.md
bba4783a53cdd0e421dbdb0d5c6a94bb90abe8ba76efdcccfa305edb186978b4  prior/Products.md
3c0da5a25dcea3c99acb111a308f0eb0381ed5cca567d06bc34b26b6e692808e  prior/Programs.md
c22bf1f3c17b94310ec58c72751396a9d28ec32d5b31514f67b5b304ea6fb2c9  prior/Shared.md
c3949496149b64bf0520aa2a53b2d1a9ae5291d5de8e3c23c58866f27a01377e  prior/Signed.md
85cc21597710d5d872e17440acb7aeae43ea79d912ce1cf06e3d94d68c73214d  prior/Single.md
36e638cfbc8669ab50083f255adf536bb8f7468515ebfc7d7f56b7f3dda875ca  prior/Switched.md
ddd2006c11e231138b89084562f37856d3b872ec720c76bed42e1e37bf045c2a  prior/Tests.md
acfc8f9b2d4aeb801412f3ff48116def128ae38c09531d5ef97ce4239aa24705  prior/TypicalSign.md
c7b3ae73f2738bbba79d5dc889c950ad004f643929cbc509393c481c675c98dd  propagation.py
f845b9db11ba32ee98154f65970814a30e54d1596b5e4a0be085b35197f1d1fe  rational.py
7c396b889bb743ca473239023ae161deb5e9749d06e20f03ac7cd69c86e5fc99  regression.py
f409d540dc03c098ca86a67fbb49b61f2e8c2b98303248d6da85ae5a2eaa5d67  rescue.py
c8f161dcd76defd89a2d379a9ad9cff32b57e26a33f24cfcbd1b6f08dbec2ae2  sequences.py
9545536654434f3277f39a7f79a5a5d91e59ff64704cb0f85b6ae336dd2ea5bc  sieve_search.py
50bbf3b9c306c176895646a0c091de8bb0399c7feee34daafc3c7a6e33b6a4d8  signed.py
956b3b322539f15de0cf32b4fe28cc7b2d46aca687cf6246571df09628eb7ba7  status.json
8d76df66ac9fd0ca70868ad02feed803dff559378367cc9553f4d82e267388cc  strategies.py
cf864cf43cd0f1801dc8656c817182b62135e7b57bf60d5e56257edda0c4072d  tail.py
93f6dad6f71b5744db10caf620ba8367b8280013504792a7b5599f395abccb93  tensor.py
3c2b5e1c94e91ae8a89c8b0650f902e227bbf9552700126c9a82bd5018b1fc8b  test_goldbach.py
dfc40644ca25df46121debda8b51eebbf4b8cf381a43be40104e35497b805c7e  transfer.py
~~~~~~

### File SieveSearch.md

~~~~~~markdown
# Certified search for a one-sided signed sieve test

The original signed sum at $a=0.115,\ b=0.357$ now gives the sufficient test $D<0.05056M$ for sufficiently large targets. The previous test used $0.04M$. The change comes from integrating the first range of the linear sieve down to a small fixed exponent and then taking a limit. A separate search finds shorter divisor weights with positive margins. No argument here proves that an individual target passes the signed test.

## 1. Meaning of a certificate

Use $X/2<n\le X$ even, $I=[X/8,5X/8]$, $I_n=I\cap(n-I)$ and $L=\log X$. Count ordered prime pairs in this window by $R$. Normalize by

$$
M=\frac{|I_n|}{L^2}\,2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{r>2,\ r\mid n}\frac{r-1}{r-2}
$$

with prime indices. Among primes $p\in I_n$ keep those with $m=n-p$ having no prime factor below $X^a$. Write $S$ for the count, $k(m)$ for the number of factors in $[X^a,X^b]$ with multiplicity and $T$ for the sum of $k(m)$. The signed observation is

$$
D=\sum_{\text{kept }p}(-1)^{\Omega(m)}(1-k(m)/2).
$$

The program uses $0.105\le a\le0.12$, $0.34\le b\le0.375$ and $0.55\le c\le153/256$. At the chosen level $c$ the linear variant replaces $D$ by

$$
A_c=\sum_{p\in I_n\ {\rm prime}}(-1)^{\Omega(n-p)}
\sum_{\substack{d\mid n-p\\d\le X^c}}c_d .
$$

Use the divisor construction in Section 3 of [One signed correlation suffices](prior/Single.md), making the starting cutoff and remaining levels as specified below. These are existential choices of fixed sieve parameters for each positive slack. The program does not enumerate those divisor coefficients.

For every fixed margin $\mu$ strictly below a certified lower bound, for all sufficiently large targets one has both $R\ge\mu M-D/2$ and $R\ge\mu M-A_c/2$ with the appropriate weights. Here are reusable choices.

| $a$ | $b$ | $c$ | Cells per integral | $\mu$ | Sufficient signed upper threshold in units of $M$, strict |
|---|---|---|---|---|---|
| .115 | .357 | $153/256$ | 512 | .02528 | .05056 |
| .1148 | .3569 | $153/256$ | 512 | .02529 | .05058 |
| .10855 | .36043 | .5525 | 512 | .00010 | .00020 |
| .10854 | .36043 | .5524 | 2048 | .000003 | .000006 |

Changing the parameters changes the observation. Only the first row compares the same explicit $D$ with the original test.

To see the coefficient being optimized, let $U$ count kept triples with exactly one marked prime factor. Then

$$
R\ge S/2-T/4-D/2-U/2 .
$$

Indeed the first three terms select odd factor counts with weight $1-k/2$. Odd composites have at most two unmarked factors since $3b>1$. Only the triples in $U$ can contribute positively. On them the marked exponent is at most $1-2b\le0.32$, so it fits the marked product estimate. Its normalized volume is

$$
J(a,b)=\int_a^{1-2b}\frac{\log((1-b-v)/b)}{v(1-v)}\,dv
$$

by fixing that factor and integrating the unordered pair of remaining shares above $b$. The product estimate below gives $U/M\le KJ+o(1)$ with $K=3.44006$.

## 2. Extending the first range of the sieve

We use the distribution and sieve arguments in [Sieving the complementary products in both directions](prior/Products.md), Sections 1–3, and the further split in [One signed correlation suffices](prior/Single.md), Section 1. This section checks the change of their initial exponent. The ordinary and switched populations both allow the ordinary starting level $1/2$ approached from below. In a portion with a distinguished divisor prime of exponent $t$ the remaining level for the ordinary population is

$$
d_c(t)=\min\left(c-t,\begin{cases}
(1-t)/2 & t\le r=25/128,\\
57/64-5t/2 & r<t<\tau=57/224,\\
1/2-t & \tau\le t\le b.
\end{cases}\right)
$$

Use the uncapped first two formulas through $t=19/96$ for the switched population, regardless of the support desired for $A_c$. This switched count is a separate unsigned error term. Its modulus weights do not enter $A_c$.

Replace the previous starting exponent $0.1$ by **any fixed** $0<z<0.1$. On $[z,0.1]$ the cap does not bind. Choose level slack $0<\xi\ll z$, followed by $\epsilon\ll\xi$ and a sufficiently fine mesh. Write $d=(1-t)/2-\xi$. In the Type II range $3\epsilon\le u\le1/3+3\epsilon$ use the factor exponents $(u-2\epsilon,t,d-u+2\epsilon)$ in [Lichtman, Proposition 5.2](https://arxiv.org/pdf/2309.08522#page=20). The last exponent is positive. The first is below $u-\epsilon$. The other tests in exponent notation are bounded by

$$
2d+t+4\epsilon=1-2\xi+4\epsilon,
\qquad 2d+5t+7/32+O(\epsilon)\le 1.4+7/32+O(\epsilon).
$$

Here $d+2\epsilon<1/2$ makes the residue term dominate the second alternative in the maximum, and $n\asymp X$ is allowed. This gives the required strict savings. The other distribution steps use total level at most $0.55$ on this extension. The distinguished prime exceeds $X^z$, so the number of assignments for a modulus is bounded in terms of $z$. The remaining well-factorable weight is obtained exactly as in the prefix construction in the product calculation. A smaller terminal cutoff and finer boxes may depend on $z$. At larger $t<\tau$, reducing the remaining level to $c-t$ when it binds preserves the two splitting cases there since $c-t>t$. For $t\ge\tau$ ordinary absolute distribution suffices. For the marked sum $d_c(t)/a>1$ even at $b=0.375$.

For the divisor version take a lower starting weight at exponent $z$, subtract upper weights for the least-factor portions from $z$ to $a$, and subtract half of the upper marked count. Mesh endpoints are chosen outward as in that construction. The resulting weight is at most the roughness indicator times $1-k/2$, up to the repeated-factor error $o(M)$ after summation. Multiply this inequality by $(1-(-1)^{\Omega(m)})/2$. The unsigned main terms use the same sieve estimates, and the signed part is $-A_c/2$. Coefficients remain $O_z(1+\log L)$ for fixed remaining parameters, independent of $n$. Every prime is included in the weights, since a small prime dividing $n$ automatically cannot divide $n-p$ here. Strict level slack keeps the support below $X^c$.

## 3. Cancellation of the starting terms

Write $P(s)=sF(s)/(2e^\gamma)$ and $Q(s)=sf(s)/(2e^\gamma)$ for the [linear sieve functions](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/). They satisfy

$$
P(s)=1+\int_2^{s-1}Q(u)\frac{du}u,\qquad
Q(s)=\int_1^{s-1}P(u)\frac{du}u
$$

with empty integrals treated as zero. Both $F(s),f(s)$ tend to one. Put $x=1/(2z)$ and $m_0=\min(a,2c-1)$. On the branch $d_c(t)=(1-t)/2$ use $u=d_c(t)/t$, so $dt/(td_c(t))=-2du/u$. The ordinary starting lower constant minus the upper losses through $m_0$ becomes

$$
4Q(x)-4\int_{u_0}^{x-1/2}P(v)\frac{dv}v
=4\int_1^{u_0}P(v)\frac{dv}v
-4\int_{x-1}^{x-1/2}P(v)\frac{dv}v,
\qquad u_0=\frac{1-m_0}{2m_0}.
$$

The last term tends to $-e^{-\gamma}$. For the switched upper bound start instead with $4P(x)$ and subtract lower losses with $Q$ through $19/96$. At $r$ the ratio is $2.06$, and at $19/96$ it is two. On an affine branch $d=p-qt$ the change of variable gives $dt/(td)=-du/(pu)$. The same tail calculation, this time with $Q(v)/v$, yields the limiting coefficient

$$
4-e^{-\gamma}+(4-128/57)\int_2^{2.06}\frac{\log(v-1)}v\,dv<3.44006.
$$

The order of limits matters. For any strict margin choose a sufficiently small **fixed** $z$, then the other fixed losses, and only then take $X$ sufficiently large. No uniform distribution theorem with a vanishing exponent is required.

For $3\le q\le5$ put

$$
H(q)=\log q+\int_2^{q-1}\frac{\log(v-1)}v\log\frac q{v+1}\,dv .
$$

This is $\int_1^q P(v)\,dv/v$ by interchanging integrals. With $E=0.56145949>e^{-\gamma}$ one can use

$$
S_0=4H(u_0)-E-
\mathbf1_{m_0<a}\frac2c\left(H((c-m_0)/m_0)-H((c-a)/a)\right),\qquad
T_0=\int_a^b\frac{2P(d_c(t)/a)}{t d_c(t)}\,dt.
$$

The subtracted term handles the remaining capped branch when present. The lower constant for $S/M$ is $S_0$, and the upper constant for $T/M$ is $T_0$. Hence the sought margin is

$$
C(a,b,c)=S_0/2-T_0/4-KJ(a,b)/2.
$$

## 4. Optimizing and certifying the margin

For fixed $a,c$ the derivative in $b$ has the sign of

$$
K\log\frac{(1-2b)(1-a-b)}{ab}-\frac{1-b}{1/2-b}.
$$

Indeed $P((1/2-b)/a)=1$, and the moving upper endpoint in $J$ has zero integrand. Differentiating the logarithm in $J$ leaves the integral of $-1/[bv(1-b-v)]$. The displayed expression is strictly decreasing in $b$. Its endpoint signs are positive at $0.34$ and negative at $0.375$ throughout the range of $a$, as one checks at the respective worst choices $0.12$ and $0.105$. Thus interval bisection encloses the unique maximizing mark. The program compares finitely many choices of $a$ at the midpoints of these brackets. It certifies the returned parameters, with no global optimality claim over $a$ or $c$.

Here are details of the numerical enclosures. Each affine branch $p-qt$ on $[l,h]$ contributes to $T_0$ the expression

$$
\frac2p\left(B(h)+\int_2^{(p-ql)/a-1}
\frac{\log(u-1)}u B\left(\min(h,(p-a(u+1))/q)\right)du\right),
\qquad B(y)=\log\frac{y(p-ql)}{l(p-qy)}.
$$

This follows by integration in the opposite order. Split at the kink and ignore an empty integral. Only $P(s)$ up to $s=5$ is needed. Every midpoint sum on $[l,h]$ with $N$ cells has error at most $C_2(h-l)^3/(24N^2)$ for a second derivative bound $C_2$.

* For $g(u)=\log(u-1)/u$ on $[2,4]$, bounds on $|g|,|g'|,|g''|$ are $1,1,2$. Thus $C_2=5$ suffices for the integrand of $H$ by the product rule.
* On the varying part of the marked cost the second logarithm and its first two derivatives have respective absolute bounds $3,3,6$. Indeed it equals a constant plus $\log(p-a(u+1))-\log(u+1)$, with $p-a(u+1)\ge ql\ge0.0525$. Use $C_2=20$. The constant part multiplies an enclosure for $g$ alone.
* In $J$, $v\in[0.105,0.32]$. For $1/v+1/(1-v)$ the three bounds are $12,94,1740$, and for the logarithm they are $1,3,9$. Thus $C_2=3000$ suffices.

Logarithms are reduced to $[1,2]$ by powers of two. For $y=(x-1)/(x+1)$ sum the first fifteen terms of $2\operatorname{atanh}(y)$ with outward integer rounding and tail at most $2y^{31}/(31(1-y^2))$. The Euler constant is enclosed from $H_N^{\rm harm}-\log N-1/(2N)$ up to that number plus $1/(8N^2)$ for $N=10000$. Indeed the difference from the lower estimate is the trapezoid error for $1/x$ on the infinite tail, nonnegative by convexity and bounded by $\frac18\int_N^\infty 2x^{-3}dx$ by the unit-interval interpolation kernel. Log comparisons give $0.56145943<e^{-\gamma}<0.56145949$.

## 5. Registry and examples

The module **sieve_search.py** uses only the Python standard library. Its registry functions are recognizes, bounds, solve and verify. The task kind is **sieve_margin**. Inputs are rational strings or integers except for the cell count, an integer from 8 through 8192. A true answer means the rational lower enclosure strictly exceeds the requested margin. A false answer only records failure of this finite test. Verification recomputes the enclosures, including the strict comparison. The threshold supplied to the registry is a margin $\mu$, so the corresponding signed threshold is $2\mu$.

~~~python
import sieve_search as s

t = {"kind": "sieve_margin", "a": "0.115", "b": "0.357",
     "level": "153/256", "cells": 512, "threshold": "0.025"}
proof = s.solve(t)
assert proof["answer"] and s.verify(t, proof)
assert not s.solve(dict(t, threshold=proof["margin"]))["answer"]
candidate, cert = s.search(["0.108", "0.109", "0.110"], "0.553", 256)
assert s.verify(candidate, cert)
~~~

Run **python -B sieve_search.py --test --json** to check the table, strict equality boundary, malformed tasks and edited certificates. For an additional parameter search use **python -B sieve_search.py --search .108 .109 .110 --level .553 --cells 512**. The rational output field named signed_threshold is twice the computed enclosure. In an asymptotic application use a strictly smaller constant to absorb fixed sieve losses. The analytic distribution assumptions, the unknown signed observation at a given target and the finite initial range are outside this numerical checker.
~~~~~~

### File Transfer.md

~~~~~~markdown
# Propagation to descendants in a prescribed residue class

Write $2t$ for the parent, $t\ge3$. In base $b\ge2$ the indices at depth $k$ are the integers $s$ in $[tb^k,(t+1)b^k)$. The following transfer is exact and uses genuine primes. It also shows why a bound on the usual Goldbach exceptional set does not complete this argument.

## An exact transfer

Put
$$
P(t)=\prod_{\substack{3\le\ell\le\sqrt{2t-3}\\\ell\ \mathrm{prime}}}\ell .
$$
If $s>t$ and $s\equiv t\bmod P(t)$, then
$$
2s=p+q,\qquad p,q\ \mathrm{prime},\quad 3\le p\le 2t-3
\quad\Longrightarrow\quad
2t=p+(2t-p)\text{ is a prime pair}.
$$
Indeed $p$ must be odd, so $m=2t-p$ is odd and at least three. If composite, $m$ has an odd prime divisor $\ell\le\sqrt{2t-3}$, which would divide $q=m+2(s-t)>\ell$. Thus **one failed parent forces every aligned descendant to fail the indicated restricted test**. The number of aligned indices at depth $k$ differs from $b^k/P(t)$ by at most one.

There is also a converse across all depths. Given a parent pair $p+m=2t$ with $p\le m$, we have $m\ge t>\sqrt{2t-3}$ and $m$ is prime to $2P(t)$. For every sufficiently large depth $k$, choose a prime $q\equiv m\bmod 2P(t)$ in
$$
[2tb^k-p,\ 2(t+1)b^k-p).
$$
The [prime number theorem for arithmetic progressions](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) applies with $t,b$ fixed, hence fixed modulus and fixed positive relative interval length. This gives $s=(q+p)/2$ as required. Consequently existence of a parent pair, existence of a restricted pair somewhere in the aligned tree and existence at every sufficiently large depth are equivalent. The proof does not give a uniform depth bound for the search.

## A quantitative exceptional-set criterion

Fix $0<c<1$. Count indices $Y\le s<2Y$ for which $2s$ has no prime pair with a summand at most $c\log^2(2s)$. Denote this number by $E_c(Y)$, with natural logarithms.

**Theorem.** If arbitrarily large parents fail Goldbach, then for arbitrarily large $Y$,
$$
E_c(Y)\ge Y^{1-\sqrt c-o(1)}. \tag{1}
$$
Thus an estimate $E_c(Y)\ll Y^\alpha$ with $\alpha<1-\sqrt c$ would imply Goldbach for all sufficiently large even integers. For example at $c=1/16$ the threshold exponent is $3/4$.

**Proof.** Take a failed $2t$ tending to infinity. Use
$$
k=\left\lfloor\frac{\sqrt{(2t-3)/c}-\log(4t)}{\log b}\right\rfloor,\qquad Y=tb^k .
$$
Eventually $k\ge1$. At depth $k$, $Y\le s<2Y$ and $c\log^2(2s)\le2t-3$. The summand two is impossible for these large even targets. Every aligned descendant therefore contributes to $E_c(Y)$. By the prime number theorem $\log P(t)=(1+o(1))\sqrt{2t}$, whereas $\log Y=\sqrt{(2t-3)/c}+O_b(1)$. We obtain
$$
E_c(Y)\ge \frac{Y}{tP(t)}-1=Y^{1-\sqrt c+o(1)} .
$$
This proves (1). If the count estimate is only supplied on dyadic shells, at most two consecutive shells cover $[Y,2Y)$ and the same conclusion follows.

This is an arithmetic implication with a change of predicate. At the new scale a representation with both primes larger than the cutoff gives no transfer. An upper bound for failures with **unrestricted** summands has the wrong direction to bound $E_c$. No required estimate on $E_c$ or effective starting point is proved here.

## Positive transfer at fixed depth for almost every parent

The full modulus $P(t)$ grows rapidly. One can instead align a fixed initial segment of the primes and use just the zero-digit descendant $s=b^h t$. This gives a quantitative search guarantee for almost every parent.

**Theorem.** Fix $b\ge2$ and any $K>0$. There is a fixed $h\ge1$ such that, for all but $o(X)$ integers $t\in[X,2X]$, the child pairs
$$
2b^h t=p+q,\qquad X/4\le p\le X/2
$$
exist, and a uniformly random such ordered prime pair satisfies
$$
\Pr(2t-p\text{ prime})\ \ge\ K/\log X. \tag{2}
$$
The probability is over the pairs at that individual parent. Independent draws with replacement give failure probability at most $\exp(-Km/\log X)$ after $m$ draws on these parents. This counts draws from the indicated pool without estimating the work to construct it.

**Local calculation.** Choose a large fixed $z\ge5$ exceeding all prime divisors of $b$. Take $h$ the least common multiple of $\ell-1$ for primes $\ell\le z$ and put $a=b^h$. Use two lists of forms in $t,p$,
$$
\mathcal L_2=(p,2at-p),\qquad
\mathcal L_3=(p,2at-p,2t-p).
$$
For fixed $t$ let $\nu_{j,\ell}(t)$ count the forbidden residues of $p$ modulo $\ell$ for list $j$. Write
$$
f_{j,\ell}(t)=\frac{1-\nu_{j,\ell}(t)/\ell}{(1-1/\ell)^j},
\qquad S_{j,w}(t)=\prod_{\ell\le w} f_{j,\ell}(t)
$$
over primes. At two the ratio $f_3/f_2$ is two. At odd primes $\ell\mid b$ it is at least $1-1/(\ell-1)^2$ because the two child exclusions coincide. At other primes up to $z$, Fermat's theorem makes the parent exclusion coincide with an existing child exclusion, giving ratio $\ell/(\ell-1)$. For $\ell>z$ the parent adds at most one exclusion to at most two, giving ratio at least $1-2/((\ell-1)(\ell-2))$. The product of these last lower bounds even over **all integers** from five onwards is $1/2$ by telescoping. Consequently for every $w\ge z$,
$$
S_{3,w}(t)\ \ge\
S_{2,w}(t)\!
\prod_{\substack{\ell\mid b\\\ell>2}}\left(1-\frac1{(\ell-1)^2}\right)
\prod_{\substack{3\le\ell\le z\\\ell\nmid b}}\frac{\ell}{\ell-1}.
$$
The multiplier grows without bound by Euler's product, so choose $z$ making it at least $2K$. Also $S_{2,w}(t)\ge1$ since at two the factor is two and $\prod_{n\ge3}(1-1/(n-1)^2)=1/2$.

**Concentration over the parents.** Let $C_j(t)$ count prime values of the entire list $\mathcal L_j$ as $p$ ranges over the integers in $[X/4,X/2]$. Put $Z_j(t)=4(\log X)^j C_j(t)/X$. We prove
$$
\lim_{w\to\infty}\lim_{X\to\infty}
\mathbb E_{X\le t\le2X}\big(Z_j(t)-S_{j,w}(t)\big)^2=0. \tag{3}
$$
All averages are uniform over integers. Use the finite-complexity linear forms theorem of [Green and Tao, Lemma 1.6 and Main Theorem](https://arxiv.org/pdf/math/0606088#page=8), with the completion described by [Green, Tao and Ziegler after Theorem 1.3](https://arxiv.org/pdf/1009.3998#page=4). The linear parts within a list are pairwise nonproportional since $a>1$. In the doubled list with variables $t,p,p'$ a form from one copy has a free variable absent from any form in the other. All values are positive of order $X$ for fixed $a$. Thus one may count primes using the theorem with logarithmic weights removed, since the logs are uniformly $\log X+O_a(1)$ and higher prime powers cost $O_a(X^{d-1/2}\log^{O(1)} X)$ in a $d$-dimensional box by fixing all but one coordinate.

Write $\langle\cdot\rangle_\ell$ for averaging over $t\bmod\ell$. Applying the theorem to the doubled list yields
$$
\lim_{X\to\infty}\mathbb E Z_j^2
=\prod_\ell\langle f_{j,\ell}^2\rangle_\ell.
$$
Indeed the residue tests on $p,p'$ are independent for fixed $t\bmod\ell$. For fixed $w$ split $t$ into classes modulo $Q=\prod_{\ell\le w}\ell$. On each class substitute $t=Qv+r$ in the single list. Its linear parts remain pairwise nonproportional. At primes dividing $Q$ the local factor is $f_{j,\ell}(r)$, while elsewhere the variable $t$ still runs through all residues. Multiplying by $S_{j,w}(r)$ and averaging classes gives
$$
\lim_{X\to\infty}\mathbb E(Z_j S_{j,w})
=\prod_{\ell\le w}\langle f_{j,\ell}^2\rangle_\ell
\prod_{\ell>w}\langle f_{j,\ell}\rangle_\ell .
$$
The first product alone is the limit of $\mathbb E S_{j,w}^2$ by periodicity. Both Euler products converge since outside finitely many primes the exclusions are distinct for $t\ne0\bmod\ell$, giving $f_{j,\ell}=1+O(\ell^{-2})$ there, and $f_{j,\ell}=1+O(\ell^{-1})$ on the one remaining class. This proves (3).

When $|Z_2-S_{2,w}|<1/4$ and $|Z_3-S_{3,w}|<K/4$ the local bounds give $Z_2>0$ and $Z_3>K Z_2$. By (3) and Chebyshev's inequality the upper limiting fraction of parents failing these conclusions is arbitrarily small, taking $w$ large after the limit in $X$. Since $C_3/C_2=Z_3/(Z_2\log X)$, this proves (2). The depth depends on the desired constant. No uniformity for growing depths or exceptional parents follows.

## Finite engine question

The [module](transfer.py) implements the exact transfer, with a finite scan over **all aligned indices at one depth**. For example,

~~~python
import transfer

task = dict(kind="digit_transfer", t=24, base=2, depth=4)
result = transfer.solve(task)
assert transfer.verify(task, result) and result["answer"]
~~~

Here $P(24)=15$ and $s=384$ gives $768=7+761$, transferring to $48=7+41$. A positive certificate contains the modulus, index, summand and both partners. Verification checks the index and both representations by trial division. A negative certificate replays the finite search and asserts only that this particular depth has no qualifying pair. There may even be no aligned index at that depth.

Inputs use exact integers with $t\ge3$, $2\le b\le256$, $1\le k\le24$, $(t+1)b^k\le4{,}000{,}000$. The last limit bounds the main sieve array by eight million bytes and the candidate count by four million. These are implementation limits. Running the file checks 702 cases, of which 230 admit a lift. Independent trial division finds 2,147 qualifying pairs over the tested cases and verifies every transferred pair. These checks do not establish the large-scale statistical estimates.
~~~~~~

### File alternatives.py

~~~~~~python
"""A complementary pair of integral rank instances for a rational implication."""
from math import isqrt, lcm
from fractions import Fraction as Q
import propagation as p
import tensor


def four(n):
    p.need(type(n) is int and n>=0)
    factor,m = 1,n
    while m and m%4==0:
        factor,m = 2*factor,m//4
    for a in range(min(5,isqrt(m)+1)):
        for b in range(min(4096,isqrt(m-a*a)+1)):
            pair = tensor.two_squares(m-a*a-b*b)
            if pair is not None:
                v = [factor*x for x in (a,b,*pair)]
                if sum(x*x for x in v)==n:
                    return v
    for a in range(isqrt(n)+1):
        for b in range(isqrt(n-a*a)+1):
            v = n-a*a-b*b
            for c in range(isqrt(v)+1):
                d = isqrt(v-c*c)
                if c*c+d*d==v:
                    return [a,b,c,d]
    raise ArithmeticError("missing four squares")


def integers(v):
    m = lcm(*(x.denominator for x in v))
    return [int(x*m) for x in v]


class Alternative:
    """side='point' for feasible rows and 'dual' for their inconsistency."""
    def __init__(self,task,side):
        n,a,b = p.parse(task)
        self.rows = a+b
        self.n = n
        self.side = side
        p.need(side in ("point","dual"))
        raw = [list(u)+[-v] for u,v,_ in self.rows]+[[Q(0)]*n+[Q(-1)]]
        self.scales = [lcm(*(x.denominator for x in u)) for u in raw]
        matrix = [integers(u) for u in raw]
        strict = [int(s) for _,_,s in self.rows]+[1]
        m = len(raw)
        if side=="point":
            self.width = n+1
            self.checks = [([-x for x in u],v) for u,v in zip(matrix,strict)]
            equal = []
        else:
            self.width = m
            self.checks = [([int(i==j) for i in range(m)],0) for j in range(m)]+[(strict,1)]
            equal = list(zip(*matrix))
        def linear(u):
            return [(x,j+1,0) for j,x in enumerate(u) if x]
        equations = [linear(u) for u in equal]
        for k,(u,h) in enumerate(self.checks):
            start = self.width+4*k+1
            equations.append(linear(u)+[(-h,0,0)]+[(-1,j,j) for j in range(start,start+4)])
        self.instance = tensor.compile_system(self.width+4*len(self.checks),equations)

    def encode(self,cert):
        p.need(p.replay(self.rows,self.n,cert)==(self.side=="point"))
        z = list(map(p.q,cert[self.side]))
        if self.side=="point":
            v = integers(z+[Q(1)])
        else:
            z.append(-p.dot(z,[b for a,b,s in self.rows]))
            v = integers([x/h for x,h in zip(z,self.scales)])
        extra = []
        for u,h in self.checks:
            extra.extend(four(sum(x*y for x,y in zip(u,v))-h))
        return self.instance.encode(v+extra)

    def decode(self,terms):
        v = self.instance.decode(terms)[:self.width]
        if self.side=="point":
            z = [Q(x,v[-1]) for x in v[:-1]]
        else:
            z = [x*h for x,h in zip(v[:-1],self.scales)]
        cert = {self.side:list(map(str,z))}
        p.need(p.replay(self.rows,self.n,cert)==(self.side=="point"))
        return cert
~~~~~~

### File arithmetic.py

~~~~~~python
"""Quantified linear integer arithmetic with exact, replayable elimination.

The external language and the proof of the finite projection rules are in
Arithmetic.md. Only Python 3.9+ standard library modules are required.
"""
from hashlib import sha256
from itertools import combinations
from math import gcd, lcm
from fractions import Fraction

_TRUE, _FALSE = ((),), ()
_CMP = {"<", "<=", "=", "!=", ">", ">="}
_MOD = {"mod", "nmod"}


def _require(ok):
    if not ok:
        raise ValueError("invalid arithmetic syntax or certificate")


def _parse(problem):
    """Return prefix and a flat, fully checked postfix program."""
    _require(type(problem) is dict and set(problem) == {"kind", "prefix", "formula"})
    _require(type(problem["kind"]) is str and problem["kind"] == "arithmetic")
    prefix = problem["prefix"]
    _require(type(prefix) is list)
    names = {}
    for entry in prefix:
        _require(type(entry) is list and len(entry) == 2)
        q, name = entry
        _require(type(q) is str and q in ("exists", "forall"))
        _require(type(name) is str and name and name not in names)
        names[name] = len(names)
    todo = [(problem["formula"], False)]
    opened, code = set(), []
    while todo:
        node, closing = todo.pop()
        if closing:
            opened.remove(id(node))
            code.append((node[0], len(node) - 1))
        elif type(node) is bool:
            code.append(("constant", node))
        else:
            _require(type(node) is list and node and type(node[0]) is str)
            op = node[0]
            if op in ("and", "or", "not"):
                _require(id(node) not in opened and (op != "not" or len(node) == 2))
                opened.add(id(node))
                todo.append((node, True))
                todo.extend((part, False) for part in reversed(node[1:]))
                continue
            _require(op in _CMP | _MOD and len(node) == (4 if op in _MOD else 3))
            terms, b = node[1:3]
            _require(type(terms) is dict and type(b) is int)
            m = node[3] if op in _MOD else 0
            _require(type(m) is int and (op not in _MOD or m > 0))
            a = [0] * len(names)
            for key, value in terms.items():
                _require(type(key) is str and key in names and type(value) is int)
                a[names[key]] = value
            code.append((op, tuple(a), b, m))
    return prefix, code


def recognizes(problem):
    try:
        _parse(problem)
        return True
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return False


def _digest(rows):
    """Bounded-depth encoding, with no decimal conversion of large integers."""
    h = sha256()
    for row in rows:
        h.update(repr(row).encode("ascii", "backslashreplace"))
        h.update(b"\n")
    return h.hexdigest()


def _input_id(prefix, code):
    def rows():
        for q, var in prefix:
            yield q, ascii(var)
        for item in code:
            if len(item) == 2:
                yield item
            else:
                op, a, b, m = item
                yield op, tuple(map(hex, a)), hex(b), hex(m)
    return _digest(rows())


def _stage_id(dnf):
    return _digest(tuple((op, tuple(map(hex, a)), hex(b), hex(m))
                         for op, a, b, m in clause) for clause in dnf)


def _neg(a):
    return tuple(-v for v in a)


def _atom(op, a, b, m=0):
    """Normalized literal a dot x <= b, = b, or (not) congruent b mod m."""
    g = gcd(m, *a)
    if not g:
        return b >= 0 if op == "le" else b == 0
    if op != "le" and b % g:
        return op == "nmod"
    a, b, m = tuple(v // g for v in a), b // g, m // g
    if m:
        if m == 1:
            return op == "mod"
        a = tuple(v % m for v in a)
        b %= m
        a, b = min((a, b), (tuple(-v % m for v in a), -b % m))
    elif op == "eq" and a < _neg(a):
        a, b = _neg(a), -b
    return op, a, b, m


def _clause(items):
    constraints, bounds = set(), {}
    for literal in items:
        if literal is False:
            return None
        if literal is True:
            continue
        op, a, b, m = literal
        if op == "le":
            bounds[a] = min(bounds.get(a, b), b)
        else:
            if m and ("nmod" if op == "mod" else "mod", a, b, m) in constraints:
                return None
            constraints.add(literal)
    for a, b in bounds.items():
        other = bounds.get(_neg(a))
        if other is not None:
            if b + other < 0:
                return None
            if b + other == 0:
                constraints.add(_atom("eq", a, b))
                continue
        constraints.add(("le", a, b, 0))
    return tuple(sorted(constraints))


def _dnf(clauses):
    values = set()
    for clause in clauses:
        if clause == ():
            return _TRUE
        if clause is not None:
            values.add(clause)
    return tuple(sorted(values))


def _product(left, right):
    if not left or not right:
        return _FALSE
    return _dnf(_clause(x + y) for x in left for y in right)


def _single(op, a, b, m=0):
    return _dnf([_clause([_atom(op, a, b, m)])])


def _opposite(literal):
    op, a, b, m = literal
    if op == "le":
        return _single("le", _neg(a), -b - 1)
    if op == "eq":
        return _dnf(_single("le", a, b - 1) + _single("le", _neg(a), -b - 1))
    return _single("mod" if op == "nmod" else "nmod", a, b, m)


def _complement(dnf):
    out = _TRUE
    for clause in dnf:
        out = _product(out, _dnf(piece for atom in clause for piece in _opposite(atom)))
    return out


def _start(code, invert):
    # Mark polarity in a backwards pass. Only needed disjunctive forms are built.
    signs, todo = [], [invert]
    for item in reversed(code):
        sign = todo.pop()
        signs.append(sign)
        if item[0] in ("and", "or", "not"):
            todo.extend([sign ^ (item[0] == "not")] * item[1])
    stack = []
    for item, sign in zip(code, reversed(signs)):
        op = item[0]
        if op == "constant":
            stack.append(_TRUE if sign ^ item[1] else _FALSE)
        elif op == "not":
            pass
        elif op in ("and", "or"):
            count = item[1]
            pieces = [stack.pop() for _ in range(count)]
            if (op == "and") ^ sign:
                combined = _TRUE
                for piece in pieces:
                    combined = _product(combined, piece)
            else:
                combined = _dnf(c for piece in pieces for c in piece)
            stack.append(combined)
        else:
            op, a, b, m = item
            if op in (">", ">="):
                a, b = _neg(a), -b
            if op in ("<", ">"):
                b -= 1
            if op == "!=":
                sign = not sign
            kind = op if m else "eq" if op in ("=", "!=") else "le"
            stack.append(_opposite((kind, a, b, m)) if sign else _single(kind, a, b, m))
    return stack[0]


def _without(a, j):
    return a[:j] + (0,) + a[j+1:]


def _plan(c, j):
    indices = [i for i, (_, a, _, _) in enumerate(c) if a[j]]
    eqs = [i for i in indices if c[i][0] == "eq"]
    if not indices:
        return "skip", [], 1, 1
    if eqs:
        return "pivot", [min(eqs, key=lambda i: abs(c[i][1][j]))], 1, 1
    low = [i for i in indices if c[i][0] == "le" and c[i][1][j] < 0]
    high = [i for i in indices if c[i][0] == "le" and c[i][1][j] > 0]
    mods = [i for i in indices if c[i][3]]
    banned = sum(c[i][0] == "nmod" for i in mods)
    period = lcm(*(c[i][3] // gcd(c[i][3], c[i][1][j]) for i in mods))
    if not low or not high:
        if not banned:
            return "compatibility", mods, period, 1 + len(mods)*(len(mods)+1)//2
        choice = ("residues", mods, period, period)
    else:
        side = min((low, high), key=lambda rows: sum(abs(c[i][1][j]) for i in rows))
        choice = ("boundary", side, period, period*sum(abs(c[i][1][j]) for i in side))
        # A narrow strip can be enumerated even when the period is enormous.
        for i in low:
            for k in high:
                if c[k][1] == _neg(c[i][1]):
                    width = c[i][2] + c[k][2] + 1
                    if width < choice[3]:
                        choice = ("strip", [i, k], period, width)
    if (1 << banned) < choice[3] and all(not any(_without(c[i][1], j)) for i in indices):
        return "interval", indices, period, 1 << banned
    return choice


def _join(left, right):
    if left is None or right is None:
        return None
    x, m = left
    y, n = right
    g = gcd(m, n)
    if (y-x) % g:
        return None
    step = (y-x)//g * pow(m//g, -1, n//g) % (n//g)
    return x + m*step, m*(n//g)


def _count_interval(active, j, period):
    lo = hi = None
    base, forbidden = (0, 1), []
    for op, a, b, m in active:
        u = a[j]
        if not m:
            if u > 0:
                hi = b//u if hi is None else min(hi, b//u)
            else:
                lo = -((-b)//u) if lo is None else max(lo, -((-b)//u))
        else:
            # A primitive unary modular literal has invertible coefficient.
            pair = (b * pow(u, -1, m) % m, m)
            if op == "mod":
                base = _join(base, pair)
            else:
                forbidden.append(pair)
    if lo is None:
        lo = 0 if hi is None else hi - period + 1
    hi = lo + period - 1 if hi is None else min(hi, lo + period - 1)
    if hi < lo or base is None:
        return 0
    total = 0
    for size in range(len(forbidden)+1):
        for subset in combinations(forbidden, size):
            group = base
            for pair in subset:
                group = _join(group, pair)
            if group is not None:
                x, m = group
                total += (-1)**size * ((hi-x)//m - (lo-1-x)//m)
    return total


def _solve_clause(c, j, plan):
    mode, rows, period, cost = plan
    if mode == "skip":
        return [c], None
    fixed = [atom for atom in c if not atom[1][j]]
    active = [atom for atom in c if atom[1][j]]
    if mode == "interval":
        count = _count_interval(active, j, period)
        return ([tuple(fixed)] if count else []), hex(count)
    if mode == "compatibility":
        out = list(fixed)
        for i in rows:
            _, a, b, m = c[i]
            out.append(_atom("mod", _without(a, j), b, gcd(a[j], m)))
        for i, k in combinations(rows, 2):
            _, a, b, m = c[i]
            _, z, d, n = c[k]
            div = gcd(m*n, m*z[j], n*a[j])
            out.append(_atom("mod", tuple(z[j]*v-a[j]*w for v,w in zip(a,z)),
                             z[j]*b-a[j]*d, div))
        return [_clause(out)], None
    if mode == "residues":
        return [_clause(fixed + [_atom(op, _without(a,j), b-a[j]*r, m)
                                  for op,a,b,m in (c[i] for i in rows)])
                for r in range(period)], None
    out = []
    for i in rows[:1] if mode == "strip" else rows:
        _, a, b, _ = c[i]
        den, sign = abs(a[j]), (1 if a[j] > 0 else -1)
        linear = tuple(-sign*v for v in _without(a,j))
        for slack in range(cost if mode != "boundary" else den*period):
            const = sign*(b-slack)
            branch = fixed + [_atom("mod", linear, -const, den)]
            for op,z,d,n in active:
                v = tuple(den*r+z[j]*s for r,s in zip(_without(z,j),linear))
                branch.append(_atom(op, v, den*d-z[j]*const, den*n))
            out.append(_clause(branch))
    return out, None


def solve(problem):
    """Return a truth value and a compressed trace. No artificial variable box."""
    try:
        prefix, code = _parse(problem)
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return None
    inverted = bool(prefix) and prefix[-1][0] == "forall"
    dnf = _start(code, inverted)
    stages = []
    work = len(code)
    for j in reversed(range(len(prefix))):
        if (prefix[j][0] == "forall") != inverted:
            dnf = _complement(dnf)
            inverted = not inverted
        outputs, rules = [], []
        for clause in dnf:
            plan = _plan(clause,j)
            mode, rows, period, cost = plan
            branches, detail = _solve_clause(clause, j, plan)
            work += cost
            outputs.extend(branches)
            rules.append([mode, rows, hex(period), hex(cost), detail])
        dnf = _dnf(outputs)
        stages.append([rules, _stage_id(dnf)])
    _require(dnf in (_TRUE, _FALSE))
    return {"answer": bool(dnf) ^ inverted,
            "certificate": {"input": _input_id(prefix, code), "stages": stages},
            "work": work}


# The checker has its own Boolean compiler, interval counter and projection
# engine. It shares syntax checking and canonical literal/set arithmetic.
def _audit_formula(node, prefix, negated):
    flips = {"<":">=", "<=":">", ">":"<=", ">=":"<", "=":"!=", "!=":"=",
             "mod":"nmod", "nmod":"mod"}
    queue, results = [(node, negated, False)], []
    while queue:
        f, inv, reduce = queue.pop()
        if type(f) is bool:
            results.append(_TRUE if f != inv else _FALSE)
        elif reduce:
            out = _TRUE if (f[0] == "and") != inv else _FALSE
            for _ in f[1:]:
                part = results.pop()
                if (f[0] == "and") != inv:
                    out = _product(part,out)
                else:
                    out = _dnf(part+out)
            results.append(out)
        elif f[0] == "not":
            queue.append((f[1], not inv, False))
        elif f[0] in ("and","or"):
            queue.append((f,inv,True))
            # Reproduce the right-to-left fold. Joining adjacent opposite
            # inequalities into an equation can depend on grouping.
            queue.extend((sub,inv,False) for sub in reversed(f[1:]))
        else:
            rel = flips[f[0]] if inv else f[0]
            row = tuple(f[1].get(name,0) for _,name in prefix)
            rhs = f[2]
            if rel in _MOD:
                out = _single(rel,row,rhs,f[3])
            elif rel == "=":
                out = _single("eq",row,rhs)
            else:
                out = _FALSE
                if rel in ("<", "<=", "!="):
                    out += _single("le",row,rhs-int(rel!="<="))
                if rel in (">", ">=", "!="):
                    out += _single("le",_neg(row),-rhs-int(rel!=">="))
                out = _dnf(out)
            results.append(out)
    return results[0]


def _audit_count(c, j, period):
    # A signed collection of progressions, intersected one literal at a time.
    lower, upper = [], []
    weights = {(0,1): 1}
    for op,a,b,n in c:
        v = a[j]
        if not v:
            continue
        if op == "le":
            bound = Fraction(b,v)
            if v < 0:
                lower.append(bound.__ceil__())
            else:
                upper.append(bound.__floor__())
            continue
        next_weights = dict(weights) if op == "nmod" else {}
        for (x,d),w in weights.items():
            common = gcd(v*d,n)
            offset = b - v*x
            if offset % common:
                continue
            size = n // common
            k = (offset//common * pow(v*d//common, -1, size)) % size
            key = (x+d*k, d*size)
            next_weights[key] = next_weights.get(key,0) + (w if op=="mod" else -w)
        weights = {key:w for key,w in next_weights.items() if w}
    start = max(lower) if lower else min(upper)-period+1 if upper else 0
    stop = min(upper+[start+period-1])
    total = 0
    for (x,d),w in weights.items():
        first = start + (x-start)%d
        if first <= stop:
            total += w*(1 + (stop-first)//d)
    return total


def _audit_rule(c, j, rule):
    _require(type(rule) is list and len(rule)==5)
    mode, rows, tag, budget, detail = rule
    _require(type(mode) is str and type(rows) is list and all(type(i) is int for i in rows))
    _require(type(tag) is str and type(budget) is str)
    # Reject noncanonical, potentially expensive substitutions before replay.
    policy = _plan(c, j)
    _require((mode, rows, tag, budget) == (*policy[:2], hex(policy[2]), hex(policy[3])))
    _require(detail is None or (mode=="interval" and type(detail) is str))
    used = [i for i,(_,a,_,_) in enumerate(c) if a[j]]
    _require(all(i in used for i in rows))
    fixed = tuple(t for t in c if not t[1][j])
    low, high, tests, equal = [], [], [], []
    period = 1
    for i in used:
        op,a,b,m = c[i]
        if m:
            tests.append(i)
            period = lcm(period, m//gcd(a[j],m))
        elif op=="eq":
            equal.append(i)
        elif a[j]>0:
            high.append(i)
        else:
            low.append(i)
    if mode == "skip":
        _require(not used and rows == [] and tag == "0x1" and budget == "0x1")
        return [c],1
    _require(used)
    if mode == "pivot":
        _require(len(rows)==1 and rows[0] in equal and tag=="0x1")
        cost = 1
    else:
        _require(not equal and tag == hex(period))
        if mode == "compatibility":
            _require(rows==tests and (not low or not high))
            _require(all(c[i][0]=="mod" for i in tests))
            cost = 1 + len(rows)*(len(rows)+1)//2
        elif mode == "residues":
            _require(rows==tests and (not low or not high))
            cost = period
        elif mode == "interval":
            _require(rows==used and all(not any(_without(c[i][1],j)) for i in used))
            cost = 2**sum(c[i][0]=="nmod" for i in tests)
        elif mode == "boundary":
            _require(rows and (rows==low or rows==high))
            cost = sum(abs(c[i][1][j])*period for i in rows)
        else:
            _require(mode=="strip" and len(rows)==2 and rows[0] in low and rows[1] in high)
            p,q = (c[i] for i in rows)
            _require(p[1] == _neg(q[1]))
            cost = p[2]+q[2]+1
    _require(cost>0 and budget == hex(cost))
    if mode=="interval":
        count = _audit_count(c,j,period)
        _require(detail==hex(count))
        return ([fixed] if count else []), cost
    if mode=="compatibility":
        passed = list(fixed)
        for idx,i in enumerate(tests):
            _,a,b,m = c[i]
            ga = gcd(a[j],m)
            passed.append(_atom("mod",_without(a,j),b,ga))
            for k in tests[:idx]:
                _,v,d,n = c[k]
                gv = gcd(v[j],n)
                divisor = ga*gv*gcd(m//ga,n//gv)
                diff = tuple(a[j]*w-v[j]*u for u,w in zip(a,v))
                passed.append(_atom("mod",diff,a[j]*d-v[j]*b,divisor))
        return [_clause(passed)],cost
    if mode=="residues":
        outputs = []
        for residue in range(period):
            implications = list(fixed)
            for idx in tests:
                op,a,b,m = c[idx]
                implications.append(_atom(op,_without(a,j),b-a[j]*residue,m))
            outputs.append(_clause(implications))
        return outputs,cost

    # Project using integer cross-products with the tested boundary row.
    outputs = []
    for idx in rows if mode=="boundary" else rows[:1]:
        _,p,q,_ = c[idx]
        u = p[j]
        for offset in range(abs(u)*period if mode=="boundary" else cost):
            atoms = [_atom("mod",_without(p,j),q-offset,abs(u))]
            for op,a,b,m in c:
                if not a[j]:
                    atoms.append((op,a,b,m))
                    continue
                other = tuple(u*y - a[j]*x for x,y in zip(p,a))
                rhs = u*b - a[j]*(q-offset)
                if u < 0:
                    other, rhs = _neg(other), -rhs
                atoms.append(_atom(op,other,rhs,abs(u)*m))
            outputs.append(_clause(atoms))
    return outputs,cost


def verify(problem, result):
    """Replay the certificate with checked coverage and independent projections."""
    try:
        prefix, code = _parse(problem)
        _require(type(result) is dict and set(result)=={"answer","certificate","work"})
        _require(type(result["answer"]) is bool and type(result["work"]) is int)
        proof = result["certificate"]
        _require(type(proof) is dict and set(proof)=={"input","stages"})
        _require(type(proof["input"]) is str and proof["input"]==_input_id(prefix,code))
        stages = proof["stages"]
        _require(type(stages) is list and len(stages)==len(prefix))
        polarity = bool(prefix) and prefix[-1][0]=="forall"
        formula = _audit_formula(problem["formula"],prefix,polarity)
        units = len(code)
        for j, stage in zip(reversed(range(len(prefix))),stages):
            _require(type(stage) is list and len(stage)==2)
            negative = prefix[j][0]=="forall"
            if negative != polarity:
                formula = _complement(formula)
                polarity = negative
            rules, end_id = stage
            _require(type(rules) is list and len(rules)==len(formula))
            _require(type(end_id) is str)
            residual = []
            for clause, rule in zip(formula,rules):
                branch, amount = _audit_rule(clause,j,rule)
                units += amount
                residual.extend(branch)
            formula = _dnf(residual)
            _require(end_id==_stage_id(formula))
        _require(formula in (_TRUE,_FALSE))
        return (units == result["work"] and result["answer"] == ((formula==_TRUE) != polarity))
    except (ValueError, TypeError, IndexError, KeyError, RecursionError, ArithmeticError):
        return False


def _choose(clause):
    """A concrete integer in a satisfiable normalized one-variable clause."""
    if clause is None:
        return None
    eq = next((b for op,a,b,m in clause if op == "eq"), None)
    if eq is not None:
        # Normalization gives the primitive equation x = eq.
        return eq if all(_atom(op, (), b-a[0]*eq, m) is True
                         for op,a,b,m in clause) else None
    lo = next((-b for op,a,b,m in clause if op=="le" and a[0]<0), None)
    hi = next((b for op,a,b,m in clause if op=="le" and a[0]>0), None)
    modular = [row for row in clause if row[3]]
    period = lcm(*(row[3] for row in modular))
    if lo is None:
        lo = 0 if hi is None else hi-period+1
    hi = min(hi,lo+period-1) if hi is not None else lo+period-1
    if period <= (1 << sum(row[0]=="nmod" for row in modular)):
        return next((x for x in range(lo,hi+1) if
                     all((((a[0]*x-b) % m)==0) == (op=="mod")
                         for op,a,b,m in modular)),None)

    def count(start,stop):
        return _count_interval(modular+[("le",(-1,),-start,0),("le",(1,),stop,0)],0,period)
    if not count(lo,hi):
        return None
    while lo < hi:
        mid = (lo+hi)//2
        if count(lo,mid):
            hi = mid
        else:
            lo = mid+1
    return lo


def move(problem, history):
    """Return an integer winning next move or None if no such move exists.

    History assigns an initial segment of the quantified variables. Existential
    turns aim to make the matrix true, universal turns to make it false.
    A malformed or complete history raises ValueError.
    """
    prefix, code = _parse(problem)
    _require(type(history) is list and len(history)<len(prefix)
             and all(type(n) is int for n in history))
    index = len(history)
    inv = prefix[-1][0]=="forall"
    dnf = _start(code,inv)
    for j in reversed(range(index,len(prefix))):
        if (prefix[j][0]=="forall") != inv:
            dnf = _complement(dnf)
            inv = not inv
        if j == index:
            break
        dnf = _dnf(branch for c in dnf for branch in _solve_clause(c,j,_plan(c,j))[0])
    for c in dnf:
        unary = _clause(_atom(op,(a[index],),b-sum(u*v for u,v in zip(a,history)),m)
                        for op,a,b,m in c)
        value = _choose(unary)
        if value is not None:
            return value
    return None


def examples():
    """Representative sentences, including unbounded alternating quantifiers."""
    def sentence(prefix,formula):
        return {"kind":"arithmetic","prefix":prefix,"formula":formula}
    xy = [["forall","x"],["exists","y"]]
    return [
        (sentence(xy,["and",["<=",{"y":7,"x":-1},0],["<",{"x":1,"y":-7},7]]), True),
        (sentence(xy,["=",{"y":2,"x":-1},0]), False),
        (sentence([["exists","x"],["forall","y"]],[">=",{"x":1,"y":-1},0]), False),
        (sentence(xy,["and",["mod",{"y":1,"x":-1},0,12],
                            ["mod",{"y":1,"x":-1},6,18],[">",{"y":1,"x":-3},4]]), True),
        (sentence([["exists","n"]],["and",["mod",{"n":1},7,10**60+7],
                                          ["nmod",{"n":1},7,19],[">",{"n":1},10**100]]),True),
        (sentence([["exists","n"]],["and",["nmod",{"n":1},0,2],
                                          ["nmod",{"n":1},1,2]]),False),
        (sentence([],["not",["or"]]), True)
    ]
~~~~~~

### File audit.py

~~~~~~python
"""Reproducible examples. A proof of a model implication is scoped to the model."""
import json
import extended
import engine
import propagation as p
import concentration
import signed


def examples():
    signed_case = dict(kind="signed_bound",case=[1328,605,723,3,9,3,3,[3]],minimum=2)
    # Alternative sufficient conditions for the same even n at sufficiently large scale.
    # x = 2A/M, y = B/M in one signed row. j refers to one fourth-root population.
    cover = dict(kind="affine_cover",variables=["x","y","j"],
                 given=[[{"j":-1},"<","-0.387089"],[{"j":1},"<=",1]],
                 goals=[[{"y":1,"x":-1},">","-0.732"],[{"j":1},">=","0.606346"]])
    thin = dict(kind="menu_growth",offset=0,
                rule=["or",["=",{"p":1},3],["=",{"p":2,"n":-1},0]])
    mean = dict(kind="mean_bound",atoms=[["a","1/4","1/3"],["b",1,"1/2"]],
                mass=1,maximize=False,threshold="11/24")
    tree = dict(kind="failure_tree",base=8,rho="18/5",actions=[[[1,1]],[[0]*7]])
    rank = dict(kind="failure_rank",matrix=[[1,0],[0,0]])
    return dict(signed=signed_case,cover=cover,menu=thin,mean=mean,tree=tree,rank=rank)


def run():
    cases = examples()
    results = {}
    for name,t in cases.items():
        proof = engine.solve(t)
        p.need(engine.verify(t,proof))
        results[name] = proof["evidence"]["test"]
    # Hypothetical inputs and illustrative costs. No estimate is inferred from its price.
    offers = [[2,[[{"x":1},"<=","0.4"]]],
              [2,[[{"y":-1},"<=","0.3"]]],
              [7,[[{"j":-1},"<=","-0.607"]]],
              [1,[[{"j":1},"<=","0.35"]]]]
    repair = p.frontier(cases["cover"],offers)
    p.need(p.verify_frontier(cases["cover"],offers,repair))
    results["hypothetical"] = dict(offers=offers,selected=repair["selected"],
                                     cost=repair["proof"]["certificate"]["optimum"])
    results["isolated"] = p.solve(dict(kind="failure_tree",base=8,rho="18/5",actions=[[[]]]))
    for first in ([3],[3,5,7,11,13,17,19,23,29,31,37]):
        r = extended.window(100,120,first)
        results["window_"+str(len(first))] = {k:v for k,v in r.items() if k!="graph"}
    c = signed.Case(1328,605,723,3,9,3,3)
    results["bounds_at_1328"] = {k:str(signed.scan(c).bound(k)) for k in
                                  ("signed","switched","joined")}
    results["zero_prime_relaxation"] = {k:[str(v) for v in pair] for k,pair
                                       in concentration.sharp_bounds().items()}
    # The universal goal stays outside the supported languages.
    results["goldbach_all"] = engine.probe({"kind":"all_even_prime_pairs"})
    return results


if __name__=="__main__":
    import sys
    if len(sys.argv)==1:
        print(json.dumps(run(),indent=2))
    else:
        print(json.dumps(examples()[sys.argv[1]],indent=2))
~~~~~~

### File concentration.py

~~~~~~python
"""Exact concentration certificates. Run without arguments for a summary."""
from fractions import Fraction as F
from math import comb
import argparse
import json


def rational(x):
    if type(x) not in (int, str, F):
        raise TypeError("use integers, fractions or rational strings")
    return F(x)


def _problem(atoms, mass, maximize):
    rows = [(name, rational(c), rational(s)) for name, c, s in atoms]
    mass = rational(mass)
    if type(maximize) is not bool or not 0 < mass <= sum(c for _, c, _ in rows):
        raise ValueError("invalid direction or infeasible mass")
    if any(type(name) is not str or c < 0 for name, c, _ in rows):
        raise ValueError("expected string names and nonnegative capacities")
    if len({name for name, _, _ in rows}) != len(rows):
        raise ValueError("duplicate names")
    return rows, mass


def solve(atoms, mass, maximize=False):
    """Return a JSON-safe primal and dual certificate for a capped mean."""
    rows, m = _problem(atoms, mass, maximize)
    left, total, allocation = m, F(0), {}
    for name, cap, score in sorted(rows, key=lambda row: row[2], reverse=maximize):
        take = min(left, cap)
        if take:
            price = score
        allocation[name] = str(take)
        total += take*score
        left -= take
    return dict(maximize=maximize, price=str(price), mean=str(total/m),
                allocation=allocation)


def verify(atoms, mass, certificate, maximize=False):
    """Check feasibility and the dual identity without sorting or calling solve."""
    try:
        rows, m = _problem(atoms, mass, maximize)
        if certificate["maximize"] is not maximize:
            return False
        x = {k: rational(v) for k, v in certificate["allocation"].items()}
        if set(x) != {k for k, _, _ in rows} or sum(x.values()) != m:
            return False
        if any(not 0 <= x[k] <= c for k, c, _ in rows):
            return False
        price, mean = rational(certificate["price"]), rational(certificate["mean"])
        side = max if maximize else min
        dual = m*price + sum(c*side(0, s-price) for _, c, s in rows)
        return m*mean == sum(x[k]*s for k, _, s in rows) == dual
    except (KeyError, AttributeError, TypeError, ValueError, ZeroDivisionError):
        return False


def interval_bounds(cells, mass):
    """Optimize over independent capacities and closed intervals of scores."""
    cells = [(k, c, rational(l), rational(u)) for k, c, l, u in cells]
    if any(l > u for _, _, l, u in cells):
        raise ValueError("reversed interval")
    return (solve(((k, c, l) for k, c, l, _ in cells), mass),
            solve(((k, c, u) for k, c, _, u in cells), mass, True))


K = F("3.75835")
B0 = F("0.764138")
QUARTER = F(1, 4)
HALF = F(1, 2)
THIRD = F(1, 3)
SCALE = 10**18


def floor_at(q, scale=SCALE):
    return F(q*scale//1, scale)


def ceil_at(q, scale=SCALE):
    return -floor_at(-q, scale)


def log_bounds(x):
    x = rational(x)
    if x < 1:
        raise ValueError("log input below one")
    z = (x-1)/(x+1)
    p, acc = z, F(0)
    for i in range(1, 51, 2):
        acc += 2*p/i
        p *= z*z
    return floor_at(acc), ceil_at(acc+2*p/(51*(1-z*z)))


def mass_lower(a):
    """Transfer the same pre-subtraction lower bound to another cutoff."""
    a = rational(a)
    if not F(".223") <= a <= F(".273"):
        raise ValueError("supported exponent range is [.223,.273]")
    if a >= QUARTER:
        return B0-4*log_bounds(a/(HALF-a))[1]
    c = 2-F(7, 32)-THIRD
    split = (c-HALF)/4
    l = max(a, split)
    b = B0+4*log_bounds((HALF-l)/l)[0]
    if a < split:
        b += 2/c*log_bounds(split*(c-5*a)/(a*(c-5*split)))[0]
    return floor_at(b)


def triple_bounds(a, n=48):
    """Polynomial lower integral and geometric tail for the triple volume."""
    a = rational(a)
    if not F(1, 5) < a < THIRD or not 1 <= n <= 200:
        raise ValueError("invalid triple parameters")
    h = 1-3*a
    r, s = h/(1-2*a), h/(1-a)
    weights = [r**j/j for j in range(1, n+1)]
    lo = F(0)
    for i in range(n+1):
        c, d = r**i/(1-2*a), s**i/(1-a)
        for j, w in enumerate(weights, 1):
            p = F(1, i+1)-F(1, (i+j+1)*comb(i+j, j))
            q = F(1, i+1)-F(1, i+j+1)
            lo += w*(c*p+d*q)
    log_tail = r**(n+1)/((n+1)*(1-r))
    inv_tail = r**(n+1)/a + s**(n+1)/(2*a)
    tail = log_tail/(a*(1-a)) + r/(1-r)*inv_tail
    return floor_at(h*lo/3), ceil_at(h*(lo+tail)/3)


def _cut(l, u, below):
    for _ in range(25):
        v = (l+u)/2
        if below(v):
            l = v
        else:
            u = v
    return floor_at((l+u)/2, 10**9)


def _score(t):
    return 1-2*t*(1-t)


def _prices(a, w, v):
    if not THIRD <= w <= HALF or not a <= v <= THIRD:
        raise ValueError("prices outside the proved ranges")
    a = rational(a)
    b = mass_lower(a)
    tlo, thi = triple_bounds(a)
    four = max(0, 1-4*a)**3/(144*a**3*(1-3*a))
    g = _score(w)
    loss3 = (1-2*a)*log_bounds((1-2*a)/a)[1]-(1-3*a)-(1-g)*tlo
    loss2 = 1-2*w-2*w*(1-w)*log_bounds((1-w)/w)[0]
    lower = g-(K*(loss3+(g-QUARTER)*four)+4*loss2)/b
    lower = max(lower, THIRD if a >= QUARTER else QUARTER)
    price = _score(v)
    gain = 2*v*(1-v)*log_bounds(v*(1-a)/(a*(1-v)))[1]-2*(v-a)
    upper = price+K*gain/b
    return dict(a=a, mass=b, triple_lower=tlo, triple_upper=thi,
                four_upper=four, min_price_at=w, max_price_at=v,
                lower=floor_at(lower), lower_gain=floor_at(1-g),
                intercept=ceil_at(upper),
                prime_coefficient=ceil_at(1-price))


def analytic(a):
    """Select and evaluate two rational prices for the indicated cutoff."""
    a = rational(a)
    b = mass_lower(a)
    four = max(0, 1-4*a)**3/(144*a**3*(1-3*a))
    rem = max(F(0), b-K*(triple_bounds(a)[1]+four))
    w = _cut(THIRD, HALF, lambda x: 4*log_bounds((1-x)/x)[0] > rem)
    v = _cut(a, THIRD, lambda x: K*log_bounds(x*(1-a)/(a*(1-x)))[0] < b)
    return _prices(a, w, v)


def verify_analytic(a, certificate):
    """Recheck reported bounds from the prices, with no optimization step."""
    try:
        row = {k: rational(v) for k, v in certificate.items()}
        return row == _prices(rational(a), row["min_price_at"], row["max_price_at"])
    except (KeyError, AttributeError, TypeError, ValueError, ZeroDivisionError):
        return False


def sharp_bounds():
    """Bracket both exact extrema at 1/4 for the continuous relaxation."""
    tlo, thi = triple_bounds(QUARTER)
    wl, wu = THIRD, HALF
    vl, vu = QUARTER, THIRD
    for _ in range(40):
        w, v = (wl+wu)/2, (vl+vu)/2
        l, h = log_bounds((1-w)/w)
        if 4*l+K*tlo > B0:
            wl = w
        elif 4*h+K*thi < B0:
            wu = w
        l, h = log_bounds(3*v/(1-v))
        if K*h < B0:
            vl = v
        elif K*l > B0:
            vu = v
    l, h = log_bounds(2)
    def minimum(w, log2):
        return 1-(K*(log2/2-QUARTER)+8*(HALF-w))/B0
    def maximum(v):
        return 1-2*K*(v-QUARTER)/B0
    return {"minimum": (floor_at(minimum(wl, h)), ceil_at(minimum(wu, l))),
            "maximum": (floor_at(maximum(vu)), ceil_at(maximum(vl))),
            "w": (wl, wu), "v": (vl, vu)}


def report():
    rows = []
    for a in (".227", ".25", ".273"):
        r = analytic(a)
        rows.append({k: str(v) for k, v in r.items()})
    return rows


def self_test():
    from itertools import product
    rows = [("x", 2, "-1/2"), ("y", 3, "2/7"), ("z", 1, "3/4"),
            ("tie", 1, "2/7"), ("empty", 0, 10)]
    for mass in range(1, 8):
        for maximize in (False, True):
            cert = solve(rows, mass, maximize)
            vals = [sum(i*F(r[2]) for i, r in zip(xs, rows))/mass
                    for xs in product(*(range(r[1]+1) for r in rows))
                    if sum(xs) == mass]
            if not verify(rows, mass, cert, maximize) or (
                    F(cert["mean"]) != (max if maximize else min)(vals)):
                raise AssertionError("allocation")
            if verify(rows, mass, dict(cert, mean="99"), maximize):
                raise AssertionError("forged optimum")
    cells = [("triple", "1/2", "1/3", "3/8"), ("pair", 1, "1/2", "5/8")]
    lo, hi = interval_bounds(cells, "3/4")
    if lo["mean"] != "7/18" or hi["mean"] != "5/8":
        raise AssertionError("interval example")
    for bad, m in [(rows, 8), (rows, 0), (rows+rows, 1), ([("x", -1, 1)], 1)]:
        try:
            solve(bad, m)
        except ValueError:
            continue
        raise AssertionError("invalid problem accepted")
    for row in report():
        if (not verify_analytic(row["a"], row) or
                verify_analytic(row["a"], dict(row, lower="1"))):
            raise AssertionError("analytic verification")
    extremes = sharp_bounds()
    l, u = extremes["minimum"]
    x, y = extremes["maximum"]
    if not (F(".3870890604") < l <= u < F(".3870890606")
            and F(".6063459578") < x <= y < F(".6063459580")):
        raise AssertionError("extremal enclosure")
    first, mid, last = report()
    if not (F(first["lower"]) > F(".406006")
            and F(first["intercept"]) < F(".612371")
            and F(first["prime_coefficient"]) < F(".422658")
            and F(mid["lower"]) > F(".387089")
            and F(mid["intercept"]) < F(".606346")
            and F(mid["prime_coefficient"]) < F(".411816")
            and F(last["lower"]) > F(".33333")
            and F(last["intercept"]) < F(".602435")
            and F(last["prime_coefficient"]) < F(".398190")):
        raise AssertionError("mean thresholds")
    return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--test", "--self-test", action="store_true",
                        help="check finite certificates and analytic enclosures")
    parser.add_argument("--json", action="store_true",
                        help="emit rational certificates as JSON")
    args = parser.parse_args()
    if args.test:
        self_test()
    results = report()
    if args.json:
        print(json.dumps(results, indent=2))
    else:
        def decimal(value, upper=False):
            scale = 10**9
            bound = (ceil_at if upper else floor_at)(F(value), scale)
            whole, rest = divmod(int(bound*scale), scale)
            return f"{whole}.{rest:09d}"

        if args.test:
            print("Tests passed.")
        print("The prime share is denoted by rho. Bounds are asymptotic.")
        for row in results:
            print(f"a={row['a']}   {decimal(row['lower'])} <= mean <= "
                  f"{decimal(row['intercept'], True)} + "
                  f"{decimal(row['prime_coefficient'], True)} rho")
~~~~~~

### File engine.py

~~~~~~python
"""Structural solvability and minimum worst-case observation cost."""
import argparse
import hashlib
import json
import sys
from functools import lru_cache
from itertools import combinations
from pathlib import Path

import arithmetic
import geometry
import graphs
import strategies
import jets
import polynomial
import rational
import sequences
import hidden

MODULES = dict(arithmetic=arithmetic, geometry=geometry, graphs=graphs,
               strategies=strategies, jets=jets, polynomial=polynomial,
               rational=rational, sequences=sequences, hidden=hidden)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def canonical(x):
    return json.dumps(x, sort_keys=True, separators=(",", ":"), allow_nan=False)


def identity(p):
    return hashlib.sha256(canonical(p).encode()).hexdigest()


def truth(expr, lookup):
    if type(expr) is bool:
        return expr
    if type(expr) is str:
        return lookup[expr]
    require(type(expr) is list and expr, "invalid formula")
    op, *args = expr
    values = [truth(x, lookup) for x in args]
    if op == "and":
        return all(values)
    if op == "or":
        return any(values)
    if op == "not" and len(values) == 1:
        return not values[0]
    if op == "if" and len(values) == 3:
        return values[1] if values[0] else values[2]
    if op == "xor" and len(values) == 2:
        return values[0] != values[1]
    raise ValueError("unknown operator or arity")


def single(p):
    return {"kind": "portfolio", "atoms": {"test": p}, "goal": "test"}


def attributes(atom, mod):
    if mod is arithmetic:
        prefix, code = arithmetic._parse(atom)
        return {"law": "integer elimination", "variables": len(prefix),
                "alternations": sum(a[0] != b[0] for a,b in zip(prefix, prefix[1:])),
                "linear_atoms": sum(len(row) == 4 for row in code),
                "modular_atoms": sum(row[0] in ("mod", "nmod") for row in code)}
    if mod is graphs:
        task, dom, _, rules, _, _, borders, work = graphs._plan(atom)
        return {"law": "separator elimination", "task": task,
                "variables": len(dom), "relations": len(rules),
                "induced_width": max(map(len, borders), default=0),
                "bag_assignments": work}
    if mod is geometry:
        n, r, _, field = geometry._parse(atom)
        info = geometry._run(atom, True)
        return {"law": "symmetric pencil" if info is True else info["certificate"]["route"],
                "field": field, "matrix_side": n, "single_copy_threshold": r, "power": atom.get("power", 1),
                "uniform_over_positive_powers": True}
    if mod is not strategies:
        return mod.bounds(atom)
    return {"law": "finite views over integer plays", **strategies.bounds(atom)}


class Profile:
    """Finite outcome worlds. Equal normalized JSON means one shared question."""

    @classmethod
    def from_tests(cls, names, costs, answers):
        game = cls.__new__(cls)
        game.names = names
        game.alias = {q:i for i,q in enumerate(names)}
        game.n = len(names)
        game.costs = costs
        game.available = [i for i,c in enumerate(costs) if c is not None]
        game.worlds = 0
        game.ok = {a:0 for a in answers}
        game.bits = [0]*game.n
        game.diagnostics = {}
        return game

    def __init__(self, problem):
        p = problem if problem.get("kind") == "portfolio" else single(problem)
        require(set(p) <= {"kind", "atoms", "costs", "goal", "accept"},
                "unexpected field")
        require(("goal" in p) != ("accept" in p), "choose goal or accept")
        self.decision = "goal" in p
        accept = ({"yes": p["goal"], "no": ["not", p["goal"]]}
                  if self.decision else p["accept"])
        require(isinstance(accept, dict) and accept and all(
            type(a) is str and a for a in accept), "need named answers")
        costs = p.get("costs", {})
        require(isinstance(p["atoms"], dict) and isinstance(costs, dict)
                and costs.keys() <= p["atoms"].keys(), "invalid names or costs")
        self.names, self.atoms, self.costs, self.alias = [], [], [], {}
        known = {}
        for name, atom in sorted(p["atoms"].items()):
            require(type(name) is str and name and type(atom) is dict
                    and type(atom.get("kind")) is str, "invalid atom")
            require(atom["kind"] != "portfolio", "flatten portfolio formulas")
            c = costs.get(name, 1)
            require(type(c) is int and c > 0, "expected positive question price")
            key = canonical(atom)
            if key not in known:
                known[key] = len(self.names)
                self.names.append(name)
                self.atoms.append(atom)
                self.costs.append(c)
            i = known[key]
            require(c == self.costs[i], "shared question has multiple prices")
            self.alias[name] = i
        self.n = len(self.names)
        require(self.n <= 12, "explicit planner supports up to 12 distinct questions")
        self.available, self.diagnostics = [], {}
        for i, atom in enumerate(self.atoms):
            mod = MODULES.get(atom["kind"])
            covered = bool(mod and mod.recognizes(atom))
            if covered:
                self.available.append(i)
            info = {"kind": atom["kind"], "covered": covered,
                    "price": self.costs[i]}
            if covered:
                info.update(attributes(atom, mod))
            self.diagnostics[self.names[i]] = info

        self.worlds = (1 << (1 << self.n)) - 1
        self.bits = [0] * self.n
        self.ok = {a: 0 for a in sorted(accept)}
        for w in range(1 << self.n):
            mask = 1 << w
            for i in range(self.n):
                if (w >> i) & 1:
                    self.bits[i] |= mask
            env = {a: bool((w >> i) & 1) for a, i in self.alias.items()}
            for a, f in accept.items():
                if truth(f, env):
                    self.ok[a] |= mask

    def common(self, worlds):
        return next((a for a, good in self.ok.items() if not worlds & ~good), None)

    def cell_failure(self, indices):
        """An empty intersection needs at most one rejecting world per output."""
        cells = [self.worlds]
        for i in indices:
            cells = [half for s in cells
                     for half in (s & ~self.bits[i], s & self.bits[i]) if half]
        for s in cells:
            if self.common(s) is None:
                block = {}
                for a, good in self.ok.items():
                    bad = s & ~good
                    w = (bad & -bad).bit_length() - 1
                    block[a] = {key: bool((w >> i) & 1)
                                for i, key in enumerate(self.names)}
                return block
        return None

    def minimal_extensions(self):
        hidden = sorted(set(range(self.n)) - set(self.available))
        found = []
        for k in range(1, len(hidden) + 1):
            for extra in combinations(hidden, k):
                if any(old.issubset(extra) for old in found):
                    continue
                if self.cell_failure(self.available + list(extra)) is None:
                    found.append(set(extra))
        return [[self.names[i] for i in sorted(S)] for S in found]

    def optimize(self):
        @lru_cache(None)
        def visit(s):
            answer = self.common(s)
            if answer is not None:
                return 0, {"return": answer}
            best, tree = None, None
            for i in self.available:
                t = s & self.bits[i]
                f = s ^ t
                if not f or not t:
                    continue
                left, l = visit(f)
                right, r = visit(t)
                price = self.costs[i] + max(left, right)
                if best is None or price < best:
                    best, tree = price, {"ask": self.names[i], "false": l, "true": r}
            require(best is not None, "coverage invariant failed")
            return best, tree
        return visit(self.worlds)

    def check_plan(self, tree, worlds):
        if set(tree) == {"return"}:
            require(not worlds & ~self.ok[tree["return"]], "invalid answer")
            return 0
        require(set(tree) == {"ask", "true", "false"}, "invalid node")
        i = self.alias[tree["ask"]]
        hi = worlds & self.bits[i]
        lo = worlds ^ hi
        require(i in self.available and hi and lo, "unavailable or redundant query")
        return self.costs[i] + max(self.check_plan(tree["false"], lo),
                                   self.check_plan(tree["true"], hi))

    def report(self, budget=None):
        require(budget is None or type(budget) is int and budget >= 0, "invalid budget")
        report = {"attributes": self.diagnostics,
                  "aliases": {k: self.names[i] for k, i in self.alias.items()}}
        block = self.cell_failure(self.available)
        if block is not None:
            fixes = self.minimal_extensions()
            return dict(report, rating="needs_coverage" if fixes else "incomplete_contract",
                        conflict=block, minimal_extensions=fixes)
        price, tree = self.optimize()
        require(self.check_plan(tree, self.worlds) == price, "plan replay failed")
        status = "guaranteed" if budget is None or price <= budget else "over_budget"
        return dict(report, rating=status, minimum_worst_cost=price, plan=tree)


def rate(problem, budget=None):
    return Profile(problem).report(budget)


def solve(problem, budget=None):
    p = Profile(problem)
    report = p.report(budget)
    if report["rating"] != "guaranteed":
        return report
    tree, path, paid = report["plan"], {}, 0
    while "ask" in tree:
        name = tree["ask"]
        i = p.alias[name]
        atom = p.atoms[i]
        mod = MODULES[atom["kind"]]
        result = mod.solve(atom)
        require(result is not None and type(result["answer"]) is bool and
                mod.verify(atom, result), "adapter did not deliver checked evidence")
        path[name] = result
        paid += p.costs[i]
        tree = tree["true" if result["answer"] else "false"]
    a = tree["return"]
    return {"rating": "checked", "problem_sha256": identity(problem),
            "answer": (a == "yes") if p.decision else a,
            "paid": paid, "evidence": path}


def verify(problem, result, budget=None):
    """Check the answer from the actual transcript without calling the optimizer."""
    try:
        p = Profile(problem)
        if set(result) != {"rating", "problem_sha256", "answer", "paid", "evidence"}:
            return False
        if result["rating"] != "checked" or result["problem_sha256"] != identity(problem):
            return False
        worlds, paid = p.worlds, 0
        for name, ev in result["evidence"].items():
            i = p.alias[name]
            if p.names[i] != name or type(ev["answer"]) is not bool:
                return False
            atom = p.atoms[i]
            if not MODULES[atom["kind"]].verify(atom, ev):
                return False
            worlds &= p.bits[i] if ev["answer"] else ~p.bits[i]
            paid += p.costs[i]
        a = result["answer"]
        if p.decision:
            if type(a) is not bool:
                return False
            a = "yes" if a else "no"
        return (type(result["paid"]) is int and paid == result["paid"] and
                (budget is None or type(budget) is int and paid <= budget) and
                worlds != 0 and not worlds & ~p.ok[a])
    except (KeyError, TypeError, ValueError, IndexError, AttributeError, ArithmeticError):
        return False



def probe(problem, budget=None):
    """Try to close a specific instance even without a uniform plan."""
    p = Profile(problem)
    require(budget is None or type(budget) is int and budget >= 0, "invalid budget")
    remaining, spent, path = p.worlds, 0, {}
    for i in sorted(range(p.n), key=lambda i: (p.costs[i], i)):
        if p.common(remaining) is not None:
            break
        if budget is not None and spent + p.costs[i] > budget:
            continue
        atom = p.atoms[i]
        mod = MODULES.get(atom["kind"])
        if mod is None:
            continue
        spent += p.costs[i]
        result = mod.solve(atom)
        if result is None:
            continue
        require(type(result["answer"]) is bool and mod.verify(atom, result),
                "invalid certificate")
        path[p.names[i]] = result
        remaining &= p.bits[i] if result["answer"] else ~p.bits[i]
    a = p.common(remaining)
    if a is None:
        return {"rating": "unresolved", "attempt_cost": spent}
    paid = sum(p.costs[p.alias[k]] for k in path)
    proof = {"rating": "checked", "problem_sha256": identity(problem),
             "answer": (a == "yes") if p.decision else a, "paid": paid, "evidence": path}
    return {"rating": "resolved", "attempt_cost": spent, "proof": proof}


def _unique(pairs):
    d = dict(pairs)
    require(len(pairs) == len(d), "duplicate JSON key")
    return d


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["rate", "solve", "verify", "probe", "frontier"])
    parser.add_argument("problem", type=Path)
    parser.add_argument("proof", nargs="?", type=Path)
    parser.add_argument("--budget", type=int)
    args = parser.parse_args()
    def load(path):
        return json.loads(path.read_bytes(), object_pairs_hook=_unique)
    try:
        task = load(args.problem)
        if args.action == "verify":
            require(args.proof is not None, "supply a result file")
            data = load(args.proof)
            ok = verify(task, data.get("proof", data) if isinstance(data, dict) else data,
                        args.budget)
            print(json.dumps({"verified": ok}))
            return 0 if ok else 1
        require(args.proof is None, "unexpected result file")
        if args.action == "frontier":
            require(args.budget is None, "frontier is unbudgeted")
            result = strategies.information_frontier(task)
        else:
            action = {"rate": rate, "solve": solve, "probe": probe}[args.action]
            result = action(task, args.budget)
        print(json.dumps(result, indent=2, allow_nan=False))
        return 0
    except (OSError, ValueError, TypeError, KeyError, AttributeError, IndexError,
            ArithmeticError, RecursionError, MemoryError) as exc:
        print(json.dumps({"rating": "unassessed", "reason": str(exc)}))
        return 2


if __name__ == "__main__":
    sys.exit(main())
~~~~~~

### File example.json

~~~~~~json
{
  "kind": "parity_budget",
  "a": ".17",
  "b": ".382",
  "period": 3,
  "threshold": ".1263"
}
~~~~~~

### File extended.py

~~~~~~python
"""Universal Engine registry extension. Use this script like engine.py."""
import sys
from dataclasses import astuple
from math import isqrt
import engine
import graphs
import propagation
import signed
import concentration
import tensor
import menus
from propagation import need,q


def parse(t):
    kind = t["kind"]
    if kind=="menu_growth":
        return menus.prepare(t)
    if kind=="signed_bound":
        need(set(t)=={"kind","case","minimum"})
        need(type(t["minimum"]) is int and t["minimum"]>=0)
        need(type(t["case"]) is list and len(t["case"])==8 and type(t["case"][7]) is list)
        return signed.Case(*t["case"][:7],tuple(t["case"][7]))
    if kind=="mean_bound":
        need(set(t)=={"kind","atoms","mass","maximize","threshold"})
        q(t["threshold"])
        need(type(t["atoms"]) is list and all(type(z) is list and len(z)==3 for z in t["atoms"]))
        return (*concentration._problem(t["atoms"],t["mass"],t["maximize"]),t["maximize"])
    need(kind=="failure_rank" and set(t)=={"kind","matrix"})
    m = t["matrix"]
    need(type(m) is list and m and type(m[0]) is list and m[0])
    need(all(type(r) is list and len(r)==len(m[0]) and
             all(type(v) is int and v in (0,1) for v in r) for r in m))
    return m


def recognizes(t):
    try:
        parse(t)
        return True
    except (KeyError,ValueError,TypeError,ArithmeticError,IndexError):
        return False


def bounds(t):
    p = parse(t)
    if t["kind"]=="failure_rank":
        b,m = len(p),len(p[0])
        return {"law":"zero column","shape":[2*m+b+3,m+3,8*m+b+4]}
    if t["kind"]=="menu_growth":
        return {"law":"periodic affine cells","period":p[1],"ray":[p[2],p[3]]}
    return {"law":t["kind"]}


def solve(t):
    p = parse(t)
    if t["kind"]=="menu_growth":
        return menus.analyze(t)
    if t["kind"]=="signed_bound":
        z = signed.scan(p)
        return {"answer":signed.verify(p,z)>=t["minimum"],"moments":list(astuple(z)[1:])}
    if t["kind"]=="mean_bound":
        z = concentration.solve(*p)
        h,v = q(t["threshold"]),q(z["mean"])
        return {"answer":v<=h if t["maximize"] else v>=h,"optimum":z}
    cover = []
    for j,col in enumerate(zip(*p)):
        if not any(col):
            return {"answer":True,"column":j}
        cover.append(col.index(1))
    return {"answer":False,"cover":cover}


def verify(t,z):
    try:
        p = parse(t)
        need(type(z) is dict and type(z["answer"]) is bool)
        if t["kind"]=="menu_growth":
            return engine.canonical(z)==engine.canonical(menus.analyze(t))
        if t["kind"]=="signed_bound":
            need(set(z)=={"answer","moments"} and type(z["moments"]) is list)
            r = signed.Report(p,*z["moments"])
            return z["answer"] is (signed.verify(p,r)>=t["minimum"])
        if t["kind"]=="mean_bound":
            cert = z["optimum"]
            need(set(z)=={"answer","optimum"} and type(cert) is dict)
            need(concentration.verify(p[0],p[1],cert,p[2]))
            v,h = q(cert["mean"]),q(t["threshold"])
            return z["answer"] is (v<=h if p[2] else v>=h)
        if z["answer"]:
            j = z["column"]
            return (set(z)=={"answer","column"} and type(j) is int and
                    0<=j<len(p[0]) and all(r[j]==0 for r in p))
        cover = z["cover"]
        return (set(z)=={"answer","cover"} and type(cover) is list and len(cover)==len(p[0])
                and all(type(i) is int and 0<=i<len(p) and p[i][j] for j,i in enumerate(cover)))
    except (KeyError,ValueError,TypeError,ArithmeticError,IndexError,AttributeError):
        return False


def register():
    for k in ("affine_cover","failure_tree"):
        engine.MODULES[k] = propagation
    for k in ("signed_bound","mean_bound","failure_rank","menu_growth"):
        engine.MODULES[k] = sys.modules[__name__]


def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))


def window(lo,hi,first):
    """Exact finite portfolio. Every column is one even target, every row a candidate."""
    need(type(lo) is type(hi) is int and 4<=lo<=hi and lo%2==hi%2==0)
    need(type(first) is list and first and all(type(p) is int and p>=2 for p in first))
    need(len(set(first))==len(first))
    table = [[int(prime(p) and prime(n-p)) for n in range(lo,hi+1,2)] for p in first]
    task = dict(kind="failure_rank",matrix=table)
    z = solve(task)
    need(verify(task,z))
    t = tensor.failure_tensor(table)
    need(t.verify(t.upper()))
    result = {"shape":list(t.shape),"rank":t.r+int(not z["answer"]),"evidence":z}
    if z["answer"]:
        v = tuple(int(j==z["column"]) for j in range(len(table[0])))
        need(t.decode(t.encode(v))==v)
        result["missed_target"] = lo+2*z["column"]
    else:
        edges = [[i for i,b in enumerate(col) if b] for col in zip(*table)]
        g = dict(kind="graphs",task="catalyst",vertices=len(first),edges=edges,budget=2**len(first))
        opt = graphs.solve(g)
        need(graphs.verify(g,opt) and opt["answer"])
        cert = opt["certificate"]
        result["minimum_menu"] = [p for p,on in zip(first,cert["witness"]) if on]
        result["minimizers"] = cert["count"]
        result["graph"] = opt
    return result


register()
if __name__=="__main__":
    sys.exit(engine.main())
~~~~~~

### File geometry.py

~~~~~~python
"""Exact threshold tests for independent symmetric slice spaces. See Geometry.md."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement as multisets
from math import comb, gcd

__all__ = ["solve", "recognizes", "verify", "examples"]


def _scalar(x):
    if type(x) not in (int, str):
        raise ValueError
    return Q(x)


def _echelon(rows):
    """Sparse row echelon basis with normalized leading coefficients."""
    E = {}
    for row in rows:
        p = dict(row)
        while p:
            k = min(p)
            a = p[k]
            if k not in E:
                E[k] = {j: Q(b, a) for j, b in p.items() if b}
                break
            for j, b in E[k].items():
                v = p.get(j, 0) - a*b
                if v:
                    p[j] = v
                else:
                    p.pop(j, None)
    return E


def _parse(problem):
    if not isinstance(problem, dict) or problem.get("kind") != "geometry":
        raise ValueError
    if set(problem) - {"kind", "slices", "field", "power"}:
        raise ValueError
    field = problem.get("field", "complex")
    power = problem.get("power", 1)
    if field not in ("real", "complex") or type(power) is not int or power < 1:
        raise ValueError
    S = problem["slices"]
    if not isinstance(S, list) or not S or not isinstance(S[0], list):
        raise ValueError
    n, r = len(S[0]), len(S)
    if not n or r > n*(n+1)//2:
        raise ValueError
    rows = []
    for M in S:
        if not isinstance(M, list) or len(M) != n or any(
                not isinstance(row, list) or len(row) != n for row in M):
            raise ValueError
        a = [[_scalar(x) for x in row] for row in M]
        if any(a[i][j] != a[j][i] for i, j in combinations(range(n), 2)):
            raise ValueError
        rows.append({(i,j): a[i][j] for i,j in multisets(range(n),2) if a[i][j]})
    if len(_echelon(rows)) != r:
        raise ValueError
    return n, r, rows, field


def _coordinates(rows):
    support = set().union(*rows)
    return len(support) == len(rows) and all(
        (i,i) in support and (j,j) in support for i,j in support)


def _minors(n, rows):
    cells = {}
    for s, M in enumerate(rows):
        for (i,j), v in M.items():
            cells.setdefault((i,j), []).append((s, v))
            if i != j:
                cells.setdefault((j,i), []).append((s, v))
    pairs = list(combinations(range(n), 2))
    for p, (i,j) in enumerate(pairs):
        for a,b in pairs[p:]:
            row = {}
            for k,l,sign in ((a,b,1),(b,a,-1)):
                for s,x in cells.get((i,k), ()):
                    for t,y in cells.get((j,l), ()):
                        h = (s,t) if s <= t else (t,s)
                        row[h] = row.get(h, 0) + sign*x*y
            yield {h: v for h,v in row.items() if v}


def _next(E, r):
    return _echelon({tuple(sorted(k+(i,))): v for k,v in p.items()}
                    for p in E.values() for i in range(r))


def _quotient(E, r):
    forms = list(multisets(range(r), 2))
    free = [k for k in forms if k not in E]
    d = len(free)
    coords = {k: [int(i == j) for i in range(d)] for j,k in enumerate(free)}
    for k in sorted(E, reverse=True):
        row = [0]*d
        for m,b in E[k].items():
            if m != k:
                _add(row, coords[m], -b)
        coords[k] = row
    return [[coords[min(i,j),max(i,j)] for j in range(r)] for i in range(r)]


def _add(a, b, c):
    if c:
        for i,x in enumerate(b):
            if x:
                a[i] += c*x


def _combination(v, rows):
    a = [0]*len(rows[0])
    for x,row in zip(v,rows):
        _add(a, row, x)
    return a


def _invert(rows):
    n = len(rows)
    a = [list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(rows)]
    for k in range(n):
        p = next((i for i in range(k,n) if a[i][k]), None)
        if p is None:
            return None
        a[k], a[p] = a[p], a[k]
        a[k] = [Q(v,a[k][k]) if v else 0 for v in a[k]]
        for i in range(n):
            if i != k:
                _add(a[i],a[k],-a[i][k])
    return [row[n:] for row in a]


def _chart(B, h):
    # All coefficient vectors are rows. Invert multiplication by h.
    inv = _invert([_combination(h,row) for row in B])
    if inv is None:
        return None
    return [[_combination(b,inv) for b in row] for row in B]


def _mul(A, x, y):
    a = [0]*len(A)
    for i,v in enumerate(x):
        if v:
            _add(a, _combination(y,A[i]),v)
    return a


def _associative(A):
    # Clearing one common denominator preserves the associativity equations.
    scale = 1
    for M in A:
        for row in M:
            for a in row:
                scale = (scale // gcd(scale, a.denominator))*a.denominator
    A = [[[a.numerator*(scale//a.denominator) for a in row] for row in M] for M in A]
    r = len(A)
    for i,j in combinations(range(r),2):
        for k in range(r):
            if _combination(A[j][k], A[i]) != _combination(A[i][k], A[j]):
                return False
    return True


def _trace(A):
    t = [sum(row[j] for j,row in enumerate(M)) for M in A]
    return [[sum(a*b for a,b in zip(t,row) if a and b) for row in M] for M in A]


def _psd(B):
    a = [row[:] for row in B]
    for i in range(len(a)):
        p = a[i][i]
        if p < 0 or not p and any(a[i][i+1:]):
            return False
        if p:
            for j in range(i+1,len(a)):
                if a[j][i]:
                    _add(a[j],a[i],-Q(a[j][i],p))
    return True


def _kernel(B):
    n = len(B)
    E = _echelon({i:x for i,x in enumerate(row) if x} for row in B)
    for j in range(n):
        if j not in E:
            v = [0]*n
            v[j] = 1
            for i in sorted(E,reverse=True):
                v[i] = -sum(v[k]*x for k,x in E[i].items() if i != k and v[k])
            yield v


def _cyclic(A, h, g):
    v = h
    rows = []
    for _ in range(len(A)):
        rows.append({i:x for i,x in enumerate(v) if x})
        v = _mul(A,v,g)
    return len(_echelon(rows)) == len(A)


def _moment(r, t):
    return [t**i for i in range(r)]


def _result(route, yes, cost, exact=False, **data):
    return {"answer":yes,"work":cost,
            "certificate":{"route":route, "exact_at_threshold":exact, **data}}


def _shape(A, h, B):
    """Recognize a local algebra with a standard monomial basis."""
    n = len(A)
    if len(list(_kernel(B))) != n-1:
        return None
    gens = []
    for i in range(n):
        v = [int(j==i) for j in range(n)]
        _add(v, h, -Q(sum(B[i][j]*h[j] for j in range(n)), n))
        gens.append(v)
    # Keep a coordinate basis modulo the square of the maximal ideal.
    def row(v):
        return {i:x for i,x in enumerate(v) if x}
    basis = list(_echelon(row(_mul(A,x,y)) for x,y in multisets(gens,2)).values())
    selected = []
    for i,v in enumerate(gens):
        if len(_echelon(basis+[row(v)])) > len(basis):
            selected.append(i)
            basis.append(row(v))
    # Each nonzero product in sorted order must add a dimension.
    seen = [row(h)]
    todo = [(0,h)]
    while todo:
        j,v = todo.pop()
        for k in range(j,len(selected)):
            p = _mul(A,v,gens[selected[k]])
            if any(p):
                seen.append(row(p))
                if len(seen) > n or len(_echelon(seen)) < len(seen):
                    return None
                todo.append((k,p))
    return selected if len(seen) == n else None


def _algebra(A, h, field, work, planning):
    """At planning time stop at structural coverage, without trying generators."""
    if not _associative(A):
        return _result("nonassociative",False,work,chart=h)
    B = _trace(A)
    if field == "real" and not _psd(B):
        return _result("trace", False, work, chart=h)
    rad = list(_kernel(B))
    if all(not any(_mul(A,x,y)) for x,y in multisets(rad,2)):
        return _result("square_zero",True,work,not rad,chart=h)
    shape = _shape(A,h,B)
    if shape is not None:
        return _result("monomial",True,work,False,chart=h,generators=shape)
    r = len(A)
    # Try the individual coordinates, then a finite moment curve.
    for i in range(r+1+(r-1)*(comb(r,2)+r)):
        g = ([int(j==i) for j in range(r)] if i < r else _moment(r,i-r+1))
        if _cyclic(A,h,g):
            return _result("cyclic",True,work,False,chart=h,generator=g)
    return None


def _run(problem, planning):
    n,r,rows,field = _parse(problem)
    if _coordinates(rows):
        return _result("coordinates",True,n*n*r,True)
    if planning and r <= 2:
        return True
    # Units of work are source entries and generated coefficient rows.
    w = n*n*r
    p = comb(n,2)
    w += p*(p+1)//2
    E = _echelon(_minors(n,rows))
    s = comb(r+1,2)-len(E)
    if s < r:
        return _result("deficit",False,w,degree=2,dimension=s)
    if s == r:
        B = _quotient(E,r)
        for t in range(1+r*(r-1)):
            h = _moment(r,t)
            A = _chart(B,h)
            if A is not None:
                ans = _algebra(A,h,field,w,planning)
                if ans is not None or planning:
                    return ans
                break
    if planning:
        return None
    for j in range(3,7):
        count = comb(r+j-1,j)
        if count > 600:
            break
        w += len(E)*r
        E = _next(E,r)
        s = count-len(E)
        if s < r:
            return _result("deficit",False,w,degree=j,dimension=s)
    return None


def recognizes(problem_dict):
    """Guaranteed coverage. False allows further optional searches."""
    try:
        return _run(problem_dict,True) is not None
    except (KeyError,TypeError,ValueError,ZeroDivisionError):
        return False


def solve(problem_dict):
    """Return a certificate at every positive grouped power, or None."""
    try:
        return _run(problem_dict,False)
    except (KeyError,TypeError,ValueError,ZeroDivisionError):
        return None

def _check(problem, result):
    """Check one submitted witness directly, without a chart or generator search."""
    if type(result) is not dict or set(result) != {"work","certificate","answer"}:
        return False
    if type(result["answer"]) is not bool or type(result["work"]) is not int:
        return False
    c = result["certificate"]
    if type(c) is not dict or type(c["exact_at_threshold"]) is not bool:
        return False
    tag = c["route"]
    n,r,rows,field = _parse(problem)
    w = n*n*r
    if tag == "coordinates":
        return _coordinates(rows) and result == _result(tag,True,w,True)
    p = comb(n,2)
    w += p*(p+1)//2
    E = _echelon(_minors(n,rows))
    if tag == "deficit":
        j = c["degree"]
        if type(j) is not int or not 2 <= j <= 6 or type(c["dimension"]) is not int:
            return False
        for _ in range(3,j+1):
            w += len(E)*r
            E = _next(E,r)
        s = comb(r+j-1,j)-len(E)
        return s < r and result == _result(tag,False,w,degree=j,dimension=s)
    if comb(r+1,2)-len(E) != r:
        return False
    h = c["chart"]
    if type(h) is not list or len(h) != r or any(type(x) is not int for x in h):
        return False
    A = _chart(_quotient(E,r),h)
    if A is None:
        return False
    if not _associative(A):
        return result == _result("nonassociative",False,w,chart=h)
    B = _trace(A)
    if field == "real" and not _psd(B):
        return result == _result("trace",False,w,chart=h)
    rad = list(_kernel(B))
    data = {"chart":h}
    if tag == "square_zero":
        if any(any(_mul(A,x,y)) for x,y in multisets(rad,2)):
            return False
    elif tag == "cyclic":
        g = c["generator"]
        if type(g) is not list or len(g) != r or any(type(x) is not int for x in g):
            return False
        if not _cyclic(A,h,g):
            return False
        data["generator"] = g
    elif tag == "monomial":
        chosen = c["generators"]
        if type(chosen) is not list or any(type(x) is not int for x in chosen):
            return False
        if _shape(A,h,B) != chosen:
            return False
        data["generators"] = chosen
    else:
        return False
    return result == _result(tag,True,w,not rad,**data)


def verify(problem_dict, result_dict):
    try:
        return _check(problem_dict,result_dict)
    except (KeyError,TypeError,ValueError,ZeroDivisionError,IndexError,OverflowError):
        return False


def _staircase(words):
    return [[[int(tuple(a+b for a,b in zip(x,y)) == z)
              for x in words] for y in words] for z in words]


def examples():
    """Inputs are dense arrays of slices. Answers concern border rank."""
    def case(S, yes, **kw):
        return (dict(kind="geometry",slices=S,**kw),yes)
    pencil = [[[1,0],[0,-1]],[[0,1],[1,0]]]
    tangent = _staircase([(0,),(1,)])
    return [
        case([[[1,0],[0,1]]],False),
        case(tangent,True,field="real",power=7),
        case(pencil,False,field="real"),
        case(pencil,True,field="complex"),
        case(_staircase([(i,) for i in range(4)]),True),
        case(_staircase([(0,0),(1,0),(0,1),(1,1)]),True,field="real"),
        case([[[1,0,0],[0,1,0],[0,0,0]],[[0,0,0],[0,1,0],[0,0,1]]],False),
        case([[[1,0],[0,0]],[[0,1],[1,0]],[[0,0],[0,1]]],True)
    ]
~~~~~~

### File goldbach.py

~~~~~~python
"""Universal Engine with finite Goldbach checks and conditional sieve tests."""
import json
import sys
from fractions import Fraction as Q
from dataclasses import asdict
from math import isqrt
import engine
import extended   # register the earlier adapters
import parity
import rescue
import sieve_search
import transfer
import tail


def parse(t):
    if t["kind"] == "signed_rescue":
        engine.require(set(t) == {"kind", "e", "n", "minimum"} and
                       all(type(t[x]) is int for x in ("e", "n", "minimum")) and
                       14 <= t["e"] <= 22 and t["minimum"] >= 0 and
                       2**(t["e"]-1) < t["n"] <= 2**t["e"] and t["n"] % 2 == 0,
                       "invalid signed rescue")
    else:
        engine.require(t["kind"] == "parity_window" and set(t) == {"kind", "e"} and
                       type(t["e"]) is int and 3 <= t["e"] <= 21, "invalid window")
    return 1 << t["e"]


def recognizes(t):
    try:
        parse(t)
        return True
    except (KeyError, ValueError, TypeError):
        return False


def bounds(t):
    x = parse(t)
    return dict(law="finite lower bound", targets=x//4 if t["kind"] == "parity_window" else 1)


def masks(e):
    """Strict relative roughness .17, inclusive mark .382, period three."""
    lo, hi = 2**(e-3), 5*2**(e-3)
    spf = list(range(hi+1))
    for p in range(2, isqrt(hi)+1):
        if spf[p] == p:
            for i in range(p*p, hi+1, p):
                if spf[i] == i:
                    spf[i] = p
    # Advance both integer thresholds without floating-point logarithms.
    u = v = 1
    u_power, v_power = 2**100, 2**500
    for m in range(lo, hi+1):
        while u_power <= m**17:
            u += 1
            u_power = (u+1)**100
        m191 = m**191
        while v_power <= m191:
            v += 1
            v_power = (v+1)**500
        q = spf[m]
        prime = int(m >= 2 and q == m)
        switched = int(m >= 2 and q**3 > m)
        rough = int(m >= 2 and q > u)
        k = h = 0
        if rough:
            r = m
            while r > 1:
                k += spf[r] <= v
                h += 1
                r //= spf[r]
        miss = int(rough and ((h % 2 == 1) != (k % 3 == 2)))
        triple = int(h == 3 and k in (1, 3))
        engine.require(miss == prime+triple, "factor partition error")
        yield prime, switched, rough, miss, triple


def window(e):
    """Compute S, E and W over every even target in a complete dyadic window."""
    x = parse(dict(kind="parity_window", e=e))
    rows = [bytearray() for _ in range(5)]
    for values in masks(e):
        for row, v in zip(rows, values):
            row.append(v)
    P, B, A, F, T = (rescue.pack(iter(row)) for row in rows)
    def conv(l, r):
        return rescue.unpack(l*r, x+1)
    S, E, W = conv(P, A), conv(P, F), conv(B, T)
    for n in range(x//2+2, x+1, 2):
        i = n-x//4
        yield n, S[i], E[i], W[i]


def summarize(e):
    low = worst = None
    below = empty = 0
    gaps = []
    for n, s, m, w in window(e):
        low = min(low or (m-w, n), (m-w, n))
        if m <= w:
            gaps.append(n)
        if not s:
            empty += 1
        else:
            if worst is None or m*worst[1] < s*worst[0]:
                worst = (m, s, n)
        below += 10000*m < 1263*s
    return dict(answer=low[0] > 0, lower=low[0], at=low[1], empty=empty,
                below=below, gaps=gaps, least_rate=list(worst) if worst else None)


def solve(t):
    parse(t)
    if t["kind"] == "parity_window":
        return summarize(t["e"])
    c = rescue.Window(t["e"]).replay(t["n"])
    return dict(answer=c.lower() >= t["minimum"], lower=c.lower(), terms=asdict(c))


def verify(t, z):
    try:
        parse(t)
        if t["kind"] == "signed_rescue":
            c = rescue.Certificate(**z["terms"])
            lower = rescue.verify(t["e"], t["n"], c)
            expected = dict(answer=lower >= t["minimum"], lower=lower, terms=asdict(c))
        else:
            expected = summarize(t["e"])
        return engine.canonical(z) == engine.canonical(expected)
    except (KeyError, ValueError, AttributeError, ArithmeticError, TypeError):
        return False


engine.MODULES.update(tail_cover=tail, sieve_margin=sieve_search, parity_budget=parity,
                      digit_transfer=transfer, signed_rescue=sys.modules[__name__],
                      parity_window=sys.modules[__name__])


def checked(t):
    proof = engine.solve(t)
    engine.require(engine.verify(t, proof), "registry verification failed")
    return proof["evidence"]["test"]


def lift(n):
    for k in range(1, 25):
        task = dict(kind="digit_transfer", t=n//2, base=2, depth=k)
        if not transfer.recognizes(task):
            break
        result = checked(task)
        if result["answer"]:
            return dict(task=task, result=result)
    return None


def verify_prefix(finite):
    """Reject any omitted window or missing repair, even at a dyadic boundary."""
    try:
        x = finite["through"]
        engine.require(type(x) is int and 8 <= x <= 2**21 and x & (x-1) == 0, "prefix")
        engine.require(finite["four"] is True and transfer._prime(2), "base")
        windows = finite["windows"]
        engine.require(len(windows) == x.bit_length()-3, "length")
        required = []
        for e, item in enumerate(windows, 3):
            row = item.copy()
            scale = row.pop("e")
            engine.require(type(scale) is int and scale == e and
                           verify(dict(kind="parity_window", e=e), row), "bad interval")
            required.extend(row["gaps"])
        engine.require(len(required) == len(finite["lifts"]), "missing transfer")
        for n, pair in zip(required, finite["lifts"]):
            t, z = pair["task"], pair["result"]
            engine.require(t["t"]*2 == n and z["answer"] is True and transfer.verify(t, z),
                           "bad transfer")
        return finite["covered"] is True
    except (KeyError, TypeError, ValueError, ArithmeticError, AttributeError, IndexError):
        return False


def combine(model, margin):
    """Use the improved unsigned estimates only in these conditional implications."""
    engine.require(parity.verify(parity.task(), model), "wrong parity model")
    engine.require(sieve_search.verify(sieve_search.examples()[0], margin), "wrong weights")
    s = Q(margin["S_lower"])-Q(margin["T_upper"])/2
    d = s-sieve_search.K*Q(margin["J_upper"])
    engine.require(d > Q(".05056") and s > Q(".94287"), "signed margin")
    u = Q(83, 34)
    population = 4*sieve_search.ln(u)[0]-sieve_search.E
    volume = sum(Q(cap)/4 for i, j, cap, _ in model["rows"]
                 if parity.error((i, j), model["signs"]))
    rate = sieve_search.K*volume/population
    engine.require(0 < rate < Q(".09574"), "strengthened budget")
    return dict(conditional=True, switched_floor=str(s), corrected_floor=str(d),
                population=str(population), triple_volume=str(volume), rate=str(rate))


def status(end=19):
    engine.require(type(end) is int and 3 <= end <= 21, "bad endpoint")
    test = parity.task()
    model = checked(test)
    windows = [dict(e=e, **checked(dict(kind="parity_window", e=e))) for e in range(3, end+1)]
    small = transfer._prime(2) and 2+2 == 4
    lifts = [lift(n) for row in windows for n in row["gaps"]]
    margin = checked(sieve_search.examples()[0])
    condition = tail.task(through=2**end)
    universal = engine.probe(dict(kind="all_even_prime_pairs"))
    return dict(universal=universal,
                tail=dict(task=condition, implication=checked(condition), estimate='unproved'), finite=dict(through=2**end, four=small,
                covered=small and all(lifts), windows=windows, lifts=lifts),
                parity=dict(task=test, model=model), margin=margin,
                combined=combine(model, margin),
                remaining="Uniform arithmetic inequality and effective overlap with finite range.")


if __name__ == "__main__":
    if sys.argv[1:2] == ["status"]:
        print(json.dumps(status(*map(int, sys.argv[2:])), indent=2))
    else:
        sys.exit(engine.main())
~~~~~~

### File graphs.py

~~~~~~python
"""Finite-domain elimination with checkable minima and multiplicities.

See Graphs.md for the input format, the work unit, and the catalyst theorem.
"""

from itertools import product
from math import prod


def _require(ok):
    if not ok:
        raise ValueError("Invalid graph or certificate")


def _nat(v):
    return type(v) is int and v >= 0


def _indices(seq, n):
    _require(type(seq) is list and all(_nat(i) and i < n for i in seq))
    _require(len(set(seq)) == len(seq))
    return tuple(seq)


def _parse(p):
    _require(type(p) is dict and p.get("kind") == "graphs")
    task = p.get("task", "csp")
    common = {"kind", "task", "order", "budget"}
    budget = p.get("budget")
    _require("budget" not in p or _nat(budget))
    rules = []
    if task == "catalyst":
        _require(set(p) <= common | {"vertices", "edges", "inverted"})
        n = p["vertices"]
        _require(_nat(n) and budget is not None and budget > 0)
        _require(type(p["edges"]) is list)
        available = set(_indices(p["inverted"], n)) if "inverted" in p else range(n)
        dom = tuple(2 if i in available else 1 for i in range(n))
        for edge in p["edges"]:
            scope = _indices(edge, n)
            _require(scope)
            rules.append((scope, None))
        costs = None
    else:
        _require(task == "csp" and set(p) <= common | {"domains", "constraints", "costs"})
        _require(type(p["domains"]) is list)
        dom = tuple(p["domains"])
        n = len(dom)
        _require(all(_nat(d) and d for d in dom))
        costs = p.get("costs")
        if "costs" in p:
            _require(type(costs) is list and len(costs) == n)
            for d, row in zip(dom, costs):
                _require(type(row) is list and len(row) == d and all(map(_nat, row)))
        _require(type(p["constraints"]) is list)
        for spec in p["constraints"]:
            _require(type(spec) is dict and set(spec) == {"scope", "allowed"})
            scope = _indices(spec["scope"], n)
            _require(type(spec["allowed"]) is list)
            allowed = set()
            for row in spec["allowed"]:
                _require(type(row) is list and len(row) == len(scope))
                _require(all(_nat(a) and a < dom[i] for a, i in zip(row, scope)))
                allowed.add(tuple(row))
            rules.append((scope, allowed))
    given = _indices(p["order"], n) if "order" in p else None
    _require(given is None or len(given) == n)
    return task, dom, costs, rules, budget, given


def _plan(p):
    task, dom, costs, rules, budget, given = _parse(p)
    adj = {i: set() for i in range(len(dom))}
    for scope, _ in rules:
        for i in scope:
            adj[i].update(scope)
            adj[i].discard(i)
    order, borders = [], []
    work = 0
    while adj:
        if given is None:
            v = min(adj, key=lambda i: (dom[i] * prod(dom[j] for j in adj[i]), i))
        else:
            v = given[len(order)]
        border = adj.pop(v)
        order.append(v)
        borders.append(tuple(sorted(border)))
        work += dom[v] * prod(dom[j] for j in border)
        for j in border:
            adj[j].update(border)
            adj[j].difference_update((j, v))
    return task, dom, costs, rules, budget, order, borders, work


def bound(problem):
    """Exact number of bag assignments evaluated before any pruning."""
    try:
        return _plan(problem)[-1]
    except (ValueError, TypeError, KeyError, OverflowError):
        return None


def recognizes(problem):
    return bound(problem) is not None


def _tuples(dom, scope):
    for code in range(prod(dom[i] for i in scope)):
        values = []
        for i in reversed(scope):
            code, digit = divmod(code, dom[i])
            values.append(digit)
        yield tuple(reversed(values))


def solve(problem):
    try:
        task, dom, costs, rules, budget, order, borders, total = _plan(problem)
    except (ValueError, TypeError, KeyError, OverflowError):
        return None
    n = len(dom)
    pos = {v: k for k, v in enumerate(order)}
    original = [[] for _ in range(n + 1)]
    children = [[] for _ in range(n + 1)]
    for scope, allowed in rules:
        original[min((pos[v] for v in scope), default=n)].append((scope, allowed))
    tables, choices = [], []
    spent = 0
    for k, (v, sep) in enumerate(zip(order, borders)):
        table, pick = {}, {}
        for key in _tuples(dom, sep):
            values = dict(zip(sep, key))
            best, count = None, 0
            for a in range(dom[v]):
                spent += 1
                values[v] = a
                cost = a if task == "catalyst" else (costs[v][a] if costs else 0)
                weight = 1
                for scope, allowed in original[k]:
                    t = tuple(values[i] for i in scope)
                    if not (any(t) if allowed is None else t in allowed):
                        weight = 0
                        break
                if not weight:
                    continue
                for j in children[k]:
                    low, num = tables[j][tuple(values[i] for i in borders[j])]
                    if not num:
                        weight = 0
                        break
                    cost += low
                    weight *= num
                if weight and (best is None or cost < best):
                    best, count = cost, weight
                    pick[key] = a
                elif weight and cost == best:
                    count += weight
            table[key] = [best, count]
        tables.append(table)
        choices.append(pick)
        children[min((pos[i] for i in sep), default=n)].append(k)

    low, count = 0, 1
    for k in children[n]:
        c, t = tables[k][()]
        low += c or 0
        count *= t
    if any(() not in allowed for _, allowed in original[n]):
        count = 0
    witness = None
    if count:
        witness = [0] * n
        for k in reversed(range(n)):
            witness[order[k]] = choices[k][tuple(witness[i] for i in borders[k])]
    optimum = None if not count else ((1 << low) if task == "catalyst" else low)
    cert = {"order": order, "tables": [list(t.values()) for t in tables],
            "optimum": optimum, "count": count, "witness": witness}
    if spent != total:
        raise ArithmeticError("Enumeration disagrees with the plan")
    return {"answer": optimum is not None and (budget is None or optimum <= budget),
            "certificate": cert, "work": spent}


def _check(p, result):
    # Scope elimination here uses a list of live relations, independently of
    # the solver's parent links and border construction.
    task, dom, costs, rules, budget, requested = _parse(p)
    n = len(dom)
    _require(type(result) is dict and set(result) == {"answer", "certificate", "work"})
    _require(type(result["answer"]) is bool and _nat(result["work"]))
    cert = result["certificate"]
    _require(type(cert) is dict and set(cert) ==
             {"order", "tables", "optimum", "count", "witness"})
    order = _indices(cert["order"], n)
    _require(len(order) == n and (requested is None or order == requested))
    _require(type(cert["tables"]) is list and len(cert["tables"]) == n)
    live = [(scope, "hard", allowed) for scope, allowed in rules]
    remaining = set(range(n))
    spent = 0
    for v, table in zip(order, cert["tables"]):
        if requested is None:
            around = {i: {i} for i in remaining}
            for scope, _, _ in live:
                for i in scope:
                    around[i].update(scope)
            _require(v == min(remaining, key=lambda i: (prod(dom[j] for j in around[i]), i)))
        remaining.remove(v)
        bucket = [rel for rel in live if v in rel[0]]
        live = [rel for rel in live if v not in rel[0]]
        sep = sorted({i for scope, _, _ in bucket for i in scope if i != v})
        rows = prod(dom[i] for i in sep)
        spent += dom[v] * rows
        _require(spent <= result["work"] and type(table) is list and len(table) == rows)
        for key, pair in zip(product(*(range(dom[i]) for i in sep)), table):
            _require(type(pair) is list and len(pair) == 2)
            target, multiplicity = pair
            _require((target is None or _nat(target)) and _nat(multiplicity))
            # A row has to certify a lower bound on *each* feasible alternative
            # and account exactly for the mass attaining that bound.
            mass = 0
            values = dict(zip(sep, key))
            for a in range(dom[v]):
                values[v] = a
                score = a if task == "catalyst" else (costs[v][a] if costs else 0)
                ways = 1
                for scope, typ, entries in bucket:
                    if typ == "hard":
                        if entries is None:
                            legal = sum(values[i] for i in scope) >= 1
                        else:
                            legal = tuple(values[i] for i in scope) in entries
                        if not legal:
                            ways = 0
                            break
                    else:
                        index = 0
                        for i in scope:
                            index = index * dom[i] + values[i]
                        term, how_many = entries[index]
                        if not how_many:
                            ways = 0
                            break
                        score += term
                        ways *= how_many
                if ways:
                    _require(target is not None and target <= score)
                    if target == score:
                        mass += ways
            _require(mass == multiplicity and (target is None) == (mass == 0))
        live.append((sep, "message", table))

    _require(spent == result["work"] and _nat(cert["count"]))
    value, count = 0, 1
    for scope, typ, entries in live:
        _require(not scope)
        if typ == "hard":
            count *= int(() in entries)
        else:
            val, num = entries[0]
            value += val or 0
            count *= num
    _require(count == cert["count"])
    witness = cert["witness"]
    optimum = cert["optimum"]
    if not count:
        return witness is None and optimum is None and result["answer"] is False
    _require(_nat(optimum) and optimum == ((1 << value) if task == "catalyst" else value))
    _require(type(witness) is list and len(witness) == n)
    _require(all(_nat(a) and a < d for a, d in zip(witness, dom)))
    if task == "catalyst":
        _require(sum(witness) == value)
        _require(all(any(witness[i] for i in edge) for edge in p["edges"]))
    else:
        _require(sum(costs[i][a] if costs else 0 for i, a in enumerate(witness)) == value)
        for rule in p["constraints"]:
            _require([witness[i] for i in rule["scope"]] in rule["allowed"])
    return result["answer"] == (budget is None or optimum <= budget)


def verify(problem, result):
    """Check every local inequality and attainment count, then the witness."""
    try:
        return _check(problem, result)
    except (ValueError, TypeError, KeyError, IndexError, OverflowError):
        return False


def examples():
    star = {"kind": "graphs", "task": "catalyst", "vertices": 5,
            "edges": [[0, i] for i in range(1, 5)], "budget": 2}
    return [
        (star, True),
        ({**star, "inverted": [1, 2, 3, 4]}, False),
        ({**star, "inverted": [1, 2]}, False),
        ({"kind": "graphs", "task": "catalyst", "vertices": 5,
          "edges": [[0, 1, 2], [2, 3, 4]], "budget": 2}, True),
        ({"kind": "graphs", "domains": [2, 3, 2],
          "constraints": [{"scope": [0, 1], "allowed": [[0, 1], [1, 2]]},
                          {"scope": [1, 2], "allowed": [[1, 1], [2, 0]]}],
          "costs": [[0, 2], [0, 0, 0], [1, 0]], "budget": 1}, True),
        ({"kind": "graphs", "domains": [2] * 3,
          "constraints": [{"scope": [i, (i + 1) % 3], "allowed": [[0, 1], [1, 0]]}
                          for i in range(3)]}, False),
    ]
~~~~~~

### File hidden.py

~~~~~~python
"""Price observations over a shared tuple of unbounded integers."""
from functools import lru_cache
import json
import arithmetic
import sequences
import strategies


def need(ok):
    if not ok:
        raise ValueError("invalid hidden observation problem or proof")


def layout(p):
    need(type(p) is dict and set(p)=={"kind","variables","legal","questions","accept","budget"}
         and p["kind"]=="hidden" and type(p["budget"]) is int and p["budget"]>=0)
    need(type(p["variables"]) is list)
    prefix = [["exists", x] for x in p["variables"]]
    need(arithmetic.recognizes(dict(kind="arithmetic",prefix=prefix,formula=True)))
    def convert(x):
        return sequences.compile_formula(x, prefix)
    q, a = p["questions"], p["accept"]
    need(type(q) is dict and len(q)<=12 and type(a) is dict and a
         and all(type(k) is str and k for k in list(q)+list(a)))
    for row in q.values():
        need(type(row) is dict and set(row)=={"cost","test"} and
             (row["cost"] is None or type(row["cost"]) is int and row["cost"]>=0))
    return (prefix, convert(p["legal"]), [convert(q[k]["test"]) for k in sorted(q)],
            [q[k]["cost"] for k in sorted(q)], {k:convert(a[k]) for k in sorted(a)})


def recognizes(p):
    try:
        layout(p)
        return True
    except (TypeError, ValueError, KeyError, IndexError, RecursionError):
        return False


def bounds(p):
    _, _, tests, _, a = layout(p)
    return dict(law="reachable observation fibers", questions=len(tests),
                max_integer_queries=(1+len(a))*2**len(tests))


def reduce_game(p, supplied=None):
    from engine import Profile
    prefix, legal, tests, costs, accept = layout(p)
    game = Profile.from_tests(sorted(p["questions"]), costs, accept)
    log = []
    if supplied is not None:
        need(type(supplied) is list)
    def exists(f):
        ask = dict(kind="arithmetic",prefix=prefix,formula=f)
        ev = arithmetic.solve(ask) if supplied is None else supplied[len(log)]
        need(arithmetic.verify(ask, ev))
        log.append(ev)
        return ev["answer"]
    for w in range(1<<game.n):
        parts = [f if w>>i & 1 else ["not",f] for i,f in enumerate(tests)]
        cell = ["and", legal, *parts]
        if not exists(cell):
            continue
        game.worlds |= 1<<w
        for i in range(game.n):
            if w>>i & 1:
                game.bits[i] |= 1<<w
        for a, f in accept.items():
            if not exists(["and",cell,["not",f]]):
                game.ok[a] |= 1<<w
    need(supplied is None or len(log)==len(supplied))
    return game, log


def solve(p):
    if not recognizes(p):
        return None
    game, log = reduce_game(p)
    conflict = game.cell_failure(game.available)
    out = dict(answer=False, certificate=log, reachable=game.worlds.bit_count())
    if conflict is not None:
        out.update(conflict=conflict, additions=game.minimal_extensions())
    else:
        price, tree = game.optimize()
        out.update(answer=price<=p["budget"], price=price, tree=tree)
    return out


def verify(p, result):
    try:
        need(type(result) is dict and type(result["answer"]) is bool)
        need(type(result["certificate"]) is list)
        g, _ = reduce_game(p, result["certificate"])
        fields = {"answer","certificate","reachable"}
        need(type(result["reachable"]) is int and result["reachable"]==g.worlds.bit_count())
        if "tree" not in result:
            need(set(result)==fields|{"conflict","additions"} and not result["answer"])
            block = g.cell_failure(g.available)
            need(block is not None and json.dumps(block,sort_keys=True)==
                 json.dumps(result["conflict"],sort_keys=True))
            return result["additions"]==g.minimal_extensions()
        need(set(result)==fields|{"tree","price"} and type(result["price"]) is int)
        price = g.check_plan(result["tree"],g.worlds)
        need(price==result["price"] and result["answer"]==(price<=p["budget"]))
        @lru_cache(None)
        def loses(s,b):
            if b<0:
                return True
            if g.common(s) is not None:
                return False
            for i in g.available:
                t = s & g.bits[i]
                f = s ^ t
                if f and t and not loses(f,b-g.costs[i]) and not loses(t,b-g.costs[i]):
                    return False
            return True
        return loses(g.worlds,price-1)
    except (ValueError, KeyError, IndexError, TypeError, RecursionError, ArithmeticError):
        return False


def play(tree, read):
    while "ask" in tree:
        bit = read(tree["ask"])
        need(type(bit) is bool)
        tree = tree["true" if bit else "false"]
    return tree["return"]


def compile_strategy(p):
    """Allow the same nonlinear tests in the original finite response games."""
    prefix = [["exists", x] for x in p["variables"]]
    def convert(x):
        return sequences.compile_formula(x, prefix)
    q = dict(p,legal=convert(p["legal"]),signals=list(map(convert,p["signals"])),
             rules=[dict(r,payoffs=list(map(convert,r["payoffs"]))) for r in p["rules"]])
    need(strategies.recognizes(q))
    return q


def examples():
    bit = ["sign",[0,{"n":1}],[[-1,[1]]],[1]]
    p = dict(kind="hidden",variables=["n"],legal=[">=",{"n":1},0],
             questions={"even":dict(test=bit,cost=2)},
             accept={"left":bit,"right":["not",bit]},budget=2)
    return [(p,True),(dict(p,budget=1),False)]
~~~~~~

### File jets.py

~~~~~~python
"""Exact prices for zero testing via batches of initial Hasse jets."""

from collections import deque
from functools import lru_cache
from math import prod


def _nat(n):
    return type(n) is int and n >= 0


def recognizes(p):
    if type(p) is not dict or p.get("kind") != "jets":
        return False
    if set(p) - {"kind", "degree", "batches", "budget", "errors"}:
        return False
    q, e = p.get("batches"), p.get("errors", 0)
    if (not _nat(p.get("degree")) or type(q) is not list or not _nat(e)
            or ("budget" in p and not _nat(p["budget"])) or (e and len(q) > 11)):
        return False
    width = None
    for row in q:
        if (type(row) is not dict or set(row) != {"depths", "cost"}
                or not _nat(row["cost"]) or type(row["depths"]) is not list
                or not all(map(_nat, row["depths"]))):
            return False
        if width is None:
            width = len(row["depths"])
        if len(row["depths"]) != width:
            return False
    return True


def bounds(p):
    if not recognizes(p):
        raise ValueError("invalid jet problem")
    q = p["batches"]
    columns = list(zip(*(r["depths"] for r in q)))
    states = prod(len(set(col) | {0}) for col in columns)
    return {"law": "Hasse jet coverage", "sites": len(columns), "batches": len(q),
            "degree": p["degree"], "errors": p.get("errors", 0),
            "profile_bound": min(states, 1 << len(q)),
            "noisy_transcript_bound": 3**len(q) if p.get("errors", 0) else 0}


def _join(x, y):
    return tuple(map(max, x, y))


def _profiles(q, d):
    # Keep the cheapest realizing subset for each overlap profile.
    zero = (0,) * (len(q[0]["depths"]) if q else 0)
    table = {zero: (0, ())}
    best = None
    for i, row in enumerate(q):
        for x, (cost, path) in tuple(table.items()):
            y = _join(x, row["depths"])
            pair = (cost + row["cost"], path + (i,))
            if sum(y) > d:
                choice = pair + (y,)
                if best is None or choice < best:
                    best = choice
            elif y not in table or pair < table[y]:
                table[y] = pair
    return table, best


def _no_mask(x, q):
    return sum(1 << j for j, row in enumerate(q) if _join(x, row["depths"]) != x)


def _indices(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]


def _robust(q, e, table):
    n = len(q)
    full = (1 << n) - 1
    masks = {_no_mask(x, q): x for x in table}
    gap = min(masks, key=lambda mask: (mask.bit_count(), mask))
    if gap.bit_count() <= 2*e:
        return None, {"nonzero_orders": list(masks[gap]),
                      "common_no_indices": _indices(gap)[:e]}

    # Distance to the set of truthful nonzero response words.
    queue = deque(masks)
    distances = [n + 1] * (1 << n)
    for word in masks:
        distances[word] = 0
    while queue:
        x = queue.popleft()
        for i in range(n):
            y = x ^ (1 << i)
            if distances[y] > distances[x] + 1:
                distances[y] = distances[x] + 1
                queue.append(y)

    @lru_cache(None)
    def distance(free, no):
        if not free:
            return distances[no]
        bit = free & -free
        return min(distance(free ^ bit, no), distance(free ^ bit, no | bit))

    @lru_cache(None)
    def opt(free, no):
        if no.bit_count() > e:
            return 0, False
        if distance(free, no) > e:
            return 0, True
        # The separation test excludes ambiguous complete transcripts.
        def step(i):
            bit = 1 << i
            return (q[i]["cost"] + max(opt(free ^ bit, no)[0],
                                       opt(free ^ bit, no | bit)[0]), i)
        return min(map(step, _indices(free)))

    def tree(free, no):
        _, i = opt(free, no)
        if type(i) is bool:
            return i
        bit = 1 << i
        return {"ask": i, "yes": tree(free ^ bit, no), "no": tree(free ^ bit, no | bit)}

    price, strategy = opt(full, 0)[0], tree(full, 0)
    opt.cache_clear()
    distance.cache_clear()
    return price, {"tree": strategy, "separation": gap.bit_count()}


def solve(p):
    """Decide existence of an observation plan within the optional inner budget."""
    if not recognizes(p):
        return None
    q, d, e = p["batches"], p["degree"], p.get("errors", 0)
    table, best = _profiles(q, d)
    if e:
        price, certificate = _robust(q, e, table)
    elif best is not None:
        price, path, profile = best
        certificate = {"scan": list(path), "depths": list(profile)}
    else:
        price = None
        profile = max(table, key=sum)
        certificate = {"nonzero_orders": list(profile), "common_no_indices": []}
    return {"answer": price is not None and ("budget" not in p or price <= p["budget"]),
            "minimum_worst_cost": price, "certificate": certificate}


def _equal(x, y):
    if type(x) is not type(y):
        return False
    if type(y) is dict:
        return x.keys() == y.keys() and all(_equal(x[k], v) for k, v in y.items())
    if type(y) is list:
        return len(x) == len(y) and all(map(_equal, x, y))
    return x == y


def verify(p, result):
    """Replay the optimum and compare typed JSON, including the plan or conflict."""
    return recognizes(p) and _equal(result, solve(p))


def examples():
    p = dict(kind="jets",degree=2,batches=[dict(cost=2,depths=[2,1])])
    return [(p,True),(dict(p,errors=1),False)]
~~~~~~

### File menus.py

~~~~~~python
"""Audit a fixed linear integer rule for selecting first summands."""
from math import lcm
import operator
import arithmetic
from propagation import need

OPS = {"=":operator.eq, "!=":operator.ne, "<":operator.lt, ">":operator.gt,
       "<=":operator.le, ">=":operator.ge}


def prepare(task):
    need(set(task)=={"kind","rule","offset"} and task["kind"]=="menu_growth")
    r = task["offset"]
    need(type(r) is int and r >= 0 and r%2 == 0)
    _,code = arithmetic._parse({"kind":"arithmetic","prefix":[["exists","n"],["exists","p"]],
                                "formula":task["rule"]})
    period = lcm(*(m for op,a,b,m in (z for z in code if len(z)==4) if m))
    L = 2*period*lcm(*(abs(a[1]) for op,a,b,m in (z for z in code if len(z)==4) if a[1]))
    return code,period,L,r


def matches(code,n,p):
    stack = []
    for z in code:
        op = z[0]
        if op=="constant":
            stack.append(z[1])
        elif op=="not":
            stack.append(not stack.pop())
        elif op in ("and","or"):
            parts = [stack.pop() for _ in range(z[1])]
            stack.append((all if op=="and" else any)(parts))
        else:
            _,(a,b),c,m = z
            v = a*n+b*p
            stack.append(((v-c)%m==0) == (op=="mod") if m else OPS[op](v,c))
    return stack[0]


def analyze(task):
    code,M,L,r = prepare(task)
    cuts = {(0,2),(L,r-1)}
    T = 4
    for z in code:
        if len(z)!=4 or z[-1]:
            continue
        _,(a,b),c,_ = z
        if b:
            h,k = -a*L//b,(c-a*r)//b
            cuts.update(((h,k),(h,k+1)))
        elif a:
            T = max(T,abs(c-a*r)+1)
    cuts = sorted(cuts)
    cuts = cuts[cuts.index((0,2)):cuts.index((L,r-1))+1]
    # Include discarded boundaries when computing the stable ordering.
    all_offsets = [abs(r-1),2]+[abs((c-a*r)//b)+1 for _,(a,b),c,m in
                               (z for z in code if len(z)==4) if b and not m]
    T = max(T,2*max(all_offsets)+M+1)
    forms = []
    for (a,b),(c,d) in zip(cuts,cuts[1:]):
        lo,hi = a*T+b,c*T+d
        for delta in range(min(M,hi-lo)):
            if not matches(code,L*T+r,lo+delta):
                continue
            if c>a:
                return {"answer":True,"ray":[L,r],"start":T,"period":M,
                        "first":[a,b+delta],"stop":[c,d]}
            forms.extend([a,k] for k in range(b+delta,d,M))
    # For every form pick the growing summand and its divisor at t=T.
    divisors = [(a*T+b if a else L*T+r-b) for a,b in forms]
    need(all(d>=2 for d in divisors))
    step = lcm(*divisors)
    return {"answer":False,"ray":[L,r],"start":T,"forms":forms,
            "divisors":divisors,"missed_progression":[L*(T+step)+r,L*step]}
~~~~~~

### File parity.py

~~~~~~python
"""Minimax parity predictions on rough factor counts. Exact rational arithmetic."""
from fractions import Fraction as Q
from itertools import product
from math import factorial as fac, lcm
import json
import re


def check(ok):
    if not ok:
        raise ValueError("invalid parity task or witness")


def parse(t):
    check(type(t) is dict and set(t) == {"kind", "a", "b", "period", "threshold"})
    check(t["kind"] == "parity_budget")
    for name in ("a", "b", "threshold"):
        check(type(t[name]) is str and len(t[name]) <= (1024 if name == "threshold" else 32) and
              re.fullmatch(r"(?:\d+/\d+|\d*\.\d+|\d+)", t[name]))
    a, b, target = map(Q, (t["a"], t["b"], t["threshold"]))
    d = t["period"]
    check(Q(1, 8) <= a <= Q(1, 5) and Q(1, 3) <= b < Q(1, 2))
    check(type(d) is int and 1 <= d <= 8 and 0 <= target <= 1)
    return a, b, d, target


def recognizes(t):
    try:
        parse(t)
        return True
    except (ValueError, ArithmeticError, TypeError, KeyError):
        return False


def bounds(t):
    return dict(law="composite mass relaxation", predictors=2**(parse(t)[2]-1))


def triangle(x, y, z, step, mesh=32):
    """Upper integral over t=(x,y,z)+step*u, u on the unit simplex."""
    scale = lcm(x.denominator, y.denominator, z.denominator, step.denominator)*mesh
    A, B, C, D = (int(v*scale) for v in (x, y, z, step/mesh))
    check(min(A, B, C) + min(0, D*mesh) > 0)
    unit = 10**12
    num = unit*scale**3
    total = 0
    for i in range(mesh+1):
        for j in range(mesh-i+1):
            k = mesh-i-j
            # A corner belongs to one triangle, an edge point to three,
            # and an interior vertex to six.
            mult = (6, 3, 1)[(i == 0)+(j == 0)+(k == 0)]
            den = (A+D*i)*(B+D*j)*(C+D*k)
            total += mult*((num+den-1)//den)
    return step**2*total/(6*unit*mesh**2)


def cells(a, b):
    # Sifting level one half, using a strict rational underestimate of 4 log(s-1).
    y = 1-4*a
    floor = 8*sum(y**h/h for h in range(1, 64, 2))
    caps = {}
    for k, j in product(range(8), range(3)):
        r = k+j
        width = 1-k*a-j*b
        if r < 2 or width <= 0 or (j == 0 and k*b < 1):
            continue
        lower = a**k*b**(j-1)*(b+width) if j else a**(k-1)*(a+width)
        if not j:
            width = min(width, k*b-1)
            lower = max(lower, b**(k-1)*(1-(k-1)*b))
        caps[k, j] = 4*width**(r-1)/(fac(r-1)*fac(k)*fac(j)*lower)
    if (1, 2) in caps:
        caps[1, 2] = min(caps[1, 2], 2*triangle(a, b, b, 1-a-2*b))
    if (3, 0) in caps:
        caps[3, 0] = min(caps[3, 0], Q(2, 3)*triangle(b, b, b, 1-3*b))
    return floor, caps


def error(c, signs):
    k, j = c
    return (-1)**(k+j) != signs[k % len(signs)]


def solve(t):
    a, b, d, threshold = parse(t)
    floor, caps = cells(a, b)
    # Independently choose the cheaper prediction on every free residue.
    signs = [1]
    for i in range(1, d):
        bias = sum(v*(-1)**(k+j) for (k, j), v in caps.items() if k % d == i)
        signs.append(1 if bias >= 0 else -1)
    check(sum(caps.values()) >= floor)
    left = floor
    rows = []
    for c in sorted(caps, key=lambda c: (not error(c, signs), c)):
        mass = min(left, caps[c])
        left -= mass
        rows.append([*c, str(caps[c]), str(mass)])
    total = sum((v for c, v in caps.items() if error(c, signs)), Q(0))
    ratio = min(Q(1), total/floor)
    return dict(answer=ratio < threshold, floor=str(floor), signs=signs,
                worst=str(ratio), rows=rows, exact_detector=(total == 0 and
                not any(error(c, signs) for c in caps)))


def verify(t, z):
    """Check achievability by primal masses and optimality by exhaustive search."""
    try:
        a, b, d, threshold = parse(t)
        floor, caps = cells(a, b)
        signs = z["signs"]
        check(type(signs) is list and len(signs) == d and signs[0] == 1 and
              all(type(x) is int and abs(x) == 1 for x in signs))
        masses = {}
        for k, j, cap, m in z["rows"]:
            check(type(k) is int and type(j) is int and (k, j) not in masses)
            check(str(caps[k, j]) == cap and type(m) is str and 0 <= Q(m) <= caps[k, j])
            masses[k, j] = Q(m)
        check(masses.keys() == caps.keys() and sum(masses.values()) == floor)
        def cost(values, f):
            return sum((v for c, v in values.items() if error(c, f)), Q(0))
        opt = min(cost(caps, (1,)+tail) for tail in product((1, -1), repeat=d-1))
        check(cost(caps, signs) == opt and cost(masses, signs) == min(floor, opt))
        check(str(floor) == z["floor"] and str(min(Q(1), opt/floor)) == z["worst"])
        check(z["answer"] is (min(floor, opt) < threshold*floor))
        check(z["exact_detector"] is (not any(error(c, signs) for c in caps)))
        return set(z) == {"answer", "floor", "signs", "worst", "rows", "exact_detector"}
    except (TypeError, ArithmeticError, ValueError, KeyError, IndexError, AttributeError):
        return False


def task(a=".17", b=".382", period=3, threshold=".1263"):
    return dict(kind="parity_budget", a=a, b=b, period=period, threshold=threshold)


if __name__ == "__main__":
    print(json.dumps(solve(task()), indent=2))
~~~~~~

### File polynomial.py

~~~~~~python
"""Primitive diagonal equations over prime polynomial rings."""
from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd, isqrt, prod
import json


ONE = (1,)


def _trim(a):
    while a and not a[-1]:
        a.pop()
    return tuple(a)


def _plus(a, b, p, sign=1):
    c = list(a) + [0] * max(0, len(b) - len(a))
    for j, x in enumerate(b):
        c[j] = (c[j] + sign*x) % p
    return _trim(c)


def _times(a, b, p):
    if not a or not b:
        return ()
    c = [0] * (len(a) + len(b) - 1)
    for j, x in enumerate(a):
        if x:
            for k, y in enumerate(b):
                c[j+k] = (c[j+k] + x*y) % p
    return _trim(c)


def _power(a, n, p):
    b = ONE
    while n:
        if n & 1:
            b = _times(b, a, p)
        n //= 2
        if n:
            a = _times(a, a, p)
    return b


def _divide(a, b, p):
    r = list(a)
    q = [0] * max(0, len(a)-len(b)+1)
    inv = pow(b[-1], -1, p)
    while len(r) >= len(b):
        j = len(r) - len(b)
        q[j] = t = r[-1]*inv % p
        for k, x in enumerate(b):
            r[j+k] = (r[j+k] - t*x) % p
        while r and not r[-1]:
            r.pop()
    return tuple(q), tuple(r)


def _monic(a, p):
    return _times(a, (pow(a[-1], -1, p),), p)


def _gcd(a, b, p):
    while b:
        a, b = b, _divide(a, b, p)[1]
    return _monic(a, p)


def _jet(a, j, p):
    return _trim([comb(k, j)*a[k] % p for k in range(j, len(a))])


def _layers(f, p):
    """Disjoint squarefree blocks, each tagged by its multiplicity."""
    f, scale = _monic(f, p), 1
    while f != ONE:
        g = _gcd(f, _jet(f, 1, p), p)
        w = _divide(f, g, p)[0]
        i = 1
        while w != ONE:
            v = _gcd(w, g, p)
            block = _divide(w, v, p)[0]
            if block != ONE:
                yield block, scale*i
            w, g = v, _divide(g, v, p)[0]
            i += 1
        f, scale = g[::p], scale*p


def _next(state, p):
    out = []
    for n, unit, layers in state:
        d = gcd(n, p)
        after = []
        for u, e in layers:
            if e % d:
                return None
            j = 0 if d == p else -e*pow(n, -1, p) % p
            after.append((u, (e+n*j)//p))
        out.append((n//d, unit, tuple(after)))
    return tuple(out)


def _parse(a):
    def need(b):
        if not b:
            raise ValueError("unsupported polynomial equation")
    need(type(a) is dict and set(a) <= {"kind", "p", "coeff", "exp",
                                        "ask", "zeros", "residue"})
    need(a.get("kind") == "polynomial")
    p, cs, ns = a.get("p"), a.get("coeff"), a.get("exp")
    need(type(p) is int and p >= 2 and all(p % j for j in range(2, isqrt(p)+1)))
    need(type(cs) is list and type(ns) is list and len(cs) == len(ns) >= 3)
    need(all(type(c) is list and c and c[-1] and
             all(type(x) is int and 0 <= x < p for x in c) for c in cs))
    need(all(type(n) is int and n > 0 for n in ns))
    need(a.get("ask", "exists") in ("exists", "infinite"))
    z = a.get("zeros", 0)
    need(type(z) is int and 0 <= z <= len(cs)-3)
    r = a.get("residue", [0, 1])
    need(type(r) is list and len(r) == 2 and all(type(x) is int for x in r)
         and 0 <= r[0] < r[1])
    slope = Fraction(0)
    for n in ns:
        while n % p == 0:
            n //= p
        slope += Fraction(len(ns)-2, n)
    need(slope < 1)
    return p, cs, ns, z, r


def recognizes(a):
    try:
        _parse(a)
        return True
    except (TypeError, ValueError):
        return False


def _cut(state):
    w = len(state)-2
    c = [sum((len(u)-1)*e for u, e in layers) for _, _, layers in state]
    r = sum((len(u)-1)*min(w, e) for _, _, layers in state for u, e in layers)
    slope = sum(Fraction(w, n) for n, _, _ in state)
    offset = sum(Fraction(w*x, row[0]) for x, row in zip(c, state))
    d = (r - w*(w+1)//2 - offset) // (1-slope)
    return d, [(d-x)//row[0] for x, row in zip(c, state)]


def _depth(h, period, residue):
    a, b = residue
    if not period:
        return [h, 0] if h % b == a else None
    g = gcd(period, b)
    if (a-h) % g:
        return None
    k = (a-h)//g * pow(period//g, -1, b//g) % (b//g)
    return [h + period*k, period*(b//g)]


def _states(a):
    p, cs, ns, z, residue = _parse(a)
    initial = [(n, c[-1], tuple(_layers(tuple(c), p))) for c, n in zip(cs, ns)]
    for m in range(len(cs)-z, len(cs)+1):
        for support in combinations(range(len(cs)), m):
            row = tuple(initial[i] for i in support)
            seen = {}
            while row is not None and row not in seen:
                seen[row] = len(seen)
                row = _next(row, p)
            first = seen.get(row, len(seen))
            for state, h in seen.items():
                period = 0 if h < first else len(seen)-first
                depths = _depth(h, period, residue)
                if depths is not None:
                    d, caps = _cut(state)
                    yield state, dict(support=list(support), depths=depths,
                                      degree_bound=d, variable_bounds=caps)


def bounds(a):
    p = _parse(a)[0]
    cases = 0
    estimates = 0
    for _, row in _states(a):
        cases += 1
        estimates += prod(p**(max(-1, b)+1)-1 for b in row["variable_bounds"])
    return dict(law="Frobenius descent and Hasse determinants",
                depth_classes=cases, seed_box_bound=hex(estimates))


def _minor(terms, p):
    """Alternating expansion indexed by the set of used columns."""
    n = len(terms)-1
    sums = {0: ONE}
    for j in range(n):
        nxt = {}
        jets = [_jet(a, j, p) for a in terms[:-1]]
        for mask, v in sums.items():
            for k, jet in enumerate(jets):
                if mask >> k & 1:
                    continue
                dest = mask | (1 << k)
                sign = (-1)**((mask >> k).bit_count())
                nxt[dest] = _plus(nxt.get(dest, ()), _times(v, jet, p), p, sign)
        sums = nxt
    return sums[(1 << n)-1]


def _terms(row, b, p):
    n, unit, layers = row
    c = (unit,)
    for f, e in layers:
        c = _times(c, _power(f, e, p), p)
    out = {}
    for low in product(range(p), repeat=b+1):
        y = _trim(list(low))
        if y:
            term = _times(c, _power(y, n, p), p)
            out.setdefault(term, y)
    return out


def _partials(tables, p):
    for terms in product(*tables):
        total = ()
        for f in terms:
            total = _plus(total, f, p)
        yield total, terms


def _join(tables, p):
    split = len(tables)//2
    index = {}
    for total, left in _partials(tables[:split], p):
        index.setdefault(total, []).append(left)
    for total, right in _partials(tables[split:], p):
        for left in index.get(_plus((), total, p, -1), ()):
            yield left + right


def _count(state, caps, p):
    if min(caps) < 0:
        return 0, None
    tables = [_terms(row, b, p) for row, b in zip(state, caps)]
    found, sample = 0, None
    for terms in _join(tables, p):
        g = terms[0]
        for f in terms[1:]:
            g = _gcd(g, f, p)
        if g == ONE and _minor(terms, p):
            found += 1
            if sample is None:
                sample = [list(f) for f in terms]
    return found * prod(gcd(n, p-1) for n, _, _ in state), sample


def solve(a):
    if not recognizes(a):
        return None
    p = a["p"]
    trace, finite, infinite = [], 0, False
    for state, record in _states(a):
        count, sample = _count(state, record["variable_bounds"], p)
        record.update(count_per_depth=hex(count), reduced_terms=sample)
        if record["depths"][1]:
            infinite |= count > 0
        else:
            finite += count
        trace.append(record)
    yes = infinite if a.get("ask") == "infinite" else infinite or finite > 0
    return dict(answer=yes, total="infinite" if infinite else hex(finite),
                certificate=trace)


def verify(a, result):
    """Full deterministic replay, including negative and infinite claims."""
    if not recognizes(a) or type(result) is not dict:
        return False
    def canonical(data):
        return json.dumps(data, sort_keys=True, allow_nan=False, separators=(",", ":"))
    try:
        return canonical(result) == canonical(solve(a))
    except (ValueError, TypeError, RecursionError):
        return False


def examples():
    p = dict(kind="polynomial",p=2,coeff=[[1],[0,1],[1,1]],exp=[5]*3,ask="infinite")
    return [(p,True),(dict(p,exp=[10]*3),False)]
~~~~~~

### File propagation.py

~~~~~~python
"""Exact implication, priced repairs and branching certificates."""
from fractions import Fraction as Q
from itertools import product


def need(ok):
    if not ok:
        raise ValueError("invalid observation, schema or certificate")


def q(x):
    need(type(x) in (int,str))
    return Q(x)


def dot(a,b):
    return sum((x*y for x,y in zip(a,b)), Q(0))


def satisfies(row,x):
    a,b,strict = row
    v = dot(a,x)
    return v < b if strict else v <= b


def decide(rows,n):
    m = len(rows)
    live = [(a,b,s,tuple(Q(i == j) for j in range(m)))
            for i,(a,b,s) in enumerate(rows)]
    stack,cols = [],set(range(n))
    while True:
        keep = {}
        for a,b,s,d in live:
            scale = next((abs(x) for x in a if x), None)
            if scale is None:
                if b < 0 or (b == 0 and s):
                    return {"dual":list(map(str,d))}
                continue
            key = tuple(x/scale for x in a)
            score = (b/scale, not s)
            if key not in keep or score < keep[key][0]:
                keep[key] = (score,(a,b,s,d))
        live = [v[1] for v in keep.values()]
        if not live:
            break
        def cost(j):
            return (sum(a[j]>0 for a,*_ in live)*sum(a[j]<0 for a,*_ in live),j)
        k = min(cols,key=cost)
        cols.remove(k)
        pos = [r for r in live if r[0][k]>0]
        neg = [r for r in live if r[0][k]<0]
        stack.append((k,pos,neg))
        live = [r for r in live if r[0][k]==0]
        for a,b,s,d in pos:
            for h,j,t,e in neg:
                u,v = -h[k],a[k]
                live.append((tuple(u*x+v*y for x,y in zip(a,h)),u*b+v*j,s or t,
                             tuple(u*x+v*y for x,y in zip(d,e))))
    x = [Q(0)]*n
    for k,pos,neg in reversed(stack):
        def bound(r):
            return (r[1]-dot(r[0],x))/r[0][k]
        lo = max(map(bound,neg),default=None)
        hi = min(map(bound,pos),default=None)
        if lo is None:
            x[k] = Q(0) if hi is None else hi-1
        else:
            x[k] = lo+1 if hi is None else (lo+hi)/2
    need(all(satisfies(r,x) for r in rows))
    return {"point":list(map(str,x))}


def replay(rows,n,cert):
    """Arithmetic replay, no elimination or search."""
    need(type(cert) is dict)
    if set(cert) == {"point"}:
        need(type(cert["point"]) is list)
        x = list(map(q,cert["point"]))
        need(len(x)==n and all(satisfies(r,x) for r in rows))
        return True
    need(set(cert)=={"dual"} and type(cert["dual"]) is list)
    d = list(map(q,cert["dual"]))
    need(len(d)==len(rows) and all(v>=0 for v in d) and any(d))
    for j in range(n):
        need(dot(d,[a[j] for a,b,s in rows])==0)
    b = dot(d,[b for a,b,s in rows])
    need(b<0 or (b==0 and any(v and r[2] for v,r in zip(d,rows))))
    return False


def row(item,names,goal=False):
    need(type(item) is list and len(item)==3)
    a,op,b = item
    need(type(a) is dict and a.keys()<=set(names))
    need(op in ((">",">=") if goal else ("<","<=")))
    return tuple(q(a.get(i,0)) for i in names),q(b),op in ("<",">=")


def parse(t):
    need(type(t) is dict)
    if t["kind"]=="affine_cover":
        need(set(t)=={"kind","variables","given","goals"})
        names = t["variables"]
        need(type(names) is list and all(type(i) is str and i for i in names))
        need(len(set(names))==len(names))
        need(type(t["given"]) is list and type(t["goals"]) is list and t["goals"])
        data = [row(z,names) for z in t["given"]]
        return len(names),data,[row(z,names,True) for z in t["goals"]]
    need(t["kind"]=="failure_tree" and set(t)=={"kind","base","rho","actions"})
    actions,base,rho = t["actions"],t["base"],q(t["rho"])
    need(type(actions) is list and actions and type(base) is int and base>=2 and rho>=1)
    n = len(actions)
    rows = []
    for i,choices in enumerate(actions):
        need(type(choices) is list)
        for kids in choices:
            need(type(kids) is list and len(kids)<=base)
            need(all(type(j) is int and 0<=j<n for j in kids))
            rows.append((tuple(rho*(i==j)-kids.count(j) for j in range(n)),Q(0),True))
    rows.extend((tuple(-Q(i==j) for j in range(n)),Q(0),True) for i in range(n))
    return n,[],rows


def recognizes(t):
    try:
        parse(t)
        return True
    except (KeyError,ValueError,TypeError,ArithmeticError):
        return False


def bounds(t):
    n,a,b = parse(t)
    return {"law":t["kind"],"coordinates":n,"rows":len(a)+len(b)}


def solve(t):
    n,a,b = parse(t)
    proof = decide(a+b,n)
    ans = ("point" in proof)==(t["kind"]=="failure_tree")
    result = {"answer":ans,"certificate":proof}
    if a:
        result["premises"] = decide(a,n)
    return result


def verify(t,result):
    try:
        n,a,b = parse(t)
        need(type(result) is dict and set(result)==(
            {"answer","certificate","premises"} if a else {"answer","certificate"}))
        if a:
            replay(a,n,result["premises"])
        exists = replay(a+b,n,result["certificate"])
        return result["answer"] is (exists==(t["kind"]=="failure_tree"))
    except (KeyError,ValueError,TypeError,ArithmeticError,IndexError):
        return False


def frontier(t,offers):
    """Cheapest consistent hypotheses implying some goal. Prices are user input."""
    import graphs
    n,a,b = parse(t)
    need(t["kind"]=="affine_cover" and type(offers) is list)
    rows,prices = [],[]
    for item in offers:
        need(type(item) is list and len(item)==2)
        price,extra = item
        need(type(price) is int and price>0 and type(extra) is list and extra)
        rows.append([row(r,t["variables"]) for r in extra])
        prices.append([0,price])
    cuts,witnesses = [],[]
    while True:
        task = {"kind":"graphs","domains":[2]*len(offers),"costs":prices,
                "constraints":cuts}
        result = graphs.solve(task)
        need(graphs.verify(task,result))
        if not result["answer"]:
            return {"outcome":"no consistent repair","excluded":witnesses,
                    "graph":task,"proof":result}
        selected = result["certificate"]["witness"]
        ids = [i for i,v in enumerate(selected) if v]
        extra = [r for i in ids for r in rows[i]]
        data = decide(a+extra,n)
        if "dual" in data:
            scope,banned = ids,1
            witnesses.append({"inconsistent":ids,"proof":data})
        else:
            trial = decide(a+extra+b,n)
            if "dual" in trial:
                return {"outcome":"conditional","selected":ids,"excluded":witnesses,
                        "graph":task,"proof":result,"premises":data,"conclusion":trial}
            x = list(map(q,trial["point"]))
            scope = [i for i,group in enumerate(rows) if not all(satisfies(r,x) for r in group)]
            banned = 0
            witnesses.append({"adversary":trial["point"]})
        cuts.append({"scope":scope,"allowed":[list(z) for z in product((0,1),repeat=len(scope))
                                             if any(v!=banned for v in z)]})


def compile_tree(base,rho,states):
    """One local polyhedron per state and one goal per digit. Bad means goal fails."""
    need(type(base) is int and base>=2 and type(states) is list and states)
    actions,proofs = [],[]
    for item in states:
        need(set(item)=={"variables","given","children"})
        kids = item["children"]
        need(type(kids) is list and len(kids)==base)
        need(all(type(z) is list and len(z)==2 and type(z[0]) is int and
                 0<=z[0]<len(states) for z in kids))
        t = dict(kind="affine_cover",variables=item["variables"],given=item["given"],
                 goals=[z[1] for z in kids])
        n,a,b = parse(t)
        state,records = [],[]
        for mask in product((0,1),repeat=base):
            rows = a+[r if bad else (tuple(-v for v in r[0]),-r[1],not r[2])
                      for r,bad in zip(b,mask)]
            p = decide(rows,n)
            if replay(rows,n,p):
                state.append([z[0] for z,bad in zip(kids,mask) if bad])
            records.append(p)
        actions.append(state)
        proofs.append(records)
    task = dict(kind="failure_tree",base=base,rho=rho,actions=actions)
    return task,proofs


def verify_frontier(t,offers,out):
    """Replay each learned exclusion, the final graph optimum and the selected implication."""
    import graphs,engine
    try:
        n,a,b = parse(t)
        need(t["kind"]=="affine_cover" and type(offers) is list)
        groups,prices = [],[]
        for price,extra in offers:
            need(type(price) is int and price>0 and type(extra) is list and extra)
            groups.append([row(z,t["variables"]) for z in extra])
            prices.append([0,price])
        constraints = []
        for w in out["excluded"]:
            if "adversary" in w:
                need(replay(a+b,n,{"point":w["adversary"]}))
                x = list(map(q,w["adversary"]))
                scope = [i for i,g in enumerate(groups) if any(not satisfies(r,x) for r in g)]
                reject = 0
            else:
                scope = w["inconsistent"]
                need(all(type(i) is int and 0<=i<len(groups) for i in scope))
                need(not replay(a+[r for i in scope for r in groups[i]],n,w["proof"]))
                reject = 1
            constraints.append(dict(scope=scope,allowed=[list(u) for u in
                product((0,1),repeat=len(scope)) if u!=(reject,)*len(scope)]))
        task = dict(kind="graphs",domains=[2]*len(groups),costs=prices,constraints=constraints)
        need(engine.canonical(task)==engine.canonical(out["graph"]))
        z = out["proof"]
        need(graphs.verify(task,z))
        if not z["answer"]:
            return out["outcome"]=="no consistent repair" and "selected" not in out
        ids = [i for i,on in enumerate(z["certificate"]["witness"]) if on]
        need(engine.canonical(ids)==engine.canonical(out["selected"]))
        data = a+[r for i in ids for r in groups[i]]
        return (out["outcome"]=="conditional" and replay(data,n,out["premises"])
                and not replay(data+b,n,out["conclusion"]))
    except (ValueError,TypeError,KeyError,IndexError,ArithmeticError,AttributeError):
        return False
~~~~~~

### File rational.py

~~~~~~python
"""Rational unit equations and single-base power sums. See Rational.md."""
from math import gcd
import arithmetic


def _require(ok):
    if not ok:
        raise ValueError("invalid rational sentence")


def _affine(e, names):
    if type(e) is int:
        return e, {}
    _require(type(e) is list and len(e) == 2)
    k, a = e
    _require(type(k) is int and type(a) is dict)
    for x, c in a.items():
        _require(type(x) is str and x and type(c) is int)
        _require(names is None or x in names)
    return k, a


# Primitive positive triples represented by their pairs of valuations.
_ONE, _TWO, _THREE = (0, 0), (1, 0), (0, 1)
_TABLE = ((_ONE, _ONE, _TWO),
          (_ONE, _TWO, _THREE),
          (_ONE, _THREE, (2, 0)),
          (_ONE, (3, 0), (0, 2)))


def _eq(left, right, delta):
    # left - right = delta
    a0, a = left
    b0, b = right
    coeff = a.copy()
    for x, c in b.items():
        coeff[x] = coeff.get(x, 0) - c
    coeff = {x: c for x, c in coeff.items() if c}
    rhs = delta - a0 + b0
    d = gcd(*coeff.values())
    if not d:
        return rhs == 0
    if rhs % d:
        return False
    return ["=", coeff, rhs]


def _compile(node, names):
    _require(type(node) is list and len(node) == 4 and node[0] == "unit_sum")
    positive, negative = [], []
    for i, term in enumerate(node[1:]):
        _require(type(term) is list and len(term) == 3)
        s, a, b = term
        _require(type(s) is int and s in (-1, 1))
        side = positive if s * (-1 if i == 2 else 1) > 0 else negative
        side.append((_affine(a, names), _affine(b, names)))
    if not positive or not negative:
        return False
    pair, single = (positive, negative) if len(positive) == 2 else (negative, positive)
    branches = []
    for a, b, c in _TABLE:
        for order in (((a, b),) if a == b else ((a, b), (b, a))):
            rows = [_eq(pair[i][j], single[0][j], order[i][j] - c[j])
                    for i in range(2) for j in range(2)]
            if False in rows:
                continue
            if all(row is True for row in rows):
                return True
            branches.append(["and", *(row for row in rows if row is not True)])
    return ["or", *branches] if branches else False


def compile_atom(node):
    """Compile a single unit_sum to arithmetic, retaining free variables."""
    return _compile(node, None)


def compile_power_sum(a, b, terms):
    """Zero test for sum c_i (a/b)^e_i as an arithmetic formula with free names."""
    _require(type(a) is int and type(b) is int and a > b > 0 and gcd(a, b) == 1)
    _require(type(terms) is list)
    parsed = []
    for t in terms:
        _require(type(t) is list and len(t) == 2 and type(t[0]) is int)
        parsed.append((t[0], _affine(t[1], None)))

    def reduce_sum(items):
        items = [(c, e) for c, e in items if c]
        if not items:
            return True
        if all(c > 0 for c, _ in items) or all(c < 0 for c, _ in items):
            return False
        factor = gcd(*(c for c, _ in items))
        items = [(c // factor, e) for c, e in items]
        size = sum(abs(c) for c, _ in items)
        gap = 0
        while size >= a:
            gap += 1
            size //= a
        c, e = items[0]
        branches = []
        for i in range(1, len(items)):
            h, f = items[i]
            for d in range(-gap, gap + 1):
                guard = _eq(f, e, d)
                if guard is False:
                    continue
                u, v = (a, b) if d >= 0 else (b, a)
                num, den = u**abs(d), v**abs(d)
                rest = [(c * den + h * num, e)]
                rest.extend((q * den, x) for q, x in items[1:i] + items[i+1:])
                tail = reduce_sum(rest)
                if tail is False:
                    continue
                if guard is True and tail is True:
                    return True
                branches.append(tail if guard is True else guard if tail is True
                                else ["and", guard, tail])
        return ["or", *branches] if branches else False

    return reduce_sum(parsed)


def _translate(p):
    _require(type(p) is dict and set(p) == {"kind", "prefix", "formula"})
    _require(p["kind"] == "rational")
    out = dict(kind="arithmetic", prefix=p["prefix"], formula=True)
    _require(arithmetic.recognizes(out))
    names = {x for _, x in p["prefix"]}
    stack = [(p["formula"], False)]
    result, opened, count = [], set(), 0
    while stack:
        node, close = stack.pop()
        if type(node) is bool:
            result.append(node)
            continue
        _require(type(node) is list and node and type(node[0]) is str)
        op = node[0]
        if close:
            opened.remove(id(node))
            start = len(result) - (len(node) - 1)
            result[start:] = [[op, *result[start:]]]
        elif op in ("and", "or", "not"):
            _require(id(node) not in opened)
            opened.add(id(node))
            stack.append((node, True))
            stack.extend((u, False) for u in reversed(node[1:]))
        elif op == "unit_sum":
            result.append(_compile(node, names))
            count += 1
        else:
            result.append(node)
    out["formula"], = result
    _require(arithmetic.recognizes(out))
    return out, count


def compile_problem(problem):
    """Translate every unit_sum, preserving the original integer prefix."""
    return _translate(problem)[0]


def recognizes(problem):
    try:
        compile_problem(problem)
        return True
    except (ValueError, TypeError, RecursionError):
        return False


def bounds(problem):
    out, count = _translate(problem)
    return {"law": "signed rational unit equations over 2 and 3",
            "variables": len(out["prefix"]), "unit_sums": count,
            "primitive_rows_per_atom": 7, "linear_tests_upper_bound": 28 * count}


def solve(problem):
    if not recognizes(problem):
        return None
    return arithmetic.solve(compile_problem(problem))


def verify(problem, result):
    return recognizes(problem) and arithmetic.verify(compile_problem(problem), result)


def move(problem, history):
    return arithmetic.move(compile_problem(problem), history)


def examples():
    return [(dict(kind="rational",prefix=[["exists","x"]],
                  formula=["unit_sum",[1,[0,{"x":1}],0],[1,0,0],[1,0,2]]),True)]
~~~~~~

### File regression.py

~~~~~~python
"""End-to-end positive, negative, scope and tamper tests."""
from copy import deepcopy
from itertools import product
from math import isqrt
import json
import random
import engine
baseline = {k:m for k,m in engine.MODULES.items() if hasattr(m,"examples") and k in
            "arithmetic geometry graphs strategies jets polynomial rational sequences hidden".split()}
import extended
import audit
import propagation as p
import tensor
import signed
import concentration
import menus
from alternatives import Alternative,four


def main():
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    count = 0
    for k,m in baseline.items():
        for t,y in m.examples():
            r = engine.solve(t)
            assert engine.verify(t,r) and r["answer"]==y
            count += 1
    assert count==31
    print("Original engine examples",count)
    print("Signed",signed.self_test())
    assert tensor.self_test() and concentration.self_test()
    for n in [*range(400), 17293817533, 10**24+123]:
        assert sum(x*x for x in four(n))==n
        b,c,d = tensor._guard(n)
        assert b*b+c*c+3*d*d==9+54*n*n
    print("Tensor and concentration checks passed")
    results = audit.run()
    assert results["goldbach_all"]["rating"]=="unresolved"
    assert results["hypothetical"]["cost"]==4
    assert results["window_11"]["rank"]==104 and results["window_1"]["missed_target"]==102
    assert results["window_11"]["minimizers"]==31
    cases = audit.examples()
    for k,t in cases.items():
        r = json.loads(json.dumps(engine.solve(t)))
        assert engine.verify(t,r) and engine.rate(t)["rating"]=="guaranteed"
        bad = deepcopy(r)
        bad["evidence"]["test"]["answer"] = not r["answer"]
        assert not engine.verify(t,bad)
        assert not engine.verify(t,r,0)
        assert not engine.verify(dict(t,unexpected=True),r)
    mix = dict(kind="portfolio",atoms=cases,goal=["and","signed","tree","rank","mean",
               ["not","cover"],["not","menu"]])
    proof = engine.solve(mix)
    assert proof["answer"] and engine.verify(mix,proof)
    offers = results["hypothetical"]["offers"]
    for group in ([],offers,offers[-1:],offers[:1]):
        z = p.frontier(cases["cover"],group)
        assert p.verify_frontier(cases["cover"],group,z)
        z["graph"]["domains"].append(2)
        assert not p.verify_frontier(cases["cover"],group,z)
    empty = dict(cases["cover"],given=[[{},"<",0]])
    assert "dual" in p.solve(empty)["premises"]
    assert p.frontier(empty,offers)["outcome"]=="no consistent repair"
    print("Six registry adapters, portfolio, budgets, conflict and tamper checks passed")
    for k in ("cover","tree"):
        t = cases[k]
        proof = p.solve(t)["certificate"]
        alt = Alternative(t,"point")
        assert alt.decode(alt.encode(proof)[::-1])==proof
        t = dict(t,**({"given":[[{"x":1,"y":-1},"<","0.732"]]} if k=="cover"
                      else {"actions":[[[]]]}))
        proof = p.solve(t)["certificate"]
        alt = Alternative(t,"dual")
        cert = alt.decode(alt.encode(proof)[::-1])
        assert "dual" in cert
    assert 18**1000>5**1000*8**614
    states = [dict(variables=["z"],given=[[{"z":1},"<=",0]],
                   children=[[0,[{"z":1},">",0]]]*2)]
    t,proofs = p.compile_tree(2,"3/2",states)
    assert t["actions"]==[[[0,0]]] and p.solve(t)["answer"]
    states[0]["given"] = []
    t,_ = p.compile_tree(2,"3/2",states)
    assert not p.solve(t)["answer"]
    print("Both rank alternatives and local-to-tree compilation passed")
    # Compare the sparse transfer test with exact two-state slope feasibility.
    for x,y,z,w in product(range(4),repeat=4):
        rho = p.Q(3,2)
        t = dict(kind="failure_tree",base=6,rho="3/2",
                 actions=[[[0]*x+[1]*y],[[0]*z+[1]*w]])
        r = p.solve(t)
        # w0=1, w1=t>0. x+y*t>rho and z>(rho-w)*t.
        possible = (x>rho or y>0) and (w>rho or z>0)
        if y and w<rho:
            possible &= max(0,(rho-x)/y)<z/(rho-w)
        assert p.verify(t,r) and r["answer"]==possible
    print("Two-state tests",256)
    rng = random.Random(29)
    for _ in range(150):
        data = []
        for i in range(3):
            op = rng.choice(["=","<","<=",">",">=","!=","mod","nmod"])
            data.append([op,{"n":rng.randint(-2,2),"p":rng.randint(-3,3)},rng.randint(-8,8)]
                        +([rng.randint(1,5)] if "mod" in op else []))
        task = dict(kind="menu_growth",offset=2*rng.randrange(3),
                    rule=["or",data[0],["and",data[1],data[2]]])
        z = menus.analyze(task)
        code,M,L,r = menus.prepare(task)
        T = z["start"]
        for t in (T,T+7):
            n = L*t+r
            if z["answer"]:
                a,b = z["first"]
                c,d = z["stop"]
                assert all(menus.matches(code,n,i) and 2<=i<=n-2 for i in range(a*t+b,c*t+d,M))
            else:
                actual = [i for i in range(2,n-1) if menus.matches(code,n,i)]
                assert sorted(a*t+b for a,b in z["forms"])==actual
        if not z["answer"]:
            first,step = z["missed_progression"]
            for a,b in z["forms"]:
                n = first+2*step
                i = a*((n-r)//L)+b
                v = i if a else n-i
                d = a*T+b if a else L*T+r-b
                assert v>d>=2 and v%d==0
    print("Menu rules",150)
    print("All checks passed")


if __name__=="__main__":
    main()
~~~~~~

### File rescue.py

~~~~~~python
"""Exact finite dyadic checks via rough signed sums and switched upper counts."""

from array import array
from bisect import bisect_left, bisect_right
from dataclasses import dataclass, replace
from fractions import Fraction as Q
from math import prod
from sys import byteorder


def require(condition, why):
    if not condition:
        raise ValueError(why)


def floor_power(x, a, b):
    lo, hi = 1, x
    while hi - lo > 1:
        m = (lo + hi)//2
        if m**b <= x**a:
            lo = m
        else:
            hi = m
    return lo


def pack(values):
    v = array("I", values)
    require(v.itemsize == 4, "32-bit unsigned array required")
    if byteorder != "little":
        v.byteswap()
    return int.from_bytes(v.tobytes(), "little")


def unpack(value, count):
    v = array("I")
    v.frombytes(value.to_bytes(4*count, "little"))
    if byteorder != "little":
        v.byteswap()
    return v


@dataclass(frozen=True)
class Certificate:
    exponent: int
    n: int
    D2: int
    ordinary: int
    excess: int
    V: int
    W: int

    @property
    def discarded(self):
        return self.V-self.W

    def lower(self, *, coarse=False):
        """Integer lower bound. Verify untrusted inputs before use."""
        correction = -self.V if coarse else self.excess-self.W
        return max(0, (self.ordinary-self.D2+2*correction+3)//4)


class Window:
    def __init__(self, e):
        require(type(e) is int and 14 <= e <= 22, "dyadic exponent 14 through 22")
        self.e = e
        x = self.x = 1 << e
        lo, hi = self.lo, self.hi = x//8, 5*x//8
        y0 = floor_power(x, 23, 200)
        self.y = y = y0 + int(y0**200 < x**23)
        self.z = z = floor_power(x, 357, 1000)
        require(z < lo and (z+1)**3 > hi, "marking hypotheses failed")
        v = floor_power(x, 1, 5)
        self.v = v+int(v**5 < x)
        self.w = floor_power(x, 1, 3)+1
        require(self.v <= self.w <= lo and (self.w-1)**2 < lo,
                "switched sieve too deep")
        spf = self.spf = list(range(x+1))
        for p in range(2, x+1):
            if spf[p] == p:
                for i in range(p*p, x+1, p):
                    if spf[i] == i:
                        spf[i] = p
        C = 2*prod(Q((p-1)**2-1, (p-1)**2)
                   for p in range(3, 10001) if spf[p] == p)
        require(Q("1.319") < C*Q(9999, 10000) <= C < Q("1.322"), "product")
        l = sum(Q(2, j*3**j) for j in range(1, 20, 2))
        require(Q(".693147") < l < l+Q(9, 4*21*3**21) < Q(".693148"), "log 2")
        self.p = [j for j in range(lo, hi+1) if spf[j] == j]
        self.signed = array('b', [0])*(hi+1)
        self.ordinary = array('b', [0])*(hi+1)
        self.excess = array('b', [0])*(hi+1)
        self.triples = []
        for i in range(lo, hi+1):
            if spf[i] < y:
                continue
            m, k, omega = i, 0, 0
            while m > 1:
                q = spf[m]
                m //= q
                omega += 1
                k += int(q <= z)
            self.signed[i] = (2-k)*(-1)**omega
            self.ordinary[i] = 2-k
            if k >= 3 and omega % 2:
                self.excess[i] = k-2
            if k == 1 and omega == 3:
                self.triples.append(i)

    def interval(self, n):
        require(type(n) is int and n % 2 == 0 and self.x//2 < n <= self.x,
                "target outside this window")
        return max(self.lo, n-self.hi), min(self.hi, n-self.lo)

    def classify(self, n, twice, threshold=Q(1, 25)):
        require(type(twice) is int and type(threshold) is Q and threshold > 0,
                "exact signed integer and positive rational threshold needed")
        a, b = self.interval(n)
        x, A, B = n, 1, 1
        while x > 1:
            p = self.spf[x]
            if p > 2:
                A *= p-1
                B *= p-2
            while x % p == 0:
                x //= p
        h = threshold.denominator
        k = threshold.numerator
        if h*twice*(self.e*693148)**2*B < 2*k*1319*10**9*(b-a)*A:
            return "pass"
        if h*twice*(self.e*693147)**2*B >= 2*k*1322*10**9*(b-a)*A:
            return "fail"
        return "uncertain"

    def all_certificates(self):
        """Five exact convolutions. No product of the prime mask with itself."""
        mask = pack(int(self.spf[j] == j) for j in range(self.lo, self.hi+1))
        require(2*self.e*self.x < 2**32, "packed carry")
        weights = pack(self.e+x for x in self.signed[self.lo:])
        vals = unpack(mask*weights, self.x+1)
        unsigned = pack(self.e+x for x in self.ordinary[self.lo:])
        ordinary = unpack(mask*unsigned, self.x+1)
        excess = unpack(mask*pack(self.excess[self.lo:]), self.x+1)
        triple = bytearray(self.hi-self.lo+1)
        for m in self.triples:
            triple[m-self.lo] = 1
        T = pack(iter(triple))

        def switched(t):
            return unpack(T*pack(int(self.spf[j] >= t)
                                 for j in range(self.lo, self.hi+1)), self.x+1)

        V, W = switched(self.v), switched(self.w)
        for n in range(self.x//2+2, self.x+1, 2):
            a, b = self.interval(n)
            count = bisect_right(self.p, b)-bisect_left(self.p, a)
            j = n-2*self.lo
            yield Certificate(self.e, n, vals[j]-self.e*count, ordinary[j]-self.e*count,
                              excess[j], V[j], W[j])

    def replay(self, n):
        a, b = self.interval(n)
        P = self.p[bisect_left(self.p, a):bisect_right(self.p, b)]
        D2 = sum(self.signed[n-j] for j in P)
        C = sum(self.ordinary[n-j] for j in P)
        Z = sum(self.excess[n-j] for j in P)
        V = sum(self.spf[n-m] >= self.v for m in self.triples if a <= m <= b)
        W = sum(self.spf[n-m] >= self.w for m in self.triples if a <= m <= b)
        return Certificate(self.e, n, D2, C, Z, V, W)


def verify(exponent, n, certificate):
    """Recompute from a trusted scale and target with no packed product."""
    require(type(certificate) is Certificate and
            all(type(x) is int for x in vars(certificate).values()), "invalid types")
    require(Window(exponent).replay(n) == certificate, "certificate mismatch")
    return certificate.lower()


def audit(exponent):
    w = Window(exponent)
    result = dict(X=w.x, passed=0, failed=0, uncertain=0, excess_pass=0,
                  combined_pass=0, envelope_pass=0, coarse_min=w.x,
                  full_min=w.x, hard_coarse_min=w.x, hard_full_min=w.x)
    for c in w.all_certificates():
        n, d = c.n, c.D2
        coarse, full = c.lower(coarse=True), c.lower()
        require(c.discarded >= 0 and full >= coarse, "invalid nesting")
        result["coarse_min"] = min(result["coarse_min"], coarse)
        result["full_min"] = min(result["full_min"], full)
        status = w.classify(n, d)
        if status == "pass":
            result["passed"] += 1
            continue
        require(w.replay(n) == c, "packed and direct readings disagree")
        result["failed" if status == "fail" else "uncertain"] += 1
        z = d-2*c.excess
        first = w.classify(n, z) == "pass"
        second = w.classify(n, z-2*c.discarded) == "pass"
        third = w.classify(n, z+2*c.W, Q(935, 1000)) == "pass"
        result["excess_pass"] += int(first)
        result["combined_pass"] += int(second)
        result["envelope_pass"] += int(second or third)
        result["hard_coarse_min"] = min(result["hard_coarse_min"], coarse)
        result["hard_full_min"] = min(result["hard_full_min"], full)
    require(result["passed"]+result["failed"]+result["uncertain"] == w.x//4,
            "incomplete sweep")
    return result


def self_test():
    outcomes = []
    for e, failures, uncertain in ((14, 100, 0), (16, 285, 1), (18, 304, 2)):
        stats = audit(e)
        require((stats["failed"], stats["uncertain"]) == (failures, uncertain),
                "earlier stress counts not reproduced")
        require(stats["full_min"] > 0, "finite positivity not certified")
        outcomes.append(stats)
    c = Window(18).replay(132422)
    require(c.D2 == 78 and verify(18, c.n, c) > 0, "bad example")
    for e, n, claim in ((18, c.n+2, c), (16, c.n, c), (18, c.n, replace(c, W=0)),
                        (18, c.n, replace(c, D2=78.0))):
        try:
            verify(e, n, claim)
        except ValueError:
            continue
        raise AssertionError("invalid claim accepted")
    return outcomes


if __name__ == "__main__":
    for row in self_test():
        print(row)
    print(Window(18).replay(132422))
~~~~~~

### File sequences.py

~~~~~~python
"""Exact sign intervals, arithmetic progressions and finite difference certificates."""
from math import comb, isqrt, gcd
import arithmetic
import polynomial
import rational


def need(ok):
    if not ok:
        raise ValueError("unsupported sequence or incomplete zero certificate")


def sign(x):
    return (x > 0) - (x < 0)


def add(f, b, j, v):
    a = f.setdefault(b, [])
    a.extend([0] * (j + 1 - len(a)))
    a[j] += v


def clean(f):
    for a in f.values():
        while a and not a[-1]:
            a.pop()
    return {b: a for b, a in f.items() if a}


def shift(f, c):
    g = {}
    for b, a in f.items():
        for j, v in enumerate(a):
            add(g, b, j, (b-c)*v)
            for i in range(j):
                add(g, b, i, b*comb(j, i)*v)
    return clean(g)


def evaluate(f, k):
    return sum(pow(b, k)*sum(v*pow(k, j) for j, v in enumerate(a))
               for b, a in f.items())


def signs(f):
    """Maximal half-open sign intervals, None as right endpoint at infinity."""
    stack = []
    while f:
        stack.append(f)
        f = shift(f, min(f))
    runs = [(0, None, 0)]
    for f in reversed(stack):
        out = []
        def emit(l, u, s):
            if l == u:
                return
            if out and out[-1][2] == s:
                l = out.pop()[0]
            out.append((l, u, s))
        for l, u, step in runs:
            if not step:
                emit(l, u, sign(evaluate(f, l)))
                continue
            def test(k):
                return step * sign(evaluate(f, k))
            end = step*sign(f[max(f)][-1]) if u is None else test(u-1)
            if end < 0:
                emit(l, u, -step)
                continue
            lo, hi = l, u
            if hi is None:
                hi = l+1
                while test(hi) < 0:
                    hi = l + 2*(hi-l)
            else:
                hi -= 1
            while lo < hi:
                mid = (lo+hi)//2
                if test(mid) >= 0:
                    hi = mid
                else:
                    lo = mid+1
            emit(l, lo, -step)
            if test(lo) == 0:
                emit(lo, lo+1, 0)
                lo += 1
            emit(lo, u, step)
        runs = out
    return runs


def intervals(terms):
    need(type(terms) is list)
    f = {}
    for t in terms:
        need(type(t) is list and len(t)==2)
        b, a = t
        need(type(b) is int and type(a) is list and all(type(v) is int for v in a))
        for j, v in enumerate(a):
            add(f, b, j, v)
    yield 0, 1, 1, sign(evaluate(f, 0))
    for r in (1, 2):
        g = {}
        for b, a in f.items():
            if b:
                for j, v in enumerate(a):
                    for i in range(j+1):
                        add(g, b*b, i, v*b**r*comb(j, i)*2**i*r**(j-i))
        for l, u, s in signs(clean(g)):
            yield 2*l+r, None if u is None else 2*u+r, 2, s


def advance(c, v):
    return v[1:] + (sum(a*b for a, b in zip(c, reversed(v))),)


def modular(c, v, m, r):
    need(type(m) is int and m>0 and type(r) is int)
    seen = {}
    v = tuple(x % m for x in v)
    while v not in seen:
        seen[v] = len(seen)
        v = tuple(x % m for x in advance(c, v))
    for w, i in seen.items():
        if w[0] == r % m:
            yield i, 0 if i < seen[v] else len(seen)-seen[v]


def val(x, p):
    need(x != 0)
    k = 0
    while x % p == 0:
        x //= p
        k += 1
    return k


def isolated(c, v, p, t, scan):
    """Count distinct zeros by divided differences on each residue."""
    need(all(type(x) is int for x in (p, t, scan)) and t>0 and scan>=0)
    need(p>=3 and all(p%i for i in range(2, isqrt(p)+1)))
    def jump(w):
        for _ in range(t):
            w = advance(c, w)
        return w
    for i in range(len(c)):
        e = tuple(int(j==i) for j in range(len(c)))
        need(all((x-y)%p==0 for x,y in zip(jump(e), e)))
    for r in range(t):
        w = v
        best = None
        j = fact = 0
        while best is None or j <= 2*best:
            if w[0]:
                score = val(w[0], p) - fact
                if best is None or score <= best:
                    best, d = score, j
            j += 1
            if j >= len(c) and best is None:
                break
            fact += val(j, p)
            w = tuple(x-y for x,y in zip(jump(w), w))
        if best is None:
            yield r, t
        elif d:
            w = v
            hits = []
            for i in range(scan):
                if not w[0]:
                    hits.append(r+t*i)
                if len(hits) == d:
                    break
                w = jump(w)
            need(len(hits)==d)
            for h in hits:
                yield h, 0
        v = advance(c, v)


def meet(x, y):
    l,u,t = x
    a,b,s = y
    g = gcd(s,t)
    if (a-l)%g:
        return None
    d = t*(s//g)
    h = l+t*((a-l)//g*pow(t//g,-1,s//g) % (s//g))
    h += ((max(l,a)-h+d-1)//d)*d
    end = b if u is None else u if b is None else min(u,b)
    return (h,end,d) if end is None or h<end else None


def residues(terms, m, r):
    if m==1:
        yield (0,None,1)
        return
    powers = (1,)*len(terms)
    n, seen, hits = 0, {}, []
    while (n%m, powers) not in seen:
        seen[n%m,powers] = n
        v = sum(h*sum(x*pow(n,j,m) for j,x in enumerate(a))
                for h,(_,a) in zip(powers,terms))
        if (v-r)%m==0:
            hits.append(n)
        powers = tuple(h*b%m for h,(b,_) in zip(powers,terms))
        n += 1
    start = seen[n%m,powers]
    for i in hits:
        yield (i,i+1,1) if i<start else (i,None,n-start)


def pull(terms, parts):
    """Inverse image of a union of truncated progressions under |F|."""
    out = set()
    for l,u,t in parts:
        for direction in (1,-1):
            f = [[b,[direction*x for x in a]] for b,a in terms]
            current = [(a,b,c) for a,b,c,s in intervals(f+[[1,[-l]]]) if s>=0]
            if u is not None:
                upper = [(a,b,c) for a,b,c,s in intervals(f+[[1,[-u]]]) if s<0]
                current = [z for x in current for y in upper if (z:=meet(x,y))]
            for y in residues(f,t,l):
                out.update(z for x in current if (z:=meet(x,y)))
    return sorted(out,key=lambda row:(row[0],row[2],-1 if row[1] is None else row[1]))


def compile_formula(node, prefix):
    def rec(x):
        if type(x) is bool:
            return x
        need(type(x) is list and x and type(x[0]) is str)
        op = x[0]
        if op in ("and", "or", "not"):
            return [op, *(rec(z) for z in x[1:])]
        if op == "power_sum":
            _, a, b, terms = x
            need(type(terms) is list)
            for t in terms:
                need(type(t) is list and len(t)==2)
                rational._affine(t[1], {v for _, v in prefix})
            return rational.compile_power_sum(a,b,terms)
        if op not in ("sign", "orbit", "zeros", "depth"):
            return x
        _, index, *data = x
        layers = []
        while type(index) is list and len(index)==3 and index[0]=="abs":
            _, terms, index = index
            next(intervals(terms))
            layers.append(terms)
        need(type(index) is list and len(index)==2)
        k, a = index
        need(type(k) is int and arithmetic.recognizes(
            dict(kind="arithmetic", prefix=prefix, formula=["=", a, 0])))
        def block(l, u, step):
            if step==0 or u==l+step:
                return ["=", a, l-k]
            atoms = [[">=", a, l-k]]
            if u is not None:
                atoms.append(["<", a, u-k])
            if step>1:
                atoms.append(["mod", a, l-k, step])
            return ["and", *atoms]
        def translate(parts):
            for f in layers:
                parts = pull(f,parts)
            return ["or", *(block(*part) for part in parts)]
        if op=="sign":
            terms, keep = data
            need(type(keep) is list and all(type(s) is int and -1<=s<=1 for s in keep))
            return translate([(l,u,t) for l,u,t,s in intervals(terms) if s in keep])
        if op=="depth":
            eq, = data
            need(polynomial.recognizes(eq) and "ask" not in eq)
            rows = polynomial.solve(eq)["certificate"]
            parts = (row["depths"] for row in rows if int(row["count_per_depth"],16))
        else:
            c, v, *args = data
            need(type(c) is list and type(v) is list and len(c)==len(v)>0
                 and all(type(z) is int for z in c+v))
            need(len(args)==(2 if op=="orbit" else 3))
            parts = (modular if op=="orbit" else isolated)(c, tuple(v), *args)
        return translate([(l,None,t) if t else (l,l+1,1) for l,t in parts])
    converted = rec(node)
    return rational.compile_problem(dict(kind="rational", prefix=prefix, formula=converted))["formula"]


def compile_problem(p):
    need(type(p) is dict and set(p)=={"kind","prefix","formula"} and p["kind"]=="sequences")
    return dict(kind="arithmetic", prefix=p["prefix"], formula=compile_formula(p["formula"],p["prefix"]))


def recognizes(p):
    try:
        compile_problem(p)
        return True
    except (TypeError, ValueError, KeyError, IndexError, RecursionError):
        return False


def bounds(p):
    q = compile_problem(p)
    return dict(law="exact integer index sets", variables=len(q["prefix"]),
                program_size=len(arithmetic._parse(q)[1]))


def solve(p):
    return arithmetic.solve(compile_problem(p)) if recognizes(p) else None


def verify(p, result):
    return recognizes(p) and arithmetic.verify(compile_problem(p), result)


def move(p, history):
    return arithmetic.move(compile_problem(p), history)


def examples():
    zero = ["zeros",[0,{"n":1}],[3,-5],[0,1],3,2,1]
    return [(dict(kind="sequences",prefix=[["exists","n"]],
                  formula=["and",zero,[">",{"n":1},0]]),False)]
~~~~~~

### File sieve_search.py

~~~~~~python
"""Rational optimizer and registry adapter for the single signed sieve test."""
import argparse
import json
from fractions import Fraction as F
from functools import lru_cache

Z = 10**16
H, R, TAU, FULL = F(1, 2), F(25, 128), F(57, 224), F(153, 256)
K = F("3.44006")
E = F(".56145949")


def rat(x):
    if type(x) not in (int, str, F):
        raise TypeError("use integer or rational string")
    return F(x)


def need(ok):
    if not ok:
        raise ValueError("outside sieve task domain")


def up(n, d):
    return -(-n//d)


@lru_cache(maxsize=32768)
def ln(x):
    """Directed fixed-point enclosure of the natural logarithm."""
    x = F(x)
    need(x >= 1)
    if x > 2:
        k = 0
        while x > 2:
            x /= 2
            k += 1
        l, h = ln(x)
        a, b = ln(F(2))
        return l+k*a, h+k*b
    n, d = x.numerator-x.denominator, x.numerator+x.denominator
    lo, hi = Z*n//d, up(Z*n, d)
    a = b = 0
    for j in range(1, 31, 2):
        a += 2*lo//j
        b += up(2*hi, j)
        lo, hi = lo*n*n//(d*d), up(hi*n*n, d*d)
    b += up(2*hi*d*d, 31*(d*d-n*n))
    return F(a, Z), F(b, Z)


def integrate(l, r, n, curvature, fn):
    if l >= r:
        return (F(0), F(0))
    step = (r-l)/n
    low = high = 0
    for i in range(n):
        a, b = fn(l+step*(2*i+1)/2)
        low += a*Z//1
        high -= -b*Z//1
    err = curvature*(r-l)**3/(24*n*n)
    return max(F(0), low*step/Z-err), high*step/Z+err


def product(x, y, den):
    return x[0]*y[0]/den, x[1]*y[1]/den


@lru_cache(maxsize=1024)
def primitive(q, n):
    need(3 <= q <= 5)
    l, h = ln(q)
    a, b = integrate(F(2), q-1, n, 5,
                     lambda u: product(ln(u-1), ln(q/(u+1)), u))
    return l+a, h+b


@lru_cache(maxsize=1)
def constants():
    n = 10000
    harmonic = F(sum(Z//i for i in range(1, n+1)), Z)
    gl = harmonic-ln(F(n))[1]-F(1, 2*n)
    gh = harmonic+F(n, Z)-ln(F(n))[0]-F(1, 2*n)+F(1, 8*n*n)
    need(ln(1/E)[1] < gl <= gh < ln(1/F(".56145943"))[0])
    _, g = integrate(F(2), F("2.06"), 128, 2, lambda u: tuple(
        v/u for v in ln(u-1)))
    need(4-F(".56145943")+(4-F(128, 57))*g < K)
    return True


def population(a, c, n):
    m = min(a, 2*c-1)
    lo = 4*primitive((1-m)/(2*m), n)[0]-E
    if m < a:
        lo -= 2/c*(primitive((c-m)/m, n)[1]-primitive((c-a)/a, n)[0])
    return lo


def marked_piece(a, l, h, p, q, n):
    if h <= l:
        return F(0)
    dl, dh = p-q*l, p-q*h
    need(dh > a and dl <= 5*a)
    base = ln(h*dl/(l*dh))[1]
    if dl <= 3*a:
        return 2*base/p
    split = max(F(2), dh/a-1)
    if split > 2:
        base += base*integrate(F(2), split, n, 2, lambda u: tuple(
            x/u for x in ln(u-1)))[1]
    def fn(u):
        x = (p-a*(u+1))/q
        return product(ln(u-1), ln(x*dl/(l*(p-q*x))), u)
    return 2/p*(base+integrate(split, dl/a-1, n, 20, fn)[1])


def marked(a, b, c, n):
    m, v = 2*c-1, (F(57, 64)-c)*F(2, 3)
    return (marked_piece(a, a, m, H, H, n)
            + marked_piece(a, max(a, m), v, c, F(1), n)
            + marked_piece(a, v, TAU, F(57, 64), F(5, 2), n)
            + marked_piece(a, TAU, b, H, F(1), n))


def triple(a, b, n):
    return integrate(a, 1-2*b, n, 3000, lambda t: tuple(
        z/(t*(1-t)) for z in ln((1-b-t)/b)))[1]


def parse(t):
    need(type(t) is dict and set(t) == {"kind", "a", "b", "level", "cells", "threshold"})
    need(t["kind"] == "sieve_margin")
    a, b, c, target = (rat(t[k]) for k in ("a", "b", "level", "threshold"))
    n = t["cells"]
    need(type(n) is int and 8 <= n <= 8192)
    need(F(".105") <= a <= F(".12") and F(".34") <= b <= F(".375"))
    need(F(".55") <= c <= FULL)
    return a, b, c, n, target


def recognizes(t):
    try:
        parse(t)
        return True
    except (TypeError, ValueError, ArithmeticError, KeyError):
        return False


def bounds(t):
    a, b, c, n, target = parse(t)
    return {"law": "certified lower margin exceeds threshold",
            "level": str(c), "cells_per_integral": n}


def down(x):
    return F(x*Z//1, Z)


def solve(t):
    a, b, c, n, target = parse(t)
    constants()
    s = down(population(a, c, n))
    m = -down(-marked(a, b, c, n))
    j = -down(-triple(a, b, n))
    margin = s/2-m/4-K*j/2
    return dict(answer=margin > target, S_lower=str(s), T_upper=str(m),
                J_upper=str(j), margin=str(margin), signed_threshold=str(2*margin))


def verify(t, z):
    try:
        return type(z) is dict and type(z["answer"]) is bool and z == solve(t)
    except (TypeError, ValueError, ArithmeticError, KeyError):
        return False


def best_mark(a):
    a = rat(a)
    need(F(".105") <= a <= F(".12"))
    lo, hi = F(".34"), F(".375")
    for i in range(22):
        b = (lo+hi)/2
        l, u = ln((1-2*b)*(1-a-b)/(a*b))
        if K*l > (1-b)/(H-b):
            lo = b
        elif K*u < (1-b)/(H-b):
            hi = b
        else:
            break
    return (lo, hi)


def task(a, b, level=FULL, cells=512, threshold="0"):
    return dict(kind="sieve_margin", a=str(rat(a)), b=str(rat(b)),
                level=str(rat(level)), cells=cells, threshold=str(rat(threshold)))


def search(a_values, level=FULL, cells=128):
    def candidates():
        for a in a_values:
            b = sum(best_mark(a))/2
            t = task(a, b, level, cells)
            yield t, solve(t)
    return max(candidates(), key=lambda item: F(item[1]["margin"]))


def examples():
    return [task(".115", ".357", FULL, 512, ".02528"),
            task(".1148", ".3569", FULL, 512, ".02529"),
            task(".10855", ".36043", ".5525", 512, ".00010"),
            task(".10854", ".36043", ".5524", 2048, ".000003")]


def self_test():
    for t in examples():
        z = solve(t)
        need(z["answer"] and verify(t, z))
        need(not verify(t, dict(z, margin="1")))
        need(not verify(t, dict(z, answer=1)))
        need(not solve(dict(t, threshold=z["margin"]))["answer"])
        l, r = best_mark(t["a"])
        need(l <= r and r-l < F(1, 10**8))
    for change in ({"a": .115}, {"level": ".61"}, {"extra": 1},
                   {"cells": True}, {"b": ".31"}, {"threshold": "1/0"}):
        need(not recognizes(dict(t, **change)))
    q, z = search([".110", ".115", ".12"], cells=128)
    need(verify(q, z) and z["answer"])
    return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--test", action="store_true", help="check all examples and invalid data")
    parser.add_argument("--json", action="store_true", help="show complete certificates")
    parser.add_argument("--search", nargs="+", metavar="A", help="compare these roughness exponents")
    parser.add_argument("--level", default="153/256", help="level used in the search")
    parser.add_argument("--cells", type=int, default=512, help="cells per integral in the search")
    args = parser.parse_args()
    if args.test:
        self_test()
    if args.search:
        pairs = [search(args.search, args.level, args.cells)]
    else:
        pairs = [(t, solve(t)) for t in examples()]
    if args.json:
        print(json.dumps([{"task": t, "proof": z} for t, z in pairs], indent=2))
    else:
        if args.test:
            print("Tests passed.")
        print("a   b   level   cells   certified margin in billionths")
        for t, z in pairs:
            print(t["a"], t["b"], t["level"], t["cells"], F(z["margin"])*10**9//1)
~~~~~~

### File signed.py

~~~~~~python
"""Exact finite signed sieve and rational joins. Run directly for tests."""
from dataclasses import dataclass, replace
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
from typing import Mapping


def _need(ok, message):
    if not ok:
        raise ValueError(message)


def _q(x):
    _need(type(x) in (int, F), "expected an integer or Fraction")
    return F(x)


@dataclass(frozen=True)
class Case:
    n: int
    lo: int
    hi: int
    y: int
    z: int
    t: int
    u: int
    remove: tuple = (3,)

    def __post_init__(self):
        _need(all(type(x) is int for x in
                  (self.n, self.lo, self.hi, self.y, self.z, self.t, self.u)),
              "use integer parameters")
        _need(self.n % 2 == 0 and 2 <= self.lo <= self.n//2 <= self.hi < self.n,
              "need a positive even target centered inside the interval")
        _need(2 <= self.y <= self.z < self.lo and (self.z+1)**3 > self.hi,
              "invalid marking thresholds")
        _need(2 <= self.t <= self.lo and 2 <= self.u <= self.lo,
              "a switch must retain every prime")
        _need(type(self.remove) is tuple and
              all(type(k) is int and k >= 2 for k in self.remove) and
              tuple(sorted(set(self.remove))) == self.remove,
              "only distinct increasing composite factor counts")

    @property
    def target(self):
        return self.n, self.lo, self.hi

    @property
    def plan(self):
        return self.y, self.z, self.t, self.u, self.remove

    def domain(self):
        return range(max(self.lo, self.n-self.hi),
                     min(self.hi, self.n-self.lo)+1)


@lru_cache(maxsize=65536)
def _factors(m):
    factors = []
    d = 2
    while d*d <= m:
        while m % d == 0:
            factors.append(d)
            m //= d
        d += 1 if d == 2 else 2
    if m > 1:
        factors.append(m)
    return tuple(factors)


@dataclass(frozen=True)
class Report:
    case: Case
    C: int
    A: int
    E: int
    B: int
    D: int
    N: int
    gap: int

    def __post_init__(self):
        _need(type(self.case) is Case and all(type(k) is int for k in
              (self.C, self.A, self.E, self.B, self.D, self.N, self.gap)),
              "invalid report type")

    def bound(self, channel="joined"):
        """Arithmetic of a report. Use verify first on untrusted input."""
        s = F(self.E-self.B, 2)
        v = F(self.D-self.N)
        _need(channel in ("signed", "switched", "joined"), "unknown channel")
        cap = {"signed": s, "switched": v, "joined": (s+v-self.gap)/2}[channel]
        return F(self.C-self.A, 4) - cap/2


def scan(case):
    """Compute the integer moments without counting prime pairs directly."""
    _need(type(case) is Case, "expected Case")
    C = A = E = B = D = N = gap = 0
    for j in case.domain():
        m = case.n-j
        f = _factors(m)
        if f[0] < case.y:
            continue
        k = sum(v <= case.z for v in f)
        g = _factors(j)
        if len(g) == 1:
            C += 2-k
            A += (2-k)*(-1)**len(f)
        if len(f) != 3 or k != 1:
            continue
        e = int(g[0] >= case.t)
        d = int(g[0] >= case.u)
        b = e*(-1)**len(g)
        removed = d*int(len(g) in case.remove)
        E += e
        B += b
        D += d
        N += removed
        gap += abs((e-b)//2 - (d-removed))
    return Report(case, C, A, E, B, D, N, gap)


def verify(case, report):
    """Replay against an independently specified target and plan, or reject."""
    _need(type(case) is Case and type(report) is Report and report.case == case,
          "target, interval or weights mismatch")
    _need(scan(case) == report, "incorrect integer moments")
    floor = max(0, ceil(report.bound()))
    # Off-diagonal ordered pairs come in twos.
    parity = int(len(_factors(case.n//2)) == 1)
    return floor + ((parity-floor) % 2)


@dataclass(frozen=True)
class Symbol:
    """A shared uncertainty has an explicit originating plan and name."""
    case: Case
    name: str

    def __post_init__(self):
        _need(type(self.case) is Case and type(self.name) is str and self.name,
              "invalid symbol")


@dataclass(frozen=True)
class Affine:
    """Conditional lower row intercept + sum(coefficient * symbol)."""
    case: Case
    intercept: F
    terms: tuple = ()

    def __post_init__(self):
        _need(type(self.case) is Case and type(self.terms) is tuple,
              "expected a case and tuple of terms")
        _q(self.intercept)
        used = set()
        for pair in self.terms:
            _need(type(pair) is tuple and len(pair) == 2, "bad term")
            key, value = pair
            _need(type(key) is Symbol and key.case == self.case and key not in used,
                  "duplicate symbol or incorrect target/weights")
            _q(value)
            used.add(key)

    def at(self, point):
        return _q(self.intercept) + sum(v*_q(point[k]) for k, v in self.terms)


def affine_bound(case, channel="joined"):
    """Express a sieve row over plan-qualified integer moments."""
    numerators = {
        "signed":   (2, -2, -2, 2,  0, 0, 0),
        "switched": (2, -2,  0, 0, -4, 4, 0),
        "joined":   (2, -2, -1, 1, -2, 2, 2),
    }
    _need(channel in numerators, "unknown channel")
    names = ("C", "A", "E", "B", "D", "N", "gap")
    return Affine(case, 0, tuple((Symbol(case, k), F(v, 8))
                                for k, v in zip(names, numerators[channel]) if v))


@dataclass(frozen=True)
class Dual:
    weight: F
    margin: F
    witness: tuple


def dual(left: Affine, right: Affine, box: Mapping):
    """Exact conditional minimax of two rows over a common rational box."""
    _need(type(left) is type(right) is Affine and left.case.target == right.case.target,
          "different target counts")
    a, b = dict(left.terms), dict(right.terms)
    keys = tuple(dict.fromkeys((*a, *b)))
    _need(set(keys) == set(box), "missing or surplus interval")
    low, high = {}, {}
    slopes, cuts = {}, {F(0), F(1)}
    for k in keys:
        low[k], high[k] = map(_q, box[k])
        _need(low[k] <= high[k], "reversed interval")
        slopes[k] = _q(a.get(k, 0))-b.get(k, 0)
        if slopes[k]:
            root = -_q(b.get(k, 0))/slopes[k]
            if 0 < root < 1:
                cuts.add(root)

    def endpoint(t, sign):
        out = {}
        for k in keys:
            v = b.get(k, 0) + t*slopes[k]
            # Break ties by minimizing or maximizing the slope.
            out[k] = low[k] if (v, sign*slopes[k]) >= (0, 0) else high[k]
        return out

    def value(t):
        point = endpoint(t, 1)
        return t*left.at(point)+(1-t)*right.at(point)

    weight = max(sorted(cuts), key=value)
    margin = value(weight)
    lower, upper = endpoint(weight, 1), endpoint(weight, -1)
    if weight == 0:
        point = lower
    elif weight == 1:
        point = upper
    else:
        v = left.at(lower)-right.at(lower)
        w = left.at(upper)-right.at(upper)
        ratio = -v/(w-v) if w != v else F(0)
        point = {k: lower[k]+ratio*(upper[k]-lower[k]) for k in keys}
    _need(all(low[k] <= point[k] <= high[k] for k in keys) and
          max(left.at(point), right.at(point)) == margin, "dual witness failed")
    return Dual(weight, margin, tuple(point.items()))


@dataclass(frozen=True)
class Coverage:
    targets: tuple
    weight: F
    energy: F

    @property
    def at_most(self):
        return min(len(self.targets), self.energy.numerator//self.energy.denominator)

    def covers(self, target):
        _need(type(target) is tuple and all(type(v) is int for v in target)
              and target in self.targets, "outside finite scope")
        _need(self.at_most == 0, "an exception count does not locate exceptions")
        return True


def _positive_square(losses):
    """Minimize sum(max(0, t*x+(1-t)*y)^2), including all breakpoints."""
    cuts = {F(0), F(1)}
    for x, y in losses:
        if x != y:
            r = -y/(x-y)
            if 0 < r < 1:
                cuts.add(r)
    grid = sorted(cuts)
    for l, r in zip(grid, grid[1:]):
        mid = (l+r)/2
        active = [(x-y, y) for x, y in losses if y+(x-y)*mid > 0]
        q = sum(v*v for v, y in active)
        if q:
            cuts.add(max(l, min(r, -sum(v*y for v, y in active)/q)))

    def energy(t):
        return sum((max(F(0), y+(x-y)*t)**2 for x, y in losses), F(0))

    t = min(sorted(cuts), key=energy)
    return t, energy(t)


def coverage(left, right, scale=1):
    """Join two finite channels. Each is an iterable of (Case, Report, mode)."""
    scale = _q(scale)
    _need(scale > 0, "positive scale required")

    def table(channel):
        data = {}
        policy = None
        for case, report, mode in channel:
            verify(case, report)
            _need(case.target not in data, "repeated target")
            if policy is None:
                policy = (case.plan, mode)
            _need(policy == (case.plan, mode), "changing weights within a channel")
            data[case.target] = 1-report.bound(mode)/scale
        return data

    a, b = table(left), table(right)
    _need(a and a.keys() == b.keys(), "mismatched or empty finite scopes")
    targets = tuple(sorted(a))
    t, e = _positive_square([(a[k], b[k]) for k in targets])
    return Coverage(targets, t, e)


def gram_budget(size, xx, xy, yy, uncontrolled=0):
    """Conditional count only. Inputs are joint moments on one common core."""
    _need(type(size) is int and type(uncontrolled) is int and
          0 <= uncontrolled <= size, "invalid scope size")
    a, b, c = map(_q, (xx, xy, yy))
    _need(a >= 0 and c >= 0 and b*b <= a*c, "Gram matrix is not PSD")
    _need(size > uncontrolled or a == b == c == 0, "empty controlled set")
    curvature = a-2*b+c
    t = max(F(0), min(F(1), (c-b)/curvature)) if curvature else F(0)
    energy = t*t*a + 2*t*(1-t)*b + (1-t)**2*c
    return min(size, uncontrolled + energy.numerator//energy.denominator)


def self_test():
    """Small exhaustive checks, explicit crossovers and rejection tests."""
    from itertools import product

    def check(ok):
        if not ok:
            raise AssertionError("signed certificate self-test failed")

    def rejects(f):
        try:
            f()
        except ValueError:
            return
        raise AssertionError("invalid input accepted")

    def prime(k):
        return k >= 2 and all(k % v for v in range(2, k) if v*v <= k)

    c = Case(1328, 605, 723, 3, 9, 3, 3)
    r = scan(c)
    check(r == Report(c, 13, 7, 4, -2, 4, 1, 2))
    check(r.bound("signed") == r.bound("switched") == 0)
    check(r.bound() == F(1, 2) and verify(c, r) == 2)
    check(sum(prime(j) and prime(c.n-j) for j in c.domain()) == 2)
    for channel in ("signed", "switched", "joined"):
        formula = affine_bound(c, channel)
        points = {key: getattr(r, key.name) for key, _ in formula.terms}
        check(formula.at(points) == r.bound(channel))
    rejects(lambda: verify(c, replace(r, A=r.A+1)))
    rejects(lambda: verify(replace(c, y=4), r))
    rejects(lambda: verify(replace(c, n=c.n+2), r))
    rejects(lambda: replace(c, z=7))
    rejects(lambda: replace(c, remove=(1,)))
    rejects(lambda: replace(c, lo=605.0))

    tested = 0
    for n in range(32, 402, 2):
        z = 2
        while (z+1)**3 <= n:
            z += 1
        for width, y, t, u, ks in product(
                (0, n//4), (2, 3), (2, 4), (3, 5), ((), (3,), (2, 4))):
            case = Case(n, n//2-width, n//2+width, y, z, t, u, ks)
            data = scan(case)
            true = sum(prime(j) and prime(n-j) for j in case.domain())
            check(verify(case, data) <= true)
            check(data.bound() >= max(data.bound("signed"), data.bound("switched")))
            check(type(data.bound("switched")) is F)
            tested += 1

    a = Case(1166, 491, 675, 3, 10, 3, 3)
    b = Case(1298, 583, 715, 3, 10, 3, 3)
    left = [(k, scan(k), "signed") for k in (a, b)]
    right = [(k, scan(k), "switched") for k in (b, a)]
    joint = coverage(left, right)
    check((joint.weight, joint.energy) == (F(8, 25), F(9, 25)))
    check(joint.covers(a.target) and joint.covers(b.target))
    check(coverage(right, right).at_most == 1)
    rejects(lambda: coverage(right, right).covers(a.target))
    rejects(lambda: joint.covers(c.target))
    rejects(lambda: coverage(left[:1], right))
    rejects(lambda: coverage(left+left, right))
    rejects(lambda: coverage(left[:1]+right[:1], right))
    rejects(lambda: coverage(left, right, 1.0))
    rejects(lambda: coverage([], []))
    check(gram_budget(2, F(13, 4), -1, 1) == 0)
    check(gram_budget(3, F(13, 4), -1, 1, 1) == 1)
    rejects(lambda: gram_budget(2, 1, -2, 1))

    x = Symbol(a, "shared error")
    y = Symbol(a, "independent error")
    row = Affine(a, 1, ((x, 1),))
    other = Affine(a, 1, ((x, -1),))
    d = dual(row, other, {x: (-2, 2)})
    check(d.margin == 1 and d.weight == F(1, 2) and dict(d.witness)[x] == 0)
    alt = replace(a, y=4)
    z = Symbol(alt, x.name)
    other_plan = Affine(alt, 1, ((z, -1),))
    rejects(lambda: dual(row, other_plan, {x: (-2, 2)}))
    check(dual(row, other_plan, {x: (-2, 2), z: (-2, 2)}).margin == -1)
    rejects(lambda: dual(row, Affine(b, 1), {x: (-2, 2)}))
    rejects(lambda: Affine(a, 1, ((z, 1),)))
    rejects(lambda: dual(row, other, {x: (1, -1)}))
    rejects(lambda: dual(row, other, {x: (-1.0, 2)}))
    boxes = 0
    for i, j, k, l in product(range(-2, 3), repeat=4):
        p = Affine(a, 1, ((x, i), (y, j)))
        q = Affine(a, -1, ((x, k), (y, l)))
        box = {x: (-2, 3), y: (0, F(5, 2))}
        result = dual(p, q, box)
        t = result.weight
        check(0 <= t <= 1)
        corners = [{x: u, y: v} for u, v in product(box[x], box[y])]
        check(min(t*p.at(w)+(1-t)*q.at(w) for w in corners) == result.margin)
        w = dict(result.witness)
        check(max(p.at(w), q.at(w)) == result.margin)
        boxes += 1
    return {"windows": tested, "dual_boxes": boxes, "joined_pairs": verify(c, r),
            "batch_weight": str(joint.weight), "batch_energy": str(joint.energy)}


if __name__ == "__main__":
    print(self_test())
~~~~~~

### File status.json

~~~~~~json
{
  "universal": {
    "rating": "unresolved",
    "attempt_cost": 0
  },
  "tail": {
    "task": {
      "kind": "tail_cover",
      "d": 8,
      "alpha": "7/10",
      "overhead": 289,
      "start": 724,
      "through": 524288
    },
    "implication": {
      "answer": true,
      "conditional": true,
      "first_shell": 724,
      "slope": "2/5",
      "valid_from": 724,
      "needed_through": 524178
    },
    "estimate": "unproved"
  },
  "finite": {
    "through": 524288,
    "four": true,
    "covered": true,
    "windows": [
      {
        "e": 3,
        "answer": true,
        "lower": 1,
        "at": 6,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          1,
          2,
          6
        ]
      },
      {
        "e": 4,
        "answer": false,
        "lower": 0,
        "at": 14,
        "empty": 0,
        "below": 1,
        "gaps": [
          14,
          16
        ],
        "least_rate": [
          0,
          1,
          16
        ]
      },
      {
        "e": 5,
        "answer": true,
        "lower": 2,
        "at": 20,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          2,
          4,
          20
        ]
      },
      {
        "e": 6,
        "answer": false,
        "lower": 0,
        "at": 62,
        "empty": 0,
        "below": 0,
        "gaps": [
          62,
          64
        ],
        "least_rate": [
          1,
          4,
          62
        ]
      },
      {
        "e": 7,
        "answer": true,
        "lower": 1,
        "at": 124,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          2,
          8,
          124
        ]
      },
      {
        "e": 8,
        "answer": true,
        "lower": 1,
        "at": 242,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          2,
          15,
          242
        ]
      },
      {
        "e": 9,
        "answer": true,
        "lower": 3,
        "at": 292,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          7,
          45,
          398
        ]
      },
      {
        "e": 10,
        "answer": true,
        "lower": 5,
        "at": 992,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          10,
          67,
          866
        ]
      },
      {
        "e": 11,
        "answer": true,
        "lower": 8,
        "at": 1994,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          15,
          71,
          1052
        ]
      },
      {
        "e": 12,
        "answer": true,
        "lower": 13,
        "at": 4058,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          17,
          67,
          4072
        ]
      },
      {
        "e": 13,
        "answer": true,
        "lower": 30,
        "at": 8116,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          52,
          194,
          7058
        ]
      },
      {
        "e": 14,
        "answer": true,
        "lower": 50,
        "at": 16274,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          62,
          255,
          15898
        ]
      },
      {
        "e": 15,
        "answer": true,
        "lower": 96,
        "at": 32498,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          130,
          488,
          17008
        ]
      },
      {
        "e": 16,
        "answer": true,
        "lower": 167,
        "at": 65074,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          265,
          879,
          57544
        ]
      },
      {
        "e": 17,
        "answer": true,
        "lower": 296,
        "at": 129968,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          359,
          1203,
          128042
        ]
      },
      {
        "e": 18,
        "answer": true,
        "lower": 546,
        "at": 261722,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          797,
          2507,
          143266
        ]
      },
      {
        "e": 19,
        "answer": true,
        "lower": 1003,
        "at": 523244,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          1313,
          3921,
          499654
        ]
      }
    ],
    "lifts": [
      {
        "task": {
          "kind": "digit_transfer",
          "t": 7,
          "base": 2,
          "depth": 2
        },
        "result": {
          "answer": true,
          "modulus": 3,
          "s": 28,
          "p": 3,
          "child_partner": 53,
          "parent_partner": 11
        }
      },
      {
        "task": {
          "kind": "digit_transfer",
          "t": 8,
          "base": 2,
          "depth": 1
        },
        "result": {
          "answer": true,
          "modulus": 3,
          "s": 17,
          "p": 3,
          "child_partner": 31,
          "parent_partner": 13
        }
      },
      {
        "task": {
          "kind": "digit_transfer",
          "t": 31,
          "base": 2,
          "depth": 6
        },
        "result": {
          "answer": true,
          "modulus": 105,
          "s": 2026,
          "p": 3,
          "child_partner": 4049,
          "parent_partner": 59
        }
      },
      {
        "task": {
          "kind": "digit_transfer",
          "t": 32,
          "base": 2,
          "depth": 7
        },
        "result": {
          "answer": true,
          "modulus": 105,
          "s": 4127,
          "p": 11,
          "child_partner": 8243,
          "parent_partner": 53
        }
      }
    ]
  },
  "parity": {
    "task": {
      "kind": "parity_budget",
      "a": ".17",
      "b": ".382",
      "period": 3,
      "threshold": ".1263"
    },
    "model": {
      "answer": true,
      "floor": "23045296021561194183069260761893974227970151207708343201696392038100608428462871246883917886271837823988399164992/8685925271419598027479168143757917028843554336998468281837471429820463943161090725197936990298330783843994140625",
      "signs": [
        1,
        1,
        -1
      ],
      "worst": "195218309030523916517290718069685916022033216332985870403494909924714120760878659222026243469372275285422801971435546875/1546543636550691248109186123050479098884353873457534955587967742575576549342968555556643269216984231560093417141161689088",
      "rows": [
        [
          1,
          2,
          "35782755587281557327/256000000000000000000",
          "35782755587281557327/256000000000000000000"
        ],
        [
          3,
          0,
          "37465128503617862147/192000000000000000000",
          "37465128503617862147/192000000000000000000"
        ],
        [
          0,
          2,
          "118000/59019",
          "118000/59019"
        ],
        [
          1,
          1,
          "17920/1411",
          "3657121776652390203283826495678899175847218453333799358224448785423938896474400739544778169407770015791595012234022395756349/11467442412151705307871184099053475577819416909518822919687025541080060975218657404184341430664062500000000000000000000000000"
        ],
        [
          2,
          1,
          "38642/9537",
          "0"
        ],
        [
          3,
          1,
          "69984/1203685",
          "0"
        ],
        [
          4,
          0,
          "819200/2166633",
          "0"
        ],
        [
          5,
          0,
          "28125/10690688",
          "0"
        ]
      ],
      "exact_detector": false
    }
  },
  "margin": {
    "answer": true,
    "S_lower": "4867964335536267/1000000000000000",
    "T_upper": "78501705063165957/10000000000000000",
    "J_upper": "2593877029151177/10000000000000000",
    "margin": "25284910543894677469/1000000000000000000000",
    "signed_threshold": "25284910543894677469/500000000000000000000"
  },
  "combined": {
    "conditional": true,
    "switched_floor": "18857581647559383/20000000000000000",
    "corrected_floor": "25284910543894677469/500000000000000000000",
    "population": "7521152106804353/2500000000000000",
    "triple_volume": "257208780776316120569/3072000000000000000000",
    "rate": "44240681919868701686229707/462099585442059448320000000"
  },
  "remaining": "Uniform arithmetic inequality and effective overlap with finite range."
}
~~~~~~

### File strategies.py

~~~~~~python
"""Uniform strategies under partial observations of an unbounded integer play."""
from itertools import product
from math import prod
import arithmetic
import graphs


def _need(ok):
    if not ok:
        raise ValueError("Invalid strategy problem or transcript")


def _sentence(p, formula):
    return {"kind": "arithmetic", "prefix": [["exists", v] for v in p["variables"]],
            "formula": formula}


def _layout(p):
    _need(type(p) is dict and set(p) == {
        "kind", "variables", "legal", "signals", "players", "rules"})
    _need(p["kind"] == "strategies" and all(type(p[k]) is list for k in
          ["variables", "signals", "players", "rules"]))
    _need(arithmetic.recognizes(_sentence(p, p["legal"])))
    for signal in p["signals"]:
        _need(arithmetic.recognizes(_sentence(p, signal)))
    dom, offset = [], []
    players = p["players"]
    for player in players:
        _need(type(player) is dict and set(player) == {"sees", "actions"})
        d, sees = player["actions"], player["sees"]
        _need(type(d) is int and d > 0 and type(sees) is list)
        _need(all(type(i) is int and 0 <= i < len(p["signals"]) for i in sees))
        _need(len(set(sees)) == len(sees))
        offset.append(len(dom))
        dom.extend([d] * (1 << len(sees)))
    tests, scopes = 0, []
    for rule in p["rules"]:
        _need(type(rule) is dict and set(rule) == {"players", "payoffs"})
        P, F = rule["players"], rule["payoffs"]
        _need(type(P) is list and type(F) is list)
        _need(all(type(i) is int and 0 <= i < len(players) for i in P)
              and len(set(P)) == len(P))
        _need(len(F) == prod(players[i]["actions"] for i in P))
        for f in F:
            _need(arithmetic.recognizes(_sentence(p, f)))
        seen = sorted({i for j in P for i in players[j]["sees"]})
        for bits in product((0, 1), repeat=len(seen)):
            vals = dict(zip(seen, bits))
            cond = ["and", p["legal"]]
            for i in seen:
                s = p["signals"][i]
                cond.append(s if vals[i] else ["not", s])
            scope = []
            for j in P:
                code = 0
                for i in players[j]["sees"]:
                    code = 2 * code + vals[i]
                scope.append(offset[j] + code)
            scopes.append((scope, cond, F))
            tests += len(F)
    return dom, scopes, tests


def _graph(dom, scopes):
    return {"kind": "graphs", "domains": dom, "constraints": [
        {"scope": scope, "allowed": []} for scope, _, _ in scopes]}


def bounds(p):
    dom, scopes, tests = _layout(p)
    return {"strategy_entries": len(dom), "integer_queries": tests,
            "bag_assignments": graphs.bound(_graph(dom, scopes))}


def recognizes(p):
    try:
        _layout(p)
        return True
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError):
        return False


def _compile(p, supplied=None):
    dom, scopes, tests = _layout(p)
    graph = _graph(dom, scopes)
    if supplied is not None:
        _need(type(supplied) is list and len(supplied) == tests)
    evidence = []
    for constraint, (scope, cond, F) in zip(graph["constraints"], scopes):
        actions = product(*(range(dom[i]) for i in scope))
        for moves, f in zip(actions, F, strict=True):
            query = _sentence(p, ["and", cond, ["not", f]])
            result = arithmetic.solve(query) if supplied is None else supplied[len(evidence)]
            _need(arithmetic.verify(query, result))
            if not result["answer"]:
                constraint["allowed"].append(list(moves))
            evidence.append(result)
    return graph, evidence


def solve(p):
    if not recognizes(p):
        return None
    graph, checks = _compile(p)
    decision = graphs.solve(graph)
    _need(graphs.verify(graph, decision))
    return {"answer": decision["answer"], "work": len(checks) + decision["work"],
            "certificate": {"checks": checks, "decision": decision}}


def verify(p, result):
    try:
        _need(type(result) is dict and set(result) == {"answer", "work", "certificate"})
        c = result["certificate"]
        _need(type(c) is dict and set(c) == {"checks", "decision"}
              and type(c["checks"]) is list)
        graph, checks = _compile(p, c["checks"])
        d = c["decision"]
        return (graphs.verify(graph, d) and result["answer"] is d["answer"]
                and type(result["work"]) is int
                and result["work"] == len(checks) + d["work"])
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError, AttributeError):
        return False


def examples():
    x = ["mod", {"x": 1}, 1, 2]
    y = ["mod", {"y": 1}, 1, 2]
    odd = ["mod", {"x": 1, "y": 1}, 1, 2]
    even = ["not", odd]

    def task(view):
        return {"kind": "strategies", "variables": ["x", "y"],
                "signals": [x, y], "legal": True,
                "players": [{"sees": [0], "actions": 2},
                            {"sees": view, "actions": 2}],
                "rules": [{"players": [0, 1], "payoffs": [even, odd, odd, even]}]}
    return [(task([1]), True), (task([]), False)]



def information_frontier(problem):
    """Every minimal winning information extension and maximal losing one."""
    from itertools import combinations
    _need(recognizes(problem))
    candidates = [(j, i) for j, a in enumerate(problem["players"])
                  for i in range(len(problem["signals"])) if i not in a["sees"]]
    wins, losses = {}, {}
    for k in range(len(candidates) + 1):
        for extra in combinations(candidates, k):
            s = frozenset(extra)
            if any(old <= s for old in wins):
                continue
            p = dict(problem)
            p["players"] = [dict(actions=a["actions"], sees=list(a["sees"]))
                            for a in problem["players"]]
            for j, i in extra:
                p["players"][j]["sees"].append(i)
            r = solve(p)
            _need(verify(p, r))
            if r["answer"]:
                wins[s] = r
            else:
                losses = {old: z for old, z in losses.items() if not old < s}
                losses[s] = r
    def rows(d):
        return [{"add": [list(t) for t in sorted(s)], "proof": z} for s, z in d.items()]
    edges = [[i for i, t in enumerate(candidates) if t not in s] for s in losses]
    result = {"minimal_winning": rows(wins), "maximal_losing": rows(losses),
              "candidate_order": [list(t) for t in candidates], "edges": edges}
    if edges and wins:
        task = {"kind": "graphs", "task": "catalyst", "vertices": len(candidates),
                "edges": edges, "budget": 1 << len(candidates)}
        proof = graphs.solve(task)
        _need(graphs.verify(task, proof))
        _need(proof["certificate"]["optimum"] == 1 << min(map(len, wins)))
        result["cover"] = proof
    return result


def from_edges(n, edges):
    """One integer and one binary action realize an arbitrary access rule."""
    _need(type(n) is int and n >= 0 and type(edges) is list)
    for e in edges:
        _need(type(e) is list and all(type(i) is int and 0 <= i < n for i in e))
    zero = ["=", {"x": 1}, 0]
    signals = [["or"] + [["=", {"x": 1}, j + 1] for j, e in enumerate(edges) if i in e]
               for i in range(n)]
    return {"kind": "strategies", "variables": ["x"],
            "legal": ["and", [">=", {"x": 1}, 0], ["<=", {"x": 1}, len(edges)]],
            "players": [{"sees": [], "actions": 2}], "signals": signals,
            "rules": [{"players": [0], "payoffs": [zero, ["not", zero]]}]}
~~~~~~

### File tail.py

~~~~~~python
"""Effective transfer from failures with a restricted summand. Conditional only."""
from fractions import Fraction as Q
from math import isqrt
import json


def task(d=8, alpha="7/10", overhead=289, start=724, through=524288):
    return dict(kind="tail_cover", d=d, alpha=alpha, overhead=overhead,
                start=start, through=through)


def parse(t):
    if type(t) is not dict or set(t) != set(task()) or t["kind"] != "tail_cover":
        raise ValueError("invalid transfer task")
    d, c, start, end = (t[k] for k in ("d", "overhead", "start", "through"))
    if (any(type(i) is not int or not 0 <= i <= 10**18 for i in (d, c, start, end))
            or d < 3 or start < 2 or end < 4 or end % 2 or type(t["alpha"]) is not str
            or not 1 <= len(t["alpha"]) <= 48 or
            any(i not in "0123456789./" for i in t["alpha"])):
        raise ValueError("invalid range")
    alpha = Q(t["alpha"])
    if not 0 <= alpha <= 1:
        raise ValueError("invalid exponent")
    return d, alpha, c, start, end


def recognizes(t):
    try:
        parse(t)
        return True
    except (TypeError, ValueError, ArithmeticError, KeyError):
        return False


def bounds(t):
    return dict(law="conditional tail coverage", shell_slope=parse(t)[0]-2)


def solve(t):
    d, alpha, c, start, end = parse(t)
    gap = d-2-d*alpha
    first = isqrt(end-1)  # first unchecked N=end+2
    H = max(start, c//gap+1) if gap > 0 else None
    return dict(answer=H is not None and first >= H, conditional=True,
                first_shell=first, slope=str(gap), valid_from=H,
                needed_through=None if H is None else 2*((H*H+2)//2))


def verify(t, z):
    try:
        d, a, c, start, end = parse(t)
        h, H = z["first_shell"], z["valid_from"]
        if type(h) is not int or not h*h <= end-1 < (h+1)**2:
            return False
        gap = d-2-d*a
        if H is None:
            if gap > 0:
                return False
        elif (type(H) is not int or H < start or H*gap <= c or
              (H > start and (H-1)*gap > c)):
            return False
        return json.dumps(z, sort_keys=True) == json.dumps(solve(t), sort_keys=True)
    except (TypeError, KeyError, ValueError, ArithmeticError):
        return False


def self_test():
    for d in (3, 5, 8, 12):
        for cut in range(2, 35):
            for delta in (-2, 0, 2):
                end = 2*((cut*cut+2)//2)+delta
                t = task(d, "0", (d-2)*(cut-1), 2, max(4, end))
                z = solve(t)
                assert verify(t, z) and z["valid_from"] == cut
                assert z["answer"] == (t["through"]+2 >= cut*cut+3)
                assert not verify(t, dict(z, valid_from=cut+1))
    assert solve(task())["answer"]
    assert not solve(task(overhead=290))["answer"]
    assert not solve(task(alpha="3/4"))["answer"]
    assert not solve(task(start=725))["answer"]
    assert not recognizes(task(through=17))
    return True
~~~~~~

### File tensor.py

~~~~~~python
"""Sparse integer tensors for quadratic certificates. See Tensor.md."""

from math import isqrt


def _require(ok, message):
    if not ok:
        raise ValueError(message)


def _add(table, key, delta):
    value = table.get(key, 0) + delta
    if value:
        table[key] = value
    else:
        table.pop(key, None)


def two_squares(n):
    """Try short Euclidean descents. Accept only a checked identity."""
    if n == 0:
        return (0,0)
    factor = 1
    while n%4 == 0:
        n //= 4
        factor *= 2
    double = n%2 == 0
    m = n//2 if double else n
    if m%4 != 1:
        return None
    for base in (2,3,5,7,11,13,17,19):
        u,v = m,pow(base,(m-1)//4,m)
        if (v*v+1)%m:
            continue
        while v*v>m:
            u,v = v,u%v
        w = isqrt(m-v*v)
        if w*w+v*v==m:
            if double:
                v,w = v+w,v-w
            return factor*v,factor*w
    return None


def _guard(value):
    target = 1+6*value**2
    for d in range(min(4096,isqrt(target//3)+1)):
        pair = two_squares(target-3*d*d)
        if pair is not None:
            b,c = pair
            if b*b+c*c+3*d*d==target:
                return 3*b,3*c,3*d
    return _slow_guard(value)


def _slow_guard(value):
    # The target is one modulo three. The elementary search may be expensive.
    target = 1 + 6 * value**2
    for d in range(isqrt(target // 3) + 1):
        left = target - 3 * d*d
        for c in range(isqrt(left // 2) + 1):
            b = isqrt(left - c*c)
            if b*b + c*c == left:
                return (3*b, 3*c, 3*d)
    raise ArithmeticError("ternary representation missing")


def _expand(terms):
    out = {}
    for left, right, last in terms:
        for i, x in left.items():
            for j, y in right.items():
                for k, z in last.items():
                    _add(out, (i, j, k), x*y*z)
    return out


class RankInstance:
    """Use compile_system to construct. Sparse vector indices start at zero."""

    def __init__(self, nvars, equations, boolean, forbidden, blocks=(), matrix=()):
        self.nvars = nvars
        self.equations = equations + tuple(tuple((v, i, 0) for i, v in enumerate(row, 1))
                                           for row in matrix)
        self.boolean = boolean
        self.forbidden = forbidden
        self.scale = 2 if boolean else 3
        d = nvars if boolean else 4*nvars
        # Matrix index 0 is the pivot, 1 is constant, 2 through d+1 are wires.
        end = d + 2
        forms = [[(1, i, 1), (-1, 1, i)] for i in range(2, end)]
        for equation in equations:
            forms.append([(c*self.scale**((i == 0)+(j == 0)), i+1, j+1)
                          for c, i, j in equation])
        for k in range(nvars):
            i = k + 2
            if blocks:
                continue  # one-hot equations and omitted pairs already force bits
            if boolean:
                forms.append([(1, i, i), (-2, i, 1)])
            else:
                b = 2 + nvars + 3*k
                forms.append([(1, b, b), (1, b+1, b+1), (3, b+2, b+2),
                              (-6, i, i), (-9, 1, 1)])
        first_parameter = end + len(forms)
        for row in matrix:
            forms.append([(v, i, 1) for i, v in enumerate(row, 2)])
        occ = {}
        for h, form in enumerate(forms, end):
            for coefficient, i, j in form:
                _add(occ.setdefault((i, j), {}), h, coefficient)
        self._pairs = {}
        self._units = {}
        self._basis = []
        self._shears = {}
        free = {(i, 0) for i in range(2, end)} | {(0, i) for i in range(2, end)}
        free.update((first_parameter+h, 1) for h in range(len(matrix)))
        for i in range(1, end):
            for j in range(1, end):
                if (i-1, j-1) in forbidden:
                    continue
                offsets = occ.get((i, j), {})
                self._pairs[i, j] = len(self._basis) + 1
                self._basis.append(({i: 1, **offsets}, {j: 1, end: 1}))
                free.add((i, end))
                free.update((h, j) for h in offsets)
        for i, j in sorted(free):
            self._units[i, j] = len(self._basis) + 1
            self._basis.append(({i: 1}, {j: 1}))
        for h, row in enumerate(matrix, first_parameter):
            self._shears[self._units[h, 1]] = {
                self._pairs[i, 1]: -v for i, v in enumerate(row, 2) if v}
        self.r = 1 + len(self._basis)
        self.shape = (end + len(forms), end + 1, self.r)

    def _rest(self, correction):
        for k, (left, right) in enumerate(self._basis, 1):
            last = {k: 1}
            last.update(self._shears.get(k, {}))
            if correction.get(k):
                last[0] = -correction[k]
            yield dict(left), dict(right), last

    def upper(self):
        """A decomposition of length r+1 for every input."""
        return [({0: 1, 1: 1}, {0: 1}, {0: 1}),
                ({0: 1}, {1: 1}, {0: 1}), *self._rest({})]

    def tensor(self):
        """Map (row, column, slice) to nonzero integer entries."""
        return _expand(self.upper())

    def verify(self, terms):
        """Check the full integral tensor equality, irrespective of length."""
        if not isinstance(terms, (list, tuple)):
            return False
        for term in terms:
            if not isinstance(term, (list, tuple)) or len(term) != 3:
                return False
            for v, size in zip(term, self.shape):
                if type(v) is not dict or any(type(i) is not int or not 0 <= i < size
                                              or type(x) is not int for i, x in v.items()):
                    return False
        return _expand(terms) == self.tensor()

    def accepts(self, values):
        values = tuple(values)
        if len(values) != self.nvars or any(type(v) is not int for v in values):
            return False
        if self.boolean and any(v not in (0, 1) for v in values):
            return False
        x = (1,) + values
        return (all(x[i]*x[j] == 0 for i, j in self.forbidden)
                and all(sum(c*x[i]*x[j] for c, i, j in eq) == 0
                        for eq in self.equations))

    def encode(self, values):
        """Turn a satisfying tuple into r outer products."""
        values = tuple(values)
        _require(self.accepts(values), "invalid witness")
        stored = [self.scale*v for v in values]
        if not self.boolean:
            for v in values:
                stored.extend(_guard(v))
        x = {0: 1, 1: 1}
        x.update((i, v) for i, v in enumerate(stored, 2) if v)
        residual = {(i, j): v*w for i, v in x.items() for j, w in x.items()}
        for ij in ((0, 0), (1, 0), (0, 1)):
            _add(residual, ij, -1)
        correction = {}
        for ij, k in self._pairs.items():
            coefficient = residual.get(ij, 0)
            if coefficient:
                correction[k] = coefficient
                left, right = self._basis[k-1]
                for i, v in left.items():
                    for j, w in right.items():
                        _add(residual, (i, j), -coefficient*v*w)
        for ij, coefficient in residual.items():
            correction[self._units[ij]] = coefficient
        return [(x, dict(x), {0: 1}), *self._rest(correction)]

    def decode(self, terms):
        """Verify an arbitrary length-r decomposition and extract its witness."""
        _require(self.verify(terms) and len(terms) == self.r, "invalid short decomposition")
        pivots = [(x, y) for x, y, _ in terms if x.get(0) and y.get(0)]
        _require(len(pivots) == 1, "expected one pivot")
        x, y = pivots[0]
        _require(abs(x[0]*y[0]) == 1, "expected a unit pivot")
        raw = [x[0]*x.get(i+2, 0) for i in range(self.nvars)]
        _require(all(v % self.scale == 0 for v in raw), "invalid scaling")
        values = tuple(v // self.scale for v in raw)
        _require(self.accepts(values), "invalid decoded witness")
        return values


def _pairs(n, pairs):
    result = set()
    for i, j in pairs:
        _require(all(type(x) is int and 1 <= x <= n for x in (i, j)), "bad pair")
        result.update(((i, j), (j, i)))
    return frozenset(result)


def compile_system(nvars, equations, *, boolean=False, forbidden=()):
    """Equations are lists of (c,i,j) for sum c*x[i]*x[j] = 0, x[0] = 1.

    Forbidden pairs (i,j) impose x[i]*x[j] = 0 by omitting matrix entries.
    """
    _require(type(nvars) is int and nvars >= 0 and type(boolean) is bool, "bad domain")
    eqs = tuple(tuple(tuple(term) for term in eq) for eq in equations)
    for eq in eqs:
        for c, i, j in eq:
            _require(all(type(x) is int for x in (c, i, j)) and
                     0 <= i <= nvars and 0 <= j <= nvars, "bad monomial")
    return RankInstance(nvars, eqs, boolean, _pairs(nvars, forbidden))


def choice_tensor(widths, *, forbidden=(), matrix=()):
    """Choose one bit per consecutive block and require matrix times bits = 0."""
    widths = tuple(widths)
    _require(widths and all(type(x) is int and x > 0 for x in widths), "bad blocks")
    rows = tuple(tuple(row) for row in matrix)
    n = sum(widths)
    _require(all(len(row) == n and all(type(v) is int for v in row) for row in rows),
             "bad matrix")
    pairs = set(_pairs(n, forbidden))
    equations = []
    start = 1
    for width in widths:
        block = range(start, start+width)
        pairs.update((i, j) for i in block for j in block if i != j)
        equations.append(((-1, 0, 0),) + tuple((1, i, 0) for i in block))
        start += width
    return RankInstance(n, tuple(equations), True, frozenset(pairs), widths, rows)


def failure_tensor(matrix):
    """Short rank exactly when the nonempty rectangular matrix has a zero column."""
    rows = tuple(tuple(row) for row in matrix)
    _require(rows and rows[0], "empty matrix")
    return choice_tensor([len(rows[0])], matrix=rows)


def self_test():
    """Check sparse reconstruction, arbitrary order, signs and parameter isolation."""
    t = compile_system(2, [[(1, 1, 2), (-6, 0, 0)]])
    assert t.verify(t.upper())
    for witness in ((2, 3), (-3, -2), (1, 6)):
        terms = t.encode(witness)
        assert t.decode(terms) == witness
        x, y, z = terms[0]
        terms[0] = ({i: -v for i, v in x.items()}, y, {0: -z[0]})
        terms.reverse()
        assert t.decode(terms) == witness
        terms[-1][2][0] += 1
        assert not t.verify(terms)
    assert not t.accepts((4, 3))
    assert compile_system(0, []).decode(compile_system(0, []).encode(())) == ()
    b = compile_system(2, [[(1, 1, 0), (1, 2, 0), (-1, 0, 0)]], boolean=True)
    assert b.decode(b.encode((0, 1))) == (0, 1)
    assert not b.accepts((2, -1))
    q = choice_tensor([2, 2], forbidden=[(1, 4)], matrix=[[1, -1, -1, 1]])
    assert q.decode(q.encode((1, 0, 1, 0))) == (1, 0, 1, 0)
    assert not q.accepts((1, 0, 0, 1))
    zero = failure_tensor([[0, 0], [0, 0]])
    assert zero.r == 8*2+2+4
    locations = set()
    for index in range(4):
        data = [[0, 0], [0, 0]]
        data[index//2][index%2] = -7
        t = failure_tensor(data)
        diff = t.tensor()
        for key, v in zero.tensor().items():
            _add(diff, key, -v)
        assert list(diff.values()) == [-7]
        locations.update(diff)
    assert len(locations) == 4
    for mask in range(16):
        data = [[(mask >> (2*i+j)) & 1 for j in range(2)] for i in range(2)]
        t = failure_tensor(data)
        assert t.verify(t.upper())
        for i, witness in enumerate(((1, 0), (0, 1))):
            good = all(row[i] == 0 for row in data)
            assert t.accepts(witness) == good
            if good:
                assert t.decode(t.encode(witness)) == witness
    return True


if __name__ == "__main__":
    print("Tensor checks passed", self_test())
~~~~~~

### File test_goldbach.py

~~~~~~python
"""Independent arithmetic and coverage tests for the Goldbach adapters."""
import json
from copy import deepcopy
from fractions import Fraction as Q
from pathlib import Path
import goldbach as g
import engine
import parity
import transfer
import tail
import rescue
import sieve_search as sieve


def direct():
    for e in range(3, 11):
        lo, hi = 2**(e-3), 5*2**(e-3)
        primes = {i for i in range(2, hi+1) if transfer._prime(i)}
        rough, mistakes, partners = set(), set(), set()
        for m in range(max(lo, 2), hi+1):
            factors, r = [], m
            for p in sorted(primes):
                while r % p == 0:
                    factors.append(p)
                    r //= p
                if r == 1:
                    break
            if factors[0]**3 > m:
                partners.add(m)
            if factors[0]**100 > m**17:
                rough.add(m)
                if len(factors) == 3 and sum(p**500 <= m**191 for p in factors) in (1, 3):
                    mistakes.add(m)
        for n, s, miss, w in g.window(e):
            interval = range(max(lo, n-hi), min(hi, n-lo)+1)
            def count(left, right):
                return sum(p in left and n-p in right for p in interval)
            r = count(primes, primes)
            assert s == count(primes, rough) and w == count(partners, mistakes)
            assert miss == r+count(primes, mistakes) and miss-w <= r
    print("Direct counts through 1024 passed.")


def models():
    for a in ("1/8", ".17", "1/5"):
        for b in ("1/3", ".382", ".49"):
            for d in range(1, 9):
                t = parity.task(a, b, d)
                z = parity.solve(t)
                assert parity.verify(t, z)
                assert not parity.solve(dict(t, threshold=z["worst"]))["answer"]
                assert not parity.verify(t, dict(z, answer=int(z["answer"])))
                z["rows"][0][3] = "-1"
                assert not parity.verify(t, z)
    for a in ("1/9", True, 0.17, "1e-1", "0/0"):
        assert not parity.recognizes(parity.task(a=a))
    for d in (1, 2):
        assert parity.solve(parity.task(period=d))["worst"] == "1"
    z = parity.solve(parity.task())
    assert z["signs"] == [1, 1, -1] and not z["exact_detector"]
    assert Q(".126228") < Q(z["worst"]) < Q(".126229")
    print("72 rational models and boundary tests passed.")


def registry():
    tests = [sieve.examples()[0], parity.task(),
             dict(kind="signed_rescue", e=18, n=132422, minimum=673),
             dict(kind="parity_window", e=4),
             dict(kind="digit_transfer", t=24, base=2, depth=4)]
    for i, t in enumerate(tests):
        r = json.loads(json.dumps(engine.solve(t)))
        assert engine.verify(t, r) and r["answer"] == (i != 3)
        r["evidence"]["test"]["answer"] = not r["answer"]
        assert not engine.verify(t, r)
    assert g.checked(dict(tests[2], minimum=674))["answer"] is False
    assert engine.probe(dict(kind="all_even_prime_pairs"))["rating"] == "unresolved"
    for t in (dict(tests[3], e=True), dict(tests[2], n=132423), dict(tests[2], minimum=True)):
        assert not g.recognizes(t)
    print("Five adapter round trips and rejection tests passed.")


def prefix():
    s = json.loads(Path(__file__).with_name("status.json").read_bytes())
    f = s["finite"]
    assert f["through"] == 524288 and g.verify_prefix(f)
    t = s["tail"]
    assert t["estimate"] == "unproved" and t["task"] == tail.task(through=f["through"])
    assert t["implication"] == g.checked(t["task"]) and tail.self_test()
    assert s["universal"]["rating"] == "unresolved"
    assert g.combine(s["parity"]["model"], s["margin"]) == s["combined"]
    assert s["parity"]["task"] == parity.task()
    assert [2*v["task"]["t"] for v in f["lifts"]] == [14, 16, 62, 64]
    assert sum(w["below"] for w in f["windows"]) == 1
    assert not g.verify_prefix(dict(f, windows=f["windows"][1:]))
    bad = deepcopy(f)
    bad["windows"][0]["answer"] = 1
    assert not g.verify_prefix(bad)
    small = g.status(4)["finite"]
    assert g.verify_prefix(small)
    assert not g.verify_prefix(dict(small, lifts=small["lifts"][:-1]))
    small["lifts"][0]["result"]["p"] = 2
    assert not g.verify_prefix(small)
    print("Finite prefix and repairs passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run without optimization")
    models()
    direct()
    registry()
    prefix()
    assert sieve.self_test()
    print(transfer.self_test())
    for row in rescue.self_test():
        print(row)
    print("Goldbach checks passed.")
~~~~~~

### File transfer.py

~~~~~~python
"""Aligned digit descendants and certificates for genuine prime summands."""

from math import isqrt


LIMIT = 4_000_000


def _prime(n):
    if n < 2 or n % 2 == 0:
        return n == 2
    return all(n % d for d in range(3, isqrt(n)+1, 2))


def _parse(task):
    if type(task) is not dict or set(task) != {"kind", "t", "base", "depth"}:
        raise ValueError("expected kind, t, base and depth")
    t, b, k = (task[key] for key in ("t", "base", "depth"))
    if (task["kind"] != "digit_transfer" or any(type(v) is not int for v in (t, b, k))
            or not (3 <= t <= LIMIT and 2 <= b <= 256 and 1 <= k <= 24)):
        raise ValueError("invalid transfer parameters")
    scale = b**k
    stop = (t+1)*scale
    if stop > LIMIT:
        raise ValueError("descendant interval exceeds finite scan limit")
    modulus = 1
    for r in range(3, isqrt(2*t-3)+1, 2):
        if _prime(r):
            modulus *= r
    low = t*scale
    return t, modulus, range(low + (t-low) % modulus, stop, modulus)


def recognizes(task):
    try:
        _parse(task)
        return True
    except (ValueError, TypeError, KeyError):
        return False


def bounds(task):
    t, modulus, children = _parse(task)
    return dict(law="aligned descendants", modulus=modulus, descendants=len(children),
                max_pairs=(t-2)*len(children), sieve_bytes=2*children.stop)


def _flags(stop):
    flags = bytearray(b"\x01")*stop
    flags[:2] = b"\x00\x00"
    for r in range(2, isqrt(stop-1)+1):
        if flags[r]:
            flags[r*r::r] = bytes(len(range(r*r, stop, r)))
    return flags


def solve(task):
    t, modulus, children = _parse(task)
    if children:
        flags = _flags(2*children.stop)
        for s in children:
            for p in range(3, 2*t-2, 2):
                if flags[p] and flags[2*s-p]:
                    return dict(answer=True, modulus=modulus, s=s, p=p,
                                child_partner=2*s-p, parent_partner=2*t-p)
    return dict(answer=False, modulus=modulus, scanned=len(children))


def verify(task, result):
    """Check positive certificates by trial division and replay a bounded negative."""
    try:
        t, modulus, children = _parse(task)
        if type(result) is not dict or type(result["answer"]) is not bool:
            return False
        if any(type(v) is not int for k, v in result.items() if k != "answer"):
            return False
        if result["modulus"] != modulus:
            return False
        if not result["answer"]:
            return result == solve(task)
        if set(result) != {"answer", "modulus", "s", "p", "child_partner", "parent_partner"}:
            return False
        p, s = result["p"], result["s"]
        return (s in children and 3 <= p <= 2*t-3 and p % 2 == 1
                and result["child_partner"] == 2*s-p and result["parent_partner"] == 2*t-p
                and _prime(p) and _prime(2*s-p) and _prime(2*t-p))
    except (TypeError, ValueError, KeyError, ArithmeticError):
        return False


def self_test():
    positive = dict(kind="digit_transfer", t=24, base=2, depth=4)
    report = solve(positive)
    assert report["answer"] and verify(positive, report)
    assert not verify(positive, dict(report, parent_partner=0))
    assert not verify(positive, dict(report, s=report["s"]+1))
    assert not recognizes(dict(positive, depth=True))
    assert not recognizes(dict(positive, depth=10**50))
    assert not recognizes(dict(positive, t=LIMIT))
    empty = dict(positive, t=100, depth=1)
    failed = solve(empty)
    assert failed["scanned"] == 0 and verify(empty, failed)
    assert not verify(empty, dict(failed, scanned=True))
    total = successful = lifts = 0
    for t in range(3, 81):
        for base in (2, 3, 5):
            for depth in (1, 2, 3):
                task = dict(positive, t=t, base=base, depth=depth)
                out = solve(task)
                assert verify(task, out)
                found = 0
                for s in range(t*base**depth, (t+1)*base**depth):
                    if any((s-t) % r for r in range(3, isqrt(2*t-3)+1, 2) if _prime(r)):
                        continue
                    for p in range(3, 2*t-2, 2):
                        if _prime(p) and _prime(2*s-p):
                            assert _prime(2*t-p)
                            found += 1
                assert bool(found) == out["answer"]
                total += 1
                successful += out["answer"]
                lifts += found
    return dict(example=report, tasks=total, successful=successful, lifts=lifts)


if __name__ == "__main__":
    print(self_test())
~~~~~~

### File prior/Arcs.md

~~~~~~markdown
# Simultaneous bounds for the two signed sums

Let $L=\log X$, $e(t)=\exp(2\pi it)$ and $I=[X/8,5X/8]$. Use $A,B,M$ from [the signed sieve](Signed.md) with either of its rows. The same conclusions below apply to the additional rows in Section 5. All implied constants may depend on fixed parameters. Define
$$
P(\alpha)=\sum_{p\in I}e(p\alpha),\qquad
W_*(\alpha)=\sum_{m\in I}W(m)e(m\alpha),\qquad
G_c(\alpha)=\sum_{j\in I}\lambda(j)e(j\alpha)\sum_{d\mid j}c_d ,
$$
where $p$ ranges over primes, $\lambda(j)=(-1)^{\Omega(j)}$, $|c_d|\ll1$ and $d\le X^\xi$ with $\xi<1/2$. The two coefficients are those of $P G_\alpha$ and $W_* G_\beta$ at frequency $n$, using the respective divisor weights of the signed sieve.

**Unconditional estimate.** Put $Q=\exp(L^{1/3})$. Use the possible exceptional conductor $r\le Q$ from [Theorem 1 on the first sum](First.md). For every fixed $D>0$, outside at most $O_D(XL^{2D+20}/Q)$ targets $X/2<n\le X$,
$$
|A(n)|+|B(n)|\ll_D X/L^D + XL^{12}(n,r)/r . \tag{1}
$$
Delete the last term if there is no exceptional character. Thus apart from the displayed number of exceptions, a Goldbach failure would require $r/(n,r)\le L^{15}$ for large $X$. Such integers belong to the union of multiples of $r/k$ for $k\mid r$, $k\le L^{15}$. This conclusion uses the positive margin of the signed sieve with $M\gg X/L^2$ and $D>2$. The structured set must be kept separate from the numerical exceptional count.

**Under GRH for Dirichlet $L$-functions**, for every fixed $D,\epsilon>0$, the number of targets where either sum exceeds $X/L^D$ in absolute value is
$$
O_{D,\epsilon}(X^{1-b+\epsilon}). \tag{2}
$$
Here $b$ is the lower exponent on the two larger primes in the triple. We use $1/3\le b<2/5$. For the last row in Section 5 this gives $0.613+\epsilon$ as exponent. These bounds concern the signed sums themselves. They are not claims of record bounds for the Goldbach exceptional set.

## 1. Minor arcs at two scales

For $Q\le Y\le X^b$ take the arcs around reduced $h/q$, $q\le Y$, of radii $Y/(qX)$ on the circle. They are disjoint for large $X$. On the complement,
$$
|P(\alpha)|+|W_*(\alpha)|\ll XL^6/\sqrt Y. \tag{3}
$$
Use Dirichlet approximation with denominator limit $\lceil X/Y\rceil$, so $Y<q\le 2X/Y$ and $|\alpha-h/q|\le1/q^2$. The classical Vinogradov–Vaughan bound for the von Mangoldt exponential sum is
$\ll (X/\sqrt q+X^{4/5}+\sqrt{Xq})L^4$
(see Iwaniec and Kowalski, *Analytic Number Theory*, Theorem 13.6, and [the Vaughan identity discussion in Helfgott](https://arxiv.org/pdf/1501.05438#page=27)). Partial summation at comparable endpoints and removal of prime powers give the estimate for $P$.

For $W_*$ count $m=uvw$ with $X^a\le u\le X^b<v,w$ in both orders and divide by two. Ties cost $O(X^{1-b})$ by summing $X/v^2$. Group $u,v$ together, leaving $w$ alone. The product $uv$ determines the two factors by their disjoint ranges. In dyadic blocks of scales $U,V$ one has $UV\asymp X$ and both scales $\gg X^b$. Cauchy–Schwarz, expansion in the second variable and the geometric sum over the interval left in the first give a squared bound
$$
\ll UV\left(U+\sum_{1\le l\le2V}\min(U,\|\alpha l\|^{-1})\right)
\ll UV\left(U+(1+V/q)(U+q\log q)\right).
$$
Indeed on consecutive blocks of length $\lfloor q/2\rfloor$ the points have spacing at least $1/(2q)$. Summing over the dyadic blocks proves (3).

Since $\int|G_c|^2\ll XL^3$ by the divisor square bound, Parseval bounds the sum of squared minor arc coefficients for both products by $O(X^3L^{15}/Y)$. This also holds for any measurable subset of those minor arcs. In particular the same estimate applies to the complement of the wider arcs of radius $Q/X$ with $q\le Q$ used in the first-sum theorem. With $Y=X^b$, this proves the exceptional bound in (2) for the minor part **unconditionally**.

## 2. Pointwise estimate on the narrow range of denominators

For the arcs $q\le Q$, $|\gamma|=|\alpha-h/q|\le Q/X$, the first-sum theorem gives the required pointwise estimate for $P G_c$. For the other product the same expansion works, with the prime integral replaced by a product integral. Indeed all factors of $m$ exceed $Q$. Expand $e(hm/q)$ on units in characters. For a character $\psi$ the sum twisted by $\psi(uvw)$ has the following three cases.

* For the principal character use the volume integral over $u,v,w$ with density $1/(\log u\log v\log w)$ and phase $e(\gamma uvw)$ on the indicated region.
* For a character induced by the exceptional $\chi$, use the same integral multiplied inside by $-(uvw)^{\beta_0-1}$ with $\beta_0$ its real zero.
* All other twists give error only.

In each case the error is $O_T(XQ^{-T})$ for every fixed $T$. To see this use the prime progression formula of [Section 1 of the first-sum argument](First.md) by partial summation in one variable at a time. Use both orders of the large primes with the factor $1/2$, absorbing the ties. For the two fixed variables the free one runs in an interval of scale $X$ divided by their product, at least a fixed power of $X$ whenever nonempty. Thus the exponential saving in $\sqrt L$ applies throughout, absorbing $1+Q$ from the phase, the character expansion and the reciprocal sums over the two other variables. This reasoning works whether those variables already use the continuous densities or still use primes. Both integrals are $\ll X/(1+X|\gamma|)$ by integration in the last variable followed by reciprocal integration in the others.

Consequently the same Gauss factors as in equations (4)–(6) of that argument apply. Only $q=rs$ with $s$ squarefree and coprime to $r$ can give a main term after multiplication by $G_c$. Summing over $h$ gives the same bounds $\sqrt r(s,n)$ and $(q,n)$ for the two phases. Integration and summation give
$$
\left|\int_{\mathfrak M}W_*G_c\,e(-n\alpha)\,d\alpha\right|
\ll XL^{12}(n,r)/r+O_T(XQ^{-T})
$$
at every target, with the same convention if $\chi$ is absent. Together with Section 1 this proves (1).

## 3. Character estimates under GRH

For (2) take $Y=X^b$ and work on the arcs of Section 1. Write $\alpha=h/q+\gamma$, $R_0=1+X|\gamma|$, so $qR_0\ll Y$. In this section a factor $X^\epsilon$ can absorb any fixed log powers by starting with a smaller exponent.

We give details of the GRH input. For $q\le X$, any character $\psi\bmod q$, $|t|\le X^{10}$, and a dyadic interval $J\subset[H,2H]$ with $H$ between fixed positive powers of $X$ and $X$, we use
$$
\begin{aligned}
\sum_{k\in J}\lambda(k)\psi(k)k^{it}&\ll_\epsilon H^{1/2}X^\epsilon,\\
\sum_{p\in J}\psi(p)p^{it}
&=\mathbf1_{\psi\ \mathrm{principal}}\int_J u^{it}\frac{du}{\log u}
+O_\epsilon(H^{1/2}X^\epsilon).
\end{aligned} \tag{4}
$$

Here is a derivation to specify uniformity. In $\Re s>1/2$ replace a principal $L(s,\psi)$ by $(s-1)L(s,\psi)/(s+1)$ and leave the others unchanged. Under GRH this gives a nonvanishing analytic function. Its logarithm, chosen bounded on $\Re s=2$, is $O_\eta(\log X)$ up to height $X^{32}$ on $\Re s\ge1/2+\eta$ by Borel–Carathéodory on discs centered at $2+i\tau$ of radius $3/2-\eta/2$. The needed polynomial growth follows by truncating the Dirichlet series at $X^{80}$, with the integral pole term for zeta and bounded character partial sums for nonprincipal characters. For principal characters omitted Euler factors cost at most a power of $X$. On $\Re s\ge1/2+2\eta$ up to height $X^{31}$ the logarithm is $o_\eta(\log X)$ by the three-lines bound between $1/2+\eta$ and $2$. More explicitly, at height $\tau$ multiply by $\exp((s-i\tau)^2)$ and apply the maximum principle on the rectangle cut at heights $\tau\pm\log X$, dividing by the geometric interpolation between $C_\eta\log X$ and a fixed constant. This yields $O_\eta((\log X)^{1-c_\eta})$ with $c_\eta>0$. Cauchy's estimate also controls the logarithmic derivative away from the pole.

Apply truncated Perron to $L(2s,\psi^2)/L(s,\psi)$ and $-L'(s,\psi)/L(s,\psi)$ with argument shifted by $-it$, starting at $1+1/\log X$, height $X^{25}$, using half-integer endpoints. The truncation error is negligible by summing the usual kernel error against coefficients bounded by $\log(2k)$. Move to $1/2+3\eta$. The estimates just proved give $O(H^{1/2+3\eta}X^{o(1)})$ for the integrals and the only residue is at $1+it$ for the principal prime sum. Partial summation removes the logarithm, and prime powers and endpoint changes are within (4). Choose $\eta$ sufficiently small in terms of $\epsilon$.

For the sharp interval and phase use the Fourier transform in $v=\log(k/X)$ of
$$
\mathbf1_{[\log(1/8),\log(5/8)]}(v)\,e(\gamma X e^v)
$$
convolved in $v$ with a smooth probability kernel of width $X^{-4}$. The replacement costs $O(X^\epsilon)$ in each original sum by the divisor bound, since only boundedly many integer endpoints are affected and the interior phase error is $O(X^{-4}Y)$. Denote the resulting transform by $K(t)$, with Fourier convention $e^{-itv}$. Its tail above $X^{10}$ is negligible to any power by the smoothing. We have
$$
\int |K(t)|\,dt\ll\sqrt{R_0}\log X,\qquad
\int\frac{|K(t)|}{1+|t|}\,dt\ll\frac{\log X}{\sqrt{R_0}},\qquad
\int\frac{|K(t)|}{(1+|t|)^2}\,dt\ll\frac{\log X}{R_0}.
$$
For $|t|\asymp R_0$ use the second derivative bound $O(R_0^{-1/2})$ when $R_0$ is large. Outside this range integration by parts gives $O((R_0+|t|)^{-1})$, with trivial bounds at bounded arguments. The smoothing multiplier is bounded by one. Integrating these bounds gives the three estimates.

## 4. Mean square on the larger arcs under GRH

First, (4) and multiplicative Parseval give
$$
\sum_{h\bmod q}^{*}|G_c(h/q+\gamma)|^2
\ll_\epsilon q X^{1+\xi+\epsilon} R_0 . \tag{5}
$$
For a proof, split $j=dv$, $a_0=(d,q)$, $t_0=(v,q/a_0)$, $v=t_0 w$, $q'=q/(a_0t_0)$. Then $w$ is a unit modulo $q'$. At fixed $d,t_0$ and Mellin frequency, the normalized root mean square over unit numerators $h$ is at most the largest character sum over $w$, by expanding the additive phase on the units modulo $q'$ as in [the first-sum argument](First.md). Its squared character coefficients sum to one and reduction of unit numerators is uniform. The phase multiplier $d/a_0$ is a unit modulo $q'$. By (4) this costs $\ll (X/(dt_0))^{1/2}X^\epsilon$ after restricting $dv$ to a slightly enlarged interval. Indeed $dt_0\le X^{\xi+b}$ with $\xi+b<1$. Use the triangle inequality over $t_0\mid q/a_0$, $d\le X^\xi$ and the Mellin integral. The first transform bound and $\sum_{d\le X^\xi}d^{-1/2}\ll X^{\xi/2}$ give (5).

Next both $F=P,W_*$ satisfy
$$
|F(h/q+\gamma)|\ll_\epsilon X^\epsilon
\left(X^{1-b/2}+\frac{X}{qR_0}\right). \tag{6}
$$
For $P$ this follows by character expansion and (4). The principal integral with coefficient $\mu(q)/\varphi(q)$ is bounded by integration by parts in the original variable. The error costs $\ll X^{1/2+\epsilon}\sqrt{qR_0}$ since the absolute character coefficients sum to at most $\sqrt q$. This fits because $b\le1/2$.

For $W_*$ work in dyadic boxes of scales $U,V,W_0$ for $u,v,w$ with $UV W_0\asymp X$. Allow both orders of $v,w$ and remove ties as before. Fix $u$ and use reduced denominator $q'=q/(u,q)$. Both $v,w$ exceed $q$, hence character expansion applies to their product. After Mellin inversion the two prime variables separate. In (4) the integral main terms have respective bounds $O(V/(1+|t|))$ and $O(W_0/(1+|t|))$ by integration by parts. The product of errors, summed over $u$, costs at most
$$
X^\epsilon U\sqrt{VW_0 q R_0}\ll X^{1-b/2+\epsilon},
$$
since $U\ll X^{1-2b}$. Terms with just one error use only the principal coefficient, of modulus at most one, and the second transform bound. They cost $\ll X^{1+\epsilon}(V^{-1/2}+W_0^{-1/2})\ll X^{1-b/2+\epsilon}$. For the two main terms use the third transform bound and
$$
\sum_{u\asymp U,\ u\ {\rm prime}}\frac1{\varphi(q/(u,q))}
\ll_\epsilon X^\epsilon U/q,
$$
by separating divisors of $q$ and bounding their number by $\tau(q)$. This yields (6).

Integrate $|F G_c|^2$ using (6). The first term costs $\ll X^{3-b+\epsilon}$ by Parseval for $G_c$ and disjointness. The other costs, by (5),
$$
\ll X^{3+\xi+\epsilon}\sum_{q\le Y}\frac1q
\int_{|\gamma|\le Y/(qX)}\frac{d\gamma}{1+X|\gamma|}
\ll X^{2+\xi+2\epsilon}.
$$
The latter exponent is smaller since $\xi+b<1$. Use Section 1 and Parseval again, absorbing log powers into $\epsilon$, to prove (2).

## 5. Two further choices of the weights

The [signed proof](Signed.md) gives $R\ge cM-A/2+B/4$ also for the following choices, with separate coefficients for each row.

| $a$ | $b$ | $\theta$ | $\sigma$ | $c$ | GRH exponent in (2) before $\epsilon$ |
|---:|---:|---:|---:|---:|---:|
| 0.092 | $1/3$ | 0.4999 | 0.4999 | 0.183 | $2/3$ |
| 0.085 | 0.387 | 0.499 | 0.499 | 0.003 | 0.613 |

The [rational enclosures](Tests.md) check the same integral margin $V-J/(2\sigma)$ as before. Both choices have $4<\theta/a<6$, $1<(\theta-b)/a<3$ and $a+2b<1$. The repeated-factor correction has exponent $\sigma+(1-a)/2<1$. The fixed gaps below one half permit the same ordinary distribution arguments. In the first new row it suffices that $2A-B<0.732M$. This threshold is attached to changed weights. Comparing it directly with the old numerical threshold would not measure the extent of pointwise cancellation.

The best exponent here controls only the **number** of exceptions under GRH, and only the minor part without GRH. Neither estimate rules out one exceptional even number. A uniform lower bound for the full prime-pair count does not follow.
~~~~~~

### File prior/Bilinear.md

~~~~~~markdown
# Excesses forced in prime-product rectangles by a missing Goldbach sum

For each sufficiently large even target, we give two tests using **only composite complements**. If Goldbach fails, both tests must detect an excess, in every allowed interval and progression. One test uses products of two or three primes. The other allows four and requires a larger excess. The proof switches the sieve between the prime summand and the factors of its complement. It does not rule out simultaneous excesses.

## Statement

Fix $A>0$. Let $n$ be even, $L=\log n$, $I\subset[n/4,3n/4]$ an interval of length $H\ge n/L^A$, and $b\bmod d$ a class with $d\le L^A$ and $(b(n-b),d)=1$. Write $R$ for the number of primes $p\in I$, $p\equiv b\bmod d$, for which $n-p$ is prime. Use the scale

$$
B=\frac{\mathfrak S(nd)H}{\varphi(d)L^2},\qquad
\mathfrak S(N)=2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{\substack{r>2\\r\mid N}}\frac{r-1}{r-2},
$$

where $r$ runs over primes. Put $a=1/6$, $y=n^a$ and $\eta=L^{-2A-5}$.

For $2\le k\le5$, partition $[y,\infty)$ and $[y^{k-1},\infty)$ respectively into consecutive half-open intervals of ratio $1+\eta$. Keep the rectangles $T$ of this grid meeting $n-uv\in I$, including the index $k$ in the label $T$. Let $\beta_j(v)$ count ordered expressions of $v$ as a product of $j$ primes at least $y$. Define

$$
w_T(m)=\frac1{k!}\sum_{\substack{uv=m\\(u,v)\in T}}
\beta_1(u)\beta_{k-1}(v),\qquad
M_T=\frac{\mathfrak S(nd)}{\varphi(d)L}\sum_m w_T(m),
$$

$$
Y_T=\sum_m w_T(m)\,{\bf1}_{n-m\ {\rm prime}}\,
{\bf1}_{n-m\equiv b\bmod d}.
$$

The scale $M_T$ is computable from the factors alone. The count $Y_T$ uses the entire rectangle, including its boundary spill beyond $I$. Every product in the rectangles lies in $n-I$ enlarged at both ends by $O(\eta n)$. Unique factorization gives $\sum_T w_T(m)\le1$, since each ordered prime list occurs at most once. In particular the spill costs $O(\eta n+1)=o(B)$ even in aggregate.

**Theorem.** For all sufficiently large $n$, if $R\le 0.001B$, then both rows hold.

| Included $k$ | Test for a rectangle | Sum of $M_T$ over rectangles passing the test |
|---|---|---|
| $2,3$ | $Y_T>1.07 M_T$ | $>0.004 B$ |
| $2,3,4$ | $Y_T>1.16 M_T$ | $>0.004 B$ |

In either row a positive proportion of all included rectangles pass. Thus a proof that **one** row fails for **one** allowed block per target would give $R>0.001B$ there. The theorem holds pointwise in $n$, with no exceptional set of targets or logarithmic moduli.

**Individual factors.** Both rows also hold when rectangles are replaced by individual columns $(k,v)$. More precisely, for each $v$ with $\beta_{k-1}(v)>0$, take

$$
M_{k,v}=\frac{\mathfrak S(nd)\beta_{k-1}(v)}{\varphi(d)L\,k!}
\sum_{\substack{u\ge y,\ u\ {\rm prime}\\ n-uv\in I}}1,\qquad
Y_{k,v}=\frac{\beta_{k-1}(v)}{k!}
\sum_{\substack{u\ge y,\ u\ {\rm prime}\\ n-uv\in I}}
{\bf1}_{n-uv\ {\rm prime}}{\bf1}_{n-uv\equiv b\bmod d}.
$$

In either row, for its indicated indices and multiplier $h$, failure of $R>0.001 B$ forces

$$
\sum_{(k,v):\,Y_{k,v}>hM_{k,v}} M_{k,v}>0.004 B,\qquad
\sum_{(k,v):\,Y_{k,v}>hM_{k,v}}\frac1v>0.001.
$$

For example, the first row tests a single prime or semiprime $v$ at a time, with primality required simultaneously of $u$ and $n-vu$.

## Two sieve estimates

Let $S$ count primes in the same interval and class as in $R$ whose complement has no prime factor below $y$. We prove

$$
S\ge(4\log 2-o(1))B,\qquad
\sum_{T\in\mathcal C}Y_T\le (4+o(1))\sum_{T\in\mathcal C} M_T+o(B) \tag{1}
$$

uniformly for **every** subset $\mathcal C$ of rectangles, including a subset selected using the $Y_T$.

Use the [Rosser–Iwaniec linear sieve, Kumchev §5.7.2, (5.108)–(5.117)](https://tigerweb.towson.edu/akumchev/distributionofprimesnotes.pdf#page=107) with level $D=\sqrt n\exp(-\sqrt L)$. The sieving primes are $r\nmid nd$ with density $1/(r-1)$. The dimension-one upper product condition follows by comparison with all odd primes and Mertens' theorem. At each fixed $0<t<1$,

$$
\prod_{\substack{r<n^t\\r\nmid nd}}\left(1-\frac1{r-1}\right)
=(1+o(1))\frac{e^{-\gamma}\mathfrak S(nd)}{tL}.
$$

Indeed divide by the Mertens product over all primes below $n^t$. The omitted prime divisors of $nd$ above that cutoff have reciprocal sum $O(L/n^t)$. Write $s=\log D/(tL)$.

For $S$ sieve $p$ by $p\equiv n\bmod r$. Divisors of $d$ are excluded by admissibility and a prime dividing both $n$ and $n-p$ must equal $p>y$. For squarefree $e$ built from sieving primes the combined test is a reduced class modulo $de$. The main term is $\int_I dx/\log x$ divided by $\varphi(d)\varphi(e)$. The [Bombieri–Vinogradov theorem, Harper, Theorem 7.1](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) and partial summation at the endpoints give summed absolute error $O_{A,C}(nL^{-C})$ over $e\le D$ for every $C$, since $dD$ is below $\sqrt n$ divided by any fixed log power. At $t=a$ we have $s\to3$. The lower sieve function $2e^\gamma\log(s-1)/s$ gives the first bound in (1).

For the second bound put $w=\sum_{T\in\mathcal C}w_T$. We need the estimate

$$
\sum_{q\le dD}\max_{(c,q)=1}
\left|\sum_{m\equiv c\bmod q}w(m)-\frac1{\varphi(q)}\sum_m w(m)\right|
\ll_{A,C} n L^{-C}. \tag{2}
$$

Apply the [general Bombieri–Vinogradov theorem, Tao, Notes 3, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) separately on each rectangle. Its two sequences are bounded by $1$ and $(k-1)!$ before normalization. Their size parameters are the two upper endpoints, each at least $n^a$ and with product comparable to $n$. These satisfy the size and second moment conditions. The prime sequence satisfies the required [Siegel–Walfisz estimate](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) by subtraction at its two endpoints. Excluding primes dividing an additional integer up to $n$ costs $O(L)$, and for moduli beyond any sufficiently large log power the trivial progression bound and $q/\varphi(q)\ll\log(2q)$ suffice. Summing absolute errors over at most $O((L/\eta)^2)$ rectangles preserves arbitrary log savings and proves uniformity in the selected subset.

The theorem first restricts the mean to $(m,q)=1$. As $w\le1$ is supported on numbers with prime factors at least $y$, the total correction is

$$
\ll n\sum_{r\ge y}\frac1r\sum_{\substack{q\le dD\\r\mid q}}\frac1{\varphi(q)}
\ll n L/y,
$$

using $\varphi(rh)\ge\varphi(r)\varphi(h)$ and $\sum_{h\le n}1/\varphi(h)\ll L$ by the Euler product. This proves (2).

Now sieve $n-m$ in the weighted sequence $m\equiv n-b\bmod d$. The additional condition $m\equiv n\bmod e$ again yields one reduced class modulo $de$, so (2) supplies the remainder with initial mass $\sum_m w(m)/\varphi(d)$. All primes $n-m$ here exceed $n^{1/5}$. Taking $t=1/5$ gives $s\to5/2$ and upper sieve function $2e^\gamma/s$. This gives the second bound in (1), since $B\gg n/L^{2A+2}$.

**Uniform selection of columns.** For any set of selected $(k,v)$, use all retained rectangles and replace the second sequence in each by
$\beta_{k-1}(v){\bf1}_{(k,v)\ {\rm selected}}$ on its interval. This preserves its second moment bound. In Theorem 16 the Siegel–Walfisz hypothesis is needed only on the other sequence, here the prime variable $u$. Thus the same upper bound holds with a single application per rectangle, regardless of how many columns were selected. On restricting back to $n-uv\in I$, the counted side can only decrease. The main term changes by $O((1+\eta n)\mathfrak S(nd)/(\varphi(d)L))=o(B)$ by the spill estimate. This proves (1) for arbitrary column selections as well.

## Total mass and excess

For each $k$,

$$
\sum_{T\text{ of index }k}M_T\le(J_k+o(1))B,\qquad
J_k=\frac1{k!}\int_{\substack{t_i\ge a\\ \sum_{i<k}t_i\le1-a}}
\frac{\prod_{i<k}dt_i/t_i}{1-\sum_{i<k}t_i}. \tag{3}
$$

Indeed fix the first $k-1$ primes $r_i$ of the ordered list, with product $P$ and $t_i=\log r_i/L$. The final prime belongs to the enlarged product interval divided by $P$. Its endpoints are comparable to $n/P\ge y$ whenever a tuple occurs, since all products are below $n$. Its length is $(1+o(1))H/P$. The prime number theorem with arbitrary log savings bounds the prime count by

$$
(1+o(1))\frac H{PL(1-\sum_{i<k}t_i)}.
$$

This is uniform because the relative length is $\gg L^{-A}$. Summing the reciprocal prime weights gives (3) by Mertens' formula, first on fixed subintervals in each $t_i$ and then by Riemann approximation on the simplex with boundary of measure zero.

Since $y^6=n$, the composites in $S$ have two through five prime factors with multiplicity. Except for repeated factors, each contributes exactly one to the corresponding sum of $Y_T$. Repetitions cost $O(\sum_{r\ge y} n/r^2)=o(B)$. For either row let $j$ be its largest index, $h$ its multiplier, and $W$ the mass of passing rectangles. Bound failing rectangles directly by $h M_T$, and use (1) on the union of passing and higher-index rectangles. Then

$$
(4\log 2-o(1))B\le R+
\left(h\sum_{k=2}^j J_k+4\sum_{k=j+1}^5J_k\right)B
+(4-h)W. \tag{4}
$$

The bounds below imply that $R\le0.001 B$ and $W\le0.004 B$ contradict (4) for either row.

For columns the proof of (4) is identical, since the total masses in (3) can only decrease upon trimming the boundary and every desired ordered list is retained. If $M_{k,v}>0$, then $n/v\ge y$. Before truncation at $y$ the interval for $u$ has length $H/v$ and endpoints comparable to $n/v$. The prime number theorem gives at most $(6+o(1))H/(vL)$ primes there, uniformly as before. Since $\beta_{k-1}(v)/k!\le1/k\le1/2$, we have $M_{k,v}\le 4B/v$ for large $n$, proving the reciprocal sum claim.

To see the proportion assertion, the first coordinate has $O(L/\eta)$ intervals and each fixes at most $O(H/(\eta n))$ possible second intervals by the product range. For a rectangle with lower endpoints $U,V$, its first sequence has mass $O(\eta U/L)$ by the prime number theorem. Its second has mass $O(\eta V/L)$ by fixing $k-2$ primes, counting the last in a relative interval of length $\eta$, and using $\sum_{y\le r\le n}1/r=O(1)$. Hence $M_T\ll B\eta^2 n/(HL)$ as $UV\asymp n$. The required mass takes $\gg HL/(\eta^2 n)$ rectangles.

## Checking the constants

We use $4\log 2>2.7725$ and

$$
J_2=\log5<1.610,\quad J_3<0.684,\quad J_4<0.075,\quad J_5\le1/960.
$$

For $J_5$ the volume is $(1-5a)^4/4!$ and the product of all five coordinates, including the residual coordinate, is at least $a^4(1-4a)$ by concavity of the logarithm and evaluation at the vertices. For $J_3,J_4$ integrate a pair of coordinates of total $x$ using $\int_a^{x-a}dt/(t(x-t))=2\log(6x-1)/x$. Pairing twice for $J_4$ gives

$$
J_3=\frac13\int_{1/6}^{2/3}\frac{\log(5-6t)}{t(1-t)}\,dt,\qquad
J_4=\frac16\int_{1/3}^{2/3}\frac{\log(6t-1)\log(5-6t)}{t(1-t)}\,dt .
$$

The following Python check takes the larger endpoint value of each nonnegative numerator factor and the smaller endpoint value of the concave denominator on every subinterval. It rounds upward in units of $10^{-14}$, using the first twenty terms of $2\operatorname{atanh}((x-1)/(x+1))$ and a geometric upper bound on the tail for $\log x$. The lower bound for $4\log 2$ simply drops the positive tail.

```python
"""Upper sums for the bilinear sieve criterion. All rounding is outward."""
from fractions import Fraction as F

U = 10**14


def up(x, y):
    assert x >= 0 and y > 0
    return (x + y - 1) // y


def log_upper(a, b):
    c, d = a - b, a + b
    assert 0 <= c < d
    v, total = up(U*c, d), 0
    for i in range(20):
        total += up(2*v, 2*i+1)
        v = up(v*c*c, d*d)
    return total + up(2*v*d*d, 41*(d*d-c*c))


N = 16384
J3 = J4 = 0
for i in range(N):
    a, b = N+3*i, 6*N
    w = min(a*(b-a), (a+3)*(b-a-3))
    J3 += up(b*log_upper(5*b-6*a, b), w)
    a, b = N+i, 3*N
    w = min(a*(b-a), (a+1)*(b-a-1))
    f, g = log_upper(6*(a+1)-b, b), log_upper(5*b-6*a, b)
    J4 += up(b*f*g, 6*U*w)

lower = sum(F(8, (2*i+1)*3**(2*i+1)) for i in range(8))
J2 = log_upper(5, 1)
print(J2, J3, J4)
assert lower > F(27725, 10000)
assert J2 < 1610*U//1000
assert J3 < 684*U//1000
assert J4 < 75*U//1000
for j, h, tail, volume in [(3, 107, F(75, 1000), 2294), (4, 116, 0, 2369)]:
    gap = lower - 4*(tail + F(1, 960)) - F(h*volume, 100000)
    print(j, gap*10**6//1)
    assert gap > F(1, 1000) + (4-F(h, 100))*F(4, 1000)
```
~~~~~~

### File prior/Checks.md

~~~~~~markdown
# Finite checks

Save each block under its indicated filename and run with Python 3.10 or later with assertions enabled. The [concentration enclosure](Concentration.md) and [earlier checks](EarlierChecks.md) are provided separately. The single missing sum example uses modified finite parameters as described in [the common-set proof](Shared.md). The missing sum is for substitute sets only.

## Lower margins for the signed sieve

signed.py

~~~python
"""Rational enclosures for the two signed sieve inequalities."""
from fractions import Fraction as Q

Z = 10**12
N = 4096


def ceildiv(p, q):
    assert p >= 0 and q > 0
    return (p+q-1)//q


def log_upper(x):
    # Bound log x by expanding 2 atanh((x-1)/(x+1)).
    a, b = x.numerator-x.denominator, x.numerator+x.denominator
    assert 0 <= a < b
    z, accum = ceildiv(Z*a, b), 0
    for i in range(28):
        accum += ceildiv(2*z, 2*i+1)
        z = ceildiv(z*a*a, b*b)
    return Q(accum+ceildiv(2*z*b*b, 57*(b*b-a*a)), Z)


def log_lower(x):
    v = (x-1)/(x+1)
    assert 0 <= v < 1
    return sum(2*v**(2*i+1)/(2*i+1) for i in range(20))


def bound(a, b, theta, sigma, margin):
    s = theta/a
    r = s-1
    assert 4 < s < 6 and 1 < (theta-b)/a < 3 and b >= Q(1, 3)
    assert 1-2*b > a and r < 5
    dv, du = (r-3)/N, (1-2*b-a)/N
    K = J = 0
    for i in range(N):
        v = 2+i*dv
        K += log_upper(v+dv-1)/v*log_upper((1+v)*(r-v)/r)
        u = a+i*du
        J += log_upper((1-b-u)/b)/(u*(1-u))
    K *= dv
    J *= du
    V = (log_lower(r*(theta-b)/b)-K)/(2*theta)
    print("Level pair", theta, sigma, "lower margin in millionths",
          (V-J/(2*sigma))*10**6//1)
    assert V-J/(2*sigma) > margin


bound(Q(9, 100), Q(1, 3), Q(48, 100), Q(48, 100), Q(32, 1000))
bound(Q(19, 200), Q(7, 20), Q(499, 1000), Q(3, 8), Q(15, 1000))
~~~

## One missing sum in a finite interval

shared.py

~~~python
"""One finite example. Uses a wider window and global damping for small X.

The existence tests are exact integer bit operations. Sampling uses floats.
The experiment does not estimate constants in the asymptotic theorem.
"""

from math import exp, isqrt, log, prod, sqrt
from random import Random

X = 1 << 20
L = log(X)
T = L ** (1/3)
E = X // 8   # replaces X exp(-T/4), which exceeds X/2 here
Q = sqrt(X)*exp(-0.9*T)
z = exp(L**(1/8))
rng = Random(90523)

prime = bytearray([1]) * (X+1)
prime[:2] = bytes(2)
for q in range(2, isqrt(X)+1):
    if prime[q]:
        prime[q*q::q] = bytes(1+(X-q*q)//q)
small = [q for q in range(2, int(z)+1) if prime[q]]
V = prod(1-1/q for q in small)
R = [r for r in range(2, isqrt(X)+1) if prime[r]
     and sqrt(X)*exp(-3*T/4) <= r <= sqrt(X)*exp(-T/2)]
D = sum(1/r for r in R)
W = {}
for r in R:
    for s in range((E+r-1)//r, (X-E)//r+1):
        if prime[s]:
            m = r*s
            assert s > r > Q and m not in W and not prime[m]
            W[m] = log(s)/(D*log(m))


def marginal(u):
    m = X-u
    if any(u % q == 0 for q in small) or prime[m] or 2*u == X:
        return 0.0
    return (1+W.get(m, 0.0))/(V*log(u))


pairs = [(u, marginal(u), marginal(X-u)) for u in range(E, X//2)]
scale = min(1.0, 0.97/max(a+b for _, a, b in pairs))
labels = []
for u, a, b in pairs:
    assert 0 <= scale*(a+b) <= 1
    t = rng.random()
    if t < scale*a:
        labels.append(u)
    elif t < scale*(a+b):
        labels.append(X-u)
A = set(labels)
assert len(A) == len(labels)
assert all(X-u not in A and not prime[X-u] for u in A)
assert all(u % q for u in A for q in small)


def bits(values):
    data = bytearray(1+X//8)
    for v in values:
        data[v//8] |= 1 << (v % 8)
    return int.from_bytes(data, 'little')


def missing_even(other):
    # Bit n in covered is present exactly when some u+v equals n.
    covered = 0
    for u in labels:
        covered |= other << u
    mask = (((1 << (X+2))-1)//3) << (X//2)
    return mask & ~covered


print("X", X, "labels", len(A), "products", len(W), "scale", round(scale, 6))
for n in range(X-4, X+5, 2):
    print(n, "mixed", sum(prime[n-u] for u in A), "self", sum(n-u in A for u in A))
mixed = missing_even(bits(q for q in range(2, X+1) if prime[q]))
own = missing_even(bits(labels))
print("Missing even sums in [X/2,3X/2]", mixed.bit_count(), own.bit_count())
assert mixed == own == 1 << X
~~~

## Sieve shells and divisibility

sharper.py

~~~python
"""Exact finite checks for the shell inequalities and the support restrictions."""

from itertools import combinations, product
from math import comb, prod


def shells():
    checked = 0
    for s in range(1, 5):
        for counts in product(range(16), repeat=3):
            upper = []
            gap = []
            for j, count in enumerate(counts):
                k = 2 * (s + j)
                upper.append(sum((-1)**i * comb(count, i) for i in range(k + 1)))
                gap.append(comb(count, k + 1))
            hi = prod(upper)
            lo = hi - sum(g * prod(upper[:j] + upper[j+1:])
                          for j, g in enumerate(gap))
            assert lo <= int(sum(counts) == 0) <= hi
            checked += 1
    return checked


def support():
    n = 2**18
    least = list(range(n + 1))
    for i in range(2, n + 1):
        if least[i] == i:
            for multiple in range(i*i, n + 1, i):
                if least[multiple] == multiple:
                    least[multiple] = i
    omega = [0] * (n + 1)
    for i in range(2, n + 1):
        omega[i] = omega[i // least[i]] + 1
    # Toy cutoff 5, medium window (7,49]. Enumerate all eligible labels.
    medium = [r for r in range(8, 50) if least[r] == r and n % r]
    pairs = [r*t for r, t in combinations(medium, 2)]
    counts = {}
    for p in range(n//4, 3*n//4 + 1):
        if least[p] <= 5 or omega[n-p] % 2:
            continue
        divisors = [r for r in medium if p % r == 0]
        d = sum(p % a == 0 for a in pairs)
        assert d == comb(len(divisors), 2)
        if d:
            assert 3 <= omega[p] and 5**omega[p] < n
            assert omega[n-p] >= 2 and least[n-p] < n-p
            assert prod(divisors) > 7**2
            counts[omega[p]] = counts.get(omega[p], 0) + 1
    assert counts
    return dict(sorted(counts.items()))


if __name__ == "__main__":
    print("Shell patterns checked", shells())
    print("Eligible labels by first factor count", support())
~~~
~~~~~~

### File prior/Concentration.md

~~~~~~markdown
# A lower sieve above the fourth root and concentration of prime factors

Fix $A>0$. Let $n$ be even, $L=\log n$, and $I\subset[n/4,3n/4]$ an interval of length $H\ge n/L^A$. Use the scale

$$
M=\frac{\mathfrak S(n)H}{L^2},\qquad
\mathfrak S(n)=2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{\substack{r>2\\r\mid n}}\frac{r-1}{r-2}
$$

with prime indices. For $p\in I$ prime write $m=n-p$ and count $p$ in $S(a)$ when all prime factors of $m$ are at least $n^a$. Write $R$ for the number with $m$ prime. Let

$$
J(m)=\sum_{r^v\parallel m}v\left(\frac{\log r}{\log m}\right)^2
$$

and let $\bar J(a)$ be its average in $S(a)$. We impose no progression condition on $p$.

**Theorem.** At every sufficiently large even $n$, uniformly in $I$,

* $S(1/4)>0.302M$ and $S(0.259)>0.013M$.
* More than $0.01M$ primes counted by $S(0.23)$ have $\Omega(m)\le2$, counting factors with multiplicity.
* For any $a=1/4+o(1)$,

$$
0.337<\bar J(a)\le 0.6184+0.389\,R/S(a)
$$

for all sufficiently large $n$ along that choice of cutoffs.

In particular $\bar J(a)\ge0.619$ suffices for a prime pair. The lower estimate on the actual average leaves a gap. The second conclusion also permits all its complements to be semiprimes.

## 1. Lower sieve

We prove, for every fixed $0.199\le a\le0.259$,

$$
\frac{S(a)}M\ \ge\ 0.3028+4\log\frac{1/2-a}{a} \tag{1}
$$

eventually. We use the terminal estimates and comparison functions of the [hybrid upper sieve, Sections 1–5](Hybrid.md), reversing which depths of the recursion require upper bounds. We detail the changes because the initial cutoff and the stopped regions are different.

Set

$$
c=0.546,\quad q=0.597,\quad b=0.49975,\quad Z=0.199=q/3 .
$$

First sift to $n^Z$. Fix a small $h>0$. A prefix consists of primes $r_1>\cdots>r_k\ge n^h$ below $n^Z$ coprime to $n$, with $t_i=\log r_i/L$, $P=\prod r_i$, $s_i=\sum_{j\le i}t_j$, $s=s_k$, $s_0=0$. Write $T(P,t)$ for the count with $P\mid m$ and no prime divisor of $m/P$ below $n^t$ coprime to $n$. All divisors of $n$ below our cutoffs are automatically excluded from $m$ since a prime common to $n,m$ must equal $p$. Starting with $T(1,Z)$ expand

$$
T(P,t)=T(P,h)-\sum_{\substack{n^h\le r<n^t\\r\ {\rm prime},\ r\nmid n}}
T(Pr,\log r/L)
$$

by the least eligible prime factor. The sign at depth $k$ is $(-1)^k$.

1. At positive even depth discard a call if $s_{k-1}+3t_k\ge c$. Its sign is positive.
2. At odd depth stop if $s_{k-1}+3t_k>q$. Estimate this negative term by an upper bound on its count.
3. Expand all other calls. Each expansion contributes its signed terminal count at $h$.

There is no stop at depth one since $3Z=q$. At a retained even depth $s+2t_k<c$. At odd depth at least three the preceding even test gives $s+t_k<c$. Thus every expanded prefix has $s<c$. At each stop,

$$
s+2t_k>q,\qquad t_k>q-c,\qquad s<2c-q=0.495<b .
$$

Here are the inputs to the comparison. Integrals on prefixes use $d\mu_k=\prod_i dt_i/t_i$. Each term below is summed over the indicated prefix region and normalized by $M$.

* At a stop the upper bound is the integral of $2/(b-s)$, plus $o(1)$. Indeed the [quadratic sieve calculation](Pointwise.md) with divisor $P$ and support $n^{(b-s)/2}$ applies below $n^{t_k}$. Its main term per prefix is $(1+o(1))2M/((b-s)P)$ since all factors of $P$ exceed $n^h$ up to equality. The [Bombieri–Vinogradov estimate](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) to $n^b$ absorbs fixed divisor powers by Cauchy–Schwarz as in that calculation. The prime reciprocal sums give $d\mu_k$.
* An expanded terminal count without its sign equals the integral of $e^{-\gamma}(1+O(\exp(-1/\sqrt h)))/h$, up to $o(1)$ in the sense of upper and lower bounds. Use Section 3 of the hybrid sieve with its auxiliary divisor fixed to $1$. The two small-prime weights there have support $n^{\sqrt h}$, bounded logarithmic coefficients and relative main term errors $O(\exp(-1/\sqrt h))$. On a fixed sufficiently fine box each expanded prefix satisfies $s_{i-1}+3t_i\le0.5972$ at upper endpoints. Hence in any splitting into three capacities of total at least $0.5973$, the ordered factors fit successively by taking a largest remaining capacity. The small-prime weight then fits since $s<c$ up to mesh error. Each grouped convolution has at most $k!$ assignments of the large primes and the remaining small-prime part is determined. Thus after scaling by a log power the weights are triply well-factorable. Boundary boxes can be enlarged using positivity for the actual counts and the upper weight, with vanishing limiting mass as the mesh shrinks.

For both inputs use subtraction at the endpoints $X$ of $I$. In the second input [Lichtman, Theorem 1.7, (1.7)](https://arxiv.org/pdf/2309.08522#page=4) allows residue $n<X^{1+\epsilon}$ and level $X^{153/256-\epsilon}\ge n^{0.5973}$ for fixed sufficiently small $\epsilon>0$ and all large $n$. The estimates for the weighted discrepancies at each endpoint save arbitrary log powers. The population term $\pi(I)\sim H/L$ follows from the prime number theorem with log savings. Consequently the normalization and errors above hold even for the shortest indicated intervals. Endpoint conventions can change counts by at most two in the original problem. At fixed $h$ take the large-$n$ limit before refining the boxes.

For clarity, use the comparison functions of Section 4 of the hybrid sieve,

$$
U(d,t)=e^{-\gamma}F(d/t)/t,\qquad V(d,t)=e^{-\gamma}f(d/t)/t
$$

with the linear sieve functions $F,f$. The identity
$V(d,t)=V(d,h)-\int_h^t U(d-v,v)\,dv/v$ holds for $d>2t$, and the analogous identity with $U,V$ exchanged holds for $d>t$. Start with $V(c,Z)$ since $c>2Z$. At even depth use $V(c-s,t_k)$, at odd depth $U(c-s,t_k)$ with negative sign. The discarded even terms vanish since $f(u)=0$ through $u=2$. For all expanded calls the respective identity applies by the prefix inequalities. At $h$ the actual signed terminal values are bounded below by the comparison values up to the stated errors since $f\le1\le F$. The total terminal error after integration is

$$
\ll h^{-1}e^{-1/\sqrt h}\sum_{k\ge0}\frac{\log^k(Z/h)}{k!}=o_{h\to0}(1).
$$

At a stop $1<(c-s)/t_k<2$, hence $U(c-s,t_k)=2/(c-s)$. The entire loss is bounded above by the sum $E$ of the stopped integrals of

$$
\Delta(s)=\frac{2}{b-s}-\frac{2}{c-s}
$$

against $d\mu_k$. Sending $h$ to zero gives

$$
\liminf\frac{S(Z)}M\ge \frac2c\log(c/Z-1)-E .
$$

Finally remove the cases whose least factor has exponent $Z\le t<a$. The same quadratic upper sieve at that single factor, with level exponent $b'$ tending to $1/2$ from below, costs at most

$$
\int_Z^a\frac2{1/2-t}\frac{dt}t
=4\log\frac{1/2-Z}{Z}-4\log\frac{1/2-a}{a}
$$

in the limit. The support condition holds since $3Z>1/2$. The enclosure in Section 4 proves (1).

## 2. Switching to products

For $k=2,3,4$ use coordinates $t_i=\log r_i/L$ on ordered products of $k$ primes. The limiting coordinates sum to one since $\log m=L+O(1)$. For a fixed region of the simplex $t_i\ge a$ with boundary of measure zero, the upper bound for the count of ordered tuples divided by $k!$, normalized by $M$, is

$$
\frac4{k!}\int\frac{dt_1\cdots dt_{k-1}}{t_1\cdots t_k}+o(1),
\qquad t_k=1-\sum_{i<k}t_i . \tag{2}
$$

We use symmetric restrictions, so distinct factors count once. Repeated factors cost $O(\sum_{r\ge n^a} n/r^2)=o(M)$. This is the [bilinear sieve estimate and volume argument](Bilinear.md) with the cutoff increased from $1/6$. To impose the region, first cover it externally in fixed small coordinate boxes. In each box split off the last prime and use the product of the other restricted sequences as the second sequence in the rectangle proof. The bounded multiplicity and the Siegel–Walfisz condition on the prime variable are unchanged. The volume estimate there applies by fixing the first $k-1$ primes, enlarging the last exponent by $O(1/L)$ for the endpoint shift. Shrinking the outer cover gives (2). Bounded continuous weights follow by upper sums. These comparisons also hold for cutoffs tending to a positive limit here by first lowering the fixed cutoff by an arbitrarily small amount.

At $a=0.23$ one has $5a>1$. The volumes in (2) including $1/k!$ but excluding the multiplier four satisfy

$$
J_3=\frac13\int_a^{1-2a}\frac{\log((1-t-a)/a)}{t(1-t)}\,dt,
\qquad J_4\le\frac{(1-4a)^3}{144a^3(1-3a)}.
$$

The first follows by integrating two shares of total $1-t$. For the second, the smallest product of four shares occurs at a vertex by concavity of the logarithm. Thus (1) minus $4(J_3+J_4)$ yields the stated two-factor result by the enclosure below.

## 3. The mean at the fourth root

For $a=1/4+o(1)$, monotonicity and (1) at fixed cutoffs just above $1/4$ give $\liminf S(a)/M\ge0.3028$. Four-factor survivors cost $o(M)$ by (2) since their limiting simplex has measure zero. Five factors are impossible.

For triples, $J(m)=1/3+\sum_i(t_i-1/3)^2+o(1)$. For $0\le u\le0.008$, triples with $J(m)\le1/3+u$ therefore lie in the limiting ellipse

$$
x^2+y^2+(x+y)^2\le u,\qquad x=t_1-1/3,\quad y=t_2-1/3,
$$

up to vanishing enlargement. Its area is $\pi u/\sqrt3$. On this ellipse $t_1t_2t_3\ge1/27-u/6-(u/3)^{3/2}>1/29$ by expansion and the arithmetic-geometric mean inequality. Thus (2) bounds the number below this threshold by $(36u+o(1))M$, since one or two factors give $J\ge1/2$. Integrating the complementary proportion over $0\le u\le0.008$ and ignoring the negligible four-factor contribution gives

$$
\liminf \bar J(a)\ge \frac13+0.008-\frac{18(0.008)^2}{0.302}>0.337 .
$$

This use of pointwise limiting bounds under the integral follows by Fatou's lemma on the nonnegative proportions.

For the upper bound put $g(t)=t^2+(1-t)^2$, $v=0.264$. Three or more factors give $J\le3/8+o(1)$ by convexity. On two factors let $t$ be the smaller exponent. Then $J\le g(t)$ since the smaller logarithmic share relative to $m$ lies in $[t,1/2]$. Applying (2) with weight $(g(t)-g(v))_+$ costs at most

$$
4\int_{1/4}^v \frac{g(t)-g(v)}{t(1-t)}\,dt
\le \frac{32}{3}(v-1/4)^2
$$

up to $o(1)$, using $|g'|\le1$ there. Consequently

$$
\bar J(a)\le g(v)+(1-g(v))R/S(a)
+\frac{32(v-1/4)^2}{3\cdot0.302}+o(1).
$$

Since $g(v)=0.611392$, this proves the theorem.

## 4. Integer enclosure

At a stop, write the exponents as $m$ preceding coordinates followed by $v,w$, $w\le v$, with preceding sum $r$. Then $m$ is odd,

$$
r+3v\le c,\qquad r+v+3w>q,\qquad w>q-c .
$$

Thus $(m+3)(q-c)<c$ and only $m=1,3,5,7$ occur. Retain ordering and these necessary tests only. As in the hybrid upper sieve, bin the exponents in units of $1/T$. For a bin $k$ of $v$, the array $P[m][s]$ sums upper logarithmic volumes of preceding lists with indices at least $k$ and index sum $s$, using $1/k$ for the mass of bin $k$. Descending insertion with increasing list length allows ties. The bounds on the index sum follow from the first two tests. In the code $Tw>b/3$ for the local integer $b=Q-s-m-k-1$ and $Tw<k+1$, giving mass at most $(3(k+1)-b)/b$. The upper endpoint sum $(s+m+2(k+1))/T$ bounds the argument of the increasing function $\Delta$.

The four costs rounded upward in units of $10^{-7}$ are $601134,184692,718,1$. The resulting lower constant at $1/4$ exceeds $0.302827$. For $J_3$ use the left endpoint in the decreasing numerator and the smaller endpoint value of the concave denominator. Logarithms use the first fifteen terms of $2\operatorname{atanh}((x-1)/(x+1))$ with a geometric bound on the tail. All integer rounding in upper bounds is upward.

```python
"""Integer enclosure for the hybrid lower sieve."""
from fractions import Fraction


def ceil_ratio(a, b):
    assert a >= 0 and b > 0
    return (a+b-1)//b


T, D, Q, A, Z = 4000, 2184, 2388, 1999, 796
unit = 10**21
assert 12*(Q-D) > D and 2*D-Q < A < T//2
P = [[0]*(D+1) for _ in range(8)]
P[0][0] = unit
cost = [0]*4
for k in range(Z-1, Q-D-1, -1):
    for i in range(1, 8):
        old, row = P[i-1], P[i]
        for s in range(i*k, min(i*(Z-1), D)+1):
            if old[s-k]:
                row[s] += ceil_ratio(old[s-k], k)
    for m in (1, 3, 5, 7):
        lo = max(m*k, Q-4*(k+1)-m)
        hi = min(m*(Z-1), D-3*k)
        for s in range(lo, hi+1):
            b = Q-s-m-k-1
            v = s+m+2*(k+1)
            assert 0 < b <= 3*(k+1) and v < A
            num = P[m][s]*(3*(k+1)-b)*2*T*(D-A)
            den = b*k*(A-v)*(D-v)
            cost[m//2] += ceil_ratio(num, den)


def log_bounds(a, b):
    z = Fraction(a-b, a+b)
    assert 0 <= z < 1
    lo = sum(2*z**j/j for j in range(1, 31, 2))
    return lo, lo + 2*z**31/(31*(1-z*z))


base = Fraction(2*T, D)*log_bounds(D-Z, Z)[0]
base -= 4*log_bounds(T-2*Z, 2*Z)[1] + Fraction(sum(cost), unit)
print([ceil_ratio(c*10**7, unit) for c in cost])
print(base*10**6//1)
assert base > Fraction(302827, 10**6)
assert base - 4*log_bounds(259, 241)[1] > Fraction(13, 1000)

# Upper integral for three factors with cutoff 23/100.
N = 10000
B = 100*N
total = 0
for i in range(N):
    x = 23*N+31*i
    den = min(x*(B-x), (x+31)*(B-x-31))
    c, d = 77*N-x, 23*N
    z, w = c-d, c+d
    assert 0 <= z < w
    v = ceil_ratio(unit*z, w)
    f = 0
    for j in range(1, 31, 2):
        f += ceil_ratio(2*v, j)
        v = ceil_ratio(v*z*z, w*w)
    f += ceil_ratio(2*v*w*w, 31*(w*w-z*z))
    total += ceil_ratio(31*B*f, 3*den)

a = Fraction(23, 100)
J3 = Fraction(total, unit)
J4 = (1-4*a)**3/(144*a**3*(1-3*a))
remaining = base + 4*log_bounds(27, 23)[0] - 4*(J3+J4)
print(J3*10**6//1, J4*10**6//1, remaining*10**6//1)
assert remaining > Fraction(1, 100)

# Check the constants in the two mean bounds.
e, s, v = Fraction(8, 1000), Fraction(302, 1000), Fraction(264, 1000)
gv = v*v + (1-v)**2
assert Fraction(1, 3)+e-18*e*e/s > Fraction(337, 1000)
assert gv+32*(v-Fraction(1, 4))**2/(3*s) < Fraction(6184, 10000)
assert 1-gv < Fraction(389, 1000)
```
~~~~~~

### File prior/Criterion.md

~~~~~~markdown
# A single complex sum sufficient for the Goldbach rank bound

For an even integer $N\ge4$ let $R$ count primes $p\le N-2$ with $N-p$ prime, and let $S$ count those with $N-p$ a product of exactly two primes, allowing a square. Both counts distinguish the first summand. Write $\Omega(m)$ for the number of prime factors with multiplicity.

We give an elementary one-sided test using a shifted completely multiplicative function. Its argument makes semiprimes contribute with the opposite sign from primes. Products of many factors can imitate a prime, but their combined weight is smaller than the forced positive contribution in the absence of a representation.

## The test

Set $b=\lfloor\log_2 N\rfloor+1$, $L=\lceil\log_2 b\rceil$ and $D=16L$. Define

$$
z=\frac{D+i}{D^2},\qquad
C_N=\operatorname{Im}\left(\frac{2D-i}{z}
\sum_{\substack{p\le N-2\\p\ \mathrm{prime}}} z^{\Omega(N-p)}\right),
\qquad E_N=3DN(2/D)^{3D+1}.
$$

The function $m\mapsto z^{\Omega(m)}$ is completely multiplicative and every prime has the same value $z$. A single evaluation suffices. The numbers $C_N$ and $E_N$ are rational.

**Theorem.** For every such $N$,

$$
(1+D^{-D})R\ge \frac{N}{16\cdot 2^L D^D}-C_N,\qquad
R\ge\frac{S}{D}-C_N-E_N.
$$

In particular $C_N\le0$ suffices for a representation at every scale. For $N>\exp(\exp(32.7))$ it even gives

$$
R>\frac{N}{400000\,L(\log N)^2}.
$$

The uniform sign estimate itself remains unproved.

### Elementary proof

The contribution of a prime $p$ is $w_j=\operatorname{Im}((2D-i)z^j)$ where $j=\Omega(N-p)-1$. Thus $w_0=-1$ and $w_1=1/D$. For $1\le j\le3D$ the angle

$$
j\arctan(1/D)-\arctan(1/(2D))
$$

lies strictly between zero and $3<\pi$, so $w_j>0$. Up to $j=D$ this angle is less than one, hence its sine is increasing. Since $|z|\ge1/D$, we get $w_j\ge w_1 D^{1-j}\ge D^{-D}$ throughout $1\le j\le D$. For $j>3D$ use $|2D-i|<3D$ and $|z|\le2/D$. The total possible negative contribution of this tail is at most $E_N$. This proves the second inequality.

To prove the first, we show that at least $N/(8\cdot2^L)$ primes $p\le N-2$ have $\Omega(N-p)\le D$. First, $\pi(N-2)\ge N/(4\cdot2^L)$. Indeed, writing $N=2n$, one has

$$
2^n\le\binom{2n}{n}\le N^{\pi(N)}.
$$

The lower bound follows by multiplying $(n+j)/j\ge2$ for $1\le j\le n$. For the upper bound each prime power at most $N$ contributes at most one to its prime's exponent by the factorial valuation formula. Thus $\pi(N-2)\ge N/(2\log_2 N)-1$ as $N$ is composite. For $N\ge16$ use $N\ge4\log_2 N$, and for the six smaller even targets the claim follows directly.

Next, with $a=4/3$ we have

$$
\sum_{m\le N}a^{\Omega(m)}\le 4N(1+\log N).
$$

Indeed $a^{\Omega(m)}=\sum_{d\mid m}h(d)$ with $h$ multiplicative and $h(q^k)=(a-1)a^{k-1}$ for prime $q$, $k\ge1$. Bound the sum by $N\sum_{d\le N}h(d)/d$. Separate primes occurring exactly once in $d$ from those occurring at least twice. Dropping the coprimality condition bounds the first factor by the harmonic sum and the second by

$$
\prod_q\left(1+\frac{a(a-1)}{q^2(1-a/q)}\right)
\le\exp\left(\frac43\sum_{n\ge2}n^{-2}\right)<4.
$$

Since $(4/3)^{16}>2^6$ and $L\ge2$, the number of integers $m\le N$ with $\Omega(m)>D$ is at most

$$
4N(1+\log N)2^{-6L}\le8N2^{-5L}\le N/(8\cdot2^L).
$$

Subtract these from the available primes, using injectivity of $p\mapsto N-p$. Apart from the $R$ prime outcomes, the remaining contributions in this range are each at least $D^{-D}$. Thus

$$
C_N\ge-R+D^{-D}(N/(8\cdot2^L)-R)-E_N.
$$

Finally $E_N D^D/N=6(8/D^2)^D\le6\cdot2^{-7D}<1/(16\cdot2^L)$ since $D\ge32$. This proves the first claim.

### Quantitative improvement using Chen's theorem

For the large range use [Bordignon, Johnston and Starichkova, Theorem 3 and equation (2)](https://arxiv.org/pdf/2207.09452v6#page=2). Their prime plus at-most-two-primes count is bounded above by $R+S$. Their factor $U_N$ is at least $1/3$, since the finite correction factors are at least one, $2e^{-\gamma}>2/3$, and

$$
\prod_{p>2}\left(1-\frac{1}{(p-1)^2}\right)
\ge\prod_{k=2}^\infty(1-k^{-2})=\frac12.
$$

Consequently $R+S>N/(15000(\log N)^2)$. Also $E_N L(\log N)^2/N\le6\cdot2^{-7D}L4^L<2^{-20}$ using $\log N\le b\le2^L$. Insert $S=(R+S)-R$ in the second inequality. If $C_N\le0$, then

$$
\left(1+\frac{1}{16L}\right)R>
\left(\frac{1}{240000}-2^{-20}\right)
\frac{N}{L(\log N)^2},
$$

which implies the claimed bound.
~~~~~~

### File prior/EarlierChecks.md

~~~~~~markdown
# Finite checks

Save each Python block under its indicated name and run it with Python 3.10 or later, with assertions enabled. See also the integer computations at the ends of [the bilinear estimates](Bilinear.md) and [the prescribed divisor proof](ForcedFactors.md). Finite illustrations do not give an asymptotic threshold.

## Projection identities and admissible measures

overlap.py

~~~python
"""Exact checks of the progressions and admissible Fourier measures."""
from math import gcd, prod, log
from fractions import Fraction as Q


def divisors(q):
    return [s for s in range(1, q+1) if q % s == 0]


def energies(weights, bound):
    # Divide the frequencies by their reduced denominators via subtraction.
    tables, primitive = {}, {}
    for d in range(1, bound+1):
        row = [0] * d
        for key, val in weights.items():
            row[key % d] += val
        tables[d] = row
        primitive[d] = d * sum(x*x for x in row) - sum(
            primitive[s] for s in divisors(d) if s < d)
        assert primitive[d] >= 0
    return tables, primitive


def check(n, limit=84):
    spf = list(range(n+1))
    for r in range(2, n+1):
        if spf[r] == r:
            for i in range(r*r, n+1, r):
                if spf[i] == i:
                    spf[i] = r
    counts = [dict() for _ in range(5)]
    for p in range(n//4, 3*n//4+1):
        m = n-p
        if spf[p] != p or spf[m] < 5:
            continue
        j = 0
        while m > 1:
            j += 1
            m //= spf[m]
        assert 1 <= j <= 4
        counts[j][p] = 1
    checked = 0
    for weights in counts[1:]:
        tables, primitive = energies(weights, limit)
        for d in range(1, limit+1):
            for s in divisors(d):
                ss = sum((d*tables[d][b]-s*tables[s][b % s])**2
                         for b in range(d))
                assert ss == d*sum(primitive[q] for q in divisors(d) if s % q)
                checked += 1
    for d in range(1, limit+1):
        allowed = [b for b in range(d) if gcd(b*(n-b), d) == 1]
        factors = [p for p in divisors(d) if p > 1 and spf[p] == p]
        v = {p: 1 if n % p == 0 else 2 for p in factors}
        assert len(allowed) == d*prod(Q(p-v[p], p) for p in factors)
        for s in divisors(d):
            freq = [sum(b % s == c for b in allowed) for c in range(s)]
            assert len(set(t for t in freq if t)) == 1
        _, primitive = energies(dict.fromkeys(allowed, 1), d)
        predicted = (prod(Q(v[p], p-v[p]) for p in factors)
                     if prod(factors) == d else 0)
        assert primitive[d] == len(allowed)**2*predicted
    return checked


if __name__ == "__main__":
    numbers = (720, 840, 1152, 1260, 1540, 1936, 2048, 2500, 3072, 4096)
    print("Projection tests", sum(check(n) for n in numbers))
    print("Primitive measure tests", 84*len(numbers))
    # Numerical illustration only. J uses a midpoint sum.
    N = 100000
    J = sum(log(3-4*t)/(t*(1-t)) for t in
            (1/4+(i+.5)/(4*N) for i in range(N)))/(12*N)
    print("J", J, "limiting share", 1/(1+log(3)+J))
~~~

## Cubic phases and sieve identities

cubic.py

~~~python
"""Finite checks for Cubic.md. No asymptotic threshold is used or inferred."""

from fractions import Fraction as Q
from itertools import product
from math import gcd, lcm, prod


def sieve_check(n, x, y, level):
    primes = [p for p in range(2, x) if all(p % k for k in range(2, p))]
    bad = {p: {0, n % p} if p < y else {0} for p in primes}
    factors = {1: ()}
    for p in primes:
        factors.update({d * p: v + (p,) for d, v in factors.items()})
    rho = {d: prod((Q(len(bad[p]), p) for p in v), start=Q(1))
           for d, v in factors.items()}
    ds = [d for d in factors if d <= level]
    h = {d: prod((rho[p] / (1 - rho[p]) for p in factors[d]), start=Q(1))
         for d in ds}
    total = sum(h.values())
    lam = {d: (-1)**len(factors[d]) * sum(h[k] for k in ds if k % d == 0)
           / (rho[d] * total) for d in ds}
    assert lam[1] == 1
    assert all(abs(lam[d]) <= d for d in ds)
    for k in ds:
        assert (sum(lam[d] * rho[d] for d in ds if d % k == 0)
                == (-1)**len(factors[k]) * h[k] / total)
    assert sum(lam[d] * lam[e] * rho[lcm(d, e)]
               for d in ds for e in ds) == 1 / total
    assert prod((1 - rho[p] for p in primes), start=Q(1)) == (
        prod((Q(p - 1, p) for p in primes), start=Q(1))
        * prod((Q(p - 2, p - 1) for p in primes if p < y and n % p),
               start=Q(1)))
    for m in range(1, n + 1):
        f = prod(p for p in primes if m % p in bad[p])
        assert sum(lam[d] for d in ds if f % d == 0)**2 >= int(f == 1)
    qs = [p for p in primes if p >= y and gcd(p, n) == 1]
    weights = {p: Q(p - 1, p * (p - 2)) for p in qs}
    norm = prod((1 + w for w in weights.values()), start=Q(1))
    probabilities = [weights[p] / (1 + weights[p]) for p in qs]
    dist = {}
    for eps in product([0, 1], repeat=len(qs)):
        mass = prod((weights[p] for p, v in zip(qs, eps) if v), start=Q(1)) / norm
        assert mass == prod((u if v else 1-u for u, v in zip(probabilities, eps)),
                            start=Q(1))
        dist[sum(eps)] = dist.get(sum(eps), Q(0)) + mass
    var = sum(u*(1-u) for u in probabilities)
    fourth = sum(a*b*(s-t)**4 for s, a in dist.items() for t, b in dist.items())
    assert fourth <= 2*var + 12*var**2


def phase_checks():
    for choices in product([1, 2], [2, 3], [3, 4]):
        assert any(abs(a-b) in (1, 2) for a, b in product(choices, repeat=2))
    # Exact arithmetic with z^2 + z + 1 = 0.
    roots = ((1, 0), (0, 1), (-1, -1))
    counts = [0, 0, 0]
    for k in range(3):
        permitted = [j for j in (1, 2) if (k+j) % 3 != 1]
        for j in permitted:
            counts[(k+j) % 3] += 2 // len(permitted)
    assert counts == [3, 0, 3]
    limit = 4096
    omega = [0] * (limit + 1)
    primes = []
    for p in range(2, limit + 1):
        if not omega[p]:
            primes.append(p)
            power = p
            while power <= limit:
                for m in range(power, limit + 1, power):
                    omega[m] += 1
                power *= p
    checks = 0
    for n in range(4, limit + 1, 2):
        for y in (2, 3, 5, 7, 11):
            a, b, size, selected = 0, 0, 0, 0
            for p in primes:
                if p > n-2:
                    break
                m = n-p
                if any(m % q == 0 for q in (2, 3, 5, 7) if q < y):
                    continue
                index = omega[m] % 3
                u, v = roots[index]
                a += u
                b += v
                size += 1
                selected += index == 1
            assert 3*selected == size - a + 2*b
            assert a*a - a*b + b*b <= size*size
            checks += 1
    return checks


if __name__ == "__main__":
    cases = list(product(range(30, 78, 2), (8, 14), (2, 3, 5, 7), (3, 10, 20)))
    for args in cases:
        sieve_check(*args)
    print("Sieve and probability checks", len(cases))
    print("Cubic projections", phase_checks())
~~~

## Prime labels and a random sample

model.py

~~~python
"""Finite comparison for the parity model. Python 3.10+, assertions enabled."""

from collections import Counter
from math import exp, isqrt, log, prod
from random import Random


def compare(n=2**20, delta=0.025):
    assert n % 4 == 0 and 0 < delta < 0.05
    L = log(n)
    a = 0.25 - delta
    end = a + 0.75 * delta
    limit = 3*n//4
    spf = list(range(limit+1))
    for r in range(2, isqrt(limit)+1):
        if spf[r] == r:
            for m in range(r*r, limit+1, r):
                if spf[m] == m:
                    spf[m] = r

    def factors(m):
        while m > 1:
            yield spf[m]
            m //= spf[m]

    def g(t):
        return t*t + (1-t)**2

    z = exp(L**(1/8))
    y = exp(a*L)
    V = prod(1-1/p for p in range(2, int(z)+1) if spf[p] == p)
    assert 2/(V*log(n/4)) < 1
    draw = Random(1747).random
    counts = [Counter(), Counter()]
    scores = [0., 0.]
    for p in range(n//4, limit+1):
        m = n-p
        fs = tuple(factors(m))
        j = len(fs)
        keep = spf[p] > z and j % 2 == 0 and draw() < 2/(V*log(p))
        if fs[0] < y:
            continue
        assert j <= 4
        value = sum((log(q)/log(m))**2 for q in fs)
        t = log(fs[0])/L
        cap = (1 if j == 1 else g(t) if j == 2 and t <= end else g(end))
        assert value <= cap+1e-12
        for i, selected in enumerate((spf[p] == p, keep)):
            if selected:
                counts[i][j] += 1
                scores[i] += value

    assert counts[1][1] == counts[1][3] == 0
    print("target", n, "delta", delta, "z", round(z, 4), "y", round(y, 4))
    for i, name in enumerate(("prime", "model")):
        c = counts[i]
        S = sum(c.values())
        C = sum(v for j, v in c.items() if j % 3 == 1)
        assert C == c[1]+c[4] and S
        print(name, [c[j] for j in range(1, 5)], "mean J", round(scores[i]/S, 6))


if __name__ == "__main__":
    compare()
~~~

## Earlier local estimates and packing

local_checks.py

~~~python
"""Finite checks of the partition by Omega and the disjoint selection step."""
from collections import Counter, defaultdict
from math import gcd


def sieve(N):
    factors = [[] for _ in range(N+1)]
    primes = []
    for p in range(2, N+1):
        if factors[p]:
            continue
        primes.append(p)
        v = p
        while v <= N:
            for j in range(v, N+1, v):
                factors[j].append(p)
            v *= p
    return primes, factors


def candidates(n, y, primes, factors):
    assert y**5 > n
    for p in primes:
        if 4*p < n:
            continue
        if 4*p > 3*n:
            break
        F = factors[n-p]
        if F[0] >= y:
            yield p, F


def classes(n, limit):
    for d in range(1, limit+1):
        for b in range(d):
            if gcd(b*(n-b), d) == 1:
                yield d,b


def partitions(primes, factors):
    checked = 0
    total = Counter()
    for n in range(512, 8193, 32):
        y = 2
        while y**5 <= n:
            y += 1
        rows = defaultdict(Counter)
        for p,F in candidates(n,y,primes,factors):
            total[len(F)] += 1
            for d in range(1,13):
                row = rows[d,p%d]
                row['R'] += len(F) == 1
                row['C'] += len(F)%3 == 1
                row['U'] += len(F) == 4
        for key in classes(n,12):
            row = rows[key]
            assert row['R'] == row['C']-row['U']
            checked += 1
    print(checked, sorted(total.items()))


def packing(n, y, primes, factors):
    # Exclude ordinary prime pairs to test only the two- and three-factor case.
    pool = defaultdict(list)
    for p,F in candidates(n, y, primes, factors):
        if len(F) not in (2,3) or len(set(F+[p])) != len(F)+1:
            continue
        for d in range(1,8):
            pool[d,p%d,int(2*p>n)].append(F+[p])
    used = set()
    counts = Counter()
    for d,b in classes(n,7):
        for side in (0,1):
            for _ in range(2):
                edge = next(e for e in pool[d,b,side] if used.isdisjoint(e))
                u,p = edge[:-1],edge[-1]
                assert p%d == b and all(q>=y for q in u)
                assert p+u[0]*u[1]*(u[2] if len(u)==3 else 1)==n
                assert all(len(factors[q]) == 1 for q in edge)
                counts[len(u)] += 1
                used.update(edge)
    assert len(used) == sum((r+1)*counts[r] for r in counts)
    print(n,y,sorted(counts.items()),len(used))


if __name__ == '__main__':
    primes, factors = sieve(1200000)
    partitions(primes, factors)
    packing(1200000,17,primes,factors)
~~~
~~~~~~

### File prior/First.md

~~~~~~markdown
# The first signed sum and a possible exceptional character

Use the interval $I=[X/8,5X/8]$, $L=\log X$, $e(t)=e^{2\pi it}$ and $\lambda(m)=(-1)^{\Omega(m)}$. Let
$$
P(\alpha)=\sum_{p\in I,\ p\ {\rm prime}} e(p\alpha),\qquad
G(\alpha)=\sum_{m\in I}\lambda(m)e(m\alpha)\sum_{d\mid m} c_d
$$
for bounded coefficients supported on $d\le X^\xi$ with fixed $\xi<1$. The coefficient of $e(n\alpha)$ in $PG$ is the first sum $A(n)$ of [the signed sieve](Signed.md) for $c_d=\alpha_d$. Set
$$
Q=\exp(L^{1/3}),\qquad T=\exp(\sqrt L).
$$
Let $\mathfrak M$ be the union modulo one of $| \alpha-h/q|\le Q/X$, $q\le Q$, $(h,q)=1$. These arcs are disjoint for large $X$.

**Theorem 1.** Let $\chi$ of conductor $r\le Q$ be the possible exceptional primitive real character with real zero $\beta>1-c_0/\sqrt L$, for a sufficiently small absolute $c_0>0$. For every fixed $D>0$ and positive $n\le X$,
$$
\left|\int_{\mathfrak M} P(\alpha)G(\alpha)e(-n\alpha)\,d\alpha\right|
\ll X L^{12}\frac{(n,r)}r+O_D(XQ^{-D}). \tag{1}
$$
Omit the first term when there is no such character. The bound holds without a density loss in $n$. In particular any loss of a fixed logarithmic saving on these arcs requires $r/(n,r)$ to be bounded by a fixed power of $L$.

**Theorem 2.** A very close real zero can force a large value of the **full** first sum at individual targets. For the two parameter rows of the signed sieve, let $V$ be the constant in its equation (4), and take sufficiently fine fixed meshes. There are absolute $C,c>0$ such that if a primitive real $\chi$ of large conductor $r$ has a real zero $\beta$ with
$$
X\ge r^C,\qquad \eta=(1-\beta)\log X<c,
$$
then at every even $X/2<n\le X$ divisible by $r$,
$$
-\chi(-1)A(n)\ge V M,\qquad
M=\mathfrak S(n)|I\cap(n-I)|/L^2. \tag{2}
$$
Here $\mathfrak S(n)=2\prod_{p>2}(1-(p-1)^{-2})\prod_{p\mid n,\ p>2}(p-1)/(p-2)$, and $V>0$ in both rows. This theorem also applies for $r>Q$. Its hypothesis is conditional. No such zero is known to be required by the construction.

In particular, even a bound of $O(X^{1-\epsilon})$ targets with $|A(n)|\ge VM$ for a single fixed $\epsilon>0$ would imply a real zero-free region $1-\beta\gg_\epsilon1/\log r$ for **all** sufficiently large conductors. Take $X=r^F$ with fixed $F>\max(C,1/\epsilon)$ and count the $\gg X/r$ even multiples. For odd characters the large values are positive, the adverse direction in the first signed term of the Goldbach lower bound. A negative value from an even character has the opposite effect.

## 1. Small-denominator twists

By [Landau–Page and the classical zero-free region, Tao, Notes 2, Theorems 53–54 and surrounding discussion](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/), at height $\le2T$ the region $\Re s>1-c_0/\log T$ for primitive conductors $\le Q$ has at most the indicated simple real zero. The zeta function obeys the same exclusion without an exception. Use $\psi$ for a character modulo $\le Q$ and $\psi^*$ for the primitive character inducing it.

For fixed $\rho>0$, uniformly on $X^\rho\le Y\le X$, some $c_\rho>0$ gives
$$
\sum_{m\le Y}\lambda(m)\psi(m)
\ll_\rho Y e^{-c_\rho\sqrt L}
\quad\text{if }\psi^*\ne\chi . \tag{3}
$$
If the exceptional character is absent the restriction is empty. Here are details to ensure that the reciprocal of the $L$-function is controlled. Set $\delta=c_0/(10\log T)$. On the disc of radius $4\delta$ about $1+\delta+it$ for $|t|\le T$ use $F(s)=L(s,\psi)$ for nonprincipal characters. For principal characters multiply this function by $(s-1)/(s+1)$ to cancel the pole. These functions are nonvanishing there. They satisfy $|F|\le(\log T)^{O(1)}$. For a nonprincipal character truncate at $T^4$ and use partial summation with character partial sums bounded by the modulus. For the principal character use the same zeta truncation with the integral tail $(T^4)^{1-s}/(s-1)$ and error $O((1+|s|)T^{-4\Re s})$, and bound the removed Euler factors by $\prod_{p\le Q}(1+p^{-1+3\delta})\le(\log T)^{O(1)}$. At the center $1/|F|\ll(\log T)^2$ by absolute convergence and the pole correction.

Apply Harnack's inequality to $C_1\log\log T-\log|F|$ with $C_1$ sufficiently large. On the concentric disc of radius $2\delta$ the upper bound is three times its value at the center by the Poisson kernel. This gives $1/L(s,\psi)\ll(\log T)^{O(1)}$ throughout $1-\delta\le\Re s\le1+1/\log Y$, $|\Im s|\le T$. The Dirichlet series of $\lambda\psi$ there continues as $L(2s,\psi^2)/L(s,\psi)$. Use truncated Perron at height $T$ from $1+1/\log Y$ and move to $1-\delta$. For a half-integer endpoint the truncation error is $O(Y\log Y/T)$, by summing the bound $\min(1,1/(T|\log(Y/m)|))$ times $(Y/m)^{1+1/\log Y}$ near and away from $Y$. Moving the endpoint to that half-integer costs at most one. The vertical and horizontal costs are $\ll (Y^{1-\delta}+Y/T)(\log T)^{O(1)}$. This proves (3).

For primes the [classical progression estimate with exceptional term, Exercise 55 of the same notes](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) gives, after removing prime powers and partial summation, for $|b|\le Q/X$,
$$
\sum_{p\in I}\psi(p)e(bp)
=\mathbf1_{\psi^*=1}J_1(b)-\mathbf1_{\psi^*=\chi}J_\beta(b)+O_D(XQ^{-D}),
\qquad
J_u(b)=\int_I t^{u-1}e(bt)\frac{dt}{\log t},
$$
where the sum is over primes. The modulus satisfies $\log Q=o(\sqrt L)$ and a real zero left of our threshold contributes at most $O(Xe^{-c_2\sqrt L})$ for a fixed $c_2>0$ before the oscillatory partial summation. Its cost $O(1+Q)$ is harmless. Integration by parts gives $|J_u(b)|\ll X/(1+X|b|)$ for $u=1,\beta$.

## 2. Keeping the saving in the denominator

For reduced $h\bmod q$, expand $e(hv/q)$ on the units in characters. The coefficient of the character induced by $\chi$ is
$$
\frac1{\varphi(q)}\sum_{v\bmod q}^{*}\overline{\chi(v)}e(hv/q).
$$
It vanishes unless $q=rs$ with $(r,s)=1$ and $s$ squarefree. In that case it is $\chi(h)$ times a constant of modulus $\sqrt r/\varphi(q)$. Indeed inclusion-exclusion on primes of $q$ outside $r$ leaves zero unless the divisor removed equals $q/r$, by summing over lifts of each residue modulo $r$. The primitive Gauss sum has modulus $\sqrt r$ by finite Parseval, since nonunit frequencies vanish by primitivity and unit frequencies have equal modulus. For the principal character the coefficient is $\mu(q)/\varphi(q)$.

Consequently on each arc
$$
P(h/q+b)=\frac{\mu(q)}{\varphi(q)}J_1(b)+\chi(h)P_{q,\chi}(b)+O_D(XQ^{-D}),\qquad
|P_{q,\chi}(b)|\le\frac{\sqrt r}{\varphi(q)}|J_\beta(b)|, \tag{4}
$$
where the second term occurs only for the indicated $q=rs$. All primes in $I$ exceed $Q$. Errors in this and subsequent expansions can absorb any fixed power of $Q$ by starting with larger $D$.

In $G$ write $m=dv$, $a=(d,q)$, $t=(v,q/a)$, $v=tw$, $q'=q/(at)$. Then $(w,q')=1$ and the additive factor on $w$ is $e(h(d/a)w/q')$ with reduced numerator. The remaining factor $e(bdtw)$ costs $O(1+Q)$ in partial summation. All endpoints for $w$ exceed $X^{(1-\xi)/2}$ for large $X$. Apply (3) to every induced character except $\chi$. Even summing over $d$ costs only $\sum_{d\le X^\xi}1/d\ll L$ after the length bound $O(X/(dt))$. It follows that
$$
G(h/q+b)=\chi(h)G_q(b)+O_D(XQ^{-D}), \tag{5}
$$
with the first term absent unless $r\mid q$. In particular without an exceptional character all these arcs give only errors. For $q=rs$ as in (4), any surviving term requires $at\mid s$. For fixed $a,t$, summing $1/d$ over multiples of $a$ and using the trivial length bound for the remaining character give
$$
|G_q(b)|\ll
\sum_{at\mid s}\frac{\sqrt r}{\varphi(q')}\frac{XL}{at}
\le \frac{\sqrt r\,XL}{\varphi(q)}3^{\omega(s)}
\tag{6}
$$
up to the fixed coefficient bound. Here $\omega$ counts distinct prime factors and $\varphi(q)/\varphi(q')\le at$. When $q$ is a multiple of $r$ outside this form, both principal and exceptional terms of (4) vanish.

Insert (4)–(6) in the integral. For the principal term of (4) the sum over reduced $h$ of $\chi(h)e(-nh/q)$ has modulus at most $\sqrt r\,(s,n)$ by the Chinese remainder theorem and the Ramanujan sum bound. For its exceptional term the sum is $c_q(n)$ of modulus at most $(q,n)$. The two bounds follow from the prime-power formula for Ramanujan sums and the primitive Gauss sum just used. Since $\int_{|b|\le Q/X}|J_u(b)|\,db\ll L$, the total main contribution is
$$
\ll XL^2\frac{r(r,n)}{\varphi(r)^2}
\sum_{s\le Q}\frac{3^{\omega(s)}s}{\varphi(s)^2}.
$$
The sum is $O((\log(2Q))^3)$ by its Euler product and [Mertens' estimates](https://terrytao.wordpress.com/2013/12/11/mertens-theorems/), and $r/\varphi(r)\ll\log(2r)$. Integrated errors cost $O_D(XQ^{-D})$ since total arc measure is $O(Q^3/X)$ and both sums are trivially $O(XL)$. This proves (1).

## 3. A rare prime among the factors

We prove Theorem 2 in a slightly more general form. Suppose every pair of units $u,v\bmod r$ with $u+v\equiv n$ satisfies $\chi(u)\chi(v)=h$ for a fixed $h=\pm1$, and every odd prime divisor of $r$ except possibly 3 divides $n$. For $r\mid n$ this holds with $h=\chi(-1)$. We will show $-hA(n)\ge VM$ under these conditions.

Keep the fixed $a$ of the signed sieve, $y=X^a$. Call a prime $q$ rare if $\chi(q)=1$. We claim the number of primes $p\in I$ with $m=n-p\in I$ having no prime factor below $y$ and satisfying $\lambda(m)=h$ is
$$
\ll (\eta+o(1))M . \tag{7}
$$
The constants are absolute for the two rows. Take $C$ so large that $r<y$. Then $p,m$ are units modulo $r$. If $p$ and all prime factors of $m$ have character value $-1$, we have $h=-\lambda(m)$. Thus (7) only requires an upper bound for representations containing a rare prime. We give the estimates since ordinary progression errors taken one at a time need not retain this saving.

For either $l=1$ or an integer $l\le X/y$ with all prime factors $\ge y$, put $Y=X/l$. We need the number of rare primes $q\in[Y/8,5Y/8]$ such that $n-lq$ has no prime factor below $y$ and is positive. We show that this number is
$$
\ll(\eta+o(1))\mathfrak S(n)Y/(\log Y)^2 \tag{8}
$$
uniformly in $l$. Choose $R_0=Y^{1/40}$. Increasing $C$ if necessary gives $r\le R_0^{1/2}$. We use [Gallagher's exceptional estimate, Bhowmik and Grimmelt, Proposition 5.2(2)](https://link.springer.com/content/pdf/10.1007/s10476-026-00191-z.pdf#page=23). Indeed $\exp(\sqrt{\log Y})\le R_0\le Y$ for large $Y$, and $\eta<c$ puts the zero in the exceptional region at level $R_0$ by taking $c$ sufficiently small. For $J=[Y/8,5Y/8]$ this gives
$$
\sum_{\operatorname{cond}\psi\le R_0}^{*}
\left|\sum_{j\in J}\left(\Lambda(j)\psi(j)-\mathbf1_{\psi=1}
+\mathbf1_{\psi=\chi}j^{\beta-1}\right)\right|
\ll\eta Y. \tag{9}
$$
The star sums primitive characters including conductor 1. The normalizing factor $|J|+Y/R_0$ is $O(Y)$. Discarding higher powers in the von Mangoldt term costs $O(R_0^2\sqrt Y\log^2 Y)=o(Y)$ in aggregate. Rounding $Y$ to an integer in this application has no effect on these bounds.

For odd primes $v<z_0=R_0^{1/100}$ with $v\nmid nr$, let $Z_v(q)=\mathbf1_{v\mid n-lq}$. We have $z_0<y$ so $(l,v)=1$. For comparison let the $Z_v$ be independent Bernoulli variables with means $f_v=1/(v-1)$. Write $Z_d=\prod_{v\mid d}Z_v$ for squarefree products of sieve primes and $Z_1=1$. For any polynomial $U=\sum_{d\le R_0^{1/2}}u_d Z_d$ nonnegative on zero-one inputs, we have
$$
\sum_{q\in J,\ q\ {\rm prime}} (1+\chi(q))(\log q)U(Z(q))
\ll(\eta+o(1))Y\,\mathbb E U. \tag{10}
$$

To see this expand $q\equiv n/l\bmod d$ in characters. As $q>d$ induced characters can be replaced by their primitive versions on these primes. For primitive $\psi$ of conductor $s$ the untwisted coefficient, apart from the unit factor $\overline{\psi(n/l)}$ with division modulo $s$, equals
$$
b_s=\sum_{s\mid d}\frac{u_d}{\varphi(d)}
=\mathbb E\left[U\prod_{v\mid s}\frac{Z_v-f_v}{1-f_v}\right].
$$
This applies to $s$ dividing an index of the polynomial. A monomial missing a prime of $s$ gives expectation zero, and for all others the extra product equals one on their support. Hence $|b_s|\le\mathbb E U$ since $f_v\le1/2$. The twists by $\chi$ are distinct from the untwisted characters and from one another, since $(s,r)=1$, and have conductor $rs\le R_0$. The only main corrections in (9) therefore combine to give
$\mathbb E U\sum_{j\in J}(1-j^{\beta-1})\ll\eta Y\mathbb E U$.
Bounding all remaining terms with (9) proves (10).

We record a square majorizing survival with small expectation. Put $D_0=R_0^{1/4}$, extend $f_v$ and $g_v=f_v/(1-f_v)$ multiplicatively to the squarefree products, and set $J_0=\sum_{d\le D_0}g_d$. Choose real weights by inversion over multiples,
$$
\sum_{k\mid d,\ d\le D_0} w_d f_d=\mu(k)g_k/J_0 \qquad(k\le D_0).
$$
Here all indices are on the sieve primes. Thus $w_1=1$, and $U=(\sum_{d\le D_0} w_d Z_d)^2$ is one on survivors and nonnegative everywhere. It has the required support on reducing $Z_v^2=Z_v$. Its expectation is
$$
\sum_{d,e\le D_0} w_d w_e f_{[d,e]}=1/J_0,
$$
by expanding $1/f_{(d,e)}=\sum_{k\mid(d,e)}1/g_k$, with brackets denoting least common multiple and parentheses gcd. The unrestricted normalized $g$ weights have expected log product $\sum_{v<z_0,\ v\nmid 2nr} f_v\log v\le\log z_0+O(1)$ by Mertens. Hence Markov retains at least half their mass at $D_0$. This gives
$$
1/J_0\le2\prod_{v<z_0,\ v\nmid 2nr}(1-1/(v-1))\ll\mathfrak S(n)/\log Y.
$$
The product comparison uses $(1-1/v)(1-1/(v-1)^2)=1-1/(v-1)$, and at most the prime 3 is omitted by $r$ alone. Equation (10) now proves (8) after division by $\gg\log Y$.

Use (8) first with $l=1$ and $q=p$ to count rare first summands. For a rare factor $q\mid m$ put $l=m/q$. Then $p=n-lq$ exceeds $y$, so (8) applies again. Since $\log Y\ge aL$ and
$$
\sum_{\substack{l\le X/y\\v\mid l\Rightarrow v\ge y}}\frac1l
\le\prod_{y\le v\le X}(1-1/v)^{-1}\ll_a 1
$$
with prime $v$, summing proves (7). Here $|I\cap(n-I)|\ge X/4$.

## 4. From parity concentration to the first signed sum

In Section 2 of [the signed sieve](Signed.md), replace the odd-factor weight by $(1+h\lambda(m))/2$. Let $S_h,S_{v,h}$ be the resulting sifted count and the corresponding count marked by $v\mid m$. The same lower sieve for $S_h$ and upper sieves for $S_{v,h}$ yield
$$
S_h-\frac12\sum_{y\le v\le X^b,\ v\ {\rm prime}} S_{v,h}
\ge (V-o(1)-e_{\rm mesh})M+\frac h2 A(n).
$$
Indeed the ordinary discrepancy and main term remain unchanged. Only the signed remainder changes, by replacing the factor $-1/2$ with $h/2$. The coefficients in [Matomäki, Lemma 2](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3) are independent of the sifted sequence, so this uses exactly the original $A(n)$. The fixed mesh loss $e_{\rm mesh}$ can be made arbitrarily small. The left side is bounded above by $S_h$, which is the count estimated in (7). Thus
$$
-hA(n)\ge(2V-2e_{\rm mesh}-O(\eta)-o(1))M.
$$
Taking the mesh sufficiently fine, then $c$ sufficiently small, proves (2).

## 5. A conditional upper bound for exceptions

Under GRH for Dirichlet $L$-functions, the number of $X/2<n\le X$ where the coefficient of $PG$ has modulus $\ge X/L^D$ is
$$
O_{\epsilon,D}(X^{(1+\xi)/2+\epsilon})
$$
for every fixed $D,\epsilon>0$. This holds also if $P$ is the sum with any coefficients of modulus at most one on $I$, covering the second signed sum with its own $\xi$. In particular the exponent for the first row with $\xi=0.48$ is $0.74+\epsilon$ for both sums.

Indeed [Baker and Harman](https://doi.org/10.1112/jlms/s2-43.2.193), as stated in [He and Huang, (1.3)–(1.4)](https://www.impan.pl/shop/en/publication/transaction/download/product/91740#page=1), give under GRH
$\sup_\gamma|\sum_{k\le Y}\mu(k)e(\gamma k)|\ll_\epsilon Y^{3/4+\epsilon}$.
The identity $\lambda(k)=\sum_{v^2\mid k}\mu(k/v^2)$ transfers this bound to $\lambda$ by convergence of $\sum v^{-3/2}$. Complete multiplicativity then gives
$$
\sup_\alpha|G(\alpha)|\ll_\epsilon\sum_{d\le X^\xi}(X/d)^{3/4+\epsilon}
\ll_\epsilon X^{(3+\xi)/4+\epsilon}
$$
for small $\epsilon$. Parseval and $\int_0^1|P|^2\le X$ give the count on decreasing $\epsilon$. This still permits individual exceptions. Neither this estimate nor the control of the major arcs proves the pointwise sign needed for Goldbach.
~~~~~~

### File prior/ForcedFactors.md

~~~~~~markdown
# A pointwise lower bound for the composite part of the prime phase

Let $n$ tend to infinity through **all** even integers. Write $L=\log n$, $\ell=\log L$ and

$$
g(d)=\prod_{\substack{r\mid d\\ r>2}}\frac{r-1}{r-2},\qquad
\mathfrak S(n)=2g(n)\prod_{r>2}\left(1-\frac1{(r-1)^2}\right),\qquad
B_n=\mathfrak S(n)n/L^2,
$$

where products are over primes. Write $R_n$ for the number of ordered representations of $n$ as a sum of two primes, and $\Omega$ for the number of prime factors with multiplicity. Put

$$
D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil,\quad
z=(D+i)/D^2,\quad w_j=\operatorname{Im}((2D-i)z^j),\qquad
C_n=\sum_{\substack{p\le n-2\\p\ {\rm prime}}} w_{\Omega(n-p)-1}.
$$

The prime pairs contribute exactly $-R_n$. For the remaining terms we prove

$$
\liminf_{\substack{n\to\infty\\2\mid n}}\frac{\ell(C_n+R_n)}{B_n}
\ \ge\ c\lambda\big((1+2\lambda)e^\lambda-1\big)>0.00215,\qquad
c=0.369,\quad\lambda=\frac{\log 2}{16}. \tag{1}
$$

This lower bound is independent of $R_n$. We also prove

$$
\liminf_{\substack{n\to\infty\\2\mid n}}
\frac{\ell(C_n+R_n+R_n/D)}{B_n}
\ \ge\ c\lambda(1+2\lambda)e^\lambda>0.01813 . \tag{2}
$$

Thus on each sufficiently large target satisfying $C_n\le0$ one has $R_n>0.01813 B_n/\ell$. In particular, a represented integer with fewer pairs than this would violate the proposed uniform sign. The argument neither produces such an integer nor proves the uniform sign.

## 1. Prescribing the small factors

For $d$ coprime to $n$ let $T_d$ count representations

$$
n=p+dm,\qquad p\text{ prime},\qquad 1\le\Omega(m)\le 2,\qquad
r\mid m,\ r\text{ prime}\ \Longrightarrow\ r\ge n^{1/11}.
$$

**Theorem.** There is an absolute $\delta\in(0,1/11)$ such that for each sufficiently large even $n$,

$$
T_d\ge c\,B_n\frac{g(d)}{d},\qquad 1\le d\le n^\delta,\quad (d,n)=1, \tag{3}
$$

except for a set of $d$ satisfying $\sum_{\rm exceptions}1/d\ll_A L^{-A}$ for every fixed $A>0$. In particular (3) holds for all coprime $d\le L^K$ for any fixed $K$ once $n$ is sufficiently large. The exceptions are in the choice of divisor, with uniform control at each even target.

**Deducing (1) and (2).** All factors of $d$ lie below $n^{1/11}$ and all factors of $m$ lie above or at this cutoff. Thus each $p$ counted by the theorem determines $d$ uniquely. For every fixed $j\ge1$, the $d$ with $\Omega(d)=j$ covered by (3) have reciprocal mass at least $(1-o(1))\ell^j/j!$. Indeed take products of distinct primes up to $n^{\delta/j}$ not dividing $n$. Mertens' estimate gives reciprocal prime sum $\ell+o(\ell)$, since the primes dividing $n$ have reciprocal sum $O(\log(2\ell))$ by splitting at $L$. Repeated factors in the ordered expansion cost $O_j((1+\ell)^{j-2})$ for $j\ge2$ by summing reciprocal squares. Divide by $j!$ and remove the exceptional mass.

These disjoint families give at least $(c-o(1))B_n\ell^j/j!$ outcomes of weights $w_j$ or $w_{j+1}$. For fixed $j\ge1$ the smaller weight is eventually

$$
w_{j+1}\sim (2j+1)D^{-j-1},\qquad \ell/D\longrightarrow\lambda,
$$

by binomial expansion. The total negative contribution from *all* composites is $o(B_n/\ell)$. Indeed for $1\le j\le3D$ the angle $j\arctan(1/D)-\arctan(1/(2D))$ lies between zero and $3$, giving positive weight. For larger $j$, $|w_j|\le3D(2/D)^{3D+1}=o(1/(\ell L^2))$. Sum the lower bounds through any fixed $j$ and then let that cutoff increase. This proves (1) since $\sum_{j\ge1}(2j+1)\lambda^j/j!=(1+2\lambda)e^\lambda-1$.

The divisor $d=1$ is eventually covered. At least $T_1-R_n$ of its terms are composite of weight $w_1=1/D$. Adding this contribution proves (2). The numerical comparisons follow already from $\lambda>0.69314/16$ and $e^\lambda\ge1+\lambda+\lambda^2/2+\lambda^3/6$.

## 2. Sieve setup

We use the switching argument in [Tao's presentation of Chen's theorem](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/). The small prescribed divisor is part of the modulus on the first side. On switching, its inverse enters a residue class, so a maximum over reduced classes is important.

Put $x=n$, $a=1/11$, $y=x^a$, $Y=x/d$ and $M_d=B_n g(d)/d$. We take $\delta$ sufficiently small and fixed. Write $S_d$ for the count of primes $p\le x$ with $p\equiv n\bmod d$ for which $m=(n-p)/d$ has no prime divisor below $y$ coprime to $n$. For primes $y\le r\le x^{1/3}$ with $r\nmid n$, let $S_{d,r}$ count the same set with $r\mid m$. Let $U_d$ count the representations with

$$
m=u v w,\qquad y\le u\le x^{1/3}<v<w,\qquad u,v,w\text{ prime}.
$$

Then

$$
T_d\ge S_d-\frac12\sum_r S_{d,r}-\frac12 U_d-o(M_d). \tag{4}
$$

To see this, discard $p\mid n$, $m=1$, and the nonsquarefree survivors. A prime dividing both $n$ and $m$ would divide $p$, so this costs $O(\log x+Y/y)$ by summing over squares of integers at least $y$. For a remaining $m$ with at least three factors, either at least two are at most $x^{1/3}$, or there is exactly one in this range and the other two are larger. Three larger ones cannot occur. Thus the subtractions remove at least one unit of weight from every unwanted survivor. This proves (4).

We use the [Rosser–Iwaniec linear sieve, Kumchev §5.7.2, equations (5.108)–(5.117)](https://tigerweb.towson.edu/akumchev/distributionofprimesnotes.pdf#page=107). For level $H$ and sifting limit $z_0$, the lower and upper main terms are the population main term times the local survival product times $f(s)+o(1)$ or $F(s)+o(1)$, where $s=\log H/\log z_0$. One pays the sum of absolute progression errors on squarefree products of the sieving primes up to $H$. We use $s$ in compact subsets of $s>2$ for lower bounds and $s>1$ for upper bounds. The densities below are at most $1/(r-1)$ for odd primes and zero at two. Thus the upper dimension-one product condition (5.108) holds uniformly by Mertens' product estimate. The functions satisfy

$$
F(s)=2e^\gamma/s\ (1<s\le3),\quad f(s)=0\ (s\le2),\quad
(sF(s))'=f(s-1)\ (s>3),\quad (sf(s))'=F(s-1)\ (s>2).
$$

## 3. The first two terms

Set $\theta=1/2-2\delta$. Use level $x^\theta$ for $S_d$ and $x^\theta/r$ for $S_{d,r}$. For the sieve on $m$ the divisibility tests use the reduced class $n$ modulo $de$ or $dre$ with $e$ squarefree on primes below $y$ coprime to $n$. Thus for $S_d$ the base mass is $\operatorname{Li}(x)/\varphi(d)$ and for $S_{d,r}$ it is this mass divided by $r-1$. Both use the densities

$$
\nu(q)=\frac{\varphi(d)}{\varphi(dq)}
=\begin{cases}1/q&q\mid d,\\1/(q-1)&q\nmid d\end{cases}
\qquad(q<y,\ q\nmid n).
$$

In particular a small prime already dividing $d$ still tests for an additional copy in $m$. Mertens' product estimate gives uniformly

$$
\frac{\operatorname{Li}(x)}{\varphi(d)}\prod_{\substack{q<y\\q\nmid n}}(1-\nu(q))
=(1+o(1))\frac{e^{-\gamma}}a M_d .
$$

Indeed relative to $\prod_{q<y}(1-1/q)$ one gains two from omitting two, the usual factor $1-(q-1)^{-2}$ at odd primes away from $nd$, and the corrections $g(n)$ and $g(d)$ after including $d/\varphi(d)$. The prime divisors of $n$ above $y$ change the product by $1+o(1)$.

Let $E_d$ denote the sum of the absolute progression errors in both applications, summing also over $r$. All the moduli are at most $x^{1/2-\delta}$. By [Bombieri–Vinogradov](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11),

$$
\sum_{\substack{d\le x^\delta\\(d,n)=1}} E_d\ll_{\delta,A} x/L^A
$$

for every fixed $A$. Indeed each modulus $k$ occurs at most $2\tau(k)^3$ times, with $\tau$ the divisor count. This factor is absorbed by Cauchy–Schwarz using the trivial error $O(x\tau(k)/k)$, $\sum_{k\le x}\tau(k)^7/k\ll L^{O(1)}$ by an Euler product, and arbitrarily large initial saving. The prime-counting version follows by partial summation.

It follows that

$$
S_d-\frac12\sum_r S_{d,r}
\ge \left[\frac{e^{-\gamma}}a
\left(f(\theta/a)-\frac12\int_a^{1/3}F((\theta-t)/a)\frac{dt}{t}\right)-o(1)\right]M_d-O(E_d). \tag{5}
$$

Here summation over $r$ used Mertens' estimate, and primes dividing $n$ above $y$ have total reciprocal mass $o(1)$.

## 4. Switching the sieve for each divisor

We claim, with a uniform error as $x\to\infty$ and then $\delta\to0$,

$$
U_d\le (4J+o(1)) M_d,\qquad
J=\int_a^{1/3}\frac{\log(2-3t)}{t(1-t)}\,dt . \tag{6}
$$

Here are the distribution and volume details. Fix a small $\eta>0$. Every triple counted by $U_d$ gives two ordered triples on dropping $v<w$. We enlarge the region to

$$
u\ge Y^a,\qquad v,w>Y^{1/3},\qquad uvw\le Y.
$$

Split the $u,v$ ranges into intervals of multiplicative width $1+\eta$, with lower endpoints $U,V$ starting at $Y^a,Y^{1/3}$. Retain boxes with $UV\le Y^{2/3}$. For each such box use $Y^{1/3}<w\le Y/(UV)$. The enlargement preserves an upper bound, and $\frac12$ of the resulting ordered count still covers the distinct pairs in $U_d$. Let $b(m)$ be half the number of such boxed triples of primes of product $m$. Then $0\le b(m)\le3$, since the multiset of factors is determined, and $m\le(1+\eta)^2Y$.

For each box take the Dirichlet convolution of the product sequence for $u,v$ with the prime indicator on the interval for $w$. The [general Bombieri–Vinogradov theorem, Tao's Notes 3, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) applies with size parameters $(1+\eta)^2UV$ and $Y/(UV)$. Both exceed fixed positive powers of $Y$ and their product is $O(Y)$. The two sequences are bounded by two and one respectively, giving the required second moments. For the prime sequence the required Siegel–Walfisz property follows by subtraction at the two endpoints from [Siegel–Walfisz, Tao's Notes 2, Exercise 64](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/). Removing primes dividing any given integer at most $Y$ costs $O(\log Y)$, and moduli larger than an arbitrarily chosen log power are handled by the trivial bound for a progression and the mean term. Thus, setting $H=Y^{1/2-\eta}$, summing the theorem over $O_\eta(\log^2 Y)$ boxes gives

$$
\sum_{\substack{e\le H\\(e,nd)=1}}
\left|\sum_{m\equiv n d^{-1}\bmod e} b(m)
-\frac{1}{\varphi(e)}\sum_m b(m)\right|
\ll_{\eta,A}Y/(\log Y)^A \tag{7}
$$

for each $A$. In fact the theorem first gives the mean restricted to $(m,e)=1$. To remove that condition, each prime $q$ shared with $m$ is at least $Y^a$. The sum of the corrections is

$$
\ll Y\sum_{q\ge Y^a}\frac1q\sum_{\substack{e\le H\\q\mid e}}\frac1{\varphi(e)}
\ll Y\log Y\sum_{q\ge Y^a}\frac1{q(q-1)}
\ll Y^{1-a}\log Y,
$$

using $\varphi(qk)\ge(q-1)\varphi(k)$ and $\sum_{k\le H}1/\varphi(k)\ll\log(2H)$ by an Euler product. The residue $n d^{-1}$ may vary with both $e$ and $d$. It is reduced because $(e,nd)=1$, and the quoted theorem takes the maximum over all reduced classes.

The prime number theorem gives

$$
\sum_m b(m)\le ((1+\eta)^2J+o_\eta(1))\,Y/\log Y .
$$

Indeed, given $u,v$ in their box, the number of $w$ is at most $\pi((1+\eta)^2Y/(uv))$, with argument at least $Y^{1/3}$. Put $t=\log_Y u$, $s=\log_Y v$. The limiting upper integral from Mertens' prime reciprocal sum, after taking out the factor $(1+\eta)^2Y/\log Y$, is

$$
\frac12\int_a^{1/3}\int_{1/3}^{2/3-t}
\frac{ds\,dt}{ts(1-t-s)}=J .
$$

The enlargement at the boundary $t+s=2/3$ is $O_\eta(1/\log Y)$ and the integrand is bounded on a neighborhood of the region. The integral follows by rectangles or partial summation.

Now sieve $n-dm$ for the population $b(m)$ by primes $q<Y^{1/5}$ not dividing $nd$. The terms in $U_d$ with prime $p\le Y^{1/5}$ cost at most $Y^{1/5}$ by uniqueness of the factorization. The rest survive. Using level $H$ and (7), the upper sieve has densities $1/(q-1)$, and survival product

$$
(1+o(1))\,\mathfrak S(n)g(d)\frac{5e^{-\gamma}}{\log Y}.
$$

The product follows as in Section 3, now omitting all prime divisors of $nd$. Primes above the cutoff dividing $nd$ have negligible reciprocal mass uniformly since $nd\le x^{1+\delta}$ and $Y\ge x^{1-\delta}$. The upper function is $F(5(1/2-\eta))=2e^\gamma/(5(1/2-\eta))$ for small $\eta$. Hence

$$
\frac{U_d}{M_d}\le
\frac{2(1+\eta)^2J}{(1/2-\eta)(1-\delta)^2}+o_{\eta,\delta}(1),
$$

where we used $\log Y\ge (1-\delta)L$. Sending $\eta$ and $\delta$ to zero after the large-$x$ limit proves (6).

## 5. The numerical margin

By (4)–(6) the limiting lower coefficient of $M_d$, apart from $O(E_d)$, is

$$
\frac{e^{-\gamma}}a
\left(f\left(\frac{1}{2a}\right)
-\frac12\int_a^{1/3}F\left(\frac{1/2-t}{a}\right)\frac{dt}{t}\right)-2J
=4\log(3/2)-2K-2J,
$$

where

$$
K=\int_2^{7/2}\frac{\log(v-1)}v\,
\log\!\left(\frac{(v+1)(9/2-v)}{9/2}\right)dv .
$$

For clarity, $sF(s)/(2e^\gamma)$ is $1$ plus the integral of $\log(v-1)/v$ from $2$ to $s-1$ when $3<s\le 9/2$, and is one in the lower range used. Integrating $(sf(s))'=F(s-1)$ and exchanging the order gives

$$
\frac{e^{-\gamma}}a f(11/2)=4\log(9/2)+
4\int_2^{7/2}\frac{\log(v-1)}v\log\frac{9/2}{v+1}\,dv .
$$

The half-weighted upper integral with its prefactor is

$$
2\log 9+2\int_2^{7/2}\frac{\log(v-1)}v
\log\frac{(9/2)(9/2-v)}{v+1}\,dv ,
$$

since for fixed $v$ the inner integration is over $a\le t\le1/2-a(v+1)$ with integrand $1/(t(1/2-t))$. Subtraction gives the formula.

The coefficient exceeds $0.36922$ by the integer enclosure below. Fix $\eta,\delta$ sufficiently small and then $x$ sufficiently large to leave a positive margin above $c=0.369$. Any failure of (3) must have $E_d\gg M_d\gg x/(dL^2)$. The total error estimate in Section 3 proves the claimed reciprocal mass bound, finishing the theorem.

The following Python code uses upper sums for $J,K$ with $16384$ equal cells each. In $J$ the integrand decreases. In $K$ the first logarithm is bounded at the right endpoint, and the second logarithm and reciprocal are bounded at the left. For $u\ge1$ use $\log u=2\sum_{i\ge0} z^{2i+1}/(2i+1)$ with $z=(u-1)/(u+1)$. The upper bound uses a geometric tail after twelve terms. For the lower bound on $\log(3/2)$ omit its positive tail.

```python
"""Directed integer enclosure for the three linear sieve integrals."""
from fractions import Fraction

U = 10**14


def up(n, d):
    assert n >= 0 and d > 0
    return (n+d-1)//d


def log_upper(a, b):
    # z=(a-b)/(a+b); first twelve terms of 2*atanh(z) and geometric tail
    c, d = a-b, a+b
    assert 0 <= c < d
    v, total = up(U*c, d), 0
    for i in range(12):
        total += up(2*v, 2*i+1)
        v = up(v*c*c, d*d)
    return total + up(2*v*d*d, 25*(d*d-c*c))


N = 16384
J = 0
K = 0
for i in range(N):
    a, b = 3*N+8*i, 33*N    # u=a/b from 1/11 to 1/3
    J += up(8*b*log_upper(2*b-3*a, b), a*(b-a))
    a, b = 4*N+3*i, 2*N     # v=a/b from 2 to 7/2
    f = log_upper(a+3-b, b)
    g = log_upper((a+b)*(9*b-2*a), 9*b*b)
    K += up(3*f*g, a*U)
log_lower = sum(Fraction(2, (2*i+1)*5**(2*i+1)) for i in range(8))
lower = 4*log_lower - Fraction(2*(J+K), U)
print(J, K, lower.numerator*10**6//lower.denominator)
assert lower > Fraction(369, 1000)
```
~~~~~~

### File prior/Hybrid.md

~~~~~~markdown
# A uniform upper sieve for the composite terms in the prime phase

Let $n$ tend to infinity through the even integers. Put $L=\log n$, $\ell=\log L$ and

$$
g(d)=\prod_{\substack{p\mid d\\p>2}}\frac{p-1}{p-2},\qquad
\mathfrak S(n)=2g(n)\prod_{p>2}(1-(p-1)^{-2}),\qquad
B_n=\mathfrak S(n)n/L^2 ,
$$

where all products are over primes. Let $A_j$ count primes $p\le n-2$ for which $\Omega(n-p)=j+1$, with prime factors counted with multiplicity. Set $R=A_0$. The phase uses

$$
D_n=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil,\quad
z=(D_n+i)/D_n^2,\quad w_j=\operatorname{Im}((2D_n-i)z^j),\quad
C_n=\sum_{j\ge0}w_j A_j .
$$

**Theorem.** For every fixed $j\ge1$,

$$
A_j\le(3.75835+o_j(1)) B_n\frac{\ell^j}{j!}.
$$

Consequently, with $\lambda=(\log 2)/16$,

$$
\limsup_{\substack{n\to\infty\\2\mid n}}\frac{C_n+R}{B_n}
\le 3.75835\bigl(1-(1-2\lambda)e^\lambda\bigr)<0.17366 .
$$

Thus $R\ge0.174B_n$ suffices for strict negativity at every sufficiently large individual target. The proof uses no exceptional set. It does not give a lower bound for $R$. The improvement concerns composite levels, and no improvement for ordinary prime-pair upper bounds is claimed.

## 1. Two distribution estimates

Use $x=n$. We give the analytic inputs explicitly.

* [Lichtman, Theorem 1.7, equation (1.7)](https://arxiv.org/pdf/2309.08522#page=4) gives, for any fixed sufficiently small $\epsilon>0$ and $Q=x^{153/256-\epsilon}$, the estimate

$$
\sum_{\substack{m\le Q\\(m,n)=1}}\lambda_m
\left(\pi(x;m,n)-\frac{\pi(x)}{\varphi(m)}\right)
\ll_{\epsilon,A} x/L^A
$$

for every fixed $A$, for triply well-factorable weights of level $Q$. This is the version uniform for $0<|n|<x^{1+\epsilon}$, using the exponent bound $7/32$ recorded there. In particular $n=x$ is allowed. Fix $\epsilon$ small enough that $153/256-\epsilon>0.5973$. Triply well-factorable means that for **every** $Q_1Q_2Q_3=Q$ with $Q_i\ge1$, the weights are a Dirichlet convolution of three sequences bounded by one and supported on $m_i\le Q_i$. A fixed power of $L$ multiplying such a sequence is harmless.
* We also use [Bombieri–Vinogradov](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) up to any fixed power below $1/2$, in the form with absolute errors and divisor weights proved from it in the [elementary pointwise bound](Pointwise.md). We refer there also for the elementary quadratic sieve calculation and the estimates for large complementary divisors.

The parameters for the two estimates are

$$
a=0.546,\qquad q=0.597,\qquad b=0.49975,\qquad Z=0.174 .
$$

Here $a$ controls the ordinary linear sieve recursion, $q$ is a sufficient threshold for the three-factor splitting, $b$ is the level exponent for Bombieri–Vinogradov, and $x^Z$ is the initial sifting limit.

## 2. Reduction and recursion

Fix $j$ and take a small constant $h>0$ to be sent to zero after $x\to\infty$. Let $0<\delta<h^2$ be fixed. Write $n-p=dr$, where $r$ is the largest prime factor. By the [large divisor estimate](Pointwise.md), the cases $p\mid n$, $n-p<\sqrt n$ or $d>x^\delta$ cost $o_j(B_n\ell^j)$ for fixed $\delta$. The remaining $d$ satisfy

$$
d\le x^\delta,\quad (d,n)=1,\quad\Omega(d)=j.
$$

We sum over all such $d$ and drop the largest factor condition. For $r<x^Z$ the trivial cost $x^{\delta+Z}$ suffices. To count the rest, sieve the integers $(n-p)/d$ with $p\le n$ prime and $p\equiv n\bmod d$ by all primes below $x^Z$ not dividing $n$. Keep the multiplicities from different $d$.

A prefix consists of distinct decreasing primes $r_1>\cdots>r_k$ not dividing $n$, with $r_i=x^{t_i}$ and $h\le t_i\le Z$. Put $P=\prod_i r_i$, $s_i=t_1+\cdots+t_i$, $s=s_k$, and $s_0=0$. At the prefix let $S(P,t)$ count terms with $dP\mid n-p$ for which $(n-p)/(dP)$ has no prime factor below $x^t$ coprime to $n$. The sum over $d$ is understood. The initial call has $P=1,t=Z$, later calls have $t=t_k$. Buchstab's identity gives

$$
S(P,t)=S(P,h)-\sum_{\substack{x^h\le r<x^t\\(r,n)=1\\r\ {\rm prime}}}
S(Pr,\log_x r).
$$

Indeed the smallest eligible prime divisor below $x^t$ in an integer surviving at $x^h$ specifies the subtracted term uniquely. We seek an upper bound, so calls at even depths carry a plus sign, those at odd depths a minus sign.

1. Omit a call at odd depth $i$ if $s_{i-1}+3t_i\ge a$. This only increases the answer.
2. Stop a call at positive even depth $i$ if $s_{i-1}+3t_i>q$. Use a quadratic sieve upper bound there.
3. Expand every other call by the identity, evaluating its $S(P,h)$ term by a sieve with very small support. The recursion is finite since all $t_i\ge h$ and every retained odd index satisfies the first test strictly.

At any nonempty retained prefix $s<a$. For odd $k$ indeed $s+2t_k<a$. For positive even $k$ the preceding odd test gives $s+t_k<a$ since $t_k\le t_{k-1}$. At a stopped even call this implies

$$
s+2t_k>q,\qquad t_k>q-a,\qquad s<2a-q=0.495<b.
$$

## 3. Evaluation of the two kinds of terms

Use the overall scale

$$
M=B_n\sum_d\frac{g(d)}d,\qquad
d\mu_k=\prod_{i=1}^k\frac{dt_i}{t_i}.
$$

For fixed $h,\delta,j$, the sum over $d$ is asymptotic to $\ell^j/j!$. The upper bound follows from the ordered expansion in [Pointwise.md](Pointwise.md). For the lower bound take distinct primes at most $x^{\delta/j}$ coprime to $n$, whose reciprocal sum is $\ell+o(\ell)$ by Mertens' theorem, since the primes dividing $n$ have reciprocal sum $O(\log(2\ell))$ by splitting at $\log n$. Repetitions have lower order.

**Stopped even prefixes.** Their contribution is bounded above, after division by $M$, by the integral over that region of

$$
\frac{2}{b-s}\,d\mu_k+o(1)
$$

where the error is meant after integration. To see this, use the quadratic sieve of [Pointwise.md](Pointwise.md) with $dP$ in place of $d$ and support up to $x^{(b-s)/2}$. This support lies below $x^{t_k}$ because $s+2t_k>q>b$. Thus the square majorizes even the sifted set at the stopping point. The uniform reciprocal main term computed there is

$$
(1+o(1))\frac{2}{b-s}\,B_n\,\frac{g(dP)}{dP}.
$$

The moduli are at most $x^{b+\delta}$, below $x^{1/2}$ by a fixed power for small $h$. The additional choices of $P$ for a modulus cost at most a fixed divisor power, since $P$ divides the modulus and is ordered. Thus the total errors are negligible by Bombieri–Vinogradov. Since $d<x^h$, $g(dP)=g(d)g(P)$ with $g(P)=1+o(1)$ uniformly for fixed $h$. Summing $1/P$ gives $d\mu_k$ by Mertens' estimate and rectangular approximation. The excluded primes dividing $n$ above $x^h$ have total reciprocal mass $o(1)$.

**Terms at $x^h$.** We claim that the signed contribution of $S(P,h)$ at any expanded depth is bounded above in the same normalization by integrating

$$
\frac{e^{-\gamma}}h\left((-1)^k+O(e^{-u})\right)d\mu_k,\qquad
u=h^{-1/2},
$$

up to $o(1)$ for fixed $h$. Here $\gamma$ is Euler's constant. We give details because a plain application of distribution with absolute errors beyond level $1/2$ would be invalid.

Here are elementary upper and lower sieve weights for the terminal sums. Use primes $p<x^h$ coprime to $n$, grouped into intervals $[x^{h/2^{i+1}},x^{h/2^i})$, $i\ge0$. Use only nonempty groups. In group $i$, take the inclusion-exclusion sums $U_i,L_i$ through orders $m_i$ and $m_i-1$ respectively, with $m_i$ the smallest even integer at least $u/8+i$. Bonferroni's inequalities give $L_i\le I_i\le U_i$ for the indicator $I_i$ of surviving that group. An upper weight is $\prod_i U_i$. A lower weight is

$$
\prod_i U_i-\sum_i (U_i-L_i)\prod_{j\ne i} U_j .
$$

This follows by telescoping since $U_i\ge I_i\ge0$. Both expansions have coefficients $\xi_e$ on squarefree products of these primes, independent of $d,P$. Each coefficient has absolute value at most one plus the number of groups, $O(1+\log\log x)$, which is harmless in the distribution estimate. The support is at most $x^{\sqrt h}$ since $h\sum_i m_i2^{-i}\le h(u/4+6)\le\sqrt h$ for sufficiently small $h$. In the expected term the local densities are

$$
\frac{\varphi(dP)}{\varphi(dPp)}=
\begin{cases}1/p&p\mid d,\\1/(p-1)&p\nmid d,\end{cases}
$$

since $p\nmid P$. The sum of densities in each group is bounded by an absolute constant $C$ by Mertens' estimate and domination by $1/(p-1)$ on odd primes. Each density is at most $1/2$. In the multiplicative model this gives survival probability at least $e^{-2C}$ per group. The expected difference $U_i-L_i$ is at most $C^{m_i}/m_i!$ by expanding the power. Both weights therefore have expected value equal to the full survival product up to relative error $O(e^{-u})$, uniformly as $u$ grows. Indeed the sum of the individual relative errors is bounded by $e^{2C}\sum_i C^{m_i}/m_i!=O(e^{-u})$ by factorial growth, and the upper product increases by a factor of at most the exponential of that sum. Thus the expected count is $\pi(x)/\varphi(dP)$ times the survival product with this relative error. Mertens' product gives

$$
\frac{\pi(x)}{\varphi(dP)}
\prod_{\substack{p<x^h\\p\nmid n}}\left(1-\frac{\varphi(dP)}{\varphi(dPp)}\right)
=(1+o(1))\,B_n\,\frac{g(d)}{dP}\frac{e^{-\gamma}}h .
$$

Indeed the prime two is omitted, each odd prime away from $nd$ gives the factor $1-1/(p-1)^2$ relative to $1-1/p$, the omitted divisors of $n$ give $g(n)$ after extracting that product, and the correction at $d$ including $1/\varphi(d)$ gives $g(d)/d$. Primes in $nP$ above the cutoff change these products by $1+o(1)$.

To bound the progression error, partition the prefix region into boxes in the $t_i$ of small fixed mesh. For an interior box with disjoint coordinate intervals in decreasing order the modulus weights are the convolution of the $k$ prime interval indicators with one sequence

$$
H(m)=\sum_{de=m}\xi_e ,
$$

where $d$ has the restrictions above and all variables are coprime to $n$. This sequence is supported on $m\le x^{\delta+\sqrt h}$ and is $O_j(L^{j+1})$, as a divisor with $j$ prime factors is specified by $j$ choices among $O(L)$ factors.

For any $Q_1Q_2Q_3=Q$ as in Section 1, regard $\log_x Q_i$ as three capacities. Insert the prime intervals in order using their upper exponents. A box meeting the expanded region satisfies $s_{i-1}+3t_i\le q$ there for every $i$. The mesh can be chosen so small, depending on $h$, that the upper exponents satisfy the same inequalities with $0.5972$ in place of $q$. Hence at each insertion at least one remaining capacity is as large as the next exponent, by summing the three capacities. At the end the used capacity is at most $a+o_{\rm mesh}(1)$, so the single factor $H$ also fits in one remaining capacity for sufficiently small $h$. The three grouped convolutions are bounded by $O_{h,j}(L^{j+1})$ because the large prime factors lie in disjoint intervals above all prime factors of $H$. Dividing by a fixed common bound to the third power gives the required three-factor property for every splitting of $Q$. Lichtman's estimate thus applies to this box.

For boxes meeting a boundary, including ties, one may drop the restrictions on ordering and the box's internal linear inequalities to majorize the **actual nonnegative** $S(P,h)$ sums, using upper weights. Even with repeated intervals a grouped convolution has at most $k!$ ways to assign the large prime factors, a constant here. Repeated prime values in a box also cause no problem, since the small sieve primes do not divide $P$ and $P/\varphi(P)=1+o(1)$. The enlarged boxes still meet the capacity bounds just proved. Their total limiting mass tends to zero with the mesh because the boundaries are finitely many hyperplanes in $[h,Z]^k$. This establishes the claimed evaluation, taking $x\to\infty$ before refining the mesh.

## 4. Comparing the recursion to the linear sieve

Define the classical linear sieve functions $F,f$ for positive arguments by $F(v)=2e^\gamma/v$ through $v=3$, $f(v)=0$ through $v=2$, and $(vF(v))'=f(v-1)$ and $(vf(v))'=F(v-1)$ beyond the respective cutoffs, extending continuously.

We recall why $F\ge1\ge f$. For $v\ge1$ let $d(v)=v(F-f)(v)/(2e^\gamma)$. It equals one through 2, and $d'(v)=-d(v-1)/(v-1)$ thereafter. Hence $(v-1)d(v)=\int_{v-1}^v d(s)\,ds$ for $v\ge2$ by differentiation and agreement at 2. This rules out a first zero, so $F>f$. On $(2,3]$ the first function decreases and the second increases, since $F$ decreases there and $vf'=F(v-1)-f(v)>0$ using $F(v-1)>F(v)>f(v)$. Above 3, up to a first failure of strict monotonicity, $vF'=f(v-1)-F(v)<0$ and $vf'=F(v-1)-f(v)>0$ by the strict gap. These strict derivative signs persist at any proposed first failure, excluding it.

The limits coincide since $0<d(v)\le1$. To identify them, set $T=F+f$ on $[1,\infty)$ and zero below one. Then $(vT(v))'=T(v-1)$ above 1, with jump $2e^\gamma$ at 1. Its Laplace transform $J(t)=\int_1^\infty T(v)e^{-tv}\,dv$ satisfies $-tJ'(t)=e^{-t}(2e^\gamma+J(t))$ by integration by parts. Since $J(\infty)=0$,
$$
J(t)=2e^\gamma\left(\exp\left(\int_t^\infty e^{-s}\frac{ds}{s}\right)-1\right).
$$
Integration by parts and $\Gamma'(1)=-\gamma$ give $\int_t^\infty e^{-s}\,ds/s=-\log t-\gamma+o(1)$ at zero. Thus $tJ(t)\to2$, which is also the limit of $T$ by dominated convergence after rescaling. Both limits are one.

Define

$$
U(c,t)=e^{-\gamma}F(c/t)/t,\qquad V(c,t)=e^{-\gamma}f(c/t)/t.
$$

The differential equations give, whenever $c>t\ge h$,

$$
\begin{aligned}
U(c,t)&=U(c,h)-\int_h^t V(c-v,v)\,\frac{dv}{v},\\
V(c,t)&=V(c,h)-\int_h^t U(c-v,v)\,\frac{dv}{v}\qquad(c>2t).
\end{aligned}
$$

For the first formula the integrand is zero at $3v\ge c$. These formulas therefore expand $U(a,Z)$ in exactly the same signed recursion as Section 2, with $c=a-s$ at each node. The odd omissions are zero integrands. The condition on $V$ holds at every retained odd depth. At each expanded node the signed terminal value at $h$ is at least $(-1)^k e^{-\gamma}/h$, since $F\ge1$ and $f\le1$. The total error in replacing actual terminal sums by these bounds, after taking the large-$x$ limit, is at most

$$
O\left(h^{-1}e^{-u}\sum_{k\ge0}\frac{\log^k(Z/h)}{k!}\right)
=O(h^{-2}e^{-u})=o_{h\to0}(1).
$$

At each stopped even prefix with $s+2t_k>q$, the comparison value $U(a-s,t_k)$ equals $2/(a-s)$, because $a<q$. Thus the additional cost is bounded by the sum of integrals over stopped regions of

$$
\Delta(s)\,d\mu_k,\qquad \Delta(s)=\frac{2}{b-s}-\frac{2}{a-s}.
$$

Both $\Delta$ and its derivative are positive here. Since $3<a/Z<4$, direct integration gives

$$
U(a,Z)=\frac2a\left(1+\int_2^{a/Z-1}\frac{\log(v-1)}{v}\,dv\right)
\le\frac2a\left(1+\frac{(a/Z-3)^2}{4}\right).
$$

## 5. Integer enclosure

Write a stopped prefix as $m$ preceding coordinates followed by $v,w$ with $w\le v$. All coordinates lie in $[q-a,Z]$, since $w>q-a$. The preceding odd test forces $(m+3)(q-a)<a$, hence $m=0,2,4,6$. If $r$ denotes the sum of the first $m$ coordinates, the required conditions include

$$
r+3v\le a,\qquad r+v+3w>q .
$$

Drop all other linear tests except ordering to get an upper bound. Use units $1/T$ for $T=4000$ and write $D=Ta$, $Q=Tq$, $A=Tb$, $Z_0=TZ$. A coordinate in bin $[k,k+1)$ in these units has logarithmic measure at most $1/k$. For the bin $k$ of $v$, tabulate the total product of these bounds for nonincreasing $m$ preceding bins at least $k$ whose indices sum to $s$. When index $k$ is admitted in descending order, such lists either existed before or end in $k$, giving the recurrence in the code. Allowing unordered values inside equal bins enlarges the bound.

The two displayed tests force $s+3k\le D$ and $s+m+4(k+1)>Q$. The logarithmic measure of possible $w$ is at most $(3(k+1)-b_0)/b_0$ with $b_0=Q-s-m-k-1$, since $Tw>b_0/3$ and $Tw\le k+1$. With $v_0=s+m+2(k+1)$ the total exponent is at most $v_0/T$, so $\Delta$ is bounded by $2T(D-A)/((A-v_0)(D-v_0))$. The code checks that denominators stay positive in every included cell. All roundings are upwards.

The four costs, rounded up in units of $10^{-7}$, are $449325,310350,19508,6$. The total including the initial estimate is at most $3.7583445$. Thus after sending $h$ to zero we obtain the asserted fixed-level bound. The following Python program uses only integer and rational arithmetic.

```python
"""Integer upper enclosure for the hybrid upper sieve."""
from fractions import Fraction


def ceil_ratio(a, b):
    assert a >= 0 and b > 0
    return (a+b-1)//b


T, D, Q, A, Z = 4000, 2184, 2388, 1999, 696
unit = 10**21
assert 11*(Q-D) > D and 2*D-Q < A < T//2
P = [[0]*(D+1) for _ in range(7)]
P[0][0] = unit
cost = [0]*4
for k in range(Z-1, Q-D-1, -1):
    for i in range(1, 7):
        old, row = P[i-1], P[i]
        for s in range(i*k, min(i*(Z-1), D)+1):
            if old[s-k]:
                row[s] += ceil_ratio(old[s-k], k)
    for m in (0, 2, 4, 6):
        lo = max(m*k, Q-4*(k+1)-m)
        hi = min(m*(Z-1), D-3*k)
        for s in range(lo, hi+1):
            b = Q-s-m-k-1
            v = s+m+2*(k+1)
            assert 0 < b <= 3*(k+1) and v < A
            num = P[m][s]*(3*(k+1)-b)*2*T*(D-A)
            den = b*k*(A-v)*(D-v)
            cost[m//2] += ceil_ratio(num, den)
base = Fraction(2*T, D)*(1+Fraction(D-3*Z, 2*Z)**2)
total = base + Fraction(sum(cost), unit)
print([ceil_ratio(c*10**7, unit) for c in cost])
print(ceil_ratio(total.numerator*10**7, total.denominator))
assert total < Fraction(375835, 100000)
```

## 6. From fixed levels to the phase

For fixed $j\ge1$ the binomial expansion gives $w_j=(2j-1+O_j(D_n^{-2}))D_n^{-j}$. Uniformly $|w_j|\le(2j+1)(2/D_n)^j$ by telescoping $(1+i/D_n)^j-1$. The coarse level estimate (3) in [Pointwise.md](Pointwise.md) after discarding $O(L+\sqrt n)$ terms is $A_j\ll B_n(j+1)^2(\ell+O(1))^j$. Thus the discarded terms have total weight $o(B_n)$ and the remaining normalized absolute tail is bounded by the tail of a convergent series $O((j+1)^3 4^{-j})$, since $\ell/D_n\to\lambda$. Applying the fixed-level bounds and summing gives

$$
3.75835\sum_{j\ge1}(2j-1)\frac{\lambda^j}{j!}
=3.75835\bigl(1-(1-2\lambda)e^\lambda\bigr).
$$

For the decimal upper estimate one may use $\lambda<0.693148/16$ and the first five terms of the exponential series as a lower bound for $e^\lambda$ at that upper endpoint, since $1-(1-2v)e^v$ is increasing for $v\ge0$. The logarithm bound follows by summing $2\sum_{i\ge0}3^{-2i-1}/(2i+1)$ through $i=6$ and bounding the remainder by a geometric series. This completes the phase bound.
~~~~~~

### File prior/ImprovedMean.md

~~~~~~markdown
# A stronger concentration estimate for the prime summands

Fix $A>0$. Take a large even integer $n$, $L=\log n$, and an interval $I\subset[n/4,3n/4]$ of length $H\ge n/L^A$. Use the normalization

$$
M=\frac{\mathfrak S(n)H}{L^2},\qquad
\mathfrak S(n)=2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{r>2,\ r\mid n}\frac{r-1}{r-2},
$$

with prime indices. Count $p\in I$ prime in $S(a)$ if every prime divisor of $m=n-p$ is at least $n^a$. Among these let $P_2(a)$ count those with at most two prime factors of $m$, with multiplicity. Write $R$ for the number with $m$ prime and $\bar J(a)$ for the mean over $S(a)$ of

$$
J(m)=\sum_{r^e\parallel m}e(\log r/\log m)^2.
$$

**Theorem.** For all sufficiently large even integers, uniformly in these intervals,

$$
S(0.273)>0.026 M,\qquad P_2(0.26)>0.019 M.
$$

At any $a=1/4+o(1)$ one has, eventually along that choice,

$$
S(a)>0.764 M,\qquad P_2(a)>0.210 M,\qquad
0.387<\bar J(a)\le 0.6064+0.412\,R/S(a).
$$

The bounds improve the constants in [the initial concentration test](Concentration.md). They allow $R=0$. A lower bound $\bar J(a)\ge0.607$ at one such cutoff and interval would suffice for a prime pair.

We use two estimates beyond the square-root level. In the first we place a distinguished prime divisor of $m$ into one particular modulus factor of the dispersion estimate. In the second we apply a bilinear estimate to the products making up $m$ before sieving $n-m$.

## 1. Distribution with a distinguished divisor

Put $\theta=7/32$ and

$$
z=0.1275,\quad
t_1=(1-\theta)/4,\quad
t_2=(1-\theta/2-1/3)/(5/2),\quad
t_3=(3/2-\theta-1/3)/4.
$$

For $z\le t\le t_3$ put

$$
c(t)=\min\{(1+t)/2,\ 1-\theta/2-3t/2,\ 2-\theta-1/3-4t\},
\qquad d(t)=c(t)-t.
$$

The branches change at $t_1,t_2$. In particular $d(t)>t$ on the whole interval.

**Distribution claim.** Consider a modulus weight given by a Dirichlet convolution of a bounded sequence supported up to $n^t$ and a sequence well-factorable at level $n^D$, where $D=d(t)-\xi$ and $\xi>0$ is fixed and sufficiently small. Here well-factorable means that for every splitting $n^D=UV$, $U,V\ge1$, the second sequence is a convolution of two bounded sequences supported up to $U,V$. Fixed log powers in the bounds are harmless. Suppose also that the full weight $\lambda_q$ is bounded by a fixed log power, as in the application below. Then, for every $B>0$,

$$
\sum_{(q,n)=1}\lambda_q\left(
\#\{p\in I:p\equiv n\bmod q\}-\frac{\pi(I)}{\varphi(q)}
\right)\ll_{B,\xi} n L^{-B}. \tag{1}
$$

Here $p$ denotes a prime. The claim also holds if the first sequence is supported up to $n^{t+\eta}$ for sufficiently small fixed $\eta$ depending on $\xi$.

**Proof.** We give the factorization check against [Lichtman, Proposition 5.2 and proof of Proposition 3.1, pp. 20–23](https://arxiv.org/pdf/2309.08522#page=20). We require uniformity in the growing residue $n$. We use the supremum in Proposition 5.2 directly. In particular the notation for the implied constant in (6.12) of that paper need not be interpreted as uniform. The $5/8$ distribution result of [Pascadi, Theorem 1.3 and the remark on p. 4](https://arxiv.org/pdf/2505.00653#page=4) addresses small residues and does not supply the large-residue assertion used here.

Work on dyadic intervals $[x,2x]$ with $x\asymp n$. Choose a small $\epsilon>0$ compared with $\xi$, and $\eta$ smaller still. In the Type II estimate let $N=x^u$ with $3\epsilon\le u\le1/3+3\epsilon$. Choose the three exponents of the modulus factors in order as

$$
v_1=\min(u-2\epsilon,D),\qquad v_2=t,\qquad v_3=D-v_1 .
$$

The first and third factors come from the well-factorable weight and the second is the distinguished sequence. Converting between $x$ and $n$ costs $O(1/\log x)$ in exponents. The same argument allows the increase of $v_2$ by $\eta$. After dyadic subdivision all bounds use upper endpoints, since the powers of the three modulus variables in each condition are positive.

The four hypotheses of Proposition 5.2, with residue bounded by $x^{1+\epsilon}$, require

$$
\begin{aligned}
v_1&<u-\epsilon,\\
2u+v_2+2v_3&<1-8\epsilon,\\
u+v_1+5v_2+2v_3+
\max\{\theta(1+\epsilon),2\theta(u+v_3-v_2)\}&<2-15\epsilon .
\end{aligned}
$$

The first is immediate and the maximum is its first entry since $u+v_3\le\max(D+2\epsilon,1/3+3\epsilon)<1/2$. If $v_1=u-2\epsilon$, the last two left sides are, up to $O(\epsilon+\eta+1/\log x)$, at most $2D+t$ and $2D+5t+\theta$. These are at most $1-2\xi$ and $2-2\xi$ by the first two branches. If $v_1=D$, the corresponding bounds are $2/3+t$ and $1/3+D+5t+\theta$, strictly below one and at most $2-\xi$, respectively. The last branch accounts for this possible shortage of modulus factors outside the distinguished sequence.

For precision, the reduction to these four inequalities is as follows.

* In [Lichtman, §3, pp. 9–10](https://arxiv.org/pdf/2309.08522#page=10), apply the same Heath-Brown identity with three pairs of variables to the von Mangoldt function restricted to integers with least prime factor above $x^{1/(\log\log x)^3}$. For primes of size $x$ this restriction is automatic. Higher powers cost $x^{1/2+o(1)}$ after summing the progression terms, since $n-p^j\ne0$ on $I$ and the number of its divisors is $x^{o(1)}$. The mean terms also cost $x^{1/2+o(1)}$. Partial summation recovers (1).
* In each dyadic term with a variable in $[x^{3\epsilon},x^{1/3+3\epsilon}]$, take that variable as $N$ and group the rest. The reduction in the proof of Proposition 3.1 through (5.19) removes the product interval by Lemma 4.2 and handles divisor-bounded coefficients by truncation. These steps precede the use of triple factorability. The single variable has the Siegel–Walfisz property (2.2), and is supported on the requisite rough integers. At (5.20) perform exactly the splitting above for this $N$, rescale the three factors by their log bounds, and apply Proposition 5.2 to the dyadic pieces. Coprimality to $n$ is imposed on each piece. All losses are fixed log powers. Dyadic moduli below $x^{1/2-\epsilon}$ can also be treated by ordinary Bombieri–Vinogradov for convolutions as in that proof.
* With no variable in the indicated range, all Möbius variables are small. At most two unrestricted variables are large, and at least one is large. With one large variable the elementary progression estimate in Lemma 3.4 applies since it has size $\gg x^{1-15\epsilon}$. With two, Proposition 3.2 suffices, since the remaining product is $O(x^{12\epsilon})$ and the full modulus is below $x^{0.60}$. These estimates take absolute errors in the modulus and use only the log bound on the full weight. In every case the choices of log savings can absorb the dyadic subdivisions.

To recall why rough restriction preserves (2.2) in the second step, on the single variable it convolves $1$ or $\mu$ with a sequence of modulus at most one supported on integers with every prime factor at most $w=x^{1/(\log\log x)^3}$. The two convolution factors on these smooth integers are respectively $\mu$ and $1$. The reciprocal sum over smooth integers is $O(\log w)$, and above $\sqrt N$ it saves arbitrary log powers by Rankin's bound with exponent $1/\log w$. Indeed the Euler product at $1-1/\log w$ is $O(\log w)$ by Mertens' estimates and partial summation. Below $\sqrt N$ use the ordinary Siegel–Walfisz bound on the complementary variable with the same coprimality restriction, as in Definition 2.1 of the cited paper. Logarithmic factors on the single variable are handled by partial summation.

This proves (1). The particular split can depend on $N$ because the same modulus weight is factored anew for each dyadic sum.

## 2. Sifting to and beyond the fourth root

First use [Section 1 of the initial lower sieve](Concentration.md) with $Z=z$, keeping $c=0.546$, $q=0.597$, $b=0.49975$ in its notation. The proof needs $3Z\le q$ and $2Z<c$, both still true. With the new cutoff $4<c/Z<5$. The differential equation $(sf(s))'=F(s-1)$ and $F(v)\ge2e^\gamma/v$ give the lower estimate $f(s)\ge2e^\gamma\log(s-1)/s$ also above four. Thus

$$
\liminf S(z)/M\ \ge\ \frac2{0.546}\log(0.546/z-1)-E,
$$

where $E$ is bounded by the same stopped integrals with the new cutoff. The code below repeats the integer enclosure of Section 4 of that note, changing the top bin from 796 to 510.

Next remove first prime factors $r$ of $m$ with exponent $t=\log r/L\in[z,t_3]$. Their total cost in units of $M$ is at most, in the limit,

$$
\int_z^{t_3}U(d(t),t)\frac{dt}t,\qquad
U(d,t)=\frac{e^{-\gamma}}{t}F(d/t). \tag{2}
$$

Here is why the linear sieve level used in (2) is available. Partition the range of $t$ into small fixed intervals. On each use the upper sieve on $m/r$ to remove prime factors below $r$, with level exponent $d_0$ slightly below the infimum of $d(t)$ on the interval. Use (1) with the first sequence the prime $r$. One may first replace the sifting exponent by the lower endpoint of the interval, increasing the count. Cases $r^2\mid m$ cost $O(n^{1-z})$. The progression tests on the remaining factors have density $1/(\ell-1)$ at primes $\ell\nmid n$ below that lower cutoff. The normalization follows from the prime number theorem in $I$, Mertens' product estimate and $\sum_r1/(r-1)$ over the interval tending to its $dt/t$ measure.

For the factorability detail use the upper Buchstab recursion of [the hybrid sieve, Sections 2–4](Hybrid.md), now with exponent $d_0$ for the remaining factors and with **no** extra stopping test. As there, retain the alternating prefix of decreasing prime exponents $w_i\ge h$, discarding negative calls when $\sum_{j<i}w_j+3w_i\ge d_0$ at odd depth. At each retained index,

$$
\sum_{j<i}w_j+2w_i\le d_0.
$$

At odd indices this follows directly and at even indices it follows from the preceding test and ordering. For each sufficiently fine prefix box and every splitting of $n^D$ into two capacities with $D>d_0$, the large factors therefore fit successively in the larger remaining capacity. The small-prime weight of support $n^{\sqrt h}$ fits last by the fixed slack. Choose $h$ small after choosing the slack. Coefficients of each grouped convolution and of the full weight are bounded by fixed log powers, since at most a fixed factorial many assignments of the primes above $n^h$ are possible, and the small-prime part is determined. This verifies all weight conditions of (1). The positive upper comparison for boundary boxes, the terminal weights and the integrated error $O(h^{-2}\exp(-1/\sqrt h))$ are exactly those of the hybrid proof. The comparison now gives $U(d_0,t)$ with no stopped cost. Take the large-$n$ limit first, refine the prefix mesh and send $h$ to zero, then refine the $t$ intervals and send the distribution slack to zero. This gives (2).

For $t\ge t_3$ up to any fixed $a\le0.273$, use the ordinary quadratic sieve at each $r$ as in the initial lower sieve. This costs at most $\int_{t_3}^a 2\,dt/[t(1/2-t)]$. In particular the support test $3t>1/2$ holds there.

For $t\ge1/7$ in (2) we have $d(t)/t\le3$, so $U=2/d(t)$. On $[z,1/7]$, $d(t)=(1-t)/2$ and $3\le s=d(t)/t<4$. The differential equations of the linear sieve give

$$
U(d(t),t)=\frac2{d(t)}
\left(1+\int_2^{s-1}\frac{\log(v-1)}v\,dv\right)
\le\frac2{d(t)}\left(1+\frac{(s-3)^2}{4}\right).
$$

The excess integrated against $dt/t$ is at most $49(1/7-z)^3/(12z^3(1-z))$, since $s-3=7(1/7-t)/(2t)$. All remaining integrals are elementary, using

$$
\int_l^u\frac{2\,dt}{t(\alpha-\beta t)}
=\frac2\alpha\log\frac{u(\alpha-\beta l)}{l(\alpha-\beta u)}.
$$

The resulting lower constant $B$ at $a=1/4$ exceeds $0.764138$ by the check below. For $1/4\le a\le0.273$,

$$
\liminf S(a)/M\ge B-4\log\frac{a}{1/2-a}. \tag{3}
$$

Monotonicity and continuity give the lower constant $B$ also at $a=1/4+o(1)$.

## 3. Bounding the products in the opposite direction

In the volume bound of [Section 2 of the concentration proof](Concentration.md), replace the multiplier four by $K=3.75835$ whenever at least one specified prime of the product has exponent bounded below by a fixed positive constant and at most $1/3$. This applies to all triples by choosing a smallest prime, and to the unbalanced semiprimes used below.

To prove this, put the ordered factors in fixed exponent boxes and separate the selected prime from the product of the others. Further split the two variables dyadically. On an interval $[x,2x]$ containing the products, $x\asymp n$, the smaller chosen prime sequence satisfies (2.2) of Lichtman by the prime Siegel–Walfisz theorem at the interval endpoints. It is supported above $x^{1/(\log\log x)^3}$ and has size parameter between $x^\epsilon$ and $x^{1/3+\epsilon}$. The other sequence is bounded by a fixed factorial. Thus [Lichtman, Proposition 3.1](https://arxiv.org/pdf/2309.08522#page=9) applies directly to the product sequence for the reduced class $n$ with triply well-factorable modulus weights up to $n^{0.5973}$. Indeed take $\epsilon$ so small that

$$
\min\left\{\frac{5-4\theta}{8-6\theta},
\frac{5-(1+\epsilon)\theta}{8}\right\}-50\epsilon>0.5973 .
$$

The product interval $n-I$ is allowed in that proposition. Boxes can be cut at $1/3$ in the chosen variable. For ordered triples one can partition according to the first index with exponent at most $1/3$, which always exists since the product is below $n$.

Sieve $n-m$ on this sequence by [the hybrid upper recursion](Hybrid.md), taking its auxiliary divisor equal to one and using its cutoff $0.174$ and all its original parameters. Its expanded terms use exactly the triply well-factorable estimate just checked. For its stopped terms use [the general Bombieri–Vinogradov theorem, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) at level $n^{0.49975}$ as in [the bilinear argument](Bilinear.md). Fixed divisor weights on absolute errors cost only log powers by Cauchy–Schwarz, since the population is bounded and its trivial progression error at modulus $q$ is $O(n\tau(q)/q)$. In both estimates remove the coprimality restriction from the population mean as follows. If all factors are at least $n^\sigma$ for fixed $\sigma>0$, a shared prime $r\mid q$ costs at most $O(n/r)$ products. Even with fixed divisor powers the sum of $1/\varphi(q)$ times those powers over multiples of $r$ is $O(L^{O(1)}/r)$ by the Euler product. Hence the total correction is $O(n^{1-\sigma}L^{O(1)})$. The dyadic sums incur only log losses. These estimates allow the same sieve densities, terminal estimates and stopped integrals as in the hybrid calculation, with initial population now equal to the number of products. Primes $n-m\in I$ exceed the sifting cutoff. This gives the upper multiplier $K\mathfrak S(n)/L$ on that population plus $o(M)$.

Taking volumes by the prime number theorem and reciprocal prime sums as in the cited concentration proof gives the asserted replacement by $K$. Boundary boxes are controlled by upper sums with vanishing volume. Repeated factors are negligible by summing $n/r^2$ over $r\ge n^\sigma$. In particular the triple volume divided by $3!$ is

$$
T(a)=\frac13\int_a^{1-2a}\frac{\log((1-t-a)/a)}{t(1-t)}\,dt .
$$

At $a=1/4+o(1)$ the four-factor volume is $o(1)$, and at $a=0.26$ four factors are impossible. Thus subtracting $KT(a)$ in (3) gives the stated lower bounds on $P_2$.

## 4. The mean

Take $a=1/4+o(1)$. On primes and semiprimes $J\ge1/2$. On triples the limiting logarithmic shares satisfy $t_i\ge1/4$ and $\sum t_i=1$, and the deficit $1/2-J$ is nonnegative. The switched volume with this weight is

$$
\frac16\int\frac{2\sum_{i<j}t_it_j-1/2}{t_1t_2t_3}\,dt_1dt_2
=\int_{1/4}^{1/2}\frac{1/2-t}{t}\,dt-\tfrac12 T(1/4)
=\tfrac12\log 2-\tfrac14-\tfrac12 T(1/4).
$$

Indeed each product $t_it_j$ cancels two denominator factors. The true logarithmic shares differ from the exponents by $O(1/L)$, and continuous upper sums apply. Multiplying by $K/B$ and subtracting from $1/2$ gives the claimed lower mean.

For the upper estimate put $v=0.29$ and $g(t)=t^2+(1-t)^2$. On semiprimes with smaller exponent $t$ we have $J\le g(t)$, and on three or more factors $J\le3/8+o(1)$ by convexity. Only semiprimes with $t<v$ can exceed $g(v)$ among composites. The volume of this excess is bounded by

$$
\int_{1/4}^v\frac{g(t)-g(v)}{t(1-t)}\,dt
=2v(1-v)\log\frac{3v}{1-v}-2(v-1/4).
$$

Add $K/B$ times this quantity to $g(v)$, and add $(1-g(v))R/S(a)$ for primes. This proves the upper mean by the following enclosures.

## 5. Reproducible enclosures

The first loop uses the stopped-prefix bin recurrence of [the initial concentration proof, Section 4](Concentration.md). The remaining bounds use the first fifteen terms for twice the inverse hyperbolic tangent at $(x-1)/(x+1)$ and a geometric tail to enclose $\log x$. For $T(a)$ the logarithmic numerator decreases, and the denominator is concave with maximum at $1/2$ when that point lies in the cell. Integer divisions round outward.

```python
"""Integer enclosure for the hybrid lower sieve."""
from fractions import Fraction


def ceil_ratio(a, b):
    assert a >= 0 and b > 0
    return (a+b-1)//b


T, D, Q, A, Z = 4000, 2184, 2388, 1999, 510
unit = 10**21
assert 12*(Q-D) > D and 2*D-Q < A < T//2
P = [[0]*(D+1) for _ in range(8)]
P[0][0] = unit
cost = [0]*4
for k in range(Z-1, Q-D-1, -1):
    for i in range(1, 8):
        old, row = P[i-1], P[i]
        for s in range(i*k, min(i*(Z-1), D)+1):
            if old[s-k]:
                row[s] += ceil_ratio(old[s-k], k)
    for m in (1, 3, 5, 7):
        lo = max(m*k, Q-4*(k+1)-m)
        hi = min(m*(Z-1), D-3*k)
        for s in range(lo, hi+1):
            b = Q-s-m-k-1
            v = s+m+2*(k+1)
            assert 0 < b <= 3*(k+1) and v < A
            num = P[m][s]*(3*(k+1)-b)*2*T*(D-A)
            den = b*k*(A-v)*(D-v)
            cost[m//2] += ceil_ratio(num, den)


def log_bounds(a, b):
    z = Fraction(a-b, a+b)
    assert 0 <= z < 1
    lo = sum(2*z**j/j for j in range(1, 31, 2))
    return lo, lo + 2*z**31/(31*(1-z*z))



F = Fraction
z = F(Z, T)
theta = F(7, 32)
r1 = (1-theta)/4
r2 = (1-theta/2-F(1, 3))*F(2, 5)
r3 = (F(3, 2)-theta-F(1, 3))/4
a0 = F(1, 4)
K = F(375835, 100000)
loss = F(49, 12)*(F(1, 7)-z)**3/(z**3*(1-z))
base = F(2*T, D)*log_bounds(D-Z, Z)[0] - F(sum(cost), unit) - loss
regions = [(F(1, 2), F(1, 2), z, r1),
           (1-theta/2, F(5, 2), r1, r2),
           (2-theta-F(1, 3), F(5), r2, r3),
           (F(1, 2), F(1), r3, a0)]
for alpha, beta, l, u in regions:
    base -= 2/alpha*log_bounds(u*(alpha-beta*l), l*(alpha-beta*u))[1]


def survivors(a):
    return base - 4*log_bounds(a, F(1, 2)-a)[1]


def triple(a):
    # Lower and upper sums on equal subintervals of [a, 1-2a].
    N = 12000
    lo = hi = 0
    b = N*a.denominator
    step = a.denominator-3*a.numerator
    left = N*a.numerator
    for i in range(N):
        x = left + step*i
        y = x+step
        bot = min(x*(b-x), y*(b-y))
        top = b*b//4 if 2*x <= b <= 2*y else max(x*(b-x), y*(b-y))
        c0, c1 = b-left-y, b-left-x
        p, q = c0-left, c0+left
        r, s = c1-left, c1+left
        assert 0 <= p < q and 0 <= r < s
        w, v = unit*p//q, ceil_ratio(unit*r, s)
        f = g = 0
        for j in range(1, 31, 2):
            f += 2*w//j
            g += ceil_ratio(2*v, j)
            w = w*p*p//(q*q)
            v = ceil_ratio(v*r*r, s*s)
        g += ceil_ratio(2*v*s*s, 31*(s*s-r*r))
        lo += step*b*f//(3*top)
        hi += ceil_ratio(step*b*g, 3*bot)
    return F(lo, unit), F(hi, unit)


v = F(29, 100)
low3, high3 = triple(a0)
deficit = log_bounds(2, 1)[1]/2 - F(1, 4) - low3/2
excess = 2*v*(1-v)*log_bounds(3*v, 1-v)[1] - 2*(v-a0)
lower = F(1, 2)-K*deficit/base
upper = 1-2*v*(1-v)+K*excess/base
a = F(26, 100)
two = survivors(a) - K*triple(a)[1]
print([ceil_ratio(c*10**7, unit) for c in cost])
for w in [base, base-K*high3, survivors(F(273, 1000)), two, lower, upper]:
    print(w*10**6//1)
assert base > F(764138, 1000000)
assert base-K*high3 > F(21, 100)
assert survivors(F(273, 1000)) > F(26, 1000)
assert two > F(19, 1000)
assert lower > F(387, 1000)
assert upper < F(6064, 10000)
assert 2*v*(1-v) < F(412, 1000)
```
~~~~~~

### File prior/LocalFactors.md

~~~~~~markdown
# A local factor-count criterion for a Goldbach representation

Fix any $A>0$. For each large even integer $n$, choose an interval of possible first summands of length at least $n/(\log n)^A$ inside $[n/4,3n/4]$. One may also prescribe any admissible residue class for that summand modulo any integer at most $(\log n)^A$.

For each prime $p$ in that interval and class, keep $m=n-p$ if all its prime factors are at least

$$
y=n^{1/4-(\log n)^{-1/4}}.
$$

**If more than $29/\sqrt{\log n}$ of the retained values, as a fraction of their total, have $\Omega(m)\equiv1\pmod 3$, then $n$ has a Goldbach representation in the chosen interval and class.** Here $\Omega$ counts factors with multiplicity. The assertion holds at every sufficiently large even $n$. It suffices to meet the criterion in a single admissible interval and class. We do not prove that every $n$ does so.

The point is that the denominator is uniformly large, even when $n$ has few or no prime pairs. A failure of Goldbach forces a common bias in the residues of the factor count throughout all the indicated progressions. We quantify this and give a simultaneous disjointness result below.

## Local counts

Put $L=\log n$. More generally fix any positive function $\delta=\delta(n)$ with $\delta\to0$ and $\delta L^{1/3}\to\infty$. Put $a=1/4-\delta$, $y=n^a$ and $Q=n^\delta$. Let $I\subseteq[n/4,3n/4]$ have length $H\ge n/L^A$. An admissible class $b\bmod d$ means $(b(n-b),d)=1$. For that interval and class write

* $S$ for the number of primes $p\in I$, $p\equiv b\bmod d$, with all prime factors of $n-p$ at least $y$,
* $U$ for the number of these with $\Omega(n-p)=4$,
* $C$ for the number with $\Omega(n-p)\equiv1\bmod3$, and
* $R$ for the number with $n-p$ prime.

All prime pairs in this interval survive for large $n$. Since $y^5>n$, we have the exact identity $C=R+U$. Set

$$
\mathfrak S(N)=2\prod_{r>2}\left(1-\frac{1}{(r-1)^2}\right)
\prod_{\substack{r>2\\ r\mid N}}\frac{r-1}{r-2},\qquad
M=\frac{\mathfrak S(nd)H}{\varphi(d)L^2},
$$

where $r$ runs through primes. Thus the local multiplier includes primes dividing the modulus even when they do not divide the target.

**Theorem.** At each sufficiently large even $n$ there is a set $\mathcal E_n$ of moduli $d\le Q$ with

$$
\sum_{d\in\mathcal E_n}\frac1{\varphi(d)}\ll_{A,B} L^{-B}
\quad\text{for every fixed }B>0 .
$$

For every $d\le Q$ outside that set, simultaneously for every admissible class and every such interval,

$$
S\ge (16-o(1))\,\delta M,\qquad
U\le (4096/9+o(1))\,\delta^3 M. \tag{1}
$$

All errors are uniform in these choices. In particular, no $d\le L^A$ is excluded for large enough $n$, since $1/\varphi(d)\ge L^{-A}$ there. We obtain

$$
R\ge C-\left(\frac{256}{9}+o(1)\right)\delta^2 S. \tag{2}
$$

The opening criterion follows with $\delta=L^{-1/4}$. More generally if $C/S>29\delta^2$, equation (2) yields $R\gg\delta^3 M$. For example $\delta=(\log L)L^{-1/3}$ lowers the sufficient fraction to $29(\log L)^2L^{-2/3}$ with the corresponding change in $y,Q$.

## 1. Uniformity in the modulus and interval

We use the [Rosser–Iwaniec sieve in Kumchev, Section 5.7.2, (5.108)–(5.117)](https://tigerweb.towson.edu/akumchev/distributionofprimesnotes.pdf#page=107). The level in both applications is

$$
D=n^\theta,\qquad \theta=1/2-\delta-\delta^2.
$$

Thus $QD=\sqrt n\exp(-\delta^2 L)$, below $\sqrt n$ divided by any fixed log power. At primes $r\nmid nd$ the sieve density is $1/(r-1)$, and primes dividing $nd$ are omitted. The dimension-one upper product condition holds uniformly by Mertens' product estimate, since all sieving primes are odd. For $t$ in a compact subinterval of $(0,1)$ the survival product is

$$
\prod_{\substack{r<n^t\\r\nmid nd}}\left(1-\frac1{r-1}\right)
=(1+o(1))\frac{e^{-\gamma}\mathfrak S(nd)}{t L}. \tag{3}
$$

Indeed dividing by $\prod_{r<n^t}(1-1/r)$ gives the local factors above. The prime divisors of $nd$ beyond the cutoff have negligible reciprocal sum since $nd\le n^{1+\delta}$. We use the linear sieve functions

$$
f(s)=\frac{2e^\gamma}{s}\log(s-1)\quad(2<s\le4),\qquad
F(s)=\frac{2e^\gamma}{s}\quad(1<s\le3).
$$

In particular we need the additive $O((\log D)^{-1/3})$ error in the sieve functions up to the endpoint $s=2$ from above. This is $o(\delta)$.

It suffices first to work with intervals with endpoints on a grid of spacing $n/L^{A+3}$ in $[n/5,4n/5]$, and length at least $n/(2L^A)$. Any desired interval is squeezed between two such intervals of relative length $1+O(L^{-3})$ compared to it. We may choose strictly smaller and larger intervals to allow any endpoint convention. Apply the lower bound to the inner interval and the upper bound to the outer one. There are only $L^{O_A(1)}$ grid intervals, so arbitrary logarithmic savings in summed errors suffice.

We describe the common error calculation. Suppose the discrepancy $E(k)$ is the maximum absolute error for a reduced residue class modulo $k$ in one of the applications. We will have

$$
\sum_{k\le QD}E(k)\ll_{A,B} nL^{-B}
\quad\text{for every }B>0,\qquad
E(k)\ll n\,\tau(k)/k ,
$$

where $\tau$ is the divisor count. For a given $d$, the sieve error is bounded by a constant times $\sum_{e\le D}E(de)$ since we use squarefree tests $e$ coprime to $nd$. Summing over $d\le Q$ costs at most the weight $\tau(k)$. This preserves arbitrary log savings by Cauchy–Schwarz, using $\sum_{k\le n}\tau(k)^3/k\ll L^{O(1)}$ from the Euler product. Sum both applications and all grid intervals. Discard moduli for which this combined error exceeds $n/(\varphi(d)L^{A+5})$. Their sum of $1/\varphi(d)$ has the asserted bound, and the remaining error is $o(\delta^3 M)$ on every grid interval. The use of maximum discrepancy makes the exceptional set independent of the choice of class.

## 2. The lower count

Sieve the primes $p\in I$, $p\equiv b\bmod d$ by the tests $p\equiv n\bmod r$ at primes $r<y$, $r\nmid nd$. Omitting primes dividing $nd$ loses no test. A divisor of $d$ cannot divide $n-p$ by admissibility. A prime divisor of $n$ dividing $n-p$ must equal $p$, which exceeds $y$. For squarefree $e$ on the sieve primes the combined test is a reduced class modulo $de$ by the Chinese remainder theorem. The population main term is $\int_I dt/\log t$ divided by $\varphi(d)$ and the local densities are those in (3). The required discrepancies follow from [Bombieri–Vinogradov](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) by partial summation at the endpoints, since these are comparable to $n$. The trivial bound in Section 1 follows by counting the integers in a class.

We have $\theta-2a=\delta-\delta^2>0$ for large $n$. The lower sieve and (3) give

$$
\frac S M\ \ge\ \frac{2}{\theta}\log\left(\frac{\theta}a-1\right)+o(\delta)
=(16+o(1))\delta .
$$

The relative $o(1)$ error in (3) multiplies a function of size $O(\delta)$ here.

## 3. Switching to four prime factors

For $U$, products with a repeated prime cost $O(n/y)$ by summing $n/r^2$ over $r\ge y$. This is $o(\delta^3 M)$ even at $d=Q$. Each remaining product has exactly $24$ orderings. We first count ordered quadruples of primes at least $y$, and sieve their product $m$ for primality of $n-m$. This is the switching principle from [Chen's argument as presented by Tao](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/).

### A population independent of the progression

Write $n-I$ with endpoints $J_0<J_1$ and let $\eta=L^{-A-5}$. Partition the first three prime ranges $[y,n]$ into disjoint intervals of multiplicative ratio $1+\eta$, clipping the last interval as needed. In a box with lower endpoints $U_1,U_2,U_3$, write $V=U_1U_2U_3$. Retain boxes with $Vy\le J_1$. Independently of the three prime choices in the box, use the following range for the fourth prime,

$$
r_4\ge y,\qquad
\frac{J_0}{(1+\eta)^3 V}\le r_4\le\frac{J_1}{V}.
$$

All desired quadruples are included. Let $b_I(m)$ count all these ordered boxed quadruples of product $m$, divided by $24$. Then $0\le b_I(m)\le1$ by uniqueness of prime factorization and disjointness of the first three partitions. This weight is independent of $d,b$, supported on $m\asymp n$ and has no prime factors below $y$ in its support.

**Volume bound.** We claim

$$
\sum_m b_I(m)
\le\left(\frac{1024}9+o(1)\right)\frac{\delta^3 H}{L}. \tag{4}
$$

For fixed first three primes the fourth range before intersection with $[y,\infty)$ has length $(H+O(\eta n))/V$ and endpoints comparable to $n/V\gg y$. The prime number theorem with arbitrary fixed logarithmic savings thus bounds its count by $(1+o(1))H/(r_1r_2r_3 aL)$ uniformly. Indeed $H/n\gg L^{-A}$ and $r_1r_2r_3/V\le(1+\eta)^3$. The variables $t_i=\log r_i/L$ satisfy

$$
t_i\ge a,\qquad t_1+t_2+t_3\le1-a+O(\eta/L).
$$

Their region is a translated simplex of side $4\delta+O(\eta/L)$. To evaluate the reciprocal prime sums uniformly on this shrinking region, cover it by cells of side $\delta^2$ in the $t_i$, starting at $a$. Each coordinate interval has prime reciprocal mass at most $(1+o(1))\delta^2/a$ by Mertens' formula with error $O(1/L)=o(\delta^2)$. The cells are contained in the simplex with side increased by $3\delta^2$. Consequently

$$
\sum_m b_I(m)
\le(1+o(1))\frac H L\frac{(4\delta)^3}{24\cdot6\,a^4}.
$$

As $a\to1/4$ this gives (4).

### Distribution of the boxed population

For this population take

$$
E(k)=\max_{(c,k)=1}\left|
\sum_{m\equiv c\bmod k} b_I(m)-
\frac1{\varphi(k)}\sum_m b_I(m)\right|.
$$

The trivial bound required in Section 1 follows from $b_I\le1$. For arbitrary logarithmic savings apply the [general Bombieri–Vinogradov theorem, Tao's Notes 3, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/). In each box the sequence is the Dirichlet convolution of the product sequence for the first three primes and the prime indicator on the fourth interval, divided by $24$. Their size parameters can be taken to be $(1+\eta)^3V$ and $J_1/V$. Both exceed a fixed power of $n$ and their product is $O(n)$. The sequences are bounded by six and one before division, satisfying the second moment hypotheses.

The fourth sequence satisfies the required Siegel–Walfisz property by [Siegel–Walfisz at its endpoints](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/), since for a nonempty interval the endpoints are comparable and have logarithm comparable to $L$. Removing primes dividing any additional integer at most $n$ costs $O(L)$, and the trivial progression and mean term bounds suffice for moduli larger than an arbitrarily chosen log power. The theorem applies up to $QD$ even after allowing for $L^{O_A(1)}$ boxes.

This first gives the desired estimate with the mean restricted to $(m,k)=1$. To remove that restriction, any common prime $r$ is at least $y$. The sum over $k$ of the resulting corrections is at most

$$
\ll n\sum_{r\ge y,\ r\ {\rm prime}}\frac1r
\sum_{\substack{k\le QD\\r\mid k}}\frac1{\varphi(k)}
\ll n L\sum_{r\ge y}\frac1{r(r-1)}\ll n L/y.
$$

Here $\varphi(ru)\ge(r-1)\varphi(u)$ and $\sum_{u\le n}1/\varphi(u)\ll L$ by an Euler product. This finishes the discrepancy estimate.

### The upper count

Restrict $m$ to $n-b\bmod d$ and sieve $n-m$ at primes below $n^{1/5}$ not dividing $nd$. Every desired prime $p=n-m$ survives. For each squarefree sieve test $e$, the two congruences on $m$ are $n-b\bmod d$ and $n\bmod e$, giving a reduced class modulo $de$. Thus the base mass is $\sum_m b_I(m)/\varphi(d)$ and the local densities are again those of (3). Since $1<5\theta<3$, the upper linear sieve gives

$$
U\le(1+o(1))\frac{2}{\theta}
\frac{\mathfrak S(nd)}{\varphi(d)L}\sum_m b_I(m)
+o(\delta^3 M).
$$

Combining with (4) and $2/\theta=4+o(1)$ proves the second inequality of (1).

## 4. Disjoint witnesses across all the classes

The congruence classes can be occupied simultaneously with no reuse of a prime. For every sufficiently large even $n$, every $d\le Q$ outside $\mathcal E_n$ and every admissible class there is a collection of representations

$$
n=p+\prod_{i=1}^j r_i,\qquad 1\le j\le3,\qquad
p\equiv b\bmod d,\qquad r_i\ge y,
$$

all variables prime. The collections can be chosen together so that **no prime occurs twice anywhere**, and each interval of length at least $n/L^A$ in $[n/4,3n/4]$ contains first summands from at least

$$
\left\lfloor n^{1/4-4\delta}\right\rfloor
$$

of the chosen representations for each such class.

At a Goldbach failure this forces every one of these disjoint witnesses to have $j=2$ or $3$. To prove the unconditional assertion, apply (1) with parameter $A+1$ from the outset and partition $[n/4,3n/4]$ into equal lengths between $n/(4L^A)$ and $n/(3L^A)$, using an integer number of pieces. Every requested interval contains a full piece. Work in each piece of length $H'$ and each class. Removing products of four primes, those with a repeated factor and $p=n/2$ still leaves

$$
\gg \delta H'/(dL^2)
$$

candidates by (1). None has $p$ among the product factors, since that would force $p\mid n$ and $n-p\le3n/4$ cannot have a prime factor as large as $n/4$ together with another at least $y$. A prime used as a first summand precludes at most one candidate in this piece and class by its first position. A prime $r$ used as a product factor precludes at most $H'/(dr)+1$ candidates by that position, since $(r,d)=1$ by admissibility. Therefore any used prime precludes at most $O(H'/(dy))$ candidates, as $H'\gg dy$.

There are $O(L^A Q^2)$ choices of piece and class including the modulus. Greedily choose the displayed number of witnesses for each, in any order. Before completion the number of used primes is at most

$$
O(L^A Q^2 n^{1/4-4\delta})=o(\delta y/L^2).
$$

Their exclusions cannot exhaust the candidate count in any requested piece and class. This proves the simultaneous assertion. It describes an arithmetic consequence of a putative failure. Excluding such a failure at every even target remains open.
~~~~~~

### File prior/Mixed.md

~~~~~~markdown
# Joint switching and a composite count with cancellation of the exceptional term

Use the **second row** of the [signed sieve](Signed.md), with
$$
a=0.095,\qquad b=0.35,\qquad \theta=0.499,\qquad \sigma=0.375.
$$
The first and second divisor weights, and hence $A,B$, stay fixed throughout. The new cutoff $u$ below affects an ordinary upper sieve only. We keep track of composite summands accepted by one switch but rejected by the other.

**Pointwise criteria.** For every sufficiently large even $X/2<n\le X$, either of the following conditions suffices for a prime pair in $I=[X/8,5X/8]$.

* $2A-B<0.060M+2(N_3(t)+N_5(t))$, with $t=\sigma/2$.
* Either row of this table holds, using just the two composite counts indicated.

| $u$ | Upper bound on $A$ | Lower bound on $N_2(u)+N_3(u)$ |
|---:|---:|---:|
| $0.15$ | $0.15M$ | $1.73JM$ |
| $0.1175$ | $0.23M$ | $2.68JM$ |

The first criterion retains the same signed sums as before and adds a nonnegative correction. Each row in the table gives a separate sufficient condition. The table trades a larger allowance for $A$ against an explicit composite count. It does not subsume every case of the [previous unsigned bound](Switched.md).

**Typical composite supply.** Both lower bounds in the last column hold simultaneously, unconditionally, except at
$$
O\big(X\exp(-c(\log X)^{1/3})\big)
$$
targets for some absolute $c>0$. **No progression is removed** for a possible real zero. We achieve this by combining counts with opposite exceptional terms. The exceptional-set estimate makes no assertion about the last column at an individual omitted target, and the upper bounds in the middle column remain separate requirements.

## 1. A common switching set

Write $L=\log X$, $H=|I\cap(n-I)|$, $M=\mathfrak S(n)H/L^2$ with the Goldbach singular series of the signed sieve. Let $R$ count ordered prime pairs in $I$. All switching counts are on the same set of pairs $j+m=n$, $j,m\in I$, where
$$
m=p_1p_2p_3,\qquad X^a\le p_1\le X^b<p_2<p_3
$$
with prime factors. Write $U$ for the count with $j$ prime and $N_k(v)$ for the count with $j$ a product of $k$ primes each at least $X^v$, allowing repetitions. Define
$$
J=\int_a^{1-2b}\frac{\log((1-b-s)/b)}{s(1-s)}\,ds.
$$
Denote by $V$ the first-side constant in equation (4) of the signed sieve. For a sufficiently fine fixed mesh that proof gives
$$
R\ge (V-\varepsilon)M-A/2-U/2 \tag{1}
$$
for all sufficiently large targets, with any preassigned small $\varepsilon>0$.

Call $j$ $v$-rough when each prime factor is at least $X^v$. The two indicators on the switching set are
$$
s=\mathbf1_{j\ t\text{-rough}}\mathbf1_{\Omega(j)\ \mathrm{odd}},\qquad
v=\mathbf1_{j\ u\text{-rough}}\mathbf1_{\Omega(j)\notin\{2,3\}},
\qquad t=0.1875 .
$$
Both retain every prime. Set $S=\sum s$, $T=\sum v$, $\Delta=\sum|s-v|$. Then
$$
U\le (S+T-\Delta)/2,\qquad
\Delta=N_3(t)+\sum_{k\ge4}N_k(u)-N_5(t).
$$
Indeed $s=1$ allows only one, three or five factors, and the intersection consists precisely of primes and the five-factor terms at $t$. This is the pointwise intersection identity from the finite engine. In particular, if $S_*,T_*$ are upper bounds on $S,T$, then
$$
R\ge (V-\varepsilon)M-A/2
-\frac14\min\{2S_*,2T_*,S_*+T_*-\Delta\}. \tag{2}
$$
The last option gains $(\Delta-|S_*-T_*|)/4$ over the better separate option whenever this difference is positive. Any lower bound on $\Delta$ suffices for that option.

The signed upper sieve in Section 3 of the signed argument applies to the entire sifted odd population, so
$$
S\le S_*=(J/\sigma+\varepsilon)M-B/2.
$$
The ordinary upper sieve in the [unsigned switching argument](Switched.md) gives
$$
T\le T_*=(G(u)J+\varepsilon)M-N_2(u)-N_3(u),
\quad
G(u)=\frac2\theta\left(1+\int_2^{\theta/u-1}\frac{\log(w-1)}w\,dw\right).
$$
Indeed in both applications the same triple population has the required ordinary distribution through $X^\theta$ and hence through $X^\sigma$. Omitting sieve primes dividing $n$ can only increase the upper counts. For both $u$ we have $3<\theta/u<5$, the displayed branch of the [linear upper sieve](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3). Subtracting $N_2(u)+N_3(u)$ removes disjoint subsets of genuine survivors.

We may also use the exact equality $U=S-N_3(t)-N_5(t)$. In (1) it gives
$$
R\ge 0.015 M-A/2+B/4+\tfrac12(N_3(t)+N_5(t)),
$$
using the original numerical margin with the same mesh tolerance. In particular this improvement needs no assumption about the sign of $B$. For the two table rows write $d$ for the required multiplier of $JM$. The [rational checks](Programs.md) give, in order,
$$
2V-(G(u)-d)J>0.1514,\qquad 2V-(G(u)-d)J>0.2341.
$$
Substitution of $T_*$ into (1) proves the table after making $\varepsilon$ sufficiently small. All uses of the first-side bound are compatible with a single fixed choice of fine mesh.

## 2. Canceling a possible exceptional term before estimating the error

Put
$$
C_2=\log((1-u)/u),\qquad
C_3=\frac13\int_u^{1-2u}\frac{\log((1-u-s)/u)}{s(1-s)}\,ds,\qquad
Z(n)=\frac{C_3}{C_2}N_2(u)+N_3(u).
$$
For each listed $u$ we have $0<C_3<C_2$ and $2C_3>d$. We prove
$$
Z(n)=(2C_3+o(1))JM \tag{3}
$$
outside the stated exceptional set. Since $Z\le N_2+N_3$, this suffices. The weights in (3) depend on $u$ only. They are chosen by the continuous volumes of the two factor regions.

Write $e(x)=e^{2\pi i x}$. Let $F$ be the exponential sum of the specified triple population on $I$, and $D_k$ that of the $k$-factor population in the first switched position at cutoff $u$. Write $D=(C_3/C_2)D_2+D_3$. The desired count is the coefficient at $n$ of $FD$. For the proof we can use ordered prime factors for $D_k$, dividing by $k!$, and count both orders of the large primes for $F$, dividing by 2. Repeated factors in these replacements affect $O(X^{1-\min(a,u)})$ integers by summing $X/p^2$ over the possible repeated prime. Since coefficients are bounded, the resulting error per target is negligible.

Use $Q=\exp(L^{1/3})$ and the disjoint arcs $\alpha=h/q+\gamma$, $(h,q)=1$, $q\le Q$, $|\gamma|\le Q/X$. Outside these arcs the [bilinear bound in Section 1](Arcs.md) gives $|F|\ll XL^6/\sqrt Q$. It applies since the arcs used here include the arcs of radius $Q/(qX)$. Also $\int |D|^2\ll X$ by Parseval. Thus the squared minor-arc coefficients sum to $O(X^3L^{12}/Q)$. Apart from $O(XL^{18}/Q)$ targets their magnitudes are at most $X/L^3$.

On the arcs use the [character expansion and prime estimate](First.md) with the possible primitive exceptional character $\chi$ of conductor $r\le Q$ and real zero $\beta>1-c_0/\sqrt L$. All factors have size at least $X^{\min(a,u)}$ and are units. The [classical prime estimate with exceptional term](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) applies at every factor scale since $\log Q=o(\sqrt L)$. A real zero left of this threshold contributes at most a relative $O(\exp(-c_1\sqrt L))$ at these scales for some $c_1>0$.

More explicitly, for each product population $P$ with $k$ factors, let $g_P(x)$ be the density obtained by replacing each prime variable $p$ by $dp/\log p$, with the same product restrictions and ordering factors. Put
$$
J_P(\gamma)=\int_I g_P(x)e(\gamma x)\,dx,\qquad
K_P(\gamma)=\int_I x^{\beta-1}g_P(x)e(\gamma x)\,dx.
$$
Then for each fixed $T_0$ the expansion with error $O_{T_0}(XQ^{-T_0})$ is
$$
P(h/q+\gamma)=
\frac{\mu(q)}{\varphi(q)}J_P(\gamma)
+(-1)^k c(q,h)K_P(\gamma)
+O_{T_0}(XQ^{-T_0}), \tag{4}
$$
where $c(q,h)=\varphi(q)^{-1}\sum_{v\bmod q}^{*}\overline{\chi(v)}e(hv/q)$ when $r\mid q$, and zero otherwise or in the absence of $\chi$. The star denotes units. This follows by expanding the additive phase on units and applying the prime estimate in one variable at a time, exactly as in [Section 2 of the simultaneous bounds](Arcs.md). With other variables fixed the interval for a factor has endpoints of order $X$ divided by the product of those other variables when nonempty. Partial summation costs $O(1+Q)$, and reciprocal sums or integrals over the other prime scales are bounded. These losses and the $O(Q)$ characters are absorbed by the exponential saving in $\sqrt L$. For the exceptional twist each factor contributes the **negative** density $-p^{\beta-1}dp/\log p$, accounting for the sign in (4).

Uniformly on $I$ the densities for $F,D_2,D_3$ respectively satisfy
$$
g_P(x)=\frac{c_P+O(1/L)}L,\qquad (c_F,c_{D_2},c_{D_3})=(J,C_2,C_3).
$$
Indeed in the first $k-1$ factors set $p_i=X^{s_i}$ and determine the last by the product. This gives the integral of $\prod_{i<k}(ds_i/s_i)$ divided by $L(\log x/L-\sum_{i<k}s_i)$ with the ordering multiplier. The lower bounds on factor exponents keep the integrand smooth. Replacing $\log x/L$ by one changes the scaled integral by $O(1/L)$ including the boundary strip. Integrating one variable gives the displayed constants, as in the [composite mass calculation](Switched.md). The densities also have total variation $O(1/L)$ by the same integral or by fixing the first factors.

Consequently in $D$ the principal densities add to $(2C_3+O(1/L))/L$, while the exceptional densities have the difference
$$
x^{\beta-1}\left(\frac{C_3}{C_2}g_{D_2}(x)-g_{D_3}(x)\right)=O(1/L^2).
$$
The factor $x^{\beta-1}$ is common to both, even if $\beta$ varies with $X$. There is no assumption here of equidistribution of primes between the two signs of $\chi$.

## 3. Arithmetic of the arcs

The sums of integrated errors from (4) are $o(X/L^2)$ by taking $T_0>10$, since the arcs have total measure $O(Q^3/X)$ and the sums and main integrals are $O(X)$. In each product of main terms the integral over $\gamma$ can be extended to the line. All the transforms are $O(X/(L(1+X|\gamma|)))$ by bounded variation, also after multiplication by $x^{\beta-1}$. Hence the tails cost $O(X/(QL^2))$ before arithmetic factors. Fourier inversion gives the corresponding convolution of densities evaluated at $n$.

We give bounds for the arithmetic factors to check this step and the uniformity near exceptional progressions. Write $c_q(n)$ for the Ramanujan sum. The principal product has factor
$$
\sum_{q\le Q}\mu(q)^2 c_q(n)/\varphi(q)^2.
$$
The full series is $\mathfrak S(n)$ by multiplication over primes, and its absolute series is $O(\mathfrak S(n))$ for even $n$. Indeed the factors at primes dividing $n$ are unchanged, and the ratios of the absolute to ordinary factors elsewhere are $1+O(1/p^2)$. To truncate, the sum of absolute tails over $n\le X$ is
$$
\ll X\sum_{q>Q}\tau(q)/\varphi(q)^2\ll XQ^{-1/2}
$$
since $|c_q(n)|\le\sum_{v\mid(q,n)}v$. Thus the tail is $\le1/L$ except at $O(XL Q^{-1/2})$ targets.

By [the primitive Gauss sum calculation](First.md) the exceptional coefficient vanishes unless $q=rs$ with $s$ squarefree and $(s,r)=1$, and then it is $\chi(h)$ times a constant of modulus $\sqrt r/\varphi(q)$. In a mixed product the principal factor forces $r$ squarefree as well. Summing the reduced numerators and using $|\sum_h^*\chi(h)e(-nh/q)|\le\sqrt r\,|c_s(n)|$ shows that the sum of the absolute values of the resulting factors over $q$ is
$$
\ll \frac{r}{\varphi(r)^2}\sum_{s\ \mathrm{squarefree}}\frac{|c_s(n)|}{\varphi(s)^2}
=o(\mathfrak S(n)).
$$
Here $r\to\infty$ whenever the shrinking exceptional region contains a zero, by nonvanishing at 1 for each fixed character. With two exceptional factors the bound becomes
$$
\frac{r|c_r(n)|}{\varphi(r)^2}
\sum_{\substack{s\ \mathrm{squarefree}\\(s,r)=1}}\frac{|c_s(n)|}{\varphi(s)^2}
\ll \mathfrak S(n).
$$
For each $p^e\parallel r$, its prefactor is at most $p/(p-1)$ if $p^e\mid n$, at most $p/(p-1)^2$ if $p^{e-1}\parallel n$, and zero otherwise. This follows from the prime-power Ramanujan formula. The first value is exactly the local absolute series factor for $p\mid n$, and the second costs at most a constant at 2 and at most one elsewhere.

Thus the tails from extending the integrals are negligible even relative to $M$. The mixed products contribute $o(M)$ by the mixed arithmetic estimate. The double exceptional product contributes $O(M/L)$ by the difference of densities in Section 2. Finally the principal convolution is $(2JC_3+O(1/L))H/L^2$ before its arithmetic multiplier. These statements prove (3), combining the two exceptional counts and taking a union over the two fixed cutoffs. For instance $c=1/3$ works for all sufficiently large $X$.

The proof uses no exceptional-set estimate for $A$. It shows that the indicated supply of composites has a uniform main term in the weighted combination, apart from a small numerical exceptional set. It does not give a lower bound on that supply at every target. Even the combined tests leave open individual failures of Goldbach.

## 4. Reproduction

Run **python -B l12.py** with the directory containing the finite engine's signed.py as its argument. If both files share a directory the argument may be omitted. The finite example has target 420, window $[140,280]$, integer thresholds $(3,6,5,3)$ and removed counts $(2,3)$. Both individual raw lower bounds equal $35/2$, and the joined bound equals 18. The program checks the gain identity on 933 additional instances. These tests use the finite engine's multiplicity convention, including repeated factors. The analytic estimates above use the original distinct-large-prime definition of the switching set.

The program also encloses the integral constants using 8,192 equal cells, with logarithms bounded by 64 terms of twice the inverse hyperbolic tangent series and a geometric upper tail. In the formula for $V$ in [Section 4 of the signed sieve](Signed.md) the increasing and decreasing factors are bounded at the appropriate endpoints. The $J$ integrand decreases. For $G$ use the right endpoint of the numerator and the left of the denominator. For $C_3$ bound the decreasing logarithm and both positive denominator factors separately at their extrema. All rounding is outward, including the integer grid for the logarithms. These checks give the strict inequalities used to absorb the sieve and mesh errors.
~~~~~~

### File prior/Model.md

~~~~~~markdown
# A concentration test and a parity model with genuine complements

Use the notation of [the local factor-count criterion](LocalFactors.md). For a large even $n$ let $L=\log n$, $a=1/4-\delta$, $y=n^a$ and $Q=n^\delta$, where $\delta\to0$ and $\delta L^{1/3}\to\infty$. Use $I\subset[n/4,3n/4]$ of length $H\ge n/L^A$, fixed $A>0$, and an admissible class $b\bmod d$, meaning $(b(n-b),d)=1$. Set

$$
M=\frac{\mathfrak S(nd)H}{\varphi(d)L^2},\qquad
\mathfrak S(v)=2\prod_{\ell>2}\left(1-\frac1{(\ell-1)^2}\right)
\prod_{\ell>2,\ \ell\mid v}\frac{\ell-1}{\ell-2}
$$

with prime indices. In statements about good moduli, exclude a set of $d\le Q$ whose total reciprocal totient is $O_{A,B}(L^{-B})$ for every fixed $B>0$. The estimates hold simultaneously for all the indicated intervals and admissible classes. In particular all moduli up to any fixed power of $L$ are good eventually.

## A sufficient statistic for the actual primes

Count primes $p$ in the specified window and class for which $m=n-p$ has no prime factor below $y$. Let $S$ be their number and $R$ the number with $m$ prime. Put

$$
J(m)=\sum_{\ell^v\parallel m}v\left(\frac{\log\ell}{\log m}\right)^2,
\qquad \bar J=S^{-1}\sum_{\text{retained }p}J(n-p).
$$

**Theorem 1.** For good moduli and actual primes,

$$
\frac RS\ge
\frac{\bar J-5/8-(5/8)\delta-o(\delta)}
{3/8-\delta/4-\delta^2/8}.
$$

Thus $\bar J\ge5/8+0.63\delta$ suffices for a prime pair at sufficiently large $n$. This uses a second moment of the sizes of prime factors, without classifying their count modulo three. The bound obtained simply by maximizing $J$ over individual surviving composites would require more than $5/8+\delta+2\delta^2$.

**Proof.** Write $g(t)=t^2+(1-t)^2$ and $b_*=a+3\delta/4$. Three or more prime factors give $J\le(1-2a)^2+2a^2<g(b_*)$ by convexity, since each logarithmic share is at least $a$. For two prime factors the smaller factor $r$ has $t=\log r/L\le1/2$ and $J\le g(t)$. We need the switched estimate

$$
\sum_{\substack{\text{retained semiprime complements}\\a\le t\le b_*}}
 (g(t)-g(b_*))
\le (4+o(1)) M\int_a^{b_*}\frac{g(t)-g(b_*)}{t(1-t)}\,dt. \tag{1}
$$

Here and below a semiprime has two prime factors counted with multiplicity. To verify (1), use the switching proof in [Sections 1 and 3 of the local estimate](LocalFactors.md) with just two factors. Box the smaller prime $r$ in intervals $[V,(1+\eta)V)$ with $\eta=L^{-A-6}$. For $n-I$ with endpoints $J_0,J_1$, allow the other prime in $[J_0/((1+\eta)V),J_1/V]$. It is larger than $r$ throughout. Use the weight $(g(t)-g(b_*))/\delta$ on the first factor, bounded uniformly. The prime number theorem on the second interval and partial summation over the first prime give the population upper bound

$$
(1+o(1))\frac{H}{L\delta}\int_a^{b_*}
\frac{g(t)-g(b_*)}{t(1-t)}\,dt .
$$

Indeed the second interval has length $(H+O(\eta n))/V$, and its logarithmic denominator is $(1-t)L+O(1)$. Reciprocal prime sums over $t$ use density $dt/t$ with cumulative error $O(1/L)$ against the normalized weight of bounded variation. This is $o(\delta)$. Both factor ranges have polynomial size parameters. [Tao's general Bombieri–Vinogradov theorem, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) applies to each box, with the unweighted second prime interval supplying Siegel–Walfisz. The omitted nonunits, divisor weights and interval grid are handled as in the cited local proof. The same upper linear sieve on $n-m$ gives the multiplier $(4+o(1))\mathfrak S(nd)/(\varphi(d)L)$. Restoring the factor $\delta$ proves (1).

The right side of (1) is $(6+o(1))\delta^2 M$, since $-g'(1/4)=1$. Hence

$$
S\bar J\le Sg(b_*)+(1-g(b_*))R+(6+o(1))\delta^2 M.
$$

Now use $S\ge(16-o(1))\delta M$ and $g(b_*)=5/8+\delta/4+\delta^2/8$. This proves the theorem.

## What the progression estimates permit

**Theorem 2.** For each sufficiently large even target one can choose a set $\mathcal P_n$ of ordinary integers in $[n/4,3n/4]$ with no prime divisors up to $z=\exp(L^{1/8})$. For $K=\sqrt n\exp(-L^{1/3})$ it satisfies, for every fixed $B>0$,

$$
\sum_{k\le K}\max_{(c,k)=1}\sup_{I}
\left|\#\{p\in\mathcal P_n\cap I:p\equiv c\bmod k\}
-\frac{1}{\varphi(k)}\int_I\frac{du}{\log u}\right|
\ll_B nL^{-B}. \tag{2}
$$

Here the supremum is over **all** subintervals of the central window. This level includes $QD=\sqrt n\exp(-\delta^2 L)$ used for the local sieve. Every actual complementary integer $n-p$ has even $\Omega$. With these first summands the good-modulus estimates are

$$
R=0,\qquad S=(2\log 3+o(1))M,\qquad
C=U=(2048/9+o(1))\delta^3 M,\qquad
\bar J=1-\frac{1}{2\log 3}+o(1).
$$

Here $U$ counts retained complements with four prime factors and $C$ those with factor count one modulo three. Thus the lower and upper sieve estimates and the identity $C=R+U$ all hold. The simultaneous disjoint selection in the local estimate also works with distinct first labels from $\mathcal P_n$ and genuine prime factors of the complements, all selected complements having two prime factors. The first labels can be composite. This construction depends on $n$ and does not furnish an exceptional target for the primes.

### Proof of the distribution estimate

Write $\lambda(m)=(-1)^{\Omega(m)}$ and $V=\prod_{\ell\le z}(1-1/\ell)$. Independently include each central integer $p$ with probability

$$
\frac{1+\lambda(n-p)}{V\log p}\,
\mathbf 1_{(p,\prod_{\ell\le z}\ell)=1}.
$$

These probabilities are at most one for large $n$ by Mertens' product theorem. The parity restriction is exact.

We detail the input for the signed part. At any $X\asymp n$, for every $B$ and a sufficiently large $D_B$ we have

$$
\sum_{q\le\sqrt X/(\log X)^{D_B}}\max_{c\bmod q}
\left|\sum_{\substack{m\le X\\m\equiv c\bmod q}}\lambda(m)\right|
\ll_B X(\log X)^{-B}. \tag{3}
$$

For reduced classes apply [Granville–Shao, Theorem 1.1(b)](https://arxiv.org/pdf/1706.05710#page=2). The logarithmic derivatives for $\lambda$ and its convolution inverse have prime-power coefficients bounded by the von Mangoldt function, by the Euler factors $(1+\ell^{-s})^{-1}$ and their reciprocals. On primes $\lambda=-1$, so the prime input is classical Bombieri–Vinogradov. The Siegel–Walfisz condition follows from [Davenport's uniform Möbius bound, quoted in Huang (1.1)](https://arxiv.org/pdf/1412.2237#page=1) by additive orthogonality and $\lambda(m)=\sum_{h^2\mid m}\mu(m/h^2)$. Truncate at $h\le(\log X)^{B+3}$ and bound the tail by summing $X/h^2$, increasing the logarithmic exponents as needed. This also bounds the total mean. To remove the reduced-class mean in the theorem, use inclusion-exclusion over divisors $d\mid q$ and complete multiplicativity, applying the mean estimate at $X/d\ge\sqrt X$ and summing with $1/\varphi(q)$. Only logarithmic powers are lost. Finally group a nonreduced class by $g=(c,q)$ and apply the reduced bound at $X/g$ to modulus $q/g$. Summing $X/g$ costs another logarithm. This proves (3).

Use the two adjacent Bonferroni truncations of the small-prime exclusion at orders $s,s+1$, $s=2\lceil L^{1/10}\rceil$. Their squarefree divisors $e$ are at most $Z=z^{s+1}\le\exp(L^{1/4})$ eventually. On a reduced class modulo $k$ only $(e,k)=1$ contributes. In the unsigned part the main density is

$$
\frac1{kV}\prod_{\ell\le z,\ \ell\nmid k}(1-1/\ell)
=\frac{1+O(L/z)}{\varphi(k)}.
$$

The truncation error in the product is bounded by $(\sum_{\ell\le z}1/\ell)^{s}/s!$ up to an absolute factor, smaller than any inverse power of $L$. The counting errors total $O(KZ)$ before normalization. In the signed part the complementary class is an arbitrary class modulo $ke$. Apply (3) up to $KZ$, allowing multiplicity at most $\tau(ke)$, the divisor count. This costs only log powers by Cauchy–Schwarz, the trivial bound $O(n/q)$ per class, and $\sum_{q\le n}\tau(q)^2/q\ll L^4$. Bonferroni applies to the combined nonnegative weight $1+\lambda$. These computations at endpoints on a grid of spacing $n/L^{B+5}$ extend to every endpoint by bounding intervening integers in the progression, increasing the savings in (3) to absorb the grid. Partial summation inserts $1/\log p$. This proves (2) for the expectation.

Simultaneously on every interval and every class modulo $k\le K$, the random counts differ from their means by at most $O(L\sqrt{n/k})$ with probability tending to one. This follows from the bounded independent sum inequality of Hoeffding and a union bound over polynomially many integer endpoints and classes. The same holds for counts with any fixed additional bounded weight and factor restrictions used below, including all cutoffs $y$ since they have at most $n$ distinct effects. Summing over $k$ costs $O(L\sqrt{nK})$. Choose a realization satisfying these finite conditions for each $n$.

### Counting the surviving complements

For $j=2,4$ count products in $n-I$ of $j$ primes at least $y$, using ordered tuples divided by $j!$. Repeated factors affect the counts by $O(n/y)$, negligible even after the normalization by $V^{-1}$ and for $d=Q$. Since every prime factor exceeds $Qz$ eventually, the congruence $m\equiv n-b\bmod d$ and the tests excluding $\ell\mid n-m$ for $\ell\le z$, $\ell\nmid nd$, are reduced classes with the same local densities as in the switching argument. The other tests are automatic. The weights $1+\lambda(m)$ equal two on both populations.

For clarity the unsieved product masses are

$$
\frac H L\left(\log 3+o(1)\right),\qquad
\frac H L\left(\frac{1024}9+o(1)\right)\delta^3.
$$

For two factors the normalized integral is $\frac12\int_a^{1-a}dt/[t(1-t)]$, tending to $\log 3$. For four factors it is

$$
\frac1{24}\int_{\substack{t_i\ge a\\\sum_{i=1}^3t_i\le1-a}}
\frac{dt_1\,dt_2\,dt_3}{t_1t_2t_3(1-\sum_{i=1}^3t_i)}.
$$

The region has volume $(4\delta)^3/6$ and the integrand tends uniformly to $256$. To justify the integrals, box the first $j-1$ factors as in (1), using $V_0$ for the product of the lower endpoints. For the upper comparison use $[J_0/((1+\eta)^{j-1}V_0),J_1/V_0]$ for the final factor, clipped below at $y$. For the lower comparison use $[J_0/V_0,J_1/((1+\eta)^{j-1}V_0)]$ and keep only boxes with $(1+\eta)^{j-1}V_0 y\le J_0$. The two limiting regions differ only in a strip of thickness $O(1/L)$ in the exponent sum. Prime reciprocal masses of this strip are negligible by summing over cells of side $\delta^2$ in each free exponent. Each interval of that length has reciprocal prime mass $(1+o(1))\delta^2/t$ uniformly for left endpoint $t\ge a$ by Mertens' estimate. Boundary cells contribute $O(\delta^2)$ in the two-factor case and $O(\delta^4)$ in the four-factor case. On all other boxes the prime number theorem gives the last-factor count with relative error $o(1)$, since $\eta n=o(H)$ and the size parameter is at least a fixed power of $n$. The same computation on two factors with weight $J(m)$ inserts $g(t)$ in the integral, since $\log m=L+O(1)$.

Apply the general Bombieri–Vinogradov theorem on these boxes as in (1), now just through $QZ=n^{o(1)}$. Each initial convolution is bounded by $(j-1)!$, the final prime interval has Siegel–Walfisz, and all products are coprime to these moduli since $QZ<y$. For the $J$ weight use $g(t)$ on the first factor with the stated uniform $O(1/L)$ pointwise error. Apply the same Bonferroni truncations to the tests on $n-m$. Here the product tail uses $\sum_{\ell\le z,\,\ell>2}1/(\ell-1)=O(\log L)$. The summed discrepancy over $d\le Q$ is $O_B(nL^{-B})$ for every fixed $B$, even with multiplicities $\tau(de)$ and all interval grid choices, by the preceding Cauchy–Schwarz argument. As in the local estimate discard moduli where the combined error exceeds $n/(\varphi(d)L^{A+7})$. For this step use the grid of spacing $n/L^{A+3}$ and positivity to pass to arbitrary intervals. The sampling errors are negligible uniformly since $d\le n^{o(1)}$.

Thus the multiplier on each unsieved mass is, up to relative $o(1)$,

$$
\frac{2}{V L\varphi(d)}
\prod_{\ell\le z,\ \ell\nmid nd}\left(1-\frac1{\ell-1}\right)
\sim \frac{2\mathfrak S(nd)}{L\varphi(d)} .
$$

The omitted tail of the singular product costs $O(L/z)$, and $\log p=L+O(1)$. This proves the two count asymptotics. The four-factor terms contribute $o(S)$ to the weighted average. On two factors the integral with $g(t)$ differs from the unweighted integral by $-(1-2a)$, giving the asserted limit. The disjoint selection follows by the same greedy count as [Section 4 of the local estimate](LocalFactors.md), using only distinct-factor semiprimes. Their factors are smaller than $n/4$ eventually, so they cannot equal a first label.

## Scope and finite check

The progression data (2), even supplemented by the indicated local inequalities and disjoint selections, do not force a prime complement for a general first set. For comparison the model has $\bar J\to0.54488\ldots$, below the threshold of Theorem 1. Establishing a sufficiently high concentration on the actual primes would be additional arithmetic information. The construction does not rule out an argument using their structure above the small-prime cutoff.

The [finite check](EarlierChecks.md) uses a fixed random seed and verifies that the displayed probabilities are below one. It checks the parity identity, the pointwise concentration inequality behind (1) and the counts by factorization. At $n=2^{20}$ and $\delta=0.025$, the counts for one through four factors were $(4052,4353,712,3)$ for prime labels and $(0,9871,0,3)$ for the sample. The respective averages were $0.733713$ and $0.549328$. This finite example does not test the asymptotic error estimates.
~~~~~~

### File prior/Pointwise.md

~~~~~~markdown
# A pointwise bound for the composite contribution

For even $n\ge4$ let $A_j$ count primes $p\le n-2$ with $\Omega(n-p)=j+1$, counting prime factors with multiplicity. Thus $R=A_0$ counts ordered Goldbach representations. Put

$$
L=\log n,\quad \ell=\log L,\quad
\mathfrak S(n)=2\prod_{p>2}(1-(p-1)^{-2})\prod_{p\mid n,\ p>2}\frac{p-1}{p-2},\qquad
B_n=\mathfrak S(n)n/L^2 .
$$

Here $p$ in products denotes a prime. With $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$, $z=(D+i)/D^2$, $w_j=\operatorname{Im}((2D-i)z^j)$, the phase is $C_n=\sum_{j\ge0}w_j A_j$. Let $\lambda=(\log 2)/16$ and $\kappa=(1-2\lambda)e^\lambda$.

**Theorem.** As $n$ increases through **all** even integers,

$$
-o(1)\le\frac{C_n+R}{B_n}\le4(1-\kappa)+o(1).
$$

The upper constant is about $0.184823$. Thus $R\ge0.185 B_n$ suffices for strict negativity at all sufficiently large even targets. A large sign exception would have fewer than $18.5\%$ of the predicted ordered count. The argument gives no corresponding lower estimate for $R$ at such a target. On the [density-one family](TypicalSign.md) the normalized composite contribution tends to $1-\kappa$.

## Removing the largest prime

For every fixed $j\ge0$ we will prove

$$
A_j\le (4+o_j(1)) B_n\ell^j/j!. \tag{1}
$$

Discard $p\mid n$ and $n-p<\sqrt n$, of total size $O(L+\sqrt n)$ over all levels. Write $n-p=dq$ with $q$ the largest prime factor. Then $(d,n)=1$, $\Omega(d)=j$, and $Y=n/d\ge q\ge n^{1/(2j+2)}$. Write $g(d)=\prod_{p\mid d,\ p>2}(p-1)/(p-2)$. We first use the rough bound

$$
\#\{q\le Y:q,\ n-dq\text{ prime}\}\ll \mathfrak S(n)g(d)Y/(\log Y)^2 . \tag{2}
$$

Here is the sieve calculation used twice below. For squarefree divisor tests of multiplicative main density $f(e)$ on the sieving primes, $0<f(p)<1$, put $b(p)=f(p)/(1-f(p))$ extended multiplicatively on squarefree products. Let $G=\sum_{e\le Z}b(e)$ there, including one. Majorize survivors by the square of the divisor sum with coefficients $\theta_e$ supported on those indices, $\theta_1=1$. The main term for population $U$ can be taken as $U/G$. Indeed

$$
\sum_{e,r}\theta_e\theta_r f([e,r])=
\sum_{s\le Z}\frac{1}{b(s)}
\left(\sum_{s\mid e}\theta_e f(e)\right)^2
$$

by expanding $1/f((e,r))$ over common divisors. Set the inner sum to $\mu(s)b(s)/G$ and invert. This gives $\theta_1=1$ and $|\theta_e|\le b(e)/f(e)=\prod_{p\mid e}(1-f(p))^{-1}$ by bounding the sum over multiples of $e$. The population error for the least common multiple $[e,r]$ gets weight $|\theta_e\theta_r|$.

For (2) sieve integers up to $Y$ with $Z=Y^{1/10}$ by odd primes dividing $q(n-dq)$. The forbidden class count is $\nu_p=2-[p\mid nd]$, giving $f(p)=\nu_p/p$. By the Chinese remainder theorem errors per modulus $[e,r]$ are at most $er$. Since $|\theta_e|\le e$ this costs $O(Z^6)$ in total. Prime values at most $Z$ cost $O(Z)$. For small fixed $\sigma>0$, at least half the expanded mass of $\prod_{2<p\le Z^\sigma}(1+b(p))$ lies on products at most $Z$. Under its probability weights the expected log of the product is $\sum f(p)\log p\ll\sigma\log Z$ by the prime number theorem. Thus $G\gg(\log Y)^2/(\mathfrak S(n)g(d))$ by Mertens' formula, expanding log factors to first order. Bounded $Y\ge2$ is covered by increasing the constant.

After the initial discards, (2) bounds the remaining $A_j$ by

$$
O\left(B_n(j+1)^2(\ell+O(1))^j\right) \tag{3}
$$

uniformly in $j$, using ordered prime factors and $\sum_{p\le n}g(p)/p=\ell+O(1)$. For fixed $j\ge1$ the part with $d>n^\delta$ for fixed $0<\delta<1/8$ costs $O_{j,\delta}(B_n(1+\ell)^{j-1})$. At least one prime factor exceeds $n^{\delta/j}$ and its reciprocal sum is bounded. For $j=0$ this part is empty.

## Averaging the sieve errors for small divisors

For $d\le n^\delta$ coprime to $n$, count first primes $p\le n$ with $p\equiv n\bmod d$. Sieve $(n-p)/d$ by primes not dividing $n$, using $Z=n^{1/4-\delta}$. A prime quotient at most $Z$ costs at most $Z$ cases per $d$. The divisor condition for $e$ is the single reduced class $n\bmod de$. The population main term is $\operatorname{Li}(n)/\varphi(d)$, where $\varphi$ is Euler's function. The densities for squarefree $e$ coprime to $n$ are

$$
f(e)=\varphi(d)/\varphi(de),\qquad
f(p)=\begin{cases}1/p&p\mid d,\\1/(p-1)&p\nmid nd.\end{cases}
$$

Use the [Bombieri–Vinogradov theorem](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) in its prime-counting form, obtained by partial summation. With $E(m)$ the maximum over reduced classes of the absolute error from $\operatorname{Li}(n)/\varphi(m)$, we have $\sum_{m\le n^{1/2-\delta}}E(m)\ll_{\delta,A}n/L^A$ for each fixed $A$. Here $m=d[e,r]\le n^{1/2-\delta}$. Its multiplicity and absolute weights together are at most $\tau(m)^7$, since each of $d,e,r$ divides $m$ and $|\theta_e|\le3^{\omega(e)}\le\tau(e)^2$, where $\tau$ counts divisors and $\omega$ counts distinct prime factors. Thus the error summed over all small $d$ is $O_{\delta,A}(n/L^A)$ by Cauchy–Schwarz. Indeed $E(m)\ll n\tau(m)/m$ trivially and $\sum_{m\le n}\tau(m)^{15}/m\ll L^{O(1)}$ by an Euler product, so we can increase the saving exponent first.

We need the leading term of $G$ uniformly. Set $b(p)=0$ at primes dividing $n$ and $b(p^k)=0$ for $k\ge2$, using the displayed densities at all other primes. Write $b$ as the Dirichlet convolution of $m\mapsto1/m$ with $h$. The local polynomial of $h$ is $(1+b(p)T)(1-T/p)$. Away from $p\mid n$ its two nonconstant coefficients are $O(p^{-2})$ uniformly. At $p\mid n$ the polynomial is $1-T/p$. Thus

$$
G=\log Z\prod_p (1+b(p))(1-1/p)
+O\left(\sum_m |h(m)|(1+\log m)\right).
$$

This follows by the harmonic sum estimate, using $\log Z\le\log m$ for omitted $m>Z$. The error is $O((1+\ell)^2)$. Indeed $\prod_{p\mid n}(1+1/p)\ll 1+\ell$ and $\sum_{p\mid n}\log p/p\ll1+\ell$ by splitting at $\log n$ and using $\sum_{p\mid n}\log p\le\log n$ above it. The main product is

$$
\frac1{\mathfrak S(n)}
\prod_{p\mid d}\left(1-\frac1{(p-1)^2}\right).
$$

It is $\gg 1/(1+\ell)$ because $d$ is odd and $\mathfrak S(n)\ll 1+\ell$. Consequently the main term dominates uniformly. After multiplication by $1/\varphi(d)$, the reciprocal product becomes exactly $\mathfrak S(n)g(d)/d$.

The upper bound from small $d$ is therefore

$$
\left(\frac1{1/4-\delta}+o(1)\right) B_n
\sum_{\substack{d\le n^\delta\\\Omega(d)=j\\(d,n)=1}}\frac{g(d)}d+o(B_n).
$$

For fixed $j$ the sum is at most $(1+o_j(1))\ell^j/j!$. For distinct factors expand the ordered power and divide by $j!$. Terms with repetitions cost $O_j((1+\ell)^{j-2})$ for $j\ge2$ by summing reciprocal squares. For $j=0$ the sum equals one. Letting $\delta$ tend to zero after the limit in $n$ proves (1).

## Reassembling the sign

The discarded counts have negligible total weight since the weights are bounded. For each fixed $j\ge1$ we have $w_j=(2j-1+O_j(D^{-2}))D^{-j}$ by binomial expansion, and uniformly $|w_j|\le(2j+1)(2/D)^j$ by telescoping $(1+i/D)^j-1$. Since $\ell/D\to\lambda$, (3) majorizes the normalized absolute tail by the tail of a convergent series with terms $O((j+1)^3(1/4)^j)$ for sufficiently large $n$. The fixed positive levels give the lower bound in the theorem. For the upper bound apply (1) and sum

$$
4\sum_{j\ge1}(2j-1)\frac{\lambda^j}{j!}
=4(1+(2\lambda-1)e^\lambda).
$$

This is the claimed pointwise threshold, with no exceptional set in the upper estimate.
~~~~~~

### File prior/Products.md

~~~~~~markdown
# Sieving the complementary products in both directions

Let $n$ be even, $n\asymp X$, $L=\log X$. Let $I$ be an interval of length $H\ge X/L^A$ for fixed $A>0$, with $p\asymp X$ and $n-p\asymp X$ throughout $I$. All comparison constants are fixed. Write

$$
M=\frac{\mathfrak S(n)H}{L^2},\qquad
\mathfrak S(n)=2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{\substack{r>2\\r\mid n}}\frac{r-1}{r-2}
$$

with prime indices. Count primes $p\in I$ in $S(a)$ if every prime divisor of $m=n-p$ is at least $X^a$. Let $P_2(a)$ count those with $\Omega(m)\le2$ including multiplicity, and $R$ those with $m$ prime. Let $\bar J(a)$ be the average of $\sum_{r^j\parallel m}j(\log r/\log m)^2$ on $S(a)$.

**Results.** The basic split below gives $P_2(0.2648)>0.0011M$ and $S(0.2775)>0.00168M$ for all sufficiently large even targets. With the further modulus split of [the single-sum argument](Single.md) we obtain

$$
P_2(0.2683)>0.0004M,\qquad S(0.28)>0.00007M .
$$

At $a=1/4+o(1)$ the stronger split gives

$$
0.40534<\bar J(a)<0.602884+0.419R/S(a).
$$

This excludes the earlier fourth-root zero-prime extremizers near $0.38708906$ and $0.60634596$. It still permits zero prime pairs. The two factors allowed in $P_2$ and the three allowed in $S(0.28)$ are materially different.

## 1. The switched estimate

Consider a fixed number $k\ge2$ of prime factors with shares $t_i=\log r_i/L$ bounded below by a fixed $\sigma>0$. Take ordered tuples in a fixed region of shares with negligible boundary on the limiting simplex $\sum t_i=1$. Suppose one specified share is at most $1/3$ up to $O(1/L)$. The number of tuples with $m=\prod r_i\in n-I$ and $n-m$ prime is at most

$$
(K V+o(1))M,\qquad K=3.4474,\qquad
V=\int_{\rm region}\frac{dt_1\cdots dt_{k-1}}{t_1\cdots t_k},\quad
t_k=1-\sum_{i<k}t_i . \tag{1}
$$

Divide by the number of orderings used when counting unordered products. Equal factors cost $O(X^{1-\sigma})$ with fixed multiplicity. The estimate extends to continuous nonnegative weights by upper sums. In particular a marked prime of exponent from $0.115$ to $0.286$ and two other primes of exponents at least $0.357$ satisfy the size conditions. If the latter two are unordered the divisor is two. Without a specified small share the ordinary bound with multiplier four applies.

We prove (1) together with a lower estimate for $S$. We use two populations, ordinary primes $p\in I$ sieving $n-p$, and products $m\in n-I$ sieving $n-m$. In the product case first work in fixed exponent boxes, separating the marked prime from the other factors. The latter sequence is bounded by $(k-1)!$. The unsieved total $Y$ is at most $(V+o(1))H/L$. Indeed fixing the first $k-1$ factors with product $P$, the last prime belongs to an interval of length $H/P$ with logarithmic denominator $t_k L+O(1)$. Its endpoints are comparable to $X/P$, at least a fixed power of $X$ up to constants for nonempty boxes. The prime number theorem with arbitrary log savings and reciprocal prime sums on the other factors give this upper integral. Use outer boxes allowing an $O(1/L)$ shift in the final share, then refine. The ordinary population has $Y\sim H/L$.

Normalize sieve main terms by $Y\mathfrak S(n)/L$, allowing additive $o(M)$ errors. At primes $r\nmid n$ the divisor test on the reflection has density $1/(r-1)$. For ordinary primes other small divisors are impossible. For products omit tests at $r\mid n$ throughout, including in the least-divisor decomposition. This enlarges the final surviving set containing the desired primes.

## 2. Distribution with a distinguished divisor

For both populations the discrepancy from $Y/\varphi(q)$ in the class $n\bmod q$, $(q,n)=1$, has absolute sum $O_C(XL^{-C})$ through any fixed level below $1/2$. Use [Bombieri–Vinogradov in prime-counting form](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) and [the convolution version, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/). For products separate the product interval by multiplicative boxes of ratio $1+L^{-D'}$ for sufficiently large $D'$. Use inner and outer unions, increasing the savings for the log-power number of boxes. The population difference is $O_k(1+XL^{-D'})$ by bounded multiplicity. Both variables have polynomial size parameters and the marked prime satisfies Siegel–Walfisz. Removing the unit restriction on a product mean costs in aggregate at most

$$
\ll X L^{O(1)}\sum_{r\ge X^\sigma}1/r^2,
$$

since at most $O(X/r)$ products share a specified prime $r$ and the sum of $1/\varphi(q)$ over its multiples is $O(L/r)$. This also handles log-power weights at all the levels below.

Put $\theta=7/32$, $z=1/10$, $c=2-\theta-1/3$, $r_1=25/128$, $r_2=(1-\theta/2-1/3)/(5/2)$, $r_3=(c-1/2)/4$. The $r_i$ here are breakpoints. Use the remaining level exponent

$$
d(t)=\begin{cases}
(1-t)/2&z\le t\le r_1,\\
1-\theta/2-5t/2&r_1\le t\le r_2,\\
c-5t&r_2\le t\le r_3,\\
1/2-t&r_3\le t\le1/4 .
\end{cases} \tag{2}
$$

For a distinguished divisor prime of exponent $t$ we need discrepancy summed with weights given by the convolution of its interval indicator and a well-factorable sequence at level $X^{D}$, $D=d(t)-\xi$, for arbitrarily small fixed $\xi>0$. The latter sequence splits for every factorization of this level into two support lengths as the convolution of sequences on those lengths. All individual coefficients and the full weights here are bounded by fixed log powers. We need this for **products only through $t=19/96$** and for ordinary primes through $r_3$. Above $r_3$ ordinary distribution suffices in (2).

Use [Lichtman, Proposition 5.2 and (5.19)–(5.20)](https://arxiv.org/pdf/2309.08522#page=20). On a dyadic scale $x\asymp X$ put $N=x^u$ for the Type II variable. Take $3\epsilon\le u\le1/3+3\epsilon$ with $\epsilon$ sufficiently small compared with $\xi,\sigma$. Split the three modulus factors at exponents

$$
v_1=\min(u-2\epsilon,D),\qquad v_2=t,\qquad v_3=D-v_1 .
$$

The distinguished prime is in the **second** factor. The other two use well-factorability. The hypotheses for $|n|<x^{1+\epsilon}$ are

$$
\begin{aligned}
v_1&<u-\epsilon,\\
2u+v_2+2v_3&<1-8\epsilon,\\
u+v_1+5v_2+2v_3+
\max\{\theta(1+\epsilon),2\theta(u+v_3-v_2)\}&<2-15\epsilon.
\end{aligned}
$$

Changing between $X$ and $x$ costs $O(1/L)$ in exponents. The maximum equals its first entry since $D\le0.45$ and $u+v_3\le\max(D+2\epsilon,1/3+3\epsilon)$. When $v_1=u-2\epsilon$ the last two left sides are $2D+t+O(\epsilon)$ and $2D+5t+\theta+O(\epsilon)$, giving slack $2\xi$ before errors. When $v_1=D$ the bounds are $2/3+t+O(\epsilon)$ and $1/3+D+5t+\theta+O(\epsilon)$, sufficient by the third branch. Narrow fixed intervals preserve the slack, as does dyadic subdivision by monotonicity of the original powers.

For products the marked prime itself is $N$. Its sequence is supported above $x^{1/(\log\log x)^3}$, satisfies (2.2) by prime Siegel–Walfisz at its interval endpoints, and the other sequence is bounded after scaling. Subdivide dyadically and apply Proposition 5.2. The product interval is separated as in (5.19) or by positive inner and outer unions as above. For the latter method apply the estimate separately to the positive and negative parts of the small-divisor sequence below, both admitting the same splittings. The enlarged-box mean cost is $O_k((1+XL^{-D'})L^{O(1)})$ for arbitrarily large $D'$. In particular $u=0.115+o(1)$ lies safely inside the range.

For ordinary primes apply [Lichtman, Section 3](https://arxiv.org/pdf/2309.08522#page=10) with the above split substituted at (5.20). Insert the three-pair Heath-Brown identity on integers with least prime factor exceeding $x^{1/(\log\log x)^3}$. A dyadic variable between $x^{3\epsilon}$ and $x^{1/3+3\epsilon}$ supplies $N$, with the remaining variables grouped. The divisor truncation and interval separation through (5.19) precede the choice of modulus split. Rough restriction of $1$ or $\mu$ convolves it with $\mu$ or $1$, respectively, restricted to smooth integers below that prime cutoff. Their reciprocal mass is $O(\log x)$ and the tail above $\sqrt N$ saves arbitrary log powers by Rankin's bound at exponent $(\log\log x)^3/\log x$. Thus (2.2) follows from the unrestricted version by convolution and partial summation for log weights. With no medium variable, one large unrestricted variable is handled by Lemma 3.4, and two by Proposition 3.2 since the remaining product is $O(x^{12\epsilon})$ and the modulus below $x^{0.60}$. These estimates allow absolute summation with log weights. Prime powers cost $x^{1/2+o(1)}$ by divisor counting since the reflection is nonzero. Partial summation restores prime counts. The weight can be factored anew for each dyadic sum.
## 3. Passing to the sieve functions

Write $U(d,t)=e^{-\gamma}F(d/t)/t$, $V(d,t)=e^{-\gamma}f(d/t)/t$ for the upper and lower linear sieve functions. Recall $sF(s)=2e^\gamma$ through three and $f(s)=0$ through two, with $(sF(s))'=f(s-1)$ and $(sf(s))'=F(s-1)$ beyond these cutoffs. We use $F\ge1\ge f$. For the linear sieve see [Tao's notes](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/).

Initially sift to $X^z$ with ordinary level tending to $1/2$ from below. The upper and lower constants are $U(1/2,z)$ and $V(1/2,z)$ by Mertens' estimate

$$
\prod_{\ell<X^t,\ \ell\nmid n}\left(1-\frac1{\ell-1}\right)
\sim\frac{e^{-\gamma}\mathfrak S(n)}{tL}
$$

over primes. For the losses from increasing the cutoff partition by the least eligible divisor prime $r=X^t$ of the reflected integer. The upper and lower cost densities relative to $dt/t$ are $U(d(t),t)$ and $V(d(t),t)$. Partition $t$ into small fixed intervals, taking the smallest level with slack. To bound from above or below sift the quotient to the lower or upper endpoint respectively. Repetitions of $r$ cost $O(\sum_{r\ge X^z}X/r^2)=o(M)$ by bounded multiplicity. Summing $1/(r-1)$ gives $dt/t$.

Here are details justifying the required weight splitting. Fix remaining exponent $d_0<D$ and small $h>0$. Expand the sifted count at a current exponent $t'$ as the count sifted at $h$ minus the terms with least eligible exponent in $[h,t')$. This gives prefixes of decreasing exponents $w_i\ge h$. Discard a negative call for an upper bound if $\sum_{j<i}w_j+3w_i\ge d_0$. For a lower bound discard a positive call by that test. Start a lower bound only when $d_0>2t'$, otherwise use zero. Every retained index satisfies $\sum_{j<i}w_j+2w_i\le d_0$ by its test, the preceding test and ordering, or the initial lower-bound condition. The upper case starts with $d_0>t'$. The comparison follows from

$$
U(d,t')=U(d,h)-\int_h^{t'}V(d-v,v)\,dv/v
$$

and the counterpart interchanging $U,V$ for $d>2t'$. Discarded terms have comparison value zero. At terminals the comparisons have the required direction since $F\ge1\ge f$.

Group eligible small primes by exponent in $[h/2^{j+1},h/2^j)$, using nonempty groups. Use Bonferroni upper and lower sums $U_j,L_j$ of orders $m_j,m_j-1$, where $m_j$ is the first even integer at least $h^{-1/2}/8+j$. The upper weight is $\prod U_j$. Subtracting $\sum_j(U_j-L_j)\prod_{i\ne j}U_i$ gives a lower weight by telescoping. Support is below $X^{\sqrt h}$ for small $h$, and coefficients are bounded by one plus the number of groups. The local density sum per group is bounded by an absolute constant $C$ by Mertens' estimates. Each density is at most $1/2$, so each survival product is at least $e^{-2C}$. The difference of the expected group weights is at most $C^{m_j}/m_j!$. Summation gives relative terminal error $O(\exp(-1/\sqrt h))$.

On sufficiently fine fixed exponent boxes the retained factors fit successively into the larger of two remaining capacities of initial sum $D$ by the prefix inequality and slack $D-d_0$. The small-prime weight fits last. Each grouped coefficient has at most a fixed factorial many assignments of large factors and the small-prime part is determined. This gives the splitting in Section 2, including for either sign part of the terminal sequence. Boundary boxes, including ties, can be enlarged by positivity of actual terminal counts and bounded with upper weights. They have vanishing limiting mass as the mesh shrinks. The distinguished prime may meet a boundary box, with at most another fixed multiplicity. When sifting the quotient to an upper endpoint, include the distinguished prime among the tests on the quotient. Coincidence in an expanded prefix thus imposes divisibility by its square. The corresponding local factor has relative correction $1+O(X^{-z})$ since the small sieve primes are below it. Summing the integrated terminal errors costs $O(h^{-2}\exp(-1/\sqrt h))$ since ordered prefix integrals sum to at most $\exp(\int_h^1 dv/v)=1/h$. First let $X$ tend to infinity, refine the prefix mesh and send $h$ to zero, then refine the distinguished intervals and remove the level slack.

## 4. Evaluating the switched upper and ordinary lower bounds

Set $g(u)=\log(u-1)/u$. On the product side start with the upper sieve and subtract **lower** estimates through $t=19/96$, where $d(t)=2t$. Every prime reflection survives. Through the initial ratio five the differential equations give $U(1/2,z)=4(1+\int_2^4 g(u)\,du)$. Moreover $V(d,t)\ge(2/d)\log(d/t-1)$ for $d/t\ge2$, since $sF(s)\ge2e^\gamma$. On a branch $d(t)=p-qt$ substitute $u=d(t)/t$, with $dt/(td(t))=-du/(pu)$. The ratio goes from $4.5$ to $2.06$ to $2$. The resulting upper coefficient is

$$
4-4\int_4^{4.5}g(u)\,du+
(4-128/57)\int_2^{2.06}g(u)\,du<3.4474.
$$

This proves (1). Without a marked prime one may instead take the ordinary upper sieve at ratio three, giving four.

For ordinary first primes start with the lower sieve and subtract **upper** estimates through $1/4$. Here

$$
V(1/2,z)=4\log4+4\int_2^3 g(u)\log\frac4{u+1}\,du
$$

by two integrations of the differential equations. In the subtractions $U(d,t)=2/d$ except on $[z,1/7]$, where the extra term is $(2/d)\int_2^{d/t-1} g(u)\,du$. Integrating this extra term against $dt/t$ gives $4\int_2^{3.5}g(u)\log(4.5/(u+1))\,du$ by the same substitution. Combining terms gives

$$
\liminf S(1/4)/M\ge
4\log4-4\log(9/8)\int_2^3 g(u)\,du
-4\int_3^{3.5}g(u)\log\frac{4.5}{u+1}\,du
-\int_{z}^{1/4}\frac{2\,dt}{td(t)}>0.77403. \tag{3}
$$

**Additional split from the single-sum argument.** The second branch of (2) can be continued up to $t_*=57/224$, with the endpoint obtained by a limit. On a compact subinterval below $t_*$ choose the slack so that $D>t$. When $u-2\epsilon>D$, put the distinguished prime in the first factor together with a portion of the remaining sequence. Use

$$
v_1=u-2\epsilon,\qquad v_2=t+D-v_1,\qquad v_3=0.
$$

Indeed $v_1-t>0$ and $v_2>0$, and this uses just a two-factor splitting at total exponent $D$. The second test in Section 2 has left side $u+t+D+O(\epsilon)<1-8\epsilon$ since $t+D<0.60$. The final test has left side $5(t+D)-3u+\theta+O(\epsilon)\le5t+2D+\theta+O(\epsilon)$ and hence the required slack. The case $u-2\epsilon\le D$ uses the original split. This change affects only the ordinary side. With $d(t)=57/64-5t/2$ from $r_1$ onward, (3) exceeds $0.8354$. The same subtraction formula holds up to $t_*$ by continuity. To pass to the endpoint, the cost of a vanishing strip can also be bounded by (1) on the two- and three-factor products there.
## 5. Changing from divisor costs to product costs

For $0.227\le a\le0.28$ set

$$
T(a)=\frac13\int_a^{1-2a}\frac{\log((1-t-a)/a)}{t(1-t)}\,dt,
\qquad Q(a)=\frac{\max(0,1-4a)^3}{144a^3(1-3a)}.
$$

These are the unordered triple volume and an upper bound on the unordered quadruple volume. The former follows by integrating two shares with prescribed sum, the latter by taking the minimum product of four shares at a vertex and multiplying its reciprocal by the simplex volume divided by $24$. The minimum follows by concavity of the logarithm. Mark the first share at most $1/3$ for (1), allowing a shift of $O(1/L)$ on the boundary. Five factors are impossible.

If $S(v)/M$ has lower constant $b_v$ and $v\le a\le0.28$, another lower constant at $a$ is

$$
b_a=b_v-K\left(\log\frac{a(1-v)}{v(1-a)}+T(v)-T(a)+Q(v)\right). \tag{4}
$$

Indeed lost semiprimes have smaller exponent in $[v,a]$, lost triples occupy the difference of two simplices, and we can charge all quadruples. When $v=a$ we simply retain the given bound. The lower constant for $P_2(a)/M$ is then $b_a-K(T(a)+Q(a))$. All these statements allow additive $o(1)$ terms. They extend to $a=1/4+o(1)$ by monotonicity and continuity.

For the basic split stop the subtractions of (3) at $v=0.246$. This restores $4\log((1/2-v)/v)$ to $0.77403$. Apply (4) to $a=1/4$ to get $0.77563$. Apply (4) again from $1/4$ to the larger cutoffs. For $0.227$ restore the integral from $0.227$ to $1/4$ using (2). For the stronger split start at $1/4$ with $0.8354$. Subtract the ordinary cost in (3) with the continued second branch up to $v=0.2525$, then use (4) above $v$. The choice to change bounds before $t_*$ improves the final lower constant because the product cost becomes smaller.

## 6. Concentration certificates

Let $G(t)=1-2t(1-t)$ and $\rho=R/S(a)$. For $1/3\le w\le1/2$ and $a\le v\le1/3$ put $h=G(w)$, $j=G(v)$ and

$$
\begin{aligned}
W&=(1-2a)\log((1-2a)/a)-(1-3a),\\
E_-&=K\big(W-(1-h)T(a)+(h-1/4)Q(a)\big)\\
&\quad+4\left(1-2w-2w(1-w)\log((1-w)/w)\right),\\
E_+&=K\left(2v(1-v)\log\frac{v(1-a)}{a(1-v)}-2(v-a)\right).
\end{aligned}
$$

For positive $b_a$ the mean obeys

$$
h-E_-/b_a-o(1)\le\bar J(a)\le j+E_+/b_a+(1-j)\rho+o(1).
$$

Indeed all triple scores are below $1/2$ by convexity on the simplex, and quadruple scores are at least $1/4$. The integral of one minus the score over the triple volume is $W$, by expanding $2\sum_{i<j}t_it_j$ and cancelling two factors of the denominator. The semiprime score is $G(t)$ up to $o(1)$ for the smaller exponent $t$. Integrating its deficit below $h$ on $[w,1/2]$ with density $4/(t(1-t))$ gives the second term of $E_-$. Its excess above $j$ on $[a,v]$ is bounded with density $K/(t(1-t))$, giving $E_+$. The remaining excess comes from primes. An individual floor of $1/3$ applies for $a\ge1/4$ up to a negligible four-factor contribution, and $1/4$ otherwise.

For the basic split the bounds give

* $\bar J(0.227)>0.41453$,
* $P_2(1/4)>0.268 M$ and $0.398001<\bar J(1/4)<0.604417+0.41554\rho$,
* $\bar J(0.2775)<0.598969+0.401077\rho$.

The further split gives the bounds at the start and $\bar J(0.28)<0.596802+0.40321\rho$. This is a sufficient mean test at a smaller surviving population. The inequalities alone still admit the following zero-prime example on the displayed cutoffs. Place only semiprime mass with density $K/(t(1-t))$ on $[0.227,1/3]$ in the smaller share. It meets the numerical population floors used here, as is also seen by integrating that density. Its marginal density is below the ordinary upper costs in (2) and their continued second branch wherever used. This example is for the inequalities and is not asserted to occur for actual primes.

## 7. Numerical verification

Run **python -B g12.py** beside the Universal Engine Pointwise module **concentration.py**. The first output gives bounds for (1), (3), the basic improved population and the stronger population. The remaining columns give lower constants for $S/M,P_2/M$, the lower mean, and the upper intercept and prime coefficient. Pairs are rounded outward in units of $10^{-9}$. A zero lower constant denotes only nonnegativity.

The script uses the engine's exact log enclosures and triple-volume bounds, and checks both older extremizers. For $T$ the substitution $t=a+(1-3a)x$ gives a nonnegative series by expanding the logarithm as $\sum_{j\ge1}r^j(1-x^j)/j$ with $r=(1-3a)/(1-2a)$ and the two terms of $1/t+1/(1-t)$ geometrically in $1-x,x$. Polynomial integrals and geometric remainders give the enclosure. All remaining numerical integrals use $256$ midpoint cells with error at most $4(b-a)^3/(24\cdot256^2)$ on $[a,b]$. Indeed for $2\le u\le4.5$ one has $|g|\le1$, $|g'|\le1$, $|g''|\le2$ by differentiation. On $[3,3.5]$ the additional logarithm has magnitude below one and first two derivative magnitudes at most $1/4,1/16$, so four bounds the second derivative of either integrand. The other costs integrate by

$$
\int_l^u\frac{2\,dt}{t(p-qt)}
=\frac2p\log\frac{u(p-ql)}{l(p-qu)}.
$$
~~~~~~

### File prior/Programs.md

~~~~~~markdown
# Executable checks

Save this document as Programs.md and execute the first Python block once in the same directory. It creates pointwise and refuses to overwrite an existing folder. Inside it run each of the first five programs individually with Python 3.11 or later and assertions enabled. For example use python -B single.py. The last five files are unchanged engine modules included for reproduction. The tests use only the standard library and require a four-byte unsigned int for the packed window check.

~~~python
from pathlib import Path
import re
text = Path("Programs.md").read_text(encoding="utf8")
pairs = re.findall(r"^### (\w+\.py)\n\n~~~python\n(.*?)^~~~(?=\n|\Z)", text, re.M | re.S)
if len(pairs) != 10 or len(dict(pairs)) != 10:
    raise ValueError("incomplete source")
dest = Path("pointwise")
dest.mkdir()
for name, body in pairs:
    (dest/name).write_bytes(body.encode("utf8"))
~~~

### single.py

~~~python
"""Rational enclosure of the one-correlation inequality and exact implication replay."""
from fractions import Fraction as F
import propagation as engine

Z = 10**14
N = 8192
a,b = F(".115"),F(".357")
r,tau = F(25,128),F(57,224)
half = F(1,2)
K = F("3.4474")


def ceil(x):
    return -((-x)//1)


def logs(x):
    """Two-sided fixed point enclosure via the positive arctanh series."""
    assert 1<=x<=5
    u,v = x.numerator-x.denominator,x.numerator+x.denominator
    lo,hi = Z*u//v,-(-Z*u//v)
    s = t = 0
    for i in range(38):
        j = 2*i+1
        s += 2*lo//j
        t -= -2*hi//j
        lo = lo*u*u//(v*v)
        hi = -(-hi*u*u//(v*v))
    t -= -2*hi*v*v//(77*(v*v-u*u))
    return F(s,Z),F(t,Z)


def compute(short=False):
    cumul = [0]
    extra = 0
    for i in range(3*N//2):
        l = 2+F(i,N)
        u = l+F(1,N)
        cumul.append(cumul[-1]+ceil(Z*logs(u-1)[1]/l))
        if i<N:
            extra += (Z*logs(l-1)[0]*logs(4/(u+1))[0]/u)//1
    initial = 4*(logs(F(4))[0]+F(extra,Z*N))

    def cost(l,h,c,d,marked):
        # Exact primitive for 2/(t D), then upper rectangles on the extra term.
        ans = 2/c*logs(h*(c-d*l)/(l*(c-d*h)))[1]
        err = 0
        for i in range(N):
            x = l+(h-l)*i/N
            level = c-d*x
            j = ceil((level/(a if marked else x)-3)*N)
            if j<=0:
                break
            assert j<len(cumul)
            # t*D(t) is concave.
            den = min(
                x*level,(x+(h-l)/N)*(level-d*(h-l)/N))
            err += ceil(2*cumul[j]/den)
        return ans+F(err,Z*N*N)*(h-l)

    lead = initial-cost(F(".1"),a,half,half,False)
    marked = (cost(a,r,half,half,True)+cost(r,tau,F(57,64),F(5,2),True)
              +cost(tau,b,half,F(1),True))
    total = 0
    if short:
        cut = F(".56")
        m = 2*cut-1
        v = (F(57,64)-cut)*2/3
        assert a<m<r<v<tau
        marked = (cost(a,m,half,half,True)+cost(m,v,cut,F(1),True)
                  +cost(v,tau,F(57,64),F(5,2),True)+cost(tau,b,half,F(1),True))
    length = 1-2*b-a
    for i in range(N):
        x = a+length*i/N
        total += ceil(Z*logs((1-b-x)/b)[1]/(x*(1-x)))
    J = F(total,Z*N)*length
    return lead,marked,J,lead/2-marked/4-K*J/2


def audit():
    lead,marked,J,c = compute()
    print("Lower S, upper marked, upper J, lower margin (millionths)")
    print(lead*10**6//1,ceil(marked*10**6),ceil(J*10**6),c*10**6//1)
    assert c>F(".020")
    _,short,_,margin = compute(True)
    print("Short upper marked and lower margin (millionths)",ceil(short*10**6),margin*10**6//1)
    assert margin>F(".001")
    base = dict(kind="affine_cover",variables=["raw","linear","R"],
                given=[[{"raw":-1,"R":-2},"<=","-0.04"],
                       [{"linear":-1,"R":-2},"<=","-0.04"],
                       [{"R":-1},"<=",0]],goals=[[{"R":1},">",0]])
    for key in ("raw","linear"):
        for op in ("<","<="):
            t = dict(base,given=base["given"]+[[{key:1},op,"0.04"]])
            p = engine.solve(t)
            assert engine.verify(t,p) and "point" in p["premises"]
            assert p["answer"]==(op=="<")
    u = (1-b)/a-1
    assert logs(b*(1-a)/(a*(1-b)))[1]/(2*u*(u-1)*(u-2)*(u-3))<F(".012")
    print("Strict, boundary and typical-value checks passed")


if __name__=="__main__":
    audit()
~~~

### window.py

~~~python
"""Exact integer convolution of the two raw sides for a finite dyadic window."""
from fractions import Fraction as F
from math import prod
from array import array
from sys import byteorder


def floor_power(x,h,k):
    a,b = 1,x
    while b-a>1:
        u = (a+b)//2
        if u**k<=x**h:
            a = u
        else:
            b = u
    return a


def pack(values):
    v = array("I",values)
    assert v.itemsize==4
    if byteorder!="little":
        v.byteswap()
    return int.from_bytes(v.tobytes(),"little")


def audit(e):
    assert 14<=e<=22
    X = 2**e
    lo,hi = X//8,5*X//8
    y,z = floor_power(X,23,200),floor_power(X,357,1000)
    assert y**200<X**23
    spf = list(range(X+1))
    for p in range(2,X+1):
        if spf[p]==p:
            for i in range(p*p,X+1,p):
                if spf[i]==i:
                    spf[i] = p
    C = 2*prod(F((p-1)**2-1,(p-1)**2) for p in range(3,10001) if spf[p]==p)
    assert F("1.319") < C*F(9999,10000) <= C < F("1.322")
    # log(2) by 2 atanh(1/3) with a geometric tail
    w = sum(F(2,j*3**j) for j in range(1,20,2))
    assert F(".693147") < w < w+F(9,4*21*3**21) < F(".693148")
    prime = [int(spf[i]==i) for i in range(lo,hi+1)]
    signed = []
    for i in range(lo,hi+1):
        x,s,k = i,1,0
        while x>1:
            p = spf[x]
            s *= -1
            k += int(p<=z)
            x //= p
        signed.append(s*(2-k) if spf[i]>y else 0)
    shift = e
    assert max(map(abs,signed))<=shift and 2*shift*X<2**32
    P = pack(prime)
    def coefficients(x):
        v = array("I")
        v.frombytes(x.to_bytes(4*(X+1),"little"))
        if byteorder!="little":
            v.byteswap()
        return v
    R = coefficients(P*P)
    T = coefficients(P*pack(v+shift for v in signed))
    cum = [0]
    for v in prime:
        cum.append(cum[-1]+v)
    passes,misses,ambiguous,min_pairs,example = 0,0,0,X,None
    for n in range(X//2+2,X+1,2):
        a,b = max(lo,n-hi),min(hi,n-lo)
        count = cum[b-lo+1]-cum[a-lo]
        j = n-2*lo
        d2 = T[j]-shift*count
        if n in (X//2+2,3*X//4,X):
            assert d2==sum(prime[i-lo]*signed[n-i-lo] for i in range(a,b+1))
            assert R[j]==sum(prime[i-lo]*prime[n-i-lo] for i in range(a,b+1))
        min_pairs = min(min_pairs,R[j])
        x,A,B = n,1,1
        while x>1:
            p = spf[x]
            if p>2:
                A *= p-1
                B *= p-2
            while x%p==0:
                x //= p
        # d2 = 2D. Check 25*d2*L^2 < 2*singular_series*H.
        if 25*d2*(e*693148)**2*B < 2*1319*10**9*(b-a)*A:
            passes += 1
        elif 25*d2*(e*693147)**2*B >= 2*1322*10**9*(b-a)*A:
            misses += 1
            if example is None:
                example = [n,d2,R[j]]
        else:
            ambiguous += 1
    assert passes+misses+ambiguous==X//4 and min_pairs>0
    return X,passes,misses,ambiguous,min_pairs,example


if __name__=="__main__":
    for e in (14,16,18):
        print(*audit(e))
~~~

### g12.py

~~~python
"""Run beside the concentration module of Universal Engine Pointwise."""
from fractions import Fraction as F
from functools import lru_cache
import concentration as engine

L = engine.log_bounds
T = lru_cache(None)(engine.triple_bounds)
half, quarter = F(1, 2), F(1, 4)
K = F("3.4474")
B = F(".77563")


def integral(a, b, weighted=False, n=256):
    """Enclose integrals of g and g times log(9/(2x+2))."""
    a, b = F(a), F(b)
    step = (b-a)/n
    lo = hi = F(0)
    for i in range(n):
        x = a + step*(2*i+1)/2
        l, h = L(x-1)
        u, v = L(9/(2*x+2)) if weighted else (1, 1)
        lo += engine.floor_at(l*u/x)
        hi += engine.ceil_at(h*v/x)
    error = 4*(b-a)**3/(24*n*n)
    return lo*step-error, hi*step+error


def constants():
    k = 4-4*integral(4, "4.5")[0]+(4-F(128, 57))*integral(2, "2.06")[1]
    b = 4*L(4)[0]-4*L(F(9, 8))[1]*integral(2, 3)[1]
    b -= 4*integral(3, "3.5", True)[1]
    theta = F(7, 32)
    r = (1-theta)/4
    s = (1-theta/2-F(1, 3))*F(2, 5)
    c = 2-theta-F(1, 3)
    t = (c-half)/4
    strong = b
    for p, q, left, right in [(half, half, F(".1"), r),
                              (1-theta/2, F("2.5"), r, quarter)]:
        strong -= 2/p*L(right*(p-q*left)/(left*(p-q*right)))[1]
    for p, q, left, right in [(half, half, F(".1"), r),
                              (1-theta/2, F("2.5"), r, s),
                              (c, 5, s, t), (half, 1, t, quarter)]:
        b -= 2/p*L(right*(p-q*left)/(left*(p-q*right)))[1]
    a = F(".246")
    loss = L((1-a)/(3*a))[1]+T(a)[1]-T(quarter)[0]+four(a)
    improved = F(".77403")+4*L((half-a)/a)[0]-K*loss
    return k, b, improved, strong


def four(a):
    return max(0, 1-4*a)**3/(144*a**3*(1-3*a))


def mass(a, strong=False):
    if strong:
        C, v = F(57, 64), min(a, F(".2525"))
        s = F(".8354")-2/C*L(v*(C-F("2.5")*quarter)/(quarter*(C-F("2.5")*v)))[1]
        return s-K*(L(a*(1-v)/(v*(1-a)))[1]+T(v)[1]-T(a)[0])
    if a < quarter:
        return engine.mass_lower(a)-engine.B0+F(".77403")
    return B-K*(L(3*a/(1-a))[1]+T(quarter)[1]-T(a)[0])


def bounds(a, w, v, strong=False):
    a, w, v = map(F, (a, w, v))
    b = mass(a, strong)
    if not b > 0 or not a <= v <= F(1, 3) <= w <= half:
        raise ValueError("outside dual domain")
    h, j = 1-2*w*(1-w), 1-2*v*(1-v)
    W = (1-2*a)*L((1-2*a)/a)[1]-(1-3*a)
    deficit = K*(W-(1-h)*T(a)[0]+(h-quarter)*four(a))
    deficit += 4*(1-2*w-2*w*(1-w)*L((1-w)/w)[0])
    excess = K*(2*v*(1-v)*L(v*(1-a)/(a*(1-v)))[1]-2*(v-a))
    return (b, max(0, b-K*(T(a)[1]+four(a))),
            max(F(1, 3) if a >= quarter else quarter, h-deficit/b),
            j+excess/b, 1-j)


def bracket(x):
    return (x*10**9//1, -(-x*10**9//1))


def test():
    k, b, improved, strong = constants()
    if not (k < K and b > F(".77403") and improved > B and strong > F(".8354")):
        raise AssertionError("sieve constants")
    print("K, base, improved, strong (units 1e-9)", *map(bracket, (k, b, improved, strong)))
    baselines = []
    enhanced = []
    for a, w, v in [(".227", ".4604", ".3115"),
                    (".25", ".48325", ".2945"),
                    (".2648", ".5", ".2844"),
                    (".2775", ".5", ".2776")]:
        data = bounds(a, w, v)
        baselines.append(data)
        print(a, *map(bracket, data))
    for a,w,v in [(".25", ".47952", ".29812"),
                  (".2683", ".5", ".286"),
                  (".28", ".5", ".28001")]:
        data = bounds(a, w, v, True)
        enhanced.append(data)
        print("strong", a, *map(bracket, data))
    old = engine.sharp_bounds()
    q = bounds(".25", ".48325", ".2945")
    if not (old["minimum"][1] < q[2] and old["maximum"][0] > q[3]):
        raise AssertionError("old extremizers were not excluded")
    a, b, c, d = baselines
    e, f, g = enhanced
    if not (a[2] > F(".41453") and b[1] > F(".268")
            and b[2] > F(".398001") and b[3] < F(".604417")
            and b[4] < F(".41554") and c[1] > F(".0011")
            and d[0] > F(".00168") and d[3] < F(".598969")
            and d[4] < F(".401077") and e[2] > F(".40534")
            and e[3] < F(".602884") and e[4] < F(".419")
            and f[1] > F(".0004") and g[0] > F(".00007")
            and g[3] < F(".596802") and g[4] < F(".40321")):
        raise AssertionError("concentration claims")
    return True


if __name__ == "__main__":
    test()
~~~

### l12.py

~~~python
"""Integer enclosures and finite replay. Pass the directory holding signed.py."""

import sys
from fractions import Fraction as F
from pathlib import Path

Z = 10**15
N = 8192


def check(ok):
    if not ok:
        raise ArithmeticError("failed bound")


def log_pair(x):
    a, b = x.numerator-x.denominator, x.numerator+x.denominator
    check(0 <= a < b)
    p, q = a*a, b*b
    low, high = Z*a//b, -(-Z*a//b)
    l = h = 0
    for i in range(64):
        l += (2*low)//(2*i+1)
        h += -((-2*high)//(2*i+1))
        low = low*p//q
        high = -((-high*p)//q)
    h += -((-2*high*q)//(129*(q-p)))
    return F(l, Z), F(h, Z)


def up(x):
    return -((-Z*x)//1)


def down(x):
    return (Z*x)//1


def enclose():
    a, b, th = F(19, 200), F(7, 20), F(499, 1000)
    h = th/a-1
    dv, dr = (h-3)/N, (1-2*b-a)/N
    k = j = 0
    for i in range(N):
        v = 2+i*dv
        k += up(log_pair(v+dv-1)[1]*log_pair((1+v)*(h-v)/h)[1]/v)
        r = a+i*dr
        j += up(log_pair((1-b-r)/b)[1]/(r*(1-r)))
    V = (log_pair(h*(th-b)/b)[0]-k*dv/Z)/(2*th)
    J = j*dr/Z
    print("V lower, J upper, millionths", down(V)//10**9, up(J)//10**9+1)
    for t, threshold, allowance in [(F(3, 20), F("1.73"), F("0.15")),
                                    (F(47, 400), F("2.68"), F("0.23"))]:
        du, ds = (th/t-3)/N, (1-3*t)/N
        extra = lower = upper = 0
        for i in range(N):
            u = 2+i*du
            extra += up(log_pair(u+du-1)[1]/u)
            s = t+i*ds
            lower += down(log_pair((1-t-s-ds)/t)[0]/(3*(s+ds)*(1-s)))
            upper += up(log_pair((1-t-s)/t)[1]/(3*s*(1-s-ds)))
        G = 2*(1+extra*du/Z)/th
        C2 = log_pair((1-t)/t)[0]
        check(C2 > upper*ds/Z)
        check(2*lower*ds/Z > threshold)
        check(G > threshold)
        margin = 2*V-(G-threshold)*J
        check(margin > allowance)
        print("u", t, "lower millionths for 2C3 and allowance",
              (2*lower*ds/Z)*10**6//1, margin*10**6//1)


def finite(engine):
    sys.path.insert(0, str(Path(engine).resolve()))
    import signed
    c = signed.Case(420, 140, 280, 3, 6, 5, 3, (2, 3))
    r = signed.scan(c)
    check(r.gap == 2)
    check(r.bound("signed") == r.bound("switched") == F(35, 2))
    check(r.bound() == signed.verify(c, r) == 18)
    print("Finite bounds", r.bound("signed"), r.bound("switched"), r.bound())
    count = 0
    for n in range(180, 801, 2):
        hi = n-n//3
        z = 3
        while (z+1)**3 <= hi:
            z += 1
        for t, u in ((4, 2), (5, 3), (7, 4)):
            c = signed.Case(n, n//3, hi, 3, z, t, u, (2, 3))
            r = signed.scan(c)
            ss = (r.E-r.B)//2
            vv = r.D-r.N
            check(4*(r.bound()-max(r.bound("signed"), r.bound("switched")))
                  == r.gap-abs(ss-vv))
            check(r.gap >= abs(ss-vv))
            count += 1
    print("Agreement checks", count)


if __name__ == "__main__":
    enclose()
    finite(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).parent)
~~~

### s12.py

~~~python
"""Finite witness-transfer tests. Run beside graphs.py, propagation.py and tensor.py."""

from itertools import product
from math import isqrt

import graphs
import propagation
from tensor import failure_tensor


def prime(n):
    return n >= 2 and all(n % i for i in range(2, isqrt(n) + 1))


def witnesses(n):
    return [p for p in range(2, n - 1) if prime(p) and prime(n-p)]


def menu(x, y):
    return x, y, x//2, y//2, x+2*y, 2*x+y, abs(x-y)+1


def audit(t):
    """Count all failures on tuples of *ordered* child representations."""
    parent = set(witnesses(2*t))
    children = [witnesses(4*t), witnesses(4*t+2)]
    assert parent and all(children)
    pairs = list(product(*children))
    hits = [[int(p in parent) for p in menu(*pair)] for pair in pairs]
    task = dict(kind="graphs", domains=list(map(len, children)), constraints=[])
    for rule in range(len(hits[0])):
        allowed = [[i, j] for i, x in enumerate(children[0])
                   for j, y in enumerate(children[1]) if menu(x, y)[rule] not in parent]
        task["constraints"].append(dict(scope=[0, 1], allowed=allowed))
    result = graphs.solve(task)
    assert graphs.verify(task, result)
    cert = result["certificate"]
    count = sum(not any(row) for row in hits)
    assert cert["count"] == count and result["answer"] == (count > 0)
    tensor = failure_tensor(zip(*hits))
    assert tensor.verify(tensor.upper())
    decoded = None
    if count:
        pair = tuple(row[i] for row, i in zip(children, cert["witness"]))
        bits = tuple(int(pair == p) for p in pairs)
        terms = tensor.encode(bits)
        decoded = pairs[tensor.decode(terms[::-1]).index(1)]
        assert decoded == pair and not parent.intersection(menu(*decoded))
    return dict(t=t, tuples=len(pairs), misses=count, example=decoded,
                tensor_shape=tensor.shape)


def self_test():
    result = audit(24)
    assert result["tuples"] == 84 and result["misses"] == 12
    assert result["tensor_shape"] == (178, 87, 683)
    assert audit(16)["misses"] == 48
    assert audit(9)["misses"] == 5
    # A hypothetical universal transfer from two good children would force
    # at least one bad child, which allows a path at the stated growth rate.
    for actions, predicted in (([[0]], False), ([[0, 0]], True)):
        task = dict(kind="failure_tree", base=2, rho="8/5", actions=[actions])
        answer = propagation.solve(task)
        assert propagation.verify(task, answer) and answer["answer"] is predicted
    return result


if __name__ == "__main__":
    print(self_test())
~~~

### concentration.py

~~~python
"""Exact concentration certificates. Run without arguments for a summary."""
from fractions import Fraction as F
from math import comb
import argparse
import json


def rational(x):
    if type(x) not in (int, str, F):
        raise TypeError("use integers, fractions or rational strings")
    return F(x)


def _problem(atoms, mass, maximize):
    rows = [(name, rational(c), rational(s)) for name, c, s in atoms]
    mass = rational(mass)
    if type(maximize) is not bool or not 0 < mass <= sum(c for _, c, _ in rows):
        raise ValueError("invalid direction or infeasible mass")
    if any(type(name) is not str or c < 0 for name, c, _ in rows):
        raise ValueError("expected string names and nonnegative capacities")
    if len({name for name, _, _ in rows}) != len(rows):
        raise ValueError("duplicate names")
    return rows, mass


def solve(atoms, mass, maximize=False):
    """Return a JSON-safe primal and dual certificate for a capped mean."""
    rows, m = _problem(atoms, mass, maximize)
    left, total, allocation = m, F(0), {}
    for name, cap, score in sorted(rows, key=lambda row: row[2], reverse=maximize):
        take = min(left, cap)
        if take:
            price = score
        allocation[name] = str(take)
        total += take*score
        left -= take
    return dict(maximize=maximize, price=str(price), mean=str(total/m),
                allocation=allocation)


def verify(atoms, mass, certificate, maximize=False):
    """Check feasibility and the dual identity without sorting or calling solve."""
    try:
        rows, m = _problem(atoms, mass, maximize)
        if certificate["maximize"] is not maximize:
            return False
        x = {k: rational(v) for k, v in certificate["allocation"].items()}
        if set(x) != {k for k, _, _ in rows} or sum(x.values()) != m:
            return False
        if any(not 0 <= x[k] <= c for k, c, _ in rows):
            return False
        price, mean = rational(certificate["price"]), rational(certificate["mean"])
        side = max if maximize else min
        dual = m*price + sum(c*side(0, s-price) for _, c, s in rows)
        return m*mean == sum(x[k]*s for k, _, s in rows) == dual
    except (KeyError, AttributeError, TypeError, ValueError, ZeroDivisionError):
        return False


def interval_bounds(cells, mass):
    """Optimize over independent capacities and closed intervals of scores."""
    cells = [(k, c, rational(l), rational(u)) for k, c, l, u in cells]
    if any(l > u for _, _, l, u in cells):
        raise ValueError("reversed interval")
    return (solve(((k, c, l) for k, c, l, _ in cells), mass),
            solve(((k, c, u) for k, c, _, u in cells), mass, True))


K = F("3.75835")
B0 = F("0.764138")
QUARTER = F(1, 4)
HALF = F(1, 2)
THIRD = F(1, 3)
SCALE = 10**18


def floor_at(q, scale=SCALE):
    return F(q*scale//1, scale)


def ceil_at(q, scale=SCALE):
    return -floor_at(-q, scale)


def log_bounds(x):
    x = rational(x)
    if x < 1:
        raise ValueError("log input below one")
    z = (x-1)/(x+1)
    p, acc = z, F(0)
    for i in range(1, 51, 2):
        acc += 2*p/i
        p *= z*z
    return floor_at(acc), ceil_at(acc+2*p/(51*(1-z*z)))


def mass_lower(a):
    """Transfer the same pre-subtraction lower bound to another cutoff."""
    a = rational(a)
    if not F(".223") <= a <= F(".273"):
        raise ValueError("supported exponent range is [.223,.273]")
    if a >= QUARTER:
        return B0-4*log_bounds(a/(HALF-a))[1]
    c = 2-F(7, 32)-THIRD
    split = (c-HALF)/4
    l = max(a, split)
    b = B0+4*log_bounds((HALF-l)/l)[0]
    if a < split:
        b += 2/c*log_bounds(split*(c-5*a)/(a*(c-5*split)))[0]
    return floor_at(b)


def triple_bounds(a, n=48):
    """Polynomial lower integral and geometric tail for the triple volume."""
    a = rational(a)
    if not F(1, 5) < a < THIRD or not 1 <= n <= 200:
        raise ValueError("invalid triple parameters")
    h = 1-3*a
    r, s = h/(1-2*a), h/(1-a)
    weights = [r**j/j for j in range(1, n+1)]
    lo = F(0)
    for i in range(n+1):
        c, d = r**i/(1-2*a), s**i/(1-a)
        for j, w in enumerate(weights, 1):
            p = F(1, i+1)-F(1, (i+j+1)*comb(i+j, j))
            q = F(1, i+1)-F(1, i+j+1)
            lo += w*(c*p+d*q)
    log_tail = r**(n+1)/((n+1)*(1-r))
    inv_tail = r**(n+1)/a + s**(n+1)/(2*a)
    tail = log_tail/(a*(1-a)) + r/(1-r)*inv_tail
    return floor_at(h*lo/3), ceil_at(h*(lo+tail)/3)


def _cut(l, u, below):
    for _ in range(25):
        v = (l+u)/2
        if below(v):
            l = v
        else:
            u = v
    return floor_at((l+u)/2, 10**9)


def _score(t):
    return 1-2*t*(1-t)


def _prices(a, w, v):
    if not THIRD <= w <= HALF or not a <= v <= THIRD:
        raise ValueError("prices outside the proved ranges")
    a = rational(a)
    b = mass_lower(a)
    tlo, thi = triple_bounds(a)
    four = max(0, 1-4*a)**3/(144*a**3*(1-3*a))
    g = _score(w)
    loss3 = (1-2*a)*log_bounds((1-2*a)/a)[1]-(1-3*a)-(1-g)*tlo
    loss2 = 1-2*w-2*w*(1-w)*log_bounds((1-w)/w)[0]
    lower = g-(K*(loss3+(g-QUARTER)*four)+4*loss2)/b
    lower = max(lower, THIRD if a >= QUARTER else QUARTER)
    price = _score(v)
    gain = 2*v*(1-v)*log_bounds(v*(1-a)/(a*(1-v)))[1]-2*(v-a)
    upper = price+K*gain/b
    return dict(a=a, mass=b, triple_lower=tlo, triple_upper=thi,
                four_upper=four, min_price_at=w, max_price_at=v,
                lower=floor_at(lower), lower_gain=floor_at(1-g),
                intercept=ceil_at(upper),
                prime_coefficient=ceil_at(1-price))


def analytic(a):
    """Select and evaluate two rational prices for the indicated cutoff."""
    a = rational(a)
    b = mass_lower(a)
    four = max(0, 1-4*a)**3/(144*a**3*(1-3*a))
    rem = max(F(0), b-K*(triple_bounds(a)[1]+four))
    w = _cut(THIRD, HALF, lambda x: 4*log_bounds((1-x)/x)[0] > rem)
    v = _cut(a, THIRD, lambda x: K*log_bounds(x*(1-a)/(a*(1-x)))[0] < b)
    return _prices(a, w, v)


def verify_analytic(a, certificate):
    """Recheck reported bounds from the prices, with no optimization step."""
    try:
        row = {k: rational(v) for k, v in certificate.items()}
        return row == _prices(rational(a), row["min_price_at"], row["max_price_at"])
    except (KeyError, AttributeError, TypeError, ValueError, ZeroDivisionError):
        return False


def sharp_bounds():
    """Bracket both exact extrema at 1/4 for the continuous relaxation."""
    tlo, thi = triple_bounds(QUARTER)
    wl, wu = THIRD, HALF
    vl, vu = QUARTER, THIRD
    for _ in range(40):
        w, v = (wl+wu)/2, (vl+vu)/2
        l, h = log_bounds((1-w)/w)
        if 4*l+K*tlo > B0:
            wl = w
        elif 4*h+K*thi < B0:
            wu = w
        l, h = log_bounds(3*v/(1-v))
        if K*h < B0:
            vl = v
        elif K*l > B0:
            vu = v
    l, h = log_bounds(2)
    def minimum(w, log2):
        return 1-(K*(log2/2-QUARTER)+8*(HALF-w))/B0
    def maximum(v):
        return 1-2*K*(v-QUARTER)/B0
    return {"minimum": (floor_at(minimum(wl, h)), ceil_at(minimum(wu, l))),
            "maximum": (floor_at(maximum(vu)), ceil_at(maximum(vl))),
            "w": (wl, wu), "v": (vl, vu)}


def report():
    rows = []
    for a in (".227", ".25", ".273"):
        r = analytic(a)
        rows.append({k: str(v) for k, v in r.items()})
    return rows


def self_test():
    from itertools import product
    rows = [("x", 2, "-1/2"), ("y", 3, "2/7"), ("z", 1, "3/4"),
            ("tie", 1, "2/7"), ("empty", 0, 10)]
    for mass in range(1, 8):
        for maximize in (False, True):
            cert = solve(rows, mass, maximize)
            vals = [sum(i*F(r[2]) for i, r in zip(xs, rows))/mass
                    for xs in product(*(range(r[1]+1) for r in rows))
                    if sum(xs) == mass]
            if not verify(rows, mass, cert, maximize) or (
                    F(cert["mean"]) != (max if maximize else min)(vals)):
                raise AssertionError("allocation")
            if verify(rows, mass, dict(cert, mean="99"), maximize):
                raise AssertionError("forged optimum")
    cells = [("triple", "1/2", "1/3", "3/8"), ("pair", 1, "1/2", "5/8")]
    lo, hi = interval_bounds(cells, "3/4")
    if lo["mean"] != "7/18" or hi["mean"] != "5/8":
        raise AssertionError("interval example")
    for bad, m in [(rows, 8), (rows, 0), (rows+rows, 1), ([("x", -1, 1)], 1)]:
        try:
            solve(bad, m)
        except ValueError:
            continue
        raise AssertionError("invalid problem accepted")
    for row in report():
        if (not verify_analytic(row["a"], row) or
                verify_analytic(row["a"], dict(row, lower="1"))):
            raise AssertionError("analytic verification")
    extremes = sharp_bounds()
    l, u = extremes["minimum"]
    x, y = extremes["maximum"]
    if not (F(".3870890604") < l <= u < F(".3870890606")
            and F(".6063459578") < x <= y < F(".6063459580")):
        raise AssertionError("extremal enclosure")
    first, mid, last = report()
    if not (F(first["lower"]) > F(".406006")
            and F(first["intercept"]) < F(".612371")
            and F(first["prime_coefficient"]) < F(".422658")
            and F(mid["lower"]) > F(".387089")
            and F(mid["intercept"]) < F(".606346")
            and F(mid["prime_coefficient"]) < F(".411816")
            and F(last["lower"]) > F(".33333")
            and F(last["intercept"]) < F(".602435")
            and F(last["prime_coefficient"]) < F(".398190")):
        raise AssertionError("mean thresholds")
    return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--test", "--self-test", action="store_true",
                        help="check finite certificates and analytic enclosures")
    parser.add_argument("--json", action="store_true",
                        help="emit rational certificates as JSON")
    args = parser.parse_args()
    if args.test:
        self_test()
    results = report()
    if args.json:
        print(json.dumps(results, indent=2))
    else:
        def decimal(value, upper=False):
            scale = 10**9
            bound = (ceil_at if upper else floor_at)(F(value), scale)
            whole, rest = divmod(int(bound*scale), scale)
            return f"{whole}.{rest:09d}"

        if args.test:
            print("Tests passed.")
        print("The prime share is denoted by rho. Bounds are asymptotic.")
        for row in results:
            print(f"a={row['a']}   {decimal(row['lower'])} <= mean <= "
                  f"{decimal(row['intercept'], True)} + "
                  f"{decimal(row['prime_coefficient'], True)} rho")
~~~

### graphs.py

~~~python
"""Finite-domain elimination with checkable minima and multiplicities.

See Graphs.md for the input format, the work unit, and the catalyst theorem.
"""

from itertools import product
from math import prod


def _require(ok):
    if not ok:
        raise ValueError("Invalid graph or certificate")


def _nat(v):
    return type(v) is int and v >= 0


def _indices(seq, n):
    _require(type(seq) is list and all(_nat(i) and i < n for i in seq))
    _require(len(set(seq)) == len(seq))
    return tuple(seq)


def _parse(p):
    _require(type(p) is dict and p.get("kind") == "graphs")
    task = p.get("task", "csp")
    common = {"kind", "task", "order", "budget"}
    budget = p.get("budget")
    _require("budget" not in p or _nat(budget))
    rules = []
    if task == "catalyst":
        _require(set(p) <= common | {"vertices", "edges", "inverted"})
        n = p["vertices"]
        _require(_nat(n) and budget is not None and budget > 0)
        _require(type(p["edges"]) is list)
        available = set(_indices(p["inverted"], n)) if "inverted" in p else range(n)
        dom = tuple(2 if i in available else 1 for i in range(n))
        for edge in p["edges"]:
            scope = _indices(edge, n)
            _require(scope)
            rules.append((scope, None))
        costs = None
    else:
        _require(task == "csp" and set(p) <= common | {"domains", "constraints", "costs"})
        _require(type(p["domains"]) is list)
        dom = tuple(p["domains"])
        n = len(dom)
        _require(all(_nat(d) and d for d in dom))
        costs = p.get("costs")
        if "costs" in p:
            _require(type(costs) is list and len(costs) == n)
            for d, row in zip(dom, costs):
                _require(type(row) is list and len(row) == d and all(map(_nat, row)))
        _require(type(p["constraints"]) is list)
        for spec in p["constraints"]:
            _require(type(spec) is dict and set(spec) == {"scope", "allowed"})
            scope = _indices(spec["scope"], n)
            _require(type(spec["allowed"]) is list)
            allowed = set()
            for row in spec["allowed"]:
                _require(type(row) is list and len(row) == len(scope))
                _require(all(_nat(a) and a < dom[i] for a, i in zip(row, scope)))
                allowed.add(tuple(row))
            rules.append((scope, allowed))
    given = _indices(p["order"], n) if "order" in p else None
    _require(given is None or len(given) == n)
    return task, dom, costs, rules, budget, given


def _plan(p):
    task, dom, costs, rules, budget, given = _parse(p)
    adj = {i: set() for i in range(len(dom))}
    for scope, _ in rules:
        for i in scope:
            adj[i].update(scope)
            adj[i].discard(i)
    order, borders = [], []
    work = 0
    while adj:
        if given is None:
            v = min(adj, key=lambda i: (dom[i] * prod(dom[j] for j in adj[i]), i))
        else:
            v = given[len(order)]
        border = adj.pop(v)
        order.append(v)
        borders.append(tuple(sorted(border)))
        work += dom[v] * prod(dom[j] for j in border)
        for j in border:
            adj[j].update(border)
            adj[j].difference_update((j, v))
    return task, dom, costs, rules, budget, order, borders, work


def bound(problem):
    """Exact number of bag assignments evaluated before any pruning."""
    try:
        return _plan(problem)[-1]
    except (ValueError, TypeError, KeyError, OverflowError):
        return None


def recognizes(problem):
    return bound(problem) is not None


def _tuples(dom, scope):
    for code in range(prod(dom[i] for i in scope)):
        values = []
        for i in reversed(scope):
            code, digit = divmod(code, dom[i])
            values.append(digit)
        yield tuple(reversed(values))


def solve(problem):
    try:
        task, dom, costs, rules, budget, order, borders, total = _plan(problem)
    except (ValueError, TypeError, KeyError, OverflowError):
        return None
    n = len(dom)
    pos = {v: k for k, v in enumerate(order)}
    original = [[] for _ in range(n + 1)]
    children = [[] for _ in range(n + 1)]
    for scope, allowed in rules:
        original[min((pos[v] for v in scope), default=n)].append((scope, allowed))
    tables, choices = [], []
    spent = 0
    for k, (v, sep) in enumerate(zip(order, borders)):
        table, pick = {}, {}
        for key in _tuples(dom, sep):
            values = dict(zip(sep, key))
            best, count = None, 0
            for a in range(dom[v]):
                spent += 1
                values[v] = a
                cost = a if task == "catalyst" else (costs[v][a] if costs else 0)
                weight = 1
                for scope, allowed in original[k]:
                    t = tuple(values[i] for i in scope)
                    if not (any(t) if allowed is None else t in allowed):
                        weight = 0
                        break
                if not weight:
                    continue
                for j in children[k]:
                    low, num = tables[j][tuple(values[i] for i in borders[j])]
                    if not num:
                        weight = 0
                        break
                    cost += low
                    weight *= num
                if weight and (best is None or cost < best):
                    best, count = cost, weight
                    pick[key] = a
                elif weight and cost == best:
                    count += weight
            table[key] = [best, count]
        tables.append(table)
        choices.append(pick)
        children[min((pos[i] for i in sep), default=n)].append(k)

    low, count = 0, 1
    for k in children[n]:
        c, t = tables[k][()]
        low += c or 0
        count *= t
    if any(() not in allowed for _, allowed in original[n]):
        count = 0
    witness = None
    if count:
        witness = [0] * n
        for k in reversed(range(n)):
            witness[order[k]] = choices[k][tuple(witness[i] for i in borders[k])]
    optimum = None if not count else ((1 << low) if task == "catalyst" else low)
    cert = {"order": order, "tables": [list(t.values()) for t in tables],
            "optimum": optimum, "count": count, "witness": witness}
    if spent != total:
        raise ArithmeticError("Enumeration disagrees with the plan")
    return {"answer": optimum is not None and (budget is None or optimum <= budget),
            "certificate": cert, "work": spent}


def _check(p, result):
    # Scope elimination here uses a list of live relations, independently of
    # the solver's parent links and border construction.
    task, dom, costs, rules, budget, requested = _parse(p)
    n = len(dom)
    _require(type(result) is dict and set(result) == {"answer", "certificate", "work"})
    _require(type(result["answer"]) is bool and _nat(result["work"]))
    cert = result["certificate"]
    _require(type(cert) is dict and set(cert) ==
             {"order", "tables", "optimum", "count", "witness"})
    order = _indices(cert["order"], n)
    _require(len(order) == n and (requested is None or order == requested))
    _require(type(cert["tables"]) is list and len(cert["tables"]) == n)
    live = [(scope, "hard", allowed) for scope, allowed in rules]
    remaining = set(range(n))
    spent = 0
    for v, table in zip(order, cert["tables"]):
        if requested is None:
            around = {i: {i} for i in remaining}
            for scope, _, _ in live:
                for i in scope:
                    around[i].update(scope)
            _require(v == min(remaining, key=lambda i: (prod(dom[j] for j in around[i]), i)))
        remaining.remove(v)
        bucket = [rel for rel in live if v in rel[0]]
        live = [rel for rel in live if v not in rel[0]]
        sep = sorted({i for scope, _, _ in bucket for i in scope if i != v})
        rows = prod(dom[i] for i in sep)
        spent += dom[v] * rows
        _require(spent <= result["work"] and type(table) is list and len(table) == rows)
        for key, pair in zip(product(*(range(dom[i]) for i in sep)), table):
            _require(type(pair) is list and len(pair) == 2)
            target, multiplicity = pair
            _require((target is None or _nat(target)) and _nat(multiplicity))
            # A row has to certify a lower bound on *each* feasible alternative
            # and account exactly for the mass attaining that bound.
            mass = 0
            values = dict(zip(sep, key))
            for a in range(dom[v]):
                values[v] = a
                score = a if task == "catalyst" else (costs[v][a] if costs else 0)
                ways = 1
                for scope, typ, entries in bucket:
                    if typ == "hard":
                        if entries is None:
                            legal = sum(values[i] for i in scope) >= 1
                        else:
                            legal = tuple(values[i] for i in scope) in entries
                        if not legal:
                            ways = 0
                            break
                    else:
                        index = 0
                        for i in scope:
                            index = index * dom[i] + values[i]
                        term, how_many = entries[index]
                        if not how_many:
                            ways = 0
                            break
                        score += term
                        ways *= how_many
                if ways:
                    _require(target is not None and target <= score)
                    if target == score:
                        mass += ways
            _require(mass == multiplicity and (target is None) == (mass == 0))
        live.append((sep, "message", table))

    _require(spent == result["work"] and _nat(cert["count"]))
    value, count = 0, 1
    for scope, typ, entries in live:
        _require(not scope)
        if typ == "hard":
            count *= int(() in entries)
        else:
            val, num = entries[0]
            value += val or 0
            count *= num
    _require(count == cert["count"])
    witness = cert["witness"]
    optimum = cert["optimum"]
    if not count:
        return witness is None and optimum is None and result["answer"] is False
    _require(_nat(optimum) and optimum == ((1 << value) if task == "catalyst" else value))
    _require(type(witness) is list and len(witness) == n)
    _require(all(_nat(a) and a < d for a, d in zip(witness, dom)))
    if task == "catalyst":
        _require(sum(witness) == value)
        _require(all(any(witness[i] for i in edge) for edge in p["edges"]))
    else:
        _require(sum(costs[i][a] if costs else 0 for i, a in enumerate(witness)) == value)
        for rule in p["constraints"]:
            _require([witness[i] for i in rule["scope"]] in rule["allowed"])
    return result["answer"] == (budget is None or optimum <= budget)


def verify(problem, result):
    """Check every local inequality and attainment count, then the witness."""
    try:
        return _check(problem, result)
    except (ValueError, TypeError, KeyError, IndexError, OverflowError):
        return False


def examples():
    star = {"kind": "graphs", "task": "catalyst", "vertices": 5,
            "edges": [[0, i] for i in range(1, 5)], "budget": 2}
    return [
        (star, True),
        ({**star, "inverted": [1, 2, 3, 4]}, False),
        ({**star, "inverted": [1, 2]}, False),
        ({"kind": "graphs", "task": "catalyst", "vertices": 5,
          "edges": [[0, 1, 2], [2, 3, 4]], "budget": 2}, True),
        ({"kind": "graphs", "domains": [2, 3, 2],
          "constraints": [{"scope": [0, 1], "allowed": [[0, 1], [1, 2]]},
                          {"scope": [1, 2], "allowed": [[1, 1], [2, 0]]}],
          "costs": [[0, 2], [0, 0, 0], [1, 0]], "budget": 1}, True),
        ({"kind": "graphs", "domains": [2] * 3,
          "constraints": [{"scope": [i, (i + 1) % 3], "allowed": [[0, 1], [1, 0]]}
                          for i in range(3)]}, False),
    ]
~~~

### propagation.py

~~~python
"""Exact implication, priced repairs and branching certificates."""
from fractions import Fraction as Q
from itertools import product


def need(ok):
    if not ok:
        raise ValueError("invalid observation, schema or certificate")


def q(x):
    need(type(x) in (int,str))
    return Q(x)


def dot(a,b):
    return sum((x*y for x,y in zip(a,b)), Q(0))


def satisfies(row,x):
    a,b,strict = row
    v = dot(a,x)
    return v < b if strict else v <= b


def decide(rows,n):
    m = len(rows)
    live = [(a,b,s,tuple(Q(i == j) for j in range(m)))
            for i,(a,b,s) in enumerate(rows)]
    stack,cols = [],set(range(n))
    while True:
        keep = {}
        for a,b,s,d in live:
            scale = next((abs(x) for x in a if x), None)
            if scale is None:
                if b < 0 or (b == 0 and s):
                    return {"dual":list(map(str,d))}
                continue
            key = tuple(x/scale for x in a)
            score = (b/scale, not s)
            if key not in keep or score < keep[key][0]:
                keep[key] = (score,(a,b,s,d))
        live = [v[1] for v in keep.values()]
        if not live:
            break
        def cost(j):
            return (sum(a[j]>0 for a,*_ in live)*sum(a[j]<0 for a,*_ in live),j)
        k = min(cols,key=cost)
        cols.remove(k)
        pos = [r for r in live if r[0][k]>0]
        neg = [r for r in live if r[0][k]<0]
        stack.append((k,pos,neg))
        live = [r for r in live if r[0][k]==0]
        for a,b,s,d in pos:
            for h,j,t,e in neg:
                u,v = -h[k],a[k]
                live.append((tuple(u*x+v*y for x,y in zip(a,h)),u*b+v*j,s or t,
                             tuple(u*x+v*y for x,y in zip(d,e))))
    x = [Q(0)]*n
    for k,pos,neg in reversed(stack):
        def bound(r):
            return (r[1]-dot(r[0],x))/r[0][k]
        lo = max(map(bound,neg),default=None)
        hi = min(map(bound,pos),default=None)
        if lo is None:
            x[k] = Q(0) if hi is None else hi-1
        else:
            x[k] = lo+1 if hi is None else (lo+hi)/2
    need(all(satisfies(r,x) for r in rows))
    return {"point":list(map(str,x))}


def replay(rows,n,cert):
    """Arithmetic replay, no elimination or search."""
    need(type(cert) is dict)
    if set(cert) == {"point"}:
        need(type(cert["point"]) is list)
        x = list(map(q,cert["point"]))
        need(len(x)==n and all(satisfies(r,x) for r in rows))
        return True
    need(set(cert)=={"dual"} and type(cert["dual"]) is list)
    d = list(map(q,cert["dual"]))
    need(len(d)==len(rows) and all(v>=0 for v in d) and any(d))
    for j in range(n):
        need(dot(d,[a[j] for a,b,s in rows])==0)
    b = dot(d,[b for a,b,s in rows])
    need(b<0 or (b==0 and any(v and r[2] for v,r in zip(d,rows))))
    return False


def row(item,names,goal=False):
    need(type(item) is list and len(item)==3)
    a,op,b = item
    need(type(a) is dict and a.keys()<=set(names))
    need(op in ((">",">=") if goal else ("<","<=")))
    return tuple(q(a.get(i,0)) for i in names),q(b),op in ("<",">=")


def parse(t):
    need(type(t) is dict)
    if t["kind"]=="affine_cover":
        need(set(t)=={"kind","variables","given","goals"})
        names = t["variables"]
        need(type(names) is list and all(type(i) is str and i for i in names))
        need(len(set(names))==len(names))
        need(type(t["given"]) is list and type(t["goals"]) is list and t["goals"])
        data = [row(z,names) for z in t["given"]]
        return len(names),data,[row(z,names,True) for z in t["goals"]]
    need(t["kind"]=="failure_tree" and set(t)=={"kind","base","rho","actions"})
    actions,base,rho = t["actions"],t["base"],q(t["rho"])
    need(type(actions) is list and actions and type(base) is int and base>=2 and rho>=1)
    n = len(actions)
    rows = []
    for i,choices in enumerate(actions):
        need(type(choices) is list)
        for kids in choices:
            need(type(kids) is list and len(kids)<=base)
            need(all(type(j) is int and 0<=j<n for j in kids))
            rows.append((tuple(rho*(i==j)-kids.count(j) for j in range(n)),Q(0),True))
    rows.extend((tuple(-Q(i==j) for j in range(n)),Q(0),True) for i in range(n))
    return n,[],rows


def recognizes(t):
    try:
        parse(t)
        return True
    except (KeyError,ValueError,TypeError,ArithmeticError):
        return False


def bounds(t):
    n,a,b = parse(t)
    return {"law":t["kind"],"coordinates":n,"rows":len(a)+len(b)}


def solve(t):
    n,a,b = parse(t)
    proof = decide(a+b,n)
    ans = ("point" in proof)==(t["kind"]=="failure_tree")
    result = {"answer":ans,"certificate":proof}
    if a:
        result["premises"] = decide(a,n)
    return result


def verify(t,result):
    try:
        n,a,b = parse(t)
        need(type(result) is dict and set(result)==(
            {"answer","certificate","premises"} if a else {"answer","certificate"}))
        if a:
            replay(a,n,result["premises"])
        exists = replay(a+b,n,result["certificate"])
        return result["answer"] is (exists==(t["kind"]=="failure_tree"))
    except (KeyError,ValueError,TypeError,ArithmeticError,IndexError):
        return False


def frontier(t,offers):
    """Cheapest consistent hypotheses implying some goal. Prices are user input."""
    import graphs
    n,a,b = parse(t)
    need(t["kind"]=="affine_cover" and type(offers) is list)
    rows,prices = [],[]
    for item in offers:
        need(type(item) is list and len(item)==2)
        price,extra = item
        need(type(price) is int and price>0 and type(extra) is list and extra)
        rows.append([row(r,t["variables"]) for r in extra])
        prices.append([0,price])
    cuts,witnesses = [],[]
    while True:
        task = {"kind":"graphs","domains":[2]*len(offers),"costs":prices,
                "constraints":cuts}
        result = graphs.solve(task)
        need(graphs.verify(task,result))
        if not result["answer"]:
            return {"outcome":"no consistent repair","excluded":witnesses,
                    "graph":task,"proof":result}
        selected = result["certificate"]["witness"]
        ids = [i for i,v in enumerate(selected) if v]
        extra = [r for i in ids for r in rows[i]]
        data = decide(a+extra,n)
        if "dual" in data:
            scope,banned = ids,1
            witnesses.append({"inconsistent":ids,"proof":data})
        else:
            trial = decide(a+extra+b,n)
            if "dual" in trial:
                return {"outcome":"conditional","selected":ids,"excluded":witnesses,
                        "graph":task,"proof":result,"premises":data,"conclusion":trial}
            x = list(map(q,trial["point"]))
            scope = [i for i,group in enumerate(rows) if not all(satisfies(r,x) for r in group)]
            banned = 0
            witnesses.append({"adversary":trial["point"]})
        cuts.append({"scope":scope,"allowed":[list(z) for z in product((0,1),repeat=len(scope))
                                             if any(v!=banned for v in z)]})


def compile_tree(base,rho,states):
    """One local polyhedron per state and one goal per digit. Bad means goal fails."""
    need(type(base) is int and base>=2 and type(states) is list and states)
    actions,proofs = [],[]
    for item in states:
        need(set(item)=={"variables","given","children"})
        kids = item["children"]
        need(type(kids) is list and len(kids)==base)
        need(all(type(z) is list and len(z)==2 and type(z[0]) is int and
                 0<=z[0]<len(states) for z in kids))
        t = dict(kind="affine_cover",variables=item["variables"],given=item["given"],
                 goals=[z[1] for z in kids])
        n,a,b = parse(t)
        state,records = [],[]
        for mask in product((0,1),repeat=base):
            rows = a+[r if bad else (tuple(-v for v in r[0]),-r[1],not r[2])
                      for r,bad in zip(b,mask)]
            p = decide(rows,n)
            if replay(rows,n,p):
                state.append([z[0] for z,bad in zip(kids,mask) if bad])
            records.append(p)
        actions.append(state)
        proofs.append(records)
    task = dict(kind="failure_tree",base=base,rho=rho,actions=actions)
    return task,proofs


def verify_frontier(t,offers,out):
    """Replay each learned exclusion, the final graph optimum and the selected implication."""
    import graphs,engine
    try:
        n,a,b = parse(t)
        need(t["kind"]=="affine_cover" and type(offers) is list)
        groups,prices = [],[]
        for price,extra in offers:
            need(type(price) is int and price>0 and type(extra) is list and extra)
            groups.append([row(z,t["variables"]) for z in extra])
            prices.append([0,price])
        constraints = []
        for w in out["excluded"]:
            if "adversary" in w:
                need(replay(a+b,n,{"point":w["adversary"]}))
                x = list(map(q,w["adversary"]))
                scope = [i for i,g in enumerate(groups) if any(not satisfies(r,x) for r in g)]
                reject = 0
            else:
                scope = w["inconsistent"]
                need(all(type(i) is int and 0<=i<len(groups) for i in scope))
                need(not replay(a+[r for i in scope for r in groups[i]],n,w["proof"]))
                reject = 1
            constraints.append(dict(scope=scope,allowed=[list(u) for u in
                product((0,1),repeat=len(scope)) if u!=(reject,)*len(scope)]))
        task = dict(kind="graphs",domains=[2]*len(groups),costs=prices,constraints=constraints)
        need(engine.canonical(task)==engine.canonical(out["graph"]))
        z = out["proof"]
        need(graphs.verify(task,z))
        if not z["answer"]:
            return out["outcome"]=="no consistent repair" and "selected" not in out
        ids = [i for i,on in enumerate(z["certificate"]["witness"]) if on]
        need(engine.canonical(ids)==engine.canonical(out["selected"]))
        data = a+[r for i in ids for r in groups[i]]
        return (out["outcome"]=="conditional" and replay(data,n,out["premises"])
                and not replay(data+b,n,out["conclusion"]))
    except (ValueError,TypeError,KeyError,IndexError,ArithmeticError,AttributeError):
        return False
~~~

### signed.py

~~~python
"""Exact finite signed sieve and rational joins. Run directly for tests."""
from dataclasses import dataclass, replace
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
from typing import Mapping


def _need(ok, message):
    if not ok:
        raise ValueError(message)


def _q(x):
    _need(type(x) in (int, F), "expected an integer or Fraction")
    return F(x)


@dataclass(frozen=True)
class Case:
    n: int
    lo: int
    hi: int
    y: int
    z: int
    t: int
    u: int
    remove: tuple = (3,)

    def __post_init__(self):
        _need(all(type(x) is int for x in
                  (self.n, self.lo, self.hi, self.y, self.z, self.t, self.u)),
              "use integer parameters")
        _need(self.n % 2 == 0 and 2 <= self.lo <= self.n//2 <= self.hi < self.n,
              "need a positive even target centered inside the interval")
        _need(2 <= self.y <= self.z < self.lo and (self.z+1)**3 > self.hi,
              "invalid marking thresholds")
        _need(2 <= self.t <= self.lo and 2 <= self.u <= self.lo,
              "a switch must retain every prime")
        _need(type(self.remove) is tuple and
              all(type(k) is int and k >= 2 for k in self.remove) and
              tuple(sorted(set(self.remove))) == self.remove,
              "only distinct increasing composite factor counts")

    @property
    def target(self):
        return self.n, self.lo, self.hi

    @property
    def plan(self):
        return self.y, self.z, self.t, self.u, self.remove

    def domain(self):
        return range(max(self.lo, self.n-self.hi),
                     min(self.hi, self.n-self.lo)+1)


@lru_cache(maxsize=65536)
def _factors(m):
    factors = []
    d = 2
    while d*d <= m:
        while m % d == 0:
            factors.append(d)
            m //= d
        d += 1 if d == 2 else 2
    if m > 1:
        factors.append(m)
    return tuple(factors)


@dataclass(frozen=True)
class Report:
    case: Case
    C: int
    A: int
    E: int
    B: int
    D: int
    N: int
    gap: int

    def __post_init__(self):
        _need(type(self.case) is Case and all(type(k) is int for k in
              (self.C, self.A, self.E, self.B, self.D, self.N, self.gap)),
              "invalid report type")

    def bound(self, channel="joined"):
        """Arithmetic of a report. Use verify first on untrusted input."""
        s = F(self.E-self.B, 2)
        v = F(self.D-self.N)
        _need(channel in ("signed", "switched", "joined"), "unknown channel")
        cap = {"signed": s, "switched": v, "joined": (s+v-self.gap)/2}[channel]
        return F(self.C-self.A, 4) - cap/2


def scan(case):
    """Compute the integer moments without counting prime pairs directly."""
    _need(type(case) is Case, "expected Case")
    C = A = E = B = D = N = gap = 0
    for j in case.domain():
        m = case.n-j
        f = _factors(m)
        if f[0] < case.y:
            continue
        k = sum(v <= case.z for v in f)
        g = _factors(j)
        if len(g) == 1:
            C += 2-k
            A += (2-k)*(-1)**len(f)
        if len(f) != 3 or k != 1:
            continue
        e = int(g[0] >= case.t)
        d = int(g[0] >= case.u)
        b = e*(-1)**len(g)
        removed = d*int(len(g) in case.remove)
        E += e
        B += b
        D += d
        N += removed
        gap += abs((e-b)//2 - (d-removed))
    return Report(case, C, A, E, B, D, N, gap)


def verify(case, report):
    """Replay against an independently specified target and plan, or reject."""
    _need(type(case) is Case and type(report) is Report and report.case == case,
          "target, interval or weights mismatch")
    _need(scan(case) == report, "incorrect integer moments")
    floor = max(0, ceil(report.bound()))
    # Off-diagonal ordered pairs come in twos.
    parity = int(len(_factors(case.n//2)) == 1)
    return floor + ((parity-floor) % 2)


@dataclass(frozen=True)
class Symbol:
    """A shared uncertainty has an explicit originating plan and name."""
    case: Case
    name: str

    def __post_init__(self):
        _need(type(self.case) is Case and type(self.name) is str and self.name,
              "invalid symbol")


@dataclass(frozen=True)
class Affine:
    """Conditional lower row intercept + sum(coefficient * symbol)."""
    case: Case
    intercept: F
    terms: tuple = ()

    def __post_init__(self):
        _need(type(self.case) is Case and type(self.terms) is tuple,
              "expected a case and tuple of terms")
        _q(self.intercept)
        used = set()
        for pair in self.terms:
            _need(type(pair) is tuple and len(pair) == 2, "bad term")
            key, value = pair
            _need(type(key) is Symbol and key.case == self.case and key not in used,
                  "duplicate symbol or incorrect target/weights")
            _q(value)
            used.add(key)

    def at(self, point):
        return _q(self.intercept) + sum(v*_q(point[k]) for k, v in self.terms)


def affine_bound(case, channel="joined"):
    """Express a sieve row over plan-qualified integer moments."""
    numerators = {
        "signed":   (2, -2, -2, 2,  0, 0, 0),
        "switched": (2, -2,  0, 0, -4, 4, 0),
        "joined":   (2, -2, -1, 1, -2, 2, 2),
    }
    _need(channel in numerators, "unknown channel")
    names = ("C", "A", "E", "B", "D", "N", "gap")
    return Affine(case, 0, tuple((Symbol(case, k), F(v, 8))
                                for k, v in zip(names, numerators[channel]) if v))


@dataclass(frozen=True)
class Dual:
    weight: F
    margin: F
    witness: tuple


def dual(left: Affine, right: Affine, box: Mapping):
    """Exact conditional minimax of two rows over a common rational box."""
    _need(type(left) is type(right) is Affine and left.case.target == right.case.target,
          "different target counts")
    a, b = dict(left.terms), dict(right.terms)
    keys = tuple(dict.fromkeys((*a, *b)))
    _need(set(keys) == set(box), "missing or surplus interval")
    low, high = {}, {}
    slopes, cuts = {}, {F(0), F(1)}
    for k in keys:
        low[k], high[k] = map(_q, box[k])
        _need(low[k] <= high[k], "reversed interval")
        slopes[k] = _q(a.get(k, 0))-b.get(k, 0)
        if slopes[k]:
            root = -_q(b.get(k, 0))/slopes[k]
            if 0 < root < 1:
                cuts.add(root)

    def endpoint(t, sign):
        out = {}
        for k in keys:
            v = b.get(k, 0) + t*slopes[k]
            # Break ties by minimizing or maximizing the slope.
            out[k] = low[k] if (v, sign*slopes[k]) >= (0, 0) else high[k]
        return out

    def value(t):
        point = endpoint(t, 1)
        return t*left.at(point)+(1-t)*right.at(point)

    weight = max(sorted(cuts), key=value)
    margin = value(weight)
    lower, upper = endpoint(weight, 1), endpoint(weight, -1)
    if weight == 0:
        point = lower
    elif weight == 1:
        point = upper
    else:
        v = left.at(lower)-right.at(lower)
        w = left.at(upper)-right.at(upper)
        ratio = -v/(w-v) if w != v else F(0)
        point = {k: lower[k]+ratio*(upper[k]-lower[k]) for k in keys}
    _need(all(low[k] <= point[k] <= high[k] for k in keys) and
          max(left.at(point), right.at(point)) == margin, "dual witness failed")
    return Dual(weight, margin, tuple(point.items()))


@dataclass(frozen=True)
class Coverage:
    targets: tuple
    weight: F
    energy: F

    @property
    def at_most(self):
        return min(len(self.targets), self.energy.numerator//self.energy.denominator)

    def covers(self, target):
        _need(type(target) is tuple and all(type(v) is int for v in target)
              and target in self.targets, "outside finite scope")
        _need(self.at_most == 0, "an exception count does not locate exceptions")
        return True


def _positive_square(losses):
    """Minimize sum(max(0, t*x+(1-t)*y)^2), including all breakpoints."""
    cuts = {F(0), F(1)}
    for x, y in losses:
        if x != y:
            r = -y/(x-y)
            if 0 < r < 1:
                cuts.add(r)
    grid = sorted(cuts)
    for l, r in zip(grid, grid[1:]):
        mid = (l+r)/2
        active = [(x-y, y) for x, y in losses if y+(x-y)*mid > 0]
        q = sum(v*v for v, y in active)
        if q:
            cuts.add(max(l, min(r, -sum(v*y for v, y in active)/q)))

    def energy(t):
        return sum((max(F(0), y+(x-y)*t)**2 for x, y in losses), F(0))

    t = min(sorted(cuts), key=energy)
    return t, energy(t)


def coverage(left, right, scale=1):
    """Join two finite channels. Each is an iterable of (Case, Report, mode)."""
    scale = _q(scale)
    _need(scale > 0, "positive scale required")

    def table(channel):
        data = {}
        policy = None
        for case, report, mode in channel:
            verify(case, report)
            _need(case.target not in data, "repeated target")
            if policy is None:
                policy = (case.plan, mode)
            _need(policy == (case.plan, mode), "changing weights within a channel")
            data[case.target] = 1-report.bound(mode)/scale
        return data

    a, b = table(left), table(right)
    _need(a and a.keys() == b.keys(), "mismatched or empty finite scopes")
    targets = tuple(sorted(a))
    t, e = _positive_square([(a[k], b[k]) for k in targets])
    return Coverage(targets, t, e)


def gram_budget(size, xx, xy, yy, uncontrolled=0):
    """Conditional count only. Inputs are joint moments on one common core."""
    _need(type(size) is int and type(uncontrolled) is int and
          0 <= uncontrolled <= size, "invalid scope size")
    a, b, c = map(_q, (xx, xy, yy))
    _need(a >= 0 and c >= 0 and b*b <= a*c, "Gram matrix is not PSD")
    _need(size > uncontrolled or a == b == c == 0, "empty controlled set")
    curvature = a-2*b+c
    t = max(F(0), min(F(1), (c-b)/curvature)) if curvature else F(0)
    energy = t*t*a + 2*t*(1-t)*b + (1-t)**2*c
    return min(size, uncontrolled + energy.numerator//energy.denominator)


def self_test():
    """Small exhaustive checks, explicit crossovers and rejection tests."""
    from itertools import product

    def check(ok):
        if not ok:
            raise AssertionError("signed certificate self-test failed")

    def rejects(f):
        try:
            f()
        except ValueError:
            return
        raise AssertionError("invalid input accepted")

    def prime(k):
        return k >= 2 and all(k % v for v in range(2, k) if v*v <= k)

    c = Case(1328, 605, 723, 3, 9, 3, 3)
    r = scan(c)
    check(r == Report(c, 13, 7, 4, -2, 4, 1, 2))
    check(r.bound("signed") == r.bound("switched") == 0)
    check(r.bound() == F(1, 2) and verify(c, r) == 2)
    check(sum(prime(j) and prime(c.n-j) for j in c.domain()) == 2)
    for channel in ("signed", "switched", "joined"):
        formula = affine_bound(c, channel)
        points = {key: getattr(r, key.name) for key, _ in formula.terms}
        check(formula.at(points) == r.bound(channel))
    rejects(lambda: verify(c, replace(r, A=r.A+1)))
    rejects(lambda: verify(replace(c, y=4), r))
    rejects(lambda: verify(replace(c, n=c.n+2), r))
    rejects(lambda: replace(c, z=7))
    rejects(lambda: replace(c, remove=(1,)))
    rejects(lambda: replace(c, lo=605.0))

    tested = 0
    for n in range(32, 402, 2):
        z = 2
        while (z+1)**3 <= n:
            z += 1
        for width, y, t, u, ks in product(
                (0, n//4), (2, 3), (2, 4), (3, 5), ((), (3,), (2, 4))):
            case = Case(n, n//2-width, n//2+width, y, z, t, u, ks)
            data = scan(case)
            true = sum(prime(j) and prime(n-j) for j in case.domain())
            check(verify(case, data) <= true)
            check(data.bound() >= max(data.bound("signed"), data.bound("switched")))
            check(type(data.bound("switched")) is F)
            tested += 1

    a = Case(1166, 491, 675, 3, 10, 3, 3)
    b = Case(1298, 583, 715, 3, 10, 3, 3)
    left = [(k, scan(k), "signed") for k in (a, b)]
    right = [(k, scan(k), "switched") for k in (b, a)]
    joint = coverage(left, right)
    check((joint.weight, joint.energy) == (F(8, 25), F(9, 25)))
    check(joint.covers(a.target) and joint.covers(b.target))
    check(coverage(right, right).at_most == 1)
    rejects(lambda: coverage(right, right).covers(a.target))
    rejects(lambda: joint.covers(c.target))
    rejects(lambda: coverage(left[:1], right))
    rejects(lambda: coverage(left+left, right))
    rejects(lambda: coverage(left[:1]+right[:1], right))
    rejects(lambda: coverage(left, right, 1.0))
    rejects(lambda: coverage([], []))
    check(gram_budget(2, F(13, 4), -1, 1) == 0)
    check(gram_budget(3, F(13, 4), -1, 1, 1) == 1)
    rejects(lambda: gram_budget(2, 1, -2, 1))

    x = Symbol(a, "shared error")
    y = Symbol(a, "independent error")
    row = Affine(a, 1, ((x, 1),))
    other = Affine(a, 1, ((x, -1),))
    d = dual(row, other, {x: (-2, 2)})
    check(d.margin == 1 and d.weight == F(1, 2) and dict(d.witness)[x] == 0)
    alt = replace(a, y=4)
    z = Symbol(alt, x.name)
    other_plan = Affine(alt, 1, ((z, -1),))
    rejects(lambda: dual(row, other_plan, {x: (-2, 2)}))
    check(dual(row, other_plan, {x: (-2, 2), z: (-2, 2)}).margin == -1)
    rejects(lambda: dual(row, Affine(b, 1), {x: (-2, 2)}))
    rejects(lambda: Affine(a, 1, ((z, 1),)))
    rejects(lambda: dual(row, other, {x: (1, -1)}))
    rejects(lambda: dual(row, other, {x: (-1.0, 2)}))
    boxes = 0
    for i, j, k, l in product(range(-2, 3), repeat=4):
        p = Affine(a, 1, ((x, i), (y, j)))
        q = Affine(a, -1, ((x, k), (y, l)))
        box = {x: (-2, 3), y: (0, F(5, 2))}
        result = dual(p, q, box)
        t = result.weight
        check(0 <= t <= 1)
        corners = [{x: u, y: v} for u, v in product(box[x], box[y])]
        check(min(t*p.at(w)+(1-t)*q.at(w) for w in corners) == result.margin)
        w = dict(result.witness)
        check(max(p.at(w), q.at(w)) == result.margin)
        boxes += 1
    return {"windows": tested, "dual_boxes": boxes, "joined_pairs": verify(c, r),
            "batch_weight": str(joint.weight), "batch_energy": str(joint.energy)}


if __name__ == "__main__":
    print(self_test())
~~~

### tensor.py

~~~python
"""Sparse integer tensors for quadratic certificates. See Tensor.md."""

from math import isqrt


def _require(ok, message):
    if not ok:
        raise ValueError(message)


def _add(table, key, delta):
    value = table.get(key, 0) + delta
    if value:
        table[key] = value
    else:
        table.pop(key, None)


def two_squares(n):
    """Try short Euclidean descents. Accept only a checked identity."""
    if n == 0:
        return (0,0)
    factor = 1
    while n%4 == 0:
        n //= 4
        factor *= 2
    double = n%2 == 0
    m = n//2 if double else n
    if m%4 != 1:
        return None
    for base in (2,3,5,7,11,13,17,19):
        u,v = m,pow(base,(m-1)//4,m)
        if (v*v+1)%m:
            continue
        while v*v>m:
            u,v = v,u%v
        w = isqrt(m-v*v)
        if w*w+v*v==m:
            if double:
                v,w = v+w,v-w
            return factor*v,factor*w
    return None


def _guard(value):
    target = 1+6*value**2
    for d in range(min(4096,isqrt(target//3)+1)):
        pair = two_squares(target-3*d*d)
        if pair is not None:
            b,c = pair
            if b*b+c*c+3*d*d==target:
                return 3*b,3*c,3*d
    return _slow_guard(value)


def _slow_guard(value):
    # The target is one modulo three. The elementary search may be expensive.
    target = 1 + 6 * value**2
    for d in range(isqrt(target // 3) + 1):
        left = target - 3 * d*d
        for c in range(isqrt(left // 2) + 1):
            b = isqrt(left - c*c)
            if b*b + c*c == left:
                return (3*b, 3*c, 3*d)
    raise ArithmeticError("ternary representation missing")


def _expand(terms):
    out = {}
    for left, right, last in terms:
        for i, x in left.items():
            for j, y in right.items():
                for k, z in last.items():
                    _add(out, (i, j, k), x*y*z)
    return out


class RankInstance:
    """Use compile_system to construct. Sparse vector indices start at zero."""

    def __init__(self, nvars, equations, boolean, forbidden, blocks=(), matrix=()):
        self.nvars = nvars
        self.equations = equations + tuple(tuple((v, i, 0) for i, v in enumerate(row, 1))
                                           for row in matrix)
        self.boolean = boolean
        self.forbidden = forbidden
        self.scale = 2 if boolean else 3
        d = nvars if boolean else 4*nvars
        # Matrix index 0 is the pivot, 1 is constant, 2 through d+1 are wires.
        end = d + 2
        forms = [[(1, i, 1), (-1, 1, i)] for i in range(2, end)]
        for equation in equations:
            forms.append([(c*self.scale**((i == 0)+(j == 0)), i+1, j+1)
                          for c, i, j in equation])
        for k in range(nvars):
            i = k + 2
            if blocks:
                continue  # one-hot equations and omitted pairs already force bits
            if boolean:
                forms.append([(1, i, i), (-2, i, 1)])
            else:
                b = 2 + nvars + 3*k
                forms.append([(1, b, b), (1, b+1, b+1), (3, b+2, b+2),
                              (-6, i, i), (-9, 1, 1)])
        first_parameter = end + len(forms)
        for row in matrix:
            forms.append([(v, i, 1) for i, v in enumerate(row, 2)])
        occ = {}
        for h, form in enumerate(forms, end):
            for coefficient, i, j in form:
                _add(occ.setdefault((i, j), {}), h, coefficient)
        self._pairs = {}
        self._units = {}
        self._basis = []
        self._shears = {}
        free = {(i, 0) for i in range(2, end)} | {(0, i) for i in range(2, end)}
        free.update((first_parameter+h, 1) for h in range(len(matrix)))
        for i in range(1, end):
            for j in range(1, end):
                if (i-1, j-1) in forbidden:
                    continue
                offsets = occ.get((i, j), {})
                self._pairs[i, j] = len(self._basis) + 1
                self._basis.append(({i: 1, **offsets}, {j: 1, end: 1}))
                free.add((i, end))
                free.update((h, j) for h in offsets)
        for i, j in sorted(free):
            self._units[i, j] = len(self._basis) + 1
            self._basis.append(({i: 1}, {j: 1}))
        for h, row in enumerate(matrix, first_parameter):
            self._shears[self._units[h, 1]] = {
                self._pairs[i, 1]: -v for i, v in enumerate(row, 2) if v}
        self.r = 1 + len(self._basis)
        self.shape = (end + len(forms), end + 1, self.r)

    def _rest(self, correction):
        for k, (left, right) in enumerate(self._basis, 1):
            last = {k: 1}
            last.update(self._shears.get(k, {}))
            if correction.get(k):
                last[0] = -correction[k]
            yield dict(left), dict(right), last

    def upper(self):
        """A decomposition of length r+1 for every input."""
        return [({0: 1, 1: 1}, {0: 1}, {0: 1}),
                ({0: 1}, {1: 1}, {0: 1}), *self._rest({})]

    def tensor(self):
        """Map (row, column, slice) to nonzero integer entries."""
        return _expand(self.upper())

    def verify(self, terms):
        """Check the full integral tensor equality, irrespective of length."""
        if not isinstance(terms, (list, tuple)):
            return False
        for term in terms:
            if not isinstance(term, (list, tuple)) or len(term) != 3:
                return False
            for v, size in zip(term, self.shape):
                if type(v) is not dict or any(type(i) is not int or not 0 <= i < size
                                              or type(x) is not int for i, x in v.items()):
                    return False
        return _expand(terms) == self.tensor()

    def accepts(self, values):
        values = tuple(values)
        if len(values) != self.nvars or any(type(v) is not int for v in values):
            return False
        if self.boolean and any(v not in (0, 1) for v in values):
            return False
        x = (1,) + values
        return (all(x[i]*x[j] == 0 for i, j in self.forbidden)
                and all(sum(c*x[i]*x[j] for c, i, j in eq) == 0
                        for eq in self.equations))

    def encode(self, values):
        """Turn a satisfying tuple into r outer products."""
        values = tuple(values)
        _require(self.accepts(values), "invalid witness")
        stored = [self.scale*v for v in values]
        if not self.boolean:
            for v in values:
                stored.extend(_guard(v))
        x = {0: 1, 1: 1}
        x.update((i, v) for i, v in enumerate(stored, 2) if v)
        residual = {(i, j): v*w for i, v in x.items() for j, w in x.items()}
        for ij in ((0, 0), (1, 0), (0, 1)):
            _add(residual, ij, -1)
        correction = {}
        for ij, k in self._pairs.items():
            coefficient = residual.get(ij, 0)
            if coefficient:
                correction[k] = coefficient
                left, right = self._basis[k-1]
                for i, v in left.items():
                    for j, w in right.items():
                        _add(residual, (i, j), -coefficient*v*w)
        for ij, coefficient in residual.items():
            correction[self._units[ij]] = coefficient
        return [(x, dict(x), {0: 1}), *self._rest(correction)]

    def decode(self, terms):
        """Verify an arbitrary length-r decomposition and extract its witness."""
        _require(self.verify(terms) and len(terms) == self.r, "invalid short decomposition")
        pivots = [(x, y) for x, y, _ in terms if x.get(0) and y.get(0)]
        _require(len(pivots) == 1, "expected one pivot")
        x, y = pivots[0]
        _require(abs(x[0]*y[0]) == 1, "expected a unit pivot")
        raw = [x[0]*x.get(i+2, 0) for i in range(self.nvars)]
        _require(all(v % self.scale == 0 for v in raw), "invalid scaling")
        values = tuple(v // self.scale for v in raw)
        _require(self.accepts(values), "invalid decoded witness")
        return values


def _pairs(n, pairs):
    result = set()
    for i, j in pairs:
        _require(all(type(x) is int and 1 <= x <= n for x in (i, j)), "bad pair")
        result.update(((i, j), (j, i)))
    return frozenset(result)


def compile_system(nvars, equations, *, boolean=False, forbidden=()):
    """Equations are lists of (c,i,j) for sum c*x[i]*x[j] = 0, x[0] = 1.

    Forbidden pairs (i,j) impose x[i]*x[j] = 0 by omitting matrix entries.
    """
    _require(type(nvars) is int and nvars >= 0 and type(boolean) is bool, "bad domain")
    eqs = tuple(tuple(tuple(term) for term in eq) for eq in equations)
    for eq in eqs:
        for c, i, j in eq:
            _require(all(type(x) is int for x in (c, i, j)) and
                     0 <= i <= nvars and 0 <= j <= nvars, "bad monomial")
    return RankInstance(nvars, eqs, boolean, _pairs(nvars, forbidden))


def choice_tensor(widths, *, forbidden=(), matrix=()):
    """Choose one bit per consecutive block and require matrix times bits = 0."""
    widths = tuple(widths)
    _require(widths and all(type(x) is int and x > 0 for x in widths), "bad blocks")
    rows = tuple(tuple(row) for row in matrix)
    n = sum(widths)
    _require(all(len(row) == n and all(type(v) is int for v in row) for row in rows),
             "bad matrix")
    pairs = set(_pairs(n, forbidden))
    equations = []
    start = 1
    for width in widths:
        block = range(start, start+width)
        pairs.update((i, j) for i in block for j in block if i != j)
        equations.append(((-1, 0, 0),) + tuple((1, i, 0) for i in block))
        start += width
    return RankInstance(n, tuple(equations), True, frozenset(pairs), widths, rows)


def failure_tensor(matrix):
    """Short rank exactly when the nonempty rectangular matrix has a zero column."""
    rows = tuple(tuple(row) for row in matrix)
    _require(rows and rows[0], "empty matrix")
    return choice_tensor([len(rows[0])], matrix=rows)


def self_test():
    """Check sparse reconstruction, arbitrary order, signs and parameter isolation."""
    t = compile_system(2, [[(1, 1, 2), (-6, 0, 0)]])
    assert t.verify(t.upper())
    for witness in ((2, 3), (-3, -2), (1, 6)):
        terms = t.encode(witness)
        assert t.decode(terms) == witness
        x, y, z = terms[0]
        terms[0] = ({i: -v for i, v in x.items()}, y, {0: -z[0]})
        terms.reverse()
        assert t.decode(terms) == witness
        terms[-1][2][0] += 1
        assert not t.verify(terms)
    assert not t.accepts((4, 3))
    assert compile_system(0, []).decode(compile_system(0, []).encode(())) == ()
    b = compile_system(2, [[(1, 1, 0), (1, 2, 0), (-1, 0, 0)]], boolean=True)
    assert b.decode(b.encode((0, 1))) == (0, 1)
    assert not b.accepts((2, -1))
    q = choice_tensor([2, 2], forbidden=[(1, 4)], matrix=[[1, -1, -1, 1]])
    assert q.decode(q.encode((1, 0, 1, 0))) == (1, 0, 1, 0)
    assert not q.accepts((1, 0, 0, 1))
    zero = failure_tensor([[0, 0], [0, 0]])
    assert zero.r == 8*2+2+4
    locations = set()
    for index in range(4):
        data = [[0, 0], [0, 0]]
        data[index//2][index%2] = -7
        t = failure_tensor(data)
        diff = t.tensor()
        for key, v in zero.tensor().items():
            _add(diff, key, -v)
        assert list(diff.values()) == [-7]
        locations.update(diff)
    assert len(locations) == 4
    for mask in range(16):
        data = [[(mask >> (2*i+j)) & 1 for j in range(2)] for i in range(2)]
        t = failure_tensor(data)
        assert t.verify(t.upper())
        for i, witness in enumerate(((1, 0), (0, 1))):
            good = all(row[i] == 0 for row in data)
            assert t.accepts(witness) == good
            if good:
                assert t.decode(t.encode(witness)) == witness
    return True


if __name__ == "__main__":
    print("Tensor checks passed", self_test())
~~~
~~~~~~

### File prior/Shared.md

~~~~~~markdown
# A common set with one missing sum

Fix a sufficiently large even integer $X$. We construct a **single** set $\mathcal A\subset[1,X]$ that omits the sum $X$ against both the actual primes and itself. At every other nearby even target, including $X-2$ and $X+2$, both counts have the Hardy–Littlewood main term. This remains true locally in the summands and in small progressions. The same set has a Bombieri–Vinogradov estimate nearly to the square root.

The construction tests whether sharing the first set across targets and imposing the self-pair symmetry can rule out an isolated failure. It makes no assertion that the primes themselves admit a failure.

## Theorem

Let $\mathbb P$ denote the primes and put

$$
L=\log X,\quad T=L^{1/3},\quad z=\exp(L^{1/8}),\quad
K=\sqrt X e^{-T},\qquad
\mathfrak S(m)=2\prod_{q>2}\left(1-\frac1{(q-1)^2}\right)
\prod_{q\mid m,\ q>2}\frac{q-1}{q-2}
$$

with prime products. There are sets $\mathcal A=\mathcal A_X$ all of whose members have no prime divisor $\le z$, satisfying the following statements.

1. $X\notin(\mathcal A+\mathbb P)\cup(\mathcal A+\mathcal A)$.
2. For each fixed $B>0$ and intervals $J\subset[2,X]$,
   $$
   \sum_{k\le K}\max_{(c,k)=1}\sup_J
   \left|\#\{u\in J\cap\mathcal A:u\equiv c\bmod k\}
   -\frac1{\varphi(k)}\int_J\frac{dt}{\log t}\right|\ll_B X L^{-B}.
   \tag{1}
   $$
3. Fix $A>0$. For **every** even $n\in[X/2,3X/2]$ other than $X$, every interval $I\subset[1,X]\cap[n-X,n-1]$ of length $H\ge X/L^A$, and every $d\le L^A$ and $b\bmod d$ with $(b(n-b),d)=1$, both $\mathcal B=\mathbb P$ and $\mathcal B=\mathcal A$ satisfy
   $$
   \#\{u\in I\cap\mathcal A:u\equiv b\bmod d,\ n-u\in\mathcal B\}
   =(1+o_A(1))\frac{\mathfrak S(nd)H}{\varphi(d)L^2}. \tag{2}
   $$
   These are ordered counts. All errors are uniform in the stated ranges.

The scale $X$ varies, and one set works throughout its entire window. We do not require compatibility between different scales.

## 1. Replacing primes by products of two large primes

Write $E=Xe^{-T/4}$, $Q=\sqrt X e^{-0.9T}$. We first construct a positive weighted substitute for primes on $[E,X]$ which is indistinguishable in progressions through $Q$, **including nonreduced classes**. This last point matters after reflection about $X/2$.

Let $\mathcal R$ be the primes in $[\sqrt X e^{-3T/4},\sqrt X e^{-T/2}]$ and $D=\sum_{r\in\mathcal R}1/r\asymp L^{-2/3}$ by the prime number theorem with logarithmic savings and partial summation. On $[E,X]$ put

$$
W(m)=
\begin{cases}
\displaystyle\frac{\log s}{D\log m},&m=rs,\quad r\in\mathcal R,\quad s\in\mathbb P,\\
0,&\text{otherwise}.
\end{cases}
$$

Here $s\ge\sqrt X e^{T/4}$, so the factorization is unique, both factors exceed $Q$, and $0\le W\ll L^{2/3}$. Put $f(m)=W(m)-\mathbf1_{\mathbb P}(m)$. We claim for every fixed $B>0$,

$$
\sum_{k\le Q}\max_{c\bmod k}\sup_{J\subset[E,X]}
\left|\sum_{m\in J,\ m\equiv c\bmod k}f(m)\right|
\ll_B XL^{-B}, \tag{3}
$$

where $J$ ranges over intervals. Nonreduced classes give zero for both terms.

For primes the needed comparison with $\varphi(k)^{-1}\int_J dt/\log t$ follows from [Bombieri–Vinogradov, Harper, Theorem 7.1](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11). At endpoints $t\ge E$, $Q$ is below $\sqrt t$ divided by any fixed logarithmic power. To obtain the supremum, take a grid of spacing at most $XL^{-C}$, $C>B+5$, with $O(L^C)$ points. Sum endpoint errors with extra logarithmic savings and squeeze intermediate counts by positivity. The main-term change costs $O(XL^{1-C})$ in total using $\sum_{k\le X}1/\varphi(k)\ll L$.

For the product term first use weights $\log s$ alone. Its mass in any $J\subset[E,X]$ is
$$
\sum_{r\in\mathcal R}\sum_{s\in J/r,\ s\in\mathbb P}\log s
=D |J|+O_F(XL^{-F})
$$
for every fixed $F$, by the prime number theorem since both endpoints for $s$ have logarithm comparable to $L$. We show that on reduced classes this mass is distributed with factor $1/\varphi(k)$ and summed error as in (3).

For fixed grid endpoints separate $r$ into boxes $[R,(1+\eta)R)$ clipped to $\mathcal R$, with $\eta=L^{-C-5}$. If $J$ has endpoints $a,b'$, bound the $s$ range above by $[a/((1+\eta)R),b'/R]$ and below by $(a/R,b'/((1+\eta)R))$, taking an inverted lower interval as empty. The difference in total masses summed over boxes is $O(\eta XL+L\sqrt X)$ by counting integers for each $r$. Even in the upper boxes all prime factors exceed $Q$.

On each box apply [Tao, Notes 3, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) to the convolution of the two prime sequences, the second weighted by its logarithm. Their size parameters $2R,X/R$ multiply to $2X$, both exceed $X^{1/3}$, and the second moments meet the hypotheses by the pointwise bounds $1,L$. The second sequence has the Siegel–Walfisz property by [the progression theorem at its endpoints](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/). Removing primes dividing an auxiliary integer $\le X^{O(1)}$ costs $O(L^2)$, and the trivial progression bound suffices beyond any suitably large logarithmic power. Thus the theorem gives arbitrary logarithmic savings through $Q$. All factors are units, so the coprime mean there equals the full mean. There are only polynomially many boxes and grid choices in $L$. Summing the errors, squeezing between the boxes and passing off the grid as above proves the assertion, taking $C$ as large as needed. Partial summation with $1/(D\log m)$ now gives the same comparison as for primes and proves (3).

## 2. Sampling a single set

Let $P(z)=\prod_{q\le z}q$, $V=\prod_{q\le z}(1-1/q)$ and put

$$
a(u)=\frac{\mathbf1_{(u,P(z))=1}}{V\log u},\qquad
p(u)=a(u)(1+f(X-u))
$$

on $E\le u\le X-E$, with both zero elsewhere. Reset $p(X/2)=0$. By [Mertens' theorem](https://terrytao.wordpress.com/2013/12/11/mertens-theorems/),
$a(u)\ll L^{-7/8}$ and $0\le p(u)\ll L^{-5/24}$. On each unordered pair $\{u,X-u\}$ choose at most one integer with the respective marginal probabilities $p(u),p(X-u)$, leaving both absent with the remaining probability. Use independent choices across pairs. Since $p(u)=0$ when $X-u$ is prime, both exclusions in part 1 hold deterministically.

We verify (1) in expectation. Truncating the main integral at the support endpoints costs $O(EL)$ after summing over $k$, and the midpoint reset costs $O(K)$. We give the sieve details for the rest. Use the adjacent Bonferroni truncations at orders $j=2\lceil L^{1/10}\rceil$ and $j+1$ of the exclusion of small prime divisors of $u$. All squarefree indices $e$ in them satisfy $e\le Z=z^{j+1}$, so $KZ<Q$ eventually. The inequalities apply to the nonnegative weight $1+f(X-u)$.

On a reduced class modulo $k$ only $(e,k)=1$ contributes. Each term tests one class modulo $ke$. After reflection (3) applies, and partial summation for $1/(V\log u)$ costs at most an absolute factor. Multiplicity $\tau(ke)$, with $\tau$ the divisor count, costs only logarithmic powers. Indeed the discrepancy for modulus $v$ in (3) is trivially $O(LX/v)$, so use Cauchy–Schwarz and $\sum_{v\le X}\tau(v)^2/v\ll L^4$ by the Euler product. This disposes of the signed term in both truncations.

For the constant term, progression rounding costs $O(KZ)$ in total. The main density in front of $du/\log u$ is
$$
\frac{1}{kV}\prod_{q\le z,\ q\nmid k}(1-1/q)
=\frac{1+O(L/z)}{\varphi(k)} .
$$
The product truncation costs at most $(\sum_{q\le z}1/q)^j/j!$ up to an absolute factor, less than every inverse log power. This proves (1) in expectation.

## 3. The common main terms away from the omitted sum

First replace $p(u)$ by $a(u)$ in the mixed count and $p(u)p(n-u)$ by $a(u)a(n-u)$ in the self count. For $n\ne X$, the latter product of marginals is correct before replacement, except for the possible diagonal $2u=n$ which costs at most 1. Indeed the two labels are then in different independent reflection pairs.

We may restrict both $u,n-u$ to $[E,X-E]$, discarding $O(E)$ integers. Both logarithms equal $(1+o(1))L$. In the mixed count start with primes $v=n-u\equiv n-b\bmod d$. For each $q\le z$ not dividing $nd$ remove the class $v\equiv n\bmod q$. All remaining tests are automatic by admissibility and $v>z$. Bonferroni as above and Bombieri–Vinogradov at moduli $de\le dZ$ give the main term
$$
(1+o(1))\frac{H}{\varphi(d)L^2 V}
\prod_{q\le z,\ q\nmid nd}(1-1/(q-1)).
$$
The endpoint estimates are uniform by the same grid argument, and $dZ<Q$. The product divided by $V$ is $(1+o(1))\mathfrak S(nd)$ by multiplying local factors, with omitted prime divisors costing $O(L/z)$. All truncation errors here and below are negligible even for $H/d\ge X/L^{2A}$.

For the self count sieve integers $u\equiv b\bmod d$ by forbidding $0,n\bmod q$ for every $q\le z$ not dividing $d$. Write $\nu_q=1$ if $q\mid n$ and 2 otherwise. The same truncations give
$$
(1+o(1))\frac{H}{dL^2 V^2}
\prod_{q\le z,\ q\nmid d}(1-\nu_q/q).
$$
The rounding errors are at most $O(2^{j+1}Z)$ before normalization. At $q\mid d$ the factor $(1-1/q)^{-2}$ equals the contribution of $q$ to $(d/\varphi(d))\mathfrak S(nd)$, and all other factors match directly up to the negligible tail. This proves both desired main terms with the original $a$ weights.

## 4. Cost of the replacement at other targets

For the self count, the proportion of affected arguments $u$ in the class and interval is $O(L^{-1})$ for prime $X-u$ and $O(L^{-5/3})$ for products in the support of $W(X-u)$, with a factor $(\log L)^{O(1)}$ allowed throughout. Indeed use the two distribution estimates proved in Section 1 before applying $1/(D\log m)$, dividing the product weights by a lower bound $\gg L$ for $\log s$. Nonunit classes give zero. These estimates also hold for the other argument $n-u$ by reflection. The midpoint reset costs $O(1)$. Since $|f|\le1$ at primes and $|f|\ll L^{2/3}$ at products, the total change is
$$
\ll 1+\frac Hd(\log L)^{O(1)} L^{-7/4}
\left(L^{-1}+L^{4/3}L^{-5/3}\right)
=o(H/(dL^2)).
$$
Here the cross term is bounded by half the sum of squares, so coincident product conditions require no independence.

In the mixed count write $h=n-X\ne0$ and $m=X-u$. We must estimate simultaneous primality of $m+h$ and either $m$ or $s$ where $m=rs$ as in Section 1. For this purpose restrict $m+h\ge E$ as before. For fixed $r\in\mathcal R$, or $r=1$ for the prime case, the variable $s$ is in one class modulo $d$ in an interval of length $\le H/r$ since $(r,d)=1$. We claim the count with $s,rs+h$ prime is
$$
\ll \frac H{rd}(\log L)^{O(1)} L^{-3/2}. \tag{4}
$$
Indeed sieve out the two distinct classes $0,-h/r$ modulo primes $q\le w=\exp(L^{3/4})$ not dividing $2drh$. Both primes sought exceed $w$. Use the same even Bonferroni truncation $j$, costing at most $2^jw^j=X^{o(1)}$ in rounding, negligible since $H/(rd)\ge X^{1/2}/L^{2A}$. The product is $O((\log w)^{-2})$ times a power of $\log L$ for omitted factors, since $0<|2drh|\le X^3$ and splitting its prime divisors at $L$ bounds their reciprocal sum by $\log\log L+O(1)$. The truncation error again decays faster than any inverse log power. This proves (4). It is precisely here that $h=0$ is excluded.

Summing (4) with the bound on $a$ gives total change
$$
\ll 1+\frac Hd(\log L)^{O(1)} L^{-7/8-3/2}
(1+L^{2/3}D)=o(H/(dL^2)).
$$
This finishes the proof of (2) in expectation.

## 5. Simultaneous realization

For each progression count in (1) at most $O(X/k)$ independent pairs are relevant, each changing the count by at most two. For each count in (2) changing one pair affects at most four ordered summands. The bounded differences inequality therefore bounds the deviations by $O(L\sqrt{X/k})$ and $O(L\sqrt X)$ respectively, with failure probability $\exp(-\gg L^2)$ for each test. For completeness, expose the independent choices in sequence. The conditional expectation martingale differences have conditional mean zero and lie in $[-4,4]$, so their conditional exponential moments at $t$ are at most $\cosh(4t)\le e^{8t^2}$ by convexity. Multiplication and exponential Markov give the stated tails.

There are polynomially many distinct tests allowing all integer endpoints and $d\le X$. Hence one realization works for all of them. The sum of deviations in (1) is $O(L\sqrt{XK})$, and both error bounds are negligible on the required scales. This proves the theorem.

## 6. A test that separates the constructed set from primes

Denote by $N(\mathcal C)$ the number of $u\in\mathcal C\cap[E,X-E]$ for which $X-u=rs$ occurs in the support of $W$. The set can simultaneously satisfy
$$
N(\mathcal A)\ge(1-o(1))\mathfrak S(X)X/L^2,\qquad
N(\mathbb P)\ll L^{-2/3}\mathfrak S(X)X/L^2.
$$
Indeed $\mathbb E N(\mathcal A)\ge\sum_u a(u)W(X-u)-O(1)$. The sum differs from $\sum_u a(u)\mathbf1_{\mathbb P}(X-u)$ by $O_B(XL^{-B})$ by the expectation comparison in Section 2 at modulus 1. The latter has the mixed main term by Section 3, whose calculation with $a$ holds also for $n=X$. Add this single test to Section 5.

For the genuine primes, fix $r\in\mathcal R$ and sieve $s\le X/r$ for primality of both $s$ and $X-rs$. For $q<X^{1/300}$ forbid $0,X/r\bmod q$, using the modular inverse of $r$. Both desired primes exceed the cutoff. There are $\nu(q)=1$ forbidden classes for $q\mid X$ and 2 otherwise. Put $\rho(q)=\nu(q)/q$, $h(q)=\rho(q)/(1-\rho(q))$, extended multiplicatively to squarefree products of sieve primes. With $Y=X^{1/25}$ and $J=\sum_{d\le Y}h(d)$ over those products, the upper bound is
$$
\frac{X}{rJ}+O(Y^6).
$$
To verify it choose coefficients by inversion over multiples,
$\sum_{d\le Y,\ k\mid d}\lambda_d\rho(d)=\mu(k)h(k)/J$.
Thus $\lambda_1=1$, $|\lambda_d|\le d$. Majorize survival by the square of the sum of $\lambda_d$ for which every prime of $d$ hits a forbidden class. The main quadratic form is
$\sum_{d,e}\lambda_d\lambda_e\rho([d,e])=1/J$
by expanding $1/\rho((d,e))=\sum_{k\mid(d,e)}1/h(k)$, with brackets denoting lcm and parentheses gcd. The rounding error per pair before weighting is at most $de$ by the Chinese remainder theorem, giving the claimed error.

Under the unrestricted normalized $h$ weights the mean logarithm of the product is $\sum_{q<X^{1/300}}\rho(q)\log q\le L/150+O(1)$ by Mertens. Hence Markov gives $1/J\le2\prod_{q<X^{1/300}}(1-\rho(q))\ll\mathfrak S(X)/L^2$ by the same local computation as in Section 3. Sum over $r$, using $D\asymp L^{-2/3}$ and $\sqrt X Y^6=o(X/L^3)$. This proves the separation.

Thus the common set exhibits an isolated failure despite the pair statistics at all surrounding targets. It pays for the missing primes through an excess of almost balanced semiprimes. Excluding this mechanism for genuine primes does not exclude other ways to lose the prime contribution.

## Finite check

[The script](Checks.md) uses $X=2^{20}$, replaces $E$ by $X/8$ to obtain a nonempty interval and scales all marginals by a common factor approximately $0.310312$. It samples 18,682 labels with a fixed seed. Exact bit-set unions check all 524,289 even targets from $X/2$ through $3X/2$. Both sumsets omit just $X$. At $X-2$ the mixed and self counts are 2,252 and 696, and at $X+2$ they are 4,251 and 1,256. This checks the reflection construction at a finite scale with modified parameters. It does not estimate the asymptotic errors.
~~~~~~

### File prior/Signed.md

~~~~~~markdown
# Two Liouville sums for a single even target

A prime has an odd number of prime factors. This elementary fact applies twice in a switched sieve. On the first side one can restrict to complements with odd factor count so that semiprimes disappear. On the switched side, when bounding the remaining triples, one can restrict the possible first summand to odd factor count as well. Keeping both restrictions gives a positive numerical margin with both sieve levels below the square root. The price is **two signed correlations**, which we bound in mean square but do not bound at every even integer.

The argument uses the [switching method in Chen's theorem](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/). For a different conditional approach with a Möbius twist see [Huang and Li, Theorem 1](https://arxiv.org/abs/2005.03811). Our second correlation involves products of three primes. No implication between the hypotheses is assumed.

## 1. Statement

Let $X/2<n\le X$ be even, $L=\log X$, $I=[X/8,5X/8]$, $I_n=I\cap(n-I)$ and $H=|I_n|\ge X/4$. Write
$$
M=\frac{\mathfrak S(n) H}{L^2},\qquad
\mathfrak S(n)=2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{\substack{r>2\\r\mid n}}\frac{r-1}{r-2}
$$
with prime indices. Let $R$ count ordered prime pairs in $I$ of sum $n$. Use either row of parameters.

| $a$ | $b$ | $\theta$ | $\sigma$ | $c$ |
|---:|---:|---:|---:|---:|
| $0.09$ | $1/3$ | $0.48$ | $0.48$ | $0.032$ |
| $0.095$ | $0.35$ | $0.499$ | $0.375$ | $0.015$ |

Let $\lambda(j)=(-1)^{\Omega(j)}$ with multiplicity. Let $W(m)$ be the indicator of
$$
m=uvw,\qquad X^a\le u\le X^b<v<w,\qquad u,v,w\text{ prime}.
$$
The factorization in this order is unique. Use the interval $I$ for both variables in the following sums. There are bounded real coefficients $\alpha_d,\beta_d$ specified by linear sieve weights below, depending on the row and $X$ but **independent of $n$**, such that for
$$
A(n)=\sum_{p+m=n}\mathbf1_{\mathbb P}(p)\lambda(m)
 \sum_{d\mid m}\alpha_d,\qquad
B(n)=\sum_{j+m=n} W(m)\lambda(j)\sum_{d\mid j}\beta_d
$$
one has, at every sufficiently large even target,
$$
\boxed{\quad R\ \ge\ cM-\tfrac12 A(n)+\tfrac14 B(n).\quad} \tag{1}
$$

Only squarefree $d<X^\theta$ occur in $\alpha$, with all prime factors below $X^a$ except for at most one in $[X^a,X^b]$. Only squarefree $d<X^\sigma$ with prime factors below $X^{\sigma/2}$ occur in $\beta$. The second sum contains no test for whether $j$ is prime.

Thus the first row would suffice if $2A(n)-B(n)<0.128 M$ at every sufficiently large even target. In particular it would suffice for the sums of the absolute values of the inner progression correlations over the respective indicated supports to be $o(M)$, taking absolute values after summing the Liouville signs on each progression. The latter is stronger than what (1) requires.

**Unconditional mean square.** For either row and every fixed $D>0$ we have
$$
\sum_{X/2<n\le X}(|A(n)|^2+|B(n)|^2)\ll_D X^3 L^{-D}. \tag{2}
$$
In particular the two sums are simultaneously $o(M)$ except on $O_D(X/L^D)$ targets for any chosen fixed $D$, by using a larger exponent. This permits individual exceptions.

## 2. Odd factor counts on the first side

Put $y=X^a$ and $z=X^b$. Let $S$ count primes $p\in I_n$ with $m=n-p$ free of primes below $y$ and $\Omega(m)$ odd. For each prime $y\le r\le z$ let $S_r$ be the count with $r\mid m$. Let $U$ count primes $p\in I_n$ with $W(n-p)=1$. Then
$$
R\ge S-\frac12\sum_r S_r-\frac12 U-o(M). \tag{3}
$$
Indeed repeated prime factors in the sifted set cost $O(X/y)$ by summing $X/r^2$. A remaining composite has at least three factors. At most two can exceed $z$ since $z^3\ge X$. If exactly one factor is at most $z$, the composite is one of the indicated triples. Every such triple is therefore fully subtracted, and two or more marked factors already subtract at least one. Primes survive for large $X$.

Use the [linear sieve with a linear remainder, Matomäki, Lemma 2](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3). Denote its bounded coefficients by $c_d^\pm(Q,Y)$ for upper and lower estimates at level $Q$ and sifting cutoff $Y$. Take them zero except on squarefree $d<Q$ supported on primes below $Y$. Use the same coefficients for all prime sets, omitting terms involving excluded primes in the remainder. This is the independence from the sifting set and densities in that lemma. Use the standard dimension one functions $F,f$ as in [the prescribed divisor calculation](ForcedFactors.md).

For $S$ take $Q=X^\theta$, and for $S_r$ take $Q_r=X^\theta/r$. One may round $Q_r$ down to $X^{\theta-t'}$ with $t'$ the upper endpoint of a fixed fine mesh on $[a,b]$ containing $t=\log r/L$. We use such a mesh so that only finitely many sieve ratios are needed. Choose the mesh sufficiently fine for the strict inequalities in Section 4. Take
$$
\alpha_d=c_d^-(Q,y)-
\tfrac12\sum_{\substack{r\mid d\\ y\le r\le z}}c_{d/r}^+(Q_r,y).
$$
Only one summand can be nonzero in the second term, so these coefficients are bounded.

Sieve with primes not dividing $n$, since a prime dividing $n$ and $m$ would equal $p$ and exceed $z$. Use the nonnegative weight $(1-\lambda(m))/2$. For $S$ take base mass $\pi(I_n)/2$, for $S_r$ take $\pi(I_n)/(2(r-1))$, and in both use density $1/(q-1)$ at sieving primes $q$. Here and below $\pi(J)$ counts primes in an interval. The product condition of dimension one holds uniformly by comparison with all odd primes. The survival product at $X^t$ for fixed $t>0$ is $(1+o(1))e^{-\gamma}\mathfrak S(n)/(tL)$ by Mertens' theorem. We can omit $r\mid n$ since then $p=r$ is impossible.

For each divisibility test the discrepancy is half the ordinary progression error minus half the Liouville sum. The former contributes $o(M)$ even summed absolutely by [Bombieri–Vinogradov](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) at the endpoints. For the marked terms the modulus is $rd$ and the large prime $r$ is uniquely determined. The latter contributes exactly $-A(n)/2$, up to omitted nonunit moduli. A term with $(d,n)>1$ would require $p\mid n$, so the total cost is $O_\epsilon(X^\epsilon\log X)$ by the divisor bound. Thus
$$
S-\tfrac12\sum_r S_r
\ge (V-o(1)-o_{\rm mesh}(1))M-\tfrac12 A(n),
$$
where the mesh loss tends to zero on refinement, and by the prime number theorem and reciprocal prime sums
$$
V=\frac{e^{-\gamma}}{2a}\left[f(\theta/a)
-\tfrac12\int_a^b F((\theta-t)/a)\frac{dt}{t}\right]. \tag{4}
$$
In this formula excluding primes dividing $n$ from the integral approximation costs $o(1)$ since $r\ge X^a$.

## 3. Odd factor counts after switching

For $U$ start from $m\in I_n$ with $W(m)=1$ and sieve $j=n-m$ for primality. Keep only odd $\Omega(j)$. This loses no prime $j$ and is the step which requires that a first summand really be prime. Take
$$
\beta_d=c_d^+(X^\sigma,X^{\sigma/2}).
$$
The population before the parity restriction is
$$
\sum_{m\in I_n}W(m)=(J+o(1))H/L,\qquad
J=\int_a^{1-2b}\frac{\log((1-b-t)/b)}{t(1-t)}\,dt . \tag{5}
$$
Indeed integrate the last prime using the prime number theorem, and use Mertens' estimate for the other two. With $t,s$ the exponents of $u$ and one of the larger primes, the integral is half the integral of $1/(ts(1-t-s))$ over $a\le t\le1-2b$, $b\le s\le 1-t-b$, since $1-2b\le b$. Ties cost $O(X^{1-a})$. The factor $1/2$ allows either order of the two larger primes.

For clarity, the ordinary discrepancy needed here is
$$
\sum_{d<X^\sigma}\max_{(h,d)=1}
\left|\sum_{\substack{m\in I_n\\m\equiv h\bmod d}}W(m)
-\frac1{\varphi(d)}\sum_{m\in I_n}W(m)\right|\ll_T X/L^T
$$
for any fixed $T$. To see this use both inner and outer boxes in the [switched distribution argument](Bilinear.md). Partition $u,v$ in multiplicative steps $1+L^{-C}$ with $C>T+10$, retaining the two larger primes in either order with weight $1/2$. For lower endpoints $U_0,V_0$, bound the range of $w$ by dividing the endpoints of $I_n$ by $U_0V_0$ and $(1+L^{-C})^2U_0V_0$ in the appropriate orders, retaining $w>X^b$. The difference costs $O(XL^{-C}+X^{1-b})$ in total mass by counting integers for the last variable, since $\sum_{u,v}1/(uv)=O(1)$ and $uv\ll X^{1-b}$. This also justifies (5) by squeezing. For the progression comparison use the distribution of each bounding population and sum the mass difference with $1/\varphi(d)$. Each box satisfies [Tao's general Bombieri–Vinogradov theorem, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) with the product of the first two prime sequences and the last prime sequence as in the bilinear argument. Size parameters multiply to $O(X)$, both are at least a fixed power of $X$, and the last prime interval has Siegel–Walfisz. Removal of nonunits in the mean costs $O(XL/X^a)$ as there. To remove ties in progressions directly, for each $m=uv^2$ and reduced class modulo $d$, $u$ lies in one class once $v$ is fixed. Summing $O(X/(v^2 d)+1)$ over $X^b<v\le X^{(1-a)/2}$ and $d<X^\sigma$ costs $O(X^{1-b}L+X^{\sigma+(1-a)/2})$, a power saving for both rows.

Use the weight $(1-\lambda(j))/2$ with base mass half the left side of (5), the same densities as before and sieve ratio 2. The omitted nonunit terms in the signed sum cost $O_\epsilon(X^{1-a+\epsilon}\log X)$ since a common prime divisor of $m,n$ is at least $X^a$. By $F(2)=e^\gamma$ the upper bound is
$$
U\le (J/\sigma+o(1))M-\tfrac12 B(n).
$$
The signed contribution has a plus sign in (1) since $U$ is subtracted.

## 4. The margins

Write $s=\theta/a$, $h=s-1$. For the rows here $4<s<6$ and $1<(\theta-b)/a<3$. The recurrence for the linear sieve gives
$$
\begin{aligned}
V&=\frac1{2\theta}\left(\log\frac{h(\theta-b)}b-K\right),\\
K&=\int_2^{h-1}\frac{\log(v-1)}{v}
\log\frac{(1+v)(h-v)}h\,dv .
\end{aligned}
$$
Indeed $uF(u)/(2e^\gamma)$ is one through $u=3$ and for $3<u<5$ one adds $\int_2^{u-1}\log(v-1)\,dv/v$. Integrating the equation for $sf(s)$ gives $sf(s)/(2e^\gamma)=\log h+\int_2^{h-1}\log(v-1)\log(h/(v+1))\,dv/v$. In the integral for $F$ in (4), the extra term at $v$ uses $a\le t\le\theta-a(v+1)$. Integrating $1/(t(\theta-t))$ gives the logarithm $\log(h(h-v)/(v+1))$ divided by $\theta$. Substitution gives the formula.

The [rational computation](Checks.md) proves $V-J/(2\sigma)>0.032$ and $>0.015$ respectively. For $K$ the second logarithm is nonnegative and decreasing since $h<5$ and $v\ge2$. For $J$ the integrand decreases. The code uses upper sums for both positive integrals and a lower sum for the first logarithm, with logarithms enclosed via the series for the inverse hyperbolic tangent. The strict margins absorb the mesh loss by choosing a sufficiently fine fixed mesh first, then taking $X$ sufficiently large. This proves (1).

## 5. Mean square and the remaining distinction

For either bounded coefficient family $c_d$ of level $X^\xi$, $\xi<1/2$, let
$$
G(k)=\mathbf1_I(k)\lambda(k)\sum_{d\mid k} c_d.
$$
With $e(t)=\exp(2\pi i t)$, for every fixed $T$ we have
$$
\sup_\alpha\left|\sum_{k}G(k)e(k\alpha)\right|\ll_T X/L^T .
$$
Indeed [Davenport's uniform Möbius bound as stated by Huang, (1.1)](https://arxiv.org/pdf/1412.2237#page=1) holds also for $\lambda$ by $\lambda(k)=\sum_{v^2\mid k}\mu(k/v^2)$. Truncate $v$ at $L^{T+4}$, estimating the tail trivially. For each $d$ use complete multiplicativity and this bound at scale $X/d$ with phase $d\alpha$. Endpoints are comparable and logarithms comparable to $L$. Summing $1/d$ costs one logarithm, absorbed by starting with a larger saving. Parseval on convolving $G$ with the prime indicator or $W$, each restricted to $I$ and of squared norm at most $X$, proves (2).

There is a precise contrast with the [parity substitute](Model.md). Set $X=n$ and replace the prime indicator in $A(n)$ by membership in that model. Then $I_n=[3X/8,5X/8]$ and $\lambda(n-p)=1$ throughout its support. The distinction is visible even in the single progression sum before applying any sieve coefficients. At $d=1$ the substitute gives $(1+o(1))H/L$ exactly by its distribution theorem. For the genuine primes (2) with $c_1=1$ alone gives $o(X/L^T)$ for any fixed $T$ outside $O_D(X/L^D)$ targets at a fixed scale.

The pointwise use of the first-summand parity occurs in Section 3. A substitute label of even factor count could be lost in that upper bound. For genuine primes this step is exact, but the two separate signed remainders in (1) are not controlled by the ordinary distribution theorems. The mean-square estimate still permits a positive value of $2A(n)-B(n)$ large enough to absorb the whole margin at an isolated target.
~~~~~~

### File prior/Single.md

~~~~~~markdown
# One signed correlation suffices

Take $X/2<n\le X$ even, $I=[X/8,5X/8]$, $I_n=I\cap(n-I)$, $H=|I_n|$ and $L=\log X$. The ordered prime-pair count in this window is $R$. Use the normalization
$$
M=\mathfrak S(n)H/L^2,\qquad
\mathfrak S(n)=2\prod_{p>2}(1-(p-1)^{-2})
\prod_{p>2,\ p\mid n}(p-1)/(p-2)
$$
with prime indices. Put $a=0.115$, $b=0.357$. Call $m$ rough if all its prime factors are at least $X^a$, put $\lambda(m)=(-1)^{\Omega(m)}$, and let $k(m)$ count its prime factors in $[X^a,X^b]$, with multiplicity. Define the explicit sum
$$
D(n)=\sum_{\substack{p\in I_n\ {\rm prime}\\m=n-p\ {\rm rough}}}
  \lambda(m)\left(1-\frac{k(m)}2\right).
$$

**Pointwise estimate.** For every sufficiently large even target,
$$
R\ \ge\ 0.020 M-\tfrac12 D(n). \tag{1}
$$
There is also a divisor version. For the coefficients $c_d=O(1+\log L)$ specified below, depending on $X$ and fixed sieve parameters but independent of $n$, put
$$
A_*(n)=\sum_{p\in I_n\ {\rm prime}}\lambda(n-p)
       \sum_{d\mid n-p,\ d\le X^{153/256}} c_d .
$$
Then the same estimate holds with $D$ replaced by $A_*$. Thus **either** one-sided test $D<0.04M$ or $A_*<0.04M$ suffices. Neither uses the signed triple correlation of [the earlier two-sum test](Signed.md). No comparison of the numerical thresholds for different coefficients is intended.

The first sum uses actual divisibility and includes the prime-pair contribution $-R$. Its smallness cannot be taken for granted. The second uses a linear combination of progression sums whose mean square admits arbitrary logarithmic savings. Both tests work for almost all targets. Section 5 identifies exactly what is left open.

## 1. A change of modulus factorization

We use the distribution argument in [the complementary product calculation](Products.md), Section 2. That section establishes the input for ordinary primes by the three-pair Heath-Brown identity and for products by a direct bilinear estimate. Here we strengthen only the ordinary prime case. This lemma is independent of the numerical lower bounds later in that calculation.

Write $\theta=7/32$, $r_1=25/128$, $\tau=57/224$. For a distinguished prime divisor of the reflection of exponent $t$, use the remaining sieve level exponent
$$
d(t)=
\begin{cases}
(1-t)/2 & 0.1\le t\le r_1,\\
57/64-5t/2 & r_1<t<\tau,\\
1/2-t & \tau\le t\le b.
\end{cases} \tag{2}
$$
All limiting levels are approached from below. At the jump, one may use the ordinary last branch on a neighborhood shrinking to the jump. The full exponent $t+d(t)$ is at most $153/256$. For $t\ge\tau$ use ordinary Bombieri–Vinogradov on the combined modulus. For the earlier branches use compact subintervals below $\tau$, where $d(t)>t$. Set $D_0=d(t)-\xi>t$ with small fixed slack $\xi$. The modulus weight is the convolution of the prime interval and a well-factorable weight of level $X^{D_0}$, as specified in the companion argument.

Here is the split at the Type II step. On scale $x\asymp X$ write $N=x^u$, $3\epsilon\le u\le1/3+3\epsilon$. With $v_i$ the three modulus exponents, [Lichtman, Proposition 5.2](https://arxiv.org/pdf/2309.08522#page=20) requires
$$
\begin{aligned}
v_1&<u-\epsilon,\\
2u+v_2+2v_3&<1-8\epsilon,\\
u+v_1+5v_2+2v_3+
\max\{\theta(1+\epsilon),2\theta(u+v_3-v_2)\}&<2-15\epsilon.
\end{aligned}
$$
The large residue $n$ is allowed by the supremum in that proposition. Choose $\epsilon$ sufficiently small compared with the slack, then the exponent mesh sufficiently fine. Ignore $O(1/L)$ changes of scale in the following exponents, which are absorbed by the strict inequalities.

* When $u-2\epsilon\le D_0$, use $(u-2\epsilon,t,D_0-u+2\epsilon)$. The last two left sides are bounded by $2D_0+t+O(\epsilon)$ and $2D_0+5t+\theta+O(\epsilon)$. Indeed $u+v_3=D_0+2\epsilon<1/2$. These bounds save $2\xi$ before the error terms.
* When $u-2\epsilon>D_0$, put the distinguished prime into the **first** modulus factor. Set $C=t+D_0$ and use $(u-2\epsilon,C-u+2\epsilon,0)$. Split the remaining weight at exponents $u-2\epsilon-t$ and $C-u+2\epsilon$. Both are nonnegative since $D_0>t$ and $C>1/2$ for small enough slack. The last two left sides are now bounded by
$$
u+C+O(\epsilon),\qquad
5C-3u+\theta+O(\epsilon)\le5t+2D_0+\theta+O(\epsilon).
$$
The first is at most $1/3+153/256+O(\epsilon)<1-8\epsilon$. The second saves $2\xi$ before errors. The maximum again takes its first entry since $v_3=0$ and $u<1/2$.

Convolving the distinguished prime into the first factor costs a bounded multiple in the coefficient bound because only boundedly many primes $\ge X^{0.1}$ can divide a number of this size. The third factor is the mass at one. Each dyadic subdivision may use the upper size bounds in the original four inequalities, since all exponents in those monomials are positive or zero. One can choose support lengths using $X$ directly and leave the indicated $\epsilon$ margin on the first factor. Small increases in the upper endpoint of the distinguished interval are harmless after fixing $\xi$. The split is chosen anew for each Type II sum, leaving the original convolution unchanged. The other steps of the companion distribution argument require only the same coefficient bounds and total level below $0.60$. This proves the claimed replacement. The previous split kept the prime in the second factor even when the remaining level was smaller than the desired first factor.

## 2. The unsigned estimates

Write $S$ for the rough count with $p$ prime, $T$ for its sum of $k(m)$, and $U$ for the number with $m$ a product of three primes having exactly one marked factor. Then
$$
R\ge S/2-T/4-D/2-U/2. \tag{3}
$$
The first three terms select odd factor counts with weight $1-k/2$. A prime contributes one. An odd composite has at most two factors above $X^b$ since $3b>1$. It has nonpositive weight unless it is one of the triples in $U$, when it contributes $1/2$.

For $1<s\le5$ put
$$
G(s)=1+\int_2^{\max(2,s-1)}\frac{\log(v-1)}v\,dv,\qquad
F_0=4\left(\log4+\int_2^3\frac{\log(v-1)}v\log\frac4{v+1}\,dv\right).
$$
These are the normalized linear upper sieve function $sF(s)/(2e^\gamma)$ and the lower sieve constant $e^{-\gamma}f(5)/0.1$, respectively. The latter follows by integrating the equation for $sf(s)$, as in [the margin computation](Signed.md). Define
$$
S_0=F_0-\int_{0.1}^a\frac{2G(d(t)/t)}{td(t)}\,dt,\qquad
T_0=\int_a^b\frac{2G(d(t)/a)}{td(t)}\,dt,\qquad
J=\int_a^{1-2b}\frac{\log((1-b-v)/b)}{v(1-v)}\,dv .
$$

We have $\liminf S/M\ge S_0$, $\limsup T/M\le T_0$ and $\limsup U/M\le KJ$ with $K=3.4474$. For the first start with a lower sieve at $X^{0.1}$ and level approaching the square root from below. Remove shells indexed by their least prime from $X^{0.1}$ through $X^a$ by an upper sieve on the remaining factors using (2). For $T$ mark a prime in $[X^a,X^b]$ and sieve the remainder only through $X^a$. Here $1<d(t)/a<4$ throughout. The distinguished prime contributes $dt/t$ by reciprocal prime sums. The [product calculation](Products.md) gives the factorability and limiting steps for these linear sieves. On each narrow interval use a slightly smaller level than the infimum and round a moving cutoff down in an upper bound. The marked prime is then outside the sifting set. Repetitions cost $O(X^{1-a})$ for the marked sum by summing $X/r^2$ and using bounded multiplicity. On the last branch the combined modulus has only one prime at or above $X^a$, so ordinary absolute distribution suffices.

For $U$ integrate over the marked prime and either order of the two large primes with a factor $1/2$. The marked exponent is at most $1-2b=0.286<1/3$ and the remaining factors exceed $X^b$. The volume is $J$ by [the signed argument](Signed.md), equation (5). Apply the switched cap from Section 1 of [the product calculation](Products.md). Only its basic split is needed for this cap.

The [rational check](Programs.md) gives
$$
S_0>4.860784,\quad T_0<7.850266,\quad J<0.259426,\qquad
S_0/2-T_0/4-KJ/2>0.02065 .
$$
The slack absorbs all parameter losses by taking sufficiently fine meshes and then sufficiently large $X$. This proves (1).

## 3. A second certificate with a linear divisor weight

Use the same sieve bounds as pointwise weights on the individual summands before summing over $p$. Take a lower linear weight $L_0(m)$ at cutoff $X^{0.1}$ with level $X^{1/2-\delta}$, and upper weights for the removed and marked terms just described. Use the two-factor Buchstab construction of [the product calculation](Products.md), Section 3, with small fixed level losses, a fixed fine mesh, the exact prefix inequalities and its terminal Bonferroni weights. The ordinary levels below the square root may use the same construction. Keep all sieve primes in these definitions, including those dividing $n$. For $p\in I_n$ a prime below our cutoffs dividing $n$ cannot divide $m=n-p$ since $p\gg X$. Thus it is automatically absent in evaluation.

For a distinguished prime $r$ let $U_r(m/r)$ denote the appropriate upper weight on the remainder, with cutoff the lower mesh endpoint in the shell case and $X^a$ in the marked case. Form
$$
W(m)=L_0(m)
-\sum_{\substack{r\mid m\\X^{0.1}\le r<X^a}}U_r(m/r)
-\frac12\sum_{\substack{r\mid m\\X^a\le r\le X^b}} U_r(m/r)
=\sum_{d\mid m}c_d .
$$
The sums are over primes. The coefficients are $O(1+\log L)$ for fixed parameters. Each prefix is decreasing and the small-prime part is determined. The distinguished prime is the largest factor in those terms. There are $O(1+\log L)$ nonempty small-prime groups. Support is at most $X^{153/256}$ by (2) and the level slack.

For the unsigned sum of $W$, the preceding proof gives
$$
\sum_{p\in I_n}W(n-p)\ge (S_0-T_0/2-\eta)M
$$
with primes understood and arbitrarily small fixed $\eta>0$ by the same choices. For clarity, boundary boxes in the terminal estimates can be bounded absolutely. For a lower terminal weight use as majorant the upper product **plus** its nonnegative correction, the sum over groups of the difference between successive Bonferroni sums times the upper products on other groups. Its model mean has the same relative error bound as before. Such terms admit the same modulus factorization. Thus the boundary loss tends to zero at fixed terminal parameter as the mesh is refined.

Pointwise $W(m)\le\mathbf1_{\rm rough}(m)(1-k(m)/2)$ except possibly for repetitions of marked primes, which cost $o(M)$ in the sum even with divisor weights. This follows by subtracting upper bounds on the least-prime shells and on each marked count. Multiply by the nonnegative indicator $(1-\lambda(m))/2$, then subtract $U/2$. The resulting inequality is
$$
R\ge (S_0/2-T_0/4-KJ/2-\eta)M-A_*/2
$$
after absorbing vanishing errors. Fix the losses sufficiently small. This proves the divisor variant without needing a signed distribution theorem above the square root.

## 4. Typical size, the shorter weight and GRH

For every fixed $E>0$, $A_*(n)=O_E(X/L^E)$ off $O_E(X/L^E)$ targets. Indeed expand over $d$ as in [Section 5 of the signed proof](Signed.md). The Davenport estimate applies to the Liouville sum remaining after factoring $d$ out. Its scale is at least $X^{103/256}$ up to constants, and summing absolute weights with $1/d$ loses only logarithms. Multiplicative signs and the phase $d\alpha$ do not affect uniformity. Parseval after convolution with the prime indicator proves the assertion by using an arbitrarily large initial saving.

For the explicit rough sum we get, for each fixed $E>0$, off $O_E(X/L^E)$ even targets,
$$
D(n)/M=-\rho(1/a-1)+\frac12\int_a^b
 \rho((1-t)/a-1)\frac{dt}{t(1-t)}+o(1)<0.012
$$
eventually. Here $\rho=1$ on $[0,1]$ and $u\rho'(u)=-\rho(u-1)$ for $u>1$. To verify the formula, expand each rough integer into ordered prime lists of length $k$ with weight $(-1)^k/k!$. Only $k\le8$ arise. Repetitions cost $O(X^{1-a})$. Each list gives its limiting volume times $M$ by the [almost-all convolution calculation](Switched.md). One side here is always prime. For the minor arcs it suffices to apply the [prime exponential sum bound](Arcs.md) to that side and Parseval to the bounded remaining sequence. On the major arcs use the last-prime approximation for each list, including a one-element list with no fixed factors. For a marked position one may order it first and sum the multiplicities. Cutoffs at both endpoints are fixed exponent inequalities with negligible boundary.

To calculate the total signed volume at cutoff $1/s$, let it be $F_1(s)$, counting a single prime with volume $-1$. For $1\le s\le2$ this is the full answer. For larger $s$, isolating the smallest prime at exponent $t$ gives
$$
F_1(s)=-1-\int_{1/s}^{1/2}F_1((1-t)/t)\frac{dt}{t(1-t)}
=-1-\int_1^{s-1}F_1(v)\frac{dv}{v}.
$$
The factor $1/(1-t)$ comes from rescaling the remaining simplex. Hence $F_1(s)=-\rho(s-1)$. Isolating a marked prime instead gives the integral in the formula for $D$. The identity $u\rho(u)=\int_{u-1}^u\rho(v)\,dv$ for $u\ge1$ follows by differentiation and the value at one. It proves positivity by the first-zero argument, hence monotonicity and $\rho(u)\le\rho(u-1)/u$. Four iterations at $u=(1-b)/a-1$ suffice for the displayed upper bound.

**Shorter variant.** Cap the remaining level in (2) by $0.56-t$. This changes it only between $t=0.12$ and $t=(57/64-0.56)/(3/2)$. The split still works with $D_0>t$ in that range. The [numerical enclosure](Programs.md) gives a margin exceeding $0.00158$. Denote the new linear sum by $A_s$. Its coefficients stop at $X^{0.56}$. We get
$$
R\ge0.001M-A_s/2.
$$
Under GRH for Dirichlet $L$-functions the number of targets with $|A_s|>X/L^E$ is $O_{E,\epsilon}(X^{0.56+\epsilon})$ for every fixed $E,\epsilon>0$. This concerns an auxiliary sum and allows individual exceptions.

Here are details, since the divisor exponent now exceeds one half. Use $P,G_c$ from [the simultaneous estimates](Arcs.md) with the new coefficients. At each frequency use reduced $h/q$ with $q\le\lceil\sqrt X\rceil$, $|\gamma|=|\alpha-h/q|\le1/(q\lceil\sqrt X\rceil)$ and $R_0=1+X|\gamma|$. Under GRH the character estimate and Mellin argument of Sections 3–4 there give
$$
|P(\alpha)|\ll_\delta X^\delta\left(X^{3/4}+\frac X{qR_0}\right)
$$
for arbitrarily small fixed $\delta>0$. Indeed the error $X^{1/2+\delta}\sqrt{qR_0}$ has the required size. Where $qR_0>X^{0.44-\delta}$ use the resulting uniform bound $O(X^{3/4+2\delta})$. In the other region the numerator square estimate (5) there is
$$
\sum_{h\bmod q}^{*}|G_c(h/q+\gamma)|^2
\ll_\delta q X^{1.56+\delta}R_0.
$$
The only size condition needed in that proof is $dt_0\le X^{1-\delta}$ for $d\le X^{0.56}$ and $t_0\mid q$, which holds here. Use a smaller internal GRH loss to absorb the coefficient log factors. By Parseval $\int |G_c|^2\ll X L^{O(1)}$. The squared contribution from the uniform bound is $O_\delta(X^{2.5+5\delta})$. The second term costs at most
$$
O_\delta\left(X^{3.56+3\delta}\sum_{q\le\sqrt X+1}
\frac1q\int_{|\gamma|\le 2/\sqrt X}\frac{d\gamma}{1+X|\gamma|}\right)
\ll_\delta X^{2.56+4\delta}.
$$
Here the integration is first restricted to $qR_0\le X^{0.44-\delta}$ and only the resulting positive majorant is extended. Summing all covering arcs is permissible for this upper bound. Parseval on the product and a sufficiently small $\delta$ prove the count.

## 5. What is certified

The program single.py encloses the initial integral from below by bounding the two logarithms separately at their smaller endpoints and the denominator at its larger endpoint on each cell. For costs it integrates $2/(t d(t))$ exactly on each affine branch using the logarithmic primitive in [the product calculation](Products.md). For the extra part it tabulates upper sums of $\log(v-1)/v$ in steps of $1/8192$, rounding the endpoint up. The ratio inside $G$ decreases and $td(t)$ is concave on each branch, so taking the smaller endpoint denominator is safe. The $J$ integrand decreases. Logarithms use the positive series for twice the inverse hyperbolic tangent with a geometric tail, with outward integer rounding. The engine checks consistency, strict implication and the zero-count boundary at equality for the two rounded tests.

A failure requires **both** $D/M$ and $A_*/M$ at least $0.04$, and $A_s/M$ at least $0.002$. This narrows the sufficient input to the prime side. A proof of any one strict inequality at each remaining target is missing. Neither averaging, GRH nor the rational certificates supply that step.
~~~~~~

### File prior/Switched.md

~~~~~~markdown
# Replacing a signed sum by a count of composite pairs

The second correlation in [Two Liouville sums](Signed.md) can be removed at the cost of a lower bound on an unsigned count. Both summands in that count are composite. Less than half of its typical main term suffices.

Use the interval and notation of [the signed argument](Signed.md), so $X/2<n\le X$ is even, $L=\log X$, $I=[X/8,5X/8]$, $H=|I\cap(n-I)|$, $M=\mathfrak S(n)H/L^2$, and $R$ counts ordered prime pairs in $I$ summing to $n$. Use its second row $a=0.095$, $b=0.35$, $\theta=0.499$, the same $A(n)$ with a sufficiently fine fixed mesh, and its integral $J$. Thus $W(m)$ selects
$$
m=uvw,\qquad X^a\le u\le X^b<v<w,\qquad u,v,w\text{ prime}.
$$
Put $t=0.15$. Let $N(n)$ count $j+m=n$ with $j,m\in I$, $W(m)=1$ and $j$ a product of **two, three or four** primes, each at least $X^t$, counted with multiplicity.

**Pointwise inequality.** At every sufficiently large even target,
$$
R\ge 0.0004 M-\tfrac12 A(n)+\tfrac12\big(N(n)-1.35 JM\big). \tag{1}
$$
**Typical size.** For each fixed $D>0$, apart from $O_D(X/L^D)$ even targets,
$$
N(n)=(C+o(1))JM,\qquad C>2.71. \tag{2}
$$
In particular $A(n)\le0$ and $N(n)\ge 1.35 JM$ suffice. More generally the tests trade off linearly. The proof gives neither a pointwise lower bound of the required size on $N(n)$ nor cancellation of the original $B(n)$.

## The pointwise step

Keep the first side of the signed proof through its equation (4). Thus with $U$ counting the same pairs as $N$ except that $j$ is prime, and $V$ as there,
$$
R\ge (V-o(1)-o_{\rm mesh}(1))M-\tfrac12 A(n)-\tfrac12 U .
$$
In switching, sieve all $j=n-m$ with $W(m)=1$ by primes below $X^t$ not dividing $n$. Every pair counted in $U$ or $N$ survives and the two sets are disjoint. Apply the [linear sieve, Matomäki, Lemma 2](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3) with level $X^\theta$. The ordinary distribution estimate of [Section 3](Signed.md) applies at this level too. Its convolution estimate needs a fixed gap below $1/2$, and the exponent for removing ties is $\theta+(1-a)/2=0.9515<1$. The base mass is $(J+o(1))H/L$, with the full weight one. The same survival product and $3<\theta/t<5$ give
$$
U+N\le (G+o(1))JM,\qquad
G=\frac2\theta\left(1+\int_2^{\theta/t-1}\frac{\log(v-1)}v\,dv\right).
$$
The [rational bounds](Tests.md) give $V-(G-1.35)J/2>0.000649$. This allows the mesh to be fixed before taking $X$ large, proving (1).

## The composite mass

Write $C=C_2+C_3+C_4$, where
$$
C_k=\frac1{k!}\int_{\substack{x_i\ge t\ (1\le i<k)\\ x_k=1-\sum_{i<k}x_i\ge t}}
\frac{dx_1\cdots dx_{k-1}}{x_1\cdots x_k}.
$$
In particular $C_2=\log((1-t)/t)$ and
$$
C_3=\frac13\int_t^{1-2t}\frac{\log((1-t-s)/t)}{s(1-s)}\,ds,\qquad
C_4\ge \frac{256(1-4t)^3}{24\cdot6}
$$
by the arithmetic-geometric mean inequality. The code encloses the logarithms using the series for twice the inverse hyperbolic tangent with a geometric tail. It uses upper sums as in the signed calculation for $J$ and the subtracted integral in $V$, and upper numerator and lower denominator bounds for the integral in $G$. For $C_3$ on $[s,s+\Delta]$ it uses the right endpoint in the logarithm and the upper bound $(s+\Delta)(1-s)$ on the denominator factor $s(1-s)$. This gives $C>2.715$.

## Almost all targets by bilinear sums

Use ordered lists of primes with weights $1/k!$ for each $k$ in the composite mass. For $W$ keep $u$ in the indicated range and allow $v,w>X^b$ in either order with weight $1/2$. The repeated factors on either side affect the convolution by $O(X^{1-a})$ uniformly, by summing $X/p^2$ over $p\ge X^a$ and using bounded multiplicities.

Denote the two resulting sequences on $I$ by $P_1,P_2$, in the order $j,m$. For $e(x)=\exp(2\pi i x)$ write $S_i(\alpha)=\sum_l P_i(l)e(\alpha l)$. Each sequence has a continuous-variable approximation $g_i$ supported on $I$. For each list, keep all primes except the last fixed, write $d$ for their product, and on $x\in I$ include its list weight times
$$
\frac{\mathbf1_{x/d\ {\rm in\ the\ last\ factor\ range}}}{d\log(x/d)},
$$
understood as zero outside the range. Sum over the fixed primes and list types. The supremum and total variation of each $g_i$ are $O(1/L)$ by the bounded reciprocal mass of primes in $[X^a,X]$. Uniformly on $I$,
$$
g_1(x)=(C+o(1))/L,\qquad g_2(x)=(J+o(1))/L.
$$
Indeed the reciprocal prime sums in logarithmic coordinates converge to $ds/s$ by Mertens' theorem. The denominator after scaling by $L$ is bounded away from zero on the allowed region, and its argument $\log x/L$ differs from one by $O(1/L)$. The boundary hyperplanes have zero volume, so upper and lower step approximations yield the stated integrals.

Let $Z=L^B$ for a sufficiently large fixed $B$ depending on $D$. Use the disjoint arcs $|\alpha-h/q|\le 2Z/X$ modulo one with $q\le Z$ and $(h,q)=1$. On each such arc, for any fixed $T$,
$$
S_i(h/q+\beta)=\frac{\mu(q)}{\varphi(q)}\widehat g_i(\beta)+O_{T,B}(X/L^T),
\qquad \widehat g_i(\beta)=\int_{\mathbb R}g_i(x)e(\beta x)\,dx .
$$
Indeed all fixed factors are units modulo $q$. Apply [Siegel–Walfisz](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) to the last prime, whose scale $X/d$ is at least $X^a$. Partial summation costs $O(1+X|\beta|)$ and summing over classes costs at most $Z$, both absorbed by increasing the initial saving. Summing over the fixed factors costs bounded reciprocal mass. The reduced additive phases sum to $\mu(q)$.

For completeness, both $S_i$ are $O(XL^3/\sqrt Z)$ off these arcs. Approximate $\alpha$ by reduced $h/q$ with $q\le X/Z$ and error at most $2Z/(qX)$ and at most $1/q^2$ by Dirichlet's theorem. Then $q>Z$. Split $d$ and the last prime $p$ into dyadic intervals of scales $U,V$ with $UV\asymp X$ and both $\gg X^a$. Each sum has bounded coefficients separately in $d,p$, with the additional condition $dp\in I$. Cauchy–Schwarz in $d$, expansion and summation over its resulting interval give a squared bound
$$
\ll UV\left(U+\sum_{1\le l\le 2V}\min(U,\|\alpha l\|^{-1})\right)
\ll UV\big(U+(1+V/q)(U+q\log q)\big).
$$
Here $\|\cdot\|$ denotes distance to the nearest integer. In each block of $\lfloor q/2\rfloor$ consecutive differences the residues are separated by at least $1/(2q)$, giving the second inequality. Summing over the boxes proves the claim. Parseval, using $\sum_l P_2(l)^2\ll X$, bounds the sum of squares of the minor arc contributions by $O(X^3L^6/Z)$. These contributions are $O(X/L^3)$ outside $O_D(X/L^D)$ targets by taking $B>D+13$.

On the arcs the replacement errors cost $o(X/L^3)$ for $T>3B+5$ since their total measure is $O(Z^3/X)$. Fourier inversion replaces the integral of $\widehat g_1(\beta)\widehat g_2(\beta)e(-n\beta)$ by $(g_1*g_2)(n)$ at cost $O(X/(ZL^2))$ per integral, using $|\widehat g_i(\beta)|\ll \min(X,1/|\beta|)/L$. The total multiplier is
$$
\sum_{q\le Z}\frac{\mu^2(q)c_q(n)}{\varphi(q)^2},
\qquad c_q(n)=\sum_{h\bmod q}^{*}e(-nh/q).
$$
For squarefree $q$, $|c_q(n)|\le(q,n)$ by the prime factors of the Ramanujan sum. Since $\sum_{n\le X}(q,n)\le X\tau(q)$, the mean absolute tail beyond $Z$ is $O(Z^{-1/2})$ by the divisor bound. Increasing $B$ again, the tail is $O(1/L)$ off $O_D(X/L^D)$ targets. Below $Z$ the absolute multiplier sum is at most $\sum_{q\le Z}1/\varphi(q)\ll\log(2Z)$, harmless for the Fourier truncation error. Multiplication of the full Euler factors gives $\mathfrak S(n)$ for even $n$. Finally $(g_1*g_2)(n)=(CJ+o(1))H/L^2$, proving (2).

## Scope of the switch

The signed upper sieve and (1) use different information. A pair counted by $N$ with three factors in $j$ contributes even though $\lambda(j)=-1$, the same sign as a prime. The new test credits that pair directly. One cannot apply a fixed-shift result to supply the missing uniform estimate. For example [Hughes, Theorem 12](https://arxiv.org/pdf/2612.15815#page=5) considers a fixed shift and a multiplier drawn from prescribed prime bands. Here the shift is the target itself and all factors of both summands exceed a fixed power of $X$ up to endpoint conventions. The bilinear argument above permits isolated exceptional targets.
~~~~~~

### File prior/Tests.md

~~~~~~markdown
# Finite checks for the signed sums

Save each block under the name shown and run with Python 3.10 or later with assertions enabled. The separate concentration calculation appears in [the mean estimate](ImprovedMean.md).

## Character and sieve identities

first.py

~~~python
"""Exact finite checks for First.md. No exceptional zero is assumed or tested."""

from fractions import Fraction
from itertools import product
from math import gcd, lcm, prod


def factors(n):
    return [p for p in range(2, n+1)
            if n % p == 0 and all(p % k for k in range(2, p))]


def phi(n):
    return sum(gcd(i, n) == 1 for i in range(n))


def mobius(n):
    f = factors(n)
    return 0 if any(n % (p*p) == 0 for p in f) else (-1)**len(f)


def ramanujan(q, v):
    t = q//gcd(q, v)
    return mobius(t) * phi(q)//phi(t)


def character(r, a):
    if gcd(r, a) > 1:
        return 0
    if r == 4:
        return 1 if a % 4 == 1 else -1
    if r == 8:
        return 1 if a % 8 in (1, 7) else -1
    if r in (12, 20):
        return character(4, a) * character(r//4, a)
    if r == 15:
        return character(3, a) * character(5, a)
    return 1 if pow(a, (r-1)//2, r) == 1 else -1


def gauss():
    checks = 0
    for r in (3, 4, 5, 7, 8, 12, 15, 20):
        for q in range(r, 121, r):
            residues = [(v, character(r, v)) for v in range(q) if gcd(q, v) == 1]
            c = [ramanujan(q, v) for v in range(q)]
            # Sum over reduced frequencies of squared Gauss magnitudes.
            energy = sum(a*b*c[(u-v) % q] for u, a in residues for v, b in residues)
            s = q//r
            allowed = gcd(r, s) == 1 and mobius(s) != 0
            assert energy == (phi(q)*r if allowed else 0)
            if allowed:
                terms = [(a, t) for a in range(1, s+1) if s % a == 0
                         for t in range(1, s//a+1) if s % (a*t) == 0]
                assert len(terms) == 3**len(factors(s))
                assert all(phi(q) <= a*t*phi(q//(a*t)) for a, t in terms)
            checks += 1
    return checks


def parity():
    count = 0
    for r in (3, 4, 5, 7, 8, 12, 15, 20):
        primes = [q for q in range(r+1, 60) if factors(q) == [q]]
        for p in primes:
            for length in (1, 2, 3):
                for qs in product(primes[:7], repeat=length):
                    m = prod(qs)
                    assert character(r, m) == prod(character(r, q) for q in qs)
                    h = character(r, m)*character(r, p)
                    if (p+m) % r == 0:
                        assert h == character(r, -1)
                    if (-1)**length == h:
                        assert any(character(r, q) == 1 for q in (p, *qs))
                    count += 1
    return count


def sieve_weights():
    checks = 0
    for ps in ((3, 5, 7, 11), (5, 11, 13, 17)):
        all_d = [prod(p**b for p, b in zip(ps, bs)) for bs in product((0, 1), repeat=len(ps))]
        f = {d: prod((Fraction(1, p-1) for p in ps if d % p == 0),
                     start=Fraction(1)) for d in all_d}
        g = {d: prod((Fraction(1, p-2) for p in ps if d % p == 0),
                     start=Fraction(1)) for d in all_d}
        for cutoff in (1, 6, 12, 27, 55, 125):
            ds = [d for d in all_d if d <= cutoff]
            J = sum(g[d] for d in ds)
            w = {d: mobius(d)*sum(g[k] for k in ds if k % d == 0)/(J*f[d]) for d in ds}
            assert w[1] == 1
            for s in all_d:
                b = sum(w[d]*w[e]*f[lcm(d, e)] for d, e in product(ds, repeat=2)
                        if lcm(d, e) % s == 0)
                assert abs(b) <= 1/J and (s != 1 or b == 1/J)
                checks += 1
    return checks


if __name__ == "__main__":
    print("Gauss energies", gauss())
    print("Character products", parity())
    print("Sieve coefficients", sieve_weights())
~~~

## Switched composite count

switched.py

~~~python
"""Integer and rational bounds for the composite-pair criterion."""

from fractions import Fraction as Q


def log_bounds(x):
    """Outward rounding of 2 atanh((x-1)/(x+1))."""
    a, b = x.numerator - x.denominator, x.numerator + x.denominator
    assert 0 <= a < b
    scale = 10**15
    low = scale*a//b
    high = -(-scale*a//b)
    left = right = 0
    for i in range(60):
        left += 2*low//(2*i+1)
        right += -(-2*high//(2*i+1))
        low = low*a*a//(b*b)
        high = -(-high*a*a//(b*b))
    right += -(-2*high*b*b//(121*(b*b-a*a)))
    return Q(left, scale), Q(right, scale)


def check():
    a, b, t = Q(19, 200), Q(7, 20), Q(3, 20)
    level = Q(499, 1000)
    h = level/a-1
    n = 8192
    dv, dr = (h-3)/n, (1-2*b-a)/n
    du, ds = (level/t-3)/n, (1-3*t)/n
    k = j = extra = triple = Q(0)
    for i in range(n):
        v = 2+i*dv
        k += log_bounds(v+dv-1)[1]*log_bounds((1+v)*(h-v)/h)[1]/v
        r = a+i*dr
        j += log_bounds((1-b-r)/b)[1]/(r*(1-r))
        u = 2+i*du
        extra += log_bounds(u+du-1)[1]/u
        s = t+i*ds
        triple += log_bounds((1-t-s-ds)/t)[0]/(3*(s+ds)*(1-s))
    v_lower = (log_bounds(h*(level-b)/b)[0]-k*dv)/(2*level)
    j_upper = j*dr
    c_upper = 2*(1+extra*du)/level
    mass = log_bounds((1-t)/t)[0]+triple*ds+Q(256, 24*6)*(1-4*t)**3
    margin = v_lower-(c_upper-Q(135, 100))*j_upper/2
    assert margin > Q(1, 2500)
    assert mass > Q(271, 100)
    print("Margin lower bound in millionths", margin*10**6//1)
    print("Composite mass lower bound in millionths", mass*10**6//1)


if __name__ == "__main__":
    check()
~~~

## Two additional signed margins

margins.py

~~~python
"""Rational enclosures for the two signed sieve inequalities."""
from fractions import Fraction as Q

Z = 10**12
N = 4096


def ceildiv(p, q):
    assert p >= 0 and q > 0
    return (p+q-1)//q


def log_upper(x):
    # Bound log x by expanding 2 atanh((x-1)/(x+1)).
    a, b = x.numerator-x.denominator, x.numerator+x.denominator
    assert 0 <= a < b
    z, accum = ceildiv(Z*a, b), 0
    for i in range(28):
        accum += ceildiv(2*z, 2*i+1)
        z = ceildiv(z*a*a, b*b)
    return Q(accum+ceildiv(2*z*b*b, 57*(b*b-a*a)), Z)


def log_lower(x):
    v = (x-1)/(x+1)
    assert 0 <= v < 1
    return sum(2*v**(2*i+1)/(2*i+1) for i in range(20))


def bound(a, b, theta, sigma, margin):
    s = theta/a
    r = s-1
    assert 4 < s < 6 and 1 < (theta-b)/a < 3 and b >= Q(1, 3)
    assert 1-2*b > a and r < 5
    dv, du = (r-3)/N, (1-2*b-a)/N
    K = J = 0
    for i in range(N):
        v = 2+i*dv
        K += log_upper(v+dv-1)/v*log_upper((1+v)*(r-v)/r)
        u = a+i*du
        J += log_upper((1-b-u)/b)/(u*(1-u))
    K *= dv
    J *= du
    V = (log_lower(r*(theta-b)/b)-K)/(2*theta)
    print("Level pair", theta, sigma, "lower margin in millionths",
          (V-J/(2*sigma))*10**6//1)
    assert V-J/(2*sigma) > margin


bound(Q(92,1000), Q(1,3), Q(4999,10000), Q(4999,10000), Q(183,1000))
bound(Q(85,1000), Q(387,1000), Q(499,1000), Q(499,1000), Q(3,1000))
~~~
~~~~~~

### File prior/TypicalSign.md

~~~~~~markdown
# The sign of the shifted prime sum for almost all even targets

For even $n\ge4$ set $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$, $z=(D+i)/D^2$ and

$$
C_n=\operatorname{Im}\left((2D-i)
\sum_{p\le n-2}z^{\Omega(n-p)-1}\right),
$$

where $p$ always denotes a prime and $\Omega$ counts prime factors with multiplicity. This is the sign test studied in the [criterion](Criterion.md). Write

$$
\mathfrak S(n)=2\prod_{p>2}\left(1-\frac1{(p-1)^2}\right)
\prod_{\substack{p>2\\p\mid n}}\frac{p-1}{p-2},
\qquad \lambda=\frac{\log 2}{16}.
$$

**Theorem.** Fix $A>0$. Except for $O_A(X/(\log X)^A)$ even integers $X/2<n\le X$, we have, with $L=\log\log X$,

$$
\frac{C_n(\log n)^2}{n\mathfrak S(n)}
=(2\lambda-1)e^\lambda+O_A\left(\frac{\log(2L)}{L}\right).
$$

In particular the sign is strictly negative off this exceptional set for sufficiently large $X$. All asymptotics here are as $X\to\infty$ and unmarked logarithms are natural. The constants are ineffective. This does not give a uniform sign or control the least possible Goldbach exception.

The main step is the following uniform estimate. For any fixed $H>0$, off $O_{A,H}(X/(\log X)^A)$ targets, simultaneously for every complex $|v|\le H$,

$$
F_n(v):=\frac{(\log n)^2}{n\mathfrak S(n)}
\sum_{p\le n-2}(v/L)^{\Omega(n-p)-1}
=e^v+O_{A,H}\left(\frac{\log(2L)}{L}\right). \tag{1}
$$

Use $0^0=1$. At $v=0$ this is the classical almost-all Goldbach asymptotic. The uniform disk controls the higher coefficients and the small imaginary part needed for the sign. The proof below treats these terms together.

## 1. Mean value and progressions

Put $u=v/L$, $f_u(m)=u^{\Omega(m)-1}$ for $m\ge2$ and $f_u(1)=0$. We work with $X$ large enough that $|u|<1/2$. For any fixed $B$, uniformly for $X/(\log X)^{B+1}\le x\le X$,

$$
\sum_{m\le x}f_u(m)=\frac{x}{\log X}\left(e^v+O_{B,H}(1/L)\right). \tag{2}
$$

Here are details of a short mean-value proof. Set $g(d)=u^{\Omega(d)}$, including $g(1)=1$. Then

$$
\sum_{m\le x}f_u(m)\log m
=\sum_{d\le x}g(d)\sum_{p^k\le x/d}u^{k-1}\log p.
$$

Indeed each prime power dividing $m$ contributes the same factor $u^{\Omega(m)-1}$. The inner sum at argument $y=x/d$ is $O(y)$ and equals $y+O(y/\log y)$ for $y\ge3$ by the prime number theorem. The terms with $k\ge2$ cost $O(\sqrt y\log y)$. By the prime harmonic sum estimate $\sum_{p\le x}1/p=\log\log x+O(1)$,

$$
\prod_{p\le x}(1-|u|/p)^{-1}\ll_H1,\qquad
\prod_{p\le x}(1-u/p)^{-1}=e^v+O_{B,H}(1/L).
$$

In either Euler expansion the absolute mass of terms $d>\sqrt x$ is $O_H(1/L)$. Multiply each such term by $2\log d/\log x$ and use the first product times
$2\sum_{p\le x}|u|\log p/((p-|u|)\log x)=O_H(1/L)$, by partial summation. Thus the log-weighted sum is $x(e^v+O_{B,H}(1/L))$. To remove the weight, discard $m\le x/(\log x)^3$ and replace $\log m$ by $\log x$ on the rest. The weighted absolute sum is $O_H(x)$ by the same proof at $|u|$. The relative scale of the replacement error is $O(L/\log X)$, proving (2).

We use [Siegel–Walfisz in the form recorded by Tao, Notes 2, Exercise 64](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/). In particular, prime counts up to $t$ in any two reduced classes modulo $q\le(\log t)^M$ differ by $O_{M,J}(t/(\log t)^J)$ for every fixed $M,J$.

For $q\le(\log X)^B$, the sums of $f_u(m)$ up to any $x\le X$ in two reduced classes differ by $O_{B,H,J}(X/(\log X)^J)$ for every $J$. To see this, set $Y=X^{1/L^2}$. The number of integers up to $X$ with largest prime factor at most $Y$ is at most

$$
X^\sigma\prod_{p\le Y}(1-p^{-\sigma})^{-1}
\le X\exp(-L^2+O(L)),\qquad \sigma=1-1/\log Y.
$$

This follows by summing $(X/m)^\sigma$ and using $p^{-\sigma}\le e/p$ in the logarithm of the product. Write each remaining $m$ uniquely as $dp$ with $p>Y$ its largest prime factor, allowing $p$ also to divide $d$. For fixed $d$ coprime to $q$, $p$ lies in an interval with lower endpoint at least $Y$ and upper endpoint $x/d$, and $f_u(dp)=g(d)$. Apply Siegel–Walfisz at the endpoints with arbitrarily large exponent. Since $\log Y\ge(\log X)^{1/2}$ and $\sum_{d\le X}1/d\ll\log X$, the assertion follows. For a fixed $d\mid q$, the same uniformity holds within the classes with $(m,q)=d$ after writing $m=dh$ and working modulo $q/d$. Use $f_u(dh)=g(d)f_u(h)$ for $h\ge2$ and absorb the at most one omitted term.

## 2. Fourier estimate simultaneous in the parameter

Write $e(t)=\exp(2\pi i t)$,

$$
P(\alpha)=\sum_{p\le X}(\log p)e(p\alpha),\qquad
W_j(\alpha)=\sum_{\substack{2\le m\le X\\\Omega(m)=j+1}}e(m\alpha).
$$

The coefficient of frequency $n$ in $P\sum_{j\ge0}u^jW_j$ is the desired prime sum with weight $\log p$. Take $M>A+20$. By [Tao, Notes 8, Proposition 18](https://terrytao.wordpress.com/2015/03/30/254a-notes-8-the-hardy-littlewood-circle-method-and-vinogradovs-theorem/), deleting prime powers of exponent at least two, we have $|P|\ll X/(\log X)^M$ outside arcs

$$
|\alpha-a/q|\le T/X,\qquad
q\le Q=(\log X)^B,\quad (a,q)=1,\quad T=(\log X)^{3B},
$$

for sufficiently large fixed $B>4M$. Distances are taken modulo one and these arcs are disjoint for large $X$. Write $E_j(n)$ for the frequency-$n$ coefficient of $PW_j$ restricted to the complement. Parseval gives

$$
\sum_{n\in\mathbb Z}\sum_j|E_j(n)|^2
\ll X^3/(\log X)^{2M}
$$

since $\sum_j\int_0^1|W_j|^2\le X$. By Cauchy–Schwarz, $\sup_{|u|\le1/2}|\sum_j u^jE_j(n)|^2\le(4/3)\sum_j|E_j(n)|^2$. Hence, off $O_A(X/(\log X)^A)$ targets, the complement costs $O(X/(\log X)^5)$ simultaneously.

On an arc write $\alpha=a/q+\beta$. Siegel–Walfisz and partial summation give

$$
P(a/q+\beta)=\frac{\mu(q)}{\phi(q)}
\int_0^X e(\beta t)\,dt+O_{J,B}(X/(\log X)^J)
$$

for arbitrary fixed $J$. Here $\mu$ is the Möbius function and $\phi$ Euler's totient. The sum of $e(ar/q)$ over reduced classes is $\mu(q)$. The factor $1+X|\beta|$ from partial summation is absorbed by increasing the exponent, and the initial segment up to $\sqrt X$ is harmless. Taking $J>6B+10$ and using $|\sum_j u^jW_j|\le X$ makes the integrated error $O(X/(\log X)^5)$.

For each $m$ the remaining integral is

$$
\int_{-T/X}^{T/X}e((m-n)\beta)\int_0^X e(\beta t)\,dt\,d\beta.
$$

Replacing it by $\mathbf 1_{m<n}$ costs $O(X\log X/T+1)$ summed absolutely over $1\le m\le X$. Indeed integration of the exponential first gives two sine integrals at distances $|n-m|$ and $|X-n+m|$ from the endpoints. Their errors are $O(\min(1,X/(T\,\mathrm{distance})))$ by integration by parts, using $O(1)$ at zero. Summing and paying at most $Q$ for the fractions gives $O(X/(\log X)^5)$. Consequently the main term is

$$
\sum_{q\le Q}\frac{\mu(q)}{\phi(q)}
\sum_{m<n}f_u(m)c_q(m-n),\qquad
c_q(t)=\sum_{a\bmod q,\,(a,q)=1}e(at/q). \tag{3}
$$

## 3. The local factors

For squarefree $q$ average $c_q(m-n)$ within the residues with fixed $(m,q)$. At a prime $\ell\mid q$, the average is $c_\ell(n)$ if $\ell\mid m$, and $-c_\ell(n)/(\ell-1)$ otherwise. Indeed the sum over all residues vanishes. Multiplication by $\mu(q)/\phi(q)$ and the Chinese remainder theorem give the averaged weight

$$
\frac{c_q(n)}{\phi(q)^2}
\prod_{\ell\mid(q,m)}(1-\ell)
=\frac{c_q(n)}{\phi(q)^2}
\sum_{d\mid(q,m)}\mu(d)d .
$$

Section 1 justifies the replacement in (3) with error $O(X/(\log X)^5)$, since the number of residues and the weights are bounded by fixed powers of $\log X$ and the saving is arbitrary. For $d\le Q$, (2) gives

$$
d\sum_{\substack{m<n\\d\mid m}} f_u(m)
=\frac{n}{\log X}u^{\Omega(d)}
\left(e^v+O_{B,H}(1/L)\right)+O(d),
$$

including the possible term $m=d$ in the last error. Write $a_q(n)=\mu(q)^2c_q(n)/\phi(q)^2$ and $\omega(q)$ for the number of distinct prime factors. The main sum becomes

$$
\frac{n}{\log X}e^v
\sum_{q\le Q}a_q(n)(1-u)^{\omega(q)}.
$$

The mean-value errors are $O_{B,H}(n\mathfrak S(n)/(L\log X))$. Indeed the $O(d)$ errors together cost at most a power of $\log X$, and

$$
\sum_{q\ge1}|a_q(n)|(1+|u|)^{\omega(q)}\ll_H \mathfrak S(n).
$$

To verify this, the factors at $\ell\nmid n$ are $1+(1+|u|)/(\ell-1)^2$, with bounded product. Those at $\ell\mid n$ differ from $1+1/(\ell-1)$ by a relative factor $1+|u|/\ell$. We have $\sum_{\ell\mid n}1/\ell=O(\log(2L))$ by splitting at $\log X$, using the prime harmonic sum below and $\omega(n)\le\log_2 X$ above. This also shows that replacing $(1-u)^{\omega(q)}$ by 1 costs $O_H(\mathfrak S(n)\log(2L)/L)$ in the sum, by expanding the positive Euler product with weights $(1+|u|)^{\omega(q)}-1$ via subtraction.

Finally $\sum_{q\ge1}a_q(n)=\mathfrak S(n)$ by multiplication of the local factors. For the discarded tail use $|c_q(n)|\le\sum_{d\mid(q,n)}d$ and the divisor count $\tau(q)$. Then

$$
\frac1X\sum_{n\le X}\sum_{q>Q}|a_q(n)|
\le\sum_{q>Q}\frac{\tau(q)}{\phi(q)^2}\ll Q^{-1/2}.
$$

For example $\tau(q)\ll_\epsilon q^\epsilon$ and $q/\phi(q)\le\tau(q)$. Thus the tail is at most $1/L$ off $O_A(X/(\log X)^A)$ targets. We obtain

$$
\sum_{p\le n-2}(\log p)f_u(n-p)
=\frac{n\mathfrak S(n)}{\log X}
\left(e^v+O_{A,H}\left(\frac{\log(2L)}{L}\right)\right).
$$

For $p>X/(\log X)^5$ replace $\log p$ by $\log n$ at relative cost $O(L/\log X)$ on the scale of this estimate, using the same formula at $|u|$ to bound the absolute sum. Smaller primes cost $O(X/(\log X)^4)$ even with either logarithm. This proves (1).

## 4. Taking the imaginary part

Take $H=2$ in (1). Write $B_n(v)=F_n(v)-e^v$ and $\eta=\log(2L)/L$. This analytic error is real on the real axis and has derivative $O_A(\eta)$ on $|v|\le1$ by Cauchy's estimate. Set $a=L/D=\lambda+O(1/L)$, so $Lz=a+ia/D$. Hence $\operatorname{Im} B_n(Lz)=O_A(\eta/D)$. This step avoids losing the factor $D$ in the projection. It follows that

$$
\operatorname{Im}((2D-i)F_n(Lz))
=e^a\big(2D\sin(a/D)-\cos(a/D)\big)+O_A(\eta)
=(2\lambda-1)e^\lambda+O_A(\eta).
$$

This proves the theorem. More generally, taking coefficients in (1) shows that for every fixed $j\ge0$ the count of $p$ with $\Omega(n-p)=j+1$ is asymptotic to $\mathfrak S(n)nL^j/(j!(\log n)^2)$ outside the indicated exceptional set. These estimates leave room for isolated sign failures.
~~~~~~
