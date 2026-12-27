# Determinant-only recovery with unknown couplings between large special linear projections

Work over $k=\mathbb F_3$. Consider trilinear forms on three ordered spaces with matched direct-sum decompositions. The allowed maps respect the indicated summands. Each large summand is an $E$-space of dimension $d_i\ge5$, for a common finite extension $E/k$, and maps there are $E$-linear. The form itself need only be $k$-trilinear. Other summands are arbitrary $k$-spaces of dimensions at most $b$. Assume
$$
|\mathrm{GL}_b(k)|<\min_i |\mathrm{PSL}_{d_i}(E)|.
$$
The labels large and small refer to this partition. In particular one may take $E=k$ and all small dimensions strictly below the large ones.

**Theorem.** Suppose the projection of the source stabilizer onto **each** large summand contains its full special linear group. No independence of these projections is assumed. No coupling classes, group generators, matched pairings or transporter are supplied. For any prescribed determinant triple over $k$, one ordinary three-tensor decision query of size $2^{O(b)}\operatorname{poly}(N)$ suffices, where $N$ is the explicit input size including field and block descriptions. The same bound applies to constructing the query. There is a checkable structural certificate below which suffices even without the projection hypothesis.

Thus logarithmic small dimensions permit determinant recovery using at most eight ordinary decisions. There is no exponential charge for any large dimension or field degree. For an unmarked problem this conclusion requires that the displayed matches and linearities already hold for every transporter, or that a covering list of such cases be supplied. We prove the result for the specified block action.

## 1. What the projections force

Write $G$ for the source stabilizer. Successively restrict it to the kernel of each small action. Every large projection still contains $S_i=\mathrm{SL}_{d_i}(E)$. Indeed the new projection is normal in the preceding projection with index at most $|\mathrm{GL}_b(k)|$. Its intersection with $S_i$ cannot be central by the order bound and hence is all of $S_i$.

For clarity, a noncentral normal subgroup of $\mathrm{SL}_d(E)$ for $d\ge3$ contains a nonidentity commutator of one of its elements with an elementary transvection, since only scalars commute with all matrix units. This commutator $F$ differs from the identity by rank at most two. Take a nonzero fixed vector $x$. If $\operatorname{im}(F-I)\subseteq Ex$ then $F$ is already a transvection. Otherwise choose a functional $\lambda$ killing $x$ with $\lambda F^{-1}\ne\lambda$. Commuting $F$ with $I+x\lambda$ gives a nontrivial transvection. These are conjugate in the special linear group by adjusting a conjugating determinant on a spare direction, and generate it by elimination. The same group is perfect by the elementary matrix commutator formula.

Take the derived group of the small-action kernel. We obtain $H\le\prod_i S_i$ surjecting onto every factor. Modulo the centers its image is a product of diagonal copies of nonabelian simple groups, with possibly unknown isomorphisms along each copy. Indeed induct on the number of factors. Above the projection to all but the last, the kernel in the last simple group is normal, hence either full or trivial. In the latter case the last group is a quotient of the previous product. Its commuting normal images force it to come from exactly one factor.

Within a diagonal class all dimensions are equal. For $q=|E|$, the orders $|\mathrm{PSL}_d(E)|=|\mathrm{SL}_d(E)|/\gcd(d,q-1)$ strictly increase since the special linear order ratio from $d$ to $d+1$ is $q^d(q^{d+1}-1)$. For each class take in $H$ the preimage of its single diagonal factor and then the derived subgroup. This acts trivially off the class and surjects onto each $S_i$ in the class, by the preceding normal subgroup fact and perfectness.


