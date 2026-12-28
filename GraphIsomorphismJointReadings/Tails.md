# Scheduling relative map corrections in graph comparisons

We give two bounds for the graph comparisons of [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), Chapters 58–61. Both keep the original physical variables, child addresses and **all** joint tests, with their original augmentations. They change how much of a map has to be prescribed before using the correction theorem.

The first bound charges the largest sum of actual correction costs on a chain of prerequisites. Thus an arbitrarily large collection of expensive steps at incomparable keys costs only one expensive step. The second bound uses simultaneous coset readings between corrections. It can use the short depth of a joint action even on a long chain of prerequisites. Both are transfer statements conditional on the chart, correction and locality results of that manuscript. Numbered references with decimal points refer to it.

## 1. A depth at each key

Use Definitions 58.1–58.3, 58.9, 58.11 and 58.14. Let $T$ be the group of passing tuples and $J$ the operating group. The source consists of initial outputs, physical blocks and whole maps at key occurrences. A test has at most $\ell$ principal entries and requires one tuple on the entire augmentation, which includes every prerequisite and the entering keys of its path. We retain the full witness requirement even at a partial prescription.

Fix a physical block $\beta$. Order its occurrences by $p\prec y$ if $p$ is a prerequisite of $y$. This is a strict partial order since grades increase. Write $\mathcal P(y)$ for **all** prerequisites, including those in earlier blocks. For $y=(\beta,v,D)$ put

$$
 K_y=\{t\in T\mid t_v\in D\},\qquad
 T_y=\bigcap_{p\in\mathcal P(y)} K_p,\qquad
 R_y=\operatorname{im}\big((T_y)_y\longrightarrow W_y\big).
 \tag{1}
$$

An empty intersection means $T$. The entering prerequisites fix the path through $\beta$, since $T$ fixes the additional labels. Thus $T_y$ is the subgroup of (58.7). The subscript on $(T_y)_y$ means the stabilizer of the name $y$. The map to the relative loop group $W_y$ is the whole map class. It is a homomorphism by composition at the same name, with image in $W_y$ by Lemma 39.26. In particular we use the actual simultaneous prerequisites when forming $R_y$.

Let $c$ be the common cutoff of Lemma 59.8 and use the derived series $U^{[0]}=U$, $U^{[i+1]}=[U^{[i]},U^{[i]}]$. Define

$$
 d_y=\min\{d\ge0\mid R_y^{[d]}\le W_y^{[c]}\}.
 \tag{2}
$$

This is the derived length of the image of $R_y$ in $W_y/W_y^{[c]}$, and $0\le d_y\le c$. In fact $W_y^{[c]}\le R_y$. Apply Lemma 59.8 in the uncut system and take a representative for the singleton test of the corrected occurrence. It realizes the chosen loop with every prerequisite map equal to the identity. These data transport under $T\rtimes J$. The definition uses the image **after** imposing the prerequisite identities. Intersecting those identities with a previously truncated group would require a separate argument.

**Theorem 1.** Use the hypotheses of Theorem 60.6, including recognition. Write $w,z$ as in Definition 54.1. For the locality recurrence one may use a multiplier $Q_\beta$ with

$$
 \log_2 Q_\beta =
 O_A\left(
  w^3 z\left(w+\max_{\mathcal C}\sum_{y\in\mathcal C}(w+d_y)\right)
 \right),
 \tag{3}
$$

where $\mathcal C$ ranges over prerequisite chains at $\beta$, with empty chain allowed. The initial output at the root is included. The additive allowance for one child of depth $a$ remains $O_A(w)+\Lambda_a$. Take maxima over the possible children in the end recurrence. The conclusion is the initial annihilator row bound of Theorem 60.6 with the resulting radius and its ambient room requirements.

For example, suppose each chain has at most $b$ occurrences with $d_y>s$. A sufficient bound for the expression in parentheses in (3) is

$$
 w+(1+w_0+j)(w+s)+bc.
 \tag{4}
$$

