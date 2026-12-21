# Perfect families of affine tests and an example beyond countable cliques

We pass from finitely many relative slopes to a Cantor family. The point of using a tree is that it can avoid a prescribed null relation on **every** finite tuple of distinct branches, with a single positive-measure host valid at once for all branches. A countably infinite tuple alone need not detect the obstruction.

The [perfect relation test](PerfectRelations.md) gives another proof for relations depending on group quotients, including countably many analytic covering pieces. Here the affine family is selected simultaneously over one large compact set of bases. It handles arbitrary null relations in the joint base and slope coordinates after allowing a common change of scale. This distinction matters for the [density-point construction](AffineDensity.md), which supports entire infinite products with sufficiently small factors. Its implanted copies in the compact null set have base in a null set when the limit point is used as anchor. Thus the unary saturation test below removes those copies, without claiming that it removes all other copies in that host.

## 1. Simultaneous transversality

Let $E\subset[0,1]$ be compact of positive measure. Put $h=(s,z)$ for the affine map $w\mapsto sw+z$ with $s>0$. Fix an open rectangle $V$ around $(1,0)$ with compact closure in the positive-slope half-plane. For each $m\ge1$ let $R_m$ be a conull Borel subset of
$$
 [0,1]\times V^m .
$$

**Lemma.** For every $\varepsilon>0$ there are a compact $F\subset E$, $|E\setminus F|<\varepsilon$, and a continuous family $h_\theta\in V$ indexed by $\theta\in\{0,1\}^{\mathbb N}$ with pairwise distinct slopes, such that
$$
 h_\theta(F)\subset E,\qquad
 (x,h_{\theta_1},\ldots,h_{\theta_m})\in R_m
$$
for every $x\in F$ and every ordered tuple of distinct branches of every finite length $m$.

