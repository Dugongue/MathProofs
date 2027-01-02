# Exponential gaps for integral tensor products

In the original pencil of [Ganz, *Universal computation in tensor rank and subrank over subrings of the rationals*, v1](https://hexagonmath.org/2612.03148v1), every failed product test has an exponentially large additive gap. The two gaps can encode independent computably enumerable sets even though the same inputs pass both tests locally.

Let $T_1,\ldots,T_k$ be encoded inputs of common format $n\times n\times r$, retaining the isolated unit. Work over an allowed localization $D$ of the integers. Write $L=\boxtimes_i T_i$, grouping like modes. Let $f$ count slots with $R_D(T_i)>r$ and $g$ those with $Q_D(T_i)<n$. Then

$$
 R_D(L)-r^k\ge\left\lceil(2^k-2^{k-f})/2\right\rceil,\qquad
 n^k-Q_D(L)\ge\left\lceil(2^k-2^{k-g})/4\right\rceil.
$$

When the corresponding count is zero the gap is zero. Thus for powers of a failed input the respective bounds on failure are $2^{k-1}$ and $\lceil(2^k-1)/4\rceil$. This rules out polynomial rank excess for that pencil and bounds the largest subdiagonal in a failed product, two issues in [§18.4](https://hexagonmath.org/pdf/2612.03148v1#page=78). Whether a **different** joint universal construction can have polynomial excess remains open here.

## Block inequalities

Work over a commutative integral domain $D$ with fraction field $F$. Rank is minimum length of a sum of pure tensors, equivalently the minimum number of outer products whose $D$-span contains the third slices. Subrank is maximum size $m$ of a unit diagonal obtainable by three linear maps. Equivalently there are matrices $A,B$ with $m$ rows and $m$ linear combinations $H_j$ of the slices with $AH_jB^{\mathsf T}=e_je_j^{\mathsf T}$ over $D$. Both descriptions follow by reading the third coordinates. A direct sum $T=\bigoplus_i T_i$ uses disjoint blocks in all three modes. All dimension counts below are over $F$. The output certificates remain over $D$.

### Theorem 1. Rank

Suppose block $i$ has $r_i$ third slices independent over $F$. Let $b$ count blocks of rank larger than $r_i$. Then
$$
 b\le 2\left(R_D(T)-\sum_i r_i\right).
$$

**Proof.** Take a shortest list of outer products spanning the slices over $D$. Write $U$ for their $F$-span and $h$ for the dimension of its image under deletion of the diagonal blocks. Call a term mixed if its off-diagonal part is nonzero. Every other term is supported on one diagonal block by rectangular support.

Choose $h$ off-diagonal entries whose evaluations separate that image, by choosing a basis of the dual among entry evaluations. Let $J$ consist of their column blocks. In every mixed term $xy^{\mathsf T}$ the vector $y$ is nonzero at some selected column. Thus $x$ restricted to rows outside $J$ belongs to the joint column space $P$ of the restrictions of $U$ to rows outside $J$ and columns in $J$. This rectangle is off-diagonal. Its space of restrictions has dimension at most $h$ and is spanned by restrictions of outer products. A basis selected among these contributes at most $h$ column directions in all. Thus $\dim P\le h$.

Consider the block-diagonal linear combinations of mixed terms. Each outside block occurring nontrivially in any such combination gives a nonzero vector of $P$ supported in just that block by taking a column there. Disjoint supports give at most $h$ such blocks. Call these and $J$ exceptional.

In every expression for a slice the mixed terms alone sum to a block-diagonal matrix, by subtraction of all single-block terms. Hence they contribute nothing on nonexceptional blocks. The terms confined to each nonexceptional block therefore span its slices over $D$. If $b_0$ such blocks fail, these terms cost at least $b_0$ above their total slice count. The remaining terms still give the entire off-diagonal image. Projecting to the exceptional diagonal blocks and all off-diagonal entries, their span contains all exceptional slice spaces with off-diagonal part zero. Its dimension is therefore at least $h+\sum_{\rm exceptional}r_i$. The total excess is at least $b_0+h$, while $b\le b_0+2h$. $\square$

This counts failures without assuming rank additivity. Compare [the field results on small three-way tensors](https://arxiv.org/abs/1902.06582).

### Theorem 2. Subrank

Suppose the first two sides of block $i$ both have size $n_i$. Let $b$ count blocks of subrank smaller than $n_i$. Then
$$
 b\le 4\left(\sum_i n_i-Q_D(T)\right).
$$

**Proof.** Put $N=\sum_i n_i$ and use the displayed restriction description with $m=N-t=Q_D(T)$. Both maps are onto over $F$, since the images contain every coordinate vector. For an index set $I$ write $V_I$ for the sum of its coordinate blocks on either side, $a(I)=\dim(\ker A\cap V_I)$, $b(I)=\dim(\ker B\cap V_I)$, and $\nu(I)=a(I)+b(I)$. The function $\nu$ is nondecreasing and bounded by $2t$.

Start with $I$ empty. For a lift $H_j$ write $S$ for the blocks on which it is nonzero. Whenever $\Delta=\nu(I\cup S)-\nu(I)>0$, adjoin $S$ to $I$. At this step
$$
 |S\setminus I|\le 1+\Delta\le 2\Delta.
$$
Indeed project the output spaces modulo $AV_I$ and $BV_I$ respectively. This kills the blocks in $I$. On the new blocks the induced maps have kernel dimensions $a(I\cup S)-a(I)$ and $b(I\cup S)-b(I)$ by rank-nullity. The new part of $H_j$ has rank at least $|S\setminus I|$. Multiplication on both sides can lower rank by at most the sum of those kernel dimensions, and the output has rank at most one. This proves the estimate.

At termination $|I|\le2\nu(I)$. For each lift, the same quotient maps are now injective on the new blocks in its support. Thus if a lift uses any outside block it uses exactly one, and there it has rank one. Moreover the outside block **alone** gives $e_je_j^{\mathsf T}$ before taking quotients. In fact the images on the new support are disjoint from the old images on both sides by injectivity modulo the latter. In bases adapted to these direct sums, the old and new matrix ranks add, so the old contribution is zero. This equality over $F$ is an equality over $D$.

Assign such a $j$ to its unique outside block. If $m_i$ indices are assigned to block $i$, selecting these output rows and projecting the lifts to that block gives an actual restriction over $D$ of size $m_i$, since each diagonal block of a lift is a linear combination of its own slices. Hence $m_i\le Q_D(T_i)\le n_i$. All unassigned $e_j$ belong to both $AV_I$ and $BV_I$. Their number is at most $\sum_{i\in I}n_i-\max(a(I),b(I))$. Consequently
$$
 \sum_{i\notin I}(n_i-m_i)\le t-\max(a(I),b(I)).
$$
The number of failures is at most $2\nu(I)+t-\nu(I)/2\le4t$. No splitting of a vector space quotient over the original domain was required. $\square$

## 3. Which stripped products fail?

Undo the unimodular changes of [Ganz, §§6.2–6.3](https://hexagonmath.org/pdf/2612.03148v1#page=31). Each $T_i$ is a direct sum of a core $S_i$ and a scalar unit, in all three modes. The core here retains every private row and column. Its square sides have size $n-1$ and it has $r-1$ split third slices, meaning that their inclusion as a list of vectors has an integral left inverse. Products remain split by tensoring the left inverses. Write $S_I=\boxtimes_{i\in I} S_i$, and similarly $T_I$, with the empty product a scalar unit.

**Rank, including arbitrary integer scalars.** For $d>0$,
$$
 R_{\mathbb Z}(dS_I)=(r-1)^{|I|}\quad\Longleftrightarrow\quad
 R_{\mathbb Z}(dT_I)=r^{|I|}.                                      \tag{1}
$$
One direction is immediate from support. At equality for $dT_I$ the list of outer products is a rational basis of the slice space. Thus every product is block diagonal in the direct sum expansion and is supported in just one block. The projection onto $S_I$ has exactly its flattening count of terms and still gives the required integral certificate.

For the other direction we use [yong Li, *An exact scalar law for mixed products in the Ganz tensor construction*, Theorem 2](https://hexagonmath.org/pdf/2701.00742v1#page=3). We give the descent to check why deletion of the isolated entries is harmless here. Denote the core slice lattice in one slot by $W_i$ and its first pivot by $\alpha_i$. Use $W_E$ for the grouped lattice on $E$. Let $B_i$ be the upward divisibility set of denominators of normalized rational first-pivot points, that is, rank-one matrices $X$ in the rational slice space with $\alpha_i(X)=1$. The denominator is the smallest positive integer clearing all entries. The points are identical before and after deletion since a nonzero first pivot forces both isolated coordinates to vanish. Write $B_G$ for products of one cost per slot of $G$ and their multiples, with $B_\varnothing$ all positive integers.

We use three facts from [Li, §§2 and 12](https://hexagonmath.org/pdf/2701.00742v1#page=4). First the pivot is onto the integers. Second, all normalized points are integral at the designated prime $q_i$ and have the same reduction there. Third a grouped simple matrix with nonzero pivot block $H$ in slot $i$ factors over the rationals as $X\otimes H$ with $X$ a normalized point. This last fact applies by padding with zeros in the isolated positions and using grouped rigidity. Pivot projection maps $W_E$ onto $W_{E\setminus\{i\}}$.

Start with $E=I$, $G=\varnothing$. Equality on $dS_I$ gives a rational basis of integral outer products $K_j$ of $W_E\otimes\mathbb Q$ belonging to $W_E$ by splitness. For the least denominators $h_j$ of the dual rows on $W_E$, maintain
$$
 h_j\mid d,\qquad d/h_j\in B_G.
$$
Initially this holds because the integral span contains $dW_I$. If $p=q_i$ for some $i\in E$ divides no $h_j$, the basis is invertible over the local ring at $p$. Those columns with nonzero pivot block reduce into one line tensored with the residual lattice modulo $p$. Independence bounds their number by the rank of the residual lattice, and pivot surjectivity forces equality. Their pivot blocks $H_j$ therefore form a rational basis. Write $H_j=u_j K'_j$ for positive content $u_j$ and primitive integral $K'_j$. By splitness $K'_j$ lies in the residual lattice. It is an integral outer product by choosing a primitive generator of its column line. Since $K_j=X_j\otimes H_j$ is integral, primitivity gives $u_j X_j$ integral, so $u_j\in B_i$.

Lift any residual lattice vector to the pivot of an element of $W_E$. Its coefficient at $K'_j$ is $u_j$ times the old coefficient of this lift at $K_j$. In particular $u_j\mid h_j$ by applying this to $K'_j$ itself, and the new row denominator divides $h_j/u_j$. This proves the invariant on moving $i$ from $E$ to $G$. At termination every distinct prime $p=q_i$ remaining in $E$ divides some $h_j$. Hence $d\in B_G$ and $d/p\in B_G$ for each such $p$. These are exactly the sufficient conditions of Li's Theorem 2 for the **original** product $T_I$. This proves (1), using Li's separated-basis construction only on the full slots.

Over a localization, equality for an unscaled tensor is equivalent to integral equality for some scalar made invertible there, by clearing denominators and conversely dividing a certificate. Thus (1) and [Ganz, Theorem 1.3](https://hexagonmath.org/pdf/2612.03148v1#page=6) imply that $S_I$ fails the rank test precisely when $I$ meets the failed slots.

**Subrank.** For clarity we give a cancellation argument valid over any domain. If $U\oplus V$ of square side $m+n$ has full subrank, both factors have full subrank. Indeed the restriction matrices $A,B$ are invertible over the domain, since they have right inverses given by the unit diagonal outputs. The lifts are then products of corresponding basis columns of $A^{-1}$ and $B^{-1}$. Each is supported in a single block. The two bases split into exactly $m$ and $n$ columns, and the resulting diagonal blocks of the reordered bases are invertible by determinants. This supplies the two restrictions. The converse follows by taking direct sums.

To see necessity for $S_I$ itself, use the private rows and columns as in [Ganz, §10](https://hexagonmath.org/pdf/2612.03148v1#page=38). Suppose $S_I=S_i\boxtimes Z$ has full subrank with auxiliary side $m$. In the paired bases just described, each private row block forces at least $m$ choices of columns with independent left components in that block. Their right vectors are supported on the corresponding core column, exhausting it. Each private column likewise forces $m$ choices exhausting the corresponding left core row. These choices are disjoint by the forbidden intersections, and there can be no further private components by independence on the opposite side. The paired core indices cover all core rows except $b$ and all core columns except $0$ in the notation of Ganz. There are exactly $m$ choices left. Ordering the left basis by private-row choices, remaining choices and private-column choices, and reversing the outer groups on the right, gives the two block triangular matrices of §10.1 directly, since there is no isolated unit to delete. Thus the middle $m$ columns on row $b$ and column $0$ respectively form invertible matrices over $D$.

Each resulting $(b,0)$ block is primitive, being the product of two unimodular columns. By [Ganz, §7.1](https://hexagonmath.org/pdf/2612.03148v1#page=34), applied after zero padding, the entire rank-one lift is a normalized second-system point tensored with this block. Primitivity puts that point over $D$. Together with the private units and isolated unit it gives full subrank for $T_i$ by the second-pivot construction in Ganz. Thus every slot in $I$ passes. Conversely if all pass, cancellation above gives full subrank for each core and tensoring gives it for $S_I$.

## 4. Counting gaps and amplification

By distributivity in all three modes,
$$
 L\simeq\bigoplus_{I\subseteq[k]}S_I .
$$
The slice counts sum to $r^k$ and the square sides sum to $n^k$. The numbers of subsets meeting the failed slot sets are $2^k-2^{k-f}$ and $2^k-2^{k-g}$. Theorems 1 and 2 prove the opening estimates.

There is also a quantitative form of Li's law. Write $\mathcal D(H)$ for the successful integral scalar set at the third flattening bound. For every $d>0$,
$$
 R_{\mathbb Z}(dL)-r^k\ge
 \left\lceil\frac12\#\{I\subseteq[k]:d\notin\mathcal D(T_I)\}\right\rceil .
$$
Indeed apply Theorem 1 to the scaled blocks and (1). Every test on the right uses only the one-slot spectra on divisors of $d$ by Li's Theorem 1. In particular a failed sublist of length $s$ costs at least $\lceil 2^{k-s}/2\rceil$ since failure persists under adding slots by the isolated direct summands. For identical slots with designated prime $q\nmid d$ and unscaled failure, let $\Omega(d)$ count prime factors with multiplicity. In Li's Theorem 2 no designated prime can be paid, and every normalized denominator is a square larger than one. Hence the lower bound is at least
$$
 \left\lceil \frac12\sum_{j>\Omega(d)/2}^{k}\binom{k}{j}\right\rceil,
$$
where the sum is over integers $j$. In particular every fixed such multiplier leaves exponential excess as $k$ grows.

Finally one may replace the single isolated unit by $a\ge1$ independent scalar units, keeping all core entries. Each block $S_I$ now has multiplicity $a^{k-|I|}$. The new side and slice count are $n+a-1$ and $r+a-1$. In the opening formulas replace $2^k-2^{k-f}$ by
$$
 (a+1)^k-a^f(a+1)^{k-f},
$$
and similarly for $g$. The estimates follow by the same count. The positive certificates persist by direct sum, including over every nonzero local ring by the original local theorem and adjoining $a-1$ units. The flattening lower bound there follows by reduction to a residue field.

Thus for every fixed integer $a\ge1$, even on powers and over the integers, one can independently program the zero sets of the two defects by any pair of computably enumerable sets as in [Ganz, Theorem 1.2](https://hexagonmath.org/pdf/2612.03148v1#page=6). On a negative input the respective gaps are at least $((a+1)^k-a^k)/2$ and $((a+1)^k-a^k)/4$. For example, a uniform algorithm approximating the rank on these powers to absolute error strictly below $((a+1)^k-a^k)/4$ would decide the programmed rank set by thresholding at the midpoint. This holds even if the power is prescribed by any total computable positive function of the input. The corresponding tolerance for subrank is $((a+1)^k-a^k)/8$. The gaps are additive. No constant relative gap is asserted.

*Status.* Informal proofs. The block inequalities are independent of the two cited preprints. The pencil applications use their indicated results.
