# Both exponent ranges for long comparable sums

Given a fixed \(R\ge1\), there is an explicit \(N(R)\) such that
the Hanner comparison holds for real inputs of length \(n\ge N(R)\)
whenever \(|f_i|\le R|f_j|\) almost everywhere for every \(i,j\).
One threshold works for all finite \(p\ge1\), including both open
exponent ranges.
[Hanner comparison and notation](README.md)

## A Gaussian comparison weighted by direction

Normalize \(\|a\|_2=\|b\|_2=1\) and \(a\cdot b=0\).
Set \(S=\sum_i a_i\varepsilon_i\), \(B=\sum_i b_i\varepsilon_i\),
and \(M=\max_i a_i\le1\). The probability measure
\(\nu_{a,b}(E)=\mathbb E[B^2\mathbf1_{\{S\in E\}}]\)
retains the dependence on the test direction \(b\).
For any real Lipschitz function \(f\) with constant \(\Lambda\) and
a standard Gaussian \(G\), we have
$$
\big|\mathbb E f(S)-\mathbb E f(G)\big|\le4\Lambda M^{1/3},
\qquad
\big|\mathbb E B^2 f(S)-\mathbb E f(G)\big|\le15\Lambda M^{1/3}.
\tag{1}
$$
In particular the weighted law approaches the same Gaussian uniformly
over all unit directions perpendicular to \(a\).

To prove (1), smooth \(f\) by \(f_\eta(s)=\mathbb E f(s+\eta G)\),
with \(\eta=M^{1/3}\). The uniform smoothing error is at most
\(\Lambda\eta\). Differentiating a Gaussian convolution of the
almost-everywhere derivative of \(f\) gives
\(\|f_\eta''\|_\infty\le\Lambda/\eta\) and
\(\|f_\eta'''\|_\infty\le2\Lambda/\eta^2\).
These bounds use \(\mathbb E|G|\le1\) and
\(\mathbb E|G^2-1|\le2\).

For the ordinary sign sum, replace summands one at a time by independent
Gaussians with matching variances. A Taylor expansion through order two
cancels the first two moments in each replacement. The accumulated
error for \(f_\eta\) is at most
\(\|f_\eta'''\|_\infty (1+\mathbb E|G|^3)\sum_i a_i^3/6\),
which is at most \((4/3)\Lambda M/\eta^2\).
The two smoothing errors give the first bound in (1).

For the weighted sign sum, expand \(B^2\). For \(i\ne j\), the
mixed symmetric difference gives
\[
\mathbb E[\varepsilon_i\varepsilon_j f_\eta(S)]
=a_i a_j\mathbb E f_\eta''(R_{ij}+a_iU_i+a_jU_j)
\]
where the uniforms are independent on \([-1,1]\).
Replacing the uniforms by signs changes the argument by at most
\(4M\). The sum of absolute edge errors weighted by \(|b_i b_j|\)
is at most \(8\Lambda M/\eta^2\), using
\((\sum_i a_i|b_i|)^2\le1\).
The shared term \(\mathbb E f_\eta''(S)\) multiplies
\((a\cdot b)^2-\sum_i a_i^2b_i^2\), which has absolute value at
most \(M^2\). Thus the weighted and ordinary expectations of
\(f_\eta(S)\) differ by at most
\(8\Lambda M/\eta^2+\Lambda M^2/\eta\).
The two smoothing errors cost \(2\Lambda\eta\), since
\(\mathbb E B^2=1\). This gives
\(|\mathbb E B^2 f(S)-\mathbb E f(S)|\le11\Lambda M^{1/3}\).
The first bound in (1) now gives the second.

## Shifted reciprocals

For positive amplitudes, substitute \(b_i=a_i z_i\) in (2) of
the main note and condition on one sign in its diagonal term.
Differentiating \(s/(|s|+t)\) yields \(t/(|s|+t)^2\). Therefore
$$
Q_a(g_t;z)
=\mathbb E\frac{B^2}{|S|+t}
-\sum_i b_i^2\,\mathbb E\frac{t}{(|R_i+a_iU|+t)^2}.
\tag{2}
$$
The matrix in \(b\) has kernel containing \(a\), since shifting all
\(z_i\) leaves the form invariant. It suffices to check unit \(b\)
perpendicular to \(a\).

