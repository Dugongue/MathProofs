# One concise tensor with exactly the scalar ambiguity

Let $k=\mathbb F_3$. On three nonzero covariant modes the four triples
$$
(\lambda I,\mu I,(\lambda\mu)^{-1}I),\qquad \lambda,\mu\in k^\times
$$
always stabilize a tensor. Call a tensor **projectively rigid** when these are its only rational automorphisms. For based diagrams of named spaces, pins and linear and bilinear arrows rigidity means a trivial rational automorphism group. All modes are ordered.

**Theorem.** A deterministic polynomial-size construction sends a diagram to one concise three-tensor with even dimensions in all modes. Between diagrams of a common format we have a bijection
$$
\operatorname{Iso}_{\rm tensor}\simeq
(k^\times)^2\times\operatorname{Iso}_{\rm diagram}
$$
compatible with composition. Any three prescribed products of vertex determinants can be made the three physical signs independently. In particular one can repeat one sign on all modes. A rigid input gives a projectively rigid tensor with exactly four witnesses for each positive ordinary comparison.

## Data rectangles

Use a type for each vertex and a further scalar type $0$ with required map $g_0=1$. Replace pins by linear arrows from this type. Build $U,V$ from named copies of the types, including at least two of each on each side. Distinguish unit vectors $u_0,v_0$ in the first scalar copies. We will force row and column maps $F,G$ to act on each type identically across its copies on that side, fixing these two vectors. The remaining conditions are encoded by a subspace $L\subset U\otimes V$. Use fresh row and column copies for **every** rectangle below, including repeated types.

* For each original type $i$, include $(x\otimes1,1\otimes x)$ in rectangles of types $(i,0),(0,i)$ for all $x$. This identifies the maps on the two sides.
* For a linear arrow $A:i\to j$, include $(x\otimes1,x\otimes1,Ax\otimes1)$ in three rectangles.
* For a bilinear arrow with linearization $B:i\otimes j\to l$, include $(w,w,Bw\otimes1)$ in rectangles of types $(i,j),(i,j),(l,0)$ for all $w$ in the full tensor product.

Take their direct sum as $L$ with bases given by the standard input bases. Every nonzero element has rank at least two by disjointness of all row and column sets. With the required block form, carrying $L$ to its target is precisely the diagram condition, by projection to the rectangles.

## Forcing the blocks

On $U$ take a list $B_1,\ldots,B_s$ of two identities, the projections onto all copies and identity transfers from each copy of a type to every other copy of that type, zero elsewhere. Commuting with these operators enforces the required repeated block form. Make the corresponding list $C_1,\ldots,C_t$ on $V$.

Adjoin anchor spaces $A_0,B_0$ with bases $a_i,b_i$ of equal length $m>\max(s,t)+2$, $m\ge7$. On the indices use a triangle with pendant paths of lengths $0,1,m-4$ at its three vertices. This graph is connected, noncomplete and nonbipartite, and the unique cycle and distinct lengths make it rigid. Let $J$ be its adjacency matrix and $D$ the span of the diagonal units in $A_0\otimes B_0$.

In $(A_0\oplus U)\otimes(B_0\oplus V)$ take the slice space with summands
$$
D,\quad kJ,\quad
P(U)=\left\{\sum_{i=1}^s B_i u\otimes b_i\right\},\quad
Q(V)=\left\{\sum_{i=1}^t a_i\otimes C_i v\right\},\quad
kZ,\quad L ,
$$
where
$$
Z=u_0\otimes b_m+a_m\otimes v_0+a_1\otimes b_2.
$$
These are independent by block locations, the unused last indices and the identity entries. Use the indicated bases with $P,Q$ applied to standard bases. Diagonal slices supply all anchors and the first identity entries supply all data rows and columns by contraction. The resulting tensor is concise.

The only rank-one lines are the individual diagonal units. Projection to $U\otimes V$ first kills the $L$ part of a rank-one candidate. For a decomposable tensor with that projection zero at least one mixed block is zero, forcing the $Z$ coefficient to vanish by the last indices. For any nonzero input to either operator list, transfers from one nonzero component to two copies give independent columns or rows. Thus both mixed blocks vanish. In $D+kJ$ a nonzero adjacency coefficient gives no zero row or column, so rank one would force all entries nonzero, contradicting a missing off-diagonal edge.

## No extra automorphisms

Comparisons preserve the anchor subspaces and act there by monomial maps with common permutation. The pure anchor intersection is $D+kJ$. The image of $J$ has zero diagonal, hence is a nonzero multiple of $J$. Its permutation is therefore trivial by graph rigidity. The multipliers satisfy $p_i q_j=c$ on every directed edge. Even walks connect every pair in a connected graph with an odd cycle, so all $p_i$ coincide and all $q_j$ coincide. Divide the two maps by these scalars.

The normalized maps have data quotient maps $F,G$ and possible shears $f:U\to A_0$, $g:V\to B_0$. On $P(u)$ the only possible components of the image are in $P(U)$ and $D+kJ$, since the other mixed block and the lower right block vanish. Its first mixed column gives $P(Fu)$ as mixed part. The others imply that $F$ commutes with every $B_i$. The anchor error has columns $f B_i u$ followed by zeros. A zero column forces the $J$ coefficient to vanish since every vertex has a neighbor. The first two columns are identical because the list starts with two identities. For a diagonal matrix this forces both to vanish, so $f=0$. The same argument with rows on $Q(V)$ gives $g=0$ and commutation of $G$ with every $C_i$.

The image of $Z$ has coefficient one on $Z$ since its anchor part is $a_1\otimes b_2$ and this unit is outside $D+kJ$. Its last mixed column and row give $Fu_0=u_0$, $Gv_0=v_0$. Thus both scalar types are fixed. The lower right block now gives exactly the comparison of $L$. Conversely every diagram comparison extends uniquely in normalized form. The slice basis is independent, so the third map is forced, and its physical action is the inverse transpose of the induced slice action. This proves the bijection including compatibility with composition.

## Three independent signs

Write $\delta_i=\det g_i$ and $\delta_0=1$. In normalized form the first two signs are the products of $\delta_i$ counted with the copy multiplicities in $U,V$. The third is the product of these two signs (from $P,Q$) and the determinant on $L$. In $L$ an equality or linear arrow with input $i$ contributes $\delta_i$ and a bilinear arrow with inputs $i,j$ contributes $\delta_i^{\dim X_j}\delta_j^{\dim X_i}$, by projection onto the first input rectangle. All other slice summands have determinant one.

Choose $L$ to have the product needed after dividing the desired third sign by the two desired first signs. To toggle any exponent add a fresh rectangle pair $(x\otimes1,x\otimes1)$ of input type $i$, which imposes no condition. Now choose the parities of the copy counts on both sides by adding unused copies to produce the first two signs. Such copies are still linked by transfers. Fix the parity of $m$, say even, and add scalar copies on each side to make both mode sizes even. The slice dimension is
$$
m+2+\dim U+\dim V+\dim L.
$$
If correction is needed, add a scalar rectangle pair to $L$ (two scalar copies on each side, leaving both parities unchanged). Complete all copy lists before forming the operators. Finally take $m$ of the chosen parity large enough. All counts and table sizes are polynomial. Even dimensions remove the two free scalar contributions to all three signs.

The construction combined with [the central sign quotient](seventeen-algebra.md) identifies rigid diagram sign recovery with the corresponding even-format projectively rigid tensor problem, allowing the ordinary comparison test. It also embeds arbitrary fixed-sign diagram comparisons in concise even-format tensors carrying the same fixed sign on all modes. The extra automorphisms of a nonrigid diagram remain present.
