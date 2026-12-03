# Rademacher Hanner inequalities for five and more signs

> **Status of the Rademacher Hanner results in this repository.** Four functions, all \(p\): complete, in [RademacherHannerFour](../RademacherHannerFour/README.md). Every finite length: \(p\ge2.587\), in [RademacherHannerMomentBounds](../RademacherHannerMomentBounds/README.md). Five signs: \(p\ge49/20\); six signs: \(p\ge5/2\), in [PriorityProofsSecondRound](../PriorityProofsSecondRound/HannerFiveSix.md). The five-sign bound \(p\ge23/8\) and the per-length bounds \(p\ge3-2^{-n}/n\) below are superseded by the results above; the coefficient-region certificates are not.

For independent uniform signs and real \(L^p\) functions, the comparison is
$$
\mathbb E\left\|\sum_i\varepsilon_i f_i\right\|_p^p
\ \ge\
\mathbb E\left|\sum_i\varepsilon_i\|f_i\|_p\right|^p
\qquad (1\le p\le2),
\tag{1}
$$
with the reverse inequality for \(2\le p<\infty\). The results below extend
the four-function theorem.

- [Unrestricted exponent bounds](Exponents.md) prove the comparison for five
  signs at \(p\ge23/8\) and for each fixed length \(n\ge2\) at
  \(p\ge3-2^{-n}/n\). These results also hold for Hilbert-valued functions.
