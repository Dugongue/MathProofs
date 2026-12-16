# Higher prime filters in the presence of a real zero

A close real zero has different effects on the prime and composite coefficients of the same polynomial. The difference depends on the reciprocal mass of prime nonresidues. We keep this parameter in the major arc calculation and obtain a formula for each fixed-order sign test outside a set of power-saving size. The error tolerance is fixed before the power saving is chosen.

## Statement

For even $X/2<n\le X$ write $A_j(n)$ for the number of primes $p\le n-2$ for which $\Omega(n-p)=j+1$, counting factors with multiplicity. Put $R=A_0(n)$, $\ell=\log\log X$ and

$$
g(d)=\prod_{p\mid d,\ p>2}\frac{p-1}{p-2},\quad
\mathfrak S(n)=2g(n)\prod_{p>2}(1-(p-1)^{-2}),\quad
B_n=\mathfrak S(n)n/(\log n)^2 .
$$

Here and below $p$ in a product denotes a prime. Use the [filters](Filters.md) at $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$, in particular

$$
G_k=-R+\sum_{j\ge k}\binom{j-1}{k-1}D^{-j}A_j(n)
+\frac1{4n}\sum_{j\ge0}D^{-j}A_j(n)
$$

for even $k\ge2$. Define
$$
\lambda=\frac{\log2}{16},\qquad
F_k(t)=-1+\sum_{j\ge k}\binom{j-1}{k-1}\frac{t^j}{j!}.
$$

**Theorem.** Fix a tolerance $\epsilon>0$ and an integer $J\ge1$. There are $\theta,\delta>0$ such that the following holds for all sufficiently large $X$. Take $Q=X^\theta$. Among primitive Dirichlet characters of conductor at most $Q$ there is at most one real zero $\beta>1-c/\log Q$ for a sufficiently small absolute $c>0$. If present let $\chi$ denote its primitive real character and $r$ its conductor. Define

$$
m=\frac1\ell\sum_{p\le X}\frac{\chi(p)}p,\qquad
\eta=(1-\beta)\log X,\qquad
h_n=H_r(n)e^{-2\eta}.
$$

Here $H_r(n)$ is the signed factor from [the exceptional-set estimate](SparseSign.md). Start with $\chi(-1)$. For each odd prime $p\mid r$ missing from $n$, multiply by $-1/(p-2)$. If $2^b\parallel r$, $b\ge2$, multiply by $1,-1,0$ according as $2^b\mid n$, $2^{b-1}\parallel n$, or $2^{b-1}\nmid n$. In the absence of a zero set $h_n=m=0$.

Apart from $O_{\epsilon,J}(X^{1-\delta})$ even targets on this scale, we have simultaneously

$$
\left|\frac{A_j(n)}{B_n\ell^j/j!}-(1+h_n m^j)\right|\le\epsilon
\qquad(0\le j\le J), \tag{1}
$$

$$
\left|\frac{G_k}{B_n}-F_k(\lambda)-h_n F_k(\lambda m)\right|\le\epsilon
\qquad(k\ge2\text{ even}). \tag{2}
$$

Use $m^0=1$. Formula (2) is an absolute approximation. Its error can exceed the main term for high order or near cancellation. The same assertion holds for $H_n,H_n^+$ with $F_k(t)$ replaced by $(t-1)e^t$.

In particular on a class with $H_r(n)=-1$, the predicted value in (2) is
$F_k(\lambda)-e^{-2\eta}F_k(\lambda m)$.
For any fixed $k$, if $m$ stays bounded below 1, this is strictly positive for small enough $\eta$. We make the implication precise after the proof.

## A small coefficient on the second prime

We give the modification to the character argument in [SparseSign.md](SparseSign.md), including the estimates needed for uniformity in that coefficient. Fix $J$, enlarging it later for the filter tails. Given any $\rho_0>0$, choose small parameters in the order
$\tau,\theta,\sigma>0$. Constants may depend on $J$ and on these fixed parameters. For $d\le X^\sigma$, $\Omega(d)\le J$ and $(d,nr)=1$ (use $r=1$ when absent), let $R_d(n)$ count pairs of primes $p,q$ with $p+dq=n$. We claim, off a common set of $O(X^{1-\delta})$ targets,

$$
\left|\frac{R_d(n)}{B_n g(d)/d}-(1+h_n\chi(d))\right|\le\rho_0. \tag{3}
$$

When no character is present omit the correction. It suffices to prove this for $r\le\sqrt Q$ and to show that both the correction and its arithmetic approximation are negligible off an allowed set when $r>\sqrt Q$.

