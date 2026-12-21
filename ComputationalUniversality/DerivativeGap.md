# Locating a zero-free strip to within a vanishing error in derivative order

The isolated strips of [Binder, Pauli and Saidak](https://arxiv.org/abs/1002.0362) arise from dominant terms of a Dirichlet series. For $M$ growing in the transition range we establish a converse up to an error smaller than every negative power of $M$. It determines the order at which a gap opens to additive $o(1)$ and gives its width on the scale of one increment in order.

## 1. The finite-index statement

Write $l=\log M$,
$$
   q_M=\frac{\log(1+\log(1+1/M)/l)}{\log(1+1/M)},\qquad
   F_k(s)=\sum_{n\ge2}(\log n)^k n^{-s},\quad k>0.
$$
Use the closed interval $I_{M,k}=[kq_M,kq_{M-1}]$ where term $M$ has maximal modulus. Indeed the successive ratios change at these crossings and $q_M$ decreases by strict concavity of $\log x$. Put
$$
 R_k(\sigma)=\sum_{\substack{n\ge2\\n\ne M}}
               \left(\frac{\log n}{l}\right)^k (n/M)^{-\sigma},
 \qquad
 \mathcal Z_k=\overline{\{\Re s : \Re s>1,\ F_k(s)=0\}} .
$$
Let $a_*>0$ solve $2\sum_{j\ge1}e^{-a_*j^2/2}=1$ and suppose $a=k/(M^2l^2)\to a_*$ as $M\to\infty$.

**Finite-index criterion.** For every fixed $N>0$, eventually for all $\sigma\in I_{M,k}$,
$$
 \begin{split}
    R_k(\sigma)\le1 &\ \Longrightarrow\ \sigma\notin\mathcal Z_k,\\
    R_k(\sigma)\ge1+M^{-N} &\ \Longrightarrow\ \sigma\in\mathcal Z_k.
 \end{split}                                             \tag{1}
$$
Membership here means that real parts of zeros can approximate the indicated point arbitrarily closely at fixed $M,k$.

**Opening law.** Define
$$
 S_j=2\sum_{n\ge1} n^j e^{-a_*n^2/2},\qquad
 A=\frac12+\frac1{3l},\qquad C=\frac{11}{24}+\frac1{2l}+\frac1{4l^2},
$$
$$
 v_*=a_* A\frac{S_4}{S_2}-\frac12,\qquad
 D_l=a_*^2 A^2\frac{S_6}{S_2}-2a_* C\frac{S_4}{S_2}-v_*^2,\qquad
 K_M=a_*M^2l^2+D_l l^2.                                  \tag{2}
$$
For every fixed $\epsilon>0$ in this transition range the following conclusions hold eventually.

* If $k\le K_M-\epsilon$, all of $I_{M,k}$ belongs to $\mathcal Z_k$.
* If $k\ge K_M+\epsilon$, there is an open interval in $I_{M,k}$ disjoint from $\mathcal Z_k$.
* If $k=K_M+\Delta+o(1)$ for fixed $\Delta>0$, the endpoints of the connected gap containing $k/l+v_*$ are
$$
               \frac{k}{l}+v_*\ \pm\ \frac{\sqrt\Delta+o(1)}l .
                                                        \tag{3}
$$
Any other gaps in $I_{M,k}$ are confined to $o(1/l)$ neighborhoods of these two endpoints.

The assertions apply to real orders as well as to positive integer derivatives of $\zeta$. They allow a vanishing ambiguity in order at the transition itself.

## 2. Independence on a short block

Put $J=\lfloor c\log M/\log\log M\rfloor$ with any fixed $0<c<1/2$. For large $M$ the integers in $[M-J,M+J]$ are multiplicatively independent.

Indeed, given a nontrivial multiplicative relation with integer exponents, choose $n$ with maximal absolute exponent, nonzero. For each prime $p\mid n$ the relation implies
$$
                  v_p(n)\le\sum_{m\ne n}v_p(m)
$$
over the block. If some other valuation is at least $v_p(n)$, then $p^{v_p(n)}$ divides a nonzero difference of size at most $2J$, hence $v_p(n)\le v_p((2J)!)$. Otherwise $v_p(m)=v_p(m-n)$ for each other $m$, and the sum is at most $v_p((2J)!)$ since the product of absolute differences is $b!(2J-b)!$ for some $0\le b\le2J$. Thus $n\mid(2J)!$. But $\log((2J)!)\le 2J\log(2J)<\log(M-J)$ for large $M$, a contradiction.

Consequently the matrix of prime valuations on this block has full row rank over the rationals. Any prescribed list of phases on these integers can be assigned by a completely multiplicative twist $\chi$ of modulus one. Moreover a continuous real angle parametrization on the block extends continuously to such twists by a fixed real right inverse of the matrix, setting unused prime angles to zero.

A real $\sigma>1$ belongs to $\mathcal Z_k$ exactly when
$$
              \sum_{n\ge2}(\log n)^k n^{-\sigma}\chi(n)=0
                                                        \tag{4}
$$
for some such twist. In one direction take a subsequential limit of the phases $p^{-it}$ on all primes along a sequence of zeros. In the other, the prime logarithms on any finite set are rationally independent, so ordinary vertical translations approximate the twist there by torus density. This density follows by integrating each nonconstant character and then approximating continuous functions by trigonometric polynomials. The absolutely convergent tails are locally uniform on $\Re s>1$. The limiting analytic function is nonzero as a function by its first term at large real part, so Rouché gives the approximating zeros. This proves the equivalence. If $R_k=1$, equality of lengths in (4) would force $\chi(2M)=\chi(4M)=-\chi(M)$, impossible by multiplicativity. The case $R_k<1$ is immediate, proving the first part of (1).

## 3. A converse with an arbitrarily small power error

Write $\sigma=k/l+u M$, $y_j=M\log(1+j/M)$, and let
$$
 w_j=\exp\{a M^2 l^2[\log(1+y_j/(Ml))-y_j/(Ml)]-u y_j\}
                                                        \tag{5}
$$
be the relative lengths at $n=M+j$. The interval $I_{M,k}$ corresponds to $-\tfrac12a+o(1)\le u\le\tfrac12a+o(1)$ by expansion of its endpoints. For bounded $u$ and $a$ in a fixed compact positive interval we have
$$
                    \sum_{|j|>J} w_j\ll e^{-c_1J^2} .   \tag{6}
$$
Indeed for $|j|\le M/2$ we have $|y_j|\asymp|j|$ and the exponent is bounded by $-c_2 j^2+C|j|$ by Taylor's theorem. Beyond this range the concavity of the exponent as a function of $y$ and its tangents at $y=\pm M/4$ give an upper bound $-c_3 M|y|$ for large $M$. The sum of $e^{-|y_j|}$ is bounded by integral comparison. These estimates hold also with any fixed power of $|y_j|$ inserted, decreasing $c_1$ if necessary.

Suppose the second assertion of (1) fails along a sequence. Extract a subsequence on which $u\to u_0$. The lengths tend in summable norm to
$$
                W_j=e^{-a_*j^2/2-u_0j},\qquad j\in\mathbb Z,
$$
where $W_0=1$ is maximal.

If $u_0\ne0$, the other lengths sum to strictly more than one by pairing opposite indices. Thus strict polygon inequalities hold. There is a choice of phases for which the sum is zero, with two nonparallel vectors. For instance aggregate a small tail, form a noncollinear cyclic polygon with the finite lengths and align the tail. The polygon exists by varying the circle radius from half the longest length to infinity, using the major arc for the longest side if the sum of minor angles starts below $2\pi$. Strict inequality then makes that modified sum exceed $2\pi$ at large radius. Varying the two nonparallel angles gives an invertible real derivative to the complex sum. Retain these phases on the block, extending their local angle variations by §2. The full sums with the actual weights tend uniformly in the angles to the limiting sums, by (6) and summable convergence. They therefore vanish somewhere for large $M$. In fact in the local coordinates of the limiting sum they are $v+o(1)$ on a fixed small closed disk about zero, so Brouwer's fixed point theorem applies to the negative of the error.

If $u_0=0$, let $a_1=w_1$, $a_2=w_{-1}$ and $Y=1-\sum_{2\le |j|\le J}w_j$. Fix the phase of term $0$ to be $-1$ and those of the terms in this last sum to be one. Now $Y\to 2e^{-a_*/2}>0$, $|a_1-a_2|\to0$, and
$$
             a_1+a_2-Y\ge M^{-N}-O(e^{-c_1J^2}).
$$
Every point in the disk of radius $M^{-N}/3$ about $Y$ is strictly inside the annulus of possible sums of the two remaining vectors. By the ordinary triangle formulas the angles for those two vectors can be chosen continuously on that disk. Extend all phases by §2. In coordinates $v$ about $Y$ the full sum is $v$ plus a continuous tail of norm $O(e^{-c_1J^2})=o(M^{-N})$. Brouwer again gives a zero. Both cases contradict the alleged failure, proving (1).

## 4. Expansion of the minimum

Put $v=\sigma-k/l$ so $u=v/M$. In a bounded $v$-interval, for $a=a_*+O(M^{-2})$, expanding (5) gives
$$
 \log w_j=-\frac{a j^2}{2}
        +\frac{a A j^3-vj}{M}
        +\frac{-a C j^4+v j^2/2}{M^2}
        +O\left(\frac{(1+|j|)^5}{M^3}\right)
$$
on $|j|\le J$. This follows from $y_j=j-j^2/(2M)+j^3/(3M^2)+O(j^4/M^3)$. After exponentiating and summing, the odd term cancels. Gaussian decay absorbs the polynomial remainder, and (6) discards the tail. Since $S_0=1$, this yields
$$
       R_k(k/l+v)-1
          =\frac{S_2}{2M^2}
            \left((v-v_*)^2-\frac{k-K_M}{l^2}\right)
                          +O(M^{-3}).                   \tag{7}
$$
Indeed the coefficient of $M^{-2}$ before completing the square, omitting the change in $a$, is
$$
     -a_* C S_4+vS_2/2+
     \tfrac12(a_*^2 A^2 S_6-2a_* A v S_4+v^2S_2).
$$
The expansion and its first $v$ derivative are uniform on bounded intervals by the same weighted bounds. In particular at $k=K_M\pm\epsilon$ the unique minimum in $I_{M,k}$ lies at $v=v_*+O(1/M)$ by strict convexity and the opposite derivative signs at $v_*\pm1$.

For $k=K_M-\epsilon$ the minimum exceeds one by $\gg_\epsilon M^{-2}l^{-2}$. This bound holds throughout the half-line of smaller orders wherever the series converges in the translated coordinate $v$. Indeed at fixed $v$ every noncentral term in (5) decreases strictly as $k$ increases, since $\log(1+x)-x<0$ for $x\ne0$, $x>-1$. At the comparison order the minimum is global on the convergence interval by convexity. Thus (1) gives the first opening-law assertion. For $k\ge K_M+\epsilon$ evaluate at $v=v_*$ and use the same monotonicity in the other direction. This point belongs to the interval for all large $M$ in the transition range, proving the second assertion. Finally if $k-K_M\to\Delta>0$, (7) gives strict dominance inside $|v-v_*|\le(\sqrt\Delta-\gamma)/l$ for any fixed $0<\gamma<\sqrt\Delta$. At both points $v=v_*\pm(\sqrt\Delta+\gamma)/l$ the excess over one is $\gg_\gamma M^{-2}l^{-2}$ and increases outwards by convexity. Apply (1) with $N=3$ and let $\gamma\downarrow0$. This proves (3) and the remaining confinement. $\square$
