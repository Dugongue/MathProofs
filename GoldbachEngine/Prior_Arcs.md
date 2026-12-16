# Simultaneous bounds for the two signed sums

Let $L=\log X$, $e(t)=\exp(2\pi it)$ and $I=[X/8,5X/8]$. Use $A,B,M$ from [the signed sieve](Prior_Signed.md) with either of its rows. The same conclusions below apply to the additional rows in Section 5. All implied constants may depend on fixed parameters. Define
$$
P(\alpha)=\sum_{p\in I}e(p\alpha),\qquad
W_*(\alpha)=\sum_{m\in I}W(m)e(m\alpha),\qquad
G_c(\alpha)=\sum_{j\in I}\lambda(j)e(j\alpha)\sum_{d\mid j}c_d ,
$$
where $p$ ranges over primes, $\lambda(j)=(-1)^{\Omega(j)}$, $|c_d|\ll1$ and $d\le X^\xi$ with $\xi<1/2$. The two coefficients are those of $P G_\alpha$ and $W_* G_\beta$ at frequency $n$, using the respective divisor weights of the signed sieve.

**Unconditional estimate.** Put $Q=\exp(L^{1/3})$. Use the possible exceptional conductor $r\le Q$ from [Theorem 1 on the first sum](Prior_First.md). For every fixed $D>0$, outside at most $O_D(XL^{2D+20}/Q)$ targets $X/2<n\le X$,
$$
|A(n)|+|B(n)|\ll_D X/L^D + XL^{12}(n,r)/r . \tag{1}
$$
Delete the last term if there is no exceptional character. Thus apart from the displayed number of exceptions, a Goldbach failure would require $r/(n,r)\le L^{15}$ for large $X$. Such integers belong to the union of multiples of $r/k$ for $k\mid r$, $k\le L^{15}$. This conclusion uses the positive margin of the signed sieve with $M\gg X/L^2$ and $D>2$. The structured set must be kept separate from the numerical exceptional count.

**Under GRH for Dirichlet $L$-functions**, for every fixed $D,\epsilon>0$, the number of targets where either sum exceeds $X/L^D$ in absolute value is
$$
O_{D,\epsilon}(X^{1-b+\epsilon}). \tag{2}
$$
Here $b$ is the lower exponent on the two larger primes in the triple. We use $1/3\le b<2/5$. For the last row in Section 5 this gives $0.613+\epsilon$ as exponent. These bounds concern the signed sums themselves. They are not claims of record bounds for the Goldbach exceptional set.

## 1. Minor arcs at two scales

