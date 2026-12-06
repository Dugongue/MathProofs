# Sharp projected polar volume for isotropic horizontal slices

Goel's December 5 expansion gives a projected polar benchmark of \(34.17\) in the first open dimension of the spherical-cap covering problem. A condition on individual horizontal slices yields an exact volume maximum for any fixed vertical variance and any number of contacts. The same argument tolerates arbitrary exceptional slices of up to one third of the height mass and still passes the benchmark. [Goel, §8](https://hexagonmath.org/2612.00531v1) · [Focused spherical-cap paper](https://hexagonmath.org/2612.00530v1)

## Setup and theorem

Let \(m\ge1\), and let \(\mu\) be a probability measure on the unit sphere in \(\mathbb R^m\times\mathbb R\), with support \(C\). Write its points as \((z,t)\) and suppose \(\mathbb E_\mu t=0\) and \(v=\mathbb E_\mu t^2<1\). Set \(\eta=1-v\) and let \(K\) be the horizontal projection of the polar
\[
C^\circ=\{(x,s): z\cdot x+ts\le1\text{ for every }(z,t)\in C\}.
\]
The normalized projected volume is \(V_m=\eta^{m/2}\operatorname{Vol}_m(K)\). A height \(t\in[-1,1]\) qualifies if the horizontal fibre \(\{z:(z,t)\in C\}\) supports a probability law of mean zero and covariance \((1-t^2)I_m/m\). At a pole the horizontal fibre is a point and qualifies whenever it is present. Only the support is used for this test. The probabilities in the qualifying law may differ from the conditional probabilities of \(\mu\) at that height.

Let \(V_m^\triangle=m^{m/2}(m+1)^{(m+1)/2}/m!\), the volume of the polar of a regular simplex with unit vertices and center zero.

**Theorem.** If a measurable set of qualifying heights has full height mass, then
\[
V_m\le V_m^\triangle(1+v)^{m/2}.
\]
The bound is attained for every \(0\le v<1\). More generally, suppose a measurable set of qualifying heights has height mass at least \(1-\delta\), has a height of each sign, and \(0\le\delta<1-v\). Let \(q_\delta(v)\) be the unique root in \([0,1)\) of
\[
q-\frac{\delta}{4}(1+q)^2=v.
\]
Then
\[
V_m\le V_m^\triangle\left[(1-v)\frac{1+q_\delta(v)}{1-q_\delta(v)}\right]^{m/2}.
\]
A qualifying equatorial slice by itself gives \(V_m\le V_m^\triangle(1-v)^{m/2}\).

In Goel's dimension \(m=3\), \(V_3^\triangle=8\sqrt3\). For \(0\le v\le1/4\), the full-mass bound gives the exact maximum at fixed \(v\), with maximum over these variances \(5\sqrt{15}\). When \(\delta\le1/3\), the exceptional-slice result gives
\[
V_3\le8\sqrt3\left[\frac34\frac{6-\sqrt{21}}{\sqrt{21}-4}\right]^{3/2}<34.17.
\]
The qualifying heights may be spread across the whole interval. For example, a full-mass law with isotropic horizontal slice at height zero and equal pole masses totaling \(v\) has standardized signed-height product \(1/v\), which can be arbitrarily large. The bound also permits general cross-covariances and imperfect pooled horizontal isotropy in the measure \(\mu\). In the spherical application one specializes to Goel's prescribed covariance.

A horizontal slice qualifies if it contains the orbit of one point under any finite irreducible orthogonal group with no fixed vectors. The uniform orbit law has invariant mean and symmetric covariance. The mean is zero, and the covariance is scalar since its eigenspaces are invariant. Its trace is the squared radius of the slice. In particular, the full signed-permutation orbit of one horizontal point suffices, even if the rest of the slice and its given measure have no symmetry.

## Polar volume for one slice

