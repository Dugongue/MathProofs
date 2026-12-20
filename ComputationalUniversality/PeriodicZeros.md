# The global zero distribution of high derivatives of periodic Dirichlet series

## 1. A curve and an area measure

Let $a(n)$ be a nonzero complex periodic sequence of period $q$, with mean $m$. Write
$$
 F(s)=\sum_{n\ge1}a(n)n^{-s},\qquad
 n_0=\min\{n\ge2:a(n)\ne0\},\qquad
 \ell=\log k,\quad r=k/\ell .
$$
We study integer derivatives as $k\to\infty$. Give every zero of $F^{(k)}$, with multiplicity, mass $1/k$ at
$$
                           z=(s-1)/r=x+iy.
$$
Call this locally finite measure $\nu_k$. Let $\mathcal S$ be the closed Szegő curve
$$
             |ze^{1-z}|=1,\qquad |z|\le1 ,
$$
with counterclockwise orientation. This is the curve familiar from [Szegő's theorem on exponential sections and the refinements of Carpenter, Varga and Waldvogel](https://doi.org/10.1216/rmjm/1181072998).

**Theorem 1.** Locally weakly on the entire plane,
$$
 \nu_k\longrightarrow
  \mathbf1_{x>1}\frac{dx\,dy}{2\pi x^2}
   +\mathbf1_{m\ne0}\frac{d\arg(ze^{1-z})|_{\mathcal S}}{2\pi}.
                                                        \tag{1}
$$
The curve term has total mass one. Its presence depends only on whether the original series has a pole. The area term is independent of every coefficient and of the period.

**Theorem 2.** Fix $X>1$ and $B>0$. For some $\epsilon>0$, uniformly in every real $Y$,
$$
 \#\left\{\rho:F^{(k)}(\rho)=0,\ 
       \Re\rho>1+rX,\ rY<\Im\rho\le r(Y+B)\right\}
 =\frac{Bk}{2\pi}\left(\frac1X-\frac{\log n_0}{\ell}\right)
                                      +O(k^{1-\epsilon}). \tag{2}
$$
Either endpoint convention is allowed. The implied constants can depend on $a,X,B$. The same estimate holds for lengths between zero and $B$ with the corresponding length in the main term. Theorem 2 controls escape to the right in (1), even for vertical windows moving arbitrarily fast. In fact it needs only bounded coefficients, a nonzero first coefficient at $n_0\ge2$ after discarding the constant, and a set of indices of bounded gaps on which the coefficient moduli are bounded below by a positive constant.

### Consequence for zeta and eta

For $F=\zeta$ or $\eta$, let $N_{F,k}(T)$ count all zeros of $F^{(k)}$ with $0<\Im s\le T$. For every fixed $B>0$,
$$
 \begin{split}
 N_{\eta,k}(Br)&=\frac{B}{2\pi}k+o(k),\\
 N_{\zeta,k}(Br)&=\left(\frac{B}{2\pi}+
          \frac1{2\pi}\int_{\mathcal S\cap\{0<y\le B\}}
                      d\arg(ze^{1-z})\right)k+o(k).
 \end{split}                                             \tag{3}
$$
In particular the difference is $k/2+o(k)$ when $B\ge1$. Indeed the two preceding left-half-plane proofs exclude all nonreal zeros with $x\le-2$ for large $k$. The argument for the zeta derivative uses the outer region in the limiting-curve proof, and the one for eta uses the uniform high-order theorem. Now apply (1) on a bounded rectangle and (2) on its right complement. No side carries limiting mass. This is a simultaneous large-order, growing-height limit. A zero-counting formula whose error depends on a fixed order would not imply it.

## 2. One point controls a half-plane

