# Normalizers from one or two vertex orbits

Let $X$ be a finite vertex-colored simple graph, let $K$ be its color-preserving automorphism group and let $1\ne H\le K$ be a $p$-group, including the case $p=2$. All orbit references are to the action on vertices unless another set is specified.

A minimal proper overgroup of $H$ contains a normal subgroup visible on at most **two whole orbits** of $H$. These orbits can each have unbounded size. This gives a list of normalizer tests. The trivial subgroup needs separate treatment, since testing its normalizer for equality with $H$ would ask the original question.

## 1. Locating the core

For a $p$-group $U$ write $r(U)$ for the dimension over $\mathbb F_p$ of the elements of $Z(U)$ killed by $p$. In particular $r(1)=0$. Every nontrivial normal subgroup of $U$ meets this elementary abelian group nontrivially, by counting conjugacy orbits and then taking powers.

**Theorem 1.** Suppose $H<M\le K$ and $H$ is maximal in $M$. Put

$$
L=\bigcap_{g\in M}gHg^{-1}.
$$

Then $r(H/L)\le 2$, and $L$ contains the pointwise stabilizer in $H$ of a union of at most two $H$-orbits. If $M$ is solvable or $p$ is odd, one orbit suffices and $r(H/L)\le 1$.

**Proof.** If $H$ is normal, take $L=H$. Otherwise $H$ is self-normalizing in $M$, hence Sylow by the normalizer property inside $p$-groups. Put $G=M/L$ and $U=H/L$. The primitive action of $G$ on $G/U$ is faithful and $U$ is a nontrivial Sylow $p$-subgroup. Every nontrivial normal subgroup is transitive in this action, by primitivity.

First suppose $G$ has a nontrivial abelian normal subgroup. A minimal such normal subgroup $V$ is elementary abelian, transitive and regular. Indeed an abelian transitive group has the same point stabilizer everywhere. Thus $G=V\rtimes U$ and $U$ acts faithfully and irreducibly by conjugation on $V$. Faithfulness follows since a member of $U$ centralizing a transitive subgroup fixes every point. Irreducibility follows since a proper nonzero invariant subspace would be normal and intransitive. The algebra generated on $V$ by $Z(U)$ over the prime field is a field. It is commutative, and every nonzero operator has zero kernel by irreducibility and has its inverse in the algebra by finiteness. Consequently $Z(U)$ is cyclic. This case includes every solvable $G$.

