# A pointwise bound for the composite contribution

For even $n\ge4$ let $A_j$ count primes $p\le n-2$ with $\Omega(n-p)=j+1$, counting prime factors with multiplicity. Thus $R=A_0$ counts ordered Goldbach representations. Put

$$
L=\log n,\quad \ell=\log L,\quad
\mathfrak S(n)=2\prod_{p>2}(1-(p-1)^{-2})\prod_{p\mid n,\ p>2}\frac{p-1}{p-2},\qquad
B_n=\mathfrak S(n)n/L^2 .
$$

Here $p$ in products denotes a prime. With $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$, $z=(D+i)/D^2$, $w_j=\operatorname{Im}((2D-i)z^j)$, the phase is $C_n=\sum_{j\ge0}w_j A_j$. Let $\lambda=(\log 2)/16$ and $\kappa=(1-2\lambda)e^\lambda$.

**Theorem.** As $n$ increases through **all** even integers,

$$
-o(1)\le\frac{C_n+R}{B_n}\le4(1-\kappa)+o(1).
$$

The upper constant is about $0.184823$. Thus $R\ge0.185 B_n$ suffices for strict negativity at all sufficiently large even targets. A large sign exception would have fewer than $18.5\%$ of the predicted ordered count. The argument gives no corresponding lower estimate for $R$ at such a target. On the [density-one family](Prior_TypicalSign.md) the normalized composite contribution tends to $1-\kappa$.

## Removing the largest prime

For every fixed $j\ge0$ we will prove

$$
A_j\le (4+o_j(1)) B_n\ell^j/j!. \tag{1}
$$

Discard $p\mid n$ and $n-p<\sqrt n$, of total size $O(L+\sqrt n)$ over all levels. Write $n-p=dq$ with $q$ the largest prime factor. Then $(d,n)=1$, $\Omega(d)=j$, and $Y=n/d\ge q\ge n^{1/(2j+2)}$. Write $g(d)=\prod_{p\mid d,\ p>2}(p-1)/(p-2)$. We first use the rough bound

$$
\#\{q\le Y:q,\ n-dq\text{ prime}\}\ll \mathfrak S(n)g(d)Y/(\log Y)^2 . \tag{2}
$$

Here is the sieve calculation used twice below. For squarefree divisor tests of multiplicative main density $f(e)$ on the sieving primes, $0<f(p)<1$, put $b(p)=f(p)/(1-f(p))$ extended multiplicatively on squarefree products. Let $G=\sum_{e\le Z}b(e)$ there, including one. Majorize survivors by the square of the divisor sum with coefficients $\theta_e$ supported on those indices, $\theta_1=1$. The main term for population $U$ can be taken as $U/G$. Indeed

$$
\sum_{e,r}\theta_e\theta_r f([e,r])=
\sum_{s\le Z}\frac{1}{b(s)}
\left(\sum_{s\mid e}\theta_e f(e)\right)^2
$$

by expanding $1/f((e,r))$ over common divisors. Set the inner sum to $\mu(s)b(s)/G$ and invert. This gives $\theta_1=1$ and $|\theta_e|\le b(e)/f(e)=\prod_{p\mid e}(1-f(p))^{-1}$ by bounding the sum over multiples of $e$. The population error for the least common multiple $[e,r]$ gets weight $|\theta_e\theta_r|$.

For (2) sieve integers up to $Y$ with $Z=Y^{1/10}$ by odd primes dividing $q(n-dq)$. The forbidden class count is $\nu_p=2-[p\mid nd]$, giving $f(p)=\nu_p/p$. By the Chinese remainder theorem errors per modulus $[e,r]$ are at most $er$. Since $|\theta_e|\le e$ this costs $O(Z^6)$ in total. Prime values at most $Z$ cost $O(Z)$. For small fixed $\sigma>0$, at least half the expanded mass of $\prod_{2<p\le Z^\sigma}(1+b(p))$ lies on products at most $Z$. Under its probability weights the expected log of the product is $\sum f(p)\log p\ll\sigma\log Z$ by the prime number theorem. Thus $G\gg(\log Y)^2/(\mathfrak S(n)g(d))$ by Mertens' formula, expanding log factors to first order. Bounded $Y\ge2$ is covered by increasing the constant.

After the initial discards, (2) bounds the remaining $A_j$ by

$$
O\left(B_n(j+1)^2(\ell+O(1))^j\right) \tag{3}
$$

uniformly in $j$, using ordered prime factors and $\sum_{p\le n}g(p)/p=\ell+O(1)$. For fixed $j\ge1$ the part with $d>n^\delta$ for fixed $0<\delta<1/8$ costs $O_{j,\delta}(B_n(1+\ell)^{j-1})$. At least one prime factor exceeds $n^{\delta/j}$ and its reciprocal sum is bounded. For $j=0$ this part is empty.

