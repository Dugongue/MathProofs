# Three consequences of a truncated height inequality

**Catalogue 883, 979 and 987. Conditional proofs, with additional bounds for 945 and 996.**

All three questions have affirmative answers **assuming the rational-point case of Theorem A in OpenAI’s December 11 manuscript [Vojta’s conjecture and strong Bombieri–Lang](https://raw.githubusercontent.com/openai/math/main/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex)**. We spell out the precise input below. The arguments here do not verify that manuscript or claim priority. In particular, the results here should be reported as conditional pending verification of that input.

| Catalogue | Problem | Conclusion under the stated hypothesis |
|---|---|---|
| 883 | [Erdős 886](https://www.erdosproblems.com/886) | Uniformly bounded number of divisors in the prescribed interval above the square root |
| 979 | [Erdős 873](https://www.erdosproblems.com/forum/thread/873?order=newest) | One window length depending only on the requested exponent works simultaneously for every increasing sequence |
| 987 | [Erdős 943](https://www.erdosproblems.com/943) | At most $N^\varepsilon$ ordered representations of every sufficiently large $N$ by two powerful positive integers |
| 945 | [Erdős 942](https://www.erdosproblems.com/942) | A subpolynomial upper bound between consecutive squares. The sharper growth question remains open here. |
| 996 | [Erdős 829](https://www.erdosproblems.com/829) | A uniform bound for primitive representations by two cubes and a restriction on all exceptions. The full polylogarithmic bound remains open here. |

The same observation drives each application. Take independent copies of one rational parameter. A prime common to many copies costs only once in the truncated counting function. A proper algebraic exceptional set cannot contain a Cartesian power of a sufficiently large set of possible parameters.

## 1. The exact hypothesis

All logarithms are natural. Write $u=a/b$ in lowest terms with $b>0$, and define
$$
 h(u)=\log\max(|a|,b),\qquad R(u)=\{p\text{ prime}:p\mid ab(a-b)\}
$$
for $u\in\mathbb Q\setminus\{0,1\}$. For a finite set $S$ of primes let $w(S)=\sum_{p\in S}\log p$.

**Hypothesis V.** For each integer $r\ge1$ and rational $\eta>0$, there are a nonzero polynomial $F\in\mathbb Q[T_1,\dots,T_r]$ and a constant $C$ such that, for all $u_i\in\mathbb Q\setminus\{0,1\}$ with $F(u_1,\dots,u_r)\ne0$,
$$
 (1-\eta)\sum_{i=1}^r h(u_i)
 \ \le\ w\left(\bigcup_{i=1}^r R(u_i)\right)+C. \tag{1}
$$

For the specialization of [Theorem A, lines 211–251 of the source](https://raw.githubusercontent.com/openai/math/main/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex), use $X=(\mathbb P^1)^r$ over $\mathbb Q$ and take the reduced union $D$ of the coordinate divisors at $0,1,\infty$. This is a normal crossings divisor since the three points in each factor are distinct. The canonical bundle has degree $-2$ on each factor, so $K_X+D$ has multidegree $(1,\ldots,1)$. Use that same ample bundle as the error bundle. The Segre height is the sum of the factor heights, by multiplying the coordinate maxima at each place. The field discriminant term is zero. With the product model over $\mathbb Z$, a prime meets the boundary exactly when it divides some reduced $a_i b_i(a_i-b_i)$. It is counted once even at intersections. Omitting finitely many primes or changing heights by bounded functions is harmless. A proper closed exceptional set cuts out a proper closed subset in the dense affine chart, so one nonzero polynomial vanishing there suffices.

## 2. A uniform bound with shared primes

Fix $A,B,\delta>0$. Suppose $X>1$, $w(S)\le B\log X$, and each member of a finite set $U\subset\mathbb Q\setminus\{0,1\}$ satisfies
$$
 h(u)\le A\log X,\qquad w(R(u)\setminus S)\le h(u)-\delta\log X. \tag{2}
$$
Then under V, $|U|=O_{A,B,\delta}(1)$ uniformly in $X$ and $S$.

Choose $r$ with $r\delta>2B$ and a positive rational $\eta<\delta/(2A)$. If an $r$-tuple from $U^r$ avoids the zero set of $F$ in (1), then
$$
  (r\delta-B-r\eta A)\log X\le C
$$
by bounding the weight of the union by $w(S)+\sum_i w(R(u_i)\setminus S)$. The coefficient on the left is positive. For large $X$, therefore, $F$ vanishes on all of $U^r$. If $D$ is the largest degree of $F$ in an individual variable, this forces $|U|\le D$. Indeed, for $|U|>D$, fix the other coordinates in $U$ and use the univariate root bound. Every coefficient in the first variable then vanishes on $U^{r-1}$. Repeating in the remaining variables gives the contradiction $F=0$. For bounded $X$ the height bound alone gives a finite pool of rationals. This proves the assertion.

In all applications the prime set $S$ may vary with $X$. It is kept on the right of (1), so the exceptional polynomial never depends on those primes.

## 3. Divisors in short intervals and consecutive least common multiples

**A common estimate.** Fix $\delta>0$. Let $T$ be a nonempty finite set of distinct positive integers at most $X$, with
$$
 \operatorname{rad}\left(\prod_{t\in T}t\right)\le X,\qquad
 \max T\le(1+X^{-\delta})\min T,
$$
where the radical is the product of distinct prime factors. Then $|T|=O_\delta(1)$.

Take $t_0=\min T$ and $U=\{t/t_0:t\in T,\ t>t_0\}$. Let $S$ contain exactly the prime factors of the product. In a reduced ratio $u=a/b$, primes outside $S$ in $R(u)$ must divide $a-b$. Since
$$
 1\le a-b\le bX^{-\delta}\le aX^{-\delta},
$$
their weight is at most $\log a-\delta\log X=h(u)-\delta\log X$. Also $h(u)\le\log X$. Apply §2 with $A=B=1$ and allow the omitted minimum.

**Catalogue 883.** Take $X=N$ and use the divisors of $N$ in
$$
 (\sqrt N,\sqrt N+N^{1/2-\varepsilon}).
$$
Their prime support is contained in that of $N$ and the ratio of extremes is at most $1+N^{-\varepsilon}$. The common estimate applies with $\delta=\varepsilon$, proving the required bound. It also allows arbitrary centers in $[1,N]$ at the same relative width.

**Catalogue 979.** For the requested $\varepsilon>0$ choose $\delta=\varepsilon/2$. Let $k\ge2$ exceed the uniform bound in the common estimate. For an increasing sequence $a_1<a_2<\cdots$ of positive integers consider a window from $a_i$ through $a_{i+k-1}$ with least common multiple below $X$. Its members are below $X$ and every prime in its product divides that least common multiple. The estimate forces
$$
 \log a_{i+k-1}-\log a_i>\log(1+X^{-\delta})\ge\tfrac12 X^{-\delta}.
$$
Summing the left side over all qualifying windows counts each successive logarithmic gap below $X$ at most $k-1$ times. The sum is at most $(k-1)\log X$. There are at most $2(k-1)X^\delta\log X<X^\varepsilon$ qualifying windows for sufficiently large $X$. Both $k$ and the threshold are uniform in the sequence.

## 4. Sums of two powerful numbers

An integer is powerful if every prime dividing it occurs to exponent at least two. Write $\kappa(m)$ for the product of primes occurring to **odd** exponent in $m$, including the convention $\kappa(1)=1$. Let $\kappa_S(m)$ retain only those primes outside $S$. If all primes outside $S$ occurring in $m$ have exponent at least two, then
$$
 \sum_{p\notin S,\ p\mid m}\log p
 \le\tfrac12\log m-\tfrac12\log\kappa_S(m). \tag{3}
$$
This follows term by term since for $e\ge2$ one has $2+\mathbf 1_{e\text{ odd}}\le e$.

Take an ordered solution $a+b=N$ in positive powerful integers. Put $S=\{p:p\mid N\}$, $g=\gcd(a,b)$, $s=a/g$, $t=b/g$, $q=N/g=s+t$, and $u=a/N=s/q$. We have $h(u)=\log q$. A prime outside $S$ cannot divide $g$ or $q$. Applying (3) to $s,t$ gives
$$
 w(R(u)\setminus S)
 \le \tfrac12\log(st)-\tfrac12\log\big(\kappa_S(a)\kappa_S(b)\big)
 \le h(u)-\tfrac12\log\big(\kappa_S(a)\kappa_S(b)\big).
$$
By §2 with $X=N$ and $A=B=1$, only $O_\delta(1)$ solutions can have $\kappa_S(a)\kappa_S(b)\ge N^{2\delta}$, since $a/N$ determines the solution.

For all other solutions each of $\kappa(a),\kappa(b)$ has at most $N^{2\delta}\tau(N)$ possibilities, because its part supported on $S$ divides $N$. For any fixed pair $A=\kappa(a)$ and $B=\kappa(b)$ we need the following elementary estimate.

**Binary quadratic count.** For squarefree positive integers $A,B$, the number of positive solutions of $Ax^2+By^2=N$ is at most $2\tau(N)^2$, where $\tau$ counts positive divisors.

Divide by $\gcd(A,B)$ if solutions exist, leaving coprime squarefree coefficients $A',B'$. For each $g_0=\gcd(x,y)$, divide through by $g_0^2$ to get $A'v^2+B'w^2=M$ with $\gcd(v,w)=1$ and $M\mid N$. There are at most $\tau(N)$ choices of $g_0$ since $g_0^2\mid N$.

For each exact prime power $p^e\Vert M$, if $p\mid A'$ then $p\mid w$, $p\nmid v$ and $e=1$ by squarefreeness. All solutions have the same direction modulo $p$. The case $p\mid B'$ is symmetric. For other primes $v$ and $w$ are both units modulo $p$ and $v/w$ is a square root of $-B'/A'$ modulo $p^e$. This gives at most two choices at odd primes and at most four at 2. Indeed the ratio of any two roots squares to 1, and the factors $z-1,z+1$ of $z^2-1$ have gcd dividing 2. At an odd prime this forces $z=\pm1$ modulo $p^e$. At 2 it forces one of the two signs modulo $2^{e-1}$ when $e\ge2$, and $e=1$ is immediate.

Two solutions giving all the same local choices have $M\mid v_1w_2-v_2w_1$. Both positive products are strictly below $M$ since $v_i,w_i<\sqrt M$. The determinant vanishes, and coprimality gives equality. Thus for each $g_0$ there are at most $2\cdot 2^{\omega(M)}\le2\tau(N)$ solutions, where $\omega$ counts distinct prime factors. This proves the estimate.

**Catalogue 987.** Since $a=Ax^2$ and $b=By^2$, the total is at most
$$
 O_\delta(1)+2 N^{4\delta}\tau(N)^4.
$$
For every $\gamma>0$, $\tau(N)=O_\gamma(N^\gamma)$ since $e+1\le2^e\le p^{\gamma e}$ for all sufficiently large primes, and for each remaining prime the ratios $(e+1)/p^{\gamma e}$ have finite supremum. Taking $\delta=\gamma=\varepsilon/16$ makes the displayed bound strictly smaller than $N^\varepsilon$ eventually.

## 5. An additional consequence between squares

For catalogue 945 take $n\ge2$ and powerful $m$ with $n^2<m<(n+1)^2$. Set $S=\{p:p\mid n\}$, $g=\gcd(m,n^2)$, $a=m/g$, $b=n^2/g$, and $u=a/b$. By (3) and $m-n^2\le2n$,
$$
 w(R(u)\setminus S)\le\tfrac12\log a-\tfrac12\log\kappa_S(m)+\log(a-b)
 \le h(u)+\log2-\tfrac12\log\kappa_S(m),
$$
because $a-b\le2n/g\le2\sqrt a$. Also $h(u)\le4\log n$ and $w(S)\le\log n$. For fixed $\delta>0$ and sufficiently large $n$, §2 bounds the number of $m$ with $\kappa_S(m)\ge n^{4\delta}$ by $O_\delta(1)$. There are at most $n^{4\delta}\tau(n)$ remaining full kernels. For each such kernel $A$, writing $m=Ax^2$ places $\sqrt A x$ in $(n,n+1)$, permitting at most one positive integer $x$. Adding back $n^2$ and varying $\delta$ proves
$$
 \max_{n\le N}\#\{m\in[n^2,(n+1)^2):m\text{ powerful}\}=N^{o(1)}.
$$
The estimate does not identify the optimal order on a logarithmic scale.

## 6. Primitive and highly imprimitive sums of two cubes

Consider catalogue 996. For each fixed $0<\delta<1$, among all representations $a^3+b^3=N$ by positive integers there are only $O_\delta(1)$ with
$$
 \gcd(a,b)\le N^{(1-\delta)/3}. \tag{4}
$$
In particular there are uniformly boundedly many primitive representations. If the cube-free part of $N$ is at least $N^\delta$, the bound covers every representation.

To prove this, omit the one possible equal pair and write $a=gx$, $b=gy$ with $\gcd(x,y)=1$. Let $s=x+y$, $q=x^2-xy+y^2$ and
$$
 u=\frac{4N}{(a+b)^3}=\frac{4q}{s^2}=1+\frac{3(x-y)^2}{s^2}.
$$
All primes of its numerator and denominator lie in $S$, the primes dividing $6N$, since $sq=N/g^3$. Moreover $\gcd(s,q)\mid3$ by $q=s^2-3xy$ and coprimality. Consequently $\gcd(s^2,4q)\le36$ and $h(u)\ge2\log s-\log36$. The upper bound $h(u)\le\log(4N)$ follows directly from $4q\le4N$ and $s^2<4q$. Primes outside $S$ in $R(u)$ divide $x-y$, giving
$$
 w(R(u)\setminus S)\le\log s \le h(u)-\log s+\log36.
$$
Condition (4) gives $s^3\ge x^3+y^3=N/g^3\ge N^\delta$. For sufficiently large $N$, §2 applies with $X=N$, $A=B=3$ and saving $\delta/6$. Once $u$ is known, $a+b$ is determined, and so is $ab$ by $(a+b)^3-N=3ab(a+b)$. Hence each $u$ gives at most two ordered pairs. This proves (4). The cube-free part, obtained by reducing all exponents modulo three, divides $N/g^3$, which proves the final assertion.

The restriction matters because a fixed $N$ can have many distinct divisors $g$ with $g^3\mid N$. The uniform bound on primitive representations alone does not bound the sum over all such divisors by a power of $\log N$.
