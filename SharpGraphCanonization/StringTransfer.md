[Corrections and proof guide](Audit.md) · [Sources](Sources.md)

# From coordinate vectors to strings with an absolute polynomial exponent

This note proves the call and degree estimates in the sharp application of [Theorem 5.8](../FixedParameterCanonization/Recursion.md#thm-fast). We give a direct implementation of the regular-fiber table lemma and distinguish local group enumeration from recursive calls.

Use the permutation quotient conventions of [Tables](../FixedParameterCanonization/Tables.md#sec-table) and [YCL](Sources.md#ycl), Chapters 3 through 5. Actions are on the right. Write $`Q_d=2^{O(\log^2(d+2))}`$ in upper bounds, with absolute constants. Take $`d\ge5`$ and binary logarithms. A faithful request of degree $`s`$ is a string on $`s`$ points or the action $`x\mapsto a^{-1}xb`$ on $`x\in J\le S_s`$ under a specified subgroup of $`J^2`$, denoted $`\mathcal D(J)`$. Answers include all labels attaining the canonical image.

## Fixed models and short lists

A coset $`Lx`$ of maps from a fixed model to an atom can be canonized under $`B\le G`$ by one call on $`x`$ with paired group $`L\times B`$. All attaining maps to the selected coset lift to maps to the literal output by the independent left correction. Inverting the projected answer gives the coset from the new model. This works even if $`B`$ has more orbits than $`G`$. For a family of locations first transport each occurrence to a fixed model location, canonize there under the location stabilizer and restore the location. Two initial identifications differ by a stabilizer element. The stored model and coset thus retain equality, including the location. An assembled subtable need not be rebuilt when the group shrinks.

For a list of length $`q\ge1`$, canonize the string of tags first. Let $`B`$ be the new image stabilizer and $`\tau:B\to U`$ the row action. Write the entries as $`L_i x_i`$ in the ambient group $`G`$. The $`L_i`$ agree along each $`U`$-orbit since the tags agree. Use the paired subgroup in $`(G\wr U)^2`$

```math
 \left\{\left(((l_i)_i,\tau(h)),((h)_i,\tau(h))\right):
                     h\in B,\quad l_i\in L_i\right\}.
```

The common top permutes the allowed left factors. In the convention base before top, the output on $`((x_i)_i,1)`$ has coordinate $`l_i^{-1}x_i h`$ at $`i^{\tau(h)}`$. Thus changing representatives has no effect, and the second projection recovers exactly all maps to the selected list. The right coordinates are correlated throughout. For a section $`J/M`$ in the base lift through $`J\wr U`$ using the kernel $`M^q`$. Independent right changes by that kernel allow any attaining pair downstairs to reach the chosen lift upstairs.

## Counting short lists at simple links

In [Theorems 1.5 and 1.6](../FixedParameterCanonization/Tables.md#thm-shorttables) a primitive assembly of degree $`b`$ has a lifted chief series of length at most $`3\log b`$, with product of abelian link orders at most $`b^4`$ by YCL, Lemma 4.12. The count of visits from level $`j`$ on $`t`$ rows is at most

```math
                   t^2\prod_{i\le j,\ F_i\ {\rm abelian}}(1+|F_i|^3).
```

Indeed at an abelian link $`F_i`$ the anchor list is indexed by that group under conjugation. This row action kills the preceding term $`R_{i-1}`$ since $`R_{i-1}/R_i=F_i`$ is abelian. The payload may still move. The row $`1`$ recovers the winning anchor, which pulls back under every map to the winning parent to one of the tried anchors. There are at most $`t|F_i|`$ calls on $`|F_i|`$ rows with earlier index $`i-1`$. Expand the product by its largest selected index to get the bound. The product is at most $`b^{16}`$. The subset construction at a nonabelian link uses at most $`2^{3\log b}t`$ locations. It stores smaller subsets before any trials on a larger one.

For a chosen factor name, now let $`t>1`$ be the number of parts on which its simple group $`T`$ is transitive. The cost of first passing to its inverse image in the acting group is polynomial in $`b,t,d`$. There are at most $`3\log b`$ possible names. In the permutation image $`Y`$ on the parts the centralizer of $`T`$ acts freely, so its order is at most $`t`$. Conjugation then gives $`[Y:T]\le t|\operatorname{Out}(T)|\le3t\log d`$. The number of trials in this passage is precisely this index.

For $`T`$ outside the alternating family of degrees at least seven, YCL, Theorem 6.15, builds a chain to a subgroup of the point stabilizer with total index $`t^{O(1)}`$ and step indices $`\mu(T)^{O(1)}\le d^{O(1)}`$. Its construction from a group table costs a polynomial in $`|T|`$, absorbed by $`Q_d`$ locally by YCL, Lemma 4.11. Delete repetitions. The right coset tree has $`t^{O(1)}`$ leaves and at most twice that many nodes. Copy the row at each leaf with the leaf location attached. Each parent uses a short list on its children. The group table is never made into a recursive domain.

For $`T=\operatorname{Alt}(E)`$ in natural degree $`v\ge7`$, the point stabilizer $`M`$ contains the group $`\operatorname{Alt}(X)`$ fixing the complement pointwise, for an $`M`$-invariant $`X`$ with $`a_0=|E\setminus X|=O(1+\log t)`$ by YCL, Lemma 6.10. Thus the sets of restrictions of $`M\gamma`$ to $`E\setminus X`$ distinguish the right cosets. If two representatives agree on the complement, their quotient fixes it pointwise and belongs to $`M`$. To choose $`X`$, join the triples supporting three-cycles in $`M`$ in the natural model. Take the unique connected component of size greater than $`3v/4`$ if it exists and the empty set otherwise. This construction in the cited lemma requires only membership tests and is invariant under $`M`$. There is no traversal of the elements of $`M`$.

At a fragment step of Theorem 1.6 let $`n`$ be the number of labels and $`a`$ the size of the transitive active set. Let $`R'`$ stabilize a half-set in the precomposition group $`R`$, with $`I=[R:R']\le 2^a`$. On the common domain $`C`$ write $`J=[R^C:(R')^C]`$. The fragments under each label have the same $`J`$ restriction values on $`C`$, each occurring $`I/J`$ times. Indeed restriction to the induced group on $`C`$ maps the $`R'`$ cosets onto the induced cosets with equal fibers. Postcomposition preserves the family of fragments. Fix a single restriction value as target and try cosets of its stabilizer, at most $`J`$ trials. In each trial every original label has $`I/J`$ surviving fragments, so the fixed sublist determines the moved parent list by deletion of copies. Under this trial subgroup it also follows uniquely from that parent list. Thus all attaining maps are preserved, even if the group is intransitive on the restriction values.

The sum of child list lengths at this step is at most $`nI`$. The largest active orbit drops from $`a`$ to at most $`\lceil a/2\rceil`$. In an intransitive grouping step the class sizes sum to $`n`$ and the table of classes has at most $`n`$ rows. Neither largest orbit grows. With $`w`$ the largest current active orbit, the bound $`n2^{6w}(2a-1)`$ for nonempty active set covers the entire tree. In the grouping step the two linear factors $`2a_i-1`$ sum to $`2a-2`$. In the fragment step the sum of the child bounds divided by the parent bound is at most $`2^{a-6\lfloor a/2\rfloor}\le1/2`$. This gives the induction, with a single row or a single active point terminal. The initial bound is $`t^{O(1)}`$ since $`a_0=O(1+\log t)`$. At a single active point its image determines the label, so the terminal short lists have length at most $`v\le d`$. All fragment operations use injections, membership and subset orbits. In particular $`2^{O(a_0)}`$ is charged to the number of parts. Replacing $`a_0`$ here by the natural degree $`v`$ would lose the polynomial request count.

Returning an atom in the original ambient group after each list prevents a tower of wreath products. Encode completed models by applying the winning map to the original restriction and dropping temporary copies. In an abelian expansion the product of link orders bounds duplication along a path. At a fragment calculation the product of split indices is $`2^{O(a_0)}`$ by the decrease of the transitive sizes. Hence both the number of proposed calls and the sizes of the lists passed to them are polynomial in the row count and $`d+2`$, independently of the size of the simple group tables.

## A direct table bound for regular fibers

Let $`H`$ be a subgroup of a product of wreath products on $`k`$ positions, with each local group given on its regular domain and of order at most $`L`$. Single letters have trivial local group. For an explicit table of atoms in $`H`$ we prove the bound of [Mixed, Lemma 2.6](../FixedParameterCanonization/Mixed.md#lem-fibertable),

```math
                         2^{O(k)}(LN)^{O(1)},
```

where $`N`$ includes the table and the regular domains. This proof works even if a local group has a large alternating composition factor.

**Arrays.** An ordered array on $`A\times B`$, with $`|A|,|B|\le k`$, admits this bound under an arbitrary subgroup of $`\operatorname{Sym}(A)\times\operatorname{Sym}(B)`$. Bisect each nonsingleton axis into parts differing in size by at most one. Try all cosets of the subgroup preserving the parts individually. Their number is at most $`2^{|A|+|B|}`$ by the number of image subsets. A traversal of the orbit of the pair of first halves supplies both the representatives and stabilizer generators, which we compress before recursion. In each trial move the whole array first, then canonize its at most four rectangles successively under the image stabilizer after each rectangle. Every projection retains its full kernel for the return. Compare the final arrays over all trials, retaining every attaining trial. Changing the input permutes the trials up to the same subgroup and a map attaining the winning image must be in a winning trial. Along any path the sum of maximum side lengths is $`O(k)`$ by halving, so the product of branching bounds is $`2^{O(k)}`$. The node count follows by assigning equal shares to children, charging one terminal leaf per node for local work. For strings use a singleton second axis.

**Paired actions.** In $`\mathcal D(H)`$ use this array construction for the graph of the top permutation under the actual paired top image. Indeed a graph point moves by

```math
                  (i,i^x)^{(a,b)}=(i^a,(i^a)^{a^{-1}xb}).
```

Choose a fixed lift $`x_0`$ of the selected top in $`H`$. Write the moved element as $`x_0z`$. On $`z`$ the residual action is $`z\mapsto a'^{-1}zb`$ with $`a'=x_0^{-1}a x_0`$. The two multipliers now have the same top. Consequently an entry $`z_i`$ moves to the image position by $`z_i\mapsto (a'_i)^{-1} z_i b_i`$. Bisect positions as above and use an orbit on at most $`L`$ values at a singleton. All local multipliers remain correlated through the subgroup actually available at that node. For $`\mathcal D(H\wr U)`$ with $`\deg U\le k`$ repeat on the outer top and then halve the list of $`H`$-values. At a singleton the group of multipliers projects to a subgroup of $`H^2`$, so the preceding algorithm applies. The outer and inner halving trees occur successively on a path, and their log costs add.

**The simple sections used in the table.** A simple section $`T`$ of $`H`$ comes from the position image or one local group. Intersect the kernel on positions with a subgroup surjecting onto $`T`$. Its image is trivial or full by simplicity. In the full case apply the same argument successively to coordinate kernels in the base product. Thus if $`|T|>L`$ it is a section of $`S_k`$ and embeds in $`S_k`$. Indeed take a subgroup of least order in $`S_k`$ surjecting onto $`T`$ and a point moved by that subgroup. The point stabilizer has proper image by minimality. The action of $`T`$ on cosets of this proper image is faithful by simplicity and has degree at most $`k`$. Compute the order on its given quotient presentation. At order at most $`L`$ use enumeration in the simple row step of Theorem 1.5. Its index bound is the number of factor names times $`|T|^3`$. At order above $`L`$ apply YCL, Lemma 4.11 and Proposition 4.18, to the simple section itself with parameter $`\max(5,k)`$. Outside the natural alternating case enumeration costs $`2^{O(\log^2(k+2))}`$ times a polynomial. In the natural alternating case use the fragment calculation above, with lists of length at most $`k`$. The tag strings use the one-axis algorithm and the paired requests use the preceding $`\mathcal D(H\wr U)`$ algorithm. The other operations use stabilizer chains, orbit transport, sections, images and kernels. They require no general intersection routine with the degree of the regular domain as parameter. This proves the regular-fiber bound without using the string transfer.

## Faithful degrees in the transfer

Assume now the hypotheses of [the homogeneous entry reduction](../FixedParameterCanonization/Mixed.md#lem-mixed) with the local time $`Q_d N^{O(1)}`$ supplied by [the coordinate theorem](Combine.md). We detail the passage to the recursion. Throughout, groups on the original domains and their sections have every composition factor embeddable in $`S_d`$. A simple section of an extension comes from the kernel or the quotient by the kernel-intersection argument above. All short tops are actual permutation images of subgroups. Hence the same class condition holds for every expanded request.

### The affine and small-order reductions

In [Lemma 3.2](../FixedParameterCanonization/Affine.md#lem-affine) the dimensions of the simple stages in the successive affine fibers sum to the original dimension. The actions in one stage depend only on the fixed representation and earlier selected images. For the nonprincipal case use the transitive family of summands of YCL, Proposition 7.37. At a natural alternating factor, the three-cycle displacements transform by

```math
                   D_{x^g}(g^{-1}tg)=D_x(t)\rho(g),
             \qquad D_x(t)=x^t-x .
```

Equality of displacements implies that the vector difference is fixed by all three-cycles and hence by the factor, so it vanishes on this summand. To store the row, canonize the vector under the full summand stabilizer in its simple **linear** action, then append the cycle location by the rule after [Lemma 1.4](../FixedParameterCanonization/Tables.md#lem-oneatom). No affine recursion on almost the same dimension is needed. At all other factors the local image has order at most $`|\operatorname{Aut}(T)|\le |T|^2`$, which fits $`Q_d`$. This enumeration is local. The linear splitting, fourth-power rows and assembly use only polynomially many rows in the dimensions and $`d+2`$. Each table external to the coordinate calculation uses the short-list reduction above. A request over a section of the faithful simple linear image $`\Lambda`$ can always lift to $`\mathcal D(\Lambda\wr U)`$ with the same top. The vector source survives restriction and passage to the simple linear image by YCL, Definition 7.14. Only the coordinate calculation uses the size of that source.

For a small log order group $`P`$, let $`l=\lceil\log |P|\rceil`$. In [Lemma 3.3](../FixedParameterCanonization/Affine.md#lem-faithful), after fixing the quotient image and writing the current element as $`x_0 z`$ the residual pair $`(a',b)`$ satisfies $`a'=x_0^{-1}ax_0\equiv b`$ in the quotient. On an elementary abelian layer the affine map is conjugation by $`a'`$ followed by translation by $`a'^{-1}b`$ in that layer. To see the source directly, in two copies of the permutation cover use the layer in the first copy, then restrict the acting group to the preimage of the shifted paired subgroup. Conjugation on the layer only uses the first coordinate. Its dimension is at most $`l`$ and its prime at most $`d`$. A nonabelian layer needs only the actual conjugation image on a domain of degree $`O(ld\log d)`$, since its center is trivial.

The affine stage here may request $`\mathcal D(\Lambda\wr U)`$, where $`\Lambda`$ acts faithfully on a simple prime-field module of dimension $`m\le l`$ and $`q=\deg U\le(d+2)^{O(1)}`$. Use the splitting and normal groups of YCL, Lemma 11.6, as in Lemma 3.3. There are $`b`$ summands of dimension $`u`$ with $`bu=m`$. The common local image $`J`$ has $`A\le C`$ normal, $`A`$ cyclic, $`|C/A|\le u^2`$, with a domain of degree $`O((u+1)^2(d+2)^{O(1)})`$ and kernel $`C`$. In the wreath action there are $`bq`$ summands. Keep the indices as well as the individual domains, and use the actual induced group. Its degree is at most

```math
                     q(1+m)^2(d+2)^{O(1)} .
```

The residual element has coordinates in $`C^{bq}`$. The two multipliers agree on the index permutation and on each local quotient modulo $`C`$. Their left and right action therefore carries each local value set $`C/A`$ bijectively to the destination copy. Mark one value per copy. This uses a faithful string request on at most $`bqu^2`$ points. After the chosen image remove a fixed lift in the actual group. For the remaining cyclic copies repeat using the successive characteristic power subgroups of $`A`$ with prime indices. All these primes are at most $`d`$ and can be found by trial division through $`d`$. At most $`\log|J|\le l`$ stages are needed, each on at most $`bqd`$ points. Actual ambient elements in a fiber can occupy a proper subset of the product. The available paired maps preserve that fiber, so every chosen mark pattern is attainable. This last conversion uses no table calls. It follows that a small log order request needs only $`(d+l+2)^{O(1)}`$ faithful calls of degree at most $`(1+l)^2(d+2)^{O(1)}`$.

### Where to apply the square

At degree $`s\ge2`$ put $`x_s=\log(s+2)`$. Use the terminal blocks of [Section 5.1](../FixedParameterCanonization/Recursion.md#sec-cut), of size at most $`s^{2/3}`$. The block action $`P`$ has

```math
                       \log|P|\le s^{1/3}(d+x_s)^{O(1)}
```

by the primitive order bound and the depth estimate (5.2). At restarts and during each descent the block action is a subgroup or image with the same bound. In the abelian projection the local group embeds in $`P\times L_\alpha^e`$, $`e\le2`$, by (5.3). In the [nonabelian construction](../FixedParameterCanonization/Links.md#lem-nonab), write $`D=T^r`$. The local group is a subgroup of $`P\times B_D`$ with $`B_D`$ its actual conjugation image. Since $`|D|\le |L_\alpha|^2`$ for some block, its local domain has degree at most

```math
           3rd\log d\le 6d\log d\cdot s^{2/3}x_s .
```

A pointed binary diagram can have many more positions than this domain. It is a table over the local group. The number of positions enters the row count. The degree of a faithful paired request depends only on the specified domain and the short top.

For an embedding into $`P\times B`$ the wreath embeds into $`(P\wr U)\times(B\wr U)`$ by retaining the same top in both coordinates. Lift any base section before making this embedding. Canonize the first projection, apply a winning map to the entire input and canonize the second under the surviving paired image. Since the projections are jointly faithful their selected values determine the element. This argument requires no independent variation of the two coordinates. The small-order calculation applies only to the first projection, with

```math
             \log|P\wr U|\le q\log|P|+q\log(q+1).
```

Its square gives a degree at most $`s^{2/3}(d+x_s)^{O(1)}`$. The second projection uses the actual permutation domain with degree at most $`q(\deg B+1)`$, within the same bound. Short tag strings already have degree polynomial in $`d+2`$. This proves the degree estimate without squaring the log order of a local group.

### Descent and restart costs

In the abelian step, projecting to separate orbits allows canonical origins chosen by least lifts in the original cover. The quotient by simultaneous translation is an affine point. In retaining a moving simple factor, any fixed projection gives a common fiber and all origin choices use only that fixed value. If the block-kernel image is nontrivial, YCL, Lemma 10.6, supplies the jointly injective block projections and the vanishing of the offset on the corresponding local kernels. Thus a moving point gives a nonfixed table over the quotient. The individual atom stabilizers are pulled back through the joint image (5.3) before quotienting. For a quotient denominator acting trivially the whole fiber is then present.

In the nonabelian step a pointed object is supplied with its location before replacing it by its separate orbit under $`S`$. If these orbits form a fixed table, the least lifts at different vertices need not be simultaneously attainable for arbitrary objects. For the individual tests each chosen lift can be replaced by its own vertex coordinate, since the other coordinates centralize that vertex. For the final rooted classes choose only one root per component. All nonroot changes there are absorbed by the rooted equivalence. This is why the product of the chosen root coordinates realizes the chosen classes simultaneously. Changing a tree edge by the inner action at its new head fixes all earlier tree edges. The inner coset of its label is common across the input orbit by the separate row correction (4.3). Thus the resulting labels, and by self-normalization the tuple, are canonical. A failure of fullness at a quotient test stops that step after one descent.

Every quotient descent therefore either finishes locally or asks for one nonfixed tuple on a strictly smaller group. A proper equivariant coset downstairs pulls back to a proper coset upstairs. Each successful restriction triggers just one restart at the original level, on the original object under the new subgroup. There are at most $`1+2\log(s!)`$ levels per descent and at most that many starts by the two order decreases. At a descent keep only the new table, ranking its orbit names in an invariant dictionary and using compressed full preimages on the fixed cover. The row count is at most $`s+2\log(s!)`$, the moving elementary sums have dimension at most this times $`2\log(s!)`$, and their permutation sources have degree at most twice $`s`$ times this row bound. Thus the number of proposals at a faithful node is $`(d+s+2)^{O(1)}`$. Temporary multiplication tables, auxiliary field data and the time for coordinate canonization contribute local work $`Q_d(s+2)^{O(1)}`$. They do not contribute to the proposal count.

For a proposed degree greater than $`s^{3/4}`$ the degree bound gives $`\log s\le O(\log(d+x_s))`$. Since $`\log(d+x_s)\le\log(d+2)+\log(1+x_s)`$ and $`\log(1+x_s)=o(\log s)`$, both $`s`$ and the proposed degree are polynomial in $`d+2`$. Use [Liston, Theorem 2](Sources.md#liston) on these compressed strings, or on the paired graph array as a string on the square domain. The complete paired answer is recovered by pullback. This costs $`Q_d`$ times a polynomial. All remaining recursive degrees decrease by the power $`3/4`$. On one path the sum of the logarithms of degrees above one is $`O(\log(s+2))`$ and the length is $`O(1+\log\log(s+2))`$. Hence the log of the product of branching bounds is

```math
 O\big(\log(s+2)+\log(d+2)(1+\log\log(s+2))\big)
       =O\big(\log(s+2)+\log^2(d+2)\big).
```

The last bound uses $`\log X=O(\sqrt X)`$ and the arithmetic-geometric mean inequality. Adding one terminal leaf per visit bounds the number of nodes by the same path-product estimate. Local work is summed over nodes. This gives the claimed $`2^{O(\log^2(d+2))}(s+2)^{O(1)}`$ bound on compressed inputs for both faithful problems, with the full cosets retained.