Let \(A\) be a compact set of unit vectors in \(\mathbb R^m\) admitting a probability law with mean zero and covariance \(I_m/m\). Then \(0\) lies in the interior of its convex hull. In fact, a nonzero linear functional which is nonpositive on the support must vanish almost surely by the zero mean, contradicting the covariance. Write \(A^\circ=\{x:u\cdot x\le1\ \forall u\in A\}\).

There is a finite law \((p_i,u_i)\) in \(A\) with the same moments by applying Carathéodory's theorem to the compact image under \(u\mapsto(u,uu^{\mathsf T})\). Its polar contains \(A^\circ\), so it suffices to treat this finite law. The unit vectors \(w_i=(-\sqrt m u_i,1)/\sqrt{m+1}\) and weights \(c_i=(m+1)p_i\) satisfy \(\sum_i c_i w_iw_i^{\mathsf T}=I_{m+1}\). Apply the geometric rank-one Brascamp–Lieb inequality to \(f(r)=e^{-r}\mathbf 1_{[0,\infty)}(r)\) in each direction \(w_i\). Each one-dimensional integral is 1. The product integrand in dimension \(m+1\) is \(e^{-\sqrt{m+1}s}\) on the cone \(s\ge0,\ u_i\cdot x\le s/\sqrt m\) and zero outside. Integrating first in \(x\) gives
\[
1\ge \operatorname{Vol}_m(\{u_i\}^\circ)\,m^{-m/2}\int_0^\infty s^m e^{-\sqrt{m+1}s}\,ds
=\operatorname{Vol}_m(\{u_i\}^\circ)\,\frac{m!}{m^{m/2}(m+1)^{(m+1)/2}}.
\]
This proves the bound \(V_m^\triangle\). For the regular simplex the \(m+1\) lifted vectors are orthonormal, so the Brascamp–Lieb integral is exactly 1. By scaling, the polar of a qualifying horizontal slice of radius \(r>0\) has volume at most \(V_m^\triangle/r^m\). [Ball's geometric Brascamp–Lieb inequality](https://arxiv.org/abs/math/9201205)

## A positive and a negative slice

For two qualifying slices at heights \(a>0\) and \(-b<0\), write \(A,B\) for their horizontal convex hulls. Let \(h_A,h_B\) be their support functions. Every projected polar point \(x\) has some vertical lift \(s\) satisfying \(h_A(x)+as\le1\) and \(h_B(x)-bs\le1\). Thus \(K\) is contained in the polar of the Minkowski average with support function
\[
h=\frac{b h_A+a h_B}{a+b}.
\]

Write \(\kappa_A=\operatorname{Vol}(A^\circ)^{-1/m}\), and similarly for \(B\). For \(\lambda\in[0,1]\), the polar of \(\lambda h_A+(1-\lambda)h_B\) has inverse \(m\)th root of volume at least \(\lambda\kappa_A+(1-\lambda)\kappa_B\). To prove this, divide the support function by \(\kappa=\lambda\kappa_A+(1-\lambda)\kappa_B\) and express it as the convex combination of \(h_A/\kappa_A\) and \(h_B/\kappa_B\) with weights \(\lambda\kappa_A/\kappa\) and \((1-\lambda)\kappa_B/\kappa\). Each normalized support function yields polar volume 1. Convexity of \(t\mapsto t^{-m}\) combined with the polar-coordinate volume formula gives the inequality. If one of the slices is a pole, its support function is zero and the same result follows from scaling.

It follows that \(\operatorname{Vol}(K)\le V_m^\triangle/R^m\) whenever \(R>0\), where
\[
R=\frac{b\sqrt{1-a^2}+a\sqrt{1-b^2}}{a+b}.
\]
Put \(a=\sin\alpha\), \(b=\sin\beta\). The sine addition formula gives \(R=\cos((\alpha+\beta)/2)/\cos((\alpha-\beta)/2)\). Setting \(d=\sqrt{(1-a^2)(1-b^2)}\) yields
\[
R^2=\frac{1+d-ab}{1+d+ab}\ge\frac{1-ab}{1+ab}.
\]
Hence the bound on \(V_m\) from a qualifying pair depends only on the product \(ab\).

## Selecting the slices and attaining the sharp bound

If a qualifying equatorial slice exists, its support inequality is independent of \(s\) and the one-slice volume bound applies directly. Otherwise, let \(a\) be the infimum of the positive qualifying heights in the specified measurable set and \(b\) the infimum of the absolute values of its negative heights. Under the hypotheses for the two-sign case both numbers exist. They can be zero. On the qualifying set, \((t-a)(t+b)\ge0\). On the exceptional set its lower bound is \(-(a+b)^2/4\). Taking expectations and using \(\mathbb E t=0\) gives, with \(q=ab\),
\[
q\le v+\frac{\delta}{4}(a+b)^2\le v+\frac{\delta}{4}(1+q)^2.
\]
The last inequality follows from \((1-a)(1-b)\ge0\). The function \(q-\delta(1+q)^2/4\) is strictly increasing on \([0,1]\) because \(\delta<1-v\le1\). Its values at 0 and 1 bracket \(v\), with strict upper inequality. Thus \(q\le q_\delta(v)<1\). Take actual qualifying pairs with products approaching this \(q\) and apply the preceding pair bound, then take the limit. This proves the exceptional-slice bound. If the qualifying set has full height mass and \(v>0\), nonzero variance and zero height mean guarantee qualifying heights of both signs. If \(v=0\) the measure has only height zero. This proves the full-mass bound in all cases.

For equality when \(v>0\), place mass \(v/(1+v)\) at the north pole and distribute the rest equally over the vertices of a centered regular horizontal simplex of circumradius \(\sqrt{1-v^2}\) at height \(-v\). The height mean is zero and the variance is \(v\). Both slices qualify. The horizontal and mixed means satisfy \(\mathbb E z=\mathbb E[tz]=0\), and the horizontal covariance is \((1-v^2)I_m/[m(1+v)]=(1-v)I_m/m\). These are the covariance requirements in the contact problem. The two support inequalities characterize the projection exactly, since their allowed intervals for \(s\) intersect exactly when the combined inequality holds. The projected polar is the polar of a unit regular simplex scaled by \((1+v)/\sqrt{1-v^2}\). The normalized volume is \(V_m^\triangle(1+v)^{m/2}\). When \(v=0\), use a unit regular simplex in the equator, whose polar projection has volume \(V_m^\triangle\).

For the benchmark, \(q_\delta(v)\) increases with \(\delta\), so it suffices to set \(\delta=1/3\). The derivative of \(q_\delta(v)\) in \(v\) is \((1-\delta(1+q_\delta(v))/2)^{-1}\ge1\), and \(q_\delta(v)\ge v\). Therefore the logarithmic derivative of \((1-v)(1+q_\delta(v))/(1-q_\delta(v))\) is at least \(-1/(1-v)+2/(1-v^2)=1/(1+v)>0\). At \(v=1/4\), the root is \(5-\sqrt{21}\), giving the stated expression. For an exact rational comparison, \(\sqrt{21}>458257/100000\) by squaring, and
\[
192\left(\frac{3\cdot141743}{4\cdot58257}\right)^3<\left(\frac{3417}{100}\right)^2
\]
by integer multiplication. These two inequalities imply \(V_3<34.17\).

Goel's unrestricted-support bounds use signed heights, volume and chord inequalities, and include a stability transfer to an isotropic multi-slice reference. The present bounds use isotropy separately in qualifying fibres and eliminate the vertical variable with a pair of slices selected by the height moments. This gives a sharp family even for continuous height laws and a separate sufficient hypothesis for Goel's projected-volume benchmark. It addresses the projected polar benchmark and leaves the unrestricted spherical-cap covering problem in dimension four open. [Goel, Theorems 8.5–8.8](https://hexagonmath.org/pdf/2612.00531v1#page=32)
