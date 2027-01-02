# Mixed conjugations of every connected compact semisimple group

Let $G$ be a connected compact Lie group and $\rho$ a continuous unitary representation on a nonzero finite-dimensional complex space $V$. Let $K_k$ be the convex hull of the conjugations by $\rho(g)^{\otimes k}$ on the full matrix algebra of $V^{\otimes k}$, $k\ge1$. A lift order is the size of one real symmetric positive semidefinite matrix sliced by affine equations and mapped affinely onto the body. Write $\infty$ if no finite order works, and take one for a point.

**Classification.** Suppose the connected center of $G$ acts by scalars. This includes every compact connected semisimple group and all irreducible unitary representations of compact connected groups. Remove the scalar action and work on the simply connected cover of the derived group, discarding simple factors that act trivially.

For $k=1$ the full list of finite cases, allowing arbitrary positive multiplicities of the indicated constituents, is

| Distinct constituents | Least order |
| --- | ---: |
| trivial alone | 1 |
| one standard doublet | 4 |
| one standard doublet and the trivial representation | 5 |
| two standard doublets on different simple factors, with no trivial representation | 8 |

A standard doublet is the defining complex two-dimensional representation on one $\mathrm{SU}(2)$ factor, trivial on the others. For every $k\ge2$ only the scalar case survives under the stated hypothesis.

The last row depends on taking the same group element in the left and right factors of a conjugation. In particular, two independent quaternion parameters can occur. Adding a single fixed complex line to that representation destroys every finite lift, as does a third independent doublet. The fixed line makes first moments visible.

## 1. Two obstructions

We use the [adjoint classification](../ExtremalStructures/AdjointChannels.md) and the [quadratic moment theorem](Moments.md). The inputs from the former are that the hull of the adjoint operators of a compact connected group fails to lift if its Lie algebra has a simple ideal of rank at least two, and the hull of their $k$th tensor powers fails for every nonabelian connected compact group when $k\ge2$. The latter statement for the simple rank-one factor says in particular that the hull of $R\otimes R$ for $R\in\mathrm{SO}(3)$ has no lift. The input from the moment theorem is that the joint moments through degree two of a pair of unit quaternions have no finite lift.

Let $H=\rho(G)$. Conjugation preserves the real subspace $\operatorname{Lie}(H)$ of skew-Hermitian matrices, with the adjoint action there. Restriction to its real tensor powers gives a linear image of $K_k$ (a real basis of a skew-Hermitian subspace is complex linearly independent). This proves the claimed higher-power obstruction when $H$ is nonabelian.

Under the hypothesis on the center, $H$ is abelian only in the scalar case. For one copy we may henceforth assume every active simple ideal has rank one. To justify the passage to the cover, the product of the connected center and the simply connected compact simple factors maps onto $G$ by the compact group structure theorem. Scalars cancel from conjugation, and the remaining simple groups act independently on the cover. They are copies of $\mathrm{SU}(2)$. For structure and representation theory see [Bröcker and tom Dieck](https://doi.org/10.1007/978-3-662-12918-0).

## 2. Elimination of higher weights and mixed factors

On the cover each irreducible block is a tensor product of $V_m=\operatorname{Sym}^m\mathbb C^2$ for the respective factors. We can first restrict to operators on a chosen such block. There we may keep the matrix algebra of a single tensor factor, tensored with identities on all others, thereby forgetting the other actions. In particular for any occurrence of $m\ge2$ we see the full conjugation representation on $\operatorname{End}(V_m)$.

As a complex representation this endomorphism space is

$$
 V_0\oplus V_2\oplus\cdots\oplus V_{2m}.
$$

Indeed $V_m$ is self-dual, and squaring its character $\sum_{j=0}^m z^{m-2j}$ gives the indicated sum of characters on a maximal torus. But $V_0\oplus V_2\oplus V_4$ is precisely $V_2\otimes V_2$, and $V_2$ is the complexified three-dimensional rotation representation by the adjoint action. Choose an intertwining isomorphism on that summand and take real parts in a basis coming from the real tensor square. This is a real linear extraction of $R\otimes R$ on the generators. Its image on the convex hull contradicts Section 1.

If an irreducible block contains two different active factors, both now standard, keep the traceless operators in each of those two slots and identities elsewhere. This gives $R\otimes S$ with $R,S$ ranging independently over $\mathrm{SO}(3)$. Take the face maximizing the matrix coefficient against $\omega=\sum_{i=1}^3 e_i\otimes e_i$ on both sides. Its value is $\operatorname{tr}(R S^T)\le3$, with equality exactly at $R=S$. This gives the same excluded hull by an affine section. It is important to impose equality by a supporting equation, since containment of an arbitrary smaller orbit would not suffice.

## 3. What the cross blocks remember

Only the trivial representation and standard doublets of individual factors remain. Repeating a block does not change the affine isomorphism type. Indeed, in bases adapted to the copies, every output block acts by $X\mapsto U_i X U_j^*$ on the corresponding input block, independent of the copy indices. One copy of each type therefore determines all the others by fixed linear maps.

Use the parametrization

$$
 U(q)=\begin{pmatrix}a+ib&c+id\\-c+id&a-ib\end{pmatrix},
 \qquad q=(a,b,c,d)\in S^3.
$$

The four constant coefficient matrices are a complex basis of the two-by-two matrices, by adding and subtracting the two diagonal and the two off-diagonal entries. On a cross block the entries of the operator are exactly the products $(U_i)_{pa}\overline{(U_j)_{qb}}$, by testing matrix units. Applying the inverse basis maps recovers every entry of $q_i q_j^T$, including the case $i=j$. Conversely these products recover the operator. A trivial block gives in addition every $q_i$ itself.

Consequently, with $s$ different doublets and no fixed vector the body is affinely isomorphic to

$$
 \operatorname{conv}\{qq^T:q=(q_1,\ldots,q_s),\quad |q_i|=1\}.
$$

With a fixed vector one adjoins a leading coordinate one to $q$ and gets exactly the moments through order two of $(S^3)^s$. If $s\ge2$ with a fixed vector this is excluded by [Theorem 1](Moments.md), or just by projection to the first two factors. If $s\ge3$ without a fixed vector, project to three blocks and impose $(q_3)_1^2=1$ as a supporting equation. On every surviving generator $q_3=\pm e_1$. Changing all signs together preserves $qq^T$, so one may always take $q_3=e_1$. The first two blocks now have their means as well as their quadratic moments, again impossible.

## 4. Exact orders in the remaining cases

For $s=1,2$ without a trivial summand the exact description is $Z\succeq0$ of order $4s$ with trace one on each diagonal four-by-four block. For $s=1$ with a trivial summand use order five with leading entry one and remaining diagonal block of trace one. To see sufficiency, each slice is compact by its fixed trace. At rank at least two the space of symmetric perturbations supported on the range has dimension at least three. The at most two scalar equations therefore permit a nonzero perturbation of both small signs. It follows that every extreme point has rank one and is among the indicated generators, after a common sign change if necessary.

The three slices contain positive definite matrices and have affine dimensions $9,34,13$ respectively. In each case the dimension already exceeds the dimension $r(r+1)/2$ of the symmetric matrices of the next smaller order $r$ (respectively $3,7,4$). This proves minimality. A scalar representation contributes only a point at every order.

The hypothesis on the center cannot simply be dropped. For example, the two characters $1,z$ of the circle yield a disk at one copy. The argument here leaves general systems of distinct central characters outside the classification.
