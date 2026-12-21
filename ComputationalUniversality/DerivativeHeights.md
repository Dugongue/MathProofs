# The cubic height scale and the disappearance of zero-free gaps

Use the notation and coefficient bounds of *A sharp transition for the horizontal motion of high zeta derivatives*. In particular $a=k/(M\log M)^2\to\alpha\in(0,\infty)$, $h=\log(1+1/M)$ and
$$
           x=h(\Re s-kq_M),\qquad q_M=\frac{\log(1+h/\log M)}h.
$$
The all-height criterion there has threshold $a_*$ given by $2\sum_{j\ge1}e^{-a_*j^2/2}=1$. We describe how much height is needed to see the widening of the strips, and how sparse the zeros are at the edge of a limiting gap.

## 1. Two different height thresholds

**Cubic onset.** Uniformly for $|\Im s|\le H_M=o(M^3)$, every zero with $x$ in a fixed compact interval has distance $o(1)$ in the $x$ coordinate to $\alpha\mathbb Z$. More precisely, in the strip between the neighboring midpoints in (2) of the motion chapter, every cell meeting these heights contains precisely one simple zero and it satisfies
$$
           h(s-kq_M)=(2m+1)\pi i+o(1)
$$
with $m$ the cell index. For every $c>0$ and every $\alpha>0$, already at heights $0<\Im s<cM^3$ the limiting real parts $x$ include an open interval about zero.

**The gap threshold.** In contrast, at $\alpha=a_*$ a whole neighborhood of $\alpha/2$ remains free of zeros through every prescribed polynomial height $M^p$ for all sufficiently large $M$. Its width may depend on $p$. At heights in any interval of length growing faster than all powers of $M$, the full limiting set reaches $\alpha/2$, even with pairs of zeros whose mutual distance times $h$ tends to zero.

**Proof.** For a center of ordinates $t$, formula (5) of the motion chapter gives the local function in $z=h(s-kq_M-it)$. Its possible limits are
$$
       \sum_{j\in\mathbb Z} e^{-\alpha j(j-1)/2-zj}u_j,
                 \qquad u_0=1,\quad |u_j|=1.             \tag{1}
$$
The phases at fixed $j$ come from
$$
       -t\log(1+j/M)=\sum_{d=1}^p\frac{(-1)^dt}{d M^d}j^d
                              +O_j(|t|/M^{p+1}).
$$
Thus through heights $o(M^{p+1})$ every limiting phase sequence is $e^{iQ(j)}$ with $Q$ a real polynomial of degree at most $p$, $Q(0)=0$. This follows by extracting convergent subsequences of the finitely many coefficients modulo $2\pi$.

