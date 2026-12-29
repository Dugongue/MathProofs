# Integral nilpotent pencils of one Jordan type encode arbitrary matrix tuples

Fix $q\ge1$ and choose $r,s\ge1$ with $rs\ge q$. Set $a=2+r+s$ and $c=10a$. For every commutative ring $R$, from any $q$ ordered endomorphisms of a finite free $R$-module $V$ one can form a pair $A,B$ on $V^{\oplus c}$ with the following properties.

* For every $x,y\in R$ with $xR+yR=R$ the pencil $xA+yB$ is conjugate **over $R$** to a direct sum of standard nilpotent blocks of size five.
* For the same pairs $x,y$, the matrix
$$
 W(x,y)=(I+xA)(I-yB)^{-1}
$$
is conjugate over $R$ to a direct sum of standard unipotent blocks of size five. In particular
$$
 I+A,\qquad (I-B)^{-1},\qquad W(1,1)^{-1}
$$
are three matrices of the same unipotent type with product one.
* The simultaneous intertwiners from one encoded pair to another are precisely $c$ diagonal copies of an intertwiner of the original tuples. Every simultaneous invariant submodule consists of $c$ copies of a unique invariant submodule of the input. Both assertions also hold for the displayed multiplicative triple and for the additive triple $A,B,-A-B$.

The construction is polynomial over $\mathbb Z$ and commutes with base change. For ordered pairs the size multiplier is just $50$. In particular a pair may encode two completely arbitrary matrices even though **every** nonzero linear combination of the outputs over a field has identical Jordan type.

For the general setting of additive and multiplicative triples see [Kostov's survey on the Deligne–Simpson problem](https://arxiv.org/abs/math/0206298). Here we study a representation embedding with prescribed common invariant objects. We use the two shifts from [three unipotent monodromies](UnipotentTriples.md). The multiplicative triple below is algebraically constructed. No claim identifies its entries with analytic monodromy matrices.

## 1. Recovering submodules and intertwiners

Write $D_1,\ldots,D_q$ for the input endomorphisms. On $V^{\oplus a}$ let $J$ be the upper shift of identity blocks. Put the identity at block $(a,1)$ of $K$ and place the $D_i$ in fixed distinct positions of the rectangle of rows $2,\ldots,r+1$ and columns $r+2,\ldots,r+s+1$, putting zero elsewhere. Then $J^a=K^2=0$. We have $J^{a-1}K=e_{11}\otimes I$, so $K$ times this element gives $e_{a1}\otimes I$ and powers of $J$ on the left and right give all block matrix units. Invariance under $J,K$ therefore means taking $a$ copies of one submodule stable under the $D_i$.

Now use
$$
 G=\begin{pmatrix}I&I+J\\0&I\end{pmatrix},
 \qquad H=\begin{pmatrix}0&-I\\I&K-I\end{pmatrix},
 \qquad P=HG.
$$
On five copies of the resulting module $E$ use the upper shift $A$ with identity blocks and lower shift $B$ with successive blocks
$$
 b_1=(I+H)G,\qquad b_2=-G,\qquad b_3=PH,\qquad b_4=-P(I+H).
$$
As shown in Sections 1–2 of the preceding proof, all $b_i$ are invertible. The generated algebra recovers the five-by-five block matrix units and the blocks $G,H$, then the two-by-two units and the blocks $J,K$. The recovery works over $R$ by the same identities, using the characteristic polynomial of the invertible block $b_4b_3b_2b_1$, which has unit constant term. It requires no hypotheses on a submodule. This proves the assertion on submodules. Conversely the repeated copies of any invariant submodule are invariant, directly from the construction.

For an intertwiner use its graph in the direct sum. Encoding commutes with direct sums up to the fixed regrouping of coordinates. The graph is invariant exactly for an intertwiner. By the submodule assertion it consists of copies of one submodule, necessarily a graph as its first projection is an isomorphism. This gives the asserted description in both directions. The multiplicative triple generates the same unital algebra as $A,B$ because $(I-B)^{-1}$ is a finite geometric series and the inverse of a unipotent with fifth-power-zero difference from one is again polynomial in it. The same graph argument applies.

## 2. A free kernel for the whole pencil

Let $N=xA+yB$. On even block positions the square of $N$ is
$$
 \begin{pmatrix}xyP&x^2I\\-y^2P^2&-xyP\end{pmatrix}.
$$
It squares to zero. Since $N$ interchanges odd and even positions this gives $N^5=0$ identically as a polynomial, without a condition on $x,y$.

Suppose $xR+yR=R$. On the open set where $x$ is a unit, the last block and its four successive images under $N$ give a basis by triangularity. Where $y$ is a unit the same holds from the first block, since the $b_i$ are invertible. The following single map identifies $E$ with $\ker N$ on both opens.
$$
 v\ \longmapsto\
 (x^2v,0,-xy b_1v,0,y^2 b_3 b_1v).
$$
Indeed it lands in the kernel by direct multiplication. On the first open the first component determines a kernel vector uniquely by the consecutive row equations. On the second open the last component determines it by reverse substitution. Thus the kernel is globally free. Also $\operatorname{im}N^4=\ker N$ by the local bases. Lift a basis of the kernel through $N^4$. The lifts and their four successive images are a basis, as can be checked in every residue field by applying descending powers of $N$ to a proposed relation. Here the lifted kernel basis remains a basis after reduction by the local descriptions. This gives global conjugacy.

## 3. The multiplicative family

Put $T=W(x,y)-I=N(I-yB)^{-1}$. For a central indeterminate $z$,
$$
 (zI-T)(I-yB)=zI-\big(xA+(1+z)yB\big).
$$
The parenthesized matrix on the right has fifth power zero over the polynomial ring by Section 2. Consequently
$$
 (zI-T)^{-1}=(I-yB)\sum_{j=0}^4 z^{-j-1}\big(xA+(1+z)yB\big)^j.
$$
Compare the coefficient of $z^{-6}$ in the formal expansion at infinity. On the right it vanishes, while on the left it is $T^5$. Thus $T^5=0$.

For a unimodular pair $x,y$, the kernel of $T$ is $(I-yB)\ker N$, free with the same basis description after any base change. Over every residue field its dimension is one fifth of the total, so every Jordan block has size five. It follows that $T^4$ surjects onto the displayed kernel by Nakayama's lemma applied locally to its cokernel. Lift a basis again to get global conjugacy. The inverse $W(x,y)^{-1}$ also has this type since its difference from identity is $-T(I+T)^{-1}$, with the same kernel and images of powers.

## 4. Consequences

The input and output invariant-submodule descriptions preserve inclusion, sums and intersections. Local direct summands correspond to local direct summands by the repeated-copy description. Thus every scheme of invariant flags of specified ranks for the input is identified with the scheme for the output at ranks multiplied by $c$. This holds on all test rings. In particular applying the construction to the initial tuple in [the projective scheme construction](InvariantPlanes.md) realizes every projective scheme of finite presentation over $\mathbb Z$ as a common invariant-plane scheme of a pencil of this type, or of a product-one triple of integral unipotents with all blocks of size five.

Over a field the same construction preserves simplicity and indecomposability by submodule correspondence and preservation of endomorphism rings. The functor is exact, since on underlying modules and maps it takes a fixed number of copies. For a pair of square matrices this gives a fully faithful exact encoding in dimension $50\dim V$, with no separate choices for different fields. These are informal proofs.
