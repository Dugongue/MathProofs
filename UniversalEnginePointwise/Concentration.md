# Exact certificates for concentration of prime factors

How much can a mean-square test extract from lower bounds for the population and upper bounds for the composite counts? There are two results here. A finite optimizer supplies rational witnesses for both sides of a linear program. Its continuous counterpart gives nearly matching bounds and examples for the estimates used in the Goldbach application.

For the latter, let $n$ be even, $L=\log n$, and $I\subset[n/4,3n/4]$ have length $H\ge n/L^A$ for fixed $A>0$. Count a prime $p\in I$ in $S(a)$ if all prime factors of $m=n-p$ are at least $n^a$. Let $R$ count those with $m$ prime and put $\rho_a=R/S(a)$. Write $\bar J(a)$ for the mean of

$$
J(m)=\sum_{r^e\parallel m}e\left(\frac{\log r}{\log m}\right)^2
$$

over these first summands. All products and sums indexed by $r$ below use primes.

**Consequences of the analytic inputs in Section 2.** For sufficiently large $n$,

| Cutoff exponent $a$ | Lower bound for $\bar J(a)$ | Upper bound for $\bar J(a)$ |
|---|---|---|
| $0.227$ | $0.406006$ | $0.612371+0.422658\rho_a$ |
| $1/4+o(1)$ | $0.387089$ | $0.606346+0.411816\rho_a$ |
| $0.273$ | $0.33333$ | $0.602435+0.398190\rho_a$ |

The inequalities are strict at the displayed rounding. Thus a mean of $0.602435$ would suffice in the last row. The first row concerns a different set of summands and its mean cannot simply be substituted into the last row. At the fourth root the old constants $0.387$ and $0.6064$ admit only small improvements from the stated inputs. Section 4 shows this by exhibiting the extremizers of a precisely specified relaxation. None of the lower bounds proves a prime pair.

## 1. The finite optimization problem

Give atom $i$ capacity $c_i\ge0$ and score $s_i$. Fix a positive mass $B\le\sum_i c_i$. The task is to maximize or minimize $\sum_i x_is_i/B$ subject to $0\le x_i\le c_i$ and $\sum_i x_i=B$. A mass **lower bound** gives the same sharp range of means under these assumptions. Scaling any larger population down to $B$ preserves its mean and all upper bounds.

For every price $h$,

$$
Bh+\sum_i c_i\min(0,s_i-h)
\le \sum_i x_i s_i
\le Bh+\sum_i c_i\max(0,s_i-h).
$$

This follows termwise after subtracting $h$ from the scores. Fill from the lowest scores for minimization or highest for maximization until the mass is exhausted. At the last score used, the corresponding inequality is an equality. The certificate consists of the allocation, that price and the mean. Verification checks feasibility and equality with the dual bound without sorting. Equal scores and partial fills cause no problem. With independent score intervals one uses the lower endpoint for the minimum and the upper endpoint for the maximum. For data tied together by other constraints this procedure gives an outer bound unless those constraints are also verified on the allocation.

The companion program concentration.py uses only the Python standard library. Run it with the flags **--test --json** to execute the tests and emit rational certificates for the three rows. From the directory containing the module, this example checks a toy problem with triple and semiprime cells.

~~~python
from fractions import Fraction
from concentration import interval_bounds, verify, analytic, verify_analytic

cells = [("triple", "1/2", "1/3", "3/8"),
         ("semiprime", 1, "1/2", "5/8")]
lo, hi = interval_bounds(cells, "3/4")
lower_atoms = [(name, c, low) for name, c, low, high in cells]
assert verify(lower_atoms, "3/4", lo)
assert (lo["mean"], hi["mean"]) == ("7/18", "5/8")

row = analytic("1/4")
assert verify_analytic("1/4", row)
assert row["intercept"] < Fraction("0.606346")
~~~

For point scores use solve(atoms, mass, maximize=False) with triples of name, capacity, score, then verify(atoms, mass, certificate, maximize=False) with the same direction. Rational inputs may be integers, fractions or strings. Binary floating-point inputs are rejected. The function report() returns JSON-safe rows, and sharp_bounds() returns rational enclosures of the continuous extrema at $1/4$. The tests include exhaustive small allocations, a tie, a zero capacity, infeasible inputs and altered certificates.

## 2. Arithmetic assumptions and transfer between cutoffs

