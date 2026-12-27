# Simultaneous reduction of cyclic codes to a common shorter length

We seek linear cyclic codes over one fixed finite field with rate and relative minimum distance bounded away from zero at unbounded lengths. We give a reduction preserving the field, with a gain in the product of the parameters, and two-sided estimates for combining the shorter codes. The remaining lengths include all square-free lengths coprime to the characteristic.

See [Evra, Kowalski and Lubotzky on Fourier support](https://arxiv.org/abs/1703.01080) and [Martínez-Pérez and Willems on length reductions](https://www.researchgate.net/publication/3085711_Is_the_class_of_cyclic_codes_asymptotically_good). First suppose $\gcd(n,q)=1$. Put
$$
 b=\operatorname{lcm}(\operatorname{rad}(n),\gcd(4,n)),\quad
 e=\operatorname{ord}_b(q),\quad c=\gcd(n,q^e-1),\quad D=n/c
$$
with order one at modulus one. In particular $b\mid c$. The order of $q$ modulo $c$ is exactly $e$, so applying this reduction again leaves $c$ fixed.

**Theorem.** Every nonzero cyclic code $C$ over $\mathbb F_q$ of length $n$, rate $R$ and relative distance $\delta$ gives cyclic codes $B_h$ over the same field, all of length $c$, indexed by $h\mid D$. Omit zero codes in extrema. Writing $R_h,\delta_h$ for their parameters,
$$
 R=\frac1D\sum_{h\mid D}hR_h,\qquad R_h\le\frac{\varphi(h)}h,\qquad
 \min_h\frac{\delta_h}{h\,2^{\omega(h)}}\le\delta\le\min_h\frac{\delta_h}{h},
 \tag{1}
$$
where $\omega$ counts distinct prime factors. For some $h$,
$$
 R_h\delta_h\ge\frac{D}{\tau(D)}R\delta,\qquad
 R\le \frac1D\sum_{\substack{h\mid D\\h\le1/\delta}}\varphi(h).
 \tag{2}
$$
Here $\tau$ counts divisors. The product estimate follows by summing $hR_h\delta\le R_h\delta_h$. The rate estimate follows by dropping inactive layers. Thus $D\le(1+\delta^{-1})^2/(2R)$ by summing all integers up to $\delta^{-1}$.


## The common shorter codes

Over a splitting field the code is spanned by characters $t\mapsto\zeta^{xt}$ for $x$ in a set $S\subseteq\mathbb Z_n$, with $\zeta$ a primitive $n$th root. This follows by diagonalizing the shift with its distinct eigenvalues. The support is stable under multiplication by $q$. Conversely a stable support gives a code over the base field since the projector onto it commutes with coefficient Frobenius. Extension of scalars preserves minimum distance by expanding in a field basis and taking a nonzero component.

The powers of $q^e$ modulo $n$ are precisely the $D$ residues $1+cj$. At each prime $\ell\mid n$ the valuation of $q^{ek}-1$ equals that of $q^e-1$ plus $v_\ell(k)$ when the level is not already exhausted, by lifting the exponent. For $\ell=2$ the extra factor in $b$ ensures divisibility by four when needed. Thus the order is $D$, and containment gives equality.

For a frequency $x$ let $g=\gcd(x,D)$ and $h=D/g$. Its orbit under $q^e$ is the entire coset $x+cg\mathbb Z_n$. Write $x=gu$. Dividing by $g$ gives all lifts modulo $ch$ of one residue $u$ modulo $c$. The condition $\gcd(u,h)=1$ is well defined on this residue since every prime of $h$ divides $c$. Hence this layer corresponds to a $q$-stable subset $U_h$ of these residues modulo $c$. Let $B_h$ have this frequency support at root $\zeta^D$. This proves the rate identity and bound.

In time coordinates the layer is periodic of period $ch$ repeated $g$ times. In one period its $h$ interleaved strings on $t=r+hj$ are independent words of $B_h$. Indeed the $h$ lifts of $u$ restrict to the same character in $j$, and their coefficients over $r$ are obtained by an invertible length-$h$ Fourier transform followed by nonzero phases. This description descends by intersection with the base field. Its relative distance is exactly $\delta_h/h$. The upper bound follows. Conversely any $B_h$ satisfying the frequency restrictions lift by this rule and their direct sum is cyclic.

## Cancellation between layers

Take a nonzero word and among its nonzero components choose $h$ maximal for divisibility. With $T$ the unit shift apply
$$
 \prod_{\ell\mid h,\ \ell\ {\rm prime}}
 (1-T^{cD/\ell^{v_\ell(D)-v_\ell(h)+1}}).
$$
The eigenvalue of $T^c$ on a layer $j$ has order exactly $j$ at every frequency. Thus the factor for $\ell$ kills precisely the layers with $v_\ell(j)<v_\ell(h)$. Their product preserves a nonzero word in layer $h$ alone. Its weight is at most $2^{\omega(h)}$ times the original weight by expansion. This proves the lower bound in (1), including the empty product case.


## Sharpness of the cancellation estimate

Take the full code of length $n$. Each $B_h$ has every frequency coprime to $h$ modulo $c$. Its distance in coordinates is exactly $2^{\omega(h)}$. Indeed for each prime $\ell\mid h$ the sum along every coset of the subgroup of order $\ell$ must be zero. These conditions are equivalent to the spectral restriction by the geometric series formula, since the characteristic does not divide $c$. In each coset of the product of these subgroups we have an array with zero sums along every coordinate line. A nonzero array has at least two nonzero slices in the first direction, and each such slice satisfies the remaining conditions. Induction proves the lower bound. A product of differences of two unit vectors in each direction, extended by zero, attains it. For $h=1$ use a single unit vector. Consequently the minimum on the left of (1) is exactly $1/(cD)=1/n$, attained at $h=D$. For a code supported on a single layer the upper bound is always exact.

## Consequences at unbounded lengths

In characteristic $p$, write the original length as $p^a n$ with $p\nmid n$. The [repeated-root reduction of Castagnoli et al.](https://www.isiweb.ee.ethz.ch/papers/arch/gcasta-mass-inspec-1991-1.pdf) passes to length $n$ without decreasing rate or relative distance. Indeed retain in the new generator just the irreducible factors having full multiplicity $p^a$. Its degree is at most the old degree divided by $p^a$. Every word of the new code lifts by multiplying its polynomial by $(X^n-1)^{p^a-1}$, giving $p^a$ copies because this multiplier is the geometric sum in $X^n$.

The reduced lengths must still grow for a good family. At rate $R>0$ some irreducible factor has multiplicity at most $(1-R)p^a$ by degree averaging. Fix $j$ with $p^{-j}\le R$ and suppose $a\ge j$. If that factor is $f$, the nonzero word represented by
$$
 (X^n-1)^{p^a-p^{a-j}}\left((X^n-1)/f\right)^{p^a}
$$
is divisible by the generator, but not by the full modulus. The first factor has at most $p^j$ terms by Frobenius and the second at most $n$. Hence $\delta\le p^{j-a}$. In particular $a$ stays bounded if both parameters stay positive uniformly.

It follows that the supremum of attainable limiting rate-distance products over a fixed field is unchanged if one imposes
$$
 \gcd(n,q)=1,\qquad
 \operatorname{ord}_n(q)=\operatorname{ord}_{\operatorname{lcm}(\operatorname{rad}(n),\gcd(4,n))}(q).
$$
Indeed take a subsequence tending to any positive product, apply both reductions, and pass to a further convergent subsequence. The lengths $c$ grow by (2) and the product cannot decrease. A zero supremum needs no reduction. Moreover if the supremum is positive, on any sequence tending to it the reduced simple-root lengths eventually have $D\le2$, since $D/\tau(D)\ge 4/3$ for $D\ge3$ (count the possible proper divisors up to $\lfloor D/2\rfloor$, checking $3,4,5$ separately).

For a prime $\ell$ odd and dividing $c$, the remaining exponent is bounded by
$$
 v_\ell(c)\le v_\ell(q^{\ell-1}-1)+
 \max\big(\{0\}\cup\{v_\ell(r-1):r\mid c,\ r\text{ prime},\ r>\ell\}\big).
$$
Indeed use lifting from $\operatorname{ord}_\ell(q)$ to $e$ and the least common multiple defining $e$. Thus a repeated odd prime whose first term equals one needs a larger prime supplying the missing power in its predecessor. For example, along any lengths coprime to $q$ where the largest prime $\ell$ tends to infinity, occurs at least twice and satisfies $q^{\ell-1}\not\equiv1\bmod\ell^2$, one has $D\ge\ell$, ruling out goodness regardless of the smaller factors.

These conditions do not exclude good codes at the remaining lengths. In particular the argument has no leverage from $D$ at prime length.
