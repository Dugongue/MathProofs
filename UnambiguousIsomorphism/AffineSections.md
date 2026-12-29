# Iterated abelian quotients using orbit labels and affine sections

Suppose a bounded-arity relational structure is given together with generators of its **full** automorphism group $H$. We study the problem of comparing two such inputs. The constructions below also permit fixed labels carrying additional linear congruences. On each individual structure the full group must fix these labels pointwise. A comparison between two structures can permute the labels.

We give a reduction through successive abelian normal subgroups. The moving domain never increases in size. The number of steps can be as large as the subgroup chain permits. At a step using an abelian group of exponent $m$ we get an affine congruence over $\mathbb Z/m\mathbb Z$. A test for a fixed representative, or a more general test with anchors, moves this congruence entirely onto fixed labels. Then the next step can proceed without increasing the arity on the moving domain. The tests are substantive, and examples of success and failure are included.

Here are some consequences.

* With a successful sequence reaching the trivial group, the result is a **rigid** relational structure with affine congruences on labels. If all the removed groups are elementary abelian for a single fixed prime, one linear space over that prime field suffices. Thus the [scalar tensor reduction](ScalarTensors.md) applies.
* For elementary steps the process can handle unbounded exponent and nilpotence class in the initial group, for example on iterated wreath products in their imprimitive actions.
* For arbitrary groups with supplied generators, [Sylow descent](SylowDescent.md) first gives an equivalent comparison with nilpotent groups. At that point a nontrivial abelian normal subgroup is always available as long as the group is nontrivial. The question is whether the tests pass.

We use the cyclic histogram method from [comparing abelian edge actions](AbelianEdges.md). The construction keeps the entire orbit of a tuple as a named object during its passage to new coordinates. This allows us to work with arbitrary abelian normal subgroups, including ones that are not split or central.

## 1. The data and the new points

There is an active set $\Omega$ and a separate set of labels, a fixed sort for the action of $H$. Relations may use points and labels. We use a fixed bound $r\ge3$ on the number of active entries. Relations on labels, and additional affine conditions on label coordinates, are kept throughout. All comparisons preserve sorts, specified relations and affine conditions, matching a coordinate by the image of its label. The action on the active set is faithful since labels are fixed pointwise. Initially one may take a graph, no labels and $r=3$.

Take any nontrivial abelian normal subgroup $N$ of $H$ supplied by a common rule transported by all comparisons. Let $m$ be its exponent and $R=\mathbb Z/m\mathbb Z$. For each $N$-orbit $O$ on $\Omega$ take its translation group $A_O$, the image of $N$ on it. This acts regularly because an abelian point stabilizer in a transitive abelian action fixes the entire orbit. Thus an origin in $O$ identifies the points with $A_O$. Put
$$
                 T=\prod_O A_O.
$$
This acts by independent translations. We take as the new active set
$$
           \Omega'=\coprod_O \widehat A_O,\qquad
           \widehat A_O=\operatorname{Hom}(A_O,R).
$$
Each part is an additive group, and their addition relations are recorded. Membership in a common part is also recorded. A finite abelian group of exponent dividing $m$ and its dual have the same size and the evaluation map to the double dual is an isomorphism, immediately by taking cyclic factors. Thus $|\Omega'|=|\Omega|$.

Any original comparison sends $N$-orbits to $N$-orbits, acts by the induced group isomorphisms on translations, and is affine in the chosen origins. On dual groups use inverse precomposition. Conversely a correspondence on the new points preserving addition and parts supplies the linear parts uniquely by duality. All that remains in choosing an original point map with these parts is the translation vector in the target $T$.

For $1\le s\le r$ introduce a label $C$ for every $H$-orbit on $\Omega^s$, of a separate sort for each arity. These are new labels, fixed by the induced group. They need not be distinguished by individual names. Every old relation on $s$ active positions and any specified label entries is constant on each such $C$, as the old labels are fixed pointwise. Record these incidences on labels alone, retaining the relation name and position pattern. A point and old-label comparison extends uniquely to the new labels as soon as it is a genuine old comparison. Conversely realizing the required correspondence of the $C$ by a point map now suffices for the old relational data.

