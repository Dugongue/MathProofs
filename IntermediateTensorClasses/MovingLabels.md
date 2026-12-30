# Joint permutation signs on hidden orbits and local frames for moving slices

We give two reductions for the signed code interval of the [catalogue](../TensorDeterminantComparisons/Catalogue.md). The first removes signs even across arbitrarily many correlated alternating actions. The second allows unbounded residual dimension in moving matrix lists, using frames on the individual indecomposable summands of a projected list. Both preserve the entire attainable sign profile. The first may change the isomorphism realizing that profile.

## 1. Ordinary and signed comparisons

Fix a finite field $F$. The ordinary problem is permutation equivalence of linear codes with colored coordinates. We allow additional bounded-arity relations on coordinates and auxiliary sorts, and codes on other coordinate lists subject to the same permutations. All lists and relations are explicit. A sign records the permutation bit between the displayed orders on a union of colors, with $0$ for even. The signed problem allows polynomially many binary affine equations on these bits. We use bits even in characteristic two.

By [MovingCodes, Section 1](../TensorDeterminantComparisons/MovingCodes.md), simultaneous comparisons of this kind combine into one code. Briefly, convert relations to a colored graph by tuple vertices and position vertices. Use basis columns for vertices and columns equal to sums of their endpoints for edges. For each additional code take a new summand with generator columns $v_i$ spanning it. Include these columns and also the columns $e_i+v_i$ in separate colors, where $e_i$ is the corresponding vertex column. An invertible change of row basis preserves the summands and ties the action on all columns to the graph permutation. The argument includes repeated or zero columns. Thus different required code actions can be synchronized, retaining signs on the original basis columns.

For the first theorem normalize the ordinary input this way **before** imposing signs, retaining auxiliary vertices. Marks are on the vertex basis columns. Repeated untagged generator columns may permute among themselves independently of those marks. We may equivalently use one code and explicit auxiliary relations of arity at most three. Write $N\ge2$ for the combined explicit length after this normalization, including the list of marks. Let $G$ be the source automorphism group. A color occurring in a mark is called measured. It suffices to read one bit per measured color. Reordering a union into concatenated color orders contributes known endpoint bits.

Fix $b\ge1$, put $c=10^6(b+1)$ and $l=\lceil c\log_2(N+2)\rceil$. For a source orbit $O$ within a measured color let $X_O$ be the unordered pairs of distinct elements of $O$. We use two possibilities.

* **Partitions.** On $X_O$ there is a rooted tree of subsets with the full set as root, singleton leaves and children partitioning their parent. At each internal node a tuple of at most $b$ available labels has stabilizer in $G$ preserving each child there as a set. Available labels include the original vertices and the unordered pairs in measured colors. Empty sets satisfy the condition.
* **Alternating action.** $|O|>l$ and $G$ induces a group containing $\operatorname{Alt}(O)$ on $O$.

**Theorem 1.** Let $F$ have odd characteristic. Suppose that for each measured color of size greater than $l$, every one of its orbits satisfies at least one of these two conditions. Then signed comparison reduces by a deterministic polynomial-time many-one reduction to ordinary colored code comparison over $F$. One can retain the bits on distinguished two-point sets whose possible simultaneous actions are exactly the attainable sign vectors. The orbits, the trees, the choices of conditions and all correlations may be unknown.

For example, the partition condition applies to actions on $O$ with no section isomorphic to a fixed alternating group $A_s$, $s\ge5$, for a suitable fixed $b$ by [HiddenBlocks, Corollary 2](../FieldModuleSelection/HiddenBlocks.md). Indeed the pair action is a quotient. In particular all solvable actions qualify. In this example choose $b$ first and then the stated cutoff. The alternating case allows full symmetric actions or alternating projections correlated across many colors, even interspersed with such solvable orbits in one color.

There is no bound on the number of equations. In the opposite direction an ordinary instance with no requested signs is already a member of this class. One may instead append a trivially marked singleton. Thus the restricted problem has exactly the ordinary code degree. In particular, for $F=\mathbf F_3$ its conjunction with an independent $P_j$ comparison has degree $P_j$ for $0\le j\le 2$ in the catalogue. Here $P_j$ means three-tensor comparison requiring determinant one on the first $j$ roles. One uses ordinary code comparison as a coordinate algebra with inclusions and no determinant tests, then the same named-system compiler as in [MovingCodes, Section 5](../TensorDeterminantComparisons/MovingCodes.md).

