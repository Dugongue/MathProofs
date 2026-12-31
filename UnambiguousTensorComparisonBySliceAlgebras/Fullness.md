# Recovering primitive affine actions with unknown scalar fields

## 1. The domain

Let $\Omega_i$ be named sets of points. The objects can be colored graphs or explicit bounded-arity relational structures. They can also be dense finite-field tensor systems in either of these settings.

* In the geometric setting of [Compression, Sections 1–5](../TensorComparisonBeyondBoundedIncidence/Compression.md) take the corrected Frobenius and weight lines. Smooth stabilizer schemes and one-dimensional weight spaces for a maximal torus within each space suffice.
* Use intrinsic geometric line sets preserved by all actual comparisons, with ordinary Frobenius. Require recovery of their normalized vectors and dual frames with one polynomial-time transcript on each promised input, in the compatible finite-field models of [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md). This includes the finite rational symmetry promise of [Finding a line decomposition, Section 2](../FrobeniusActionsAndTensorComparison/Counting.md) without its elementary divisor hypothesis.

Write $G$ for the unknown full permutation group. In a tensor problem the points are the lines, one named set per space, and $G$ consists of permutations admitting scalar lifts. One may work with ordinary comparison first, imposing simultaneous determinant prescriptions at the end. Alternatively use the homogeneous determinant conditions when defining $G$ and the corresponding prescribed conditions throughout comparison. The promises are on the groups for the chosen convention. We allow repeated and dual slots, unrestricted support incidence and arbitrary explicitly presented finite fields. Denote the explicit input length by $N$.

For a nonsingleton set of size $n$, an **affine action** in this note consists of the full translation group of some vector space $V$ of size $n=p^D$, extended by a group $L\le\mathrm{GL}_D(p)$ irreducible over $\mathbb F_p$. The prime $p$ here need have no relation to the tensor characteristic. No identification of the points with vectors is given. Such an action is primitive. Indeed a block containing zero is a subgroup under translations and hence an $L$-invariant linear subspace.

Fix $r$ and for each action consider all fields

$$
 \mathbb F_p I\subseteq E\subseteq\operatorname{End}_{\mathbb F_p}(V),
 \qquad L\ \text{normalizes } E,\qquad \dim_E V\le r .           \tag{1}
$$

Thus $L$ need only act **semilinearly** over one of the fields. Use setwise normalization by conjugation, allowing arbitrary field automorphisms.

**Theorem 1.** Suppose the projections of $G$ to the nonsingleton named sets are affine actions each admitting a field (1). For a fixed number of named sets there is no further assumption. For unboundedly many named sets require that the product of the numbers of fields (1) on the sets is at most $N^c$ for fixed $c$. In particular uniquely determined fields work on arbitrarily many sets. Under the promise on both inputs, the exact comparison count including zero is in promise $\mathsf{FUP}$. Both ordinary and special-linear tensor decisions therefore lie in promise $\mathsf{UP}\cap\mathsf{coUP}$. The full permutation group and, for tensors, the corresponding rational stabilizer order are also recovered on a single promised input.

