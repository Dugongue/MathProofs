# A distinct-prime pair inequality with no main term

A difference of consecutive moments cancels the continuous prime-counting main term. A second operation, a two-by-two determinant, eliminates the phase of the leading oscillation. On a suitable finite window the diagonal of the resulting kernel is negative, so the test can be made on pairs of distinct primes alone.

## 1. Statement

For real $a\ge3$ put $b=a-1$, $c=a-1/2$. For positive integers $n$ consider only primes with
$$
                 n/(3b)\le x_p=\log p\le 2n/b .
$$
Write $w_p=x_p^{n+1}p^{-a}$ and
$$
 f_j(x)=x^j\left(1-\frac{bx}{n+j+1}\right)
                    \quad (j=0,1,2).
$$
Define a finite sum
$$
 S_n(a)=\sum_{p<q}w_pw_q\left(
 f_0(x_p)f_2(x_q)+f_0(x_q)f_2(x_p)-2f_1(x_p)f_1(x_q)
 \right)
$$
over these primes. No approximations to prime counts enter the inequality $S_n(a)\ge0$.

**Theorem.**

1. On RH, for every $a\ge3$, $S_n(a)>0$ for all sufficiently large $n$.
2. If RH fails, then for every sufficiently large real $a$ outside a discrete set, $S_n(a)<0$ for all sufficiently large $n$. The exceptional set in $[3,X]$ has size $O(\sqrt X\log X)$.
3. On failure, at **every** sufficiently large real $a$, even an exceptional one, $S_n(a)<0$ for a set of orders of positive lower density.
4. Unconditionally, the conclusion of part 1 holds whenever
$$
           a<\frac{2}{1+\gamma_E/2-\tfrac12\log(4\pi)}-\frac14,
$$
where $\gamma_E$ is Euler's constant.

Thus either of the following arithmetic assertions suffices for RH.

* For a set of integer centers of positive upper density, $S_n(a)\ge0$ for infinitely many $n$ at each such center. Orders may be confined in advance to any prescribed infinite sequence at each center.
* For an arbitrary unbounded sequence of centers, the orders with $S_n(a)\ge0$ have upper density one at each center.

These tests require no rate of approach to a main term. Their difficulty lies in the cancellation between the positive and negative parts of the pair kernel. Part 4 is a bounded-center theorem and does not establish either sufficient assertion.

## 2. Cancellation by adjacent orders

Write $P_k=\sum_p(\log p)^{k+1}p^{-a}$ over all primes and put
$$
             V_k=P_k-\frac b{k+1}P_{k+1}.
$$
For the moment restrict the sums defining $V_n,V_{n+1},V_{n+2}$ to the same displayed window, writing $U_n,U_{n+1},U_{n+2}$. Expanding a determinant gives
$$
 U_nU_{n+2}-U_{n+1}^2=S_n(a)+\sum_p w_p^2
         \frac{b x_p^3(bx_p-2(n+2))}{(n+1)(n+2)^2(n+3)}.
$$
The last sum is nonpositive. Its absolute value is at most $(n!)^2 c^{-2n}$ times a polynomial in $n$ for fixed $a$. Indeed bound by the sum over integers and use
$$
 \int_1^\infty (\log t)^{2n+2}t^{-2a}\,dt
              =\frac{(2n+2)!}{(2a-1)^{2n+3}} .
$$
For each integer $k\ge2$ the integral on $[k,k+1]$ dominates a fixed positive multiple of the summand at $k$. The remaining factors grow at most polynomially on the window, and $\binom{2n}n\le4^n$ gives the bound.

For $j=0,1,2$ one has
$$
  \frac{U_{n+j}-V_{n+j}}{(n+j)!}=O_a(R^{-n})
                  \quad\text{for some }R>c .