For the remaining case we use Thompson's and Baumann's theorems as stated in [Fleischmann, Lempken and Tiep, Theorem 2.3](https://doi.org/10.1090/S0002-9939-98-04491-8). Here $G$ is nonsolvable with trivial Fitting subgroup, since a nontrivial normal nilpotent subgroup would have a nontrivial characteristic center. We have $p=2$ and

$$
D=O^2(G)=D_1\times\cdots\times D_t,
$$

where $O^2(G)$ is the smallest normal subgroup with 2-group quotient and the simple factors are of type $\mathrm{PSL}_2(q)$ for $q$ a prime of the form $2^a\pm1$, or $q=9$. We give details of the small center bound to account for the possibility of many factors.

Since $G=DU$, the subgroup $U$ is transitive on the factors. In fact a product over any $U$-orbit of factors is normal in $G$. If there were two such products, each would be transitive on $G/U$ and centralize the other. Each would then act freely, impossible since its intersection with $U$ is a nontrivial Sylow 2-subgroup. Also $C_G(D)=1$, since it intersects $D$ trivially, embeds in the 2-group $G/D$ and is normal, whereas the core of $U$ is trivial.

Every element of $Z(U)$ centralizes $U\cap D_i$, a nontrivial Sylow 2-subgroup of $D_i$, and so preserves $D_i$. Restriction to the first factor embeds $Z(U)$ in $\operatorname{Aut}(D_1)$, as triviality on the first gives triviality on all by transitivity of $U$. Its image centralizes $U\cap D_1$.

Here are elementary bounds for this last automorphism group. The projective line over $\mathbb F_q$ identifies with the Sylow subgroups of $\mathrm{PSL}_2(q)$ in the field characteristic. The translations form such a subgroup of order $q$ by the group order $q(q^2-1)/2$. They fix just infinity, and their normalizer is the upper triangular point stabilizer. Thus their conjugates correspond to the $q+1$ points. The automorphism group acts faithfully on this line, since a permutation trivial there would induce the identity by conjugation on the faithful projective action of $\mathrm{PSL}_2(q)$. The group contains $\mathrm{PGL}_2(q)$ acting by conjugation. The stabilizer of infinity normalizes the translation action on the other $q$ points and is therefore affine over the prime field, by considering conjugation on translations and the image of zero.

For prime $q$ this gives exactly $\mathrm{PGL}_2(q)$. An elementary abelian 2-subgroup of this group has rank at most two. A nonidentity involution has two eigenlines over the algebraic closure in odd characteristic. Its centralizer permutes these lines, and the subgroup fixing both individually is contained in the diagonal projective torus, whose finite subgroups are cyclic. For $q=9$ the index over $\mathrm{PGL}_2(9)$ divides $|\mathrm{GL}_2(3)|/8=6$ by the affine bound. A Sylow 2-subgroup of $\mathrm{PSL}_2(9)$ contains a projective element of order four, as seen from diagonal matrices of determinant one. Its centralizer in $\mathrm{PGL}_2(9)$ fixes the two eigenlines individually, since interchanging them inverts the element. Thus the elementary abelian rank in this centralizer inside $\mathrm{PGL}_2(9)$ is at most one. Let an elementary abelian 2-subgroup of the full centralizer act on the cosets of $\mathrm{PGL}_2(9)$. Some orbit has length at most two, since the total divides six. Its point stabilizer lies in a conjugate of $\mathrm{PGL}_2(9)$, still containing the inner group $\mathrm{PSL}_2(9)$. Conjugating back preserves the order-four condition inside the inner group, so this stabilizer has rank at most one. The index at most two adds at most one to the rank. This proves $r(U)\le 2$.

Now let $G$ act on the set of $L$-orbits of vertices. If the action is faithful, choose at most $r(U)$ orbits of $U$ on this set whose combined kernel in $U$ is trivial. Indeed, while a nonzero element of the elementary abelian part of the center remains undetected, choose an orbit on which it acts nontrivially. Each choice decreases the remaining dimension. The final kernel is normal and hence trivial by the center observation. Each chosen orbit lifts to a single $H$-orbit of vertices. Its pointwise stabilizer acts trivially on the corresponding set of $L$-orbits, giving the assertion for their union.

Otherwise the nontrivial kernel of the action of $G$ on the $L$-orbits supplements $U$, by transitivity on $G/U$. So $M$ and $H$ have the same vertex orbits. If the kernel of the action of $M$ on each such orbit were not contained in $L$, its image in $G$ would again supplement $U$. Then the permutation group induced by $M$ on each orbit would be the image of $H$, hence a $p$-group. Faithfulness on the union would make $M$ a $p$-group, contradicting that $H$ is a proper Sylow subgroup. One orbit therefore suffices in this case. This proves Theorem 1.

## 2. A short list of normal subgroups

For each union of one or two $H$-orbits let $T$ be the induced permutation group of $H$ on that union. For odd $p$ use single orbits only. List the inverse images in $H$ of all normal subgroups $B$ of $T$ satisfying $r(T/B)\le 2$. The list includes $H$ itself. Theorem 1 shows that it includes every core under consideration.

**Lemma.** The local list for $T$ has at most $|T|^2$ entries and is constructible deterministically in time polynomial in $|T|$ and the permutation degree.

**Proof.** A normal subgroup $B$ belongs to the list exactly when it is the intersection of the kernels of two irreducible complex representations of $T$, allowing repetitions and the trivial representation. Indeed, the center acts by scalars in each irreducible representation, so a faithful pair separates its elements by two characters. Conversely, an abelian $p$-group of rank at most two has two linear characters with trivial common kernel. On $Z(T/B)$ choose such characters. Each occurs in the restriction of an irreducible representation of $T/B$, by inducing and taking an irreducible constituent. The two kernels meet trivially by the center observation. Inflation gives the claim. The number of irreducible characters of $T$ is the number of conjugacy classes, at most $|T|$.

The counting argument does not require constructing character tables. Start with $A_0=1$. At a prefix ending in $A_i$ let $C_i$ be the preimage in $T$ of $Z(T/A_i)$. Output $A_i$ if its quotient passes the rank test. Continue even after an output. Extend by all choices

$$
A_i<A_{i+1}\le C_i,\qquad r(C_i/A_{i+1})\le 2,
$$

retaining only choices with $A_{i+1}\cap C_j=A_{j+1}$ for every $j<i$. Each such subgroup is normal because the new section is central. The choices are enumerable by pairs of maps from the abelian group $C_i/A_i$ to a cyclic group of its exponent, taking common kernels. To list a map, adjoin generators one by one. For a generator of relative order $d$ its new value must have $d$ times that value prescribed by the old map on the $d$th power. This is sufficient, and there are at most $d$ choices. The product of the relative orders is the order of the abelian group. All local groups here can be tabulated explicitly.

Every desired $B$ follows the unique path $A_{i+1}=B\cap C_i$ while $A_i<B$. This grows strictly by the center observation in $T/A_i$, and each new central section $C_i/A_{i+1}$ embeds into $Z(T/B)$. Conversely every retained prefix ending in $A_{i+1}$ extends to at least one desired $B$. The image $C_i/A_{i+1}$ is central in $T/A_{i+1}$ and has rank at most two. Choose two separating linear characters on this image and take irreducible constituents of their inductions to $T/A_{i+1}$. Their common kernel lifts to a desired $B$ with $B\cap C_i=A_{i+1}$. The earlier $C_j$ are contained in $C_i$, since the image of a central element remains central on passing to a further quotient. All preceding intersections are therefore preserved. This shows that each level has at most $|T|^2$ retained prefixes. The depth is at most $\log_2 |T|$, proving the cost bound.

In particular, if each individual orbit action of $H$ has order at most $n^c$, for $n=|V(X)|$ and fixed $c$, then the local orders for pairs are at most $n^{2c}$. There is no order bound on $H$ itself in this test.

## 3. Replacing the trivial normalizer test

For each **nontrivial** subgroup $L$ on the list, require $N_K(L)=H$. Each contains $H$ in its normalizer. If $1$ is absent from the list, these tests suffice by applying Theorem 1 inside a minimal proper overgroup. If $1$ occurs, $H$ is itself faithful on one of the tested unions, so under the local order bound $|H|\le n^{2c}$.

In this latter case test, for all subgroups $P,Q\le H$ of order $p$, that

$$
\{g\in K:gPg^{-1}=Q\}\ \subseteq H.
$$

These tests use nontrivial cyclic groups only. There are polynomially many under the local order bound.

Suppose $H<K$ survives the tests so far, and take a minimal proper overgroup $M$. The core is trivial and $H\cap gHg^{-1}=1$ for each $g\in M\setminus H$, since a nontrivial intersection would contain a subgroup of order $p$. Thus $M$ is a primitive Frobenius group on $M/H$. By [Frobenius's theorem](https://doi.org/10.1090/S0002-9939-98-04491-8) it has a regular normal subgroup of order prime to $p$. The nonsolvable case in Section 1 is impossible. Indeed $p=2$ there and the odd order normal subgroup would centralize $D$, since their intersection would be a normal subgroup of the direct product of simple factors of even order and hence trivial. Thus

$$
M=V\rtimes H
$$

with $V$ elementary abelian of characteristic $q\ne p$, and each nonidentity $h\in H$ fixes only zero in $V$ by the trivial intersection condition. In particular $H$ has no elementary abelian subgroup of order $p^2$. Such a subgroup would have a simultaneous eigenvector over an algebraic closure of $\mathbb F_q$ with a nontrivial character kernel, giving a nontrivial element with eigenvalue one, also detected over the ground field. As $H$ contains a central subgroup of order $p$, it must have **just one** subgroup of order $p$.

Consequently if $H$ has more than one subgroup of order $p$, the tests are already sufficient. We give a further deterministic test for the remaining case when $H$ has at most a fixed number $k$ of regular vertex orbits. Nonregular orbits need no numerical bound here.

### The possible blocks

Call an $M$-orbit active if $V$ moves a vertex there. It is contained in a single color. Its blocks, the orbits of $V$, all have the same size $m=q^d>1$, and $H$ acts transitively on the blocks. Fix a block $B$ and its setwise stabilizer $D_0$ in $H$. The quotient of $V$ by its kernel on $B$ acts regularly there. Thus $B$ has affine coordinates over $\mathbb F_q$, with $D_0$ acting affinely. There is a fixed origin by averaging over $D_0$. For $1\ne h\in D_0$ the operator $h-I$ on $V$ is invertible. It is therefore invertible on the invariant kernel and on the quotient, so $D_0$ acts freely on the nonzero coordinates.

If $D_0\ne1$, the origins form one nonregular $H$-orbit $O$, and every other vertex belongs to a regular $H$-orbit. Indeed a point stabilizer lies in the block stabilizer. If $D_0=1$, all the orbits are regular, and any one of them may be chosen as $O$. In both cases each block meets $O$ once, and there is at least one further regular orbit in the active union. If there are $t$ orbits besides $O$ there, then

$$
m=1+t |D_0|.
$$

Enumerate all possible disjoint active unions, allowing unused orbits. Each uses at least one regular orbit and at most one nonregular orbit. There are polynomially many choices for fixed $k$, since at most $k$ nonregular orbits need be chosen. For each union choose $O$ as above and enumerate the $H$-equivariant maps from each other orbit to $O$ by prescribing the image of one vertex and propagating. Their fibres together with the vertex of $O$ define the blocks. This covers the true system by assigning a vertex to the point of $O$ in its block. There are at most $n^k$ combinations of these maps. The stabilizer $D_0$ of the reference point in $O$ now preserves its block. Discard failures of the displayed size rule, the prime power requirement with $q\ne p$, and freeness on the other points.

### Listing the linear actions

We detail a polynomial construction because even a single block may have large dimension. A finite $p$-group $D_0$ with at most one subgroup of order $p$ has a cyclic subgroup $A$ of index at most two. Here is a proof. The trivial group is immediate. Every abelian subgroup is cyclic. Choose a maximal abelian normal subgroup $A$ of $D_0$. Its centralizer is $A$, since otherwise the nontrivial normal subgroup $C_{D_0}(A)/A$ in $D_0/A$ contains a central subgroup of order $p$, whose preimage would enlarge $A$. Thus $D_0/A$ embeds in the automorphism group of $A=C_{p^a}$.

For $a=1$ this image is trivial. For $a\ge2$ and odd $p$, any nontrivial $p$-subgroup of the units modulo $p^a$ contains an element $1+u p^{a-1}$ with $p\nmid u$. Indeed its elements are one modulo $p$ and taking $p$th powers raises the valuation of the difference from one by one until the identity is reached. For $p=2$ and $a\ge3$, any subgroup of order greater than two contains a nonidentity element one modulo four, and repeated squaring then gives $1+2^{a-1}$. For $p=2,a=2$ the full automorphism group already has order two.

In either case where the specified unit $w=1+u p^{a-1}$ occurs, let $y$ lift it and let $x$ generate $A$. Then $y^p\in A$ is fixed by $w$, hence belongs to $\langle x^p\rangle$. Since $v_p(1+w+\cdots+w^{p-1})=1$ (expand modulo $p^2$ for odd $p$, and use $w\equiv 1\bmod 4$ for $p=2$), multiplying $y$ by a suitable power of $x$ gives an element of order $p$ outside $A$, impossible. This proves the cyclic index bound.

Find $A$ by enumerating the cyclic subgroups of $D_0$. We describe a list containing up to equivalence every representation of $D_0$ of dimension $d$ over $\mathbb F_q$, in time polynomial in $m=q^d$ and $|D_0|$. The representation is completely reducible by averaging projections, since $q\nmid |D_0|$. In an irreducible summand take a simple $A$-submodule $W$ of dimension $s$. A generator $x$ of $A$ acts on $W$ as multiplication by the residue of $T$ in $\mathbb F_q[T]/(f)$ for a monic irreducible polynomial $f$ of degree $s$, by simplicity as a cyclic module. Try all such polynomials, testing by trial division, and check the generator order relation.

For $A=D_0$ this is the entire summand. Otherwise choose $y\notin A$. The summand is $W+yW$ since $A$ is normal and $y^2\in A$. If $yW=W$, the image of a single cyclic vector under $y$ determines the operator by the relation $yxy^{-1}\in A$. Try its at most $q^s$ possible images. Otherwise the two simple $A$-modules have zero intersection. Identify the second copy by $w\mapsto yw$. Then the action on both copies is determined by $y^{-1}xy$ and $y^2$ in $A$. Check all resulting actions against the group relations. It does no harm to keep reducible actions as well.

For a summand size $b$ there are at most $2q^{2b}$ choices, using $s=b$ or $s=b/2$. List direct sums over all ordered compositions of $d$. The number of compositions is at most $2^d$, and the product of the bounds within each is at most $2^d q^{2d}$. These bounds are polynomial in $m$. Only keep actions free on nonzero vectors.

### Detecting the translations

For a listed action identify the reference block with the vector space, sending the chosen point of $O$ to zero. Enumerate all equivariant identifications by choosing images for one representative from each of the $t$ free $D_0$-orbits, checking bijectivity. This takes at most $m^t$ trials. The actual linear action in the affine coordinates is covered up to equivalence, so one identification realizes the actual translation group on the block. Transport it to the other blocks of the union by fixed elements of $H$. This is valid for the true choice because $H$ normalizes $V$.

For each combination allow independent translations in all the selected blocks and fix the unused vertices. Intersect this product with the graph group, processing each ordered pair of blocks as an adjacency rectangle, including unused vertices as singleton blocks. The image of the current group on two blocks has order at most $n^2$. Enumerate that image by generator traversal with lifts, keeping its kernel and lifts of all successful images. Use Schreier generators and membership reduction as in [the graph intersection procedure](../NilpotentGroupRecognition/Graded.md#5-imposing-the-graph-relations). This computes the subgroup preserving all processed rectangles in polynomial time. The number of combinations is polynomial for fixed $k$ because at most $k$ unions occur and $\sum t\le k$.

Reject if any combination leaves a nonidentity graph automorphism. Such an element has order prime to $p$ and is outside $H$. Conversely a proper overgroup surviving the preceding tests would give a combination containing all of $V$, including its nonidentity elements. Thus this last test is sufficient. It uses the same principle of allowing independent translations as [the two-orbit block test](../NilpotentGroupRecognition/Blocks.md), with several free orbits and possibly noncommuting stabilizers.

## 4. A total recognition theorem

Fix positive integers $c,k$. Use the following conditions on a proposed $H$.

1. It is a nontrivial $p$-group for some prime $p$, and each individual orbit action has order at most $n^c$.
2. For each nontrivial listed $L$ apply [the graded comparison](../NilpotentGroupRecognition/Graded.md) to $X$ against itself with groups $L,L$, using the canonical height flags and exponent $c$ in its projective and class factorial budgets. Require the budgets to hold.
3. Only if $1$ occurs on the list, apply the same budget requirements to the comparisons with groups $P,Q$ of order $p$ from Section 3. If $H$ has just one subgroup of order $p$, require at most $k$ regular $H$-orbits in this case.

**Theorem 2.** The language of graphs whose full group has these properties belongs to UP. The test is sound on every input, including graphs with nonnilpotent full group.

Guess only the [canonical group table](../NilpotentGroupRecognition/Recognition.md), check the group and the displayed conditions, and run the comparisons. Each returns a coset of graph maps containing all the required conjugating maps. Require every returned coset to be contained in $H$, tested by membership of a representative and subgroup generators for a nonempty coset. Since each listed $L$ is normal in $H$, this verifies the normalizer equalities and the needed transporter inclusions. Whenever the final translation test is required, perform it deterministically. The preceding proofs force the accepted table to be full. At the true table all graph maps are in $H$, and no nonidentity translation of order prime to $p$ survives. Thus precisely one word accepts when the conditions on the full group hold.

In particular no comparison with the trivial group is required. The order bound and comparison budgets are genuine restrictions. The two-orbit assertion of Theorem 1 alone does not give an unrestricted polynomial algorithm for normalizers or recognition.

## 5. An example with growing local actions

Let $s\ge 3$, $t=2^{s^2}$ and $B=D_8\times C_2^s$, with $D_8$ the dihedral group of order eight. Make $t$ separately colored copies of the directed Cayley graph of $B$ on two standard dihedral generators and a basis of $C_2^s$. Use a separate directed edge color for each generator. Encode each directed edge by a path with two new internal vertices colored by copy, generator and position, and use disjoint colors for the original vertices of different copies. This gives a vertex-colored simple graph.

A comparison within a copy preserves every specified generator step and is determined by the image of the identity. All left translations work and the paths are then forced. Thus the full group is $H=B^t$. Each color is a regular orbit of a single factor, with the other factors acting trivially. No two such orbits together give a faithful action of $H$.

In each listed quotient $H/L$ the image of the elementary abelian direct factors is central of rank at most two. The quotient involves at most two copies of $B$, so its order is at most $4\cdot 8^2$. Hence each original color splits into at most this constant number of $L$-orbits. The induced action on any one has order at most $2^{s+3}$. The sum of the first flag jump dimensions is at most $s+3$, so the projective product is at most $2^{(s+3)^2}$, polynomial in $n\ge t$. The class factorials are bounded constants. Fixed budgets therefore suffice while both the individual orbit sizes and the number of nonabelian factors grow. Even one original color has factorial larger than any fixed power of the graph size as $s$ grows, since $n=t(1+2(s+2))2^{s+3}$.
