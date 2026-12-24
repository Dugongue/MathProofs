[Proof index](README.md) · [Sources](Sources.md)

<a name="sec-table"></a>

# 1.1 · Canonical choices in permutation quotients

Actions are on the right and maps compose from left to right. The groups $`\widehat\Gamma_d`$ have all composition factors embeddable in $`S_d`$. We may raise $`d`$ to five. This class is closed under sections, direct products and extensions [Luk82](Sources.md#luk82), [GNS](Sources.md#gns), [YCZ](Sources.md#ycz). Indeed every simple section of $`S_d`$ embeds there. Take a smallest subgroup surjecting onto it and act on cosets of the image of a moved point's stabilizer. Minimality gives a proper subgroup of index at most $`d`$. Simplicity gives faithfulness. Intersect a composition series with a subgroup and refine it to obtain the claim.

Write $`F(d)=2^{(d+2)^{O(1)}}`$ in upper bounds. Absolute constants in this notation may vary. We distinguish the number of recursive calls from the length of a temporary representation. Bit length $`N`$ counts the characteristic of any finite field by value. Logarithms are binary.

#### Available operations.

A permutation quotient $`G=L/K`$ is specified by generators in the permutation cover $`L`$ and generators of the normal subgroup $`K`$. Work with lifts and full preimages. We use stabilizer chains, constructive membership, compression, image and kernel calculations, chief series and the algorithms for simple sections as in [Sim70](Sources.md#sim70), [FHL80](Sources.md#fhl80), [Ser03](Sources.md#ser03), [YCL](Sources.md#ycl). Specifically we use Chapters 3–5 of [YCL](Sources.md#ycl). We use its Corollary 24.12 for intersections of cosets in a group in $`\widehat{\Gamma}_d`$, and for transport between two specified lists with compatible coset entries. Both cost $`2^{O(\log^2(d+2))}N^{O(1)}`$. The entries for matching two lists of atoms below are actual transporters, hence satisfy the rectangle law by composing a match, an inverse match and a match. Self-comparison recovers stabilizers. These operations require two specified inputs.

Use fixed orders on all ambient sets. Standardize generators by fixing points in succession. For each orbit image of the next point under the current stabilizer take the least permutation attaining that image. Minimize subsequent images greedily by orbit tests. The resulting transversals generate the group. Use the same rule in a cover for full preimages and choose least representatives of cosets. Evaluate new generators by constructive membership. Thus choices from a target group are unaffected by choices of earlier transporters.

## Images and their full fibers

For a $`G`$-object $`x`$, choose a member $`x_*`$ of its orbit constantly on the orbit. A complete answer gives

```math
C(x)=\{g:x^g=x_*\}=\Stab_G(x)a=a\Stab_G(x_*).
```

It satisfies $`C(x^g)=g^{-1}C(x)`$. Make preliminary choices for equivariant functions of $`x`$. Apply the representative to the entire input and continue in the target stabilizer. Changing the representative only translates the next input under this same group. Every map to the final image must have passed the preliminary choice, so all such maps are retained. A proper choice permits a fresh start on the original object in the new coordinates. Each restart reduces the order by at least two.

For subgroup trials with $`B\le G`$ take all $`g_iB`$, canonize $`x^{g_i}`$ under $`B`$ and keep all trials with the least output in a fixed encoding. A change of input permutes the trials up to $`B`$. Two trials reaching a common output have the same $`B`$-orbit, hence the same chosen output. This proves completeness. For a union of cosets $`H_i a_i`$ known to be a coset choose a representative $`a_0`$ and generate its source group by the $`H_i`$ and all $`a_i a_0^{-1}`$.

<a name="def-dc"></a>

### Definition 1.2 · Two-sided action

In $`\mathcal D(G)`$, given $`x\in G`$ and $`B\le G\times G`$, canonize $`x`$ for

```math
x^{(a,b)}=a^{-1}xb\qquad ((a,b)\in B)
```

and return the full coset in $`B`$. The coordinates of $`B`$ can be correlated.

A call on a section $`J/M`$ of $`G`$ uses one call on $`G`$. Take the full preimage of the paired group in $`J^2`$ and a lift in $`J`$ of the element. Any change of lift is available in $`1\times M`$. Project the chosen element. Every pair attaining that quotient target can be corrected by the same kernel to reach the exact lift.

<a name="def-atom"></a>

### Definition 1.3 · Tables

A group $`G`$ permutes indices in $`I`$. It acts on a family of sets above these indices, carrying the fiber at $`i`$ to that at $`i^g`$. A table is one object per fiber. Call these objects atoms. Each atom has an orbit tag and a coset $`Lx`$ in $`G`$ of maps taking the model of its tag to that atom. Here $`L`$ is the stabilizer of the model, including its index. Action on the coset is right multiplication. Equality means equality of tag and coset. It suffices to have this information for the atoms used and their translates.

For colors use one model index per index orbit, including the color in the tag. To store a subtable as an atom, suppose the sets of indices are permuted. Fix a model $`D_0`$ per orbit of sets. For an occurrence on $`D`$ take a fixed map $`t_D`$ from $`D_0`$ to $`D`$, pull back and canonize under $`G_{D_0}`$. Include the model on $`D_0`$ and its orbit name in the tag. If $`a`$ takes the model to the pulled-back data, store $`L a t_D`$, with $`L`$ the model stabilizer in $`G_{D_0}`$. Two identifications differ by an element of $`G_{D_0}`$, proving the orbit rule. The same construction applies to objects above any transitive family of locations. Keep explicit tags or rank them with a dictionary over an invariant family.

<a name="lem-oneatom"></a>

### Lemma 1.4

Under a subgroup $`B\le G`$ a single atom, including its location, can be canonized with one call to $`\mathcal D(G)`$.

**Proof.** For $`Lx`$ use $`L\times B`$ on $`x`$. The choice of representative disappears because the left factor is free. If $`y`$ is the answer, project its transporter to the second coordinate. This gives all maps to $`Ly`$, since an arbitrary left correction is allowed.

∎

One may thus re-encode atoms for a subgroup $`B`$ by taking the chosen images as new tags and the inverses of the returned transporters as the cosets from the new models. To add a location $`i`$ in a further $`G`$-set to a $`G`$-atom $`Lx`$, use the $`L`$-orbit of $`i^{x^{-1}}`$ in the tag. If $`j`$ is its least point and $`l\in L`$ carries $`j`$ to $`i^{x^{-1}}`$, the new coset is $`L_j lx`$.

## Combining many moving rows

<a name="thm-tables"></a>

### Theorem 1.5

For a table on $`r`$ indices under a subgroup of $`G\in\widehat{\Gamma}_d`$, with atoms represented in $`G`$, canonization reduces to at most $`(d!)^{O(1)}(r+2)^{O(1)}`$ calls to $`\mathcal D(G)`$. Other work costs $`F(d)N^{O(1)}`$.

**Proof.** We adapt the orbit calculations of [YCL, Lemmas 6.9, 6.16, 6.17 and Proposition 6.18](Sources.md#ycl). We store an orbit tag and a coset for each assembled object.

Work one orbit at a time under the residual group. In a transitive orbit choose a maximal chain of invariant partitions by block algorithms. Each internal block has primitive action of its setwise stabilizer on its children, by transport of any intermediate partition. Store the subtable on each block as an atom, upwards from the leaves. To do this, after putting a block in model coordinates, assemble its children under the block stabilizer using their previously stored tags and cosets. By Lemma [1.4](Tables.md#lem-oneatom) a restriction to a subgroup can use these same objects even if the new subgroup has more orbits. In particular no descendant needs to be rebuilt for a new trial. The number of blocks is linear in the number of indices.

Consider a primitive assembly with acting group $`H\le G`$ and primitive image of degree $`b\ge2`$. Fix a lifted chief series

```math
H=R_0\triangleright R_1\triangleright\cdots\triangleright R_s,\qquad F_i=R_{i-1}/R_i ,
```

ending at the kernel on these $`b`$ children. We have $`s\le3\log b`$ and $`\prod_{i:F_i\text{ abelian}}|F_i|\le b^4`$ by [YCL, Lemma 4.12](Sources.md#ycl). A visit at level $`j`$ has a table of $`t`$ indices under $`H`$, with index action through $`H/R_j`$. Initially $`t=b`$, $`j=s`$. The action on the payload may use all of $`H`$.

Build atoms for the orbits of $`R_i`$ from $`i=j`$ down to zero. At level $`j`$ the indices are singletons. For one $`R_{i-1}`$-orbit $`B`$ its children are its $`R_i`$-orbits. Normality makes both families invariant under $`H`$. In particular, the set of all maps from a model subtable to one occurrence is a coset in $`H`$. A parent with one child is immediate. If a child needs a model in the whole group, first move its parent to the chosen representative and use the model procedure with the parent stabilizer. The unique parent is recovered from the child location. In the other cases $`F_i`$ acts transitively on the children.

#### Abelian link.

For each possible anchor child $`C`$ of $`B`$ make the table

```math
Y_C(f)=(C^f,\text{atom at }C^f),\qquad f\in F_i.
```

The action on names is conjugation by $`H`$ and factors through $`H/R_{i-1}`$ by commutativity. The action on the payload retains the location of the child, even when many names encode that child. Append the name $`f`$ to the location of the atom by the rule following Lemma [1.4](Tables.md#lem-oneatom). The table over the entire $`F_i`$ transforms to the corresponding table anchored at $`C^h`$ under a shift by $`h\in H`$, since $`(C^f)^h=(C^h)^{h^{-1}fh}`$. Thus it can be canonized by a new visit at $`i-1`$ with the *same* $`H`$ and series.

Take the least winning table over the anchors. It determines the parent including its location by reading the child locations and removing repetitions. Every map to that parent attains the winning table for the pullback of its anchor at the identity. Hence combining tied cosets gives the full answer. If desired, bring the winning parent location back to the prescribed model location by one fixed transporter. The pullback argument applies equally to this last step.

#### Nonabelian link.

Write $`F_i=T^a`$ with simple factors permuted by $`H`$. Discard the factors acting trivially on the children of $`B`$. In the stabilizer of $`B`$ the remaining normal product has $`k\le3\log b`$ factors, still permuted by this stabilizer. For each subset $`J`$ of the $`k`$ names and each orbit $`O`$ of the subproduct on those children, store the data at $`(J,O)`$ as a single atom. Its location includes both $`J`$ and $`O`$. These locations are permuted since conjugation permutes the factors. There are at most $`2^k t`$ of them. Work upwards in $`|J|`$, starting with individual children. In this construction work in the stabilizer of the model parent $`B`$, using fixed identifications with each translate.

At a location with nonempty $`J`$ let $`D`$ be its stabilizer. Select a fixed $`i_0\in J`$ and let $`D_0`$ fix this name in $`D`$. The orbits of the product on $`J\setminus\{i_0\}`$ inside $`O`$ partition all of $`O`$. They are permuted by $`D_0`$. On this partition the $`i_0`$-factor induces a transitive normal group, since the whole $`J`$-product acts transitively and the other factors act trivially on parts. With more than one part this normal group is $`T`$. Its centralizer has order at most the number of parts by transitivity, hence at most $`|T|`$. Conjugation embeds the quotient by the centralizer in $`\operatorname{Aut}(T)`$, of order at most $`|T|^2`$ by two-generation [YCL, Chapter 4](Sources.md#ycl). The kernel $`Q`$ on the partition in $`D_0`$ therefore satisfies

```math
[D:Q]\le |J|\,|T|^3 \le |J|(d!)^3 .
```

Try its cosets in $`D`$. In each trial the remaining action fixes every part. Process the already stored atoms for these parts successively by Lemma [1.4](Tables.md#lem-oneatom), retaining the target stabilizer after each. The resulting data determine the whole located subtable. Minimize over the trials. This proves the induction and constructs the required model and all its maps. At the full set of factors there is one orbit. The subgroup trials are performed once per location, with no recursive descent to a smaller subset during a trial.

#### Accounting.

At the end of a visit the $`H`$-orbits have become atoms and can be read successively under residual subgroups by Lemma [1.4](Tables.md#lem-oneatom). A visit has at most $`st`$ parents and makes at most $`|F_i|`$ new visits per parent at an abelian link. More precisely a bound for total visits from $`j`$ is

```math
t^2 c_j,\qquad c_j=\prod_{i\le j,\ F_i\ {\rm abelian}}(1+|F_i|^3).
```

Indeed the extra visits at a link number at most $`t|F_i|`$ with $`|F_i|`$ rows each and earlier index $`i-1`$. Expand the product by its last selected term. Thus $`c_j\le b^{16}`$, and every visit has at most $`\max(b,b^4)`$ rows in the initial primitive assembly. The nonabelian cost per visit is at most $`(d!)^{O(1)}b^{O(1)}`$ operations on atoms, since $`2^k\le b^3`$. Each use of Lemma [1.4](Tables.md#lem-oneatom) stays in the original ambient group by lifting.

To keep encodings small, serialize a model by applying the winning map to the actual restriction of the input table, together with the location. Overlapping subsets of simple factors never enter that serialization as multiple copies. At abelian visits there are at most $`b^4`$ repetitions along a path by the product bound. At every return discard the expansion, retaining only the restriction and its coset. Generator lists are compressed on the original cover. This proves both bounds.

∎

## A polynomial number of requests with bounded top degree

<a name="thm-shorttables"></a>

### Theorem 1.6

In Theorem [1.5](Tables.md#thm-tables) one may instead make $`(r+d+2)^{O(1)}`$ requests, each either string canonization on $`q`$ points under $`U`$ or $`\mathcal D(G\wr U)`$, where $`U\le S_q`$ is an actual permutation image of a subgroup of the acting group and $`q\le(d+2)^{O(1)}`$. The case $`q=1`$ includes $`\mathcal D(G)`$. Other work is $`2^{O(\log^2(d+2))}N^{O(1)}`$. At an alternating simple link of natural degree $`v\ge7`$ all top degrees needed for that link are at most $`v`$.

**Proof.** We give the modifications to Theorem [1.5](Tables.md#thm-tables). First consider any short list of $`q`$ located atoms under $`H\le G`$. Let $`\tau`$ be the row action. Canonize the string of orbit tags under $`\tau(H)`$, lift to $`H`$, apply a winning representative and write $`H'`$ for the stabilizer of the chosen string. Write the current atoms as $`L_i x_i`$. The $`L_i`$ are constant on the row orbits of $`H'`$ since their models agree there. In $`G\wr U`$ with $`U=\tau(H')`$ use the two-sided problem on $`((x_i)_i,1)`$ with paired subgroup

```math
\left\{\left(((l_i)_i,\tau(h)),((h)_i,\tau(h))\right): h\in H',\quad l_i\in L_i\right\}.
```

This is a subgroup generated by the independent left factors and the diagonal lifts of generators of $`H'`$. With the convention that the base coordinate at $`i`$ acts before the row permutation, the output has trivial top and coordinate $`l_i^{-1}x_i h`$ at $`i^{\tau(h)}`$. Thus input representatives do not matter. Project the answer to $`h`$ on the right. Every map taking the list to the chosen list lifts, by the independent left corrections, to a pair taking the tuple to the exact chosen representative. In particular no independent motion on the right has been admitted.

For a section $`J/M`$ of $`G`$ in the base, lift through $`J\wr U\longrightarrow (J/M)\wr U`$ with kernel $`M^q`$ by the two-sided lifting rule. This uses the subgroup $`J\wr U`$ of $`G\wr U`$. Throughout, row images, subgroup trials and point stabilizers are taken with full preimages in the group currently acting on the atoms.

#### Reduction to one simple row image.

At a nonabelian link retain the subset construction and the choice of $`i_0`$ in Theorem [1.5](Tables.md#thm-tables). Try first the at most $`|J|`$ cosets of $`D_0`$ in $`D`$. A single part requires only Lemma [1.4](Tables.md#lem-oneatom). For $`t>1`$ parts the image $`Y`$ of $`D_0`$ on them contains the transitive normal simple group $`T`$. As in [YCL, (6.25)](Sources.md#ycl),

```math
[Y:T]\le t\,|\operatorname{Out}(T)| \le 3t\log d.
```

Indeed the centralizer is semiregular and the conjugation image contains the inner automorphisms. Use coset trials for the inverse image of $`T`$. Denote this inverse image by $`H`$. The row action is now the right coset action on $`M\backslash T`$ for a point stabilizer $`M\le T`$. It still has the original kernel acting on the payload.

For $`T`$ outside the alternating family of degrees at least seven, use [YCL, Lemma 4.11 and Theorem 6.15](Sources.md#ycl). The simple group has order $`2^{O(\log^2(d+2))}`$, and the chain there from $`T`$ down to a subgroup $`B\le M`$ has consecutive indices at most $`d^{O(1)}`$ and total index $`t^{O(1)}`$. The tree of right cosets has leaves $`B\gamma`$ mapping onto the rows $`M\gamma`$. Copy the atom at each row to every leaf above it, adjoining its leaf location. This is an injective equivariant encoding. Assemble upwards with the short list procedure on each set of children, using the stabilizer of the model node. The strict chain gives at most twice as many nodes as leaves. Reading back one copy of each row loses no condition since the copies were moved by a single element of $`H`$. Constructing the chain uses only local work polynomial in $`|T|`$ and the input length.

#### Alternating rows as restrictions of permutations.

Suppose $`T=\operatorname{Alt}(E)`$, $`v=|E|\ge7`$, in its natural identification from [YCL, Proposition 4.18](Sources.md#ycl). In particular $`v\le d`$. By [YCL, Lemma 6.10](Sources.md#ycl) choose an $`M`$-invariant $`X\subseteq E`$ with $`\operatorname{Alt}(X)\le M`$ and $`|E\setminus X|=O(1+\log t)`$. Use the pointwise action off $`X`$ for this copy of $`\operatorname{Alt}(X)`$. The label

```math
\{(m\gamma)|_{E\setminus X}:m\in M\}
```

determines $`M\gamma`$. Indeed the pointwise stabilizer of $`E\setminus X`$ in $`T`$ is contained in $`M`$. These labels move by postcomposition. The following canonical version of [YCL, Lemmas 6.3–6.4](Sources.md#ycl) suffices.

At a stage the acting subgroup permutes a fixed set of $`n`$ distinct labels on a domain $`D'=C\sqcup A\subseteq E`$. Each label consists of all the injections $`m\gamma|_{D'}`$ with $`m`$ in a common permutation group $`R`$ on $`D'`$ preserving $`C,A`$, where the notation means first applying $`m`$ on $`D'`$, then $`\gamma`$ on $`E`$. Its representative $`\gamma`$ may vary with the label. All labels have the same restriction as sets of injections on $`C`$. Initially take $`C=\varnothing`$, $`A=E\setminus X`$, and the induced group of $`M`$ there. The active set is $`A`$. All index constructions below depend only on these fixed labels, and never on the payload. A label is represented by generators and one injection. Two labels agree precisely when their image sets agree and the change of injection belongs to $`R`$. This tests sameness and postcomposition by any generator without expanding $`R`$.

If there is one label, use Lemma [1.4](Tables.md#lem-oneatom). If $`A`$ is empty, common restriction already implies this case. For $`|A|=1`$ the sole active point is fixed by $`R`$. Its image determines the label because the restriction on $`C`$ is common. The short list procedure therefore applies with at most $`v`$ rows.

If $`R`$ is intransitive on $`A`$, decompose $`A=A_1\sqcup A_2`$ into two nonempty invariant sets. Group labels by their restrictions to $`C\cup A_1`$. In each class the problem has common domain $`C\cup A_1`$ and active set $`A_2`$. Construct an atom for the class by moving it to its model class and solving there under the model class stabilizer. The set of classes is invariant under the acting group because restriction commutes with postcomposition. The class atoms now form a table of distinct restricted labels, with the induced group of $`R`$ on $`C\cup A_1`$, common domain $`C`$ and active set $`A_1`$. Solve this table. The stored atoms give exactly the images of all underlying rows.

In the remaining case $`R`$ is transitive on $`A`$ and $`a=|A|\ge2`$. Let $`R'`$ stabilize a fixed $`\lfloor a/2\rfloor`$-subset of $`A`$ setwise in $`R`$, and put

```math
I=[R:R']\le2^a,\qquad J=[R^C:(R')^C]\le I ,
```

where the superscripts denote induced actions. Split each label into its $`I`$ fragments by the cosets $`R'm`$ in $`R`$. They are distinct within and across labels since injections distinguish precompositions and the original labels are disjoint. On $`C`$ these fragments have $`J`$ distinct restrictions, the same family for each label. Indeed they partition the common restriction into orbits under precomposition by $`(R')^C`$. Each value occurs $`I/J`$ times per label, by taking the inverse images of the cosets on $`C`$.

Postcomposition permutes all fragments and the $`J`$ restrictions. Fix one target restriction and try the cosets of its stabilizer in the acting group, at most $`J`$ trials. In a trial first apply the representative to the entire parent table. Retain only the fragments with this fixed target restriction. Under its stabilizer they form an invariant list of $`nI/J`$ labels for $`R'`$, still with active set $`A`$. At each fragment put its parent atom with the fragment location adjoined. Every parent occurs at least once. This encoding into a fixed list is equivariant for the stabilizer and injective by deletion of repetitions. Canonize that list recursively, decode, and compare the parent tables over the trials. All maps to a winning parent table in any one trial also give the same fragment table there. Thus the subgroup trial rule retains the complete transporter. There is no assumption of transitivity on the $`J`$ restrictions.

For precision, let $`w`$ be the largest $`R`$-orbit size on $`A`$, with $`w=0`$ for the empty set. The number of recursion nodes is bounded by

```math
n\,2^{6w}(2|A|-1)
```

for nonempty $`A`$. In a grouping step the class sizes sum to $`n`$, the number of classes is at most $`n`$, and neither new largest orbit grows. The two multipliers $`2|A_i|-1`$ sum to $`2|A|-2`$. In a fragment step the sum of child list sizes is at most $`nI`$ and $`w=a`$ drops to at most $`\lceil a/2\rceil`$. The ratio of the sum of the child bounds to the parent bound is at most $`2^{a-6\lfloor a/2\rfloor}\le1/2`$. This proves the estimate by induction and bounds the number of requests by $`t^{O(1)}`$. The total expansion of list length on a path is at most the product of the splitting indices, bounded by $`2^{O(1+\log t)}`$ since the successive transitive sizes at least halve up to rounding. Generate fragments by subset orbits and lifts, and group by the injection tests above. Store each completed model as the actual transported restriction, dropping auxiliary repetitions at return. Thus the lists have polynomial length and no factorial enumeration occurs.

Finally the numbers of visits, subset locations, and trials outside the simple row calculation are polynomial in $`r+d+2`$ as in Theorem [1.5](Tables.md#thm-tables). Every short list returns an atom on the original group, so no wreath product from a descendant enters the base of another request. The ordinary group operations and simple group constructions have the stated local cost.

∎

[Next proof](Mixed.md)