Here $w_0$ is the increment bound and $j$ the component height. This follows from the grade range of Lemma 58.10. The estimate allows arbitrary $W_y$ and arbitrary numbers of occurrences. In particular the exceptional keys can all have unbounded relative derived length, and $b=1$ suffices if they form an antichain.

## 2. Which other readings can a correction protect?

**Lemma 2.** In Lemma 59.8 one may protect every key on the strict ancestor blocks and any family of other keys $p$ at $\beta$ such that $y\not\prec p$. For every $w'\in W_y^{[c]}$ the correcting witness at $y$ has zero initial output and identity whole maps on that protected set.

**Proof.** Apply the proof of Lemma 59.7 to a protected occurrence with node $E$ in a component $u$ at or below $v$. The pointer $F_{vu}(E)$ occurs at $v$ in its birth block. The ratio groups on the path normalize $D$ and its ancestors by Lemmas 58.10 and 39.24. As there,

$$
 D\vee E=D\vee F_{vu}(E).
$$

The join occurs at $v$ by interval closure and Lemma 58.8. In a strict ancestor block this occurrence is a prerequisite of $y$, even in case of equality to $D$. In the same block the join is strictly larger than $D$. Otherwise $F_{vu}(E)\le D$, so following the pointers and then enlarging to $D$ would make $y$ a prerequisite of the protected occurrence. The zero-step exception would be $y$ itself, which is excluded.

Consequently $J_y$, the intersection of the nodes of the prerequisites in component $v$, lies in every such join. Every node containing $D$ in the upward closure of the protected nodes in those components contains one of the joins. This is precisely the protection hypothesis of Theorem 41.12. Use that theorem with the two chains and the test geometry of Lemmas 59.5–59.8. These depend on the original chart and path bounds, independently of the protected family. It gives the claimed witness on the full system by the same test representatives as in Lemma 59.8. In particular later maps may change and every test in a later subtree still holds. $\square$

## 3. Proof of Theorem 1

Choose a common positive integer $m=O_A(w)$ bounding the moving counts in Lemma 59.20. Group consecutive additive steps into intervals of $m$ steps. Start each occurrence at the first interval strictly after the completion of its within-block prerequisites. With no such prerequisites start at interval one. For an occurrence that starts, use the following intervals.

* Use one interval for movement on its entire orbit $T_y y$. The first step prescribes the movement and the remaining steps have zero coefficients at the same positions.
* Use $\max(1,\lceil d_y/m\rceil)$ intervals at the individual members. Prescribe the map successively modulo $R_y^{[1]},\ldots,R_y^{[d_y]}$ by the right action at the source. A zero-length list leaves the whole $R_y$ ambiguity. Pad at the end with zero coefficients.
* At the end of the last interval, choose the whole remaining map by a free step. Do this together for all occurrences finishing then.

The first and second types of intervals can run concurrently on different keys. Within one interval use the union of their positions at every step, including the zero coefficients. The schedule transports because the orders and costs do. Each movement orbit has common prerequisites by Lemma 58.12 and common $d_y$ by transport. Its members therefore start and finish together. No two distinct comparable keys are active together. The finish time of a key equals its duration plus the maximum finish time of its prerequisites in this block, with empty maximum zero. By induction the number of intervals is bounded by

$$
 \max_{\mathcal C}\sum_{y\in\mathcal C}(2+d_y/m).
$$

Keep the schedule under all restrictions, even when a whole interval becomes empty.

**Readings and groups.** For two witnesses retaining the same member and with the same earlier prescriptions, compare representatives on its singleton augmentation. After movement their difference is in $(T_y)_y$, since all prerequisite maps have been prescribed in full and the destination name is fixed. Thus the right variation lies in $R_y$, also across two different sources. The successive differences are in $R_y^{[i]}/R_y^{[i+1]}$. They are additive, and the coefficient action of the perfect point lift is trivial by Lemma 59.20 on $W_y$. At movements use the original coefficients.

