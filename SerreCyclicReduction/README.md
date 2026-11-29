# Large torsion obstructions to cyclic reduction of a fixed elliptic curve

For an elliptic curve $E/\mathbb Q$, let $K_m=\mathbb Q(E[m])$. The question is whether the number of good primes $p\le X$ for which $E(\mathbb F_p)$ is cyclic, divided by $\pi(X)$, always tends to

$$
\delta_E=\sum_{m\ge1}\frac{\mu(m)}{[K_m:\mathbb Q]} .
$$

**Status.** I found no unconditional proof of this formula for a general fixed non-CM curve. Below is an informal unconditional estimate for large torsion in that case and a sufficient zero-free hypothesis for the exact formula. Priority for these deductions has not been established.

## Prior work on the exact statement

Serre's conditional theorem gives this constant. Murty obtained the density unconditionally for CM curves. If all of $E[2]$ is rational, all good odd reductions contain the Klein four group and the constant is zero: terms for odd squarefree $m$ and $2m$ cancel since $K_{2m}=K_m$. Cojocaru's Theorem 1.2 gives the non-CM asymptotic, with an error term, assuming that the squarefree division-field zeta functions have no zeros in $\Re s>3/4$. [Cojocaru, Theorems 1.1 and 1.2 and the historical account](https://www.alinacarmencojocaru.com/cojocaru-JNT-2002.pdf) · [CM case](https://www.alinacarmencojocaru.com/cojocaru-TAMS-2003.pdf) · [Campagna and Stevenhagen on the series and its vanishing](https://doi.org/10.1007/s40993-023-00463-9)

Bhargava's October 2026 preprint obtains a positive lower density when $K_2\ne\mathbb Q$. It selects primes whose predecessor has a distinguished large prime factor. Its conclusion on p. 9 explicitly leaves the full inclusion–exclusion asymptotic unevaluated. [Bhargava, §§1 and 5](https://hexagonmath.org/pdf/2610.00699v1)

## An unconditional large-torsion estimate

Fix a non-CM curve. At good primes write

$$
E(\mathbb F_p)\simeq\mathbb Z/d_p\mathbb Z\times\mathbb Z/e_p\mathbb Z,\qquad d_p\mid e_p .
$$

Thus $d_p$ is the largest level of full rational torsion in the reduction, and $e_p$ is its exponent. For $x$ sufficiently large and $2<z\le 2\sqrt{x}$ put $Y=\max(1,8x/z^2)$. Then

$$
\#\{x<p\le2x:\ p\text{ good},\ d_p>z\}
\ \ll_E\ \frac{Y^{3/2}\log(2Y)}{\log x}. \tag{1}
$$

In particular, on a set of primes of relative density one the reduction contains a point of order $\gg p^{5/6}/\log p$. This assertion is for a single fixed curve, with no averaging over curves or zero-free hypothesis. It gives information about cyclicity by excluding prime divisors of $d_p$ beyond the same cutoff.

**Why an exceptional prime divides a fixed integer.** Write $\pi_p$ for Frobenius and $a_p$ for its trace. We may assume $p\ge5$. Hasse's bound and $d_p^2\mid\#E(\mathbb F_p)$ give $d_p<p$. Since $\pi_p-1$ kills $E[d_p]$, it factors through the separable isogeny $[d_p]$. Thus $\alpha=(\pi_p-1)/d_p$ is an endomorphism. In the supersingular case $a_p=0$ and $a_p\equiv 2\bmod d_p$ forces $d_p\mid 2$. In the ordinary case let $D_p<0$ be the discriminant of the geometric endomorphism order. The quadratic order $\mathbb Z[\alpha]$ is contained in it, giving

$$
|D_p|\le|\operatorname{disc}\mathbb Z[\alpha]|
=\frac{4p-a_p^2}{d_p^2}.
$$

Hence $d_p>z$ implies $|D_p|\le Y$. Deuring's lifting theorem gives a characteristic-zero CM lift with endomorphism ring of discriminant $D_p$. Let $H_D$ be the ring class polynomial of discriminant $D$, and write $j(E)=A/B$ in lowest terms. At a good prime $p$ this rational invariant is integral, so $p\nmid B$. The lifting theorem gives $p\mid N_{D_p}$ for $N_D=B^{\deg H_D}H_D(A/B)\in\mathbb Z$. Every $N_D$ is nonzero because $E$ is non-CM. These facts use the discriminant of the actual order, which can be nonfundamental. [Cojocaru–Fitzpatrick, §1, for the Frobenius order and its index](https://arxiv.org/pdf/2003.01253) · [Wang, §2, for CM lifting and class polynomials](https://arxiv.org/html/2608.17639v1)

**Height of the product.** Uniformly for $Y\ge1$,

$$
\sum_{0<|D|\le Y,\ D<0}\log |N_D|\ll_E Y^{3/2}\log(2Y), \tag{2}
$$

where the sum is over quadratic order discriminants. Choose one reduced primitive form $[a,b,c]$ in each class, with $|b|\le a\le c$. Its singular modulus has parameter $\tau=(-b+i\sqrt{|D|})/(2a)$. The Fourier expansion of $j$ and compactness away from the cusp on the standard fundamental domain give $\log\max(1,|A-Bj(\tau)|)\ll_E 1+\sqrt Y/a$. Across *all* the discriminants in the sum we have $a\le \sqrt{Y/3}$. For fixed $a$ there are $O(a)$ possible $b$ and $O(Y/a)$ possible $c$, by $4ac-b^2\le Y$. This gives $O(Y)$ triples for each $a$, even allowing imprimitive forms. Summing $O_E(Y(1+\sqrt Y/a))$ over $a$ proves (2). The product of the distinct exceptional primes divides the nonzero product of the $|N_D|$. Each prime contributes at least $\log x$, proving (1).

For $z=x^{1/6}\log x$, (1) is $O_E(x/(\log x)^3)$. On the complementary primes $e_p=\#E(\mathbb F_p)/d_p\gg x^{5/6}/\log x$ by Hasse. Summing dyadic intervals and using the prime number theorem gives the asserted relative density one.

## A sufficient hypothesis for the exact density

Fix a rational Weierstrass equation and, for each sufficiently large prime $\ell$, take a nonzero $\ell$-torsion point $P_\ell$. Set $L_\ell=\mathbb Q(x(P_\ell))$. **If each $\zeta_{L_\ell}$ has no nontrivial zero with $\Re s>5/6$, the exact density $\delta_E$ exists.** It even suffices to have this hypothesis outside a set $S$ of prime levels with $\sum_{\ell\in S}1/\ell<\infty$. This conclusion concerns natural density without a claimed effective error term. It uses only one torsion-coordinate field per large prime level.

For all large $\ell$, Serre's open image theorem gives the full group $\mathrm{GL}_2(\mathbb F_\ell)$. It acts transitively on nonzero vectors modulo sign. Consequently $n_\ell=[L_\ell:\mathbb Q]=(\ell^2-1)/2$. The logarithmic root discriminant of $L_\ell$ is $O_E(\log(2\ell))$, by the division-field bound and the tower discriminant formula. If $\ell\mid d_p$, Frobenius is the identity on $E[\ell]$, hence $p$ splits completely in both $K_\ell$ and $L_\ell$. Only this implication is needed. Also $\ell\mid p-1$ by the Weil pairing. [Division-field estimates and smoothed prime-ideal bound, Bhargava, Lemmas 7–8](https://hexagonmath.org/pdf/2610.00699v1)

Let $B_\ell(x)$ count such good $p$ in $(x,2x]$. Given the stated half-plane, the smoothed prime-ideal upper bound with a fixed nonnegative majorant of $[1,2]$ gives, outside $S$,

$$
B_\ell(x)\ll_E \frac{x}{n_\ell\log x}+
\frac{x^{5/6}\log(2\ell)}{\log x}.
$$

Indeed every completely split prime contributes at least $n_\ell\log x$ to the nonnegative prime-ideal sum. The explicit formula bounds the sum by $O(x+x^{5/6}(\log|\operatorname{disc} L_\ell|+n_\ell))$. This bound applies to the possibly non-Galois point-coordinate field as well.

Fix a prime-level cutoff $y$. To compare finite and infinite sieving, take

$$
z_-=\frac{x^{1/6}}{\log x},\qquad z_+=x^{1/6}\log x .
$$

* For $y<\ell\le z_-$ outside $S$, sum the displayed bound. After division by $x/\log x$, the main terms are $O_E(\sum_{\ell>y}\ell^{-2})$. The errors are $O_E(1/\log x)$ since $\sum_{\ell\le z_-}\log(2\ell)\ll z_-$.
* For $z_-<\ell\le z_+$ use $p\equiv1\bmod\ell$. Brun–Titchmarsh bounds the count per level by $O(x/(\ell\log x))$. The sum of prime reciprocals over this interval is $O(\log\log x/\log x)$ by partial summation and the prime upper bound. Thus the normalized count tends to zero. This interval is why the endpoint $5/6$ itself is admissible.
* For $\ell>z_+$ count the union directly by (1), since then $d_p>z_+$. For exceptional levels in $S$ one may instead apply Brun–Titchmarsh throughout $y<\ell\le\sqrt{2x}+1$; their normalized contribution is $O(\sum_{\ell\in S,\ell>y}1/\ell)$.

This proves that the upper relative density of primes with a missed obstruction tends to zero as $y\to\infty$. To pass from dyadic intervals to $p\le X$, sum the uniform large-$x$ bounds for fixed $y$ over the dyadic intervals above a fixed threshold; primes below the threshold contribute $o(\pi(X))$.

For fixed $y$, finite Chebotarev and inclusion–exclusion give the prime density of passing all levels $\ell\le y$ exactly as $\sum_{m\mid\prod_{\ell\le y}\ell}\mu(m)/[K_m:\mathbb Q]$. This step includes all intersections of division fields. The series converges absolutely: the open adelic image has fixed finite index $I$, so $[K_m:\mathbb Q]\ge |\mathrm{GL}_2(\mathbb Z/m\mathbb Z)|/I$. On squarefree $m$ the reciprocal orders have a convergent Euler product after summing their absolute values. The finite densities therefore tend to $\delta_E$. The tail just proved identifies that limit with the desired natural density.

## The remaining range

Cureton and Thorner's 2026 preprint states the zero-free half-plane $\Re s>31/32$ for every number field. In the same prime-ideal estimate that controls the sum only up to $x^{1/32}/\log x$. The unconditional large-torsion argument begins near $x^{1/6}$. Brun–Titchmarsh handles the logarithmic transition at either endpoint, but the sum of reciprocal primes across the fixed power interval from $x^{1/32}$ to $x^{1/6}$ tends to $\log(16/3)$, a positive constant. This yields no vanishing upper bound there. I found no estimate that controls this middle range unconditionally for the full set of primes of a fixed non-CM curve. [Cureton–Thorner, Theorem 1.1](https://hexagonmath.org/2610.00200?version=2) · [Bhargava, Proposition 9 and §5](https://hexagonmath.org/pdf/2610.00699v1)
