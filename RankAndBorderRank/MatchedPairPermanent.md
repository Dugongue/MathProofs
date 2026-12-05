# Matched two-row flattenings of the permanent

Let $P_n$ be the tensor with $n$ row factors $V=K^n$ whose coefficients are one on permutations of $[n]$ and zero elsewhere. All ranks are geometric, so we work over an algebraically closed field. A length-$r$ degeneration is an integral family $T(t)$ with special value $P_n$ and a decomposition into $r$ simple row tensors on its generic fiber, after an extension if needed. The coefficient poles may have arbitrary order.

**Theorem.** Suppose $n\ge4$. If $\lfloor n/2\rfloor-2$ disjoint pairs of rows have generic flattening rank $\binom n2$ across the pair versus its complement, then $r\ge 2^{n-1}$. In particular, the unrestricted geometric Segre border rank of $P_5$ is $16$ over every field. For $P_7$ a single pair of generic flattening rank $21$ forces $r\ge64$. The unrestricted all-row lower bound remains open.

Every pair cut of the special tensor has rank $\binom n2$. Indeed, its two-row image has basis $h_{ij}=e_i\otimes e_j+e_j\otimes e_i$ for $i<j$. More generally every $b$-row flattening has rank $\binom nb$, with an image basis given by the sums of all orderings of each $b$-subset. These basis vectors have disjoint support in every characteristic.