Use the original cuts of Definition 58.21, retaining all old tests. The only change in the signature proof of Lemmas 58.24–58.25 is the list of reached positions. A reached movement has all surviving members and a common prerequisite list until its first prescription. Only the orbit name is filtered here. Each reached individual position has its movement prescribed. Thus the image of every filter name is determined by the prefix. The singleton or empty augmentation transports the full signature, and the comparison of finite cardinalities in Lemma 58.25 applies. In particular two witnesses with common prefix have equal image and one may take the right difference as in Lemma 59.2. At a prescribed individual position that difference lies in the last prescribed subgroup of $R_y$. The current displacement is a homomorphism on homogeneous witnesses, by Lemma 59.3 for movements and by composition at a fixed name for individual readings. Hence the coset, restriction and transport conclusions of Lemmas 59.3–59.4 hold simultaneously.

**Free steps.** For each finishing member select its map from a witnessing star containing it. Compare with the current map in each other star containing it. Their relative loop lies in $R_y^{[d_y]}\le W_y^{[c]}$. Use Lemma 2, protecting all previously completed keys, all other active keys and the earlier path. None of these keys has $y$ as a prerequisite. The correcting witness fixes the name at $y$ and acts trivially on its prescribed movement by the argument of Lemma 59.8. It also preserves the prescribed partial readings at $y$ since the chosen difference itself lies in $R_y^{[d_y]}$.

Restrict this homogeneous witness and compose on the right as in Lemma 59.9. At every site affected by an old filter its name is fixed, so the retained source is preserved by the signature argument. The choice at $y$ is now the one selected. Repeat for the other finishing members. No fixed choice is imposed at a later key that might change. In particular if the whole map at a designated entering key changes, the later address images can change with it. The chosen whole maps are common to all the stars, so the free transition of Lemma 60.4 costs no multiplier.

**Locality.** The point estimates of Lemmas 59.19–59.20 use the individual positions and their prerequisite lists. Every current position still forces its required old filters, including those on movement orbits. The current stars therefore satisfy Lemmas 59.21–59.23. Within an interval the positions stay the same even at zero coefficients. An exact advance on the same inherited source preserves their maximum moving count. A smaller-count call at one step retains that entire star, with its original witness tests, and strictly drops every positive count by Lemma 37.18. These are the two assertions of Lemma 59.26 needed for Lemma 60.5. The proof there gives a factor at most $F^{2m}$ per interval, with $\log_2 F=O_A(w^3z)$. This uses the same complete-locality and homogeneous-row argument, including arbitrary copies and transported residue subgroups. Use one separate initial sequence at cost $F^{1+m}$ at the root.

At the end every retained map on the completed path is exact. Lemmas 59.24–59.25 and 60.3 apply without changing the child labels, entering tests or branches. The interval count now gives (3). The uncut witnesses and their output are unchanged, so recognition and Corollary 53.10 give the stated row conclusion. $\square$

## 4. Simultaneous readings before a free choice

We next allow a group of comparable keys to advance together. Within each block choose an ordered partition into batches, transported by the full $T\rtimes J$ action on the uncut system. A prerequisite in this block must be in the same or an earlier batch. Complete each batch in full before going to the next. In a batch $\mathcal B$ choose a transported subset $\mathcal F$ of its maximal members for correction. Thus no member of $\mathcal F$ is a prerequisite of another member of this batch. Put $\mathcal E=\mathcal B\setminus\mathcal F$.

For a member $y$ let

$$
 H_y=\bigcap_{p\in\mathcal P(y)\setminus\mathcal B} K_p,\qquad
 Q_y=
 \begin{cases}
 T_y\cap K_y & y\in\mathcal E,\\
 \{t\in (T_y)_y\mid \text{its loop belongs to }W_y^{[c]}\}
      & y\in\mathcal F .
 \end{cases}
 \tag{5}
$$

