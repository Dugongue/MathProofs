# An area formula for the largest small even polygon

Let \(A_n\) be the largest area of a convex planar \(n\)-gon of diameter one. For \(n=6\), Graham's answer is approximately \(0.674981\). Its exact value is the maximum, for \(0<x<1/2\), of \((1/2-x)\sqrt{1-x^2}+x(1+\sqrt{1-(x+1/2)^2})\). [Graham (1975), pp. 168–169](https://mathweb.ucsd.edu/~ronspubs/75_02_hexagon.pdf)

For even \(n\ge8\), Dawid Trela gives an exact implicit solution. The input from his August 2026 preprint is that every global maximizer yields a critical point of his explicitly strictly concave function \(\Phi\), and that the critical data reconstruct the polygon up to isometry. The diameter graph used in the argument is the odd cycle with one pendant edge from Foster and Szabó's theorem. The independent November 2026 result of Ayala Hoffmann and López Gutiérrez proves strict local optimality at specified configurations through order 64. [Trela, v2, §§2–7](https://arxiv.org/html/2608.15666v2) · [Foster and Szabó (2007)](https://doi.org/10.1016/j.jcta.2007.02.006) · [Ayala Hoffmann and López Gutiérrez](https://arxiv.org/abs/2611.29185)

Here is a direct formula for the optimal **value** and a quantitative consequence. Both deductions use Trela's preprint as a mathematical input. The arguments below are informal.

## The value as a convex minimum

Put \(N=n-1\), and use cyclic indices modulo \(N\). The variables are \(X=(C,u_0,\ldots,u_{N-1})\). Require \(u_i>0\), \(0<2(u_i+C)<1\), and the strict triangle inequalities for each triple \((\sqrt{u_i},\sqrt{u_{i+1}},1)\). Write \(D_N\) for this domain. For the \(i\)-th triangle let \(\Delta_i\) denote its area and \(\alpha_i,\beta_i\) its angles at the two ends of the unit side, in the order of the radial lengths. Set \(x_i=\arccos(2(u_i+C))\), \(m_0=2\), and \(m_i=1\) elsewhere. In this notation Trela's action is
\[
 \Phi(X)=\sum_i(4\Delta_i-2u_i\alpha_i-2u_{i+1}\beta_i)
       +\sum_i m_i(x_i\cos x_i-\sin x_i)-2\pi C .
\]

**Value identity.** For every even \(n\ge8\),
\[
 A_n=\min_{X\in D_N}-\tfrac12\Phi(X).
\]
The minimum is attained uniquely. In particular, every trial point in this explicit convex domain certifies an upper bound on the area of *every* admissible polygon.

To prove it, take a global maximizing polygon and its critical point \(X_*\) from Trela's reduction. The radial equations give \(\beta_{i-1}+\alpha_i=m_i x_i\), and the \(C\) equation gives \(\sum_i m_i x_i=\pi\). Substitute \(\cos x_i=2(u_i+C)\) into the action. All the terms linear in \(u_i\) cancel, as do the terms in \(C\). Thus
\[
 \Phi(X_*)=4\sum_i\Delta_i-\sum_i m_i\sin x_i .
\]

For an independent geometric evaluation, let \(v_i\) be the diameter-cycle vertices relative to Trela's center, \(d_i=v_{i+1}-v_i\), and \(\gamma_i=m_i x_i\). Orient the cycle as in the preprint, so that \(v_i\times v_{i+1}=2\Delta_i\); here \(\times\) is the oriented planar determinant. The unit edges satisfy \(d_{i-1}\times d_i=\sin\gamma_i\). Expanding these determinants and summing cyclically gives
\[
 \sum_i v_i\times v_{i-2}
 =\sum_i\sin\gamma_i-2\sum_i v_i\times v_{i+1}.
\]
The left side is twice the area of the skeleton by its boundary order. Inserting the pendant vertex at the midpoint of its unit arc adds \(\sin x_0-\tfrac12\sin(2x_0)\). Hence twice the area of the full polygon equals \(\sum_i m_i\sin x_i-4\sum_i\Delta_i=-\Phi(X_*)\). Strict concavity on \(D_N\) gives the asserted minimum. This argument uses existence of an actual maximizing polygon to identify \(X_*\). Arbitrary trial points require only the displayed domain inequalities. [Geometric and variational inputs, equations (7), (8), (28)–(33) and Theorem 6.1](https://arxiv.org/html/2608.15666v2)

## A strict improvement from varying one radius

Write \(a=\pi/n,\ b=\pi/(2N)\), and let
\[
 B_n=\tfrac12(n\sin a-N\tan b).
\]
This is the Foster–Szabó upper bound. Choose the trial point \(u_i=u=(4\cos^2 b)^{-1}\) and \(C=\tfrac12\cos a-u\). Then \(x_i=a\), the equal base angles are \(b\), and \(4\Delta_i=\tan b\). Since \(na=2Nb=\pi\), direct substitution gives \(-\Phi/2=B_n\).

Keep \(C\) and all but the marked coordinate fixed, and increase \(u_0\) by \(s\). For \(0\le s<(1-\cos a)/2\) this stays in the domain. Indeed the sum of the adjacent radii increases from a value above one, and their difference is at most \(\sqrt{s}<1\). The derivative of \(\Phi\) along the line is
\[
 4\bigl(x(s)-\alpha(s)\bigr),\qquad
 x(s)=\arccos(\cos a+2s),\qquad
 \alpha(s)=\arccos\frac{1+s}{2\sqrt{u+s}} .
\]
This follows from the two neighboring triangle derivatives and the doubled marked term. At zero the derivative is \(4(a-b)>0\). At the upper endpoint its limit is negative because \(x\) tends to zero while the triangle stays nondegenerate. Strict concavity gives a unique zero \(s_n\) in between. Equivalently \(s_n\) is the unique root there of \(2\sqrt{u+s}\,(\cos a+2s)=1+s\). We therefore have the explicit finite-order bound
\[
 A_n\ \le\ B_n-2\int_0^{s_n}\bigl(x(s)-\alpha(s)\bigr)\,ds\ <\ B_n .
\]

A simple trial displacement gives a uniform asymptotic consequence:
\[
 \liminf_{\substack{n\to\infty\\n\ {\rm even}}}
 \frac{n^3}{\pi^3}(B_n-A_n)
 \ \ge\ \frac{5-3\sqrt2}{12}.
\]
Indeed choose \(s=a^2/8\), which is inside the trial interval for all sufficiently large even \(n\). Uniformly for \(t\in[0,1/8]\), the cosine formulas give
\[
 x(a^2t)/a\longrightarrow\sqrt{1-4t},\qquad
 \alpha(a^2t)/a\longrightarrow\sqrt{1/4+2t}.
\]
For the second limit use \(b/a\to1/2\) and \(2\sqrt{u+a^2t}=1+b^2/2+2a^2t+o(a^2)\) uniformly on this compact interval. The limiting squared angles stay positive, which justifies taking square roots uniformly. The resulting gain, divided by \(a^3\), is twice the integral of the difference of these two square roots from \(0\) to \(1/8\). Its value is the displayed constant.

This last estimate is one-sided. Trela's separate November revision gives sharper asymptotic conclusions under its stated geometric hypothesis. The estimate here uses the finite-order reduction in the August preprint and elementary one-variable variations. Priority for the deductions in this note has not been established. [Trela, companion preprint, Theorem 1.4 and Hypothesis 2.1](https://arxiv.org/html/2608.16691v2)
