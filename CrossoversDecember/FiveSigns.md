# Hanner's inequality for five Rademacher signs

## Theorem

Let $1\le p<\infty$, let $H$ be a real or complex Hilbert space, and let $f_1,\ldots,f_5\in L^p(\mu;H)$. For independent uniform signs $\varepsilon_i$,

$$
 \mathbb E\left\|\sum_{i=1}^5\varepsilon_i f_i\right\|_p^p
 \ \ge\ 
 \mathbb E\left|\sum_{i=1}^5\varepsilon_i\|f_i\|_p\right|^p
 \quad (1\le p\le2).
$$

The inequality reverses for $2\le p<\infty$. For $1<p<\infty$, $p\ne 2$, equality holds exactly when the nonzero functions, divided by their respective $L^p$ norms, agree up to pointwise real signs almost everywhere. The zero family is included.

This answers the five-function case of the real-sign comparison discussed by [Jenkins and Tkocz](https://arxiv.org/abs/2207.09122). On a one-point space it also gives the five-vector comparison in [Pinelis's dimension-reduction question](https://mathoverflow.net/questions/212246/dimension-reduction-for-low-order-moments-of-rademacher-weighted-sums-of-vectors) for $1\le p\le2$. Fewer than five summands are allowed by padding with zeros.

The proof is computer-assisted. A stronger matrix statement separates every power of a shift parameter before taking determinants. This leaves four polynomial variables after homogeneity. The finite certificate uses integer arithmetic and is supplied in the source appendix below. The method here does not establish the unrestricted comparison for longer lists.

## Shifted reciprocal lemma

Put $a_i\ge0$, $S=\sum_i a_i\varepsilon_i$ and for a real vector $z$ put

$$
 B=\sum_i a_i z_i\varepsilon_i,\quad C=\sum_i a_i z_i^2\varepsilon_i,
 \qquad Q(g)=\mathbb E[(SC-B^2)g(|S|)].
$$

Expanding gives

$$
 Q(g)=\sum_{i<j}a_i a_j(z_i-z_j)^2\mathbb E[\varepsilon_i\varepsilon_j g(|S|)].
$$

In particular $Q(1)=0$. We prove $Q(s\mapsto -1/(t+s))\ge0$ for every $t>0$.

Let $\Sigma$ contain the sixteen sign rows with first entry positive and put $d_\sigma=|\sigma\cdot a|$. After multiplying by $16\prod_\sigma(t+d_\sigma)$, the quadratic form is the Laplacian with edge weights

$$
 -a_i a_j\sum_{\sigma\in\Sigma}\sigma_i\sigma_j
             \prod_{\tau\ne\sigma}(t+d_\tau).
$$

Indeed opposite signs give the same summand. For $0\le h\le14$ define

$$
 c_{ij,h}=\sum_{\sigma\in\Sigma}\sigma_i\sigma_j
       e_{15-h}\big((d_\tau)_{\tau\ne\sigma}\big),
$$

where $e_r$ is elementary symmetric. The coefficient for $h=15$ vanishes by sign orthogonality. The coefficient of $t^h$ is the Laplacian with weights $-a_i a_j c_{ij,h}$. Each of these fifteen coefficient matrices is positive semidefinite.

Here is the finite verification of the last assertion. Order the amplitudes decreasingly, subtract $z_1$ from every $z_i$ and delete row and column 1. Divide each remaining row $i$ by $a_i$ in the interior. The resulting matrix $K_h$ has entries

$$
 K_{ij}=a_j c_{ij,h}\quad(i\ne j),\qquad
 K_{ii}=-\sum_{j\ne i} a_j c_{ij,h},
$$

where the diagonal sum includes $j=1$. Only the original symmetric matrix is tested for definiteness. Its leading minors differ from those of $K_h$ by positive row factors.

### Covering by cones

Start with the five columns $(1,0,0,0,0)^T,(1,1,0,0,0)^T,\ldots,(1,1,1,1,1)^T$. They generate the ordered cone by consecutive differences. If a sign row takes values $s_i<0<s_j$ on columns $R_i,R_j$, insert the primitive integer ray $r$ along $s_j R_i-s_i R_j$. Take both cones, replacing either $R_i$ or $R_j$ by $r$. Their union is the original cone, since a nonnegative combination of the two columns can be reduced along $r$ until one coefficient is zero. Each replacement preserves independence. Among available choices take the lexicographic minimum of

$$
 (\max r,\ \textstyle\sum r_i,\ i,\ j,\ r).
$$

Continue until every signed sum has constant weak sign. On the resulting cone whose ordered columns are

$$
 (3,1,1,1,0),\ (1,1,0,0,0),\ (2,1,1,0,0),\ (1,1,1,1,0),\ (2,1,1,1,1)
$$

split once more between columns 1 and 4 at $(2,1,1,1,0)$, half their sum. The recursion terminates with 15 cells.

On each cell write $a=Rx$ with $x_i\ge0$. Then every $d_\sigma$ is linear. The leading minors of $K_h$ of orders $k=1,\ldots,4$ are homogeneous polynomials of degree $d=k(16-h)$. For every cell, $h$ and $k$, their ordinary monomial coefficients are nonnegative and at least one is positive. The arithmetic for this finite assertion is given below. Thus on the open cell Sylvester's criterion gives positive definiteness of the original reduced matrix. Continuity gives positive semidefiniteness on all boundaries including zero amplitudes. This proves the lemma.

### Reproducible integer calculation

Save the appendix as FiveSigns.cpp. Compile it with a 64-bit GCC supporting unsigned 128-bit integers, for example with `g++ -O3 -std=c++17 FiveSigns.cpp -o five`, and run the resulting program. It checks 900 polynomials. The calculation gives 60,026,970 strictly positive coefficients among 66,534,705 nonnegative coefficients.

For clarity, the calculation can also be specified independently of machine representation.

1. Set $x_5=1$. The remaining monomials of total degree at most $d$ correspond bijectively to the original monomials by homogeneity. Evaluate on every nonnegative integer quadruple of sum at most $d$. At each point form all sixteen absolute values. Compute $e_j$ by multiplying $\prod_\sigma(1+d_\sigma u)$ and obtain the coefficients omitting $\sigma$ by $p_0=1$, $p_j=e_j-d_\sigma p_{j-1}$. The four successive sum and difference stages of the Walsh transform give the sums weighted by sign products. Construct $K_h$ as above and take the required minor by cofactor expansion on its last row.
2. On each coordinate line of length $l+1$, indexed $0,\ldots,l$, for $j=1,\ldots,l$ replace entries $b_k$ in decreasing order $k=l,\ldots,j$ by $(b_k-b_{k-1})/j$. Do this in all four coordinates before converting back to powers. The resulting entry indexed by $\alpha$ is the mixed forward difference of order $\alpha$ at zero divided by $\prod_i\alpha_i!$. Every required subgrid lies inside the simplex. By the Newton formula these are the coefficients in the products of falling factorials. They are integers, since powers expand integrally in falling factorials by $x(x)_j=(x)_{j+1}+j(x)_j$. The same reasoning at translated integer origins gives integrality of all intermediate divisions.
3. Convert back one variable at a time. In each line run $j=l-1,\ldots,1$, replacing $b_k$ by $b_k-jb_{k+1}$ for $k=j,\ldots,l-1$ in increasing order. This is nested multiplication by $x-j$ in the Newton expansion, with the last factor $x$ implicit in the indexing. Check every coefficient and the nonvanishing of each polynomial.

The source uses the following size bounds. It checks that the sum of the entries of each column is at most 16 and the sum over all columns at most 54. At any evaluation point the sum of the amplitudes is at most $16\cdot65=1040$. Thus individual matrix entries have absolute value at most

$$
 16\binom{15}{7}1040^{16}<2^{191}.
$$

The preliminary operations through construction of $K_h$ use residues modulo $2^{192}$ and the entries therefore lift uniquely as signed integers. Determinants and interpolation use residues modulo $2^{512}$. Dividing by $j$ loses $v_2(j)$ bits of precision, by shifting out that power of two and dividing by the remaining odd factor, which is a unit. The routine divides by an odd number one word at a time using its inverse modulo $2^{64}$ and carrying the high word of each product. At Newton index $\alpha$ at most $\sum_i v_2(\alpha_i!)\le v_2(64!)=63$ bits have been lost. Conversion back uses only integral operations. In particular the low 448 bits are correct.

For the final sign lift, replace each linear form by the sum of the absolute values of its coefficients. The sum for any $d_\sigma$ is at most 54, as is the sum for all amplitudes together. The coefficient sum in absolute value of any determinant is bounded by

$$
 24\left(16\binom{15}{7}54^{16}\right)^4 < 2^{447}.
$$

Thus the signed 448-bit check decides the actual integer signs.

## From the shift to powers

For $-1<q<0$, integrating $-1/(s+t)$ against $t^q\,dt$ on $(0,\infty)$ gives a positive multiple of $-s^q$ when $s>0$. For $0<q<1$, integrate $s/(s+t)$ against $t^{q-1}\,dt$ to obtain a positive multiple of $s^q$. Both follow by $t=su$. In the second case use $s/(s+t)=1-t/(s+t)$. Thus $Q(s^q)\le0$ in the first case and $Q(s^q)\ge0$ in the second whenever all signed sums are nonzero. The same conclusions hold with zero terms omitted if $S=0$ implies $B=0$.

Both signs are strict whenever $z$ varies on the positive support, subject to that same zero convention. Indeed for $q\ge1$, conditioning on signs other than $i,j$ gives nonnegative edge coefficients by the mixed symmetric difference of the convex function $|s|^q$. For $q=1$ the edge is strictly positive when $a_i,a_j>0$ and the remaining signed sum has absolute value less than $a_i+a_j$ with positive probability. This holds on every edge from a largest amplitude to another positive one. Choose signs successively opposing the current residual to keep its magnitude at most the largest amplitude among the other summands. For $q>1$ strict convexity suffices. Consequently $Q(s)>0$ for nonconstant $z$ on the support, and

$$
 \lim_{t\to\infty}t^2 Q(s\mapsto-1/(s+t))=Q(s)>0
$$

by $Q(1)=0$. This gives strictness also in both integral arguments.

## Curvature, Jensen and equality

For $x_i\ge0$ put $F_p(x)=\mathbb E|\sum_i\varepsilon_i x_i^{1/p}|^p$. Along a line $x+uy$ in the positive orthant, at $u=0$ set $a_i=x_i^{1/p}$ and $z_i=y_i/x_i$. The amplitude derivatives are $a_i z_i/p$ and $-(p-1)a_i z_i^2/p^2$. At a regular point,

$$
 \frac{d^2}{du^2}F_p(x+uy)\bigg|_{u=0}
   =-\frac{p-1}{p} Q(s\mapsto s^{p-2}).
$$

On a line segment discard coordinates zero throughout. Each signed sum is analytic in the relative interior. Identically vanishing sums have $S=B=0$ along the segment and contribute zero to the formula with the convention above. The other zeros are isolated and finite on compact interior subsegments. For $p>1$ the first derivative is continuous even across these zeros. The curvature signs thus give convexity for $1<p<2$ and concavity for $p>2$, with strictness on nontrivial segments of $\sum x_i=1$ since $z$ cannot then be constant. Continuity extends this to the endpoints. At $p=1$ convexity is immediate and at $p=2$ the function is linear.

For real functions let $w=\sum_i |f_i|^p$, $W=\int w$. Unless $W=0$, use the probability measure with density $w/W$ and the simplex vector $X_i=|f_i|^p/w$ where $w>0$. Sign symmetry and homogeneity make the two sides $W\mathbb E F_p(X)$ and $W F_p(\mathbb E X)$. Jensen proves the theorem and strictness gives the equality condition for real functions.

Finally regard $H$ as real and at each point take a centered Gaussian vector with covariance the real Gram matrix of the five values. It can be realized measurably by the positive matrix square root applied to a standard five-dimensional Gaussian on an auxiliary probability space. Each signed sum of these scalar functions has conditional absolute $p$-moment equal to the corresponding Hilbert norm to the power $p$ times a common positive constant. Applying the real result on the product space proves the Hilbert case. One can restrict to the sigma-finite union of the supports of the functions. Equality requires that each pair of normalized scalar projections have equal absolute value almost surely. Their sum or difference must vanish with positive conditional probability, so at least one of these centered Gaussian variables has zero conditional variance. The normalized Hilbert vectors therefore agree up to sign at almost every point. The converse follows immediately from sign symmetry.

## Source appendix

```cpp
// Exact coefficient check for the five-sign shifted reciprocal inequality.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <tuple>
#include <vector>
using namespace std;
using u = uint64_t;
using w = unsigned __int128;
void require(bool ok) {
  if (!ok)
    throw runtime_error("certificate failed");
}
// Unsigned residues modulo 2^(64 N), low word first.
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
  template <int M> Z<M> extend() const {
    Z<M> c;
    for (int i = 0; i < M; i++)
      c.a[i] = i < N ? a[i] : -(a[N - 1] >> 63);
    return c;
  }
};
using S = Z<3>;
using V = Z<8>;
template <int n, int m> V prod(Z<n> x, Z<m> y) {
  auto a = x.template extend<8>(), b = y.template extend<8>();
  V c;
  for (int i = 0; i < 8; i++) {
    w carry = 0;
    for (int j = 0; j + i < 8; j++) {
      carry += w(a.a[i]) * b.a[j] + c.a[i + j];
      c.a[i + j] = u(carry);
      carry >>= 64;
    }
  }
  return c;
}
// Lexicographic indexing on the lattice simplex.
int choose[70][5];
int index4(int d, array<int, 4> x) {
  int b = 0;
  for (int i = 0; i < 4; i++) {
    b += choose[d + 4 - i][4 - i];
    d -= x[i];
    b -= choose[d + 4 - i][4 - i];
  }
  return b;
}
template <class F> void walk(int d, F f) {
  array<int, 4> x{};
  for (x[0] = 0; x[0] <= d; x[0]++)
    for (x[1] = 0; x[1] <= d - x[0]; x[1]++)
      for (x[2] = 0; x[2] <= d - x[0] - x[1]; x[2]++)
        for (x[3] = 0; x[3] <= d - x[0] - x[1] - x[2]; x[3]++)
          f(x);
}
int shift2[70];
u invodd[70];
// Divide by the odd part of j modulo 2^512, solving one word at a time.
V divide(V a, int j) {
  V b;
  u c = 0, d = j >> shift2[j];
  for (int i = 0; i < 8; i++) {
    b.a[i] = (a.a[i] - c) * invodd[j];
    c = u((w(b.a[i]) * d + c) >> 64);
  }
  return b;
}
// First take all four divided differences. Then convert falling factorials to
// powers.
void interpolate(vector<V> &data, int d) {
  for (int pass = 0; pass < 2; pass++)
    for (int axis = 0; axis < 4; axis++)
      walk(d, [&](array<int, 4> x) {
        if (x[axis])
          return;
        int l = d - accumulate(x.begin(), x.end(), 0);
        int ids[70];
        V a[70];
        for (int j = 0; j <= l; j++) {
          x[axis] = j;
          ids[j] = index4(d, x);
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
int signrow[16][5], A[5][5];
vector<V> table[15][5];
constexpr int maxj = 14;
void evaluate(array<int, 4> x) {
  int sum = accumulate(x.begin(), x.end(), 0);
  int a[5], D[16];
  S e[17]{};
  e[0] = 1;
  for (int i = 0; i < 5; i++)
    a[i] = inner_product(x.begin(), x.end(), A[i], A[i][4]);
  for (int s = 0; s < 16; s++) {
    int d = D[s] = abs(inner_product(a, a + 5, signrow[s], 0));
    for (int j = s + 1; j >= 1; j--)
      e[j] = e[j] + e[j - 1] * d;
  }
  // Synthetic division leaves the elementary symmetric functions omitting row
  // s.
  S p[16][16]{};
  for (int s = 0; s < 16; s++) {
    p[s][0] = 1;
    for (int j = 1; j <= 15; j++)
      p[s][j] = e[j] - p[s][j - 1] * D[s];
  }
  for (int h = 0; h <= maxj; h++) {
    if (sum > 4 * (16 - h))
      continue;
    // Walsh transform extracts pairwise sign sums.
    S q[16];
    for (int i = 0; i < 16; i++)
      q[i] = p[i][15 - h];
    for (int k = 1; k < 16; k *= 2)
      for (int i = 0; i < 16; i++)
        if (!(i & k)) {
          S u = q[i], v = q[i + k];
          q[i] = u + v;
          q[i + k] = u - v;
        }
    S B[4][4]{};
    for (int i = 1; i < 5; i++)
      for (int j = 0; j < 5; j++)
        if (i != j) {
          S v = q[(1 << (i - 1)) ^ (j ? 1 << (j - 1) : 0)] * a[j];
          B[i - 1][i - 1] = B[i - 1][i - 1] - v;
          if (j)
            B[i - 1][j - 1] = v;
        }
    V F[16]{};
    F[0] = 1;
    for (int r = 0; r < 4; r++) {
      // F[m] is the minor on the initial rows with column set m.
      for (int m = 1; m < 16; m++)
        if (__builtin_popcount(m) == r + 1) {
          int z = r;
          for (int k = 0; k < 4; k++)
            if (m >> k & 1) {
              V v = prod(F[m ^ (1 << k)], B[r][k]);
              F[m] = z-- % 2 ? F[m] - v : F[m] + v;
            }
        }
      int d = (r + 1) * (16 - h);
      if (sum <= d)
        table[h][r + 1][index4(d, x)] = F[(2 << r) - 1];
    }
  }
}
void setup() {
  for (int s = 0; s < 16; s++)
    for (int i = 0; i < 5; i++)
      signrow[s][i] = i && (s >> (i - 1) & 1) ? -1 : 1;
  for (int i = 0; i < 70; i++) {
    choose[i][0] = 1;
    for (int j = 1; j <= 4; j++)
      choose[i][j] = i ? choose[i - 1][j] + choose[i - 1][j - 1] : 0;
    if (i) {
      shift2[i] = __builtin_ctz(i);
      u d = i >> shift2[i], r = 1;
      for (int j = 0; j < 6; j++)
        r *= 2 - d * r;
      invodd[i] = r;
    }
  }
}
using Ray = array<int, 5>;
using Cone = array<Ray, 5>;
int cells = 0;
uint64_t coefficients = 0, positive = 0;
void check(const Cone &R) {
  int total = 0;
  for (int j = 0; j < 5; j++) {
    int weight = 0;
    for (int i = 0; i < 5; i++) {
      A[i][j] = R[j][i];
      require(A[i][j] >= 0);
      weight += A[i][j];
    }
    require(weight <= 16);
    total += weight;
  }
  require(total <= 54);
  for (auto &row : signrow) {
    int lo = 0, hi = 0;
    for (auto &ray : R) {
      int v = inner_product(ray.begin(), ray.end(), row, 0);
      lo = min(lo, v);
      hi = max(hi, v);
    }
    require(!lo || !hi);
  }
  for (int h = 0; h <= maxj; h++)
    for (int k = 1; k <= 4; k++)
      table[h][k].assign(choose[k * (16 - h) + 4][4], V{});
  walk(64, evaluate);
  for (int h = 0; h <= maxj; h++)
    for (int k = 1; k <= 4; k++) {
      int d = k * (16 - h);
      auto &t = table[h][k];
      interpolate(t, d);
      uint64_t count = 0;
      for (auto &v : t) {
        require(!(v.a[6] >> 63));
        if (any_of(v.a, v.a + 7, [](u x) { return x; }))
          count++;
      }
      require(count > 0);
      positive += count;
      coefficients += t.size();
    }
  cout << "Verified cell " << ++cells << endl;
}
// Split a cone at a primitive ray between two of its generators.
void cover(const Cone &R) {
  using Candidate = tuple<int, int, int, int, Ray>;
  vector<Candidate> options;
  for (auto &row : signrow) {
    Ray s;
    for (int i = 0; i < 5; i++)
      s[i] = inner_product(R[i].begin(), R[i].end(), row, 0);
    for (int i = 0; i < 5; i++)
      if (s[i] < 0)
        for (int j = 0; j < 5; j++)
          if (s[j] > 0) {
            Ray r;
            int g = 0;
            for (int k = 0; k < 5; k++) {
              r[k] = s[j] * R[i][k] - s[i] * R[j][k];
              g = gcd(g, r[k]);
            }
            for (int &v : r)
              v /= g;
            options.emplace_back(*max_element(r.begin(), r.end()),
                                 accumulate(r.begin(), r.end(), 0), i, j, r);
          }
  }
  if (!options.empty()) {
    auto [height, mass, i, j, r] = *min_element(options.begin(), options.end());
    for (int id : {i, j}) {
      Cone Q = R;
      Q[id] = r;
      cover(Q);
    }
    return;
  }
  const Cone special = {Ray{3, 1, 1, 1, 0}, Ray{1, 1, 0, 0, 0},
                        Ray{2, 1, 1, 0, 0}, Ray{1, 1, 1, 1, 0},
                        Ray{2, 1, 1, 1, 1}};
  if (R == special) {
    for (int id : {0, 3}) {
      Cone Q = R;
      Q[id] = Ray{2, 1, 1, 1, 0};
      check(Q);
    }
  } else
    check(R);
}
int main() {
  setup();
  Cone R{};
  for (int j = 0; j < 5; j++)
    for (int i = 0; i <= j; i++)
      R[j][i] = 1;
  cover(R);
  require(cells == 15);
  cout << positive << " strictly positive among " << coefficients
       << " nonnegative coefficients." << endl;
}


```
