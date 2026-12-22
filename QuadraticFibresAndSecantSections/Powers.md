# Rank thresholds recover entire sequences of ideal powers

Work over the complex numbers. All ideals below are actual ideal pullbacks, without taking radicals. The rank convention allows limits. We use the octic construction of [Geometry](Geometry.md), Theorems 2 and 3. First we prove an abstract result explaining why the scheme structure is forced even when the given rank formula is only numerical.

## 1. A rigidity theorem for matrix families

Let $X$ be a spanning cone in a vector space $V$ and let $\sigma_s(X)$ be the closure of sums of $s$ elements, with $\sigma_0=\{0\}$. Let $D:V\to\operatorname{Mat}$ be linear and have rank at most one on $X$. Let $B$ be a generic rectangular matrix of independent variables with smaller side $p$. Write $I_j(B)$ for its minor ideal, with $I_0=(1)$ and $I_j=0$ for $j>p$.

**Theorem 1.** Suppose an affine-linear family $\phi(B)$ satisfies

* $D(\phi(B))$ is equivalent over the polynomial ring to an identity of size $h$ and $k\ge1$ copies of $B$ or its transpose in block sum, up to zero padding.
* $\phi(B)\in\sigma_{h+k\operatorname{rank}B}(X)$ at every complex matrix.

For every $l\ge1$, write $l=kq+b$ with $0\le b<k$. Then

$$
 \phi^* I(\sigma_{h+l-1}(X))
 = I_{h+l}(D(\phi(B))) = I_q(B)^{k-b} I_{q+1}(B)^b .
$$

A factor of exponent zero means the unit ideal. Consequently any polynomial substitution into the matrix entries preserves these equalities of generated ideals, even over a nonreduced algebra.

**Proof.** For $l>kp$ the statement follows from the hypotheses. Otherwise take a polynomial $P$ vanishing on the indicated secant. At any $v\in\sigma_a(X)$ with $a\le h+l-1$, all its derivatives of order at most $h+l-1-a$ vanish. Indeed for $j$ at most this number the polynomial

$$
 P(v+t_1 x_1+\cdots+t_j x_j)
$$

vanishes identically for arbitrary $x_i\in X$ by closure. The mixed coefficient is multilinear in the directions and hence vanishes for all directions since $X$ spans. This includes the constant coefficient.

At matrices of rank $i$ with $ki<l$, the pullback therefore vanishes to order at least $l-ki$. Equivalently it lies in the symbolic power $I_{i+1}(B)^{(l-ki)}$. To see the inclusion directly, invert a leading $i$-minor and use the entries of the complementary Schur block as transverse coordinates. At zero Schur block all coefficients of transverse degree less than $l-ki$ vanish for every choice of the other entries in the chart. They vanish identically, so localization at the generic rank-$i$ point gives the claimed power. For $i=0$ use the origin. Here we use the classical primality of generic determinantal ideals.

