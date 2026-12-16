# Individual tests with suppressed composite terms

For even $n\ge4$ define the polynomial
$$
P(t)=\sum_{p\le n-2,\ p\ {\rm prime}} t^{\Omega(n-p)-1}
=\sum_{j\ge0} A_j t^j,\qquad R=A_0.
$$
Thus $R$ is the ordered Goldbach count and $P$ can be evaluated by summing a completely multiplicative function and dividing by $t\ne0$. Use the [original conventions](Criterion.md)
$$
b=1+\lfloor\log_2 n\rfloor,\quad L=\lceil\log_2 b\rceil,\quad
D=16L,\quad z=(D+i)/D^2,\quad C_n=\operatorname{Im}((2D-i)P(z)).
$$
Write $\ell=\log\log n$, $\lambda=(\log 2)/16$ and $B_n=\mathfrak S(n)n/(\log n)^2$, with the singular series as in the [hybrid sieve estimate](Hybrid.md).

## A different projection of the same complex number

Consider
$$
H_n=\operatorname{Im}((D-i)P(z)),\qquad
H_n^+=\operatorname{Im}((D+D^{-1}-i)P(z)).
$$
In $H_n$ the weight of every semiprime is exactly zero, since $(D-i)z$ is real. The regularized version $H_n^+$ has weight $D^{-3}$ there. Both give weight $-1$ to primes. For **every** even $n\ge4$,
$$
H_n^+\le0\quad\Longrightarrow\quad R>0.
$$
For all sufficiently large even $n$ the same implication holds for $H_n$. For both projections $H$ we have
$$
\limsup_{2\mid n,\ n\to\infty}\frac{H+R}{B_n}
\le 3.75835\left(1+(\lambda-1)e^\lambda\right)<0.00364. \tag{1}
$$
Thus $R\ge0.00364 B_n$ suffices for both signs at all sufficiently large individual targets. These are modified signs. This bound does not imply the original $C_n\le0$.

To check the implication for $H_n^+$, the angle of $(D+D^{-1}-i)z^j$ at $1\le j\le3D$ lies between zero and three. It is increasing, with value below one through $j=D$. Thus the weights through $D$ are at least $D^{-3}D^{1-j}\ge D^{-D-2}$ by the first weight and $|z|\ge 1/D$. If $R=0$, the elementary prime and factor counts in [the original criterion](Criterion.md) give at least $n/(8\cdot 2^L)$ terms in this range. The absolute tail beyond $3D$ is at most $3Dn(2/D)^{3D+1}$. After multiplication by $D^{D+2}/n$ this is $6D^2(8/D^2)^D<1/(8\cdot 2^L)$ since $D=16L\ge32$. This proves strict positivity in the absence of a representation.

For $H_n$, weights are positive for $2\le j\le3D$. The [forced divisor estimate](ForcedFactors.md) applied to $d$ with $\Omega(d)=2$ gives at least $(0.369/2-o(1))B_n\ell^2$ distinct terms with $j=2$ or $3$. Their weights are asymptotic respectively to $D^{-2}$ and $2D^{-3}$. The same tail bound is $o(B_n/\ell)$. Hence
$$
\liminf_{2\mid n,\ n\to\infty}\ell(H_n+R)/B_n\ge0.369\lambda^3>0 .
$$
In particular this new sufficient sign too would imply a quantitative lower bound on the number of pairs.

For either projection the weight at each fixed $j\ge1$ is $(j-1+O_j(D^{-2}))D^{-j}$ by expansion. Its absolute value is at most $(2j+1)(2/D)^j$ by telescoping $(1+i/D)^j-1$. The fixed-level bound in [Hybrid.md](Hybrid.md) and the summable majorant from [Pointwise.md](Pointwise.md) give (1) on summing $\sum_{j\ge1}(j-1)\lambda^j/j!$. The numerical upper bound follows by using $\lambda<0.693148/16$ and the exponential series through degree five as a lower bound at that endpoint, since $1+(v-1)e^v$ is increasing for $v>0$.

## A hierarchy with an exact stopping rule

For even $k\ge2$ take the rational number
$$
G_k=\left.\frac{t^k}{(k-1)!}\left(\frac{d}{dt}\right)^{k-1}
\frac{P(t)}{t}\right|_{t=1/D}+\frac{P(1/D)}{4n}.
$$
Differentiating each monomial gives
$$
G_k=-R+\sum_{j\ge k}\binom{j-1}{k-1}D^{-j}A_j+\frac{P(1/D)}{4n}. \tag{2}
$$
The derivative of $t^{-1}$ supplies the minus sign. All other powers below $k$ disappear from the derivative. The regularizing term is strictly positive since $p=2$ occurs, and is at most $1/4$. In particular $G_k\le0$ implies $R>0$ at every target.

For fixed even $k$ the same sieve estimates give
$$
\limsup_{2\mid n,\ n\to\infty}\frac{G_k+R}{B_n}
\le 3.75835\sum_{j\ge k}\binom{j-1}{k-1}\frac{\lambda^j}{j!}
\le 3.75835 e^\lambda\frac{\lambda^k}{k!}.
$$
Indeed the binomial coefficient is bounded by $2^j$ for domination, and by $\binom jk$ for the last sum. For $k=4$ the final quantity is below $5.8\cdot 10^{-7}$, and for $k=6$ below $3.7\cdot 10^{-11}$, using $e^\lambda<1.045$.

There is also a bound uniform in $k$, with no asymptotic estimates. Each coefficient in the positive sum in (2) is at most
$$
\sum_{j\ge k}\binom{j-1}{k-1}D^{-j}=(D-1)^{-k}.
$$
Thus if $(D-1)^k\ge 2n$, the positive terms including the regularizer sum to at most $3/4$. At this order $G_k<0$ is **equivalent** to $R>0$. One may use the smallest even $k$ satisfying the inequality, of order $\log n/\log\log\log n$ as $n$ grows.

This last argument isolates the prime coefficient by controlling all other coefficients. It does not prove a negative sign at the stopping order. Nor may one take a fixed-order asymptotic estimate and send the order to infinity at a fixed target. A pointwise argument proving negativity independently of a lower bound on $R$ is still missing.