The induced action of $H$ on the dual points has image $G$ and kernel
$$
                           L=H\cap T \ \supseteq N.
$$
Indeed identity on the dual points is exactly preservation of all parts with identity linear map on each. The kernel can be larger than $N$. We will prove that our resulting full group is exactly $G$ with all labels fixed.

## 2. Histograms on tuples of characters

Write tuples of parts as $(O_1,\ldots,O_s)$, allowing repetitions. In the origins chosen above, $C$ of arity $s$ cuts out a subset $Z$ in the corresponding product $A=\prod_i A_{O_i}$. For every tuple $\chi=(\chi_i)$ in the product of the dual groups use the character in additive notation
$$
                          \chi(x)=\sum_i\chi_i(x_i).
$$
Let $D_\chi\le R$ be its image. Count the values on $Z$ to obtain the integer histogram $h$ on $D_\chi$. Keep its lexicographically first rotation $h_0$, using the ordinary order of residues. Use the convention
$$
                        h(u)=h_0(u-d).
$$
The rotations used are by elements of $D_\chi$.

Record $h_0$ as a relational value on $(C,\chi)$, where the entries of $\chi$ are the active points. The color includes the order of the cyclic image. If $h_0$ has trivial translation stabilizer, also keep $d\in D_\chi$, which is then unique. Write $I$ for this set of indices $(C,\chi)$, and $d\in R^I$ for the vector of the retained offsets. For the zero character the histogram is a single count, and the offset is zero. Each index has only the indicated label and active entries since the latter determine their parts.

Changing the origins changes this vector by a member of the image of the homomorphism
$$
 \begin{split}
                   \delta\colon T&\longrightarrow R^I,\\
                      t&\longmapsto
                \left(\sum_i\chi_i(t_{O_i})\right)_{(C,\chi)\in I}.
 \end{split}                                                     \tag{1}
$$
Indeed a translation adds just this value to each histogram argument carrying a count. The same slot translation is used for repeated occurrences of a part. The sign of the shift reverses if we change an origin instead of translating points. Keep the affine coset
$$
                      \mathcal D=d+U,\qquad U=\delta(T).             \tag{2}
$$
Its direction is determined by the addition, parts and histogram data. In particular every comparison respecting those data transports $U$.

### Exactness

Every original comparison respects the normalized histograms and (2) by the translation formula. Conversely suppose the new data match including (2), temporarily allowing the coset on indices with active entries. Use duality to get the linear map on the products of point coordinates. Equality of cosets gives one target translation correcting all the retained offsets at once. Apply it.

For the corrected point map, the Fourier sums on each product agree for all characters. In fact each such sum is
$$
                    \sum_{u\in D_\chi} h(u)\exp(2\pi i u/m).
$$
The retained offsets give the exact counts for their characters. When there was a nonzero period, the sum vanishes by multiplying it by the nonidentity root of unity for that period. The characters separate the indicator functions of subsets by Fourier inversion on the finite abelian product. Explicitly, summing the character values on a difference over all characters gives the order of the product at zero and zero elsewhere by translation in the dual. Thus every old tuple orbit $C$ is matched exactly. Only the integer histograms, additions and congruences enter the construction.

It follows that the corrected map is an original comparison inducing all the specified data. This gives all output comparisons from original ones, with kernel $L$ on automorphisms. In particular
$$
                         G=H/L
$$
is the exact full group and fixes the labels. The group and its induced permutations are available by taking the images of the given generators.

### Optional omission of product incidences

It is useful to perform a reduction before forming the histograms. For every $C$ retain the projection links to its tuple-orbit labels $C_S$ on each nonempty set $S$ of positions. Such a projection is a single orbit. For each tuple of parts record whether the subset $Z$ above is empty. If nonempty, test all partitions of its positions into at least two nonempty sets $S$ for the equality
$
                         Z=\prod_S Z(C_S,(O_i)_{i\in S}).
$
On the right we mean the restrictions of the projected orbit labels to the indicated parts. This equality does not depend on origins. Record the successful partitions, indexed by position sets. The part tuple is specified by the zero element in each of its parts, so only $s$ active entries are used.

