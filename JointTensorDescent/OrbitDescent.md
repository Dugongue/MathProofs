# Joint signs on moving blocks with hidden diagonal actions

Work over $\mathbf F_3$ with ordinary named systems of bounded-order tensors, allowing dual roles and arbitrary couplings. All actions below arise from comparisons of these systems. We remove simultaneous sign requirements under permutation-group hypotheses. In particular a natural alternating action of sufficiently large degree on a monomial basis suffices, even when the lifts use unknown signs and act on other roles. The proof uses both parity corrections and a way of sharing one comparison across many two-point fibers.

## 1. Statement

Use explicitly available colors of labels with a two-element torsor above each label. In coordinates every comparison $f$ has action
$$
                      (x,t)\longmapsto(fx,t+c_x(f)),\qquad t\in\mathbf F_2 .
$$
Use the supplied orders on each color and the supplied origins on its fibers. Read **both** the sign bit of the label permutation and the sum of the shifts, separately per color. We allow polynomially many affine equations on these bits. A color with only a permutation uses zero shifts. The label and fiber actions must be enforced by ordinary data, or attached so as to retain the intended comparisons. There may be additional auxiliary labels. Let $G$ be the ordinary source automorphism group.

Write $N\ge2$ for the combined explicit length after these markings, $d\ge3$ for a fixed tensor order bound, and fix $b\ge1$. Put
$$
                   l=\lceil 10^6 d(b+1)\log_2(N+2)\rceil .
$$
For the **tree condition** on a set of labels, require a tree as in [HiddenBlocks, Section 1](../FieldModuleSelection/HiddenBlocks.md). The root is the set, the children partition each internal node, and the leaves are singletons. For each internal node the stabilizer of some tuple of at most $b$ available labels preserves every child individually. The tree may be unknown and need not be invariant. Empty sets qualify. Allow all the original labels and the unordered pairs within measured colors as anchors.

**Theorem 1.** There is a deterministic polynomial-time many-one reduction to ordinary tensor isomorphism for the following domain. Mark any collection of the colors as type I. The others have type II.

* Each type I color is transitive of size $n>l$ and its permutation image contains $A_n$.
* Each type II color of size at most $l$ is unrestricted. In any larger type II color each orbit either satisfies the tree condition on itself and its unordered pairs, or has even size $n>l$ with permutation image containing $A_n$.

All hypotheses are on the source. No generators, orbit partitions or comparison between the different actions are supplied. In particular the number of actions identified by hidden bijections can be arbitrary. Every joint sign vector is preserved as a possible vector of named outputs. An isomorphism giving a proposed vector may need to change to realize that vector on the original system.

The ordinary degree is also a lower bound by taking no tests. The theorem extends the permutation result of [MovingLabels, Sections 1–4](../IntermediateTensorClasses/MovingLabels.md) to two separate bits and arbitrary linked tensor roles. The shifts on the fibers can encode the obstruction to orientation of whole blocks. A bound on the base size of the action on the whole list is unnecessary. For example every solvable image on a type II color satisfies the two tree conditions with an absolute $b$ by HiddenBlocks, Corollary 2.

## 2. Ordinary constructions and the initial proposed bits

We recall the implementations to specify the allowable operations. Label sets use their split coordinate algebras, with primitive idempotents permuted. Tuple records with projection maps specify bounded-arity relations. Torsors are two-point sets with the swap named. The addition relation on triples of torsors enforces addition of their shifts. Using different constants in a relation at the two ends adds the prescribed difference to the equation on shifts. Use partial sums for long lists of fixed names. Copies over a moving set are placed in direct sums with the coordinate algebra acting by projections. The named tensors on copies are summed over equal positions. This permits exactly independent comparisons on the copies above the indicated position matches. Use the [ordinary packing construction](../DeterminantCharacterReductions/ThreeCharacters.md) with trivial determinant requirements at the end.

Start with one main comparison $f$. We describe the proposed sign bits outside Section 5 before giving the additional tests there.

