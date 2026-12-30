# One fixed existential isomorphism comparison for every computably enumerable set

Fix a nonzero integral bilinear map $B$. There is one comparison
$$
 \mathcal P(U_i,U_t,\mathbf V)\ \simeq_{\mathbb Q}\
 \mathcal Q(U_i,U_t,\mathbf V)
$$
with a fixed number of unknowns $\mathbf V$ such that the sections
$$
 \{t\in\mathbb N: \exists\mathbf V\ \mathcal P(U_i,U_t,\mathbf V)
                 \simeq_{\mathbb Q}\mathcal Q(U_i,U_t,\mathbf V)\}
 \qquad (i\in\mathbb N)
$$
are exactly the computably enumerable subsets of the natural numbers. All parameters and unknowns range over a single family of pairs of smooth projective rational varieties of fixed dimension. Each output is **one** smooth projective rational variety of that dimension. No marking, polarization or ordering is required of the isomorphism.

Every assignment gives isomorphic outputs over each completion and over one fixed finite extension. Even over the rationals their integral Chow motives agree and the outputs are birational. Their Picard ranks agree for each assignment and are unbounded as assignments vary.

The operations are specified below. They use disjoint unions and products of centres with fixed auxiliary curves, and a fixed placement rule in projective space. A second version on disconnected schemes uses just disjoint unions and Cartesian products with fixed constants. Neither statement concerns deciding isomorphism for a single pair of supplied varieties.

## Arithmetic input

Take the universal computably enumerable relation $S\subset\mathbb N^2$ whose section at $i$ is the set enumerated by the $i$-th program. By [Ganz, Lemma 4.18](https://hexagonmath.org/pdf/2612.00484v2#page=45) there is a fixed system
$$
 \sum_{a,b} d_{abj}B(u_a,v_b)=c_{0j}+i c_{1j}+t c_{2j}
$$
with integral unknown vectors, solvable exactly on $S$. This fixes every scalar row and the numbers of unknown coordinates once and for all.

## One comparison on disconnected schemes

Use $X_1,X_0$ and $D=(X_1,X_0)$ as in [the signed pair construction](../ActualBilinearIsomorphisms/README.md). The parameter pair for $j$ is $(j+2)D$ where a positive multiple denotes disjoint copies. Use arbitrary ordered pairs of smooth projective schemes for the scalar unknowns. For every scalar row form the pair $F_l$ given by its left side minus its right side, using the signed operations there. A constant one on the right becomes $D\star D$. A parameter $j$ there becomes $((j+2)D-2D)\star D$. Thus every term has two factors. Make **one** pair
$$
 \sum_l F_l\star F_l
$$
and ask whether its sides are isomorphic over the rationals.

Indeed an integer solution gives witnesses for which each row vanishes as a difference of formal label polynomials by the cited proof. Hence the two sides are isomorphic by matching components. Conversely apply the rational component character to the difference. The resulting sum of integer squares vanishes precisely when all the integral residuals vanish. The same necessity holds even for equality modulo the affine line. Thus unrestricted smooth projective witnesses already suffice for this one comparison, using products of at most four factors. Positive instances have witnesses using only copies of $X_1,X_0$ with equal component counts on the two sides of each unknown pair. In that restricted domain all assignments give the automatic local and motivic comparisons.

## Keeping two factors and connected outputs

For the connected version use [the fixed-dimensional placement rule](../FixedDimensionSystems/README.md). We now explain how to combine the comparisons without squaring the residuals. In the notation of that proof let $A$ and $B'$ denote the two blocks there, using a prime to distinguish the second block from the bilinear map. Each block consists of two products of the original varieties. Exactly one component of $A$ and no component of $B'$ has a rational point.


For each scalar row $l$ fix a smooth projective geometrically integral curve $C_l$ with a rational point, with all genera distinct. For example take smooth plane Fermat curves of distinct degrees at least three. Tag both blocks in this row by taking their products with $C_l$. Their components all have the same dimension, but components from different rows cannot be isomorphic even geometrically. Their irregularities are
$$
 2h^1(X_1,\mathcal O_{X_1})+g(C_l)
$$
by the product formula and geometric isomorphism of the two varieties. The tags preserve the point test.

Use a separate vector summand for each row in one projective space. Within a summand use the Segre placement of the cited construction with the extra tensor factor for an embedding of $C_l$. Include another summand for the original input placements and enough unused coordinates that all centres have codimension at least three. All choices of ambient dimensions are now fixed. The input $U_j$ is the pair of blowups using $j+2$ slots of the respective input types, so $j$ is recovered by subtracting three from either Picard rank.

Represent each integer unknown by the difference of the slot counts of two independently chosen pairs. Expand each scalar residual into signed products of counts, signed counts and constants, replacing $i,t$ by their slot counts minus two. For each signed count use the corresponding number of blocks, for a product use the Cartesian product of slot sets, and for constants use fixed blocks. As in the cited rule take opposite block types for the two sides according to sign. Pad by one of each type on each side. The first list in row $l$ consists of $p_l$ tagged $A$ blocks followed by $q_l$ tagged $B'$ blocks, the second of $q_l$ tagged $A$ followed by $p_l$ tagged $B'$. The difference $p_l-q_l$ is the integral residual.


Blow up the union of the first lists and separately the union of the second lists. If all residuals vanish these centres are identical. Conversely an abstract isomorphism over the rationals descends to an isomorphism of centres by [the blowup lemma](../ConnectedBilinearSystems/README.md). Irregularity forces matching within each row. Counting the components with rational points in that row gives $p_l=q_l$ for every $l$. This proves the required equivalence with $S$.

Over any comparison field where the original types become isomorphic, the block swap combined with reflection of the slots in row $l$ acts by a linear map on that row summand and the identity on the tag factor. Their direct sum induces a single projective automorphism carrying one entire centre to the other. The integral motive comparison follows row by row from the product and blowup formulas. Picard rank is one plus twice the total number of slots in the output, the same on both sides.

Thus one can fix $i$ for a complete computably enumerable section and vary just $U_t$. In particular there can be no computable bound in $t$ for the smallest maximum Picard rank of the witnesses on positive instances of that section, since such a bound would give a finite test of the integer equations.
