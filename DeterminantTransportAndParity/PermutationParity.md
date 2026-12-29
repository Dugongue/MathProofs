# Permutation parity needs exponentially large fixed tensor markers in odd finite characteristic

Let $K$ be a finite field of odd characteristic. Take finite-dimensional $K$-spaces of maximum individual dimension $D$ and any fixed tensors in products of at most $d$ of the spaces and their duals, where $d\ge2$. Let $G$ be their simultaneous stabilizer. Suppose one space has a $G$-invariant subquotient identified with $K^n$ in a specified basis. The space itself is allowed.

**Theorem.** Suppose every even permutation matrix on this subquotient is induced by an element of $G$. Put $m=\lfloor n/2\rfloor$. If
$$
 m>40d(1+\log_2 D),
 \tag{1}
$$
then every permutation matrix is induced.

There is no requirement that the chosen lifts multiply as permutations. There is no bound on the number of spaces or tensors. In particular a fixed marker cutting out precisely the even permutations requires $D=2^{\Omega(n/d)}$. For fixed $d\ge3$ this is optimal up to constants in the exponent. Indeed use a point coordinate algebra, exterior powers of its vector space with their successive multiplication maps, and a marked top vector. The algebra forces permutations and the top action is the sign. At most $2^n$ dimensions per space suffice.

This concerns fixed markers for a permutation action, a special case of trying to detect a determinant. An arbitrary reduction from special-linear comparison to ordinary tensor comparison may depend on the input pair or change its witnesses. The theorem places no restriction on such general reductions. The [affine point case](CrossCharacteristic-v2.md) has fewer required lifts and a different dimension scale.

We use the Frattini method of *A size lower bound for determinant gadgets that lift every special-linear map*, with a different treatment of the kernel. Even disjoint flips can lift to a nonabelian $2$-group. We work on its irreducible representations and prove a version of the [local witness principle](GroupWitnesses-v3.md) allowing changes of coordinates during reindexing.

## 1. Two elementary group bounds

A section is a quotient of a subgroup. If a simple group is a section of a group with a normal subgroup, it is a section of the normal subgroup or the quotient, by considering the image of the intersection with the witnessing subgroup. In particular a simple section of a finite product occurs in one factor.

**Lemma 1.** A subgroup $L$ of the alternating group $A_m$ of index at most $D$ contains the alternating group off a set of at most $5\log_2 D$ labels, provided the complement has size at least five.

Choose a maximal disjoint collection of five-sets on each of which the alternating group is not contained in $L$. If there are $b$ such sets then the intersection of $L$ with their product $A_5^b$ contains no full factor. Its index in the product is at least $2^b$. To see this, separate the coordinates with full projection from those with proper projection. Each proper projection costs at least a factor of two and is solvable. Indeed $A_5$ is simple, and its proper subgroups have index at least five by simplicity, hence order at most twelve and are solvable.

The projection on the full coordinates is a product of diagonal copies of $A_5$, allowing automorphisms. This follows by adding one factor at a time. The kernel projecting off the last factor is normal in that factor and is either full or trivial. In the latter case the new coordinate is a surjective homomorphism from the previous product, necessarily an isomorphism on just one simple factor. The resulting full-coordinate projection is perfect, hence is realized with identity in the proper coordinates by passing to the iterated commutator subgroup until the solvable part dies. Thus every diagonal copy covers at least two coordinates. If there are $a$ full coordinates this costs at least $60^{a/2}\ge2^a$ in index. This proves the index estimate. By maximality all alternating groups on five-sets outside the chosen union lie in $L$, proving the lemma by generation by three-cycles.

**Lemma 2.** If a finite matrix group of degree $u$ over an algebraically closed field of odd characteristic has an irreducible normal $2$-subgroup, then any alternating section $A_k$, $k\ge5$, has
$$
 k<6\log_2 u+3 .
 \tag{2}
$$

For use in the proof, a section $A_k$ of $\operatorname{GL}_a(2)$ satisfies $k<3a+3$. Indeed $3^{\lfloor k/3\rfloor}$ divides $|A_k|$. The exponent of three in the matrix group order is
$$
 \sum_{j\le a/2} v_3(4^j-1)
 =\lfloor a/2\rfloor+v_3(\lfloor a/2\rfloor!)\le a .
