# Recovering the elliptic fibre of a Hilbert square

This note resolves the four-surface example of [the marked product test, §4](../SignedTorsionOperations/LastCM.md). Its signed sum **freely generates a normalized pre-lambda subring**. In particular its four Hilbert squares are distinct birational classes. The extra information comes from the integral cup product on an eigenspace of the third cohomology of a threefold.

More generally take any type-one part selected as in [Order two, §§2–3](../SignedTorsionOperations/OrderTwo.md). For a character $\theta$ of the group $H$ of [the marked product test](../SignedTorsionOperations/LastCM.md), put
$$
 A_\theta=\sum_i c_i\theta(g_i)X_{F_i}.
$$
Here $F_i$ is the Albanese fibre up to isomorphism. For type one this is the entire bare colour. **Freeness holds if $A_\theta$ and $A_{\theta^3}$ are both nonzero.** In particular this holds for any nonzero selected sum when $H$ has order prime to three. The argument is compatible with arbitrary integer signs and the other summands discarded by the selections.

## 1. An intrinsic involution on a threefold

A type-one surface has the form
$$
 S=(A\times F)/\langle(x,u)\mapsto(x+a,-u)\rangle
$$
for elliptic curves $A,F$ and a nonzero $a\in A[2]$. Write $E=A/\langle a\rangle$, $H_j=\operatorname{Hilb}^j S$ and $K_j$ for the zero fibre of the Albanese sum $H_j\to E$. Translation by $A$ acts on the base through the isogeny $A\to E$ given by $x\mapsto j\bar x$. Pullback by that isogeny is the product $A\times K_j$ by translation, so the fibres are smooth with torsion canonical class. They are connected. Indeed a nontrivial finite étale Stein factor would be an isogeny onto $E$ after choosing origins, and the Albanese universal property would give it a section as a group map. This is impossible for an isogeny of degree greater than one between elliptic curves.

We explain why in comparisons of ordered products $Y=\prod_i H_{j_i}(S_i)$ each weight-two letter yields an intrinsically matched threefold $K_2$ up to birational equivalence, with the involution $\tau$ induced by translation by $a$. We use this in the equivariant ordered comparison of [Order two, §2](../SignedTorsionOperations/OrderTwo.md), where all surfaces have been selected to be type one.

The translation group $\prod_i A_i$ acts faithfully. A translation trivial on the surface would have to act trivially on the base and then cannot be the nontrivial inversion on the general fibre. An automorphism acting trivially on the Hilbert scheme fixes every general unordered tuple, forcing it to fix each point by varying the remaining points. Its translation Lie algebra spans the global vector fields on $Y$. In fact each higher letter has at most one independent vector field by the torus dimension in the [splitting cover calculation, §2](../TorsionSurfaceOperations/README.md), and the bare letter has one by taking invariants on $A\times F$.

Birational identifications between the ordered products are isomorphisms in codimension one and therefore identify global vector fields. They intertwine the translation groups under a group isomorphism. To see this directly, flows of corresponding vector fields agree under the identification for small complex times on an open neighbourhood where the map is an isomorphism. The resulting equality of rational maps holds for every time by subdivision. The exponential maps of the complex tori are surjective and faithfulness identifies their period lattices in both directions. The associated base isomorphism on the Albanese varieties, up to translation, consequently matches the kernels of the translation actions on their bases.

On a general Albanese fibre the comparison gives a birational identification of products of the $K_j$ equivariant for these kernels. Each higher factor has its vertical tangent projector already on $H_j$, using the product over the isogeny above. The deck changes act by translations on the base and fixed automorphisms on the fibre, so the projector descends. On the splitting cover it is the nonflat projector of rank $2j-1$. Indeed the map to $E$ on that cover factors through its one-dimensional torus by an isogeny up to translation, since the nonflat factor has no one-forms. The horizontal direction is given by global vector fields. Thus the matched projectors of the ordered comparison identify these individual vertical distributions. Restricting to a general fibre gives the same matching there.

The rational map to one matched higher factor therefore depends only on the corresponding source factor. Its differential on each complementary direction vanishes, so on a general complementary slice the map is constant in characteristic zero. Taking a general fixed complementary point exhibits the required rational factorization. The inverse gives birationality of the individual matched factors. The maps on these factors intertwine the images of the base kernels. For $j=2$ the translation kernel on that factor before taking its image is
$$
 \{x\in A:2x\in\{0,a\}\}.
$$
Its subgroup of doubles is $\{0,a\}$. The action of $a$ on $K_2$ is nontrivial, since on a general pair of distinct base points it inverts both fibre coordinates. Thus the square subgroup of the image has exactly one nonidentity element, namely $\tau$. This proves the claimed intrinsic matching, without requiring the base isomorphism to respect individual coordinates.

## 2. Exceptional elliptic curves and the integral pairing

Put $K=K_2$. Its symmetric-product model is the quotient of $T=A\times F\times F$ by the commuting involutions
$$
 c(x,u,v)=(x+a,-u,-v),\qquad s(x,u,v)=(-x,v,u).
