# The unrestricted comparison at exponent 2.587

For every finite number of independent signs, the reversed Hanner
inequality holds for all real, complex, and Hilbert-valued inputs
at every \(p\ge2587/1000\).
The proof combines the sharp Khintchine diagonal estimate with the
deficit in the weighted Jensen bound. A polynomial inequality on a
three-dimensional box is checked exactly over the rationals.
[Hanner comparison](README.md) · [Normalized quadratic form](UpperRange.md#diagonal-and-weighted-moments)

## A weighted Jensen deficit

For \(0<r\le1/2\) and \(x\ge0\),
$$
1+r(x-1)-x^r
\ \ge\ \frac89r(1-r)\frac{(x-1)^2}{1+x}.
\tag{1}
$$
For \(x\ge1\), the Taylor integral on \([1,x]\), using
\(s^{r-2}\ge s^{-2}\), gives \(r(1-r)(x-1-\log x)\).
The derivative of
\(x-1-\log x-(8/9)(x-1)^2/(x+1)\) is
\((x-1)(x-3)^2/[9x(x+1)^2]\), so this expression is nonnegative.
For \(0<x\le1\), the analogous integral on \([x,1]\) gives
$$
\frac{1+r(x-1)-x^r}{r(1-r)(1-x)^2}
=\int_0^1 u(x+(1-x)u)^{r-2}\,du
\ge \frac12\left(\frac{3}{2+x}\right)^{2-r}.
$$
The inequality is Jensen with density \(2u\). Multiplying the
last bound by \(1+x\), its minimum over \([0,1]\) occurs at an
endpoint, because the logarithmic derivative has the sign of
\(r-(1-r)x\). The endpoints give at least
\(\frac12(3/2)^{3/2}>8/9\) and 1, respectively.
Continuity treats \(x=0,1\).

Use the notation in the normalized form (1) of the upper range proof.
In particular \(\|a\|_2=\|b\|_2=1\), \(a\cdot b=0\), and
\(Y=\sum_i a_i^2 b_i^2\). Under the probability with density \(B^2\)
on the signs, let \(X=S^2\). Define the two moments
$$
M_2=\mathbb E[B^2(X-1)^2],
\qquad M_3=\mathbb E[B^2(X-1)^2(1+X)].
$$
For \(M_3>0\), Cauchy–Schwarz gives
\(\mathbb E[B^2(X-1)^2/(1+X)]\ge M_2^2/M_3\).
Hence (1), with \(r=q/2\), gives
$$
\mathbb E[B^2|S|^q]\le
1-qY-\tfrac89(q/2)(1-q/2)M_2^2/M_3 .
\tag{2}
$$
The simpler tangent bound \(1-qY\) applies even if \(M_3=0\).

## Computing the deficit moments

Write
$$
T=\sum_i a_i^4,\quad L=\sum_i a_i^6,\quad
Z=\sum_i a_i^4 b_i^2,\quad W=\sum_i a_i^6 b_i^2,\quad
H=\sum_i a_i^3 b_i .
$$
The even fourth, sixth and eighth moments of a sign sum with
coefficient vector \(v\), in terms of \(s_j=\sum_i v_i^j\), are
$$
\begin{split}
&3s_2^2-2s_4,\\
&15s_2^3-30s_2s_4+16s_6,\\
&105s_2^4-420s_2^2s_4+448s_2s_6+140s_4^2-272s_8.
\end{split}
$$
These identities follow by expanding
\(\prod_i\cosh(tv_i)\) through degree eight, or exponentiating
\(\sum_i\log\cosh(tv_i)\) through that degree.
Replace \(v\) by \(a+\lambda b\) and divide its \(\lambda^2\)
coefficient by the corresponding binomial coefficient. With
\(a\cdot b=0\), this gives
$$
\begin{split}
\mathbb E B^2 S^2&=1-2Y,\\
\mathbb E B^2 S^4&=3-2T-12Y+16Z,\\
\mathbb E B^2 S^6&=15-30T-90Y+16L+240Z+60TY+80H^2-272W.
\end{split}
$$
Consequently
$$
M_2=2-2T-8Y+16Z,\qquad
M_3=12-28T+16L-76Y+224Z+60TY+80H^2-272W .
\tag{3}
$$

Put \(A=\max_i a_i\). Then \(L\le A^2T\), \(H^2\le TY\), and
\(W\ge Z^2/Y\) when \(Y>0\), each by Cauchy–Schwarz or a
termwise bound. Also \(Z\ge Y^2\) by Jensen using weights \(b_i^2\).
Thus \(z=Z/Y\) lies in \([Y,A^2]\). When \(Y=0\), take \(z=0\).
For any upper bound \(A_0\) on \(A\), (3) gives
$$
M_2=2-2T+(16z-8)Y,\quad
M_3\le V=12-28T+16 A_0^2 T+(-76+140T+224z-272z^2)Y.
\tag{4}
$$

## The exact comparison

Set
$$
q_0=587/1000,\quad k=122561/200000,\quad
A_0=759/1000,\quad Y_0=121/1000,\quad G=5069/5000.
$$
The checker verifies
\(k\le 2^{q_0/2-1}\) and
\(G\le(1+q_0)2^{q_0-1}A_0^{q_0}\) by clearing rational
exponents with integer powers. Set
$$
D(Y)=1-k(1+q_0)-q_0(1-k)Y,\qquad
c_0=\tfrac89(q_0/2)(1-q_0/2).
$$
For \(q_0\le q\le1\), the Khintchine diagonal
\(K_q(1+q-qY)\) is increasing in \(q\).
The tangent rank bound \(1-qY\) decreases and the coefficient of the
deficit in (2) increases on that interval.
Thus all comparisons can use the constants at \(q_0\).

When \(Y\ge Y_0\), the tangent comparison suffices since
\(D(Y)\le D(Y_0)<0\). If \(A\ge A_0\) and \(Y\le Y_0\), choose
an index of largest amplitude. For all other diagonal entries
in (1) condition the largest sign. For any real \(s\),
\[
\tfrac12(|s+A|^q+|s-A|^q)\ge 2^{q-1}A^q .
\]
The minimum for \(0<q\le1\) occurs at \(|s|=A\), by concavity
on \([0,A]\) and monotonicity on \([A,\infty)\).
Thus those diagonal entries are at least \(G\), using
monotonicity of \((1+q)(2A)^q/2\) in \(q\).
The largest index has diagonal at least \(k\) by the base
Khintchine estimate. Its \(b_i^2\) is at most \(Y/A_0^2\), so
the form is bounded below by
$$
G-1+Y\big(q_0-(G-k)/A_0^2\big)>0.
$$
This affine inequality is checked at both endpoints.

For the remaining case \(A\le A_0\) and \(0\le Y\le Y_0\), we have
\(T\le T_0=A_0^4+(1-A_0^2)^2\).
Indeed \(T\le1/2\) if every \(a_i^2\le1/2\).
Otherwise bound the other fourth powers by the square of the
remaining squared mass and use monotonicity of \(s^2+(1-s)^2\)
for \(s\ge1/2\). The checker verifies \(M_2>0\) from (4) on the box,
hence \(M_3>0\) on the actual moments. If \(D(Y)>0\), it suffices
to show
$$
c_0 M_2^2-D(Y)V>0,
\tag{5}
$$
since \(M_3\le V\). For \(D(Y)\le0\), (2) already suffices.

The checker substitutes
\(T=T_0 s,\ Y=Y_0 y,\ z=Y+(A_0^2-Y)w\) with \(s,y,w\in[0,1]\)
into (5). It converts the resulting polynomial to tensor
Bernstein coordinates on 32 boxes and checks that every
coefficient is strictly positive. A tensor Bernstein basis
consists of products of the nonnegative functions
\(\binom dj x^j(1-x)^{d-j}\) on a unit interval. For verification,
the conversion of a monomial \(x^k\) of degree at most \(d\)
uses coefficient \(\binom jk/\binom dk\) at index \(j\ge k\).
Thus the finite exact coefficient comparisons imply (5)
on the entire parameter domain.
[Exact coefficient checker](check_2587.py) · [Independent interpolation checker](check_2587_interpolation.py)

The Hessian and Jensen argument proves the unrestricted
comparison for every \(q_0\le q\le1\), and ordinary mixed
convex differences give \(p\ge3\). The Gaussian pairing
argument in the upper range note extends the result to
Hilbert-valued and complex inputs.
