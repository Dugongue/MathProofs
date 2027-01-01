# Quotienting the Fitting subgroup in graph comparison

Let $K=\operatorname{Aut}(X)$ be the full group of a finite simple graph, possibly with named colors. Its Fitting subgroup $A=F(K)$ is the product of its largest normal $p$-subgroups $A_p$. Distinct such subgroups commute by normality and coprimality. This is the largest normal nilpotent subgroup since the Sylow subgroups of any normal nilpotent group are characteristic in it. From generators of $K$ compute the $A_p$ by [Kantor and Luks, problem P16(i) and Section 9](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=7). Only primes at most the degree occur.

**Theorem 1.** Suppose the full groups on both sides are supplied. Fix $b\ge1$. If each $A_p$ has a base of at most $b$ points, comparison reduces in deterministic polynomial time to comparison of graphs whose full groups are $K/F(K)$, with generators supplied. Every quotient comparison lifts in polynomial time and the fibers are precisely the cosets under precomposition by $F(K)$ of the source.

A base is a tuple with trivial pointwise stabilizer. No bound on a simultaneous base is assumed. We first prove a slightly more general result.

## 1. Prime projections

An orbit $B$ of $A$ is called a cell. For each prime $p$ with $A_p\ne1$ let $B_p$ be the quotient of $B$ by the other Sylow subgroups together. We have canonical bijections
$$
                         B\ \longrightarrow\ \prod_p B_p .
$$
Indeed every subgroup of $A$, in particular each point stabilizer, is the product of its Sylow intersections. Powers isolate the prime coordinates of each element by coprimality. The bijections follow by writing $B$ as a coset space. Thus $A_p$ acts transitively on each $B_p$ and faithfully on the disjoint union $\Omega_p$ of all $B_p$. If $A=1$, every cell is a singleton and the product is empty.

For a permutation group $L$ write $L^{(2)}$ for the permutations preserving every $L$-orbit on ordered pairs. Then
$$
                   A^{(2)}=\prod_p (A_p^{\Omega_p})^{(2)}
$$
in the displayed coordinates, with $A_p^{\Omega_p}$ denoting the induced action. Indeed diagonal pairs distinguish cells and all the coordinate equivalences on a cell are unions of pair orbits. A permutation in the closure thus acts coordinatewise. A pair orbit with endpoints in two specified cells, allowing the same cell twice, is exactly a product of the corresponding prime pair orbits. This proves both inclusions.

The 2-closure of a $p$-group is a $p$-group. On each orbit use a saturated invariant chain of partitions from the universal partition to points. Every parent stabilizer acts primitively on its children, by transporting any intermediate partition through the orbit. A primitive $p$-group has degree $p$ and is cyclic regular, since a central subgroup of order $p$ must be transitive. The closure preserves every partition in the chain. At each parent its stabilizer preserves all pair orbits of the local cyclic group. To see this, lift two children to two points. An element of the original group realizing the movement of this pair must stabilize the parent. The pair-preserving group of a regular cyclic group is that same cyclic group, as the pair differences determine the action once one image is known. Hence on each level the kernel fixing all parents has image on the children contained in a product of $p$-groups. The chain and the product over orbits prove the assertion.

Consequently $A^{(2)}$ is nilpotent. It is contained in $K$ since it preserves graph colors and adjacency, and normal in $K$ by normality of $A$. This gives $A^{(2)}=A$ and proves that each projected $A_p$ is 2-closed.

For each $p$ link two distinct sets $B_p,C_p$ when the action of $A_p$ on $B_p\times C_p$ is intransitive. Take connected components on these sets, retaining isolated sets. The projected $A_p$ is the direct product of its actions on the components. Indeed every independent combination of restrictions preserves all pair orbits and hence belongs to the projected $A_p$. Each component action $L$ is itself 2-closed by the same argument. All these data are canonical under graph isomorphisms. Theorem 1 holds under the weaker hypothesis that **each component action** has a base of size at most $b$. The hypothesis in Theorem 1 implies this by projecting a base and keeping only entries in the component, using the direct product.

