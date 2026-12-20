# Hanner comparison with any number of unimodal coefficients and six exceptional coordinates

Let $1\le p<\infty$. Let $X_1,\ldots,X_n$ be independent symmetric real random variables with finite $p$-th moments. All but at most six are assumed to have distributions that are mixtures of uniforms on $[-r,r]$, including the point mass at zero for $r=0$. This includes symmetric laws with density decreasing on the positive half-line, possibly with an extra atom at zero.

**Theorem.** For real or complex Hilbert-valued functions $f_i\in L^p(\mu;H)$,

$$
\mathbb E\left\|\sum_i X_i f_i\right\|_p^p
\ \ge\
\mathbb E\left|\sum_i X_i\|f_i\|_p\right|^p
\qquad(1\le p\le2),
$$

and the inequality reverses for $p\ge2$. For $1<p<\infty$, $p\ne2$, discard identically zero variables and zero functions. Equality holds exactly when the remaining functions divided by their respective norms agree up to pointwise real signs almost everywhere.

The six exceptional variables may have arbitrary symmetric discrete or continuous laws. More generally the inequality holds for any mixture of the allowed product distributions, even with varying exceptional sets. In that case equality for the indicated strict range requires the sign condition only for pairs active together with positive probability.

The proof below shows that **any** number of coefficients for which the clipped sign comparison is established can be augmented by arbitrarily many uniform coordinates. We include the finite six-sign proof and its verifiers in the appendix. The unrestricted Rademacher question for larger lists is left open.

## The extension step

First work with independent $U_i$ each a uniform sign or uniform on $[-1,1]$, with at most six signs. Let

$$
S=\sum_i a_i U_i,\qquad B=\sum_i a_i z_i U_i,\qquad
C=\sum_i a_i z_i^2 U_i
$$

for nonnegative amplitudes and arbitrary real directions. Put $F_t(s)=\max(-t,\min(s,t))$, $w_t(s)=F_t(s)/s$ with value one at zero. We prove

$$
\mathbb E[w_t(S)B^2-F_t(S)C]\ge0. \tag{*}
$$

For signs alone this is (1) of the appendix, with the empty case immediate. Induct on the number of uniform coordinates, dropping zero amplitudes. The expression is invariant under adding a common constant to every $z_i$ since $F_t(S)=S w_t(S)$. Make the final uniform coordinate's direction zero. It now contributes an independent uniform $V$ on $[-a,a]$ to $S$ only. Denote the remaining sum by $s$.

Define $G(s)=\mathbb E_V F_t(s+V)$ and $W(s)=\mathbb E_V w_t(s+V)$. The function $G$ is odd, increasing and concave on $[0,\infty)$ in the weak sense. Indeed its derivative is the length of the overlap of $[-a,a]$ with $[-t-s,t-s]$, divided by $2a$. This derivative is even and nonincreasing for positive $s$. Also

$$
W(s)\ge G(s)/s
$$

with the derivative convention at zero. For $s>0$ subtract $sW(s)$ from $G(s)$ and pair $V=v$ with $V=-v$. The sign is nonpositive since $|s+v|\ge|s-v|$ for $v>0$ and $w_t$ decreases with absolute value. Evenness and continuity cover the other arguments.

More explicitly the overlap formula gives

$$
G(s)=\frac1{2a}\int_{|a-t|}^{a+t} F_u(s)\,du
$$

by differentiating on the positive half-line and using oddness. Thus conditioning on all other coordinates, replacing $W(s)$ by $G(s)/s$ only decreases the expression in $(*)$. The remaining expectation is a nonnegative integral of the induction inequalities. This proves the extension.

## From clipping to moments

For bounded normalized inputs as above put $Q(g)=\mathbb E[(SC-B^2)g(|S|)]$. Independence gives $Q(1)=0$. With at least one active uniform summand, $S$ has bounded density by conditioning, so all powers below are integrable. For $-1<q<0$ integrate $w_t(s)$ against $t^{q-1}dt$ on the positive half-line. For $0<q<1$ use $1-w_t(s)$ instead. By scaling each integral is a finite positive constant times $|s|^q$ away from zero. Hence $Q(s\mapsto s^q)$ has the sign of $q$, allowing zero.

If $z$ varies on the active indices, these inequalities are strict. For $t$ just below $\sum_i a_i$, the event $|S|>t$ has positive probability and every active $U_i$ is close to the same endpoint, either one or minus one. There
$$
SC-B^2=\sum_{i<j} a_i a_j U_i U_j(z_i-z_j)^2>0.
$$
Thus $Q(1-w_t)>0$ on a whole interval. For $q\ge1$ condition on all magnitudes. For almost every choice the active amplitudes remain positive. Averaging the independent signs gives nonnegative pair contributions by the mixed differences of the convex function $|s|^q$, strictly positive for $q>1$ on every pair with unequal directions. For $q=1$ edges from a largest amplitude to each other positive amplitude have strictly positive coefficients, since the remaining signs can be chosen greedily to leave absolute sum at most the largest amplitude. This proves strictness also there.

## Functions and equality