* For small colors of size at most $l$, use all subsets and adjoining-one-element maps on torsors. For permutation parity these maps add the number modulo two of old members exceeding the new element. For the shift sum, the map takes an old subtotal position and the new fiber position to their sum in the larger subset. Fix the empty positions. Induction forces the correct full-set bits on $f$, and the true bits on all subsets give a lift. This costs polynomial size.
* For larger colors use the width-four array of [MovingLabels, Section 2](../IntermediateTensorClasses/MovingLabels.md) on **labels and fiber points**, including all colors together. These arrays are named binary variables $\mu(T,U)$ for matches of fixed source tuples to fixed target tuples. Use total mass one at the empty tuple, simultaneous reordering and both deletion rules.
 In a deletion rule fix the new entry on one side and sum over the other side. Nonzero entries require an actual ordinary comparison of the original systems with those point matches. For this guard decorate positions zero and one of the bit at both ends with the two pointed systems respectively. Swapping is possible precisely on success.

For a label $i$ propose as its shift the mass on matches from its zero point to points of coordinate one. For each unordered pair propose its inversion mass, from increasing to decreasing order. Sum within each color to give the proposed two outputs. Additionally apply HiddenBlocks to both lists of proposed contributions, tying the named empty-tuple output **per fixed index** to that contribution as in MovingLabels, (1). The torsors for inversions are the two orderings. On an orbit satisfying the two tree conditions this enforces the true totals of $f$ on the orbit and on its internal pairs. Indeed the empty-tuple terms on an invariant subset sum to the value $D$ of HiddenBlocks, Section 4, evaluated there using the empty anchor. Refinement down its tree gives the true sum. The actual tuple indicator of $f$ and the identity-supported lifts in HiddenBlocks realize all these requirements without any hypothesis.

For soundness identify target labels and fibers with source ones by $f$, keeping track of its individual coordinate shifts. After this identification the array is supported on matches by $G$. The proposed bits minus the true bits of $f$ are the inversion and shift totals for this new array in source coordinates. For inversions this is the order-change calculation of MovingLabels, Section 3. For shifts, the total mass from the zero point of $i$ into **both** points over $j$ equals the label mass from $i$ to $j$, by adjoining the label or the zero point on the source and using support and deletion. Column sums therefore give the true contribution of $f$. We can work orbit by orbit, since support stays in each orbit. Cross-orbit inversion totals in source coordinates vanish by ordering the orbits consecutively. A common order change at both ends leaves the total unchanged by row and column sums.

Call the orbits of size $n>l$ with image containing $A_n$ large alternating orbits. Take these first wherever both alternatives hold. All remaining orbit errors are zero, with small colors already handled as a whole.

## 3. Correlations and two group extensions

Project the stable derived subgroup of $G$ to the large alternating orbits. Its image is the product of full diagonal alternating groups on classes of linked orbits, as in MovingLabels, Section 4.
 In detail, the image is subdirect in the simple alternating factors. Adding one factor, the kernel off it either contains it or identifies it with one preceding factor by a surjection from the product. The isomorphisms arise from bijections of the letters at these degrees. Normalization by $G$ and triviality of the centralizer of $A_n$ make each linking bijection $G$-equivariant. Conversely an equivariant bijection would link the projections. Thus the stabilizer of a letter in one orbit fixes exactly the corresponding letter in each linked orbit, and fixes none in any other large alternating orbit.

Fix binary coefficients on all the proposed outputs such that the resulting character vanishes on $G$. It suffices to prove the same combination of all errors zero. Indeed the vectors of automorphism bits form a binary subspace. An error vector in its double annihilator can be removed by precomposing $f$ with a single automorphism.

Consider one diagonal class of degree $n$. Use $i$ for a letter in a representative orbit and $i_t$ for its counterpart in orbit $t$ of that class. Let $a$ be the sum of the coefficients of label signs in the class, and $\eta_t$ the respective coefficients of shift sums. Put
$$
                        C_i(g)=\sum_t\eta_t c_{i_t}(g).
$$
The class contribution to the character is $a$ times the common permutation bit plus $\sum_i C_i$. The two facts we need are
$$
\begin{aligned}
 C_i(g)&=C_j(g)\quad\text{if }g\in G\text{ fixes }i,j,\\
 a&=0.                                                                    \tag{1}
\end{aligned}
$$

Here are the details of the lifting argument. For this proof alone restrict ordinary automorphisms as follows.

1. Pin all points including fiber points of the small colors, and all labels and fibers in other large alternating classes.
2. On the remaining orbits outside the chosen class pin both total bits to zero, using the exact HiddenBlocks constructions on those orbits alone. In these tests the pointed comparisons use the original systems.
3. Mark the linking bijections within the chosen class and add the aggregate two-point torsors with shifts $C_i$ by successive addition over the fixed list of linked orbits. Their labels, like the original ones, move under the common permutation.

