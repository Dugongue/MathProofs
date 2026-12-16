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
* We also use [Bombieri–Vinogradov](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) up to any fixed power below $1/2$, in the form with absolute errors and divisor weights proved from it in the [elementary pointwise bound](Prior_Pointwise.md). We refer there also for the elementary quadratic sieve calculation and the estimates for large complementary divisors.

The parameters for the two estimates are

$$
a=0.546,\qquad q=0.597,\qquad b=0.49975,\qquad Z=0.174 .
$$

Here $a$ controls the ordinary linear sieve recursion, $q$ is a sufficient threshold for the three-factor splitting, $b$ is the level exponent for Bombieri–Vinogradov, and $x^Z$ is the initial sifting limit.

## 2. Reduction and recursion

Fix $j$ and take a small constant $h>0$ to be sent to zero after $x\to\infty$. Let $0<\delta<h^2$ be fixed. Write $n-p=dr$, where $r$ is the largest prime factor. By the [large divisor estimate](Prior_Pointwise.md), the cases $p\mid n$, $n-p<\sqrt n$ or $d>x^\delta$ cost $o_j(B_n\ell^j)$ for fixed $\delta$. The remaining $d$ satisfy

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

For fixed $h,\delta,j$, the sum over $d$ is asymptotic to $\ell^j/j!$. The upper bound follows from the ordered expansion in [Pointwise.md](Prior_Pointwise.md). For the lower bound take distinct primes at most $x^{\delta/j}$ coprime to $n$, whose reciprocal sum is $\ell+o(\ell)$ by Mertens' theorem, since the primes dividing $n$ have reciprocal sum $O(\log(2\ell))$ by splitting at $\log n$. Repetitions have lower order.

**Stopped even prefixes.** Their contribution is bounded above, after division by $M$, by the integral over that region of

$$
\frac{2}{b-s}\,d\mu_k+o(1)
$$

where the error is meant after integration. To see this, use the quadratic sieve of [Pointwise.md](Prior_Pointwise.md) with $dP$ in place of $d$ and support up to $x^{(b-s)/2}$. This support lies below $x^{t_k}$ because $s+2t_k>q>b$. Thus the square majorizes even the sifted set at the stopping point. The uniform reciprocal main term computed there is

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

For fixed $j\ge1$ the binomial expansion gives $w_j=(2j-1+O_j(D_n^{-2}))D_n^{-j}$. Uniformly $|w_j|\le(2j+1)(2/D_n)^j$ by telescoping $(1+i/D_n)^j-1$. The coarse level estimate (3) in [Pointwise.md](Prior_Pointwise.md) after discarding $O(L+\sqrt n)$ terms is $A_j\ll B_n(j+1)^2(\ell+O(1))^j$. Thus the discarded terms have total weight $o(B_n)$ and the remaining normalized absolute tail is bounded by the tail of a convergent series $O((j+1)^3 4^{-j})$, since $\ell/D_n\to\lambda$. Applying the fixed-level bounds and summing gives

$$
3.75835\sum_{j\ge1}(2j-1)\frac{\lambda^j}{j!}
=3.75835\bigl(1-(1-2\lambda)e^\lambda\bigr).
$$

For the decimal upper estimate one may use $\lambda<0.693148/16$ and the first five terms of the exponential series as a lower bound for $e^\lambda$ at that upper endpoint, since $1-(1-2v)e^v$ is increasing for $v\ge0$. The logarithm bound follows by summing $2\sum_{i\ge0}3^{-2i-1}/(2i+1)$ through $i=6$ and bounding the remainder by a geometric series. This completes the phase bound.