## 2. Two simultaneous tests

Use a main ordinary comparison $f$. A two-point set with a named swap permits precisely the two translations of $\mathbf F_2$. A ternary relation $a+b=c$ enforces the corresponding equation on translation bits, with private partial sums for long equations. Changing the relation by a constant on the target enforces an affine equation. Private pointed comparisons can enable bits as follows. Decorate position zero on both sides by a copy of a source and position one by a copy of a target. Then translation by one is possible exactly when the copies are isomorphic. Copies are indexed by their position, with no constraints on the main action. Families of private code copies use direct sums on the disjoint coordinate lists, with the map to the position sort specified. These are ordinary constructions of the kind in Section 1.

For each measured color of size at most $l$ read the true sign of $f$ by subsets. Over every subset $U$ put a two-point set of orientations. Tie its transport to adjoining a new element $x$ by the bijection to the orientations at $U\cup\{x\}$ which adds the parity of the number of members of $U$ greater than $x$. Use the respective orders at the two ends, and fix the orientation of the empty set. The shift on $U$ is precisely the sign of $f|_U$ between the induced orders, by induction adjoining one element. These maps are compatible because inversions count exactly the changes in the two insertion costs. This costs polynomial size since $2^l$ is polynomial in $N$.

**First test, over fixed names.** For all the larger measured colors simultaneously use the pointed-match sums of [SignedMatches, Section 2](../DeterminantTransportAndParity/SignedMatches.md) over $\mathbf F_2$ at width four. For each pair of ordered source and target tuples of equal length at most four introduce a bit $\mu(A,B)$. Use every tuple of elements of the larger colors, allowing repetitions. Require the following.

1. The empty entry is one. A nonzero entry requires some ordinary comparison sending $A$ to $B$, tested by the private pointed copies above.
2. Simultaneously permuting tuple positions leaves the entry unchanged.
3. Inserting a specified source element in a specified position and summing over all possible target insertions gives the original entry. Require the reverse rule for a specified target element as well.

The tuple indices for these tests are fixed names at both endpoints. For each unordered pair $i=\{x,y\}$ in a given larger color, ordered $x<y$ at the source, form the bit
$$
               m_i=\sum_{u>v}\mu((x,y),(u,v)),
$$
where the sum uses the target order in that color. The proposed color bit is the sum of these $m_i$.

**Second test, over moving labels.** For each larger color use the two orderings above each unordered pair as a torsor, based by the increasing order at the respective endpoint. Under $f$ the shift $\lambda_x$ above pair $x$ is its inversion bit. Use the construction of [HiddenBlocks, Sections 2–4](../FieldModuleSelection/HiddenBlocks.md) on the whole pair set of this color with all available labels for anchors. In particular keep the separate shifts
$$
                           d(\varnothing,\varnothing,i)=m_i                       \tag{1}
$$
by imposing these equalities individually.

For clarity, above every moving tuple $A$ of length at most $2b$, fixed source tuple $T$ of that length and fixed source pair $i$ there is a bit $d(A,T,i)$. Its two-point set moves to the one at $fA$ with $T,i$ unchanged. At position zero put a private original system pointed at the moving tuple, at position one a private **source** system pointed at $T$, on both sides. Thus a swap is possible exactly if some $h\in G$ sends $T$ to $A$. Indeed the zero-to-one map requires $h^{-1}$ and the one-to-zero map can use $fh$. A zero shift always lifts using $f$ and the identity. At any insertion position with length still allowed impose
$$
        d(A,T,i)=\sum_u d(A^+,T^+_u,i),\qquad
        \lambda_x=\sum_i d((x),(i),i).
$$
Here $A^+$ denotes any moving extension, and $u$ runs over fixed source names at the new position. Addition is imposed fiberwise, with projections to the relevant tuples. No sum over a moving index is needed.

Every actual comparison lifts by the indicator array of its tuple matches and by $d(A,T,i)=[A=T]\lambda_i$. This also proves (1) compatible. The significance of (1) is that on every orbit $O$ satisfying the partition condition one has
$$
             \sum_{i\in X_O}m_i=\sum_{x\in X_O}\lambda_x .                       \tag{2}
