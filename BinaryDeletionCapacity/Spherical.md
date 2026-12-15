# An integer formula with nested polynomial bounds for deletion capacity

Let $p=1-d$ denote the survival probability. Each bit of a binary string survives independently with this probability. The receiver gets the ordered subsequence and neither terminal knows the mask. Write $C(p)$ for the Shannon capacity in bits per input bit with average error tending to zero. Logarithms are binary. The notation $L_m$ here denotes a lower polynomial and is local to this note. The log total weight in [the direct formula](Capacity.md) is a different function.

We give two series representing the capacity function uniformly on $[0,1]$. The only input to coefficient generation is an integer. It uses binary word counts, integer arithmetic and comparisons, with no extrema over codes or input laws left to evaluate, no real logarithms, and no calls to an oracle for the capacity. The coefficients can be reused at every deletion probability.

For $m=2^j$, $j\ge1$, form the rational polynomial $A_m$ of Sections 2 and 3. Define

$$
 L_m=A_m-156/m,\qquad U_m=A_m+156/m.
$$

**Theorem.** The two exact formulas are

$$
\begin{aligned}
 C(p)&=L_2(p)+\sum_{j\ge1}(L_{2^{j+1}}(p)-L_{2^j}(p)),\\
 C(p)&=U_2(p)-\sum_{j\ge1}(U_{2^j}(p)-U_{2^{j+1}}(p)).
\end{aligned}
$$

All the summands in parentheses are nonnegative on $[0,1]$. At cutoff $m$ both bounding polynomials are nondecreasing in $p$, have degree at most $4m-3$, and enclose capacity with gap $312/m$. Their midpoint obeys $|A_m-C|\le52/m$. The coefficients through cutoff $m$ take $2^{O(m\log m)}$ bit operations. The constants are conservative. These are large finite constructions even at modest precision.

In addition, $C(p)$ has an absolutely convergent Chebyshev expansion in $1-2p$. Its coefficients have absolutely convergent rational series given below, with absolute convergence even when the two summation indices are combined. We obtain a derivative estimate

$$
 2^{-16}\le C(p)/p\le C'(p)\le 1+\log(1+1/(1-p))
$$

almost everywhere on $(0,1)$. The capacity is absolutely continuous on the closed interval.

