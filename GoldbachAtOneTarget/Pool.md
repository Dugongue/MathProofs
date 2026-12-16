# What a fixed pool of prime candidates can tell us about nearby targets

We keep the same possible first summands while varying the target. The pool can be selected after seeing the original target, using the actual primes. We give a uniform mean square estimate, show its order is sharp in this generality, and construct a large pool missing a whole interval around the central target.

## 1. A uniform estimate

Write $L=\log X$, $w=b\log L$ with fixed $b>0$, and
$$
W=\prod_{\ell<w}\ell,\quad \kappa=W/\varphi(W),\quad
H=\lfloor X^\theta\rfloor,\quad T=\lfloor H/W\rfloor,\qquad 1/3<\theta<1.
$$
Products indexed by $\ell$ run over primes. Thus $W=L^{b+o(1)}$ and $\kappa\asymp\log w$. Let $B$ be **any** set of integers in $[4X/3,5X/3]$ coprime to $W$, of size at least $X/L^K$ for fixed $K>0$. Put $A_B(t)=\#\{m\in B:m+Wt\text{ prime}\}$. Then
$$
\frac1{2T+1}\sum_{|t|\le T}
\left|\frac{L A_B(t)}{\kappa |B|}-1\right|^2
\ll_{b,K,\theta}\frac1{\log w}. \tag{1}
$$
The supremum over $B$ is outside the mean. Taking $X=N/3$ for an even integer $N$ and choosing $m=N-p$ with $p$ prime gives representations $N+Wt=p+(m+Wt)$.

### Replacing primes by a model

