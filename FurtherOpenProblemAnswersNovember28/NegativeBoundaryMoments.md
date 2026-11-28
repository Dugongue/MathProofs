# Inverse negative moments of arclength

Let $D$ be a bounded simply connected planar domain containing zero, whose boundary $\Gamma$ is a smooth Jordan curve. Write $ds$ for arclength. This note answers all parts of the public inverse-moment question. [MathOverflow 229107](https://mathoverflow.net/questions/229107)

## Classification

For every integer $N\geq 1$, the following conditions are equivalent.

1. $\int_\Gamma z^{-n}\,ds_z=0$ for every integer $n\geq N$.
2. The arclength density in the normalized exterior conformal parametrization is a trigonometric polynomial of degree at most $N-1$.
3. The normalized exterior conformal map $\phi$ satisfies
   $$
   \phi'(w)=Q(1/w)^2
   $$
   for a polynomial $Q$ of degree at most $N-1$ with $Q(0)>0$, $Q'(0)=0$ and no zeros on the closed unit disk.

Here the exterior map takes $\{|w|>1\}\cup\{\infty\}$ to the exterior of $\overline D$ in the Riemann sphere, fixes $\infty$, and has Laurent expansion
$$
\phi(w)=a w+b+\sum_{k\geq 1} b_k w^{-k},\qquad a>0.
$$
In condition 3, any such $Q$ whose resulting Laurent primitive gives a conformal exterior parametrization of a smooth Jordan domain containing zero is admissible. The additive constant of the primitive is unrestricted subject to that domain condition.

### From negative moments to Fourier coefficients

Let $g=\phi^{-1}$ on the exterior of $\overline D$. The Riemann mapping theorem and Kellogg–Warschawski boundary regularity give a $C^1$ exterior parametrization and $\phi'\ne 0$ up to the boundary. Apply the interior boundary theorem in the inverted coordinates, in which the exterior becomes a smooth bounded Jordan domain containing zero. Thus $z=\phi(e^{it})$ pulls arclength back to $h(t)\,dt$, where $h(t)=|\phi'(e^{it})|$ is continuous, real and strictly positive. [Warschawski, boundary regularity](https://www.jstor.org/stable/1989685) · [Interior theorem in the Dini-smooth form, Theorem 2.1](https://www.impan.pl/shop/en/publication/transaction/download/product/89845)

Let $K$ be the image of the closed exterior of $D$ under $u=1/z$, taking $\infty$ to zero. It is a compact closed Jordan domain with connected complement, with zero in its interior. For each $n\geq N$, the function
$$
F_n(u)=g(1/u)^{-n}
$$
is continuous on $K$ and holomorphic in its interior, with the removable value at zero filled in. Since $g(1/u)=a^{-1}u^{-1}+O(1)$ there, $F_n$ vanishes to order $n$ at zero. The quotient $F_n(u)/u^N$ therefore belongs to the same algebra of functions on $K$. Mergelyan's theorem gives polynomials $P_j$ converging uniformly to this quotient. It follows that $u^N P_j(u)$ converges uniformly to $F_n$ and every monomial in every approximant has exponent at least the same prescribed $N$. Pulling the approximants back to $\Gamma$ gives finite linear combinations of $z^{-N},z^{-(N+1)},\ldots$ that converge uniformly to $g(z)^{-n}$. The finite arclength integral therefore vanishes on $g(z)^{-n}$. [Mergelyan, uniform approximation](https://www.mathnet.ru/eng/rm8302)

In the exterior parametrization this is
$$
\int_0^{2\pi} e^{-int} h(t)\,dt=0 \qquad (n\geq N).
$$
Reality of $h$ gives vanishing at indices $n\leq-N$ as well. Uniqueness of Fourier coefficients for continuous functions now gives condition 2. For instance, the difference between $h$ and its finite Fourier polynomial has zero integrals against every trigonometric polynomial, which by uniform density forces that difference to vanish.

For the converse, $\phi(w)^{-n}$ is holomorphic in the exterior and continuous on its closure and vanishes at infinity to order $n$. The function $u\mapsto\phi(1/u)^{-n}$ has a Taylor series starting at degree $n$, and its radial dilates converge uniformly on the closed disk to the function itself as the radius tends to one. Thus $t\mapsto\phi(e^{it})^{-n}$ has only the frequencies $-n,-n-1,\ldots$. Multiplying by the trigonometric polynomial $h(t)$ of degree at most $N-1$ leaves zero constant term when $n\geq N$. This is condition 1.

### From boundary speed to the Laurent normal form

Apply Fejér–Riesz factorization to the positive trigonometric polynomial $t\mapsto h(-t)$. There is a polynomial $Q$ of degree at most $N-1$ with no zeros in the open disk and $|Q(e^{it})|^2=h(-t)$. Positivity excludes zeros on the circle, and multiplication by a constant of modulus one allows the normalization $Q(0)>0$. [Fejér–Riesz factorization, statement and classical references](https://arxiv.org/pdf/0903.3639)

The function $u\mapsto \phi'(1/u)$ extends holomorphically at zero with value $a$. It has no zeros on the closed disk and its boundary modulus agrees with that of $Q(u)^2$. The quotient $\phi'(1/u)/Q(u)^2$ and its reciprocal are both holomorphic in the disk and continuous on the closure. Both have modulus one on the circle, so the maximum modulus principle gives constant modulus one throughout the disk. The quotient is constant and its value at zero is positive real. Hence it is one. The Laurent expansion of $\phi$ shows that $\phi'(1/u)$ has no linear term. Because $Q(0)>0$, the linear coefficient of $Q(u)^2$ vanishes exactly when $Q'(0)=0$. This proves condition 3. Conversely, condition 3 makes $h(t)=|Q(e^{-it})|^2$ a trigonometric polynomial of degree at most $N-1$.

## Circles and the first noncircular examples

At $N=1$, the polynomial $Q$ is constant. At $N=2$, it has degree at most one and $Q'(0)=0$, so it is again constant. In either case the exterior map is $\phi(w)=aw+b$, and $D$ is the disk of radius $a$ centered at $b$, with $|b|<a$. Every such disk satisfies all the negative moment equations. Thus even the equations beginning with $z^{-2}$ force a disk. The unnormalized zero moments leave the radius and center undetermined.

For $N\geq3$ take $\varepsilon=1/10$ and set
$$
\phi_\varepsilon(w)=w-2\varepsilon w^{-1}-\frac{\varepsilon^2}{3} w^{-3}.
$$
Its derivative is $(1+\varepsilon w^{-2})^2$. For each positive integer $k$ and $|w_1|,|w_2|\geq1$, factor the difference of reciprocal powers to get
$$
|w_1^{-k}-w_2^{-k}|\leq k|w_1-w_2|.
$$
Therefore $|\phi_\varepsilon(w_1)-\phi_\varepsilon(w_2)|\geq (1-2\varepsilon-\varepsilon^2)|w_1-w_2|$. This proves injectivity on the closed exterior. The derivative has no zeros there, so the circle has a smooth Jordan image. The map parametrizes its exterior because it is injective, maps infinity to infinity, and has its boundary on that Jordan curve. More explicitly, its image of the open exterior is open and closed relative to the component of the complement containing infinity, using compactness on the sphere and injectivity on the closed exterior. The inequality
$$
|2\varepsilon w^{-2}+\varepsilon^2 w^{-4}/3|\leq 2\varepsilon+\varepsilon^2/3<1
$$
shows that zero is outside the closed exterior image. Thus the bounded Jordan domain contains zero. The image curve is noncircular because a normalized exterior map of a circle is affine and the displayed Laurent expansion has a nonzero $w^{-1}$ term. The classification gives all the moments from $n=3$ onward. This proves sharpness of the threshold.

The same example also refutes both implications in the linked earlier question, even with a nonconstant weight polynomial. Fix a nonzero polynomial $p$ of degree $d$. For $n\geq d+3$, every monomial of $p(z)z^{-n}$ is one of the powers just shown to have zero moment. For each such $n$, the function $t\mapsto\int_\Gamma p(z)(z-t)^{-n}\,ds_z$ is holomorphic in $D$. Its Taylor coefficients at zero are constant multiples of the same integrals with larger $n$. The identity theorem gives vanishing for every $t\in D$. Robert Israel gave the Taylor argument relating the two versions and outlined inversion in his earlier answer. [Related question and Robert Israel's answer](https://mathoverflow.net/questions/200580/certain-inverse-problem-related-to-moments)

## Positive moments with a continuous arclength density

Take $\psi(w)=w+\varepsilon w^2$ with $\varepsilon=1/10$ and put $D_+=\psi(\{|w|<1\})$, $\Gamma_+=\partial D_+$. This is conformal up to a smooth Jordan boundary. Indeed,
$$
\psi(w_1)-\psi(w_2)=(w_1-w_2)(1+\varepsilon(w_1+w_2)),
$$
and the second factor is nonzero for $|w_1|,|w_2|\leq 1$. Also $\psi'(w)=1+2\varepsilon w\ne0$ there. Its boundary is noncircular. If $|\psi(e^{it})-b|^2$ were constant for a center $b$, its frequency-two coefficient would be $-\varepsilon\overline b$, forcing $b=0$. At $b=0$ the frequency-one coefficient is $\varepsilon\ne0$.

Let $\mu$ be the pushforward of $dt/(2\pi)$ by $t\mapsto\psi(e^{it})$. It is a positive probability measure with strictly positive continuous arclength density
$$
\frac{d\mu}{ds}\bigl(\psi(e^{it})\bigr)=\frac{1}{2\pi |\psi'(e^{it})|}.
$$
For every positive integer $n$, the function $\psi(w)^n$ is a polynomial with constant term zero. Averaging on the circle gives $\int_{\Gamma_+} z^n\,d\mu(z)=0$. Thus the proposed circle conclusion fails even for a positive probability measure with strictly positive continuous density.

The method is in the scope of classical arclength quadrature. In particular, the general literature relates arclength quadrature domains to conformal maps whose derivatives are squares of rational functions. The fixed moment range here places the quadrature node at infinity and gives the explicit degree and derivative constraints above. See Bell, Gustafsson and Sylvan for this background. [Arclength quadrature and Szegő coordinates](https://arxiv.org/abs/1003.2195)
