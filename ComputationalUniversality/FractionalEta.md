# Counting zeros of fractional derivatives of Euler's eta function

## The result

[Caparatta, Pauli and Saidak, *Contributions to the theory of the Euler eta function*, Conjecture 7.1](https://arxiv.org/pdf/2608.24765#page=20) ask whether the number of zeros of the reverse Grünwald–Letnikov derivative of order $\alpha>0$ of Euler's eta function, counted with multiplicity in $0<\Im s\le T$, satisfies
$$
                        N_\eta^\alpha(T)=N_\zeta(T)+O_\alpha(\log T).
$$
Here $N_\zeta(T)$ is the usual count of nontrivial zeta zeros. We prove this formula, uniformly for $\alpha$ in a compact real interval of positive orders. The distinction between a count in a vertical strip and the count in the whole upper half-plane matters. We show that all sufficiently far left zeros are real for real orders, ruling out even sequences of nonreal zeros approaching the real axis there.

The idea is to integrate an ordinary derivative against a power along a horizontal ray. Far to the left the gamma factor concentrates this integral near its starting point. Each of the two exponential terms in the reflected sine then acquires its own explicit complex power. Keeping these terms separate controls both the winding at large height and the zeros near the real axis.

### A periodic form

Let $f$ be a nonzero real periodic sequence of period $q$ with $\sum_{a=1}^q f(a)=0$. For any complex order $\alpha$ put
$$
 F_\alpha(s)=\sum_{n\ge2} f(n)(\log n)^\alpha n^{-s},\qquad \Re s>1.
$$
Powers of positive numbers use the real logarithm. At order zero this convention omits the constant term $f(1)$. Write
$$
 n_0=\min\{n\ge2:f(n)\ne0\},\qquad
 C_j+iS_j=\sum_{a=1}^q f(a)e^{2\pi ija/q}.
$$
Let $h$ be the least positive index with $C_h+iS_h=R e^{i\phi}\ne0$, $R>0$. It exists by finite Fourier inversion. Set $\omega=\pi/2$ and let $x_k$ be the negative real solutions of $\omega x+\phi\in\pi\mathbb Z$, enumerated toward $-\infty$.

**Theorem.** The functions $F_\alpha$ continue jointly holomorphically in $(s,\alpha)\in\mathbb C^2$. For real $\alpha$ the number of zeros, counted with multiplicity, satisfies
$$
 \#\{\rho:F_\alpha(\rho)=0,\ 0<\Im\rho\le T\}
     =\frac{T}{2\pi}\log\frac{qT}{2\pi e h n_0}+O(\log T). \tag{1}
$$
All sufficiently far left zeros are real and simple, one near each $x_k$. With $\ell_k=\log(q(1-x_k)/(2\pi h))$ their positions are
$$
 s_k(\alpha)=x_k+\frac{\alpha}{\omega}
            \arctan\frac{\omega}{\ell_k}+O(|x_k|^{-1}). \tag{2}
$$
The error can also be differentiated once in $\alpha$ with the same bound. In particular these real zeros move strictly to the right as the order increases on any fixed compact interval, for all sufficiently large $k$.

For complex orders (2) still holds. If $\Im\alpha>0$ then infinitely many zeros lie in $0<\Im s\le T$ for every $T>0$. If $\Im\alpha<0$ then (1) holds as written. For all complex orders (1) holds with the lower cutoff $0$ replaced by $1$. The estimates and the far left assertions are uniform on compact sets of the indicated orders. Constants may depend on $f$.

For $f(n)=(-1)^{n-1}$ we have $q=n_0=2$, $h=1$. The defining series on [page 3 of Caparatta, Pauli and Saidak](https://arxiv.org/pdf/2608.24765#page=3) differs only by a nonzero factor depending on the order and sign convention. Thus (1) and the [Riemann–von Mangoldt formula](https://dlmf.nist.gov/25.10) prove Conjecture 7.1. The real-zero assertion concerns the distant left half-plane. It leaves open the exclusion of nonreal zeros throughout $\Re s<0$ in their Conjecture 7.2.

## 1. A horizontal integral

Let
$$
 F(s)=\sum_{n\ge1}f(n)n^{-s}
     =q^{-s}\sum_{a=1}^q f(a)\zeta(s,a/q).
$$
This is entire since the residues cancel. On any fixed vertical strip it and each fixed derivative have polynomial growth in $1+|\Im s|$. For example the [Euler–Maclaurin formula for the Hurwitz zeta function](https://dlmf.nist.gov/25.11#iii) gives this by taking enough terms that the remainder integral converges absolutely uniformly in real part. The remaining factors have at most polynomial growth on the strip away from the possible pole at one, which cancels. Cauchy's estimate on a slightly larger strip gives the assertion for derivatives.

Fix a compact set of orders and an integer $m\ge1$ greater than their real parts. Put $\mu=m-\alpha$ and $F_m=(-1)^m F^{(m)}$. Then
$$
           F_\alpha(s)=\frac{1}{\Gamma(\mu)}
                     \int_0^\infty u^{\mu-1}F_m(s+u)\,du . \tag{3}
$$
In $\Re s>1$ this follows by absolute convergence and the gamma integral. On compact sets of $s$ the integral is locally uniformly convergent since $\Re\mu>0$ and $F_m(v)=O(2^{-\Re v})$ for $\Re v\ge2$. It gives the asserted continuation, independent of $m$ by uniqueness. Splitting the ray at $\Re(s+u)=2$ gives polynomial growth on every fixed strip, uniformly on the chosen compact set of orders.

## 2. A uniform expansion over the whole left half-plane

Use $s=\sigma+it$, $w=1-s$, $W=|w|$, and define
$$
 A(s)=2R q^{-s}(2\pi h)^{s-1}\Gamma(w),\qquad
 L=\log\frac{qw}{2\pi h},\qquad \theta=\omega s+\phi .
$$
In the region below all logarithms of complex variables are principal, with $\Re L$ large. We claim that for sufficiently negative $\sigma$, uniformly in all $t$,
$$
 \frac{F_\alpha(s)}{A(s)}
 =\frac{e^{i\theta}(L-i\omega)^\alpha-
        e^{-i\theta}(L+i\omega)^\alpha}{2i}
   +O\left(e^{\omega|t|}|L|^{\Re\alpha}
               (W^{-1}+e^{c\sigma})\right) \tag{4}
$$
for some $c>0$.

The [Hurwitz reflection formula](https://dlmf.nist.gov/25.11.E9) gives for $\sigma<0$
$$
 \frac{F(s)}{A(s)}
 =\sum_{j\ge h}(j/h)^{s-1}
  \frac{C_j\sin(\omega s)+S_j\cos(\omega s)}{R}.
$$
The $h$ term is $\sin\theta$. For complex $z$ with $|z|\le3$ the other terms at $s+z$ are $O(e^{\omega|t|}e^{c\sigma})$, by retaining a summable power of $j/h$ and using $j/h\ge1+1/h$. The [uniform gamma asymptotics](https://dlmf.nist.gov/5.11) in this sector give
$$
 A(s+z)/A(s)=e^{-zL}\big(1+O(W^{-1})\big).
$$
Consequently
$$
 \frac{F(s+z)}{A(s)}
 =e^{-zL}\{\sin(\theta+\omega z)+E_s(z)\},
 \quad |E_s(z)|\ll e^{\omega|t|}(W^{-1}+e^{c\sigma}).
$$
The same bound holds for the first $m$ derivatives of $E_s$ on $[0,2]$ by Cauchy's estimate. Apply $(-\partial_z)^m$ and integrate over $[0,2]$ in (3). The error contributes at most
$$
 O\left(e^{\omega|t|}(W^{-1}+e^{c\sigma})
        |L|^m(\Re L)^{-\Re\mu}\right)
$$
after dividing by $A(s)$. This has the claimed size because $|\Im L|\le\pi/2$. For the two main exponentials extend the integrals to infinity. Their tails are $O(e^{\omega|t|}|L|^m e^{-2\Re L})$ and are absorbed by the error. The gamma integrals give the two powers in (4).

It remains to control the actual tail of (3). For $0\le u\le U=-\sigma-2$ the digamma estimate $\Gamma'(v)/\Gamma(v)=\log v+O(1/|v|)$ for $\Re v\ge3$ gives
$$
                     |A(s+u)/A(s)|\le (C/W)^u . \tag{5}
$$
Indeed $|w-v|\ge W(1-v/\Re w)$ for real $0\le v\le u$. The integral of $\log(1-v/\Re w)$ over this segment is at least $-u$, by comparison of its average with that over $[0,\Re w]$. Integrating the real logarithmic derivative proves (5).

For $2\le u\le U$, the Fourier series and its first $m$ derivatives converge absolutely with bounds $O(e^{\omega|t|})$ after the gamma factor is removed. Logarithmic differentiation of $A$ costs at most $O(\log W)$ per derivative by Stirling's formula and Cauchy's estimate for the digamma function. This part of the normalized integral is therefore
$$
 O\left(e^{\omega|t|}(1+\log W)^m
                \int_2^U u^{\Re\mu-1}(C/W)^u\,du\right)
 =O\left(e^{\omega|t|}(1+\log W)^m W^{-2}\right).
$$
For $u\ge U$ the unnormalized integral is $O(W^B)$ for a fixed $B$, using the bounded-width strip from $-2$ to $2$ and exponential decay thereafter. Yet (5) at $U$ and Stirling's formula give
$$
 |A(s)| e^{\omega|t|}\ge (W/C)^U
              |A(-2+it)|e^{\omega|t|}\gg (W/C)^U .
$$
Taking $-\sigma$ sufficiently large compared with $B$ makes this last normalized tail smaller than the required error. This proves (4).

## 3. Real zeros and complex orders

Put
$$
 M=(L^2+\omega^2)^{1/2},\qquad
 \beta(s)=\arctan(\omega/L)
$$
using the branches with $M/L\to1$ and $\beta\to0$. Dividing (4) by $M^\alpha$ gives
$$
 \frac{F_\alpha(s)}{A(s)M^\alpha}
   =\sin(\theta-\alpha\beta(s))
          + O\left(e^{\omega|t|}(W^{-1}+e^{c\sigma})\right). \tag{6}
$$
Indeed $L\pm i\omega=M\exp(\pm i\beta)$, with consistent logarithms. Off the open disks of radius $1/4$ about the $x_k$, sufficiently far left, $|\sin\theta|\gg e^{\omega|t|}$. This follows from $|\sin(x+iy)|^2=\sin^2 x+\sinh^2 y$. Hence there are no zeros there. On each sufficiently far left disk boundary (6) differs from $\sin\theta$ by less than $|\sin\theta|$. Rouché's theorem gives one simple zero per disk. It is real for real orders by conjugation.

In these disks the error in (6) is $O(1/|x_k|)$, while $\beta(s)-\beta(x_k)=O(1/(|x_k|\log^2|x_k|))$. Inverting the sine at its simple zero gives (2). For orders in a rectangle containing the original compact set in its interior, the unique root is holomorphic in $\alpha$ by the implicit function theorem and uniqueness on overlaps. Cauchy's estimate in $\alpha$ gives the differentiated error bound. In particular
$$
        \partial_\alpha s_k(\alpha)=
        \omega^{-1}\arctan(\omega/\ell_k)+O(1/|x_k|).
$$
Its real part is strictly positive on compact subrectangles for all sufficiently large $k$. Take the rectangles large enough to include the vertical segment joining each order to its real part. Integrating the displayed derivative along that segment shows that $\Im s_k(\alpha)$ has the sign of $\Im\alpha$. Also $\Im s_k(\alpha)\to0$ uniformly on compact sets. This proves the assertion about infinitely many low zeros for positive imaginary order.

## 4. Winding of a rectangle

Choose $B$ large enough that on $\Re s\ge B$ the normalized series
$$
                 g_\alpha(s)=\frac{n_0^s F_\alpha(s)}
                                   {f(n_0)(\log n_0)^\alpha}
$$
satisfies $|g_\alpha-1|\le1/2$, by absolute convergence. On the left choose $-D$ sufficiently negative with $\sin(-\omega D+\phi)=\pm1$. By (6) on the entire line $\Re s=-D$ we have
$$
 F_\alpha(s)=A(s) M^\alpha\sin(\omega s+\phi)(1+\varepsilon(s)),
                    \qquad |\varepsilon(s)|<1/2.
$$
The sine has constant argument there. By §3 every zero to the left has $|\Im s|<1$.

Here are the horizontal argument bounds. For any real $Y$, the entire function
$$
 H_Y(z)=\tfrac12\big(g_\alpha(z+iY)
                    +\overline{g_\alpha(\bar z+iY)}\big)
$$
has $H_Y(B)\ge1/2$ and polynomial growth in $|Y|+2$ on the disk about $B$ of radius $2(B+D+3)$ by §1. Jensen's formula bounds its number of zeros on the segment $[-D,B]$ by $O(\log(|Y|+2))$. On this segment it is the real part of $g_\alpha(z+iY)$. Between consecutive real-part zeros the image lies in a half-plane. The net change of argument along a zero-free horizontal segment is therefore $O(\log(|Y|+2))$, also for $F_\alpha$ because the normalization has constant argument there. Applying the same Jensen estimate to $g_\alpha$ itself at height zero bounds the number of zeros inside $[-D,B]+i[-2,2]$ uniformly.

Take a bottom height $Y\in(1,2)$ and a top height $T>2$ avoiding zeros on the horizontal segments. The upward change on the right side is $-T\log n_0+O(1)$. On the left side oriented upwards, Stirling's formula gives
$$
 \Delta\arg A
   =T\log(2\pi h/q)-T\log T+T+O(1).
$$
The contribution of $M^\alpha$ is $O(\log\log(T+3))$ since the argument is $\Im(\alpha\log M)$ and $|M|\asymp\log(T+3)$ at the top. The error factor has bounded argument. Subtracting this upward change from the one on the right, and allowing the two horizontal errors, proves (1) with lower cutoff one by the argument principle. The estimate extends to every large $T$ by bracketing by zero-avoiding heights at distance less than one. When $\Im\alpha\le0$, §3 excludes any far left upper zeros below height one, and the remaining low zeros have bounded count by Jensen's formula. This proves (1) in full. $\square$

### Examples

For $\eta$ the real zeros near $-2k$ have displacement
$$
 \frac{2\alpha}{\pi}
 \arctan\left(\frac{\pi}{2\log((2k+1)/\pi)}\right)+O(1/k).
$$
For a primitive real nonprincipal Dirichlet character modulo $q$, the first Fourier index is one by the primitive Gauss sum identity. In that case $n_0$ is the least integer at least two coprime to $q$. The same argument therefore counts the positive-height zeros of all its real fractional derivatives with main term $T\log(qT/(2\pi e n_0))/(2\pi)$.

