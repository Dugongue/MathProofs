# Rademacher Hanner inequality for four functions

> **Status of the Rademacher Hanner results in this repository.** Four functions, all \(p\): complete, in [RademacherHannerFour](../RademacherHannerFour/README.md). Every finite length: \(p\ge2.587\), in [RademacherHannerMomentBounds](../RademacherHannerMomentBounds/README.md). Five signs: \(p\ge49/20\); six signs: \(p\ge5/2\), in [PriorityProofsSecondRound](../PriorityProofsSecondRound/HannerFiveSix.md). This folder holds the complete four-function case.

Let $f_1,\ldots,f_4$ be real, complex, or Hilbert-valued $L^p$ functions on
a measure space, and let $\varepsilon_1,\ldots,\varepsilon_4$ be independent
uniform signs. Then
$$
\mathbb E\Big\|\sum_{i=1}^4\varepsilon_i f_i\Big\|_p^p
\ \ge\ \mathbb E\Big|\sum_{i=1}^4\varepsilon_i\|f_i\|_p\Big|^p
\qquad (1\le p\le 2),
$$
and the inequality reverses for $p\ge 2$. At $p=2$ there is always equality.
For $1<p<\infty$ and $p\ne 2$, equality holds exactly when the nonzero
functions, after division by their $L^p$ norms, agree almost everywhere up
to measurable pointwise signs.

