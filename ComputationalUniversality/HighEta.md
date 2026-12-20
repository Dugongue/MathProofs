# A uniform left half-plane theorem for high derivatives of Euler's eta function

For a real order $\alpha\ge0$ write
$$
 E_\alpha(s)=\sum_{n\ge2}(-1)^{n-1}(\log n)^\alpha n^{-s}
                \qquad(\Re s>1).
$$
Up to a nonzero scalar these are the reverse Grünwald–Letnikov derivatives of $\eta(s)=(1-2^{1-s})\zeta(s)$ for $\alpha>0$. In particular $E_k=(-1)^k\eta^{(k)}$ for positive integers $k$, and $E_0=\eta-1$.

[Caparatta, Pauli and Saidak, *Contributions to the theory of the Euler eta function*, Conjecture 7.2](https://arxiv.org/pdf/2608.24765#page=20) attribute to Ricky Farr the conjecture that no positive integer derivative has a nonreal zero in $\Re s<0$.

**Theorem.** There are constants $A,B$ such that every nonreal zero $s$ of $E_\alpha$ with $\Re s\le0$, $\alpha\ge0$, satisfies
$$
                      \alpha\le A,\qquad |s|\le B .
$$
For $\alpha>A$ all zeros in the closed left half-plane are simple and real. Consecutive zeros there have spacing $2+o(1)$ uniformly as $\alpha\to\infty$.

Thus only finitely many pairs of integer order and nonreal zero can violate Farr's assertion. This proof does not exclude those finitely many possibilities or certify a numerical cutoff for them. The fractional-order restriction to a bounded set is useful because the cited paper reports nonreal left zeros at small fractional orders.

## 1. Two representations

We use a power integral followed by extraction of an ordinary coefficient. For $1\le\mu\le 2$ set
$$
 G_\mu(s)=\frac1{\Gamma(\mu)}
      \int_0^\infty u^{\mu-1}\big(\eta(s+u)-1\big)\,du .
$$
This is entire since $\eta$ is entire and $\eta(v)-1\ll 2^{-\Re v}$ for $\Re v\ge2$. For $k=\lfloor\alpha\rfloor+2$ and $\mu=k-\alpha$, absolute convergence on the right gives by termwise integration and differentiation
$$
                       E_\alpha(s)=k![z^k]G_\mu(s-z). \tag{1}
$$
This continues the original series to the plane. All estimates involving $\mu$ will be uniform for $1\le\mu\le2$.

Put $s=-x+it$, $w=1-s$, $\omega=\pi/2$ and $P(v)=(1-2^{-v})\zeta(v)$. By the [zeta functional equation](https://dlmf.nist.gov/25.4),
$$
 \eta(s)=-2\pi^{s-1}\Gamma(w)\sin(\omega s)P(w). \tag{2}
$$
For $\Re v>1$, $P(v)$ is the sum of $n^{-v}$ over odd positive integers. In particular it differs from one by $O(3^{-\Re v})$ for $\Re v\ge2$.

Here are details of a local consequence needed for the contour estimates. Write
$$
 H(s)=|\pi^{s-1}\Gamma(w)|e^{\omega|t|}.
$$
For $x$ sufficiently large, putting $L=\log(w/\pi)$ with the principal logarithm, one has
$$
 \frac{G_\mu(s)}{-2\pi^{s-1}\Gamma(w)}
 =\sum_{\epsilon=\pm1}\frac{\epsilon e^{i\epsilon\omega s}}{2i}
       (L-i\epsilon\omega)^{-\mu}
  + O\left(e^{\omega|t|}|L|^{-\mu}
        (|w|^{-1}+e^{-c x})\right). \tag{3}
$$

To verify this and record the tail bound, use [Stirling's estimates](https://dlmf.nist.gov/5.11). For $0\le u\le x-2$,
$$
 \left|\frac{\pi^u\Gamma(w-u)}{\Gamma(w)}\right|
                            \le(C/|w|)^u. \tag{4}
$$
Indeed integrate the real part of $\Gamma'/\Gamma(v)=\log v+O(1/|v|)$ on the horizontal segment. Use $|w-y|\ge|w|(1-y/\Re w)$ and $\int_0^u\log(1-y/\Re w)\,dy\ge-u$. At $u=x-2$, Stirling also gives $H(-2+it)\gg1$. For every $2\le U\le x-2$, the integral defining $G_\mu$, after restriction to $[0,U]$ and replacement of $\eta-1$ by $\eta$, consequently incurs an absolute error at most
$$
 C H(s)\big((1+U)(C/|w|)^U+|w|^B(C/|w|)^{x-2}\big). \tag{5}
$$
Here and below $B$ used in estimates denotes an absolute exponent. The first term follows from (4) and (2) up to $x-2$. The rest, including the discarded constants, is polynomial in $|w|$ by the polynomial growth of $\eta$ on $-2\le\Re s\le2$ and the exponential decay of $\eta-1$ farther right. Compare with $H(s)\gg (|w|/C)^{x-2}$. On $[0,2]$ the gamma ratio in (4) equals $e^{-uL}(1+O(1/|w|))$ and $P(w-u)=1+O(e^{-c x})$. Splitting the sine and extending the resulting two Laplace integrals to infinity proves (3).

Two consequences will be used. First $G_\mu(s)\ll H(s)$ on a sufficiently distant left half-plane. On its complement it has polynomial growth in $1+|t|$ by the integral and fixed-strip estimates. Second, for bounded $\alpha$ there are no far left nonreal zeros of $E_\alpha$. To see this choose $k$ from the finite set needed in (1). Apply Cauchy's estimate to the error in (3) on a circle of radius $1/\log|w|$ about $s$. On this circle $H$ varies by at most a bounded factor, by logarithmic differentiation of the gamma factor. The error in the $k$th derivative is thus
$$
 O\big(H(s)|L|^{k-\mu}(|w|^{-1}+e^{-cx})\big).
$$
Differentiating either main term with $(-\partial_s)^k$ multiplies it by $(L-i\epsilon\omega)^k(1+O_k(1/|w|))$ since its negative logarithmic derivative is $L-i\epsilon\omega+O(1/|w|)$ and each fixed higher logarithmic derivative is $O_k(1/|w|)$. Hence
$$
 E_\alpha(s)/(-2\pi^{s-1}\Gamma(w)L^\alpha)
             =\sin(\omega s)+o(e^{\omega|t|})
$$
as $x\to\infty$, uniformly in $t$ and bounded orders. Outside the radius $1/4$ disks centered at negative even integers the sine has modulus $\gg e^{\omega|t|}$ there. By Rouché each sufficiently far disk contains one simple zero, real by conjugation.

## 2. Location of the two saddles

We now take $k$ large. For all $x\ge-1/2$ let
$$
 D=\log(|w|+k),\quad R=k/D,\quad W=|w|+R,\qquad
 \lambda_\epsilon(z)=\psi(w+z)-\log\pi-i\epsilon\omega ,
$$
where $\psi=\Gamma'/\Gamma$. For $|z-R|\le R/2$ we have $|w+z|\asymp W$ since $\Re w\ge1/2$. Moreover $\log W=D+O(\log D)$. Stirling's estimates give
$$
 \lambda_\epsilon(z)=D+O(\log D),\qquad
 \lambda_\epsilon^{(j)}(z)=O_j(W^{-j})\quad(j\ge1).
$$
Thus $z\mapsto k/\lambda_\epsilon(z)$ takes this disk into itself with derivative $O(1/D)$ and has a unique fixed point $z_\epsilon$ there. The points depend holomorphically on $s$ by the implicit function theorem. The estimates
$$
 z_\epsilon=R(1+O(\log D/D)),\qquad
 z_+-z_-=O(R/D),\qquad
 \partial_s z_\epsilon=O(R/(WD))
$$
follow respectively from substitution, comparison of the two contractions and implicit differentiation. The notation $+$ and $-$ denotes $\epsilon=1$ and $\epsilon=-1$.

Define
$$
 \begin{split}
 B_\epsilon&=k+z_\epsilon^2\psi'(w+z_\epsilon),\\
 J_\epsilon&=\frac{\Gamma(w+z_\epsilon)
     \exp(-(\log\pi+i\epsilon\omega)z_\epsilon)\,z_\epsilon^{-k}}
      {\sqrt{2\pi B_\epsilon}}\,
        \left(\log((w+z_\epsilon)/\pi)-i\epsilon\omega\right)^{-\mu}.
 \end{split} \tag{6}
$$
All the factors have consistent holomorphic logarithms, taking the standard log gamma on the right half-plane and principal branches for $z_\epsilon,B_\epsilon$ and the last power. Indeed $B_\epsilon=k(1+O(1/D))$. The logarithmic derivative in $s$ of the numerator in (6) is precisely $-\psi(w+z_\epsilon)$ since the $z_\epsilon$ derivative of its logarithm vanishes. The remaining factors contribute $O(1/k+1/(WD))$ by the estimates just given. Consequently
$$
 \Theta(s)=\omega s+\frac{\log J_+-\log J_-}{2i}
 \quad\text{satisfies}\quad
                   \Theta'(s)=\omega+O(1/D+1/k). \tag{7}
$$
In deriving (7) use $|\psi(w+z_+)-\psi(w+z_-)|\ll R/(WD)$. The logarithms are conjugate on the real axis, so $\Theta$ is real there. These facts hold on the entire region $x\ge-1/2$, including where no coefficient estimate has yet been made.

## 3. Coefficient estimate when the saddle is far to the left

Consider
$$
        x\ge-1/2,\qquad D\le\sqrt k\quad\text{or}\quad x\ge3\sqrt k ,
                                                        \tag{8}
$$
where $x\ge-1/2$ is common to the two alternatives. We prove uniformly here that
$$
 \frac{E_\alpha(s)}{-2k!\pi^{s-1}\exp((\log J_++\log J_-)/2)}
               =\sin\Theta(s)+o(1)e^{|\Im\Theta(s)|}. \tag{9}
$$
In particular the error in (9) is small on the scale of the larger of the two exponential terms, even at a cancellation.

Use the circle $|z|=R$ in (1). For $R/2\le|z|\le2R$ with $\Re(w+z)\ge1/2$ we have
$$
 \log|\Gamma(w+z)/\Gamma(w)|=\Re z\,\log W+O(R). \tag{10}
$$
To see this integrate $\psi$ along the segment. Its imaginary part is bounded and its real part differs from $\log|w+vz|$ by $O(1)$ for $0\le v\le1$. The average of $\log(|w+vz|/W)$ is bounded in absolute value. This is immediate for $|w|>4R$. Otherwise $|z|\asymp W$. Use $|w+vz|\ge|z||v-v_0|$, with $v_0$ the real projection parameter nearest to the origin on the extended line. The negative part of $\log|v-v_0|$ has bounded integral independently of $v_0$.

It follows in particular that
$$
 |J_\epsilon|=
 |\Gamma(w)| R^{-k}D^{-\mu} k^{-1/2}
                 \exp\left(k+O(k\log D/D)\right). \tag{11}
$$
Fix a small positive angle $\delta$ independent of $k$. On $|\arg z|\ge\delta$ the integral is exponentially smaller than the scale
$$
                   H(s)R^{-k}D^{-\mu}\exp(k+o(k)).
$$
Indeed if $s-z$ is sufficiently far left, (3) and (10) bound the integrand in the angular coefficient integral by
$$
 H(s) R^{-k}D^{-\mu}
           \exp\big(k\cos\delta+O(k\log D/D)+o(k)\big).
$$
For $D\le\sqrt k$ we may absorb any fixed power of $D$ into $\exp(o(k))$. For $D>\sqrt k$ in (8), $x\ge3\sqrt k$ and $R<\sqrt k$, so the full circle is far left and $\log|w+z|\asymp D$, giving the displayed factor $D^{-\mu}$ directly. In the remaining case $D\le\sqrt k$ and $s-z$ is to the right of a fixed line. Polynomial growth from §1 gives only $\exp(O(D))$ before the factor $R^{-k}$. This suffices since $H(s)\gg1$ for $\Re w\ge1/2$, by Stirling.

On the arc $|\arg z|\le\delta$ one must separate the two terms **before** moving the contour. Use (5) at $s-z$ with the fixed cutoff $U=(x+R)/8$. In (8), $x+R\gg\sqrt k$. Throughout $|z-R|\le R/3$ we have
$$
 x+\Re z\ge (x+R)/2,\qquad |w+z|\asymp W .
$$
Thus the error in (5) is at most $H(s-z)D^{-\mu}\exp(-c_1 k)$ for some $c_1>0$, since $UD\gg k$ and $U\to\infty$. In particular this holds on the short arc for small $\delta$. By (10) and (11) the resulting coefficient error is negligible. The two exact terms from (2) in the truncated integral have, after removing the outside factor $-2\pi^{s-1}\epsilon e^{i\epsilon\theta_0}/(2i)$ with $\theta_0=\omega s$, the form
$$
 \Gamma(w+z)e^{-(\log\pi+i\epsilon\omega)z} Q_\epsilon(z)
$$
where
$$
 Q_\epsilon(z)=\frac1{\Gamma(\mu)}\int_0^U u^{\mu-1}
       \frac{\Gamma(w+z-u)}{\Gamma(w+z)}\pi^u
               e^{i\epsilon\omega u} P(w+z-u)\,du .
$$
These amplitudes are holomorphic there. Uniformly on that disk,
$$
 Q_\epsilon(z)=
       \big(\log((w+z)/\pi)-i\epsilon\omega\big)^{-\mu}(1+o(1)).
                                                        \tag{12}
$$
In fact $P(w+z-u)=1+O(e^{-c_2\sqrt k})$. On $[0,2]$ apply the local gamma ratio from §1, and on $[2,U]$ apply (4), which bounds that contribution by $O(W^{-2})$. This proves (12).

For each sign deform just this arc radially to radius $|z_\epsilon|$, retaining the endpoint angles. The radial connectors are exponentially negligible by (10) and (12). More explicitly their exponential factor relative to $|\Gamma(w)| R^{-k}D^{-\mu}$ is at most $\exp(k\cos\delta+O(k\log D/D))$ because $|z|/R=1+O(\log D/D)$. The contour stays inside $|z-R|\le R/3$ if $\delta$ is sufficiently small and $k$ sufficiently large.

On the new arc write $z=z_\epsilon e^{iv}$. After division by its value at $v=0$ the factor $\Gamma(w+z)e^{-(\log\pi+i\epsilon\omega)z} z^{-k}$ has logarithm
$$
                   -B_\epsilon v^2/2+O(k|v|^3).
$$
The linear term vanishes by the saddle equation. The third derivative is $O(k)$ uniformly for $|v|\le2\delta$ by the bounds on $\lambda_\epsilon$ and its derivatives. Shrink $\delta$ once so that the absolute value of the ratio is at most $\exp(-kv^2/4)$. Since $\arg z_\epsilon=o(1)$, the arc includes $|v|\le k^{-2/5}$. There the cubic error is $o(1)$ and the amplitude in (12) can be replaced by its value at $z_\epsilon$ with relative error $o(1)$. The rest contributes exponentially little in $k^{1/5}$. Gaussian integration with measure $dv/(2\pi)$ gives $1/\sqrt{2\pi B_\epsilon}$, up to relative $o(1)$, since $B_\epsilon/k\to1$. We obtain $J_\epsilon(1+o(1))$ for each arc integral with the outside factor removed. Summation, using (11) for the discarded terms, proves (9).

### Consequences for zeros

For fixed $x$ integrate (7) from the real axis. Uniformly $|\Im\Theta(-x+it)|\ge\omega|t|/2$ for sufficiently large $k$. By $|\sin(a+ib)|^2=\sin^2 a+\sinh^2 b$, every zero in (8) has $|t|=o(1)$ and $\Theta(-x)$ within $o(1)$ of an integral multiple of $\pi$. For $x\ge0$, (7) then gives a unique nearby real point $s_*$ with $\Theta(s_*)$ equal to that multiple. The whole disk of radius $1/8$ about $s_*$ lies in (8) for large $k$. Indeed the bounded-height portion of $x\ge-1/2$ is covered by (8). On the boundary,
$$
           \Theta(s)-\Theta(s_*)=\omega(s-s_*)+o(1)
$$
uniformly by (7). Hence (9) and Rouché's theorem give exactly one simple zero there, real by conjugation. Conversely the disk argument applies to every such level point on the negative real axis, locating its zero within $o(1)$ of the level point. Monotonicity and (7) show that successive level points have spacing $2+o(1)$ uniformly. The same follows for the successive nonpositive zeros, with at most the endpoint disk straddling the origin.

## 4. The remaining heights

It remains to handle $0\le x<3\sqrt k$, $D>\sqrt k$, and to exclude unbounded heights for bounded orders and bounded $x\ge0$. By conjugation let $t>0$. Write
$$
        l=\log(t/\pi),\qquad r=k/l,\qquad
        H_0(s)=\pi^{s-1}\Gamma(w)e^{-i\omega s}/i .
$$
For the remaining large orders $l\ge\tfrac12\sqrt k$, $r\le 2\sqrt k$ and $x=O(l)$. The bounded-order assertion also requires only $x=O(l)$ as $l\to\infty$. We use (1) on $|z|=r$. For real $u\ge0$ write $v=\Re z-u$. For $0\le u\le x+r+3$, (2) and Stirling give
$$
 \eta(s-z+u)=H_0(s)e^{l(z-u)}P(w+z-u)(1+o(1)). \tag{13}
$$
This is a product identity with uniform relative error in the factors preceding $P$. Indeed $\log(w/\pi)+i\omega=l+O((1+x)/t)$ and the gamma expansion costs $O((1+x+r)^2/t)$ in the exponent. The other exponential from the sine has relative size $O(e^{-\pi(t-r)})$. Also
$$
                 |H_0(s)|\asymp t^{1/2}e^{lx}.
$$

We record a crude estimate valid through the whole range of $u$ above:
$$
 \frac{|\eta(s-z+u)-1|}{|H_0(s)|}
       \ll (1+l)^C
       \left(e^{lv}+e^{lv/2}+e^{-l(x+1/2)}\right). \tag{14}
$$
If $x+v\ge0$, use (13) and $|\zeta(\sigma+i\tau)|\ll\log t$ for $\sigma\ge1$, $|\tau-t|\le r$ or $|\tau+t|\le r$, by truncation at $t$ in Euler summation. If $0\le-x-v\le1$, use $|\zeta(\sigma+i\tau)|\ll t^{(1-\sigma)/2}\log t$ there and $|1-2^{1-s+z-u}|\le3$. This gives the second term since $x\ge0$. The quoted convexity bound follows by the standard Phragmén–Lindelöf argument on $[0,1]$ from the boundary estimates above and the functional equation, after removing the pole. For instance apply the maximum principle at height $\tau$ to
$$
  \frac{s'-1}{s'+1}\zeta(s')t^{(s'-1)/2}e^{(s'-i\tau)^2}
$$
on this strip. The Gaussian localizes both boundary estimates to $O(\log t)$ and removes the horizontal edges. Farther right the last term of (14) suffices. For $u>x+r+3$, integrating the bound $\eta(s-z+u)-1\ll 2^{x+r-u}$ against $u^{\mu-1}$ costs at most $O((1+x+r)^2)$ before normalization.

### 4.1. Moderate logarithmic height

First take $k\to\infty$ with $l\le k^8$. By the Euler product
$$
 |P(w+r)|^{-1}\le\zeta(1+x+r)\le1+1/r.
$$
In the coefficient integral put $z=r e^{i\vartheta}$. Apart from the range
$$
                    |\vartheta|\le\pi/3,\qquad 0\le u\le r/4,
$$
we have $v\le3r/4$. By (14), after division by $H_0(s)P(w+r)$, the discarded integral is bounded in absolute value by a polynomial in $k$ times $r^{-k}\exp(3k/4)$. This is negligible against $r^{-k}e^k l^{-\mu}/\sqrt k$.

In the retained range the segment joining $w+r$ and $w+z-u$ has real part at least $1+r/4$. On it
$$
        |P'/P|\le-\zeta'(1+r/4)/\zeta(1+r/4)\ll 1/r,
$$
using the Laurent expansion at one and exponential decay for large $r$. Thus the ratio $P(w+z-u)/P(w+r)$ is bounded and is $1+o(1)$ when $|\vartheta|\le k^{-2/5}$ and $lu\le k^{1/3}$. On the rest of the retained range, $e^{k(\cos\vartheta-1)-lu}$ makes the normalized integral negligible. The subtracted constant in $G_\mu$ costs polynomial size divided by $|H_0|$. In the central range apply (13) and use
$$
 e^{k(e^{i\vartheta}-1-i\vartheta)}
         =e^{-k\vartheta^2/2}(1+o(1)).
$$
The radial integral in $u$ gives $\Gamma(\mu)l^{-\mu}(1+o(1))$. Consequently
$$
 [z^k]G_\mu(s-z)
   =H_0(s) P(w+r) l^{-\mu} r^{-k}
                    \frac{e^k}{\sqrt{2\pi k}}(1+o(1)), \tag{15}
$$
which excludes zeros.

### 4.2. Unbounded logarithmic height relative to the order

Take $l>k^8$ and let $l\to\infty$, now allowing $k$ fixed. Put $\delta=l^{-3/4}$. We use the classical Vinogradov–Korobov estimates, as stated in [Ford, *Vinogradov's integral and bounds for the Riemann zeta function*](https://arxiv.org/abs/1910.08209) and [Mossinghoff, Trudgian and Yang, *Explicit zero-free regions for the Riemann zeta-function*](https://arxiv.org/abs/2212.06867). They imply
$$
 \left|\frac{P'}P(\sigma+i\tau)\right|\ll l^{3/4}\log l
          \quad(\sigma\ge1-\delta,\quad ||\tau|-t|\le1). \tag{16}
$$
Indeed on a disk of radius $6\delta$ about $1+2\delta+i\tau$ the zeta function has no zeros for large $t$, since $\delta=o(l^{-2/3}(\log l)^{-1/3})$. Its modulus is at most a power of $l$ on the disk by the bound $|\zeta(v)|\ll t^{C(1-\Re v)^{3/2}}l^{2/3}$ to the left of one and Euler summation to the right. The logarithm at the center on the Euler-product branch is $O(\log l)$ in modulus. Borel–Carathéodory on radius $5\delta$, then Cauchy's estimate on radius $4\delta$, give (16) for $\zeta$. Farther right use the Euler product directly. The odd-prime factor and its inverse are bounded there. This also gives $|P(w)|^{-1}\ll l^C$ by the same logarithm bound and absolute convergence farther right.

Now $r\le l^{-7/8}=o(\delta)$. Uniformly for $|z|=r$, $0\le u\le\delta/2$, the ratio $P(w+z-u)/P(w)$ has a logarithm of size
$$
               O((r+u)l^{3/4}\log l)=o(1)+o(lu).
$$
Thus after the change $y=lu$, the normalized integrand in (13) converges to the gamma integrand uniformly on bounded $y$ and is dominated in absolute value by $C(1+y)e^{-y/2}$ after removing $H_0(s)P(w)e^{lz}l^{-\mu}$. For $u\ge\delta/2$ we have $v\le-\delta/3$. By (14) and the final tail estimate, the rest, normalized by the same factors, is $O(l^C\exp(k-c l^{1/4}))=o(1)$. Here $|e^{lz}|\ge e^{-k}$ and $k<l^{1/8}$. The discarded constant on the first interval satisfies the same conclusion. It follows uniformly on the circle that
$$
        G_\mu(s-z)=H_0(s)P(w)e^{lz}l^{-\mu}(1+o(1)).
$$
For coefficient extraction the integral of the absolute majorant costs only a constant factor. Indeed
$$
 \frac1{2\pi}\int_{-\pi}^{\pi}e^{k\cos\vartheta}\,d\vartheta
                   \ll e^k/\sqrt k\asymp k^k/k!
$$
by the Gaussian bound on cosine and Stirling. Hence
$$
      [z^k]G_\mu(s-z)
       =H_0(s)P(w) l^{-\mu}\frac{l^k}{k!}(1+o(1)).
$$
This excludes zeros in the remaining region.

## 5. Conclusion

Sections 2–4 cover the closed left half-plane for all sufficiently large real orders. For orders in any bounded interval, §1 excludes nonreal zeros sufficiently far left and §4.2 excludes sufficiently large heights in the remaining strip. Thus all possible exceptions lie in a bounded region of order and position. For integer orders this leaves only finitely many zeros since each $E_k$ is a nonzero entire function. $\square$
