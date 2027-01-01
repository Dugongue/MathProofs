# Higher Turán inequalities under convolution

[Banerjee, Bringmann and Kane, Remark 1.2(2)](https://arxiv.org/pdf/2505.15236#page=2) ask for conditions and a cutoff for preservation under convolution. We use the cubic Jensen discriminant convention indicated in their introduction. Explicitly, with $x=x_n$ and subscripts denoting shifts from $n$, put

$$
T_n(x)=4(x^2-x_{-1}x_1)(x_1^2-xx_2)-(xx_1-x_{-1}x_2)^2.
$$

This is the discriminant of $x_{-1}+3xz+3x_1z^2+x_2z^3$ divided by 27. Write **eventual T** for $T_n\ge0$ for all sufficiently large $n$. Multiplication of the sequence by $\lambda^n$ for $\lambda>0$ multiplies $T_n$ by $\lambda^{4n+2}$.

**Theorem.** Suppose $a,b$ are positive sequences with rational ordinary generating functions and eventual T. If their exponential growth rates agree, their convolution has eventual T. The inequality is eventually strict unless both sequences are eventually geometric, in which case there is eventual equality. Arbitrary complex poles are allowed. For algebraic input data the proof gives an effective cutoff.

Without equal growth even positive integral sequences starting at 1 with eventual strict inequalities can have an eventually strictly negative convolution discriminant. Below we also give a sign criterion for all positive-real-pole products, and a cutoff for poles with root-of-unity phases. These are results for specified classes of the question.

## A constraint on the poles

For any positive sequence put $u_n=1-x_{n-1}x_{n+1}/x_n^2$. With $u=u_n$, $v=u_{n+1}$, the normalized discriminant is

$$
\frac{T_n}{x_n^2 x_{n+1}^2}
=4uv-(u+v-uv)^2
=2uv(u+v)-u^2v^2-(u-v)^2.
$$

Nonnegativity forces $u,v\ge0$ since two negative values give $|u+v-uv|>2\sqrt{uv}$, and a zero forces both zero. Thus the tail is geometric or $0<u_n<1$ throughout the tail. In the latter case putting $H_n=u_n^{-1/2}$ gives exactly

$$
|H_{n+1}-H_n|\le1,
$$

by taking the nonnegative square root in $u+v-uv\le2\sqrt{uv}$.

Now assume rationality. The ratios $r_n=x_{n+1}/x_n$ eventually decrease weakly to the growth rate, which is positive and finite by the radius of convergence of a nonpolynomial rational function. Normalize this rate to 1. By partial fractions, beyond a finite prefix we have

$$
x_n=\sum_{\zeta}P_\zeta(n)\zeta^n,\qquad 0<|\zeta|\le1.
$$

Here the distinct $\zeta$ are reciprocal poles, and the polynomial degrees are one less than their multiplicities. Let $d$ be the largest degree on the unit circle. We claim the phase 1 has degree $d$ and every other unit phase has degree at most $d-3$.

This is immediate for a geometric tail. Otherwise, for fixed large $n$, the sequence $x_{n+k}/(H_n+k)$ is log-concave in $k\ge0$. Indeed $H_{n+k}\le H_n+k$ gives the required comparison with the adjacent-product ratio of the linear denominator. The ratios of this new sequence tend to 1, so the first is at least 1. Consequently

$$
1+1/H_n\le r_n\le (x_n/x_N)^{1/(n-N)}=1+O(\log n/n)
$$

for fixed sufficiently large $N<n$, by monotonicity and $x_n=O(n^d)$. In particular $x_n\gg n$ by fixing the initial index in the log-concavity argument, so $d\ge1$.

Write $h=\log n/n$ and $\Delta$ for forward difference. Then $u_n=O(h^2)$ and $\Delta u_n=O(h^3)$ by the bound on $H_n$ and its increments. From $r_n=(1-u_n)r_{n-1}$ we get $\Delta r_n=O(h^2)$ and $\Delta^2 r_n=O(h^3)$. Applying the product rule twice to $\Delta x_n=x_n(r_n-1)$ gives

$$
\Delta^3 x_n=O(n^d h^3)=o(n^{d-2}).
$$

The polynomial for phase 1 loses at least three degrees. Every other unit phase retains its degree, with leading coefficient multiplied by $(\zeta-1)^3$. If any such degree were at least $d-2$, divide by $n$ to the largest such degree. A nonzero finite sum of distinct unit phases would tend to zero, impossible since its Cesàro mean square tends to the sum of the squared moduli of its coefficients by geometric summation. This proves the claim.

## Common growth

Normalize both sequences together. Their generating functions multiply under convolution. At 1 pole orders add, giving output degree $D=d_a+d_b+1$. At any other unit phase the pole order falls short of the order at 1 by at least four. Indeed if both have a pole there the two shortfalls total at least six. If just one does, the other contributes an additional shortfall of at least one. Cancellation can only help.

Thus the output has the form $x_n=P(n)+O(n^{D-4})$ with $P$ of degree $D$ and leading coefficient $L>0$. For $D\ge2$, expanding the polynomial ratio gives

$$
u_n=D/n^2+c/n^3+O(n^{-4}),\qquad u_{n+1}-u_n=-2D/n^3+O(n^{-4}).
$$

Indeed the second difference of $\log P(n)=\log L+D\log n+c_1/n+O(n^{-2})$ has leading term $-D/n^2$ and a full expansion, and the relative perturbation is $O(n^{-4})$. Substitution yields

$$
T_n(x)\sim 4L^4D^2(D-1)n^{4D-6}>0.
$$

If $D=1$, both tails are constant after normalization, and their convolution is eventually affine, giving equality.

## Unequal growth and a sign test

Suppose the product generating function of a positive convolution has only positive real poles after cancellation. Normalize its leading growth to 1. Write its tail as $P(n)+e_n$, with $P$ of degree $D$ and leading coefficient $L>0$. If there is a second pole then $e_n=q^n Q(n)$ plus exponentially smaller terms up to polynomial factors, with $0<q<1$ and $Q$ nonzero.

* For $D\ge2$ the preceding strict asymptotic applies.
* For $D\le1$ and no second pole there is eventual equality.
* For $D=0$ with a second pole there is eventual strict failure. In fact $u_n\sim -(1-q)^2 q^{n-1}Q(n)/L$ and $u_{n+1}/u_n\to q$, so the negative square in the expanded normalized formula dominates.
* For $D=1$ with a second pole the eventual sign is the leading sign of $Q$. Expanding the two products and the square at $P(n)=Ln+B$ gives linear part
  $4L^3(e_{n-1}-3e_n+3e_{n+1}-e_{n+2})$.
  Terms with at least two errors are exponentially smaller, so $T_n\sim4L^3(1-q)^3q^{n-1}Q(n)$.

For example take

$$
A(z)=\frac4{(1-8z)^2}+\frac1{1-z}-4,\qquad B(z)=\frac1{(1-2z)^3}.
$$

Both coefficient sequences start at 1 and are positive integers. The first has $D=1$ and positive second contribution, the second has $D=2$. Both therefore have eventual strict T. Their product has a dominant double pole at $1/8$ and secondary triple pole at $1/2$ whose top partial fraction coefficient is $A(1/2)=4/9+2-4<0$. The convolution eventually fails strictly.

## An explicit cutoff

For rational functions with all pole phases roots of unity, take a common order $h$ and substitute the partial fractions into $T_n$ on each residue $n=hm+r$. Start after $n-1$ exceeds the degree of any polynomial part. Combining equal bases gives a finite sum $\sum_i \rho_i^m P_i(m)$ with real polynomials and $\rho_1>\rho_2>\cdots>0$. Discard zero polynomials. An empty sum means equality on this tail.

Let $c m^j$ lead $P_1$, let $S$ sum the absolute values of its lower coefficients and $H$ sum those of all remaining polynomials. If there are further terms put

$$
\eta=\ln(\rho_1/\rho_2),\quad D'=\max(0,\max_{i>1}\deg P_i-j),\quad
K=\left(\frac{2D'}{e\eta}\right)^{D'}
$$

with $K=1$ for $D'=0$. The sign is that of $c$ as soon as

$$
m\ge\max\left(1,\frac{4S}{|c|},\frac2\eta\max\left(0,\ln\frac{4HK}{|c|}\right)\right),
$$

omitting the last term if there are no further terms. After division by $\rho_1^m m^j$ the two error bounds are $S/m$ and $H m^{D'}e^{-\eta m}\le HK e^{-\eta m/2}$. Take the largest ceiling across residues, multiply by $h$, and enforce the starting condition. Eventual T is equivalent to having no negative residue sign.

For the common-growth theorem with arbitrary phases and $D\ge2$, use the same estimate with $h=1$ after normalization. The asymptotic just proved implies that among all terms with unit-modulus bases the unique leading term is $4L^4 D^2(D-1)n^{4D-6}$ at phase 1. This follows by the same Cesàro argument after subtracting that term. Include all lower coefficients at every unit phase in $S$, and use the largest remaining modulus below 1 for $\rho_2$, with $\rho_1=1$. Absolute values give exactly the stated error bounds. For $D=1$ use the start of the affine tail. For algebraic data the partial fractions and coefficient comparisons are exact, and conservative upper bounds in the cutoff suffice.