All these are ordinary marks. The auxiliary tensor order is at most $d$ after using module actions and triple addition. The maximum individual dimension is bounded by $D=(N+2)^{100(b+1)}$. Indeed the anchors come from at most $(N+2)^3$ labels, the two tuples in a HiddenBlocks bit have total length at most $4b$, and its individual fixed index costs at most $(N+2)^2$ choices. An insertion, a partial sum and a pointed copy each cost at most two further label factors. Lengths, orbits, insertion positions and relation types may have separate spaces. The aggregates use at most $N$ stages of additions over individual orbit labels. No subset constructions, arrays or later tests occur in this auxiliary system. In particular $\lfloor n/2\rfloor>40d(1+\log_2 D)$.

There is a perfect subgroup $H\le G$ acting as $A_n$ on this class and satisfying the pins. In the stable derived subgroup take the preimage of this diagonal factor alone. The kernel of its action on the small colors still maps onto $A_n$, since otherwise $A_n$ would be a section of a product of symmetric groups of smaller degree by simplicity. Here use just the labels first. A simple section of a product occurs in a factor, impossible by order. Pass to the stable derived subgroup of the kernel. It still surjects and kills the shifts on the fixed labels, since these are individual characters. It also kills every orbit sign. Thus $H$ lifts element by element to the auxiliary system.

Suppose first that some $k\in G$ fixing the letters of the chosen class has a nonconstant vector $(C_i(k))$. Commuting with elements of $H$ gives the differences between this vector and its alternating translates. The commutators satisfy the pins because $H$ acts trivially on the other pinned point sets, and the pinned totals are characters. These differences generate all even-weight vectors. Indeed take a three-cycle changing a mixed triple. The difference on that triple has weight two, and its translates give every pair. Thus every even flip pattern of the aggregate fibers lifts over the identity permutation.

We spell out why this gives a **single** aggregate flip. Use the proof of [PermutationParity, Sections 2–4](../DeterminantTransportAndParity/PermutationParity.md) with the $n$ fibers as pairs. On these pairs the perfect group $H$ has aggregate shifts of even total, since total shift is a character. Consequently the auxiliary image includes the even flips and the pure alternating reindexings, by canceling the shifts of each lift. This is exactly the starting subgroup $D_0\rtimes A_n$ used there. The proof from that point takes a Sylow two-subgroup over $D_0$ and a minimal normalizing lift of $A_n$. Its variable supports have size at most $s=\max(1,\lceil5\log_2 D\rceil)$ and its equations have supports at most $ds$. The inequality $2ds+5s+5<n$ holds. Every proper restriction of the requested single flip can be realized by adding a second flip outside it. The local consistency lemma and assembly on the isotypic components therefore give the single flip itself, with identity on the pair labels. This use needs only the displayed starting subgroup, without assuming even permutations of all $2n$ individual points. The single flip contradicts the vanishing character.

Thus the aggregate vector is constant on the letter kernel. For a lift of an even permutation fixing $i,j$, the difference $C_i+C_j$ factors through the alternating group on the remaining letters, which is perfect. Hence it vanishes. Still considering even permutations, for $i\ne j$ define $r_{ij}=C_i(g)+C_h(g)$ using a lift taking $i$ to $j$ fixing a spare letter $h$. Taking ratios gives independence for fixed spare. A common lift fixing two spares gives independence of the spare. Composition with a common spare gives $r_{ij}=u_i+u_j$ for some bits $u_i$, setting $r_{ii}=0$.

Conjugate the defining even permutation lift by **any** $g\in G$. This gives
$$
                     r_{gi,gj}=r_{ij}+C_i(g)+C_j(g).
$$
Consequently $C_i(g)+u_i+u_{gi}$ is constant in $i$. This proves the first part of (1). Moreover this constant is a character, hence zero on $H$.
 Pin the aggregate orientation specified by the $u_i$, as a subset containing one point in each fiber. Every even permutation of the letters still lifts. Apply the permutation parity theorem on the letters themselves with the extra pin. An odd permutation lifts, and its aggregate shifts now sum to zero. The vanishing character forces $a=0$, finishing (1).

## 4. A switch with many readings

To control sums of arbitrarily many shifts we need a shared comparison. Separate tuple entries alone would not force this.

