# Mordell–Weil rank as the minimum cost over all tensor catalysts

Let $E/\mathbb Q$ have origin $O$, let $R$ be the coordinate ring of $E\setminus\{O\}$ over $\mathbb Q$ and $F$ its fraction field. Removing a closed point means allowing poles there. Count points, irrespective of degree. The Dedekind class group of $R$ identifies with $E(\mathbb Q)$ by quotienting the projective Picard group by the origin. Each nonzero class has a representative supported at a single rational affine point. See [Clark](https://arxiv.org/abs/0805.1082).

For $P\in E(\mathbb Q)$ take a fractional ideal $I_P$ of class $P$, with $I_O=R$. In $F^3$ take $J_P=I_P\oplus I_P^{-1}\oplus R$. Let $T_P$ be the coordinatewise trace product $\sum_i x_i y_i z_i$ on $J_P,J_P,J_P^{-2}$, using coordinatewise ideal powers. Choose determinant-one bases, identical on the first two slots. They exist by the Steinitz theorem since the determinant ideals are $R$.

**Theorem.** Fix a finite list $P_i$ including the origin. For every $k\ge1$, minimize the number of closed points removed to put the tensors
$$
T_{P_i}^{\otimes k}\otimes W
$$
in a single orbit, allowing any common nonzero three-slot tensor $W$ on finite free $R$-modules. The answer is exactly the rank of $\langle P_i\rangle$. A single catalyst depending only on $E$ realizes the minimum for every list and every $k$. The lower bound permits independent GL changes. The upper bound uses SL changes identical in the first two slots. There is no multiplication of the indexing points.

## Necessity for arbitrary catalysts

View tensors as multilinear forms. Quotient each catalyst leg by the kernel of contraction with that leg. This quotient is finite torsion-free, hence projective. It commutes with restriction to an open subset by exactness of localization. The product with a diagonal form has the direct sum of the respective twisted quotients on each leg, as can be checked over $F$ and by intersecting with the original lattices. Every equivalence induces equivalence on these quotients.

For a concise form over $F$ its centroid consists of tuples of endomorphisms giving the same form when applied separately in one slot. Each projection is faithful. The algebra is commutative since two actions on one slot can be moved to two separate slots in either order. On a direct sum the centroid is a product: testing all arguments but one in one block and moving an action to a different argument forces the off-block entries to vanish using an untouched third argument. These observations apply also to algebras with nilpotents. See [Centers of multilinear forms and applications](https://arxiv.org/abs/2110.07915).

Take the primitive idempotents $e$ of the generic catalyst centroid. Record for each the dimension $t_e>0$ of its first-leg image and the determinant class $c_e$ of the projection by $e$ of the quotient lattice. This projection is a lattice in the generic image even if $e$ does not preserve the original lattice. Isomorphisms permute the idempotents and their projected lattices.

The product is generically a direct sum of copies of the catalyst indexed by words of length $k$ in three symbols. On the first leg a word contributes the ideal $I_P^u$, where $u$ is the sum of its letters valued $1,-1,0$. Hence the recorded classes after removal of $S$ are
$$
c_e+t_e uP\quad\text{in }\operatorname{Pic}(R)/\langle [s]:s\in S\rangle.
$$
For the origin only the $c_e$ occur. If $P$ survives with infinite order in this finitely generated group, choose a homomorphism to the reals positive on it. Take an $e$ maximizing the value on $c_e$. The word $u=k$ gives a value strictly larger than the maximum for the origin, impossible. Thus every $P_i$ is torsion in the quotient, so the removed classes span their rational span or a larger space. This costs at least the stated rank.

## A single catalyst attaining the bound

Write $H=E(\mathbb Q)_{\rm tors}$. For each $h\in H$ take two copies of the one-coordinate product on $I_h,I_h,I_h^{-2}$ and take their direct sum $W_E$. Its three total lattices have determinant ideals principal since $2\sum_{h\in H}h=0$. Choose bases with identical first two bases. Here the determinant ideals need only be principal, not literally the unit ideal.

Remove the rational affine representatives of lifts of a basis of the image of $\langle P_i\rangle$ in $E(\mathbb Q)/H$, taking lifts in the subgroup. Each $P_i$ now equals some $h_i\in H$ in the restricted Picard group. For each word match target catalyst label $h$ with source label $h+u h_i$. Use the same matching on both copies. A multiplier taking the source first ideal onto $I_{P_i}^u I_h$ exists by equality of classes. Use it in both first slots and its inverse square in the last. This gives a GL equivalence from the origin product.

The permutation has sign one since the blocks are doubled. In the chosen free bases the first determinant is the product of the multipliers: the catalyst basis determinants cancel between source and target and the original three-dimensional bases have determinant one. The last determinant is the inverse square of the first for the same reason. The first determinant is a unit of the restricted ring. Correct one multiplier by its inverse and adjust its reciprocal square. This gives the asserted SL equivalence, including when no points are removed.

**Analytic consequence.** Maximizing the minimum over finite lists gives the Mordell–Weil rank by finite generation. Using the rank statement in OpenAI, *The strong Birch and Swinnerton-Dyer conjecture for elliptic curves over Q*, December 25, 2026, Theorem 1.1, as an external assumption identifies this number with $\operatorname{ord}_{s=1}L(E,s)$. No analytic input is used in the cost theorem.
