# Simultaneous whole maps in graph comparisons

The repetition in [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), Lemma 60.8, comes from applying locality through many successive quotients at every grade. We give a sufficient condition for processing **all grades of a physical block together**. It concerns kernels in the group of passing tuples. The destination of a key can still move.

This is a transfer theorem relative to that manuscript. We use its chart, point and one-exposure results as hypotheses. We change the order of exposures and the argument for taking differences of witnesses. We retain all tests on future blocks.

## 1. Hypotheses and bound

Use Definitions 58.1–58.3 and 58.14. The group $T$ of passing tuples is a finite $p$-group. Its elements have coordinates $t_v\in C$ at components $v$. They act on the physical tree and fix the components. Operating transports act on $T$ by automorphisms. For an occurrence $y=(\beta,v,D)$ with birth block $\beta$ and chart node $D$ put

$$
 K_y=\{t\in T\mid t_v\in D\},\qquad
 T_\beta=\{t\in T\mid t\beta=\beta\}.
$$

The whole map at $y$ is exactly the source coset $tK_y$. Equality of these cosets means equality of $t_v(C\cap D)$, including the destination node. All groups here use the original comparison before any stars are taken.

**Normality condition.** At every occurrence $K_y$ is normal in $T$. Equivalently $D\cap\operatorname{pr}_v T$ is normal in $\operatorname{pr}_v T$. It suffices that $C\cap D$ be normal in $C$. Every abelian $C$ qualifies, with arbitrary exponent. No centrality in the cover is needed.

Let $s$ bound the derived lengths of

$$
 L_y=T_\beta/(T_\beta\cap K_y)
       \ \le\ Q_y=T/K_y.
$$

One may take the derived length of $C$. Use $w,z,x$ as in Definitions 54.1 and 62.1, so $z=\log_2(2q)$ and $w=O_A(\sqrt{x/z})$.

**Theorem 1.** Under the normality condition, the initial row conclusion of Theorem 60.6, with its recognition and ambient hypotheses, holds with a block multiplier $Q$ satisfying

$$
 \log_2 Q=O_A\big((1+s+w)w^3 z\big). \tag{1}
$$

There is one map sequence per block with at most $s+O_A(w)$ additive stages. This includes all components at that block. If $s=O_A(w)$ the logarithmic multiplier is $O_A(x^2/z)$. The estimate is uniform on inherited restrictions in the order described below.

The conclusion concerns generators of the annihilator of the true initial output with transported constraints at individual slots and fixed copies. One perfect subgroup per generator fixes its occupied slots and values, projecting onto the special linear group off a paired frame of rank at most twice the root radius. As in Theorem 60.6 this requires at least twice that radius in ambient dimension.

## 2. Why the tests become subgroup conditions

Keep one variable per occurrence, including its birth tag. On any retained source $S$ give that variable the group $Q_y$. Give each retained initial output its original additive group. On an augmented list take the image of

$$
 t\longmapsto
 \big((d(t_0)_i)_{i\text{ listed}},(tK_y)_{y\text{ listed}}\big).
$$

This is a homomorphism into the direct product. Pull back each such image to the product on $S$. Their intersection $P_S$ is a subgroup.

**Claim.** Its elements give exactly the readings of witnesses on $S$.

In one direction use the common representative in every test. Conversely the image of each entering address is determined by the variable at its designated key. Starting at the root this determines the target path, since all other labels are fixed by $T$. The empty principal list at the endpoint checks all entering keys. Every other augmented test there contains those same keys. Its representative therefore gives the required path. At each principal or prerequisite occurrence the source coset determines the component map and the destination node. The target block is already determined by the path. These are all the requirements in Definition 58.14. The injectivity conclusions of Lemma 58.16 follow as there by pair tests.

This argument uses the direct product on **source** coordinates. It makes no assertion that multiplying two readings there composes their destination permutations. It works because each test is specified on its source list. All destinations and unprocessed branches are still checked.