## 2. Encoding the quotient

For each component action $L$ on $W$, make a vertex for each of its ordered-pair orbits, called a label. Use one vertex per component marked by its prime, one per cell marked by its vertex color, and one per $B_p$ linked to its cell and component. Link each label to its component and its ordered pair of endpoint sets $B_p,C_p$, allowing equal sets. Keep all roles and relation slots distinct.

Take one representative of each $L$-orbit of ordered bases of size at most $b$ with distinct entries, including the empty base for the trivial group. This is a polynomial-size enumeration by stabilizer tests and orbit traversal. For each representative make a fresh copy of $W$ attached to a copy vertex marked by the tuple length and linked to the component. Attach each copied point to its set $B_p$ and mark the positions of the representative by distinct names. Record for every ordered pair of points in this copy the label of its $L$-orbit, as a relation of arity three with the shared label vertex.

Finally give every $A$-orbit on ordered pairs of original points a vertex recording its adjacency bit and its ordered pair of cells. Join it to the corresponding local label for each prime at which the two endpoint sets lie in the same component. When the endpoint sets lie in different components the projected pair orbit is the whole product, so no such label is needed. A global pair vertex is determined by these incidences and its endpoint cells. This follows from the product descriptions above. All vertices and relations can be constructed in polynomial time, including by direct traversal of original ordered pairs. The number of incidences of a global vertex need not be bounded, but each incidence is a binary relation.

**Projection.** Any original isomorphism transports the Fitting groups, all projected actions, the cell and component data, and both kinds of pair labels. On a component it conjugates the action to the target action, so sends base orbits to base orbits. For each matched copy adjust the component bijection by the unique target component element taking the transported representative to the chosen one. This preserves all incidence and label relations. Adjustment is polynomial by successive transporter and stabilizer computations. The construction respects composition by uniqueness of each adjustment. Every member of $A$ acts trivially on the encoding, since the adjustments cancel its component actions separately.

**Lifting.** Given an isomorphism of the encodings, the prime sets agree since every nontrivial Sylow action has a component. In each component take the bijection from any one of its copies to its indicated target copy. Such a copy exists by hypothesis. This bijection transports every local pair label, so it conjugates the two local groups by 2-closedness. Moreover all the other copy maps there differ from the chosen one by postcomposition with a target group element. Indeed their quotient fixes every pair label. Thus the chosen bijection determines the entire matching of copies by base orbits and the adjusted maps by the pins.

Take the product of the chosen bijections within each cell. The encoded incidences ensure that all prime projections use the same cell mapping. The resulting original bijection preserves the colors and realizes the prescribed global pair labels, by their description in terms of local labels. Consequently it is an isomorphism of the original graphs. Its projection is the given encoded isomorphism. If the projection of an original automorphism is trivial, the automorphism fixes the cells individually and acts on each prime component by an element fixing all pair labels, hence by an element of the component group. In the product this says precisely that it belongs to $A$.

The conversion to uncolored simple graphs preserves comparisons bijectively. Give each relation tuple its own vertex colored by the relation and connect it to the entries via slot vertices colored by slot. Encode a color numbered $j\ge1$ by attaching three private paths of lengths $1,2,j+2$. Original colored vertices now have degree at least three, all added vertices have degree at most two, and the lengths make extensions unique. Use the same numbering of colors across inputs. This proves Theorem 1, with generators obtained by projecting full-group generators. $\square$

The construction also works if each component has polynomially many **orbits** of bases produced by repeatedly taking a point from any currently largest orbit of the pointwise stabilizer until it is trivial. Use all ties. As in [Descent, Section 1](../GraphPrimitiveLifting/Descent.md), enumerate representatives by extending each representative prefix once for each largest orbit of its stabilizer. Every prefix extends and the depth is bounded by the degree. This produces exactly one tuple per orbit since equivalence of extensions with the same prefix is determined by its stabilizer. The family is invariant under conjugating bijections, which is all the proof requires of the nonempty base family. For a fixed polynomial cutoff, excess can be detected by stopping at the first excess leaf.

## 3. A consequence of bounded elementary abelian subgroups