Use [Matomäki, Radziwiłł, Shao, Tao and Teräväinen, Theorem 1.1(ii) and (1.1)](https://arxiv.org/pdf/2411.05770#page=3). Write
$$
R=\exp(L^{1/10}),\quad P(R)=\prod_{\ell<R}\ell,\quad
\Lambda^\sharp(n)=\frac{P(R)}{\varphi(P(R))}1_{(n,P(R))=1},\quad g=\Lambda-\Lambda^\sharp.
$$
For every fixed $D>0$ the theorem with linear phases on the circle gives
$$
\sup_\alpha\left|\sum_{x<n\le x+3H}g(n)e^{2\pi i\alpha n}\right|\ll H L^{-D}
$$
outside a set of real $x\in[X,2X]$ of measure $O_D(XL^{-D})$. Take exponent slack smaller than both $\theta-1/3$ and $1-\theta$.

Partition the line into blocks $(u,u+H]$ with a common offset. Expand each relevant block to $(u-H,u+2H]$. Averaging the offset over $[0,H)$ gives a choice with at most $O_D(XL^{-D}/H)$ exceptional expanded blocks meeting the original range. Their left endpoints lie in $[X,2X]$ for large $X$. For each good block the contribution to $\sum_{m\in B}g(m+h)$ has $\ell^2$ norm in $|h|\le H$ at most $O(H^{3/2}L^{-D})$. This is Parseval for convolution of the reflected indicator of $B$ in the block with $g$ restricted to the expanded block. On a bad block use $O(H^{3/2}L)$. The triangle inequality gives total norm $O_D(X\sqrt H L^{1-D})$. Restrict to $h=Wt$ and divide by $\kappa|B|\sqrt{2T+1}$. Since $D$ is arbitrary the normalized error saves any fixed power of $L$.

Higher prime powers contribute $O(\sqrt X L^2)$ at each shift. On primes $\log p=L+O(1)$. It therefore suffices to prove (1) with the normalized count replaced by
$$
F(t)=\frac1{|B|}\sum_{m\in B}\prod_{w\le\ell<R}
\frac{1_{\ell\nmid m+Wt}}{1-1/\ell}.
$$
Indeed a bounded second moment for $F$ first gives one for the normalized logarithmically weighted prime count, so replacing the prime weights by $L$ has relative cost $O(1/L)$ in norm.

### The second moment

Apply the [fundamental lemma, Corollary 19](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/) in the variable $t$ at level $T^{1/2}$. Each prime in $[w,R)$ forbids one or two classes since $\ell\nmid W$. The product bounds for dimension at most two follow from Mertens' theorem. The remainder divided by $2T+1$ is $O(T^{-1/2}\log T)$ by summing $2^{\omega(d)}$ over squarefree $d\le T^{1/2}$. The sieve parameter is $\asymp L^{9/10}$ and normalization costs at most $O((\log R)^2)$. Thus the additive errors are $O_D(L^{-D})$ uniformly for every individual term or pair.

Consequently $\mathbb E_t F=1+O_D(L^{-D})$. In $\mathbb E_t F^2$ the diagonal costs $O(\log R/|B|)$. For $m\ne m'$ the local factor is $(1-2/\ell)/(1-1/\ell)^2\le1$ unless $\ell\mid m-m'$, in which case it is $(1-1/\ell)^{-1}$. An upper bound for the product is $J(|m-m'|)$ where
$$
J(d)=\prod_{\ell\mid d,\ \ell\ge w}(1-1/\ell)^{-1}.
$$
Set $r=w\log w/4$. Expand nonnegative divisor weights and use $\lfloor X/q\rfloor\le X/q$ to obtain
$$
\frac1X\sum_{1\le d\le X}J(d)^r
\le\prod_{\ell\ge w}\left(1+\frac{(1-1/\ell)^{-r}-1}{\ell}\right)
\le\exp(O(r/\sqrt w)).
$$
Indeed $(1-1/\ell)^{-r}-1\le(2r/\ell)\exp(2r/w)$ and $\sum_{n\ge w}n^{-2}\ll1/w$. Each positive absolute difference occurs in at most $2|B|$ ordered pairs. Hölder's inequality bounds the off-diagonal contribution by
$$
(2X/|B|)^{1/r}\exp(O(1/\sqrt w))\le 1+O_{b,K}(1/\log w).
$$
Subtracting the first moment as in $\mathbb E(F-1)^2$ proves (1).

## 2. Sharpness with actual first primes

For $K>1$, let $N=3X$ tend to infinity through powers of two and $D_0$ be the product of primes in $[w,(1+\delta)w)$ with $0<b\delta<K-1$. Use all $m$ in the interval satisfying $D_0\mid m$, $(m,W)=1$ and $N-m$ prime. The [Siegel–Walfisz theorem](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) applies modulo $WD_0=L^{b(1+\delta)+o(1)}$. At odd primes below $w$ two residues of $m$ are excluded, at two just one. At primes dividing $D_0$ the prescribed prime residue is a unit. Thus
$$
|B|\asymp\frac{X}{L\,\varphi(D_0)\log w}\ge X/L^K
$$
eventually, by the prime number theorem and Mertens' theorem. Whenever $t$ shares a prime factor with $D_0$, $A_B(t)=0$. The proportion of such shifts is $1-\varphi(D_0)/D_0+O(D_0/T)\asymp_\delta1/\log w$ by periodicity and partial summation of the prime number theorem. This gives the matching order in (1).

## 3. A stronger estimate for dense subfamilies

Let $N=3X$ now be any large even number. Let $B_0$ be the full set of $m$ in the interval with $(m,W)=1$ and $N-m$ prime. If $|B|\ge\eta |B_0|$ and $B\subset B_0$ with fixed $\eta>0$, then the right hand side of (1) improves to
$$
O_{b,\eta,\theta}(1/(w\log w)). \tag{2}
$$

Indeed with $G=\prod_{2<\ell<w,\ \ell\mid N}(\ell-1)/(\ell-2)$, Siegel–Walfisz gives $|B_0|\asymp GX/(L\log w)$. This follows by forbidding the residue zero for $m$ and the residue $N$ modulo each prime dividing $W$, counting coincident exclusions only once. For squarefree $d\le L^{10}$ composed of primes $\ge w$, the same theorem modulo $dW$ bounds each class modulo $d$ by $O(|B_0|/\varphi(d))$. The residue of the prime is either a unit or impossible.

Expand $J$ on positive differences with coefficient $1/\varphi(d)$ on these squarefree divisors, initially without the size restriction. The expected contribution of $1<d\le L^{10}$ over ordered distinct-element pairs normalized by $|B|^2$ is at most
$$
O_\eta\left(\prod_{\ell\ge w}(1+(\ell-1)^{-2})-1\right)
=O_\eta(1/(w\log w))
$$
by the prime number theorem. For larger $d\le X$ use at most $2X/d$ integers in the class. Their total contribution is
$$
\ll\frac{X}{|B|} L^{-5}\sum_{d\ge1}\frac1{\sqrt d\,\varphi(d)}
\ll_\eta L^{-4}\log w,
$$
where convergence follows by Euler products. This replaces the Hölder step in (1) and proves (2).

## 4. An interval of missing shifts

Even (2) allows a central interval of zeros. There is an absolute $c>0$ such that one can choose $B\subset B_0$ of size at least $|B_0|/2$ with
$$
A_B(t)=0\qquad (|t|\le U),\qquad U=\lfloor cL/\log w\rfloor. \tag{3}
$$
Remove all candidates giving a prime at one of these shifts. The [upper bound sieve for Goldbach, Exercise 25(i)](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/) bounds the total removals by
$$
\ll \frac{XG}{L^2}\sum_{|t|\le U}\prod_{\ell\ge w,\ \ell\mid N+Wt}\left(1+\frac1{\ell-2}\right).
$$
Primes exceeding $L$ contribute a bounded factor since at most $O(L/\log L)$ of them divide a given target. Expand the remaining product over squarefree $d$ with factors in $[w,L]$. As $(d,W)=1$, divisibility occurs at most $(2U+1)/d+1$ times. The sum is bounded by a constant times
$$
(2U+1)\prod_{w\le\ell\le L}\left(1+\frac1{\ell(\ell-2)}\right)
+\prod_{w\le\ell\le L}\left(1+\frac1{\ell-2}\right)
\ll U+\log L.
$$
Comparing with $|B_0|$ proves (3) for a sufficiently small fixed $c$.

This construction removes candidates, so it gives no failure of Goldbach for the full pool. It shows precisely why even a uniform estimate for every dense subfamily cannot be used by itself to pass from many nearby targets to the central one. Every genuine central representation in this summand interval would lie in the removed part. Establishing that one was removed specifically at zero requires additional arithmetic information.
