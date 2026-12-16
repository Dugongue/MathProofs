# Exact signed counts and the intersection of two switching bounds

The file [signed.py](Source.md) uses only Python's standard library. It has three distinct uses.

* **Finite replay** computes integer counts and verifies a lower bound for one specified target.
* **Conditional analysis** optimizes two affine lower bounds over a rational box and produces a matching worst case. The supplied premises are the user's hypotheses.
* **Exceptional sets** combines two lower bounds over a common finite scope. A count of possible exceptions gives no location unless that count is zero.

The finite sieve below uses explicit roughness indicators, counts marked factors with multiplicity and includes repeated prime factors in its switching set. All constants are exact. No asymptotic error term or unspecified threshold enters replay. This is a finite calculation, with no claim of a faster Goldbach search or an all-target proof.

## 1. Finite replay

Use an even integer $n$ and a closed integer interval $I=[l,h]$ with $2\le l\le n/2\le h<n$. Every sum below ranges over $j+m=n$ with both entries in $I$. Write $R$ for the number of ordered prime pairs. A value is $v$-rough if its least prime factor is at least $v$. Let $\lambda(m)=(-1)^{\Omega(m)}$ where $\Omega$ counts factors with multiplicity. Choose integer thresholds
$$
2\le y\le z<l,\qquad (z+1)^3>h,\qquad 2\le t,u\le l
$$
and a finite set $K$ of integers at least 2.

For $y$-rough $m$ let $k(m)$ be the number of prime factors at most $z$, with multiplicity. Put
$$
C=\sum_{j\ \mathrm{prime},\ m\ y\text{-rough}}(2-k(m)),\qquad
A=\sum_{j\ \mathrm{prime},\ m\ y\text{-rough}}\lambda(m)(2-k(m)).
$$
Switch to the set $W$ of pairs with $m$ a $y$-rough product of three primes and $k(m)=1$, allowing arbitrary $j$. Let $U$ count the pairs in $W$ with $j$ prime. Then
$$
R\ge (C-A)/4-U/2. \tag{1}
$$
Indeed $(C-A)/4$ retains only odd factor counts with weight $1-k(m)/2$. A prime contributes one. An odd-count composite has at most two factors above $z$ by the size restriction. Its weight is nonpositive unless $k(m)=1$, in which case there are exactly three factors and it contributes $1/2$ to be subtracted. This proves (1) without a squarefree approximation.

For each pair in $W$ set $e=\mathbf1_{j\ t\text{-rough}}$, $d=\mathbf1_{j\ u\text{-rough}}$ and consider two indicators
$$
s=e(1-\lambda(j))/2,\qquad v=d(1-\mathbf1_{\Omega(j)\in K}).
$$
Both are one on primes. Their totals are
$$
S=(E-B)/2,\qquad V=D-N,\qquad
(E,B,D,N)=\sum_W(e,e\lambda(j),d,d\mathbf1_{\Omega(j)\in K}).
$$
The signed and switched lower bounds use $U\le S$ and $U\le V$, respectively. For their joint use retain one additional count
$$
\Delta=\sum_W|s-v|.
$$
Every discrepancy is a composite first summand. Since $2sv=s+v-|s-v|$, we obtain
$$
U\le(S+V-\Delta)/2,\qquad
\boxed{R\ge (C-A-S-V+\Delta)/4.} \tag{2}
$$
The gain over the stronger individual row is $(\Delta-|S-V|)/4$. It is positive exactly when both directions of disagreement occur. A certified lower bound for $\Delta$ also works in (2). The common set $W$ and common target are essential. A difference between totals from unrelated weights cannot be used as a pointwise discrepancy count.

### A strict crossover

Run the following in the module directory.

~~~python
from signed import Case, scan, verify

case = Case(1328, 605, 723, 3, 9, 3, 3, (3,))
report = scan(case)
print(report.bound("signed"), report.bound("switched"), report.bound())
print(verify(case, report))
~~~

The moment vector $(C,A,E,B,D,N,\Delta)$ is $(13,7,4,-2,4,1,2)$. The two individual lower bounds are both zero. The joined lower bound is $1/2$. Ordered pairs away from the diagonal come in twos, and $664$ is composite, so the certified lower bound rounds to 2. An independent primality check gives exactly 2.

Use the case expected by the verifier as the first argument to the replay function. It recomputes the moments and rejects a wrong interval, target, plan or vector. The return value is a nonnegative integer lower bound, possibly zero. Calling the arithmetic method on an unauthenticated report alone verifies nothing.

## 2. Conditional combinations and a sharp obstruction

