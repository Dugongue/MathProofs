# Hanner comparison with any number of unimodal coefficients and seven exceptional coordinates

Let $1\le p<\infty$. Let $X_1,\ldots,X_n$ be independent symmetric real random variables with finite $p$-th moments. All but at most seven are assumed to have distributions that are mixtures of uniforms on $[-r,r]$, including the point mass at zero for $r=0$. This includes symmetric laws with density decreasing on the positive half-line, possibly with an extra atom at zero.

**Theorem.** For real or complex Hilbert-valued functions $f_i\in L^p(\mu;H)$,

$$
\mathbb E\left\|\sum_i X_i f_i\right\|_p^p
\ \ge\
\mathbb E\left|\sum_i X_i\|f_i\|_p\right|^p
\qquad(1\le p\le2),
$$

and the inequality reverses for $p\ge2$. For $1<p<\infty$, $p\ne2$, discard identically zero variables and zero functions. Equality holds exactly when the remaining functions divided by their respective norms agree up to pointwise real signs almost everywhere.

The seven exceptional variables may have arbitrary symmetric discrete or continuous laws. More generally the inequality holds for any mixture of the allowed product distributions, even with varying exceptional sets. In that case equality for the indicated strict range requires the sign condition only for pairs active together with positive probability.

The proof below shows that **any** number of coefficients for which the clipped sign comparison is established can be augmented by arbitrarily many uniform coordinates. We include the finite seven-sign proof and its verifiers in the appendix. The unrestricted Rademacher question for larger lists is left open.

## The extension step

First work with independent $U_i$ each a uniform sign or uniform on $[-1,1]$, with at most seven signs. Let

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

## A clipped comparison and Hanner's inequality for seven signs

## Statement

Let $1\le p<\infty$ and $1\le n\le7$. For independent uniform random signs and functions $f_i$ in $L^p(\mu;H)$ with values in a real or complex Hilbert space,

$$
 \mathbb E\left\|\sum_{i=1}^n\varepsilon_i f_i\right\|_p^p
 \ \ge\
 \mathbb E\left|\sum_{i=1}^n\varepsilon_i\|f_i\|_p\right|^p
 \quad (1\le p\le2).
$$

The inequality reverses for $p\ge2$. When $1<p<\infty$ and $p\ne2$, equality holds exactly when the nonzero functions after division by their respective norms agree up to pointwise real signs almost everywhere.

