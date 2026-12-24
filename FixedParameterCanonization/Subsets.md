[Proof index](README.md) · [Sources](Sources.md)

<a name="sec-nonmodular"></a>

# 6.1 · From permutation strings to nonmodular vectors

We use the following reduction to ordinary strings. In this section $`\Gamma\le S_v`$ belongs to $`\widehat\Gamma_t`$, and any actions on additional domains are specified on its generators. A string procedure must return a canonical image, a transporter and the full stabilizer. For a nonfaithful action one takes the image group and lifts the resulting coset, retaining the kernel. We will bound the total work outside the ordinary string calls and the total size of the calls by

```math
2^{O(\log^2(t+2))}N^{O(1)},
```

where $`N`$ includes the explicit input, $`v`$, and the characteristic of any coefficient field by value. Every string call has acting group a section of $`\Gamma`$. Consequently an ordinary string algorithm with this parameter bound gives the same bound for our reductions. In particular the argument can be used with a different time bound for the string calls, by charging those calls separately.

<a name="thm-nonmodular"></a>

### Theorem 6.2 · Nonmodular vectors

Let $`p`$ be a prime not dividing $`|\Gamma|`$. Given a linear action of $`\Gamma`$ on a finite dimensional space over $`\mathbb F_p`$ by generator matrices, canonical images of vectors, transporters and full stabilizers reduce to ordinary permutation strings with the bounds above.