$$
Here cubing adds one to the valuation for powers of four and raising to a power prime to three leaves it unchanged, by factorization.

For arbitrary odd prime $p$ a section $A_k$ of $\operatorname{GL}_a(p)$ satisfies $k<4a+4$. Embed in $\operatorname{GL}_a(p^2)$. Its Sylow $2$-subgroup can be taken monomial, since $v_2(p^{2j}-1)=v_2(p^2-1)+v_2(j)$ by repeated squaring and the monomial group attains the full two-part. Every elementary abelian section of such a Sylow has rank at most $a+v_2(a!)\le 2a$, by taking the image of the diagonal part and then the permutation quotient. But $A_k$ contains the even combinations of $\lfloor k/2\rfloor$ disjoint transpositions. Any $2$-group section comes from a Sylow subgroup by taking the preimage and its Sylow subgroup. This proves the estimate.

We first treat a permutation group of degree $b$ with a transitive nilpotent normal subgroup, proving $k<4\log_2 b+4$. Assume $b>1$. For a prime $p$ dividing the order of that subgroup, the elements of order dividing $p$ in its center form a nontrivial elementary abelian normal subgroup of order $p^a$. Its action is free by transitivity of the centralizing group. Pass to its orbits, decreasing the degree, and apply induction. The kernel on these orbits embeds into the product of the normalizers of their regular elementary abelian actions, each an affine group in dimension $a$. The bound follows from $a\le\log_2 b$ and the matrix estimate.

For the matrix assertion write $J$ for the finite group and $P$ for its irreducible normal $2$-subgroup. Induct on $u$, starting with the immediate case $u=1$. If $J$ preserves a nontrivial direct sum decomposition up to permutation, then $P$ is transitive on its blocks by irreducibility. Apply the permutation assertion to this action. Its kernel in $J$ embeds into the product of the block stabilizers acting on their respective blocks. Each such stabilizer image has an irreducible normal $2$-subgroup given by the corresponding stabilizer in $P$. Indeed a proper nonzero invariant subspace in a block would give a proper nonzero $P$-invariant subspace by summing its translates. Induction proves (2) in this case.

Otherwise every abelian $J$-normal subgroup of $P$ is scalar by its simultaneous eigenspace decomposition. Write $Z=Z(P)$, the scalars of $P$. Take a minimal nontrivial $J$-normal subgroup $E/Z$ within $P/Z$. This is elementary abelian by taking central involutions. Its commutator pairing to $\{\pm1\}$ is nondegenerate, since $Z(E)$ is abelian and normal in $J$, hence equal to $Z$. Write $|E/Z|=2^{2a}$. The group $P$ acts trivially on $E/Z$ by conjugation. Indeed its fixed points are nonzero by the orbit count and are $J$-stable.

The kernel of $J$ on $E/Z$ equals $E C_J(E)$. An element there conjugates each member of $E$ to itself times a scalar, with those scalars a character of $E/Z$ realized by an inner automorphism of $E$ by nondegeneracy. In particular $P=E C_P(E)$. The representation restricted to $E$ is isotypic by the assumption excluding permuted direct sums. Its simple factor has dimension $2^a$. Indeed representatives of the cosets of $Z$ on this factor are linearly independent matrices, having distinct conjugation characters under $E$. They also span the full matrix algebra by the split semisimple group algebra decomposition.

Consequently $C_J(E)$ acts faithfully on the multiplicity space of dimension $u/2^a$, with irreducible normal subgroup $C_P(E)$ there by the displayed product for $P$. Apply induction to this centralizer. The remaining quotient on $E/Z$ embeds into $\operatorname{GL}_{2a}(2)$ and hence satisfies $k<6a+3$. This proves Lemma 2.

## 2. Disjoint reindexing of the irreducible types

