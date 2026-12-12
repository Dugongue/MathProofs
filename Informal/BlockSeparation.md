# Equal prime supports force separation of two blocks

Fix $k>l\ge3$ and $C>1$. Put $P_k(u)=u(u+1)\cdots(u+k-1)$, and let $S(a)$ be the set of prime divisors of $a$.

**Theorem.** Assume the rational-point truncated height inequality of Vojta on $\mathbb P^1\times\mathbb P^1$ with a grid of vertical and horizontal fibres as boundary. There are only finitely many positive integers $u,v$ with

$$
u+k\le v\le Cu,\qquad S(P_k(u))=S(P_l(v)).
$$

In fact, under the same assumption, there is a $\delta>0$ depending only on the two lengths such that all but finitely many disjoint solutions with $u+k\le v$ satisfy $v>u^{1+\delta}$.

The first assertion conditionally settles the unequal-length case of the bounded-ratio variant of [Erdős problem 931](https://www.erdosproblems.com/931). When $k=l\ge3$ the same method proves $v>(1+\eta)u$ for some $\eta>0$ outside a finite set. We leave the general finiteness question open. The proof of separation on each fixed algebraic curve is unconditional. Only the passage to finitely many curves uses the [announced Vojta inequality](https://github.com/openai/math/blob/main/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/README.md).

## 1. Why the pairs lie on finitely many curves

Take the vertical fibres over $\infty,0,-1,\ldots,1-k$ and the analogous $l+1$ horizontal fibres. This is a simple normal crossings divisor $D$, and the log canonical class has bidegree $(k-1,l-1)$. For positive integers $u,v$ write $X=\log u$, $Y=\log v$. With heights normalized by natural logarithms, the external inequality gives, outside a proper closed subset,

$$
(k-1)X+(l-1)Y\le
\sum_{p\mid P_k(u)P_l(v)}\log p+\tfrac14(X+Y)+O(1).
$$

A prime is counted once, even if the reduction lies on two components. For equal supports the sum is at most $\min(kX,lY)+O(1)$, hence at most $(kX+lY)/2+O(1)$. Both coefficients left after subtraction are positive. Thus $X+Y$ is bounded outside the exceptional set.

## 2. The boundary of a curve carrying infinitely many pairs

Fix an irreducible curve containing infinitely many of our disjoint pairs. We may take it geometrically irreducible over $\mathbb Q$, since distinct conjugate components intersect only finitely often. On its smooth projective model let $f=-u$ and $g=-v$ be the coordinate functions. Set $A=\{0,\ldots,k-1\}$ and $B=\{0,\ldots,l-1\}$. Both functions are nonconstant. If one were constant, the other block would have fixed prime support, and its first two numbers would yield only finitely many possibilities by the $S$-unit equation.

Mark the following geometric points on the model.

* All poles of either function.
* All remaining points at which exactly one of $f\in A$ and $g\in B$ holds.

The rational points under consideration, after discarding finitely many, are integral outside a fixed finite set of primes with respect to this marked divisor. To see this, pass to a number field where the marks are rational. Extend the curve, maps to the two projective lines and marked points over the integers away from finitely many primes. At poles the reductions are impossible by integrality of both coordinates. At each remaining mark the exceptional coordinate value belongs to its grid and the other value stays outside its grid modulo every prime of good reduction after excluding finitely many more primes. Reduction at that mark would contradict equality of prime supports. The finitely many singular points of the original curve can be set aside throughout.

By Siegel's integral point theorem the curve has genus zero and at most two marks. There is at least one pole, and rational points give a parametrization over $\mathbb Q$. If there are two distinct poles in total, they must be conjugate. Indeed, for two rational poles a parameter $t$ with divisor their difference has both $t$ and $1/t$ regular on the normalization of the affine curve. Each satisfies a monic equation over $\mathbb Q[f,g]$. At integral coordinate pairs the rational values of both have bounded denominators, by clearing the fixed coefficient denominators in the monic equations. This gives only finitely many values of $t$.

Thus the pole divisors of $f,g$ have the same support, either a single rational point or two conjugate points. In the latter case the orders of each individual function are equal at its two poles. Along any unbounded sequence the heights satisfy

$$
\log v=\frac{\deg g}{\deg f}\log u+O(1).
$$

Indeed, as a rational parameter approaches either real pole, the two logarithms of absolute values are their pole orders times the logarithm of inverse local distance, up to bounded terms. Away from poles both functions are bounded. We show that **equal degrees are impossible for unequal lengths**. For equal lengths we exclude a limit ratio of one. This also handles sequences of unbounded ratios growing more slowly than any fixed power of $u$.

## 3. Two elementary trace facts

Suppose both degrees are $d$. Their pole divisors agree. Average $g$ or $g^2$ over each fibre $f=x$, with multiplicities over the complex numbers, dividing by $d$. These averages are polynomials in $x$ of degrees at most one and two respectively. They are rational functions by the field trace and have no finite poles since $g$ has none above finite values of $f$. At infinity $g/f$ has a finite nonzero limit at every pole. The coefficients of $x$ and $x^2$, respectively, are the averages of those limits and of their squares, weighted by the pole orders divided by $d$. This follows by counting the local inverse branches at each pole. The same statements hold with the roles exchanged, with reciprocal limits.

## 4. One pole

Put the pole at infinity so that $f,g$ are polynomials. The limit $\lambda$ of $g/f$ there is rational and at least one, since $v\ge u+k$ along an unbounded sequence. Call a level $i\in A$ clean if every point over $f=i$ has $g\in B$, and use the analogous terminology for $g$. There is at most one mark besides the pole, so at least $k-1$ levels of $f$ are clean. The mean of $g$ on $f=x$ is $\lambda x+b$. At clean levels it lies in $[0,l-1]$. Thus

$$
k-2\le\lambda(k-2)\le l-1.
$$

For $k>l$ this forces $k=l+1$, $\lambda=1$, and exactly $l$ clean levels forming a consecutive interval. At its two ends the respective means must be $0$ and $l-1$. All values in either fibre equal their mean since it is an extreme of the allowed range. Hence $g-f-b$ vanishes on both fibres. Two distinct finite fibres of a polynomial of degree $d$ have at least $d+1$ distinct points between them, because their total multiplicity excess is at most the degree $d-1$ of the derivative. But $g-f-b$ has degree less than $d$, so $g=f+b$ identically. The clean interval starts at $0$ or $1$, giving $b=0$ or $-1$. Neither permits $v\ge u+k$.

For $k=l$ and $\lambda=1$, at least one projection has every level clean. Apply the same endpoint argument to this projection, using the reciprocal slope if needed. This gives $g=f$, again impossible.

## 5. Two conjugate poles

Every level of either projection is now clean. Let $\lambda_1,\lambda_2$ be the two limits of $g/f$. One is real and at least one, by taking a subsequence tending to a pole. Both are real since the poles are conjugate over $\mathbb Q$ in a quadratic field with a real embedding.

Put $F=f-(k-1)/2$ and $G=g-(l-1)/2$. Let $M_s=(s-1)^2/4$, and let $m_s$ be zero for odd $s$ and $1/4$ for even $s$. These are the maximum and minimum squared values of the centered grid of length $s$. Put $D_s=M_s-m_s>0$.

The fibre mean $Q(x)$ of $G^2$ over $F=x$ has quadratic coefficient $(\lambda_1^2+\lambda_2^2)/2$. At every centered grid value of $F$ it lies between $m_l$ and $M_l$. Average the values of $Q$ at the two extremes, then subtract the average at the central value or pair of central values. The constant and linear terms cancel. We obtain

$$
\frac{\lambda_1^2+\lambda_2^2}{2}D_k\le D_l,\qquad
\frac{\lambda_1^{-2}+\lambda_2^{-2}}{2}D_l\le D_k,
$$

the second inequality by interchanging the projections. The product of the two averages is at least one, with equality only if $\lambda_1^2=\lambda_2^2$. Both inequalities are therefore equalities, giving $\lambda_1^2=\lambda_2^2=D_l/D_k$. For $k>l$ this is strictly less than one, a contradiction.

If $k=l$, one limit is $1$ and its conjugate is therefore also $1$. The mean of $g$ over $f=x$ is $x+b$, so the clean endpoints force $b=0$ and the equality $g=f$ on both extreme fibres. The poles, both of order $d/2$, account for $d-2$ of the total ramification $2d-2$ by Riemann–Hurwitz. Thus the two extreme fibres have at least $d$ distinct points between them. Yet $g-f$ has pole divisor of degree at most $d-2$ by cancellation at both poles. Hence $g=f$ identically, which is excluded.

## 6. Separation and the remaining equal-length obstruction

On a fixed curve carrying infinitely many solutions, degrees with $\deg g<\deg f$ contradict $v\ge u+k$ by the growth formula in Section 2. For unequal lengths we have therefore proved $\deg g>\deg f$. Taking half the smallest positive gap $\deg g/\deg f-1$ among the finitely many contributing curves gives a suitable $\delta$. If there are no such curves any positive $\delta$ works. For equal lengths each remaining equal-degree curve has one pole and a fixed limit $\lambda>1$. Taking half the minimum of the finitely many such $\lambda-1$ gives the asserted $\eta$, with any positive choice if there are no such limits.

We can further restrict any equal-degree exception when $k=l$. The clean levels of $f$ must be $k-1$ consecutive levels, since two clean endpoints would force $\lambda\le1$. All levels of $g$ are clean. We have

$$
1<\lambda=\frac{p}{q}<\frac{k-1}{k-2}
$$

in lowest terms. Indeed equality on the right would force $g=\lambda f+b$ by the two extreme clean fibres as in Section 4. Since $g=0,1$ are both clean, the corresponding $f$ values would be integers differing by $1/\lambda$, which is impossible. In particular $q\ge k-1$ and $p\ge k$. The mean of $f$ on adjacent $g$ levels changes by $q/p$ and is a multiple of $1/d$. Similarly the means on adjacent clean levels of $f$ change by $p/q$. Thus $pq$ divides $d$.

In fact every clean level $i$ of $f$ meets every level $j$ of $g$ in the grid. To see this take the resultant of $f-i$ and $g-j$ in both orders, using the ratio $\lambda$ of leading coefficients. With multiplicities,

$$
q^d\prod_{f(t)=i}(g(t)-j)=\pm p^d\prod_{g(t)=j}(f(t)-i).
$$

Both products are integers. The first product is divisible by $p^d$ but has absolute value at most $(k-1)^d<p^d$, so it vanishes. This condition leaves the possible existence of such polynomial pairs unresolved.
