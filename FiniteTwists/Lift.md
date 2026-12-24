# A linear reduction to triangle-free graphs with the three-vertex extension property

For every nonempty finite simple graph $`X`$ of order $`n`$ we give a graph $`L(X)`$ of order $`580n`$. Write $`C^k`$ for first-order logic with counting and at most $`k`$ variable names, and $`\mathrm{FO}^k`$ for the version without counting. Rebinding is allowed.

**Theorem.** The graph $`L(X)`$ is triangle-free, regular of degree $`145n+1`$, of diameter two and chromatic number four. Every triangle-free one-point extension over at most three vertices is realized. There is a natural bijection
```math
\operatorname{Iso}(L(X),L(Y))\ \simeq\
\operatorname{Iso}(X,Y)\times C_2
```
where the last factor is the group of order two and composition is componentwise. A parameter-free interpretation using five names recovers $`X`$. For either logic $`\mathcal L`$ and every $`k\ge 5`$,
```math
X\equiv_{\mathcal L^k}Y\quad\Longleftrightarrow\quad
L(X)\equiv_{\mathcal L^k}L(Y).
```
The forward implication holds at every width. All the outputs agree in ordinary four-variable logic.

## The matrix

For each vertex of $`X`$ take a block of 145 rows and 145 columns, each side having one root and 144 ordinary positions indexed by the cyclic group of order 144. Within a block put a one at ordinary positions $`(i,j)`$ when
```math
j-i\in S=\{0,1,3,4,12,13,27,33\}.
```
Join the root row to the four ordinary columns starting at zero with cyclic gaps $`34,35,36,39`$ in order. Join the root column to the four ordinary rows starting at zero with gaps $`34,35,37,38`$. Put the adjacency matrix of $`X`$ on the root rows versus root columns. All unspecified entries are zero. Write $`M`$ for this square binary matrix.

