# A very close real zero would force represented sign failures

The phase condition $C_n\le0$ is sufficient for Goldbach at $n$. We examine how hard it may be to prove this particular inequality uniformly. Under the zero hypothesis below, the sign would fail on many integers which **do have prime representations**. We do not know whether any large conductor satisfies that hypothesis.

Use the [phase and elementary inequalities](Criterion.md). Let $R(n)$ count ordered prime pairs and write

$$
g(n)=\prod_{p\mid n,\ p>2}\frac{p-1}{p-2}.
$$

**Theorem.** There are absolute constants $A>1$ and $c>0$ with the following property. Suppose a primitive real Dirichlet character $\chi$ of sufficiently large conductor $r$ has a real zero $\beta$ with

$$
(1-\beta)\log r\log\log r<c . \tag{1}
$$

Assume $\chi$ is odd, or $3\mid r$, or $4\mid r$. Take $X=r^A$. There is an explicit residue class modulo $r$ such that at least half the even $n\in(X/2,X]$ in this class satisfy

$$
R(n)>0,\qquad C_n>0.
$$

The fraction one half can be replaced by any fixed fraction less than one, adjusting $c$. Any sufficiently large fixed $A$ works with an appropriate $c(A)$. In particular a proof of the uniform sign even just for all sufficiently large $n$ would imply a zero-free region of order $1/(\log r\log\log r)$ for these characters. So would a bound $O(X^{1-\delta})$ for the total number of positive phases with any fixed $\delta>0$, by taking $A>1/\delta$ as well. These implications are asymptotic and require no effective threshold.

## The residue class

Choose $a$ as follows.

* If $\chi(-1)=-1$, take $a=0$.
* Otherwise if $3\mid r$, take $a=r/3$.
* In the remaining case take $a=r/2$.

For any units $u,v$ modulo $r$ with $u+v\equiv a\bmod r$ one has $\chi(u)\chi(v)=-1$. In the first case this follows from $v=-u$ in the residue ring. In the second case the local component at 3 is the nontrivial character modulo 3. Indeed the kernel of reduction from units modulo $3^k$ to units modulo 3 has odd order, so a primitive quadratic component has exponent one in the conductor. The two units agree modulo 3 because their sum is nonzero there. This reverses the product relative to $v=-u$, leaving the other local products unchanged. In the last case the unit $1+r/2$ is the nonidentity element in the kernel of reduction from units modulo $r$ to units modulo $r/2$. Primitivity forces its character value to be $-1$. Since $u$ is odd, $v\equiv-u(1+r/2)$, as required.

There are $\gg X/r$ even targets in this class. When $r$ is even the chosen $a$ is even. Also $g(n)\gg r/\varphi(r)$ there. All odd primes of $r$ except possibly 3 divide $n$, and $(p-1)/(p-2)\ge p/(p-1)$.

## Counting representations in the class

Write $\eta=(1-\beta)\log X$. For the indicated $A$ and (1) we may take $\eta<1/10$ and $\beta$ inside the exceptional region of [Thorner and Zaman, Theorem 1.1](https://arxiv.org/pdf/2108.10878#page=1). Their relative estimate implies, for each reduced residue $u$ modulo $r$,

$$
\pi(X;r,u)\ll \frac{X}{\varphi(r)\log X}
\begin{cases}
\eta & \chi(u)=1,\\
1 & \chi(u)=-1 .
\end{cases} \tag{2}
$$

Here are the size checks for invoking that theorem. Use their interval length $h=X$, level exponent $32/37$ and fixed $\varepsilon=1/100$. For the positive character value their mean factor is

$$
1-X^{\beta-1}/\beta
=1-e^{-\eta}/\beta\asymp\eta
$$

because $1-\beta=\eta/\log X$. For the negative value it is $1+e^{-\eta}/\beta\asymp1$. The lower bound $1-\beta\gg r^{-1/2}$ from their Remark 1.2 suffices. Thus the smaller expected weighted count is $\gg Xr^{-3/2}$, exceeding $X^{32/37+1/100}$ for $A\ge20$ and large $r$. Their relative error is bounded. Removing primes through $\sqrt X$ trivially and dividing the remaining weighted count by at least $\frac12\log X$ gives (2), since $\sqrt X$ is negligible on the smaller scale.

Each unit class $u$ has at most one partner class $a-u$, and when both are units one has positive and one negative character value. Sum the products of (2) over those classes, allowing all pairs of primes at most $X$ regardless of their sum's size. Pairs involving a prime dividing $r$ contribute at most $O(X\log r)$ in total. It follows that

$$
\sum_{\substack{X/2<n\le X\\2\mid n,\ n\equiv a\bmod r}}R(n)
\ll\frac{\eta X^2}{\varphi(r)(\log X)^2}. \tag{3}
$$

## Comparison with the sign test

The [explicit Chen estimate used in the criterion](https://arxiv.org/pdf/2207.09452v6#page=2) retains the multiplier $g(n)$ in its local factor. For $S(n)$ counting representations as a prime followed by a product of two primes, it gives $R(n)+S(n)\gg g(n)n/\log^2 n$ for sufficiently large $n$. In the notation of the criterion,

$$
(1+1/D)R(n)\ge(R(n)+S(n))/D-C_n-E_n.
$$

Here $D\asymp\log\log n$ and $E_n=o(n/(\log^2 n\log\log n))$. Consequently every target in this class with $C_n\le0$ requires

$$
R(n)\gg\frac{r}{\varphi(r)}
\frac{X}{(\log X)^2\log\log X}.
$$

Divide (3) by this lower bound. The proportion of nonpositive phases is $O(\eta\log\log X)=O(Ac)$ for fixed $A$ and sufficiently large $r$. Choose $c$ to make this smaller than one quarter.

Finally use the [Montgomery–Vaughan exceptional set theorem, as stated in Bhowmik and Grimmelt, Theorem 5.1](https://link.springer.com/content/pdf/10.1007/s10476-026-00191-z.pdf#page=22). For an absolute $\delta_0>0$ there are $O(X^{1-\delta_0})$ even integers through $X$ with no representation. Choose $A>\max(20,1/\delta_0)$ from the outset. Then this last count is $o(X/r)$. Removing those integers leaves more than half the targets in the class represented with positive phase. This proves the theorem.

The result concerns a possible obstruction to the sign method. It supplies neither a zero of the specified kind nor a Goldbach counterexample.
