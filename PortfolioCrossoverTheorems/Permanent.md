# Exact geometric border partition rank of the permanent and injective symmetric tensors

Let \(k\) be any field, let \(m\ge d\ge3\), and let \(E_{d,m}\) be the \(d\)-linear form on \(d\) copies of \(k^m\) whose coefficient at \((i_1,\ldots,i_d)\) is 1 when the indices are distinct, and 0 otherwise. Thus \(E_{d,d}\) is the permanent with the matrix grouped by rows. Define geometric border partition rank by taking Zariski closure of partition decompositions after extension to \(\bar k\).

**Theorem.** The geometric border partition rank of the square permanent \(E_{d,d}\) equals \(d\) when \(d\) is odd or the characteristic differs from two, and equals \(d-1\) when \(d\) is even and the characteristic is two. The ordinary partition rank over \(k\) has the same value. In characteristic different from two, every nonzero form whose coefficient is zero on repeated indices and depends only on the unordered set of indices has geometric border partition rank at least \(d\), for every \(m\ge d\).

## 1. Hyperplane incidence after contraction

Let \(U_1,\ldots,U_r\) be vector spaces. The set of multilinear forms \(T\) for which there exist hyperplanes \(H_i\subset U_i\) with \(T|_{\prod_i H_i}=0\) is closed. Indeed, over the product of the projective spaces parametrizing the hyperplanes, the restrictions give a vector bundle map from the trivial bundle of forms to the dual of the tensor product of the tautological hyperplanes. Its zero locus is closed, and projection from this product of projective spaces is proper.

A star layout for a \(d\)-tensor consists of the \(d-1\) partitions \(\{a,i\}\mid[d]\setminus\{a,i\}\), one per \(i\ne a\), with the same center \(a\). Contract a tensor in its image at any fixed first-slot vector in mode \(a\). Each resulting summand has a linear factor in one of the modes \(i\ne a\), with each mode used once. The contraction therefore vanishes on a product of hyperplanes. Zero linear factors may be assigned arbitrary hyperplanes. Closedness proves the same property for every tensor in the closure of the star layout and every fixed center-slot vector.

## 2. A hyperplane obstruction in odd order

Suppose the characteristic differs from two. For every odd \(r\ge3\), the \((r+1)\)-column tensor \(E_{r,r+1}\) has nonzero restriction on every product of \(r\) hyperplanes.

Work over \(\bar k\). Write \(H_1,\ldots,H_r\) for putative hyperplanes on whose product the form vanishes. For fixed inputs in the first \(r-2\) hyperplanes, the last two slots form a symmetric matrix \(M\) with zero diagonal. If its restriction to \(H_{r-1}\times H_r\) is zero, its rank is at most two. Indeed the image of \(H_{r-1}\) under the associated map to the dual of the last factor lies in the one-dimensional annihilator of \(H_r\), and one extra vector spans a complement to \(H_{r-1}\).

For distinct column indices \(i,j,h\), its principal minor of size three is
\[
2M_{ij}M_{ih}M_{jh}.
\]
It must vanish identically as a polynomial on the first \(r-2\) hyperplanes. This parameter space is an affine space over the infinite field \(\bar k\), and its coordinate ring is an integral domain. As 2 is nonzero, at least one of the three entry polynomials must vanish identically.

For \(r=3\), an entry \(M_{ij}\) is the sum of the two coordinates complementary to \(i,j\) in the four columns. These six linear forms have distinct kernels. Hence at most one entry polynomial vanishes identically on \(H_1\). Some triple of columns avoids that edge, a contradiction.

For \(r\ge5\), the entry \(M_{ij}\) is \(E_{r-2,r-1}\) on the projections of the first \(r-2\) inputs to the complementary \(r-1\) columns. Each projected \(H_s\) has codimension at most one, by the dimension formula for a surjective linear projection. Choose one contained hyperplane in each projected space. Induction gives a nonzero restriction of \(E_{r-2,r-1}\) to their product. Thus \(M_{ij}\) is nonzero on the original product. This holds for every \(i,j\), contradicting any principal minor constraint and closing the induction.

## 3. Exact rank

First take \(m=d\). Use the full-permutation-support border layout theorem. It gives lower bound \(d\) in odd order and \(d-1\) in even order, and in even order forces every length-\(d-1\) layout attaining the permanent to be a star. For \(d=4\) its three unordered splits have a star description. In even order over characteristic different from two, contract its center at the vector with all coordinates 1. The result is \(E_{d-1,d}\), since each choice of \(d-1\) distinct columns has exactly one remaining column. Sections 1–2 rule it out in the closure of every star layout. Therefore in these characteristics the permanent has geometric border partition rank \(d\).

For \(m\ge d\), restriction to any \(d\) columns gives the permanent, and border partition rank cannot increase under linear specialization in each slot. For the more general coefficient pattern in the theorem, choose a set of \(d\) columns with a nonzero coefficient. This restriction is a nonzero multiple of the permanent. Singleton-slot expansion of the square permanent gives the upper bound \(d\). In characteristic two the permanent is the determinant. The established characteristic-two upper construction gives \(d-1\) terms in even order, over \(k\) itself. It also applies to \(E_{d,m}\) in rectangular formats.