[Section 7](#7-eliminating-simultaneous-field-choices) removes the product bound for unknown groups when the linear complements are nilpotent. The group need not act independently on the sets. There is no bound on $D$, on the number of generators of the translation groups or on the nonabelian composition factors of the complements.

**Theorem 2.** In Theorem 1 one specified named set may instead have an affine action with

$$
                  O^+(2m,E)\ \le L\ \le\Gamma GO^+(2m,E),
                 \qquad m\ge3,\qquad p\text{ odd},               \tag{2}
$$

for an unknown field $E$ and an unknown split nondegenerate quadratic form on $V=E^{2m}$. The right side consists of the semilinear similarities of the form. Neither $m$ nor $[E : \mathbb F_p]$ is bounded. The product condition applies only on the other sets. The group on the exceptional set may have superpolynomial order in its degree.

These two theorems concern **unknown** groups. There is no oracle for their projections or for GI. The application includes one three-tensor whenever its recovered line actions have the stated properties. The proof builds on the affine case of [Two-homogeneous groups, Section 3](../UnambiguousIsomorphism/TwoHomogeneous.md) and the issue of coupled projections in [Linked actions](../UnambiguousIsomorphism/LinkedColors.md). Here irreducibility replaces transitivity on directions, and a module construction lists the possible fields without a large cyclic subgroup. For related work with the group already given, see [Skresanov on two-closures of rank three groups](https://doi.org/10.1016/j.jalgebra.2023.04.034).

## 2. Restricting a comparison to groups of small local order

We use ordinary [permutation group algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) for orbit and stabilizer operations, membership, orders, projection kernels and short generators. For instance the kernel of a known action on a polynomial-size set is found by retaining a faithful copy of the original domain and stabilizing the new set pointwise.

**Lemma 3.** Given a permutation coset of candidate matches, suppose the underlying group induces on each $\Omega_i$ a group of order at most $|\Omega_i|^b$ for a fixed $b$. Then one can impose all the actual comparison conditions and obtain the exact coset of successful permutations, or determine emptiness, in polynomial time given the field factorizations used in Compression. Those factorizations admit a unique verifiable transcript. The assertion includes cosets specifying one fixed permutation on any extra named set of arbitrary degree.

**Proof.** First impose the unweighted support, arrows and other ordinary labels. On an orbit of tuples of the relevant type, the group image has order bounded by the product of the local bounds over the distinct sets used. This is polynomial for bounded arity. For an arbitrary dense tensor the product is at most the $b$-th power of the total number of entries of that tensor. The same assertion holds for a single Frobenius arrow, which uses one named space. For each orbit enumerate the image, retaining lifts by traversal under generators. After pulling back the target by the current coset representative, test label matching on that orbit in the image. The successful elements form a coset or the empty set. Lift one successful representative and the homogeneous subgroup generators, adjoining the kernel. Continue with the retained coset. All later restrictions preserve the order bounds.

For tensors use the multiplicative reduction of [Compression, Sections 3–5](../TensorComparisonBeyondBoundedIncidence/Compression.md). After ordinary colors, each remaining constraint at a small prime has the form

$$
                   y-gx\in K\subseteq R^\Lambda ,
$$

where $R$ is a residue ring of prime power order, $\Lambda$ is the set of coefficient and arrow rows, and $K$ is an invariant subgroup given by generators. The compressions are made on the original comparison so the conditions are correct also on restriction. Each orbit of the current group on $\Lambda$ still has polynomial **image order**. We explain why the quotient by $K$ does not require any bound on composition factors.

Write $M=R^\Lambda/K$. Order the row orbits arbitrarily. Filter $M$ by the images of the spans of the first $j$ orbits, starting at zero. Each successive quotient is a quotient module of the permutation module of just one orbit. Its action factors through that orbit's polynomial-order group. Process the filtration **from the top down**, maintaining a coset solving the comparison modulo the current term. Pull back the target by its representative. With $J$ the new source group, the displacement and desired displacement on the next layer are

$$
                         d(g)=gx-x,\qquad v=y-x.
$$

Both are defined on the layer by the preceding restrictions, and $d(gg')=d(g)+g d(g')$. Let $B$ be the kernel in $J$ of the action on the corresponding row orbit. It acts trivially on this layer, so $d|_B$ is an additive homomorphism. For every image element take one lift $a$. For $u\in B$ we have $d(ua)=d(u)+d(a)$. Thus the search in that fiber is exactly the linear congruence $d(u)=v-d(a)$. Test it on images of generators and obtain a solution by a product of generator powers when possible.

For the homogeneous group do the same with $v=0$. Take one solution for each successful image element and adjoin the kernel of the homomorphism on $B$. To compute that kernel take the normal closure in $B$ of generator commutators and products with exponent vectors from a lattice basis of all relations on their images. These suffice by abelianizing the free group on the generators. Normal closure by adjoining missing generator conjugates and reducing generators by membership is polynomial, since each strict enlargement at least doubles the order. All module and congruence calculations use [integer normal forms](https://doi.org/10.1137/0208040). This supplies the exact next coset, or detects emptiness. Repeat over all layers and primes.

Finally impose any requested determinant conditions by the abelian calculation of Compression, Section 5. Its homomorphism is computed on feasible permutations after the coefficient and arrow constraints, so restricting their coset does not affect that calculation. This proves the lemma. $\square$

In particular, testing actual membership of a single proposed permutation is allowed. For counts use the full successful permutation coset on the original comparison. Its order multiplier for scalar lifts is the prime-to-characteristic part of the product of Smith entries of the unsaturated equations with arrows and any determinant rows. In the geometric case also use the connected-group conversion of Compression, Section 5. We do not apply this latter conversion to arbitrary restricted cosets.

## 3. Listing all normalized fields of an irreducible group

**Lemma 4.** Let $V$ have size $n=p^D$ and let $L\le\mathrm{GL}_D(p)$ act irreducibly. Given matrix generators, all subfields of $\operatorname{End}_{\mathbb F_p}(V)$ containing the scalar prime field and normalized by $L$ can be listed deterministically in time polynomial in $n$ and the generator input length. This holds without a bound on the relative dimension or the order of $L$.

**Proof.** Fix $d\mid D$ and use a model $E=\mathbb F_{p^d}$. It has size at most $n$. One may find an irreducible polynomial by enumeration and trial division for these degrees. For every embedding being sought the conjugation action determines a homomorphism

$$
                     \alpha:L\longrightarrow\operatorname{Gal}(E/\mathbb F_p).
$$

There are polynomially many such homomorphisms and we can list them. Indeed the product of orders of the abelian composition factors of $L$ is polynomial in $n$ by [Guralnick, Maróti and Pyber, Theorem 6.5](https://www.renyi.hu/~maroti/pyber19.pdf#page=14), applied to this faithful irreducible module. In particular $|L/L'|$ is polynomial. Here this general bound uses classification. For the small groups in Theorem 1 the order bound is already elementary. Compute $L'$ by normal closure of generator commutators on the $n$ vectors and enumerate $L/L'$ by coset traversal. On this explicit abelian group list homomorphisms to the cyclic group of order $d$ by adjoining generators one at a time. At each step try the $d$ possible images and check the table. The number of partial homomorphisms from a subgroup is at most the order of that subgroup by cyclic decomposition.

Fix $\alpha$ and on $U=E\otimes_{\mathbb F_p}V$ take as operators the scalar multiplications on the first factor and the matrices

$$
                  a\otimes v\longmapsto\alpha(g)(a)\otimes gv
                          \quad(g\in L).
$$

It suffices to take a generator of the field algebra and generators of the group. The dimension over the prime field is $dD$. Compute a composition series for these simultaneous operators by finding proper invariant subspaces and iterating on subspaces and quotients. This is deterministic polynomial time in the dimension, generator length and $p$ by [Rónyai, Section 5](https://doi.org/10.1016/S0747-7171%2808%2980017-X), as stated for matrix groups in [Miyazaki, Theorem 4.8.1](https://www.cs.trincoll.edu/~miyazaki/eugene.pdf#page=93). The field generator can be taken nonzero so all operators are invertible. Here $p\le n$.

For a desired embedding $\iota:E\to\operatorname{End}(V)$ inducing $\alpha$, the map

$$
                       a\otimes v\longmapsto\iota(a)v
$$

is a surjection onto $V$ as a module for the indicated operators, where the scalar operators on the target act through $\iota$. This target is simple because $L$ already acts irreducibly. Hence some composition factor $W$ is isomorphic to it, with **all** the indicated operators. For instance under the surjection the first term of the series with nonzero image surjects, and the previous term maps to zero. The induced map from the corresponding simple quotient is an isomorphism.

On each factor of dimension $D$ list all isomorphisms from the given $L$-module $V$ to the action of the group operators on $W$. Intertwining is linear, and a map is determined by its value at one fixed nonzero vector since that vector generates the irreducible module. Thus at most $n$ maps need to be tested. Transport the field operators back along each invertible map and verify the resulting field and normalization directly. The preceding argument proves that the list is exhaustive. Remove duplicate fields by row reduction of their algebra spans. Repeat over the possible degrees. $\square$

## 4. Fullness and comparison with bounded relative dimensions

**Translation rigidity.** In an affine action $V\rtimes L$ the translation group is the unique minimal normal subgroup. It is minimal by irreducibility. A different minimal normal subgroup would centralize it, whereas the centralizer of the regular translations consists precisely of translations, by evaluating a commuting map at the origin.

Moreover, if $J\le G$ are **both** affine actions on the same set, their translations coincide. Identify $G$ with the action on $V$. Its degree determines $p$. The linear image of $J$ is irreducible, since a proper nonzero invariant subspace would yield a nontrivial $J$-invariant partition into cosets. The translations of $J$ project to a normal $p$-subgroup of this linear image. Such a subgroup has a nonzero common fixed vector by counting its orbits on $V$ modulo $p$. Its fixed space is invariant under the whole linear image, so it acts trivially. Thus the translations of $J$ lie in those of $G$ and have the same order. This proof needs no assumption on orbits of pairs.

**Certification.** Guess a subgroup $H$ of the unknown $G$ by its canonical stabilizer chain. In fixed point order this records at each step the lexicographically least permutation realizing each possible image of the next point while fixing the preceding points. Use explicit empty markers where impossible. These representatives generate by stripping successive images. Recompute the chain from the generated group, greedily choosing least feasible images by orbit and stabilizer operations, and require equality to the guess. Test membership in $G$ on every generator by Lemma 3. We now know $H\le G$.

For each nonsingleton projection $H_i$ also guess the canonical chain of a regular normal elementary abelian subgroup $T_i$ and check the stated properties and inclusion. Identify the points with $T_i$ using a fixed origin and take a greedy basis over $\mathbb F_p$ in fixed permutation order. Normalization of $T_i$ implies that all actions are affine in these coordinates by conjugation on translations. Verify irreducibility of the origin stabilizer by testing that every nonzero vector generates the entire linear module. This is polynomial by listing the $n$ vectors. These checks establish the affine property and uniqueness of $T_i$ for a given accepted $H_i$.

Compute the fields in (1) by Lemma 4 for each $H_i$. Require nonempty lists and the product bound on the candidate in the unbounded-set version. For a fixed number of sets this product is polynomial by the lemma. For every simultaneous choice of fields form the product $P$ of the **full affine semilinear groups** in those fields. They have polynomial local order since on $n$ points, with $d=[E : \mathbb F_p]$ and $t=\dim_E V\le r$,

$$
                 n\,d\,|\mathrm{GL}_t(E)|\le n^{r+2}.
$$

The permutations can be constructed by listing matrices in the chosen field bases, field automorphisms and translations. Compute $P\cap G$ by Lemma 3 and require that its generators lie in $H$. It is essential here to intersect with the actual constraints on all the sets at once.

On the promise, translation rigidity applies to $H_i\le G_i$. With the same origin the true complement contains the candidate complement. Every true field of (1) for $G_i$ must thus occur on the candidate list. Some product $P$ in the test contains all of $G$, so passing implies $H=G$. Conversely $G$ passes. The full group, projections and translations have unique chain descriptions and all field choices were tried deterministically. Consequently exactly one transcript succeeds, including any sorted field factorizations in the tensor operations.

**Comparison.** Recover both full groups. A match must conjugate the projections, so it carries the translation groups onto one another. In the chosen coordinates it is affine over the prime field and its linear part transports the lists of normalized fields. On each source set choose just one field from its list. Try every equal-degree target field from the target list, simultaneously across the sets. With one field isomorphism and choices of bases, all affine semilinear identifications for these fields form a coset of the same small local group as above. Indeed composing by field automorphisms covers all possible isomorphisms. Field models and maps here are found by enumeration in fields of size at most $n$. Use Lemma 3 on each product coset and stop at the first success. Every true match was covered. When one exists, the number of comparison permutations is $|G|$, regardless of the number of trials giving a match. The multiplier of Section 2 gives the rational count for tensors.

If working with the ordinary group for a later determinant restriction, first obtain one ordinary comparison and use the **whole recovered ordinary source group** to form the comparison coset. Apply the determinant calculation to this entire coset. Merely imposing the determinants on one successful trial could lose solutions. A test with the prescribed conditions instead works directly when the groups used throughout are the corresponding homogeneous ones. This proves Theorem 1. $\square$

As one simple sufficient condition for the unique-field version with a prescribed relative dimension $t$, suppose $L'$ acts irreducibly on $V$. The commutant of $L'$ is a finite division ring by irreducibility and hence a finite field. Every field normalized by $L$ lies in this commutant because field automorphisms commute. There is at most one subfield of each order. Thus when the permissible relative dimension in (1) is a **specified** $t$ per set the simultaneous product bound is automatic. This variant uses a common format rule, checked on candidates and promised on the true groups. The proof above is identical on restricting the lists to those dimensions, since inclusion of the two complements still preserves each true field. For example $r=1$ needs no such rule beyond (1).

## 5. One projection of unbounded orthogonal rank

We prove Theorem 2. First we give explicit algorithms for the large projection, avoiding a search over bases of its whole vector space. Use the notation of (2). A split quadratic form has coordinates

$$
                         Q(x,y)=x^{\mathsf T}y,\qquad x,y\in E^m .
$$

Write $B$ for its polar bilinear form, $B(v,w)=Q(v+w)-Q(v)-Q(w)$. It determines $Q$ since $p$ is odd.

**Irreducibility of the derived action.** The second derived subgroup of $O(Q)$ contains all

$$
           \operatorname{diag}(I+a e_{ij},I-a e_{ji})
                    \qquad (i\ne j,\ a\in E),
$$

where $e_{ij}$ are matrix units. Indeed $A\mapsto\operatorname{diag}(A,A^{-\mathsf T})$ embeds $\mathrm{GL}_m(E)$ into $O(Q)$ and each elementary shear is a commutator using a third distinct index. The same identity applied again expresses every shear as a commutator of shears already in the derived group. Subtract the identity from the displayed matrices. Taking products for indices $(i,k)$ and $(k,j)$, all distinct, gives $\operatorname{diag}(a e_{ij},0)$ in the prime-field algebra generated by the second derived group. Reversing the order gives the analogous matrix in the second block with transposed positions. Further products give the diagonal units as well. Hence any invariant prime-field subspace for this second derived group can only be zero, the whole space, or one of the two coordinate halves. Interchanging just the first hyperbolic pair is an isometry and normalizes the second derived group. It sends either half to a subspace outside the list, so neither half can be invariant. Thus $L''$ is irreducible over the prime field for all groups in (2).

**Listing the data.** For a candidate complement $L_0$ require irreducibility of $L_0''$ over the prime field. List its possible fields using the commutant of $L_0''$ as just described. This commutant has at most $n$ elements by evaluation at one nonzero vector. Compute it by linear equations, list the fields generated by individual elements, and check normalization by $L_0$. Keep only dimensions $2m$ with $m\ge3$. In each such field list the $E$-bilinear forms invariant under $L_0''$. This is a space given by linear equations, since $L_0''$ acts $E$-linearly. There are at most $n$ solutions. Indeed a form defines an intertwiner from $V$ to the $E$-dual with contragredient action, determined by its value on one nonzero vector by prime-field irreducibility. That dual has $n$ elements.

Retain symmetric nondegenerate split forms. To test the last property, repeatedly find a nonzero isotropic vector $v$ by enumeration, choose $w$ paired to $1$ with it, replace $w$ by $w-Q(w)v$ and pass to the orthogonal complement of the pair. This succeeds exactly for a split space. For clarity, a split space of dimension $2m$ contains a totally isotropic space $U$ of dimension $m$. If $v\in U$, projection of $U$ to the complement along the pair has dimension $m-1$ and is totally isotropic. Otherwise $U\cap v^\perp$ has dimension $m-1$ since $U=U^\perp$. It projects injectively to such a space, since $v\notin U$. In both cases projection of vectors in $v^\perp$ only subtracts multiples of $v$. This proves the induction and gives coordinates for every retained form.

Keep the field and form whenever $L_0$ acts by semilinear similarities, a generator check. A field and form for an actual overgroup $L$ of type (2) are always retained.

Indeed the field part and multiplier together have values in the metabelian group $E^\times\rtimes\operatorname{Gal}(E/\mathbb F_p)$. Thus $L_0''\le L''$ acts by linear isometries. This is why we use the second derived subgroup here.

**Generators and cosets.** For a retained form use all reflections

$$
                   r_v(x)=x-B(x,v)v/Q(v),\qquad Q(v)\ne0 .
$$

They generate $O(Q)$. Given an isometry $g$ and a vector $x$ of nonzero norm, at least one of $gx-x$ and $gx+x$ has nonzero norm, since the sum of their norms is $4Q(x)$. Reflection in the first, if available, takes $gx$ to $x$. Reflection in the second takes it to $-x$, corrected by $r_x$. Then continue on $x^\perp$, with the zero-dimensional case immediate. Nonzero norm vectors exist in every positive-dimensional nondegenerate space by polarization. This proves the needed generation directly.

The kernel of the field-part and multiplier map on the full semisimilarity group is $O(Q)$. All pairs of field automorphism and nonzero multiplier are attained by coordinatewise Frobenius followed by scaling the first half of the hyperbolic basis. This gives at most $[E : \mathbb F_p](|E|-1)$ representatives. In particular if $L$ contains $O(Q)$, all representatives of quotient elements occurring in $L$ lie in $L$ as well.

**Fullness.** Use the same guessed group, translations and checks as in Section 4, except that at the specified projection we use the preceding list of fields and forms instead of (1). Verify $p$ odd and irreducibility of the second derived subgroup of the candidate complement. Require that at least one retained form have all reflections in that complement. Keep **all** the listed fields and forms with the upper containment, even those where the candidate fails the lower containment.

For the specified set make a polynomial list of permutations containing the identity, translations, all the reflections and all the displayed semisimilarity representatives over all retained choices. At least one sublist consists of elements of the true projected group and generates it. This uses translation rigidity and the true field and form, whose presence was proved above.

For every entry of this list, freeze just that permutation on the specified set. For each simultaneous field choice on the other sets as in Section 4, use Lemma 3 to compute the coset of actual automorphisms with that entry and with all the other projections in their chosen semilinear groups. Require the entire result to lie in the candidate group. To test a nonempty coset it suffices to check its representative and homogeneous generators.

For the true fields on the other sets, the identity trial at the specified set recovers the full kernel of the true projection. Each successful generator trial recovers a lift. A subgroup containing this kernel and lifts of generators equals the full group. Thus the checks force equality and the true group passes them. This proves unique recovery even with arbitrary coupling between the large projection and the others.

**Comparison.** Recover the groups of both inputs. At the specified source set fix one field and form with both containments in (2), now guaranteed to exist by the preceding checks. On the corresponding target set try all such choices with matching field order. A comparison must take the translations to the translations. By a target automorphism arrange that it maps the chosen origin to the chosen target origin. Its linear part over the prime field transports the chosen source field to some listed target field, and transports the source form, with values transported by the induced field isomorphism, to a listed form. Both containments hold because it conjugates the projected groups.

For each such target field and form, try all field isomorphisms. For each take just the map sending hyperbolic basis to hyperbolic basis with that scalar isomorphism. Any other origin-preserving map carrying the field and form as specified differs by a target linear isometry. This lies in the projected target group, so a target automorphism corrects the specified projection to exactly the chosen map. Such correction may change the maps on all other sets, which is why we perform the field trials there **after** this normalization.

Freeze this chosen map and apply the simultaneous small-field-list comparison of Section 4 to the other sets. Every remaining true comparison on those sets is covered, since each still conjugates its projected groups. Thus success in some trial is equivalent to actual comparison. Use the full group to restore the count and any determinant restrictions as before. This proves Theorem 2. $\square$

## 6. Examples and transfer to single three-tensors

Here are two elementary realizations, with identifiable families of projections even though the inputs to our algorithms need not be presented in these coordinates.

* On the additive group of $E=\mathbb F_{5^d}$ use the relations $z-x=a(y-x)$ for all $a\in E$, separately named. Also record whether $y-x$ is a nonzero square. The first relations force exactly the maps $x\mapsto bx+c$ with $b\ne0$, by taking $x=0,y=1$. The last label retains precisely the square multipliers. This action is not two-homogeneous, since $-1$ is a square and there are two difference types. It is irreducible on translations because the squares generate the whole field as a prime-field algebra, by the size of proper subfields. For all sufficiently large $d$, the field in (1) with $r=1$ is unique. Indeed the $d$-th powers of those multipliers have order at least $(5^d-1)/(2d)>\sqrt{5^d}-1$. They centralize any field in (1), yet generate $E$ as an algebra. The commutant of $E$ on itself is $E$, by evaluation at $1$. This gives arbitrarily many such projections with the required list bound.
* On $E^{2m}$ in odd characteristic label each ordered pair $(x,y)$ by $Q(y-x)$ for the split form. The full group is the translations extended by $O(Q)$. Indeed a map fixing zero preserves $Q$ and hence $B$ on pairs. Nondegeneracy and surjectivity then force additivity and $E$-linearity by pairing the desired identities with all image vectors. There are distinct isotropic and anisotropic difference types. The linear group contains $\mathrm{GL}_m(E)$ by the embedding of Section 5, so for fixed $E$ its order grows faster than any fixed power of the degree as $m$ grows. Its translation subgroup has no nontrivial proper invariant subspace over the prime field.

Both structural algorithms yield single concise three-tensor results over every explicitly presented finite field by [Hidden three-tensors, Theorem 1](../TensorComparisonWithLargeSmithFactors/Hidden.md). Apply the unique decoding there, then the appropriate theorem above to the decoded named sets. On the promise about those decoded groups the two-sided result holds in arbitrary input bases. The GL and SL counts are the structural count times the respective explicit factors of Section 3 of that construction. The fields of the permutation actions and the coefficient field of the hidden tensor can be chosen independently. Recognition of the hidden presentation alone does not verify the promises on the decoded groups.

## 7. Eliminating simultaneous field choices

The product bound in Theorem 1 can be removed entirely when only the **full projections** are supplied, even if their coupling is unknown. There is also a case with no supplied groups.

**Theorem 5.** For arbitrarily many sets in Theorem 1, omit the product bound in either of the following situations.

1. The full projections are supplied by generators, without the group relating them.
2. No groups are supplied and the linear complements of the projected affine actions are nilpotent, without a bound on their classes.

In both cases the count conclusion of Theorem 1 holds. If additional named sets still satisfy the product bound, their projections and those in the two cases above may occur together, with arbitrary coupling. One additional projection of type (2) is permitted in all these versions.

**Proof.** With a given pair of full projections on corresponding sets we can list **all local conjugators** in polynomial time in the degree. Choose one field in (1) on the source. Try each possible target field of that degree and list all the affine semilinear identifications. Retain exactly the maps conjugating the given groups by testing generators and orders. The lists are exhaustive by translation rigidity. A nonempty list is a coset with polynomial order, since fixing one representative identifies its elements with those of the normalizer. The polynomial bounds refer to the **local degree** with exponent depending only on $r$, by Lemma 4 and the size estimate of Section 4. Consequently take the product of these cosets and impose the actual conditions by Lemma 3, without enumerating simultaneous field choices. For a supplied projection one can impose its own group instead of its normalizer when recovering the full coupled group. This also works with the one exceptional projection in the stated case by freezing trial maps on that set as in Section 5. To find translations when given an affine group, one may use the same unique regular normal elementary abelian subgroup certificate as in Section 4.

For the second case guess $H$ as in Section 4. For each projected candidate $H_i$ check nilpotence of its complement in addition to the affine and field existence tests, without imposing any product bound. For example compute successive lower central subgroups by normal closures of generator commutators until triviality or repetition. Each strict decrease at least halves the order. Use the local conjugator procedure on each $H_i$ against itself to list $N_{\operatorname{Sym}(\Omega_i)}(H_i)$. By Lemma 3 test

$$
              G\cap \prod_i N_{\operatorname{Sym}(\Omega_i)}(H_i)
                           \ \le\ H .                           \tag{3}
$$

First suppose all modes are of this second kind. On the promise, each $H_i$ contains the true translations by translation rigidity. Thus it is subnormal in $G_i$, since the quotient by translations is nilpotent. Indeed every proper subgroup of a finite nilpotent group is strictly contained in its normalizer, by taking the first upper central term not contained in the subgroup. Iterating gives a subnormal chain. Products of such chains, padded by repetitions, and intersection with $G$ show that

$$
                            U=G\cap\prod_i H_i
$$

is subnormal in $G$. If $U>H$ then (3) fails. If $U=H<G$ the subnormal chain gives $N_G(H)>H$ using the first strict step, and each element normalizing $H$ normalizes all its projections. Again (3) fails. Thus (3) forces equality, and the true group always passes.

For the mixed case use the same proof with $U$ defined by restricting only the nilpotent-complement projections to $H_i$ and leaving every other projection unrestricted inside $G$. In (3) use the supplied groups at the supplied locations, and run the simultaneous semilinear group trials at the remaining product-bounded locations. Some trial contains all true projections at the latter locations. A member of $U$ or of $N_G(H)$ therefore appears in that trial with the required normalizer conditions on the nilpotent-complement projections. This proves the same fullness assertion. The distinction among types of named sets is fixed by the input format. After recovery use the local conjugator lists for comparison on all sets. $\square$

There can be many fields even for a cyclic complement. For $d=2^a$, $a\ge1$, the polynomial $X^d-2$ is irreducible over $\mathbb F_5$. A root has order $4d$, since its $d$-th power has order four. The order of $5$ modulo $4d$ is $d$, as follows by successive squaring from $v_2(5-1)=2$, with every squaring adding one to the valuation. Thus the root has degree $d$. Take the cyclic group generated by multiplication by this root on $E=\mathbb F_{5^d}$. It is irreducible and centralizes the scalar field $E$. Choose $b\in E$ with norm $2$, possible by cyclicity of the multiplicative group. The linear map $x\mapsto bx^5$ has $d$-th power $2I$, so its minimal polynomial is the same irreducible polynomial of degree $d$. The two operators are conjugate by using cyclic bases. The latter normalizes the scalar field, acting on it nontrivially. Transport that field back by the conjugacy. This gives a second field normalized by the original group and distinct from the one it centralizes. To realize the action use the first example in Section 6 with the named square differences replaced by membership in the cyclic multiplier subgroup. Taking many named copies makes the product of list sizes exponential in the number of sets, even though the normalizer procedure still applies.

### Combining the exceptional set with nilpotent complements

In fact the exceptional projection of Theorem 2 is also permitted in the mixed version of Theorem 5, including with unknown nilpotent complements. We give additional details because the projection of the intersection in (3) need not contain all of the orthogonal group.

Let $P$ be the subgroup of $O(Q)$ generated by products $r_v r_u$ for which $Q(v),Q(u)$ belong to the same nonzero square class. It is normal even under semilinear similarities, by the conjugation formula for reflections. Modulo $P$ all reflections of each class coincide. Conjugating a reflection by another preserves its norm class. Hence the quotient is generated by two commuting involutions, so has order at most four and representatives of reflection length at most two.

We claim $P$ is perfect. To prove this, rescale the two vectors in a generator to have the same norm. If they are proportional the product is trivial. Otherwise choose $w$ of that norm perpendicular to both. There is an isometry $g$ taking $u$ to $v$ which is a product of at most two reflections from their span, by the earlier reflection argument. It fixes $w$. For each reflection used, supplement the product by a reflection of the same square class in $\langle u,v,w\rangle^\perp$. These additional reflections fix $u,v,w$. The resulting element $h$ belongs to $P$ because the count of each square class is even. It still takes $u$ to $v$ and fixes $w$. Thus

$$
                          [h,r_u r_w]=r_v r_u ,
$$

a commutator of two elements of $P$. All choices above exist. The span of $u,v$ has radical dimension at most one since $Q(u)\ne0$. The same holds on adjoining the orthogonal nonsingular $w$. The rank on the orthogonal complement of the three vectors is therefore at least $2m-4\ge2$, and the rank before adjoining $w$ is at least as large. Every form of rank at least two over an odd finite field represents all nonzero values. On a nonsingular diagonal binary part with coefficients $a,b$ the sets of values $a x^2$ and $t-b y^2$ both have size $(|E|+1)/2$ and intersect. This proves the claim.

Return to the mixed version of the fullness test. Denote by $U$ the subnormal subgroup of $G$ imposing the candidate projections only at the nilpotent-complement sets, and by $W$ the subgroup imposing their local normalizers instead. All other projections, including the exceptional one, are unrestricted inside $G$. As proved above, if $H<G$ then $H<W$. The extra point needed for the exceptional set is that the chain from $U$ to $G$ can be chosen with abelian successive quotients.

Write $B$ for one of the true nilpotent complements and $C$ for the corresponding subgroup. For its upper central series $1=Z_0\le Z_1\le\cdots\le Z_j=B$, the chain $C Z_t$ has each term normal in the next and the quotient abelian since $[Z_{t+1},B]\le Z_t$. Lift over translations, take products and intersect with $G$. This gives a chain from $U$ to $G$ with abelian successive quotients. Its projection to the exceptional set has the same property. Every perfect subgroup of the final projection lies in all preceding terms by descending along the chain. In particular the projection of $W$ contains $P$.

For the true field and form let $R$ denote the full affine semisimilarity group. The copy of $P$ used here fixes the chosen origin. There is a polynomial list of representatives of left cosets $a P$ in $R$ by composing translations, multiplier and field representatives, and at most two reflections. No normality in the affine group is needed. Include all these permutations and the generating reflection pairs of $P$ in the exceptional trials for each candidate field and form. For the true fields at the ordinary product-bounded sets and the true field and form at the exceptional set, the frozen trials recover the entire kernel in $W$ on that set, lifts of the generators of $P$, and lifts of a representative of every left coset of $P$ in the projection of $W$. Indeed a representative of such a coset belongs to the projection because the projection contains $P$. Thus together they generate $W$, detecting every proper $H$. The true group always passes. After full group recovery the local conjugator lists and the comparison normalization of Section 5 apply without change.