Pair up $2m$ of the displayed basis vectors. Let $D_0$ be the group of even subsets of pair flips and use $A_m$ permuting the pairs in their given orientations. The full group $D_0\rtimes A_m$ acts by even permutations. In $G$ take the preimage of this group and within that preimage take $P$ to be a Sylow $2$-subgroup of the preimage of $D_0$. Thus $P$ maps onto $D_0$. Its normalizer in the first preimage maps onto $A_m$, by conjugacy of Sylow subgroups inside the second preimage.

Choose a subgroup $J$ of this normalizer minimal subject to mapping onto $A_m$. Its kernel $R$ lies in every maximal subgroup of $J$, since a maximal subgroup missing it would still surject. In particular $R$ is nilpotent. Indeed, for any Sylow subgroup of $R$, its normalizer in $J$ together with $R$ generates $J$ by Sylow conjugacy, so the normalizer cannot be proper. Thus $R$ is solvable.

Over an algebraic closure take all the simple $P$-types occurring in the given spaces. These are finite sets of isomorphism classes of irreducible representations. Since $P$ has order invertible in $K$, every space splits into isotypic parts. For each type $\rho$ use the group
$$
 P_\rho=P/\ker\rho .
$$
The group $J$ acts on the types by conjugation and transports these quotient groups accordingly. A single type has orbit of size at most $D$, since all its conjugates occur in a single space.

Define $s=\max(1,\lceil5\log_2 D\rceil)$. To each type attach the smallest set $S_\rho$ of at most $s$ pair labels such that the image in $A_m$ of its stabilizer in $J$ contains the alternating group on the complement. Such sets exist by Lemma 1, since the projected stabilizer has index at most $D$. They are closed under intersection. Indeed the complements overlap in at least two labels by (1), so their alternating groups generate the alternating group on the union, by three-cycles. Thus $S_\rho$ is canonical and transported by the projected label permutations. It is unchanged by Galois conjugacy.

For $T$ a set of five labels let $J_T$ be the preimage in $J$ of $A_T$, and let $J_T^\infty$ denote the stable term of its derived series. It still maps onto $A_T$ by perfectness.

**Locality assertion.** Whenever $S_\rho$ misses $T$, the group $J_T^\infty$ fixes $\rho$ and acts trivially on $P_\rho$.

First take $U$ the complement of $S_\rho$. The preimage $J_U$ acts on the orbit of $\rho$ under $R$, since its projection is covered by the stabilizer of $\rho$. This orbit may have more than one point. To control it we must take account of the solvable group acting on it.

The permutation estimate within Lemma 2 shows that the image of $J_U$ on this orbit has no section $A_U$, since the degree is at most $D$ and $|U|\ge m-s> 6\log_2 D+4$. Therefore this image is solvable. In fact every homomorphic image of $J_U$ without a section $A_U$ equals the image of $R$, by simplicity of $A_U$. Consequently $J_U^\infty$ fixes $\rho$.

Now $J_U^\infty$ acts on $P_\rho$. The automorphisms in the image are realized by conjugation by matrices of degree $\dim\rho$, since $\rho$ is fixed up to isomorphism. Choose one matrix for each automorphism and adjoin the matrices of $P_\rho$. These generate a finite group since all entries lie in a common finite field. It has irreducible normal $2$-subgroup $P_\rho$, so by Lemma 2 even this image has no section $A_U$. Since $J_U^\infty$ still maps onto $A_U$ with solvable kernel, its image on $P_\rho$ is solvable and perfect, hence trivial. The inclusion $J_T^\infty\le J_U^\infty$ proves the assertion.

## 3. Local equations with reindexing

We give the precise form of local consistency used here. On a finite set of labels each variable is group-valued with a specified support of size at most $s$. Each equation has a specified support of size at most $r$, containing the supports of the variables it uses. It requires a list of variables to belong to a given left coset of a subgroup of the product of their groups. Allow impossible equations as well. On a subset retain the variables and equations supported there. The homogeneous system uses just the subgroups.

Assume that for any five labels one can realize every alternating permutation of them as a symmetry of the homogeneous system, transporting variable and equation supports accordingly. It may permute the variables over one support and use group isomorphisms to reindex their values. It must fix the variables supported off the five labels pointwise, including their values. The inhomogeneous data need no such symmetry.