Assume now \(\max a_i/\min a_i\le R\) and put \(m=\min a_i\).
On a maximal chain of subsets of the \(n-1\) other indices, the
signed sum \(R_i\) increases by at least \(2m\) at each step.
Any interval of length \(2a_i\) therefore contains at most
\(\lfloor a_i/m\rfloor+1\) chain values. Average this count over
chains obtained from a uniform permutation. Each subset of
size \(j\) occurs in a proportion \(\binom{n-1}{j}^{-1}\) of
chains. Therefore the fraction of all sign patterns in the
interval is at most \((a_i/m+1)c_{n-1}\), where
\(c_k=2^{-k}\binom{k}{\lfloor k/2\rfloor}\).

We have \(c_k\le1/\sqrt{k+1}\). For even \(k=2j\), induct using
\(c_{2j+2}/c_{2j}=(2j+1)/(2j+2)\) and
\((2j+1)(2j+3)<(2j+2)^2\). For odd \(k\) use \(c_k=c_{k+1}\).
Since \(m\ge1/(R\sqrt n)\), the density of \(R_i+a_i U\)
is at most
$$
\frac{(a_i/m+1)c_{n-1}}{2a_i}
\ \le\ \frac{c_{n-1}}m\ \le\ R .
\tag{3}
$$
Here the first bound uses the interval mass after convolving
with the uniform law on \([-a_i,a_i]\). This counting argument
does not require an approximation to the residual distribution.

Put \(\kappa=(2\pi)^{-1/2}e^{-1/2}\),
\(\delta=\exp(-(2R+2)/(2\kappa))\), and \(L=(1+1/\delta)^2\).
For \(0<t\le\delta\) the subtracted term in (2) is at most \(2R\),
by (3) and
\(\int_{\mathbb R}t/(|s|+t)^2\,ds=2\). The first term is bounded
below by \(\mathbb E[B^2/(|S|+\delta)]\). The second bound in (1),
applied to \(s\mapsto 1/(|s|+\delta)\), gives
$$
\mathbb E\frac{B^2}{|S|+\delta}
\ \ge\
2\kappa\log\left(\frac{1+\delta}{\delta}\right)
-15\delta^{-2} M^{1/3}.
$$
The Gaussian integral is bounded below by its integral over
\([-1,1]\), where the density is at least \(\kappa\).
The logarithmic term is at least \(2R+2\), so (2) is positive
if \(15\delta^{-2}M^{1/3}\le1\).

For \(t\ge\delta\), multiply (2) by \((1+t)^2\) and use the
two test functions on nonnegative \(s\)
$$
A_t(s)=\frac{(1+t)^2}{s+t}-(1+t),\qquad
D_t(s)=\frac{(1+t)^2t}{(s+t)^2}-(1+t).
$$
The constants cancel since \(\mathbb E B^2=\sum_i b_i^2=1\).
These functions are Lipschitz with constants at most \(L\) and
\(2L\). The same constants apply to their compositions with
absolute value. In the first term use the weighted estimate in
(1). In the subtracted term couple \(R_i+a_i U\) with \(S\) at
expected distance at most \(a_i/2\), then use the ordinary
estimate in (1). The departure from the Gaussian difference is
at most \(15LM^{1/3}+8LM^{1/3}+LM\le24LM^{1/3}\), uniformly over
these shifts. The Gaussian difference is
$$
\mathbb E[A_t(|G|)-D_t(|G|)]
=\mathbb E\frac{(1+t)^2 |G|}{(|G|+t)^2}
\ \ge\ \mathbb E[|G|\mathbf1_{\{|G|\le1\}}]\ \ge\ \kappa .
$$
Thus the shifted form is positive if \(24LM^{1/3}\le\kappa/2\).

## A threshold in the number of terms

The two shift ranges are covered by
$$
m_R=\min\left((\delta^2/15)^3,
                         (\kappa/(48L))^3\right),\qquad
N(R)=\left\lceil R^2/m_R^2\right\rceil .
$$
Indeed comparability gives \(M\le R/\sqrt n\), so \(n\ge N(R)\)
implies \(M\le m_R\). The amplitude condition is preserved by
scaling, which rescales the shift in (2). For functions, the
comparison cone \(x_i\le R^p x_j\) for all \(i,j\) is convex
and closed. The shifted positivity, integral transfer and
Jensen argument prove the theorem in both exponent ranges.
At \(R=1\) this is simply a common ray, where homogeneity gives
the comparison.
