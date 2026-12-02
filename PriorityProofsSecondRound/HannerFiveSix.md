# Unrestricted five- and six-sign Rademacher–Hanner bounds

For finite \(p\), the reversed Rademacher–Hanner comparison
\[
 \mathbb E\left\|\sum_i\varepsilon_i f_i\right\|_{L^p}^p
 \le \mathbb E\left|\sum_i\varepsilon_i\|f_i\|_{L^p}\right|^p
\]
holds for \(n\le5\) when \(p\ge49/20\), and for \(n=6\) when \(p\ge5/2\). Inputs may be real, complex, or Hilbert-valued. These endpoints are sufficient bounds. The proof improves the previous \(8/3\) endpoint for five signs and lowers the unrestricted bound for these lengths below the current uniform endpoint \(2.587\). [Current all-length bound](https://github.com/Dugongue/MathProofs/blob/f8933e0/RademacherHannerMomentBounds/README.md) [Committed earlier bounds](https://github.com/Dugongue/MathProofs/blob/9e73e76/RademacherHannerExtensions/Exponents.md) · [Jenkins–Tkocz](https://arxiv.org/pdf/2207.09122)

## Pair merge and a bound using the mean residual

Write \(q=p-2,\ S=\sum\varepsilon_i a_i,\ L=\sum\varepsilon_i a_i z_i,\ C=\sum\varepsilon_i a_i z_i^2\). For \(F_p(X)=\mathbb E|\sum\varepsilon_i X_i^{1/p}|^p\), the Hessian at a positive \(X\) is \(-(p-1)/p\) times
\[
 Q_q=\mathbb E[|S|^q(SC-L^2)]
 =\sum_{i<j}a_i a_j(z_i-z_j)^2\mathbb E[\varepsilon_i\varepsilon_j|S|^q],
\]
where \(a_i=X_i^{1/p}\) and \(z_i=dX_i/X_i\). Differentiation also holds at signed sums equal to zero since \(p>2\). For \(q\ge1\) each edge is nonnegative by the convex mixed symmetric difference, so restrict to \(0<q<1\).

If the largest amplitude \(a\) dominates the sum of all others, write \(|S|=a+\sum_{j>1}a_j\eta_j\) using the leading sign as reference. For \(w_j=\mathbb E[\eta_j|S|^q]\), monotonicity upon conditioning gives \(w_j\ge0\) and \(|\mathbb E[\eta_i\eta_j|S|^q]|\le\min(w_i,w_j)\). Ground \(z_1=0\). On each level set \(I=\{j:w_j>u\}\), the weighted variance identity gives \(\sum_{i<j\in I}a_i a_j(z_i-z_j)^2\le(\sum_{i\in I}a_i)\sum_{i\in I}a_i z_i^2\). Integrate over \(u\ge0\). The negative edges cost at most \((\sum_{i>1}a_i)\sum_{i>1}a_iw_i z_i^2\), covered by the leading star.

Otherwise take the two largest amplitudes \(a>b>0\). Set \(A=a+b,\ B=a-b,\ t=B/A,\ v=b/A=(1-t)/2\). For the signed residual \(R\) from the other amplitudes, let \(H_s(r)=(q+1)\mathbb E|r+sU|^q\), \(U\) uniform on \([-1,1]\), and put \(D_t(r)=H_1(r)-H_t(r)\). Condition on the first two signs agreeing or disagreeing. The merged directions are \((az_a\pm bz_b)/(a\pm b)\) and the change in \(C\)'s coefficient is \(\pm ab(z_a-z_b)^2/(a\pm b)\). The divided difference of \(u|u|^q\) gives
\[
 Q_q=\tfrac12(Q_q^++Q_q^-)
 +\tfrac12 ab(z_a-z_b)^2 A^q\,\mathbb E D_t(|R|/A).
\]
Here \(Q_q^\pm\) have one fewer sign. Also \(B<\sum_{j>2} a_j\le(n-2)b\), so \(t<(n-2)/n\). Normalized residual amplitudes are at most \(v\).

Put \(k=q(q+1)/2,\ \delta=1-q,\ \ell=k\delta(1+\delta)/12\), and \(P(r)=1+kr^2-(q+1)r^q\). Positive even binomial coefficients give \(H_1(r)\ge1+kr^2+\ell r^4\) on \([0,1]\). For \(r\ge t\), Jensen gives \(H_t(r)\le(q+1)r^q\). On \([0,t]\), \(D_t\) is concave, since its nonconstant even coefficients have negative factor \(1-t^{q-2j}\). Let \(W=P\) or \(P+\ell r^4\), \(m=W(1/2)\), and \(\beta=-W'(1/2)>0\). Use the tangent bound for \(r\ge t\) and concavity with the endpoint \(D_t(0)=1-t^q\) for \(r\le t\). On \([0,1]\) this gives
\[
 D_t(r)\ge \min\{m+\beta/2,1-t^q\}-\beta r .
\]
Thus for any group of values in \([0,1]\) with mean \(\bar r\le v\) their mean contribution is at least
\[
 \min\{m+\beta(1/2-\bar r),(q-\beta/2)(1-t)\}.
\]
For \(q\ge9/20\) in both choices of \(W\), \(\beta/(2q)\le(q+1)(2^{1-q}-1/2)/2\le29/40\). The middle expression is decreasing because \((q+1)\log2>1\), and at \(9/20\) use \(2^{11/20}<3/2\). For \(W=P\), \(\beta\ge5/9\) by splitting the interval at \(1/2,2/3\) and using \(2^{1-q}\ge7/5,5/4,1\), respectively. With the quartic term the slope magnitude decreases by \(\ell/2\) and stays positive.

For \(r\le t\), one has \(D_t(r)\ge0\) when \(t\le3/5,\ q\ge9/20\), or when \(t\le2/3,\ q\ge1/2\). Concavity reduces this to \(0,t\). At \(t\) a lower bound is \(1+kt^2-(2t)^q\). This is nonnegative for \(t\le1/2\). Otherwise use \((2t)^q\le1+q(2t-1)\) and \((2t-1)/t^2\le5/9\) or \(3/4\) in the two ranges.

For \(r\ge1\) write \(G(r)=(q+1)r^q-H_1(r)\). Its binomial series is a sum of positive multiples of \(r^{q-2j}\), \(j\ge1\), first coefficient \(c_1=(q-q^3)/6\le1/15\). At \(r=1\), the sum is \(q+1-2^q\le9/100\). For this bound use its concave tangent at \(1/2\) through \(2/3\), the upper bound \(43/500+(1-(707/500)(173/250))/6<9/100\), and the fact it decreases past \(2/3\). Thus \(D_t(r)\ge-G(r)\ge-9/100\). For \(r\ge11/8\), the series gives \(G(r)\le r^{q-2}[c_1(1-r^{-2})+G(1)r^{-2}]<3/50\), using \(r^{-1}\le8/11,\ r^{-2}\le8/15\).

## Five signs

For \(q\ge9/20\), take \(W=P\). The values \(P(1/2)>1/50\) and \(P(5/8)>-3/50\) follow by evaluating the lower endpoint, using \(2^{-9/20}<7321/10000\), \((5/8)^{9/20}<81/100\), checked by twentieth powers. Both values increase in \(q\): at \(1/2\) use \((q+1)\log 2>1\), and at \(5/8\) the derivative has the sign of \((q+1/2)(5/8)^{2-q}-1+(q+1)\log(8/5)>0\) using \(\log(8/5)\ge6/13\).

Two signs are covered by dominance. For three signs the sole residual magnitude is at most \(v\), and for four the two magnitudes of amplitudes \(x\ge y\) are \(x+y,x-y\) with mean \(x\le v\), and all are in \([0,1]\). The mean bound proves the merge correction nonnegative.

For five signs let the three residual amplitudes be \(v\ge x\ge y\ge z\). Set \(r_0=x+y+z\); the other three are \(x+y-z,x-y+z,|x-y-z|\). They lie in \([0,1]\) and their sum is \(r_0\) or \(4x-r_0\). In either case their mean is at most \(v\). If \(5/8\le r_0\le11/8\), their mean is at most \(11/24\) since \(4x\le2\). The second entry of the mean bound is at least \(99/2000\). Thus the mixed three contribute more than \(3/50\) in total, and in the middle interval more than \(1/8\) since \(1/50+5/(9\cdot24)>1/24\). The outlying value contributes at least \(-1/8\) globally by \(P(r)\ge P(1)=-q(1-q)/2\) on \([t,1]\) and the bounds outside. It contributes at least \(-3/50\) outside the middle interval by monotonicity of \(P\) down to \(5/8\), the bound below \(t\), and the bound above \(11/8\). The sum is positive in both cases. This closes the induction.

## Six signs

For \(q\ge1/2,\ t\le2/3\), the uniform loss bound improves to \(D_t(r)\ge-211/2048\). Only \(t\le r\le1\) needs checking. Retain the next coefficient \(\ell h r^6\) in \(H_1\), with \(h=(2+\delta)(3+\delta)/30\). Since \(P'(1)=0\) and \(P''(r)\ge2k(1+\delta)\), use \(u=1-r,\ r^4\ge1-4u,\ r^6\ge1-6u\) and complete the square. The lower bound is
\[
 -q\delta/2+\ell[1+h-\delta(4+6h)^2/48].
\]
The bracket is at least \(15/16\): \(1/5+\delta/6\le h\le7/24\) yields \(6/5+1/12-529/1536>15/16\) as a uniform lower bound. With \(s=q\delta\le1/4\), \(\ell=s(2+s)/24\), and \(s/2-(15/16)s(2+s)/24\) increases up to \(211/2048\).

For the four residual amplitudes \(v\ge w\ge x\ge y\ge z\), choose the eight sign representatives with first sign positive. Remove \(++++\) and \(+++-\). The other six magnitudes are at most \(2v\le1\) and have mean at most \(v\). For the mean, their sum is convex on the ordered simplex. At its five vertices with the first \(j\) coordinates equal to \(v\) and the rest zero, the sums are \(0,6v,4v,6v,6v\). Apply the mean bound with \(W=P+\ell r^4\). The value \(W(1/2)\) increases in \(q\) since \(\partial_q P(1/2)\ge1/4\) and \(\ell'\ge-5/48\). Its value at \(1/2\) when \(q=1/2\) is \(2243/2048-3\sqrt2/4>211/6144\), using \(3259^2>2\cdot2304^2\). The second entry of the mean bound is at least \(11/240>211/6144\). So the six values cover the two excluded losses. The merge proves \(Q_q\ge0\) for six signs.

Continuity handles ties and zeros. The Hessian sign gives concavity of \(F_p\) on the closed orthant. To integrate apply Jensen using the probability density proportional to the sum of the pointwise \(p\)-th powers, and homogeneity of \(F_p\). For Hilbert-valued inputs apply concavity to Gaussian projections on the finite real span of the pointwise vectors. Their scalar \(p\)-moments are a common constant times the vector \(p\)-moments, so the constant cancels. Use realification for complex inputs. This proves the comparison in the stated intervals. The proof is written analytics.