$$
In fact if the stabilizer of $A$ with $|A|\le b$ preserves $U$ in the pair set, put
$$
          D(U)=\sum_{T\to A}\ \sum_{i\in h^{-1}U}d(A,T,i),\qquad hT=A .
$$
Take one $h$ per supported tuple. The preimage is independent of that choice. Expanding to the concatenation of two possible anchor tuples by the insertion identities gives the same sum for either anchor, since each supported longer match supplies both shorter matches and the same preimage. Hence $D$ is additive on every partition fixed part by part by one such anchor. On singletons it is $\lambda_x$. On $X_O$ it is the left side of (2) by the empty tuple, proving (2).

## 3. Hidden diagonal relations

Fix any actual main comparison $f$ underlying a successful constructed comparison. The image of a source orbit under $f$ is the same for every ordinary comparison, by taking ratios. Two cancellation observations use no group classification.

First, the total contribution to $\sum_i m_i$ from pairs between two different orbits in the same color equals the true cross contribution for $f$. To see this, temporarily put each orbit in one interval and use the same orbit order at source and target. Every supported cross match then has zero inversion. Changing the two orders back adds the two order-change bits for each matched pair. Their summed contribution depends only on the orders since the mass on unordered pairs has all row and column sums one, also within these cross pairs. This follows from the two insertion rules and simultaneous reordering. The same holds for the true permutation.

Second, suppose $O,P$ are distinct source orbits in the larger colors linked by a $G$-equivariant bijection $\sigma:O\to P$. Let $\sigma'=f\sigma f^{-1}$ on their target images. Every ordinary comparison intertwines these two bijections. Define
$$
             e_O=\sum_{i\in X_O}(m_i+\lambda_i)
$$
and similarly for $P$. Then
$$
                                e_O=e_P.                                         \tag{3}
$$
Indeed a match from $(x,y)$ to $(u,v)$ in $O$ extends to a match of $(x,y,\sigma x,\sigma y)$ only with target $(u,v,\sigma'u,\sigma'v)$. Therefore the four-tuple entry equals the two-tuple entry by the insertion rules. Deleting the first two positions proves that this same entry is the two-tuple weight between the corresponding pairs for $P$, in the indicated orientations. The sum of the two inversion indicators for this match equals the order-change bits of $\sigma$ at $\{x,y\}$ and $\sigma'$ at $\{u,v\}$. Inversions are invariant under reversing both orderings of a match. Summing once for each unordered source pair and over both orientations of each target pair gives just the sum of the two bijection signs by the row and column rules. The same formula holds for $f$, proving (3). No bijections are supplied to the construction.

## 4. Independent odd corrections

Classify the orbits in larger colors **only in the proof**. Use the alternating option whenever it holds, and call all remaining orbits in those colors ordinary. The latter have zero errors by (2). We show that each diagonal class of alternating orbits has an automorphism acting oddly on all its members and trivially on the other alternating orbits, fixing the small colors and preserving the sign on every ordinary orbit.

Project the terminal derived subgroup of $G$ to all the alternating orbits. Its image is subdirect on the corresponding alternating groups, since each alternating group here is nonabelian simple and perfect. This image is a product of full diagonals. Indeed adjoining one factor at a time, the kernel of projection onto the preceding factors is either the entire new simple group or trivial. In the latter case the new projection is a surjection from the previous product onto a simple group and factors through exactly one factor, by normality and commutation.

The linked factors have the same degree $n$ by order. The linking isomorphisms arise from bijections of letters. We recall an elementary justification at the large degrees used here. An element of order three with $k$ disjoint three-cycles has centralizer in $S_n$ of order $3^k k!(n-3k)!$. The centralizer contains an odd permutation, by exchanging cycles or unused letters. For $k\ge2$ this number is strictly smaller than $3(n-3)!$ when $n\ge 9$. For $k=2$ compare the three factors directly, and for $k\ge3$ use $(3k-3)!>3^{k-1}k!$, starting at $k=3$ and multiplying three consecutive factors for the induction. Thus the three-cycles are characteristic as a set in $A_n$. Their cyclic subgroups are the triples. Distinct triples are disjoint exactly when the subgroups commute. The number of triples disjoint from both is $\binom{n-|U\cup V|}{3}$, recovering intersection sizes at these degrees. Among cliques for intersection size two the largest are the families through a fixed pair. Indeed if a clique through $abc,abd$ has a triple omitting $a$ or $b$, all its triples lie in $abcd$. Thus pairs are recovered. Two pairs meet exactly when their triple families intersect, and the largest pairwise intersecting families of pairs are the stars, by the triangle alternative. This recovers the letters. The action of $A_n$ on triples is faithful, so equivariance of conjugation on the cyclic subgroups identifies the isomorphism with the recovered bijection. Moreover **every** element of $G$ intertwines the linked actions by this bijection, since it normalizes the terminal derived image and the centralizer of the natural $A_n$ in $S_n$ is trivial. This supplies the equivariance in (3).

