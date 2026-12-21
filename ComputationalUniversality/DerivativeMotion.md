# A sharp transition for the horizontal motion of high zeta derivatives

[Binder, Pauli and Saidak, Remark 7](https://arxiv.org/pdf/1002.0362#page=6) proposed pairing zeros of consecutive derivatives of the Riemann zeta function by following the zeros through real orders. Their Theorem 3 already gives a correspondence in isolated strips for fixed index and sufficiently large order. We prove a uniform velocity estimate throughout a growing range of indices. There is a sharp constant for the simultaneous persistence of gaps and separation at all ordinates. Beyond it, normalized real parts fill whole intervals and there are arbitrarily close normalized pairs.

## 1. Statements

For real $k>0$ and $\Re s>1$ put
$$
 F_k(s)=\sum_{n\ge2}(\log n)^k n^{-s}.
$$
For positive integral $k$ this is $(-1)^k\zeta^{(k)}(s)$. For $M\ge2$ define
$$
 l=\log M,\qquad h=\log(1+1/M),\qquad
 q_M=\frac{\log(1+h/l)}{h},\qquad a=\frac{k}{M^2 l^2}.
$$
The terms at $M$ and $M+1$ have equal modulus at $\Re s=kq_M$. Let $a_*>0$ be the unique solution of
$$
                     2\sum_{j\ge1}e^{-a_*j^2/2}=1.
                                                        \tag{1}
$$
Existence and uniqueness follow by continuity and strict decrease from infinity to zero.

**Uniform motion theorem.** Fix $\eta>0$. For all sufficiently large real $k$ and **every** $M$ with $a\ge a_*+\eta$, the strip
$$
 \frac{k(q_M+q_{M+1})}{2}<\Re s<
                       \frac{k(q_M+q_{M-1})}{2}          \tag{2}
$$
has exactly one zero $\rho_{M,m}(k)$ in each cell
$$
                  2\pi m<h\Im s<2\pi(m+1),\qquad m\in\mathbb Z.
$$
For $M=2$ the right boundary is $+\infty$. All these zeros are simple, and all finite cell boundaries are separated from the zeros in each cell by at least $c_\eta/h$ for some $c_\eta>0$. They depend real analytically on $k$, with
$$
  \left|\rho'_{M,m}(k)-q_M\right|
        \le \frac{C_\eta e^{-c_\eta a}}{h M^2 l^2}.       \tag{3}
$$
Consequently all these zeros move strictly to the right, and
$$
 \rho_{M,m}(k+1)-\rho_{M,m}(k)=q_M(1+o(1))
$$
uniformly in $M,m$. This gives continuous trajectories through an entire half-line of orders for each eligible index. The right-hand side of (3) controls both components of the velocity.

**Sharpness theorem.** Suppose $M\to\infty$ and $a\to\alpha\in(0,\infty)$. Normalize the real part by $x=h(\Re s-kq_M)$. Allow any sequence of intervals of ordinates whose lengths grow faster than every power of $M$. In each such sequence the possible finite limits of $x$ at zeros constitute a periodic closed set of period $\alpha$. Its part in $[-\alpha/2,\alpha/2]$ consists exactly of the $x$ satisfying
$$
       2\sum_{j\ge1}e^{-\alpha j^2/2}
                      \cosh\big(j(\alpha/2-|x|)\big)\ \ge\ 1. \tag{4}
$$
For $\alpha>a_*$ this is a proper closed subinterval centered at zero. For $\alpha\le a_*$ there are no gaps in the limiting set. In the latter case there are also pairs of zeros, counting multiplicity, with $x\to\alpha/2$ and $h|\rho_1-\rho_2|\to0$.

Thus the simultaneous uniform separation and gap regime has edge
$$
                   M\sim\frac{2}{\sqrt{a_*}}
                                  \frac{\sqrt k}{\log k}.
$$
This follows by substitution in $a$. We make no assertion that all the remaining zeros admit a global pairing.

## 2. The coefficient array

Write $s=kq_M+it+z/h$. Divide the series by its term at $M$. The result is
$$
 f_{M,k,t}(z)=\sum_{j\ge 2-M}
       e^{-a B_j-zd_j}\exp\big(-it\log(1+j/M)\big),
 \quad d_j=\frac{\log(1+j/M)}h,\quad B_j=B(d_j),
                                                        \tag{5}
$$
where
$$
 B(d)=M^2l^2\left(d\log(1+h/l)-\log(1+dh/l)\right).
$$
This strictly convex function vanishes at $0,1$, corresponding to $j=0,1$. As $M\to\infty$, $d_j\to j$ for fixed $j$ and $B(d)\to d(d-1)/2$ with its first derivative locally uniformly.

We record the uniform summability behind all limits below. For each $K>0$ and sufficiently large $M$, tangents at two fixed large positive and negative arguments give
$$
                 B(d)\ge K|d|-C_K
$$
on its domain. Also $\sum_j e^{-|d_j|}$ is bounded uniformly in $M$, by comparison on either side of $M$ with the integral of $\exp(-|\log(x/M)|/h)$ over $x>0$, which equals $2Mh/(1-h^2)$. Consequently for $a$ in a compact subinterval of $(0,\infty)$, (5) has uniformly small tails on compact $z$-sets, also after multiplication of the terms by $B_j$ or $d_j$. Indeed polynomial factors are absorbed by a fixed fraction of the exponential decay, and $\inf_{|j|>J}|d_j|$ tends to infinity as $J\to\infty$ in the limit inferior over $M\to\infty$. All real parts employed here lie in $\Re s>1$ for large $M$, since $kq_M\asymp M^2 l$ when $a$ stays in such a compact interval.

We will also use, for some absolute $c>0$ and all sufficiently large $a$,
$$
        \sum_{j\ne0,1}(1+B_j+|d_j|) e^{-aB_j/2}
                               \ll e^{-ca}.              \tag{6}
$$
For large $M$ this follows from the same bounds and $B_j\gg1$ for these indices by convexity and the limits at $-1,2$. For bounded $M$ each $B_j$ is positive at these indices and $B(d)$ grows asymptotically linearly with positive slope as $d\to+\infty$. Increasing the starting value of $a$ gives (6) for the finitely many remaining $M$.

## 3. One zero in every cell

Use $t=2\pi m/h$ in (5). The terms at $0$ and $1$ sum to $1+e^{-z}$. The cell becomes $0<\Im z<2\pi$ and $-a\beta_-<\Re z<a\beta_+$, where
$$
 \beta_-=\frac{B_2}{2(d_2-1)},\qquad
 \beta_+=\frac{B_{-1}}{2|d_{-1}|}\quad (M>2).
$$
These formulas follow by equating the indicated neighboring terms. Both constants tend to $1/2$. For $M=2$ temporarily set $\beta_+=1/2$. Throughout the cell, on its right half normalize by the modulus of term $0$, and on its left half by that of term $1$. The normalized modulus of every term with $j\ne0,1$ is at most $e^{-aB_j/2}$. For example, on the right for $d_j<0$, convexity gives $B_j/|d_j|\ge2\beta_+$. On the left for $d_j>1$ use $B_j/(d_j-1)\ge2\beta_-$.

On either vertical side the sum of all normalized terms except the normalizing one is at most $1-\epsilon_\eta$ in modulus, even after taking individual absolute values. For $a\to\infty$ this follows from (6) since the other member of the pair contributes $e^{-a\beta_\pm}$ and the $\beta_\pm$ have positive infimum. For bounded $a\ge a_*+\eta$ and $k\to\infty$, we have $M\to\infty$. Along any subsequence with $a\to\alpha$ the sum of individual moduli tends to $2\sum_{j\ge1}e^{-\alpha j^2/2}<1$ by (5). At $\Re z=0$, omitting both terms $0,1$, the analogous limit is $2\sum_{j\ge1}e^{-\alpha j(j+1)/2}<1$. Thus the sum of normalized tail moduli is bounded by $1-\epsilon_\eta$ throughout, by convexity in $\Re z$ on each half of the cell. For $M=2$ beyond the temporary right edge all terms except term $0$ decrease in modulus, giving no zeros there.

On the horizontal sides the pair is in phase. On a vertical side its normalized modulus is at least one minus the other member's normalized modulus, which still exceeds the tail by the vertical bound. Rouché's theorem now gives exactly one simple zero, because $1+e^{-z}$ has just the simple zero $\pi i$ inside.

For $a\to\infty$ these zeros converge in $z$ to $\pi i$ uniformly by (6) and Rouché on a fixed small disk. Their derivatives $\partial_z f_{M,k,t}$ there tend in modulus to one. For bounded $a$, any subsequence has a further subsequence with $a\to\alpha$ and all phases converging by compactness and diagonal extraction. The resulting series converges locally uniformly by §2. The same strict boundary inequalities hold on the limiting rectangle, so the limiting zero is interior and simple. This proves both the asserted uniform boundary separation and a uniform positive lower bound for $|\partial_z f_{M,k,t}|$ at the zero.

For fixed $M,m$ the normalized series depends analytically on $a$ near each admissible point, by local absolute convergence. The implicit function theorem gives the analytic path, with the cell uniqueness identifying paths on overlaps. At the zero the partial derivative in $a$ is $O_\eta(e^{-c_\eta a})$, by (6) for large $a$, the boundedness of $\Re z$ at this zero, and §2 for bounded $a$. Since $da/dk=1/(M^2 l^2)$ and $s=kq_M+it+z/h$, implicit differentiation proves (3). Its right-hand side divided by $q_M$ tends uniformly to zero, by $h\asymp1/M$, $q_M\asymp1/l$ and $a\to\infty$ for bounded $M$. Integration proves the consecutive-order assertion.

## 4. The complete set of local limits

For $a\to\alpha>0$ the possible locally uniform limits in (5), allowing the heights $t$ in the prescribed intervals, are precisely
$$
           F(z)=\sum_{j\in\mathbb Z}
                     e^{-\alpha j(j-1)/2-zj}u_j,\qquad
              |u_j|=1,\quad u_0=1.                      \tag{7}
$$
No series (7) vanishes identically, by uniqueness of Laurent coefficients. Necessity is the compactness argument above. For sufficiency, choose finitely many distinct nonzero indices $j_1,\ldots,j_p$. For integers $m_i$ not all zero, let $d$ be the first positive integer with $\sum_i m_i j_i^d\ne0$. Then $d\le p$ by the Vandermonde determinant and
$$
 \sum_i m_i\log(1+j_i/M)
      =\frac{(-1)^{d+1}}{d M^d}\sum_i m_i j_i^d+O(M^{-d-1}).
$$
Integration of the resulting character over any of the prescribed intervals, divided by its length, tends to zero. By trigonometric polynomial approximation the phase vectors therefore tend in distribution to Haar measure on the full finite torus. Every prescribed open neighborhood is reached, also in the middle half of each interval. Diagonal selection realizes (7). This argument uses no assertion of multiplicative independence at a fixed $M$.

If $x$ is a limiting normalized real part of zeros, take their own heights in (5) and pass to a subsequence to get $F(x)=0$. Conversely such a zero is approached with multiplicity by zeros of (5) by Rouché. The bounded perturbations of the local imaginary coordinate cost only $O(1/h)$ in height, permitted by the middle-half choice.

For a summable collection of positive lengths, arbitrary phases can make their vector sum zero exactly when no length exceeds the sum of all the others. For finitely many lengths this is the polygon inequality, obtained for instance by successively adding vectors and using the interval of attainable resultant lengths. The infinite version follows by replacing a sufficiently small tail by a single vector of its total length and aligning the tail with it. A common rotation fixes phase $0$ as required. In (7) shifting $x$ by $\alpha$ shifts the indices of the lengths up to a common factor, proving periodicity. On $0\le x\le\alpha/2$ term $0$ is maximal, and the sum of the other lengths is the left side of (4). On the negative half use $j\mapsto1-j$. This proves (4) and the gap statements by monotonicity.

Finally let $\alpha\le a_*$. At $x=\alpha/2$ the lengths are $e^{-\alpha j^2/2}$. Require $u_j=u_{-j}$, so $F'(x)=0$ automatically. The grouped lengths are $1,2v,2v^4,2v^9,\ldots$ where $v=e^{-\alpha/2}$. The length $1$ is allowed by (1). Also $2v\le1+2v^4$ for $0\le v\le1$, since the minimum of $1+2v^4-2v$ occurs at $v=4^{-1/3}<2/3$ and is positive. Thus a polygon exists and $F(x)=F'(x)=0$. Approximation with multiplicity proves the near-pair assertion. $\square$