The application uses the estimates in *A stronger concentration estimate for the prime summands*, Sections 2–3, including its pre-subtraction estimate and switched volume bound. These are analytic inputs to the optimizer. The program verifies the deductions from their constants. It does not check their number-theoretic proofs. In particular the large-residue dispersion estimates used there are [Lichtman, Propositions 3.1 and 5.2](https://arxiv.org/pdf/2309.08522#page=9). Their application to the sieve weights is a separate step in that earlier argument.

Normalize all masses by

$$
M=\frac{2H}{L^2}\prod_{r>2}(1-(r-1)^{-2})
\prod_{r\mid n,\ r>2}\frac{r-1}{r-2}.
$$

Let $a_0=1/4$, $B_0=0.764138$, $c=2-7/32-1/3$ and $b=(c-1/2)/4$. Work on $0.223\le a\le0.273$. We use the following asymptotic constraints.

**Population.** In the limit inferior $S(a)/M\ge B(a)$, where

$$
B(a)=B_0+\int_a^{a_0} D(t)\,dt,\qquad
D(t)=\begin{cases}
2/(t(c-5t)),&0.223\le t<b,\\
2/(t(1/2-t)),& b\le t\le0.273 .
\end{cases}
$$

To justify this transfer, the earlier proof starts below these cutoffs and subtracts upper costs for each successive interval of the least prime exponent. Its lower estimate **after these subtractions** at $a_0$ exceeds $B_0$. Stopping the same proof earlier restores the unused costs. Continuing farther subtracts more. The active last branch of the improved level starts at $(1-7/64-1/3)/(5/2)<0.223$, and the remaining level on this branch is $c-5t$. The ordinary level takes over at $b$. The quoted cost formulas use $F(s)=2e^\gamma/s$ since $1<s\le3$ throughout these branches. Knowledge of $S(a_0)$ alone would not justify restoring the costs. The integral for $a\ge b$ gives $B_0+4\log((1/2-a)/a)$. For $a<b$ one adds $2c^{-1}\log(b(c-5a)/(a(c-5b)))$ to $B(b)$.

**Product caps.** Put $K=3.75835$. The limiting log shares of the $k$ prime factors are $t_i\ge a$ with sum one. The limits of the normalized product counts on regular regions are bounded above by the measure

$$
\frac{K}{k!}\frac{dt_1\cdots dt_{k-1}}{t_1\cdots t_k}
$$

for $k=3,4$. For semiprimes use the smaller share $t\in[a,1/2]$ and the density $K/[t(1-t)]$ through $1/3$, then $4/[t(1-t)]$ above $1/3$. The factor $K$ applies when some specified factor is at most a third in exponent, so it applies after partitioning triples and quadruples according to their first such factor. The multiplier four uses the ordinary switched bound for the remaining semiprimes. The factorial accounts for ordering, and repeated factors contribute $o(M)$ by summing $n/r^2$ over $r\ge n^a$. There are at most four factors since $5a>1$. The change from $\log n$ to $\log m$ costs $O(1/L)$ per share. Continuous weights follow by upper sums. For $a=1/4+o(1)$ the inputs follow by first bracketing with fixed cutoffs and then passing to the limit. The possible four-factor simplex shrinks to zero volume.

## 3. Continuous certificates

The same two price inequalities as in Section 1 apply to measures by integration. Write

$$
g(t)=t^2+(1-t)^2,\qquad
T=\frac13\int_a^{1-2a}\frac{\log((1-t-a)/a)}{t(1-t)}\,dt,\qquad
W=(1-2a)\log\frac{1-2a}{a}-(1-3a).
$$

The triple cap has mass $KT$ and integral of $1-J$ equal to $KW$. For the first identity integrate two shares with a fixed sum. For the second expand $1-J=2\sum_{i<j}t_it_j$ and cancel two factors in the denominator. This leaves $\int_a^{1-2a}(1-2a-t)\,dt/t$. The four-factor mass is at most $KQ$, where

$$
Q=\frac{\max(0,1-4a)^3}{144a^3(1-3a)}.
$$

Indeed the product of the four shares is minimized at a vertex by concavity of the logarithm. Multiply its reciprocal by the simplex volume and divide by $4!$.

**Lower price.** Choose any $1/3\le w\le1/2$ and put $h=g(w)$. All triples have $J<1/2$ since $(1-2a)^2+2a^2<1/2$ in this range of $a$. Quadruples have $J\ge1/4$. The semiprime deficit below $h$ comes from $[w,1/2]$. The total deficit is bounded by

$$
E_-=K\big(W-(1-h)T+(h-1/4)Q\big)
+4\left(1-2w-2w(1-w)\log\frac{1-w}{w}\right).
$$

Consequently

$$
\bar J(a)\ge h-E_-/B(a)+(1-h)\rho_a-o(1).
$$

The constant term may also be raised to $1/4$, or $1/3$ when $a\ge1/4$, by the corresponding individual lower bound for the composite scores. These replacements retain the smaller prime coefficient $1-h$.

**Upper price.** Choose any $a\le v\le1/3$. Only primes and semiprimes with $t\le v$ exceed $g(v)$ up to endpoint errors. Thus

$$
\bar J(a)\le g(v)+
\frac{K}{B(a)}\left(2v(1-v)\log\frac{v(1-a)}{a(1-v)}-2(v-a)\right)
+(1-g(v))\rho_a+o(1).
$$

The optimizer locates prices by bisection on accumulated capacity. Even an imperfect choice leaves both inequalities valid. The checker recomputes the bounds from the supplied prices, independently of that search.

## 4. Sharpness and simultaneous zero-prime examples

Consider the continuous problem consisting of the population floors and product caps of Section 2, with no further constraints. Require $R=0$. At $a_0$ the minimum fills the entire triple cap and fills semiprimes on $[w,1/2]$. The maximum fills only semiprimes on $[a_0,v]$. The equations

$$
KT+4\log((1-w)/w)=B_0,\qquad K\log(3v/(1-v))=B_0
$$

have unique solutions in $(1/3,1/2)$ and $(1/4,1/3)$ respectively. Indeed $KT<B_0$, $4\log2>B_0$ and $K\log(3/2)>B_0$. Both allocations have exactly mass $B_0$ and make the corresponding price inequality an equality. Integrating the scores gives

$$
J_{\min}=1-\frac{KW+8(1/2-w)}{B_0},\qquad
J_{\max}=1-\frac{2K(v-1/4)}{B_0}.
$$

The code encloses them in $(0.3870890604,0.3870890606)$ and $(0.6063459578,0.6063459580)$.

These allocations extend to one measure each on the full range of cutoffs. For $t\in[1/4,0.273]$ the maximum loses at most $K/[t(1-t)]$ per unit increase of the cutoff. The minimum loses only triples since $w>1/3$. Integrating the two remaining shares with both at least $t$ gives triple cap density in the least share

$$
C_3(t)=\frac{K\log((1-2t)/t)}{t(1-t)}.
$$

Both densities are less than $D(t)$ there since the logarithm is at most $\log2$, $K/(t(1-t))<21$ and $D(t)\ge32$. Therefore both examples meet every higher floor.

Below $1/4$, add semiprimes and triples on each least-share slice $t$ in the common fraction $D(t)/(C_3(t)+K/[t(1-t)])$ of their caps. This fraction is at most one. Indeed $c-5t\ge1/2-t$ up to $b$, and

$$
2(1-t)/(1/2-t)\le6<K(1+\log 2)
$$

for $t\le1/4$. The added masses give exactly the lower floors for $a<1/4$ without changing anything at or above the fourth root. Both examples even respect the upper cost $D(t)$ on the least-share marginal.

These measures have no prime atom. They are examples for the stated inequalities and need not arise from integers or primes. A stronger conclusion about actual prime pairs requires additional arithmetic information, for instance a restriction preventing saturation on the semiprime interval of the maximizing example.

## 5. Rational enclosures

Logarithms at $x\ge1$ use the positive odd-power series for twice the inverse hyperbolic tangent at $(x-1)/(x+1)$, with a geometric bound for the tail. For $T$ put $d=1-3a$, $r=d/(1-2a)$, $s=d/(1-a)$ and substitute $t=a+dx$. The numerator and reciprocal denominator become

$$
\sum_{j\ge1}\frac{r^j(1-x^j)}j,\qquad
\sum_{i\ge0}\left(\frac{r^i(1-x)^i}{1-2a}+\frac{s^i x^i}{1-a}\right).
$$

All terms are nonnegative. Integrate the truncations exactly using $\int_0^1 x^j(1-x)^i\,dx=1/((i+j+1)\binom{i+j}{j})$. The two tails after index $N$ are at most $r^{N+1}/((N+1)(1-r))$ and $r^{N+1}/a+s^{N+1}/(2a)$. Multiply each by a bound for the other full factor, respectively $1/(a(1-a))$ and $r/(1-r)$, and restore the factor $d/3$. The verifier rounds the lower and upper endpoints outward. The separate extremum calculation brackets each exact root by moving an endpoint only when the corresponding inequality follows from both error bounds.
