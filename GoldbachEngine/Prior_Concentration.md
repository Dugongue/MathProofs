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

eventually. We use the terminal estimates and comparison functions of the [hybrid upper sieve, Sections 1–5](Prior_Hybrid.md), reversing which depths of the recursion require upper bounds. We detail the changes because the initial cutoff and the stopped regions are different.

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

* At a stop the upper bound is the integral of $2/(b-s)$, plus $o(1)$. Indeed the [quadratic sieve calculation](Prior_Pointwise.md) with divisor $P$ and support $n^{(b-s)/2}$ applies below $n^{t_k}$. Its main term per prefix is $(1+o(1))2M/((b-s)P)$ since all factors of $P$ exceed $n^h$ up to equality. The [Bombieri–Vinogradov estimate](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) to $n^b$ absorbs fixed divisor powers by Cauchy–Schwarz as in that calculation. The prime reciprocal sums give $d\mu_k$.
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

We use symmetric restrictions, so distinct factors count once. Repeated factors cost $O(\sum_{r\ge n^a} n/r^2)=o(M)$. This is the [bilinear sieve estimate and volume argument](Prior_Bilinear.md) with the cutoff increased from $1/6$. To impose the region, first cover it externally in fixed small coordinate boxes. In each box split off the last prime and use the product of the other restricted sequences as the second sequence in the rectangle proof. The bounded multiplicity and the Siegel–Walfisz condition on the prime variable are unchanged. The volume estimate there applies by fixing the first $k-1$ primes, enlarging the last exponent by $O(1/L)$ for the endpoint shift. Shrinking the outer cover gives (2). Bounded continuous weights follow by upper sums. These comparisons also hold for cutoffs tending to a positive limit here by first lowering the fixed cutoff by an arbitrarily small amount.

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
