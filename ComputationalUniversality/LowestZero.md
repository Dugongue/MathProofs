# The lowest nonreal left zero of a high zeta derivative

The leading large-scale curve misses two phenomena at the real endpoint. The smallest positive height, scaled by $\log k$, has two typical values. Exceptional orders produce an entire interval of limiting values, including zero. We determine both laws.

We use the coefficient estimates and notation in *A limiting curve and a two-term count for the nonreal left zeros of high zeta derivatives*, referring to its formulas as (Z). Write
$$
  \ell=\log k,\quad r=k/\ell,\quad \omega=\pi/2,\qquad
            1+\log a+a=0,\quad a>0,\qquad Q=1+1/a .
$$
For sufficiently large positive integers $k$ put
$$
      t_k=\min\{\Im s>0: \ \Re s\le0,\ \zeta^{(k)}(s)=0\}.
$$
This is well-defined by the limiting-curve theorem. Define $v_*$ to be the unique solution in $(2\pi,3\pi)$ of
$$
                 \frac{v}{\sin v}\exp(-v\cot v)=e^{-1}.   \tag{1}
$$

**Theorem.** With orders sampled uniformly up to $K$, omitting a fixed initial segment, we have
$$
        Q(\log k)t_k\ \Longrightarrow\
                 \tfrac12\delta_\pi+\tfrac12\delta_{2\pi}
                           \qquad(K\to\infty).
                                                        \tag{2}
$$
The set of all subsequential limits of $Q(\log k)t_k$ is exactly $[0,v_*]$. The sequence is bounded. In particular there are orders with nonreal zeros at height $o(1/\log k)$, even though these orders have density zero in the sense of (2).

## 1. A normal form

Work with $w=1-\bar s$ in the upper half-plane and $\Pi_k(w/r)$ from (Z2). In (Z10) let $G_k^*(u)=\overline{G_k(\bar u)}$ and set
$$
 P(w)=\tfrac k2(G_k+G_k^*)(w/r),\qquad
 V(w)=\tfrac k{2i}(G_k-G_k^*)(w/r),\qquad w_0=r a_k,
$$
where $a_k$ is the real endpoint in §5 of the limiting-curve chapter. Put
$$
 \theta_k=V(w_0),\quad Q_k=P'(w_0)/\ell,\quad
 m_k=-V'(w_0),\quad \lambda_k=\frac{m_k}{Q_k\ell},
 \qquad X=Q_k\ell(w-w_0).
$$
Then $P(w_0)=0$, $Q_k=Q+O(\log\ell/\ell)$ and $m_k=\omega+O(1/\ell)$ by (Z6) and (Z13). On every fixed-radius disk about $w_0$,
$$
 \Pi_k(w/r)=1+2e^X
              \left(\cos(\theta_k-\lambda_k X)+O(k^{-1/5})\right).
                                                        \tag{3}
$$
In fact the error in (Z5) here is $O(k^{-1/5})$ times the sum of the two moduli. On the central Gaussian intervals the cubic remainder there is $O(k\cdot k^{-6/5})$, and the other losses are exponentially small in a positive power of $k$. The two moduli have bounded ratio on this disk by (Z12) and conjugation. Both Taylor remainders in $P,V$ are $O(k/r^2)$ by (Z13) and Cauchy's estimate, which proves (3).

For each fixed $C$, all nonreal zeros in question with $0<\Im X\le C$ satisfy
$$
                   -C_0\le\Re X\le 3\log\ell             \tag{4}
$$
for large $k$, with $C_0$ a sufficiently large constant. First §5 of the limiting-curve proof puts them in a fixed-radius disk about $w_0$. Indeed $0<\Im w\le C/(Q_k\ell)$ is in the low-height part, where the only zeros outside that disk are real. In (3) the constant dominates far to the left. For $\Re X\ge3\log\ell$ a zero requires the cosine to have size $O(\ell^{-3}+k^{-1/5})=o(\lambda_k)$. It follows by the sine modulus identity that $X$ is within $o(1)$ of a real cosine zero. On the circle of radius one there, after division by $2e^X$ the cosine dominates the remaining terms, using a slightly larger original disk in $w$. Rouché and conjugation give just one real zero. This proves (4).

## 2. The endpoint phase on shrinking intervals

We record a discrepancy estimate. On $K\le k\le 2K$, even after restricting to either parity, the proportion of $\theta_k\bmod 2\pi$ in any circular interval $I$ is
$$
                  \frac{|I|}{2\pi}+O((\log K)^{-2}).
                                                        \tag{5}
