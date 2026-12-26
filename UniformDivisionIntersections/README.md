# Uniform intersection bounds with a moving division group

Informal proof. The main bound uses classical results only. We combine [mixed division descent](../MixedDivisionDescent/README.md) with an argument in the style of Ax's formal intersection theorem and uniform finiteness in local analytic geometry.

## Theorem

Let $A/K$ be a geometrically simple abelian variety over a number field. Let
$$
0\longrightarrow V\longrightarrow G\xrightarrow{\pi} A\longrightarrow0
$$
be a vector extension with no nonzero split vector quotient of the extension over $\overline K$. In other words, pushing out by any nonzero linear form on $V$ gives a nonsplit extension by the additive group. This includes the universal vector extension $A^\natural$, of dimension $2\dim A$, and $A$ itself. Put $n=\dim G$.

Fix a closed family $\mathcal X\subset S\times G$ of finite type over $K$ and a degree limit $D$. There is **one finite bound** for
$$
\#\pi\bigl(X_s(\overline K)\cap\Gamma^{\rm div}\bigr)
$$
as $[F:K]\le D$, $s\in S(F)$ and $\Gamma\subseteq G(F)$ vary, provided
$$
d=\dim X_s<n,\qquad d+\operatorname{rank}\Gamma\le n.
$$
Here $\Gamma^{\rm div}$ consists of points with some positive multiple in $\Gamma$. No generator height bound or fixed ambient finitely generated subgroup is required.

If $\Gamma\cap V=0$, the same bound counts the points themselves. More generally one may multiply it by a uniform bound on projection fibre size when the restrictions of $\pi$ to the relevant $X_s$ are quasi-finite. For any one fixed finite place one may replace rank in the hypothesis by dimension of the local logarithm span, with the bound then allowed to depend on that place. In particular this gives a statement even for groups with arbitrary vertical rank.

### Why no exceptional translates intervene

Every connected subgroup projecting nontrivially maps onto $A$ by simplicity. Its intersection with $V$ is a vector subspace $W$. After quotienting by $W$ the subgroup projects isomorphically onto $A$ in characteristic zero, giving a splitting. Hence $W=V$ by the hypothesis and the subgroup is all of $G$. Thus a proper fibre has no exceptional points in the [mixed descent theorem](../MixedDivisionDescent/README.md), even when it contains affine spaces parallel to $V$.

Every division point in question therefore has absolute degree at most
$$
[K : \mathbb Q]D M^{2\dim A}
$$
for a uniform $M$, since its $M$-multiple lies in $G(F)$. This argument only uses that some multiple lies in $G(F)$.

### A local assertion uniform in the logarithmic subspace

Fix an embedding into an algebraic closure of a local completion of $K$. One finite local field $E$ contains the images of all the point and parameter fields above, by finiteness of local extensions of bounded degree inside a fixed algebraic closure. Over $E$ we prove a stronger local assertion. The cardinalities of
$$
\pi\{z\in X_s(E):\log z\in U\}
$$
are uniformly bounded for **all** local parameters with $d<n$ and all $E$-linear subspaces $U\subseteq\operatorname{Lie}G_E$ with $d+\dim U\le n$.

The global logarithm here is subanalytic on $G(E)$, although the vector direction need not be compact. Choose a sufficiently small compact open subgroup on which the logarithm is given in coordinates by restricted convergent power series. Its projection contains an open subgroup of the compact group $A(E)$. Finitely many translates of the small subgroup, plus arbitrary elements of $V(E)$, cover $G(E)$, since the image in $A(E)$ is a subgroup containing that open subgroup. The quotient by the small subgroup is torsion: multiply into the sum of the subgroup and $V(E)$ and then contract the remaining vector by a power of the residue characteristic. This defines the logarithm by division. On a translate plus the vector group its graph is defined by adding the constant logarithm of the translating point, the restricted analytic logarithm and the vector itself. Existentially quantifying the decomposition proves subanalyticity. Algebraic group operations and affine charts are definable.