Fix $r\ge1$. Suppose that for every prime $p$ all elementary abelian $p$-subgroups of $K$ have dimension at most $r$ over $\mathbb F_p$. This is a condition on the abstract group. It allows nonabelian simple factors.

**Theorem 2.** On this promise for the two full automorphism groups, supplied-group comparison reduces deterministically in polynomial time to a single comparison of rigid graphs. An isomorphism of the rigid graphs yields an original comparison in polynomial time. Without supplied groups there is a smart deterministic polynomial-time Turing reduction of group recovery and comparison to rigid graph isomorphism.

### Uniform bounds in sections

For clarity we prove the elementary bounds that allow passage through quotients. A section is a quotient of a subgroup. Every elementary abelian section has rank at most
$$
                               s=r+3r^2 .
$$
Indeed a surjection onto a $p$-group stays surjective on a Sylow $p$-subgroup by the order formula. It suffices to bound the number of generators of any $p$-subgroup $P$.

For nontrivial $P$, choose a maximal abelian normal subgroup $U$. Its centralizer in $P$ is $U$. Otherwise the nontrivial normal subgroup $C_P(U)/U$ of $P/U$ meets the center nontrivially by the class equation. Lifting a central element there and adjoining it to $U$ gives a larger abelian normal subgroup. Now $U$ is a product of $a\le r$ cyclic groups, by considering its elements killed by $p$. Write their orders as $p^{e_i}$ and set $m=\max_i e_i$. The group $P/U$ embeds into $\operatorname{Aut}(U)$, which in turn is a quotient of a subgroup of $\operatorname{GL}_a(\mathbb Z/p^m)$. Indeed realize $U$ as the quotient of the free module by the span of the $p^{e_i}$ multiples of the basis vectors. Lift images of basis vectors arbitrarily for each automorphism. The resulting matrix preserves the relation submodule and is invertible since modulo $p$ it gives the invertible map of $U/pU$. This proves surjectivity from the stabilizer of the relation submodule.

A Sylow $p$-subgroup $T$ of the preimage of $P/U$ maps onto it. Reduction of $T$ modulo $p^{\min(m,2)}$ gives a group of order at most $p^{2a^2}$, generated by at most $2a^2$ elements. The kernel needs at most $a^2$ more. To see this, for $2\le i<m$ consider the subspace
$$
             W_i=\{M\bmod p:1+p^iM\in T\}
                  \subseteq\operatorname{Mat}_a(\mathbb F_p).
$$
It is the additive image of the subgroup congruent to the identity modulo $p^i$, with kernel the next congruence subgroup. Since
$$
               (1+p^iM)^p\equiv1+p^{i+1}M\pmod{p^{i+2}},
$$
these subspaces are nested increasingly, including when $p=2$. Extend a basis along this chain, choosing a group lift for each newly added vector at the place where it first occurs. Successive powers supply all earlier vectors at each later level. Thus the selected lifts generate the whole kernel by successive removal of the images at the levels. At most $a^2$ lifts are needed. Adding the generators of $U$ proves the bound $s$.

In particular in every section, every faithful action of a $p$-subgroup has a base of size at most $s$. Choose a base minimal under deletion. For each entry choose a group element moving it and fixing all other entries. These form an irredundant generating set of the subgroup they generate. In a finite $p$-group $T$ the intersection $\Phi(T)$ of its maximal subgroups has elementary abelian quotient, since the maximal subgroups are normal of index $p$. A set generates exactly when its images generate this quotient, by the definition of $\Phi(T)$. Thus an irredundant generating set is a basis modulo $\Phi(T)$, proving the claim.

### Removing the solvable radical

Let $R$ be the solvable radical of a section $G$, the largest solvable normal subgroup. It is characteristic. Put $F=F(R)=F(G)$, where equality follows since $F(R)$ is characteristic in $R$ and every normal nilpotent subgroup of $G$ lies in $R$. Write $P_p$ for the Sylow subgroups of $F$.

We claim that $R/F$ embeds by conjugation in
$$
                     \prod_p\operatorname{GL}(P_p/\Phi(P_p)).
