# Tables with moving rows and arbitrary coset records

Use right actions. A permutation quotient has generators on a faithful cover and a normal denominator. Elements are lifts, and subgroups are given by their full preimages. Write $\mathcal C_h$ for groups with a specified normal solvable subgroup $K$ of Fitting height at most $h$ and quotient in $\widehat\Gamma_t$, the class with all composition factors embedding in $S_t$. We may use a normal series of $K$ invariant under the ambient group with at most $h$ nilpotent factors. For example, take the upper Fitting series, padding with repetitions if needed. Subgroups and quotients inherit this condition by intersection and projection. For the induction fix a bottom nilpotent term $P$ with $G/P\in\mathcal C_{h-1}$.

We use the following three complete transporter problems, always returning all solutions in a coset or the empty answer.

* $S_h$ compares explicit strings under a supplied permutation action of a group in $\mathcal C_h$.
* $A_h$ compares affine points in the permutation-source setting of [Affine](Affine.md).
* $T_h$ compares tables under a group in $\mathcal C_h$. A group $G$ permutes the rows $I$. Each content is a type and a right coset $Dg$ of a subgroup of $G$ specified by that type. An element $u$ moves the row and replaces $Dg$ by $Dgu$.

The last convention follows [Xuda Ye, Chapters 4–5](https://hexagonmath.org/pdf/2701.00751v1). In particular $T_0$ uses Theorem 5.1 and Corollary 22.6 there. We count cost as $2^{O_h(\log^2(t+2))}L^{O_h(1)}$ for fixed $h$, where $L$ includes explicit data and cover sizes. All reductions keep the original covers and compress subgroup generators. We use [Ye, Proposition 2.12](https://hexagonmath.org/pdf/2701.00751v1) and [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) for permutation quotient operations.

## 1. Removing one small normal subgroup

**Lemma 1.** Let $D$ be a permutation quotient, $J$ a given nilpotent normal subgroup of order at most $M$ and $D/J$ in $\mathcal C_{h-1}$, where $h\ge1$. In polynomial time in the presentation and $M$, find a subgroup of $D$ in $\mathcal C_{h-1}$ of index at most $M$, its series and its cosets.

For $h=1$ this is the small-index lemma of [Local, Section 1](../GraphOrbitExtensions/Local.md). Here the large Sylow subgroups in $J$ are already normal in $D$, so one can proceed directly to the successive complement steps there.

For $h\ge2$, let $E$ be the full preimage of the bottom nilpotent term in the series of $D/J$, possibly $E=J$. Start at $B=D$. Maintain $BJ=D$. For each prime dividing $|E|$, choose a Sylow subgroup $Q$ of $B\cap E$ at that prime and replace $B$ by $N_B(Q)$. Indeed $Q(B\cap J)$ is normal in $B$ since it corresponds to a characteristic Sylow subgroup of the nilpotent quotient $(B\cap E)/(B\cap J)$. The Frattini argument in this normal subgroup gives
$$
                       B=N_B(Q)(B\cap J).
$$
The new intersection with $E$ has a normal Sylow subgroup at that prime. Earlier normal Sylow conditions pass to subgroups. All these computations are available on the quotient presentation.

In the end $B\cap E$ is nilpotent. Intersecting $B$ with the succeeding terms in the lifted series gives the required height. The surjection to $D/J$ gives $[D:B]\le |J|$. Enumerate the cosets by traversal. $\square$

## 2. Named labels and nilpotent row permutations

A named label is a pair consisting of a row and a content, moving together under the group. The label sets can be implicit. For any finite lists used in a comparison it suffices to know the complete transporters for all ordered pairs of listed named labels, including pairs on the same side.
 Indeed partition the list by group orbit using nonempty transporters. Choose one reference in each class and take its stabilizer and the coset of maps from it to each listed label. These are table records whose equality tests under transport are exact by composition and inversion. No enumeration of a whole label orbit in the ambient group is needed.

**Lemma 2.** Suppose $G\in\mathcal C_h$ for $h\ge1$, with $P$ as above. Given one named label at each row on either side, assume that all their $P$-translates are listed, with generator actions of $P$ and complete pairwise transporters in $G$ as just described. Then $S_h$ and $T_{h-1}$ suffice for complete transport of the two assignments. Cost has the stated bound, counting the explicit lists. It suffices to be able to produce these data within that bound on lists of polynomial size.

The argument extends the block construction in [AllSets, Section 4](../GraphOrbitExtensions/AllSets.md). Here we need neither a complement to $P$ nor an explicit faithful small action of $G/P$.

**First replacement.** For a label at $i$ replace it by its orbit under the row stabilizer $P_i$, retaining the actual member as a mark to restore later. Record all $P$-translates. To compare two such orbit sets, match one member to each possible target member. Every candidate conjugates the row stabilizers, so this gives the exact transporter of the sets. As throughout, a union known to be a coset is recovered by taking one representative, all constituent source stabilizers and the differences of representatives. The new named labels are fixed by their row stabilizers in $P$.

**Merging rows.** While $P$ acts nontrivially on the current row set, take the orbits of the center of its permutation image as blocks. This partition is invariant under $G$, and the number of rows drops because that nilpotent image has nontrivial center. In each block $C$ retain the tuple of current labels, indexed by its children. Replace the tuple by its orbit under $P_C$, the set stabilizer, making $C$ one new row. Mark the actual tuple as before.

On $C$ the image of $P_C$ centralizes a transitive group, hence acts freely. Its degree bounds its order. The pointwise kernel $P_{(C)}$ fixes every listed child label on $C$. Thus the orbit set has at most $|C|$ tuples. Again the new named label is fixed by its own row stabilizer in $P$, so its full $P$-orbit has size at most the number of rows. List those translates by traversal. Store members as tuples of indices in the preceding lists. This representation avoids expansion through the levels and has polynomial total length.

To obtain pairwise transporters of the new orbit sets, compare one member tuple to each possible target tuple as before. To compare two such tuples, move the source block to the target block if possible. The group to use on the source is
$$
                   D=G_C/P_{(C)},\qquad
                   J=P_C/P_{(C)}.
$$
Here $J$ is nilpotent of order at most $|C|$ and $D/J$ embeds in $G/P$. The precomputed pairwise child transporters include the names, so they already carry the respective blocks. After identifying the blocks by the chosen map, they give the pairwise transporters in $D$. In detail, to represent a pulled-back target label one composes its pairwise maps with the chosen map or its inverse at the corresponding endpoints. The denominator fixes all these labels.

Apply Lemma 1 and work on each resulting coset separately. Pull back by its representative as just described. Restriction of a pairwise transporter to the subgroup is a point constraint in the explicitly listed coset action, computable by orbit traversal. Use the record encoding at the start of this section and $T_{h-1}$ in that subgroup on the child rows. Combine the cosets and lift through the denominator. This supplies the complete new pairwise transporters, including self-comparisons.

**Top and restoration.** At the top $P$ fixes all rows and all their listed labels. Use $T_{h-1}$ in $G/P$ with the same encoding and lift. Restore the marks in reverse order.

At each reversal the current coset already transports the full orbit sets at that level. On their disjoint union of members, keep the row name with each member. The coset acts by actual bijections of these finite domains. Their computation can use pairwise membership on the original labels, then lookup of the induced tuples and sets. Every descendant needed for this calculation maps to a listed descendant since the enclosing sets are carried onto one another. Equivalently, for each pair of tuples test the maps on its constituent child labels. Pull back the marked target through the current representative and impose the binary mark string by $S_h$ in the current subgroup. This restores exactly the preceding assignment, ending with the original labels. Singleton rows and singletons among the blocks require no special choice. All lists and actions have polynomial size and the calls are sequential. $\square$

## 3. Arbitrary coset records

**Theorem 3.** For $h\ge1$, $T_h$ follows from $S_h$, $A_h$ and $T_{h-1}$ with the indicated bounds.

Take a central series
$$
              P=P_0\trianglerighteq P_1\trianglerighteq\cdots
                     \trianglerighteq P_s=1
$$
invariant under $G$, with elementary abelian factors. Use the lower central series, refining its abelian factors by characteristic prime and power steps. For each level replace a content $Dg$ by $DP_j g$ with the same type. These are compatible equivariant projections on contents. They do not coarsen the row names.

At $j=0$ the possible translates under $P$ of a named record vary only in the row name. They have polynomial lists and computable pairwise transporters. Equality after right multiplication between records of the same type gives a single coset, to which the row image is a point constraint. Apply Lemma 2.

For the step from $j$ to $j+1$, pull the target back through the current representative. The two projected assignments at level $j$ are now identical. Let $B$ be the current source stabilizer. Write $A=P_j/P_{j+1}$ additively. For each row $i$ choose as origin $x_i$ the actual source **content** at level $j+1$.

The contents projecting to the current entry at $i$ form a transitive $A$-set, with stabilizer $J_i$ of $x_i$. Indeed if $x_i=DP_{j+1}g$, the possible contents are $DP_{j+1}g a$ for $a\in P_j$. This statement concerns only the content coordinate. It remains true when $a$ would move the row in the table action. Thus the whole fiber is the affine space
$$
                            \bigoplus_{i\in I} A/J_i .
$$
The action of $b\in B$ sends row $i$ to $i^b$ by conjugation of $A$ and addition of the displacement of $x_i^b$ from $x_{i^b}$. In particular it sends $J_i$ by conjugation to $J_{i^b}$ since $A$ is abelian. The action is genuine because it is the action on the actual contents.

The coordinates are computable by normalized intersections on the permutation cover. More explicitly, the displacement from $D P_{j+1}g$ to $D P_{j+1}g'$ amounts to writing $g'g^{-1}$ in $(D P_{j+1})P_j$. Membership words allow the $P_j$ terms to be moved to the right by normality. Conjugate the resulting right factor by $g$ to obtain a lift of the displacement. The stabilizer comes from $(D P_{j+1})^g\cap P_j$ modulo $P_{j+1}$. Use the same calculation for the target coordinates.

The linear module has a polynomial permutation source in the sense of [Ye, Definition 17.1](https://hexagonmath.org/pdf/2701.00751v1). On one copy of the original faithful cover per row take the independent full preimages of $P_j$ modulo those of $P_{j+1}$. Adjoin simultaneous lifts of $B$ permuting rows and acting on the copies. The numerator and denominator are normal in the generated group and their conjugation section restricts to $A^I$ with the required row permutations. Pass to the displayed quotient of modules. The original group denominator acts trivially on this action.

Now $A_h$ gives the exact restriction to level $j+1$. The characteristic of each nontrivial factor is at most the permutation cover degree, and the sum of their dimensions is at most $\log_2|P|$. The current coset can always be recompressed and the next target pulled back from the original records. There is no growth by repeated expansion of a row. This proves the theorem. $\square$

The order of these dependencies matters. Lemma 2 uses the independent string algorithm at height $h$ and tables only at lower height. It can be used for the affine algorithm before the proof of Theorem 3. The table result then uses that affine algorithm with no further induction at height $h$.