Consequently these projected sets form a subanalytic family using Grassmannian charts, with the dimension condition imposed by algebraic constructibility. By [Cluckers, Analytic p-adic Cell Decomposition and Integrals](https://arxiv.org/abs/math/0206161), once all fibres are finite their sizes are uniformly bounded. Indeed project to each affine output coordinate and apply cell decomposition with the parameters first. Only point cells can occur in finite fibres, and finitely many affine charts suffice. The same theorem shows that an infinite projected set is uncountable, since some coordinate then contains an open ball.


### Excluding an infinite projection

Suppose such a projection were infinite. The local group is a countable union of compact charts, so by uncountability one chart contains infinitely many distinct projections of solutions. Compactness and closedness give a limit solution with distinct projections accumulating. Translate it to zero, translating the algebraic fibre as well. Locally the equations are those of that translated fibre and the logarithm equations annihilating $U$.

There exists a formal arc in this germ with nonconstant projection. Here are details to account for possible singularities. Some local parameter on the base pulled back to the germ is not nilpotent in its completed local ring. Otherwise faithful flatness of completion of the Noetherian analytic local ring would give local nilpotence of every projected parameter, excluding distinct nearby projections. In the completion pass to a minimal prime avoiding the chosen element $f$. In the resulting positive-dimensional complete local domain make $f$ the first member of a system of parameters and kill the others. A one-dimensional component avoids $f$ since adding $f$ makes the quotient zero dimensional. Normalizing this complete local curve and extending constants produces the required formal arc over an algebraically closed characteristic-zero coefficient field.

Let $Y$ be its Zariski closure over that field. It contains zero and has nonconstant projection. Hence it generates $G$: the closure of the generated subgroup is connected by irreducibility and must be all of $G$ by the subgroup observation above, which is invariant under algebraically closed field extension.

The $n-\dim U$ independent invariant differentials annihilating $U$ restrict to constant-linearly independent rational differentials on $Y$. Indeed if a nonzero combination vanished, it would vanish on sums and differences by invariance and commutativity. Some finite sum of copies of $Y-Y$ dominates $G$, by stabilization of the dimensions of the irreducible sum closures. Pullback under a dominant map in characteristic zero is injective on rational differentials, a contradiction.

For clarity we give the differential argument going from constants to the function field. Every restricted form annihilates the arc derivation into the Laurent series field by the formal logarithm equations. The arc embeds the function field of $Y$ into that field by Zariski density. Choose a maximal function-field independent sublist $\omega_1,\ldots,\omega_b$. If another form is $\sum f_i\omega_i$, closedness of invariant forms gives
$$
\sum_i df_i\wedge\omega_i=0.
$$
Contract with the arc derivation, retaining the other slot in the space of rational differentials extended to the Laurent series field. The result is $\sum_i f_i'\omega_i=0$, so every $f_i'=0$. Only constants have zero series derivative in characteristic zero. This contradicts constant-linear independence. Thus all the forms are function-field independent. They annihilate a nonzero derivation, whence
$$
n-\dim U\le \dim Y-1\le d-1,
$$
contrary to hypothesis. This proof uses the method of J. Ax, *Some topics in differential algebraic geometry: Formal intersection theorems on algebraic groups*, without assuming a transcendence conjecture.

### Global conclusion and the twice-dimension range

Take $U$ to be the $E$-span of the generator logarithms, or of all logarithms of $\Gamma$. Its dimension is at most the rational rank, and division points satisfy the same linear equations. The local assertion proves the stated bound. If $\Gamma\cap V=0$, a vertical difference of two such points has a multiple in this intersection and vanishes by torsion-freeness. The quasi-finite variant uses uniform boundedness for finite fibres of a fixed finite-type morphism.

For $G=A^\natural$ the nonsplitting hypothesis follows from the universal extension class. Therefore the dimension range is $d+r\le2\dim A$ with $d<2\dim A$. For instance on any fixed family of curves and independent projected generators the count is bounded simultaneously up to rank $2\dim A-1$ across all the indicated number fields. Vertical directions explain why the general statement counts projections first.

**Conditional addition.** If [He–Jian, Theorem 1.3](https://hexagonmath.org/pdf/2612.08419v1) holds, the [universal extension rank theorem](../UniversalExtensionRanks/README.md) identifies the division hull with the algebraic logarithmic incidence group at every prime and embedding for generators with independent projections and rank below $2\dim A$. Thus the same bound counts those algebraic solutions at every prime, without any local degree condition on the solutions imposed in advance. This last identification alone depends on that recent input.