Liu proves the five-row result in characteristics zero and two via a fixed-point and Boolean-certificate argument. The calculation here works directly over the field in question. The peeling step below adapts the evaluation-space dimension argument for ordinary rank to generic tensors with persistent pair relations. The exterior multiplication uses the Koszul flattening method. [Liu, five-row border rank](https://hexagonmath.org/2611.01116v1) · [Liu, ordinary rank](https://hexagonmath.org/2611.01113v1) · [Han, Ju and Kim](https://arxiv.org/abs/2503.12032)

## Two linear facts about the degeneration

We may use a discrete valuation ring and extend its fields. For membership in the closure of sums of $r$ simple tensors, one obtains such a family by taking a curve through a point in the projective graph closure of the ordered sum, normalizing it, and passing to an extension to write the factors. The graph projects properly and contains the graph on the dense open where the projective sum is defined. In the restricted statement the pair-rank assumption is on the given family. Normalize its finitely many row lines to primitive integral vectors, putting all remaining scalars into the coefficients.

**A relation on a matched pair.** For a matched pair $I$, the special kernel of contraction by bilinear row forms is the annihilator of the span of the $h_{ij}$. It contains all equal-label forms $x_i y_i$ and all exchange forms $x_i y_j-x_j y_i$. These have no common zero on two projective row spaces. Indeed the exchange equations make the two nonzero vectors proportional, and then the equal-label equations cannot all hold. Choose one special kernel form nonzero at the projections of every marked summand by avoiding a finite union of proper linear hyperplanes. Here and below the marked list may include every summand. Generic and special contraction ranks are equal, so an invertible minor and block elimination lift this form to an integral form $g_I$ in the exact generic kernel. In particular, its evaluations at every generic summand are nonzero. This supplies both facts used in peeling: contraction by $g_I$ gives the zero tensor and multiplication by its evaluation values is injective.

**Removing a summand at a free endpoint pair.** On two other rows set $H=\langle h_{ij}:i<j\rangle$. It contains no nonzero simple tensor by the same equal-label and exchange equations. The two-row product of a chosen summand specializes to a simple line disjoint from $H$. There is an integral linear map to $H$ killing that generic two-row product and restricting to the identity on $H$ on reduction. To construct it, the constant basis of $H$ and the normalized marked product are independent on reduction. Extend them to an integral basis and prescribe the outputs. Applying this map keeps the special permanent under the natural inclusion of $H$ in the two-row tensor space. It kills the chosen summand exactly. The resulting factor for these two rows is regarded as one vector at that endpoint. Maps on disjoint endpoints can kill distinct summands.

## Adding lower bounds along a chain of cuts

Let $J_0\subset J_1\subset\cdots\subset J_m$ be nested sets of ordinary row slots obtained by adding one matched pair at a time. Any grouped endpoint pair always stays on the same side. We can also fix two further row slots and send their product to a bivector, then wedge with it on $V$. For a given simple summand this wedge map $V\to\Lambda^3 V$ has rank at most $c=n-2$ because its bivector is decomposable. In the ordinary matrix-flattening case use the identity on a scalar space and $c=1$.

Suppose $s$ summands survive the endpoint and bivector operations. Factor each generic wedge map as $B_h A_h$ through a $c$-dimensional vector space, filling unused dimensions by zero. Use the same factorization for every cut. Denote by $F_J$ the matrix on the full generic tensor with ordinary slots in $J$ used as inputs and the complementary ordinary slots as outputs. Its middle space is the direct sum of $s$ spaces of dimension $c$. In that middle space let $E_J$ be the span of

$$
  \bigl(\alpha(v_{h,J}) A_h x\bigr)_{h=1}^s
$$

over input covectors $\alpha$ and wedge inputs $x$. Here $v_{h,J}$ is the product on the input slots, using the grouped endpoint vector where applicable. The output map uses $B_h$, the complementary factors, and the summand weights. Its rank on $E_J$ is exactly $\operatorname{rank} F_J$.

For $I=J_j\setminus J_{j-1}$, coordinatewise multiplication by $g_I(v_{h,I})$ injects $E_{J_{j-1}}$ into $E_{J_j}$. The image lies in the output kernel there, since its output is a contraction of $g_I\mathbin{\lrcorner}T(t)=0$, followed by maps in disjoint slots. Rank-nullity, starting with $\dim E_{J_0}\ge\operatorname{rank} F_{J_0}$, gives

$$
 cs\ \ge\ \sum_{j=0}^m\operatorname{rank} F_{J_j}
 \ \ge\ \sum_{j=0}^m\operatorname{rank} F_{J_j}(0).
$$

The factorizations need only exist on the generic fiber. Each full matrix before taking a rank has an integral model from the total tensor and the integral operations. This is why the second inequality holds regardless of the summand poles.

There is also a quantitative version when the pair relations hold only on specialization. Choose any integral pair forms nonzero on the marked row pairs on reduction, with no generic annihilation requirement. Let $\delta_j$ be the generic rank of the matrix of the contraction by $g_{I}$ at that step, using the previous input slots, the new output slots, and the same exterior and endpoint operations. The injection carries $E_{J_{j-1}}$ into $E_{J_j}$ and its output there has rank precisely $\delta_j$. Its intersection with the output kernel therefore has dimension $\dim E_{J_{j-1}}-\delta_j$. Summing gives $cs\ge\sum_j\operatorname{rank}F_{J_j}(0)-\sum_{j\ge1}\delta_j$. The odd-row calculation below then gives the target $r\ge2^{n-1}$ whenever $\sum\delta_j\le n-5$.

## Even row count

Write $n=2m+4$. Leave two free endpoint pairs, put the first on the input side and the second on the output side, and put all $m$ matched pairs between them. Remove one distinct summand at each free endpoint. The ordinary special cut ranks are unchanged since each endpoint map fixes the two-row image of $P_n$. The input size runs through $2,4,\ldots,n-2$. Therefore

$$
 r\ge 2+\sum_{b=2,4,\ldots,n-2}\binom nb=2^{n-1}.
$$

There are at least two summands available by the one-row flattening. The case $n=4$ uses the single middle matrix cut and two different endpoint removals.

## Odd row count

Write $n=2m+5$. The five free rows supply an input endpoint pair, an output endpoint singleton, and two exterior rows. Remove one summand at the input endpoint pair. We next remove a different summand at the exterior rows while preserving the required special exterior flattening.

Denote the second exterior-row vector of this distinguished summand by $v(t)$. We can arrange $v(0)=e_i$ projectively. For clarity, apply a common diagonal change of coordinates $g(u)=\operatorname{diag}(u,u^2,\ldots,u^n)$ to the family at $t=u^N$ and divide the total tensor by $\det g(u)$. The special tensor is again $P_n$, since $g(u)^{\otimes n}P_n=(\det g(u))P_n$ and $N$ can exceed $n(n+1)/2$. In the normalized row line the least-weight nonzero residue coordinate now gives its coordinate limit. Pair flattening ranks stay unchanged on the generic fiber. Perform the preceding endpoint removal and kernel lifts on this reparametrized family. Equivalently one can specialize a projective marked configuration by the common diagonal torus.

Take distinct scalars $z_1,\ldots,z_n$ and the diagonal map $D_0 e_j=(z_j-z_i)e_j$. An integral map $D$ reducing to $D_0$ can kill $v(t)$ exactly: use a basis lifting the standard basis with normalized $v(t)$ in position $i$, and send that vector to zero. On the exterior slots group $a\otimes b\mapsto a\wedge Db$. This removes the second summand. At the special permanent, summing the two possible orders for a pair $j<k$ gives

$$
 (z_k-z_i)e_j\wedge e_k+(z_j-z_i)e_k\wedge e_j
 =(z_k-z_j)e_j\wedge e_k.
$$

Thus the choice of marked coordinate $i$ drops out of every special matrix. The input endpoint pair remains on the input side throughout. The ordinary input sizes $b$ in the chain are $2,4,\ldots,n-3$.

**Computing one special matrix.** Compress the ordinary row groups by their bases of subset words. This preserves the rank because the ordered copies of each input column or output row agree, and each subset has an ordered representative. The prior endpoint projection acts identically on the relevant two-row image, so grouping its two slots on one side leaves this computation unchanged. A source basis element $(e_i,B)$, with $|B|=b$, maps to

$$
 \sum_{\substack{j<k\\j,k\notin B\cup\{i\}}}
 (z_k-z_j)(e_j\wedge e_k\wedge e_i)\otimes e_{B\cup\{j,k\}},
$$

where the second output basis is indexed by complements of the output ordinary words. At this point $i$ is a running input index.

If $i\notin B$, every output basis term determines $i$ and $B$ by the two set differences of its indices. Such columns have disjoint nonempty supports since $b\le n-3$. Their rank contribution is $n\binom{n-1}{b}$. If $i\in B$, the outputs instead uniquely record $B_0=B\setminus\{i\}$, and are disjoint from the preceding supports. On the complement of $B_0$, of dimension $n-b+1$, this block is exterior multiplication on vectors by

$$
  \left(\sum_{j\notin B_0}e_j\right)\wedge
  \left(\sum_{j\notin B_0} z_j e_j\right).
$$

Its kernel is the two-plane of the displayed vectors. Thus its rank is $n-b-1$. Altogether the special rank is

$$
 R(n,b)=n\binom{n-1}{b}+(n-b-1)\binom n{b-1}.
$$

To sum it, write the second term as $n\binom{n-1}{b-1}-2\binom n{b-1}$. Summing the two adjacent binomials in the first part covers indices $1,\ldots,n-3$ of row $n-1$. The last part covers the odd indices of row $n$ except $n-2,n$. Consequently

$$
 (n-2)(r-2)\ \ge\sum_{b=2,4,\ldots,n-3} R(n,b)
 =(n-2)2^{n-1}-2n+2.
$$

This gives $r\ge2^{n-1}-2/(n-2)$. Since $n\ge5$ and $r$ is integral, $r\ge2^{n-1}$.

At $n=5$ there are no matched pairs. The single matrix has rank $40$ and unit cost $3$, giving $r\ge2+\lceil40/3\rceil=16$. At $n=7$ one matched pair gives ranks $133$ and $175$, with unit cost $5$, giving $r\ge2+\lceil308/5\rceil=64$.

## Upper bound and scope

In every characteristic the $2^{n-1}$-term sum

$$
 t^{-(n-1)}\sum_{S\subseteq\{2,\ldots,n\}}(-1)^{n-1-|S|}
 \left(e_1+t\sum_{j\in S} e_j\right)^{\otimes n}
$$

has integral total and specializes to $P_n$. A word survives inclusion-exclusion precisely when every non-anchor label is used, and at degree $n-1$ it uses each label once. In characteristic different from two one can also keep the tensor constant, using the sign expansion over $\epsilon_1=1$, $\epsilon_j\in\{1,-1\}$ with coefficients $2^{1-n}\prod_j\epsilon_j$ on $(\sum_j\epsilon_j e_j)^{\otimes n}$. Summing the signs forces each of labels $2,\ldots,n$ to occur an odd number of times, and the word length forces the remaining label to occur once. Hence the restricted lower bound is attained in those characteristics.

The lower-bound proof only needs one exact pair relation per designated pair whose evaluations are nonzero on every generic summand. Preserving the pair flattening rank guarantees that property. At $n\ge6$ the general Segre degeneration need not be presented with any of the required pair flattenings preserved. In particular the seven-row result with one preserved pair leaves the unrestricted seven-row case open.

## Seven rows with a nonzero pair contraction

Allow the flattening on the designated pair $I$ to have arbitrary generic rank. Make the same two endpoint and exterior removals as in the odd case. Use the two cuts $J_0,J_1=J_0\cup I$, and write their factorizations as $F_j=Y_jX_j$ through the common space of dimension $5(r-2)$, with zero padding if needed. Choose an integral pair form $g$ whose reduction annihilates the special pair image and is nonzero on every marked pair. The base-point argument above guarantees such a form. Write $\Gamma$ for the diagonal operator whose summand blocks are the evaluations of $g$ times the identity. It is invertible. Form the Laurent matrix

$$
\begin{pmatrix}Y_0\\Y_1\Gamma\end{pmatrix}
\begin{pmatrix}X_0&\Gamma^{-1}X_1\end{pmatrix}
=\begin{pmatrix}F_0&U\\V&F_1\end{pmatrix}.
$$

Here $V$ is the cut matrix of the contraction by $g$ with the disjoint endpoint and exterior operations already applied. Its entries are integral and vanish on reduction. Both off-diagonal blocks depend only on the original terms and their wedge operators because the same per-term factorization was used at both cuts.

If $V=0$, block triangularity over the fraction field gives $5(r-2)\ge308$. Otherwise let $N$ be the minimum valuation of a nonzero entry of $V$. Let $h$ count the nonzero Smith entries of $U$ of valuation at most $-N$, using the source and target lattices of the cut matrices. Then

$$
r\ \ge\ 2+\left\lceil\frac{308-h}{5}\right\rceil .
$$

Indeed, multiply the second block column by $t^{N-1}$ and the second block row by $t^{1-N}$, with $t$ a uniformizer. The lower left block still vanishes on reduction. Smith reduction supplies an integral invertible change of the second source basis such that deleting $h$ columns leaves the upper right block integral. The left change of basis in a Smith reduction can be undone over the valuation ring, so no change of the first diagonal block is necessary. The reduction of the second diagonal block loses at most $h$ in rank. The remaining matrix is integral with block triangular reduction, hence has generic rank at least $133+175-h$. Its rank is bounded above by the common middle dimension. In particular $h\le2$ suffices for the sharp lower bound of $64$. A uniform bound on $h$ for arbitrary degenerations has not been established.

## An unconditional lower bound in every row count

Denote the geometric Segre border rank by $\beta_n$. Fix $a,b,c\ge1$ with $n=a+b+c$ and $0\le p\le n-a$. Put $d=\binom{n-a}{p}$ and

$$
 R=\sum_{j=0}^{\min(p,b)}
 \binom n{p-j}\binom{n-p+j}{b-j}
 \binom{n-p-b+2j-a}{j},
$$

where a binomial with upper index less than its lower index is zero. Over every characteristic,

$$
 \beta_n\ \ge\ \binom a2+\beta_b+\beta_c-2+\left\lceil R/d\right\rceil .
$$

**Removing terms on the two ordinary row groups.** Let $H_s\subset V^{\otimes s}$ be the span of the sums of the orderings of each $s$-subset. Every nonzero tensor in $H_s$ has border rank at least $\beta_s$. Project each row onto the labels of a subset with nonzero coefficient. Its term gives a scalar multiple of $P_s$ and all the other terms vanish. Take $\beta_s-1$ marked products of $s$ rows. Their span on the generic fiber specializes in its Grassmannian to a subspace $W_0$. Every vector of $W_0$ lifts to an integral vector in the generic span, and therefore has border rank at most $\beta_s-1$. Thus $W_0\cap H_s=0$. There is an integral projection to $H_s$ killing that marked span on the generic fiber and fixing $H_s$ on reduction. Indeed the saturated lattice of the span and the constant basis of $H_s$ have jointly independent reductions, which extend to an integral basis. Use this construction on the disjoint ordinary groups of sizes $b,c$, assigning distinct terms to them.

**Removing terms on the exterior rows.** Assign $i-1$ further distinct terms to exterior row $i$, for $1\le i\le a$. Their row lines span a generic subspace $W_i$ of dimension at most $i-1$. We may simultaneously make the limits of the $W_i$ coordinate planes. To see this, first extend each generic plane to a point of its Grassmannian over the valuation ring. Reparametrize by $t=u^M$ and apply the common diagonal action with successive weights $2^1,\ldots,2^n$ on all row slots. Distinct subsets have distinct weight sums, so for $M$ larger than the sum of the weights the unique lowest surviving Plücker coordinate determines the coordinate limit. After dividing the total tensor by the determinant of the diagonal map, its special value remains $P_n$, as above. The ordinary endpoint projections can now be chosen on this reparametrized family.

Fix distinct scalars $z_\ell$. Choose a monic polynomial $f_i$ of degree $i-1$ vanishing on the $z_\ell$ indexing the coordinate limit of $W_i$. The diagonal operator with entries $f_i(z_\ell)$ lifts to an integral operator $D_i$ killing $W_i$ exactly, by extending a basis of its saturated lattice to a basis of the full lattice. Use exterior multiplication by $D_1v_1\wedge\cdots\wedge D_av_a$ on $\Lambda^p V$. It kills every assigned term and has rank at most $d$ on each surviving product. The two ordinary group vectors give a matrix of rank at most one on that product. Thus the matrix rank of the entire operated tensor is at most $d$ times the number of surviving terms.

**Rank on specialization.** Compress the ordinary group images by sending the ordering sum of each subset to its subset basis vector. Their projections fix those images on the special tensor. For each $a$-subset $A$ the exterior coefficient is $\Delta_A=\det(f_i(z_\ell))_{1\le i\le a,\ \ell\in A}$, with labels in increasing order. The change from monomials to the monic polynomials is unit lower triangular, so these are the usual Vandermonde minors. Write $e_S$ for the increasing exterior basis and $x_T$ for the ordinary subset basis, with complementary labels on the output group. The resulting special map is

$$
 e_S\otimes x_T\longmapsto
 \sum_{|A|=a,\ A\cap(S\cup T)=\varnothing}
 \Delta_A(e_A\wedge e_S)\otimes x_{A\cup T},
 \qquad |S|=p,\quad |T|=b .
$$

Its independent blocks are indexed by the two unchanged differences $S\setminus T$ and $T\setminus S$. For $j=|S\cap T|$, removing both differences leaves $m=n-p-b+2j$ labels. On those labels the block is exterior multiplication from degree $j$ by the decomposable $a$-vector with minors $\Delta_A$. Placing the fixed exterior difference first in the exterior basis removes the associated basis signs. When $m\ge a$ the vector is nonzero by Vandermonde, and the block has rank $\binom{m-a}{j}$ by choosing a basis in which it is a scalar times the first $a$ basis vectors wedged together. For $m<a$ the block is zero. Counting the ordered choices of the differences gives $R$.

There are $\binom a2+\beta_b+\beta_c-2$ assigned terms in total. If fewer terms were available, one could pad to that number with zero-weight products, kill them all, and contradict $R>0$. For $R=0$ the same assignment count alone need not give a contradiction, but here $R>0$ throughout the stated range. Indeed one can choose $S,T$ in an $(n-a)$-subset since $p,b\le n-a$, so an $a$-subset of the complement gives a nonzero matrix entry. Specialization now gives the asserted inequality.

Taking $a=b=c=p=1$ gives $\beta_3\ge4$. Also $\beta_1=1$ and $\beta_2=2$ by ordinary matrix rank. For $(n,a,b,c,p)=(8,3,2,3,3),(9,4,2,3,3),(10,4,3,3,3)$, the respective pairs $(R,d)$ are $(944,10),(1818,10),(7280,20)$. The resulting unconditional lower bounds are $102,192,376$.

## Verification scope

The degeneration, specialization, exterior-rank and endpoint arguments above are mathematical proofs in prose. Lean checks the following rank-nullity and integer-rounding lemmas. Exact elimination reproduces the ranks $40,133,175$ over fields of orders $8,9,101$, and the grouped block computations give $944,1818,7280$ modulo both $11$ and $13$.

```lean
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic

namespace PermanentCut

theorem peel {K U V W : Type*} [Field K] [AddCommGroup U] [Module K U]
    [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    [FiniteDimensional K V] (f : V →ₗ[K] W) (j : U →ₗ[K] LinearMap.ker f)
    (hj : Function.Injective j) :
    Module.finrank K f.range + Module.finrank K U ≤ Module.finrank K V := by
  rw [← f.finrank_range_add_finrank_ker]
  exact Nat.add_le_add_left (LinearMap.finrank_le_finrank_of_injective hj) _

theorem oddRounding (n r target : ℕ) (hn : 4 < n)
    (h : (n - 2) * target ≤ (n - 2) * r + 2) : target ≤ r := by
  by_contra! hlt
  have hm : (n - 2) * (r + 1) ≤ (n - 2) * target := Nat.mul_le_mul_left _ hlt
  rw [Nat.mul_add, Nat.mul_one] at hm
  omega

end PermanentCut
```
