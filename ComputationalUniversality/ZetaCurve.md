# A limiting curve and a two-term count for the nonreal left zeros of high zeta derivatives

## 1. Result

Let $N_k^-$ count conjugate pairs of nonreal zeros of $\zeta^{(k)}(s)$ with $\Re s\le0$, with multiplicity. [Farr, Pauli and Saidak, *Evaluating Fractional Derivatives of the Riemann Zeta Function*, Conjecture 1](https://www.cecm.sfu.ca/CAG/proceedings/ICMS2020.pdf#page=113) propose $N_k^-\le(k+1)/2$ for every positive integer $k$. We prove a stronger asymptotic upper bound, a matching lower bound and a limiting distribution. This asymptotic argument does not certify the bound at every finite order. The original [article, Table 1](https://pmc.ncbi.nlm.nih.gov/articles/PMC7340890/) cites earlier exact results for the first three positive orders.

**Theorem.** Let $a>0$ solve $ae^{1+a}=1$, let $b=1/e$, and set
$$
     C=\frac{\pi}{2}(1+a)+(1+b^2)(\arctan b-\pi/2).
$$
As $k$ tends to infinity through integers,
$$
 N_k^-=\left(\frac14+\frac{1}{2\pi e}\right)k
          +\frac{Ck}{2\pi\log k}
          +O\left(\frac{k(\log\log k)^2}{(\log k)^2}\right).
                                                        \tag{1}
$$
In particular the proposed inequality holds for all sufficiently large $k$.

Represent each pair by its member with negative imaginary part, and put $u=(1-s)\log k/k$. All these scaled points approach the arc
$$
 \mathcal C=\{u: \Re u\ge0,\ \Im u\ge0,\ |u e^{1+u}|=1\}
$$
from $a$ to $ib$, in the sense that the maximum distance tends to zero. The counting measures divided by $k$ converge weakly to
$$
                \frac1{2\pi}\,d\arg(u e^{1+u})
$$
along the oriented arc. All but $O(\log k)$ of the counted pairs are simple. In particular the leading coefficient in (1) is the change of angle from $0$ to $\pi/2+1/e$, divided by $2\pi$.

The two terms being compared have different origins. The pole at one produces an exact inverse power at every derivative order. The entire remainder produces a pair of saddle contributions. Away from the real axis one of those contributions dominates the other. Near the real axis both must be retained to avoid counting large numbers of real zeros as nonreal ones.

## 2. Separating the pole

Use the notation
$$
 \ell=\log k,\quad r=k/\ell,\quad w=1-s,\quad u=w/r,\quad
 \omega=\pi/2,\quad d=\log(2\pi).
$$
Define $f(s)=\zeta(s)-1-1/(s-1)$ and $g_k(w)=[z^k]f(1-w-z)$. Thus
$$
 \Pi_k(u)=-w^{k+1}\zeta^{(k)}(1-w)/k!
         =1+(-1)^{k+1} w^{k+1}g_k(w).                 \tag{2}
$$
At $w=0$ the value is defined by continuity. The entire function $f$ is polynomially bounded in $1+|\Im s|$ on every half-plane $\Re s\ge-C$ by Euler summation on bounded strips and absolute convergence farther right. We use the [functional equation](https://dlmf.nist.gov/25.4)
$$
 \zeta(1-v)=2(2\pi)^{-v}\Gamma(v)\sin(\omega(1-v))\zeta(v). \tag{3}
$$

Here are the two regions in which we use the same coefficient estimate. Put $D=\log(k+|w|)$, $R=k/D$ and $W=|w|+R$.

* The central region is $|u|\le 3$, $\Re u\ge-1/8$.
* The outer region is $|w|\ge 2r$, $\Re w\ge1/2$, with either $D\le\sqrt k$ or $\Re w\ge3\sqrt k$.

In both regions, for $|z-R|\le R/3$ we have $|w+z|\asymp W$ and $\Re(w+z)\gg\sqrt k$. In the central region use $R/r\to1$. For the outer region use $\Re w\ge1/2$ and the two alternatives.

For $\epsilon=\pm1$ put $\lambda_\epsilon(z)=\psi(w+z)-d-i\epsilon\omega$ where $\psi=\Gamma'/\Gamma$. There is a unique solution $z_\epsilon$ in this disk of
$$
                           z_\epsilon\lambda_\epsilon(z_\epsilon)=k.
$$
Indeed $\log W=D+O(\log D)$, and [Stirling's estimates](https://dlmf.nist.gov/5.11) give $\lambda_\epsilon=D+O(\log D)$ and $\partial_z^j\lambda_\epsilon=O_j(W^{-j})$ for $j\ge1$. Thus $k/\lambda_\epsilon$ maps the disk into itself with Lipschitz constant $O(1/D)$. The solutions are locally holomorphic in $w$ and agree on overlaps by uniqueness and the strict interior bound
$$
 z_\epsilon=R(1+O(\log D/D)),\qquad
 z_+-z_-=O(R/D),\qquad \partial_w z_\epsilon=O(R/(WD)).
                                                        \tag{4}
$$
The second bound follows by subtracting the two fixed point equations and the third by implicit differentiation.

Set
$$
 \begin{split}
 B_\epsilon&=k+z_\epsilon^2\psi'(w+z_\epsilon),\\
 J_\epsilon&=\frac{\Gamma(w+z_\epsilon)e^{-(d+i\epsilon\omega)z_\epsilon}
                              z_\epsilon^{-k}}{\sqrt{2\pi B_\epsilon}},\\
 A_\epsilon&=e^{-dw+i\epsilon\omega(1-w)}J_\epsilon.
 \end{split}
$$
Use the standard log gamma on the right half-plane and principal logarithms of $z_\epsilon$ and $B_\epsilon=k(1+O(1/D))$. In particular logs of the products here and below are the sums of the indicated logarithms, without reducing imaginary parts modulo $2\pi$.

**Coefficient estimate.** Uniformly in both regions,
$$
              g_k(w)=\frac{A_+-A_-}{i}
                              +o(|A_+|+|A_-|).           \tag{5}
$$
Also
$$
       \partial_w(\log J_+-\log J_-)=O(1/D+1/k).         \tag{6}
$$
For (6), the saddle equation makes the logarithmic derivative of the numerator equal to $\psi(w+z_\epsilon)$ exactly. The two values differ by $O(R/(DW))$. The logarithmic derivatives of $B_\epsilon$ are $O(1/k)$ by (4).

### Proof of (5)

Extract the coefficient on $|z|=R$. Fix a small angle $\delta>0$ and separate $|\arg z|\le\delta$. We detail the size comparisons, since exponential cancellation on that arc would make an estimate using its maximum alone inadequate.

In the central region, Stirling on $\Re(w+z)\ge2$ gives
$$
 \log|\Gamma(w+z)|=\Re(w+z)\log k+o(k)
$$
uniformly for $|z|\le2R$ there. In fact $|w+z|\ll r$, and replacing $\log|w+z|$ by $\log k$ in the real-part term costs $O(r\log\ell)$, using boundedness of $v|\log v|$ on bounded positive intervals. It follows from (4) that
$$
 |A_\epsilon|=R^{-k}\exp(k(1+\Re u)+o(k)).                \tag{7}
$$
On the complementary arc the exponential in the integrand after factoring out $R^{-k}$ is at most
$$
           \exp\big(k\max(0,\Re u+\cos\delta)+o(k)\big),
$$
using (3) where $\Re(w+z)\ge2$ and the polynomial bound for $f$ elsewhere. This is exponentially smaller than (7).

In the outer region put $H=|\Gamma(w)e^{-dw}|e^{\omega|\Im w|}\gg1$ by Stirling. For $R/2\le |z|\le 2R$ with $\Re(w+z)\ge1/2$ we have
$$
 \log|\Gamma(w+z)/\Gamma(w)|=\Re z\log W+O(R).
$$
Indeed integrate the digamma function on the segment. The argument is bounded and the average of $\log(|w+vz|/W)$ over $0\le v\le1$ is bounded. For $|w|>4R$ this is immediate. Otherwise $|z|\asymp W$ and $|w+vz|\ge |z||v-v_0|$ for the real parameter $v_0$ of the nearest point to zero on the line. The negative part of $\log|v-v_0|$ has uniformly bounded integral. Thus
$$
              |A_+|+|A_-|=H R^{-k}\exp(k+o(k)).           \tag{8}
$$
On $|\arg z|\ge\delta$ and $\Re(w+z)\ge2$, (3) gives at most $H R^{-k}\exp(k\cos\delta+o(k))$. If $\Re(w+z)<2$ then $D\le\sqrt k$ for large $k$, as the other alternative forces $\Re w-R\ge2\sqrt k$. The polynomial bound then gives $R^{-k}\exp(O(D))$, again negligible.

On the small arc insert (3) and split the sine, retaining $\zeta(w+z)$ inside both integrals. The corrections $-1$ and $1/(w+z)$ in $f$ have contribution $O(R^{-k})$. Deform each separate arc to radius $|z_\epsilon|$ with fixed endpoint angles. All points used are in $|z-R|\le R/3$ for small $\delta$ and large $k$. The radial connectors are exponentially negligible in (7) or (8), by the same complementary-arc estimates and $|z|/R=1+O(\log D/D)$. At no stage does this deformation cross a singularity.

Parametrize the deformed arc by $z=z_\epsilon e^{iv}$. Relative to its value at $v=0$ the factor
$$
               \Gamma(w+z)e^{-(d+i\epsilon\omega)z}z^{-k}
$$
has logarithm $-B_\epsilon v^2/2+O(k|v|^3)$, since the first derivative vanishes and the third is $O(k)$ throughout $|v|\le2\delta$ by the estimates on $\lambda_\epsilon$. For small fixed $\delta$ its relative modulus is at most $e^{-kv^2/4}$. The arc contains $|v|\le k^{-2/5}$, where the cubic remainder is $o(1)$. Also $\zeta(w+z)=1+O(2^{-c\sqrt k})$ uniformly on the deformed arc. Gaussian integration with measure $dv/(2\pi)$ gives the factor $(2\pi B_\epsilon)^{-1/2}(1+o(1))$. The part outside this central Gaussian interval is negligible by the preceding modulus bound. This proves (5).

## 3. Excluding distant nonreal zeros

First take the outer region of §2 with $\Re w\ge1$. The pole contribution to the coefficient of $\zeta$ is negligible by (8) since $|w|\ge2r\ge2R$. Write
$$
             V(w)=\omega(1-w)+(\log J_+-\log J_-)/(2i).
$$
It is real on the real axis and $V'=-\omega+o(1)$ by (6). The definitions and derivative estimate extend throughout $\Re w\ge1/2$, even when (5) has not been asserted. Indeed the contraction and derivative proof uses only $|w+z|\asymp W$ and the right-half-plane Stirling estimates on that disk, which still hold. Thus $|\Im V(w)|\ge(\omega/2)|\Im w|$ by vertical integration. Dividing the coefficient by $2e^{-dw}\sqrt{J_+J_-}$ using the indicated logarithms gives
$$
                      \sin V(w)+o(1)e^{|\Im V(w)|}.
$$
A zero must have $|\Im w|=o(1)$ and be within $o(1)$ of a real level point $V(w_*)\in\pi\mathbb Z$. On the disk of radius $1/8$ about this point the same estimates hold. At the edge $|w|=2r$ one can use the central estimates or simply replace $2r$ by $3r/2$ in the outer argument, which used only $|w|/R>1$ bounded away from one for pole suppression. On the disk boundary $V(w)=V(w_*)-\omega(w-w_*)+o(1)$. Rouché's theorem gives one simple zero, necessarily real by conjugation.

It remains to exclude $1\le\Re w<3\sqrt k$ and $D>\sqrt k$ at high ordinates. By conjugation take $s=1-w$ with $t=\Im s>0$. Then $l=\log(t/(2\pi))\ge\sqrt k/2$ for large $k$. Use radius $p=k/l$ to extract the coefficient directly from $\zeta(s-z)$, since the pole lies outside. Uniformly on $|z|=p$, (3) gives
$$
       \zeta(s-z)=C(s)e^{lz}\zeta(w+z)(1+o(1)),
       \qquad C(s)=-(2\pi)^{-w}\Gamma(w)e^{-i\omega s}/i .
                                                        \tag{9}
$$
Indeed $\log w+i\omega=\log t+O(\sqrt k/t)$ and the gamma ratio error in the exponent is $O((1+p)^2/t)$. The omitted exponential in the sine has exponentially small relative size.

For $z=p e^{i\vartheta}$ with $|\vartheta|\le\pi/3$, the segment from $w+p$ to $w+z$ has real part at least $1+p/2$. On it $|\zeta'/\zeta|\le-\zeta'(1+p/2)/\zeta(1+p/2)\ll1/p$ by the Euler product, the Laurent expansion at one and exponential decay at infinity. Thus $\zeta(w+z)/\zeta(w+p)$ is bounded and equals $1+O(|\vartheta|)$ there.

For the rest of the circle use the completed function
$$
       \xi(v)=v(v-1)\pi^{-v/2}\Gamma(v/2)\zeta(v)/2 .
$$
If $v_1=w+z$ and $v_2=w+p+i\Im z$ then
$$
                            |\xi(v_1)|\le|\xi(v_2)|.
$$
In fact they have the same imaginary part, with $\Re v_1\le\Re v_2$ and midpoint real part at least one. Every nontrivial zero is therefore at least as far from $v_2$ as from $v_1$. Multiply these inequalities in the classical Hadamard product paired about $1/2$. To see that there is no leftover exponential, $\xi(1/2+v)$ is even of order one and nonzero at zero. Pairing opposite zeros in the genus-one factorization cancels their exponential factors and the linear exponential remaining outside is constant by evenness. See [Titchmarsh, *The Theory of the Riemann Zeta-function*, Chapter II](https://sites.math.rutgers.edu/~zeilberg/EM18/TitchmarshZeta.pdf).

Removing the gamma and polynomial factors by Stirling at height comparable to $t$ gives
$$
       |\zeta(w+z)|\ll e^{(p-\Re z)l/2}\,|\zeta(w+p)| .
$$
Here the ratio at $v_2$ and $w+p$ is bounded by the same logarithmic derivative estimate. Consequently on $|\vartheta|\ge\pi/3$ the normalized exponential times this ratio is $O(e^{3k/4})$. On the remaining arc the saddle is at $\vartheta=0$. The same Gaussian computation as before, using
$$
        k(e^{i\vartheta}-1-i\vartheta)
                    =-k\vartheta^2/2+O(k|\vartheta|^3),
$$
gives
$$
 [z^k]\zeta(s-z)=C(s)\zeta(w+p)p^{-k}
                           \frac{e^k}{\sqrt{2\pi k}}(1+o(1)).
$$
This is nonzero. In particular no hypothesis about the location of zeros inside the critical strip has entered the exclusion. All nonreal zeros to be counted now have $|u|\le2$.

## 4. An analytic coordinate for the central arc

In the central region, (7) shows that $\Pi_k(u)=1+o(1)$ for $|u|\le1/10$. For $1/10\le |u|\le2$ and $\Re u\ge0$ define
$$
 \begin{split}
 G_k(u)=\frac1k\big[ &(k+1)\Log(ru)-dru+i\omega(1-ru)\\
                     &+\log J_+(ru)+i c_k\big],
 \qquad e^{ic_k}=(-1)^{k+1}/i,\quad c_k\in\{-\pi/2,\pi/2\}.
 \end{split}                                             \tag{10}
$$
Here $\Log$ is the principal logarithm, and the functions extend to a fixed neighborhood of this compact half-annulus. Put $G_k^*(u)=\overline{G_k(\bar u)}$. Then
$$
 \Pi_k(u)=1+e^{kG_k(u)}+e^{kG_k^*(u)}
                +o(1)\big(|e^{kG_k(u)}|+|e^{kG_k^*(u)}|\big). \tag{11}
$$
The two exponentials have conjugate coefficients by construction. Moreover by (6), on the upper half of the half-annulus
$$
          k\Re(G_k-G_k^*)=(2\omega+o(1))r\,\Im u.        \tag{12}
$$
Indeed subtract the logarithms before integrating vertically, so the common $\Log(ru)$ cancels even on a segment through zero. The difference of the remaining logs extends throughout the central region. Their real parts agree on the real axis and (6) controls their difference along the segment.

Let
$$
 g(u)=1+\Log u+u,\qquad
 H_k(u)=(1+u)\big(\Log(1+u)-1-\log(2\pi\ell)-i\omega\big).
$$
Uniformly on a fixed neighborhood of the half-annulus,
$$
             G_k=g+H_k/\ell+O((\log\ell)^2/\ell^2).         \tag{13}
$$
The expansion holds also after differentiation on a slightly smaller neighborhood by Cauchy's estimate. To verify it put $v=z_+/r=1+O(\log\ell/\ell)$. Substituting Stirling's logarithm into (10) gives
$$
 \Log u+u+v-\Log v+
 \frac{u+v}{\ell}\big(\Log(u+v)-1-\log(2\pi\ell)-i\omega\big)
                         +O(\log k/k).
$$
Use $v-\Log v=1+O(|v-1|^2)$ and replace $v$ by one in the correction. This proves (13).

## 5. A count up to logarithmic error

Let $a_k,b_k$ be the positive solutions near $a,b$ of
$$
                 \Re G_k(a_k)=\Re G_k(i b_k)=0 ,
$$
respectively. They exist uniquely there by (13), since the corresponding derivatives in the two real variables for $g$ are $1+1/a$ and $1/b$. We claim
$$
       N_k^-=\frac{k}{2\pi}
               \big(\Im G_k(i b_k)-\Im G_k(a_k)\big)+O(\log k).
                                                        \tag{14}
$$

**The inverse coordinate.** The arc $\mathcal C$ has polar parametrization $u=\rho e^{i\theta}$ with $0\le\theta\le\pi/2$ and $1+\log\rho+\rho\cos\theta=0$. It is compact, contained in the interior of the annular range, and $g$ maps it one-to-one onto $i[0,\pi/2+b]$. In fact $\Re g'=1+\Re(1/u)>0$ on the right half-plane and integration on straight segments gives injectivity there and on the arc. Its imaginary coordinate increases strictly along the arc, since $\rho$ increases with $\theta$. The derivative never vanishes on the arc, including at $ib$, where the straight-segment argument applies by continuity. Consequently $g$ is injective on a fixed open neighborhood of the arc. Otherwise two points with the same image in arbitrarily small neighborhoods would converge along a subsequence to the same point of the arc, contradicting local injectivity. The same argument using uniform convergence of the derivatives gives injectivity of $G_k$ on a smaller fixed neighborhood for large $k$. Here local injectivity uniformly follows by keeping the derivative within half the modulus of its central value on small disks. The images contain a fixed neighborhood of the imaginary segment, by Rouché on finitely many such disks. The inverse functions there and their derivatives converge locally uniformly.

Put $y_0=\Im G_k(a_k)$, $y_1=\Im G_k(i b_k)$ and $u_k(y)=G_k^{-1}(iy)$. Along this curve $\Im u_k'(y)$ is bounded below by a positive constant, since $\Re(1/g')>0$ on the limiting arc. Near $y_1$ the derivative $\Re u_k'(y)$ is bounded above by a negative constant since $\Re(i/g'(ib))=-b/(1+b^2)$. These estimates hold on small extensions past the endpoints. In particular moving either cutoff $\Im u=0$, $\Re u=0$ by $O(1/r)$ changes the corresponding endpoint parameter by $O(1/r)$.

**The part away from the real axis.** Fix a sufficiently large constant $H$. When $\Im u\ge H/r$, (12) makes $|e^{kG_k^*}|/|e^{kG_k}|$ as small as desired by choosing $H$ large. Thus every zero there in the closed right half-annulus satisfies
$$
         |1+e^{kG_k}|\le \varepsilon|e^{kG_k}|
$$
for a small fixed $\varepsilon$. It follows first that $\Re G_k=O(1/k)$, so by compactness all such zeros are near $\mathcal C$ and the inverse coordinate applies. Next, $kG_k$ is within $1/4$ of some $(2j+1)\pi i$, taking $\varepsilon$ small enough. This follows by taking a logarithm in the disk about one for $-e^{-kG_k}$.

Consider the disks
$$
                     |kG_k(u)-(2j+1)\pi i|<1/2 .
$$
Here and below these are inverse images in the indicated coordinate neighborhood. Each has diameter $O(1/k)$. For every such disk lying in $\Im u\ge H/r$, $\Re u\ge1/r$ with center parameter $(2j+1)\pi/k$ between $y_0$ and $y_1$, Rouché gives exactly one simple zero. Indeed $|1+e^{kG_k}|/|e^{kG_k}|$ has a fixed positive lower bound on its boundary, whereas the other terms of (11) divided by $|e^{kG_k}|$ are smaller. The condition $\Re u\ge1/r$ is exactly $\Re s\le0$.

By the inverse estimates, all parameters in $[y_0+C_1/r,y_1-C_1/r]$ qualify for fixed sufficiently large $C_1$, and any counted zero in this part has parameter in $[y_0-C_1/r,y_1+C_1/r]$. For the upper count, each disk actually hit by such a zero still has imaginary part at least $H/(2r)$ throughout. It may cross $\Re u=1/r$, but is still in $\Re u\ge0$ since its diameter is $O(1/k)$. Rouché works there as well by choosing $H$ large enough at the outset. The count in this part is therefore the right side of (14), with error $O(1+k/r)=O(\log k)$.

**The part near the real axis.** Suppose $0<\Im u<H/r$. On the real segment in question $\partial_x\Re G_k(x)$ is bounded below by a positive constant, by (13). Both real parts in (11) change by $O(H/r)$ on moving vertically into this region. Thus for $\Re u<a_k-C_2/r$, with $C_2$ large, the constant one dominates and there are no zeros. For $\Re u>a_k+C_2/r$ the geometric mean of the two exponential moduli tends uniformly to infinity. Divide (11) by $2\exp(k(G_k+G_k^*)/2)$ to obtain
$$
            \cos V_k(u)+o(1),\qquad V_k=k(G_k-G_k^*)/(2i).
$$
The error is uniform here because the ratio of the two moduli is bounded in terms of $H$. By (6), $V_k'=-\omega r+o(r)$, and $V_k$ is real on the real axis. Hence every zero in this range is within $o(1/r)$ of a real level point $V_k\in\pi/2+\pi\mathbb Z$. On the circle of radius $1/(8r)$ about such a point the cosine is bounded away from zero, and Rouché and conjugation give just one real zero, as in §3. One can enlarge the range used for the estimates by decreasing $C_2$ by one and increasing $H$ by one, choosing $C_2$ initially with this margin. The upper endpoint $|u|=2$ has room in the central estimates by taking the annulus slightly larger.

All remaining zeros are in a disk $|u-a_k|\le C_3/r$. Take $C_3$ larger than $2(C_2+H+1)$. At the real point $a_k-2C_3/r$ the function $\Pi_k$ is $1+o(1)$, while on the disk about this point of radius $8C_3/r$ its modulus is at most $\exp(O(k/r))$ by (11) and the bounded derivatives. Jensen's formula gives $O(k/r)$ zeros with multiplicity in the concentric disk of half the radius, which covers the remaining region. This proves (14). It also proves the stated simplicity estimate and concentration near the arc. The weak limit follows by Riemann summation on the grid of step $2\pi/k$ in the inverse coordinate, because the inverse functions converge uniformly there and the exceptional count is $o(k)$.

## 6. Evaluation of the endpoint correction

By (13), both $a_k-a$ and $b_k-b$ are $O(\log\ell/\ell)$. Since $g$ is real on the positive real axis,
$$
        \Im G_k(a_k)=-\frac{\omega(1+a)}{\ell}
                                +O((\log\ell)^2/\ell^2).
$$
At the imaginary endpoint $\Re g(iy)=1+\log y$ and $\Im g(iy)=\pi/2+y$. Hence
$$
 \begin{split}
 b_k&=b-b\Re H_k(ib)/\ell+O((\log\ell)^2/\ell^2),\\
 \Im G_k(ib_k)&=\pi/2+b+
      \frac{\Im H_k(ib)-b\Re H_k(ib)}{\ell}
                        +O((\log\ell)^2/\ell^2).
 \end{split}
$$
The numerator in the second line is $(1+b^2)(\arctan b-\omega)$, since the real logarithmic correction cancels exactly. Substituting into (14) yields (1). $\square$

