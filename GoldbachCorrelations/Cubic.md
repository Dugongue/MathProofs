# Pointwise cancellation for cubic phases of shifted primes

For even $n$ and $y\ge2$ let $\mathcal P$ consist of the primes $p\le n-2$ for which every prime divisor of $n-p$ is at least $y$. Denote its size by $S$, count prime factors with multiplicity by $\Omega$, and put

$$
F(t)=\sum_{p\in\mathcal P}e^{it\Omega(n-p)},\qquad
H=1+\log\frac{\log n}{\log y}.
$$

**Theorem.** There are absolute constants $\kappa,c>0$ such that at every sufficiently large even $n$, simultaneously for $2\le y\le n^\kappa$ and $t\in\mathbb R$, we have $S>0$ and

$$
1-\frac{|F(t)|}{S}
\ \ge\ c\min\{1,H\,\mathrm{dist}(t,\pi\mathbb Z)^2\}. \tag{1}
$$

In particular the sum of the cubic roots $\exp(2\pi i\Omega(n-p)/3)$ has modulus at most $(1-c)S$, even with no sifting at all. The only possible frequencies of asymptotically complete alignment when $H\to\infty$ are within $o(H^{-1/2})$ of a multiple of $\pi$. The proof allows an arbitrary choice between two consecutive factor counts after the small divisors are prescribed.

## 1. Probability measure on prescribed divisors

Write $L=\log n$, $g(d)=\prod_{q\mid d,\ q>2}(q-1)/(q-2)$ and
$B=2g(n)(n/L^2)\prod_{q>2}(1-(q-1)^{-2})$, with $q$ always prime. We use [the forced divisor theorem, equation (3)](ForcedFactors.md) as input. For some fixed $0<\delta<1/11$ and each large even $n$, every $d\le n^\delta$ coprime to $n$, outside a set with reciprocal sum $O(L^{-3})$, has at least $0.369 B g(d)/d$ representations

$$
n=p+dm,\qquad p\text{ prime},\qquad
\Omega(m)\in\{1,2\},\qquad q\mid m\Rightarrow q\ge n^{1/11}.
$$

Choose a small fixed $b<\delta$, then a much smaller $\kappa<b$. Set $x=n^b$ and let $\mathcal Q$ be the primes $y\le q<x$ not dividing $n$. On squarefree products of these primes, including 1, use the distribution

$$
\Pr(d)=\frac{g(d)}{d Z},\qquad
Z=\prod_{q\in\mathcal Q}\left(1+\frac{g(q)}q\right).
$$