$$
Indeed for an ordered pair whose bases sum to zero in $E$, choose lifts with base coordinates $x,-x$ in $A$. The remaining lift ambiguity is $c$ and the unordered choice adds $s$. The fixed loci of $s$ and $cs$ are respectively
$$
 2x=0,\quad u=v,\qquad\text{and}\qquad
 2x=a,\quad u=-v .
$$
These are eight disjoint copies of $F$. The free involution $c$ pairs them, giving four curves in the quotient. The [blow-up description of the Hilbert square, §2](https://math.vanderbilt.edu/rasdear/Hilb2_surfaces-selecta.pdf#page=6) identifies $K$ with the quotient of the blow-up of $T$ along the eight curves by the same group. Indeed the ordered double cover in the Hilbert-square construction is blown up along the diagonal. Restriction to the sum fibre commutes with this blow-up since the sum on the diagonal is twice the Albanese map, hence smooth. Pulling back to the simultaneous lifts gives exactly the two indicated kinds of centres.

The four exceptional divisors in $K$ are ruled over $F$ with normal degree $-2$ on each ruling. In the two normal coordinates at a fixed curve the stabilizer acts by simultaneous negation, so after the blow-up it fixes the exceptional divisor and squares the transverse parameter in the quotient. This doubles the normal degree from $-1$ to $-2$.

In the chosen model $\tau$ is translation $x\mapsto x+a$ with $u,v$ unchanged. It acts trivially on the cohomology of $T$ and acts by inversion on each exceptional base curve after using $c$ to return to the chosen representative. By the rational blow-up formula and finite group invariants the entire minus eigenspace in $H^3(K,\mathbb Q)$ comes from those four curves. More explicitly, on the blow-up the extra groups are the eight copies of $H^1(F,\mathbb Q)(-1)$, with the stabilizer acting trivially on each and $c$ pairing the copies. Their invariant part is four copies with $\tau=-1$.

Write $W=H^1(F,\mathbb Z)$, with its unimodular alternating form. Modulo torsion, the integral minus eigenspace $L$ contains the sublattice $L_0=W(-1)^4$ obtained by pulling to the exceptional divisors and applying Gysin. The cup pairing on it is the orthogonal sum of $-2$ times the alternating forms by the self-intersection formula and disjointness. In particular the map is injective, and the rational description gives
$$
 L_0\subseteq L\subseteq\tfrac12 L_0.
$$
The second inclusion uses the integral pairing with $L_0$.

The lattice $L$ with Hodge structure and pairing is preserved by the birational identifications in §1. Indeed smooth threefolds with torsion canonical bundle are isomorphic in codimension one under a birational map. This also follows by comparing a common pluricanonical generator on a resolution, since precisely the exceptional divisors occur with positive multiplicity for each morphism to a smooth model. Restriction on third cohomology to the common open is injective by cohomology with supports, as the omitted locus has complex dimension at most one. The graph correspondence and its transpose on integral third cohomology restrict to the mutually inverse identifications there, hence are inverse on the compact models. They are adjoints for cup product and are Hodge maps. Equivariance carries the minus eigenspaces to one another.

## 3. Recovering $F$ from the saturated lattice

The subgroup $L/L_0$ in $(W/2W)^4$ is of the form
$$
 B\otimes_{\mathbb F_2}(W/2W)
$$
for a subspace $B\subseteq\mathbb F_2^4$. To see this, vary $F$ through elliptic curves with a chosen origin, keeping $(A,a)$ fixed. The blow-up and quotient description gives a smooth proper family, since the centres are disjoint smooth families and after blowing up the local quotient squares one normal coordinate. The exceptional Gysin maps and $\tau$ are defined in family, so the subgroup is preserved by the simultaneous elliptic monodromy. Concretely take marked lattices over the upper half-plane. The subgroup is constant in the topological trivialization of cohomology there, and changes of lattice basis by $\operatorname{SL}_2(\mathbb Z)$ act simultaneously on the four copies and fix their labels. The reductions of these changes generate the full matrix algebra on $W/2W$ as an algebra, since subtraction of the identity from the elementary shears gives both off-diagonal matrix units. An invariant subspace therefore has the displayed tensor form.

Integrality of the cup pairing says $B$ is self-orthogonal for the standard dot product modulo two. Indeed pairing two half-vectors from the displayed tensor subspace gives one half the dot product times the alternating pairing, up to sign. Thus $\dim B\le2$ and all its vectors have even weight. The translation kernel of §1 acts transitively on the four exceptional curves. Their labels are the four points of $E[2]$ over which the two surface points coincide in the sum fibre, and the kernel maps onto $E[2]$. On each copy of $F$ the induced identifications are identity or inversion in the chosen lifts, identical modulo two. Hence $B$ is invariant under this transitive permutation group.

There are just three possibilities up to coordinate permutation.

* If $\dim B=0$, then $L=L_0$.
* If $\dim B=1$, its generator is the all-ones vector by transitivity.
* If $\dim B=2$, it contains the all-ones vector since this lies in $B^\perp=B$. A second generator has weight two, so $B$ is generated by the indicators of two disjoint pairs.

The dimension is the same for two isometric lattices because their discriminants determine $[L:L_0]$ and the discriminant of $L_0$ is fixed.

In the first case $L$ is an orthogonal sum of four elliptic lattices with the same scaling. In the last case it is again such a sum, with scaling one in absolute value. For a pair of indices take the two half-sum and half-difference vectors in the index lattice, each tensored with $W$. They generate the enlarged pair and are orthogonal with the asserted scaling. In either case an integral Hodge isometry gives a matrix of integral Hodge maps between the two elliptic lattices after removing the common Tate twist. In each column the determinants of the entries sum to one by the pairing identity. Every nonzero such map comes from an elliptic isogeny by the complex lattice description, with determinant its positive degree. Thus a degree-one isomorphism occurs.

In the middle case work in the original rational coordinates. Let the isometry have entries $M_{ij}$, rational Hodge maps from $W$ to $W'$ for the two fibres. Each $2M_{ij}$ is integral because $L_0$ maps into $\tfrac12 L'_0$. In each column these doubled maps are identical modulo two by the all-ones condition in the target. Their determinants sum to four by the pairing identity. If one has nonzero reduction then all four are nonzero, so each has degree one. Otherwise all $M_{ij}$ in that column are integral and their determinants sum to one. Again $F$ and $F'$ are isomorphic.

This proves that each individual weight-two letter can be coloured by its elliptic fibre up to isomorphism, compatibly with the permutations of the ordered presentation. In particular the four Hilbert squares in [the example](../SignedTorsionOperations/LastCM.md) are distinct. The two choices of pointed base there have nonisomorphic underlying curves, detected by the Albanese, and at fixed base the two fibres are nonisomorphic, detected by $L$.

## 4. A third-power character test

Use the selected type-one list and a character $\theta$ as in the opening statement. Write $q_i=\theta(g_i)$ and
$$
 a_F=\sum_{F_i\simeq F} c_i q_i,\quad
 d_F=\sum_{F_i\simeq F} c_i q_i^2,\quad
 h_F=\sum_{F_i\simeq F} c_i q_i^3,\quad
 C=\sum_F a_F .
$$
The vectors $a$ and $h$ are nonzero by hypothesis. If $C\ne0$ or $d$ is nonzero the earlier [character criterion](../SignedTorsionOperations/LastCM.md) suffices. Suppose $C=0$ and $d=0$.

In the reduced forest test use variables $X_F$ for bare letters, $Y_F$ for letters of weight two and one uncoloured variable $Z_j$ at each weight $j\ge3$. The character-weighted images of the direct symmetric powers are the coefficients of
$$
 B(t)=\prod_i\left(1+q_i X_{F_i}t+q_i Y_{F_i}t^2+
                 q_i\sum_{j\ge3} Z_jt^j\right)^{c_i}.
$$
This follows exactly as in [Order two, §4](../SignedTorsionOperations/OrderTwo.md), since each orbit contributes its pointed class once. It suffices to prove independence of the positive coefficients of $\log B(t)$, an invertible triangular change over $\mathbb C$. In orders one through four they are
$$
 \sum_F a_F X_F,\quad
 \sum_F a_F Y_F,\quad
 \tfrac13\sum_F h_F X_F^3,\quad
 \sum_F h_F X_F^2Y_F-\tfrac14\sum_i c_i q_i^4X_{F_i}^4 .
$$
They are independent. The rows $a$ and $(h_F X_F^2)_F$ are independent over the rational function field since $a$ has at least two nonzero entries by $C=0$, and $h$ has at least one. These are the two gradient rows in the $X$ variables for orders one and three, and in the $Y$ variables for orders two and four. The block triangular Jacobian has rank four.

For $n\ge5$, differentiating the logarithm in $Z_{n-2}$ gives zero in all orders below $n$ and coefficient $\sum_F h_F X_F^2\ne0$ at order $n$, by $C=0$ and $d=0$. This successively proves algebraic independence. The remaining reduced tree variables are adjoined by the same full row rank induction of [Order two, §4](../SignedTorsionOperations/OrderTwo.md). The extra weight-two colours simply distinguish additional letter variables. This proves the freeness assertion.

When $H$ is finite of order prime to three, choose a character with $A_\theta\ne0$ by separation of the distinct marked base and fibre pairs. Cubing its values is a cyclotomic automorphism, giving $A_{\theta^3}\ne0$. For the four-surface example the two pointed classes differ by a nontrivial class of order two. A character nontrivial on that difference gives $A_\theta$ equal up to a nonzero scalar to the difference of the two bare variables, and $A_{\theta^3}$ is nonzero as well.

This leaves other character supports and the second bielliptic type for separate analysis. In particular this proof does not assume that all products of elliptic curves have cancellation.
