# Removing permutations from tensor comparison certificates

We work with dense three-tensors on named spaces over $k=\mathbb F_q$ with its explicit field presentation. Use the trilinear convention. Ordinary comparison and comparison with prescribed determinants are treated together. In particular the latter includes special-linear comparison. Start with concise tensors. For nonconcise inputs first restrict to the support, dropping determinant restrictions absorbed by a nonzero complement, as in [the concise reduction](../TensorAmbiguityAndWidths/Loss.md#7-large-fields-and-concise-reduction).

Let $G$ be the ordinary source stabilizer, $K_i$ the kernel on the $i$-th space, and $D=K_1K_2K_3$. Write $G_0$ for the subgroup satisfying the homogeneous determinant restrictions, using $G_0=G$ in ordinary comparison. The index $[G_0:G_0\cap D]$ can be factorial even on absolutely indecomposable inputs, as shown in [Incidence](Incidence.md). We reduce the number of words by taking a further quotient.

## 1. A uniform improvement on all inputs

Recall the record of [Three adjoint algebras, Theorems 1–2](../TensorAmbiguityAndWidths/Dimension.md). On each oriented edge $i\to j$ of the three-cycle, take the algebra of pairs of linear maps which give equal forms on acting in slot $i$ and in slot $j$, with opposite multiplication on the second member. Modulo the radical this is a product of $M_a(E)$ for finite extensions $E/k$. At a slot use the filtration by the sums of products of powers of the two incident radicals of total degree at least the filtration index. Each grade splits into parts indexed by the two incident simple factors and a field factor $L$ of the tensor product of their centers over $k$. For sizes $a,b$ the part is a direct sum of $m$ natural $M_{ab}(L)$-modules.

Record the three center maps. Adjust the comparison by source pair units to induce the entrywise maps between the matrix factors. Record also the resulting maps on the multiplicity spaces up to scalars in $L$, with semilinearity prescribed by the centers. The cited theorem supplies the following facts.

* Coordinates can be fixed with unique polynomial-time transcripts. A proposed record has a uniquely certified exact comparison count, including zero and allowing determinant restrictions. We use this operation on self-comparisons too.
* Records are unchanged by right multiplication by $D$ for ordinary comparisons. In particular the number on a positive input is at most $[G_0:G_0\cap D]$.

For precision, records compose. Index copies of any one type of center of degree $d$ by copies of one field model. Such models for a test may be taken from its input factors, using the same one on both sides. The identifications are fixed by taking ordered roots in the uniquely certified field factorizations. Use the same decomposition of the tensor product of two model fields whenever these two types occur. Normalized maps on semisimple matrix factors then compose entrywise. The composition of two normalized comparisons is already normalized, with corresponding semilinear products on multiplicities. Changing a normalization only changes these products by scalars. This proves the assertion and also gives inversion. An adjusted comparison used to define a record need not preserve determinants. Composition of the records of actual determinant-constrained maps uses their actual product.

Let $R$ be the finite group of records of $G_0$. On a positive input the feasible records are a free transitive right $R$-set. Let $\Omega$ consist of the individual simple factors across the three algebras, colored by edge, matrix size and center degree. Each record has an underlying permutation or bijection on this set. Call a permutation **plain** if it preserves the colors and the part multiplicities with the field models held fixed. Give it identity field maps in the models and identity multiplicity maps on corresponding parts. This embeds the group of plain permutations into the formal record group. Write $J$ for the permutations whose resulting records belong to $R$. A membership test for $J$ has one transcript for either answer. Nonmatching data are rejected before the record test.

**Theorem 1.** Construct sets $\Omega_i$ and groups $J_i$ starting with $\Omega_0=\Omega$, $J_0=J$. At each step join two points when their transposition alone belongs to $J_i$. Take the connected components, including singletons, as $\Omega_{i+1}$ and the induced group as $J_{i+1}$. Stop when there is no edge. Write $a_{ij}$ for the sizes of the components at nonterminal steps. There is a polynomial-time verifier on **all** inputs with zero words on negative pairs and exactly
$$
             \frac{|R|}{\prod_{i,j} a_{ij}!}
       \ \le\
             \frac{[G_0:G_0\cap D]}{\prod_{i,j} a_{ij}!}
             \tag{1}
$$
words on positive pairs. The decomposition, the orders and the groups need not be supplied. The denominator includes the symmetries of repeated collections of blocks as well as those on the initial factors.

**Proof.** The edge set is invariant under $J_i$ by conjugation, and edge transpositions of a connected graph generate its symmetric group, by conjugation along paths. Thus the kernel on components is precisely the full product of their symmetric groups. To test membership at the next level, check cardinalities and lift the proposed permutation by matching children in their input orders. This particular lift belongs to $J_i$ if any lift does, since they differ by the kernel. Recursion calls only one original membership test per trial. Each nontrivial step decreases the number of points. All tests together use polynomially many unique transcripts.

The lifted edges generate the kernel $B$ of the composite action on the final set, by successive cancellation. Its order is the denominator of (1). Guess a feasible record, certified by a positive count, requiring its underlying bijection to be least in its right $B$-coset. Use fixed orders on both sides. Successively take the least possible image in the current orbit and pass to a transporter and a point stabilizer by the polynomial permutation-group algorithms of [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). The underlying permutations distinguish all members of $B$. Exactly one record survives per coset, proving (1). $\square$

One can always enlarge $B$ inside $J$ by testing every permutation of any fixed bounded support on the final set, lifting the successful ones and adjoining them. The new denominator is the order of the resulting subgroup. Another enlargement allows specified permutation subgroups $W$ with generators at any stage. Traverse the right cosets of $W\cap J_i$ in $W$ by right multiplication, comparing two cosets by the membership test on the quotient of their representatives. Stop at a fixed polynomial cap. If the traversal finishes, the Schreier generators give the whole intersection. If it overflows, omit that enlargement. These are deterministic choices, with uniquely checked membership answers.

## 2. Applying the argument to shorter records

Suppose feasible comparisons are recorded only by their induced bijections on a set of factors $\Lambda$, and that **for any prescribed bijection**, emptiness has a unique transcript for either answer. This suffices even if no actual lift can be produced. The set $\Lambda$ must correspond on isomorphic inputs and the action must respect composition. Let $\Gamma$ denote the image of $G_0$ on $\Lambda$. Applying the preceding argument directly to $\Gamma$ yields **exactly the order of its terminal induced group** as the number of words on a positive pair. Polynomial terminal order suffices for FewP. Trivial terminal action suffices for UP. These conclusions concern positive witnesses, without requiring a test for triviality of the terminal action.

Here are concrete applications.

1. For split centers take $\Lambda=\Omega$ whenever all multiplicities are one, over any field, by the record theorem. One can also use all parts with $|L|^m$ polynomial by its Theorem 3, or the individual-index hypothesis of [Multiplicity](Multiplicity.md), using the corresponding fixed-center count. In the last application impose the stated class test on both sides before starting. The conclusion thus includes unbounded multiplicities.
2. In the nonsplit case take as points the embeddings of each field into its common degree model, with a disjoint copy for each factor. A center map acts by transport of embeddings, using the inverse map. This is a faithful permutation representation. Within a given degree the maps are exactly the bijections respecting factor types, the partition into embedding sets and the action of Frobenius on these sets. They can be recognized and recovered by testing the possible shifts. There are only polynomially many points. In particular, in the cases with a fixed-center count above the method also applies to these points.
3. A smaller invariant point set can suffice. Start from any designated types of points. Given their proposed images, individualize those points by separate matched colors. Refine the other points by their counts of neighbors of each color in every chosen intrinsic binary relation. In the split case include as edge colors between incident factors the full sequence of their grade multiplicities, with absent parts recorded as zero. Use common color names on the two inputs and repeat until stable. If every remaining point has a unique color in the individualized source, an extension to the whole set is forced. Reject unequal color multiplicities or other inconsistencies and then test the forced extension. This same source property works for every proposed assignment of its point images, since refinement inside the source does not depend on the target. Check the property in advance and use the full point set if it fails. This operation can expose a transposition that moves arbitrarily many factors outside the designated set.


## 3. Removing alternating actions, including linked signs

A transposition test can fail everywhere in a large alternating group. We give a second procedure that incorporates arbitrary dependencies between signs at different levels.

**Theorem 2.** Start with $\Gamma$ on $\Omega$ recording all split center permutations. At each step take the supports of all individual three-cycles in the current image as hyperedges. Take connected components, including singletons. Replace the current image by its action on the components. Stop when there are no hyperedges. Write $\Gamma_*$ for the final image. There is a verifier with exactly $|\Gamma_*|$ words on positives and none on negatives in each of the following cases.

* Over $\mathbb F_2$, with multiplicities one, allow arbitrary radicals and arbitrary depth.
* Over fixed $k$, with bounded multiplicities and semisimple pair adjoints, allow arbitrary depth.
* Over variable $k$, with arbitrary radicals, let $h$ be the maximum number of nonsingleton collapses along any leaf-to-root path, and $m_{\max}$ the largest part multiplicity. It suffices that $q^{4^h m_{\max}}$ be polynomial.

In all three cases assume split centers. The semisimple matrix sizes can grow arbitrarily. The first and third conclusions use elementary triangular transport and the sharp [width theorem](../TensorAmbiguityAndWidths/Widths.md), respectively. Squaring the width in the last condition suffices using just the elementary width bound. As usual all polynomial bounds are fixed in advance.

**Group argument.** At any stage the image contains the product of the alternating groups on the components. To see this, start with a triple and adjoin triples meeting the union already obtained. A triple with two points in the union adds the third point by conjugating with the existing alternating group. All unordered pairs in a set of size at least three are conjugate under its alternating group, and inverses supply both orientations. A triple with just one old point can be conjugated to another triple with a different old point and the same two new points. Conjugating an old triple through one of these cycles first adds a triple with two old points and one new one. This reduces to the previous case. Singleton factors are trivial.


The partitions define a leveled forest, with original factor colors on the leaves. Choose ordered identifications of isomorphic subtrees by bottom-up sorting of child types, with fixed tie breaks. A component with at least three children has isomorphic child subtrees, since its alternating group is transitive and its actions lift. At every such node permit just identity and the transposition of its first two children in the ordered models.

At stage $i$ with current top nodes $\Omega_i$, let $B_i$ be the group fixing these top nodes and permitting the indicated binary choices everywhere below them. This is a $2$-group. It has polynomially many explicit generators obtained by a single permitted swap at a time with ordered transport below. A prescribed permutation $\sigma$ of the top nodes which matches subtree types gives a coset $r_\sigma B_i$ on the original leaves via ordered transport. Otherwise it has no lift.

Arbitrary sign correlations require no enumeration because
$$
      \sigma\in\Gamma_i
      \quad\Longleftrightarrow\quad
      \Gamma\cap r_\sigma B_i\ne\varnothing .
$$
Start with any actual lift. At the highest layer of children adjust each child bijection by an even permutation so that it is identity or the permitted swap in the chosen models. This can be done simultaneously by the alternating product in that layer's image. Lift this correction to $\Gamma$. It fixes the higher nodes, and actions lower down do not yet matter. Continue downward. The final element still realizes $\sigma$ and has the permitted form. The converse is immediate.

For every successful triple test keep one witness permutation in the intersection. At termination also obtain generators for $\Gamma\cap B_i$. These generate, together with the collected lifts, the kernel of the terminal action. Indeed for any element of that kernel the same downward adjustment can use words in the collected lifts since the three-cycles at each stage generate the required alternating products. The remainder is in $\Gamma\cap B_i$. Conversely every collected lift acts trivially after its collapse. Taking least permutations modulo these generators gives the claimed exact word count as in Section 1.

It remains to implement the intersections, including witnesses. The starting group $\Gamma$ itself is never supplied.


### Computing the intersections

First restrict $r_\sigma B_i$ to permutations preserving the grade multiplicities on all incident factor pairs, taking zero for absence. This is a color transporter on ordered pairs under a $2$-group, polynomial by [Luks, color automorphism](https://doi.org/10.1016/0022-0000(82)90009-5). Use the full coset form, or get representatives and generators by individualizing point images one by one and applying orbit-stabilizer. Include the leaves as extra positions for faithfulness. If nonempty, write the result as $uB$.

In the coordinates of Section 1, a permutation in this coset acts by the ordered identifications on the parts. On each part additionally permit an arbitrary $\mathrm{GL}_m(k)$ map on multiplicities repeated on all natural coordinates. Allow all strict corrections between the original grades. Test the actual tensor equation in this translate of a group. This gives exactly the normalized lifts by the adjoint argument, since the grade actions force the indicated maps on the semisimple quotients. The semisimple actions on the grades are faithful by considering a lift of the identity of any missing factor, which would have to be nilpotent and have nonzero idempotent residue.

For determinant constraints restrict the normalized determinant tuple in the constrained positions to the image of the pair units in those positions. This is necessary and sufficient since a right multiplication by pair units can then cancel it. The image is computed from the norm powers in [the adjoint calculation, Section 2](../TensorAmbiguityAndWidths/Dimension.md). Except in the binary case where the test is empty, $q$ is polynomial in these applications so the image and the coset restriction are computed by traversal in at most $(q-1)^3$ positions. All generators retain their actions on the leaves. These actions can also be read from the permutation of parts since every factor occurs. Use the same test on a prescribed bijection between inputs for the final verifier, correcting for the basis changes and prescribed determinants.

* **Binary multiplicity one.** The ambient group after the restriction to $uB$ has a strict kernel of $2$-power order and quotient a $2$-group because $\mathrm{GL}_1(2)=1$. Obtain complete invariant flags by finding fixed vectors successively on quotients, using linear equations. The elementary width-one algorithm returns the complete tensor transporter inside this translate. Project the answer to the leaves.
* **Semisimple case.** There are no strict corrections. The ambient group on grades is an extension of a $2$-group by a subgroup of a product of groups of bounded order, so all composition factors have bounded order. To give an explicit permutation representation take in each slot the disjoint union of the vectors in every single multiplicity copy indexed by a part and a natural coordinate. Include zero with its copy tag. Include leaf points and triples of vector points, one from each slot. The transport condition is precisely equality of the tensor values as colors on these triples, since the vectors span. The domain has polynomial size. Luks's theorem gives the complete transporter and the leaf action. Subgroups after determinant restrictions still have bounded composition factors by intersecting with the product filtration and using the $2$-group quotient.
* **Bounded width.** Each orbit of $B_i$ on leaves has size at most $2^h$ by successive binary choices. Therefore each orbit of $B$ on incident pairs has size at most $4^h$. In each grade take the direct sum of multiplicity copies along such an orbit for a fixed natural coordinate. This is invariant of dimension at most $4^h m_{\max}$. Refine in any fixed order of the resulting summands. Apply the width algorithm to the actual generated subgroup with the ordered translate. The generators are the binary-group lifts, the separate repeated linear groups and the strict corrections, subject to the determinant restriction. Again project the complete answer to the leaves.

All subgroup operations use deterministic algorithms after the unique choice of algebra coordinates. Intersection tests are run in a fixed order even when more than one lift exists. This proves Theorem 2. $\square$


## 4. Exact counts without a bound on the terminal group order

The number of terminal nodes of a given type can matter more than the terminal group order. In Theorem 2 color terminal nodes by their full unordered subtree types with all leaf colors. Let $d\ge1$ bound the size of every resulting color class. The following conditions give **exact comparison counts with one transcript, including zero**, hence both promise UP and promise coUP.

* In the binary multiplicity-one case allow $d\le2$.
* In the semisimple fixed-field bounded-multiplicity case allow any fixed $d$.
* In the width case require $q^{(d\,2^h)^2 m_{\max}}$ polynomial, or the elementary version with the width squared.

Use the respective bounds on both sides. In the third case, if necessary stop before a depth increment exceeding the prescribed bound. The tests through the last allowed level use the width for that level, so the stop rule does not affect qualifying inputs.

**Proof.** Compute the forests on **both** inputs using the homogeneous determinant kernels. A comparison conjugates these kernels, hence respects every partition, including the final types. Reject incompatible forests. In the final call allow all permutations of terminal nodes of equal type, using ordered lifts and permitting the binary swaps below them. Corresponding nodes have the same subtrees, so these choices form a coset between the two sets of leaves. For the binary case this still uses a $2$-group. For the semisimple case the added symmetric factors have bounded order, so the composition factor argument still works. For the width case the leaf orbits now have size at most $d\,2^h$. Here the multiplicity-table restriction at the start of the call uses Luks for bounded $d$. For growing $d$ in the width case one can instead process these tables one invariant rectangle at a time. On a rectangle of two leaf orbits the induced action is a quotient of a subgroup of two permutation groups of degree at most $d\,2^h$. Use [Babai's string isomorphism theorem](https://arxiv.org/pdf/1512.03547#page=5) on at most $(d\,2^h)^2=O(\log N)$ positions. This costs polynomial time. Compute the full answer by individualizing positions, lift via the action on leaves and rectangle, and keep the kernel on the rectangle as well, preserving constraints from previous rectangles.

This restricted call suffices by adjusting a genuine comparison down the forest using source elements of $G_0$ exactly as in Theorem 2. To count, compute the actual number of constrained comparisons in the restricted call. With $P$ the product of pair unit groups and $P_c$ its kernel on the three semisimple algebras, convolve normalized determinant counts with those of $P$, then divide by $|P_c|$, as in [Incidence, Section 5](Incidence.md). Normalization never changes the permutation. For the triangular call use the exact filtered subgroup order. For the semisimple string call use its permutation group order since the action on the tagged points is faithful on normalized maps.


Finally multiply by
$$
                         \prod_v \frac{r_v!}{2},
$$
over the nodes having $r_v\ge3$ children in the source forest. To justify this without assuming independent signs, first allow all lifts of all matched terminal bijections. At a fixed layer, with all higher restrictions already imposed, separate the comparison set by its maps on the nodes of that layer and the signs of the child bijections. For fixed such data any even corrections on the individual child sets are realized simultaneously by source elements preserving higher data. Hence the possible lists of child bijections in this fiber all occur equally often, with exactly the displayed layer factor in number. Keeping identity or the designated swap as appropriate selects one list. Repeat downward. This gives the product formula, including for prescribed determinants. $\square$

### A quantitative consequence

Suppose a single type of $b\ge10$ split factors can move, all other factors having unique types. For $1\le r\le b/4$ assume on each side
$$
                 [S_b : \Gamma]<\binom br .
$$
Then one collapse leaves fewer than $r$ original points outside one component of size greater than $b-r$. Indeed the [small-index theorem of Dixon and Mortimer, Theorems 5.2A–B, as proved in this range by Pokutta](https://lemmata.iol.berlin/small-index-subgroups/) applies to $\Gamma\cap A_b$ in $A_b$. Thus the action contains every even permutation on the complement of an invariant set of fewer than $r$ points.

For the width application one need not collapse the remaining points any further. Find the giant component by the individual three-cycle tests. It is uniquely distinguished. For comparison use the ordered match there allowing one swap, and all permutations on the remaining points of the moving type. Require
$$
                   q^{m_{\max}\max(2,r)}\le (2+N)^C
$$
for fixed $C$. This suffices for exact counts with a unique transcript. In this case only one end of any incident factor pair can move because the type fixes its adjoint algebra, so the orbit width is linear in $\max(2,r)$. For the preliminary multiplicity-table test simply color each moving factor by its multiplicities against all the individually fixed factors. The same even-correction count applies. This covers, for fixed $q$ and bounded multiplicities, $r$ of order $\log N$ when $b$ is sufficiently large. For $b$ polynomially large in $N$ the allowed index can then be superpolynomial. Neither the exceptional point set nor the large alternating action has to be given.