This is the seven-function case of the real-sign comparison discussed by [Jenkins and Tkocz](https://arxiv.org/abs/2207.09122). It also gives the corresponding Hilbert-vector comparison for $1\le p\le2$ in [Pinelis's question](https://mathoverflow.net/questions/212246/dimension-reduction-for-low-order-moments-of-rademacher-weighted-sums-of-vectors), by taking a one-point measure space.

We prove a stronger comparison for a piecewise linear response. Its breakpoints permit an induction with quadratic tests on polyhedral cones. Two general tools are a three-coordinate merging criterion and a determinant formula in which each linear denominator has multiplicity at most one. The finite checks in this proof cover up to seven signs.

## Clipping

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

## Merging coordinates

Induct on $n$, starting with the identity for one sign. Fix a set $I$ of at least two indices. Denote by $S_I,B_I,C_I$ the corresponding partial sums. Conditional on the relative signs in $I$, the remaining common sign is uniform and independent of the outside signs. Replace the block by one term of amplitude $|S_I|$ and direction $B_I/S_I$, preserving $S$ and $B$. The replacement changes the block contribution in $C$ to $B_I^2/S_I$. The induction hypothesis applies to the smaller list at this same $t$. Hence it suffices that the difference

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

## The finite covering

Both tests use homogeneous quadratic forms on any cone on which all the responses are linear. The following details specify the finite calculation in `SevenSigns.py` (source appended below).

1. Sort the $n+1$ variables consisting of the amplitudes and $t$. Begin with the cone generated by vectors having an initial segment of ones and then zeros. For each sign row of length $n+1$ whose first entry is positive, split each cone at the corresponding hyperplane. For $n=2,3,4,5,6,7$ this produces respectively $2,3,7,21,135,2470$ full-dimensional cones. Assign each possible sorted position to $t$ in turn. Every $F_t(S)$ is linear on the resulting cone since both $S+t$ and $S-t$ have fixed weak signs.
2. The splitting rule records the active inequalities at each extreme ray. When a hyperplane cuts a cone, retain rays on each closed side and add the intersections with two-dimensional faces that meet both strict sides. The new ray between $r,q$ of signed heights $u<0<v$ is the primitive vector along $vr-uq$. To justify the rule, slice by the sum of coordinates equal to one. An intersection with a half-space has as vertices only retained vertices and cuts of edges, since an interior point of a face of dimension at least two still lies on a segment after imposing one equality. Two vertices span an edge exactly when no third vertex satisfies all inequalities active at both as equalities. Indeed their midpoint has just these active inequalities and lies in the relative interior of the corresponding face. This gives the mask test in the code. The initial active masks come from consecutive coordinate differences and the last coordinate.
3. On writing $(a,t)=\sum_j u_j R_j$ in the rays, each pair test and the second test in (2) becomes a quadratic in $u_j$. Use a triple only if $a\le b+c$ on all rays with strict inequality on some ray. Generic amplitudes exclude equality. The routine checks the coefficients of individual tests and also the explicitly listed nonzero nonnegative integer combinations. For a product of two linear forms with coefficient vectors $v,w$ it uses $v_iw_j+v_jw_i$ for $i\le j$, so diagonal coefficients are doubled throughout. If a combination has all coefficients nonnegative, some constituent test must pass at every point. The moments may all be multiplied by $2^{n-1}$ and computed by summing over rows with first sign positive.
4. If a whole cone has no certificate of this kind, restrict to each breakpoint face $S=\pm t$. Its rays are exactly the rays satisfying the equality because the cone lies on one side. Faces projecting to rank less than $n$ in amplitude space can be skipped, as their projections lie in proper rational linear subspaces. Faces with identically zero $t$ are irrelevant. Apply the same quadratic tests to each face. The remaining distinct faces are 35 simplicial cones with $n$ rays each, one for $n=5$, six for $n=6$ and 28 for $n=7$.

One seven-ray cone is split further. It is the second of the lexicographically sorted seven-ray lists, with each list itself sorted lexicographically in $(a,t)$ coordinates. First split between its first two rays by inserting their sum. Retain one piece for the determinant check and in the other replace the second ray by that sum. Split this latter piece between its first and third rays in the same way. These subdivisions cover the cone because one can subtract the smaller of two coefficients from both and put it on the sum ray. One of the three pieces passes a quadratic combination test. Thus 36 cones remain for determinants.

## Determinants for a block of signs

On the residual cones with $n=5,6$ use the entire set of indices as the block $I$. For $n=7$ use four or five indices as specified by the lists in the verifier. The choice is checked by the determinant test itself. Write $m=|I|$ and $a_I$ for the amplitudes in this block. Let $s$ run through block sign rows whose first coordinate is positive. Set

$$
 d_s=|s\cdot a_I|,\qquad
 g_s=\sum_{\eta\in\{\pm1\}^{n-m}} F_t(d_s+\eta\cdot a_{I^c}).
$$

By oddness and sign symmetry the sum of $F_t(S)/S_I$ over outside signs is $g_s/d_s$. This ratio is unchanged under replacing $s$ by $-s$. If $m=n$ and $d_s\le t$ throughout the cone, take the weight $w_s=1$ and use no denominator for that row. For every other row the verifier checks that $s\cdot a_I$ has fixed weak sign and $d_s$ is positive on at least one ray. Then $d_s$ and $g_s$ are linear in the ray variables. Indeed after choosing the weak sign, each summand uses a full signed sum, possibly after reversal of the block signs. All clipping branches are fixed on the original cone. Use $w_s=g_s/d_s$ on these rows.

In the variables $z_i$ on the block, the matrix of the merging difference times $2^{n-1}$ has off-diagonal entries $a_i a_j\sum_s s_i s_j w_s$ and zero row sums. Subtract the first block direction from all others, delete its row and column, and divide remaining rows by their amplitudes. Call the result $K$. Its leading minors have the signs of the leading minors of the symmetric reduced matrix. Let $D$ be the product of the denominators used, one for each row requiring division, and $R=\deg D$.

**Single denominator property.** For every leading $k$ by $k$ block $K_k$, the expression $D\det K_k$ is polynomial of degree $R+k$. Indeed before deletion and after row division, a row $s$ contributes the matrix

$$
 w_s\left[ss^T\operatorname{diag}(a_I)-(s\cdot a_I)\operatorname{diag}(s)\right].
$$

When $w_s=g_s/d_s$, the second term is polynomial since $(s\cdot a_I)/d_s$ is constant in the interior. The first term is a rank-one matrix divided by $d_s$, with numerator entries of degree two. In the row expansion of a determinant, the same rank-one term cannot be used twice, even after restricting to a principal block. Thus one copy of each denominator suffices. Homogeneity gives the degree.

The second verifier `SevenSigns.cpp` (source appended below) checks that every such polynomial in nonnegative ray variables has nonnegative coefficients and at least one strictly positive coefficient. The 124 polynomials have 14,955,863 strictly positive coefficients among 16,419,979 nonnegative coefficients. In the relative interiors all leading minors are therefore positive. Sylvester's criterion gives the nonnegative merging difference for generic amplitudes there. For a generic breakpoint the projection to amplitude space avoids all proper faces of these simplicial cones because they have lower-dimensional rational span. The induction therefore proves (1) at every generic breakpoint, and linearity in $t$ followed by continuity in the amplitudes completes the proof.

### Arithmetic and reproduction

With Python 3.9 or later and a 64-bit GCC supporting unsigned 128-bit arithmetic, run these commands in the source directory.

```sh
g++ -O3 -std=c++17 SevenSigns.cpp -o seven
python SevenSigns.py ./seven
```

On Windows the executable argument can be `.\seven.exe`. The Python verifier uses only its standard library and supplies the block amplitudes and numerator forms to the determinant verifier.

Here are details of the exact arithmetic.

* Put a ray on which every denominator is positive last and set its variable to one. Homogeneity recovers its exponent. For $d=R+k$ evaluate on all nonnegative integer $(n-1)$-tuples of sum at most $d$. Each denominator at these points is at least one. For $n\le6$ the sum of block amplitudes on any ray is at most 16, and $d\le37$. For $n=7$ these bounds are 32 and 20. Thus denominators are at most $\max(16\cdot38,32\cdot21)<1024$.
* Work modulo $2^{384}$. Scale weights by $1024$, using $1024g_s/d_s$ on rows with a denominator and $1024$ elsewhere. The scaled weights have odd denominators after cancellation. The code divides by an odd number from the low word upward, solving each word by the inverse modulo $2^{64}$ and carrying the high word of the product. The sum and difference transform computes the pair correlations. Expansion by the last row starts with the empty minor weighted by $D$, putting exactly one $D$ into every result. Right shifting by $10k$ recovers the integer polynomial value with at most 50 bits of precision lost.
* On each coordinate line of length $l+1$, for $j=1,\ldots,l$ replace entries $b_i$ in decreasing order $i=l,\ldots,j$ by $(b_i-b_{i-1})/j$. Do this on all axes before converting back. The entry at index $\alpha$ is the mixed forward difference divided by $\prod_i\alpha_i!$, the coefficient in the falling factorial basis. All required subgrids lie in the simplex. These divisions are exact for an integer polynomial because ordinary powers expand integrally in falling factorials, also after any integer translation. The power of two in each divisor is shifted out and the odd part inverted. At most $v_2(37!)=34$ further bits are lost. For conversion back run $j=l-1,\ldots,1$ on each line, replacing $b_i$ by $b_i-jb_{i+1}$ in increasing order $i=j,\ldots,l-1$. This is nested multiplication by $x-j$, with the final factor $x$ implicit.
* At least 300 low bits are correct. The signed test uses 288. To bound coefficient size, expand along rows as in the single denominator argument. For $n\le6$ there are at most 64 choices per row, allowing two terms for each sign row, and at most $5!$ permutations. Each surviving term is a product of $R+k$ linear factors with sums of absolute coefficients at most 68 each. This gives the bound $5!\,64^5\,68^{37}<2^{287}$, for those cones. For $n=7$ the coefficient sums in absolute value for amplitudes together and for each denominator are at most 160, and for each $g_s$ at most 1280. There are at most 32 choices per row, $k\le4$ and $R\le16$. Each product has at most $k$ numerator forms, and at most $R$ remaining linear factors after allowing for the amplitude factor in each rank-one numerator in place of a canceled denominator. Hence $4!\,32^4\,1280^4\,160^{16}<2^{287}$ suffices. The sign test is exact.

## Curvature and the function inequality

Put $Q(g)=\mathbb E[(SC-B^2)g(|S|)]$. Thus $Q(1)=0$ and (1) gives $Q(w_t)\le0$. For $-1<q<0$, integrate $w_t(s)$ against $t^{q-1}\,dt$ on $(0,\infty)$ to obtain a positive multiple of $s^q$ for $s>0$. For $0<q<1$, use $1-w_t(s)$ with the same measure. This follows by $t=su$. Consequently $Q(s^q)$ has the sign of $q$ in these ranges. We omit identically zero terms when $S=0$ implies $B=0$. Strictness holds whenever $z$ varies on the positive support. For $t$ just below $\sum a_i$, only all-aligned nonzero summands contribute to $Q(1-w_t)$, and their factor $SC-B^2$ is strictly positive by weighted variance.

For $q\ge1$ expand $SC-B^2=\sum_{i<j}\varepsilon_i\varepsilon_j a_i a_j(z_i-z_j)^2$. Conditional on the other signs the mixed symmetric difference of $|s|^q$ is nonnegative by convexity. It is positive for edges from a largest amplitude to any other positive amplitude after taking expectation. Even for $q=1$ one can choose the remaining signs to keep the absolute residual below $a_i+a_j$ by opposing the running sum successively. Thus $Q(s^q)>0$ for nonconstant directions on the support.

Define $G_p(x)=\mathbb E|\sum_i\varepsilon_i x_i^{1/p}|^p$. Along a line of direction $y$ at positive $x$, setting $a_i=x_i^{1/p}$ and $z_i=y_i/x_i$ gives amplitude derivatives $a_i z_i/p$ and $-(p-1)a_i z_i^2/p^2$. Direct differentiation yields

$$
 G_p''=-\frac{p-1}{p}Q(s\mapsto s^{p-2}).
$$

Discard coordinates zero along the entire segment. In its relative interior every signed sum is analytic. Identically zero sums have $S=B=0$ and contribute zero. Other zeros are isolated and finite on compact interior subsegments. For $p>1$ the first derivative is continuous even across these zeros. We obtain convexity for $1<p<2$ and concavity for $p>2$, strictly on the simplex $\sum x_i=1$ because a nontrivial direction there cannot give constant $z$. Continuity includes endpoints. At $p=1$ use convexity of absolute value and at $p=2$ the moment is linear.

For real functions use the probability density $w/\int w$ with $w=\sum_i|f_i|^p$, omitting the trivial zero family. By sign symmetry and homogeneity Jensen's inequality applied to the simplex vector $(|f_i|^p/w)_i$ gives precisely the claimed comparison. Strictness gives the equality criterion.

For Hilbert values take the underlying real inner product. Apply the positive square root of the pointwise real Gram matrix to an auxiliary standard Gaussian vector of length $n$. The resulting scalar functions are measurable and the conditional absolute $p$-moment of every signed sum is a common positive constant times the corresponding Hilbert norm to power $p$. The real result on the product space therefore applies. We may restrict to the sigma-finite union of the function supports. Equality requires equal absolute values for every pair of normalized scalar projections almost surely. For almost every base point one of the sum and difference of these two centered Gaussian variables must vanish with positive probability and hence have zero variance. The two normalized Hilbert vectors then agree up to a real sign. Conversely pointwise sign symmetry gives equality.

## SevenSigns.cpp

```cpp
// Determinant checks for the residual block cones supplied by SevenSigns.py.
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
// Unsigned multiprecision residues modulo 2^384.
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

// N block size, L ray count, M sign row count, R denominator degree.
int N, L, M, R;
using Point = array<int, 6>;
int binom[50][7], A[7][7], G[32][7], sigma[32][6];
bool high[32];
V reciprocal[1024];
int index(int d, Point x) {
  int b = 0;
  for (int i = 0; i < L - 1; i++) {
    int j = L - 1 - i;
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
          for (x[4] = 0; x[4] <= (L >= 6 ? d - x[0] - x[1] - x[2] - x[3] : 0);
               x[4]++)
            for (x[5] = 0;
                 x[5] <= (L == 7 ? d - x[0] - x[1] - x[2] - x[3] - x[4] : 0);
                 x[5]++)
              f(x);
}
int shift2[1024];
u invodd[1024];
// Divide by the odd part of j modulo 2^384.
V divide(V a, int j) {
  V b;
  u c = 0, d = j >> shift2[j];
  for (int i = 0; i < 6; i++) {
    b.a[i] = (a.a[i] - c) * invodd[j];
    c = u((w(b.a[i]) * d + c) >> 64);
  }
  return b;
}
// First take all finite differences, then convert back to monomials.
void interpolate(vector<V> &data, int d) {
  for (int pass = 0; pass < 2; pass++)
    for (int axis = 0; axis < L - 1; axis++)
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
  for (int i = 0; i < N; i++)
    a[i] = inner_product(x.begin(), x.begin() + L - 1, A[i], A[i][L - 1]);
  // Each row contributes its weight scaled by 1024.
  V q[32];
  V D = 1;
  for (int s = 0; s < M; s++) {
    int d = abs(inner_product(a, a + N, sigma[s], 0));

    if (!high[s]) {
      q[s] = 1024;
      continue;
    }
    int g = inner_product(x.begin(), x.begin() + L - 1, G[s], G[s][L - 1]);
    require(d > 0 && d < 1024 && g >= 0);
    q[s] = reciprocal[d] * g;
    D = D * d;
  }
  // Walsh transform for pair correlations.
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
  // Last-row expansion, including exactly one factor D.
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
    for (int j = 1; j <= 6; j++)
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
  while (cin >> L) {
    require(bool(cin >> N));
    require((L == 5 || L == 6 || L == 7) && N >= 4 && N <= 6 && N <= L);
    require(L == 7 ? N <= 5 : N == L);
    cases++;

    M = 1 << (N - 1);
    R = 0;

    R = 0;
    int mass = 0;
    for (int i = 0; i < N; i++)
      for (int j = 0; j < L; j++) {
        require(bool(cin >> A[i][j]));
        require(0 <= A[i][j] && A[i][j] <= 32);
        mass += A[i][j];
      }
    require(mass <= (L == 7 ? 160 : 68));
    for (int j = 0; j < L; j++) {
      int sum = 0;
      for (int i = 0; i < N; i++)
        sum += A[i][j];
      require(sum <= (L == 7 ? 32 : 16));
    }

    for (int s = 0; s < M; s++) {
      for (int i = 0; i < N; i++)
        sigma[s][i] = i && (s >> (i - 1) & 1) ? -1 : 1;
      int norm = 0;
      for (int j = 0; j < L; j++) {
        require(bool(cin >> G[s][j]));
        require(-1 <= G[s][j] && G[s][j] <= 1024);
        norm += abs(G[s][j]);
      }
      high[s] = G[s][0] >= 0;
      R += high[s];
      require(norm <= (L == 7 ? 1280 : 68));
    }
    for (int k = 1; k < N; k++)
      table[k].resize(binom[R + k + L - 1][L - 1]);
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
  require(cin.eof() && cases == 36);
  cout << strict << " strictly positive among " << total
       << " nonnegative coefficients." << endl;
}

```

## SevenSigns.py

```python
"""Exact chamber and merge certificates for up to seven signs (Python 3.9+)."""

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
    for n in range(2, 8):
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
    assert counts == [2, 3, 7, 21, 135, 2470]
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


witnesses.update(
    {
        (7, 148, 6): {0: 268, 5: 21, 6: 533, 22: 4012},
        (7, 148, 7): {0: 1, 1: 2, 15: 25, 22: 25, 27: 9},
        (7, 149, 6): {0: 7, 1: 14, 16: 73, 20: 82, 21: 68},
        (7, 149, 7): {0: 45, 1: 90, 12: 984, 16: 597, 17: 18, 20: 740},
        (7, 150, 6): {0: 2, 1: 4, 11: 25, 12: 64},
        (7, 150, 7): {0: 83, 1: 141, 5: 175, 11: 575, 12: 1656},
        (7, 157, 6): {0: 1, 1: 2, 11: 23},
        (7, 157, 7): {0: 21, 1: 39, 5: 21, 11: 437},
        (7, 163, 5): {0: 1, 8: 2, 12: 1, 19: 5},
        (7, 210, 6): {0: 1, 2: 2, 13: 42, 24: 6},
        (7, 211, 6): {0: 1, 24: 64},
        (7, 212, 6): {0: 3, 3: 6, 20: 48, 21: 45, 22: 38, 24: 1},
        (7, 213, 6): {0: 1, 4: 2, 10: 3, 22: 55, 23: 14},
        (7, 214, 6): {0: 39, 3: 54, 4: 24, 10: 28, 15: 1014, 21: 1005, 22: 3},
        (7, 215, 6): {0: 3, 7: 4, 10: 12, 21: 8},
        (7, 219, 5): {0: 3, 1: 3, 15: 45, 19: 74},
        (7, 219, 6): {0: 3, 1: 3, 15: 12, 17: 16},
        (7, 222, 6): {0: 17, 3: 14, 21: 546, 22: 96, 23: 72, 25: 83},
        (7, 222, 7): {0: 10, 1: 20, 19: 90, 21: 147, 22: 58, 24: 1},
        (7, 223, 6): {0: 88, 4: 28, 7: 148, 17: 353, 21: 37},
        (7, 223, 7): {0: 3, 1: 6, 14: 6, 15: 466, 21: 2},
        (7, 224, 6): {0: 3, 7: 6, 15: 10},
        (7, 231, 6): {0: 5, 1: 10, 11: 23, 17: 184, 21: 46},
        (7, 231, 7): {0: 1, 7: 1},
        (7, 237, 5): {0: 1, 2: 2, 15: 44, 17: 7},
        (7, 283, 6): {0: 4, 4: 8, 18: 75, 25: 6, 28: 30},
        (7, 283, 7): {0: 1, 2: 2, 15: 76, 20: 6},
        (7, 284, 6): {0: 216, 1: 296, 4: 136, 11: 6725, 19: 1926, 21: 222},
        (7, 284, 7): {0: 3, 4: 2, 7: 4, 20: 17, 21: 1},
        (7, 288, 6): {0: 7, 6: 10, 11: 5, 20: 44, 24: 11},
        (7, 288, 7): {0: 811, 6: 1070, 9: 124, 11: 49, 15: 1539, 19: 5928, 21: 1161},
        (7, 292, 6): {0: 25, 1: 50, 19: 1311, 21: 322, 22: 23, 24: 92},
        (7, 292, 7): {0: 5, 1: 10, 19: 207, 21: 69},
        (7, 596, 7): {0: 1, 6: 1, 13: 1, 15: 13},
        (7, 597, 7): {0: 15, 6: 351, 12: 32, 17: 20, 30: 3},
        (7, 598, 7): {0: 36, 2: 487, 3: 511, 4: 511, 5: 994, 6: 27749, 24: 138},
        (7, 626, 7): {3: 4, 8: 1, 11: 3, 18: 90, 19: 6},
        (7, 670, 7): {0: 33, 12: 177, 15: 197, 18: 282, 20: 48, 24: 15},
        (7, 671, 7): {
            1: 161,
            6: 85,
            11: 511,
            15: 2266,
            19: 110,
            20: 192,
            23: 153,
            24: 84,
            31: 136,
        },
        (7, 672, 7): {1: 14, 15: 6, 20: 3, 28: 45},
        (7, 700, 7): {1: 16, 2: 78, 16: 2197, 27: 145},
        (7, 736, 7): {
            0: 840,
            6: 539,
            7: 1015,
            11: 595,
            14: 434,
            19: 1120,
            21: 266,
            22: 964,
            23: 324,
            29: 560,
        },
        (7, 918, 5): {20: 470, 22: 21, 27: 6},
        (7, 918, 6): {1: 40, 3: 36, 20: 213, 25: 74, 29: 145},
        (7, 918, 7): {10: 5, 11: 2727, 21: 65, 27: 338},
        (7, 919, 6): {2: 140, 6: 101, 8: 80, 13: 442, 20: 1385, 25: 112},
        (7, 919, 7): {1: 47, 7: 161, 13: 102, 17: 102, 25: 45},
        (7, 923, 6): {18: 178, 20: 1467, 21: 9, 29: 28},
        (7, 923, 7): {1: 2, 7: 5, 14: 3, 18: 3},
        (7, 979, 6): {1: 2, 9: 3, 12: 38, 26: 20},
        (7, 979, 7): {0: 3, 5: 5, 9: 15, 13: 128, 23: 80},
        (7, 990, 7): {0: 1095, 6: 14325, 18: 24493, 25: 3435, 26: 4892, 31: 10948},
        (7, 1001, 7): {
            1: 16455,
            6: 72495,
            11: 175050,
            15: 249529,
            18: 177625,
            20: 103565,
            22: 38070,
            32: 217235,
        },
        (7, 1008, 7): {1: 19, 3: 10, 6: 480, 11: 675, 12: 88, 24: 196, 32: 478},
        (7, 1012, 7): {
            2: 6300,
            5: 252,
            6: 24332,
            23: 8701,
            32: 25127,
            33: 24167,
            35: 490,
        },
        (7, 1014, 7): {1: 14, 7: 130, 21: 21, 32: 150},
        (7, 1024, 5): {0: 2, 7: 8, 15: 3},
        (7, 1027, 7): {1: 21, 11: 45, 15: 235, 19: 39, 28: 15},
        (7, 1028, 7): {
            1: 294,
            3: 106,
            11: 332,
            15: 872,
            17: 356,
            20: 441,
            21: 209,
            22: 91,
            26: 350,
            31: 344,
        },
        (7, 1029, 7): {1: 6, 10: 11, 11: 11, 12: 6, 32: 12},
        (7, 1057, 7): {0: 10, 3: 6, 10: 4, 18: 686, 25: 31},
        (7, 1256, 5): {0: 693, 2: 679, 8: 1472, 22: 276, 24: 1655, 26: 485, 29: 962},
        (7, 1256, 6): {3: 132, 9: 40, 11: 427, 16: 106, 21: 80, 24: 205, 25: 29},
        (7, 1258, 5): {2: 15, 16: 9, 17: 24, 20: 233, 25: 3, 28: 15},
        (7, 1258, 6): {
            1: 63,
            2: 844,
            3: 55,
            13: 1380,
            19: 3016,
            20: 504,
            21: 630,
            25: 791,
            26: 1471,
        },
        (7, 1260, 5): {2: 108, 4: 81, 14: 96, 20: 1063, 26: 63, 27: 99},
        (7, 1260, 6): {0: 27, 4: 81, 14: 25, 20: 180, 26: 114, 27: 30, 29: 36},
        (7, 1261, 5): {1: 6, 4: 2, 7: 2, 20: 164, 29: 7},
        (7, 1261, 6): {1: 6, 4: 2, 7: 2, 20: 26, 29: 7},
        (7, 1275, 6): {2: 92, 4: 177, 8: 99, 20: 268, 27: 168, 30: 8},
        (7, 1275, 7): {2: 14, 4: 9, 14: 17, 29: 17},
        (7, 1276, 6): {4: 70, 6: 45, 7: 4, 20: 337, 30: 14},
        (7, 1276, 7): {4: 209, 6: 79, 14: 1004, 24: 422, 29: 316},
        (7, 1280, 6): {6: 55, 7: 1, 8: 49, 17: 560, 18: 105, 24: 105, 30: 35},
        (7, 1280, 7): {6: 84, 16: 45, 19: 1385, 21: 27, 30: 140},
        (7, 1336, 7): {0: 174, 5: 30, 16: 11643, 22: 900, 31: 675, 38: 217, 39: 98},
        (7, 1347, 7): {4: 14024, 20: 8614, 21: 9147, 28: 15738, 35: 10462, 39: 144666},
        (7, 1358, 7): {6: 50, 7: 60, 14: 20, 15: 418, 20: 25, 22: 35, 38: 30},
        (7, 1365, 7): {7: 20, 15: 66, 21: 5},
        (7, 1371, 0): {0: 6, 14: 39, 26: 1, 29: 3},
        (7, 1371, 7): {3: 3, 8: 8, 22: 14, 32: 66},
        (7, 1373, 6, 58, -1): {15: 1, 27: 1},
        (7, 1373, 7, 58, -1): {11: 4, 15: 1, 24: 1},
        (7, 1374, 6, 58, -1): {15: 1, 27: 1},
        (7, 1374, 7, 58, -1): {11: 4, 15: 1, 24: 1},
        (7, 1512, 5): {1: 981, 5: 2685, 25: 1936, 26: 4793, 28: 138},
        (7, 1515, 5): {2: 1, 20: 86, 28: 7},
        (7, 1517, 5): {
            1: 728,
            3: 66,
            4: 147,
            8: 24,
            11: 1804,
            17: 2868,
            19: 132,
            24: 123,
            26: 1390,
            27: 836,
        },
        (7, 1518, 7): {15: 38, 18: 3, 20: 13, 22: 3, 27: 3},
        (7, 1519, 5): {1: 4, 5: 92, 8: 24, 9: 4439, 11: 70, 23: 245, 26: 4413},
        (7, 1519, 6): {0: 182, 1: 368, 3: 369, 11: 4792, 21: 164, 27: 488},
        (7, 1519, 7): {0: 45, 2: 24, 20: 301, 30: 81},
        (7, 1540, 5): {2: 8, 10: 23, 29: 19},
        (7, 1540, 6): {0: 15, 3: 18, 17: 22, 20: 85, 33: 53},
        (7, 1542, 5): {2: 56, 5: 90, 18: 45, 20: 2160, 27: 58, 30: 83},
        (7, 1542, 6): {3: 8, 4: 81, 20: 948, 22: 69, 32: 108},
        (7, 1543, 7): {
            0: 1404,
            11: 1570,
            15: 3776,
            20: 2448,
            25: 180,
            27: 1836,
            31: 622,
            35: 357,
        },
        (7, 1545, 5): {6: 22, 7: 3, 19: 104, 25: 7, 27: 18},
        (7, 1559, 6): {0: 15, 3: 6, 18: 27, 20: 76, 24: 6, 27: 24, 30: 30, 32: 48},
        (7, 1559, 7): {0: 1, 4: 2, 5: 2, 13: 1, 20: 17, 22: 3, 28: 6, 32: 6},
        (7, 1560, 6): {0: 30, 6: 453, 8: 374, 11: 442, 13: 756, 20: 4201, 21: 344},
        (7, 1560, 7): {1: 2, 6: 75, 11: 82, 13: 78, 20: 396, 21: 33},
        (7, 1564, 6): {6: 5, 7: 7, 16: 35, 20: 348, 21: 5, 30: 7},
        (7, 1564, 7): {6: 12, 7: 2, 13: 14, 20: 119, 30: 7},
        (7, 1590, 7): {0: 164, 9: 286, 13: 302, 26: 93, 41: 394},
        (7, 1637, 7): {15: 172, 27: 58, 33: 16, 36: 71, 39: 29},
        (7, 1658, 5): {4: 9, 15: 78, 23: 18, 24: 63, 25: 31, 26: 11},
        (7, 1662, 5): {
            0: 30702,
            2: 6018,
            14: 117288,
            15: 57483,
            18: 18360,
            26: 53109,
            27: 46227,
            28: 40732,
            29: 2006,
        },
        (7, 1665, 5): {2: 44, 12: 1056, 16: 93, 21: 286, 26: 832, 27: 537, 30: 215},
        (7, 1667, 5): {
            3: 5,
            11: 170,
            16: 50,
            17: 298,
            18: 10,
            19: 8,
            21: 45,
            26: 60,
            27: 45,
        },
        (7, 1669, 5): {20: 88, 21: 1, 26: 1, 27: 1},
        (7, 1692, 5): {20: 75, 21: 1, 28: 2},
        (7, 1695, 5): {1: 3, 20: 261, 29: 20, 30: 1},
        (7, 1697, 5): {20: 88, 21: 1, 27: 2},
        (7, 1698, 7): {11: 1207, 15: 14449, 21: 813, 27: 1803, 31: 656, 36: 831},
        (7, 1699, 6): {15: 11, 18: 31, 20: 202, 22: 13, 32: 17},
        (7, 1699, 7): {6: 7, 15: 13, 18: 40, 20: 125, 24: 17, 32: 20},
        (7, 1720, 5): {3: 195, 19: 1316, 24: 55, 28: 830, 30: 65},
        (7, 1720, 6): {0: 9, 1: 6, 20: 61, 33: 27},
        (7, 1722, 5): {1: 2, 8: 4, 14: 21, 23: 2, 24: 2, 27: 14},
        (7, 1722, 6): {0: 155, 1: 69, 15: 61, 18: 60, 27: 315, 32: 199},
        (7, 1723, 7): {3: 67, 13: 9, 18: 10, 20: 9, 23: 18, 30: 42},
        (7, 1725, 5): {6: 21, 19: 106, 21: 12, 27: 24},
        (7, 1740, 5): {6: 9, 9: 30, 10: 4, 20: 899, 21: 3, 27: 3, 28: 3},
        (7, 1808, 5): {20: 440, 21: 5, 27: 2},
        (7, 1810, 5): {19: 55, 21: 11, 26: 57, 27: 26},
        (7, 1822, 7): {5: 498, 9: 980, 21: 180, 26: 725, 42: 315},
        (7, 1841, 5): {20: 563, 22: 9, 28: 2},
        (7, 1842, 7): {0: 74, 4: 4, 15: 31, 27: 143, 28: 77, 31: 4, 35: 30},
        (7, 1843, 6): {20: 89, 22: 1, 27: 1, 32: 2, 34: 1},
        (7, 1843, 7): {20: 78, 22: 1, 27: 1, 31: 1, 32: 2},
        (7, 1844, 5): {1: 1, 11: 5, 31: 2},
        (7, 1845, 7): {
            3: 889,
            15: 987,
            18: 121,
            20: 43516,
            22: 2220,
            27: 1151,
            31: 869,
        },
        (7, 1846, 5): {10: 1, 20: 85, 21: 1, 28: 1},
        (7, 1846, 6): {20: 167, 21: 2, 32: 3, 33: 2},
        (7, 1846, 7): {20: 401, 21: 5, 27: 7, 28: 5, 32: 11},
        (7, 1847, 7): {0: 214, 18: 74, 20: 3773, 21: 70, 27: 335, 28: 321, 34: 40},
        (7, 1848, 5): {18: 561, 22: 43, 27: 789, 28: 196},
        (7, 1848, 6): {
            2: 414,
            4: 4895,
            6: 264782,
            21: 15715,
            26: 18657,
            27: 13692,
            32: 17464,
        },
        (7, 1848, 7): {20: 280, 21: 5, 26: 3, 27: 6, 28: 2},
        (7, 1869, 5): {0: 2, 19: 1, 20: 49, 22: 2, 28: 6},
        (7, 1869, 6): {20: 189, 25: 8, 28: 7, 33: 15},
        (7, 1870, 7): {14: 2, 20: 62, 21: 1, 26: 4, 27: 1, 28: 3},
        (7, 1871, 5): {2: 95, 3: 85, 22: 102, 25: 104, 27: 857, 28: 95},
        (7, 1871, 6): {
            4: 922,
            14: 972,
            18: 1674,
            20: 151884,
            22: 2295,
            27: 3045,
            30: 3003,
        },
        (7, 1871, 7): {18: 132, 20: 4375, 21: 7, 24: 65, 28: 108},
        (7, 1872, 7): {0: 10, 2: 6, 20: 337, 21: 9, 26: 5, 31: 32},
        (7, 1873, 6): {12: 85, 20: 4316, 22: 88, 25: 90, 27: 171, 30: 3},
        (7, 1873, 7): {3: 23, 5: 15, 20: 4488, 22: 90, 31: 93},
        (7, 1888, 6): {16: 416, 20: 19247, 22: 151, 24: 133, 27: 396, 30: 284},
        (7, 1888, 7): {16: 88, 20: 3762, 24: 77, 27: 33, 28: 55, 29: 5, 30: 17},
        (7, 1889, 5): {16: 1172, 20: 47818, 21: 312, 24: 87, 27: 277, 29: 472},
        (7, 1957, 7): {
            0: 45832,
            7: 59275,
            8: 4380,
            12: 102802,
            29: 13909,
            37: 29959,
            45: 23100,
        },
        (7, 1975, 7): {4: 4806, 12: 52035, 21: 5746, 33: 4524, 39: 9894, 46: 229},
        (7, 1978, 7): {
            0: 40028,
            6: 23480,
            7: 90881,
            15: 389366,
            21: 13780,
            35: 7995,
            49: 17927,
        },
        (7, 1986, 5): {20: 37, 21: 1, 27: 2},
        (7, 1987, 7): {
            3: 5130,
            6: 28804,
            19: 3168,
            22: 4211,
            24: 370,
            27: 37647,
            30: 12708,
            31: 4365,
        },
        (7, 1988, 6): {6: 551, 18: 45, 20: 365, 22: 34, 27: 88, 34: 61, 35: 14},
        (7, 1988, 7): {0: 15, 6: 206, 22: 10, 34: 25},
        (7, 1989, 5): {0: 29, 1: 3, 4: 8, 11: 24, 20: 1256, 31: 96},
        (7, 1990, 7): {16: 18, 20: 60, 21: 6, 27: 25, 28: 5, 31: 6},
        (7, 1991, 5): {16: 4, 20: 260, 21: 3, 27: 3, 28: 3},
        (7, 1991, 6): {3: 2, 18: 180, 20: 865, 24: 87, 27: 45, 28: 135},
        (7, 1991, 7): {16: 20, 20: 121, 21: 10, 27: 36, 28: 10, 32: 3},
        (7, 1992, 7): {
            0: 16430,
            3: 559,
            15: 219269,
            20: 495035,
            21: 29930,
            26: 59787,
            27: 195690,
            34: 20904,
            37: 91308,
        },
        (7, 1993, 6): {
            2: 24850,
            4: 42185,
            6: 5651,
            20: 362230,
            21: 4910,
            27: 230555,
            28: 41265,
        },
        (7, 1993, 7): {1: 12, 11: 48, 20: 275, 21: 30, 28: 42, 34: 33},
        (7, 2014, 5): {0: 56, 4: 29, 20: 1360, 23: 30, 30: 228},
        (7, 2014, 6): {8: 122, 13: 6, 20: 95, 25: 32, 33: 12},
        (7, 2015, 7): {20: 60, 21: 6, 27: 25, 28: 5, 35: 6, 40: 18},
        (7, 2016, 5): {1: 4, 6: 5, 27: 8, 32: 4},
        (7, 2016, 6): {1: 3, 20: 11, 27: 6, 30: 3},
        (7, 2016, 7): {16: 3, 20: 22, 24: 3, 31: 3},
        (7, 2017, 7): {16: 4, 20: 15, 21: 2, 31: 8},
        (7, 2018, 6): {20: 693, 21: 5, 27: 353, 28: 5, 33: 184},
        (7, 2018, 7): {16: 33, 20: 1012, 21: 93, 26: 150, 27: 120, 31: 93},
        (7, 2033, 6): {15: 12, 20: 77, 22: 12, 27: 18, 33: 9},
        (7, 2033, 7): {20: 44, 24: 3, 26: 6, 27: 9, 30: 3, 33: 3},
        (7, 2034, 5): {17: 2, 20: 98, 21: 1, 27: 1, 28: 1},
        (7, 2038, 6): {4: 550, 20: 9911, 21: 143, 27: 211, 28: 163, 30: 88},
        (7, 2038, 7): {4: 550, 20: 9911, 21: 143, 27: 211, 28: 163, 30: 88},
        (7, 2080, 7): {1: 69, 11: 1669, 21: 9, 32: 207, 49: 519},
        (7, 2083, 7): {6: 3555, 7: 35528, 15: 224668, 23: 10385, 33: 1647, 50: 26116},
        (7, 2090, 5): {6: 7, 15: 9, 24: 4, 27: 8, 36: 4},
        (7, 2090, 6): {2: 20, 18: 16, 24: 1, 25: 5, 27: 40, 28: 32},
        (7, 2091, 7): {0: 125, 1: 67, 21: 30, 27: 195, 28: 255, 37: 33},
        (7, 2092, 5): {4: 20, 20: 670, 24: 27, 27: 51, 28: 39},
        (7, 2092, 6): {2: 2, 7: 113, 9: 10, 15: 1, 24: 8, 27: 13, 32: 9},
        (7, 2092, 7): {0: 3, 22: 2, 28: 5},
        (7, 2093, 7): {0: 2400, 19: 1452, 21: 450, 27: 3671, 28: 3889, 36: 144},
        (7, 2094, 7): {18: 11, 24: 6, 34: 9},
        (7, 2109, 7): {1: 5, 11: 51, 13: 7, 24: 8, 27: 7, 31: 13},
        (7, 2114, 6, 28, 1): {6: 91, 9: 561, 20: 8866, 21: 121, 27: 78, 30: 143},
        (7, 2114, 7): {17: 442, 21: 43, 22: 100, 27: 260},
        (7, 2130, 7): {11: 793, 18: 172, 21: 90, 35: 28},
        (7, 2133, 7): {23: 3, 50: 8},
        (7, 2146, 7, 28, 1): {6: 11, 19: 1, 22: 11, 29: 9},
        (7, 2235, 7): {2: 104, 20: 220, 22: 29, 39: 7, 49: 215},
        (7, 2239, 7): {
            0: 521348,
            5: 108124,
            18: 2153742,
            20: 429116,
            26: 268620,
            36: 695688,
            45: 32816,
            46: 152864,
            48: 441759,
            51: 256391,
            52: 29834,
        },
        (7, 2252, 7): {9: 179, 18: 5893, 21: 66, 32: 150, 33: 236, 35: 397, 44: 132},
        (7, 2263, 7): {18: 167, 33: 15, 51: 3},
        (7, 2264, 7): {
            0: 38435,
            5: 3431,
            11: 57088,
            15: 33498,
            18: 358003,
            35: 8739,
            39: 10664,
            49: 83278,
        },
        (7, 2270, 7): {12: 314, 19: 504, 33: 165, 37: 47, 44: 31, 49: 315},
        (7, 2271, 7): {12: 62, 15: 220, 18: 3307, 22: 372, 33: 140, 36: 182},
        (7, 2286, 7): {6: 20, 15: 2971, 22: 256, 40: 208},
        (7, 2290, 7): {6: 88, 18: 886, 22: 125, 40: 66, 41: 2, 52: 105},
        (7, 2298, 7): {3: 51, 10: 94, 21: 12, 33: 82, 50: 59},
        (7, 2299, 7): {3: 161, 18: 510, 33: 147, 36: 42, 48: 70},
        (7, 2305, 7): {4: 27, 33: 70, 47: 159, 51: 83},
        (7, 2306, 7): {3: 161, 18: 187, 19: 323, 33: 147, 35: 42, 48: 70},
        (7, 2311, 7): {4: 98, 6: 59, 8: 100, 15: 75, 25: 14},
        (7, 2315, 7): {5: 49, 6: 184, 24: 175, 41: 136, 53: 208},
        (7, 2321, 7): {4: 11, 21: 2, 33: 9},
        (7, 2322, 7): {4: 160, 33: 378, 41: 731, 45: 70, 51: 484},
        (7, 2356, 7): {
            6: 5133,
            15: 51491,
            18: 12798,
            20: 13125,
            22: 1998,
            38: 2985,
            52: 1661,
        },
        (7, 2360, 7): {8: 3, 54: 7},
        (7, 2362, 7): {25: 2, 52: 35},
        (7, 2376, 7): {8: 21, 28: 11, 37: 73, 52: 77},
        (7, 2380, 7): {25: 2, 52: 35},
        (7, 2382, 7): {4: 748, 9: 575, 16: 6138, 24: 1170, 49: 75, 52: 1449, 53: 2178},
        (7, 2386, 7): {4: 93, 12: 720, 15: 39921, 35: 843, 51: 803, 54: 1375},
        (7, 2390, 7): {0: 1470, 15: 18733, 26: 1365, 46: 2665, 52: 2210, 55: 3575},
        (7, 2392, 7): {0: 270, 6: 45, 15: 2199, 18: 440, 36: 495, 55: 165},
        (7, 2394, 7): {36: 6, 40: 5, 43: 6, 52: 9, 53: 15},
        (7, 2396, 7): {11: 4, 21: 12, 22: 23, 46: 63, 52: 54, 54: 81},
        (7, 2397, 7): {27: 45, 37: 21, 44: 11, 55: 44},
        (7, 2398, 3): {5: 1, 26: 6, 27: 4},
        (7, 2398, 4): {0: 1, 26: 10},
        (7, 2398, 5): {0: 1, 26: 10},
        (7, 2398, 6): {0: 1, 36: 10},
        (7, 2398, 7): {2: 1, 20: 16, 21: 10},
        (7, 2433, 7): {25: 45, 46: 745, 49: 2225, 54: 1446, 55: 9},
        (7, 2453, 7): {18: 76, 24: 75, 46: 389, 52: 32, 53: 109, 55: 15},
        (7, 2463, 7): {
            1: 76153,
            21: 48120,
            22: 137127,
            24: 28584,
            36: 122541,
            43: 56476,
            46: 1720532,
            52: 287256,
            53: 385020,
        },
        (7, 2467, 7): {6: 5, 21: 5, 36: 1, 46: 10, 47: 4, 55: 5},
        (7, 2468, 7): {22: 4, 23: 21, 36: 30, 46: 25, 49: 6, 52: 14, 55: 25},
        (7, 2469, 7): {21: 125, 36: 139, 38: 11, 46: 280, 54: 70},
    }
)


def choose(key, tests):
    if key not in witnesses:
        return None
    return [witnesses[key].get(i, 0) for i in range(len(tests))]


def block_data(rays, ids):
    # Each internal row has first sign positive. The sums over outside signs
    # are integer linear forms on the input cone.
    n = len(rays)
    m = len(ids)
    assert n in (5, 6, 7) and len(rays[0]) == n + 1
    assert m in (4, 5, 6) and (n < 7 or m <= 5)
    for s in signs(n):
        Y = [dot(s, r[:-1]) for r in rays]
        t = [r[-1] for r in rays]
        assert (
            all(abs(v) <= w for v, w in zip(Y, t))
            or all(v >= w for v, w in zip(Y, t))
            or all(-v >= w for v, w in zip(Y, t))
        )
    W = [[r[i] for r in rays] for i in ids]
    U = [[r[i] for r in rays] for i in range(n) if i not in ids]
    t = [r[-1] for r in rays]
    outside = [
        [dot(s, x) for x in zip(*U)] if U else [0] * n
        for s in itertools.product((1, -1), repeat=len(U))
    ]
    G = []
    candidates = set(range(n))
    for k in range(1 << (m - 1)):
        row = [1] + [(-1) ** ((k >> j) & 1) for j in range(m - 1)]
        y = [dot(row, x) for x in zip(*W)]
        if m == n and all(abs(a) <= b for a, b in zip(y, t)):
            G.append([-1] * n)
            continue
        assert min(y) >= 0 or max(y) <= 0
        candidates &= {j for j, b in enumerate(y) if b}
        g = [
            sum(min(t[j], max(-t[j], abs(y[j]) + r[j])) for r in outside)
            for j in range(n)
        ]
        assert min(g) >= 0
        G.append(g)
    assert candidates
    k = max(
        sorted(candidates),
        key=lambda j: min(abs(dot(s, [w[j] for w in W])) for s in signs(m)),
    )
    for v in W + G:
        v[k], v[-1] = v[-1], v[k]
    return " ".join(map(str, [n, m] + [x for v in W + G for x in v]))


# Entries label zero-based amplitudes, preceded implicitly by amplitude zero.
choices = "134 135 234 123 123 123 123 123 123 125 125 124 124 123 123 123 145 145 134 134 123 123 123 123 345 234 1234 1234".split()
order = [
    27,
    28,
    24,
    23,
    16,
    15,
    9,
    4,
    8,
    7,
    13,
    22,
    14,
    12,
    20,
    21,
    19,
    2,
    1,
    5,
    10,
    17,
    3,
    6,
    11,
    18,
    25,
    26,
]


def main():
    if not __debug__:
        raise RuntimeError("Run without Python optimization")
    faces = check()
    assert len(faces) == 35
    data = []
    for f in faces[:7]:
        data.append(block_data(f, list(range(len(f)))))
    for f, j in zip(faces[7:], order):
        assert len(f) == 7 and len(f[0]) == 8
        ids = [0] + [int(s) for s in choices[j - 1]]
        if j != 28:
            data.append(block_data(f, ids))
            continue
        # Split twice on sums of two columns.
        f = list(f)
        for i in (1, 2):
            other = f.copy()
            other[0] = tuple(a + b for a, b in zip(f[0], f[i]))
            data.append(block_data(other, ids))
            f[i] = other[0]
        witnesses["last"] = {20: 141, 21: 6, 24: 1, 27: 5, 30: 3}
        assert certify("last", f, 7)
    assert len(data) == 36
    subprocess.run([sys.argv[1]], input="\n".join(data) + "\n", text=True, check=True)
    print("All cells verified.")


if __name__ == "__main__":
    main()

```