For $x_i\ge0$ put $\Phi(x)=\mathbb E|\sum_i U_i x_i^{1/p}|^p$. Restrict to a segment of the simplex and delete coordinates zero throughout. In the relative interior take $a_i=x_i^{1/p}$ and $z_i=y_i/x_i$ for the direction $y$ of the segment. If an active uniform coordinate occurs and $p>1$, differentiation gives

$$
\partial_y^2\Phi(x)=-\frac{p-1}{p} Q(s\mapsto s^{p-2}).
$$

For justification when $p<2$, replace $|s|^p$ by $(s^2+\epsilon^2)^{p/2}$. On compact interior subsegments the variables and their first two derivatives are bounded and the density of $S$ is uniformly bounded by one active uniform summand. The regularized second derivative is bounded by a constant times $|s|^{p-2}$ off zero. Its integrated contribution on $|S|<\eta$ is uniformly $O(\eta^{p-1})$. Away from zero the derivatives converge uniformly, proving the differentiation formula by passage to the limit. With only signs use the segment argument of the appendix. Thus $\Phi$ is convex for $1<p<2$, concave for $p>2$, strictly in either case on nontrivial simplex segments because $z$ cannot be constant there. Continuity covers the endpoints, $p=1$ follows by convexity of absolute value and $p=2$ by linearity.

For scalar functions use the probability measure proportional to $\sum_i|f_i|^p\,d\mu$ and the simplex coordinates $|f_i|^p/\sum_j|f_j|^p$, ignoring the trivial all-zero case. Homogeneity and sign symmetry give exactly the asserted comparison by Jensen. Strictness gives proportional absolute values. For Hilbert values use real Gaussian projections with covariance the pointwise real Gram matrix, as in the appendix. Each scalar moment is multiplied by the same positive Gaussian moment factor, and equality of absolute projections after normalization forces the normalized vectors to coincide up to real signs.

Finally write each exceptional variable as its magnitude times a uniform sign, and each other variable as its random radius times a uniform variable. The mixture representation for decreasing densities follows by integrating their superlevel sets, which are centered intervals. Condition on the radii and absorb them into the functions. The inequality has a fixed direction, so equality requires equality almost surely in the conditioning. The normalized functions do not change under positive rescaling. This proves both the product and mixture statements.

## Appendix

The following six-sign argument is included in full so the finite input to the extension is reproducible.


## A clipped comparison and Hanner's inequality for six signs

### Statement

Let $1\le p<\infty$ and $1\le n\le6$. For independent uniform random signs and functions $f_i$ in $L^p(\mu;H)$ with values in a real or complex Hilbert space,

$$
 \mathbb E\left\|\sum_{i=1}^n\varepsilon_i f_i\right\|_p^p
 \ \ge\
 \mathbb E\left|\sum_{i=1}^n\varepsilon_i\|f_i\|_p\right|^p
 \quad (1\le p\le2).
$$

The inequality reverses for $p\ge2$. When $1<p<\infty$ and $p\ne2$, equality holds exactly when the nonzero functions after division by their respective norms agree up to pointwise real signs almost everywhere.