$$
To see this, dominate prime weights by all integers. The integrals of $(\log t)^{k+1}t^{-a}$ become integrals of $u^{k+1}e^{-bu}$ for $k=n,\ldots,n+3$. On either omitted tail pull out the maximum of $u^n e^{-bu}$, at the inner endpoint for large $n$. For the upper unbounded tail, the logarithmic derivative of this factor is at most $-b/2$, so an exponential tail remains. After division by $n!$ the two bounds, up to polynomial factors, are
$$
                    (e^{2/3}/(3b))^n,\qquad(2/(eb))^n .
$$
The corresponding sums obey the same bounds by increasing-function or decreasing-function integral comparison with one endpoint term. Both bases are less than $1/c$ since $c/b\le5/4$.

## 3. The real pole and its competitors

Put $D(s)=-\zeta'(s)/\zeta(s)$ and $P(s)=\sum_p(\log p)p^{-s}$. The Euler product gives
$$
                   P(s)=D(s)-D(2s)+H(s),
$$
where $H$ is holomorphic for $\Re s>1/3$. Indeed the difference consists of prime-power terms of exponent at least three, absolutely summable there. This continues $P$ meromorphically. The generating function of $P_k/k!$ is $P(a-z)$. A pole term $A/(r-z)$ contributes to $V_k/k!$ exactly
$$
                    A(1-b/r)r^{-k-1}.
$$
The pole at $r=b$ thus disappears. At $r=c$ the coefficient $A$ is $-1/2$ from the squares. The zeta function has no real zero in $(0,1)$ by the alternating series. The only other possible poles in the closed disk $|z|\le c$ occur at $r=a-\rho$ for nontrivial zeros with $\Re\rho>1/2$, with $A=-m_\rho$ where $m_\rho$ is multiplicity. Here $D(2s)$ has no zero-induced pole on $\Re s\ge1/2$ by the classical zero-free line.

If none of these competitors is present, subtract the indicated pole terms and apply Cauchy's estimate on a slightly larger circle. With $C=-(1-b/c)/(2c)\ne0$ we get
$$
                 U_{n+j}=(n+j)!\big(Cc^{-n-j}+O_a(R^{-n})\big)
$$
for some $R>c$. Consequently the determinant is asymptotic to
$$
                    C^2(n!)^2(n+1)c^{-2n-2}>0.
$$
The sign of the diagonal proves part 1.

For part 4, the classical Hadamard product of the completed zeta function gives
$$
             \sum_\rho \Re(1/\rho)=1+\gamma_E/2-\tfrac12\log(4\pi)=L.
$$
Indeed pair $\rho$ with $1-\rho$ in the product for $\xi(s)=s(s-1)\pi^{-s/2}\Gamma(s/2)\zeta(s)/2$ and use $\xi(s)=\xi(1-s)$, giving the sum as $\xi'(1)/\xi(1)$ by logarithmic differentiation. Expansion at one gives the displayed constant. See [Titchmarsh, The Theory of the Riemann Zeta-function, Chapter II](https://sites.math.rutgers.edu/~zeilberg/EM18/TitchmarshZeta.pdf) for the classical framework. A zero off the line of ordinate $t$ contributes with its three partners at least $2/(1+t^2)$, and all terms are positive. Therefore
$$
                  |a-\rho|^2\ge (a-1)^2+2/L-1>c^2
$$
in the stated range. This proves the bounded-center result using no numerical verification of zeros.


## 4. Phase cancellation without a spacing assumption

If RH fails, fix one zero with real part above $1/2$. For every sufficiently large $a$ it lies strictly inside the disk of radius $c$ about $a$, by squaring distances. Let $r<c$ be the distance to the nearest zeros. For each nearest upper zero $\rho$ write $a-\rho=r e^{-i\theta_\rho}$. The angles are distinct and strictly between zero and $\pi/2$. Define
$$
 h_k=\sum_{\rho}2\Re(B_\rho e^{ik\theta_\rho}),
 \qquad B_\rho=\frac{-m_\rho}{a-\rho}
                       \left(1-\frac{b}{a-\rho}\right),
