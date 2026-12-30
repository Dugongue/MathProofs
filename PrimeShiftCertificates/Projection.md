# A lower bound for refuting the cyclic action equations

For a graph $X$ and phase function $c$ as in [Theorem 1](Shift.md), write $U_a$ for a matrix of variables for each $a\in\mathbb F_p$. Its column at $v$ specifies the image of $v$. Impose the following polynomial equations.

1. Each $U_a$ is a Boolean permutation matrix with row and column sums one and pairwise exclusions in every row and column. Use zero products for every pair of assignments disagreeing on adjacency.
2. Set $(U_a)_{w,v}=0$ unless $c(w)=c(v)+a$.
3. Set $U_0=I$ and $U_a U_b=U_{a+b}$ for all $a,b$.

The index group is external to the proof field. Even in characteristic $p$ these constraints describe genuine cyclic actions, since the Boolean and pairwise equations with the sum equations force exactly one entry in each row and column. On the promise, existence of a solution is equivalent to existence of a shift by one, by Cauchy's theorem as in Theorem 1. The redundant matrices explicitly give the proof system every power of the proposed permutation.

## Theorem 4

Put $\eta=\min(\epsilon,1/2)$. There is an infinite family of exclusion instances satisfying all promises of Theorem 1, with **trivial full automorphism group** and supplied $K=1$, for which over every field any polynomial calculus refutation of these equations has degree $\Omega(N^\eta)$ and size $\exp(\Omega(N^\eta))$. The very same instances admit deterministic polynomial exclusion by the local method of [Theorem 2](Verifier.md) with an appropriate invariant refinement.

This is a lower bound on the displayed PC system. It also excludes polynomial-size expanded Nullstellensatz identities in that system with polynomially bounded degree, since such identities unfold into PC proofs with polynomial overhead by deriving each monomial multiple and summing. No restriction on arbitrary UP witnesses, other encodings, or circuit representations follows from it.

### One pair working over all fields

Take the pairs of [Lemma 3](Rigidity.md). For colored graphs $D,E$ let $[D,E]$ be their ordered disjoint union with different color palettes for the two slots and one fresh-colored vertex joined to everything in the union. The result is connected. Keep the same palettes across components. Form
$$
 \begin{aligned}
 A^*&=[A_2,A_3]\ \sqcup\ [B_2,B_3],\\
 B^*&=[A_2,B_3]\ \sqcup\ [B_2,A_3].
 \end{aligned}
$$
Each component is rigid. The components on either side are pairwise nonisomorphic, and no source component matches a target component. Thus both graphs are rigid and nonisomorphic. They have the same color counts, each bounded by an absolute constant.

For any proof field choose $q=2$ if its characteristic is different from two and $q=3$ otherwise. A formal map $F:A^*\to B^*$ uses only the variable matrix $Y$ of $\operatorname{Iso}(A_q,B_q)$, its transpose, zeros and ones.

* For $q=2$ exchange the two component positions. Use $Y$ from the first binary slot to the second component's binary slot, and $Y^\top$ on the reverse type of slot. Use identity correspondences in the ternary slots.
* For $q=3$ preserve component positions. Use $Y$ and $Y^\top$ on the ternary slots and identities on the binary slots.

Map the new central vertices by the prescribed component correspondence. This is a substitution of entries, without any assumption that $Y$ is a genuine isomorphism.

### Removing the colors with linear overhead

To each of $A^*,B^*$ add a path $m_0,\ldots,m_\ell$ with one private leaf at every path vertex, where $\ell$ is the number of colors. Join $m_i$ to all old vertices of color $i$ for $1\le i\le\ell$. All old vertices have degree at least two after attachment. The markers are exactly the neighbors of leaves. The end $m_0$ is the unique marker of degree two. The path is therefore oriented and the original colors are recovered. The extension of $F$ on these new vertices is the identity correspondence. This yields uncolored rigid nonisomorphic graphs $A,B$ of equal order $m=\Theta(s)$.

Apply the construction of Theorem 1. Its input groups are trivial, so $\operatorname{Aut}X=1$. With the chosen prime scale,
$$
                N=\Theta(s^{1+\alpha}),\qquad s=\Theta(N^\eta).
$$

### Literal projection of all powers

Project $U_a$ to the formal correspondence sending position $i$ to $i+a$ in the same role. On equal attachment types use the identity between copies. On an $A$ to $B$ transition use the extension of $F$, and in the other direction its transpose. Use the same prescription in each of the two attachments. A private leaf follows its parent, the tree and cycle coordinates use their fixed correspondences, and all other entries are zero. Each resulting entry is a constant or one variable of the small colored system.

We check the projection at the level of polynomial derivations.

* The nonconstant permutation blocks are copies of $Y$ or $Y^\top$. Boolean, row, column and conflict axioms become zero or small-system axioms. The phase equations and $U_0=I$ hold identically.
* Adjacency conflicts internal to a variable block are small-system conflicts. Between slots the component correspondence preserves the entire pattern. Markers see exactly the prescribed colors, and the extra centers, joins, ports and bridges are attached uniformly or on fixed roles. Parent-leaf incidences use equality of parent indices. Thus a mismatch involving a copied index either has a zero factor or conflicts in a row or column of $Y$. Complementation preserves the mismatch test. This also covers the final copy of all vertices as leaves.
* In a product of two translations the constant parts compose as prescribed. On positions of types $A,B$ the only nontrivial return products are $F^\top F$ and $FF^\top$ with their copied roles. Indeed the sole exceptional position is of type $B$, so consecutive changes of type are opposite. The remaining cases use identities or a single transition. After the slot correspondence the return products use only $Y^\top Y$ or $YY^\top$ and identity blocks. Off-diagonal entries vanish by the row or column conflicts. On the diagonal, Boolean equations reduce sums of squares to sums, which are one. This derives every projected composition equation at degree at most two.

These derivations have polynomial total size in $N$. Substituting into a PC proof never increases the degree or the number of monomials on a line. Multiplication by a variable becomes multiplication by a variable, a zero line or a copy. Thus a size-$S$, degree-$d$ refutation would give one for the chosen small colored system of size at most $O(S)+\operatorname{poly}(N)$ and degree at most $\max(2,d)$. Lemma 3 proves both bounds, simultaneously for the same graphs in all characteristics.

### How to certify these very instances

Here is a deterministic refinement for the comparison colored by $c$ versus $c-1$. Complement, strip the final layer of leaves, and locate the central cycle as the largest component after deleting all bridges. Its length exceeds every attachment size. Orient the roles by the three degrees in the graph before bridge deletion. Detach the two port graphs at each position and recover their $Y$ parts using complement components by size. Strip the leaves of $Y$ and identify the marker path as above. The rigid tree is labeled by its center, arm lengths and distances. Transport each role label to its private leaves in the stripped layers, distinguishing the layers. Use the input phase color throughout.

All these operations respect isomorphisms. They can be made a total refinement by checking the structural conditions and using the original colors on failure, with a separate success flag. Every resulting cell on this family has bounded size, because the only multiplicities left come from the bounded original colors of $A^*,B^*$. Thus even the trivial subgroup gives constant local lists and bounded orbits of each pair block in Theorem 2. There are polynomially many cells and pairs. The exact comparison rules out the shift.

This separation illustrates where the lower bound applies. Treating cell permutations as groups and accumulating compatible cosets can succeed on examples that defeat small proofs in the direct action equations.
