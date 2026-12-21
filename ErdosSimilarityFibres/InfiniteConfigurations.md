# All finite relative configurations can survive locally, yet countable tests remove them

Let $\mathcal G$ be the affine group of the real line. Use coordinates $g=(b,t)$, $t\ne0$, with action $g x=b+t x$, identity $e=(0,1)$ and product given by composition. We measure dimension in the two coordinates. For a compact host $K$ and an infinite real pattern $A$, let
$$
 \mathcal P_K(A)=\{g:g A\subseteq K\}.
$$
For compact hosts we may replace $A$ by its closure.

The starting points are theopavlove's [notes 2494994 and 2495003 on the Left to Solve board](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R2.H2&since=0) on adding exceptional scales using complementary blocks of digits, and [notes 2496164 and 2496185](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R1.H2&since=0) on finite configurations on countably many compact pieces. The latter use Baire category to overcome the former example. We give a different example in the full affine group that retains *every* sufficiently small finite configuration inside *every* relatively open piece, and a countable extension of the removal argument that handles it. The distinction also holds on the log scale axis.

## 1. The configuration theorem

**Theorem 1.** In every nonempty open part of $\mathcal G$ there is a nonempty compact set $S$ of Hausdorff dimension zero with the following properties.

* For every nonempty relatively open $O\subset S$ and integer $m\ge1$, there is a neighborhood $V$ of $e$ such that for every $h_1,\ldots,h_m\in V$ there exists $g\in O$ with $h_i g\in O$ for all $i$.
* There is a countable union $R$ of compact sets in $S^2$ of Hausdorff dimension zero such that every sequence of points of $S$ has a pair of distinct indices whose ordered pair belongs to $R$. In particular $N=\{g' g^{-1}:(g',g)\in R\}$ has Hausdorff dimension zero.

Thus each nonempty relatively open part has lower box dimension two. Indeed, take $m$ relative elements. On $O^{m+1}$ the map to the $m$ quotients by the first entry is Lipschitz and its image contains an open subset in dimension $2m$. Covering the factors at a common scale gives lower box dimension at least $2m/(m+1)$ for $O$. Let $m$ increase. By Baire's theorem $S$ cannot be covered by countably many compact sets each missing arbitrarily small relative configurations of some fixed finite size, even when that size depends on the piece.

**Construction.** Start with a closed axis-parallel square $Q$ of positive side length in the specified region. Use coordinates normalized by the same positive affine rescaling on the two axes up to translations, identifying $Q$ with $[0,1]^2$. In these coordinates left multiplication by $h$ near $e$ acts on the plane as a translation followed by scalar dilation of ratio between $1/2$ and $2$. The same scalar acts on both coordinates.

Use labels in the compact space
$$
 \Lambda=\prod_{n\ge1}\{1,\ldots,n+1\}.
$$
Two labels are adjacent if they differ at exactly one coordinate. Every cylinder of labels contains arbitrarily large finite cliques, by varying one sufficiently late coordinate. There is no infinite clique. Relative to a fixed member of a clique, every other member must change the same one coordinate to remain adjacent to the others, and that alphabet is finite.

For each prefix length $n=1,2,\ldots$, list all singleton prefixes and all pairs of prefixes differing in at least two coordinates. Process these finite lists in order. Number their entries consecutively by $h$. A label is active at entry $h$ if its prefix belongs to that entry. For distinct labels differing in exactly one coordinate, at most one is active at any entry after that coordinate has entered the prefix. The same holds for a finite clique formed by varying one coordinate, jointly for the whole clique. For any two nonadjacent labels, including identical ones, both are active at infinitely many common entries.

