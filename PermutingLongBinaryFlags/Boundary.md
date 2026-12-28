# Alternating symmetries of binary flagged tensors

Consider a trilinear form over $\mathbb F_2$ with three ordered modes. Each mode is a direct sum of unordered blocks of equal dimension with complete flags. A comparison permutes the blocks in each mode and uses a flag isomorphism on each block. In adapted bases the latter maps are upper unitriangular. Their groups are $2$-groups, with no bound imposed on their nilpotency class.

We prove three facts.

* If an alternating group acts on $m\ge5$ packets of blocks in its natural action, subject to the lifting hypothesis below, a choice of frames makes its action pure. The full symmetric group on those packets then preserves the tensor. The same assertion holds for tensor prefixes. The threshold five is sharp.
* When several sets of blocks carry diagonal copies of the natural action, their unknown correspondences can be recovered to the extent needed for comparison. We give tests using small families of simultaneous changes of basis. In particular, the promise of a natural alternating action separately on each of several named sets can already suffice for a polynomial-time comparison, even if the actions are coupled.
* Genuine symmetric permutations that have been detected can be removed before testing a restriction on the remaining permutation group. This gives a graph isomorphism (GI) reduction that can accommodate arbitrary permutation $2$-groups inside packets.

## 1. Pure permutations on a prefix

A piece is the coefficient array on one triple of blocks. A prefix keeps a downward closed set of entries in each piece, using the product order of its three flag indices. This includes the total-degree prefixes in *Simultaneous elimination for unordered binary flags*. Record the shape of each retained set. A block permutation must preserve these shapes. Upper triangular substitutions act on the retained entries because each transformed entry uses only componentwise earlier or equal entries. The empty and full prefixes are allowed.

Group some of the blocks into disjoint packets indexed by $\Omega$. Each packet consists of copies of the same list of flagged spaces, with modes respected. A packet can in particular have one block from each of many sets on which the same index permutation is required. Fix reference identifications. Allow an internal $2$-group $B$ of maps of one packet to itself, including its allowed changes of basis and any allowed internal permutations. Thus the ambient maps on these packets belong to $B\wr\operatorname{Sym}(\Omega)$. On the rest of the blocks use a $2$-group of maps, for instance all flag maps fixing each block name.

**Lemma 1 (simultaneous frames).** Let $G$ be a subgroup of these ambient maps preserving a prefix. Suppose its permutation image on the packets contains $\operatorname{Alt}(\Omega)$, where $m=|\Omega|\ge5$. One can choose packet identifications, differing from the reference ones by elements of $B$, in which $G$ contains the pure alternating permutations, acting identically on the rest. In these same identifications every pure symmetric permutation of the packets preserves the prefix.

The first conclusion is about the subgroup $G$ itself. The second is about the full group preserving the prefix. If an additional restriction on permutations excludes odd permutations, the second conclusion need not hold inside that restriction.

**Proof.** Take a lift $g$ of a three-cycle. Its cube belongs to the kernel on packets, a $2$-group. Choose a power $2^a$ divisible by the order of this kernel and congruent to one modulo three. Then $g^{2^a}$ has order three and the desired projection. It acts identically on each fixed packet and on the remaining blocks, since its restrictions there have order dividing three in $2$-groups. Around the moving triple its three maps compose to the identity.

First take an odd subset $W$ of size $m$ or $m-1$. Choose a centre in $W$, pair up all other points of $W$, and lift a three-cycle through the centre and each pair by this rule. Choose the centre frame arbitrarily. Transport it around each of these triples to set the two new frames. There is no conflict since the triples meet only at the centre and their cyclic products are identity. The lifted cycles now act purely.

We recall why triples with connected support generate the alternating group of their union. Starting with one triple, suppose we already have the alternating group on $R$ with $|R|\ge3$. A new triple meeting $R$ in two points adds the third point, by transitivity on unordered pairs of $R$ and taking inverses. If it meets $R$ only in $u$, write the cycle as $(u\,x\,y)$. Conjugation gives $(v\,x\,y)$ for a different $v\in R$. Multiplying the first by the inverse of the second gives $(u\,x\,v)$. Now add $x$ and then $y$. This proves the assertion since all three-cycles generate the alternating group.

