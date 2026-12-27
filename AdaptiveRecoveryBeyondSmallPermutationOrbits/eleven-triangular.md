# One-sided triangular actions compress exponentially large flag orbits

The aim is to read determinant signs of **actual** transporters of a ternary tensor diagram. For the [cubic kernel test](../JointDeterminantRecoveryAndASingleCubicKernel/ten-cubic.md) it suffices to read the sign of the output quotient. The result below also applies jointly to any polynomial list of signs, represented by a generating list for a binary subgroup and one translate. It does not require finding generators of the projected matrix group.

## Hypothesis and cost

Let $X$ be one of the spaces with its transporter required to be linear over a specified finite extension $E$ of $k=\mathbb F_3$ in aligned frames. The standard case is $E=k$. Suppose on the **target only** we know an ordered decomposition $X'=\bigoplus_{j=1}^s B_j$ over $E$, with steps at most $b$. Suppose the projected target automorphism group contains every upper block unitriangular matrix for this order. This is checkable with polynomially many ordinary tensor tests. Pin each elementary off-block shear on this vertex, taking coefficients in a ternary basis of $E$. They generate the required group by addition and block elimination. There is no constraint on the lifts at other vertices beyond the diagram itself. Neither the decomposition nor the flag of its partial sums needs to be invariant.

**Theorem.** In polynomial work and ordinary tensor queries in the diagram size and
$$
p=\sum_{j=1}^s (|E|^{\dim_E B_j}-1)/(|E|-1),
$$
one can recover the sign set on $X$. In particular logarithmic block dimensions suffice over $k$, and one-dimensional blocks work over arbitrarily large extensions represented by polynomial-size field models. One can carry other signs along if they can be read at the terminal pinned flags as detailed below.

The proof avoids listing the orbit of any original point. It enumerates representatives **modulo known motions with positive lifts**. This distinction is necessary on the [large general linear example](eleven-geometry.md).

## Two facts about triangular motions

Every elementary off-block shear has order three. The fourth power of any diagram automorphism lifting it projects to the same shear and has determinant one at every vertex. Taking products proves that every required triangular motion admits a simultaneously positive lift. We use existence alone.

Put $D_j=\bigoplus_{i\le j} B_i$. A subspace $S$ has a unique split representative
$$
S^\flat=\bigoplus_j\operatorname{im}(S\cap D_j\longrightarrow D_j/D_{j-1}=B_j).
$$
Every upper block unitriangular motion leaves these graded images unchanged. Every nested chain $S_i$ can be sent simultaneously to the chain $S_i^\flat$ by one such motion. Indeed in each $B_j$ choose a basis adapted to its nested graded images. Lift each vector to $D_j$ in the first $S_i$ whose graded image contains it, or leave it unchanged if there is none. These lifts give the columns of a unitriangular map in adapted block coordinates. The chosen lifts for each $S_i$ lie in $S_i$ and span by the dimension formula. Take the inverse. In particular all earlier subspaces already split are preserved setwise.

Above any split subspace the possible split extensions by one dimension are obtained by adjoining one line from a single $B_j$. There are at most $p$ choices, including possible duplicates after taking sums. This is valid even if the earlier subspace is not a partial sum of the block decomposition.

## Recovering the entire sign image

On the source choose any complete $E$-flag. Match its successive members by pinning their images among the split extensions, always keeping a feasible next choice. Inclusions are ternary subspace arrows. The original tensor equations are retained and all field constraints are marked by a field basis of multipliers. A true partial witness can have its whole image flag split by a positive target lift preserving the earlier choices. This proves that a nonempty comparison never gets stuck. Keep one resulting complete split flag $F$ on the target.

For the target automorphisms let $G_i$ fix the first $i$ members of $F$ setwise, and let $\chi$ be the requested tuple of determinant signs. At each $i$ use a target self-comparison fixing this prefix. Try every feasible split image of $F_{i+1}$ and complete the remaining flag greedily as above. For each successful completion read one attainable sign vector. Then
$$
\chi(G_i)=\langle\chi(G_{i+1}),\ \text{these completed signs}\rangle .
$$
Indeed for any $g\in G_i$ left multiply by a positive triangular lift splitting the image flag and preserving the prefix. The resulting image of $F_{i+1}$ was tested. Dividing on the left by the chosen representative for this image leaves an element of $G_{i+1}$. The positive correction did not change the sign. This proves the equality, even when many point-stabilizer cosets were never visited.

At a completed flag each one-dimensional quotient over $E$ carries a multiplier. Force its norm by multiplying its Frobenius conjugates, linked by cubing arrows, and restrict the result to the ternary line. Multiply these signs with the fixed target-to-source ratio of adapted frame determinants over $k$. This is exactly the original determinant, by triangularity and restriction of scalars. Thus either sign can be tested on any completion, including the fully fixed target comparison which gives the terminal subgroup. For multiple such determinants read one attainable vector by successive feasible sign pins. To determine the terminal image subgroup, fix each successive prefix of sign bits to positive, test a negative next bit, and complete successful prefixes to obtain generators. One cross-comparison sign translates the target subgroup to the answer.

The number of feasibility tests for a single flag of length $l$ is $O((1+lp)^2)$ plus terminal sign tests. All diagrams use a fixed signature after packing by separate ports linked by identities, projections imposed by the action of a coordinate algebra fixed pointwise by a first vector and shift, and sums of disjoint bilinear arrows. Use [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

## Combining several steps

For several target spaces, testing only the stabilizers along one initial cross-match need not supply triangular corrections on the other branches. A sufficient condition for arbitrary polynomial depth is that the triangular corrections for each later vertex can be chosen to fix all preceding vertices pointwise. Test this by the same elementary pins. Now every preceding matched flag is preserved regardless of its position, and one may simply continue forwards everywhere. More generally it suffices to supply certified decompositions for every encountered target prefix, including during self-comparisons. Then the preceding subgroup proof applies to each step of the concatenated target flags. At the first member of a new flag the source can be any complete flag on the indicated space. These hypotheses also allow the small-list steps of [syzygy matching](eleven-algebra.md) and the generator steps of [projected group recovery](eleven-planes.md) whenever their required tests remain available.

No universal availability of triangular groups follows from large matrix size alone. The criterion supplies a way to process large orbits when the required positive motions are present.
