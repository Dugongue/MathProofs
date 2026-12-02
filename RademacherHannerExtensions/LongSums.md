# Sufficient conditions for longer Rademacher sums

The results below concern the Hanner comparison (1) and its reversal for
real functions, with no restriction on the number of signs. Throughout,
\(Q_a\), \(g_t\), and \(F_p\) have the definitions in the main note.
[Hanner comparison and notation](README.md#the-signed-laplacian)

## Partitions that vary with the sample point

Suppose \(|f_i|/\|f_i\|_p\) for the nonzero functions takes at most four
different values at almost every point. The groups of equal ratios can
vary with the point. Use the probability and simplex random vector
\(X\) of the main note, and set \(y=\mathbb E X\) on the active support.
Each \(y_i>0\). For a realization \(x\), group the indices by equal
ratios \(r_i=x_i/y_i\). These ratios are the \(p\)-th powers of the
normalized magnitudes, multiplied by a common scalar.

Along the segment \(y+s(x-y)\), the sign sum has the distribution of
\(\sum_j (1+s(r_j-1))^{1/p} Z_j\), where \(Z_j\) is the sign sum of the
coefficients \(y_i^{1/p}\) in the corresponding group. The \(Z_j\) are
independent and symmetric. Conditional on their magnitudes, the moment
is a sign moment on at most four affine power coordinates
\((1+s(r_j-1))|Z_j|^p\). The four-sign theorem supplies curvature
along the segment. For \(p>1\), \(F_p\) is differentiable at \(y\),
including when some signed sums vanish there. Taking the supporting
line at \(s=0\) gives
$$
F_p(x)\ge F_p(y)+DF_p(y)[x-y]\quad(1<p<2)
$$
and the reverse for \(p>2\). Integration cancels the derivative term.
Only the pointwise curvature statement is used, so there is no
measurability condition on the grouping. The abstract integration
step is verified for differentiable functions on real Banach spaces
in Lean 4.33.0, using the standard axioms propext, Classical.choice,
and Quot.sound.
[Four-sign theorem](../RademacherHannerFour/README.md) · [Lean integration theorem](Tangent.lean)

For \(1<p<\infty\), \(p\ne2\), equality requires the normalized
magnitudes to agree almost everywhere. Indeed, if some ratios differ,
on the positive probability event that all block sums have positive
magnitudes, the segment in the four power coordinates is nonradial
and the curvature is strict. Such an event exists because within
each block all the signs can agree. The strict supporting inequality
at those points gives the equality condition after integration.
Conversely, if the normalized magnitudes agree, homogeneity gives equality.

For example, on \(n\ge5\) equal atoms let \(f_i\) be the indicator of
the complement of atom \(i\). At each point there are only two
normalized values. The functions have \(n\) distinct magnitude
profiles since each omits a different atom.

## The zero shift endpoint

Call a positive amplitude vector \(A\) regular if
\(\sigma=\min_\varepsilon|\sum_i\varepsilon_i A_i|>0\).
For every length and every regular \(A\), the form \(Q_A(g_0;z)\)
with \(g_0(s)=-1/s\) is strictly positive unless \(z\) is constant.

Write \(S=\sum_i\varepsilon_i A_i\), \(b_i=A_i z_i\),
\(B=\sum_i\varepsilon_i b_i\), and \(c_i=\mathbb E[\varepsilon_i\operatorname{sgn}S]\).
The unconditional convex function \(F_1\) has supporting functional
\(c\) at \(A\), with intercept zero by homogeneity. Hence
$$
h(u)=\mathbb E|S u+B|-\sum_i c_i |A_i u+b_i|\ge0.
$$
Take \(L\) larger than all \(|B/S|\) and \(|z_i|\).
Integrate on \([-L,L]\) using
\(\int_{-L}^L|u-r|\,du=L^2+r^2\) for \(|r|\le L\).
The \(L^2\) terms cancel by \(\mathbb E|S|=\sum_i c_i A_i\).
The result is \(Q_A(g_0;z)\) by (2) of the main note.

If the integral vanishes then \(h\) vanishes on the interval.
Write \(f(\varepsilon)=\operatorname{sgn}S\) and
\(\sigma_i(u)=\operatorname{sgn}(u+z_i)\) away from the finitely many knots.
Termwise equality in the supporting inequality, after a change of
sign variables, forces
$$
\operatorname{sgn}(Su+B)=f(\varepsilon\odot\sigma(u))
$$
away from the knots of either side. Group the indices by equal
\(z_i\) and restrict to sign vectors constant on each group.
The resulting \(f\) is an odd Boolean function on the group sign cube.
During the sweep from \(-L\) to \(L\), every group flips once. Each
raw line \(Su+B\) changes sign exactly once. The path of group signs
therefore crosses the Boolean boundary once for every starting
pattern. Averaging over the uniform starting pattern gives total
influence 1, since the pattern before each flip is uniform.

By Parseval the squared Fourier coefficients on the nonconstant
levels sum to 1, and the same sum weighted by the Fourier degree
is the total influence. Hence all the mass is on level 1.
A linear function taking only the values \(\pm1\) on a sign cube
is a signed coordinate, as follows by squaring and comparing the
mixed coefficients. Thus every raw group line has its zero at
one fixed knot \(-z_j\). With \(A_G\) the total amplitude of each
group, this means \(\sum_G\eta_G A_G(z_G-z_j)=0\) for all group
sign assignments. Orthogonality of sign coordinates forces every
\(z_G=z_j\), proving strictness.

As a consequence, given any regular positive \(A\), there are
\(\rho>0\) and \(\eta>0\) so the Hanner comparison holds for
\(1<p<1+\eta\) on a neighborhood of the ray through \(A\).
Indeed \(Q_A(g_0;z)\) has a positive gap on the unit sphere
orthogonal to constants. The form for \(g(s)=-s^{p-2}\) is
jointly continuous in \(a,p\) near \(A,1\). Therefore it remains
positive in a common open amplitude neighborhood for such \(p\).
For example, use the cone \((A_i-\rho/n)|f_1|/A_1\le |f_i|\le
(A_i+\rho/n)|f_1|/A_1\) for each \(i\ne1\), with \(\rho\) small.
Rescaling the first amplitude to \(A_1\) puts this cone in the
neighborhood, and its power coordinates obey linear constraints.

## Comparable magnitudes at every length

Subtract a constant from \(g_t\) and rescale by a positive factor to
obtain the equivalent kernel
$$
k_t(s)=(1+t)^2(g_t(s)-g_t(1))
      =\frac{s-1}{1+(s-1)/(1+t)},\qquad
k_t'(s)=\frac{(1+t)^2}{(s+t)^2}.
\tag{1}
$$
At positive \(s\) this extends continuously to \(t=0,\infty\).
For \(n\ge2\), let \(V=|\sum_i\varepsilon_i|\), \(d=n\bmod2\),
\(r=\mathbb P(V=n)\), \(u=\mathbb P(V=d)\), and set
$$
Z=n+1,\qquad
\lambda_*=\frac{ru(n-d)(n^2-d^2)}{n^2(n-1)}.
$$
For odd \(n\), put \(L=4\) and
\(\rho=\min(1/2,\lambda_* /(4nZ^2L))\).
For even \(n\), put
\(\gamma=un/(n-1)\), \(\delta=\gamma/32\),
\(L=(1+\delta)^2/\delta^2\), and
\(\rho=\min(1/2,\delta,\lambda_* /(4nZ^2L))\).
One sufficient condition for every finite \(p\ge1\) is
$$
|f_i|\le (1+\rho/n)|f_j|\quad\text{almost everywhere for all }i,j .
$$
Indeed, normalizing by the minimum amplitude makes
\(\|a-\boldsymbol{1}\|_1\le\rho\), and scaling \(a\) is absorbed by
rescaling \(t\).

At \(\boldsymbol{1}\), exchangeability gives each unweighted edge as
\(\operatorname{Cov}(k_t(V),V^2)/(n(n-1))\).
For unit \(z\perp\boldsymbol{1}\), \(Q_{\boldsymbol{1}}(k_t;z)\)
is therefore the covariance divided by \(n-1\).
Keep the two atoms \(n,d\) in the two-copy formula for covariance
and use \(k'_t(s)\ge1/n^2\) on \([0,n]\) to get the lower bound
\(\lambda_*\). All other terms in the formula are nonnegative.

If \(n\) is odd, the perturbed magnitudes stay at least \(1/2\), so
\(k_t'\le L=4\) along the comparison intervals. If \(n\) is even
and \(t\ge\delta\), then \(k_t'\le L\) on \([0,Z]\).
In both cases \(|k_t|\le ZL\) there on the relevant intervals since
\(k_t(1)=0\). Each weighted edge changes by at most \(2Z^2L\rho\).
The identity \(\sum_{i<j}(z_i-z_j)^2=n\) for unit mean-zero \(z\)
gives \(Q_a(k_t;z)\ge\lambda_*/2\).

For even \(n\) and \(0<t<\delta\), use the representation
\(Q_a(g_t;z)=\mathbb E[(B^2-SC)/(|S|+t)]\).
On the balanced sign event \(V=0\), \(|S|\le\rho\).
The restricted \(L^2\) norm of \(B\) is at least
\(\sqrt{\gamma}-\rho\sqrt u\ge\sqrt{\gamma}/2\), by the conditional
correlation \(\mathbb E[\varepsilon_i\varepsilon_j\mid V=0]=-1/(n-1)\)
for \(i\ne j\) and the \(L^2\) triangle inequality.
The other term is bounded by \(|C|\le1+\rho\). Hence
\(Q_a(g_t;z)\ge\gamma/(4(t+\rho))-(1+\rho)>0\).
These bounds prove shifted positivity, and the comparison follows
on the linear cone in the power coordinates.

## Regular cores with arbitrarily many small terms

Fix a regular positive reference core \(A=(A_1,\ldots,A_m)\),
\(m\ge2\), with at most four distinct values. Then there is a
common shifted gap
$$
\lambda=\min_{\substack{0\le t\le\infty\\z\perp\boldsymbol1,\ \|z\|_2=1}}
  Q_A(k_t;z)>0 .
\tag{2}
$$
For finite \(t>0\), partition equal-amplitude indices into blocks.
The form is invariant under permutations within the blocks.
Its block-constant subspace and each individual within-block
mean-zero space have zero cross terms by permutation averaging.
On the latter spaces the restriction is a scalar multiple of the
squared norm, since the diagonal and off-diagonal entries are
constant within a block. To check it, take a direction with
entries \(+1,-1\) at two positions and zero elsewhere, and condition
on the magnitude of the residual sum, which has direction zero.
This is a three-sign shifted form. On block-constant directions
the group sums combine both \(B\) and \(C\) exactly, and conditioning
on the group magnitudes uses the at-most-four-sign shifted result.

The four-sign certificate gives strict positivity on each positive
support modulo constants for \(t>0\). In the nondominant regions its
grounded leading minors have nonnegative coefficients in their
amplitude parameters and \(t\). At fixed positive active amplitudes,
the leading shifted form as \(t\to\infty\), after scaling by
\(t^2\), is \(Q_a(s\mapsto s;z)\). This has a strictly positive
star at a largest amplitude, by the conditional absolute-value
difference used for the unrestricted exponent bound. Thus each
required leading minor has some positive coefficient in \(t\).
For smaller supports use just the corresponding leading minors
of the padded matrix with inactive amplitudes zero. In the
dominant region the weighted-variance proof gives strictness at
strict dominance, and the boundary follows from the nondominant
certificates or the two-sign formula. For block-constant
directions, the event that all block sums have positive magnitudes
has positive probability. Thus strictness transfers to every
nonconstant direction. At \(t=0\) it follows from the endpoint
argument above, and at \(t=\infty\) from the same positive star.
Continuity on the compactified shift interval proves (2).
[Four-sign certificate](../RademacherHannerFour/README.md) · [Star gap](Exponents.md#a-gap-at-exponent-three)

Scale the first amplitude to \(A_1\). Let core displacement be
\(\|a_{\rm core}-A\|_1\le\rho\) and total nonnegative tail amplitude
be at most \(\tau\). Write
$$
\sigma=\min_\varepsilon|\varepsilon\cdot A|,\quad
Z=\max(1,\textstyle\sum_i A_i+\sigma/2),\quad
d=\min(1,\sigma/2),\quad L=d^{-2},\quad H=2d^{-3}.
$$
For \(\rho+\tau\le\sigma/2\), the signs of the core sums stay
unchanged by the tail. Along the relevant intervals of signed
magnitudes, \(k_t'\in[1/Z^2,L]\) and
\(|k_t''|\le H\) for all \(t>0\), from (1).
Ground the direction so its core part \(u\) has mean zero, and
write \(v_j\) for its tail coordinates and
\(B_*^2=\sum_{\rm tail}a_j^2 v_j^2\).

The core-core form is at least
\((\lambda-2mZ^2L(\rho+\tau))\|u\|^2\).
For a core-tail weighted edge \(e_{ij}\), the symmetric difference
in the \(j\)-th sign gives \(|e_{ij}|\le L a_i a_j^2\).
After summing over the core, its degree at tail vertex \(j\) satisfies
$$
\sum_{i\ {\rm core}} e_{ij}
 \ \ge\ a_j^2\big((\sigma-\rho)/Z^2-ZH\tau\big).
$$
To see this, replace the symmetric difference quotient by the
derivative at the core sum \(S_C\), with error at most \(H\tau\).
The resulting summed factor is
\(\mathbb E[|S_C|k_t'(|S_C|)]\ge(\sigma-\rho)/Z^2\).
The error uses \(\sum_{\rm core} a_i\le Z\).
The mixed symmetric difference for a tail-tail edge gives
\(|e_{jk}|\le H a_j^2 a_k^2\), so by weighted variance their
negative contribution is at most \(H\tau^2 B_*^2\).

Choose \(\rho\le\sigma/4\) and \(\tau\le\sigma/(4Z^3H)\).
The degree lower bound is then \(c a_j^2\) with \(c=\sigma/(2Z^2)\).
Expanding the cross terms gives the core-tail lower bound
$$
c B_*^2-LZ\tau^2\|u\|^2-2LZ\tau\|u\|B_*
\ \ge\ \tfrac c2 B_*^2-(LZ+2L^2Z^2/c)\tau^2\|u\|^2.
$$
Choose positive \(\rho,\tau\) further so that
\(2mZ^2L(\rho+\tau)\le\lambda/2\),
\(H\tau^2\le c/4\), and
\((LZ+2L^2Z^2/c)\tau^2\le\lambda/4\).
Then the full form is at least
\(\lambda\|u\|^2/4+c B_*^2/4\). The choices depend only on \(A\).

For the function theorem take
\((A_i-\rho/m)|f_1|/A_1\le |f_i|\le(A_i+\rho/m)|f_1|/A_1\)
for other core coordinates, with \(\rho\) also small enough that the
lower ratios are positive. For the tail take
\(|f_j|\le r_j |f_1|/A_1\) with fixed nonnegative quotas
\(\sum_j r_j\le\tau\).
These conditions are linear in the power coordinates. Jensen
then proves the comparison. If a quota is zero, omit that all-zero
coordinate. The bound is uniform in \(p\) and independent of the
number of tail coordinates.