$$
The kernel in $R$ contains $F$. For each $p$ this kernel acts on $P_p$ through a $p$-group. Indeed the automorphisms inducing the identity modulo $\Phi(P_p)$ act freely on the ordered lifts of a fixed basis, because each lift generates. The number of lifts is a power of $p$. If the kernel strictly contains $F$, choose inside its quotient by $F$ a minimal nontrivial normal subgroup of $R/F$. It is an elementary abelian $q$-group by solvability. Let $B$ be its preimage in $R$. A Sylow $q$-subgroup of $B$ centralizes each $P_p$ for $p\ne q$ by the kernel property. By order, $B$ is the direct product of that Sylow subgroup and these other $P_p$. This contradicts maximality of $F$ and proves the claim.

Solvable linear groups over prime fields in dimension at most $s$ have derived length bounded by a function $\ell(s)$ alone. Here is a deduction from [Pairs, Lemma 3, equation (1)](Pairs.md). Induct on dimension. For a proper nonzero invariant subspace the kernel on the subspace and its quotient together is abelian, by block triangular matrices. For an irreducible imprimitive action the kernel on the summands embeds in a product of groups of smaller dimension, with quotient of order at most $s!$. In the remaining linearly primitive case, the cited field and commutator argument gives a cyclic normal subgroup of index at most
$$
                       s(s^2)^{1+\log_2(s^2)}.
$$
A solvable group of bounded order has bounded derived length by strict drops in order. This completes the induction.

Each vector space $P_p/\Phi(P_p)$ has dimension at most $s$. Thus $R/F$ has derived length at most $\ell(s)$. Passing to the quotient by $F$ leaves solvable radical $R/F$, since a solvable normal subgroup downstairs lifts to a solvable normal subgroup. Each further quotient by the Fitting subgroup decreases any positive radical derived length by at least one, since the last nontrivial derived term is abelian and characteristic in the radical. Therefore at most $1+\ell(s)$ Fitting quotients remove the radical.

### Removing the rest