Fix one diagonal class of degree $n$. In the terminal derived subgroup take the preimage of that single diagonal factor. We may require the small measured colors fixed pointwise and still project onto that factor. Otherwise the kernel on the small colors projects trivially by simplicity, making $A_n$ a section of a product of symmetric groups of degrees at most $l<n$. A simple section of a product occurs in a factor by intersecting a witnessing subgroup with the successive coordinate kernels, and orders exclude that here. Thus all even permutations on a representative orbit lift with the stated pointwise restrictions and with zero signs on the ordinary orbits, the latter by the commutator property.

Build an auxiliary stabilizer for this proof. Keep the original data, pin every point of the other alternating classes and of the small measured colors, and impose zero sign on each ordinary orbit by the moving-label construction of Section 2 **on that orbit alone**, using the original pointed comparisons in its private copies. The ordinary orbits are invariant and admit the required trees. Consequently all the even lifts just obtained remain available. We have not imposed any of the sign or marginal tests on the chosen alternating class.

For precision the auxiliary stabilizer meets the size hypotheses of the [permutation parity theorem](../DeterminantTransportAndParity/PermutationParity.md). Encode sets by their coordinate algebras, set maps on primitive idempotents, relations by record sets with projections, and codes by inclusions. These are tensors of order at most three. There is a separate space on the representative orbit with its inclusion into the full coordinate space. Direct sums of pointed code copies use the projections given by the module action of the position algebra and the summed inclusions. One can take the maximum dimension
$$
                      D\le (N+2)^{100(b+1)}.
$$
Indeed the available anchor set has size at most $(N+2)^3$. For a fixed length and a fixed orbit there are at most $(N+2)^{12b+2}$ triples $(A,T,i)$ indexing bits. One insertion and a partial-sum index cost at most two further label factors. Keep lengths, insertion positions, orbits and different relation types in separate spaces. Records for an addition have at most eight entries per instance. A pointed copy uses one original set or code space at a time with dimension at most $(N+2)^3$, repeated over bit positions. These bounds also cover the projections and their graph records. In particular neither the subset construction nor the marginal tests enter this estimate.

Now $\lfloor n/2\rfloor>120(1+\log_2 D)$, so the cited theorem for odd characteristic gives an odd permutation on the representative orbit in this auxiliary stabilizer. Its restriction to the original data has all the promised properties, including odd permutations on all linked orbits by equivariance. This proves the independent correction assertion.

By (3) the errors are constant on each diagonal class. Precompose $f$ by one such correction per class of error one. Cross contributions do not change, and the signs within every orbit now give the proposed color totals. This proves soundness. Conversely every true comparison gave a lift in Section 2. Polynomial size follows from fixed tuple lengths, polynomially many pointed tests, and the logarithmic subset cutoff. This proves Theorem 1.

**Variants.** For structures given by bounded-arity relations alone, the same proof outputs an ordinary graph comparison, by record vertices and position vertices. Use an odd field only in the proof of independent corrections. For arbitrary code fields the proof without alternating orbits needs no parity theorem. In all versions one may first refine colors by supplied invariant partitions, changing the known order constants as necessary. The hypotheses concern actual orbits. For instance an alternating group acting on its two-element subsets need not act as a full alternating group on that orbit.

## 5. Local frames on a projected matrix list

Now fix any finite field $F$ of order $q$. Consider $B_j:X\to Y$ for moving indices $j\in J$. A comparison requires
$$
                       Q B_j=B'_{\pi j}P
