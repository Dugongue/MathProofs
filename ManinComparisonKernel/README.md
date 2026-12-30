# Manin's bilinear systems inside a common kernel of local and motivic comparisons

Let $R=K_0(\operatorname{Var}_{\mathbb Q})$. Let $I$ be the intersection of the kernels of base change to each completion of $\mathbb Q$, base change to its algebraic closure, and the integral Chow motivic measure. Define $\bar R=R/(\mathbb L)$ for the affine line $\mathbb L$, and let $\bar I$ be the image of $I$ there. We take the image because the Chow measure itself need not kill $\mathbb L$.

There is a **single** difference $\delta=[X_1]-[X_0]\in I$ for which the following holds. Both varieties are smooth projective geometrically integral with ample canonical bundle, index one and nonempty étale Brauer–Manin sets. They occur as full one-step extension schemes of two marks on one smooth rational cubic. They are isomorphic over each completion and have isomorphic integral Chow motives, even with the comparisons on finite étale covers of [Exact companions, §6](../ExactCompanions/README.md).

Fix any integer $k\ge1$ and integral bilinear map
$$
 B: \mathbb Z^m\times\mathbb Z^n\longrightarrow\mathbb Z^p.
$$
Use its same integral structure constants for multiplication of elements in $R$. For any finite system with integral data $a_{ijq},c_q$ consider
$$
 \sum_{i,j} a_{ijq} B(u_i,v_j)=c_q\delta^{2k},\qquad c_q\in\mathbb Z^p .
$$
Even though all the displayed comparisons send this system to one with the zero solution, the following tests are equivalent.

1. The original integral system with right sides $c_q$ has a solution in integers.
2. The displayed system has a solution with all coordinates in $I^k$.
3. It has a solution with all coordinates in the full ring $R$.
4. Its reduction has a solution with all coordinates in $\bar I^k$.
5. Its reduction has a solution in the full ring $\bar R$.

Consequently for **every nonzero** $B$ each of these problems on the indicated integral input codes is computably enumerable complete by [Ganz, Theorem A](https://hexagonmath.org/pdf/2612.00484v2#page=2). This includes the restriction to at most two signed terms per row, a fixed finite list of right sides, bounded occurrences and bounded primal pathwidth from that theorem. For the zero map all the tests reduce to checking that the integral right sides vanish. This is an application of the bilinear theorem, not a new proof of its arithmetic input. It requires no Diophantine definition of the integers inside the rationals.

## 1. The component measures

For every field extension $E/\mathbb Q$ define a unital ring homomorphism $\chi_E:R\to\mathbb Z$ by base change to $E$ and the following prescription on smooth projective varieties over $E$. Count the connected components with at least one $E$-point, counting each such component once regardless of its number of points.

This is additive by [Bittner's presentation, Theorem 3.1](https://arxiv.org/pdf/math/0111062). A smooth connected projective component remains connected after blowing up a smooth centre of positive codimension and has a point exactly when its blowup does. A point off the centre lifts uniquely, and over a point on the centre the projective space of normal directions has a point. The exceptional projective bundle contributes exactly the count of the centre. Components entirely in the centre cancel separately in the blowup relation.

For multiplicativity, the product of two pointed connected smooth components is geometrically integral because each such component is geometrically integral. Indeed after separable closure the disjoint geometric components are transitively permuted, and a rational point singles out a fixed component. If one factor has no point, no component of the product has one. This proves multiplicativity on the additive generators, and the class of a point maps to one. Since the projective line and a point both have value one, $\chi_E$ kills $\mathbb L$. This measure does not count the points of a general open variety.


## 2. Exact transfer

Choose the pair in the statement by the cited exact companion theorem with point counts one and zero respectively. Then $\chi_{\mathbb Q}(\delta)=1$. The local, geometric and integral motive isomorphisms place $\delta$ in $I$.

Multiply every coordinate of an integral solution by $\delta^k$. Bilinearity gives a solution with the required right sides in $I^k$, hence also in its image modulo $\mathbb L$. Conversely applying $\chi_{\mathbb Q}$ coordinatewise to a solution in either full ring gives an integral solution with exactly the original right sides. This proves all the equivalences. Nothing requires the unknowns in the converse to be multiples of $\delta^k$.

The transformation leaves the incidence of variables with equations unchanged and simply replaces each fixed right side by a fixed vector of virtual classes. In particular the completeness claim concerns a finite-alphabet family of inputs, without requiring a decision procedure for equality of arbitrary classes of varieties or even an enumeration of the common kernel. Applying any of the comparisons to the equations gives zero right sides. In the full ring this also happens after a single fixed finite splitting extension of the two forms.

## 3. Independent integral evaluations at finitely many number fields

In fact for each $k\ge1$ the joint map
$$
 I^k\longrightarrow \prod_{E}\mathbb Z,\qquad
 z\longmapsto(\chi_E(z))_E
$$
has dense image in the product of discrete rings over all number fields up to isomorphism. The same holds on $\bar I^k$.

Fix pairwise nonisomorphic fields $E_1,\ldots,E_s$ and a degree bound containing them. For each $i$ use two labels in the one-column construction of [Exact companions, §6](../ExactCompanions/README.md). Replace the rational point blocks for the first label by copies of $\operatorname{Spec}E_j$ for all $j$ admitting an embedding of $E_i$ into $E_j$, and for the second by the same list with $i$ removed. Each block is multiplied by its label coset scheme. Retain the auxiliary finite scheme for the local points and index. These are finite étale input schemes, embedded over the rationals in separate projective blocks, so the invariant equation and smoothness arguments of that construction apply without change.


Let $\delta_i$ be the first class minus the second. Both smooth companions are geometrically integral. Over $E_l$ only the matching coset can contribute a point, and the possible blocks are exactly those fields embedding into $E_l$. Thus the first variety has a point exactly when $E_i$ embeds into $E_l$. The second has one exactly when such an embedding exists and $l\ne i$. Indeed when $l\ne i$ one may use the block $E_l$ itself. For $l=i$ a two-way embedding would give an isomorphism. Hence
$$
 \chi_{E_l}(\delta_i^k)=
 \begin{cases}1&l=i,\\0&l\ne i.\end{cases}
$$
Each $\delta_i$ lies in $I$. Integer combinations of their powers realize every prescribed finite list of values. This proves density. The result makes no claim that these classes are orthogonal idempotents in $R$.

In particular every power $I^k$ surjects onto every finite product of copies of $\mathbb Z$ via these measures. For a single selected field the proof of §2 works with $\delta_i$ using that field's measure. It still works if every unknown is additionally required to vanish under the measures at all the other selected fields, since the scaled integral witnesses already satisfy these constraints.