A switch has two slots on each side carrying the same two fixed pointed ordinary systems $S_0,S_1$. A named bit $e$ prescribes translation of the slots. When $e=0$ their internal maps are automorphisms. When $e=1$ they are comparisons in opposite directions. The slot-zero map is therefore a single actual witness shared by all its readings.

Here is a useful rule for imposing an equality on a moving record $R$ of such a system. Specify a fixed list of exceptional records on the source. Permit a discrepancy if the orbit of $R$ under the original automorphism group of the two-slot object meets the list. For this purpose the slots are allowed to exchange, with just their original pointed data. For each exceptional name $Z$ guard a separate discrepancy bit above $R$ by decorating position zero with the current two-slot system pointed at $R$, and position one with a fixed copy pointed at $Z$. At the target use the current target record at zero, the same fixed copy at one. A nonzero shift requires a comparison from the first pointed object to the second. Conversely if that comparison exists, compose its inverse with the current comparison for the crossing back. Zero shift always extends. Sum the discrepancies over exceptional names. These private copies contain no other reading tests. The rule also applies to a moving record in the main system, using its fixed source names. All constructions work fiberwise over additional parameters.

For example, let $i\mapsto j$ be a specified pair of tuple marks on $S_0,S_1$. Suppose the slot-zero label $u$ is fixed by its pointed automorphisms and is carried to $v$ by every crossing, with $v$ likewise fixed. To read the shift there on a named bit impose equality with the shift on every slot-label record except for discrepancies enabled by the preceding rule, taking as exceptional list **all records other than** $(0,u),(1,v)$. These two positions admit no discrepancy, even if no crossing is possible. Both shifts can agree on the named bit when one uses inverse maps in the crossing case, since the coefficients are binary.

For each ordered pair of distinct labels $i,k$ in a large color and each target pair $j,l$ in that color take this switch on the source and target pointed at those pairs with
$$
                         e=\mu((i,k),(j,l)).
$$
For every candidate label pair $u,v$ from a common measured color use the reading test with named bit
$$
       \mu\big((i,k,(u,0)),(j,l,(v,1))\big).
$$
A true comparison $f$ lifts. Use identity slot maps for zero entries and $f,f^{-1}$ otherwise. In the first case every proposed reading is zero. In the second case the only issue would be a candidate with $fu\ne v$, but then each of the two selected positions can be moved by the crossing to the exceptional list. If $fu=v$ both shifts give the indicated bit. This proves feasibility simultaneously for all candidates.

## 5. Even degrees and label signs

In the identified array, the label sign errors of linked orbits agree. A source pair together with its two linked counterparts has only the corresponding linked targets on every supported match. By the deletion rules the four-entry weight equals each of the two pair weights, in corresponding orientations. Summing inversions gives the same result since a common order change cancels. By (1) all label contributions of the class therefore vanish.

For an even degree class, write $m_i$ for the sum weighted by $\eta_t$ of the individual shift errors proposed on the labels $i_t$, in the identification by $f$. Use the notation of Section 3 for $u_i$, the potential on letters. For a supported pair match $i,k\mapsto j,l$ after identification, take the switch above, using the actual target images of $j,l$ in its construction. Here supported means some ordinary comparison realizes the match, even if its mass is zero. Every aligned counterpart $i_t$ must map to the corresponding $j_t$ and likewise for $k_t,l_t$. Thus the selected positions in their respective reading tests allow no discrepancy.

If the switch bit is zero, the difference of the two aggregate readings is zero by (1) applied to the slot-zero map. If one, compose its slot-zero map with $f^{-1}$. After identification, the difference equals $u_i+u_k+u_j+u_l$. Indeed changing target fiber origins in a reading adds the respective origin bit times $e$, since the two possible fiber readings sum to $e$ by deletion and forced label images. This is precisely the change from composition with $f^{-1}$ for a crossing, and changes nothing for bit zero. An unsupported pair match contributes zero at every extension.

Summing over $j,l$, using deletion and the forced counterparts, gives
$$
 m_i+m_k=u_i+u_k+\sum_j\mu(i,j)u_j+\sum_l\mu(k,l)u_l .
$$
In this formula $\mu(i,j)$ means the one-letter mass after identification. Hence $m_i+u_i+\sum_j\mu(i,j)u_j$ is independent of $i$. Summing over the even number of letters and using column sums gives $\sum_i m_i=0$. This proves the required shift assertion for all even classes, with no bound on the number of linked orbits, including several within one color.

## 6. Odd degrees without a bound on the number of linked colors