We use the characteristic-zero product theorem of De Concini, Eisenbud and Procesi, as presented in [Bruns and Conca, Gröbner bases and determinantal ideals, the product decomposition for generic minors](https://www.home.uni-osnabrueck.de/wbruns/brunsw/pdf-article/BrunsConca_2003.pdf). A product of minor ideals of sizes $a_j$ on a generic matrix is the intersection over $i=0,\ldots,p-1$ of the symbolic powers of $I_{i+1}$ with exponents $\sum_j\max(a_j-i,0)$. For $k-b$ sizes $q$ and $b$ sizes $q+1$ these exponents are exactly $\max(l-ki,0)$. This proves containment of the secant pullback in the asserted product.

Conversely every product of minors of those sizes is a minor in the block matrix using the identity pivots and those minors on distinct copies. Thus the product is contained in the flattening ideal. The flattening minors vanish on the secant by subadditivity and closure, proving the opposite inclusion. The substitution statement follows by applying a ring homomorphism to the equalities and extending ideals. In particular no assertion that symbolic powers commute with substitution is needed.

## 2. Simultaneous ordinary and symmetric sections

**Theorem 2.** For any finite rectangular polynomial matrix $M(t)$ of positive sizes and any positive even $k$, there is an affine-linear embedding of parameter space by concise octics and an offset $h$ such that for **every** $l\ge1$ the rank threshold $h+l-1$ cuts out

$$
 I_q(M)^{k-b} I_{q+1}(M)^b,\qquad l=kq+b,\quad 0\le b<k.
$$

This holds for the reduced octic Veronese secants, the reduced eight-slot Segre secants on the same polarized forms and the middle catalecticant minor schemes.

**Proof.** Use first an independent generic matrix $L$ in the quartic construction of Geometry, repeated $k/2$ times in a single block diagonal input matrix at order two. The auxiliary sets in that construction depend only on sizes. The derivative blocks away from order two are constant up to equivalence and the center contains $k/2$ copies of each orientation. Multiplication by the fourth power of the extra letter places all derivative matrices on the middle diagonal up to invertible changes and zeros. Consequently its identity block has a constant size $h_0$ and the remaining nonzero blocks give $k$ copies of $L$ up to transpose. Smoothability gives the matching numerical upper bound as in Geometry. Apply Theorem 1 on the symmetric space using pure powers, and on the ordinary tensor space using pure tensors. Ordinary middle flattening on symmetric inputs differs from the catalecticant only by constant basis changes, nonzero scalar factors and zeros.

Now linearize $M$ to an affine-linear matrix $L(t)$ equivalent to $I_c\oplus M$, including the injectivity blocks in Geometry. Substitute this matrix in the result for $L$ and use $h=h_0+kc$. For each $j\ge0$ the ideal $I_{c+j}(L(t))$ is $I_j(M)$ by expansion and by using all identity pivots. The threshold in the generic formula uses $l'=kc+l$, which replaces $q$ by $c+q$ without changing $b$. This proves the claim. For $l$ beyond the block capacity both sides are zero.

## 3. Arbitrarily long sequences of infinitesimal neighborhoods

**Theorem 3.** Given ideals $J_1,\ldots,J_s$ of one polynomial ring and positive even capacities $k_i$, there is one affine-linear family of concise octics and one offset $H$ whose three threshold schemes at $H+l-1$ have common ideal

$$
 \sum_{\substack{0\le a_i\le k_i\\\sum a_i=l}}\prod_i J_i^{a_i}.
$$

In particular for one ideal $J$ any prescribed finite segment $J,J^2,\ldots,J^N$ occurs consecutively in the same family. For the ideal of the highest multiple locus in [Branches](Branches.md) this realizes its successive ordinary infinitesimal neighborhoods as well.

**Proof.** Use Theorem 2 with $k=2$ and matrix $M$ the block sum of $k_i/2$ copies of a generating row of $J_i$ for each $i$, using a zero entry for the zero ideal. Work directly with the equivalent middle matrix, which has $k_i$ copies counting transposes. By the two theorems the ideal is exactly that of size-$l$ minors after removing the identity. Each nonzero minor selects equally many rows and columns within each block, hence at most one of each per row block or transposed row block. All products of that form occur. This proves the formula.

For a single ideal there is an elementary alternative to the product theorem. Before specializing the linearization, remove its constant pivots locally by a Schur complement. At zero complementary block the numerical rank is the offset, so the mixed derivative argument forces order at least $l$ in the complementary entries. After substitution these entries generate $J$ on the chart, and selecting one entry in each of $l$ separate copies gives the reverse inclusion. The pivot charts cover by stable equivalence.

For instance take $J=(t_1,\ldots,t_d)$. The sections through the first $N$ thresholds have exactly the same single geometric point. Their lengths are $\binom{d+l-1}{d}$ for $1\le l\le N$, by counting monomials of degree less than $l$. Pointwise agreement of rank functions alone would not supply this length calculation.