Thus $X=\Omega(d)$ is a sum of independent Bernoulli variables with probabilities $u_q=g(q)/(q+g(q))=1/q+O(q^{-2})$. By [Mertens' estimates](https://terrytao.wordpress.com/2013/12/11/mertens-theorems/),

$$
\mathbb E\log d\le bL+O(1),\qquad
V=\mathrm{Var}(X)=\sum_{q\in\mathcal Q}1/q+O(1).
$$

Let $G$ be the event that $d\le n^\delta$ and the forced divisor bound applies. Choosing $b$ sufficiently small gives $\Pr(G^c)\le10^{-8}$ by Markov's inequality and $g(d)\ll L$ on $d\le n^\delta$ by Mertens. The estimates are uniform in $y$. Also $V\asymp H$ and we can ensure $V\ge10^6$. Indeed primes dividing $n$ above $L$ have reciprocal sum $O(1/\log L)$ by counting them. For $y\ge L$ this gives $V=\log(bL/\log y)+O(1)$, which suffices upon choosing $\log(b/\kappa)$ sufficiently large. For $y<L$ the range from $L$ to $x$ alone gives $(1-o(1))\log L$ and the full sum is at most $\log L+O(1)$.

Every prime counted for $d\in G$ belongs to $\mathcal P$ and determines $d$ uniquely as the entire part of $n-p$ supported below $n^{1/11}$. Thus for every complex $a$ of modulus one,

$$
\sum_{p\in\mathcal P}|e^{it\Omega(n-p)}-a|^2
\ \ge\ 0.369 B Z\,\mathbb E\left[\mathbf1_G
\min_{j=1,2}|e^{it(X+j)}-a|^2\right]. \tag{2}
$$

In particular $S\gg BZ$ by counting the same families.

## 2. Matching upper bound for the denominator

We give the short sieve argument to retain uniformity down to $y=2$. On integers through $n$, forbid $0\bmod q$ at each $q<x$ and additionally $n\bmod q$ if $q<y$ and $q\nmid n$. Let $\nu(q)$ be the number of forbidden classes and $\rho(q)=\nu(q)/q<1$. Every prime counted by $S$ except possibly those below $x$ survives.

For squarefree products of primes below $x$ extend $\nu,\rho$ multiplicatively and let $h$ be multiplicative with $h(q)=\rho(q)/(1-\rho(q))$. Set $D=n^{1/10}$, $J=\sum_{d\le D}h(d)$ with all sums here restricted to these products. Choose real $\lambda_d$ by inversion over multiples so that

$$
\sum_{\substack{d\le D\\k\mid d}}\lambda_d\rho(d)=\mu(k)h(k)/J
\quad (k\le D),
$$

where $\mu$ is the Möbius function. Then $\lambda_1=1$ and $|\lambda_d|\le1/\rho(d)\le d$ by inversion. For an integer $m$ let $P(m)$ be the product of primes at which it meets a forbidden class. The square of $\sum_{d\mid P(m),\,d\le D}\lambda_d$ majorizes survival. Summing and counting residues by the Chinese remainder theorem gives

$$
S\le x+n\sum_{d,e\le D}\lambda_d\lambda_e\rho([d,e])+O(D^6)
=x+n/J+O(D^6).
$$

Here $[d,e]$ denotes the least common multiple. The error per pair before weighting is at most $\nu([d,e])\le D^2$, and the diagonalization uses $1/\rho((d,e))=\sum_{k\mid(d,e)}1/h(k)$ with $(d,e)$ the gcd.

Normalizing the unrestricted $h$ weights makes the mean logarithm of a product $\sum_{q<x}\rho(q)\log q\le 2bL+O(1)$. Hence $J\ge\frac12\prod_{q<x}(1-\rho(q))^{-1}$ by Markov for our small $b$. Finally

$$
\prod_{q<x}(1-\rho(q))
=\prod_{q<x}(1-1/q)\prod_{q<y,\ q\nmid n}(1-1/(q-1))
\asymp B Z/n .
$$

Indeed extending the second product to $x$ costs a reciprocal factor $\prod_{q\in\mathcal Q}g(q)\asymp Z$ by comparison up to $1+O(q^{-2})$ at each prime. The extended product equals $\prod_{q<x}(1-1/q)$ times $2g(n)\prod_{q>2}(1-(q-1)^{-2})$ up to $1+o(1)$, since the primes of $n$ above $x$ have negligible reciprocal sum. Mertens proves the comparison with constants depending on the fixed $b$. This gives $S\ll BZ$.

## 3. A Fourier estimate allowing either adjacent count

Let $h_0=\mathrm{dist}(t,\pi\mathbb Z)$, $Z_t=e^{itX}$, $W=\min_{j=1,2}|Z_te^{ijt}-a|^2$. Independence gives

$$
|\mathbb E e^{iuX}|\le e^{-2V\sin^2(u/2)}
\le e^{-V\,\mathrm{dist}(u,2\pi\mathbb Z)^2/5}
$$

by taking the squared modulus at each Bernoulli factor and using $1-v\le e^{-v}$.

If $h_0\ge1/32$, both $|\mathbb E Z_t|$ and $|\mathbb E Z_t^2|$ are below $1/100$. For $u=a e^{-it}$ and $v=a e^{-2it}$, expand $|Z_t-u|^2|Z_t-v|^2$. Its constant term on the unit circle is $4+2\cos t\ge2$ and the sum of absolute nonconstant coefficients is at most 10. The product is at most $4W$ and at most 16, so $\mathbb E[\mathbf1_G W]\ge(2-10/100-16\cdot10^{-8})/4$.

For $h_0<1/32$ take an independent copy $(X',G')$ and put $T=X-X'$, $M=\min(1,Vh_0^2)$. We have

$$
\mathbb E |1-e^{2itT}|^2\ge2(1-e^{-8Vh_0^2/5})\ge M .
$$

Restricting to $G\cap G'$ loses at most $0.01M$. When $M=1$ this follows from the pointwise bound 4. Otherwise use $|1-e^{2itT}|^2\le4h_0^2T^2$ and Cauchy–Schwarz. Indeed $\mathbb E T^4\le 2V+12V^2\le14V^2$ by expanding the independent centered Bernoulli differences, each bounded by 1. The loss is at most $4h_0^2\sqrt{14V^2\cdot2\cdot10^{-8}}$.

The two possible centers for $Z_t^2$ are $u^2,v^2$, at distance at most $2h_0$. Since squaring on the unit circle is 2-Lipschitz,
$|Z_t^2-u^2|^2\le8W+8h_0^2$.
Comparing the two copies through this common center gives

$$
0.99M\le4\mathbb E[\mathbf1_G|Z_t^2-u^2|^2]
\le32\mathbb E[\mathbf1_G W]+32h_0^2 .
$$

Since $h_0^2\le M/1024$, both cases give $\mathbb E[\mathbf1_G W]\gg M$. Minimizing the left side of (2) over $a$ gives $2(S-|F(t)|)$. With $S\asymp BZ$ and $V\asymp H$ this proves (1).

## 4. Extending the cutoff

In fact (1) holds for **any fixed** $\kappa<\delta/2$ with $\kappa>0$, allowing $c$ to depend on $\kappa$. Let $\kappa_0$ be the exponent already proved. It remains to treat $n^{\kappa_0}<y\le n^\kappa$ if $\kappa>\kappa_0$. Here $H$ is bounded. Choose $\kappa<b<\delta/2$ anew. The upper-bound argument in Section 2 still works because $2b<1/11<1/10$, so Markov retains a fixed positive fraction of the unrestricted weights. Now $Z\ll_{\kappa_0}1$ by Mertens, giving $S\ll B$.

Split $(\kappa,b)$ at its midpoint into two open intervals and consider the primes $q\nmid n$ with $\log q/L$ in either interval. Each interval supplies a positive constant reciprocal sum by Mertens, since the omitted divisors of $n$ cost $o(1)$. Take three collections of $d$ given by 1, a single prime from the first interval, and a product of one prime from each. Each has reciprocal sum bounded below by a positive constant even after deleting the exceptional divisors. All $d<n^\delta$, and the resulting families of primes are disjoint as in Section 1. Hence each of the three pairs of exponents
$$
\{1,2\},\qquad\{2,3\},\qquad\{3,4\}
$$
supplies $\gg B$ terms in its own family. This also gives $S\gg B$.

For a fixed unit center $a$, choose from each pair the exponent whose phase lies closer to $a$. At least two chosen exponents differ by 1 or 2, by comparing the middle choice to the opposite end pair. Their phases have distance at least $2h_0/\pi$ by the chord bound. Thus one family contributes $\gg B h_0^2$ to the squared distance sum in (2). Minimization over $a$ gives (1) since $H$ is bounded.

## 5. What cubic cancellation detects

Put $\omega=e^{2\pi i/3}$ and let $C$ count the terms with $\Omega(n-p)\equiv1\bmod3$. Then

$$
3C=S+2\operatorname{Re}(\bar\omega F(2\pi/3)).
$$

For **any** one of the three residues, (1) bounds its share by $1-2c/3$ after decreasing $c$ if needed. Consequently at least two different residues each occur at least $cS/3$ times. A zero share for one residue is still consistent with a modulus of $S/2$, attained by splitting the other two equally. Even positive mass in residue 1 can include products of four or more primes at this cutoff.

In fact even perfect uniformity of $X\bmod 3$ alone in (2) could not force a positive count in residue 1. For each $X$ there is at least one of $X+1,X+2$ outside that residue. Choosing only those options and splitting ties equally yields exactly half the mass on each other residue for uniform $X\bmod 3$. This example concerns the information retained by the two-choice bound.

For comparison, [the local criterion](LocalFactors.md) near the fourth-root cutoff handles the four-factor contribution. With its notation a sufficient estimate there would be
$\operatorname{Re}(\bar\omega F(2\pi/3))>(-1/2+44\delta^2)S$
on one of its intervals and classes, with $F$ restricted accordingly. This yields $C/S>29\delta^2$. The present argument uses a smaller cutoff and proves a gap from complete alignment. It leaves that one-sided estimate and individual Goldbach positivity open.