- [Five-sign coefficient regions](#five-sign-majority-region) establish both
  exponent ranges when the largest magnitude is at most the sum of the two
  smallest almost everywhere. This includes the full ratio-2 cone. They
  also establish the inequalities under fixed pointwise quotas that force
  one magnitude to be at least the sum of the two largest of the other four.
- [Sufficient conditions for longer sums](LongSums.md) allow varying
  pointwise partitions into four normalized magnitudes, comparable
  magnitudes with explicit length-dependent constants, and regular cores
  with arbitrarily many small tail amplitudes.

The exponent bounds and longer-sum results have analytic proofs. The
five-sign coefficient proofs use independent exact integer expansions.
Lean checks the abstract integration step for the varying-partition
result. The full unrestricted inequalities below the stated exponent
bounds remain open in this work.
[Jenkins and Tkocz, equation (2) and Lemmas 2–3](https://arxiv.org/pdf/2207.09122)

## The signed Laplacian

For nonnegative \(x_i\), set \(a_i=x_i^{1/p}\), \(S=\sum_i a_i\varepsilon_i\),
and \(F_p(x)=\mathbb E|S|^p\). Set
$$
Q_a(g;z)=\sum_{i<j}a_i a_j\mathbb E[\varepsilon_i\varepsilon_j g(|S|)]
                          (z_i-z_j)^2
        =\mathbb E[g(|S|)(SC-B^2)]
\tag{2}
$$
where \(B=\sum_i\varepsilon_i a_i z_i\) and
\(C=\sum_i\varepsilon_i a_i z_i^2\). The form is unchanged by adding a
constant to \(z\) or \(g\). At a positive \(x\) where no signed sum vanishes,
the second directional derivative of \(F_p\) along \(y\), with
\(z_i=y_i/x_i\), equals \(-\frac{p-1}{p}Q_a(s\mapsto s^{p-2};z)\). This
follows by differentiating the amplitudes twice and using (2).

For \(q=p-2\in(-1,1)\setminus\{0\}\), it suffices to prove
\(Q_a(g_t;z)\ge0\) for all \(t>0\), where \(g_t(s)=-1/(s+t)\).
For \(q<0\), substitution \(t=su\) in \(\int_0^\infty t^q g_t(s)\,dt\)
gives a positive multiple of \(-s^q\). For \(q>0\), the same substitution
in \(\int_0^\infty t^{q-1}s/(s+t)\,dt\) gives a positive multiple of \(s^q\).
The identity \(s/(s+t)=1+t g_t(s)\) and \(Q_a(1;z)=0\) give the same
integrated quadratic form in both cases.

For \(p\ge3\) each edge for \(g(s)=s^{p-2}\) is nonnegative, since it is an
average of mixed symmetric differences of the convex function
\(s\mapsto |s|^{p-2}\). At \(p=2\), independence gives \(F_2=\sum_i x_i\).
At \(p=1\), \(F_1\) is convex by the triangle inequality.

The Hessian sign implies curvature on a convex cone on which that sign
holds. Along a generic positive segment the signed-sum zeros are
isolated by analyticity, and there are finitely many on any compact
interior subsegment. For \(p>1\) the first derivative is continuous,
so its monotonicity extends across those zeros. Limits of such
segments give curvature on closed cones, including along faces
and segments with identically vanishing signed sums. This argument
applies directly to full-dimensional cones.

For Jensen, when \(T=\sum_i\|f_i\|_p^p>0\), use the probability density
\(\sum_i |f_i|^p/T\) relative to the original measure. Set
\(X_i=|f_i|^p/\sum_j |f_j|^p\) where the denominator is positive.
The two sides of (1) are \(T\mathbb E F_p(X)\) and \(T F_p(\mathbb E X)\).
A convex cone in the power coordinates is preserved by this
pointwise normalization and expectation.

## Five sign majority region

Sort the amplitudes as \(a_0\ge \cdots\ge a_4\ge0\) and suppose
\(a_0+a_1\le a_2+a_3+a_4\). Then every sign vector with a majority of plus
signs has nonnegative signed sum. Use these sixteen vectors \(r\) as
representatives of opposite pairs. Write
\(D_r=t+r\cdot a\) and \(D=\prod_r D_r>0\) for \(t>0\).
Set \(g_j=a_j-a_{j+1}\) for \(0\le j\le3\). The majority condition is
exactly \(h=a_4-g_0-2g_1-g_2\ge0\), so write
$$
a_i=h+g_0+2g_1+g_2+\sum_{j=i}^3g_j.
$$
Each \(D_r\) is a linear form with nonnegative integer coefficients.

Set \(w_{ij}=-\sum_r r_i r_j\prod_{s\ne r}D_s\). The Laplacian with edge
weights \(a_i a_j w_{ij}\) represents \(16D Q_a(g_t;z)\). Subtract \(z_0\)
from all entries to ground at 0. For positive amplitudes, set
\(b_i=a_i z_i\) on \(i=1,\ldots,4\) and multiply by
\(P=a_1a_2a_3a_4\). In the resulting matrix an edge \(ij\) contributes
\(w_{ij}a_i P/a_j\) to the \(j\)-th diagonal and, for \(i>0\),
\(w_{ij}a_j P/a_i\) to the \(i\)-th diagonal and \(-w_{ij}P\) to
both off-diagonal entries. All are polynomials after cancellation.

One more congruence uses \(H=a_4+t>0\) and replaces the grounded
coordinates by
$$
b_i=H v_i+(a_i-a_0)v_4\quad(i=1,2,3),\qquad b_4=H v_4.
$$
The triangular change is invertible. It aligns the nearly cancelling
sign pairs on the first four coordinates. For a balanced sign row
on those coordinates, \(\sum_{i=0}^3 r_i a_i
=\sum_{i=1}^3 r_i(a_i-a_0)\), so the same linear form appears in the
last column for every such pair.

The resulting symmetric polynomial matrix is homogeneous of degree
21. Both checkers verify that each of its 64,543 nonzero coefficient
matrices is positive semidefinite by testing all fifteen principal
minors. The Node checker additionally performs a fraction-free Schur
test. Nonnegative parameters give a nonnegative combination of these
matrices, so inverting the congruences proves \(Q_a(g_t;z)\ge0\).
Continuity extends the bound to the entire closed majority region.
[Python checker](check_five_majority.py) · [Node checker](check_five_majority.js)

The checkers require only Python and Node.js, respectively.

~~~sh
python check_five_majority.py
node check_five_majority.js
~~~

## Largest magnitude bounded by the smallest two

Write the sorted amplitudes as \(a\ge b\ge c\ge d\ge e\). The majority
region above lies in \(a\le d+e\), because \(b\ge c\). For the remaining
case suppose \(a+b\ge c+d+e\) and \(a\le d+e\). Among the majority-plus
sign representatives, only the one with minuses on \(a,b\) can have
negative signed sum. For the pair \(a,c\) the plus-side difference is
\(a+c-b-d-e\le0\), and every other pair except \(a,b\) has at most
that pair sum. Also \(a\le d+e\) rules out a negative singleton-minus
sum.

Use nonnegative coordinates
$$
u=a-b,\quad w=c-d,\quad v=d-e,\quad
h=d+e-a,\quad K=(a+b-c-d-e)/2.
$$
Then
$$
\begin{split}
e&=u+w+2h+2K,\qquad d=e+v,\qquad c=d+w,\\
b&=c+h+2K,\qquad a=b+u.
\end{split}
$$
The oriented shifted signed sums are nonnegative linear forms with
coefficient 1 on \(t\). Ground at \(a\), normalize the other four
direction coordinates by their amplitudes, and multiply by the
common denominator and by \(bcde\), as in the majority proof.
In this case the further triangular congruence is unnecessary.
The degree-19 polynomial matrix has 41,835 nonzero coefficient
matrices, all positive semidefinite by exact integer checks.
Thus the shifted inequality holds throughout \(a\le d+e\).
[Additional Python checks](check_five_additional.py) · [Node check for the second region](check_five_smallest.js)

The amplitude condition \(a\le d+e\) is equivalent to
\(a_i\le a_j+a_k\) for all three distinct indices \(i,j,k\).
It is convex in the power coordinates, since it states
$$
x_i\le(x_j^{1/p}+x_k^{1/p})^p
$$
and the right side is concave. Its second derivative at positive
\(x_j,x_k\) along a line, with \(z_i=y_i/x_i\), is
\(-\frac{p-1}{p}a_j a_k(a_j+a_k)^{p-2}(z_j-z_k)^2\), and continuity
gives concavity on the closed quadrant. Hence the inequalities
define an intersection of convex hypographs. Applying Jensen
proves (1) and its reversal when the largest pointwise magnitude
is at most the sum of the smallest two. In particular a pointwise
largest-to-smallest ratio of at most 2 suffices.

## Largest magnitude dominating the next two

Suppose \(a\ge b+c\). If \(a\ge b+c+d+e\), the shifted inequality
follows from the dominant-star argument in the four-sign note,
which works in every length. Consider the rest of the region.
Write \(A=a+b\), \(B=a-b>0\), and let \(R\) be the three-sign
residual from \(c,d,e\). Define
$$
K_t(s)=\mathbb E_R\frac{s+R}{|s+R|+t}.
$$
Split the first pair of signs according to agreement and disagreement.
The merged direction variables in the two cases are
\((a z_a+b z_b)/A\) and \((a z_a-b z_b)/B\), respectively. In the
formula \(Q_a(g_t;z)=\mathbb E[(B_{\rm dir}^2-SC)/(|S|+t)]\),
the signed linear term \(B_{\rm dir}\) is represented exactly after
merging. For the quadratic direction term \(C\), the differences
before and after merging use the identities
$$
a z_a^2\pm b z_b^2-
  \frac{(a z_a\pm b z_b)^2}{a\pm b}
=\frac{\pm ab(z_a-z_b)^2}{a\pm b}.
$$
Consequently the original shifted form is the mean of its two
merged four-sign shifted forms plus
$$
\frac{ab}{2}(z_a-z_b)^2
\left(\frac{K_t(B)}{B}-\frac{K_t(A)}{A}\right).
$$
The four-sign forms are positive semidefinite. Here the bracket
has an exact polynomial certificate.

Use \(m=e,\ u=a-b,\ v=b-c,\ w=c-d,\ z=d-e\). If \(a+e\ge b+c+d\),
put \(r=(u-w-2z-m)/2\), \(s=m-r\). These are nonnegative in the
nondominant region, so \(m=r+s,\ u=3r+s+w+2z\) with \(v,w,z\) free.
If \(a+e\le b+c+d\), take
\(\rho=u-(m+w+z)\), \(s=(m+w+2z-u)/2\), both nonnegative.
Now \(z=\rho+2s\) and \(u=m+w+2\rho+2s\), with \(m,v,w\) free.

In each chart let \(D\) be the product of the sixteen shifted
denominators for the eight residual sign patterns of both \(A\)
and \(B\). The sign orientations are fixed in each chart, which
the checkers verify by coefficient signs. Multiplying the bracket
by \(8ABD\) gives a homogeneous degree-17 polynomial. In the
first chart it has 23,070 positive coefficients and in the
second 23,798, with all other coefficients zero. Thus the
bracket is nonnegative. Continuity covers the closed region
including any zero amplitudes or degeneracy of \(B\).
[Four-sign theorem](../RademacherHannerFour/README.md) · [Additional Python checks](check_five_additional.py) · [Node pair-merge checker](check_five_pair_merge.js)

For a function consequence choose one fixed index \(i\) and
nonnegative quotas \(r_j\) for \(j\ne i\) such that \(r_j+r_k\le1\)
for distinct \(j,k\ne i\). The pointwise bounds
\(|f_j|\le r_j|f_i|\) ensure \(a\ge b+c\) and give a linear
cone in the power coordinates. Thus the Hanner comparison holds
on this cone. If a quota is zero the zero input can be dropped
and the four-sign theorem applies.

In each of the five-sign regions, an identically zero signed sum
on a segment has both \(S=0\) and \(B_{\rm dir}=0\) for its
direction in (2). Its contribution to the shifted form and the
second derivative vanishes. The remaining atoms obey the integral
argument between their isolated zeros, including for segments on
coefficient-region boundaries.
