# Sharp fixed-fourth-moment bounds for spherical sums

Let \(U_1,\ldots,U_N\) be independent uniform vectors on the unit sphere in \(\mathbb R^d\), with \(d=1\) interpreted as independent Rademacher signs. Write \(S_x=\sum_i\sqrt{x_i}\,U_i\), where \(x_i\ge 0\), \(\sum_i x_i=1\), and \(\sum_i x_i^2=q\). This prescribes both \(\mathbb E\|S_x\|^2=1\) and \(\mathbb E\|S_x\|^4=1+2(1-q)/d\). For \(d=2\) the sum is precisely a complex random-phase sum.

**Theorem.** Fix integers \(d,N\ge 1\) and \(q\in[1/N,1]\). The maximum and minimum of \(\mathbb E\|S_x\|^{2m}\), simultaneously for all integers \(m\ge 3\), are attained at the following squared coefficient vectors. Both extremizers are unique up to permutation for each indicated moment.

- The maximum has one large entry and \(N-1\) equal smaller entries.
- The minimum has \(r=\lceil 1/q\rceil\) nonzero entries, with \(r-1\) equal large entries and one smaller entry. All remaining entries vanish.

More explicitly, for \(1/N\le q<1\), set
\[
 x^+ = \left(
 \frac{1+\sqrt{(N-1)(Nq-1)}}{N},
 \underbrace{\frac{1-\sqrt{(Nq-1)/(N-1)}}{N},\ldots,
             \frac{1-\sqrt{(Nq-1)/(N-1)}}{N}}_{N-1}
 \right)
\]
and
\[
 x^- = \left(
 \underbrace{\frac{1+\sqrt{(rq-1)/(r-1)}}{r},\ldots,
             \frac{1+\sqrt{(rq-1)/(r-1)}}{r}}_{r-1},
 \frac{1-\sqrt{(r-1)(rq-1)}}{r},0,\ldots,0
 \right).
\]
When \(q=1\) both are coordinate vectors. The same extremizers, with the same equality cases, work for every polynomial of the squared norm of the form \(a_0+a_1s+a_2s^2+\sum_{m\ge 3}a_ms^m\) with all \(a_m\ge 0\) for \(m\ge 3\) and some \(a_m>0\). The conclusion extends to entire real power series with those coefficient conditions. It thus gives, for example, sharp bounds for \(\mathbb E e^{t\|S_x\|^2}\) for \(t>0\). It also gives both sharp bounds for the projected Laplace transform \(\mathbb E e^{t\langle S_x,e\rangle}\) for every unit vector \(e\) and \(t\ne 0\).

If the number of coefficients is unrestricted, the minimum remains \(x^-\), with the same equality cases after ignoring zero padding. The supremum is the corresponding functional of
\[
 Y_q=q^{1/4}U+\sqrt{1-\sqrt q}\,G_d,
 \qquad G_d\sim \mathcal N(0,I_d/d),\quad U\ \text{independent of }G_d,
\]
for every even radial moment of order at least six and for every projected Laplace transform as above. For \(0<q<1\) none of these suprema is attained by a finite vector.