If a point $p$ remains, take a supported order-three lift taking $i\in W$ to $p$ and using one other point of $W$. Choose two distinct $j,k\in W$ outside its support. Conjugate the pure cycle $(i\,j\,k)$ by this lift. Choosing the frame at $p$ by transport from $i$ makes the resulting $(p\,j\,k)$ pure. The same generation argument finishes the first assertion, also for even $m$.

Each piece mentions at most three packet indices. For a prescribed permutation there is an even permutation agreeing on those indices, since there are two unused indices on which to adjust parity. The maps on the mentioned spaces are the same in the pure frames. Therefore the shape and every retained entry of that piece are preserved as required. Apply this to every piece. $\square$

**Construction.** Only linearly many three-cycle lifts are needed. The exponent can use any sufficiently large even $a$, for example twice a polynomial upper bound for the binary logarithm of the order of the ambient kernel. Such a bound follows by counting matrix entries and permutation tables. Repeated squaring, composition of the lifted maps and the transport of frames take polynomial time. If generators of $G$ are supplied, ordinary permutation stabilizer chains on the projected generators produce the needed lifts. Keep the full maps with the permutations during the products, retaining one lift for each stored representative. This is the lifting procedure of Section 4 of *Simultaneous elimination for unordered binary flags*. No enumeration of the kernel is needed.

For the full prefix comparison, when all block images are prescribed and the within-block flag maps are unrestricted, existence and a lift can also be obtained directly. Check the shapes and undo the prescribed permutation. Read the retained binary coefficients in an order extending the product order within each piece. In the subgroup preserving a matched initial segment the next bit changes by translation, a homomorphism to $\mathbb F_2$. If the desired translation exists, apply a representative and pass to the kernel. Otherwise reject. This also works for a list of pieces sharing the same matrix variables. To keep generator lists polynomial, at an index-two step use the two coset representatives and the products of a representative and a generator times the inverse representative of the product's coset. These generate the kernel by telescoping. Clear first nonzero strictly upper entries against stored elements in order of increasing distance from the diagonal. Each clearing advances the first entry, since on the matrices zero in the earlier positions the current bit adds. Keep a nonzero remainder only at a new leading entry. This retains the generated group with at most the total number of strict upper positions as generators.

**Sharpness.** Use four lines in each mode, with indices $1,2,3,4$. Put coefficient one at $(i,j,k)$ precisely when the three indices are distinct and appending the remaining index gives an even permutation of the four indices. For any two modes a pair lies in some nonzero triple precisely when its indices differ. Thus an automorphism must use the same index permutation in the three modes. Exactly the even ones work. Taking the three copies of each index as one packet gives the claimed failure at four.

## 2. Hidden diagonal identifications

We give an intrinsic test for the following condition. Use named sets of blocks, each in a single mode, with at least five blocks apiece. The sets are disjoint. Regard every remaining block as a singleton for purposes of the test.

**Diagonal condition.** There is a partition of the named sets into families. In each family the sets have a common size $m$ and admit bijective labels by $[m]$. Every even permutation of these labels applied simultaneously throughout that family, fixing every other block name, lifts to an automorphism. The lift can use arbitrary changes of basis in the fixed blocks. The families and label bijections need not be given.

**Theorem 2.** For a full tensor or a prefix as in Section 1 the diagonal condition can be tested in deterministic polynomial time. On success one obtains a partition with the same property for **all** permutations, and the identifications of the sets within each family up to simultaneous relabelling. The output partition and identifications transport under isomorphisms respecting the collection of named sets, even if those sets may themselves be permuted.

**Proof.** First assume the condition. Use Lemma 1 separately in each family, with packets consisting of the blocks of a common label. The internal maps here are just blockwise changes of basis. The pure alternating lifts constructed in the lemma act identically on the remaining blocks, so these changes of frame work simultaneously for all families. These are existence arguments for analysing the tests. The tests themselves will not need the frames.