The groups restrict on deleting operands by the prerequisite and address rules. They transport under true operating elements since $K_y$ is carried to $K_{ay}$ by the action on $T$. Conjugation at a component uses the element $a_v$ of Definition 39.21.

## 3. The conditional map group

At entry to block $\beta$ all maps on earlier blocks of the selected path are prescribed. Compare representatives of two witnesses with the same earlier prescriptions on the singleton test at $y$ with endpoint $\beta$. Its augmentation includes the whole entering path. Both representatives take $\beta$ to the same block, so their right difference belongs to $T_\beta$. The argument works on two different retained sources containing $y$ with the same entering prescriptions. Hence at $y$ the two readings differ on the right by $L_y$. For a homogeneous prefix each reading itself belongs to $L_y$.

We bound how much of $L_y$ can move under the scalar. Using the unconditional rank of the path here would lose a height factor. Fix the supported operating group $G$ just before the map sequence, with the previous omissions as in Definition 59.17. At a member $y$ take a short completion $X$ of its least mark from Lemma 59.19 and put

$$
 B=(G_y\cap\pi^{-1} S_X)^\infty.
$$

Here $S_X$ is the special linear group on the remaining paired complement. The superscript denotes the terminal derived subgroup. Use the stable site room of Definition 59.10, enlarged by an absolute presentation factor. Then $B$ is perfect and covers $S_X$.

**Lemma 2.** Under $B$, the composition factors in a $B$-invariant subnormal series of $L_y$ with elementary abelian factors, further refined as modules, are trivial or signed natural modules through the scalar. Their total moving multiplicity is $O_A(w)$.

**Proof.** Work first with the enlarged cover

$$
 \widehat G=T_\beta\rtimes G,\qquad
 \widehat P=T_\beta\rtimes\ker(\pi|_G).
$$

The action is the restriction of the actual action of $T\rtimes J$. We use this cover only for an orbit estimate. No retained source has to be invariant under $T_\beta$.

Here is why Lemmas 59.12–59.15 give the same short estimate. This group fixes $\beta$ and component $v_\beta$. Its component homomorphism at $v_\beta$ lands in the high stabilizer of the bare address over the chosen supported scalar by Definition 58.2. Thus the orbit estimate of Lemma 59.11 and the supported-subgroup passage of Lemma 54.12 apply to this image. The homomorphism kernel fixes the fresh point. Pulling back the grade series gives a frame and moving count $O_A(w)$ there as in Lemma 59.12. This reasoning uses the cover and the component homomorphism only. The supporting subgroup in Lemma 37.17 may be arbitrary over its scalar.

Choose a fresh point producing $y$. Its set of occurrences from the within-block closure operations is equivariant for the full action and has size at most $N_*$ by Lemma 58.10. The ordered-set argument of Lemma 59.15 applies to $\widehat G$ by Lemma 37.12. Adjoining an ordering costs no moving copies, and $y$ is an image on that orbit. Consequently the interval from $\widehat P$ to $\widehat P_y$ has thin grades of moving count $O_A(w)$ on a short support. We can use the support off $X$ instead by Lemma 37.10(3). Its stabilizer covers the scalar there via $B$, and the two short omissions leave a common supported group of dimension at least four.

Intersect with $T_\beta$ by Lemma 37.10(1). The lower endpoint is

$$
 U_y=\{t\in T_\beta\mid t_v\in N_{G_0}(D)\}.
$$

Within a fixed block the component is fixed and the name changes by conjugation. The interval from $U_y$ down to $T_\beta\cap K_y$ is static. The component image of $B$ at $v$ is perfect, normalizes $D$ and has scalar inside the pointwise scalar of $D$ by the ordinary mark containment of Lemma 59.19. It lies in $D$ by Lemma 39.19, or directly by passing to the normalizer modulo $D$ over that scalar, a $p$-group. If $u\in U_y$, the commutator of its component with any such lift is in $D$. Hence $B$ fixes $U_y/(T_\beta\cap K_y)$ element by element.