Suppose now $G$ has trivial solvable radical. Its socle $E$ is a direct product of nonabelian simple groups. There are at most $s$ factors, since every nonabelian finite simple group has an involution by the [odd order theorem](https://doi.org/10.2140/pjm.1963.13.775), giving one independent commuting involution per factor. The centralizer of $E$ in $G$ is trivial, since a nontrivial one would contain a minimal normal subgroup and $E$ is centerless. Thus $G/E$ embeds in $\operatorname{Out}(E)$. The kernel on the set of factors embeds into the product of their outer automorphism groups. These are solvable of derived length at most three by [Nikolov and Segal, Proposition 1.18](https://arxiv.org/pdf/1102.3037#page=9). The remaining position action has order at most $s!$. Hence after removing the solvable radical of $G/E$ the group order is at most $s!$.

Use Theorem 1 with $b=s$ for the Fitting quotients, and [Comparison, Theorem 1 and Section 5](Comparison.md) to remove the nonabelian socle of a radical-free group. Both give the new graphs and generators, with isomorphisms lifting. Once the order is at most $s!$, at most $\lceil\log_2(s!)\rceil$ further strict quotients suffice. At each step use the Fitting subgroup if nontrivial, and otherwise the nonabelian socle. A group with trivial Fitting subgroup has trivial radical because a nontrivial solvable radical would have a nontrivial characteristic abelian subgroup. The choice is intrinsic, so if it differs across the inputs we can return a fixed nonisomorphic rigid pair. The same applies to a group order mismatch.

The number of stages is bounded solely in terms of $r$. All full groups encountered are sections of the original groups, so the base bound remains available for the new faithful actions. The total size and time are polynomial. The final graphs have trivial full groups and lifting is by reversing the stages. This proves the supplied-group assertion.

### No supplied groups

In fact we can recognize the rank condition on arbitrary input graphs by the same smart reduction. First suppose generators of a permutation group of degree $n\ge1$ are given. Compute its Sylow subgroups, one per prime, by [Kantor and Luks, P13(i)](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=7). If any one has order greater than $n^s$, the condition fails by the base bound. Otherwise list each subgroup in full. Test for a tuple of $r+1$ commuting elements of order $p$ generating a group of order $p^{r+1}$ in the corresponding Sylow subgroup. This takes polynomial time for fixed $r$ and detects every failure by Sylow conjugacy. Empty graphs cause no difficulty.

Now use the [two-pin construction](../GraphPrimitiveLifting/Descent.md). Start with all vertices individually pinned and the trivial group, and release pins in reverse order. Suppose the exact group $K_i$ fixing $1,\ldots,i$ has been recovered and has passed the rank test. To find the possible images $y>i$ of $i$ with the earlier pins retained, compare extra ordered pins
$$
                           (i,z)\qquad\text{and}\qquad (y,i)
$$
over all $z>i$. The two groups are known, namely the stabilizers of $z$ and $y$ in $K_i$, respectively. Both pass the hypothesis by inheritance under subgroups. Apply the supplied-group reduction to rigid graphs. An affirmative answer gives an isomorphism by fixing point images successively through further rigid queries. Additional pins preserve rigidity. Lift to the original pinned pair. Every possible $y$ occurs since one can take $z$ to be the preimage of $i$. These movements together with $K_i$ generate $K_{i-1}$ by the coset decomposition over the point stabilizer.

Test this new exact group for the rank condition. A failure certifies failure for the full group and stops the procedure. Thus every query is rigid even on inputs eventually rejected. At the end we have the full group and, if the test passed on both inputs, can use the supplied-group comparison. This proves Theorem 2. $\square$

## 4. Complexity consequences

Let $\mathcal R_r$ denote the class in Theorem 2. Its recognition is in $\mathsf{coNP}$ unconditionally. A failure has a certificate of $r+1$ commuting graph automorphisms of order $p$ generating a group of order $p^{r+1}$, verified by permutation group order and the direct tests.

**Corollary 3.** For fixed $r\ge1$ the following statements are equivalent.

1. Rigid graph nonisomorphism has a promise $\mathsf{UP}$ verifier.
2. Isomorphism on pairs in $\mathcal R_r$ is in promise $\mathsf{UP}\cap\mathsf{coUP}$.
3. The ordinary languages recognizing $\mathcal R_r$, recognizing isomorphic pairs in $\mathcal R_r^2$, and recognizing nonisomorphic pairs in $\mathcal R_r^2$ are all in $\mathsf{UP}\cap\mathsf{coUP}$.

Indeed the first condition supplies the negative verifier for all queries in the smart reduction. The positive one guesses the unique rigid isomorphism. Simulate the deterministic algorithm by guessing each answer bit and its accepting verification path. Induction on queries leaves exactly one successful transcript, since on the true prefix the next query is promised. Thus one can test either value of any of the three ordinary decisions. The third condition implies the second by restriction, and the second implies the first because all rigid graphs belong to the class.

If rigid graph isomorphism is decidable in deterministic polynomial time on its promise, all three ordinary languages are in $\mathsf P$ by the same reduction. Neither conclusion assumes that a generator list is available at input.

## 5. Independent packets of arbitrary total rank

Use the packets of [Descent](../GraphPrimitiveLifting/Descent.md). The cells in this section are the orbits of the **full** group $K$. Link distinct cells with a nonconstant adjacency rectangle and take the connected components, including isolated cells. Identify each component, called a packet, with the union of its cells. The group $K$ is the direct product of its packet actions. Indeed the group of the induced graph on a packet preserving each cell individually extends by the identity outside the packet, since all outside rectangles are constant. This is exactly the packet action.

**Theorem 4.** Theorem 2 and all conclusions of Section 4 remain true when the rank condition is imposed separately on each packet action. In particular there is no bound on total elementary abelian rank.

**Proof with groups supplied.** For each packet attach one marker vertex per cell, adjacent to its members, and give the markers separate names within the packet. This yields the packet action as full color-preserving group. Record original vertex colors separately from the marker roles. Compare these objects allowing a permutation of marker names. We need one rigid encoding relative to the markers for each packet, with no enumeration of their bijections.

Run the supplied-group construction of Theorem 2 on each packet, treating markers as individually named for the computation of its groups. At intermediate stages keep vertex colors and use the tuple incidence construction without the paths for color removal. The following details ensure that the final objects can be used with the individual names forgotten.

* In the Fitting quotient a marker is a singleton cell carrying its marker color. Keep the corresponding cell vertex as the new marker. In the nonabelian quotient of [Comparison, Sections 1–4](Comparison.md), a marker is a fixed point and so has one copy vertex representing that point. Keep that point as the new marker. In each construction the old vertex color is copied into this one role. Make any other roles distinct independently of the individual marker names.
* Decide the sequence of quotient types from the individual groups, stopping at the trivial group. Tag each packet by the sequence of types and group orders. Match simple type models jointly across all packets on both sides at the same step, with common generator names and outer labels. This is polynomial since there are polynomially many packets and boundedly many steps. No test between packet pairs is needed to choose the order of steps.

For any prescribed marker bijection the entire construction therefore works with corresponding names identified. Renaming the markers bijectively leaves the individual groups unchanged, and only renames the distinguished marker colors. All choices of representatives can be retained. A local comparison with that marker bijection induces a comparison of the final objects with the same bijection, and conversely every such final comparison lifts. The final comparison is unique for a given marker bijection if it exists, since with names fixed the final objects are rigid.

In the assembled object forget the individual marker names, retaining the common role. Add one vertex per packet with its tag and membership links to all of its encoded vertices. Record the constant cross-packet adjacency bits on the corresponding pairs of markers. An original comparison induces an encoded comparison by the local projections. Conversely every encoded comparison lifts packet by packet and the resulting maps preserve all cross bits, hence combine to an original comparison. Any self-comparison lifts to an element of $K$, so fixes every cell, hence every marker and packet. With those fixed the encoded self-comparison is the identity. Encoding relations and colors by the earlier construction finishes the reduction to a rigid pair.

**Recognition and removal of supplied groups.** For every subgroup of $K$ its orbit partition refines the orbit partition of $K$. Its packets refine the original packets since nonconstant rectangles remain nonconstant on enlarging both sides, or the two smaller cells lie in one original cell. After pinning arbitrary vertices, each new packet group extends by identity to the rest of its original packet, so embeds in the corresponding original packet group. The rank hypothesis is thus inherited under pinning. With exact generators the packet test uses the Sylow test of Theorem 2 separately on each packet. The two-pin reduction and Corollary 3 now apply verbatim.

For unconditional $\mathsf{coNP}$ recognition, certify failure by generators of a subgroup $H\le K$ and $r+1$ commuting elements of order $p$ in $H$ generating a group of order $p^{r+1}$ supported within a single packet of $H$. Here the packets are computed using $H$-orbits and the given graph. Check all the stated conditions. Such a witness proves failure by refinement. Conversely if a packet action violates the bound, extend its witnessing elements by identity, and take $H=K$ using a polynomial generating set. This proves completeness. $\square$

**Example.** For distinct primes $p_0,\ldots,p_m$ with $m\ge1$, use $m$ cycles, the $i$th of length $3p_{i-1}p_i$. Color the vertices in cyclic order by repeating three distinct colors specific to that cycle. The allowed cycle maps are rotations by multiples of three, acting on consecutive triples by addition modulo $p_{i-1}p_i$. Between cycles $i$ and $i+1$ join the first vertices of triples exactly when their triple indices agree modulo $p_i$. Each cycle is distinguished and no reflection preserves its colors. Thus the full group consists precisely of shifts compatible in the shared prime coordinates. By the Chinese remainder theorem it is the product of one cyclic group of order $p_i$ per prime. The three color classes on each cycle are orbits, linked internally by the cycle edges, and the cross rectangles link consecutive cycles. This is one packet of elementary abelian ranks at most one. Every vertex sees just two prime coordinates, so a base has length at least $(m+1)/2$. Taking many disjoint copies with distinct palettes gives unbounded total rank as well as unbounded base size within packets.