Suppose the same quantity $R$ has two lower bounds $f(x),g(x)$ affine in a common vector $x$ of rationally bounded uncertainties. The box is closed and nonempty. The function named **dual** computes
$$
\max_{0\le w\le1}\min_x [wf(x)+(1-w)g(x)]
=\min_x\max(f(x),g(x)). \tag{3}
$$
The output contains the mixing weight, exact margin and a vector attaining the right side. A positive margin certifies positivity given the premises. A nonpositive margin proves that these two affine bounds over the full box alone cannot force positivity. A box point need not correspond to arithmetic data.

For fixed $w$, minimization chooses the lower or upper endpoint of each coordinate according to the sign of its mixed coefficient. The resulting concave piecewise linear function has a maximum at 0, 1 or a zero of a nonconstant mixed coefficient. At a maximizing weight the minimizing face admits a choice with $f-g=0$ if the weight is interior, $f-g\le0$ at 0, or $f-g\ge0$ at 1. Indeed the smallest and largest slopes on this face are the right and left derivatives wherever these exist, by the finite minimum over corners. The code chooses the two extreme slopes by resolving coefficient ties, then interpolates if needed. This gives a matching witness for (3) and proves equality directly.

~~~python
from signed import Affine, Symbol, dual

x = Symbol(case, "common discrepancy")
f = Affine(case, 1, ((x, 1),))
g = Affine(case, 1, ((x, -1),))
print(dual(f, g, {x: (-2, 2)}))
~~~

Both separate minima are $-1$, while $w=1/2$ certifies 1 with matching witness $x=0$. These are illustrative assumptions. The function **affine_bound** generates the actual finite sieve rows above. For those rows bounds on moments must be supplied separately, or obtained from an authenticated report.

A symbol contains both its name and its full case. Reusing a name for a different weight plan gives a distinct coordinate. Rows from different plans can bound the same $R$ if the target and interval agree, but the box must then cover all required coordinates. Rows with different targets or intervals are rejected, as are misplaced symbols and missing or extra bounds. Such checks protect the algebra. They cannot authenticate an asserted analytic estimate or an asserted identification of two errors.

## 3. Combining exceptional counts

On a common finite set of targets let $L_i(n)\le R(n)$ be two rows and $b>0$ a rational scale. Define $x_n=1-L_1(n)/b$, $y_n=1-L_2(n)/b$. At a failure $R(n)=0$, both losses are at least one. Thus
$$
\#\{n:R(n)=0\}
\le\left\lfloor\min_{0\le w\le1}
\sum_n\big(w x_n+(1-w)y_n\big)_+^2\right\rfloor . \tag{4}
$$
Here $a_+=\max(a,0)$. No independence is needed. Each term changes its active status only where the linear expression vanishes. On the resulting intervals the energy is quadratic, so testing breakpoints and the stationary point clipped to each interval is exact.

~~~python
from signed import coverage

cases = [Case(1166, 491, 675, 3, 10, 3, 3),
         Case(1298, 583, 715, 3, 10, 3, 3)]
left = [(c, scan(c), "signed") for c in cases]
right = [(c, scan(c), "switched") for c in reversed(cases)]
result = coverage(left, right)
print(result.weight, result.energy, result.at_most)
~~~

The two lower-bound vectors in target order are $(-1/2,2)$ and $(1,0)$. At scale 1 either individual energy allows an exception. The joint energy is $9/25$ at $w=8/25$, which excludes every failure on this two-target scope. Each row is replayed. Within one channel the plan and mode must be constant. Joining uses the target and interval, rejects duplicates or unequal scopes and allows a permutation. The **covers** method refuses a pointwise conclusion outside the scope or with a positive remaining budget.

If only joint moments on a common controlled subset are available, **gram_budget** uses the untruncated square. For moments $a=\sum x_n^2$, $d=\sum x_n y_n$, $c=\sum y_n^2$, the quadratic is $aw^2+2dw(1-w)+c(1-w)^2$. Its minimizer is $(c-d)/(a-2d+c)$ clipped to $[0,1]$ when the denominator is positive. Otherwise positive semidefiniteness forces a constant quadratic. Add the number of uncontrolled targets after flooring and cap at the total size. If two estimates each omit unknown targets, the sum of their omitted counts is a safe upper bound on the size of the union. The input moments must describe the same controlled subset. Separate marginal moments do not determine the cross term. This arithmetic function returns only a conditional count and accepts no target query.

Run **python signed.py** to reproduce 8,880 window checks against independent primality counts, 625 rational box checks against corner evaluations and matching witnesses, both finite crossovers and malformed-input tests. The checks also run with Python optimization enabled.
