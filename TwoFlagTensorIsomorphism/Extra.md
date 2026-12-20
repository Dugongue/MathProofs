# Signed local comparisons for nonabelian actions on flag quotients

We use the source flags and the lists of candidate joint column images from [the flag reduction](Gates.md), Sections 1–3. The lists cover all ordinary comparisons. They need not be exact. The number and dimensions of the successive blocks can grow, and no target flags or matching of the lists are supplied. The base field $k=\mathbb F_q$ is fixed. Every ordinary source automorphism preserves the source flags.

## 1. A sufficient group condition

Write $I$ for the set of blocks across the three modes of a trilinear form $T$. For $i\in I$, let $G_i$ be the image of its full source automorphism group on the corresponding successive quotient. These groups are used in the proof only. Write $\gamma_\infty(B)$ for the eventual constant term of the lower central series of a finite group $B$, obtained by starting at $B$ and replacing $D$ by $[D,B]$ until stable. The quotient by this term is nilpotent.

**Theorem.** Suppose for each prime $\ell\mid q-1$ and each $i$ there exists a normal subgroup $F_i\triangleleft G_i$ of order prime to $\ell$, possibly trivial, with the following properties for $B_i=G_i/F_i$.

1. $D_i=\gamma_\infty(B_i)$ is a direct product of nonabelian simple groups, allowing the trivial group.
2. The Sylow $\ell$-subgroup of $Q_i=B_i/D_i$ has nilpotency class strictly less than $\ell$.

Then prescribed simultaneous determinant comparison reduces deterministically to one ordinary three-tensor isomorphism decision over $k$, in time polynomial in the input and total list length. In particular this gives a many-one reduction for the special-linear question on the promised class. The choices of $F_i$ can depend on $\ell$. There is no assumption on a common equivariant splitting of the flags.

For example the condition holds if each $G_i$ has commutator subgroup a direct product of nonabelian simple groups. Such a product is perfect, so the lower central series stabilizes there and the quotient is abelian. It also holds if each $G_i$ has a normal $\ell$-complement and the corresponding Sylow $\ell$-subgroup has class less than $\ell$, separately at each relevant prime. The conclusions concern the full block actions. They require no bound on the supports of relations among their determinant characters.

## 2. The test

For $q=2$ use ordinary comparison. Otherwise use additive logarithms in $\mathbb Z/(q-1)$ by fixing a generator. Require ordinary comparison and perform the following construction separately for each $\ell\mid q-1$. Let $\ell^v$ be its full power in $q-1$, and take $\ell^a$ the smallest power at least the maximum of $\ell^v$ and every individual block list size. Use the ring $R=\mathbb Z/\ell^a$ for the coefficients. This choice keeps the ring size polynomial. For an ordinarily isomorphic pair, $|G_i|$ is bounded by the size of the list at $i$, since composing any comparison with all automorphisms realizes $|G_i|$ distinct quotient maps.

For every nonempty $J\subseteq I$ of size at most three, take all tuples of entries in the lists at its positions. A tuple is available if a single ordinary comparison has those images simultaneously, tested by marking its columns. Give the tuples coefficients in $R$ vanishing unless available, with sum one on each $J$. For each $i\in J$ require its marginal to agree with the singleton coefficients at $i$ **after identifying equal quotient maps**. Explicitly introduce a rectangular array with rows the tuples and columns the singleton candidates. Its row and column sums must be the two prescribed families of coefficients. A cell may be nonzero only if both entries are available and the two proposed images at $i$ agree modulo the preceding target flag space, column by column. This last condition is a positive span test from Section 3 of [the flag reduction](Gates.md). Such an array enforces equality of the two total coefficients at each quotient map. Conversely those equalities suffice, since within any nonempty pair of corresponding classes one can fill one row and one column to give any consistent margins.

Take the signed sum of the singleton quotient determinant logarithms with these coefficients, reduced modulo $\ell^v$, adding over each mode. Require the result, with target pivot sign and basis corrections, to equal the prescribed determinant logarithm modulo $\ell^v$. Use the quotient coordinates and tests of Section 3 of the flag reduction. Concretely, split a singleton coefficient into summands enabled by its availability and each possible logarithm. Exactly the actual logarithm is enabled on an available candidate. Use the same procedure with a coefficient one for a sign correction.

