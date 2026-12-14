# Exact generic border subrank and the dimensions of its loci

## 1. Results

The questions motivating this note are [Questions 14 and 15 of Oneto and Ventura, *Ranks of tensors: geometry and applications*, §4.4](https://link.springer.com/article/10.1007/s40574-025-00472-9). We give finite coefficient formulas for both quantities. The inputs are just the mode sizes. All coefficients are computed over the integers, even in positive characteristic. The formulas can be expensive. They require no tensor as input, no orbit-closure computation, and no undetermined degree bound.

This is a research proof for independent review. The field convention matters. We first work over an algebraically closed field $k$ of **any** characteristic. Section 7 treats the literal rational-degeneration reading over infinite fields, where a Zariski-generic value need not exist.

Fix $d\ge2$, $n_i\ge1$, $V_i=k^{n_i}$, $V=\bigotimes_i V_i$, $D=\prod_i n_i$, $G=\prod_i\mathrm{GL}(V_i)$. For $1\le r\le \min n_i$, write

$$
 I_r=\sum_{j=1}^r e_{1j}\otimes\cdots\otimes e_{dj},
 \qquad X_r=\{T\in V:I_r\in\overline{G T}\}.
$$

The border subrank of $T$ is the largest such $r$, with zero allowed. Larger $r$ are excluded by flattenings. Write $Q(n_1,\ldots,n_d)$ for the value on a dense open, and use dimension of the Zariski closure for a locus. The formula below includes matrices, where the answer for $Q$ is the smaller side.

**Weight patterns.** Use a $d$ by $r$ rational table $w$ with column sums zero. The weight of a position $p\in[r]^d$ is $\omega(p)=\sum_i w_{i,p_i}$. Require $\omega(p)\ne0$ at every nondiagonal position. In particular the entries of each row are distinct, by changing one coordinate in a diagonal position. Let $N$ be the set of negative positions. Let $\mathcal N_{d,r}$ consist of all sets $N$ obtained in this way. It is a finite list specified by ordinary linear inequalities. For example test every sign choice on nondiagonal positions by replacing positive values by the constraint $\ge1$ and negative ones by $\le-1$. Scaling clears the strict inequalities and denominators. Section 8 describes a faster enumeration. Such tables exist, since each unwanted equality is a proper hyperplane on the column-sum-zero space.

Use the integer ring and polynomials

$$
 R_{\mathbf n,r}=\mathbf Z[x_{ij}:1\le i\le d,\ 1\le j\le r]/(x_{ij}^{n_i}:i,j),
 \qquad
 \Delta=\prod_i\prod_{a<b}(x_{ib}-x_{ia}),\qquad
 L_p=\sum_i x_{i,p_i}.
$$

For $N\in\mathcal N_{d,r}$ set

$$
 B_N(t)=\Delta\prod_{p\in N}(1+tL_p)\ \in R_{\mathbf n,r}[t],
 \qquad b_N=\deg_t B_N(t).
$$

The constant coefficient $\Delta$ survives because $r\le n_i$ for all $i$. Put $c_r=\min_N(|N|-b_N)$.

**Theorem 1 (dimension and value).** In the notation above,

$$
 \boxed{\dim X_r=D-c_r,}\qquad
 \boxed{Q(n_1,\ldots,n_d)=\max\{r:c_r=0\}.}                 \tag{1}
$$

Equivalently, for the second answer alone take the greatest $r$ for which **at least one**

$$
                  \Delta\prod_{p\in N}L_p                              \tag{2}
$$

has a nonzero integer coefficient on a monomial with every exponent of $x_{ij}$ strictly less than $n_i$. This is a signed counting formula. Choose one summand in each factor. In the Vandermonde part the choices combine to permutations with their signs. Each negative position contributes a choice of one of its $d$ incident variables. Group by the resulting exponent arrays and subtract the counts of opposite signs. Cancellation matters.

**Theorem 2 (diagonal degeneration).** Let $Y_r$ be the set of tensors that give $I_r$ by a change of bases followed by a single scaling of coordinates by integral powers of a parameter and passage to the limit. Then

$$
                         \overline{Y_r}=\overline{X_r}.                 \tag{3}
$$

Moreover, whenever $X_r$ is dense, one fixed table suffices for a nonempty open set of tensors, allowing the basis changes to depend on the tensor. This proves equality of the two generic values. No pointwise assertion $X_r=Y_r$ is needed.

For example $Q(3,3,4)=3$, whereas [the ordinary generic subrank formula](https://arxiv.org/abs/2408.07550) gives two. Section 6 gives a closed dimension formula for maximal border subrank in every equal-sided format. [Families.md](Families.md) gives sharp evaluations and a long-mode asymptotic in every order. An exact finite formula does not by itself give a simple expression for a limiting constant.

## 2. The two initial forms

The starting point is the generalized Hilbert–Mumford criterion of [Biaggi, Chang, Draisma and Rupniewski, Proposition 6 and §5](https://arxiv.org/pdf/2402.10674#page=5), abbreviated BCDR. We recall its proof in the needed case to specify both signs and the field assumptions.

If $T\in X_r$, after changing its bases there are integer weights $a_{ij}$ on all coordinates and $S\in G I_r$ such that, writing subscripts for the sign of the total weight,

$$
                  T_{<0}=0,\qquad S_{>0}=0,\qquad T_0=S_0.           \tag{4}
$$

Indeed a Laurent series point $g(t)$ of $G$ can be chosen so that $g(t)T$ is regular with value $I_r$. One construction takes the closure of the graph of $g\mapsto gT$ in a projective compactification of $G$ times $V$. The projection to $V$ is proper with image $\overline{GT}$. Through a point over $I_r$ take a curve whose general point belongs to the graph, then normalize at a branch and complete. For the curve step one may work in an affine neighbourhood, cut by general hyperplanes through the point until dimension one and choose a component off the boundary. Each cut can be taken to drop the dimensions of every positive-dimensional component of both the variety and the boundary through the point. A point already in the graph needs only a constant family. This avoids a separability assumption about stabilizers.

In each mode Smith form over $k[[t]]$, after clearing powers of $t$, gives $g(t)=A(t)\lambda(t)B(t)$ where $A,B$ are invertible over $k[[t]]$ and $\lambda$ is diagonal with powers $a_{ij}$. The equality $\lambda(t)B(t)T=A(t)^{-1}g(t)T$ gives (4) for $B(0)T$ and $S=A(0)^{-1}I_r$. Truncation at sufficiently high order gives the same limit using Laurent polynomial matrices, since all pole orders are finite.

Write $S$ as the sum of the $r$ products given by the columns of matrices of size $n_i$ by $r$ and rank $r$. In each matrix select $r$ independent rows. Keep only these coordinates of both tensors. The resulting tensors, denoted $U$ and $S'$ respectively, satisfy (4) on this smaller box. In particular

$$
 S'_{p}=\sum_{\ell=1}^r \prod_i M_i(p_i,\ell),\qquad M_i\in\mathrm{GL}_r(k).
$$

The coordinates of $U$ are evaluations of the original tensor on independent lists of $r$ covectors per mode. We next replace (4) by a pattern of zeros alone.

## 3. Refining the weights by elimination

**Lemma.** Under (4) there are independent covector lists and a table defining some $N\in\mathcal N_{d,r}$ for which the original tensor vanishes at every position of $N$ on these lists. We impose no requirement on its diagonal entries.

Choose numbers $h_{i\ell}$ with sum zero in every column and distinct within each row, for instance the first $d-1$ rows equal to $(1,\ldots,r)$ and the last equal to $-(d-1)$ times that row. They order the columns of each $M_i$ separately.

In mode $i$ process the rows of $M_i$ in **decreasing old weight** $a_{ij}$, breaking ties arbitrarily. Use the rows already processed to clear their pivot columns in the current row, in processing order. Take as its pivot the nonzero column of largest $h_{i\ell}$ remaining. Invertibility ensures that the row is nonzero and that the pivots are a permutation. Write $\pi_i(j)$ for the pivot of row $j$ and $\widetilde M_i$ for the resulting matrix. Every nonzero entry in this row satisfies

$$
                h_{i\ell}\le h_{i,\pi_i(j)}
$$

with equality only at its pivot. The row operations give a matrix $P_i$ whose row $j$ uses only old rows of weight at least $a_{ij}$. Let $D_i$ be its block-diagonal part on equal old weights. Each block is invertible.

Apply $\bigotimes_i P_i$ to $S'$ and **only** $\bigotimes_i D_i$ to $U$, obtaining $\widetilde S,\widetilde U$. The three properties in (4) persist. For the new $S$, an output of positive weight uses only positive inputs. At weight zero any contribution involving a strictly higher old weight in any mode vanishes. Thus the zero part is transformed exactly by the equal-weight blocks, which is also how we transformed $U$. Using the entire $P_i$ on $U$ would not justify this step.

For a tuple $p$ put $H(p)=\sum_i h_{i,\pi_i(p_i)}$. If any label $\ell$ contributes a nonzero product to $\widetilde S_p$, then

$$
                         H(p)\ge\sum_i h_{i\ell}=0.
$$

Equality requires that all pivots are that label. Conversely when all pivots are the same label the corresponding product is nonzero and no other label can contribute, by the same inequality and its equality case. This argument also works in small characteristic. Relabel rows in each mode by their pivots, carrying old weights along. The matching is now the diagonal and each diagonal has old total weight at most zero because $\widetilde S$ is nonzero there.

Add $\delta h_{i,\pi_i(j)}$ to the weight of old row $j$ before relabelling, with $\delta>0$ rational sufficiently small to preserve all strict old signs. Every **nondiagonal nonzero** entry of $\widetilde U$ has strictly positive new weight. Indeed it was either positive already or at old weight zero, in which case it agrees with $\widetilde S$ and has $H(p)>0$. Diagonal totals are unchanged. For each negative diagonal total add its deficit to the entry in the first mode of that column. This makes the column sums zero, and no weight of a nondiagonal position has decreased. Finally perturb within the rational column-sum-zero subspace to avoid every nondiagonal tie while preserving strict positivity on the nondiagonal support of $\widetilde U$. The hyperplanes to avoid are proper. For a tuple selecting different labels in modes $i,j$, vary one selected column by opposite increments in those two modes. This proves the lemma.

## 4. Passing from zeros to a general degeneration

For a fixed pattern $N$ let $Z_N$ consist of tensors with some independent lists of $r$ covectors per mode on which all entries in $N$ vanish. The lemma gives $X_r\subseteq\bigcup_N Z_N$.

For any tensor with such lists, complete the lists to bases. Keeping the zeros fixed, vary only the diagonal entries of the inner box to make all of them nonzero. This can be done on a line through the tensor with finitely many parameters excluded. Normalize these entries to one by scaling rows in the first mode. Clear weight denominators and assign a common sufficiently large positive integer weight to every external coordinate, so every tuple involving one has positive total weight. Diagonal scaling now gives the required limit. Hence $Z_N\subseteq\overline{Y_r}$. As $Y_r\subseteq X_r$, this proves (3).

For each $N$ the tensors attainable with nonzero diagonal are the image of the group times an open subset of a coordinate subspace and are constructible. They are dense in $Z_N$ in the sense of equal closures by the line argument. If the union of the $Z_N$ is dense, one has dense closure by finiteness and irreducibility of $V$. Its constructible image with nonzero diagonal contains a nonempty open. This proves the generic assertion in Theorem 2.

**Why a generic hypothesis is needed.** The lemma and the equations defining $Z_N$ can hold even for the zero tensor. It is the passage to a dense open, or to closures for the dimension statement, that allows the diagonal to be completed. Nothing here treats the generalized Hilbert–Mumford criterion as a pointwise converse.

## 5. The flag computation

Order labels in each mode by increasing weight. This merely permutes each row of variables, changing the Vandermonde by at most a sign and preserving the truncation ideal. The set $N$ becomes an order ideal for the coordinatewise order. In particular any replacement by an earlier index preserves negativity.

Use the product $F$ of varieties of flags $0=F_{i0}\subset F_{i1}\subset\cdots\subset F_{ir}\subseteq V_i^*$ with $\dim F_{ij}=j$. Write $\ell_{ij}=F_{ij}/F_{i,j-1}$ and $x_{ij}=c_1(\ell_{ij}^*)$ when evaluating a polynomial in the integral Chow ring. At a flag take the span $W$ of the covector products indexed by $N$ in adapted bases. This is independent of adapted bases since earlier replacements stay inside the ideal. It defines a rank-$|N|$ subbundle of the trivial $V^*$-bundle. The filtration by initial segments in any linear extension of the ideal has one-dimensional quotients $\bigotimes_i\ell_{i,p_i}$. Thus for $E=W^*$,

$$
              c_t(E)=\prod_{p\in N}(1+tL_p).
$$

Let $\mathcal K$ be the kernel of the surjection $V\otimes\mathcal O_F\to E$. Its rank $b=D-|N|$ is positive because the diagonal is omitted. Its image in $V$ is $Z_N$. In fact the incidence is closed in $F\times V$ and $F$ is projective, so $Z_N$ is closed. Section 4 therefore gives

$$
                  \overline{X_r}=\bigcup_N Z_N.                         \tag{5}
$$

### Image dimension by projectivization

Projectivize lines in $\mathcal K$ and write $\pi:\mathbf P(\mathcal K)\to F$. Let $h$ be the class of its dual tautological line, pulled back from $\mathbf P(V)$. If $m=\dim\mathbf P(Z_N)$ then $h^{m+1}=0$ and $h^m\ne0$. Indeed $m+1$ general hyperplanes miss the image. For $m$ general hyperplanes we get a nonempty proper intersection upstairs. This follows by successive hyperplane sections of the image, avoiding containment of the image of any component of the preceding intersections upstairs. The final effective cycle has positive degree against an ample class upstairs. This argument uses no generic smoothness or separability.

The projective bundle formula gives

$$
 \pi_*h^{b-1+j}=s_j(\mathcal K)=c_j(E),\qquad j\ge0,
$$

using $s(\mathcal K)=c(\mathcal K)^{-1}$. To see why the largest power also has nonzero pushforward, expand $h^m$ in the basis $1,h,\ldots,h^{b-1}$ over the Chow ring of $F$. If the largest nonzero index were $i<b-1$, multiplication by $h^{b-1-i}$ and pushforward would recover its nonzero coefficient, although the power exceeds $m$. Thus the top basis coefficient is nonzero and is $\pi_*h^m$. It follows that

$$
             \dim Z_N=b+\max\{j:c_j(E)\ne0\}.                           \tag{6}
$$

This step is useful even when the general fibre of the flag incidence has positive dimension.

### From Chow classes to bounded exponents

For a homogeneous polynomial $f$ of top degree on $F$ the integral is the coefficient

$$
              \int_F f(x)=
 \left[\prod_{i,j}x_{ij}^{\,n_i-1}\right]f(x)\Delta(x).                 \tag{7}
$$

This is the type A flag integration rule, compare [Darondeau and Pragacz, *Universal Gysin formulas for flag bundles*](https://arxiv.org/abs/1510.07852). Here is a derivation fixing the signs. For one factor of size $n$, at step $j$ we choose a line in $V^*/F_{j-1}$. The pushforward of $x_j^{n-j+a}$ for $a\ge0$ is $c_a(F_{j-1})=(-1)^a e_a(x_1,\ldots,x_{j-1})$, and lower powers push to zero. This is exactly extraction of $x_j^{n-1}$ after multiplication by $\prod_{k<j}(x_j-x_k)$. Iterate backwards through the flags. We use the usual projective bundle and Segre formulas, as in Fulton, *Intersection Theory*, §§3.1–3.3.

The integral pairing is nondegenerate over the integers and the $x_{ij}$ generate the ring. For a direct verification start at a point and apply the projective bundle formula one step at a time. For a nonzero homogeneous class take its highest nonzero basis term in the newest variable, multiply to the top fibre degree and push down. Lower terms disappear. Pair the resulting nonzero coefficient on the preceding base inductively.

Consequently $f$ represents a nonzero homogeneous class if and only if $f\Delta$ has some monomial surviving the exponent caps. In one direction pair with a complementary monomial and use (7). In the other direction multiply a surviving monomial's coefficient into the top integral by using its complementary powers in (7). The truncated polynomial ring in the statement is a coefficient test, with no identification of this ring with the Chow ring. Applied to $c_j(E)$ it gives precisely $b_N=\max\{j:c_j(E)\ne0\}$. Equations (5) and (6) now prove both formulas (1). The use of integral cycles explains why no reduction of the coefficients modulo the characteristic is allowed.

## 6. A closed formula for maximal border subrank

Let $\left\{\begin{smallmatrix}d\\s\end{smallmatrix}\right\}$ be a Stirling number of the second kind. Put

$$
 M_d(r)=\sum_{s=2}^{\min(d,r)}
 \left\{\begin{matrix}d\\s\end{matrix}\right\}
 \binom rs(s-1)!.
$$

**Theorem 3.** In every order $d\ge3$, for the format with all $d$ sides equal to $r$,

$$
 \boxed{\operatorname{codim} X_r=M_d(r)-d\binom r2.}                  \tag{8}
$$

In particular the three-factor codimension is **$2\binom r3$**, giving dimension $r^3-2\binom r3$. Compare the earlier dimension lower bound in [Chang, *Maximal border subrank tensors*](https://arxiv.org/abs/2208.04281).

First, every table has $|N|\ge M_d(r)$. Partition the modes according to equality of the labels in a tuple, obtaining $s$ nonempty blocks, and fix the set of $s$ labels used. Assign those labels bijectively to the blocks and group the $s!$ assignments into cycles by a fixed cyclic permutation of the labels. The sum of the $s$ weights in each cycle is zero since each mode sees each label once. For $s\ge2$ no weight is zero, so at least one is negative. Counting proves the bound.

Equality is possible simultaneously for all cycles. In column $j$ choose a special mode arbitrarily and give it weight $-(d-1)B^j$ and every other mode $B^j$, for integral $B>d^2$. In a nondiagonal tuple the modes receiving the largest label form a proper nonempty block. The coefficient of its highest power is nonzero and negative exactly when this block contains the special mode of that largest label. All smaller terms together cannot reverse its sign. In a cycle the special mode belongs to the block getting that label exactly once.

Second, for $n_i=r$ the flag dimension is $d\binom r2$. Thus the codimension is at least the right side of (8). For the opposite inequality take a minimizing table. Act by $G$ on the linear space of tensors zero on $N$. At $I_r$ the free variations account for $r^d-|N|$ independent coordinates. In each mode adding the slice of a higher-weight label to a lower one gives a unit vector in a negative position, with all other indices the higher-weight label. The $d\binom r2$ positions are distinct since $d\ge3$. These independent differential directions prove the matching lower bound on image dimension. Indeed a nonzero minor at this point stays nonzero generically, and generic differential rank from a smooth source cannot exceed image dimension, by restriction to the smooth locus of the image closure. This finishes (8).

For arbitrary dimensions the same count implies the necessary condition

$$
 M_d(r)\le\sum_i \bigl(r n_i-r(r+1)/2\bigr)
 \quad\text{if }Q(\mathbf n)\ge r.                                    \tag{9}
$$

For instance $M_d(2)=2^{d-1}-1$. In four factors $Q\ge2$ precisely when all sides are at least two and their sum is at least ten. Necessity follows from (9). For sufficiency it is enough to use the two minimal sorted formats below. Enlarging mode sizes preserves success by restricting a general tensor to the smaller box. Each row gives the weights, followed by exponents of a surviving monomial of (2) in mode order and its coefficient.

| Format | Table rows | Exponent pairs | Coefficient |
|---|---|---|---|
| $(2,2,3,3)$ | $(0,1),(0,1),(0,1),(0,-3)$ | $(1,1),(1,1),(2,2),(1,2)$ | $-12$ |
| $(2,2,2,4)$ | $(0,3),(0,1),(2,0),(-2,-4)$ | $(1,1),(1,1),(1,1),(2,3)$ | $8$ |

Similarly in three factors $Q\ge3$ precisely when all sides are at least three and their sum is at least ten. For $(3,3,4)$ take rows $(0,4,6),(3,4,0),(-3,-8,-6)$. The coefficient at exponent rows $(2,2,2),(2,2,2),(2,3,3)$ is $12$. Necessity again follows from (9). These coefficients can be checked by direct multiplication as in [Checks.py](Checks.py).

## 7. The infinite-field distinction

Section 4.4 of the survey assumes an infinite field. Under the geometric interpretation take orbit closures over an algebraic closure. The theorem applies directly. If instead one uses only the original field $K$ for tensor entries and $K(t)$ for the maps in Definition 4.10, the following statements address that convention.

1. The dimension of the closure of the $K$-rational threshold locus is still (1).
2. If a value holds on the $K$-points of some nonempty Zariski open, it must equal (1).
3. Such a value need not exist.

For the first two statements, the geometric upper inclusions apply to every rational degeneration. If necessary add $t^M$ times a scalar identity to each rational matrix, for $M$ large compared with the pole orders in the other factors, preserving the constant term and avoiding singularity over $K(t)$ by choice of the scalar. Conversely, for each $N$ the product of the general linear groups and the open coordinate family used in Section 4 has Zariski-dense $K$-points even after extension to an algebraic closure. This follows from infinitude of $K$ and the parametrization by an open in affine space. Their images admit literal rational diagonal degenerations and are dense in $Z_N$. Thus the same thresholds are dense, and any two nonempty opens of affine space over an infinite field have a common rational point. This proves both claims, since at a dense threshold its rational witnesses meet every open and at a nondense threshold there is a proper closed upper bound.

For the third, write a real $2\times2\times2$ tensor as a pencil of matrices $A,B$ and take the discriminant of the binary quadratic $\det(xA+yB)$. The discriminant is multiplied by a square under real changes of bases, by the transformation laws for determinants and binary quadratic forms. The identity tensor $I_2$ gives discriminant $+1$. The pencil with $A$ the identity matrix and $B$ a quarter-turn has discriminant $-4$. Negative discriminant persists on a Euclidean open, where rational degeneration to $I_2$ is impossible by continuity on taking real $t$ to zero. All those tensors have border subrank one. Meanwhile the real orbit of $I_2$ contains a Euclidean open, since the diagonal variations and the six single-index changes give eight independent tangent directions. Both opens are Zariski dense. Thus no single real Zariski-generic rational value exists in this format. This also explains why density and containing an open must be distinguished in the rational reading.

## 8. Computation and checks

[Exact.py](Exact.py) implements (1) and (2) using integer arithmetic. For the dimension option it multiplies by $1+L_p$ instead of tracking $t$ explicitly. Each homogeneous degree minus $d\binom r2$ in the product recovers the corresponding $t$ degree. For $d=2$ it uses the matrix formula. In larger orders a necessary test is (9). The solver also skips repetitions after sorting each mode separately, since the bounded coefficient test is invariant under these permutations.

For reproducibility, the enumeration works as follows.

* Simultaneously permute the column labels to order the first row. Try all orders of the next $d-2$ rows. Subtract the minimum in each of these first $d-1$ rows, compensating in the last row to maintain zero column sums. No position weight changes. The $(d-1)(r-1)$ successive gaps are positive coordinates on an orthant. The final row is forced. Each nondiagonal weight is a linear form in the gaps.
* Start with the closed orthant and successively cut by the hyperplanes of those forms, keeping the full-dimensional pieces. A cut not separating the extreme rays creates no new full-dimensional piece. Otherwise the new extreme rays on the cut are obtained by intersecting two-dimensional faces with it, together with old rays already on the cut. Indeed the minimal old face containing an interior point of a new ray loses at most one dimension. Two old rays span such a face just when no third ray lies on all their common active inequalities, since a face of a pointed polyhedral cone is generated by its extreme rays and a two-dimensional pointed cone has exactly two. Active inequalities are recorded as bit sets. Summing the primitive extreme rays of a final cone gives an integral interior representative. Width one is handled separately.
* For each pattern the polynomial computation discards any monomial as soon as an exponent cap is exceeded. All remaining exponents only increase during multiplication. When computing the generic value, one can first test some individual tables by the full-rank differential of [Families.md](Families.md), Section 2. A successful minor over the two-element field suffices by the characteristic independence proved above. A failed numerical trial never rejects a pattern. The coefficient computation is the exhaustive fallback.

[Checks.py](Checks.py) checks chamber enumeration against a second method in small orders, verifies the displayed integer coefficients and compares dimension calculations. [CubeChecks.py](CubeChecks.py) contains the separate large binary rank certificates. The computations test the implementations and examples. They are unnecessary for Theorems 1–3.

The exact coefficient formula is combinatorial and uniform in the sizes. Neither a short closed expression in radicals for the generic value nor polynomial running time is asserted. The passage through the flag image also gives a separate description of the full closed set in (5), beyond its dimension.

## 9. A threshold where dimension counting alone fails

For three factors of sorted sizes $a\le b\le c$, the complete threshold at four is

$$
 Q(a,b,c)\ge4
 \quad\Longleftrightarrow\quad
 a\ge4,\quad a+b+c\ge14,\quad (a,b,c)\ne(4,5,5).
$$

In particular $Q(4,4,6)=4$ and $Q(4,5,5)=3$, despite identical total size and minimum size.

The size inequalities are necessary by flattenings and (9), since $M_3(4)=26$. The two minimal successful formats $(4,4,6)$ and $(5,5,5)$ have full-rank witnesses in [Boundary.py](Boundary.py), using the differential of [Families.md](Families.md), Section 2. Every listed success dominates one of these two formats coordinatewise.

Here are details of the finite exclusion. For $(4,5,5)$ the flag dimension is 26. At width four there are 6,372 open chambers modulo simultaneous permutation of labels, generated as in Section 8. Exactly 51 have 26 negative entries. Sorting the three rows separately and interchanging the last two equal-sized modes leaves 26 distinct negative sets to test. These operations preserve nonvanishing by renaming variables and changing the Vandermonde by at most a sign. For each, (2) has degree $18+26=44$, which equals the sum of all exponent caps $4(3+4+4)$. Only one monomial can survive, the product of every variable to its individual cap. Its coefficient vanishes in all 26 cases.

The script checks the latter calculation by interpolation. For a variable of cap $n-1$ use the grid $j-2$ for $j=0,\ldots,n-1$ with integer multipliers $(-1)^{n-1-j}\binom{n-1}j$. This functional kills powers below the cap and gives $(n-1)!$ on the cap power, by finite differences. Any other monomial of the same total degree has a variable below its cap. Thus the tensor product of the functionals evaluates the desired coefficient times the product of the factorials, a nonzero integer multiplier. Repetitions within one mode contribute zero by the Vandermonde, leaving only $24\cdot120^2$ evaluations per pattern. Products are shared across patterns by recording which ones use each factor. This test and direct coefficient expansion agree. The default solver uses this particular exclusion as a shortcut. The coefficients-only option runs the general expansion without it.