Concatenate the relative series with a central elementary refinement of this last interval. Compare with the indicated series on $L_y$ by Lemma 37.9, pulling both back to $T_\beta$. This proves the claim. $\square$

## 4. An equivariant sequence

At the first visit put $\mu=\mu_y$ and take

$$
 B^*=(G_y\cap\pi^{-1}T(\mu))^\infty,
$$

using the full pointwise group of the two signed spaces in the current support. It contains $B$ and is normally generated by $B$ by Lemmas 36.7–36.8. It is normal in $G_y$, since $G_y$ preserves $\mu$. The point terminal on any later support fixing the projected old mark lies in $B^*$ by perfection. Its scalar on the original space fixes $\mu$ pointwise, including the parts outside the later support.

Refine the derived series of $L_y$. In each abelian section take an elementary filtration on which the scalar kernel of $B^*$ acts trivially on every factor. Such a filtration can be chosen invariant under $G_y$. Take powers of $p$ first. In each elementary layer take successive powers of the augmentation ideal of the kernel acting on the layer. This terminates since a finite $p$-group acts unipotently in characteristic $p$, as follows by successively taking invariant vectors and passing to quotients. Normality of the kernel in $G_y$ gives invariance of all these subspaces.

On the first short complementary scalar each elementary factor is thin by Lemma 2 and Lemma 36.21. At most $O_A(w)$ factors have a moving constituent. Keep every such factor separately. Within each abelian section combine every uninterrupted run of static factors into a single abelian factor. On each constituent layer of the run $B$ is trivial, so $B^*$ is trivial by normal generation. Automorphisms acting trivially on every layer of this elementary filtration form a $p$-group. Indeed filter them by how many steps their difference from identity lowers the filtration. The successive quotients embed in additive groups of maps between layers. Perfection makes the whole combined action trivial.

The action on each retained elementary factor through $B^*$ factors through the scalar. Every later complementary scalar in use has a common supported subgroup of dimension at least four with the first short complement, since the latter omits only $O_A(w)$ axes and the stable room is larger. On this common subgroup the factor is thin. Lemma 36.23 gives thinness on the later scalar. This also shows that the decision to combine a run was independent of the first short completion.

This gives a series

$$
 L_y=L_{y,0}\ \trianglerighteq\ L_{y,1}\ \trianglerighteq\cdots\trianglerighteq\ L_{y,n}=1,
 \qquad n\le s+O_A(w).
$$

A section with $a$ retained layers has at most $a+1$ static runs. Choose the series on orbit representatives and transport it. All choices above are invariant under the point stabilizer. Pad with repetitions to a uniform positive length. Keep the series on every smaller-count call within this sequence.

## 5. All grades at once

Process the initial outputs separately as in the manuscript. In each selected block process all retained member occurrences together, in the sequence of Section 4. At step $i$ the old information at each member is the coset modulo $L_{y,i}$ and the new information is the coset modulo $L_{y,i+1}$. We vary a representative by right multiplication. At $i=0$ the coset modulo $L_y$ is determined whenever a local witness exists by Section 3. At the last step the map is specified in full. We need no separate prescription of destination names.

For a fixed earlier prescription the witness set in $P_S$ is empty or a left coset of the homogeneous subgroup. Indeed each previous condition is membership in one left coset of a subgroup at that source coordinate. Their intersection, when nonempty, is a translate of the intersection of the corresponding subgroups. The homogeneous subgroup maps by a homomorphism to

$$
 \bigoplus_{y\text{ current}} L_{y,i}/L_{y,i+1}.
$$