**Lemma 3.** An inconsistent system as above has an inconsistent restriction of size at most $2r+5s+5$.

For $s=0$, assume the set has more than $2r+5$ labels. All variables are global. Combine the equations with each given support into one condition on all the variables. This gives an empty set or a left coset of the combined homogeneous subgroup. For supports of the same size the subgroups are identical, since the five-label permutations generate the full alternating group, which acts transitively on these supports and leaves all variables and values fixed. If the cosets differ the two supports witness failure. Otherwise one support of each present size suffices, and they can be taken nested. This proves the base case.

For $s>0$ pass to a smallest inconsistent restriction. All symmetries required on any five retained labels restrict, so suppose its size exceeds the claimed bound. Remove one label $p$ and fix a solution $x$ on the remaining set $Y$. In the equations involving $p$ substitute the values of $x$ on all variables avoiding $p$. For the remaining equations and variables remove $p$ from their supports. We get a system on $Y$ with maximum variable support $s-1$ and equation support at most $r$. Indeed on fixing entries of a tuple in a left coset, the remaining entries, if possible, form a left coset of the subgroup obtained by inserting identities in the fixed slots. This follows by taking the first tuple inverse times the second. The homogeneous symmetries away from $p$ persist.

Let $T\subseteq Y$ have size at most $2r+5(s-1)+5$. Take one fresh label $h$ outside $T\cup\{p\}$ and choose a solution $y$ on $T\cup\{p,h\}$ by minimality. On $T\cup\{h\}$ the difference $y^{-1}x$ is a homogeneous solution. Relabel $h$ to $p$ by an allowed symmetry on these two labels and three others outside $T$, so this gives a homogeneous solution on $T\cup\{p\}$ agreeing with the difference on $T$. Multiply $y$ on that restriction on the right by the resulting correction. It now agrees with $x$ on $T$, proving solvability of the substituted system there. Induction gives its solvability on $Y$, a contradiction. This proves Lemma 3.

## 4. Lifting a single flip

Give each occurring type $\rho$ a variable in $P_\rho$, supported on $S_\rho$. Put $r=ds$. For every set $X$ of at most $r$ labels use the homogeneous equation requiring that all variables supported within $X$ jointly lie in the image of
$$
 P\longrightarrow\prod_{S_\rho\subseteq X} P_\rho .
$$
Thus any values on such a set satisfying the equation come from a single actual group element, which can depend on the set.

Among the types are the $m$ distinct characters of $P$ recording the individual pair flips by signs. They occur on the displayed subquotient on the lines of differences of paired vectors. The type for pair $i$ has support $\{i\}$ by its stabilizer in the projected group, and quotient group of order two. Prescribe its value to be negative for the first pair and positive for every other pair by adding one singleton equation per pair. Their homogeneous versions simply prescribe the identity.

The locality assertion gives exactly the symmetries required in Lemma 3. Conjugation by a lift from $J_T^\infty$ reindexes all quotient groups and their joint image equations and permutes the homogeneous singleton equations with the labels. Every proper restriction is solvable, since whenever a negative flip is needed one may add a second flip outside the restriction to obtain an even element and then lift it to $P$. As $2r+5s+5<m$ by (1), Lemma 3 gives a simultaneous solution on the full set.

For each $\rho$ act on every corresponding isotypic part by the assigned element of $P_\rho$. This is well-defined since the kernel of $\rho$ acts trivially on the whole part. These maps descend to $K$. Indeed Galois-conjugate parts have the same support, and the equation there realizes all the corresponding actions by a single element of $P$, defined over $K$. The assembled maps thus commute with Frobenius.

They fix every specified tensor. To see this, project the tensor to a product of isotypic parts or their duals, one for each factor. Its component is $P$-invariant because these projections commute with $P$. The union of the indicated supports has size at most $ds$, so our maps there agree with a single element of $P$. This proves invariance component by component.

Finally every $P$-stable subspace splits over the types and is preserved by these maps, so the induced maps on subquotients are described by the same rule. On the displayed subquotient the trivial part is fixed and the prescribed signs on the differences give exactly one pair flip. Thus $G$ induces an odd permutation as well as every even permutation. This finishes the proof.