Here $H_y$ fixes the earlier prerequisite readings, including those of every entering address. $Q_y$ fixes all prerequisite readings, including the ones in the batch. Its elements fix the name of $y$. These are subgroups in the original system. In particular no group is enlarged on deleting a key.

For $Q\le H$ write $\lambda(H,Q)$ for the least length of a chain down to $Q$ with each next term normal in the preceding one and each quotient abelian. The canonical fastest chain is

$$
 A_0=H,\qquad A_{i+1}=Q[A_i,A_i].
 \tag{6}
$$

Indeed this term is normal in $A_i$ as an inverse image in the abelianization, and is contained in any eligible next term. Monotonicity in both arguments gives the assertion by induction. The chain reaches $Q$ since in a finite $p$-group each proper subgroup lies in a maximal subgroup of index $p$.

Define

$$
 L_0=\max_{y\in\mathcal E}\lambda(H_y,H_y\cap K_y),
 \qquad L=\max_{y\in\mathcal B}\lambda(H_y,Q_y).
$$

Use zero for empty maxima. Write $A_i(y)$ for (6) at $(H_y,Q_y)$, padded with repetitions.

**Theorem 3.** Under the hypotheses of Theorem 1 one may process this batch, still using the full original tests, at a logarithmic multiplier cost

$$
 O_A\left(w^3 z\left(w(1+L_0)+\max_{y\in\mathcal F} d_y\right)\right).
 \tag{7}
$$

There are at most $L_0+1+\max_{y\in\mathcal F}d_y$ successive abelian sections before the free step. The bound does not charge a separate derived length for each prerequisite in $\mathcal E$. One may sum (7) over the batches, with the separate initial sequence and the end costs as in Theorem 1. A region of consecutive batches may also use the schedule of Theorem 1 internally, with that region's predecessors already prescribed.

**Proof of the length bound.** For $p\prec y$ in the batch one has $H_y\le H_p$ and $Q_y\le Q_p$ by transitivity of prerequisites. Therefore

$$
 A_i(y)\le A_i(p)\qquad (i\ge0).
 \tag{8}
$$

When $y\in\mathcal E$, compare (6) with the chain toward $H_y\cap K_y$. By step $L_0$ it has entered $K_y$. All its same-batch prerequisites are in $\mathcal E$, so (8) puts it in their kernels as well. This gives $A_{L_0}(y)=Q_y$.

For $y\in\mathcal F$, (8) gives $A_{L_0}(y)\le T_y$. The movement image of $T_y$ is abelian by Lemma 58.12. Thus $A_{L_0+1}(y)\le (T_y)_y$. The image in $R_y/(R_y\cap W_y^{[c]})$ now decreases at least by its derived series, so after at most $d_y$ further steps the term equals $Q_y$. This proves the length assertion.

## 5. Positions that remember the prerequisites

The following argument proves the locality assertions for Theorem 3. At step $i$ of (6), use as positions the cells

$$
 O_i(y)=A_i(y)y,\qquad
 V_i(y)=A_i(y)/A_{i+1}(y).
 \tag{9}
$$

Read $tA_{i+1}(y)$ within $tA_i(y)$, using a representative of the singleton augmentation at $y$. All such representatives agree modulo $T_y\cap K_y$, so the reading is well defined. At $i=0$ the outer coset $tH_y$ is given by the earlier prerequisite maps. This description includes the target of the cell as a physical set of occurrences.

**Cells.** If $y'=ay$ for $a\in A_i(y)$, transport by $a$ preserves $A_i(y)$ and $A_{i+1}(y)$ since the latter is normal in the former. Hence both groups are constant on the cell, and the cells form nested partitions. The pair test on $y,y'$ has a single representative. It follows that both displayed cosets in the reading are constant across the cell. The same conclusion holds for any surviving members of an old cell after subsequent cuts. The abelian coefficient in (9) can be refined by a filtration, continuing to use this one cell until the entire quotient is prescribed.

