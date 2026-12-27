# Flat spectra and incomparability with arbitrary catalysts

All spaces are finite dimensional over $\mathbb C$. Group corresponding legs in tensor products. A degeneration means membership in the Zariski closure of the orbit under independent invertible changes on the labeled legs.

**Theorem.** For every sufficiently large $n$ there are $\exp(\Omega(n^2\log n))$ balanced six-party tensors of local dimension $n$ with identical singular spectra at every bipartition. Distinct members $T,U$ satisfy, for every positive integer $j$ and every nonzero six-party tensor $C$ of arbitrary dimensions,

$$
T^{\otimes j}\otimes C\quad\text{and}\quad U^{\otimes j}\otimes C
$$

are incomparable under degeneration. The catalyst need not be balanced or have any prescribed support. This concerns equal finite powers and orbit closure, without a claim about asymptotic conversion rates.

## Duplicating a relation

Let $R$ be a nonempty relation on $k$ finite labeled sorts. Form $D_R$ by summing over its tuples, replacing each label $x$ by $e_x\otimes e_x$ on two distinct parties. Require that the ordinary incidence tensor before duplication has full flattening rank at each individual sort. Equivalently the image on each pair after duplication is the full span of the coordinate squares, since duplicating the other sorts is injective.

For any pair of parties of a tensor take the image $U\subset A\otimes B$ obtained by contracting all remaining legs. First restrict all legs to their intrinsic one-leg images. Then $U$ has full supports on $A,B$. Consider the algebra

$$
\mathcal A(U)=\{(P,Q):(P\otimes 1)u=(1\otimes Q)u\text{ for all }u\in U\}
$$

with composition on the first component and opposite composition on the second. The defining equality is preserved by this multiplication since opposite-leg actions commute. Both projections are faithful by full support. The primitive idempotents of its center give a canonical unordered decomposition into paired blocks. Indeed the finite-dimensional commutative center splits into local factors, the idempotents sum to the identity and their two projections agree on $U$. Invertible local changes transport this decomposition.

For a tensor with designated pairs, define its block relation by projecting onto one such block in each pair and recording the nonzero projections. It is nonempty. If $\Delta_n$ denotes the span of coordinate squares, then

$$
\mathcal A(\Delta_n\otimes U)\cong\mathcal A(U)^n.
$$

Test the equality on a vector in just one diagonal copy. Off-diagonal blocks on the two sides land in disjoint mismatch positions and vanish by full support. The diagonal blocks are independent. Consequently if $S$ is the block relation of $C$, the block relation of $D_R\otimes C$ is exactly $R\times S$. Pair images tensor under grouped products, and projecting leaves a coordinate tuple times the corresponding projection of $C$. This argument also holds for nonzero weights on the tuples whenever paired images remain full diagonal spans.

**Cancellation.** If the products for $R$ and $R'$ at equal power $j$ are equivalent, their block relations are isomorphic. For each finite test relation $H$ on the same sorts, the number of sort-preserving homomorphisms into $R^j\times S$ is

$$
\operatorname{hom}(H,R)^j\operatorname{hom}(H,S).
$$

The last factor is positive by mapping each sort constantly to the corresponding label of a fixed tuple. Cancel and take roots. The usual Lovász counting argument now gives $R\simeq R'$: inclusion-exclusion on same-sort collisions recovers injective counts from the counts for quotient tests. Testing both relations gives injections in both directions, hence bijections preserving exactly the tuples. This proof uses unrestricted test relations.

## Excluding strict degenerations

Suppose the two relations have equal corresponding sort sizes and each supports a full-support probability on its tuples under which any two distinct coordinates are independent. These conditions persist under equal powers. We claim the two product orbits have equal dimension.

Compress $C$ to concise legs as above. An infinitesimal stabilizer preserves each paired image infinitesimally, since the other legs only change the contracting covectors. Applying the sum of the two leg actions to a single diagonal copy shows that all off-diagonal label blocks vanish, by the same mismatch argument. For sort $i$ and label $x$, let $A_{ix}$ denote the sum of the two remaining block actions applied to $C$, a vector in the catalyst tensor space. The stabilizer equations are precisely

$$
\sum_i A_{i x_i}=0\qquad ((x_1,\ldots,x_k)\in R^j).
$$

Take conditional expectations given one coordinate. Independence makes all other contributions constant, so $A_{ix}$ is constant in $x$ for each $i$. Conversely these constants need only sum to zero. This linear system does not depend on the relation. For uncompressed legs the maps from used to unused subspaces must vanish by concision on the used spaces and disjointness of the unused positions. Columns on unused subspaces are free, adding the same dimension on both sides.

In characteristic zero stabilizer dimension equals Lie algebra dimension. Orbits are locally closed and every orbit in the proper boundary has strictly smaller dimension. Cancellation therefore excludes degeneration in either direction for nonisomorphic relations.

## Orthogonal arrays and spectra

Use an index-one orthogonal array of strength $t$ on $k$ sorts of size $n$, meaning that projection to any $t$ coordinates is bijective, with $2\le t$ and $k\ge2t-1$. It has full single-sort ranks by disjoint supports and uniform pairwise independence. Normalize $D_R$ by $n^{-t/2}$. For a bipartition let $s$ pairs be split and let $a\le b$ unsplit pairs lie on the two sides. The squared singular values are uniform on rank

$$
n^{\min(t,s+a)} .
$$

Indeed split labels index orthogonal blocks. If $s\ge t$ each occupied block is a singleton. Otherwise $s+b\ge t$, so columns determine tuples, and rows have disjoint supports of equal size $n^{\max(0,t-s-a)}$. In particular all one-leg densities are $I/n$. The normalized squared SL capacity is one: along exponentials of traceless Hermitian local generators the squared norm is a convex sum of exponentials with derivative zero at the origin, and polar decomposition suffices.

For $k=3,t=2$ these relations are Latin squares up to independent permutations of rows, columns and symbols. Put $l=\lfloor n/4\rfloor$. In each of the first $l$ rows choose the first $l$ entries greedily with at least $n/2$ choices per entry. The unused symbols and remaining columns have sides of size $n-l$ and minimum available degree at least $n-l-(l-1)\ge(n-l)/2$, so Hall's theorem completes the row. Subsequent rows after these first $l$ are perfect matchings in regular bipartite graphs. Thus at least $(n/2)^{l^2}/(n!)^3$ classes occur. This proves the theorem.

For general fixed $k,t$, take prime powers $q,m\ge k$ and evaluate polynomials of degree below $t$ at $k$ distinct field elements separately over both fields. For each outer row over $\mathbb F_q$ independently choose the inner array over $\mathbb F_m$ or its translate by one in the last coordinate. Combine coordinate labels into pairs. Any $t$ coordinates recover the outer row then the inner row. Different choices give distinct relations because the first $t$ inner labels force the last. Thus there are at least $2^{q^t}/((qm)!)^k$ classes at dimension $qm$, exponential in $(qm)^t$ for fixed $m$ and growing $q$.