These are linear equations with enabled variables as in Section 2 of the flag reduction. Its translation construction also works for the cyclic group of order $\ell^a$ here. Its coordinate algebra, translations, and the copies of the enabling comparisons have polynomial size since $\ell^a$ does. There are polynomially many tuples and arrays and only constantly many nested levels. This constructs the one ordinary comparison. A genuine comparison with the prescribed determinants supplies coefficients concentrated on its own entries in every family.

## 3. From signed coefficients to compatible quotient elements

For soundness fix one ordinary comparison $f^0$. It exists by the initial test. Identify each true quotient map with its displacement from $f^0$, applying the inverse quotient map of $f^0$ on the left. For the fixed prime, project the displacements to $B_i$. Let
$$
 H\ \le\ \prod_{i\in I}B_i
$$
be the image of the source automorphism group. On each $J$ the available displacement tuples after projection constitute exactly $H_J=\operatorname{pr}_J H$. The coefficients, aggregated on equal images, have mass one, and their marginal on each coordinate agrees with the corresponding singleton coefficients.

A determinant logarithm modulo $\ell^v$ is a homomorphism $\chi_i$ on $G_i$ and kills $F_i$ by its order. On $B_i$ it kills the perfect subgroup $D_i$ and hence factors through $Q_i$. Since $Q_i$ is finite nilpotent it is the direct product of its Sylow subgroups. Thus $\chi_i$ factors through the projection to its Sylow $\ell$-subgroup $P_i$. Write $U_J$ for the image of $H_J$ in $\prod_{i\in J}Q_i$ and $V_J$ for its further projection to $\prod_{i\in J}P_i$. Viewed inside the first product by setting the other primary components to identity, $V_J$ lies in $U_J$. Indeed this projection is a simultaneous power equal to one modulo the $\ell$-part of the exponent and zero modulo the complementary part.

We claim there are $u_i\in P_i$ with $u_J\in V_J$ for every such $J$, whose $\chi_i$ values are precisely the signed singleton means on the displacements. If the $P_i$ are abelian, use additive notation and take the linear combination in $P_i$ with the singleton coefficients. All groups $P_i$ have exponent dividing $\ell^a$. The same linear combination on the tuples in $V_J$ projects to these elements by the marginal equations. It belongs to $V_J$ since that is a subgroup. Applying each additive $\chi_i$ gives the claim in this case.