**Survival.** A cell has common prerequisite **positions**. For $a$ as above each earlier prerequisite $p$ is fixed individually by $a$ since $a\in H_y$. Each prerequisite in this batch is transported to a member of $O_i(p)$ by (8). The same holds at all previous levels. The inverse transport gives equality of the lists of positions. All earlier filter names at the members themselves coincide at the previous levels. Consequently a current cell is either wholly present or wholly absent before it is refined into smaller cells. This follows by applying the cuts in order and deciding prerequisites in the original grade order. The conclusion persists on a smaller-count call. In particular a missing earlier prerequisite deletes every key requiring it, even if its partial coset had already been prescribed.

Test old cell marks again on the surviving members, without restoring any deleted member. Use Definition 58.21 for the rest of the cut, including the branches. At a free step use the individual members. Once all sections have been read, $Q_y$ fixes $y$ and the individual destination is known. The free step may therefore test an individual mark even if the last abelian step used a larger cell.

**Composition.** In the signature of Definition 58.23 use the reached cell names at their respective levels. The name $O_i(y)$ has image $tO_i(y)$ determined by $tA_i(y)$. At the first level the earlier prerequisite list is common on the cell. At later levels the preceding whole quotient prescribes this coset at each surviving member. A partial refinement does not introduce any new name. Every filter decision in a singleton or empty augmentation therefore depends only on the signature, and its target signature is determined by the earlier prescription. True tuples transport the full uncut signature classes bijectively. Injectivity in Lemma 58.16 and the equal-cardinality argument of Lemma 58.25 give the same image for any two witnesses with that prefix.

Take their right difference on this common image as in Lemma 59.2. At $y$ the matched source member $y'$ for the inverse lies in $O_i(y)$ because both witnesses map the entire current cell to the same target cell. A representative at $y'$ and one at $y$ give a difference in $A_i(y)$ by their common outer coset. If the current reading has been prescribed modulo a subgroup of $V_i(y)$, the difference belongs to that subgroup. Earlier completed quotient readings are preserved by the same argument at their levels. For an old cell with only some members left, the matched member stays in that cell since its prescribed target cell is disjoint from those of other surviving source cells at that level. Indeed take a pair representative, one member in each cell, which sends their two uncut cells to disjoint cells.

Thus homogeneous witnesses compose. Their current readings add on each cell, since a homogeneous map sends a member within the same cell and the reading is constant on it. Precomposition with such witnesses gives exactly the coset of attainable differences for a fixed prefix. One may use common torsor origins across all sources retaining a position, by the common earlier outer coset and any earlier partial reading. These assertions use no lifting of separate choices at different prerequisites.

**Free choice.** At a finishing member $y\in\mathcal F$ the final coset modulo $Q_y$ is prescribed. Two singleton representatives with the same prescription differ on the right by an element of $Q_y$, so their loop difference lies in $W_y^{[c]}$. Use Lemma 2 protecting every other member of this batch, every earlier batch and the earlier path. This is allowed by maximality. No other such member uses $y$ as a prerequisite. The correcting witness gives identity at all of them. Its reading at $y$ is also identity modulo $Q_y$ since the correction fixes all prerequisites. It therefore preserves all the simultaneous cell readings, including earlier partial readings. Now choose the whole maps across covering stars by the free-step argument of Section 3. Members of $\mathcal E$ are already exact.

## 6. Point and coefficient costs for the cells

We give the details needed to keep (7) independent of the number of prerequisites and the size of a cell. All point arguments use the stable room of Definition 59.10, with presentation constants enlarged if necessary.

**Cell marks.** A cell is an equivariant image of an original member. Its point frame and moving count are $O_A(w)$ by Lemma 59.15 and enlargement of the lower endpoint in Lemma 37.10. For the latter, first work on the short support at the member and then transfer to a completion at the cell by Lemma 37.10(3). As in Lemma 59.20, for a large completion first take a minimal one inside it.