$$
Here the arc length is in radians. The parity restriction accounts for the phase $c_k$ in (Z10).

First remove $c_k$ and extend the phase to a smooth function $\theta(x)$ for real large $x$ using exactly the saddle and endpoint definitions, with $k$ replaced by $x$. We justify the estimate
$$
     \theta''(x)=\frac{\omega(1+a)}{x(\log x)^2}
           \left(1+O\left(\frac{(\log\log x)^2}{\log x}\right)\right).
                                                        \tag{6}
$$
Since differentiation of a real asymptotic alone would be insufficient, we give the analytic domains. Write $s=\log x$ temporarily and use the model saddle
$$
   v\left(1+\frac{\Log(u+v)-\log(2\pi s)-i\omega}{s}\right)=1,
$$
near $v=1$ for $u$ near $a$. Define
$$
 G^0(s,u)=\Log u+u+v-\Log v+
       \frac{u+v}{s}\big(\Log(u+v)-1-\log(2\pi s)-i\omega\big).
$$
For $s$ in the complex disk of radius $s_0/4$ about a large positive $s_0$, the fixed point equation for $v$ is a uniform contraction on a small disk about one. Hence this model is holomorphic there, with $v=1+O(\log s_0/s_0)$. For any analytic expression in these variables use the conjugate of its value at conjugate arguments to define its star. Solve $(G^0+(G^0)^*)/2=0$ near $a$ for $u=a^0(s)$. This is holomorphic throughout that disk by the simple root of $1+\Log u+u$ and uniform convergence, or Rouché on a fixed small circle. It satisfies $a^0-a=O(\log s_0/s_0)$. Consequently
$$
   h(s)=\frac{G^0-(G^0)^*}{2i}(s,a^0(s))
       =-\frac{\omega(1+a)}s+O((\log s_0)^2/s_0^2)
$$
uniformly on that disk. In this expression the star is applied before substitution. The expansion follows from $v-\Log v=1+O((v-1)^2)$. Cauchy's estimate differentiates this error once and twice at cost $O(1/s_0)$ per derivative.

The exact phase differs from $x h(\log x)$ by $O(\log x_0)$ analytically in a complex disk $|x-x_0|\le c x_0$ about any large real $x_0$, for a small fixed $c>0$. To see this, use (Z10) without $ic_k$ and the scaled exact saddle $z_+/(x/\log x)$. All arguments of log gamma in its defining neighborhood have positive real part comparable to $x_0/\log x_0$, and the saddle equation divided by $\log x$ differs from the model equation by $O(1/x_0)$ by the digamma estimate. Contraction places the scaled exact saddle within $O(1/x_0)$ of $v$. Logarithmic Stirling substitution as in (Z13), retaining $v$ rather than expanding about one, gives $G^0+O((\log x_0)/x_0)$ uniformly in $u$ near $a$. The same bound holds for the reflected analytic expression. The simple implicit root therefore moves by $O((\log x_0)/x_0)$ as well. This gives the asserted analytic error after multiplication by $x$. Its second derivative is $O((\log x)/x^2)$ by Cauchy's estimate. Finally the second derivative of $x h(\log x)$ is $(h'+h'')(\log x)/x$, proving (6).

For completeness, on a parity progression consider $f(n)=m\theta(2n+b)$, $b=0,1$, $1\le m\le(\log K)^8$. The successive differences increase with increments comparable to $m/(K\log^2 K)$ by (6). Differences within $K^{-1/4}$ of $2\pi\mathbb Z$ therefore occupy
$$
     O\left((1+m/\log^2K)(1+K^{3/4}\log^2 K/m)\right)
$$
indices. On each remaining interval between successive forbidden ranges the exponential sum of $e^{if(n)}$ is $O(K^{1/4})$. Indeed telescope using
$$
       e^{if(n)}=
       \frac{e^{if(n+1)}-e^{if(n)}}{e^{i(f(n+1)-f(n))}-1}.
$$
The reciprocal denominator has constant real part and monotone imaginary part of size $O(K^{1/4})$ on each such interval. There are $O(1+m/\log^2 K)$ intervals. Thus every indicated normalized Fourier coefficient is $O(K^{-1/4}(\log K)^{10})$, unchanged in modulus by the parity constant. Sandwich an arc indicator by enlarging and shrinking it by $(\log K)^{-2}$ at either end and convolving with a unit-mass triangular kernel of that radius. Use zero or one when shrinking or enlarging past the available circle. The change in the mean is $O((\log K)^{-2})$. The Fourier tail above $(\log K)^8$ is $O((\log K)^{-4})$ in absolute sum by the kernel bound $O((\log K)^4/m^2)$. This proves (5).