In this version form the histograms and the index set $I$ only on the remaining nonempty restrictions with no successful partition. Retain all the indicated emptiness and partition data. Every original comparison respects these rules. Conversely a corrected comparison as in Section 2 realizes every restriction by induction on arity, using the indicated product when available and the histogram argument otherwise. Formula (1) uses just the retained indices. The direction is still determined by the recorded data. We will use this option for the wreath products below.

## 3. Putting the entire coset on fixed labels

Here is the simplest test for continuing the reduction. Require
$$
                  \mathcal D^G=\{v\in\mathcal D:gv=v
                                           \text{ for every }g\in G\}
                       \ne\varnothing .                           \tag{3}
$$
This always holds when $|G|$ is prime to $m$, by averaging any point of the coset using the inverse of $|G|$ in $R$. The test itself uses only linear congruences and works also without coprimality.

Introduce fixed labels for all $G$-orbits on active tuples of arity through $r$, with membership incidence to the tuples. The set $I$ is a union of products of one label $C$ with one such orbit. Store (3) as an affine coset with one coordinate per such product in $I$. Its coordinates are constant on the whole product by definition. Coordinate labels can be added with links to the two constituent labels.

Genuine comparisons transport $G$ by conjugation and so preserve this smaller coset. Conversely preserving it gives at least one jointly matched point of the two full cosets in (2). Equality of the directions gives equality of those cosets, so Section 2 applies. All new labels are determined by their incidences once the comparison of the preceding data is known. Thus this alteration preserves exactly the same comparisons.

### Interpretation in the original action

Condition (3) is equivalent to the following splitting with prescribed orbit behavior. There are origins, one in each $O$, and a subgroup $Q\le H$ such that
$$
                    H=L\rtimes Q,\qquad
                    Q\text{ permutes the set of chosen origins}.
$$

To prove necessity change origins to make $d$ itself fixed in (3), possible by (1). Every element of $G$ now lifts by the pure linear parts with no translation correction. This follows from the proof of Section 2 as the offsets already agree. These lifts form a subgroup by the common choice of origins and compose as the corresponding elements of $G$. Conversely a complement respecting the origins has pure linear action there and hence fixes the offset vector. This proves the equivalence. In particular an abstract splitting without the orbit requirement has not been assumed sufficient.

## 4. Anchors without increasing arity

The following test relaxes (3). It can be used at any number of stages. Fix an additional constant $b$. For a tuple $a$ of length at most $b$ in $\Omega'$, write $B=Ga$ and $G_a$ for its pointwise stabilizer. Use the empty tuple as well. We call $B$ usable if both tests below pass.