$$
for common isomorphisms $P,Q$ and the allowed permutation $\pi$. Color, relation and sign requirements are permitted as in Section 1. Optional nonzero scalings of the individual maps are absorbed by replacing $j$ by $(j,t)$ with map $t B_j$, $t\in F^\times$, retaining projections and the named scalar action. Continue to measure signs on the original labels.

Use the boundary spaces of [MovingCodes, Section 2](../TensorDeterminantComparisons/MovingCodes.md). Form every combination of bounded support and rank at most a fixed multiple of $\log_q(L+2)$, with cutoff at least one and combined explicit length $L$. Let $D\subseteq Y$ be the sum of their images, $K\subseteq X$ the intersection of their kernels, $V=X/K$, $p:X\to V$, $d:D\hookrightarrow Y$ and $\rho:Y\to Y/D$. With indices **fixed**, decompose the projected list
$$
                  R=(\rho B_j)_j=\bigoplus_a R^a
$$
into indecomposables as a two-vertex quiver representation. For each summand form
$$
             W_a=\operatorname{span}\{R^a_j:j\in J\},\qquad t_a=\dim W_a.
$$

**Theorem 2.** With support cutoff at least two, for any fixed $c'>0$ the signed moving-list problem on
$$
                             \max_a t_a^2\le c'\log_q(L+2)                       \tag{4}
$$
is equivalent by deterministic polynomial-time many-one reductions to signed code comparison. Use zero for the empty maximum. The same holds if instead each summand type comes with a nonempty polynomial-size collection of ordered bases of $W_a$, transported as a set by every comparison of those types under an admissible relabeling. Frames are expressed by their coefficient tables for the maps $R^a_j$, so no choice of isomorphism between copies of the same type is needed. The full induced label actions and hence all joint signs are preserved in the upper reduction. One can also use the theorem on the dual list.

The only additional algorithmic fact we use is Chistov, Ivanyos and Karpinski, [*Polynomial time algorithms for modules over finite dimensional algebras*, Theorem 5](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=7). It gives indecomposable decomposition deterministically in time polynomial in input length plus the characteristic. Our field is fixed and the path algebra has just two vertex idempotents and $|J|$ arrows. Krull–Schmidt makes the multiset of isomorphism types intrinsic. There is no requirement that a comparison carry the computed summands onto the computed summands.

**Boundary tests.** As in MovingCodes, list all vectors in every small image and row space, tagged by the combination. There are polynomially many. The kernels of the linear maps from free coordinate spaces onto the spans of these lists present $D$ and $V^*=K^\perp$ by codes. A comparison induces $b_D:D\to D'$ and $a_V:V\to V'$, the latter by inverse transpose on the row span. True list comparisons induce the required permutations. All linear subspaces in these presentations are encoded by preimages in the presenting spaces, using annihilators for duals. Moving coordinate products and repeated direct sums use the corresponding position relations.

Recall the following tests from [ResidualFrames, Sections 1–2](../TensorDeterminantComparisons/ResidualFrames.md). For a probe $U_j:E\to H$ form
$$
 \mathcal F_U(B)=\{(h,(k_j)_j): \exists f:E\to X,\ g:H\to Y,\quad
              pf=h,\quad B_j f=gU_j+d k_j\}.
$$
Here $h$ has target $V$ and $k_j$ has target $D$. Matching these subspaces for all matched probes is necessary under a true comparison.

Inclusion in the target tests for the single probe $R$ supplies a possibly singular morphism inducing $a_V,b_D$. Indeed write $B_j=s R_j+d k_j$ for a section $s$ of $\rho$. Apply the inclusion to $(p,(k_j)_j)$ and use the witnesses $P,g$ at the target to define $Q(su+dv)=gu+d'b_Dv$. This gives the required intertwining and boundary equations. Crucially
$$
                 \mathcal F_{\oplus_a R^a}(B)=\bigoplus_a\mathcal F_{R^a}(B)
$$
under restriction to the probe sources. The witnesses on both probe vertices assemble independently. Thus we need the inclusion only for the separate summands. Test both directions with the respective source probes.