## Averaging the sieve errors for small divisors

For $d\le n^\delta$ coprime to $n$, count first primes $p\le n$ with $p\equiv n\bmod d$. Sieve $(n-p)/d$ by primes not dividing $n$, using $Z=n^{1/4-\delta}$. A prime quotient at most $Z$ costs at most $Z$ cases per $d$. The divisor condition for $e$ is the single reduced class $n\bmod de$. The population main term is $\operatorname{Li}(n)/\varphi(d)$, where $\varphi$ is Euler's function. The densities for squarefree $e$ coprime to $n$ are

$$
f(e)=\varphi(d)/\varphi(de),\qquad
f(p)=\begin{cases}1/p&p\mid d,\\1/(p-1)&p\nmid nd.\end{cases}
$$

Use the [Bombieri–Vinogradov theorem](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) in its prime-counting form, obtained by partial summation. With $E(m)$ the maximum over reduced classes of the absolute error from $\operatorname{Li}(n)/\varphi(m)$, we have $\sum_{m\le n^{1/2-\delta}}E(m)\ll_{\delta,A}n/L^A$ for each fixed $A$. Here $m=d[e,r]\le n^{1/2-\delta}$. Its multiplicity and absolute weights together are at most $\tau(m)^7$, since each of $d,e,r$ divides $m$ and $|\theta_e|\le3^{\omega(e)}\le\tau(e)^2$, where $\tau$ counts divisors and $\omega$ counts distinct prime factors. Thus the error summed over all small $d$ is $O_{\delta,A}(n/L^A)$ by Cauchy–Schwarz. Indeed $E(m)\ll n\tau(m)/m$ trivially and $\sum_{m\le n}\tau(m)^{15}/m\ll L^{O(1)}$ by an Euler product, so we can increase the saving exponent first.

We need the leading term of $G$ uniformly. Set $b(p)=0$ at primes dividing $n$ and $b(p^k)=0$ for $k\ge2$, using the displayed densities at all other primes. Write $b$ as the Dirichlet convolution of $m\mapsto1/m$ with $h$. The local polynomial of $h$ is $(1+b(p)T)(1-T/p)$. Away from $p\mid n$ its two nonconstant coefficients are $O(p^{-2})$ uniformly. At $p\mid n$ the polynomial is $1-T/p$. Thus

$$
G=\log Z\prod_p (1+b(p))(1-1/p)
+O\left(\sum_m |h(m)|(1+\log m)\right).
$$

This follows by the harmonic sum estimate, using $\log Z\le\log m$ for omitted $m>Z$. The error is $O((1+\ell)^2)$. Indeed $\prod_{p\mid n}(1+1/p)\ll 1+\ell$ and $\sum_{p\mid n}\log p/p\ll1+\ell$ by splitting at $\log n$ and using $\sum_{p\mid n}\log p\le\log n$ above it. The main product is

$$
\frac1{\mathfrak S(n)}
\prod_{p\mid d}\left(1-\frac1{(p-1)^2}\right).
$$

It is $\gg 1/(1+\ell)$ because $d$ is odd and $\mathfrak S(n)\ll 1+\ell$. Consequently the main term dominates uniformly. After multiplication by $1/\varphi(d)$, the reciprocal product becomes exactly $\mathfrak S(n)g(d)/d$.

The upper bound from small $d$ is therefore

$$
\left(\frac1{1/4-\delta}+o(1)\right) B_n
\sum_{\substack{d\le n^\delta\\\Omega(d)=j\\(d,n)=1}}\frac{g(d)}d+o(B_n).
$$

For fixed $j$ the sum is at most $(1+o_j(1))\ell^j/j!$. For distinct factors expand the ordered power and divide by $j!$. Terms with repetitions cost $O_j((1+\ell)^{j-2})$ for $j\ge2$ by summing reciprocal squares. For $j=0$ the sum equals one. Letting $\delta$ tend to zero after the limit in $n$ proves (1).

## Reassembling the sign

The discarded counts have negligible total weight since the weights are bounded. For each fixed $j\ge1$ we have $w_j=(2j-1+O_j(D^{-2}))D^{-j}$ by binomial expansion, and uniformly $|w_j|\le(2j+1)(2/D)^j$ by telescoping $(1+i/D)^j-1$. Since $\ell/D\to\lambda$, (3) majorizes the normalized absolute tail by the tail of a convergent series with terms $O((j+1)^3(1/4)^j)$ for sufficiently large $n$. The fixed positive levels give the lower bound in the theorem. For the upper bound apply (1) and sum

$$
4\sum_{j\ge1}(2j-1)\frac{\lambda^j}{j!}
=4(1+(2\lambda-1)e^\lambda).
$$

This is the claimed pointwise threshold, with no exceptional set in the upper estimate.