Take smooth $0\le W\le1$ supported in $(\tau/2,1)$ and equal to one on $[\tau,1-\tau]$. Form
$$
P_d(\alpha)=\sum_{t\ge1}\Lambda(t)W(dt/X)e(dt\alpha),\quad
J_s(b)=\int_0^\infty W(t/X)t^{s-1}e(bt)\,dt,
$$
where $\Lambda$ is the von Mangoldt function and $e(t)=\exp(2\pi i t)$. Use $P_1P_d$ with arcs $a/l+b$, $(a,l)=1$, $l\le Q$, $|b|\le Q/X$. Off the arcs $|P_1|\ll_W X^{1-\nu}$ for some $\nu>0$ by [the prime minor arc bound](https://terrytao.wordpress.com/2015/03/30/254a-notes-8-the-hardy-littlewood-circle-method-and-vinogradovs-theorem/) as in the cited proof. Parseval gives $\int|P_d|^2\ll (X/d)\log^2 X$. Hence the minor arc coefficient exceeds $X^{1-\nu/4}/d$ in magnitude for at most $O(d X^{1-3\nu/2}\log^2 X)$ targets. Summing over $d$ still gives a power saving if $\sigma<\nu/4$.

For primitive $\psi$ of conductor $s\le Q$ the character sum
$$
\sum_t\Lambda(t)\psi(t)W(dt/X)e(dtb)
=\mathbf1_{s=1}d^{-1}J_1(b)
-\mathbf1_{\psi=\chi} d^{-\beta}J_\beta(b)+E_{\psi,d}(b)
$$
satisfies, for any fixed $\epsilon_1>0$ and sufficiently small $\theta$,
$$
\sum_{\psi}\|E_{\psi,d}\|_{L^2(|b|\le Q/X)}
\le \epsilon_1\sqrt X/d. \tag{4}
$$

In detail use the smoothed explicit formula from the primitive character argument of [SparseSign.md](SparseSign.md) at scale $X/d$ and frequency $db$. Each zero $w$ contributes $d^{-w}J_w(b)$. Its norm is $\ll_W (\sqrt X/d)(X/d)^{\operatorname{Re}w-1}$. By [Landau–Page](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) and the [Thorner–Zaman log-free density estimate, Theorem 1.2](https://arxiv.org/pdf/1906.07717#page=3), zeros of height at most $Q^4$ other than the possible exceptional one have $1-\operatorname{Re}w\ge c/\log Q$, and their aggregate count with $1-\operatorname{Re}w\le t$ is $\ll Q^{Ct}$. Grouping in strips of width $c/\log Q$, the normalized cost is bounded by a constant depending on $W$ times
$$
\sum_{j\ge1}\exp(C(j+1)c-jc/(2\theta)),
$$
since $X/d\ge\sqrt X$. This tends to zero with $\theta$. The contour remainder and higher zeros cost $O_W(1+(X/d)Q^{-25})$ per character by the same integration by parts, since $(X/d)|db|\le Q$. Multiplying by $O(Q^2\sqrt{Q/X})$ makes this $o(\sqrt X/d)$ for small $\theta,\sigma$. This proves (4).

## Arithmetic weights for the two frequencies

For a modulus $l$ use the character transform
$$
U_l(\psi,a)=\sum_{u\bmod l,\,(u,l)=1}\overline{\psi(u)}e(au/l).
$$
The pair of primitive characters $\psi,\xi$ has weight
$$
K_l=\frac1{\phi(l)^2}
\sum_{a\bmod l,\,(a,l)=1}
U_l(\psi,a)U_l(\xi,da)e(-na/l),
$$
zero unless both conductors divide $l$. Here $\phi$ is Euler's totient. This follows by character orthogonality for the two prime sums. Omitting terms whose bases divide $l$ in passing to primitive characters costs $O(\log^2 X)$ in either sum, hence $O(Q^3\log^3 X)=o(X/d)$ integrated in the product.

Uniformly in both characters,
$$
\sum_l |K_l|\ll_J\mathfrak S(n). \tag{5}
$$
Indeed the weights factor by the Chinese remainder theorem, and away from primes dividing $d$ the proof of (3) of [SparseSign.md](SparseSign.md) applies verbatim, since a unit multiplier $d$ changes the second Gauss sum only by a character value. For $p\mid d$ let $t$ be its exponent there and $p^b$ the local modulus with $b>0$. The first Gauss sum is nonzero only if $\psi$ has local conductor $p^b$, or $b=1$ and the local character is trivial. Thus at most one positive $b$ occurs. Its magnitude is at most $p^{b/2}$. The second sum at $da$ is a fixed constant of magnitude at most $\phi(p^b)$ times $\xi(a)$ for unit $a$. The remaining frequency sum has magnitude at most $p^{b/2}$ since $p\nmid n$. These unit-frequency bounds follow by summing over lifts for imprimitive characters and by Parseval for primitive ones. Thus the absolute positive-exponent term is at most $p^b/\phi(p^b)\le2$. With at most $J$ such primes this proves (5).

Cauchy–Schwarz, (4) and (5) now bound the integrated error terms by $O_{J,W}(\epsilon_1+\epsilon_1^2)X\mathfrak S(n)/d$. The pole and exceptional transforms have norms $\ll_W\sqrt X/d$. Their products against the corresponding first transforms can be integrated over the whole line with negligible tail by smoothness.

For the principal pair at $p\mid d$, the local term with modulus $p$ is $1/(p-1)$, since the two Gauss sums are $-1,p-1$ and $p\nmid n$. Including the empty term, the ratio to the usual local singular series factor $1-1/(p-1)^2$ is $(p-1)/(p-2)$, since $d$ is odd. The same replacement applies to the exceptional pair, as $(d,r)=1$. At primes dividing $r$ the second exceptional Gauss sum gains the multiplier $\chi_p(d)$, with product $\chi(d)$. Thus the full signed products for the principal and exceptional pairs are
$$
\mathfrak S(n)g(d),\qquad \mathfrak S(n)g(d)\chi(d)H_r(n),
$$
respectively. The mixed terms are $o(\mathfrak S(n)g(d))$ even in absolute sum, since at each prime dividing $r$ their factors are zero or at most $p/(p-1)^2$ and $r$ tends to infinity.

For clarity, at primes outside the conductors the signed terms of positive exponent are supported at exponent one and have magnitude $1/(p-1)$ at $p\mid nd$, $1/(p-1)^2$ otherwise. Thus the absolute tail on products greater than $Y$ is $O_\alpha(Y^{-1/4}(nd)^\alpha)$ for every $\alpha>0$, by multiplying by the one-quarter power of the product and using the convergent Euler factors away from $nd$. Ramified factors have total absolute product $O(\mathfrak S(n))$ by the same local bounds as in (5). For $r\le\sqrt Q$ this justifies extension to full products by taking $Y=\sqrt Q$ and $\alpha$ small enough. If $r>\sqrt Q$, discard targets with $(n,r)>Q^{1/4}$, numbering $O(XQ^{-1/4}\tau_0(r))$ with $\tau_0$ the divisor function. Otherwise $|H_r(n)|=o(1)$ since either the factor at 2 vanishes or the missing odd prime divisors of $r$ have product at least $r/(2(n,r))$, and $1/(p-2)\le p^{-1/2}$ for $p\ge5$. The truncated exceptional weight is negligible too, since the absolute product at unramified primes is bounded by a constant times the signed product there.

Fourier inversion for the principal transforms gives $I_n/d$, where
$I_n=\int W(t/X)W((n-t)/X)\,dt=n+O(\tau X)$.
For the exceptional transforms the ratio to this integral is
$(1+o_W(1))d^{1-\beta}X^{2\beta-2}=e^{-2\eta}+O(\sigma)+o_W(1)$,
using $0\le\log d/\log X\le\sigma$ and $\sup_{y\ge0} ye^{-y}<\infty$.

It remains to remove smoothing. Prime powers of exponent at least two contribute $O(\sqrt X\log^3 X)$ for each $d$, negligible on our scale. On the support, the two logarithms have product $(\log X)^2(1+O(\sigma)+o_W(1))$. Pairs missed or downweighted have $p$ or $dq$ within $\tau X$ of an endpoint $0,X$. On each corresponding interval for $q$ of length at most $\tau X/d$, the elementary upper sieve in [Pointwise.md, equation (2)](Pointwise.md) bounds their number by
$$
O\left(\tau B_n g(d)/d\right)
$$
with absolute constant for every fixed small $\tau$ and large enough $X$. Indeed use length $Y=\tau X/d$ for the sieve, retaining the forbidden class counts for $q(n-dq)$, since a translated interval has the same residue count error. Prime values at most $Y^{1/10}$ cost $O(Y^{1/10})$ as before. Here $\log Y\ge(\log X)/2$ for small $\sigma$ and large $X$. First choose $\tau$ small, then $\epsilon_1$ small for this bump, then $\theta$ and finally $\sigma$ small. All normalized errors can thus be put below $\rho_0$, proving (3).

## Recovering the coefficients and signs

For each outcome of $A_j$ write $n-p=dq$ with $q$ the largest prime factor. Ignore $p\mid n$ and $n-p<\sqrt n$, costing $O(\sqrt n+\log n)$ in total. Then $(d,n)=1$. For fixed $j\ge1$ the outcomes with $d>X^\sigma$ cost $O_{j,\sigma}(B_n(1+\ell)^{j-1})$ by the largest-prime argument of [Pointwise.md](Pointwise.md), since one factor of $d$ exceeds $X^{\sigma/j}$. Among smaller $d$, those sharing a prime with $r$ cost
$O_j(B_n(1+\ell)^{j-1}\log(2\ell))$
by the same sieve bound and $\sum_{p\mid r}g(p)/p=O(\log(2\ell))$, splitting at $\log X$. For the rest $q>d$ automatically when $n-p\ge\sqrt n$ and $\sigma<1/5$. Summing $R_d(n)$ over these $d$ thus recovers the retained counts, up to $O(X^{1/2+\sigma})$ extra pairs at $n-p<\sqrt n$. For $j=0$ just use $d=1$.

For either $\xi=1$ or $\xi=\chi$,
$$
\sum_{\substack{d\le X^\sigma,\ (d,nr)=1\\\Omega(d)=j}}\frac{\xi(d)g(d)}d
=\frac1{j!}\left(\sum_{p\le X}\frac{\xi(p)}p\right)^j+o_{j,\sigma}(\ell^j).
$$
For $j=0$ both sides are one. For positive $j$ expand the ordered power. Repetitions for $j\ge2$ cost $O_j((1+\ell)^{j-2})$ by summing prime reciprocal squares. A factor dividing $nr$ or exceeding $X^{\sigma/j}$ costs $O_{j,\sigma}((1+\ell)^{j-1}\log(2\ell))$ by the prime harmonic sum. Replacing $1$ by $g(p)$ costs $O_j((1+\ell)^{j-1})$ since $\sum_p(g(p)-1)/p$ converges. These are absolute errors, so no lower bound on $|m|$ is required. Now (3) with small enough $\rho_0$ proves (1).

For (2), first choose a finite cutoff $J'$ depending on $\epsilon,J$. Uniformly in $k$, the coefficients of the positive terms before regularization are bounded by $(2/D)^j$. By [Pointwise.md, equation (3)](Pointwise.md) the tails divided by $B_n$ are bounded by a constant times $\sum_{j>J'}(j+1)^2 4^{-j}+o(1)$, reinstating its discarded terms trivially. The same applies with an extra polynomial factor for $H_n,H_n^+$. The regularizer is at most $1/4$. In the predicted series $|m|\le1+o(1)$, so the factorial tails are also uniformly small. Apply (1) through $J'$ with a sufficiently small tolerance. Since $\ell/D\to\lambda$, the finite sums converge to the stated expressions up to that tolerance. For the two projections use their fixed-level weights $(j-1+O_j(D^{-2}))D^{-j}$ and $\sum_{j\ge0}(j-1)t^j/j!=(t-1)e^t$. This proves the theorem.

## A conditional consequence on represented targets

Fix $0<\alpha<1$ and any finite list of even orders. There are constants $A>1$ and $c_\alpha>0$, also depending on that list, with the following consequence. Suppose a primitive real character of large conductor $r$ has a real zero satisfying
$$
(1-\beta)\log r<c_\alpha,\qquad
\sum_{p\le r,\ \chi(p)=-1}\frac1p\ge\alpha\log\log r.
$$
Assume $\chi(-1)=-1$, or $3\mid r$, or $4\mid r$. At $X=r^A$ there is a residue class modulo $r$ on which a proportion tending to one of the even $X/2<n\le X$ have **all the listed $G_k$ positive, both projections positive, and $R(n)>0$**.

Indeed use the class of zero if $\chi(-1)=-1$, otherwise the class of $r/3$ if $3\mid r$, and otherwise the class of $r/2$. By the local formula $H_r(n)=-1$ there. For every fixed $A$ the prime harmonic sum implies $-1-o(1)\le m\le1-2\alpha+o(1)$. For each of our functions $F$, the difference $F(\lambda)-F(\lambda t)$ is strictly positive on $[-1,1-\alpha]$. All nonconstant coefficients are nonnegative with positive coefficients at consecutive degrees, so at least one odd degree gives strictness even at $-1$. Compactness gives a common positive minimum. Choose $\epsilon$ smaller than one quarter of it, then obtain $\theta,\delta$ from the theorem. Take $A$ large enough that $A\theta>2$, $A\delta>1$ and $A\delta_0>1$, where $\delta_0$ is the absolute Goldbach exception exponent of [Montgomery and Vaughan, as stated in Theorem 5.1 of Bhowmik and Grimmelt](https://arxiv.org/pdf/2607.27282#page=17). Finally choose $c_\alpha$ small enough that the character qualifies under Landau–Page and the change to $e^{-2\eta}F(\lambda m)$ with $\eta<A c_\alpha$ costs less than another quarter of the minimum. The class contains $\gg X/r$ even targets. Both the exceptional set in (2) and the nonrepresented set are $o(X/r)$. This proves the assertion.

Thus a proof of any one fixed uniform sign would force the reciprocal mass of prime nonresidues to be $o(\log\log r)$ along any such sequence of character types with $(1-\beta)\log r\to0$. We do not establish existence of the stipulated zeros or prime nonresidue bias. Even off that possible progression the estimates allow isolated failures and leave Goldbach unresolved.