At a reached cell take the least mark of Lemma 59.19 in the current operating group. Its pointwise perfect lift preserves each list of required positions of Section 5, including the cells at the preceding levels. Each list at a fixed level has size at most $N_\ast$ by Lemma 58.10 applied to one member and the common-list property. Lemma 36.9 fixes the positions individually. For a position in a prior completed batch, its earlier cell names are determined by its member name and the fixed flags. Thus the lift fixes these too. The projected old marks are invariant signed spaces and lie in the current least mark by Lemma 59.13. The argument applies separately to each old filter, including any repeated test at this same position. It does not require a bound on the union of the lists over time.

Consequently a current cell in the inherited source survives precisely when its own mark passes. The stars transport and restrict as in Lemma 59.22, including when the cell set changes. On a smaller-count call the entire frozen star is retained, with the same earlier deletions and all prescriptions on surviving members. The operating group shrinks, the groups in (5)–(6) stay fixed, and the new marks contain the projected earlier tests by the preceding argument. At an end or child call the point lift of an individual member fixes every cell that contained it, by equivariance. Hence the short test and entry arguments of Lemmas 59.24–59.25 continue to apply.

**The interval at a member.** Fix a current operating group $G$ and one member $y=(\beta,v,D)$ of a cell $O$. On a short completion of the mark of $y$ use the perfect point lift $B$ of the complementary scalar. We claim that the interval from $H_y$ to $T_y\cap K_y$ has only static and signed natural simple factors under $B$, with moving multiplicity $O_A(w)$. We mean the factors of an invariant subnormal series with elementary abelian sections, compared by Lemma 37.9.

First consider $H_y$ down to $H_y\cap K_y$. Its component image at $v$ lies in $N_{P_0}(B^\beta_v)$ by Lemma 58.8, where $P_0$ is the kernel of the original cover. The component image of $B$ lies in $D$ by Lemma 39.19, since it normalizes $D$ and its scalar fixes the ordinary mark. Thus the interval from the normalizer to $P_0\cap B^\beta_v$ is static by commutation modulo that subgroup. From $P_0\cap B^\beta_v$ to $P_0\cap D$ the moving count is at most $w_0$ by the relative chart ranks of Lemmas 38.5 and 58.10. The short scalar can be used by Lemma 37.10(3) and the site room, since the ordinary mark is covered and the two middle spaces have a common supported subgroup of dimension at least four. Restrict these series to the component image and pull them back to $H_y$.

For the extra interval take $a\in H_y\cap K_y$. It fixes $y$, so it permutes the prerequisite list of $y$. The group $B$ fixes the entire list pointwise by Lemma 36.9. For $p=(\alpha,u,E)$ in it, both $p$ and $ap$ are therefore fixed by $B$. Its component image at $u$ lies in $E\cap a_u E a_u^{-1}$ by Lemma 39.19. Indeed the ordinary marks of the two fixed nodes project to invariant subspaces of the short complementary support, hence to zero by the chart cap and Lemma 59.13. Writing $g(a)$ for the action on tuples, we obtain

$$
 (a^{-1}g(a))_u=a_u^{-1}g_u a_u g_u^{-1}\in E
 \qquad(g\in B).
$$

Thus $a^{-1}g(a)\in T_y\cap K_y$. The action on the whole coset set of this extra interval is trivial. In particular the relative series obtained by intersecting a characteristic central elementary series with the upper endpoint and adjoining the lower endpoint has trivial action on every section. This proves the claim without summing moving counts over the prerequisites.

**The coefficient at $O$.** Make the following choices on first reaching a section (9), then retain them throughout that section. Write $G_O$ for the setwise stabilizer and $P_O=\ker(\pi|_{G_O})$ for its scalar kernel. Both terms of the section are invariant under $G_O$ by constancy on the cell. Filter the abelian section first by powers of $p$ and then on each elementary layer by powers of the augmentation ideal of $P_O$. This terminates since a finite $p$-group acts unipotently in characteristic $p$, by successive passage to fixed vectors and quotients. The filtration is $G_O$-invariant, and the kernel acts trivially on every resulting elementary layer.