The [Hurwitz zeta representation](https://dlmf.nist.gov/25.11) gives
$$
 F(s)=q^{-s}\sum_{n=1}^q a(n)\zeta(s,n/q).
$$
The residue at one is $m$, and $f(s)=F(s)-m/(s-1)$ is entire with polynomial growth in $1+|\Im s|$ on every half-plane $\Re s\ge-C$, by Euler summation and absolute convergence. Put
$$
 D_k(z)=\frac{(-1)^k r^{k+1}}{k!} F^{(k)}(1+rz),
 \qquad H_k(z)=D_k(z)-m z^{-k-1}.
$$
Thus $H_k$ is entire and $H_k(z)=r^{k+1}[v^k]f(1+rz-v)$. We show
$$
            k^{-1}\log|H_k(z)|\longrightarrow 1-x
                         \quad\text{in }L^1_{\rm loc}(x<1). \tag{4}
$$

For bounded $z$, Cauchy's estimate on $|v|=r$ gives
$$
 k^{-1}\log|H_k(z)|\le\max(0,1-x)+o(1)                    \tag{5}
$$
uniformly. In fact, writing $w=v-rz$, the [Hurwitz reflection formula](https://dlmf.nist.gov/25.11.E9) gives for $\Re w\ge2$
$$
 F(1-w)=\frac{2\Gamma(w)}{q}\left(\frac{q}{2\pi}\right)^w
           \sum_{j\ge1}\frac{c_j e^{i\pi w/2}+c_{-j}e^{-i\pi w/2}}{2j^w},
 \qquad c_j=\sum_{n=1}^q a(n)e^{-2\pi ijn/q}.             \tag{6}
$$
Use Stirling, $\log|\Gamma(w)|\le\Re w\log k+o(k)$ for $|w|\ll r$, and the polynomial bound elsewhere.

It suffices to attain the bound at **one point** with $x<1$. Here is a proof giving a point even for complex coefficients. Choose the least $h\ge1$ with $c_h$ or $c_{-h}$ nonzero, and choose $\epsilon\in\{-1,1\}$ with $c_{\epsilon h}\ne0$. Set
$$
                       z_0=-1+i\epsilon .
$$
On a small fixed arc about $v=r$ the term $j=h$ with sign $\epsilon$ dominates (6) with relative error $O(e^{-cr})$, since $\Re w\gg r$ and $\epsilon\Im w\le-r/2$. Both statements also hold throughout $|v-r|\le r/3$. The subtracted simple pole is negligible there. Set
$$
     d=\log(q/(2\pi h))+i\epsilon\pi/2,\quad
     \Phi(v)=\Gamma(v-rz_0)e^{d(v-rz_0)}.
$$
The saddle $v_*$ satisfying $v_*(\psi(v_*-rz_0)+d)=k$, with $\psi=\Gamma'/\Gamma$, exists uniquely on this disk for large $k$. Indeed $k/(\psi(v-rz_0)+d)$ is a contraction into the disk with derivative $O(1/\ell)$ by [Stirling's estimates](https://dlmf.nist.gov/5.11), and $v_*/r=1+O(\log\ell/\ell)$.

Extract the coefficient on the circle of radius $|v_*|$. The size of $\Phi(v_*)v_*^{-k}r^{k+1}$ is $\exp(2k+o(k))$ by Stirling. Outside a fixed small central arc $|\arg v|\le\delta$, the bound in (5) on this slightly changed circle improves to $\exp((1+\cos\delta)k+o(k))$ for the absolute integrand including $r^{k+1}v^{-k}$. Inside this arc write $v=v_* e^{it}$. The logarithm of the ratio of $\Phi(v)v^{-k}$ to its central value is
$$
  -\tfrac12\big(k+v_*^2\psi'(v_*-rz_0)\big)t^2+O(k|t|^3).
$$
Here the coefficient in parentheses is $k+O(k/\ell)$ and the third derivative is $O(k)$ on the arc, again by Stirling. For small $\delta$ the ratio has modulus at most $\exp(-kt^2/4)$. On $|t|\le k^{-2/5}$ the cubic error tends uniformly to zero, and the Gaussian tail beyond this interval is negligible. Hence the central integration with measure $dt/(2\pi)$ contributes $(1+o(1))/\sqrt{2\pi k}$ times the central value and the nonzero factor $c_{\epsilon h}/q$. The same Gaussian bound controls the integrated error $O(e^{-cr})$. This proves $k^{-1}\log|H_k(z_0)|\to2$.

To deduce (4), subtract the harmonic function $1-x$ from $k^{-1}\log|H_k|$. On every compact subset of $x<1$ the resulting subharmonic functions have upper bound tending to zero by (5). At $z_0$ their values tend to zero. The disk mean inequality therefore gives convergence to zero in $L^1$ on any disk centered there and compactly contained in the half-plane. This propagates along any finite chain of small overlapping disks. Explicitly along a compact path take fixed radius $\rho$ with the $4\rho$ neighborhood inside the domain and steps shorter than $\rho/4$. From $L^1$ convergence on a radius-$\rho$ disk choose points within $\rho/4$ of the next center where the values tend to zero. The mean inequality at those points on disks of radius $2\rho$ gives convergence on the next disk. Finite coverings give (4).


## 3. Resolving the terms on the right

Fix $x_0>1$ and choose $1/x_0<\gamma<1$. For $x\ge x_0$, $D_k$ is an absolutely convergent exponential sum with frequencies $r\log n$ in $y$. Put $N=\lfloor k^\gamma\rfloor$ and
$$
       b_n(x)=\frac{r^{k+1}}{k!}|a(n)|(\log n)^k n^{-1-rx},
       \qquad h_k(x)=k^{-1}\log\max_{2\le n\le N} b_n(x).
$$
The functions $h_k$ are convex and Lipschitz with constant at most $\gamma$. For $u_n=\log n/\ell$, Stirling gives
$$
  k^{-1}\log b_n(x)=1+\log u_n-xu_n+
          \frac{\log |a(n)|-\log n}{k}+O(\ell/k).          \tag{7}
$$
Terms with zero coefficient are omitted. The error independent of $n$ comes from the common normalization.

Uniformly on $x\ge x_0$ we have
$$
                      \sum_{n>N} b_n(x)\ll e^{kh_k(x)-ck} . \tag{8}
$$
At $x=x_0$ the maximum of $1+\log u-x_0 u$ is at $1/x_0$. There is an index with coefficient bounded below within bounded distance of $k^{1/x_0}$, so this maximum is reached up to $o(1)$ in (7). The tail begins past a fixed gap from this maximum. More explicitly bound $|a(n)|$ by a constant and compare the decreasing tail to the integral of $(\log t)^k t^{-1-rx_0}$. The substitution $u=\log t/\ell$ gives, after normalization, the integral of $\exp(k(1+\log u-x_0u))$ times polynomial factors in $k$. Its exponent decreases with derivative bounded away from zero after division by $k$ for $u\ge\log N/\ell$. Thus the tail is exponentially small relative to the selected term. For larger $x$ its ratio to the same term can only decrease.

Write $v_k(z)=k^{-1}\log|D_k(z)|$. We claim, for fixed $X>x_0$, $M,B>0$ and $0<\tau<1-\gamma$,
$$
 \int_X^{M\ell+2}\int_Y^{Y+B}|v_k(x+iy)-h_k(x)|\,dy\,dx
                       \ll (1+\ell)k^{-\tau}             \tag{9}
$$
uniformly in $Y$. The triangle inequality and (8) give $v_k\le h_k+O(\ell/k)$. For the lower average consider the first $N$ terms on any vertical interval of length $\rho=k^{-\tau}$. Their mean square is $(1+o(1))\sum_{n\le N}b_n^2$. Indeed integrating the cross terms and using $2b_mb_n\le b_m^2+b_n^2$, their total is bounded by
$$
 \frac{C N\log(2N)}{r\rho}\sum_{n\le N}b_n^2=o(1)\sum_{n\le N}b_n^2,
$$
because $|\log(m/n)|\ge|m-n|/N$. Thus, by (8), every such interval contains a point with $v_k\ge h_k-O(1/k)$. Cover the rectangle in (9) by squares of side $\rho$. In each choose such a point on its central vertical line and use the subharmonic mean inequality on the disk of radius $2\rho$ about it, still in $x>x_0$. Since $h_k$ varies by $O(\rho)$ there and $\ell/k=o(\rho)$, the integral of $|v_k-h_k|$ over the square is $O(\rho^3)$. Summing proves (9).

On any compact interval in $x>x_0$ we have $h_k\to-\log x$ uniformly by the same maximum argument as in (8), with indices within bounded distance of $k^{1/x}$. Moreover, on a fixed neighborhood of each $X>x_0$ every one-sided slope satisfies
$$
                  h_k'(x)=-1/x+O(k^{-\delta})             \tag{10}
$$
for some $\delta>0$. Indeed the approximating index realizes a value within $O(k^{-2\delta})$ of the continuous maximum in (7) for sufficiently small $\delta$, uniformly there. The boundedness of $|a(n)|$ and the strict quadratic loss of $1+\log u-xu$ near its maximum force every maximizing $u_n$ to be within $O(k^{-\delta})$ of $1/x$. The possible slopes are $-u_n$.

Finally for $M>2+1/\log n_0$ and $x\ge M\ell$ the term at $n_0$ strictly dominates, since
$$
 \frac{\log n}{\log n_0}\le (n/n_0)^{1/\log n_0}
                  \qquad(n>n_0).
$$
The sum of all remaining relative moduli is $O(\sum_{n>n_0}(n/n_0)^{-2k})=o(1)$. There are no zeros there, and $h_k$ has slope $-\log n_0/\ell$.

## 4. Counting uniformly in moving windows

In $x>x_0$ the zero measure is $(2\pi)^{-1}\Delta v_k$ in distributions. For a smooth compactly supported test function $\varphi$ there, (9) gives
$$
 \int\varphi\,d\nu_k=
  \frac1{2\pi}\iint\varphi(x,y)\,d h_k'(x)\,dy+
     O\big((1+\ell)k^{-\tau}\|\Delta\varphi\|_\infty\big) \tag{11}
$$
if the support fits the indicated rectangle, allowing a fixed margin at $X$ and at the vertical endpoints. Here $d h_k'$ is the positive second derivative measure of the convex function. Formula (11) is just integration by parts, using that $h_k$ is independent of $y$.

For the rectangle of Theorem 2 choose upper and lower smooth cutoffs between zero and one with transition widths $\lambda=k^{-\eta}$, using products of one-variable cutoffs. For the unbounded right side use a common cutoff supported up to $M\ell+1$ and equal to one through $M\ell$. Both measures vanish farther right. The second derivative bounds are $O(\lambda^{-2})$. The integral in $y$ of the vertical cutoff is $B+O(\lambda)$, uniformly also for smaller lengths, taking the lower cutoff zero when necessary. By (10) and the terminal slope, the horizontal integral against $d h_k'$ lies between
$$
            1/X-\log n_0/\ell\ \pm O(\lambda+k^{-\delta}).
$$
These estimates use the total slope increments from $X\pm\lambda$ to $M\ell$ and so include any endpoint atoms. Taking $0<\eta<\tau/3$ proves (2) with some power saving. The proof used only the coefficient assumptions in Theorem 2.

## 5. Passing through the transition

To work with entire functions set
$$
 W_k(z)=
 \begin{cases}
 D_k(z),&m=0,\\
 z^{k+1}D_k(z)=m+z^{k+1}H_k(z),&m\ne0,
 \end{cases}
 \qquad U_k=k^{-1}\log|W_k|.
$$
No zeros are added at the origin. We have $\nu_k=(2\pi)^{-1}\Delta U_k$. For $m=0$ the limit potential is
$$
 U(z)=
 \begin{cases}
             1-x,&x\le1,\\
             -\log x,&x>1 .
 \end{cases}                                             \tag{12}
$$
For $m\ne0$ it is
$$
 U(z)=
 \begin{cases}
     \max\{0,1-x+\log|z|\},&x\le1,\\
     \log|z|-\log x,&x>1 .
 \end{cases}                                             \tag{13}
$$
At zero in (13) take $U(0)=0$.

To verify this, (4) and (9) first give convergence in measure on compact subsets away from $x=1$ and the curve. On $x<1$ with $m\ne0$ this uses the fact that away from the curve one of the two summands in $m+z^{k+1}H_k$ dominates exponentially, outside sets of measure tending to zero. Thus on every compact set there is convergence in measure, since the omitted line and curve have area zero.

Here is a direct uniform integrability argument ruling out any hidden mass from the transition. On any fixed disk centered at $z_0$ from §2, (5) bounds $|W_k|$ by $\exp(Ck)$. At $z_0$ its modulus is at least $\exp(-Ck)$ since (4) was proved pointwise there and $|z_0|>1$. Take the disk large enough that its concentric quarter-radius disk covers a given compact set. By Jensen at most $O(k)$ zeros are in the concentric half-radius disk. Divide $W_k$ by the Blaschke factors of those zeros for the full disk, with multiplicities. Each factor has modulus one on the outer circle, at most one inside, and logarithm of modulus bounded in $L^2$ on the quarter disk uniformly in the zero. The latter follows after rescaling to the unit disk from local integrability of $\log^2|z|$ and $|1-\bar a z|\ge1/2$ there. The logarithm of the modulus of the quotient is harmonic on the half disk, bounded above by $Ck$ and bounded below at the center by $-Ck$. Harnack's inequality applied to the difference from the upper bound makes its absolute value $O(k)$ on the quarter disk. Adding back the logarithms proves a uniform local $L^2$ bound for $U_k$. Convergence in measure now implies local $L^1$ convergence.

Taking distributional Laplacians gives convergence against smooth compact tests and hence local weak convergence by positivity. The two pieces of (12) have matching first derivatives at $x=1$, leaving just the area density of (1). In (13) the derivatives also match there away from $z=1$. Inside $x<1$ the interface is exactly $\mathcal S$ apart from the cusp, since $\log|z|=x-1$ implies $|z|\le1$. Across a smooth piece of the curve, integration by parts gives the outward normal derivative of $1-x+\log|z|$ times arclength. By the Cauchy–Riemann equations this is $d\arg(ze^{1-z})$ with the stated orientation. There is no atom at the cusp, since both competing gradients are bounded near $1$ and the flux across a shrinking circle tends to zero. There is none at zero since $U$ is constant nearby. The change of argument around $\mathcal S$ is $2\pi$ as it winds once around zero. This also follows from the unique polar radius in $(0,1]$ solving $\log\rho+1-\rho\cos\theta=0$ for each angle. This proves (1) and completes the proof. $\square$
