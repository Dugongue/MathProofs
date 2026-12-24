[Proof index](README.md) · [Sources](Sources.md)

<a name="sec-affine"></a>

# 3.1 · Affine actions and small permutation images

A permutation source on $`a`$ points means the following, as in [YCL, Definition 7.14](Sources.md#ycl). Start with the conjugation module of an elementary abelian normal section $`A/B`$ of a subgroup of $`S_a`$, both terms normal in that subgroup. Allow restrictions to subgroups, passage to acting images, module subquotients, finite direct sums of copies and scalar changes. The parameter $`a`$ is unchanged. We use this hypothesis only for the estimates in Lemma [2.2](Mixed.md#lem-mixed).

<a name="lem-affine"></a>

### Lemma 3.2

Let $`H\in\widehat{\Gamma}_d`$ act affinely on a vector space of prime-field dimension $`m`$ by explicit maps

```math
v^g=v\rho(g)+c(g),\qquad c(gh)=c(g)\rho(h)+c(h).
```

Suppose the linear part has a permutation source of degree $`a`$, counted in the input. Canonization with all maps reduces to $`F(d)(m+2)^{O(1)}`$ requests for $`\mathcal D`$ on sections of $`H`$, in $`F(d)N^{O(1)}`$ other work. Every request may use as its ambient group a faithful simple linear image of a subgroup of $`H`$ of dimension at most $`m`$, where simple refers to the module.

**Proof.** Restrict scalars to the prime field. For a reducible linear part choose a simple quotient, canonize the projected vector, and take all maps to the resulting class. On that affine fiber choose the first lift by fixed linear elimination, subtract it, and continue in the kernel space under the image stabilizer with the newly induced offsets. Recompute a simple quotient for the restricted group. The simple dimensions charged sum to $`m`$. Identifications here depend only on the fixed action and previously canonical data.

At a simple stage the linear kernel acts by translations. Its displacement image is a submodule by conjugation. If it is nonzero it is the entire space, and the vector can be sent to zero by prime-field elimination. To compute all maps, lift the generators of the linear image, correct each on the right by a translation fixing the chosen target after this move, and include the kernel of displacement on the linear kernel. This last kernel is computed one additive coordinate at a time, with $`p`$ points for a prime coordinate. If the displacement image is zero, factor through the faithful linear image $`\Lambda`$ and lift back at exit.

If the affine action has a fixed point, find one by linear equations and use it as origin. Otherwise use [YCL, Lemma 7.35 and Proposition 7.37](Sources.md#ycl). In this case the unique minimal normal subgroup is a product of nonabelian simple groups $`T_i`$, and the simple module splits into a transitively permuted direct sum of spaces $`V_i`$. The affine action between these summands is

```math
(i,v)^g=(i^g,v\rho(g)+c(g)_{i^g}).
```

It composes by the cocycle identity. The stabilizer of $`i`$ acts on the affine summand through a subgroup of $`\operatorname{Aut}(T_i)`$. This is exactly the nonprincipal case of the cited proposition, since a principal cocycle is equivalent to a fixed point. Enumerate that image with lifts, of order at most $`(d!)^2`$, and choose a canonical vector at a model summand. The procedure for storing located objects gives a table of at most $`m`$ atoms over $`\Lambda`$. Canonize the table by Theorem [1.5](Tables.md#thm-tables). Its entries recover the vector. This takes the indicated number of requests.

For the linear case, take the endomorphism field and split by nonscalar centers along a chief series as in [YCL, Lemma 7.6](Sources.md#ycl). We recall the argument to specify the covariance. The algebra of a normal subgroup is semisimple on a simple module, since translates of a simple submodule span. Over the endomorphism field the module is absolutely simple, by the full matrix algebra description of its acting algebra. A nonscalar center splits over a finite extension into $`z>1`$ primitive idempotents, giving $`z`$ equal-dimensional summands permuted transitively. The needed extension degree is at most $`z`$, since the center is a product of isomorphic finite fields. The stabilizer acts absolutely simply on each summand, since a proper submodule over an algebraic closure could be transported and summed to contradict absolute simplicity. Choose the further splittings on a single representative and transport them to its siblings. This makes the descendants a permuted family independent of the choice of move between the siblings, as the stabilizer preserves the splitting. At each split the dimension falls by $`z`$ and the field degree increases by at most $`z`$.

The leaves are homogeneous in the sense of Lemma [2.2](Mixed.md#lem-mixed). On each representative leaf canonize its fourth-power table under its stabilizer. Form the atoms at the individual labels using the entry procedure of that lemma for the label stabilizer. Theorem [1.5](Tables.md#thm-tables) gives a canonical table and the full group of maps to it. The last part of Lemma [2.2](Mixed.md#lem-mixed) then gives a canonical leaf vector. Use the resulting located atoms to canonize the list of leaf vectors under $`\Lambda`$ by one further application of Theorem [1.5](Tables.md#thm-tables). Scalar extension followed by all projections is injective. Applying the returned transporter to the original vector recovers the answer over the original field. The number of leaves is at most $`m`$ and the total number of labels is polynomial in $`m+2`$. The actions used in table calls are subgroups of $`\Lambda`$, or images for which the lifting rule applies. Thus all calls can be made on $`\Lambda`$. This proves the lemma.

∎

## Separating the order of the ambient group from its degree

A *faithful request of degree $`s`$* in the remainder of the proof is either $`\mathcal D(J)`$ for $`J\le S_s`$ in $`\widehat{\Gamma}_d`$, or ordinary string canonization for such a $`J`$ on the $`s`$ points. Groups and paired subgroups use compressed generators, and colors are replaced by ranks in the ordered palette, restored upon return. A request has length polynomial in $`s+2`$.

<a name="lem-faithful"></a>

### Lemma 3.3

For a permutation quotient $`P\in\widehat{\Gamma}_d`$, set $`l=\lceil\log|P|\rceil`$. The problem $`\mathcal D(P)`$ reduces to $`F(d)(l+2)^{O(1)}`$ faithful requests of degrees at most

```math
(1+l)^2(d+2)^{O(1)}.
```

Other work costs $`F(d)N^{O(1)}`$.

**Proof.** We give the canonical counterpart of [YCL, Lemmas 11.5–11.7 and 12.3](Sources.md#ycl). First note a general fiber rule. Suppose a two-sided action on $`x`$ has been canonized modulo a normal subgroup $`D`$. Choose a fixed lift $`x_0`$ of the canonical quotient element and write the shifted element $`x_0 z`$. For a surviving pair $`(a,b)`$, the action on $`z\in D`$ is

```math
z\longmapsto (x_0^{-1}a x_0)^{-1}z b .
```

Both multipliers induce the same element modulo $`D`$. The formula descends modulo any smaller ambient normal subgroup in $`D`$. Thus on an abelian layer it gives an affine action, with linear part conjugation by the first multiplier. On a direct power of a centerless simple group it gives a two-sided action in the conjugation representation. The fixed lift can be chosen by least lifts of cosets, with no requirement that it be attainable.

Follow a chief series of $`P`$ from the top. On a nonabelian layer $`T^r`$, conjugation embeds the layer in the permutation image of $`P`$ on $`r`$ copies of the faithful model for automorphisms of $`T`$, of degree at most $`3rd\log d`$ by [YCL, Proposition 4.18 and Lemma 4.20](Sources.md#ycl). Canonize there with the paired image of the two multipliers and lift. This is one faithful request, with $`r\le l`$. On an elementary abelian layer the characteristic is at most $`d`$ and the dimension at most $`l`$. The affine action has a permutation source on two copies of the cover by taking that layer on the first copy and restricting to the paired subgroup, as in [YCL, Lemma 12.2](Sources.md#ycl). Apply Lemma [3.2](Affine.md#lem-affine). There are at most $`l`$ layers, and all intermediate cosets are retained in the original paired group.

It remains to reduce $`\mathcal D(\Lambda)`$ where $`\Lambda`$ is a faithful simple linear image of dimension $`m\le l`$ over $`\mathbb F_p`$, $`p\le d`$. Use the constructive structure of [YCL, Lemma 11.6](Sources.md#ycl). Repeatedly transport a splitting from one summand to all its translates until there are $`b`$ summands of dimension $`u`$, with $`bu=m`$. In common model coordinates $`\Lambda`$ embeds in $`J\wr S_b`$, where $`J`$ is the actual linear image of a summand stabilizer. The transitions are obtained by fixing one identification with each summand. The cited result supplies normal subgroups $`A\le C`$ of $`J`$, with $`A`$ cyclic and $`|C/A|\le u^2`$, and an action with kernel $`C`$ of degree at most

```math
u+u^2+3d(\log d)u^2\log p+1.
```

Include the summand indices and one such domain for each summand. Canonize the image of our element by one faithful two-sided request in the actual image of $`\Lambda`$, of degree $`m^2(d+2)^{O(1)}`$. In particular the unrestricted $`S_b`$ never enters a group hypothesis.

For the remaining fiber take $`x_0`$ in $`\Lambda`$. The difference lies in $`C^b`$. Modulo $`A^b`$ the fiber rule permutes coordinates, conjugates each entry by a local map, and multiplies by a fixed local offset for each generator. This is a permutation action on $`b`$ copies of $`C/A`$. Encode a tuple by marking one position in each copy. A faithful string request on at most $`bu^2`$ points canonizes this mark set under the actual paired image. Update the entire element and take a fixed lift of the now selected image modulo $`A^b`$. The remaining cyclic copies are treated in the same way along characteristic power subgroups of $`A`$, each quotient of prime order at most $`d`$. Concretely, for $`\ell\mid |A|`$ prime take the quotient by $`\ell`$-th powers and repeat thereupon inside the power subgroup. Quotient lists and actions are computed by orbit traversal and membership. The fiber at each stage can be smaller than the displayed product. The marked tuple starts in that fiber and every available move preserves it, so its chosen image is attainable. The number of cyclic steps is at most $`\log|J|\le l`$. These requests have degree at most $`bd`$. This completes the reduction.

∎

For an embedded subgroup of $`P\times B`$ we may first solve the paired problem in $`P`$ and then on the $`B`$-coordinate using the remaining paired group. The two chosen coordinates determine the element. This observation and the section lifting rule let us use Lemma [3.3](Affine.md#lem-faithful) on the first factor even when the second factor has a much longer presentation.

[Next proof](Links.md)