Every odd large alternating orbit is a whole type I color by hypothesis. Fix one odd type I color $X$ as primary. Repeat this part of the construction for every such choice. For the proof let $\mathcal T$ be the type I colors linked to it, including itself. Denote the corresponding letter in color $t$ by $x_t$. For every $g\in G$ use the vector
$$
                    v_x(g)=(c_{x_t}(g))_{t\in\mathcal T}.
$$
For two distinct primary letters $x,h$ put
$$
           W=\{v_x(g)+v_h(g):g\in G_{x,h}\}\le \mathbf F_2^{\mathcal T}.
$$
This is the image of a homomorphism. It does not depend on the ordered pair, by two-transitivity and conjugation. Conjugating a map fixing a label preserves its shift there, measured at the transported label. Thus the target gives the same space $W$ in corresponding coordinates. By (1) the coefficient vector $(\eta_t)$ annihilates $W$.

Given $z\ne i$ in $X$, choose a spare $a$ distinct from both. Write
$$
                    r_{zi}=v_z(g)+v_a(g)\pmod W
$$
using any $g$ sending $z$ to $i$ and fixing $a$. Such a map exists. Taking ratios proves independence for fixed spare, and three-transitivity gives a common map fixing two specified spares so that the two answers differ by an element of $W$. Set $r_{zz}=0$. Define $\sigma(z)=\sum_i r_{zi}$, and likewise at the target. For any ordinary comparison $f$ let $v_x(f)$ use the original endpoint coordinate origins. By conjugating the defining comparisons,
$$
 \sigma'(fx)+\sigma(x)
       = n\,v_x(f)+\sum_{u\in X} v_u(f) \pmod W .                            \tag{2}
$$
We implement this vector identity without finding $\mathcal T$, $W$ or the correspondence between letters. This is needed even when the constant shifts on different orbits satisfy unknown linear relations.

**Producing an entire vector at once.** For fixed $z,i,a$ on one endpoint as above, take a switch on two copies of that endpoint, with respective marks $(z,a)$ and $(i,a)$. Use a reading bit $R_t$ for *every* type I color of this degree. In both slots require the sum of the two shifts on every pair of distinct members $y,w$ of color $t$ to equal $R_t$, allowing a discrepancy when some automorphism of that single pointed slot moves $y$ or $w$.

To implement this last predicate over moving records, enumerate all fixed names $Z$ for a slot and a pair in it. Enable a separate discrepancy for $Z$ only if both of the following hold.

* The current record is in the orbit of $Z$ under the original switch, as in Section 4.
* At $Z$ some pointed automorphism of its slot moves one of the two named letters.

The latter is a fixed disjunction over the two letters and their other possible images, with pointed comparison guards. For a disjunction, use a sum of bits each individually enabled by one alternative. For conjunction impose both guard requirements on the same bit using separate decorations. The predicate is invariant under the original switch, including a possible exchange, so summing these discrepancies over $Z$ gives exactly the stated exception. This uses no condition on the readings inside the pointed tests.

If $t$ is linked, the only two individually fixed letters are the counterparts of the two marks. Indeed the alternating stabilizer acts transitively on the remaining letters. If $t$ is unlinked there are no individually fixed letters, since the independent alternating factor acts on that orbit. Thus on the linked colors the entire reading vector ranges exactly over
$$
                            e\,r_{zi}+W .                                     \tag{3}
$$
With no crossing, the first slot supplies precisely $W$. In a crossing the first map gives the indicated coset, with arbitrary variation by precomposition in its stabilizer. The inverse gives the identical vector in the other slot. Unlinked outputs are arbitrary. In particular an inactive switch can still supply any desired correction in $W$.

**Applying the switches.** For each moving primary label $x$ and each fixed ordered pair $z\ne i$ of source primary labels use the preceding switch over $x$, with
$$
                             e=[z=x].
$$
This is an affine bit equation. Designate position $[z=x]$ in the selector torsor at the source and position zero at every target label. Do the same for every fixed ordered pair $z\ne i$ at the target, using its own two pointed copies at **both** ends and prescribing $e=[z=fx]$ by reversing the convention. Take any fixed spare for each ordered pair separately. Sum the readings on all switches over $x$ to obtain bits $R_t(x)$. The sums run only over fixed endpoint names. On the linked colors the resulting vector ranges over exactly $\sigma(x)+\sigma'(fx)+W$, independently at different moving source labels $x$.