$$
summing only over these upper zeros. All coefficients are nonzero. Subtract all nearest pole terms in §3. A slightly larger circle avoiding the remaining poles and the same tail bounds give
$$
          U_{n+j}=(n+j)!\,r^{-n-j}\big(h_{n+j}+O_a(\lambda^n)\big),
             \qquad 0<\lambda<1.
$$
The diagonal estimate now becomes exponentially negligible. Therefore
$$
 \frac{S_n(a)}{(n!)^2(n+1)^2 r^{-2n-2}}
        = h_n h_{n+2}-h_{n+1}^2+o(1).
$$
The factorials contribute a factor $(n+2)/(n+1)$ on the first product, absorbed since $h_n$ stays bounded for fixed $a$. For a single nearest upper zero the right side is
$$
                     -4 |B_\rho|^2\sin^2\theta_\rho+o(1),
$$
uniformly negative in the order once $a$ is fixed. This is where a determinant removes the rotating phase.

With several nearest upper zeros, the Cesàro mean of the normalized expression converges to
$$
                     -4\sum_\rho |B_\rho|^2\sin^2\theta_\rho<0.
$$
Indeed every mixed term is a multiple of a geometric sequence with quotient different from one, including when the quotient has finite order. The normalized expression is bounded, so negative values occur with positive lower density. This proves part 3.

Finally for centers up to $X$ in this range, every competing upper zero has ordinate $O(\sqrt X)$ by the disk inequality and $\Re\rho<1$. The [Riemann–von Mangoldt count](https://dlmf.nist.gov/25.10) gives $O(\sqrt X\log X)$ candidates. Minimization of distance is minimization of the affine functions $|\rho|^2-2a\Re\rho$. Distinct upper zeros give distinct functions, and each attains the minimum on at most one interval, possibly a singleton. All ties occur at interval endpoints. This proves part 2 and completes the theorem. $\square$

## 5. The prime-pair growth rate recovers the zero frontier

Let $\Theta=\sup_\rho\Re\rho$ over nontrivial zeros. Without assuming RH define directly from the same finite prime pairs
$$
            M(a)=\limsup_{n\to\infty}
                  \left(\frac{|S_n(a)|}{(n!)^2}\right)^{1/(2n)} .
$$
Then $M(a)$ is positive and finite for all sufficiently large $a$, and
$$
                    \Theta=\lim_{a\to\infty}\big(a-1/M(a)\big).
$$

Indeed, when no competitor is in the closed disk, the strictly positive determinant in §3 gives a lower bound of rate $1/c$ for $S_n(a)$, while the determinant asymptotic and the absolute diagonal estimate give the matching upper bound. When there is a competitor strictly inside the disk, the boundedness and strictly negative Cesàro mean in §4 show that the normalized absolute value stays bounded away from zero along a subsequence and is bounded above everywhere. Thus $M(a)=1/r$ there, including at ties.

On RH the first case holds for all $a$, giving the assertion. On failure the second holds for all sufficiently large $a$. Then $r\ge a-\Theta$, whereas every fixed zero satisfies
$$
           a-r\ge a-|a-\rho|\longrightarrow\Re\rho .
$$
Taking the supremum after the lower limit finishes the proof.

For example, for any $1/2\le\sigma<1$, a further sufficient bound for $\Theta\le\sigma$ is the **one-sided** estimate
$$
 S_n(a)\ge -C_a(n!)^2(a-\sigma)^{-2n}
$$
for all large orders at each of an unbounded sequence of centers, with arbitrary finite nonnegative $C_a$. If $\Theta>\sigma$ then $r<a-\sigma$ at every sufficiently large center. Along a subsequence the normalized expression in §4 is bounded above by a strictly negative constant, contradicting this estimate. No upper bound on $S_n(a)$ or uniformity in $C_a$ is required.