Its image is the group of attainable differences. A choice of origins at individual sites is compatible on overlaps by the singleton argument and agreement of the prescribed cosets. No common global lift of those origins is needed. All quotient groups are abelian, and the homogeneous subgroup and its map transport under the operating group. This verifies the difference requirements of Definition 45.15 without using a permutation of the retained source by a witness.

Use individual member marks at every step. Construct them simultaneously by the least-mark rule of Lemma 59.19. Include all old tests, closing under prerequisites and entering addresses as in Definition 59.21. There is no additional label test on a parent. We check why a simultaneous filter does not cost a sum over prerequisites.

* The member's pointwise lift $B^*$ fixes its whole prerequisite list individually by the small-set argument of Lemma 59.19. This applies also to prerequisites being processed at this same step. Their least marks are equivariant and fixed setwise by this lift. By Lemma 59.13 their spaces are contained in the member mark. The same applies to old marks after projection. This uses the marks chosen solely from point stabilizers, without a circular choice.
* Thus a current member survives precisely when its own mark passes. The stars restrict in order, including their tests at each surviving endpoint. Repeating a quotient at the same support has the identical star and moving count, even at sites with zero quotient. All positions stay on the list.
* On a smaller-count call keep the exact old star as source, including its original test subgroups. The operating subgroup preserves it. Lemmas 59.23 and 59.26 use only the member action for the decrease, so they give the same strict drop here. Section 4 supplies the coefficient assertion on the new supports. The homogeneous tests remain those of $P_S$.

On completion of a block all its variables are prescribed. Enter the children separately. Lemma 59.25 uses the high omitted frame, the bare address, its key with all earlier tests, and the entering labels. The key and prerequisite tests still fit in its short mark as just proved. The frame cost is therefore $e_d=O_A(w)+\Lambda_d$ at a child of depth $d$. Lemma 60.3 applies because tests use only one path and all variables shared by distinct child problems are prescribed. Equivalently the union of the child assignments satisfies every corresponding subgroup condition, and the empty and principal lists at the parent are checked there.

## 6. Cost

Use the recurrence of Definition 60.2 with the same site reserve, enlarged by an absolute presentation factor. In place of the successive grades use **one** sequence of length $n$ per block and no free step. The proof of Lemma 60.5 applies directly. Exact prescription reduces the remaining sequence length by one, and the row argument keeps that length while decreasing the maximum moving count. Sections 2–5 verified respectively the group, point, coefficient and star inputs of that proof. With $r,m=O_A(w)$ the factor $F$ per step has $\log_2 F=O_A(w^3z)$ by (53.6). There are at most $n+m$ steps on the map sequence and at most $1+m$ for the separate initial outputs. Thus $F^{1+2m+n}$ suffices, proving (1).

At the root the attainable initial group is still $d(K_0)$ by recognition and extension of each true tuple. Apply Corollary 53.10 as in Theorem 60.6 to get the stated generator bound. No modified prescription or quotient must be computed by the algorithm.

For $s=O_A(w)$ the logarithmic contribution from the block multipliers on a physical path of length $O_A(\sqrt{x})$ is $O_A(x^{5/2}/z)$. Under the height charging condition of Lemma 60.9(2), the contributions of earlier lists telescope with the same uniform order $O_A(x^{5/2})$ when all contributing presentations obey the hypothesis. This estimate concerns the multipliers. Separate initial reserves and external length floors still have to be supplied.

## 7. Beyond normal kernels

**Corollary 3.** For an arbitrary comparison let $J_y=\bigcap_{t\in T} tK_yt^{-1}$ be the core and put $L'_y=T_\beta/(T_\beta\cap J_y)$. Assume at each block entry that all the simple factors of

$$
 (T_\beta\cap K_y)/(T_\beta\cap J_y)
$$