For each $x$ and each moving $y$ of color $t$ impose
$$
                  b_t=n\,c_y(f)+R_t(x),                                       \tag{4}
$$
where $b_t$ is the earlier proposed shift sum on color $t$. Permit a discrepancy if some automorphism fixing $x$ moves $y$. Use the same exceptional-record rule, with fixed source names in the main system, testing movement relative to the first letter. This leaves just the equations at $y=x_t$ for the linked colors. Formula (2) and the full variation in (3) show that every true comparison extends with all its true outputs. Conversely the linked shift errors form a vector in $W$. Their weighted sum is zero by (1). This resolves odd classes without requiring that the shift at an individual label be determined by its image or that the choices for distinct colors be independent.

All auxiliary constructions have fixed depth. Exceptional-name guards use fresh pointed copies without further guard conditions. Tuple lengths and relation arities are bounded, all loops outside the small subset construction are over polynomially many choices, and each direct sum has polynomial dimension. Sections 2–6 prove Theorem 1.

## 7. Consequences for determinant tests

Write $Q$ for the [orthogonal sign problem](../IntermediateTensorClasses/OrthogonalCarrier.md) on a nonsingular symmetric role with arbitrary further tensor constraints, and $P_j$ for three-tensor comparison with the first $j$ determinants one. In particular $P_0$ is ordinary tensor isomorphism.

Suppose the designated spaces have transported decompositions into blocks of dimensions $m\le c\log_2(N+2)$ for a fixed $c$, with arbitrary shared actions and any number of spaces. A block is moved as a whole, and each color has constant dimension. Require the conditions of Theorem 1 on the block labels. Arbitrary equations on all designated determinants then reduce to $P_0$. No form on a block is needed. In particular these cases of the [movable palettes](../IntermediateTensorClasses/FilteredClasses.md) with no further determinant tests have ordinary degree, including their lower bound from a pinned role.

Indeed choose a frame on each block at each endpoint. On all blocks of one color take direct sums of their exterior powers separately by degree. Mark the projections by the coordinate algebra of the labels, and the successive exterior product maps by degree-one elements, multiplying only inside one block. Images of products span each next degree, forcing the natural maps. The top lines have two nonzero vectors each, a torsor tied to the actual vectors by a map on the corresponding primitive idempotents. All exterior dimensions are polynomial by the logarithmic bound. The determinant bit in concatenated frames is the sum of the shifts plus $m$ times the permutation bit. Convert to the given frames by known changes at both ends. This applies also to transported filtrations with these decompositions on the successive quotients, by naming the inclusions and projections and using the product rule. As usual a transported decomposition may be part of the data, or obtained by a deterministic polynomial construction through which all ordinary comparisons lift.

There is a different unconditional arrow on a range of much larger blocks. It needs no computation of blocks or orientations.

**Theorem 2.** In an ordinary system as above let a single measured role $V$ be a direct sum of $n$ blocks of the same odd dimension $m$. Suppose a subgroup of the ordinary source automorphisms preserves the decomposition up to permutation and induces at least $A_n$. Suppose
$$
    r=\lfloor n/2\rfloor>40d(1+\log_2 N),\qquad 2m<r-1 .
$$
Then both determinant signs are attainable whenever there is any comparison. In particular the single-sign decision on this domain reduces to the underlying ordinary comparison. This applies to $Q$ and to $P_1$ and does not require the target or the reduction to know the decomposition.

**Local determinant lemma.** Suppose $P$ is a two-subgroup of the ordinary automorphisms normalized by a group surjecting onto $A_s$, where $s>40d(1+\log_2 N)$. Suppose $P$ preserves individually
$$
                    V=U_1\oplus\cdots\oplus U_s\oplus U_* ,
$$
and the normalizing group permutes the first $s$ summands by the indicated $A_s$ and preserves $U_*$. Require $\dim U_i<s-1$ and $\dim U_*<s$. Assume the determinant bits of $P$ on the $U_i$ include all even-weight words and its determinant on $U_*$ is one. Then some ordinary automorphism has negative determinant on $V$.

To prove the lemma take a minimal normalizing subgroup still surjecting. Use the isotypic construction of PermutationParity, Sections 2–4, with $s$ labels. We detail how to enforce the determinants, since adding exterior powers to the input would weaken the degree range.