Fix one set from each mode, counting a singleton as a possible set. In the resulting array of pieces the value in these frames depends only on equalities of labels **within a family**. Indeed the independent symmetric permutations are transitive on triples with any given pattern. Use $D$ for the value with no such equality, $E_{AB}$ for a value with just the equality between two sets $A,B$, and $F$ for the value with all three labels equal. Only patterns that occur are used. Values include the shape and all retained entries, even for zero pieces. They need not have different orbits under independent changes of bases.

For intuition, on a rectangle with three corners equal to $D$ and one different corner, one cannot make all four equal by consistent changes of basis. Put the exceptional corner at $(1,1)$ and write the acting tuples as $a_{ij}=(p_i,q_j,r)$. The three ordinary tuples would carry $D$ to the same value, so they would lie in a common left coset of its stabilizer. The product

$$
 a_{10}a_{00}^{-1}a_{01}=(p_1,q_1,r)=a_{11}
$$

also lies in that coset. The last tuple cannot carry two different values to one value. This uses the order shown and requires no commutativity. The tests below use a row comparison to handle even five labels.

### Recovering a matching between two sets

Take two nonsingleton sets $A,B$ of the same size $m$ in this array, and write $C$ for the remaining set. Fix different $y,y'\in B$. For each two-element subset $J\subset A$ and each $z\in C$, test whether one flag map from the block at $y$ to the block at $y'$ identifies

