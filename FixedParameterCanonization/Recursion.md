[Proof index](README.md) · [Sources](Sources.md)

<a name="sec-cut"></a>

# 5.1 · The recursive cut

We now bound the cost for all faithful requests. The cut is that of [YCL, Lemma 12.5](Sources.md#ycl). We use the same cut for the two-sided problem and for strings. The reduction within a cut must find only one proper equivariant restriction at a time. This requirement is important because there can be many layers above the identity subgroup.

## A partition and the initial table

Let $`J\le S_s`$ belong to $`\widehat{\Gamma}_d`$, $`s\ge2`$. Put $`x_s=\log(s+2)`$. In each orbit use a hierarchy of invariant blocks with primitive local actions, stopping when a block has at most $`s^{2/3}`$ points. Let $`\mathcal B`$ be the terminal blocks, $`P_*`$ the image on them, and $`L_\alpha`$ the image on $`\alpha`$ of its setwise stabilizer. Then

<a name="eq-cut"></a>

**(5.2)**

```math
\log|P_*|\le s^{1/3}(d+x_s)^{O(1)},\qquad \deg L_\alpha\le s^{2/3},\qquad \log|L_\alpha|\le s^{2/3} x_s .
```

Indeed there are fewer than $`s^{1/3}`$ internal nodes at a depth, and at most $`1+\log s`$ depths since every child has at most half the size of its parent. At each internal node the primitive image has log order at most $`14(2+d\log d)x_s`$ by [YCL, Lemma 4.12](Sources.md#ycl). Multiply these bounds on the orders by fixing levels in succession.

For a string, the original group of moves is $`J`$, and on $`\alpha`$ we take the substring. For $`\mathcal D(J)`$ canonize the image on the blocks first, by Lemma [3.3](Affine.md#lem-faithful) on $`P_*`$. Translate the element as in the fiber rule using a fixed lift in $`J`$. We are left with a block-preserving permutation $`z`$, moved by a subgroup of $`J^2`$ whose two projections agree on the block system. Take $`z|_\alpha`$ as the object at $`\alpha`$. A move sending $`\alpha`$ to $`\beta`$ carries this object by the two corresponding block bijections, one acting inversely on the left. Thus it is a genuine action on a family of fibers. In both cases the whole table determines the remaining input.

Write $`\widetilde G`$ for the current group of moves. At any restart it can be a subgroup of the initial one. To represent the objects as atoms use the model block procedure of Section [1.1](Tables.md#sec-table). A block stabilizer gives a faithful string request on its induced group or a request $`\mathcal D(L_\alpha)`$ for the corresponding subgroup of pairs. In the second case the object is in $`L_\alpha`$ because $`z\in J`$ preserves each block. This uses at most $`s`$ requests of degree at most $`s^{2/3}`$ per start. The locations, stabilizers and transported data are retained in the original domains.

Let $`K_0`$ be the kernel of the block action in $`\widetilde G`$, and $`P=\widetilde G/K_0\le P_*`$. Let $`F_\alpha`$ be the kernel in $`K_0`$ on $`\alpha`$, using both copies for pairs. These subgroups intersect trivially and are permuted by conjugation according to the blocks. We have $`M_\alpha=|L_\alpha|^2`$ as a bound on $`|K_0/F_\alpha|`$ in both cases. The image of the stabilizer $`\widetilde G_\alpha`$ on $`P`$ and the one or two local coordinates gives an embedding

<a name="eq-localprod"></a>

**(5.3)**

```math
\widetilde G_\alpha/F_\alpha\ \hookrightarrow\ P\times L_\alpha^e,\qquad e\in\{1,2\}.
```

Within this start descend through groups $`G=\widetilde G/R`$, $`K=K_0/R`$, where $`R\triangleleft\widetilde G`$ and $`R\le K_0`$. The rows $`I`$ of the current table move through $`P`$, which is unchanged. The first table has the original blocks as rows. A descent is made only on a nonfixed table whose equivariant restrictions pull back to the current problem. Consequently any proper restriction found at any depth pulls back to a proper restriction at the start. A table is fixed exactly when its atoms agree after applying each generator. A fixed initial table needs no more work. If $`K=1`$, Theorem [1.5](Tables.md#thm-tables) and Lemma [3.3](Affine.md#lem-faithful) on $`P`$ solve the current table. If $`K\ne1`$ has trivial solvable radical use Lemma [4.2](Links.md#lem-nonab). We treat the remaining possibility next.

<a name="sec-abelian"></a>

## 5.4 · Abelian layers with moving rows

Suppose the solvable radical of $`K`$ is nontrivial. Choose a minimal nontrivial normal subgroup $`S`$ of $`G`$ within it. It is elementary abelian of characteristic $`p\le d`$. First replace the atoms by their separate $`S`$-orbits as in Section [4.1](Links.md#sec-nonab). If the projected table is not fixed, descend on it to $`G/S`$ and stop this step. Otherwise the orbit of the individual atom at every row is now a fixed set in our coordinates. We may choose an origin $`o_i`$ in each such set by least lifts of the expanded cosets. The origins need not be attainable together.

Write $`J_i=\Stab_S(o_i)`$. The atom at $`i`$ has a unique coordinate in $`S/J_i`$. We obtain a vector $`v`$ in

```math
U=\bigoplus_{i\in I}S/J_i,\qquad W=U/\delta(S),\qquad \delta(s)=(s+J_i)_{i\in I}.
```

All coordinates and their lifts can be found by projection of cosets and linear algebra. In row $`i^g`$ the new coordinate is the conjugate under $`g`$ of the old one, plus the coordinate of $`o_i^g`$ relative to $`o_{i^g}`$. Indeed $`o_i^{sg}=(o_i^g)^{g^{-1}sg}`$. Since $`S`$ is abelian, the stabilizer is the same everywhere within a row orbit under $`S`$. The transitions are therefore well defined and compose. The action of $`S`$ consists precisely of the translations by $`\delta(S)`$, so $`W`$ has an affine action of $`\bar G=G/S`$. Put $`\bar K=K/S`$.

The linear part has a permutation source of degree at most $`2s|I|`$ by [YCL, Lemma 10.3](Sources.md#ycl). Indeed take $`|I|`$ copies of the original domain of $`\widetilde G`$. The preimage $`E`$ of $`S`$ acts independently on these copies, while $`\widetilde G`$ acts diagonally and moves the copies with the rows. Conjugation on $`E^I/R^I`$ gives exactly the moving sum of copies of $`S`$. Take the indicated successive quotients. The empty table has already been dealt with.

If $`v+\delta(S)`$ is fixed, choose the echelon representative of this class, reach it by a simultaneous translation and recover all maps by self-comparison of the original atoms. This finishes the current table. Otherwise we need only a proper restriction. We describe the choice carefully, since a choice of coordinates depending on the input vector could lose canonicity.

#### Retaining a moving factor.

At a reducible stage choose a proper nonzero invariant subspace. If the projected point is moved by the group, retain just this quotient. If it is fixed, work in its fiber with an origin chosen from the fixed quotient value by linear elimination. The acting group is unchanged. Iterate to obtain a simple module $`V`$ with a moving point $`w`$ in an affine action $`z\mapsto z\rho(g)+c(g)`$. All retained points are equivariant functions of the original one, with any preceding fixed values identical over the input orbit. The source is inherited.

Let $`Z=\bar K\cap\ker\rho`$. If its translations are nonzero, they fill $`V`$ by simplicity and normality. Send $`w`$ to zero and recover the stabilizer by correcting lifts of generators, exactly as in Lemma [3.2](Affine.md#lem-affine). This yields a proper restriction. Otherwise put $`M=\rho(\bar K)`$. If $`M=1`$, use Lemma [3.2](Affine.md#lem-affine) in $`P`$, implementing its requests by lifting to $`P`$. In the remaining case $`M\ne1`$, and $`c|_{\bar K}`$ factors through $`M`$.

#### Projection back to blocks.

Let $`M_\alpha'`$ denote the image of $`F_\alpha`$ in $`M`$. Use the projection $`\Pi_\alpha`$ onto $`V^{M_\alpha'}`$ along $`[V,M_\alpha']`$, the span of all differences. We need

```math
\bigcap_\alpha\ker\Pi_\alpha=0,\qquad \Pi_\alpha\rho(g)=\rho(g)\Pi_{\alpha^g},\qquad c(f)\Pi_\alpha=0 \quad (f\text{ from }F_\alpha).
```

Here the last offset is evaluated after mapping into $`\bar G`$. These are [YCL, Lemma 10.6](Sources.md#ycl). We recall the proof. Restriction of a simple module to a normal subgroup is semisimple by taking translates of a simple submodule. Apply this first to $`M`$ and then to its normal subgroups $`M_\alpha'`$. The indicated direct sums exist, are preserved by $`M`$, and are transported by conjugation. Filter $`E`$ by intersecting successively with the $`F_\alpha`$ until reaching the identity. Each successive factor is centralized by the corresponding $`F_\alpha`$ by normality in $`K_0`$. Passing to $`E/R`$, to copies and then to the linear subquotient shows that every simple $`M`$-constituent is trivial on some $`M_\alpha'`$, since $`K_0`$ does not move rows. Every simple submodule of $`V|_M`$ is therefore fixed pointwise by at least one $`M_\alpha'`$. The common kernel is $`M`$-stable, so is zero.

For a minimal normal subgroup $`D`$ of $`M`$, either $`D\le M_\alpha'`$ or it commutes with $`M_\alpha'`$. In the first case it fixes the projected offset. In the second compare the cocycle in the two orders of a product of commuting elements, using that the offsets on $`\bar K`$ descend to $`M`$. The difference at $`d'\in D`$ of the projected offset of $`f`$ is the projection of $`c(d')(\rho(f)-1)`$, hence zero, with $`c(d')`$ read on $`M`$. The socle of $`M`$ is nontrivial and normal in the linear image of $`\bar G`$, so its fixed space is zero by simplicity and faithfulness of that image. This proves the last identity.

Consequently the list $`w\Pi_\alpha`$ over all original blocks is injective in $`w`$ and moves by

```math
z\longmapsto z\rho(g)+c(g)\Pi_{\alpha^g} \quad (z\in V^{M_\alpha'}).
```

For a fixed block its stabilizer action factors through [5.3](Recursion.md#eq-localprod). The module there is a restriction followed by an invariant subspace and taking an acting image, so still has a permutation source. Canonize the individual vectors at model blocks by Lemma [3.2](Affine.md#lem-affine) in this joint image. Their located cosets in $`\bar G`$ are obtained by lifting to $`\widetilde G_\alpha`$ and projecting back, with the denominator acting trivially. We have produced a nonfixed table over $`G/S`$ on the original blocks. Descend once on that table and stop. This proves the required reduction also in the abelian case.

## Number and size of the requests

<a name="thm-faithcost"></a>

### Theorem 5.5

Both kinds of faithful request of degree $`s`$ have a deterministic solution in $`F(d)(s+2)^{O(1)}`$ bit operations on compressed inputs.

**Proof.** A local table in Lemma [4.2](Links.md#lem-nonab) uses only $`\mathcal D(H_D)`$ by Theorem [1.5](Tables.md#thm-tables). The joint embedding there allows the first projection to be dealt with by Lemma [3.3](Affine.md#lem-faithful) on $`P`$, and the second by a faithful request on $`Y_D`$. The same rule applies to the section requests from Lemma [3.2](Affine.md#lem-affine) in [5.3](Recursion.md#eq-localprod) with at most two local domains of degree $`s^{2/3}`$. In both uses we first lift sections to the indicated joint group. For the second projection one always takes the actual projected ambient group. A nonfaithful action on the second domain alone causes no loss since the two projections together are injective. These substitutions and [5.2](Recursion.md#eq-cut) bound every proposed degree by

<a name="eq-proposals"></a>

**(5.6)**

```math
s^{2/3}(d+x_s)^{C}
```

for an absolute $`C`$. In particular the exponent two in Lemma [3.3](Affine.md#lem-faithful) is applied to the log order of the block action only.

At most $`1+2\log(s!)`$ groups occur in one descent, since each step removes a nontrivial normal subgroup. The row count stays at most $`s+2\log(s!)`$ by the two descent rules. Store orbit tags as ranks with their dictionaries at the calling level, and actions and subgroups on the fixed original cover. The linear spaces for one descent have dimensions at most the row count times $`2\log(s!)`$, with source degrees at most $`2s|I|`$. The local objects of Lemma [4.2](Links.md#lem-nonab) have polynomially many positions. Only the newly chosen table passes to the next depth, without earlier diagrams or vector spaces. Thus all inputs at descent steps have polynomial length in $`s+d+2`$. A proper restriction found at the end pulls back and gives one restart. The number of restarts is also at most $`2\log(s!)`$. Each starts afresh with the actual string or block bijections. In particular an atom table from an intermediate group never has to be canonized again under an arbitrary new subgroup of the large group at that depth.

The local reductions are composed a bounded number of times. Their work and their total number of proposed requests are at most $`2^{(d+2)^{C_1}}(s+2)^{C_1}`$ for an absolute $`C_1`$. Each proposal is freshly compressed. The length of a temporary record does not enter the next recursive degree. The preliminary and final group operations are included in this bound.

Recurse on proposals of degree at most $`s^{3/4}`$, handling degree at most one directly. If a proposed degree is larger, [5.6](Recursion.md#eq-proposals) gives

```math
\tfrac1{12}\log s \le C\log(d+x_s).
```

Since $`\log(d+x_s)\le\log(d+2)+\log(1+x_s)`$, this forces $`s\le(d+2)^{O(1)}`$, and the proposed degree is also polynomial in $`d+2`$. Solve it directly by enumerating group elements. This costs $`F(d)`$ per proposal. No numerical knowledge of $`C`$ is needed for the decision. All recursive degrees strictly decrease.

Along a path the sum of the binary logarithms of nontrivial degrees is at most $`4\log s`$, and the path length at most $`O(1+\log\log(s+2))`$. Bounding the tree by the maximum product of branching bounds along a path, including local work as terminal children, gives log cost at most

```math
O(\log(s+2))+(d+2)^{O(1)}(1+\log\log(s+2)).
```

For $`A\ge1`$ and $`X\ge1`$, $`A\log X=O(A^2+X)`$ by $`\log X=O(\sqrt X)`$. This absorbs the repeated parameter factors into $`F(d)(s+2)^{O(1)}`$. Theorem [5.5](Recursion.md#thm-faithcost) follows.

∎

<a name="sec-fast"></a>

# 5.7 · An absolute polynomial exponent and a sharper parameter

<a name="thm-fast"></a>

### Theorem 5.8

For $`J\le S_s`$ in $`\widehat{\Gamma}_d`$, ordinary strings and $`\mathcal D(J)`$ admit deterministic canonical images with all maps in

```math
2^{O(d\log(d+2))}(s+2)^{O(1)}
```

time after compression. If $`a\ge5`$ bounds the degrees of all alternating simple sections of $`J`$, another bound is

```math
2^{O(a\log(a+2)+\log^6(d+2))}(s+2)^{O(1)}.
```

In both cases the only local operation whose proved upper bound may exceed $`2^{O(\log^2(d+2))}N^{O(1)}`$ in the reduction is canonizing the individual coordinate vectors in Lemma [2.2](Mixed.md#lem-mixed). A deterministic algorithm with this latter cost for those vectors, with all maps under any given subgroup of the label stabilizer, would give the same cost for strings and two-sided actions.

**Proof.** Use the cut of Theorem [5.5](Recursion.md#thm-faithcost) with the following changes. In every use of Theorem [1.5](Tables.md#thm-tables) external to the homogeneous entry algorithm use Theorem [1.6](Tables.md#thm-shorttables). This includes both the local tables in the nonabelian reduction and the tables on linear summands and tensor labels. The only new calls are small strings and $`\mathcal D(J_0\wr U)`$ in place of $`\mathcal D(J_0)`$, with $`q=\deg U\le(d+2)^{O(1)}`$. The number of calls is polynomial in the row count and $`d+2`$. In particular the chain construction at a nonalternating link is local work. Its full multiplication table is never passed as a recursive permutation domain.

#### Offsets without factorial work.

In the nonprincipal case of Lemma [3.2](Affine.md#lem-affine) retain enumeration for nonalternating simple factors and the bounded exceptions, by [YCL, Lemma 4.11](Sources.md#ycl). For $`T_i=\operatorname{Alt}(v)`$, $`v\ge7`$, use the displacements of [YCL, Lemma 7.38](Sources.md#ycl). Replace a point $`x`$ in the affine summand by the list

```math
D_x(t)=x^t-x,\qquad t\text{ a three-cycle}.
```

Differences move by the linear action, with the labels moving by conjugation. Equal lists imply that the difference of the points is fixed by $`T_i`$, hence zero by [YCL, Proposition 7.37](Sources.md#ycl). To store a displacement canonize it first in the simple linear action of the whole summand stabilizer, then attach the three-cycle location by the rule after Lemma [1.4](Tables.md#lem-oneatom). This order uses only the linear case of the affine lemma. The list has at most $`v^3`$ rows. The new tables use a bounded number of successive reductions, and their base groups lift to the same faithful simple image $`\Lambda`$ as in Lemma [3.2](Affine.md#lem-affine). Thus no recursive affine application to a smaller but almost equally large module has been introduced.

#### Bounding all expanded domains.

The following three observations cover all uses of a short wreath. First, if $`J_0`$ embeds in $`P\times L`$, its wreath embeds in $`(P\wr U)\times(L\wr U)`$ by retaining the same top in both. Use the two projections in succession with all fibers retained. Take a dummy point on an empty domain if necessary. A local permutation domain of degree $`y`$ now has degree at most $`q(y+1)`$. For the block projection we use

```math
\log|P\wr U|\le q\log|P|+q\log(q+1).
```

This is still at most $`s^{1/3}(d+\log(s+2))^{O(1)}`$. The section lifting rule works coordinate by coordinate with the same top. At the terminal case $`K=1`$ this argument just uses the block projection.

Second, apply the proof of Lemma [3.3](Affine.md#lem-faithful) to any such small log order group. It remains to check the new calls $`\mathcal D(\Lambda\wr U)`$ arising inside that proof. With $`b`$ summands of dimension $`u`$ in the lemma, we now have $`bq`$ summands with the identical model $`J`$ and normal groups $`A\le C`$. Use the action on summand indices and the same $`C`$-kernel domains on each summand, in the actual image of $`\Lambda\wr U`$. The residual tuples lie in $`C^{bq}`$. The marked tuples modulo the cyclic subgroups and then on their prime layers use $`bq`$ copies in place of $`b`$ copies. Keep the actual paired subgroup at every step, choosing the lift in $`\Lambda\wr U`$. Each degree is at most $`q`$ times the previous bound up to the dummy points. No further table call is made inside this conversion.

Third, every short tag string is already a faithful request of degree polynomial in $`d+2`$. The degree estimate [5.6](Recursion.md#eq-proposals) follows with another absolute constant. The groups in every faithful request still have the required simple sections. Indeed the top is an image of a subgroup from the preceding problem. A simple section of a group extension comes from the kernel or the quotient, by examining the image of the kernel intersection in a simple quotient of a subgroup. This also preserves the extra alternating degree bound. The estimates use the nonabelian link domains on the actual conjugation images throughout.

#### Closing the recursion.

The row, dimension, descent and restart bounds of Theorem [5.5](Recursion.md#thm-faithcost) are unchanged. Each node now proposes at most $`(s+d+2)^{O(1)}`$ faithful requests. All group calls outside entry canonization have local cost $`2^{O(\log^2(d+2))}(s+2)^{O(1)}`$. The input lengths to the entry routine are at most this large, by the coordinate construction. Only the returned vector and compressed coset are used by its caller. The number and degrees of requests do not depend on the time spent obtaining them.

For a proposal above $`s^{3/4}`$ we proved that the degree is polynomial in $`d+2`$. Use [Liston, Theorem 2](Sources.md#liston) on the string or on the indicator of the graph of the permutation on the square of its domain. In the latter case $`(i,i^x)^{(a,b)}=(i^a,(i^a)^{a^{-1}xb})`$. Thus the full paired transporter is recovered by lifting, in $`2^{O(\log^2(d+2))}`$ time on compressed data. For all other calls the log of the product of the branching bounds along a path is at most

```math
O\big(\log(s+2)+\log(d+2)(1+\log\log(s+2))\big) =O(\log(s+2)+\log^2(d+2)).
```

The last estimate follows from $`\log x=O(\sqrt x)`$ and the arithmetic-geometric mean inequality. Padding the branching tree by terminal leaves or induction on remaining height gives this same bound for the log of the node count, including internal nodes by adding one leaf per node. Consequently local work is charged just once times this count. This proves the first estimate using Section [2.5](Mixed.md#sec-move), and proves the stated implication for a faster entry algorithm.

Finally, the position image at a homogeneous entry is a section of the acting group. In Lemma [2.4](Mixed.md#lem-weighted-partition) use $`a`$ instead of $`d`$ in the tree cut, since a node of arity greater than $`a`$ cannot contain the alternating group. Keep the original local log order bound $`O(R^2)`$ and use the last-piece cost $`O(a\log(a+2)+R^2)`$. The resulting mixed cost has exponent $`O(W+u+a\log(a+2)+R^6)`$, where $`R^6=O(\log^6(d+2)+u)`$. Apply the coordinate estimates and the same tree count to obtain the second bound.

∎

#### From binary strings to colors.

Process the indicators of the color classes in order, using the current stabilizer and applying each winning permutation to the whole string. There are at most $`s`$ nonempty colors and the class of groups is closed under subgroups. Thus the same transfer holds starting with binary strings alone.

#### Convention for the remaining reductions.

From here on $`F(t)`$ denotes a nondecreasing time factor for ordinary strings in $`\widehat\Gamma_t`$, enlarged to include $`2^{O(\log^2(t+2))}`$ and fixed polynomial powers whenever used in upper bounds. One may take $`F(t)=2^{O(t\log(t+2))}`$ by Theorem [5.8](Recursion.md#thm-fast). If strings are available at the smaller rate $`2^{O(\log^2(t+2))}`$, all the following results hold with that rate as well. The latter is an implication.

[Next proof](Subsets.md)