As there, each occurring irreducible $P$-type $\rho$ over the algebraic closure has its variable in $P/\ker\rho$, with canonical support of size at most $b_0=\lceil5\log_2 N\rceil$. The support is the least exceptional set off which the projected stabilizer contains the full alternating group. Put the joint image equations on all sets of at most $d b_0$ labels. The locality assertion there applies because the minimal lift has nilpotent kernel, $P$ is normalized, and the types have the same degree and orbit bounds as in that argument.

Every type occurring in $U_i$ has support contained in $\{i\}$. Indeed the preimage of the stabilizer $A_{s-1}$ permutes those types, of which there are fewer than $s-1$. The projected stabilizer of any such type has index less than $s-1$ in $A_{s-1}$. By simplicity and the order bound for a smaller symmetric group it is all of $A_{s-1}$. On these types the product of the determinants in their simple representations, raised to their multiplicities in $U_i$, is the determinant on $U_i$ for every action assembled from the variables. This follows from complete reducibility and the fact that a variable acts by one group element on the entire isotypic part. The product is a homomorphism into the multiplicative group of the algebraic closure.

Thus requiring this product to be $-1$ at one label and $1$ at the others gives coset equations supported on individual labels. Their homogeneous versions are preserved by reindexings since the normalizing group transports each $U_i$ and its multiplicities. For $U_*$ no new condition is needed if it is zero. Otherwise its types have empty support by the same argument, so the empty-set joint image equation preserves its determinant.

Every proper restriction is feasible by compensating with another negative determinant outside the restriction. Since $2d b_0+5b_0+5<s$, the local consistency lemma there gives a simultaneous solution. Assembly gives an automorphism of the original system. In fact on each product of isotypic parts used in a tensor component the chosen actions agree with one element of $P$, and field conjugate types have identical support so the maps descend. Its determinant on $V$ is negative, as asserted.

**Proof of Theorem 2.** Restrict to the preimage of $A_n$ in the given subgroup. Use arbitrary frames for the blocks, and let $c_i$ be the bit of the determinant between the indicated blocks. In the permutation kernel, if some word of these bits is nonconstant then the image contains every even word by the three-cycle difference argument. Take a Sylow two-subgroup $P$ of the kernel. It still gives all those words, and its normalizer surjects onto $A_n$ by Sylow conjugacy in the kernel. Apply the lemma on the $n$ original summands.

Otherwise all the kernel words are constant. For a lift fixing $i,j$, the bit $c_i+c_j$ factors through the perfect two-letter stabilizer and vanishes. The spare-letter argument of Section 3 now gives a reorientation of the blocks after which each lift has a constant bit word. Pass to the stable derived subgroup to make all those constant bits zero, retaining the full alternating image.

Pair $2r$ blocks, leaving the possible last block as $U_*$. In this derived subgroup take the preimage of the even pair flips, and a Sylow two-subgroup $P$ there. Inside the preimage of the semidirect product of those flips by the alternating reindexings of the $r$ pairs, its normalizer surjects onto $A_r$ by Sylow conjugacy. Take $U_i$ to be the sum of the blocks in pair $i$. On these pairs the determinant words are precisely the flip patterns since the block orientations are preserved and $m$ is odd. The leftover determinant is one. The lemma applies with $s=r$ and gives the required negative determinant. Precomposition proves the theorem. $\square$

**A limitation at linear block dimension.** For odd $n\ge5$ with $3\nmid(n-1)$ take the natural $S_n$ action on matrices indexed by ordered distinct pairs, and take $V$ to be the kernel of the row sums. Its $n$ row blocks have odd dimension $m=n-2$. The usual dot product there is nonsingular, since each all-ones row vector has nonzero norm. Realize the action by the coordinate algebra on $n$ letters and the marked inclusion of $V$ into the tensor square of that coordinate space, also marking the restricted dot product. The resulting group on $V$ consists exactly of the indicated actions. A transposition on all off-diagonal positions exchanges $2n-3$ pairs and has sign $-1$. Its action on row sums also has sign $-1$, so on $V$ it has sign $+1$. Hence every comparison of this system with itself has positive determinant on $V$. Changing a target frame by a reflection gives an ordinary positive comparison with no positive-determinant witness.

Thus a natural alternating projection alone does not make the sign free for arbitrary odd block dimensions. This example concerns the conclusion about attainable signs, not a barrier to decision reductions. The unrestricted reductions from $Q$ or special-linear comparison to ordinary comparison are not obtained here.