$$
 T_{xyz}\quad\text{with}\quad T_{xy'z}
 \qquad\text{for every }x\in A\setminus J,
 \tag{1}
$$

using the identity at $x,z$. This is the simultaneous triangular comparison in Section 1. It is invariant under changes of all bases since the same $x,z$ occur on both sides and the maps at $y,y'$ can be absorbed into the unknown map. Keep $J$ if (1) succeeds for a strict majority of $z$.

We claim that either every $J$ is kept or just one is kept. The latter case occurs precisely when $A,B$ are in the same family and $E_{AB}\ne D$. The unique pair then consists of the two indices of $A$ matched to $y,y'$.

If $A,B$ are unrelated, ignore the at most two labels of $C$ matching $y,y'$ if $C$ is in the family of $B$. The two columns are identical at every row for all other $z$, even if $A$ and $C$ belong to a common family. The same conclusion holds when $A,B$ are related but $E_{AB}=D$, ignoring again the two possible coincidences of $z$ with $y,y'$. This proves the all-pairs case.

Now let $A,B$ be related and $E_{AB}\ne D$. Denote the two matched rows by $p,q$ in that order. Call $z$ ordinary if it has no label matching $y$ or $y'$. Deleting $p,q$ works at every ordinary $z$ by the identity map. For any other deletion at least one row comparing $D$ with $E_{AB}$ in one direction remains. If a row comparing $D$ with $D$ also remains, no invertible map can pass both.

There are at least $m-3$ rows comparing $D$ with $D$ at an ordinary $z$. The only possible exceptions are $p,q$ and the row sharing the label of $z$ when $C$ is in this family. Thus a wrong deletion can succeed at an ordinary $z$ only when $m=5$, $C$ is in the same family and the deletion removes exactly the two remaining ordinary rows. For a fixed wrong deletion this happens for at most one $z$.

At a $z$ matching $y$, there is a surviving row outside $p,q$ since $m\ge5$. It compares $E_{BC}$ with $D$. Row $q$ would compare that same $E_{BC}$ with $E_{AB}$. Hence success requires deletion of $q$. At the $z$ matching $y'$ the reverse comparison requires deletion of $p$. A wrong pair can therefore succeed at most once among these two exceptional choices. In total it succeeds at most twice when $C$ belongs to the family, insufficient for a strict majority. If $C$ does not belong, a wrong pair never succeeds. This proves the claim, including when $C$ is a singleton.

In the one-pair case recover the individual matching by intersecting the pairs for $(y,y')$ and $(y,y'')$ at distinct $y',y''$ different from $y$. Record that matching between $A$ and $B$. Run this test for every eligible pair of sets in the triple.

### Recovering an equality involving all three sets

If two matchings have been found they connect all three sets. Otherwise one possible distinction remains to be tested when all three sets have the same size $m\ge5$. With one matching, rename the modes in this argument so that it is between $A,B$ and use as rows just their matched pairs. With no matching take all of $A\times B$ as rows. Use $C$ as columns.

If the remaining set is unrelated in the one-matching case, this array is constant. In the no-matching case it is constant unless all three sets belong to one family. In the common family the only possible exception in each column is its row with all labels equal. That row has value $F$ while the other rows have common value $E_{AB}$ in the matched case or $D$ in the unmatched case.

For each two columns ask which two-row deletions permit one change of basis between their blocks identifying every remaining row. If the array is constant all deletions work. Otherwise precisely the two exceptional rows must be removed. There are at least five rows, so even after two deletions a row with the common value on both sides remains. Its comparison precludes matching an exceptional value with the common value. Intersections of the resulting pairs recover each exceptional row, giving the two matchings from $C$. Record them.

### Combining the tests

Take connected components of the sets linked by the recorded matchings, over **all** triples of sets. Compose the matching bijections along paths. They are consistent since each recovered matching agrees with the underlying labels. No arbitrary initial label is part of the result.

Every independent permutation of the aligned labels within a component preserves the tensor in the common frames. Indeed consider a triple of sets. With at least two connecting matchings, all its within-family equalities are preserved. With just one and no additional link, its values depend only on the matched pair equality, by the last test. With none its array is constant. If the three sizes differ or a set is a singleton, only pair equalities were possible and the first test already handles them. Thus the computed components have all the promised symmetric lifts. The procedure may separate original families when their alignment had no effect on the tensor.

On arbitrary inputs reject the condition if the tests fail to have the described all-pairs or unique-pair form, or if the recovered bijections are ill-defined or inconsistent. Finally check the proposed independent alternating actions by prescribing the block permutations of a generating collection of three-cycles for each component and solving the triangular comparisons of Section 1 on the given tensor or prefix. This ensures sufficiency even without a promise. Every test is polynomial, and the successful output transports because the tests used all choices and did not retain any choice of a frame or of a first label. $\square$

## 3. A condition on separate permutation images

**Theorem 3.** Suppose each named set has size five or at least seven. Let $G$ consist of the tensor automorphisms preserving each named set and fixing every other block name. The diagonal condition is equivalent to the permutation image of $G$ on **each** named set containing the alternating group there. These separate conditions can therefore be tested jointly by Theorem 2.

If the named sets have to match individually between inputs and every other block name also has a prescribed matching, the comparison on this class is decidable in deterministic polynomial time. The algorithm needs neither the permutation images nor their generators as input.

We include the group argument to specify precisely which actions are covered. Write $A_m=\operatorname{Alt}([m])$ and $S_m=\operatorname{Sym}([m])$.

**Group facts.** For $m\ge5$, $A_m$ is nonabelian simple and perfect. To see simplicity let a nonidentity normal subgroup contain $g\ne1$, with $g(i)=j\ne i$. Some triple containing $i,j$ is moved as a set, since otherwise $g$ would preserve the intersection $\{i,j\}$ and fix every other point. Commuting $g$ with a cycle on such a triple gives a nonidentity element on at most five points. The possibilities are a three-cycle, a double transposition, or a five-cycle. For a five-cycle, commuting with a cycle on three consecutive entries gives a nonidentity element on at most four points. For $(a\,b)(c\,d)$, commuting with $(a\,b\,e)$ at a fifth point gives a three-cycle. All three-cycles are conjugate in $A_m$ by adjusting parity on two unused labels. They generate $A_m$, proving simplicity and hence perfection.

For $m=5$ or $m\ge7$ every automorphism of $A_m$ is induced by relabelling. Here are details. An order-three element with $j$ disjoint cycles has centralizer size

$$
 3^j j!(m-3j)!/2.
$$

Indeed the symmetric centralizer can permute and rotate the cycles and permute the remaining points. It contains an odd element by interchanging two unused points or two cycles. For $j=2$ the size is less than the value for $j=1$ when $m\ge7$. For $j\ge3$ this follows already at $m=3j$ from $(3j-3)!>3^{j-1}j!$, by induction starting at three. The ratio in favour of $j=1$ only increases with $m$. Thus automorphisms preserve the single three-cycles.

Their cyclic subgroups identify with triples. Distinct triples give commuting subgroups exactly when disjoint, by transport of supports. For triples meeting in one point, the product of the two cycles is a five-cycle. For intersection of size two the support of the product has size at most four. Thus intersection sizes of triples are preserved.

For $m\ge7$ the largest families of triples pairwise meeting in two points are the stars of all triples containing one fixed pair. Indeed, starting with $abc,abd$, if another member misses the common pair it must be $acd$ or $bcd$, after which all members lie in those four points. A star has size $m-2>4$. Two distinct stars intersect precisely when their pairs meet. Hence the permutation on triples induces an adjacency-preserving permutation of pairs. For $m=5$ take complements of triples to get the same pair action. The largest families of pairwise intersecting pairs are point stars, since a family without a common point lies in a triangle. Recovering the points proves that the action on triples is a relabelling. After undoing this relabelling an automorphism fixes every cyclic subgroup on a triple. By conjugation each group element and its image must then act identically on the set of triples. That action is faithful, proving the assertion.

**Proof of Theorem 3.** Necessity follows immediately. Conversely take the derived subgroup of the joint permutation image on the named sets. It lies in the product of the corresponding alternating groups and projects onto each one by perfection. Such a subgroup is a product of independent diagonal copies of simple factors, allowing isomorphisms in the diagonal coordinates. For completeness, project away the last factor and use induction. The kernel in the last factor is normal in it by surjectivity. If full, the last factor is independent. If trivial, the subgroup is the graph of a surjection from the preceding product to the last factor. The images of the product factors are normal and commute pairwise. Exactly one is nontrivial, and it maps isomorphically by simplicity. This proves the diagonal description.

Isomorphic factors have equal degrees here by their orders. The group facts identify the diagonal isomorphisms with label bijections. All other block names remain fixed, giving the diagonal condition.

Run Theorem 2 on both inputs. The components and the recovered bijections between sets must correspond under any proposed isomorphism. In each component number the labels arbitrarily in one set and transport that numbering to the rest. Every isomorphism can be adjusted by independent symmetric automorphisms of the target components to respect all these numberings at once. The block matching is then prescribed. The triangular comparison of Section 1 decides whether it lifts. All tests take polynomial time. $\square$

The exclusion of degree six in Theorem 3 concerns the relabelling step. Lemma 1 and Theorem 2 both include degree six. There is also a useful variant of the separate image hypothesis. Suppose the remaining blocks are allowed to permute, but the action on them has no alternating group of the named degrees as a section, meaning a quotient of a subgroup. Then the kernel of that action still projects onto the alternating group of every named set. Indeed restrict to the preimage of one such alternating group. The image of the kernel there is normal and must be full, since a trivial image would give the forbidden section. Thus the diagonal conclusion still holds. Unspecified permutations of the remaining blocks must then be handled in the comparison.

## 4. Removing detected permutation groups before a GI test

Here a packet is simply a part of an invariant partition of a selected block set $D$. Its internal permutations can be coupled across packets. We give a reduction that does not need the diagonal condition and can use the identifications from Theorem 2 when available.

Use the coloured incidence base of *Local refinement and a graph reduction for binary complete flags*. One can also use the original blocks and pieces with their modes and dimensions. Select $D$ by a transported rule on the base. At active blocks outside $D$ assume the hypotheses of *Unbounded triangular groups with restricted block permutations*, Theorem 1. Thus the local group has an available polynomial-size invariant spanning set with the prescribed short dependencies and flag spans, or an available polynomial-index subgroup of fixed nilpotency class. The bounds and selection rules are uniform. This includes line blocks. At blocks in $D$ there is no restriction on triangular class or dimension.

We use the following consequence of that theorem. One can impose extra relations and colours on block names and test comparison by a polynomial-time GI oracle reduction if the resulting base action on $D$ is a $2$-group. Indeed the same proof keeps the enriched base in each matching problem and uses the image of its automorphism group for the permutation restriction. One imposes the new requirements after the local preparation, retaining the same groups and data outside $D$. In particular one can prescribe a packet matching provided the resulting kernel on $D$ is a $2$-group.

**Theorem 4.** Start with a packet partition of $D$ recorded in the base. It must be preserved by all comparisons under consideration, with the packets allowed to permute. Assume that the image on $D$ of the base automorphisms fixing every packet setwise is a $2$-group. Perform the following operation any number of times, stopping when it would make no merger.

1. Find all single transpositions and single three-cycles of the present packets that extend to true tensor automorphisms respecting the current base. Other packet names must be fixed. Internal maps and actions outside $D$ are free subject to the comparison requirements.
2. Merge the packets in each connected component of the supports of these permutations. Within each new packet of $q\ge2$ old packets, number $q-2$ of the old packets distinctly in arbitrary order and give the remaining two a common last colour. These numbers and colours are local to the new packet. Keep the old incidences and the new grouping.

If the final base image on the remaining packets is a $2$-group, the original comparison reduces to GI in deterministic polynomial time with an oracle. All the indicated group tests and the operations themselves can be carried out with that oracle. The same assertion holds throughout with $2$-groups replaced by groups whose nonabelian composition factors have bounded order, using *Permutation restrictions on graphs and binary flag tensors*, Theorem 2.

**Proof.** Attach vertices for the packets and their incidences. A prescribed packet image is imposed by matching colours on source and target packets. For each trial in step 1 use two copies of the same input with that prescription. The new base automorphisms fix the packets individually, so the preceding comparison result applies. This determines exactly the requested permutations without requiring any particular witnesses outside the packets. There are at most cubically many trials per round.

The resulting components transport under all currently permitted isomorphisms by conjugation. On each component of size $q\ge3$ the successful permutations generate at least $A_q$ acting there alone on the packet names. For triples alone this was shown in Lemma 1. To see the mixed case, the subgroup generated by the successful permutations is transitive on a component by connectedness. The connected components of the transpositions in this subgroup are permuted by it and have equal sizes. If one transposition occurs, all these sizes are at least two. A single three-cycle cannot move such a component to a distinct one, since moving three components would move at least six points. A transposition generator acts within a component by definition. Thus there is just one transposition component by transitivity. Its edge transpositions generate $S_q$, for instance by conjugating along paths. A component of size two already has its transposition.

These subgroups are independent on the packet names because each is generated by permutations supported there. This statement concerns their image. It requires no independent choices of the accompanying maps on other blocks. Given a current isomorphism, adjust it by target automorphisms to match each local numbering. Any prescribed matching of $q-2$ distinct points extends to an even permutation after using the two remaining points to correct parity. Consequently each round preserves existence of a comparison. The reverse implication holds by forgetting the new data.

In the new base, automorphisms fixing every new packet act on the old packets through a subgroup of a product of groups of order two. The kernel on the old packet names has image on $D$ contained in the previous kernel image. This proves the required kernel hypothesis at the next round. There are at most $|D|$ rounds making a merger. At the end the full image on $D$ is an extension of the kernel image by the final packet action. Hence the same comparison reduction applies. The bounded-factor variant uses closure under subgroups, products and extensions. Base images are obtained by GI individualization and restriction of generators as in the cited results. This proves the theorem. $\square$

For the application of Theorem 2, one can take the packets in a recovered component to be its aligned labels, each packet containing one block of every participating set. If those sets are individually named, the internal permutation action is trivial. The independent symmetric automorphisms permit numbering every label, leaving only the other block permutations to be handled. More generally, the same numbering argument works whenever the remaining image on $D$ is small in the sense of Theorem 4.

An action that still permutes many packets without individual short cycles can escape this test. For instance the symmetric group on $n$ letters acting on unordered pairs moves at least $2(n-2)$ pairs under any transposition of letters, and for large $n$ no nonidentity element acts as a single transposition or three-cycle of pairs. Indeed, if a letter moves from $i$ to $j$, each pair containing $i$ but not $j$ must move. This example illustrates why the final group condition is separate. The results here do not give an unrestricted GI reduction for all binary flagged tensors.
