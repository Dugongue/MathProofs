# Hanner inequalities near integer amplitude arrays

Fix a positive integer vector \(a=(a_i)_{i=1}^n\) with at least
$$
2+\sum_{i:a_i>1}4(a_i+2)^2
$$
unit coordinates. Put \(T=\sum_i a_i\) and let \(L\) be the number
of unit coordinates. Define a radius \(\rho\) as follows.

- If \(T\) is odd, take \(\rho=1/(8T^3)\).
- If \(T\) is even, put \(\lambda_0=2^{-L}\min(1,4/L)\),
  \(\delta=\lambda_0/8\), \(D=(1+1/\delta)^2\), and take
  \(\rho=\min(1/2,\delta,1/(2DT^3))\).

Choose a unit coordinate \(i_0\). For real \(L^p\) functions at every
finite \(p\ge1\), suppose
$$
(a_i-\rho/n)|f_{i_0}|
\ \le\ |f_i|\ \le\
(a_i+\rho/n)|f_{i_0}|
\quad\text{almost everywhere for every }i.
\tag{1}
$$
Then
$$
\mathbb E\left\|\sum_i\varepsilon_i f_i\right\|_p^p
\ \ge\
\mathbb E\left|\sum_i\varepsilon_i\|f_i\|_p\right|^p
\qquad(1\le p\le2),
$$
and the reverse inequality holds for \(2\le p<\infty\).
Here the \(\varepsilon_i\) are independent uniform signs.

For instance one can include one coordinate of each size \(2,\ldots,K\),
together with \(2+\sum_{k=2}^K4(k+2)^2\) units. This gives integer rays
with arbitrary ratio \(K\), an increasing number of distinct values,
and length \(O(K^3)\). Formula (1) allows nonproportional perturbations
of the magnitudes near each such ray.

## Unimodality after deleting two coordinates

For a nonunit integer \(k\) and \(r\ge4(k+2)^2\), the coefficients of
\((1+x)^r(1+x^k)\) are symmetric and unimodal. To see this, write
\(u_j=\binom rj\), extended by zero outside its support, and
\(d_j=u_{j+1}-u_j\). The increment in the coefficient at index \(j\) is
\(d_j+d_{j-k}\). It suffices by symmetry to check
\(0\le j\le(r+k-1)/2\). Both terms are nonnegative if
\(j\le(r-1)/2\). Otherwise \(d_j=-d_{r-1-j}\) and
\(j-k\le r-1-j\). In the interval between those two indices,
the central binomial differences are nonincreasing. In fact
$$
\frac{u_{\ell+1}+u_{\ell-1}-2u_\ell}{u_\ell}
=\frac{(r-2\ell)^2-r-2}{(\ell+1)(r-\ell+1)} .
$$
All the intervening indices have \(|r-2\ell|\le2k+1\) and lie
inside the support. The bound on \(r\) gives the indicated
monotonicity and hence \(d_{j-k}-d_{r-1-j}\ge0\).

A symmetric unimodal distribution on a lattice can be written
as a mixture of uniform distributions on centered lattice
intervals, by taking differences of its successive masses.
Convolution of two such interval uniforms is symmetric and
unimodal, since the unnormalized probabilities count
representations as sums of two interval points. More explicitly,
if the interval lengths are \(m,n\), the count at the \(j\)-th
point of the sum interval, with \(j=0,\ldots,m+n-2\), is
\(\min(m,n,j+1,m+n-1-j)\). Thus convolution preserves symmetric
unimodality on the resulting lattice.

Delete any two coordinates of the anchor \(a\). There are still
enough units to allocate \(4(k+2)^2\) unit coordinates to each
remaining nonunit coordinate of size \(k\). The block consisting
of \(k\) and its units has a symmetric unimodal signed-sum
distribution on a parity lattice, by the coefficient result
just proved. The leftover units are a binomial distribution
on a parity lattice. Their independent sum has a symmetric
unimodal distribution on its parity lattice.

## Shifted edge margins at the anchor

For a pair \(i,j\), let \(R\) be the residual signed sum and set
\(A=a_i+a_j\) and \(B=|a_i-a_j|\). Then \(A\ge B\) and \(A-B\) is even.
For \(s\ge0\) of their common parity, increasing \(s\) by 2 decreases
each centered interval probability of \(|R+s|\). Indeed for a
nonnegative threshold \(h\) of the parity of \(R+s\) the window
\([-h-s,h-s]\) shifts left by one lattice step in the argument
\(R\). The change in probability is
$$
\mathbb P(R=-h-s-2)-\mathbb P(R=h-s)\le0,
$$
where the inequality is from symmetry and unimodality. Thresholds
between adjacent support values use the lower support value.
It follows that \(|R+A|\) stochastically dominates \(|R+B|\).
Their second moments differ by \(A^2-B^2=4a_i a_j\).