Put $D_0=0$, $D_h=(D_{h-1}+20)^2$. At entry $h$ let $Z_h$ be the union inside the unit square of the closed dyadic squares of side $2^{-D_h}$ whose lower left corners have both coordinates of the form $(k+1/2)2^{-D_{h-1}-10}$ for integers $k$. Keep only whole squares. For each label retain the points belonging to $Z_h$ at every active entry. Let $S$ be the union over the labels, returned to the original coordinates. The closed conditions on the product of the square and the label space make $S$ compact. Every dyadic square of depth $D_{h-1}$ has many retained children strictly in its interior, so retention is nonempty.

For $R$ take pairs of retained labelled points whose labels are identical, and separately those whose labels differ at two specified coordinates. Project to the two points and take the union over all specified coordinate pairs and the identical case. These compact images define $R$ and are contained in the limsup of $Z_h^2$ after normalization. Every sequence has a required pair by the clique property. Each product $Z_h^2$ has a cover of order $2^{4(D_{h-1}+10)}$ sets of diameter $O(2^{-D_h})$. The sum over $h$ of the costs at every positive exponent converges. Hence the limsup has Hausdorff dimension zero by covering with tails. This gives the claim for $R$ and for $S$ by the diagonal. The quotient is Lipschitz on $Q^2$.

**Local configurations.** Pick a point in $O$ with a witnessing label. Go to the end of a prefix length $n$ so late that a sufficiently small dyadic cell at that depth containing the point lies in the ambient open set defining $O$. Choose it to obey all the active tests so far. Indeed every later active square containing the point lies strictly inside a unique earlier cell at every preceding designated depth. Such later active squares always exist. Their ancestors at active depths containing the point must be retained.

Choose $m+1$ extensions of the common prefix differing only at coordinate $n+1$, having increased $n$ if necessary. Include $h_0=e$ with the given transformations. In normalized coordinates take the central square of half the side of the chosen cell. For all $h_i$ sufficiently close to $e$ its images lie inside the chosen cell.

Continue through all later entries. Maintain a closed square of possible base points of side $2^{-D_{h-1}}/4$. All $m+1$ images already satisfy their respective earlier tests. At most one of the chosen labels is active now. For that label the image of the current square has side at least $2^{-D_{h-1}}/8$ and hence contains a whole square in $Z_h$ by the corner spacing. Its inverse image has side at least $2^{-D_h}/2$. Choose a closed subsquare of side $2^{-D_h}/4$ in that inverse image. When there is no test simply take a subsquare. Nested compactness gives a base $g$ and all the images in $O$. This proves Theorem 1. $\square$

## 2. Implanting actual copies

Take a countably infinite compact pattern $A$ and a compact host $K\subset[0,1]$. Choose $Q$ with $g A\subset(0,1)$ for all $g\in Q$, possible by boundedness. Put
$$
 F=\bigcup_{g\in S}g A,\qquad K^*=K\cup F.
$$
Then $F$ is compact by continuity on $S\times A$ and has Hausdorff dimension zero by countability of $A$. In particular $|K^*|=|K|$. The actual family of copies in $K^*$ contains $S$ and so fails the countable compact finite-configuration test even in the full affine plane.

**Proposition 2.** The parameters of copies with infinitely many distinct points in $F$ have Hausdorff dimension zero. Every other copy in $K^*$ is a copy in $K$ after deleting a finite subset of $A$.

Indeed write the distinct hits as $h a_i=g_i b_i$, $a_i,b_i\in A$, $g_i\in S$. Some pair of indices has $(g_i,g_j)\in R$. For fixed $a_i\ne a_j,b_i,b_j$, the two equations determine both coordinates of $h$ by a Lipschitz map on $Q^2$. Take a countable union over the possible point choices. The other assertion is immediate. $\square$

For instance take $A$ to be a strictly decreasing positive null sequence together with zero. If all tail-copy parameter sets in $K$ are null for a specified Hausdorff gauge bounded above by a positive power near zero, that nullity persists in $K^*$. The same holds for the scale projection and, by localization away from zero, the logarithm of the absolute scale. Yet this last set contains a compact subset having all sufficiently small finite additive configurations in every nonempty relatively open part. Project $S$ to the log axis and lift an open part by continuity. Apply Theorem 1 with $h_i=(0,\exp u_i)$. This gives the assertion for arbitrary sufficiently small shifts $u_i$. As in the dimension argument above, no countable compact cover of that projection by pieces of lower box dimension below one is possible.