This is the six-function case of the real-sign comparison discussed by [Jenkins and Tkocz](https://arxiv.org/abs/2207.09122). It also gives the corresponding Hilbert-vector comparison for $1\le p\le2$ in [Pinelis's question](https://mathoverflow.net/questions/212246/dimension-reduction-for-low-order-moments-of-rademacher-weighted-sums-of-vectors), by taking a one-point measure space.

We prove a stronger comparison for a piecewise linear response. Its breakpoints permit an induction with quadratic tests on polyhedral cones. Two general tools are a three-coordinate merging criterion and a determinant formula in which each linear denominator has multiplicity at most one. The finite checks in this proof cover up to six signs.

### Clipping

For nonnegative amplitudes $a_i$ and real $z_i$ write

$$
 S=\sum_i\varepsilon_i a_i,\qquad B=\sum_i\varepsilon_i a_i z_i,\qquad
 C=\sum_i\varepsilon_i a_i z_i^2.
$$

For $t>0$ define $F_t(s)=\max(-t,\min(t,s))$ and $w_t(s)=F_t(s)/s$, with $w_t(0)=1$. We will prove

$$
 \mathbb E\big[w_t(S)(B^2-SC)\big]\ge0. \tag{1}
$$

It suffices to treat generic amplitudes in strictly decreasing positive order. In particular we may exclude all nontrivial linear equalities with integer coefficients. Continuity at fixed $t>0$ then gives the full result. For generic amplitudes the left side is continuous piecewise linear in $t$ down to zero, vanishes at zero, and vanishes for $t\ge\sum_i a_i$ since $\mathbb E B^2=\mathbb E SC$. We only have to check $t=|\varepsilon\cdot a|$.

### Merging coordinates

Induct on $n$, starting with the identity for one sign. Fix a set $I$ of two or three indices. Denote by $S_I,B_I,C_I$ the corresponding partial sums. Conditional on the relative signs in $I$, the remaining common sign is uniform and independent of the outside signs. Replace the block by one term of amplitude $|S_I|$ and direction $B_I/S_I$, preserving $S$ and $B$. The replacement changes the block contribution in $C$ to $B_I^2/S_I$. The induction hypothesis applies to the smaller list at this same $t$. Hence it suffices that the difference

$$
 \mathbb E\left[F_t(S)\left(B_I^2/S_I-C_I\right)\right]
$$

be nonnegative. Write $h_i=\mathbb E[\varepsilon_iF_t(S)]$, $r_i=h_i/a_i$. The matrix of this difference in the variables $a_i z_i$, $i\in I$, is

$$
 P=\mathbb E\left[\varepsilon_I\varepsilon_I^T F_t(S)/S_I\right]-\operatorname{diag}(r_i).
$$

It kills the amplitude vector of the block.

**Pair test.** For amplitudes $a>b$ write subscripts by amplitude. The test is $b h_a-a h_b\ge0$. Indeed, putting $q=\mathbb E[F_t(S)/S_I]$, the two equations $P(a,b)^T=0$ give $q=(a^2r_a-b^2r_b)/(a^2-b^2)$, so $q-r_a\ge0$ under this test. The other eigenvalue is then nonnegative by the kernel relation.

**Triple test.** If any pair passes we are done. Otherwise for $a>b>c$ put $x=r_b-r_a>0$, $y=r_c-r_b>0$ and $m=\mathbb E[\varepsilon_a\varepsilon_b\varepsilon_cF_t(S)]$. A sufficient test for this triple is

$$
 a<b+c,\qquad b(h_a-h_c-m)-(a-c)h_b\ge0. \tag{2}
$$

The second inequality is $-m\ge ax+cy$. To verify the test set $A=a^2$, $D=b^2$, $E=c^2$ and $\Delta=2(AD+DE+EA)-A^2-D^2-E^2>0$ by the triangle inequalities. With $q$ as above, the congruence $\operatorname{diag}(a,b,c) P\operatorname{diag}(a,b,c)$ has zero row sums and diagonals $d_a=A(q-r_a)$, $d_b=D(q-r_b)$, $d_c=E(q-r_c)$. Its $ab$ entry is $(d_c-d_a-d_b)/2$ and similarly for the others. Using $m=cP_{ab}+bP_{ac}+aP_{bc}$ gives

$$
 \Delta q=A(D+E-A)r_a+D(A+E-D)r_b+E(A+D-E)r_c-2abc m .
$$

Thus $\Delta(q-r_c)\ge A(A-(b-c)^2)x+(a-b)^2((a+b)^2-E)y\ge0$. All three diagonals are nonnegative. Expanding with the displayed formula for $q$ gives

$$
 4d_a d_b-(d_a+d_b-d_c)^2
 =\frac{4ADE}{\Delta}
 \big[m^2-Ax^2-(A-D+E)xy-Ey^2\big]\ge0.
$$

Indeed $A-D+E\le2ac$. The leading two by two block is therefore positive semidefinite, which suffices because the row sums vanish. This proves (2).

### The finite covering

Both tests use homogeneous quadratic forms on any cone on which all the responses are linear. The following details specify the finite calculation in `SixSigns.py` (source appended below).

1. Sort the $n+1$ variables consisting of the amplitudes and $t$. Begin with the cone generated by vectors having an initial segment of ones and then zeros. For each sign row of length $n+1$ whose first entry is positive, split each cone at the corresponding hyperplane. For $n=2,3,4,5,6$ this produces respectively $2,3,7,21,135$ full-dimensional cones. Assign each possible sorted position to $t$ in turn. Every $F_t(S)$ is linear on the resulting cone since both $S+t$ and $S-t$ have fixed weak signs.
2. The splitting rule records the active inequalities at each extreme ray. When a hyperplane cuts a cone, retain rays on each closed side and add the intersections with two-dimensional faces that meet both strict sides. The new ray between $r,q$ of signed heights $u<0<v$ is the primitive vector along $vr-uq$. To justify the rule, slice by the sum of coordinates equal to one. An intersection with a half-space has as vertices only retained vertices and cuts of edges, since an interior point of a face of dimension at least two still lies on a segment after imposing one equality. Two vertices span an edge exactly when no third vertex satisfies all inequalities active at both as equalities. Indeed their midpoint has just these active inequalities and lies in the relative interior of the corresponding face. This gives the mask test in the code. The initial active masks come from consecutive coordinate differences and the last coordinate.
3. On writing $(a,t)=\sum_j u_j R_j$ in the rays, each pair test and the second test in (2) becomes a quadratic in $u_j$. Use a triple only if $a\le b+c$ on all rays with strict inequality on some ray. Generic amplitudes exclude equality. The routine checks the coefficients of individual tests and also the explicitly listed nonzero nonnegative integer combinations. For a product of two linear forms with coefficient vectors $v,w$ it uses $v_iw_j+v_jw_i$ for $i\le j$, so diagonal coefficients are doubled throughout. If a combination has all coefficients nonnegative, some constituent test must pass at every point. The moments may all be multiplied by $2^{n-1}$ and computed by summing over rows with first sign positive.
4. If a whole cone has no certificate of this kind, restrict to each breakpoint face $S=\pm t$. Its rays are exactly the rays satisfying the equality because the cone lies on one side. Faces projecting to rank less than $n$ in amplitude space can be skipped, as their projections lie in proper rational linear subspaces. Faces with identically zero $t$ are irrelevant. Apply the same quadratic tests to each face. The only remaining distinct faces are seven simplicial cones with $n$ rays each, one for $n=5$ and six for $n=6$.

### Determinants on the seven remaining cones

Write $\Sigma$ for the rows with first sign positive. On each cone put $d_s=|s\cdot a|$ and call a row high if $d_s>t$ at the sum of the generating rays. A high row has $d_s\ge t$ throughout with a fixed sign inside the absolute value. On every other row $d_s\le t$ throughout. These comparisons are checked on the rays.

In variables $z_i$ the matrix in (1), times $2^{n-1}$, has off-diagonal entries $a_i a_j\sum_s s_i s_j w_t(s\cdot a)$ and zero row sums. Subtract $z_1$ from every coordinate, delete row and column 1, and divide remaining rows by their amplitudes. Call the result $K$. Its leading minors have the signs of the leading minors of the symmetric reduced matrix. Put $D=\prod_{s\text{ high}}d_s$ and $R=\deg D$.

**Single denominator property.** For every leading $k$ by $k$ block $K_k$, the expression $D\det K_k$ is polynomial of degree $R+k$. Indeed before deletion a row $s$ contributes the matrix

$$
 w_t(s\cdot a)\left[ss^T\operatorname{diag}(a)-(s\cdot a)\operatorname{diag}(s)\right].
$$

For a high row its second term is polynomial since $(s\cdot a)/d_s$ has constant sign. Its first term is a rank-one matrix divided by $d_s$, with numerator entries $t s_i s_j a_j$ of degree two in the parameters. In the row expansion of the determinant the same rank-one term cannot be used twice, even after restricting to a principal block. Thus one copy of each denominator suffices. Homogeneity gives the degree.

The second verifier `SixSigns.cpp` (source appended below) checks that every such polynomial in the nonnegative ray variables has nonnegative coefficients and at least one strictly positive coefficient. There are 34 polynomials with 12,733,366 strictly positive coefficients among 13,831,246 coefficients. In the relative interiors all the leading minors are therefore positive. Sylvester's criterion and continuity prove (1) on the seven cones. This completes the induction.

### Arithmetic and reproduction

With Python 3.9 or later and a 64-bit GCC supporting unsigned 128-bit arithmetic, run these commands in the source directory.

```sh
g++ -O3 -std=c++17 SixSigns.cpp -o six
python SixSigns.py ./six
```

On Windows the executable argument can be `.\six.exe`. The Python verifier uses only its standard library and supplies the seven sets of rays to the determinant verifier.

Here are details of the exact arithmetic.

* Put a ray with positive $t$ last and set its variable to one. Homogeneity recovers its exponent. For $d=R+k$ evaluate on all nonnegative integer $(n-1)$-tuples of sum at most $d$. These points have $t\ge1$. The sum of coordinates of any generating ray is at most 16, and their total at most 68. Thus each high denominator is at most $16(37+1)<1024$.
* Work modulo $2^{384}$. Scale weights by $1024$, using $1024t/d_s$ on high rows and $1024$ elsewhere. The high weights have odd denominators after cancellation. The code divides by an odd number from the low word upward, solving each word by the inverse modulo $2^{64}$ and carrying the high word of the product. The sum and difference transform computes the pair correlations. Expansion by the last row starts with the empty minor weighted by $D$, putting exactly one $D$ into every result. Right shifting by $10k$ recovers the integer polynomial value with at most 50 bits of precision lost.
* On each coordinate line of length $l+1$, for $j=1,\ldots,l$ replace entries $b_i$ in decreasing order $i=l,\ldots,j$ by $(b_i-b_{i-1})/j$. Do this on all axes before converting back. The entry at index $\alpha$ is the mixed forward difference divided by $\prod_i\alpha_i!$, the coefficient in the falling factorial basis. All required subgrids lie in the simplex. These divisions are exact for an integer polynomial because ordinary powers expand integrally in falling factorials, also after any integer translation. The power of two in each divisor is shifted out and the odd part inverted. At most $v_2(37!)=34$ further bits are lost. For conversion back run $j=l-1,\ldots,1$ on each line, replacing $b_i$ by $b_i-jb_{i+1}$ in increasing order $i=j,\ldots,l-1$. This is nested multiplication by $x-j$, with the final factor $x$ implicit.
* At least 300 low bits are correct. The signed test uses 288. To bound coefficient size, expand along rows as in the single denominator argument. There are at most 64 choices per row, allowing two terms for each sign row, and at most $5!$ permutations. Each surviving term is a product of $R+k$ linear factors with sums of absolute coefficients at most 68 each. This gives the bound $5!\,64^5\,68^{37}<2^{287}$, so the sign test is exact.

### Curvature and the function inequality

Put $Q(g)=\mathbb E[(SC-B^2)g(|S|)]$. Thus $Q(1)=0$ and (1) gives $Q(w_t)\le0$. For $-1<q<0$, integrate $w_t(s)$ against $t^{q-1}\,dt$ on $(0,\infty)$ to obtain a positive multiple of $s^q$ for $s>0$. For $0<q<1$, use $1-w_t(s)$ with the same measure. This follows by $t=su$. Consequently $Q(s^q)$ has the sign of $q$ in these ranges. We omit identically zero terms when $S=0$ implies $B=0$. Strictness holds whenever $z$ varies on the positive support. For $t$ just below $\sum a_i$, only all-aligned nonzero summands contribute to $Q(1-w_t)$, and their factor $SC-B^2$ is strictly positive by weighted variance.

For $q\ge1$ expand $SC-B^2=\sum_{i<j}\varepsilon_i\varepsilon_j a_i a_j(z_i-z_j)^2$. Conditional on the other signs the mixed symmetric difference of $|s|^q$ is nonnegative by convexity. It is positive for edges from a largest amplitude to any other positive amplitude after taking expectation. Even for $q=1$ one can choose the remaining signs to keep the absolute residual below $a_i+a_j$ by opposing the running sum successively. Thus $Q(s^q)>0$ for nonconstant directions on the support.

Define $G_p(x)=\mathbb E|\sum_i\varepsilon_i x_i^{1/p}|^p$. Along a line of direction $y$ at positive $x$, setting $a_i=x_i^{1/p}$ and $z_i=y_i/x_i$ gives amplitude derivatives $a_i z_i/p$ and $-(p-1)a_i z_i^2/p^2$. Direct differentiation yields

$$
 G_p''=-\frac{p-1}{p}Q(s\mapsto s^{p-2}).
$$

Discard coordinates zero along the entire segment. In its relative interior every signed sum is analytic. Identically zero sums have $S=B=0$ and contribute zero. Other zeros are isolated and finite on compact interior subsegments. For $p>1$ the first derivative is continuous even across these zeros. We obtain convexity for $1<p<2$ and concavity for $p>2$, strictly on the simplex $\sum x_i=1$ because a nontrivial direction there cannot give constant $z$. Continuity includes endpoints. At $p=1$ use convexity of absolute value and at $p=2$ the moment is linear.

For real functions use the probability density $w/\int w$ with $w=\sum_i|f_i|^p$, omitting the trivial zero family. By sign symmetry and homogeneity Jensen's inequality applied to the simplex vector $(|f_i|^p/w)_i$ gives precisely the claimed comparison. Strictness gives the equality criterion.

For Hilbert values take the underlying real inner product. Apply the positive square root of the pointwise real Gram matrix to an auxiliary standard Gaussian vector of length $n$. The resulting scalar functions are measurable and the conditional absolute $p$-moment of every signed sum is a common positive constant times the corresponding Hilbert norm to power $p$. The real result on the product space therefore applies. We may restrict to the sigma-finite union of the function supports. Equality requires equal absolute values for every pair of normalized scalar projections almost surely. For almost every base point one of the sum and difference of these two centered Gaussian variables must vanish with positive probability and hence have zero variance. The two normalized Hilbert vectors then agree up to a real sign. Conversely pointwise sign symmetry gives equality.

### SixSigns.cpp

```cpp
// Determinant checks for the seven residual cones supplied by SixSigns.py.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using namespace std;
using u = uint64_t;
using w = unsigned __int128;
void require(bool ok) {
  if (!ok)
    throw runtime_error("integer certificate failed");
}
// Multiprecision arithmetic modulo 2^384.
template <int N> struct Z {
  u a[N]{};
  Z() = default;
  Z(u x) { a[0] = x; }
  Z operator+(Z b) const {
    Z c;
    w h = 0;
    for (int i = 0; i < N; i++) {
      h += w(a[i]) + b.a[i];
      c.a[i] = u(h);
      h >>= 64;
    }
    return c;
  }
  Z operator-(Z b) const {
    Z c;
    w h = 1;
    for (int i = 0; i < N; i++) {
      h += w(a[i]) + ~b.a[i];
      c.a[i] = u(h);
      h >>= 64;
    }
    return c;
  }
  Z operator*(u b) const {
    Z c;
    w h = 0;
    for (int i = 0; i < N; i++) {
      h += w(a[i]) * b;
      c.a[i] = u(h);
      h >>= 64;
    }
    return c;
  }

  Z shr(int s) const {
    if (!s)
      return *this;
    Z c;
    require(!(a[0] & ((u(1) << s) - 1)));
    for (int i = 0; i < N; i++)
      c.a[i] = (a[i] >> s) | (i + 1 < N ? a[i + 1] << (64 - s) : 0);
    return c;
  }
};
using V = Z<6>;
V prod(const V &a, const V &b) {
  V c;
  for (int i = 0; i < 6; i++) {
    w carry = 0;
    for (int j = 0; j + i < 6; j++) {
      carry += w(a.a[i]) * b.a[j] + c.a[i + j];
      c.a[i + j] = u(carry);
      carry >>= 64;
    }
  }
  return c;
}

// N amplitudes, M sign rows, R rows above the clipping threshold.
int N, M, R;
using Point = array<int, 5>;
int binom[50][6], A[7][6], sigma[32][6];
bool high[32];
V reciprocal[1024];
int index(int d, Point x) {
  int b = 0;
  for (int i = 0; i < N - 1; i++) {
    int j = N - 1 - i;
    b += binom[d + j][j];
    d -= x[i];
    b -= binom[d + j][j];
  }
  return b;
}
template <class F> void walk(int d, F f) {
  Point x{};
  for (x[0] = 0; x[0] <= d; x[0]++)
    for (x[1] = 0; x[1] <= d - x[0]; x[1]++)
      for (x[2] = 0; x[2] <= d - x[0] - x[1]; x[2]++)
        for (x[3] = 0; x[3] <= d - x[0] - x[1] - x[2]; x[3]++)
          for (x[4] = 0; x[4] <= (N == 6 ? d - x[0] - x[1] - x[2] - x[3] : 0);
               x[4]++)
            f(x);
}
int shift2[1024];
u invodd[1024];
// Divide by the odd part of j, one low word at a time.
V divide(V a, int j) {
  V b;
  u c = 0, d = j >> shift2[j];
  for (int i = 0; i < 6; i++) {
    b.a[i] = (a.a[i] - c) * invodd[j];
    c = u((w(b.a[i]) * d + c) >> 64);
  }
  return b;
}
// Apply all divided differences before the falling-factorial basis change.
void interpolate(vector<V> &data, int d) {
  for (int pass = 0; pass < 2; pass++)
    for (int axis = 0; axis < N - 1; axis++)
      walk(d, [&](Point x) {
        if (x[axis])
          return;
        int l = d - accumulate(x.begin(), x.end(), 0);
        int ids[50];
        V a[50];
        for (int j = 0; j <= l; j++) {
          x[axis] = j;
          ids[j] = index(d, x);
          a[j] = data[ids[j]];
        }
        if (!pass)
          for (int j = 1; j <= l; j++)
            for (int k = l; k >= j; k--)
              a[k] = divide((a[k] - a[k - 1]).shr(shift2[j]), j);
        if (pass)
          for (int j = l - 1; j >= 1; j--)
            for (int k = j; k < l; k++)
              a[k] = a[k] - a[k + 1] * j;
        for (int j = 0; j <= l; j++)
          data[ids[j]] = a[j];
      });
}
vector<V> table[6];
void evaluate(Point x) {
  int sum = accumulate(x.begin(), x.end(), 0);
  int a[7];
  for (int i = 0; i <= N; i++)
    a[i] = inner_product(x.begin(), x.begin() + N - 1, A[i], A[i][N - 1]);
  // Each row contributes a weight scaled by 1024.
  V q[32];
  V D = 1;
  for (int s = 0; s < M; s++) {
    int d = abs(inner_product(a, a + N, sigma[s], 0));
    if (high[s]) {
      require(d >= a[N] && a[N] > 0 && d < 1024);
      q[s] = reciprocal[d] * a[N];
      D = D * d;
    } else {
      require(d <= a[N]);
      q[s] = 1024;
    }
  }
  // Walsh transform for the pair correlations.
  for (int k = 1; k < M; k *= 2)
    for (int i = 0; i < M; i++)
      if (!(i & k)) {
        V u = q[i], v = q[i + k];
        q[i] = u + v;
        q[i + k] = u - v;
      }
  V B[5][5]{};
  for (int i = 1; i < N; i++)
    for (int j = 0; j < N; j++)
      if (i != j) {
        V v = q[(1 << (i - 1)) ^ (j ? 1 << (j - 1) : 0)] * a[j];
        B[i - 1][i - 1] = B[i - 1][i - 1] - v;
        if (j)
          B[i - 1][j - 1] = v;
      }
  // Expansion by the last row. Each minor receives exactly one copy of D.
  V F[32]{};
  F[0] = D;
  for (int r = 0; r < N - 1; r++) {
    for (int m = 1; m < M; m++)
      if (__builtin_popcount(m) == r + 1) {
        int z = r;
        for (int k = 0; k < N - 1; k++)
          if (m >> k & 1) {
            V v = prod(F[m ^ (1 << k)], B[r][k]);
            F[m] = z-- % 2 ? F[m] - v : F[m] + v;
          }
      }
    int d = R + r + 1;
    if (sum <= d)
      table[r + 1][index(d, x)] = F[(2 << r) - 1].shr(10 * (r + 1));
  }
}
int main() {
  for (int i = 0; i < 50; i++) {
    binom[i][0] = 1;
    for (int j = 1; j <= 5; j++)
      binom[i][j] = i ? binom[i - 1][j] + binom[i - 1][j - 1] : 0;
  }
  for (int i = 1; i < 1024; i++) {
    shift2[i] = __builtin_ctz(i);
    u d = i >> shift2[i], r = 1;
    for (int j = 0; j < 6; j++)
      r *= 2 - d * r;
    invodd[i] = r;
    reciprocal[i] = divide(V(1024 >> shift2[i]), i);
  }
  int cases = 0;
  uint64_t total = 0, strict = 0;
  while (cin >> N) {
    require(N == 5 || N == 6);
    cases++;

    M = 1 << (N - 1);
    R = 0;
    int mass = 0;
    for (int j = 0; j < N; j++) {
      int sum = 0;
      for (int i = 0; i <= N; i++) {
        require(bool(cin >> A[i][j]));
        require(0 <= A[i][j] && A[i][j] <= 16);
        sum += A[i][j];
      }
      require(sum <= 16);
      mass += sum;
    }
    require(mass <= 68 && A[N][N - 1] > 0);
    for (int s = 0; s < M; s++) {
      for (int i = 0; i < N; i++)
        sigma[s][i] = i && (s >> (i - 1) & 1) ? -1 : 1;
      int y = 0, t = 0;
      for (int j = 0; j < N; j++) {
        for (int i = 0; i < N; i++)
          y += sigma[s][i] * A[i][j];
        t += A[N][j];
      }
      high[s] = abs(y) > t;
      R += high[s];
    }
    for (int k = 1; k < N; k++)
      table[k].resize(binom[R + k + N - 1][N - 1]);
    walk(R + N - 1, evaluate);
    for (int k = 1; k < N; k++) {
      int d = R + k;
      auto &t = table[k];
      interpolate(t, d);
      int neg = 0, pos = 0;
      for (auto &v : t) {
        if (v.a[4] >> 31 & 1)
          neg++;
        else if (v.a[0] | v.a[1] | v.a[2] | v.a[3] | uint32_t(v.a[4]))
          pos++;
      }
      require(!neg && pos > 0);
      strict += pos;
      total += t.size();
    }
    cout << "Verified residual cell " << cases << endl;
  }
  require(cin.eof() && cases == 7);
  cout << strict << " strictly positive among " << total
       << " nonnegative coefficients." << endl;
}

```

### SixSigns.py

```python
"""Exact chamber and merge certificates for up to six signs (Python 3.9+)."""

import itertools
import math
import subprocess
import sys


def signs(n):
    return [(1,) + r for r in itertools.product((1, -1), repeat=n - 1)]


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def chambers(n):
    """Extreme rays of the ordered cone cut by all signed sums."""
    initial = [tuple(int(i <= j) for i in range(n)) for j in range(n)]
    cells = [[(r, ((1 << n) - 1) ^ (1 << j)) for j, r in enumerate(initial)]]
    for j, s in enumerate(signs(n)):
        bit = 1 << (n + j)
        next_cells = []
        for cell in cells:
            data = [(dot(s, r), r, m) for r, m in cell]
            pos = [p for p in data if p[0] > 0]
            neg = [p for p in data if p[0] < 0]
            zero = [(r, m | bit) for v, r, m in data if v == 0]
            for x, r, u in neg:
                for y, q, v in pos:
                    mask = u & v
                    if any((m & mask) == mask and t != r and t != q for t, m in cell):
                        continue
                    w = tuple(y * a - x * b for a, b in zip(r, q))
                    g = math.gcd(*w)
                    zero.append((tuple(a // g for a in w), mask | bit))
            for side in (pos, neg):
                if side:
                    next_cells.append([(r, m) for _, r, m in side] + zero)
        cells = next_cells
    for cell in cells:
        yield sorted(r for r, m in cell)


def rank(rows):
    if not rows:
        return 0
    k = next((i for i, v in enumerate(rows[0]) if v), None)
    if k is None:
        return rank(rows[1:])
    return 1 + rank(
        [tuple(rows[0][k] * x - r[k] * y for x, y in zip(r, rows[0])) for r in rows[1:]]
    )


def forms(rays, n):
    """Polarized coefficients, with twice the diagonal."""
    E = signs(n)
    U = [r[:n] for r in rays]
    A = list(zip(*U))
    G = [[min(t, max(-t, dot(s, a))) for s in E] for *a, t in rays]

    def moment(I):
        v = [math.prod(s[i] for i in I) for s in E]
        return [dot(g, v) for g in G]

    H = [moment([i]) for i in range(n)]
    J = list(itertools.combinations_with_replacement(range(len(rays)), 2))

    def polar(u, v):
        return [u[i] * v[j] + u[j] * v[i] for i, j in J]

    def minus(u, v):
        return [a - b for a, b in zip(u, v)]

    for i, j in itertools.combinations(range(n), 2):
        yield minus(polar(H[i], A[j]), polar(H[j], A[i]))
    for i, j, k in itertools.combinations(range(n), 3):
        gap = minus(A[i], A[k])
        if all(x <= y for x, y in zip(gap, A[j])) and gap != list(A[j]):
            h = minus(minus(H[i], H[k]), moment((i, j, k)))
            yield minus(polar(h, A[j]), polar(gap, H[j]))


def certify(key, rays, n):
    tests = []
    for p in forms(rays, n):
        if min(p) >= 0:
            return True
        tests.append(p)
    weights = choose(key, tests)
    if weights is None:
        return False
    assert (
        len(weights) == len(tests)
        and all(isinstance(x, int) and x >= 0 for x in weights)
        and sum(weights) > 0
    )
    assert all(dot(col, weights) >= 0 for col in zip(*tests))
    return True


def check():
    remaining = set()
    counts = []
    for n in range(2, 7):
        cells = list(chambers(n + 1))
        counts.append(len(cells))
        for c, cell in enumerate(cells):
            for j in range(n + 1):
                rays = sorted(r[:j] + r[j + 1 :] + (r[j],) for r in cell)
                if certify((n, c, j), rays, n):
                    continue
                for h, s in enumerate(signs(n)):
                    for u in (1, -1):
                        face = [r for r in rays if dot(s, r[:-1]) == u * r[-1]]
                        if (
                            len(face) < n
                            or rank([r[:-1] for r in face]) < n
                            or not any(r[-1] for r in face)
                        ):
                            continue
                        if not certify((n, c, j, h, u), face, n):
                            remaining.add(tuple(face))
    assert counts == [2, 3, 7, 21, 135]
    print("Chamber counts", counts, flush=True)
    return sorted(remaining, key=lambda f: (len(f[0]), f))


witnesses = {
    (5, 15, 3): {2: 3, 9: 3, 12: 5, 13: 1},
    (5, 15, 4): {1: 3, 9: 3, 12: 8, 13: 1},
    (5, 15, 5): {0: 1, 7: 1, 8: 2, 12: 4},
    (5, 16, 5): {9: 6, 11: 5, 13: 13},
    (5, 17, 5): {4: 3, 10: 1, 15: 1, 16: 1},
    (5, 19, 5, 11, -1): {4: 3, 10: 1, 16: 1, 17: 1},
    (6, 27, 6): {0: 1, 2: 2, 13: 36},
    (6, 28, 6): {0: 4, 2: 6, 7: 2, 10: 141, 18: 19},
    (6, 29, 6): {0: 4, 2: 8, 15: 22, 17: 33},
    (6, 30, 5): {0: 1, 9: 14, 12: 1},
    (6, 30, 6): {0: 1, 5: 1, 12: 2},
    (6, 32, 6): {0: 1, 7: 2},
    (6, 43, 6): {0: 8, 3: 5, 8: 11},
    (6, 66, 5): {0: 2, 5: 9, 12: 1},
    (6, 89, 5): {0: 20, 5: 49, 10: 57, 19: 7, 21: 7},
    (6, 89, 6): {1: 1, 9: 2, 10: 3, 21: 1},
    (6, 90, 5): {1: 1314, 6: 3192, 10: 1777, 14: 1130, 16: 101, 21: 316},
    (6, 90, 6): {0: 10, 6: 85, 12: 39, 13: 42, 16: 29},
    (6, 91, 5): {9: 1, 13: 9, 18: 6, 20: 2, 21: 6},
    (6, 91, 6): {2: 26, 14: 135, 15: 9, 18: 60, 21: 99, 23: 18},
    (6, 95, 6): {5: 11, 6: 7, 8: 15, 18: 7, 19: 14, 24: 7},
    (6, 98, 0): {0: 2, 15: 15},
    (6, 99, 3): {1: 1, 9: 2, 12: 1, 18: 3},
    (6, 99, 4): {0: 2, 4: 1, 8: 1, 16: 6, 17: 2},
    (6, 99, 5): {0: 1, 16: 3, 18: 1},
    (6, 100, 5): {2: 50, 14: 50, 15: 25, 18: 144, 19: 98},
    (6, 101, 5): {1: 30, 12: 3, 13: 14, 15: 12, 18: 75, 19: 39},
    (6, 102, 5): {0: 8, 9: 16, 13: 13, 15: 5, 19: 4, 20: 49, 21: 26},
    (6, 103, 5): {6: 99, 14: 30, 15: 22, 17: 11, 20: 48, 21: 24},
    (6, 104, 5): {8: 2, 15: 1, 20: 2},
    (6, 109, 5): {20: 1, 23: 10},
    (6, 109, 6): {9: 6, 12: 17, 20: 6, 22: 6, 27: 2, 29: 6},
    (6, 110, 5): {9: 106, 15: 24, 21: 117, 22: 23},
    (6, 110, 6): {1: 10, 2: 24, 5: 18, 7: 5, 13: 21, 26: 29},
    (6, 111, 5): {12: 1, 15: 1, 21: 2},
    (6, 115, 5, 22, -1): {15: 1, 21: 1, 22: 1},
    (6, 115, 6): {14: 238, 15: 25, 21: 60, 24: 36},
    (6, 119, 5): {9: 8, 19: 3, 22: 16},
    (6, 119, 6): {0: 38, 12: 7, 15: 6, 21: 79, 22: 47, 29: 25},
    (6, 120, 5): {19: 1, 21: 2},
    (6, 120, 6): {0: 1, 21: 2, 24: 1},
}


def choose(key, tests):
    if key not in witnesses:
        return None
    return [witnesses[key].get(i, 0) for i in range(len(tests))]


def main():
    if not __debug__:
        raise RuntimeError("Run without Python optimization")
    faces = check()
    assert len(faces) == 7
    data = []
    for f in faces:
        n = len(f[0]) - 1
        assert n in (5, 6) and len(f) == n
        assert all(sum(r) <= 16 for r in f) and sum(map(sum, f)) <= 68
        rays = list(f)
        k = max(range(n), key=lambda i: rays[i][-1])
        rays[k], rays[-1] = rays[-1], rays[k]
        assert rays[-1][-1] > 0
        for s in signs(n):
            y = [dot(s, r[:-1]) for r in rays]
            shifts = [r[-1] for r in rays]
            assert (
                all(abs(a) <= b for a, b in zip(y, shifts))
                or all(a >= b for a, b in zip(y, shifts))
                or all(-a >= b for a, b in zip(y, shifts))
            )
        data.append(str(n) + " " + " ".join(str(x) for r in rays for x in r))
    subprocess.run([sys.argv[1]], input="\n".join(data) + "\n", text=True, check=True)
    print("All cells verified.")


if __name__ == "__main__":
    main()

```