The August 2026 paper *Fourth-Moment Geometry of Rademacher Sums* establishes the upper extremal principle for real signs, with a wider class of tests on the line. The result here includes its integer even upper moment cases and establishes the exact lower extremizers, both finite-dimensional extremizers for all spherical dimensions, and a common argument by factorizing the projected Laplace series. [arXiv:2608.17802, Theorem 1.2 and Proposition 4.1](https://arxiv.org/abs/2608.17802).

## Product formula and monotonicity on triples

For a uniform unit sphere vector \(U\) and a unit vector \(e\), set \(\alpha=d/2\). Its first-coordinate moments are
\[
 \mathbb E\langle U,e\rangle^{2m}=\frac{(1/2)_m}{(\alpha)_m}.
\]
For \(d>1\) this follows by integrating a beta \((1/2,(d-1)/2)\) distribution for the squared coordinate. That beta distribution follows from dividing the square of the first standard Gaussian coordinate by the sum of all \(d\) Gaussian squares. For \(d=1\) both sides equal one. Here \((b)_m=b(b+1)\cdots(b+m-1)\) and \((b)_0=1\).

Use the entire function
\[
 f_d(z)=\sum_{m\ge 0}\frac{z^m}{4^m m!(\alpha)_m}.
\]
The displayed moments and \((1/2)_m=(2m)!/(4^m m!)\) give \(\mathbb E e^{t\langle U,e\rangle}=f_d(t^2)\). If \(j_{\nu,\ell}\) is the \(\ell\)-th positive zero of \(J_\nu\), the Bessel product at order \(\nu=\alpha-1\ge-1/2\) gives
\[
 f_d(z)=\prod_{\ell\ge 1}\bigl(1+c_\ell z\bigr),\qquad c_\ell=j_{\alpha-1,\ell}^{-2}>0,\qquad \sum_\ell c_\ell<\infty .
\]
Indeed, \(f_d(-w^2)=\Gamma(\alpha)(w/2)^{1-\alpha}J_{\alpha-1}(w)\) by the defining series after cancellation of the leading power. Applying the product for \(J_{\alpha-1}\) and substituting \(z=-w^2\) proves the identity for the entire series. [NIST DLMF 10.21.15](https://dlmf.nist.gov/10.21.E15).

Independence gives the generating function
\[
 F_x(z)=\prod_{i=1}^N f_d(x_i z),
 \qquad [z^m]F_x(z)=\frac{\mathbb E\langle S_x,e\rangle^{2m}}{(2m)!}
                   =\frac{\mathbb E\|S_x\|^{2m}}{4^m m!(\alpha)_m}.
\]
For the last equality, average the axis \(e\) over the sphere and exchange the two expectations. Rotational invariance makes the first expectation independent of \(e\), and for fixed \(S_x\) the average is its norm to power \(2m\) times the first-coordinate moment of the sphere. The coefficients in degrees one and two give the stated second and fourth radial moments. In degree two, for example, they yield \(q+(\alpha+1)(1-q)/\alpha=1+2(1-q)/d\).

Consider a change affecting three squared coefficients \(u,v,w\) with the same sum and sum of squares before and after. Put \(s_1=u+v+w,\ s_2=uv+uw+vw\), and \(s_3=uvw\). The block for each \(\ell\) is
\[
 (1+c_\ell uz)(1+c_\ell vz)(1+c_\ell wz)
   =1+c_\ell s_1 z+c_\ell^2s_2 z^2+c_\ell^3s_3 z^3 .
\]
Only the cubic coefficient changes. Hence increasing \(s_3\) increases every coefficient of \(F_x\) of degree at least three strictly. To verify strictness for degree \(m\), hold the \(\ell=1\) block aside. Its increase in degree three can be multiplied with degree-one terms from \(m-3\) other distinct blocks. These terms are positive since \(s_1>0\) whenever \(s_3\) changes, and there are infinitely many blocks. In finite products containing those blocks the displayed contribution gives a fixed positive lower bound on the difference. Coefficients converge to those of the whole product by normal convergence on compact complex disks, a consequence of \(\sum_\ell c_\ell<\infty\). All other coordinates contribute nonnegative coefficients and constant coefficient one. This proves the strict comparison for every \(m\ge 3\).

## Geometry of three coordinates

For a triple of nonnegative numbers with fixed sum \(s>0\) and square sum \(h\), the feasible real triples lie on a circle centered at \((s/3,s/3,s/3)\) in the fixed-sum plane, with the intersection restricted to the nonnegative octant. At a nonconstant positive triple an extremum of the product is stationary on the circle. Lagrange multipliers then give
\[
 vw=\lambda+2\mu u,\qquad uw=\lambda+2\mu v,\qquad uv=\lambda+2\mu w.
\]
If all entries are distinct, subtraction forces \(u=v=w=-2\mu\), a contradiction. There is no stationary point with all three positive and distinct.

For \(a=s/3\) and \(t=\sqrt{(h-s^2/3)/6}>0\), the two stationary shapes are permutations of \((a+2t,a-t,a-t)\) and \((a+t,a+t,a-2t)\). At an all-positive first shape, the product is a strict local maximum along the circle, and at an all-positive second shape it is a strict local minimum. To see the local assertions directly, parametrize the circle by
\[
 x_j=a+2t\cos(\phi+2\pi j/3),\qquad j=0,1,2.
\]
The product is \(a^3-3at^2+2t^3\cos(3\phi)\). Near a positive triple the nonnegativity constraints do not cut the circle, and the sign of the cosine decides the strict local comparison. This also handles a repeated pair when the other stationary shape falls outside the octant.

Finally, a triple \((u,v,0)\) with \(u,v>0\) has product zero and \(h<s^2\). The first stationary shape has all coordinates positive, since the inequality \(h<s^2\) is \(t<a\). Thus this zero coordinate can be made positive along with the other two while strictly increasing the product and preserving both prescribed sums.

## Recovering both extrema

For each moment the feasible set is compact and the objective continuous. If \(q<1\), every feasible vector has at least two positive coordinates. For a maximum, a zero coordinate could be combined with two positive ones to increase the objective. Thus all \(N\) entries are positive. Any triple with three distinct entries permits a strict increase. If there are two distinct values, the larger one can occur only once: two large entries and one smaller entry make the strict triple minimum and admit a local increase. Solving the constraints for this shape gives \(x^+\), including the constant shape at \(q=1/N\).

For a minimum, within the positive support there can again be at most two distinct values. The smaller value can occur only once if both occur, since one large and two smaller positive entries make the strict triple maximum. This argument applies verbatim for support at least three; for support two the shape is automatic. If the support has size \(s\ge 2\), write the repeated value as \(a\) and the last value as \(b\), with \(0<b\le a\). Then \(1/s\le q<1/(s-1)\). The lower inequality is Cauchy–Schwarz. For the upper one, \(a=(1-b)/(s-1)\) and \(b\le 1/s\), so
\[
 q-\frac{1}{s-1}
 = \frac{b(sb-2)}{s-1}<0.
\]
Hence \(s=\lceil1/q\rceil\). Substitution in the two constraints gives \(x^-\). This proves uniqueness at the two ends, including when all occupied entries coincide. The small dimensions with fewer than three coordinates are already determined up to permutation by the two constraints. If \(q=1\), all mixed products \(x_i x_j\) with \(i\ne j\) vanish, leaving one occupied coordinate.

The coefficients in degrees zero through two of \(F_x\) are fixed throughout the feasible set. Summing the inequalities for the higher coefficients gives the conclusions for the stated tests and projected Laplace transforms. For an entire test the series converges absolutely on the bounded squared-norm range at each fixed \(N\). The strictness of a single higher coefficient yields the equality cases.

## Unbounded number of coefficients

For fixed \(0<q<1\) let \(N\to\infty\) through feasible dimensions. At the maximum the large squared coefficient tends to \(\sqrt q\); each smaller one goes to zero, and their total tends to \(1-\sqrt q\). Locally near zero, \(f_d(z)=1+z/(2d)+O(z^2)\). Writing the smaller squared coefficient as \(\beta_N\), its common factors satisfy
\[
 f_d(\beta_N z)^{N-1}\ \longrightarrow\
 \exp\!\left(\frac{1-\sqrt q}{2d}z\right)
\]
uniformly on compact disks. This follows by applying the analytic logarithm near one, as \((N-1)\beta_N^2\to0\). Including the large factor gives the projected Laplace series of \(Y_q\). Uniform convergence on disks also gives coefficient convergence, hence convergence of the sharp even radial moments by the spherical averaging identity. Appending zeros to an optimizer in dimension \(N\) and reoptimizing in \(N+1\) strictly improves every objective at issue. Thus the limits are suprema, with no finite attainment. The minimum is stable under zero padding as soon as \(N\ge r\). For \(q=1\) the conclusion follows directly from the coordinate vector.