In general each $V_J$ has class less than $\ell$. We use the [Lazard correspondence, Theorem 1](https://arxiv.org/pdf/1405.4654#page=3) for finite $\ell$-groups of class less than $\ell$. It gives an additive Lie ring $\log V_J$ on the same set, functorial for homomorphisms, with inverse $\exp$. On abelian groups this is ordinary addition. The additive exponent divides $\ell^a$, as is seen on each cyclic subgroup. Apply $\log$ to the tuple elements projected to $V_J$, sum with their coefficients in this additive group, and apply $\exp$. Functoriality for coordinate projections gives the same $u_i$ in every occurrence by equality of marginals. Functoriality for the abelian targets of $\chi_i$ gives the asserted means. Neither a Lie ring nor the initial comparison is computed by the reduction.

Consequently $u_J\in U_J$ for every $J$. It remains to lift these local statements past the nonabelian simple factors.

## 4. Lifting through products of simple groups

Let $D=\gamma_\infty(H)$. Every projection $H\to B_i$ is onto, so $D$ projects onto $D_i$, by commuting lower central series with surjections. Thus $D$ is a subdirect subgroup of the product of all the simple factors of all the $D_i$.

We recall the diagonal description directly. A subdirect subgroup of a finite product of nonabelian simple groups is a direct product of diagonal copies on disjoint classes of factors, with isomorphisms allowed in the diagonals. Induct on the number of factors, projecting away the last one. The kernel in the last factor is normal there and so is the whole factor or trivial. In the former case there is a new independent factor. In the latter the subgroup is the graph of a surjection from the previous product of diagonal copies to the last factor. Each individual image is normal, and different images commute. Exactly one is the whole last factor by nonabelian simplicity, and maps isomorphically. This proves the description. A diagonal class meets a given block $i$ at most once because $D$ projects onto the full $D_i$.

Call the diagonal classes $C$, their component groups $S_C$, and their sets of incident blocks $I_C$. Fix the identifications along each diagonal. Conjugation by $H$ permutes the $S_C$ since they are the minimal normal subgroups of $D$ and $D$ is normal in $H$. To see the minimal normal subgroup assertion, commutating any normal subgroup nontrivial in one factor with that factor gives a nontrivial intersection by triviality of the center, and then the full factor by simplicity. Conjugation preserves $I_C$ since it acts blockwise. For an element of $H$, the induced isomorphism $S_C\to S_{C'}$ is the same when read in any block in $I_C$ via the fixed identifications.

Take arbitrary lifts $b_i\in B_i$ of $u_i$. Each maps the local simple factors by conjugation. The permutation of those factors, and the induced isomorphisms up to postcomposition by inner automorphisms of their destinations, depend only on $u_i$. This follows because two lifts differ by left multiplication by $D_i$. For each $C$, all incident blocks therefore agree on the destination $C'$ and on this isomorphism modulo inner automorphisms. Indeed for each pair of incident blocks there is a witness in $H$ with their two prescribed $Q_i$ values by $u_J\in U_J$. For a class meeting only one block use its singleton witness. The resulting map $C\mapsto C'$ is a permutation, since it preserves incidence sets and is a permutation on the classes at every block.

For each $C$, fix one representative isomorphism in the common inner class, for example the one read from $b_i$ at one incident block. Modify each $b_i$ on the left by an element of $D_i$ to induce all those chosen isomorphisms exactly. This is possible independently in each destination simple factor. Moreover a lift with these maps is unique, since an element of $D_i$ acting trivially by conjugation on $D_i$ is central there and thus trivial.

For every $J$ of size at most three, take an element of $H$ giving the prescribed $u_J$. For each class meeting $J$ its conjugation map differs from the chosen one by a single inner automorphism of the destination, the same across all the occurrences in $J$. Multiply the witness on the left by an element of $D$ to correct these maps simultaneously, using one diagonal factor per destination. By the uniqueness just proved, its entries in $J$ are the modified $b_i$. Thus the modified tuple lies in
$$
 B=\{b\in\prod_i B_i\mid b_J\in H_J\text{ for all nonempty }J,\ |J|\le3\}.
$$
In particular the image of $B$ under the sums of the three mode characters contains the required displacement from the determinants of $f^0$. Indeed $\chi_i(b_i)=\chi_i(u_i)$ and each singleton has mass one, so taking displacements subtracts exactly the contribution of $f^0$, including the fixed basis and sign corrections.

## 5. Recovering genuine determinant values

We give the Sylow argument of [the flag reduction, Section 6](Gates.md) with the additional kernels $F_i$. Let $A$ be a Sylow $\ell$-subgroup of the full source automorphism group. Its image $\bar A$ in $H$ is a Sylow $\ell$-subgroup there. Choose a Sylow $\ell$-subgroup $C$ of $B$ containing $\bar A$. For every $J$ under consideration,
$$
 \operatorname{pr}_J C=\operatorname{pr}_J\bar A.
$$
Indeed the latter is Sylow in $H_J$ by surjectivity and the former is an $\ell$-subgroup of $H_J$ containing it.

In each $G_i$, projection to $B_i$ is injective on the image of $A$ since $F_i$ has order prime to $\ell$. Hence each element $c\in C$ lifts uniquely coordinate by coordinate to the respective images of $A$ in $G_i$. On every $J$ these lifts agree jointly with one element of $A$ by the displayed equality and coordinatewise uniqueness.

Split each flag into invariant complements under $A$. This is possible by averaging projections, since $\ell$ differs from the characteristic of $k$. Form a block diagonal map on each original space from the lifted coordinates in those complements. On any three blocks, one per mode, the maps agree with some element of $A$, so they preserve the restriction of $T$ there. Trilinearity gives preservation on the whole tensor. We have obtained an actual source automorphism mapping to $c$, proving $C\le H$. Every image of $B$ in an abelian $\ell$-group is already attained by $C$, since the image of a Sylow subgroup is Sylow in the image. In particular the three desired determinant displacements modulo $\ell^v$ occur simultaneously for a source automorphism.

Finally the full determinant subgroup of source automorphisms is a subgroup of $(k^\times)^3$. It contains the primary projections of each of its elements by simultaneous powering. Combining the successful displacements for all primes thus gives one source automorphism realizing the entire displacement. Composing with $f^0$ proves soundness and the theorem.