The starting point is the fourth-power construction of [YCZ, Appendix B](Sources.md#ycz). Its comparison algorithm handles residual local actions by comparing pairs of lines. For a canonical image we need a single description on which the group acts independently of the vector being described. We obtain one by passing to a further square and constructing small spanning families of dual lines. All choices of coordinates in a reduction are made from the given group and linear action, independently of the vector. When a group is returned by a previous call, one can fix its generator list by using least transporters for the basic orbits of a point stabilizer chain in the fixed domain order. Successive orbit tests give those transporters in polynomial time. The matrices of these generators are evaluated by constructive membership.

## Scalars on moving lines

<a name="lem-scalar-string"></a>

### Lemma 6.3

Suppose $`\Gamma`$ permutes a list of one-dimensional spaces with specified linear transitions satisfying the action law. Spaces in one orbit have a common finite coefficient field with explicit arithmetic. A choice of one vector in each space admits an injective equivariant encoding as a permutation string of polynomial size.

**Proof.** Work on one orbit. Choose a basis at one index and transport it to the other indices by fixed orbit representatives. In these bases the transition at $`i`$ under $`g`$ is multiplication by $`\chi_{i,g}`$, coming from a loop at the initial index. Thus $`\chi_{i,g}^{L}=1`$ for $`L=\operatorname{lcm}(1,\ldots,v)`$, since every element of $`S_v`$ has order dividing $`L`$. The multipliers satisfy $`\chi_{i,gh}=\chi_{i,g}\chi_{i^g,h}`$.

For each maximal prime power $`a`$ dividing $`L`$, put $`e=L/a`$. In the common field generate the subgroup $`D_a`$ from all $`\chi_{i,g}^{e}`$ for the given generators and indices. Every element has $`a`$-th power one, so $`|D_a|\le a\le v`$. List this group by orbit traversal. At positions $`(i,a,b)`$, $`b\in D_a`$, write the color $`z_i^e/b`$, where $`z_i`$ is the coordinate of the given vector. Act by

```math
(i,a,b)^g=(i^g,a,b\chi_{i,g}^{e}).
```

The action law follows from the multiplier identity and the color is transported exactly. The powers at $`b=1`$ determine $`z_i`$. Here zero is detected, and the exponents have greatest common divisor one. For $`L=1`$ simply write the coordinates. The integer $`L`$ has polynomial bit length and its prime powers are found by sieving through $`v`$. No traversal of the whole field is needed.

∎

In particular, given a spanning list of lines in the dual of a space, permuted by the group, evaluating one chosen form per line gives such an encoding. More precisely, the transitions on the values are dual to the transitions of the forms. If a chosen form at the target pulls back to $`\alpha`$ times the chosen form at the source, its value on the transported vector is $`\alpha`$ times the old value. This convention also works for a permuted family of spaces.

## Short orbits for alternating actions

We give a dimension-sensitive estimate for a permutation group acting projectively. The exponential factor in the number of letters will be affordable only after the coordinate reductions below.

<a name="lem-strip-lines"></a>

### Lemma 6.4

Let $`c`$ letters be divided into at most fifteen parts, and put $`L_0=\prod_{a_i\ge8} A_{a_i}`$ on the parts of size $`a_i\ge8`$. Suppose $`L_0\le J`$, with $`[J:L_0]`$ bounded by an absolute constant. We are given a projective action of $`J`$ on a space $`B`$ of dimension $`b`$ over a finite field of characteristic exceeding every $`a_i\ge8`$. Assume the part actions and lifts of their generators are available. Then the dual of $`B^{\otimes2}`$ has a spanning family of lines permuted by $`J`$, of size $`2^{O(c)}b^{O(1)}`$. It can be found within this bound times a polynomial in the explicit data.

**Proof.** On each $`A_{a_i}`$ the square of the projective action lifts to a genuine linear action. Indeed the perfect group $`A_{a_i}`$ has Schur multiplier of order two for $`a_i\ge8`$ [Macedo, Lemma 2.6](Sources.md#macedo). A projective action lifts to the universal central extension, and on the tensor square the central kernel acts trivially. Equivalently, the class of the scalar cocycle is killed by two. The linear lift on the alternating group is unique by perfectness. To compute the lift of a three-cycle $`s`$, let $`w`$ exchange two letters of $`s`$ and two further letters. Then $`s^{-1}w^{-1}sw=s`$. Take this commutator of arbitrary representatives of the two squared matrices. Scalars cancel, and the resulting matrix is the required lift over the given field. The lifts on different parts commute, since their commutators are scalar and give characters on perfect factors. Write $`B_0`$ for the dual of the resulting linear $`L_0`$-module.

For the dimension estimate induce $`B_0`$ to $`S=\prod_{a_i\ge8} S_{a_i}`$, obtaining dimension $`D\le2^{15}b^2`$. Over an algebraic closure each simple summand is an outer tensor product of Specht modules. We use the hook-length formula and the horizontal and vertical Pieri rules [Sagan](Sources.md#sagan). These characteristic-zero statements apply here because the characteristic exceeds each degree. Explicitly, the ordinary central character idempotents have denominators dividing $`|S|`$. Over a cyclotomic integer ring localized at a prime over the characteristic, their summands of the group algebra are free direct summands and retain rank after reduction. Over the algebraic closure the algebra is semisimple with center dimension the number of conjugacy classes. Hence these nonzero orthogonal central idempotents are still primitive and the simple degrees agree. The same rank argument for the product of a central idempotent and a subgroup averaging idempotent preserves the occurrence of subgroup fixed vectors.

For a partition $`\lambda`$ of $`a`$, let $`r_i,l_i`$ be the arm and leg lengths of the successive diagonal cells, excluding the cell. The Specht module of dimension $`f^\lambda`$ has a nonzero vector fixed by the product of the alternating groups on disjoint blocks of lengths $`r_i+1,l_i`$, omitting empty blocks. In fact removing the first row and shifting the others up leaves a partition whose skew complement is a horizontal strip of length $`r_1+1`$. Next removing the first column leaves a vertical strip of length $`l_1`$. Repeating removes the successive diagonal hooks. Pieri's rules and reciprocity give a constituent on the block groups with trivial character on the horizontal blocks and sign on the vertical ones. Both are trivial on the alternating subgroups.

For each hook the hook lengths along its horizontal arm, including the diagonal cell, have product at most

```math
(r_i+1)!\binom{r_i+l_i+1}{r_i+1},
```

since each downward contribution is at most $`l_i`$. Along the vertical leg the corresponding upper bound is $`l_i!\binom{r_i+l_i}{l_i}`$. Therefore the product of all hook lengths is at most $`4^a\prod_i (r_i+1)!\,l_i!`$. Taking account of the index at most two in each nonempty block, the index of the alternating block product in $`S_a`$ is at most $`8^a f^\lambda`$.

For a tuple of partitions, one per factor, let $`K\le L_0`$ be the product of these alternating block subgroups. Enumerate the tuples for which $`[S:K]\le8^cD`$, testing the index by factorials. There are at most $`2^c`$ tuples before this test, by counting compositions. Include every $`S`$-conjugate of each retained $`K`$, obtained by enumerating cosets. Over the algebraic closure each simple summand of the induced module has a nonzero $`K`$-fixed vector for some retained tuple, by the preceding estimates. Its translates span the summand. Thus the fixed spaces of the listed subgroups span the induced module. Restrict to $`L_0`$ and project onto the identity-coset copy of $`B_0`$. This projection is $`L_0`$-equivariant, so the fixed spaces in $`B_0`$ span $`B_0`$. This assertion descends to the given field by invariance of ranks under field extension.

It suffices to take a basis of each such fixed space by linear equations and close the resulting lines under $`J`$. Each has orbit size at most $`[J:L_0]8^cD`$, since the relevant conjugate of $`K`$ lies in $`L_0`$ and fixes the vector. Orbit traversal on normalized lines proves the claimed complexity.

∎

## Coordinates of a homogeneous summand

We detail the representation inputs we use, to distinguish the construction of the coordinates from any algorithm for testing whether two particular vectors match. We use the module and field constructions of [YCZ, Sections 7.3–7.4 and Appendix B](Sources.md#ycz) and [YCL, Chapters 7 and 23](Sources.md#ycl), before the comparisons of lines in those papers.

First decompose the input space into invariant simple summands. Since $`p\nmid|\Gamma|`$, each simple submodule admits an equivariant retraction, found by linear equations. Continue on its kernel. A simple summand of prime-field dimension $`u`$ is absolutely simple over its endomorphism field. At an absolutely simple stage for $`Y\le\Gamma`$, choose a chief series of $`Y`$. If each algebra spanned by a term has scalar center, this is a *homogeneous leaf*. Otherwise, after splitting a nonscalar center over a finite extension, its central primitive idempotents give a direct sum of $`z>1`$ spaces permuted transitively by $`Y`$. They have equal dimension and each is absolutely simple under its stabilizer. Indeed a proper invariant subspace over the algebraic closure would give, by summing its translates in the distinct summands, a proper invariant subspace of the parent. The center before splitting is a product of isomorphic finite extension fields, so the extension degree required divides $`z`$. These computations are those of [YCZ, Lemma 7.4 and Proposition B.6](Sources.md#ycz).

At every split use the construction on one child and transport it to all other children by fixed representatives in $`Y`$. Any transition between two children, after these identifications, comes from the stabilizer of the first model child. Thus the entire tree carries compatible linear transitions on the leaves, and the original vector embeds in the list of its leaf vectors. Scalar extension and projection onto all summands jointly lose no information. The sum of the leaf dimensions over their respective fields is at most $`u`$, and each field degree times its current dimension is at most $`u`$. Different simple summands may use different fields, as they are treated on disjoint index sets.

<a name="lem-leaf-lines"></a>

### Lemma 6.5

At a homogeneous leaf $`X`$ of dimension $`\delta`$ with group $`Y`$, after an explicit scalar extension there is a family of surjections

```math
\pi_\alpha\colon X^{\otimes4}\longrightarrow W_\alpha, \qquad \bigcap_\alpha\ker\pi_\alpha=0
```

with linear transitions $`D_{\alpha,g}`$ satisfying

```math
\rho(g)^{\otimes4}\pi_{\alpha^g}=\pi_\alpha D_{\alpha,g}, \qquad D_{\alpha,g}D_{\alpha^g,h}=D_{\alpha,gh} \quad(g,h\in Y).
```

Here $`\rho`$ is the linear action on the leaf and we denote the extended leaf by the same letter. For each $`\alpha`$ one can construct a spanning family of lines in the dual of $`W_\alpha^{\otimes2}`$ which the transitions on these squares carry between the labels. The number of labels and the total number of lines are polynomial in $`\delta+2`$. The construction has the bound stated at the start of this section.

**Proof.** Take the projections in [YCZ, Lemma B.4](Sources.md#ycz), using its construction through the separation of kernels and the description of the label stabilizer. We recall the details needed for the line count. The tensor factorization of [YCZ, Lemma 7.5](Sources.md#ycz) gives elementary abelian factors of dimensions $`d_j`$ and simple factors of dimensions $`e_\nu\ge2`$ for nonabelian simple groups $`T_\nu`$, satisfying

```math
\prod_j d_j\prod_\nu e_\nu=\delta,\qquad \sum_\nu\log\mu(T_\nu)=O(\log(\delta+1)).
```

Here $`\mu(T)`$ is the least index of a proper subgroup. The second estimate is [YCZ, Lemmas B.2–B.3](Sources.md#ycz). Its use for an arbitrary nonmodular representation is important. Conjugation on the endomorphisms of a simple factor is a faithful ordinary linear action of $`T_\nu`$, even when the factor action itself is projective. Thus the least degree of a nontrivial ordinary irreducible representation is at most $`e_\nu^2`$ by nonmodularity. The cited minimum-index estimate gives the sum bound.

The fourth power permits one-dimensional coordinates on the elementary abelian factors. On nonabelian factors use the families of [YCL, Lemmas 7.20, 7.23 and 23.16](Sources.md#ycl). Take all products of the local projections. They are jointly injective by tensoring linear left inverses of the local maps into direct sums. Kernels move with their labels, giving the displayed transitions by composing a linear section of $`\pi_\alpha`$, the fourth power action and $`\pi_{\alpha^g}`$. This uses actual matrices, so scalars in the projective descriptions of individual factors cause no ambiguity in the action law.

Fix one label per orbit. On its tensor factors use the following three constructions.

**1.** On any factor already projected to a line, the dual square is a line.

**2.** At a nonalternating or small exceptional factor left whole, the construction of [YCL, Lemma 23.16](Sources.md#ycl) gives $`\log |T_\nu|=O(\log\mu(T_\nu))`$. The other possible whole factor there, a large classical group in the coefficient characteristic, cannot occur because $`p\nmid |T_\nu|`$. Close a basis of the dual square of the local output under its formal projective group on lines. This group is an image of a subgroup of $`\operatorname{Aut}(T_\nu)`$, of order at most $`|T_\nu|^2`$ as in [YCZ, Lemma B.4](Sources.md#ycz). The product of these orbit bounds is polynomial in $`\delta+2`$ by the sum estimate.

**3.** At a compressed alternating factor $`T_\nu=A_j`$, $`j\ge7`$, a label consists of four distinguished subsets of the $`j`$ letters. Use the sizes chosen in [YCZ, Lemma B.4](Sources.md#ycz). For a single subset the chosen size $`s_\nu`$ obeys

```math
2^{s_\nu}\binom{j}{s_\nu}\le e_\nu^{32}.
```

The union of the four subsets has size $`c_\nu\le4s_\nu`$. Its nonzero membership patterns give at most fifteen parts. By [YCL, Definition 7.22 and Lemma 7.23](Sources.md#ycl) the formal local group acts on this union with at most one additional sign on its complement. It preserves the parts and contains the independent alternating groups on them. Its index over the product of alternating groups on the parts of size at least eight is therefore at most $`2(7!)^{15}`$. The action on the local output is projective. Since $`p\nmid|A_j|`$ we have $`p>j`$. Apply Lemma [6.4](Subsets.md#lem-strip-lines) to this output. Its dimension is at most $`e_\nu^4`$, and the resulting line count is $`2^{O(c_\nu)}e_\nu^{O(1)}`$. This is polynomial in $`e_\nu`$ with an absolute exponent.

Use identical local families under the fixed identifications of factors of the same type. In the third case the type includes the orbit of the ordered quadruple of subsets. The label stabilizer acts, up to a scalar, by local maps and permutations of equal types, as in [YCL, Lemma 7.23](Sources.md#ycl). After regrouping the two tensor copies, all products of the local lines therefore give a family preserved by that stabilizer. These products span. Their count is polynomial in $`\delta+2`$, using $`\sum_\nu c_\nu\le128\log\delta`$ and the dimension product. Transport this family to every label in the orbit. The stabilizer property makes the family independent of the transporting element.

The polynomial label bound and the polynomial extension degree are those in [YCZ, Lemma B.4](Sources.md#ycz). The simple groups in the construction are sections of $`\Gamma`$, so $`\mu(T_\nu)\le t`$ by the composition-factor restriction. This is where the parameter enters the cost of obtaining the local descriptions. All further linear algebra, products of families and traversals on normalized lines have polynomial cost in the constructed size.

∎

## Recovering the vector after the powers

**Proof of Theorem [6.2](Subsets.md#thm-nonmodular).** Use all the leaf families above. Write $`x_i`$ for a leaf component and $`z_{i,\alpha}=x_i^{\otimes4}\pi_\alpha`$. The list of tensors $`z_{i,\alpha}^{\otimes2}`$ is specified injectively by evaluation on the spanning dual lines. Their transitions give a permutation of the line indices and genuine linear maps on the value spaces. By Lemma [6.3](Subsets.md#lem-scalar-string) canonize this entire list in one string call. Apply the returned permutation to the original vector and continue in the target stabilizer. Its action permutes the now fixed square tensors.

For clarity, if $`a^{\otimes k}=b^{\otimes k}\ne0`$, contracting all but one factor by a form nonzero on $`b`$ shows that $`a`$ and $`b`$ span the same line. Moreover the line is read directly from the tensor as a mode image. Thus at each nonzero square the line of $`z_{i,\alpha}`$ is known from the canonical data. At zero squares the vector is zero. Choose normalized bases of these lines in fixed coordinate order. The current group acts on the lines by the original transitions $`D_{\alpha,g}`$. A second application of Lemma [6.3](Subsets.md#lem-scalar-string) canonizes the actual vectors on the lines, simultaneously for all leaves and all labels. This step retains the relative signs between different labels. Apply its transporter and retain the new target stabilizer.

By joint injectivity of the projections we now know each $`x_i^{\otimes4}`$ in canonical coordinates. Use the same line argument with the original transitions of the leaf spaces and one further string call to canonize all the $`x_i`$. This removes the remaining scalar choices without extracting roots. The list determines the input vector in the current coordinates. At each step the data already fixed are equivariant functions of the vector. Consequently any map carrying the vector to the final image must carry every earlier datum to its chosen image. The composite coset therefore contains all such maps. Conversely the last list is injective, so every retained map gives that image. All powers have bounded order, and all lists and transitions fit the asserted bounds.

∎

<a name="sec-subset"></a>

# 6.6 · Canonizing families of subsets

<a name="thm-subset"></a>

### Theorem 6.7 · Subset families

Suppose ordinary string canonization with transporters and full stabilizers for groups in $`\widehat\Gamma_t`$ costs $`F(t)N^{O(1)}`$ on explicit inputs of length $`N`$. Then the same bound holds for an explicitly listed family of subsets of a finite set $`I`$ under an explicit action of such a group. The canonical image lies in the input orbit, and the procedure returns the entire coset taking the family to it.

**Proof.** Use the incidence moments of [YCZ, Appendix B](Sources.md#ycz). We specify how to choose a field and all the successive coordinate frames from invariant data. We may take the acting group to be $`\Gamma\le\operatorname{Sym}(I)`$ by lifting through the action at the end. Let $`\mathcal F`$ be the family of $`r`$ distinct subsets. The empty family and the empty point set are immediate.

#### Moments.

Adjoin a fixed coordinate and write $`u_A=(1,\mathbf{1}_A)`$ for $`A\in\mathcal F`$. Over any chosen field put

```math
M_j=\sum_{A\in\mathcal F}u_A^{\otimes j}, \qquad U_s=\operatorname{span}\{u_A^{\otimes s}: A\in\mathcal F\}.
```

Equality of moments of order $`j\ge\lfloor\log(2r)\rfloor`$ for two families of size $`r`$ implies equality of the families. The fixed coordinate gives equality of all sums of monomials of degrees at most $`j`$. If the symmetric difference is nonempty, split it on a varying coordinate and retain a smaller nonempty side. Continue until a single member remains. The product of the coordinates or their complements specifying these choices has degree at most $`\lfloor\log(2r)\rfloor`$. Its two sums differ by $`1`$ or $`-1`$, a contradiction over any field.

#### An invariant choice of characteristic.

Take $`s=1,2,4,\ldots`$ through the first power for which $`2s\ge\lfloor\log(2r)\rfloor`$. Let $`A_s`$ denote the integer matrix with rows $`u_A^{\otimes s}`$, and write

```math
G_s=A_s A_s^{\mathsf T} =\big((1+|A\cap B|)^s\big)_{A,B\in\mathcal F}.
```

Only the small integer matrix $`G_s`$ is formed in this choice. Take the least prime $`p>|I|`$ for which, simultaneously,

```math
\operatorname{rank}_{\mathbb F_p}(G_s^2) =\operatorname{rank}_{\mathbb Q}(G_s^2).
```

These tests are invariant under relabeling, which merely reorders both axes. The prime has polynomial size by value. Indeed choose one nonzero maximal-rank minor of every $`G_s^2`$ over the rationals. Their integer product has polynomial bit length by the determinant bound, since $`s=O(\log(r+2))`$. Only polynomially many primes divide that product. The elementary prime-count estimate in [YCZ, Lemma B.10](Sources.md#ycz) therefore gives a polynomial sieve bound.

Over the rationals the Gram matrix and its square have the same rank as $`A_s`$. Reduction modulo $`p`$ gives

```math
\operatorname{rank}_{\mathbb F_p} G_s^2 \le\operatorname{rank}_{\mathbb F_p}(A_s^{\mathsf T}A_s) \le\operatorname{rank}_{\mathbb F_p} A_s \le\operatorname{rank}_{\mathbb Q} A_s .
```

The extreme terms agree. The flattening of $`M_{2s}`$ at its middle is $`A_s^{\mathsf T}A_s`$, so its row space is exactly $`U_s`$ by inclusion and equal dimension. In particular the stabilizer of the moment preserves that space. Also $`p\nmid|\Gamma|`$.

#### Successive target spaces.

Canonize $`M_2`$ as a string on ordered pairs including the fixed coordinate. Apply the transporter to the family. Take the reduced row echelon basis of the row space of the canonical matrix, in fixed coordinate order. This is a basis for $`U_1`$ determined by the moment alone. The current group is the target stabilizer. Store its generator matrices on this basis and the coordinates of each transported row.

At a stage with canonical moment $`M_{2s}`$ we have an ordered basis of $`U_s`$ determined by the preceding canonical data. Let $`v_A`$ be the coordinates of the current $`u_A^{\otimes s}`$. Form

```math
X_s=\sum_{A\in\mathcal F} v_A^{\otimes4}
```

in these coordinates, writing $`\mathcal F`$ for the current transported family. The inclusion of $`U_s`$ into the full tensor space has a linear retraction, so its fourth tensor power is injective. The image of $`X_s`$ is precisely $`M_{4s}`$. The group remaining at this stage acts linearly on the coordinates. Use Theorem [6.2](Subsets.md#thm-nonmodular) to canonize $`X_s`$ under its fourth tensor action, apply the resulting transporter, and keep the new target stabilizer. Again retain all kernels. If two inputs differ by a group element, after the preceding stages their current families differ by the same residual group in identical bases. Thus this operation selects identical target coordinates.

For the next basis, flatten the canonical $`X_s`$ at its middle. Its row space lies in the span of the transported $`v_A^{\otimes2}`$. In full coordinates the flattening is obtained by multiplying on the two sides by the squared inclusion and its transpose. These operations preserve rank by the existence of a retraction. By the rank equality at $`2s`$, the resulting rank is the dimension of $`U_{2s}`$, which is exactly the dimension of the span of the transported squared rows. Hence the row space in the compressed coordinates equals that span. Take its reduced row echelon basis and restrict the squared generator actions of the new subgroup to it. Express the squared rows in this basis. This prepares the next stage without ever materializing the high-order tensors on the original points.

At the final order the canonical moment determines the family, so the transported input is the promised canonical image. Every permutation taking the original family to it also takes each earlier moment to its chosen image, proving fullness of the returned coset. The stored spaces have dimension at most $`r`$. Each fourth-power comparison has dimension at most $`r^4`$, and afterwards the basis again has at most $`r`$ elements. Subgroups are compressed on the original domain and their new generator actions are evaluated in the previous matrices. All calls thus have polynomial size in the original data and use the same parameter $`t`$. The number of stages is $`O(1+\log\log(r+2))`$. This proves the bound.

∎

[Next proof](Graphs.md)