The countability of $A$ is used for the implant. The general infinite similarity conjecture reduces to such sequences by taking a convergent subsequence and using compact hosts to include its limit.

## 3. A countable test that succeeds on this example

Call a finite or countably infinite subset $B$ of the affine group independent for a set $N\subset\mathcal G$ if $b'b^{-1}\notin N$ whenever $b,b'$ are distinct members of $B$.

**Theorem 3.** Let $K\subset[0,1]$ be compact and $0<\epsilon<|K|$. Suppose the parameters of all copies of $A$ in $K$ are covered by countably many compact pieces $S_i$. Assume for each $i$ that there is a planar null set $N_i\subset\mathcal G$ for which $S_i$ contains no infinite independent subset. Then some compact $E\subset K$ with $|K\setminus E|<\epsilon$ contains no affine copy of $A$.

More locally, one can eliminate copies in any compact parameter region $B$ if all copies in $K$ in an open neighborhood of $B$ belong to the union. This local statement applies to a countable exhaustion with summable losses.

**Proof.** Choose affine $h_j$ arbitrarily near $e$ and put $E_0=K$, $E_j=E_{j-1}\cap h_j^{-1} E_{j-1}$. Require loss below $\epsilon 2^{-j-1}$ and both coordinates within $\delta 2^{-j}$ of the identity, with $\delta$ small. This is possible on an open neighborhood by continuity of affine changes in $L^1$. For all binary sequences the ordered products
$$
 P(\omega)=\prod_{j=1}^\infty h_j^{\omega_j}
$$
converge uniformly with slope bounded away from zero, since slopes multiply with summable deviations and translations add with uniformly bounded prefix factors. Take $\delta$ small enough that $P(\omega)B$ stays in the specified neighborhood in the local version. Finite iteration and closedness give $P(\omega)E\subset K$ for the compact intersection $E$.

At stage $j$ also choose $h_j$ distinct from earlier choices and require, for every $i$, every $k<j$ and every binary prefix product $P$ of length less than $k$,
$$
 P h_j h_k^{-1} P^{-1}\notin N_i\cup N_i^{-1}.
$$
These are only countably many exclusions of null sets since multiplication and inversion are smooth diffeomorphisms in the variable being chosen. Thus such a choice exists.

If $g A\subset E$ in the target range, the compact binary choice space is covered by the closed preimages of the pieces under $\omega\mapsto P(\omega)g$. Some piece $S_i$ contains the image of a cylinder by Baire. Fix the corresponding prefix $P$ and choose exactly one later bit to be one. The resulting points $P h_j g$ form an infinite independent subset of $S_i$ by the displayed exclusions, a contradiction. $\square$

The same proof works if $N_i$ is meagre instead of null by Baire in the selection neighborhoods. One can use the additive log group for a statement about log-scale pieces alone, acting by dilations. The affine version applies to $S$ of Theorem 1 with the null set $N$ there, while every fixed finite configuration test fails on every relatively open part. In the implant construction the theorem addresses the planted family if the indicated neighborhood hypothesis holds. There is no reason to assume that the rest of the copies in an arbitrary host obey the same condition.

## 4. A consequence for actual nonuniversality tests

There is an equivalent direct criterion for a bounded infinite pattern $A$ to fail measure universality. For some positive compact $K$, the family of its copies is a countable union of compact pieces satisfying the hypothesis of Theorem 3. Sufficiency was proved above and necessity follows by taking an avoiding compact host. The useful implication is sufficiency with nonempty pieces. It requires control of relations on copies, whereas small Hausdorff gauge alone does not give the stated pair condition.
