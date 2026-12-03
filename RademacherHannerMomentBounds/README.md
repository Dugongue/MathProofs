# Rademacher Hanner inequalities from sharp Khintchine bounds

> **Status of the Rademacher Hanner results in this repository.** Four functions, all \(p\): complete, in [RademacherHannerFour](../RademacherHannerFour/README.md). Every finite length: \(p\ge2.587\), in [RademacherHannerMomentBounds](../RademacherHannerMomentBounds/README.md). Five signs: \(p\ge49/20\); six signs: \(p\ge5/2\), in [PriorityProofsSecondRound](../PriorityProofsSecondRound/HannerFiveSix.md). This folder holds the current all-length bound.

Let \(\varepsilon_i\) be independent uniform signs. The Rademacher
Hanner comparison for finite lists of \(L^p\) functions asserts
$$
\mathbb E\left\|\sum_i\varepsilon_i f_i\right\|_p^p
\quad\mathrel{\begin{cases}
\ge & 1\le p\le2,\\
\le & 2\le p<\infty
\end{cases}}\quad
\mathbb E\left|\sum_i\varepsilon_i\|f_i\|_p\right|^p .
\tag{1}
$$

- The unrestricted comparison holds at every finite length for
  \(p\ge2587/1000=2.587\), for real, complex, and Hilbert-valued
  functions. The proof uses two independent exact rational
  reconstructions of a polynomial certificate.
  [Proof](MomentRefinement.md)
- For \(1<p<2\), any positive amplitude vector whose cancelling
  sign rows span the tangent directions admits an explicit open
  cone of coefficient ratios where the comparison holds uniformly
  in \(p\). A family constructed from powers of 2 has unbounded
  ratio as the length grows. [Proof](CancellationCones.md)
- Every positive integer core, with sufficiently many unit
  amplitudes allocated to each core term, admits a neighborhood of
  coefficient ratios on which both missing ranges hold. The count
  of unit amplitudes is quadratic in the individual core amplitudes.
  [Proof](IntegerCores.md)

- Binary and ternary ladders of amplitudes admit exact shifted
  inequalities by equal-pair and equal-block merges. Regular references
  and full-rank cancelling references give open ratio cones in both
  ranges. [Proof](EqualPairs.md)
- The five-sign shifted inequality also holds for ordered amplitudes
  \(a\ge b\ge c\ge d\ge e\) with \(a\ge b+c-\frac45(d-e)\).
  [Proof and exact checkers](FiveSigns.md)

The short argument giving the unrestricted bound \(p\ge2+q_*\),
\(q_*\approx0.61569\), uses just sharp Khintchine and weighted Jensen.
The stronger bound \(2.587\) uses the fourth- and sixth-moment deficit.
Lean verifies the short argument's rational threshold comparisons and
two scalar equal-merge lemmas. The unrestricted conjecture remains
open here in \(1<p<2\) and \(2<p<2.587\).
[Short upper range proof](UpperRange.md)
[Jenkins and Tkocz, formulation of the problem](https://arxiv.org/pdf/2207.09122)

## Hessian and Jensen

For \(x_i\ge0\), set \(a_i=x_i^{1/p}\), \(S=\sum_i a_i\varepsilon_i\),
and \(F_p(x)=\mathbb E|S|^p\). With \(z\) a real direction vector,
write
$$
\begin{split}
Q_a(g;z)&=\sum_{i<j}a_i a_j(z_i-z_j)^2
             \mathbb E[\varepsilon_i\varepsilon_j g(|S|)]\\
 &=\mathbb E[g(|S|)(SC-B^2)],\\
B&=\sum_i\varepsilon_i a_i z_i,\qquad
C=\sum_i\varepsilon_i a_i z_i^2 .
\end{split}
\tag{2}
$$
Adding a constant to the coordinates of \(z\), or to \(g\), leaves
the form unchanged. At positive \(x\), in direction \(y\), put
\(z_i=y_i/x_i\). Differentiating the amplitudes gives
\(a_i'=a_i z_i/p\) and \(a_i''=-(p-1)a_i z_i^2/p^2\).
Thus at regular points the second derivative of \(F_p\) is
\(-\frac{p-1}{p}Q_a(s\mapsto s^{p-2};z)\).

The needed sign for \(1<p<3\), \(p\ne2\), also follows from
\(Q_a(g_t;z)\ge0\) for all \(t>0\), with \(g_t(s)=-1/(s+t)\).
For \(q=p-2\in(-1,0)\), substitution \(t=su\) gives a positive
multiple of \(-s^q\) from \(\int_0^\infty t^q g_t(s)\,dt\).
For \(0<q<1\), use \(\int_0^\infty t^{q-1}s/(s+t)\,dt\), which
is a positive multiple of \(s^q\), and subtract the constant via
\(s/(s+t)=1+t g_t(s)\).
For \(p\ge3\), edge signs are nonnegative by taking mixed symmetric
differences of the convex function \(s\mapsto |s|^{p-2}\).
At \(p=2\), the moment is linear in \(x\).
At \(p=1\), it is convex by the triangle inequality.

Along any positive line segment, each signed sum is analytic.
A sum that is identically zero has both \(S=B=0\) in (2) along
that segment and contributes zero to every directional form.
The other sums have finitely many zeros on compact interior
subsegments. For \(p>1\) the first derivative is continuous,
so the desired monotonicity persists across isolated zeros.
Omit zero coordinates on the whole segment, and use continuity
at its endpoints. This gives the convexity or concavity required
on any convex power-coordinate cone in the arguments below.

For Jensen, let \(T=\sum_i\|f_i\|_p^p>0\), use the probability
density \(\sum_i|f_i|^p/T\), and set \(X_i=|f_i|^p/\sum_j|f_j|^p\)
where this is defined. By sign invariance and homogeneity the
two sides of (1) are \(T\mathbb E F_p(X)\) and \(T F_p(\mathbb E X)\).
The cone conditions are preserved by normalization and expectation.
If \(T=0\) both sides vanish.