The two exponent intervals $1<p<2$ and $2<p<3$ are the four-function cases of
the Rademacher comparison formulated by Jenkins and Tkocz. The proof below
uses exact integer polynomial certificates in three regions of the
four-amplitude space. The two accompanying programs verify those certificates
by independent expansions. The full theorem has an analytic proof with these exact computational
certificates. The companion Lean file verifies two algebraic lemmas.
[Jenkins and Tkocz, *Complex Hanner's inequality for many functions*, equation (2) and Lemmas 2–3](https://arxiv.org/pdf/2207.09122)

## A shifted reciprocal bound

Write $a=(a_1,\ldots,a_4)\in[0,\infty)^4$, $S=\sum_i\varepsilon_i a_i$,
and, for a real vector $z$ and a function $g$, put
$$
Q_a(g;z)=\sum_{i<j}a_i a_j(z_i-z_j)^2
             \mathbb E[\varepsilon_i\varepsilon_j g(|S|)].
$$
The form is linear in $g$, and $Q_a(1;z)=0$. We will prove
$$
Q_a(g_t;z)\ge 0\qquad
\left(t>0,\quad g_t(s)=-\frac{1}{s+t}\right).                 \tag{1}
$$

Suppose first that $a_1\ge\sum_{i>1}a_i$. The variables
$\eta_i=\varepsilon_1\varepsilon_i$, $i>1$, are independent uniform signs,
and $|S|=a_1+\sum_{i>1}a_i\eta_i$. Set
$b_i=\mathbb E[\eta_i g_t(|S|)]$. Conditioning on the signs other than $\eta_i$
expresses $b_i$ as the mean of a nonnegative symmetric difference, since
$g_t$ is increasing. Inserting a factor $\eta_j$ into this conditional
expectation gives
$$
b_i\ge 0,\qquad
\big|\mathbb E[\eta_i\eta_j g_t(|S|)]\big|\le\min(b_i,b_j)
\quad(i,j>1,\ i\ne j).
$$
Put $v_i=z_i-z_1$ and $I_s=\{i>1\mid b_i>s\}$. For every $s\ge0$,
the weighted variance identity gives
$$
\sum_{i<j\ \in I_s} a_i a_j(v_i-v_j)^2
=\Big(\sum_{i\in I_s}a_i\Big)\sum_{i\in I_s}a_i v_i^2
 -\Big(\sum_{i\in I_s}a_i v_i\Big)^2.
$$
Integrating in $s$ bounds the sum of the magnitudes of all negative edge
contributions by $(\sum_{i>1}a_i)\sum_{i>1}a_i b_i v_i^2$. The star of edges
incident to 1 contributes $a_1\sum_{i>1}a_i b_i v_i^2$. This proves (1) in the
dominant region, and the same proof works for any finite number of signs
there.

Now order the amplitudes as $a\ge b\ge c\ge d\ge0$, and suppose $a<b+c+d$.
Represent each opposite pair of sign patterns by the one with first sign
positive. In lexicographic order with $+$ before $-$, the eight signed sums
are
$$
a+b+c+d,\quad a+b+c-d,\quad a+b-c+d,\quad a+b-c-d,\quad
a-b+c+d,\quad a-b+c-d,\quad a-b-c+d,\quad a-b-c-d.
$$
The first six are nonnegative and the last is negative. Write $G=a-b-c+d$.
The region $G\le0$ has nonnegative parameters
$r=a-b$, $f=-G$, $u=b-c$, $d$, with
$$
(a,b,c,d)=(2r+f+d+u,\ r+f+d+u,\ r+f+d,\ d).                 \tag{2}
$$
For $G\ge0$ put $g=G/2$, $h=(b+c+d-a)/2$, $v=c-d$, and $u=b-c$. Then
$$
(a,b,c,d)=(3g+h+2v+u,\ g+h+v+u,\ g+h+v,\ g+h).
$$
Within this region split into $g\le h$ and $h\le g$. With new nonnegative
parameters $m,n$, substitute $(g,h)=(m,m+n)$ and $(g,h)=(m+n,n)$,
respectively. This gives linear forms in the nonnegative parameters on
each region.

Let $\sigma^k$ denote the eight representative signs, let
$D_k=t+|\sigma^k\cdot a|$, and let $D=\prod_k D_k$. Each $D_k$ is strictly
positive when $t>0$. Define the polynomial edge weights
$$
W_{ij}=-a_i a_j\sum_k\sigma_i^k\sigma_j^k\prod_{\ell\ne k}D_\ell .
\tag{3}
$$
The symmetric Laplacian $M$ has $M_{ij}=-W_{ij}$ for $i\ne j$ and diagonal
$M_{ii}=\sum_{j\ne i}W_{ij}$. Its quadratic form is $8D Q_a(g_t;z)$.
Its row sums vanish, so it suffices to use the principal submatrix $N$
obtained by deleting row and column 1. Indeed one may subtract $z_1$ from
all the entries of $z$ before evaluating the quadratic form.

For each of the three parameterizations, the leading minors of $N$, of
orders 1, 2 and 3, have nonnegative integer coefficients. The table gives
the numbers of strictly positive coefficients in the symmetric expansion
used by the Python checker. All other coefficients vanish.

| Region | Order 1 | Order 2 | Order 3 |
| --- | ---: | ---: | ---: |
| $G\le0$ | 668 | 6,495 | 21,111 |
| $G\ge0$, $g\le h$ | 668 | 6,558 | 26,509 |
| $G\ge0$, $h\le g$ | 678 | 6,599 | 26,731 |

Each leading minor is therefore positive when all the parameters are
positive. Sylvester's criterion gives positive definiteness of $N$ on that
interior. At any nonnegative parameters, approach by positive parameters
and use continuity to obtain positive semidefiniteness. Equations (2) and
(3), including the substitutions and the sign changes for the last one
or two sums, specify all operations verified by the certificate.
The independent JavaScript checker divides out row amplitude factors
and expands the last minor by the weighted matrix-tree theorem.
This completes (1). To replay the certificates, run

~~~sh
python check_certificate.py
node check_matrix_tree.js
~~~

[Symmetric polynomial checker](check_certificate.py) · [Matrix-tree checker](check_matrix_tree.js)

## Curvature of the sign moment

For $p\ge1$ and $x_i\ge0$, put
$$
F_p(x)=\mathbb E\Big|\sum_i\varepsilon_i x_i^{1/p}\Big|^p.
$$
It is 1-homogeneous. At a positive point put $a_i=x_i^{1/p}$ and, for a line
direction $y$, put $z_i=y_i/x_i$. Where all $S$ are nonzero and $p>1$,
differentiation twice along the line gives
$$
\frac{d^2}{d\lambda^2}F_p(x+\lambda y)\Big|_{\lambda=0}
=-\frac{p-1}{p}\,Q_a(s\mapsto s^{p-2};z).                       \tag{4}
$$
Indeed, the first two derivatives of $a_i$ are $a_i z_i/p$ and
$-(p-1)a_i z_i^2/p^2$. In the derivative of $|S|^p$, the resulting quadratic
expression before averaging is $-(p-1)|S|^{p-2}/p$ times
$$
S\sum_i\varepsilon_i a_i z_i^2-\Big(\sum_i\varepsilon_i a_i z_i\Big)^2
=\sum_{i<j}\varepsilon_i\varepsilon_j a_i a_j(z_i-z_j)^2.
\tag{5}
$$

For $-1<q<0$, substitution $t=su$ gives, for $s>0$,
$$
-s^q=C_q^{-1}\int_0^\infty t^q g_t(s)\,dt,
\qquad C_q=\int_0^\infty \frac{u^q}{1+u}\,du>0.
$$
For $0<q<1$ the convergent formula is
$$
s^q=C_q^{-1}\int_0^\infty t^{q-1}\frac{s}{s+t}\,dt,
\qquad C_q=\int_0^\infty \frac{u^{q-1}}{1+u}\,du>0.
$$
The latter formula also holds at $s=0$. Since $s/(s+t)=1+t g_t(s)$
and $Q_a(1;z)=0$, in either range $Q_a(\operatorname{sgn}(q)s^q;z)$ equals
$C_q^{-1}\int_0^\infty t^q Q_a(g_t;z)\,dt$ where the powers are defined.
Taking $q=p-2$ proves the curvature sign in (4) throughout both ranges.

For $q\ge 1$ each edge expectation in $Q_a(s\mapsto s^q;z)$ is nonnegative.
Conditioning on the other signs gives a mixed symmetric difference of
$s\mapsto |s|^q$, which is convex on the real line. The first symmetric
difference of a convex function is nondecreasing in its center, so
differencing again with a positive step gives the claimed sign. At $p=2$,
independence gives $F_2(x)=\sum_i x_i$.

We record strict curvature on nonradial directions, which also yields
equality information. The form $Q_a(s\mapsto s;z)$ is strictly positive
if the $z_i$ on the positive support of $a$ are nonconstant. Choose a
largest amplitude $a_i$ and any other positive amplitude $a_j$. Among the
remaining at most two positive amplitudes choose opposite signs if there
are two. Their signed sum $R$ then satisfies $|R|\le a_i<a_i+a_j$. The
conditional edge expectation for $s\mapsto s$ is
$$
\frac{\max(|R|,a_i+a_j)-\max(|R|,|a_i-a_j|)}{2}>0
$$
for this choice, and is always nonnegative. Thus there is a strictly
positive star on the support. For $q>1$, strict convexity of $|s|^q$
gives strictly positive edges for all positive amplitudes. For the
fractional-power ranges,
$t^2Q_a(g_t;z)\to Q_a(s\mapsto s;z)$ as $t\to\infty$, since
$t^2(g_t(s)+1/t)\to s$. Consequently the integral of the nonnegative
forms in (1) is strictly positive on each nonradial direction.

To justify the curvature across signed-sum zeros, restrict to a line
segment in the orthant. The amplitudes are positive on their common
support throughout its open part, and each signed sum there is analytic
in the segment parameter. A sum that vanishes identically contributes
zero to the moment and has both $S=0$ and
$\sum_i\varepsilon_i a_i z_i=pS'=0$. Its expression (5) vanishes. It can
therefore be omitted in (4) and retained with zero contribution in
(1), the integral, and the limiting strictness argument. The other sums
have finitely many zeros on each compact interior subsegment. Away from
those zeros the second derivative has the required sign, strictly so
for distinct endpoints on the simplex $\sum_i x_i=1$ and $p\ne2$.
The first derivative is continuous for $p>1$, so the same monotonicity
holds across the finite sets of zeros. Continuity extends convexity or
concavity to the closed segment. At $p=1$, continuity from $p>1$ gives
convexity on the closed orthant.

## The inequality and equality

For real-valued inputs put $T=\sum_i\|f_i\|_p^p$. The case $T=0$ is
immediate. Use the probability measure with density
$\sum_i|f_i|^p/T$ relative to the original measure. Under this probability
take $X_i=|f_i|^p/\sum_j|f_j|^p$, assigning an arbitrary simplex value
where the density vanishes. Sign invariance and homogeneity express the
left side of the theorem as $T\mathbb E F_p(X)$, and the right side as
$T F_p(\mathbb E X)$. Jensen gives the inequality. Strict curvature on the
simplex gives equality for $p>1$, $p\ne2$ exactly when $X$ is almost surely
constant, which is the stated scalar equality condition.

For Hilbert-valued inputs apply the scalar theorem to the Gaussian
pairings of the functions on the product with an independent Gaussian
probability space. The inputs are supported on a common sigma-finite set
by integrability. For a fixed vector $u$ the Gaussian pairing has
$p$-th absolute moment $c_p\|u\|^p$, so the common factor cancels from
the comparison. For a separable real Hilbert space the pairing is defined
by independent standard Gaussian coordinates in an orthonormal basis.
The pairings of the finite-dimensional projections converge in $L^p$
on the product by the same moment identity applied to projection
differences. For each spatial point their limiting joint law is the
Gaussian law with the original vectors' Gram matrix as covariance, as
follows by convergence of the finite-dimensional Gram matrices. This
law also describes the product-space limit by Fubini and a subsequence.
Strongly measurable functions take values almost everywhere in a common
separable subspace, and complex Hilbert spaces use the underlying real
space.

In the equality case the scalar theorem says the absolute Gaussian
pairings for $f_i/\|f_i\|_p$ agree almost surely. At almost every spatial
point, for any two such normalized vectors $u,v$, the product of the
pairings with $u-v$ and $u+v$ is thus zero almost surely. If both vectors
were nonzero each pairing would be a nondegenerate Gaussian and the
product would be nonzero almost surely. Hence $u=\pm v$ at almost every
point. Pointwise sign changes preserve the law of the signed sum, which
gives the converse.

## Consequences for longer sums

The comparison also holds for any finite number of real-valued functions
with at most four common magnitude profiles. More precisely, partition
the indices into at most four blocks and write $|f_i|=c_i v_j$ almost
everywhere for $i$ in block $j$, with fixed $c_i\ge0$ and nonnegative
$v_j\in L^p$. Remove the pointwise signs in the sign expectation and
group each block into the independent symmetric coefficient
$Z_j=\sum_{i\in j}c_i\varepsilon_i$. Conditional on the magnitudes
$|Z_j|$, apply the four-function theorem to the profiles
$|Z_j|v_j$ and average. This yields the original right side since
$\|f_i\|_p=c_i\|v_j\|_p$. The same argument works for Hilbert-valued
functions of the form $f_i=s_i c_i v_j$ with measurable pointwise signs
$s_i$ and Hilbert-valued profiles $v_j$.

For any finite collection of independent symmetric real variables
$Y_i$ with finite $p$-th moments, the function
$G_p(x)=\mathbb E|\sum_i x_i^{1/p}Y_i|^p$ is jointly convex on
each three-coordinate slice for $1\le p\le2$, and jointly concave there
for $p\ge2$. Fix the remaining coordinates and group their contribution
as one independent symmetric variable. Condition on its magnitude and
the magnitudes of the three selected variables. This represents the
slice as an average of $F_p$ composed with nonnegative diagonal scalings
and one constant fourth coordinate, which preserves the asserted
curvature.

## Planar comparison and the arbitrary length problem

For each fixed length $n$ and $1<p<\infty$, the corresponding real
$L^p$ Hanner comparison is equivalent to the deterministic comparison
$$
\mathbb E\Big\|\sum_i\varepsilon_i u_i\Big\|_2^p
\ \ge\ \mathbb E\Big|\sum_i\varepsilon_i\|u_i\|_2\Big|^p
\qquad(u_i\in\mathbb R^2)
$$
for $p<2$, with both comparisons reversed for $p>2$. The implication
to the planar comparison follows by Gaussian projection. For the other
direction, fix positive amplitudes with no vanishing signed sum and
let $u_i=(a_i,\sqrt{\delta}\,a_i z_i)$ with $\delta\ge0$. At $\delta=0$
the two planar expressions are equal, and their right derivative
difference is
$$
\frac{p}{2}\mathbb E\left[|S|^{p-2}
\left(
\Big(\sum_i\varepsilon_i a_i z_i\Big)^2
-S\sum_i\varepsilon_i a_i z_i^2
\right)\right].
$$
This is a positive multiple of the directional second derivative of
the $n$-sign moment in the $p$-th power coordinates, by the same
differentiation as in (4). The sign of the planar comparison implies
the required sign of the right derivative. This gives curvature on
generic positive segments, which extends across their isolated zeros
by continuous differentiability and then to all segments by
approximation. Jensen yields the function inequality. Thus even the
sign of this first variation of the planar comparison at collinear
vectors suffices. The four-function theorem also gives the four-vector
Hilbert space comparison. The unrestricted joint curvature for longer
sums remains open in this work.
[Iosif Pinelis, dimension-reduction question for Rademacher sums](https://mathoverflow.net/questions/212246/dimension-reduction-for-low-order-moments-of-rademacher-weighted-sums-of-vectors)

## Lean audit

Lean 4.33.0 checked the sign-atom algebra in (5) and the three-by-three
principal-minor argument by completing squares. The two theorem
dependencies are propext, Classical.choice and Quot.sound. The
polynomial positivity and the analytic assembly are verified as
described above. The full four-sign theorem awaits Lean formalization.
[Lean algebra](Algebra.lean)