For $p=2$, write $Q(j)=\theta j(j-1)/2+\phi j$. Set $q=e^{-\alpha+i\theta}$ and $v=e^{-z+i\phi}$. The [Jacobi triple product](https://dlmf.nist.gov/20.5) gives
$$
 \sum_{j\in\mathbb Z}q^{j(j-1)/2}v^j
      =\prod_{n\ge1}(1-q^n)(1+vq^{n-1})(1+v^{-1}q^n).
                                                        \tag{2}
$$
Hence all zeros are simple and have real part in $\alpha\mathbb Z$. When $t=2\pi m/h$, the phase for $j=1$ equals one, so $\phi=0\bmod 2\pi$. In the limiting rectangle $|\Re z|\le\alpha/2$, $0\le\Im z\le2\pi$ the only zero is $\pi i$. Convergence on larger compact sets and Rouché give the claimed uniform statements by subsequence contradiction.

For the cubic assertion fix any small $d\in(0,c)$. Center $t$ in an interval of length $M^{5/2}$ about $dM^3$. The first two Taylor coefficients modulo $2\pi$ become uniformly distributed on the two-torus, because every fixed nontrivial character has frequency of size at least a positive constant times $M^{-2}$. The third coefficient tends to $-d/3$. Thus we can realize all functions
$$
       f(z,\tau)=\sum_{j\in\mathbb Z}
             (-1)^j q^{j(j-1)/2} e^{-zj+i\tau j^3},
       \qquad \tau=-d/3,\qquad |q|=e^{-\alpha}.
$$
The functions are smooth in real $\tau$ by Gaussian decay, and at $\tau=0$ the zero at $z=0$ is simple by (2). Its derivative in $\tau$ there is
$$
       i\frac{\sum j^3 b_j}{\sum j b_j}
        = i\left(1-6\sum_{n\ge1}\frac{nq^n}{1-q^n}\right),
            \qquad b_j=(-1)^j q^{j(j-1)/2}.
                                                        \tag{3}
$$
Indeed $b_{1-j}=-b_j$, so $\sum j(j-1)b_j=0$, and
$\sum j^3 b_j=(1+2q\partial_q)\sum j b_j$. Differentiating (2) at $v=-1$ gives $\sum j b_j=-\prod_{n\ge1}(1-q^n)^3$. The holomorphic expression in parentheses in (3) is nonconstant and cannot be real on the entire circle $|q|=e^{-\alpha}$ by the maximum principle for its imaginary part. Conjugating $q$ reverses the sign of the real part of (3). Varying $d$ from zero into a small positive interval therefore supplies both directions of displacement. Rouché transfers the limiting zeros to actual ones, since the bounded local shift changes the ordinate by only $O(M)$. The center point is supplied by the low-height result.

At $\alpha=a_*$ a zero in (1) with real part $\alpha/2$ requires equality in the triangle inequality, since term $0$ has length one and all other lengths sum to one. Absorbing the imaginary part into the linear phase, this requires $e^{iQ(j)}=-1$ for every $j\ne0$. No polynomial with $Q(0)=0$ can do this. The finite difference of order $p+1$ at zero vanishes for degree at most $p$, whereas reducing the same difference modulo $2\pi$ gives $\pi$ from the single exceptional value at zero. Compactness of the phase torus and the uniform tail bound therefore give the open zero-free neighborhood claimed at each polynomial height. The last assertion follows from the sharpness theorem in the motion chapter. $\square$

## 2. Mean distribution over long intervals

Let $I_M$ be any sequence of intervals of lengths growing faster than every power of $M$. For zeros with $\Im s\in I_M$ and $\Re s>1$, give each point $x$ mass $1/(h|I_M|)$, counting multiplicity. On compact $x$-intervals for sufficiently large $M$ this defines locally finite measures. They converge vaguely there to
$$
            \nu_\alpha=\frac1{2\pi}J_\alpha'' ,
 \qquad
 J_\alpha(x)=\mathbb E\log\left|\sum_{j\in\mathbb Z}
               e^{-\alpha j(j-1)/2-xj}U_j\right|,        \tag{4}
$$
where all $U_j$ are independent uniform unit phases and the derivative is distributional. The measure is periodic of period $\alpha$, with mass $1/(2\pi)$ per period. Its support is exactly the set in the sharpness theorem.

**Proof.** Center at a uniform $t\in I_M$. By the character argument of §4 of the motion chapter, (1) is the distributional limit with independent uniform phases for $j\ne0$. Rotation by a common independent uniform phase gives the law in (4) without changing any zeros. The local analytic functions have uniformly bounded zero counts on compact disks for all large $M$ and all $t$. Otherwise take a convergent subsequence as in the motion proof. Its nonzero analytic limit has a larger circle free from zeros and Rouché gives a bound. Thus expectations of the sums of continuous compactly supported zero tests converge as well.

Use a test $\varphi(\Re z)\psi(\Im z)$ with $\int\psi=1$. Averaging the imaginary factor over $t$ assigns weight $1/(h|I_M|)$ except at ordinates within $O(1/h)$ of the endpoints, where the uniform count shows that the net error tends to zero. The law of the limiting function is invariant under imaginary translations. Its expected log modulus is locally integrable, since conditioning on all phases except $U_0$ gives the circle mean $\log^+|S|$ for the sum $S$ of all the other terms. The positive part before conditioning is bounded on compact sets. The identity $\Delta\log|f|=2\pi\sum_\rho\delta_\rho$ with multiplicities gives (4) by integration against smooth tests, and continuous tests follow from the local bounds.

Reindexing gives $J_\alpha(x+\alpha)=x+J_\alpha(x)$, proving the period and its mass. All admissible phase choices in (1) belong to the support of the analytic law by the uniform tails. A zero of any such function persists in any sufficiently small disk containing it under small perturbations with positive probability, proving the assertion about support. $\square$

## 3. An edge asymptotic

For $\alpha>a_*$ let $x_0\in(0,\alpha/2)$ be the positive endpoint given by equality in (4) of the motion chapter. For $\alpha=a_*$ use $x_0=\alpha/2$. Define $d=1$ in the first case and $d=2$ in the second. Then
$$
  \lim_{\delta\downarrow0}
   \frac{\log\nu_\alpha([x_0-\delta,x_0])}
        {(\log(1/\delta))^{3/2}}
                 =-\frac23\sqrt{\frac2\alpha}\,d^{3/2}. \tag{5}
$$
The order of contact at equality changes the exponential constant by a factor of $2^{3/2}$.

**Proof.** Set $x=x_0-\delta$ and
$$
       w_j=e^{-\alpha j(j-1)/2-xj},\quad
       S=\sum_{j\ne0}w_jU_j,\quad
       \Delta=\sum_{j\ne0}w_j-1.
$$
By the hyperbolic cosine formula of the motion chapter, $\Delta\asymp\delta^d$ and is positive for small positive $\delta$. The circle mean gives $J_\alpha(x)=\mathbb E\log^+|S|$. Put $L=\log(1/\Delta)$. We show
$$
          \log J_\alpha(x)
                   =-\left(\frac23\sqrt{2/\alpha}+o(1)\right)L^{3/2}.
                                                        \tag{6}
$$

If $|S|>1$ and $\phi=\arg S$, then
$$
              \sum_{j\ne0}w_j(1-\Re(U_je^{-i\phi}))<\Delta.
$$
The circular distance of each phase from $U_1$ is therefore $\ll\sqrt{\Delta/w_j}$ because $w_1$ stays bounded below and all weights stay bounded above. Conditional on $U_1$, independence bounds the probability by the product over $j\ne0,1$ of $\min(1,C\sqrt{\Delta/w_j})$. Also $\log^+|S|\le\Delta$.

For a lower bound choose $N=\lceil C_\alpha\sqrt L\rceil$ with $C_\alpha$ sufficiently large so $\sum_{|j|>N}w_j\le\Delta/8$. Require all phases with $0<|j|\le N$ to lie at angular distance at most
$$
              c\min(1,\sqrt{\Delta/(Nw_j)})
$$
from one. For small fixed $c$, the loss of real part from these terms is at most $\Delta/4$, and the tail costs at most $\Delta/4$. Thus $\log^+|S|\gg\Delta$ on this event. Its probability is the product of the corresponding angular fractions.

Both product bounds have logarithms equal up to $O(L+\sqrt L\log L)$ to
$$
 -\frac12\sum_{j\ne0}\big(L-\alpha j^2/2\big)_+
              =-\frac23\sqrt{2/\alpha}\, L^{3/2}+O(L).
$$
Indeed $\log w_j=-\alpha j^2/2+O(|j|)$, only $O(\sqrt L)$ terms can contribute, the factor $N$ costs $O(\log L)$ per term, and omitting the anchoring phase costs $O(L)$. This proves (6).

Finally let $g(\delta)=J_\alpha(x_0-\delta)$. It is convex by (4), with $g(0)=0$ and right derivative zero by (6). The left derivative is zero as well, by the adjoining gap or by symmetry about $\alpha/2$ at equality. Hence
$$
 \frac{g(\delta)}{\delta}
       \le 2\pi\nu_\alpha([x_0-\delta,x_0])
       \le\frac{g(2\delta)}{\delta}.
$$
Using $L=d\log(1/\delta)+O(1)$ in (6) proves (5). $\square$