Call a direct summand of $B$ invisible when its source is killed by $p$ and its complementary target contains $dD$. Remove invisible summands until no more remain, writing their sum as $M$. Section 2 of ResidualFrames gives this operation by linear equations and stable images, independently of the sequence up to isomorphism. With boundary morphisms both ways inducing inverse maps, the remaining pieces are isomorphic with the prescribed boundary actions. Indeed project the morphisms onto these pieces and take their composites. Each composite acts identically on the boundaries, so its stable kernel is invisible and must vanish. By cancellation, the sole extra test is bare isomorphism of $M$ and $M'$ after relabeling. Importantly, $M$ is a direct summand of $R$ up to isomorphism, since passing to the quotient by $D$ changes only the complementary target. Thus no additional large frames are needed to compare $M$.

## 6. Matching the local tests

Make one moving object per occurrence of an indecomposable of $R$, and separately one per occurrence for $M$, in two colors. For each object attach a moving family of frame labels. Under (4) take all ordered bases, at most $q^{t_a^2}$, otherwise use the supplied lists. For invisible summands use the family of the same type in $R$, identifiable by fixed-index isomorphism. Keep the empty frame for zero span. For a frame $\gamma=(L_1,\ldots,L_t)$ record the coefficient colors $c_\gamma(j)$ on frame-index pairs given by
$$
                            R^a_j=\sum_i c_\gamma(j)_i L_i.
$$
Use the corresponding summand maps for an invisible object. Name each observed coefficient tuple consistently on the two inputs. Color the frame also by the fixed-index isomorphism type of the ordered list $(L_i)_i$ with its two vertex dimensions. The polynomial fixed-index test of ResidualFrames, Section 2, applied pairwise to the combined family suffices to name these colors. Matching even one frame with all its coefficient colors gives an isomorphism of the underlying summands after reindexing. Conversely any such isomorphism transports the whole frame family. Hence the invisible object matching gives exactly the extra bare isomorphism test.

Take a common **fixed** library of ordered matrix tuples from all frames of $R$ on both endpoints, in arbitrary fixed bases on the respective two probe spaces. For every moving frame $\gamma$ of $R$ and every fixed library tuple $(U_i)_i$ of the same length record the linear subspace $\mathcal F_{U(\gamma)}(B)$ where
$$
                           U(\gamma)_j=\sum_i c_\gamma(j)_i U_i.
$$
Its coordinates use the boundary presentations, moving label $j$ for $k_j$, and fixed coordinate copies for the dual of the probe source. Direct sums over the moving frames give ordinary codes. For matched frames the probes correspond literally by relabeling, so every true comparison passes. Conversely the library contains the frame's own tuple, recovering the required probe on every source summand and similarly on every target summand. Section 5 gives sufficiency. Nothing in this step equates a choice of probe basis with the hidden maps $P,Q$.

The construction has polynomial size. For reverse hardness encode code columns by maps from a single line, with signs on the original labels. In the variant allowing individual scalings use the distinguished identity and commuting perturbations $I+v_i e^*$ of [MovingCodes, Section 3](../TensorDeterminantComparisons/MovingCodes.md) on the column span plus one extra line, with $e^*$ the last coordinate. With support cutoff at least two the differences give the entire column span in $D$, so the projected maps are all equal up to scalars and their restrictions have span at most one. The same construction works without scalings. This proves Theorem 2 with the standard support cutoff at least two. For cutoff one the upper reduction still applies.

**Scope.** The dimension in (4) is bounded by the residual dimension in ResidualFrames, since $\rho$ kills every boundary-valued map. It can be much smaller. Take $X=Y$ the direct sum of $r$ equal spaces of dimension $r$, with labels for all singletons and pairs of the $r$ positions, and let $B_S$ be projection onto the indicated summands. Color singletons and pairs separately. Every nonzero linear combination has rank at least $r$, so for large $r$ the small data vanish and the residual span has dimension $r$. The automorphisms include $S_r$ acting faithfully on this span, so every nonempty invariant family of ordered bases there has size at least $r!$, superpolynomial in the explicit length. Nevertheless every projected indecomposable has span one, by splitting into matching coordinate lines. There need be no low-rank difference even between overlapping labels.

If signs are requested just on the singletons in this example, the alternating clause of Theorem 1 applies too. More generally the two theorems compose whenever the resulting label actions meet Theorem 1, since the second preserves precisely the possible permutations of the original labels. Neither theorem assumes that arbitrary moving lists or arbitrary permutation groups meet its hypotheses.
