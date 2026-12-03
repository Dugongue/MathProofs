# Rademacher Hanner bounds uniform in the number of signs

> **Status of the Rademacher Hanner results in this repository.** Four functions, all \(p\): complete, in [RademacherHannerFour](../RademacherHannerFour/README.md). Every finite length: \(p\ge2.587\), in [RademacherHannerMomentBounds](../RademacherHannerMomentBounds/README.md). Five signs: \(p\ge49/20\); six signs: \(p\ge5/2\), in [PriorityProofsSecondRound](../PriorityProofsSecondRound/HannerFiveSix.md). The exponent interval \(p\ge3-4^{-248}\) below is superseded by \(p\ge2.587\); the amplitude-cone results are not superseded.

Let \(n\) be any finite length and let \(\varepsilon_i\) be independent
uniform signs. The Rademacher Hanner comparison for \(f_i\in L^p\) is
$$
\mathbb E\left\|\sum_i\varepsilon_i f_i\right\|_p^p
\quad\mathrel{\begin{cases}\ge &1\le p\le2,\\
\le &2\le p<\infty\end{cases}}\quad
\mathbb E\left|\sum_i\varepsilon_i\|f_i\|_p\right|^p.
\tag{1}
$$

- **An unrestricted exponent interval.** For every finite \(n\), (1) holds
  for \(p\ge 3-4^{-248}\) with real, complex or Hilbert-valued inputs.
  This is one absolute exponent interval, independent of \(n\).
  [Proof](UniformBand.md)
- **Comparable magnitudes in both missing ranges.** For every fixed
  \(R\ge1\) there exists \(N(R)\) such that (1) holds for real inputs
  of length \(n\ge N(R)\) if \(|f_i|\le R|f_j|\) almost everywhere
  for every \(i,j\). The same \(N(R)\) works for all \(p\ge1\).
  [Proof](ComparableSums.md) An explicit near-equal cone also works at
  every finite length. [Proof](NearEqual.md)
- **Diffuse magnitudes above exponent two.** For every \(0<q_0\le1\)
  there is an explicit \(\alpha(q_0)>0\) such that (1) holds for
  real inputs for every \(p\ge2+q_0\) if
  \(\max_i|f_i|\le\alpha(q_0)(\sum_i|f_i|^2)^{1/2}\) almost everywhere.
  This condition allows zero coordinates and places no lower bound
  on the nonzero magnitudes. [Proof](DiffuseSums.md)

These results leave the full arbitrary-length conjecture open in
\(1<p<2\) and in \(2<p<3-4^{-248}\). The proofs are analytic.
The companion Lean file checks exact integer inequalities for the rational proof margins.
[Jenkins and Tkocz, formulation of the Rademacher conjecture](https://arxiv.org/pdf/2207.09122)

## Hessian and integral transfer

For \(x_i\ge0\), \(a_i=x_i^{1/p}\), and \(S=\sum_i a_i\varepsilon_i\),
write \(F_p(x)=\mathbb E|S|^p\). Put
$$
\begin{split}
Q_a(g;z)
 &=\sum_{i<j}a_i a_j (z_i-z_j)^2
                 \mathbb E[\varepsilon_i\varepsilon_j g(|S|)]\\
 &=\mathbb E[g(|S|)(SC-B^2)],\\
 B&=\sum_i \varepsilon_i a_i z_i,\qquad
 C=\sum_i \varepsilon_i a_i z_i^2.
\end{split}
\tag{2}
$$
The form is invariant under translating all \(z_i\) by a constant
and under adding a constant to \(g\). At positive \(x\) with no
zero signed sums, differentiating \(F_p\) twice along a direction
\(y\) gives \(-\frac{p-1}{p}Q_a(s\mapsto s^{p-2};z)\) for
\(z_i=y_i/x_i\). Indeed \(a_i'=a_i z_i/p\) and
\(a_i''=-(p-1)a_i z_i^2/p^2\).

For \(q=p-2\) in \((-1,1)\setminus\{0\}\), the required sign follows
from \(Q_a(g_t;z)\ge0\) for every \(t>0\), where
\(g_t(s)=-1/(s+t)\). For \(q<0\), substituting \(t=su\) in
\(\int_0^\infty t^q g_t(s)\,dt\) gives a positive multiple of \(-s^q\).
For \(q>0\), the same substitution in
\(\int_0^\infty t^{q-1}s/(s+t)\,dt\) gives a positive multiple of \(s^q\),
and \(s/(s+t)=1+t g_t(s)\) removes the constant from the form.
For \(p\ge3\), each edge expectation for \(g(s)=s^{p-2}\) is nonnegative,
since a mixed symmetric difference of the convex function
\(s\mapsto |s|^{p-2}\) is nonnegative. At \(p=2\), \(F_2(x)=\sum_i x_i\).
At \(p=1\), \(F_1\) is convex by the triangle inequality.
[The signed Hessian and the \(p\ge3\) argument](https://arxiv.org/pdf/2207.09122)

A curvature-sign proof on a convex cone in the \(x\) coordinates
implies the comparison for functions whose pointwise powers lie
in that cone. Along positive line segments each signed sum is
analytic in the line parameter. Its isolated zeros are finite on
compact interior subsegments, and the first derivative of \(F_p\)
is continuous for \(p>1\). The monotonicity of the derivative
passes through those zeros. If a signed sum vanishes identically
on the segment, its derivative also vanishes, so \(S=B=0\) for
that atom in (2) and it contributes zero to each form. Coordinates
zero throughout a segment can be omitted, and continuity treats
the segment endpoints.

For Jensen on any measure space, put \(T=\sum_i\|f_i\|_p^p\). For
\(T>0\) use the probability measure with density
\(\sum_i|f_i|^p/T\) and set \(X_i=|f_i|^p/\sum_j|f_j|^p\) where the
denominator is positive. The two expressions in (1) become
\(T\mathbb E F_p(X)\) and \(T F_p(\mathbb E X)\), by sign invariance
and homogeneity. Since the convex cone is preserved by normalization
and expectation, Jensen gives the result. If \(T=0\) both sides
vanish.