## 3. Typical lowest roots

Restrict first to $|\cos\theta_k|\ge\eta$ with fixed $\eta>0$. By (4), on the entire search rectangle for bounded positive imaginary part the cosine in (3) is $\cos\theta_k+o(1)$. Thus the real parts of all candidates are bounded. On compact sets one may take subsequences with $\cos\theta_k\to c$, $|c|\ge\eta$, giving the limiting equation
$$
                              1+2c e^X=0.
$$
The first positive imaginary part is $\pi$ for $c>0$ and $2\pi$ for $c<0$. All roots are simple, and a real limiting root persists as real by conjugation. Rouché and compactness therefore give convergence of the lowest positive imaginary part in $X$ to these values uniformly on each sign range. Since $Q_k/Q\to1$, (5) gives (2) first on dyadic intervals and then up to $K$ by summing dyadically and letting $\eta\downarrow0$.

## 4. Exceptional orders and the full interval of limits

Write
$$
        Y=X-\log(1/\lambda_k),\qquad
        \phi_k=\theta_k-\lambda_k\log(1/\lambda_k).
$$
For either sign $s=1,-1$ set $\phi^0=\pi/2,-\pi/2$, respectively. For every real $\tau$ there are subsequences with
$$
        \phi_k=\phi^0+\lambda_k(\tau+o(1))\pmod {2\pi}.   \tag{7}
$$
In fact on $K\le k\le2K$ we have
$\lambda_k=\omega/(Q\log K)+O(\log\log K/\log^2 K)$. Replacing it by $\omega/(Q\log K)$ in the target $\theta_k=\phi^0+\lambda_k(\log(1/\lambda_k)+\tau)$ changes that target by $o(1/\log K)$. Use (5) on arcs of any fixed positive multiple of $1/\log K$ about the new target and then choose a diagonal subsequence.

Along (7) the functions in (3), in the $Y$ variable, converge locally uniformly to
$$
                       1+2s e^Y(Y-\tau).                 \tag{8}
$$
All nonreal zeros of bounded positive imaginary part in this regime have bounded $\Re Y$. Indeed by (4) we need only consider $|Y|=O(\log\ell)$, where
$$
  \lambda_k^{-1}\cos(\phi_k-\lambda_kY)=s(Y-\tau)+o(1)
$$
uniformly, since $\lambda_k^2(1+|Y|)^3=o(1)$. The remaining error after dividing by $\lambda_k$ also tends to zero. Thus neither end $\Re Y\to\pm\infty$ can contain such a zero.

Put $u=Y-\tau$ and $B=e^{-\tau}/2$. The equation becomes $u e^u=-sB$. If $v=\Im u>0$, it implies
$$
       \Re u=-v\cot v,\qquad
       \frac{v}{|\sin v|}e^{-v\cot v}=B,\qquad
                                  \operatorname{sgn}\sin v=s.
$$
On each open half-period the positive expression is strictly increasing, since its logarithmic derivative times $v$ is $(1-v\cot v)^2+v^2$. On $(0,\pi)$ its range is $(e^{-1},\infty)$, and on each later half-period it ranges from zero to infinity. This proves uniqueness in (1). For $s=1$ and $B>e^{-1}$ the first positive height runs through $(0,\pi)$. For $s=-1$ it runs through $(\pi,2\pi)$. For $s=1$ and $B<e^{-1}$ it runs through $(2\pi,v_*)$. In these three cases all roots are simple. Compactness, Rouché and conjugation at real roots transfer the first positive height to the actual functions. This proves attainment of the open intervals as subsequential limits, hence also their endpoints by closure.

To see that no larger limit occurs, consider any sequence of orders. If $|\cos\phi_k|/\lambda_k$ stays bounded along a subsequence, pass to a further subsequence as in (7). Even at $s=1$, $B=e^{-1}$, where the real root is double, there is a simple nonreal root at height $v_*$. Thus the first positive height is at most $v_*+o(1)$ on the extracted subsequence. In the other case take a subsequence with $D_k=|\cos\phi_k|/\lambda_k\to\infty$ and constant sign of the cosine. At $Y=Z-\log D_k$ for bounded $Z$, (3) becomes
$$
           1+2e^Z\big(\operatorname{sgn}\cos\phi_k+o(1)\big)
$$
since $(1+\log D_k)/D_k\to0$ and $\lambda_k\log D_k\to0$. This has a simple nonreal limiting zero of height at most $2\pi$. These two alternatives bound the limsup by $v_*$. Scaling back by $Q/Q_k$ completes the proof. $\square$
