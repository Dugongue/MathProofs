# Symmetric and alternating triples, and simultaneous ideal arithmetic

**Theorem 6.** The orbit equivalence and ideal assertions of [Theorem 5](Triples.md) hold also for triples of symmetric matrices and triples of alternating matrices under simultaneous congruence, with or without slice mixing. The determinant is fixed, the triples are concise and on every fixed proper coefficient subspace there is a polynomial determinant-one congruence to a constant family. In all three formats the ideal assertion holds for any finite union of reference orbit closures taken before pullback.

### Doubling

Apply to each slice $`Z`$ the operation
```math
 H_\epsilon(Z)=
 \begin{pmatrix}0&Z\\ \epsilon Z^{\mathsf t}&0\end{pmatrix},
 \qquad \epsilon=1\ \text{or}\ -1 .
```
The negative choice has zero diagonal also in characteristic two. Left and right equivalences lift to congruences by block diagonal matrices, with determinant one for the changes in Theorem 5. The determinant form is squared up to sign. Each frame multiplicity and the residual degree double, with the same corank bound along frame lines. Thus the regular frame proof applies unchanged, since even scalar multiplication is realized by congruence on geometric points by taking a square root. The argument uses only equality on reduced orbits and regular local lifts of projective matrices, requiring no regular choice of a square root. It remains to prove the strict claims.

### The larger action

First allow ordinary strict left and right operations on the doubles. Normalize the original triple before doubling, and normalize the invertible first slice of the double by ordinary left multiplication. Up to a permutation this gives
```math
 (I,\ D\oplus D^{\mathsf t},\ (P+E)\oplus(P+E)^{\mathsf t}).
```
Swap the two Jordan levels in each transposed active block. In the centralizer coordinates of Theorem 5 the active multiplicity space at $`v`$ is now $`W_v=k^{d_v}\oplus k^{d_v}`$, with $`v`$ indexing the bipartite vertices. For each bipartite arrow we have a forward map on the first summands and a backward transpose on the second, extended by zero. Thus every composable pair of maps has zero product. This closed condition persists in the orbit closure. Unused entries remain zero. The free smooth factors of the first two slices can be removed exactly as before.

Restrict to the open set in that closure where every tie in each direction has rank at least $`d_v`$ at its endpoints, which have equal original dimension. The ranks are exactly $`d_v`$ by the orbit bound. Every vertex belongs to a tie. Zero products imply that the image of each incoming tie equals the kernel of each outgoing tie there by dimension. Call this common space $`U_v`$. It varies regularly by the constant-rank minor charts. Every map then factors from $`W_v/U_v`$ to $`U_w`$ at its target.

On Grassmannian charts choose frames and complements for the $`U_v`$. In these coordinates all the data are the subspaces, a forward bipartite representation with ties invertible, and a reverse bipartite representation with ties invertible. Conversely these data recover the matrices, and the ties recover the subspaces. At a source the forward maps use the quotient and the reverse maps use the subspace. At a sink their roles interchange. The stabilizer of a chosen subspace induces arbitrary independent changes on the subspace and quotient. Consequently the orbit in this chart is a product of the chart with two independent orbits, one of the representation and one of its transpose. Its closure in the chart is the product of the two reduced closures with ties invertible.

Our family has constant subspaces in these normalized coordinates and restricts to the diagonal after identifying the reverse copy by transposition. Pulling the product ideal back along that diagonal gives $`I+I=I`$. This proves the strict ordinary doubled claim, including reflection of isomorphism. For a finite union let the original ideals in the tie chart be $`I_j`$. On the diagonal the ideal of the union of the products pulls back inside every $`I_j`$. It contains $`\bigcap_j I_j`$ since each function in this intersection may be used on the first factor alone. This proves equality before the polynomial family is substituted. In the undoubled case the same union assertion follows directly from the common product charts of Theorem 5.

### Returning to congruence

Work first on the entire original representation space with identity ties and normalized triples. The congruence orbit lies in the ordinary doubled orbit. Conversely the entire original orbit maps into the congruence orbit by the block diagonal lift. The same inclusions hold for closures and finite unions. Thus the pulled congruence ideal contains the original ideal by the larger-action calculation and is contained in it by vanishing on the reduced source union. This proves equality. The two orbit inclusions also give isomorphism reflection. The polynomial normalizations lift to congruences, so substitution of any family, including the affine realization, preserves these conclusions. The common frame charts handle unions as all references have the same determinant form. No assertion about smooth equivalence of the doubled congruence germs is needed.

### A simultaneous consequence

**Corollary 7.** Over an algebraically closed field take any finite list of ideals of a polynomial ring and finitely many expressions in them using addition, multiplication and powers. In each of the three formats there is a single affine-linear embedding into concise triples of fixed determinant, constant up to equivalence on each proper coefficient subspace, for which all the expressions are inverse image ideals of reduced finite unions of orbit closures. Every prescribed finite inclusion diagram of closed subschemes can instead use single orbit closures in the same incidence pattern.

Use the one-loop quiver with the matrix of [Theorem 4](OrbitIdeals.md) on the loop. Its action is conjugation. Apply the finite union assertion to the reference matrices there. In the diagram assertion the orbit relations between references are reflected as well, by using the normalized construction on the full representation space. This proves the corollary.

For instance any closed affine subscheme and any finite number of its infinitesimal neighborhoods can be imposed by a nested list of single target orbit closures. Restricting the family to any selected pencil erases even the variation of its equivalence class.
