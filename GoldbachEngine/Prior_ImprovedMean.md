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

The bounds improve the constants in [the initial concentration test](Prior_Concentration.md). They allow $R=0$. A lower bound $\bar J(a)\ge0.607$ at one such cutoff and interval would suffice for a prime pair.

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

First use [Section 1 of the initial lower sieve](Prior_Concentration.md) with $Z=z$, keeping $c=0.546$, $q=0.597$, $b=0.49975$ in its notation. The proof needs $3Z\le q$ and $2Z<c$, both still true. With the new cutoff $4<c/Z<5$. The differential equation $(sf(s))'=F(s-1)$ and $F(v)\ge2e^\gamma/v$ give the lower estimate $f(s)\ge2e^\gamma\log(s-1)/s$ also above four. Thus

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

For the factorability detail use the upper Buchstab recursion of [the hybrid sieve, Sections 2–4](Prior_Hybrid.md), now with exponent $d_0$ for the remaining factors and with **no** extra stopping test. As there, retain the alternating prefix of decreasing prime exponents $w_i\ge h$, discarding negative calls when $\sum_{j<i}w_j+3w_i\ge d_0$ at odd depth. At each retained index,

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

In the volume bound of [Section 2 of the concentration proof](Prior_Concentration.md), replace the multiplier four by $K=3.75835$ whenever at least one specified prime of the product has exponent bounded below by a fixed positive constant and at most $1/3$. This applies to all triples by choosing a smallest prime, and to the unbalanced semiprimes used below.

To prove this, put the ordered factors in fixed exponent boxes and separate the selected prime from the product of the others. Further split the two variables dyadically. On an interval $[x,2x]$ containing the products, $x\asymp n$, the smaller chosen prime sequence satisfies (2.2) of Lichtman by the prime Siegel–Walfisz theorem at the interval endpoints. It is supported above $x^{1/(\log\log x)^3}$ and has size parameter between $x^\epsilon$ and $x^{1/3+\epsilon}$. The other sequence is bounded by a fixed factorial. Thus [Lichtman, Proposition 3.1](https://arxiv.org/pdf/2309.08522#page=9) applies directly to the product sequence for the reduced class $n$ with triply well-factorable modulus weights up to $n^{0.5973}$. Indeed take $\epsilon$ so small that

$$
\min\left\{\frac{5-4\theta}{8-6\theta},
\frac{5-(1+\epsilon)\theta}{8}\right\}-50\epsilon>0.5973 .
$$

The product interval $n-I$ is allowed in that proposition. Boxes can be cut at $1/3$ in the chosen variable. For ordered triples one can partition according to the first index with exponent at most $1/3$, which always exists since the product is below $n$.

Sieve $n-m$ on this sequence by [the hybrid upper recursion](Prior_Hybrid.md), taking its auxiliary divisor equal to one and using its cutoff $0.174$ and all its original parameters. Its expanded terms use exactly the triply well-factorable estimate just checked. For its stopped terms use [the general Bombieri–Vinogradov theorem, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) at level $n^{0.49975}$ as in [the bilinear argument](Prior_Bilinear.md). Fixed divisor weights on absolute errors cost only log powers by Cauchy–Schwarz, since the population is bounded and its trivial progression error at modulus $q$ is $O(n\tau(q)/q)$. In both estimates remove the coprimality restriction from the population mean as follows. If all factors are at least $n^\sigma$ for fixed $\sigma>0$, a shared prime $r\mid q$ costs at most $O(n/r)$ products. Even with fixed divisor powers the sum of $1/\varphi(q)$ times those powers over multiples of $r$ is $O(L^{O(1)}/r)$ by the Euler product. Hence the total correction is $O(n^{1-\sigma}L^{O(1)})$. The dyadic sums incur only log losses. These estimates allow the same sieve densities, terminal estimates and stopped integrals as in the hybrid calculation, with initial population now equal to the number of products. Primes $n-m\in I$ exceed the sifting cutoff. This gives the upper multiplier $K\mathfrak S(n)/L$ on that population plus $o(M)$.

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

The first loop uses the stopped-prefix bin recurrence of [the initial concentration proof, Section 4](Prior_Concentration.md). The remaining bounds use the first fifteen terms for twice the inverse hyperbolic tangent at $(x-1)/(x+1)$ and a geometric tail to enclose $\log x$. For $T(a)$ the logarithmic numerator decreases, and the denominator is concave with maximum at $1/2$ when that point lies in the cell. Integer divisions round outward.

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