The border layout theorem used here is the prior extension of the graded argument for full permutation support. The additional obstruction concerns the closed star locus in odd characteristic. The exterior contraction construction for the determinant, the known ordinary partition-rank and upper-bound constructions, and results on ordinary tensor rank have different conclusions. [Krishnan and Moshkovitz, full-support ordinary bounds and multisymmetric upper bounds](https://github.com/sigact-stoc/stoc2027/releases/download/papers-1/631.pdf) · [Full-support geometric border layout theorem](https://github.com/Dugongue/MathProofs/blob/main/OverallProofCrossovers/BorderSupport.md) · [Exact ordinary tensor rank of the permanent](https://hexagonmath.org/pdf/2611.01113v1)

## 4. Large-width dichotomy

**Theorem.** Fix \(d\ge3\) and \(m\ge d\). Let \(C_{d,k}\) be the number of set partitions \(\pi\) of \([d]\) with at least two blocks such that \(\prod_{B\in\pi}(|B|-1)!\ne0\) in \(k\). If the characteristic is zero or exceeds \(d-1\), then
\[
m-C_{d,k}\ \le\ \operatorname{bprank}(E_{d,m})\ \le\ \operatorname{prank}_{k}(E_{d,m})\ \le\ m.
\]
If \(0<\operatorname{char}k\le d-1\), then both ranks are bounded by \(C_{d,k}\), uniformly in \(m\). The geometric border partition rank hence grows as \(m-O_d(1)\) precisely when the characteristic is zero or exceeds \(d-1\). In characteristic two the previous construction improves the uniform bound to \(d\) in odd order and \(d-1\) in even order. [Characteristic-two construction](https://github.com/sigact-stoc/stoc2027/releases/download/papers-1/631.pdf)

For a partition \(\pi\) of the slots, let \(T_\pi\) be the coefficient tensor that is one when the index is constant on each block of \(\pi\), and zero otherwise. It is a product of independent block tensors, hence has partition rank one if \(\pi\) has at least two blocks. Write \(D_m\) for the diagonal tensor of the one-block partition. The equality partition of a tuple coarsens \(\pi\) precisely when \(T_\pi\) is one on it. The partition-indicator expansion by Möbius inversion gives
\[
 E_{d,m}
  = \sum_{\pi}\left(\prod_{B\in\pi}(-1)^{|B|-1}(|B|-1)!\right)T_\pi.
\]
For completeness, the coefficient of any fixed index tuple equals the sum over refinements of its equality partition. For a block of size \(u\) in that equality partition, the sum over its own partitions is the sum of the signs of all permutations of \(u\) symbols: each block of size \(v\) supports \((v-1)!\) cycles of sign \((-1)^{v-1}\). The sign sum is 1 at \(u=1\) and 0 at \(u\ge2\) by composition with a fixed transposition. The identity therefore holds integrally and survives every characteristic. The expansion is the distinctness-indicator specialization of Omar's partition-indicator identity. The argument here passes the lower bound to the geometric border. [Omar, Partition Rank and Partition Lattices](https://arxiv.org/abs/2208.06932) The coefficient of \(D_m\) is \((-1)^{d-1}(d-1)!\), and the remaining terms have total partition rank at most \(C_{d,k}\).

To check the needed geometric bound, for any \(d\)-linear tensor \(T\) define its contraction zero locus
\[
 Z(T)=\{(v_1,\ldots,v_{d-1}):T(v_1,\ldots,v_{d-1},-)=0\}
 \subset \mathbb A^{(d-1)m}.
\]
If \(T\) is a sum of \(s\) partition terms, each term has a factor that omits the last slot. The simultaneous zero locus of those \(s\) factors lies in \(Z(T)\), contains the origin, and has dimension at least \((d-1)m-s\) by the height theorem. The same dimension inequality holds in the border whenever \((d-1)m-s\ge1\). Indeed these contraction equations have positive homogeneous total degree in the joint variables. The family of projective zero loci is closed over the space of tensors and its projection is projective. The fiber-dimension inequality is closed by upper semicontinuity, and affine cone dimension is one more than projective dimension for a nonempty projectivization. For \(D_m\) the equations are \(\prod_{a=1}^{d-1}v_{a,j}=0\), one per column. Its zero locus is the union of the coordinate subspaces obtained by choosing a vanishing slot in each column; all have codimension \(m\). This excludes every \(s<m\) even in the border, and the \(m\) diagonal summands give equality. The contraction codimension is geometric rank in order three. [Kopparty, Moshkovitz and Zuiddam, Geometric Rank of Tensors and Subrank of Matrix Multiplication](https://discreteanalysisjournal.com/article/73322-geometric-rank-of-tensors-and-subrank-of-matrix-multiplication)

Translate a border decomposition of \(E_{d,m}\) by the fixed low-rank correction above. Translation is an isomorphism of the coefficient affine space, and increases the rank bound by at most \(C_{d,k}\) on each decomposable point. When the diagonal coefficient is nonzero this gives \(\operatorname{bprank}(D_m)\le\operatorname{bprank}(E_{d,m})+C_{d,k}\). In the other characteristics the diagonal summand is zero and the displayed expansion itself supplies the upper bound. Slicing any one mode gives the upper bound \(m\) in every characteristic. This proves the dichotomy.

## 5. Exact rank in order three at every width

For \(m\ge3\) and \(\operatorname{char}k\ne2\) the ordinary and geometric border partition ranks of \(E_{3,m}\) coincide and are
\[
  \begin{cases}
  m & \text{if }m-2\ne0\text{ in }k,\\
  m-1 & \text{if }m-2=0\text{ in }k.
  \end{cases}
\]
In characteristic two they equal 3 by the preceding layout lower bound and the established upper construction.

Work over \(\bar k\) for the lower bounds. For a first input \(x\) put \(S_x=\sum_i x_i\) and \(y_i=S_x/2-x_i\). The last-two contraction is the symmetric zero-diagonal matrix
\[
  B(y)=\mathbf1 y^{\mathsf T}+y\mathbf1^{\mathsf T}-2\operatorname{diag}(y).
\]
The linear map \(x\mapsto y\) is invertible if \(m-2\ne0\). If \(m-2=0\), its image is the sum-zero hyperplane and its kernel is the line of all-ones vectors. These claims follow by summing the definition and then checking its kernel. Slicing the first mode gives the respective upper bounds over \(k\).

For the lower bound, apply the contraction-zero-locus estimate of Section 4. In order three its affine dimension is the maximum, over rank strata of the first slot, of
\[
 \dim(\text{stratum of }x)+m-\operatorname{rank}B(y(x)).
\tag{6}
\]
This follows from Gaussian elimination on open pivot charts of each stratum, where the kernels are vector bundles of constant dimension.

Suppose exactly \(s<m\) of the \(y_i\) are nonzero. For a vector \(v\in\ker B(y)\), set \(S=\sum_i v_i\) and \(U=\sum_i y_i v_i\). A zero coordinate of \(y\) forces \(U=0\). At each nonzero coordinate the equation is \(v_i=S/2\). If \(\sum_i y_i\ne0\), the identity \(U=(S/2)\sum_i y_i\) forces \(S=0\), leaving a codimension-one condition on the \(m-s\) remaining coordinates of \(v\). The matrix rank is then \(s+1\). If \(\sum_i y_i=0\), one has the single linear constraint relating \(S\) to the sum of the remaining coordinates, so the kernel dimension is \(m-s\) and the rank is \(s\). At \(y=0\) this also gives rank zero. In the invertible parameter case the \(x\)-dimension is at most \(s\) on each fixed support. In the sum-zero parameter case with \(s>0\) it is at most \((s-1)+1=s\), accounting for the one-dimensional kernel of the parameter map. At \(y=0\) the \(x\)-dimension is 0 or 1 in the two cases, respectively.

Now suppose every \(y_i\ne0\). The kernel equation has the form \(v_i=(S+U/y_i)/2\). Substituting back into \(S,U\) identifies the kernel isomorphically with that of the two-by-two matrix
\[
 \begin{pmatrix}
  2-m & -\sum_i y_i^{-1}\\
  -\sum_i y_i & 2-m
 \end{pmatrix}.
\]
If \(2-m\ne0\), nullity is at most one and is one only on a proper closed locus of the torus, since \((\sum_i y_i)(\sum_i y_i^{-1})\) is nonconstant. For example the Laurent monomial \(y_1/y_2\) has coefficient 1. Thus a rank-\(m-1\) stratum has \(x\)-dimension at most \(m-1\), and a rank-\(m\) stratum at most \(m\). Including the nonsurjective-support cases, (6) is at most \(m\).

If \(2-m=0\), the full-support image lies on \(\sum_i y_i=0\). Nullity is one unless \(\sum_i y_i^{-1}=0\), where it is two. The latter is a proper closed locus of the sum-zero torus. Indeed fix nonzero values \(y_2,\ldots,y_{m-1}\) with nonzero sum, let \(y_1=t\), and put \(y_m=-\sum_{i<m}y_i\). The sum of reciprocals has a pole at \(t=0\) because only \(y_1\) vanishes there. This proves properness on the irreducible sum-zero torus. The rank-\(m-2\) stratum has \(x\)-dimension at most \(m-1\) and the rank-\(m-1\) stratum at most \(m\). Equation (6) is therefore at most \(m+1\). The contraction-zero-locus codimensions are at least \(m\) and \(m-1\) in the respective cases, giving the required geometric border lower bounds.

These are written proofs. The Lean companion checks the principal minor and the integral-domain obstruction used in Section 2.