By the automorphism theorem for projective special linear groups ([Steinberg, *Automorphisms of Finite Linear Groups*](https://doi.org/10.4153/CJM-1960-054-6), type $A$), the diagonal identifications are compositions of conjugation, field automorphisms and inverse transpose. Each lifts to the special linear group by the same formula. Hence the preimage over a class lies in the product of this lifted diagonal subgroup and the coordinate centers. Its derived subgroup lies in the lifted diagonal and projects onto the first special linear coordinate, so equals that diagonal. We need only this existence statement. No identifications have to be found.

Upon choosing the asserted bases, a diagonal sign matrix of determinant one in a class acts by the same signs in every member, since field twists and inverse transpose fix such matrices. A coefficient involving one or three positions in this class changes sign under some such matrix. Indeed some coordinate occurs oddly and another is absent since $d\ge5$. Flip both. This argument also works for $k$-coordinates within a single $E$-coordinate.

It follows that all nonzero tensor blocks have either zero large positions or two large positions in one class. For each pair of large blocks $i,j$ in different modes take the span of the bilinear slices obtained by fixing the remaining small variable. Every such form is invariant under $H$. Any nonzero slice $A$ is perfect by irreducibility on both sides. The commuting ring of $\mathrm{SL}_d(E)$ on its natural $k$-space is precisely $E$. Indeed commuting with elementary additions forces preservation of each coordinate line, identical maps on all lines and commutation with all field multipliers. The same additions show that the natural action is irreducible over $k$. Thus all other slices have the form $A(cx,y)$ for $c\in E$. Here $A$ is $k$-valued, and the assertion is containment in one such family, not that every scalar occurs.

## 2. A certificate visible in the given table

Draw an edge for each nonzero pair span and choose any nonzero slice $A_e$ on that edge. For the following tests view a pairing also as an isomorphism to the $k$-dual of the other block. We may reverse an edge by transposing its pairing.

* Check the zero pattern above, equal dimensions on incident vertices, perfect pairings and containment in the indicated scalar families.
* In each connected component choose a tree and root space $X$. Identify the root with itself, then identify each child with the dual of its parent using the chosen tree pairing. Thus all even vertices are identified with $X$ and all odd vertices with $X^*$. Check that the scalar rings $E$ of the blocks become the root scalar ring or its transpose on the dual.
* Require every edge to join opposite parities and every slice, in these coordinates and with even argument first, to have the form $(x,y)\mapsto y(cx)$ for $c\in E$.

All checks use linear algebra. They follow from the projection hypothesis: tree identifications intertwine $H$ with the natural or contragredient root action and therefore identify its commuting rings. There is no nonzero invariant $k$-bilinear form on two copies of the natural module. Diagonal signs kill distinct-coordinate pairings and elementary additions then kill same-coordinate pairings by comparing two distinct coordinates. The dual case follows by inverse transpose. Mixed pairings are precisely the commuting ring by evaluation. These facts prove the tests also for edges outside the tree.

Conversely the displayed checks alone suffice for the algorithm. Each component now allows **every** $P\in\mathrm{GL}_E(X)$ on the even vertices and $P^{-t}$ on the odd vertices in the tree coordinates, where the dual is over $k$. These maps are linear over the original scalar fields since they commute with their rings. They preserve every slice and act trivially on small blocks. They flip all the ground-field determinant signs in that component simultaneously if $N_{E/k}(\det_E P)=-1$, which is possible by norm surjectivity. This includes isolated vertices. No stabilizer generators need be computed.

## 3. Compiling just the determinants

Keep the original tensor, named summands and required field actions throughout. Reject if a necessary target pair span is zero or a chosen corresponding nonzero slice $A'_e$ is not perfect. For every oriented edge use the $E$-valued lift $B_e$ determined by
$$
\operatorname{Tr}_{E/k}(z B_e(x,y))=A_e(zx,y)\qquad(z\in E).
$$
Use the analogous lift on the target. It is a $k$-bilinear arrow by trace nondegeneracy. Every actual transporter $(f_i)$ satisfies for some $c_e\in E^\times$
$$
B'_e(f_i x,f_j y)=c_e B_e(x,y).
$$
Indeed pulling back $A'_e$ gives a nonzero member of the source slice span, and $f_i$ commutes with the field action. To retain this scalar in the query use an output vertex $E$ for this arrow, with fixed multiplication operators by a field basis. Its map must be multiplication by $c_e$.

For the genuine ground-field signs $\delta_i=\det_k f_i$, taking determinants of the pulled-back $k$-pairing gives
$$
\delta_i\delta_j=\frac{\det_k A_e}{\det_k A'_e} N_{E/k}(c_e)^{d_i}.
$$
Here determinants of pairings refer to their square matrices in the ordered block frames. Introduce a **free** ternary line multiplier $s_i$ per large vertex and impose the displayed equations with $s_i$ replacing $\delta_i$. For each small block force its actual determinant using successive exterior products. Multiply these true small signs and the free large signs in each mode, pinning the prescribed result corrected for changes of frames.

Necessity is clear. Conversely take any witness in the augmented diagram. On each edge the ratio $s_i/\delta_i$ equals $s_j/\delta_j$. Thus the discrepancy is constant per connected component. Precompose the original transporter by the simultaneous component flips proved above precisely where the ratio is negative. The result is an actual transporter with all the prescribed block signs. In particular cycles impose no further sign obstruction. This argument does not require finding the witness or the individual $\delta_i$ from a decision oracle.

The norm line is obtained by successive cubing arrows, linear over $k$, and multiplication arrows multiplying conjugate scalars, followed by the ground-field inclusion. Ternary line products and constant ratios are enforced by multiplication and pins. List spaces can be fixed pointwise by a shift and a first vector. Encode summand projections by a fixed list acting on the total direct sum, and linear maps by a second list of operators there. A single bilinear map can carry all products using separate output copies linked by identity arrows to their intended spaces. Encode the original trilinear form by a bilinear map into a dual with evaluation. This gives constant signature, to which [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135) applies. Exterior powers account for the stated exponential dependence on $b$.

The remaining limitation is the availability of suitable block structures. An arbitrary irreducible projection need not contain a special linear group. The proof handles unknown diagonal couplings of the stated large projections without claiming that all tensor stabilizers have this form.