1. $\mathcal D^{G_a}\ne\varnothing$.
2. For each $C$ of arity $s$ and each index tuple $\chi$ with $(C,\chi)\in I$, the $G$-orbit of $(a',\chi)$ for $a'\in B$ is determined, among such tuples for $C$, by the $G$-orbits of its coordinate projections of lengths at most $r$.

Take $0\le b\le r$. The label for $B$ is therefore available among the tuple labels, using a special fixed label for the empty tuple. The first test is independent of which representative of $B$ was used. In the second test the positions of each projection are specified and repetitions in the original tuples are permitted. Both tests have polynomial cost by enumerating bounded-length tuples and using congruences. The two tests hold for the empty tuple under (3).

Require at least one usable $B$, and use **all** such $B$ with their labels. For each one take the affine space of functions
$$
  v\colon B\longrightarrow\mathcal D,\qquad
                  v(ga')=g\,v(a')\qquad(g\in G,\ a'\in B).
$$
It is nonempty by the first test. A fixed value under $G_a$ extends by the formula, because two group elements carrying $a$ to the same point differ on the right by an element of $G_a$. The equations of the function space are linear congruences using the generators of $G$ and one copy of (2) per argument.

Each scalar entry of such a function is constant on the $G$-orbit of $(a',C,\chi)$. Give every such orbit one coordinate label, linked to $B$, to $C$, and to the tuple labels for all projections in the second test, using position-specific links. By that test these links distinguish all the coordinate labels. The affine space is therefore recorded entirely on labels with no increase in the active arity.

A genuine comparison respects all the tests and transports these records. Conversely the image of any $(a',C,\chi)$ under a comparison on the active points and old labels has the indicated coordinate label by the projection links and their uniqueness. Thus preserving the recorded affine spaces carries all their functions in exactly the intended way. Evaluating one function at any argument gives one matched point of the full cosets, again sufficient because the directions already agree. The full group is unchanged. This also proves that all the newly added labels are fixed by it.

### Separate anchors on different summands

Here is a further version useful even when no bounded tuple works on the entire coset. Work separately at each primary modulus $p^e$ dividing $m$ exactly. Project (2) to $R_p^I$ for $R_p=\mathbb Z/p^e\mathbb Z$, using $U_p$ for its direction. The Chinese remainder idempotents split the coset as the product of these projected cosets. The index set $I$ may be kept at every prime, including entries whose projections are zero.

There is a finest partition of $I$ across which $U_p$ splits as a direct product. To find it use the algebra
$$
   E=\{z\in R_p^I:z\,U_p\subseteq U_p\}
$$
with coordinatewise multiplication. This is a unital subalgebra found by linear congruences, testing the products with a generating list for $U_p$. Declare two indices equivalent if every $z\in E$ agrees on them modulo $p$. It suffices to test additive generators. For any $z$ and residue $c$, the indicator of the condition $z_i\equiv c\bmod p$ lies in $E$. Indeed take one minus $(z-c)$ raised to a multiple of $|R_p^\times|$ at least $e$. Products give the individual class indicators. Thus each class projection preserves $U_p$. Conversely any product partition gives class indicators in $E$, so cannot separate equivalent indices. This proves the claimed intrinsic partition.

One may group the parts into their $G$-orbits and use Sections 3 and 4 independently on each resulting invariant subproduct. Distinct subproducts may use unrelated anchors. A genuine comparison transports the partition and the group action. The union of indices belonging to such a subproduct can be specified by links to the labels of its $G$-orbits on $I$, so no new active arity is needed.

There is also a test using one anchor per individual part $J$ even when the parts are permuted. The following sufficient version uses a stronger projection requirement for the chosen anchor length $h\le b$. Require that, for each $C$, the orbits on **all** $(a,C,\chi)$ with $|a|=h$ and $(C,\chi)\in I$ are distinguished by $C$ and the projection labels of lengths through $r$ on $(a,\chi)$. For any orbit of parts, take all orbits $B^*$ on pairs $(J,a)$ with $J$ in this orbit of parts and $|a|=h$, using each length satisfying the projection requirement. Require at least one such $B^*$ for the orbit of parts for which
$$
                (\mathcal D_{p,J})^{G_{J,a}}\ne\varnothing
$$
for a representative pair. Here $\mathcal D_{p,J}$ is the projected coset on $J$, and $G_{J,a}$ fixes $J$ setwise and $a$ pointwise.

As before store all successful affine function spaces, now of $G$-equivariant assignments
$$
                        (J,a)\longmapsto v_{J,a}\in\mathcal D_{p,J}
                        \qquad ((J,a)\in B^*).
$$
To detail the label encoding, give every orbit on triples $(a,C,\chi)$ of an eligible length a label by the projection rule. These labels are transported correctly by the stronger projection requirement. Each triple determines $(J,a)$ by taking the unique part containing $(C,\chi)$. The orbit of that pair is thus well defined from the triple orbit. Encode every $B^*$ by linking to precisely the triple labels yielding it. The sets are disjoint and nonempty, so the $B^*$ labels introduce no additional choices. Use the linked triple labels as coordinates for the corresponding function space, distinguishing the prime and length. Genuine comparisons transport everything. In reverse, evaluation gives a matched point on every part separately, since each $B^*$ covers its orbit of parts and the part correspondence is already forced by transport of $U_p$. The direct product and Chinese remainder descriptions now give equality of the full cosets.


## 5. Polynomial bounds through all successful steps

Iterate with a fixed common rule for choosing $N$, and a fixed choice of tests from Sections 3 and 4, allowing a fixed priority list. For example take the least prime $p$ dividing the order of the center and the subgroup of central elements killed by $p$. When the current group is nontrivial nilpotent such a choice is always available. It can be obtained by [permutation group methods of Kantor and Luks](https://darkwing.uoregon.edu/~kantor/PAPERS/quotient.pdf) and ordinary abelian group operations. On the abelian center the subgroup killed by $p$ is obtained by acting on two copies by $(g,g^p)$ for each generator $g$ and taking the pointwise stabilizer of the second copy. We give further implementation details below.

The iteration can stop on a failed test, with the success of a stage checked deterministically. We require a successful sequence whenever using its final conclusion. The choices and tests are transported under genuine comparisons. Each successful step removes at least $N$, so the number of steps is bounded by $\log_2(n!)$ where $n$ is the initial active size. Size zero is immediate.

At each step the number of new labels is polynomial in $n$ with a fixed exponent. The orbit labels of Section 1 use at most $\sum_{s=1}^r n^s$ entries in total number of labels. A label for $C$ can be paired with at most $n^r$ tuples of active characters. Adding the anchors uses only another bounded power of $n$. This count applies anew on the unchanged active size, independently of the accumulated labels. No label is promoted to an active point. Every old relation involving active points is transferred to the new orbit labels with all its old label entries unchanged. The remaining records added at the step have bounded arity, at most $r$ in active points, and fixed label arity bounds depending on $r,b$. In particular the total sizes grow additively by polynomial amounts. Older affine cosets on labels need no changes.

For the arithmetic, $m$ is the least common multiple of the exponents of the $A_O$. Each $A_O$ has at most $n$ elements and can be listed by its regular action. Thus the prime-power divisors in the factorization of $m$ are individually at most $n$, although $m$ itself can be much larger. Each histogram has length at most $n^r$, since that is a bound on the order of its product of parts. Histogram values can be encoded by ordered count and position relations with polynomially many integer colors.

Solve linear congruences modulo $m$ by the Chinese remainder theorem. Over $R_p$ use a nonzero entry of smallest $p$-valuation as pivot, reduce its unit factor to one, and clear its row and column, since it divides every remaining entry. Repeating yields an explicit diagonal solution description and additive generators of homogeneous solutions. This suffices also for images and projections of affine solution sets by applying the maps to one representative and the generators. A character list is obtained by imposing its additive equations on the whole small part and listing the solution subgroup from its generators. Its cardinality equals the size of that part. Thus all uses of duality, the congruence tests, finding the translation correction, and the spaces on labels have polynomial cost in the initial input size. The group actions on the dual points come directly from conjugation by the group generators. Shorten generator lists after each step by discarding generators already in the subgroup generated by earlier retained elements.

If the iteration reaches the identity, the result is rigid. When all $m=p$ for a single fixed prime, combine the affine spaces into one linear space over $\mathbb F_p$. For each coset $v+W$ use one additional coordinate, linked to its record, and the homogeneous lift
$$
                    \{(a,av+w):a\in\mathbb F_p,\ w\in W\}.
$$
Take their direct sum on disjoint copies of the coordinate labels with links specifying the copies. The slices at $a=1$ recover the original data. Convert the ordinary relations to a graph by unique tuple incidences, extending the space by zero on unused coordinates. The automorphism group remains trivial. The [scalar tensor construction](ScalarTensors.md) now applies.

## 6. Iterated regular wreath products

Fix a prime $p$. Take any finite list of nontrivial finite $p$-groups acting regularly, and form an iterated wreath product in the **imprimitive** action, allowing any length. The result below also allows any number of disjoint copies of that action with the group acting diagonally. Suppose this is the full permutation action on the active points. No coordinates of a wreath product need to be supplied. The tests and iteration with $N$ the elements of the center killed by $p$ succeed all the way to the identity, using product omissions, one-point anchors on separate summands, and any fixed $r\ge3$ as above.

To see the action explicitly, write the bottom regular group as $B$ and the remaining group as $Q$ acting transitively on a set $\Delta$. For a single level take $\Delta$ a singleton and $Q=1$. The group is
$$
                           B^\Delta\rtimes Q.
$$
In each copy the points are $(i,x)$ with $i\in\Delta$ and $x\in B$. The base group acts on each block by independent left translations, and $Q$ permutes the blocks. The translations are shared between copies at the same index $i$.

The center is the diagonal copy of $Z(B)$. Indeed a central element cannot permute the factors of the base, hence has trivial top action. It centralizes each base factor and is constant across the indices by transitivity. Thus $N$ acts by simultaneous translations from
$$
                          A=\{z\in Z(B):z^p=1\}.
$$
It is nontrivial. The $N$-orbits are indexed by copy, block and coset in $B/A$. Each dual part has the same character set, on which the group acts trivially as character names since $N$ is central. The new active action is therefore a union of diagonal copies of the same wreath action with bottom group $B/A$. In particular $L=A^\Delta$. When $B=A$, this merely leaves copies of the top action, which can be treated in the same way if it is nontrivial.

Two facts verify the anchor conditions.

First, on any such iterated action, including repeated copies, the orbit of every nonempty ordered tuple is determined by its single and pair projections. In a regular action a single image fixes the group element, and pair compatibility with that image suffices. Induct up the wreath product. Copies are matched by singleton projections. The tuple of block indices can be matched by the induction hypothesis on $Q$, since projection to block indices respects pair orbits. Inside each block the pair projections prescribe exactly the same relative group differences $x^{-1}y$, also between copies sharing that block. Hence a single left translation aligns all positions in that block. The translations can be chosen independently. This proves the assertion, in particular for the new group $G$.

Second, a retained restriction for a histogram uses parts from just one block index $i$. In fact any nonempty restriction involving two or more block indices factors along those indices. Take one tuple in it. For a set of slots with one block index $i$, any other tuple in the corresponding restricted projection of $C$ is attained on those slots by some group element fixing $i$. Its action on the slots is just a left translation in that block, shared across their copies. Use that same translation in the base group acting only there. Combining the translations across blocks realizes the entire product of the restricted projections. The omission rule in Section 2 therefore applies.

It follows that the direction in (1) splits as a direct product over these block indices. The reason is that every row uses variables from only its block, and the variables for different blocks are independent. Hence each part $J$ of the intrinsic finest partition of Section 4 is contained in the indices belonging to just one block. Choose an anchor point in that block of the new action. Its stabilizer fixes the active points of that block in all copies since the bottom action is regular, or trivial once $B=A$. Thus it fixes every coordinate of the part $J$, including its old orbit labels, so it fixes every member of the projected coset there. The length-one anchor test passes on that part and all its translates. The required stronger projection test follows from the first fact.

Induction proves success through all steps. These can be actual full groups of binary relational structures. In a single iterated action the pair-orbit partition is sufficient. At the top, preservation of pairs in the same bottom block yields a permutation on the blocks, and their pair labels force this permutation to belong to $Q$ by induction. Within each bottom block the relative group differences force a left translation. Thus taking all individual pair orbits as named relations gives the full group claimed. Multiple copies may be identified by matchings and distinguished by colors.

### Bounded point stabilizers at each wreath level

One can replace the regular constituents by arbitrary faithful transitive $p$-group actions in which the order of a point stabilizer is at most $p^c$, for fixed $c$. Take $b=c+1$ and $r\ge\max(3,c+2)$ or larger to accommodate the initial relations. There is no bound on point stabilizer sizes in the entire wreath action.

Here are the details. For a constituent $B$ on a set $\Gamma$, its center acts semiregularly. A central element fixing one point fixes all by transitivity. The action after dividing the points by $A$ above is transitive with stabilizer still of order at most $p^c$. Indeed the inverse image of the stabilizer of $Ax$ is $A B_x$ and the kernel of that action contains $A$. This permits induction through any number of successive such divisions. As before the center of the whole wreath product is the diagonal copy of the center of the bottom constituent, and each dual part has unchanged character names. Hence each step just replaces the bottom action by this quotient action in repeated copies, omitting a trivial bottom action.

A constituent has a base of size at most $c+1$. After one pin every further strict decrease of stabilizer costs a factor at least $p$. Also any tuple orbit in it is determined by its projections of lengths through $c+2$. In the given tuple choose one position and continue adding positions that strictly decrease the stabilizer until the pointwise stabilizer of the selected entries fixes the whole tuple. This takes at most $c+1$ entries. A map matching these selected entries automatically matches every additional position if that position together with the selection can be matched.

In a wreath product this projection bound passes unchanged from the constituents. First match the tuple of blocks by the top bound. For each block separately the same bound applied to just its slots gives the requisite internal matching by the bottom group. This works because the base factors are independent. It works on repeated copies as well with the same shared translations replaced by shared bottom group elements. In addition the product-omission argument only needed that a group element stabilizing a block acts in it by a member of the bottom group. Thus it still applies. To treat one intrinsic part in a block, use a base of the new bottom action in that block as the anchor, within a single copy. If the bottom action has become trivial, take one point there to fix the block. This verifies all the requirements for the separate anchors.

The same conclusions allow disjoint products of independent actions of the indicated kind. The center is then the product of the separate centers. A tuple restriction using several independent domains factors across those domains and is omitted. Its surviving projections are treated as above, while the projection test across domains follows by independence. Already fixed points need no nontrivial anchor.

### Why both the anchor and the separate-part provisions matter

On a regular cyclic group of order $p^k$ for $k\ge2$, take $N$ of order $p$. The group $L$ equals $N$ and there is no complement. Thus (3) fails. A single anchor in the new action gives trivial stabilizer and succeeds by the pair-projection property.

For many independent copies of this example with independent groups, any bounded tuple misses an entire component once the number of components is large. Its stabilizer then contains the full corresponding quotient factor. A representative of (2) fixed by that stabilizer would give restricted pure lifts on the missed component as in Section 3, splitting that cyclic extension. Thus one bounded tuple need not suffice. The separate anchors give the required reduction.

## 7. Pointwise stabilizers and unambiguous comparison

The tests just proved sufficient also succeed on the action of **every pointwise stabilizer** of the indicated products of wreath actions.

First allow a terminal top group of order at most $p^c$ in a tower, in an arbitrary faithful action, possibly intransitive. All lower levels still have transitive constituents with the stated bound. For the very top group alone, successive induced actions still have group order at most $p^c$. Hence each has a base of length at most $c$ and projections through length $c+1$ suffice by the strict decrease argument starting at the whole group. One may use that base as an anchor on this whole domain.

With a transitive bottom constituent below such a top, central base elements are now constant on each orbit of block indices, with possibly different values on different orbits. Thus $N$ has the same image $A$ in every block, and the character names on the dual parts stay fixed. The action after one step again replaces the bottom constituent by the same quotient action in all blocks. The proof for the ordinary levels goes through including the independent factors in disjoint domains.

Now take any pins in the original action, taking the union across repeated copies. For a single transitive constituent nonempty pins leave a group of order at most $p^c$. For a wreath action let $S$ be the set of bottom block indices with at least one pin. On each pinned block there is an independent stabilizer of order at most $p^c$. On the remaining blocks the base actions are unrestricted and the top acts by the pointwise stabilizer of $S$ restricted to the remaining indices. Induct on the number of levels. The restricted top splits into independent towers of the indicated kinds, each of which can be extended by the unrestricted bottom action. The induction also permits deleting any of the pinned points from the domain, since they are fixed and at each stage such deletions affect only the small factors on pinned blocks. This proves the assertion.

Suppose now that nonisomorphism of the scalar-only tensor outputs over this fixed prime field has a promise-$\mathsf{UP}$ test. Then positive graph comparison belongs to $\mathsf{UP}$ with the following total source condition. Require its full group to be a $p$-group and the tests above to reach the identity on that input and on both sides of every tied [maximum-orbit comparison](MaximumOrbits.md). This includes the actions just proved sufficient.

Indeed guess the canonical stabilizer table of a proposed source group, check the conditions by the bounded procedures, and require the negative verifications for all the marked comparisons after reduction. Incorrect group data can be cut off on failure or overruns. With the true group every comparison is a promised negative. For a proper candidate the maximum-orbit argument gives a decisive isomorphic comparison with both supplied stabilizers full. Its reduction forces rejection. Stage incompatibilities certifying nonisomorphism can be handled directly. With the full group uniquely certified, require the least original isomorphism in its coset. This argument retains the negative-verifier hypothesis. It does not establish it or give general success of the anchor tests.
