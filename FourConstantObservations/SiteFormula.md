# An explicit arithmetic input for the site integral

This supplement to [Positive analytic integrals for elementary real numbers](Integral.md) specifies the entire input for the square-lattice site threshold without choosing a Turing machine. It tests many square sizes together. Two auxiliary coordinates in each record implement the scale-dependent confidence threshold by counting multiplicities. The construction builds on *A single smooth quadrature for the square-lattice site threshold*.

For stage $n\ge0$ use $M=2^{2^{n+1}}$, $N=M^2$, $d=M^N$. Write $H_m$ for the occupied horizontal crossing probability on the nearest-neighbor vertex square $[0,m]^2$. Let $p_n$ be the fraction of the $M$ integers $0\le k<M$ for which
$$
 \exists\,1\le m<M \quad\text{with}\quad 512(m+1)^2 H_m(k/M)<1 .
$$
Take $l_n=\max(1/4,p_n-1/M)$.

The passing grid points form an initial segment containing zero. Thus $p_n-1/M$ is the largest passing point, a lower bound for $p_c$ by the critical floor proved in the main article. Every previous grid point persists at the next stage since the next grid denominator is $M^2$, and every previous witness $m$ remains available. Hence $l_n$ increases weakly. Taking just $m=M-1$ and using the same crossing estimate gives $p_c-l_n=O(M^{-\eta}\log M+1/M)=O(2^{-n})$. This proves the hypotheses for the positive analytic integral. For an upper certificate apply exactly the same criterion on the matching graph at the complementary density, using vertical crossings or four extra diagonal shifts.

## Fixed arithmetic formula

The following is one finite gate list, independent of $n$. Bit operations use the arithmetic expansions in the main article. For $x>1$ put
$$
 G(x,j)=\frac{x^j-1}{x-1},\qquad
 J(x,j)=\frac{(j-1)x^{j+1}-jx^j+x}{(x-1)^2}.
$$
Their coefficients at powers $0,\ldots,j-1$ are respectively one and the exponent. Write $\div$ for integer quotient, $\land,\lor,\oplus$ for bitwise AND, OR, exclusive OR. Set
$$
 w=2M,\quad F=w^N,\quad A=F^N,\quad P=M^2 FA,\quad T=M^2P,\qquad
 B=(64T)^4,\quad Z=B/2,\quad R=G(B,T),\quad X=J(B,T).
$$
Each base-$B$ digit of $X$ records its own index
$$
 (((kM+m)M+a)M+b)FA+uA+h
$$
with $k,m,a,b<M$, $u<F$, $h<A$, all nonnegative. Extract each field in parallel by
$$
 E(s,r)=(X\div s)\land((r-1)R).
$$
In order from $h$ to $k$, the pairs $(s,r)$ are
$$
 (1,A),\ (A,F),\ (FA,M),\ (MFA,M),\ (P,M),\ (MP,M).
$$
Henceforth each letter denotes its packed field. The masks remove stray bits of the next record since all radices are powers of two.

Write the board in row-major order. Use
$$
 U=G(w,N),\quad D=G(w^M,M),\quad W=w^{M-1}D,\quad Y=G(w,M),\quad V=w^{N-M}Y,
$$
$$
 I=J(w^M,M)Y R,\qquad J_0=J(w,M)D R .
$$
The board digits of $I,J_0$ hold row and column numbers. For $S=U$ (board comparisons) or $S=1$ (scalar comparisons) put
$$
 L_S(x,y)=\big((y+(M-1)SR-x)\land(MSR)\big)\div M.
$$
For input digits below $M$ this flags $x<y$ independently, since the intermediate digits lie in $[0,2M-2]$. Compute
$$
 c=u\land((M-1)UR),\quad e_0=u\land(MUR),\qquad
 o=L_U(c,kU)\land(UR-L_U(mU,I))\land(UR-L_U(mU,J_0)),
$$
$$
 q=UR-L_U(mU,J_0)-L_U(J_0,mU).
$$
A nonzero $e_0$ rejects an out-of-range label. The board $o$ is occupied only within the chosen square, and $q$ marks column $m$.

### Crossing histories

Let $C=G(F,N-1)$ and $r=h\land(UCR)$. Use
$$
\begin{aligned}
 s={}&r\lor w(r\land((U-W)CR))\lor((r\land((U-D)CR))\div w)\\
 &\lor w^M(r\land((U-V)CR))\lor((r\land((U-Y)CR))\div w^M),\\
 h'={}&(o\land(DR))+F(s\land(oC)),\\
 e={}& e_0\lor(h\oplus h')\lor L_1(m,a)\lor L_1(m,b)\lor (R-L_1(0,m)),\\
 y={}&(h\div F^{N-1})\land q .
\end{aligned}
$$
The first line and its continuation move the first $N-1$ boards by zero or one step, masking edges before shifting. The equality $h=h'$ forces every board uniquely, starting with occupied sites in the left column and then propagating through occupied neighbors. Any reachable site is reached within $N-1$ steps. Thus $e=0$ and $y\ne0$ exactly test valid histories with a crossing, positive $m$ and $a,b\le m$.

Define a nonzero flag
$$
 \chi_S(x)=\big((x+(Z-1)S)\land(ZS)\big)\div Z,\qquad v=\chi_R(y)\land(R-\chi_R(e)).
$$
Here $S$ marks the records in use and other digits of $x$ are zero. All test values are below $Z$. Collect the counts
$$
 S=G(B^P,M^2),\qquad
 C_0=\big((vG(B,P))\div B^{P-1}\big)\land((B-1)S).
$$
At index $(kM+m)P$ this is the sum of flags over the corresponding block of $P$ consecutive records. No carry is possible. For $m\ge1$ the count is exactly $(m+1)^2dH_m(k/M)$, since $a,b$ contribute $(m+1)^2$ choices, and labels outside the selected square remain free.

### Eliminating the scale and grid coordinates

Since $512$ divides $d$, put
$$
 v_1=\left(S-\big(((C_0+(Z-d/512)S)\land(ZS))\div Z\big)\right)
       \land(S-G(B^{MP},M)).
$$
This tests the strict inequality and removes the zero scale. Finally put
$$
 S_1=G(B^{MP},M),\quad
 C_1=\big((v_1G(B^P,M))\div B^{P(M-1)}\big)\land((B-1)S_1),
 \qquad K=\chi_{S_1}(C_1)\bmod(B-1).
$$
The convolution sums the $M$ scales at fixed $k$ without carries. The nonzero flag implements existence and the reduction sums the $M$ resulting bits. Thus $p_n=K/M$.

To prepare $l_n-c$ in the main formula with $c=1/16$, set
$$
 u_0=(4K+4M)\div(5M+4).
$$
Here $u_0$ is zero or one and equals one precisely when $4(K-1)\ge M$. Use numerator $3M(1-u_0)+(16K-16-M)u_0$ and denominator $16M$. These two integers finish the input. The analytic substitutions of the main article eliminate all the integer operations, including the comparison. The intermediate expressions are far too large for direct numerical quadrature.

[Finite checks](SiteChecks.py) compare sampled packed history records with independent reachability tests and separately check the scale and grid convolutions. They exercise 576 sampled records and 216 threshold tests with power-of-two record blocks. They avoid constructing the full packed integer.