By (6) and $T_y\cap K_y\le Q_y$, this filtration pulls back to part of a $B$-invariant subnormal series in the interval just estimated. Complete the other sections by invariant elementary refinements. Lemmas 37.9 and 36.21 give thinness on $B$ and at most $O_A(w)$ layers with a moving factor. The perfect lift $B$ lies in the pointwise perfect lift $B^\ast$ for the least mark of $O$, since the projected cell mark lies in the member mark by Lemma 59.13. By Lemmas 36.7–36.8, $B$ normally generates $B^\ast$.

Keep the moving layers separately. Combine every consecutive run of static layers into one abelian section. On its layers $B^\ast$ acts trivially by normal generation. The automorphisms acting trivially on each layer of an elementary filtration form a $p$-group. Indeed, filter these automorphisms by how many levels their difference from the identity lowers the filtration. The successive quotients embed in additive groups of maps between the layers. Thus perfection gives the trivial action on the entire run.

On every later support in this same section the point terminal lies in $B^\ast$ by the old mark containment and perfection. On the retained elementary layers the action factors through the scalar. Its thinness follows by Lemma 36.23 since the later supported scalar and the first short scalar have a common supported subgroup of dimension at least four in the stable room. This proves the coefficient assertions of Definition 45.15, with $O_A(w)$ readings per section. Make the choices on cell orbit representatives and transport them. Pad each section to a common length and keep its cells and marks throughout, including at zero coefficients.

**Cost and conclusion.** For each of the first at most $L_0+1$ sections use a separate sequence in Definition 60.2. Its readings and maximum moving count are both $O_A(w)$. The position and coefficient arguments above verify the inputs of Lemma 60.5. For the remaining sections every cell is a singleton, since $A_{L_0+1}(y)\le (T_y)_y$ at the unfinished members. Their sections are subquotients of $W_y$ and their perfect point actions are trivial by Lemma 59.20. Thus one reading per section suffices. Keep all individual members including zero coefficients and use **one** sequence of length at most $\max_{y\in\mathcal F}d_y$ for this entire remainder. At the same support an exact advance keeps its positions and marks. The smaller-count argument applies exactly as in Section 3.

The free step has no multiplier. Multiplying the sequence bounds gives (7), and the branch and row arguments of Theorem 1 finish Theorem 3. $\square$

## 7. Scope

For example, take any number of consecutive layers with simultaneous exact depth $L_0$ bounded by $s$, followed in the same batch by an antichain needing the full cutoff $c$. Here $L_0$ refers to the joint bound over the entire exact part of that batch. Formula (7) charges $O_A(w(1+s)+c)$ in units of $w^3z$, including simultaneous corrections at all final members. An earlier batch may itself have had arbitrarily deep loops. Its maps are exact when forming $H_y$ in (5).

In the field regime of Definition 54.1 and Lemma 54.6 the parameters satisfy $w=O_A(\sqrt{x/z})$, $j=O_A(\sqrt x)$ and $z=O_A(x)$. Definition 58.7 and Lemma 59.8 give $R=O_A(x/\sqrt z)$, $t=O_A(w)$ and $c=O_A(x^{3/2})$. Suppose each chain has only $O_A(1)$ members with $d_y>C_Ax$ for a fixed presentation constant $C_A$. Then (4) is $O_A(x^{3/2})$, and the logarithmic block multiplier is $O_A(x^3/\sqrt z)$. The same estimate follows from (7) for a bounded number of batches with $L_0=O_A(x)$ each. Over a physical path of length $O_A(\sqrt x)$ these logarithmic multipliers contribute $O_A(x^{7/2})$. This counts the multipliers alone. External floors and allowances for later labels still enter separately.

These estimates apply directly to the augmented physical comparisons used for Chapter 61 under the cited hypotheses. They retain exact maps after every batch and at every child entry. They give no separate proof that expensive relative loops are sparse on all prerequisite chains of graph instances. In particular (3) still allows a full cutoff at every grade, and no polynomial time bound for graph isomorphism follows.
