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