For \(t>0\), put \(g_t(s)=-1/(s+t)\) and
\(k_t(s)=(1+t)^2(g_t(s)-g_t(1))\).
Conditioning on the two signs gives
$$
\mathbb E[\varepsilon_i\varepsilon_j k_t(|S|)]
=\tfrac12\big[\mathbb E k_t(|R+A|)-\mathbb E k_t(|R+B|)\big],
\qquad S=\sum_i a_i\varepsilon_i .
$$
On \(0\le s\le T\) we have \(k_t'(s)=(1+t)^2/(s+t)^2\ge1/T^2\).
Therefore \(k_t(s)-s^2/(2T^3)\) is nondecreasing on that interval.
The stochastic ordering gives the uniform edge margin
$$
\mathbb E[\varepsilon_i\varepsilon_j k_t(|S|)]
\ge \frac{a_i a_j}{T^3}\ge\frac1{T^3}.
\tag{2}
$$

## Perturbing the amplitude array

Take a positive \(a'\) with \(\|a'-a\|_1\le\rho\), and
write \(S'=\sum_i a'_i\varepsilon_i\).
For odd \(T\), each anchor signed sum has magnitude at least 1,
so every interval joining \(|S|\) to \(|S'|\) stays above \(1/2\).
There \(k_t'\le4\) for all \(t>0\). The perturbation of any
unweighted edge in (2) is at most \(4\rho\le1/(2T^3)\). Thus all
edges remain positive.

For even \(T\), when \(t\ge\delta\) the same argument uses
\(k_t'\le(1+1/\delta)^2=D\) on all \(s\ge0\). Again the
edge change is at most \(1/(2T^3)\).
For smaller \(t\) use the rank contribution from the anchor
zero-sum slice. We claim
$$
\mathbb E\left[(\varepsilon\cdot b)^2\mathbf1_{\{S=0\}}\right]
\ge\lambda_0\|b\|_2^2
\qquad(b\perp a).
\tag{3}
$$
Let \(H=\sum_{i:a_i>1}a_i\). Then \(L\ge H+2\) and \(L\equiv H\pmod2\).
Given the heavy signs \(\sigma\), let their signed sum be \(s\).
The unit signs can sum to \(-s\), since \(|s|\le L-2\) and the
parity matches. This event has conditional probability at least
\(2^{-L}\). Write \(\beta=L^{-1}\sum_{i:a_i=1}b_i\) and
\(u_i=b_i-\beta\) on unit coordinates. On the unit slice the
sum \(\sum_{i:a_i=1}\varepsilon_i u_i\) has conditional mean
zero and variance
$$
\frac{L^2-s^2}{L(L-1)}\sum_{i:a_i=1}u_i^2\ \ge\ \frac4L\sum_{i:a_i=1}u_i^2.
$$
The variance formula follows from the off-diagonal correlation
\((s^2-L)/(L(L-1))\) and \(\sum_i u_i=0\). The remaining part
of \(\varepsilon\cdot b\) on that slice is
\(\sum_{i:a_i>1}\sigma_i(b_i-\beta a_i)\).
Averaging the squared conditional mean and variance over heavy
signs proves a lower bound of
\(\lambda_0\|b-\beta a\|_2^2\). Since \(b\perp a\), this proves (3).

The directional form can be written
$$
Q_{a'}(g_t;z)
=\mathbb E\frac{(\varepsilon\cdot b)^2-S' C}{|S'|+t},
\qquad
b_i=a'_i z_i,\qquad C=\sum_i\varepsilon_i b_i^2/a'_i .
\tag{4}
$$
Translating all \(z_i\) by a common scalar does not change the form.
Choose the translation that makes \(b\perp a\), which is possible
since \(a'\cdot a>0\). The anchor event \(S=0\) has \(|S'|\le\rho\),
so the positive term in (4) is at least
\(\lambda_0\|b\|^2/(t+\rho)\) by (3).
Also \(a'_i\ge1/2\), so the magnitude of the other term is at most
\(2\|b\|^2\). When \(0<t<\delta\) we have \(t+\rho\le2\delta=\lambda_0/4\).
Consequently (4) is nonnegative in this remaining range as well.

## Transfer to the function inequality

Write \(x_i=(a'_i)^p\) and \(F_p(x)=\mathbb E|\sum_i(a'_i)\varepsilon_i|^p\).
At a regular positive array the directional Hessian of \(F_p\)
equals \(-(p-1)Q_{a'}(s^{p-2};z)/p\), with \(z_i\) equal to the
direction coordinate divided by \(x_i\).
For \(1<p<2\) use the integral expression of \(-s^{p-2}\) as a
positive mixture of \(g_t\). For \(2<p<3\) the same argument uses
\(s/(s+t)=1+t g_t(s)\) and the fact that constant kernels make
zero contribution to the form. The integral identities follow
by the change of variable \(t=su\). Thus positivity for every
\(t>0\) gives convexity and concavity in the corresponding
exponent intervals. The usual mixed differences of \(|s|^{p-2}\)
cover \(p\ge3\), and the endpoints \(p=1,2\) follow directly
from the triangle inequality and independence.

Normalize any nonzero vector satisfying (1) by its unit coordinate
\(a'_{i_0}\). The normalized vector is within distance \(\rho\)
in \(\ell_1\) from the anchor. Scaling amplitudes only rescales
the shift \(t\) and the form by positive factors. The quota
conditions (1) are homogeneous linear inequalities in the
power coordinates, so their domain is a convex cone.
Within that cone, the Hessian sign extends across isolated
zeros of signed sums by continuity of the first derivative.
Along a segment where a signed sum vanishes identically,
its directional derivative also vanishes and its summand
contributes zero curvature. The zero vector is handled by
continuity. Finally apply Jensen to \(F_p\) on this cone,
after weighting the original measure by the sum of the
pointwise \(p\)-th powers and normalizing. Homogeneity of
\(F_p\) removes that normalization.