For $Q\le Y\le X^b$ take the arcs around reduced $h/q$, $q\le Y$, of radii $Y/(qX)$ on the circle. They are disjoint for large $X$. On the complement,
$$
|P(\alpha)|+|W_*(\alpha)|\ll XL^6/\sqrt Y. \tag{3}
$$
Use Dirichlet approximation with denominator limit $\lceil X/Y\rceil$, so $Y<q\le 2X/Y$ and $|\alpha-h/q|\le1/q^2$. The classical Vinogradov–Vaughan bound for the von Mangoldt exponential sum is
$\ll (X/\sqrt q+X^{4/5}+\sqrt{Xq})L^4$
(see Iwaniec and Kowalski, *Analytic Number Theory*, Theorem 13.6, and [the Vaughan identity discussion in Helfgott](https://arxiv.org/pdf/1501.05438#page=27)). Partial summation at comparable endpoints and removal of prime powers give the estimate for $P$.

For $W_*$ count $m=uvw$ with $X^a\le u\le X^b<v,w$ in both orders and divide by two. Ties cost $O(X^{1-b})$ by summing $X/v^2$. Group $u,v$ together, leaving $w$ alone. The product $uv$ determines the two factors by their disjoint ranges. In dyadic blocks of scales $U,V$ one has $UV\asymp X$ and both scales $\gg X^b$. Cauchy–Schwarz, expansion in the second variable and the geometric sum over the interval left in the first give a squared bound
$$
\ll UV\left(U+\sum_{1\le l\le2V}\min(U,\|\alpha l\|^{-1})\right)
\ll UV\left(U+(1+V/q)(U+q\log q)\right).
$$
Indeed on consecutive blocks of length $\lfloor q/2\rfloor$ the points have spacing at least $1/(2q)$. Summing over the dyadic blocks proves (3).

Since $\int|G_c|^2\ll XL^3$ by the divisor square bound, Parseval bounds the sum of squared minor arc coefficients for both products by $O(X^3L^{15}/Y)$. This also holds for any measurable subset of those minor arcs. In particular the same estimate applies to the complement of the wider arcs of radius $Q/X$ with $q\le Q$ used in the first-sum theorem. With $Y=X^b$, this proves the exceptional bound in (2) for the minor part **unconditionally**.

## 2. Pointwise estimate on the narrow range of denominators

For the arcs $q\le Q$, $|\gamma|=|\alpha-h/q|\le Q/X$, the first-sum theorem gives the required pointwise estimate for $P G_c$. For the other product the same expansion works, with the prime integral replaced by a product integral. Indeed all factors of $m$ exceed $Q$. Expand $e(hm/q)$ on units in characters. For a character $\psi$ the sum twisted by $\psi(uvw)$ has the following three cases.

* For the principal character use the volume integral over $u,v,w$ with density $1/(\log u\log v\log w)$ and phase $e(\gamma uvw)$ on the indicated region.
* For a character induced by the exceptional $\chi$, use the same integral multiplied inside by $-(uvw)^{\beta_0-1}$ with $\beta_0$ its real zero.
* All other twists give error only.

In each case the error is $O_T(XQ^{-T})$ for every fixed $T$. To see this use the prime progression formula of [Section 1 of the first-sum argument](Prior_First.md) by partial summation in one variable at a time. Use both orders of the large primes with the factor $1/2$, absorbing the ties. For the two fixed variables the free one runs in an interval of scale $X$ divided by their product, at least a fixed power of $X$ whenever nonempty. Thus the exponential saving in $\sqrt L$ applies throughout, absorbing $1+Q$ from the phase, the character expansion and the reciprocal sums over the two other variables. This reasoning works whether those variables already use the continuous densities or still use primes. Both integrals are $\ll X/(1+X|\gamma|)$ by integration in the last variable followed by reciprocal integration in the others.

Consequently the same Gauss factors as in equations (4)–(6) of that argument apply. Only $q=rs$ with $s$ squarefree and coprime to $r$ can give a main term after multiplication by $G_c$. Summing over $h$ gives the same bounds $\sqrt r(s,n)$ and $(q,n)$ for the two phases. Integration and summation give
$$
\left|\int_{\mathfrak M}W_*G_c\,e(-n\alpha)\,d\alpha\right|
\ll XL^{12}(n,r)/r+O_T(XQ^{-T})
$$
at every target, with the same convention if $\chi$ is absent. Together with Section 1 this proves (1).

## 3. Character estimates under GRH

For (2) take $Y=X^b$ and work on the arcs of Section 1. Write $\alpha=h/q+\gamma$, $R_0=1+X|\gamma|$, so $qR_0\ll Y$. In this section a factor $X^\epsilon$ can absorb any fixed log powers by starting with a smaller exponent.

We give details of the GRH input. For $q\le X$, any character $\psi\bmod q$, $|t|\le X^{10}$, and a dyadic interval $J\subset[H,2H]$ with $H$ between fixed positive powers of $X$ and $X$, we use
$$
\begin{aligned}
\sum_{k\in J}\lambda(k)\psi(k)k^{it}&\ll_\epsilon H^{1/2}X^\epsilon,\\
\sum_{p\in J}\psi(p)p^{it}
&=\mathbf1_{\psi\ \mathrm{principal}}\int_J u^{it}\frac{du}{\log u}
+O_\epsilon(H^{1/2}X^\epsilon).
\end{aligned} \tag{4}
$$

Here is a derivation to specify uniformity. In $\Re s>1/2$ replace a principal $L(s,\psi)$ by $(s-1)L(s,\psi)/(s+1)$ and leave the others unchanged. Under GRH this gives a nonvanishing analytic function. Its logarithm, chosen bounded on $\Re s=2$, is $O_\eta(\log X)$ up to height $X^{32}$ on $\Re s\ge1/2+\eta$ by Borel–Carathéodory on discs centered at $2+i\tau$ of radius $3/2-\eta/2$. The needed polynomial growth follows by truncating the Dirichlet series at $X^{80}$, with the integral pole term for zeta and bounded character partial sums for nonprincipal characters. For principal characters omitted Euler factors cost at most a power of $X$. On $\Re s\ge1/2+2\eta$ up to height $X^{31}$ the logarithm is $o_\eta(\log X)$ by the three-lines bound between $1/2+\eta$ and $2$. More explicitly, at height $\tau$ multiply by $\exp((s-i\tau)^2)$ and apply the maximum principle on the rectangle cut at heights $\tau\pm\log X$, dividing by the geometric interpolation between $C_\eta\log X$ and a fixed constant. This yields $O_\eta((\log X)^{1-c_\eta})$ with $c_\eta>0$. Cauchy's estimate also controls the logarithmic derivative away from the pole.

Apply truncated Perron to $L(2s,\psi^2)/L(s,\psi)$ and $-L'(s,\psi)/L(s,\psi)$ with argument shifted by $-it$, starting at $1+1/\log X$, height $X^{25}$, using half-integer endpoints. The truncation error is negligible by summing the usual kernel error against coefficients bounded by $\log(2k)$. Move to $1/2+3\eta$. The estimates just proved give $O(H^{1/2+3\eta}X^{o(1)})$ for the integrals and the only residue is at $1+it$ for the principal prime sum. Partial summation removes the logarithm, and prime powers and endpoint changes are within (4). Choose $\eta$ sufficiently small in terms of $\epsilon$.

For the sharp interval and phase use the Fourier transform in $v=\log(k/X)$ of
$$
\mathbf1_{[\log(1/8),\log(5/8)]}(v)\,e(\gamma X e^v)
$$
convolved in $v$ with a smooth probability kernel of width $X^{-4}$. The replacement costs $O(X^\epsilon)$ in each original sum by the divisor bound, since only boundedly many integer endpoints are affected and the interior phase error is $O(X^{-4}Y)$. Denote the resulting transform by $K(t)$, with Fourier convention $e^{-itv}$. Its tail above $X^{10}$ is negligible to any power by the smoothing. We have
$$
\int |K(t)|\,dt\ll\sqrt{R_0}\log X,\qquad
\int\frac{|K(t)|}{1+|t|}\,dt\ll\frac{\log X}{\sqrt{R_0}},\qquad
\int\frac{|K(t)|}{(1+|t|)^2}\,dt\ll\frac{\log X}{R_0}.
$$
For $|t|\asymp R_0$ use the second derivative bound $O(R_0^{-1/2})$ when $R_0$ is large. Outside this range integration by parts gives $O((R_0+|t|)^{-1})$, with trivial bounds at bounded arguments. The smoothing multiplier is bounded by one. Integrating these bounds gives the three estimates.

## 4. Mean square on the larger arcs under GRH

First, (4) and multiplicative Parseval give
$$
\sum_{h\bmod q}^{*}|G_c(h/q+\gamma)|^2
\ll_\epsilon q X^{1+\xi+\epsilon} R_0 . \tag{5}
$$
For a proof, split $j=dv$, $a_0=(d,q)$, $t_0=(v,q/a_0)$, $v=t_0 w$, $q'=q/(a_0t_0)$. Then $w$ is a unit modulo $q'$. At fixed $d,t_0$ and Mellin frequency, the normalized root mean square over unit numerators $h$ is at most the largest character sum over $w$, by expanding the additive phase on the units modulo $q'$ as in [the first-sum argument](Prior_First.md). Its squared character coefficients sum to one and reduction of unit numerators is uniform. The phase multiplier $d/a_0$ is a unit modulo $q'$. By (4) this costs $\ll (X/(dt_0))^{1/2}X^\epsilon$ after restricting $dv$ to a slightly enlarged interval. Indeed $dt_0\le X^{\xi+b}$ with $\xi+b<1$. Use the triangle inequality over $t_0\mid q/a_0$, $d\le X^\xi$ and the Mellin integral. The first transform bound and $\sum_{d\le X^\xi}d^{-1/2}\ll X^{\xi/2}$ give (5).

Next both $F=P,W_*$ satisfy
$$
|F(h/q+\gamma)|\ll_\epsilon X^\epsilon
\left(X^{1-b/2}+\frac{X}{qR_0}\right). \tag{6}
$$
For $P$ this follows by character expansion and (4). The principal integral with coefficient $\mu(q)/\varphi(q)$ is bounded by integration by parts in the original variable. The error costs $\ll X^{1/2+\epsilon}\sqrt{qR_0}$ since the absolute character coefficients sum to at most $\sqrt q$. This fits because $b\le1/2$.

For $W_*$ work in dyadic boxes of scales $U,V,W_0$ for $u,v,w$ with $UV W_0\asymp X$. Allow both orders of $v,w$ and remove ties as before. Fix $u$ and use reduced denominator $q'=q/(u,q)$. Both $v,w$ exceed $q$, hence character expansion applies to their product. After Mellin inversion the two prime variables separate. In (4) the integral main terms have respective bounds $O(V/(1+|t|))$ and $O(W_0/(1+|t|))$ by integration by parts. The product of errors, summed over $u$, costs at most
$$
X^\epsilon U\sqrt{VW_0 q R_0}\ll X^{1-b/2+\epsilon},
$$
since $U\ll X^{1-2b}$. Terms with just one error use only the principal coefficient, of modulus at most one, and the second transform bound. They cost $\ll X^{1+\epsilon}(V^{-1/2}+W_0^{-1/2})\ll X^{1-b/2+\epsilon}$. For the two main terms use the third transform bound and
$$
\sum_{u\asymp U,\ u\ {\rm prime}}\frac1{\varphi(q/(u,q))}
\ll_\epsilon X^\epsilon U/q,
$$
by separating divisors of $q$ and bounding their number by $\tau(q)$. This yields (6).

Integrate $|F G_c|^2$ using (6). The first term costs $\ll X^{3-b+\epsilon}$ by Parseval for $G_c$ and disjointness. The other costs, by (5),
$$
\ll X^{3+\xi+\epsilon}\sum_{q\le Y}\frac1q
\int_{|\gamma|\le Y/(qX)}\frac{d\gamma}{1+X|\gamma|}
\ll X^{2+\xi+2\epsilon}.
$$
The latter exponent is smaller since $\xi+b<1$. Use Section 1 and Parseval again, absorbing log powers into $\epsilon$, to prove (2).

## 5. Two further choices of the weights

The [signed proof](Prior_Signed.md) gives $R\ge cM-A/2+B/4$ also for the following choices, with separate coefficients for each row.

| $a$ | $b$ | $\theta$ | $\sigma$ | $c$ | GRH exponent in (2) before $\epsilon$ |
|---:|---:|---:|---:|---:|---:|
| 0.092 | $1/3$ | 0.4999 | 0.4999 | 0.183 | $2/3$ |
| 0.085 | 0.387 | 0.499 | 0.499 | 0.003 | 0.613 |

The [rational enclosures](Prior_Tests.md) check the same integral margin $V-J/(2\sigma)$ as before. Both choices have $4<\theta/a<6$, $1<(\theta-b)/a<3$ and $a+2b<1$. The repeated-factor correction has exponent $\sigma+(1-a)/2<1$. The fixed gaps below one half permit the same ordinary distribution arguments. In the first new row it suffices that $2A-B<0.732M$. This threshold is attached to changed weights. Comparing it directly with the old numerical threshold would not measure the extent of pointwise cancellation.

The best exponent here controls only the **number** of exceptions under GRH, and only the minor part without GRH. Neither estimate rules out one exceptional even number. A uniform lower bound for the full prime-pair count does not follow.