We use the matching construction of Michael Albert, described by [Even-Zohar and Linial, Section 3](https://arxiv.org/abs/1306.5637). Give every row and every column a matched pair of vertices with bits zero and one. On a side these are the only edges. Between a row and a column join bits $`i,j`$ exactly when $`i+j`$ modulo two equals the matrix entry. This convention interchanges the bits on one side relative to the other common convention. No colors, bits, block labels or direction are retained.

## Elementary intersection bounds

Call the one-positions of a row or column its support. The following arguments work on both sides, with $`S`$ reflected for columns.

* Two distinct ordinary rows in a block share exactly three ordinary columns at offset $`\pm1`$ and at most two at every other offset. Indeed $`S`$ consists of doubletons of consecutive residues starting at $`0,3,12`$ and singletons at $`27,33`$. After division of the five starting positions by three, the positive differences among $`0,1,4,9,11`$ are $`1,2,3,4,5,7,8,9,10,11`$ without repetition. The ranges within one of distinct positive multiples of three are disjoint, and no wraparound identifies positive and negative differences of size at most 33. A fixed difference across two groups occurs at most twice. The difference six occurs only between the two singletons.
* Each ordinary support has eight ordinary entries. Any root hits at most one of these, since its ordinary markers have cyclic gaps above 33. A row has a private ordinary entry against any three other distinct rows. For an ordinary row the only case not settled by $`3+2+2<8`$ is when both adjacent translates occur. They both miss the two singleton entries. The last row cannot contain both, by uniqueness of the difference six for another translate and by spacing for a root. For a root each other row hits at most one of its four markers. Against just one other row there are at least three private entries.
* Any three rows miss at least $`144-3\cdot8`$ ordinary positions in each column block. Given any two rows there are at least two other ordinary rows whose supports miss both supports entirely. In one fixed block, exclude the four rows meeting its root column. Each given row has at most eight ordinary entries there, each hit by eight ordinary rows. At most $`4+2\cdot8^2=132`$ positions are excluded.

## Graph properties

Every vertex has its mate and one neighbor per opposite pair. No triangle exists because the two endpoints of a matching edge have disjoint neighborhoods. Opposite-side nonneighbors have exactly two common neighbors, their respective mates. Same-side vertices of distinct indices have at least three common neighbors. Use common zeros for equal bits and private entries for different bits. This proves the diameter and degree.

Here are details of the extension property. Prescribe adjacency to an independent subset of at most three specified vertices, avoiding the others. For desired vertices on both sides, if three are desired take the mate of the lone vertex on its side. For an opposite pair alone its two mates are available. No third unwanted vertex is adjacent to both mates since their only common neighbors are the original pair. If the third vertex is one mate, use the other.

If the desired vertices lie on just one side, normally take a fresh index on the other. Conditions on distinct indices prescribe a pattern of at most three matrix bits up to joint complementation. A matched pair with just one desired member gives a single condition. A constant pattern uses common zeros. A nonconstant pattern uses a private entry against the other indices, after complementing if necessary. Against two other indices one private entry suffices since there is then no forbidden index on the opposite side. Against one or zero there are enough choices to avoid any specified opposite indices. If a whole matched pair is unwanted, there is at most one further vertex. For a desired vertex on its side use the desired vertex's mate. For a desired opposite vertex use a fresh pair on the unwanted pair's side and select the adjacent bit. If no vertices at all are desired, use a fresh index on the side with more specified vertices, breaking ties arbitrarily, and avoid the at most one opposite vertex.

The extension property gives elimination for ordinary four-variable sentences by induction on formulas. When binding a name, at most three names remain free. The new value is either a repeated vertex or a new vertex with precisely an independent subset of the old vertices as neighbors. Thus only equality and adjacency patterns matter and all outputs agree.

Four colors suffice by separate palettes on the two sides. With three colors, two row pairs use the same two colors. Ordering each by color, both must match identically to every column pair, since that pair shares a color with the palette and monochromatic edges are forbidden. The two rows are equal or complementary, contradicting the private-entry and common-zero bounds.

## Recovering the unlabeled matrix with five names

A test already defined with five names and fewer free arguments may rebind all names other than those arguments inside its own subformula. This convention lets each binary comparison below use its own local witnesses.

Two distinct vertices have at least three distinct common neighbors exactly when they are on the same side with different indices. Call this relation $`P`$. It uses five names. Two steps of $`P`$ recover same side, since each side has more than two indices. On a side the negation of $`P`$ now tests index equality.

For $`P(u,v)`$ consider the opposite indices at which the two adjacency bits to an opposite representative agree. The test is invariant under changing that representative to its mate. This class of indices is the symmetric difference of the two supports if the bits of $`u,v`$ differ, and its complement otherwise.

The symmetric difference case holds precisely when the class is disjoint from such a class for another unordered pair of distinct indices on the same side. Indeed choose two rows disjoint from both original supports and give them different bits. Conversely two complements intersect by common zeros, also for four rows since $`4\cdot8<144`$. For a different unordered pair, one new index has a private entry against all the other at most three indices. Its symmetric difference therefore meets the old complement. This test needs $`u,v`$, two other representatives and one opposite test point. It gives equal bits on a side, with literal vertex equality used at a repeated index.

For opposite $`u,v`$ consider neighbors of $`v`$ on the side of $`u`$ with the same bit as $`u`$. This selects the support of the index of $`v`$ if the two bits differ, and its complement otherwise, in one fixed copy of each index. The support case is exactly when this class is disjoint from the analogous one for some $`v'`$ of a different index on the side of $`v`$. Use the disjointness and private-entry bounds as above. This gives equality of bits globally. Recover a matrix one by adjacency for different bits and nonadjacency for equal bits. Hence the incidence structure of the two unnamed sides is interpreted, using individual vertices as representatives of indices.

## The blocks and their orientation

In this incidence structure relate two distinct indices on a side when they have at least three common indices on the other side. Require distinctness of witnesses as indices. In the neighborhood of any index consider the isolated points for this relation restricted to that neighborhood. A root has at least four, namely its four markers. Any two markers share only the root. A marker and a neighboring opposite root share at most one ordinary neighbor and at most one root. For an ordinary index its three paired groups of ordinary neighbors are each related within the group by the offset-one intersection bound. At most two singleton entries and one root can be isolated. Thus at least four isolated neighbors defines the roots. It takes the input and four witnesses, with isolation a binary test using a quantified neighbor and the previously defined common-neighbor relation.

Delete root-to-root incidences. Connected components are exactly the blocks. Indeed consecutive ordinary indices share ordinary neighbors and both roots attach to the ordinary part. Paths of length at most 289 suffice, expressible by composition with three names. Within each side of a block, having at least three common **ordinary** neighbors gives the cycle of length 144 on the ordinary indices. A root row is distinguished by two of its markers having cycle distance 36. This does not occur for a root column, as any two successive gaps sum to more than 36. Bounded cycle distances are again expressible with three names, and the test of a root and two markers uses three free positions at most. Each marker set has trivial dihedral stabilizer. Distinct gaps forbid rotations and a reflection of a four-point cycle would exchange at least two gaps.

The root rows now represent $`X`$. For two of them, test incidence of the first with the root column in the block of the second. This is a five-name interpretation, with two representatives per input vertex. Every isomorphism must send blocks according to a unique input isomorphism. Within corresponding blocks the two marked cycles force the ordinary maps uniquely. The only remaining freedom is a global bit flip, since bit equality is recovered. Conversely any input isomorphism extends by retaining the positions and bits, with an optional simultaneous bit flip. This proves the isomorphism assertion.

## Width and complexity

The inverse interpretation translates any sentence with $`k\ge5`$ names using the same names. For a threshold counting quantifier double the threshold and restrict to representatives of root rows. Each represented vertex occurs exactly twice and truth is invariant under that duplication.

In the other direction each output vertex is an input vertex with one of 580 fixed tags. With tags fixed, atomic tests translate using only equality, adjacency and constants. Expand an ordinary existential by a finite disjunction over tags. For a threshold $`r`$, take the disjunction over all nonnegative lists of 580 thresholds summing to $`r`$, requiring each tag's count to meet its threshold. This uses no additional variable names. These syntactic expansions assert preservation of width, without a formula-size bound. They prove both equivalences at the claimed widths.

The transformation has linear vertex count and quadratic explicit adjacency size. The inverse tests are fixed first-order formulas, hence polynomial-time evaluable by nested finite quantification. A canonically labeled output yields a canonical input by decoding and ordering the root-row classes by their least numbered representatives. Conversely a canonical input supplies a canonical output on the image by taking the displayed fixed tags in order. Thus isomorphism and canonization separately transfer in both directions on this image. No vertex-transitivity is asserted.