under $B$ in the sense of Lemma 2 are static or signed natural through the scalar, with at most $a$ moving factors. Let $s'$ bound the derived lengths of $L'_y$. Then the logarithmic multiplier can be taken to be $O_A((1+s'+a+w)w^3z)$.

**Proof.** Strengthen each variable to the coset modulo $J_y$ and take the images on the same lists using these new groups. Forgetting down to the old cosets gives a witness by the path and list argument of Section 2. Conversely every genuine tuple still supplies a strengthened witness. Consequently recognition of the initial output is unchanged. The new subgroups transport since cores are characteristic under isomorphisms of pairs. The interval estimate down to $T_\beta\cap K_y$ in Lemma 2 uses normality only to speak of the final quotient. Without normality, $T_\beta\cap K_y$ is still normal in $U_y$ by the normalizer definition. Append the assumed interval to that series and apply Lemma 37.9 to the resulting subnormal series. The proof of Sections 4–6 now uses $s'+O_A(w+a)$ stages. $\square$

A simple example shows why allowing moving destinations matters. Take $V\rtimes\mathrm{SL}(V)$ with $C=T=V$ the translation group and the record a point of $V$. At the origin the terminal is the linear complement. Its intersection with $C$ is trivial, and every nonzero translation changes the destination. The quotient reading still adds in $V$.

For a nonnormal example take triples $(v,f,a)$ with $v\in V$, $f\in V^*$ and $a\in\mathbb F_p$, over the prime field, with product

$$
 (v,f,a)(u,g,b)=(v+u,f+g,a+b+f(u)).
$$

Let the scalar act naturally and contragrediently, fixing the last coordinate. In $G_0=C\rtimes\mathrm{SL}(V)$ the subgroup $D=V^*\rtimes\mathrm{SL}(V)$ is perfect for dimension at least three, since scalar differences span the dual. It is the terminal at the identity coset in the action on $G_0/D$. Its relative kernel grades have just the natural module and a static line, seen by taking the central coordinate first as the bottom of a series. Yet $C\cap D=V^*$ is not normal in $C$, since conjugation by a vector can change the central coordinate. For $T=C$ with one block, its core is trivial. The extra layer is just the dual, so Corollary 3 handles this loss of normality.

No bound on the extra interval follows from the point grades alone. The next example isolates that issue.


**Example 4 (a large core quotient).** Work over $E=\mathbb F_2$ with $\dim V\ge15$. Write $S=\mathrm{SL}(V)$ and let $A$ be the even-sum subspace of functions $V\to E$. The group $C=A\rtimes V$ uses translation of the argument. Put $G_0=C\rtimes S$, $N=\{f\in A\mid f(0)=0\}$ and $D=N\rtimes S$. The action on $V\setminus\{0\}$ has odd degree. Its permutation module is a direct sum of a trivial line and $N$, and has a one-dimensional space of coinvariants by transitivity. Therefore $[N,S]=N$. Thus $D$ is perfect and is the terminal at the identity coset in $G_0/D$ with empty scalar mark. The orbit has size $2^{1+\dim V}$.

The series $C\ge A\ge N$ gives relative factors $V$ and the static evaluation bit at zero. The comparison of series in Lemma 37.9 gives a single moving copy in the actual point grades. But with $T=C$ and a single block the core of $N$ is trivial since the translates test every argument. The additional interval is the module $N$. Take two disjoint coordinate swaps $r,t$ on the first four basis vectors. The operator $(r-1)(t-1)$ on $N$ sends

$$
 \mathbf 1_{\{e_1+e_3\}}+\mathbf 1_{\{e_5\}}
$$

to a sum of four distinct indicators. It vanishes on every thin module. By Lemma 36.21 a module all of whose simple factors are permitted would itself be thin, so the additional interval fails the hypothesis of Corollary 3.

This is a boundary for the proposed replacement of each variable by a group quotient retaining its whole map. Indeed any normal subgroup of $T$ whose coset determines the source reading must be contained in $K_y$, hence contained in its core. The example concerns the local record hypotheses. It does not show that the outer graph reduction must choose this record, or exclude a different way of preserving just the initial output.
