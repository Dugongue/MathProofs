# Reflected zeta derivatives and the effect of cancelling two poles

A [question on reflected derivatives](https://mathoverflow.net/questions/93323) asks about critical-line confinement of the zeros of the sum and difference of two reflected zeta derivatives and about simultaneous vanishing. Its discussion includes numerical examples at several small orders. We address the large-order regime, including a circle of complex linear combinations. We use the formulas proved in *A limiting curve and a two-term count for the nonreal left zeros of high zeta derivatives* and *High derivatives across the left half of the critical strip*, denoting those formulas by (Z) and (S).

## 1. The count and the displacement

Write
$$
 D_{k,c}(s)=\zeta^{(k)}(s)+c\zeta^{(k)}(1-s),
 \qquad |c|=1,\qquad \ell=\log k,\quad L=\ell-\log\ell .
$$
Let $r=k/\ell$, $b=e^{-1}$ and $T_k=r b_k\sim br$ as in (S2).

**Theorem.** For each fixed $0<A<B<1/2$, uniformly in $c$, the number of zeros with
$$
            A<\Re s<B,\qquad 0<\Im s\le\exp(\sqrt k/2)
$$
is
$$
                    \frac{e+e^{-1}}{2\pi}(B-A)L+O_{A,B}(1).
                                                        \tag{1}
$$
For large $k$ these zeros are simple, and their successive spacings in order of increasing real part are
$$
                 \frac{2\pi b(1+ib)}{(1+b^2)L}+o(1/L).
$$
The same count holds below the real axis and in the reflected strip. Under the hypothesis that only finitely many zeros of $\zeta$ lie strictly to the right of its critical line, the height cutoff may be removed. In particular both signs have off-line zeros inside every such strip for **every sufficiently large order**, unconditionally.

Write $x_*=1-(A+B)/2$, $w_*=x_*+iT_k$, and put
$$
             M_{k,c}=\left|1+\bar c
                        \left(\frac{w_*}{1-w_*}\right)^{k+1}\right|.
$$
The upper zeros counted in (1) satisfy
$$
 \Im s=T_k-b(1-\Re s)+b\frac{\log M_{k,c}}{L}
                       +O_{A,B}(1/L).                  \tag{2}
$$
For arbitrary choices of the phases $c=c_k$, the set of possible limits of the common height correction $b\log M_{k,c}/L$ is exactly $[-b,0]$. Thus a continuous interval of displacements is available while the leading count and spacing are unchanged.

**Simultaneous zeros.** For all sufficiently large $k$, no $s$ with $0<\Re s<1$, $\Re s\ne1/2$, and $|\Im s|\le\exp(\sqrt k/2)$ satisfies
$$
              \zeta^{(k)}(s)=\zeta^{(k)}(1-s)=0.
$$
The same finite-exception hypothesis removes the height cutoff. These statements concern increasing orders and leave open the behavior at particular small orders.

## 2. Normalization with a moving phase

Take $w=1-\bar s=x+it$, $t>0$, and set $P(w)=(w/(1-w))^{k+1}$. Write $R(w)=\Pi_k(w/r)-1$ using (Z2). Zeros of $D_{k,c}$ correspond to zeros of
$$
 -\frac{w^{k+1}}{k!}\overline{D_{k,c}(1-\bar w)}
         =1+\bar c P(w)+R(w)+\bar c P(w)R(1-w).         \tag{3}
$$
The multiplicities agree. On a fixed small disk about $ib$ in $w/r$, the calculation in §2 of the strip chapter gives
$$
 R(w)=e^{kG_k(w/r)}(1+o(1)),\qquad
 \frac{R'(w)}{R(w)}=\ell G_k'(w/r)+o(1/r).             \tag{4}
$$
The second assertion follows by Cauchy's estimate on a slightly smaller disk. On every fixed box $|w-iT_k|\le C$,
$$
 \ell G_k'(w/r)=(1-ie)L+O(1),\qquad
                     \Re G_k(ib_k)=0.                 \tag{5}
$$

The simultaneous-zero claim now follows from (S2). By reflection and conjugation assume $0<\Re s<1/2$ and $\Im s\ge0$. Real zeros in that interval are ruled out by (Z7) and (Z2), since $w$ is bounded. At a nonreal zero of the first derivative expression, (S2) puts $w$ in a fixed box. In this box the real part of $R'/R$ is strictly positive. Thus $|R(x+it)|>|R(1-x+it)|=|R(1-w)|$ for $x>1/2$, precluding both being one. The version of (S2) without a cutoff gives the stated extension.

For the count choose a slightly enlarged closed $x$-interval $I\subset(1/2,1)$ containing $[1-B,1-A]$ in its interior. For $x\in I$ and $|t-T_k|\le4$ we have
$$
 \log|P(w)|=\frac{k+1}{2}
               \log\left(1+\frac{2x-1}{(1-x)^2+t^2}\right)
                  \asymp_I \ell^2/k.
$$
Consequently $U(w)=1+\bar cP(w)$ obeys
$$
 c_I\ell^2/k\le |U(w)|\le3,\quad
               |U'(w)/U(w)|\ll_I1                     \tag{6}
$$
by $P'/P=(k+1)/(w(1-w))$. The lower bound holds even for the phase producing the greatest cancellation. An analytic logarithm exists on the box and we choose its imaginary part at $w_*$ in $[-\pi,\pi]$. By (4) and (5),
$$
 \left|\frac{P(w)R(1-w)}{R(w)}\right|
  =|P(w)|\exp(-(2x-1)L+O(1))=o(1).
$$
Divide (3) by $U(w)$ to obtain
$$
             1+e^{V(w)}(1+o(1)),\qquad
      V(w)=kG_k(w/r)-\log U(w),\quad V'=(1-ie)L+O_I(1). \tag{7}
$$
All errors are uniform. In particular a small $U$ has caused no loss of relative precision in the exponential term.

The map $V$ is injective by integrating its derivative on segments. On each vertical line in the box the real part is strictly increasing with derivative $eL+O_I(1)$. Its zero lies on a graph $t=t(x)$ with
$$
 t(x)=T_k-bx+b\log M_{k,c}/L+O_I(1/L),\qquad
 t'(x)=-b+O_I(1/L).
$$
Indeed $\log|U(w)|=\log M_{k,c}+O_I(1)$, and (6) ensures that the graph stays within $|t-T_k|<2$. Along this graph
$$
                 \frac{d}{dx}\Im V(x+it(x))
                      =-(e+e^{-1})L+O_I(1).
$$
In the $V$ coordinate, Rouché on arbitrarily small fixed circles around odd integral multiples of $\pi i$ gives one simple zero per point of that grid, within $o(1)$ of the point. The estimate in (7) excludes all others. For graph points with $x\in[1-B,1-A]$ the image contains the needed disks because variation on a segment has modulus at least a constant times $L$ times its length and we have fixed margins. Thus the endpoints cost at most $O(1)$ zeros. Integration of the last derivative proves (1) inside this box. Inverting (7) and using $s=1-\bar w$ gives the spacing and (2). The modulus $M_{k,c}$ ranges continuously from $|P(w_*)|-1\asymp_I\ell^2/k$ to $|P(w_*)|+1\sim2$. This proves the displacement assertion.

## 3. Excluding other heights

For $0<t<T_k-4$ we have $|P|>1$ and $1-|P|^{-1}\gg_I\ell^2/k$. In this range
$$
                     |R(w)|+|R(1-w)|=o(\ell^2/k).
$$
To see this, use (Z7) below $t=r/10$ and (Z11)–(Z13) from there to $t=(b-\delta)r$ for any sufficiently small fixed $\delta>0$. In the latter range the real part of the leading exponent divided by $k$ is $1+\log(t/r)+o(1)$, strictly negative uniformly. From $(b-\delta)r$ to $T_k-4$ use (4) and $\partial_t\Re(kG_k(w/r))\ge2L$ by (5), continuity and the locally uniform derivative limit in (Z13). At $t=T_k$ the real part is $xL+O(1)$, with $x\le1$, and the bound also holds after $x$ is replaced by $1-x$. This proves the estimate and excludes cancellation in (3).

For $T_k+4<t\le\exp(\sqrt k/2)$ the two pole contributions are negligible relative to their respective saddle contributions. In fact $|R(w)|,|R(1-w)|\to\infty$ uniformly, first by the same vertical derivative estimate, then by $1+\log(t/r)>0$ bounded away from zero for $(b+\delta)r\le t\le 2r$, and finally by (Z8) for larger $t$. In applying (Z5) and (Z8) to $1-x+it$ with $1-x<1/2$, the proof extends unchanged apart from two size bounds. In the outer region $D=\log(k+|w|)\le\sqrt k$ so the saddle has real part $\gg\sqrt k$. The factor $H$ in (Z8) is $\gg\exp(-O(D))$ by Stirling, still sufficient for the exponential saving on complementary arcs. For the gamma ratio on those arcs the connecting segment now has real part bounded below by $\min(1-\sup I,1/2)>0$, which suffices for the same integrated digamma estimate.

In both regions the upper saddle $A_+$ dominates by (Z6) and the vertical integration in §3 of the limiting-curve chapter, applied also at $1-x>0$. Its modulus is strictly increasing along the horizontal interval $[1-x,x]+it$ with logarithmic derivative
$$
        \Re\partial_w\log A_+
           =\log|w+z_+|-\log(2\pi)+o(1)\gg\ell
$$
by (Z4) and the saddle equation. Thus (Z5) gives
$|g_k(1-w)|/|g_k(w)|=o(1)$ by conjugation. Since the powers of $w$ and $1-w$ in (Z2) cancel the factors in (3), the larger saddle dominates the entire combination. This proves (1) in the full height range. Conjugation exchanges $c$ and $\bar c$, and reflection replaces $c$ by $1/c$ up to a scalar.

## 4. Large heights under the finite-exception hypothesis

We give a relative version of the argument in §4 of the strip chapter. Set $s_0=1/2+it$ and $d=1/2-\Re s\in[1/2-B,1/2-A]$. At $t>\exp(\sqrt k/2)$ factor as there
$$
          \zeta(s_0-z)=C(0)H(z)R_0(z),
 \qquad H(z)=e^{\lambda z}\xi(1-s_0+z)/Q(1-s_0+z).
$$
Here $Q$ removes the finite collection of off-line zeros, $a=\Re\lambda\sim(\log t)/2$, and $\log R_0(z)=O(|z|^2/t)$ on $|z|\le t/4$. The paired product approximating the quotient now has only imaginary-axis zeros in the $z$ plane. For any approximating polynomial $P$, the polynomial $(D+\lambda)^jP$ has all zeros in the closed left half-plane by the argument of (S6). Comparing distances from its roots to $-d$ and $d$ and taking limits gives
$$
 |H^{(j)}(-d)|\le e^{-2ad}|H^{(j)}(d)|,\quad
 |H^{(j)}(d)|\le a^{j-k}|H^{(k)}(d)| \quad (0\le j\le k).
$$
Also $H^{(k)}(d)\ne0$ by (S6) at $d$ and $H(d)\ne0$. On both disks of radius $p=2k/a$ centered at $\pm d$, we have $R_0=1+o(1)$ uniformly since $(1+p)^2/t=o(1)$. Cauchy's estimate and Leibniz's rule give
$$
 |(HR_0)^{(k)}(d)|\ge(1-o(1))|H^{(k)}(d)|,\qquad
 |(HR_0)^{(k)}(-d)|\le(1+o(1))e^{-2ad}|H^{(k)}(d)|.
$$
Indeed the terms involving $R_0-1$ are bounded in relative size by $o(1)\sum_{j=0}^k(k/(pa))^j=o(1)$. Since $ad\to\infty$ uniformly, conjugation gives strict dominance of the first summand of $D_{k,c}$ at these heights. This completes the proof. $\square$
