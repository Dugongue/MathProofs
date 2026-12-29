# Coupling primitive actions in Lieb's permanent inequality

Write $P(A)=\operatorname{per} A$, $a(g)=\prod_i A_{i,g(i)}$ and
$$
 L(H,\chi;A)=\frac1{\chi(1)}\sum_{g\in H}\chi(g)a(g).
$$
Here $A$ is complex Hermitian positive semidefinite, $H$ permutes its labels, and $\chi$ is the character of a nonzero unitary representation. Call the desired bound $L\le P$ **absolute** if $\sum_{g\in H}|a(g)|\le P(A)$, and say the character bound holds **on a group** if it holds for all its characters and inputs in the specified action.

**Theorem.** There is an absolute $N$ with the following property. Let a finite group act faithfully on a disjoint union of sets. On each set of size greater than one suppose its image acts primitively and the size is at least $N$. Then Lieb's inequality holds, with no restriction on the number of sets, the interaction of the actions or the character.

In fact, within each primitive action one can replace its image by a normal subgroup, then take an arbitrary subgroup projecting onto those new images. This permits projections that become trivial. No numerical cutoff for the theorem is asserted.

The inputs are the large-degree symmetric and alternating results in [Characters](Characters.md) and [Gaussian](Gaussian.md), the [small-base argument for other primitive groups](../AtlasBridges/Primitive.md) and [Zhang's self-product inequality, equation (1.6)](https://arxiv.org/pdf/2612.07595#page=2). The last input is used on synchronized copies.

## 1. Removing an absolute action

For a disjoint union $I\sqcup J$ preserved by $H$, let $K$ be the pointwise stabilizer of $J$ and $Q$ the image on $J$. If the character bound holds on $K$ acting on $I$, and the absolute bound holds on $Q$, the character bound holds on $H$.

Indeed $f(g)=a_I(g)\chi(g)/\chi(1)$ is of positive type on $H$, where $a_I$ uses just the indices in $I$. With left permutations, $a_I(g^{-1})$ is a matrix coefficient of the tensor permutation representation on a product of Gram vectors. Its conjugate is also of positive type. Normalized characters are averages of diagonal coefficients and products use tensor products. Write $f(g)=\langle v,U(g)v\rangle$. Normality of $K$ makes its averaging projection $E$ commute with $U(g)$. Thus
$$
 \left|\sum_{k\in K} f(gk)\right|
   =|K|\,|\langle Ev,U(g)Ev\rangle|
   \le \sum_{k\in K} f(k)\le P(A[I]).
$$
The last step uses the restricted character. Sum over $Q$ with the weights on $J$, then apply $P(A[I])P(A[J])\le P(A)$, Lieb's block inequality. This proof also shows $L\ge0$.

The absolute bound holds on a product of actions satisfying it, by factorization and the same block inequality. A second source is two disjoint invariant sets each determining the whole group element. After positive diagonal normalization, all unused factors have modulus at most one. Cauchy–Schwarz and injectivity on each set bound the sum by
$$
 \sqrt{P(|A[I_1]|^{\circ 2})P(|A[I_2]|^{\circ 2})}
 \le P(A[I_1])P(A[I_2])\le P(A).
$$
Here the squares are entrywise and the first comparison is Zhang's. A zero diagonal entry forces a zero row and gives the claim directly.

## 2. Independent alternating factors with arbitrary coupled signs

Suppose $n_i\ge5$ and
$$
 B=\prod_i A_{n_i}\ \le K\le\prod_i S_{n_i}=D.
$$
Assume the character bound on each $A_{n_i}$ and $S_{n_i}$. Then it holds on $K$.

Restrict an irreducible representation of $K$ to $B$. Choose a constituent $\theta=\bigotimes_i\theta_i$. The stabilizer $T$ of its type in $K$ is the intersection of $K$ with $R=\prod_i T_i$, where $T_i$ stabilizes $\theta_i$ in $S_{n_i}$. Thus $T_i=A_{n_i}$ or $S_{n_i}$. Each $\theta_i$ extends to $T_i$. In the second case use an intertwiner for conjugation by a transposition and scale it so that its square is the identity, possible by Schur's lemma. The tensor product $\tilde\theta$ of the extensions restricts to an extension to $T$.

The $\theta$-isotypic space is irreducible under $T$, since the translates of a proper nonzero submodule would span a proper nonzero submodule of the original representation. Its $T$-action has the form $\tilde\theta|_T\otimes\eta$ with $\eta$ an irreducible representation of $T/B$, by applying the action to the multiplicity space. This quotient is an elementary abelian 2-group. Its character extends to $R/B$ by linear extension over $\mathbb F_2$. Consequently the isotypic action extends to a product representation of $R$.

The isotypic spaces are permuted transitively by $K$. On taking the trace only fixed spaces contribute. Since $K/B$ is abelian, $T$ is normal and elements outside $T$ fix none. The normalized character on $T$ is an average of normalized characters of the conjugate extensions. Each is still a product on $R$, which is normal in $D$. To sum over $T$, expand its indicator on $R$ as the average of all characters of $R/T$. Each twist is another product character. Every summand now factors into local normalized character sums, each between zero and its block permanent. Multiplying, averaging and applying the block inequality proves the claim.

## 3. Synchronized factors and the proof

Take $N\ge29$ large enough for the local symmetric and alternating results. Remove the fixed points and all sets corresponding to primitive groups not containing their alternating group. The projected action there satisfies the absolute bound by the small-base theorem and passage to subgroups of products. By Section 1 we need only the remaining kernel $K$. Its projections are normal in the previous images. For $n\ge5$ the normal subgroups of $S_n$ are $1,A_n,S_n$ and $A_n$ is simple. Discard trivial coordinates. Each surviving projection is $A_{n_i}$ or $S_{n_i}$.

Now $K'=[K,K]$ projects onto each $A_{n_i}$ and lies in their product. It is a product of diagonal copies of nonabelian simple groups over a partition of the coordinates, allowing arbitrary isomorphisms within each part. Indeed, project off the last coordinate and induct. The kernel inside the last simple factor is either the entire factor or trivial. In the latter case the last coordinate is given by a surjective homomorphism from the previously obtained product. The images of its factors are commuting normal subgroups, so exactly one maps onto the last simple group and the map from that factor is an isomorphism.

Consider the projection of $K$ onto all parts of size at least two. Selecting one coordinate in each such part determines the projection. In fact, an element acting trivially there must centralize each corresponding diagonal copy in $K'$ since it normalizes $K'$ and conjugation preserves supports. The centralizer of $A_n$ in $S_n$ is trivial, for instance by considering all three-cycles. Thus this element acts trivially on every coordinate of these parts. Two disjoint selections exist, so the projection satisfies the absolute bound of Section 1. If these parts are absent, simply omit this step.

What remains is the kernel on the singleton parts. It contains the independent alternating groups on all those coordinates, because those factors of $K'$ are already supported on the singleton parts. Section 2 applies and proves the theorem.

The argument allows each coordinate of degree at least five with image $S_n$ or $A_n$ whenever both local bounds are available, and any additional disjoint action enjoying the absolute bound. No lower bound on the *number* of points alone can justify a reduction to large primitive orbits, since adding fixed points preserves arbitrary small actions.

## 4. Consequence for systems of blocks

If a transitive group acts on $m$ blocks of size $d\ge N$ with primitive action of a block stabilizer on its block, then the kernel on blocks satisfies the character bound. Indeed each kernel projection is normal in the corresponding block stabilizer image. Thus the kernel hypothesis of [the block transfer](Blocks.md) is automatic in this regime. An inclusion-minimal nonsingleton block in a transitive action has this primitivity property, since a smaller block for its stabilizer would also be a block for the full action. Bounding the contribution of permutations of the blocks is a separate step.