[Zhang and Yang](https://hexagonmath.org/pdf/2612.02064v1) already give a dyadic series of polynomials with an explicit $O(m^{-1/2})$ uniform error bound at degree $m$ and positive dyadic coefficients for their loss terms in a different basis. We use their one-survivor bound and change the construction to obtain $O(1/m)$ by degree, without claiming the same coefficient signs in their basis. [Papailiopoulos](https://arxiv.org/abs/2609.19412) gives a practical uniform numerical enclosure. Here the objective is a function identity and convergence rate. An elementary closed form and practical evaluation are separate questions.

## 1. Information estimates

Write $W_n$ for the channel on $n$ bits and $M_n$ for the largest mutual information $I(P,W_n)$ over input laws $P$. Then

$$
 M_n-H(\mathrm{Bin}(n,p))\le n C(p)\le M_n. \tag{1}
$$

Here are details to separate the capacity question from any assumptions about optimizing sources. Revealing the cuts between consecutive block outputs bounds the information above by the sum of their individual informations, by independence conditionally on the input and subadditivity of entropy. A remainder costs at most $n$ bits. Fano's inequality gives the upper bound. For the lower bound use independent $n$-blocks of a maximizing law to construct random codewords of $b$ blocks. Try just the vectors of trace lengths whose probabilities are at least $2^{-b(H+\epsilon)}$, where $H$ is the displayed binomial entropy. Their number is at most $2^{b(H+\epsilon)}$ and the true vector is included with probability tending to one by the law of large numbers. For each such division test whether the sum of the block information densities exceeds $b(M_n-\epsilon)$. The true pair passes with high probability. For a fixed candidate division of the observed string the likelihood ratio of a false codeword has mean one over that independent codeword, ignoring divisions with zero product output probability. Markov's inequality and a union bound yield every positive rate below $(M_n-H-2\epsilon)/n$ by accepting a unique passing message. Padding an incomplete last block with a fixed fragment adds at most $n$ possible terminal cuts. Let $\epsilon$ decrease to zero.

For $0<q<p$, first thin at rate $q/p$ of survival. Reveal the first mask to the receiver. The remaining channel conditional on the mask is the $p$-channel on a word of random length $K$ of mean $nq/p$. By (1), $M_n(q)\le\mathbb E M_K(p)\le n(q/p)C(p)+\log(n+1)$, interpreting $M_0=0$. Thus $C(q)/q\le C(p)/p$, the usual thinning inequality as in [Dalai](https://arxiv.org/abs/1004.0400).

For an elementary uniform positive bound use $k=256$ independent fair bits repeated in consecutive blocks of length $l=\lceil 2^{15}/p\rceil$, so the input length is $n=kl$. The maximum absolute deviation of cumulative survivor counts at block ends from their means is less than $pl/2$ except with probability at most $4k/(pl)\le1/32$ by Kolmogorov's maximal inequality. On the good event reading the trace at ranks $\lceil(i-1/2)pl\rceil$ recovers all bits $1\le i\le k$. The information is at least $k-1-k/32=247$ by Fano's inequality. A nonnegative integer variable of mean $a$ has entropy at most $\log(e(1+a))$ by comparing with the geometric law of that mean. Thus the count entropy here is at most 25 bits. Equation (1) gives $C(p)\ge222/n\ge 2^{-16}p$.

To bound variations from above, fix an arbitrary input law and let $I_k$ be the information when exactly $k$ uniformly chosen input positions survive. The estimate of Zhang and Yang, Lemma 3, is

$$
 0\le I_k-I_{k-1}\le1+\log(1+n/(n-k+1)).
$$

Indeed delete a random rank $J$ of the $k$ survivors. The missing symbol adds at most one bit and the rank adds at most $I(J;S)$, where $S$ is the remaining position set. For the latter, the rank is uniform independently of the original $k$-trace, and giving $S$ and the input determines the shorter trace while the input is independent of $(J,S)$. In detail, if $X$ is the input and $V$ the shortened trace, then $I(X;J\mid V)\le I(X,V;J)\le I(X,S;J)=I(S;J)$. Given $S$, the rank probabilities are $G_i/r$ for gap lengths forming a uniform weak composition of $r=n-k+1$ into $k$ parts. Consequently $I(J;S)\le\log(k\mathbb E\sum G_i^2/r^2)$ by Jensen. Summing the factorial moments by extracting degree $r$ from $2kz^2(1-z)^{-k-2}$ and dividing by the number of compositions gives $\mathbb E\sum G_i(G_i-1)=2r(r-1)/(k+1)$, proving the estimate.

For this input the information per bit is the Bernstein polynomial with coefficients $I_k/n$, since the count is independent of the input. Differentiation gives derivative $\mathbb E(I_{K+1}-I_K)$ with $K\sim\mathrm{Bin}(n-1,p)$. As $\mathbb E[n/(n-K)]=(1-p^n)/(1-p)$, Jensen bounds the derivative above by $1+\log(1+1/(1-p))$. Its integral bounds every increment even after maximizing and taking the limit in (1). This proves absolute continuity and the asserted derivative estimates, using monotonicity of $C(p)/p$ for the lower bound.

In particular $F(\theta)=C((1-\cos\theta)/2)$ is 3-Lipschitz. On $[0,\pi]$ multiply the upper estimate by $\sqrt{p(1-p)}$ and use $2\sqrt{p(1-p)}\le1$ and $\sqrt{1-p}\log(1/(1-p))\le 2/(e\ln 2)$. Extend by reflection and periodicity.


## 2. Integer samples

Set $n=m(j+1)$ and $M=m^2$. For each $i=0,\ldots,M$ use the following rule at $s=i/M$. Set the endpoint samples to zero and one respectively. For other $s$, put

$$
 b_{xy}=e(x,y)i^{|y|}(M-i)^{n-|y|},\qquad D=M^n,
$$

where $x$ runs over binary words of length $n$, $y$ over binary words of length at most $n$, and $e(x,y)$ counts increasing embeddings of $y$ as a subsequence of $x$. Thus $W_n(y\mid x)=b_{xy}/D$ at survival $s$.

Start with all $u_x=0$. Repeat the following simultaneous update exactly $n$ times. Write $\ell(a/b)$ for the greatest integer $h$ with $2^h b\le a$ for positive integers $a,b$, determined by binary lengths and comparison.

$$
\begin{aligned}
 S&=\sum_x 2^{u_x},\qquad B_y=\sum_x 2^{u_x} b_{xy},\\
 g_x&=\max\left(0,\left\lceil D^{-1}\sum_{y:b_{xy}>0} b_{xy}\,\ell(S b_{xy}/B_y)\right\rceil\right),\\
 u_x&\gets u_x+g_x.
\end{aligned}
$$

After the updates recompute $S$ and output $a_i=(\ell(S)-n)/n^2$. Set $v_i=\max_{0\le h\le i} a_h$, clamped into $[0,1]$.

**Error estimate.** These integer weights implement a rounded Blahut–Arimoto iteration. In one step put $P_x=2^{u_x}/S$ and $d_x=D_{\rm KL}(W_n(\cdot\mid x)\Vert PW_n)$. Then $|g_x-d_x|\le1$. For the next distribution $P'$ write $Z=S'/S$. For any law $R$ on words,

$$
 \sum_x R_x d_x=I(R,W_n)+D_{\rm KL}(RW_n\Vert PW_n).
$$

Thus $\log Z=\sum_x P'_x g_x-D_{\rm KL}(P'\Vert P)\le M_n+1$ by data processing. For any maximizer $R$ we also have

$$
 D_{\rm KL}(R\Vert P)-D_{\rm KL}(R\Vert P')=
 \sum_x R_x g_x-\log Z\ge M_n-1-\log Z.
$$

The initial divergence is at most $n$. Summing over all steps and allowing the final floor gives $M_n/n-3/n\le a_i\le M_n/n+1/n$. Since $\log(n+1)\le2j+1$, (1) yields $|a_i-C(i/M)|\le3/m$. Taking running maxima and clamping preserves this error by monotonicity of capacity.

Moreover $d_x\le-\log P_x$ and $g_x\le\lceil d_x\rceil$, so $u'_x\le\lceil\log S\rceil\le n+\max u_x$. The exponents are at most $n^2$. All integers have polynomial bit length in $n$ and the word tables and direct enumeration of masks take $2^{O(n)}$ bit operations.

## 3. Monotone polynomial conversion

Write $T_m(\cos t)=\cos(mt)$ and form two polynomials

$$
 H(u)=\left(\frac{1-T_m(u)}{1-u}\right)^4,\qquad
 K(u)=\int_{-1}^u H(v)\,dv.
$$

Use removable values at 1. On the unit sphere in three dimensions let $e$ be the north pole and $a$ any unit vector with $e\cdot a=1-2p$. Write $\sigma$ for uniform probability measure and $V(z)=v_{\lfloor M(1-z)/2\rfloor}$. Define

$$
 A_m(p)=\frac{\int V(e\cdot x) K(a\cdot x)\,d\sigma(x)}
 {\int K(a\cdot x)\,d\sigma(x)}.
$$

This is a finite rational polynomial instruction. The denominator is $\tfrac12\int_{-1}^1 K(u)\,du$. For each monomial $u^h$ in the numerator set $t=1-2p$ and substitute

$$
 \sum_{b=0}^{\lfloor h/2\rfloor}\binom{h}{2b}
 (tz)^{h-2b}[(1-t^2)(1-z^2)]^b\binom{2b}b 4^{-b}.
$$

Multiply by $V(z)$ and integrate in $dz/2$ on the rational grid intervals. This follows by averaging the azimuthal angle at height $z$, whose cosine has even moments $4^{-b}\binom{2b}b$ and odd moments zero. The degree is at most $4m-3$. Polynomial arithmetic costs polynomially many bits and operations in $m$, for instance by using the Chebyshev recurrence, common factorial denominators for integration and powers of $M$ for endpoint evaluation.

The denominator is independent of $a$. If $e\cdot a>e\cdot b$, reflect across the plane bisecting $a$ and $b$ to swap them. On the hemisphere $(a-b)\cdot x>0$, $K(a\cdot x)\ge K(b\cdot x)$, and $e\cdot x$ is no smaller than at the reflected point. Hence $V(e\cdot x)$ is no greater there. Pairing reflected points in the integral proves that $A_m$ is nondecreasing in $p$.

For the approximation estimate put $w=1-u$. The sine quotient gives

$$
 H(1-w)\le\min(m^8,16/w^4).
$$

When $0\le w\le4/m^2$, write $u=\cos\theta$, $0\le\theta\le\pi$. Then $\theta^2\le\pi^2 w/2$, and $\sin z/z\ge1-z^2/6$ at $z=m\theta/2$. Thus $H(1-w)\ge m^8(1-m^2 w/4)^8$ in this range. Integrating the latter, and splitting the preceding upper bound at $2/m^2$, gives

$$
 \int_0^2 wH(1-w)\,dw\ge (8/45)m^4,\qquad
 \int_0^2 w^2H(1-w)\,dw\le(32/3)m^2.
$$

Under the probability measure proportional to $K(a\cdot x)d\sigma(x)$, the mean squared chord distance to $a$ is exactly the second integral divided by the first, by exchanging integrations. Hence the expected angle from $a$ is at most $\pi\sqrt{60}/(2m)<13/m$. By the spherical triangle inequality and the angular Lipschitz estimate this contributes at most $39/m$ to the error. Rounding a parameter to its left grid point changes angle by at most $\pi/m$, since $|\cos\theta-\cos\phi|/2\ge\sin^2((\theta-\phi)/2)$ on $[0,\pi]$. Together with the sample error the total is at most $(39+3\pi+3)/m<52/m$.

Now $|A_{2m}-A_m|\le78/m$. The offsets in $L_m,U_m$ therefore give the stated nested bounds, and telescoping proves both formulas.

For example, at $m=2$ the five samples after clamping and taking running maxima are $0,1/4,1/4,1/2,1$. The spherical average is

$$
 A_2(p)=\frac{365+3690p-630p^2-720p^3+1710p^4-684p^5}{8192}.
$$

This first polynomial illustrates the coefficient rule. At this scale the general error estimate gives no useful digits.

## 4. A second expansion with absolute coefficient convergence

Expand $A_2$ and each $A_{2m}-A_m$ in the basis $T_k(1-2p)$ by ordinary polynomial arithmetic. Each difference has at most $8m$ coefficients and their squared sum is at most $2(78/m)^2$ by cosine orthogonality. Hence the absolute sum at that scale is at most $312/\sqrt m$. This is summable over dyadic scales. Summing the resulting rational array in either order gives

$$
 C(p)=\sum_{k\ge0} c_k T_k(1-2p).
$$

In particular the $c_k$ are the canonical Chebyshev coefficients, determined without sampling $C$. Integration by parts for the Lipschitz angular function and Bessel's inequality for the sines give $\sum_{k\ge1} k^2 c_k^2\le18$. Thus even the ungrouped frequency tail after $N\ge1$ has absolute sum at most $\sqrt{18/N}$. For the sharper uniform error by polynomial degree use the grouped construction of Section 3.
