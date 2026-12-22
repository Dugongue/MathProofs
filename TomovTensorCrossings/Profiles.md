# Exact product subrank from two column configurations

## 1. A finite product law

Over any field let

$$
T=\sum_{e\in E} u_e\otimes e_e\otimes v_e
$$

where the middle vectors are a basis and the outside vectors are arbitrary. Delete zero summands. Write $A(S),B(S)$ for the two column ranks on $S$. Let $Q$ denote the largest diagonal obtainable by three linear maps, and use grouped tensor products. Define

$$
h_T(t)=\min_{S\subseteq E}\{A(S)+t B(E\setminus S)\},\qquad t\ge 0.
$$

The one-copy starting point is the common independence argument in [Tomov, §4.1](https://hexagonmath.org/pdf/2612.06018v1) and the contracted lists in [Ganz, §4](https://hexagonmath.org/pdf/2612.02495v1). The problem here is to eliminate the product ground set altogether.

**Theorem 1.** Each nonzero list has a unique profile of positive integer pairs $(a_i,b_i)$ in strictly increasing order of $a_i/b_i$ such that

$$
h_T(t)=\sum_i\min(a_i,t b_i).
$$

For any finite family of lists, take all choices of one pair per list, multiplying first and second entries separately. Merge pairs of equal ratio by addition. This is the profile of the product. In particular

$$
Q(T^{\otimes n})=\sum_{i_1,\ldots,i_n}
\min\left(\prod_j a_{i_j},\prod_j b_{i_j}\right).
$$

The zero list has empty profile. The formula holds in every characteristic with ranks taken in that characteristic.

**Proof.** First, $Q(T)=h_T(1)$. The matroid intersection theorem of Edmonds gives a common independent set of that size, hence a restriction by projection and two left inverses. For the upper bound, all summands are covered by a first space of dimension $A(S)$ and a third space of dimension $B(E\setminus S)$. This cover survives restriction. Contracting the middle of a diagonal of size $r$ with all ones gives a matrix of rank $r$, bounded by the sum of the cover dimensions.

Put $f_t(S)=A(S)+tB(E\setminus S)$. Its minimizers are closed under union and intersection by submodularity. For $s<t$ one has

$$
f_s(X\cap Y)+f_t(X\cup Y)\le f_s(X)+f_t(Y)
$$

by submodularity at $s$ and monotonicity of $B$. Thus the largest minimizers increase with the parameter. On each open linearity interval the minimizing sets are constant, since an affine majorant touching in the interior must agree throughout. The successive largest minimizers form a chain

$$
\varnothing=S_0\subsetneq S_1\subsetneq\cdots\subsetneq S_l=E.
$$

The endpoints follow from absence of zero columns. On $D_i=S_i\setminus S_{i-1}$ quotient the first vectors by the span of earlier blocks and the third by the span of later blocks. Denote these local ranks by $A_i,B_i$ and their totals by $a_i,b_i$. At the switch both adjacent sets minimize, so the switch is at $a_i/b_i$ with positive slope drop $b_i$. This proves the profile formula and uniqueness by reading off the slope drops. Testing the intermediate set $S_{i-1}\cup X$ at the switch gives

$$
A_i(X)/a_i+B_i(D_i\setminus X)/b_i\ge 1.
$$

Consequently there is one probability vector $p_i$ on the block such that $a_i p_i,b_i p_i$ are respectively inclusion probabilities for random bases of its two configurations. Indeed Edmonds' polymatroid intersection theorem for the two normalized rank functions gives a common feasible vector of mass one. Multiplication by the respective ranks puts it in each matroid base polytope, the convex hull of basis indicators. These uses of the classical min–max and polytope theorems are over real weights irrespective of the field of the columns.

For a tuple of blocks write $a,b$ for its product dimensions. In the product of the local quotient spaces, independently sampling bases in each factor gives a product basis with inclusion probabilities $a p$ on the first side and likewise $b p$ on the third, for the same product probability $p$. Hence for every subset $X$ of this block its first rank is at least $a p(X)$ by taking expectations, and likewise on the third side.

Split each first filtration by choosing vector space complements, and do the same for the reversed third filtrations. In product coordinates a column in block $i$ has first components only in blocks $j\le i$ coordinatewise and third components only in $j\ge i$. Its own components are exactly the quotient columns above. For any subset of product labels its first rank is therefore at least the sum of its local first ranks, by lifting independent columns and using a linear extension of the order to see triangular independence. The third side uses the reverse order. Applying this to a subset and its complement gives a lower bound $\sum\min(a,t b)$ for the product profile function. Conversely the blocks satisfying $a/b\le t$ form a down-set, and their complement an up-set. Taking that down-set as the subset bounds the two ranks above by the corresponding sums of first and third dimensions. This gives equality. ∎

## 2. Comparison and recovery

**Theorem 2.** For two lists $T,U$, one has $Q(T\otimes Z)\ge Q(U\otimes Z)$ for every list $Z$ if and only if $h_T\ge h_U$ pointwise. Rectangular probes alone suffice. In particular the profile is intrinsic under isomorphisms preserving the ordered slots, even if the chosen rank-one presentations differ.

**Proof.** For a probe with profile $(c_j,d_j)$ the answer for $T$ is $\sum_j c_j h_T(d_j/c_j)$ by Theorem 1. A probe with just one pair $(c,d)$ consists of all $cd$ pairs of standard basis vectors on the outside with separate middle labels. Uniform mass satisfies the two normalized rank inequalities by counting occupied rows and columns, hence its function is $\min(c,td)$. All positive rationals are tested, and the functions are continuous. ∎

**Theorem 3.** Over a finite field, even the following sequence of kernel moments determines all these mixed product subranks. Over an extension of size $q$ choose $c$ independent uniform first covectors and $d$ independent uniform third covectors, all mutually independent. Let $P_{c,d}(q)$ be the probability that contracting with every one of the $cd$ pairs gives zero. Then

$$
\lim_{q\to\infty}-\log_q P_{c,d}(q)=c h_T(d/c).
$$

The normalized leading coefficient $\lim q^{c h_T(d/c)}P_{c,d}(q)$ equals the number of distinct pairs of spans $(\langle u_S\rangle,\langle v_{E\setminus S}\rangle)$ at the minimum.

**Proof.** Each middle coordinate requires either every first covector to vanish on its column or every third covector to do so. Thus the event is a union over $S$ of linear spaces of codimensions $c A(S)+d B(E\setminus S)$. Distinct spaces of least codimension intersect in strictly smaller dimension. Ranks and equality of spans persist under extension, so the union bound and the first two inclusion–exclusion terms on the distinct largest spaces give both assertions. ∎

This gives a transfer from the counting questions of [Ganz on graph tensors](https://hexagonmath.org/pdf/2612.04195v3) to exact finite subrank. For oriented surface flags the equations simply ask that on each edge either the endpoints have identical first color tuples or the incident faces have identical third color tuples.

## 3. Sharp growth in all regimes

**Theorem 4.** For a nonempty profile set

$$
F(s)=\sum_i a_i^s b_i^{1-s},\quad
\rho=\min_{0\le s\le1}F(s).
$$

If every ratio is one then $Q(T^{\otimes n})=\rho^n$. Otherwise the minimizer is unique. At an interior minimum the subrank is $\Theta(\rho^n/\sqrt n)$. At a stationary endpoint the ratio to $\rho^n$ tends to $1/2$. At a nonstationary endpoint that ratio tends to one with exponentially small error.

**Proof.** Strict convexity follows by differentiating twice unless every ratio is one. At the minimizing $s$ sample symbols independently with probabilities $a_i^s b_i^{1-s}/\rho$ and let $L$ be the sum of $n$ sampled log ratios. Theorem 1 gives the exact normalized value

$$
\mathbb E\left[e^{-s L}\mathbf 1_{L\ge0}
+e^{(1-s)L}\mathbf 1_{L<0}\right].
$$

The mean per step is $F'(s)/\rho$. At a strict positive derivative at zero the probability of a negative sum is exponentially small by taking a sufficiently small negative exponential moment. The reversed argument works at one. At a stationary point the variance per step is positive. At either stationary endpoint the central limit theorem gives half the mass on the unpenalized side, while the other contribution vanishes by first cutting off at any fixed distance from zero and then letting that distance grow.

For an interior minimum, Berry–Esseen bounds the probability of every unit interval by $O(n^{-1/2})$ uniformly. Summing against the two exponential tails gives the upper bound. The same theorem gives mass $\Omega(n^{-1/2})$ on a sufficiently wide fixed interval about zero, since its normal approximation has leading coefficient proportional to the width and the absolute error bound is independent of width. The integrand is bounded below there. ∎

For example, the direct sum of rectangular probes $(1,k)$ and $(k,1)$, with $k>1$, has subrank two but power subrank of order $(2\sqrt{k})^n/\sqrt n$. Indeed the minimum defining the profile separates across direct sums, and the minimum of $F$ is at one half.

### Classical inputs

J. Edmonds, *Submodular functions, matroids, and certain polyhedra* (1970), and *Matroid intersection* (1979), for the base polytope and intersection theorems. The probabilistic estimates use the classical central limit and Berry–Esseen theorems only for bounded independent identically distributed summands.