This is a simultaneous variant of the measure selection argument of [Mycielski, Algebraic independence and measure](https://doi.org/10.4064/fm-61-2-165-169). Here one compact set of base points works for all the tuples, with an additional affine containment requirement. We give the details because a direct intersection of uncountably many conull sets would be unjustified.

**Proof.** For every $m$ fix an increasing compact exhaustion $K_{m,l}\subset R_m$ up to a null set, by inner regularity. An affine tuple $H\in V^m$ is called regular if the sections $(K_{m,l})_H$ in $x$ increase to a conull set in $[0,1]$, and for every $l$,
$$
 \lim_{r\downarrow0}
 \dashint_{\|H'-H\|_\infty<r}
 |(K_{m,l})_{H'}\triangle(K_{m,l})_H|\,dH'=0 .
$$
Almost every tuple is regular by Fubini and Lebesgue differentiation applied to the indicator in the tuple variable at fixed $x$, followed by bounded convergence in $x$. Use the maximum norm for the parameter coordinates. Also, for $P_h=\{x\in[0,1]:h(x)\in E\}$, the map $h\mapsto1_{P_h}$ is continuous in $L^1$ by approximation of $1_E$ by continuous functions and the change of variables with slopes bounded away from zero.

Start the binary tree at the identity. Choose positive stage budgets $\varepsilon_j$ summing to less than $\varepsilon$. At level $j\ge1$ choose two children near each parent, all with distinct slopes, so that each ordered tuple of distinct level-$j$ vertices is regular. Keep closed parameter boxes in $V$ around the chosen vertices, of diameter less than $2^{-j}$, contained in the respective parent boxes and with pairwise disjoint slope intervals at the level. The initial box can be any small box about the identity in $V$.

At each level impose two sorts of tests on $x\in E$.

* For each new vertex $h$ require $x\in P_h$.
* Every ordered tuple of distinct new vertices inherits the compact test $K_{m,l}$ of its parent tuple if the parents are distinct and have a test. Otherwise give it a fresh compact test $K_{m,l}$, choosing $l$ large enough to lose arbitrarily little measure in $x$. Require membership in its section.

One can make the total additional loss at level $j$ less than $\varepsilon_j$. Indeed, sample all children independently in cubes of common small radius about their parents. Regularity of all new tuples and distinct slopes hold almost surely. The new losses of the first kind are bounded by the sum of measures of the differences from the parent sections, which tends to zero by continuity. For the inherited tests the expected sum of the section differences from parent sections tends to zero by regularity, since a tuple of children with distinct parents is uniform in a product cube about the parent tuple. There are only finitely many requirements. Choose a realization within half the budget, then assign the fresh tests within the rest. Boxes can be chosen after this selection.

The intersection of all tests inside $E$ is compact and has the required measure. The boxes give continuous limits with distinct slopes. Closedness of $E$ gives the first assertion. Every finite tuple of distinct branches separates at some level and from that level on inherits a single compact test. Passing to the limit proves the second assertion. $\square$

## 2. An application to surviving parameters

Fix a bounded infinite pattern $A$ and $a\in\overline A$, and write
$$
 D=\{(y,t):t\ne0,\ y+t(A-a)\subset E\}.
$$
For each $m$ let $B_m\subset D^m$. Suppose the set of tuples
$$
 ((y_i,s_i))_{i=1}^m,\qquad s_i>0,\qquad
 \exists u\ne0:\ ((y_i,s_i u))_{i=1}^m\in B_m
$$
has Lebesgue outer measure zero in $\mathbb R^{2m}$.

**Perfect-family test.** If every compact Cantor subset of $D$ with distinct absolute scales contains an ordered tuple of distinct points in some $B_m$, then $A$ fails measure universality.

Indeed take a Borel null hull of each indicated set and forbid its preimage under
$$
 (x,(s_i,z_i)_i)\longmapsto ((s_i x+z_i,s_i))_i.
$$
These preimages are null by the unit absolute Jacobian at fixed $x$ and Fubini. Apply the lemma with $\varepsilon<|E|$. A copy $x+u(A-a)$ in $F$ has $x\in F$ by closedness. Then $\theta\mapsto(h_\theta(x),s_\theta u)$ embeds the Cantor space into $D$, avoiding every forbidden tuple. This contradicts the hypothesis.

**Scale-only form.** Let $D_{\log}=\{\log|t|:(y,t)\in D\}$. If there is a null set $Z\subset\mathbb R$ such that every Cantor subset of $D_{\log}$ contains two distinct points with difference in $Z$, the test applies. Take $B_2$ defined by this difference condition. Its indicated saturation is null since $\log(s_1/s_2)\in Z$ is a null restriction by a smooth change of variables. More generally the differences from the first point of an $m$-tuple can be tested against any prescribed null set in $\mathbb R^{m-1}$.

## 3. A compact zero-dimensional example with free countable sequences

We use the digit-block construction of [theopavlove, notes 2494994 and 2495003](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2), related to the [countable-piece argument, note 2496164](https://lefttosolve.com/p/Erdos120.erdos_120.R1.H2). We vary the block assignments according to a graph on finite words. The threshold of three mismatches below allows infinitely many simultaneous tracks with pairwise distance at most two.

We construct a compact $D_*\subset [0,2]$ of Hausdorff dimension zero, a null set $Z$, and numbers $\delta_i>0$ tending to zero, with two properties.

* Every uncountable subset of $D_*$ contains two distinct points with difference in $Z$.
* For **every** sequence $0\le t_i\le\delta_i$, $i\ge1$, some $x$ satisfies $x\in D_*$ and $x+t_i\in D_*$ for all $i$.

In particular, the obstruction for single differences in $Z$ need not hold for countably infinite sets. Choose the $t_i$ independently with continuous uniform laws on those intervals. Almost surely all pairwise differences, including differences from zero, avoid $Z$, and the points are distinct.

**Construction.** Index tracks by infinite binary words $\alpha$. List the following blocks in increasing order of level $n\ge1$, with any order within a level.

1. For every word $v$ of length $n$, one block assigned to all tracks extending $v$.
2. For each unordered pair $v,w$ of length $n$ words differing in their last bit and in at least three positions in total, one block assigned to all tracks extending either word.

Write $j$ for the serial index of a block. Its binary positions run from $P_j+1$ through $Q_j$, with $P_1=0$, $P_{j+1}=Q_j+2$, and $Q_j=4(P_j+j)^2$. The two intervening positions are free. On the circle $\mathbb R/\mathbb Z$ let $C_\alpha$ be the images of the binary series whose digits vanish throughout every assigned block. Put
$$
 D_*=\{x\in [0,2]:x\bmod1\in\bigcup_\alpha C_\alpha\}.
$$
This is compact by continuity of the binary sum and projection of the closed joint constraints. At each block the constrained numbers in $[0,2]$ lie in at most $3\cdot2^{P_j}$ closed intervals of length $2^{-Q_j}$. Every track is constrained infinitely often. Since the sums of the powers of the diameters over all these covers converge for every positive power, the limsup has Hausdorff dimension zero and contains $D_*$.

Let $Z$ be the limsup of the same-block differences of the covering sets. The analogous sums converge using $9\cdot2^{2P_j}$ intervals of length $2^{1-Q_j}$, so $Z$ has Hausdorff dimension zero. In an uncountable subset of $D_*$ choose a witnessing track for each point. Two equal tracks immediately give a difference in $Z$. Otherwise some two tracks must differ infinitely often, since each eventual-agreement class is countable. Their prefixes differ at the last bit and have at least three discrepancies at infinitely many levels, giving infinitely many simultaneous blocks. This proves the first property.

For the second property use the all-zero track for $x$ and the track with its only one in position $i$ for $x+t_i$. At level $n$ the selected tracks represent the all-zero prefix and the $n$ distinct single-one prefixes. No pair is separated by three discrepancies. Thus any one block constrains either none of these tracks, one of the single-one prefixes, or just the group consisting of the root and all $i>n$. Put $\delta_i=2^{-Q-4}$ where $Q$ is the last block endpoint before level $i$, using $Q=0$ if there is no such block.

At a block constraining a singleton use offset $t_i$. At a block constraining the group use offset zero. For the designated offset $t$ impose the stronger condition
$$
 \{2^{P_j}(x+t)\}\in
 [2^{P_j-Q_j}/4,\,3\cdot2^{P_j-Q_j}/4],
$$
where braces denote fractional part. This is closed on the circle and enforces the zero digits. At a group block the bound $t_i\le2^{-Q_j-4}$ for $i>n$ ensures the original zero digits also for every member of the group.

Any finite set of these conditions can be met by working from the last block to the first. With the finer bits fixed, varying the bits of $x$ from $P_j+1$ through $Q_j+2$ gives an equally spaced circle grid of step $2^{P_j-Q_j-2}$ for the displayed fractional part. This meets the indicated interval of twice that length and does not disturb later conditions. Compactness gives a simultaneous solution. Lift $x$ to $[0,1]$. The strict margins ensure the assigned binary digits vanish for each shifted number, proving the claim.

This is a model of exceptional log scales. For a normalized decreasing positive sequence $b_i\to0$ starting at one, actual copies at log scales $D_*-2$ can also be put into a compact null appendage $\{0\}\cup\bigcup_i b_i\exp(D_*-2)$ as in the digit-track construction. The model itself is not an assertion that all exceptional scales of a positive-measure host have this form.


## 4. A density criterion with countably many null tests

The perfect-family test yields an intrinsic form using only the actual exceptional set. Suppose $A$ is measure universal. For compact $E$ of positive measure and $D$ as above, there must exist a Cantor subset of $D$ with distinct absolute scales satisfying the following statement simultaneously for every $m\ge2$. For each ordered tuple of distinct points $(y_i,t_i)$ of this subset and each choice of open neighborhoods $O_i$ of these points, the vector
$$
 ((y_i)_{i=1}^m,(\log|t_i/t_1|)_{i=2}^m)
$$
is a Lebesgue density-one point in $\mathbb R^{2m-1}$ of the image of $\prod_i(D\cap O_i)$ under this same map. One may also require density one for the image onto the $m-1$ log ratios alone. Thus failure to find any such subset is sufficient for avoidance.

Indeed restrict to a countable basis of open neighborhoods. The images are countable unions of compact sets since $D$ is closed away from the zero-scale axis. By the density theorem the points in each image failing the density-one condition form a null set. For either image, pull the bad part back to define a forbidden tuple. Its saturation in the perfect-family test is null by the smooth change of variables from positive slopes to first slope and log ratios, adding free base coordinates if necessary. Take the countable union of forbidden tuples for each arity and apply the test. Arbitrary open neighborhoods follow by taking smaller basis neighborhoods.


## 5. The full affine group, locally

Here is a version giving the countable configurations in *every* nonempty relative open set. We use the notation and nested squares of [the finite-versus-countable construction](InfiniteConfigurations.md), with a different graph. In every nonempty open set in the real affine group there is a compact nonempty set $S$ of Hausdorff dimension zero with both of the following properties.

* In each nonempty relatively open $O\subset S$ there are neighborhoods $V_i$ of the identity for $i\ge1$ such that for every sequence $h_i\in V_i$ some $g\in O$ satisfies $h_i g\in O$ for all $i$.
* There exists a fixed set $N$ of Hausdorff dimension zero in the group such that every uncountable subset of $S$ contains distinct elements $g,g'$ with $g'g^{-1}\in N$.

**Proof.** Use binary labels. At every level list all single prefixes and all pairs of prefixes of Hamming distance at least three. Use exactly the squares $Q,Z_h$ and depths $D_h$ of the linked construction. Define $S$ by the active tests as there. Compactness and the zero dimension of the same-entry product limsup follow from the same covers. Each label has infinitely many active entries. In any uncountable family, either a label repeats or two labels differ in at least three coordinates, because only countably many labels differ from a fixed one in at most two places. The corresponding two points are simultaneously active infinitely often. Take $N$ to be the image of the same-entry product limsup under the relative group map in the original coordinates.

Choose a prefix and a cell inside the ambient open set defining $O$ exactly as in that construction, after level $n$. Extend the prefix by zeros for the base label and flip the bit at position $n+i$ for label $i$. Let $V_i$ be so small that left multiplication in the normalized coordinates has scalar slope between $1/2$ and $2$, moves points of the central half of the initial cell inside the cell, and moves every point of the unit square by less than $2^{-D_H}/8$ in maximum norm, where $H$ is the last entry of level $n+i-1$.

At every later entry, the distinct prefixes in the chosen family have mutual Hamming distances at most two. Thus at most one of these prefixes can be tested there. If it belongs to one point only, use the single-image nested square step of the linked proof, retaining a square of side $2^{-D_h}/4$ for the base point. Otherwise it is the base prefix, with the base and all points whose flipped bit still lies in the future. Inside the current square of side $2^{-D_{h-1}}/4$ take a whole square of $Z_h$ and retain its central quarter in side length. All the future images belong to the same tested square by the displacement bound above. With no active prefix take any subsquare of the required size. Starting inside the central half of the initial cell, nested compactness gives the desired base point and all its images. $\square$

If the surviving affine parameters of a positive compact host are contained in such an $S$, the perfect-family test gives nonuniversality. Indeed for pairs the constraint $g'g^{-1}\in N$ pulls back to the same constraint on the two outer affine maps, since the inner copy cancels. Explicitly for an inner base $x$ and scale $u$ the two images are the compositions of the outer maps with $w\mapsto x+u(w-a)$. The group quotient of two independent outer maps belongs to $N$ on a null set by smooth change of variables. Equivalently in the normalized coordinates of Section 2, the quotient has slope $s_2/s_1$ and translation $y_2-(s_2/s_1)y_1$ and is independent of $u$.


## 6. Keeping the original copy as a member

In fact, for the same forbidden tuples of Section 2, after an arbitrarily small loss from $E$ **every** surviving copy in the resulting compact $F$ belongs to a Cantor subset of $D$ avoiding all the forbidden tuples and having distinct absolute scales. The other copies are required only in $E$.

First note that the null saturation in Section 2 remains null in the free coordinates if any one $s_i$ is fixed to one. Indeed the saturated set is invariant under common positive rescaling. In the smooth coordinates given by all the bases, the ratios $s_j/s_i$ for $j\ne i$, and $s_i$, it is a product with the positive half-line. Apply Fubini to a Borel null hull in these coordinates. In particular the normalized slice is contained in a Borel null set. When the $i$th affine map is the identity, its base is $x$. For the other maps the transformation from $(x,(s_j,z_j)_{j\ne i})$ to all bases and remaining slopes has unit absolute Jacobian. The resulting forbidden set in the free variables is null.

In the selection lemma keep the identity at the all-zero branch forever. Use separate conull tests on tuples without the identity and tuples with the identity in each specified position, in the latter case using the normalized slices just established. Choose compact approximations and define regularity in the free tuple variables separately in each case. In arity one with the identity fixed, use compact subsets of the conull set of bases directly. Sample only the nonidentity children, keeping the zero branch fixed. A tuple inherits its parent test only when the parents are distinct and the same positions are designated identity at both levels. When a branch first departs from the identity, use a fresh test on that tuple. Thus all inherited tests still involve independent cube perturbations of precisely the free coordinates, and the loss argument is unchanged. Every distinct finite tuple eventually separates and its identity designations stabilize. Therefore all limiting tests hold, and now the family of images of each surviving copy includes the copy itself.
