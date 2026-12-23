# Many solutions of a totient congruence in every progression of shifts

Write $\varphi$ for Euler's totient and $\omega(n)$ for the number of distinct prime factors of $n$. [Erdős problem 828](https://www.erdosproblems.com/828) asks whether $\varphi(n)\mid n+a$ has infinitely many solutions for each fixed integer $a$. We give a quantitative result for varying positive shifts. All the shifts produced at one scale share a large family of solutions.

**Theorem.** Fix an integer $M\ge 1$, a residue class $a_0\bmod M$ and $0<\delta<1/4$. There are absolute constants $c_1,c_2>0$ such that, for every sufficiently large real $Y$, there are at least $Y^{1-2\delta}$ integers $a\in[Y/2,Y]$ in the given class and at least

$$
\exp\left(c_1\delta\frac{\log Y}{\log\log Y}\right)
$$

distinct positive integers $n$ such that **every** chosen pair satisfies $\varphi(n)\mid n+a$. Moreover,

$$
Y^{\delta/2}<n<Y^{2\delta},
\qquad
\omega(n)\ge c_2\delta\frac{\log Y}{(\log\log Y)^2}.
$$

The integers $n$ have the form $Bp$ for a common $B$ and distinct primes $p$ coprime to $B$. If the progression contains odd integers, all the chosen $n$ can be squarefree.

## Choosing the common factor

Put $X=Y^\delta$, $x=(\log X)/8$, and write $M=2^t M_o$ with $M_o$ odd. Let $u$ be the largest integer in $[0,t]$ for which $2^u\mid a_0$. Set

$$
r=\left\lfloor\frac{x}{100(\log x)^2}\right\rfloor,
\qquad B=2^u\prod_{i=1}^{r}q_i.
$$

Choose distinct primes $q_i$ in $[x/4,x/2]$ congruent to $-1\bmod M_o$ with $B\equiv a_0\bmod 2^t$. If $u<t$, impose residue $1\bmod 2^t$ on the first $r-1$ primes and the odd residue $a_0/2^u\bmod 2^{t-u}$ on the last. If $u=t$, no extra condition is needed. The prime number theorem in fixed arithmetic progressions supplies enough primes, since each class used contains $\gg_M x/\log x$ primes in this interval. In particular $u=0$ whenever the progression contains odd integers.

Writing $W=\varphi(B)$, we have

$$
\gcd(W,M_o)=1,\qquad W\le B\le \exp\left(\frac{x}{90\log x}\right)
$$

for all sufficiently large $x$. Indeed the odd primes dividing $M_o$ divide none of the $q_i-1$, and $\log B\le u\log 2+r\log x$.

## Producing many primes with compatible predecessors

We use the Alford–Granville–Pomerance prime progression estimate in the form of [Pomerance and Shparlinski, Lemma 1](https://math.dartmouth.edu/~carlp/Componentsfinal.pdf#page=3), taking $\varepsilon=1/12$. For large $X$ there are a bounded number of exceptional integers exceeding $\log X$. If $m\le X^{1/3}$ is divisible by none of them, then uniformly in reduced residue classes $b\bmod m$,

$$
\pi(X;m,b)\gg \frac{X}{\varphi(m)\log X},
$$

where the left side counts primes up to $X$ in that class.

Start with the product of all primes in $[x,2x]$. For each exceptional integer still dividing $4M$ times the current product, delete one of its prime factors from the product. Such a factor exists since the exceptional integer exceeds $\log X>4M$ and all primes in the product exceed $4M$. Call the remaining product $L$. No exceptional integer divides $4ML$. By the prime number theorem and the bounded number of deletions,

$$
\log L=(1+o(1))x,\qquad
\log\tau(L)=(\log 2+o(1))\frac{x}{\log x},
$$

where $\tau$ counts positive divisors. Also $\gcd(L,W)=1$ since the prime factors of $W$ are at most $x/2$.

Group the divisors of $L$ by dyadic interval and residue modulo $W$. There are $O(x)$ intervals and at most $W$ residue classes, so some family $\mathcal D$ of divisors in a single interval $[D,2D)$ and a single class satisfies

$$
|\mathcal D|\gg\frac{\tau(L)}{xW}
\ge \exp\left(0.6\frac{x}{\log x}\right)
$$

for large $x$. For each $d\in\mathcal D$ impose

$$
p\equiv1\pmod d,\qquad p\equiv-1\pmod{4M}.
$$

These define a reduced class modulo $4Md$ since $\gcd(d,4M)=1$. We have $4Md\le4ML<X^{1/3}$, with no exceptional divisor. The estimate gives $\gg_M X/(D\log X)$ primes in this class even after discarding those up to $\sqrt X$, since $D<X^{1/3}$.

For each such pair $(d,p)$ the integer $k=(p-1)/d$ lies between $1$ and $X/D$. Consequently some fixed $k$ occurs for at least $\gg_M|\mathcal D|/\log X$ pairs. Keep these pairs. Their primes $p_d=1+kd$ are distinct, and the number of pairs exceeds $\exp(0.5x/\log x)$ for sufficiently large $x$.

## One progression of shifts

For each retained $d$ prescribe

$$
a\equiv-Bp_d\pmod{Wkd},
$$

and also require $a\equiv a_0\bmod M$. For two retained divisors $d,e$, the gcd of their moduli is $Wk\gcd(d,e)$. Both $W$ and $\gcd(d,e)$ divide $d-e$, and they are coprime. Thus $Wk\gcd(d,e)$ divides $Bk(d-e)=B(p_d-p_e)$, as required. This is the reason for selecting a common residue class of divisors before selecting $k$.

For compatibility with $M$, the odd part $M_o$ is coprime to both $W$ and $kd=p_d-1$, the latter because $p_d-1\equiv-2\bmod M_o$. At the prime two we have $-Bp_d\equiv B\equiv a_0\bmod 2^t$. This checks every pair of congruences.

The generalized Chinese remainder theorem gives a progression of shifts whose modulus divides $MWkL$ and is therefore at most $X^{1+1/8+o(1)}$. Its intersection with $[Y/2,Y]$ contains at least $Y^{1-2\delta}$ integers for all sufficiently large $Y$. For every such shift and every retained divisor $d$, the integer $n=Bp_d$ has

$$
\varphi(n)=W(p_d-1)=Wkd\mid Bp_d+a
$$

since $p_d>\sqrt X>B$. We have $\sqrt X<n<X^2$ and $\omega(n)\ge r+1$. Substituting $x=\delta(\log Y)/8$ into the bounds for $r$ and the number of retained pairs proves the theorem.

The progression of shifts can change with $Y$. These large finite families do not establish infinitude for any fixed positive shift.

## References

- C. Pomerance, [On the congruences $\sigma(n)\equiv a\pmod n$ and $n\equiv a\pmod{\varphi(n)}$](https://doi.org/10.4064/aa-26-3-265-272), Acta Arithmetica 26 (1975), 265–272.
- W. R. Alford, A. Granville and C. Pomerance, *There are infinitely many Carmichael numbers*, Annals of Mathematics 139 (1994), 703–722, Theorem 2.1.
- C. Pomerance and I. E. Shparlinski, [Connected components of the graph generated by power maps in prime finite fields](https://math.dartmouth.edu/~carlp/Componentsfinal.pdf), Integers 17 (2017), Lemma 1.

