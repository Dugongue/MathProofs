# Shortening a comparison by the readings used in recognition

We work with the actual field comparisons of [Xuda Ye, *A Faster Deterministic Algorithm for Graph Isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), Chapters 29 and 61. Numbered references are to that manuscript. We use the stated structural results of that manuscript and [the comparison theorem](Comparison.md).

The reading terminal in Lemma 61.11 can carry more information than the predicates need. We specify which distinctions between its cosets can be discarded while retaining every joint test used for recognition. In particular one can discard part of a genuine affine displacement even at a slot where its value was tested. The permitted changes are determined by the full translation image on the original family.

The resulting depth bound is conditional. It uses derived lengths on sets of distinguishable readings. It permits a different kernel at each source position, with no normality assumption. We give a separate bound on the contribution of the original affine alphabets, including those in a different characteristic.

## 1. Lists on the actual domains

Use a measurement as in Definition 61.1, with the component and block trees of Definitions 61.3 and 61.8. Write $T$ for the passing group of Lemma 61.6 and $J$ for the operating transports. The shared kernel of the literal envelope is $B$, the Hall group is $A$ and the actual root condition is $K_0=C\cap B$. Thus the initial displacement lies in

$$
N=\bigoplus_i N_i,\qquad d(K_0)=d(B)\cap N
$$

by Lemma 61.2. Each $i$ is a whole $A$-orbit of slots. Values in $N_i$ specify values at all its real slots.

Keep the initial positions, with variables $z_i\in N_i$. For the other variables use the fresh addressed records of Definition 61.8 at their original blocks, including the designated entering records for children. A record can have several indicated roles. We keep their common value wherever the same variable is used. At such a record $y$ in block $\beta$, with terminal $D_y$ and last component $v$, use the alphabet

$$
\Omega_y=T/K_y,\qquad K_y=\{t\in T\mid t_v\in D_y\}.
$$

These are left cosets. Given $tK_y$, read the indicated actual operands from $t_v$ at their original sources. Lemma 61.11 gives independence of the representative, including for a whole higher reading and for each representative of an orbit. In particular a bare destination is the actual point image, with its attachment. Repeated readings requiring agreement will have explicit equality tests.

Use the following relations on these alphabets. Their arguments are the variables used together in each of the indicated tests, with repeated occurrences of a variable identified.

* Use the ordinary recognition conditions of Lemma 29.12(1). Include the original defining predicates with a genuine local representative on each list, the tests of each whole attained higher value together with its attachment move, all connections of Lemma 29.5, and the stipulated shared and higher values. Use the actual higher reading on any list requiring it. Include the single and pair conditions for incidence, consistency, distinctness and the prescribed moves, including the original tags and child alphabets.
* Keep every earlier pre-zero comparison with all its predicates and earlier witness requirements. Include independent pre-zero existence even when no word is eligible. At a marked choice use the selected equations in rebased coordinates as in Lemma 29.12(2). The ordinary tests there are on the **pre-zero** comparison. At an augmented choice keep the actual selected zeros. Use the genuine domains of Lemma 61.7 in both cases.
* At each real root slot compare the corresponding entry of $z_i$ to the displacement computed from its actual readings. Keep the shared identity at the root. We give a relaxation of these equations and the rebased equations in Section 2.

Every list is on one physical path. Include its endpoint and each designated entering record on that path, imposing the correct address incidences and transported labels. Allow an empty principal list at each endpoint. The roles needed besides the entering records are bounded in number by Lemmas 29.6–29.7 and Definition 61.13. A connection to a composite value uses the displayed value and the operands of that connection. Other tests connect its individual projections. At distinct branches the connections go through the earlier common reading.

These lists concern the real recognition tests. We do not add the interval and pointer closure of Definition 58.9 or require the maps at all the chart prerequisites. In particular a genuine representative for an ordinary predicate is taken in its indicated comparison, as in Lemma 29.12. Requiring a joint passing tuple on additional roles can reimpose a zero equation one is trying to relax.

**Lemma 1.** Every passing tuple supplies an assignment satisfying the lists. Conversely an assignment satisfying the lists has $z\in d(K_0)$.

**Proof.** The first assertion follows from Lemmas 61.4–61.7 and 61.11. The private changes preserve the outside observations and all designated entering addresses. On each real operand a passing tuple gives its actual reading. The pre-zero representatives satisfy the rebased equations, including in the case of averaging in another characteristic.

For the converse the point and connection tests give well-defined actual maps. The paired distinctness tests imply injectivity and hence bijectivity on each complete finite sort. Incidences give the induced bijections at matched parents. Readings in different components are identified only at the displayed connections. The fixed labels and entering addresses determine the block destinations. This supplies the bijections and agreements used in Lemma 61.14 without needing an equality of unused chart coordinates.

At a reference use a single genuine map with the displayed top and attachment move. Each predicate requiring that top has a representative with the same top. Composing each of these representatives with the inverse of the one reference map reduces all the predicates to top identity, as in Proposition 61.16. The ordinary part of the induction in Lemma 29.12 therefore applies. It recognizes one joint pre-zero map for each eligible selector over its displayed exterior, with all couplings retained. The marked step uses the correction in Section 2, and the augmented steps use the original equations. The induction returns a genuine map $b\in B$ preserving the public operands of the current slots. The root equations give $z=d(b)$ and the claim follows from Lemma 61.2. In the relaxed case the same last step uses the inclusion proved below. $\square$

**Corollary 1a (unaugmented tuple tests).** Use only fresh keys, including designated entering keys, and initial positions. At every endpoint take all principal lists through the absolute length bound of Definition 61.13, including the empty list, with the designated entering keys of the path. Require one passing tuple per list giving all its whole maps and all its listed output entries. There are no other prerequisites. The uncut output image is exactly $d(K_0)$. It suffices to take the recognition lists in that definition together with empty lists, singletons and pairs.

**Proof.** On each list the representative gives the indicated real readings by Lemma 61.11. The entering keys determine the path by Lemma 61.9. In Lemma 61.14 the singleton augmentation gives the reading at the given source and forces agreement at repeated occurrences of the same key. Here independence of the reading at a given occurrence follows directly from its assigned coset. If the same key occurs at two blocks on one path, use a pair of fresh occurrences to ensure equality of their cosets. Include those pairs explicitly if the list family was limited to the recognition tests. Equality of actual readings connected by Lemma 29.5 already follows from the designated two-end tests. No value of an unobserved ancestor or pointer is used. The remaining pair tests give the distinct images, incidences and real bijections of Lemma 61.14(2). Its predicate and slot assertions follow from the genuine representatives of their bounded lists, with the full higher reading included whenever required. These are exactly the hypotheses used in Lemma 1. In particular Lemma 61.15 uses the real slot values of the same assembled pre-zero map, and the final displacement comparison of Proposition 61.16 uses the displayed real operands and the listed initial entry. The reverse inclusion follows from Lemma 61.6. $\square$

## 2. The permissible errors on actual slots

Let $U\leq\bigoplus_{j\in I} M_j$ be a joint translation direction on real slots. For a partition $\mathcal P$ of $I$ define

$$
U[P]=U\cap\bigoplus_{j\in P}M_j,\qquad
U_{\mathcal P}=\bigoplus_{P\in\mathcal P} U[P].
$$

Here the entries off $P$ are zero. This is the largest subgroup of $U$ which is a product on these parts. Indeed each factor of any such product, extended by zero, lies in the corresponding intersection. One can always use singletons. Larger parts below are allowed when all the readings for a part can be tested on one path with a bounded number of principal entries. The partition is then taken on the target and the test uses the actual slot permutation. For varying destinations one can include a conditional test for every possible list of source operands mapping to the part, with the same path requirement.

**Proposition 2.** The following relaxations in Lemma 1 preserve its conclusion about the initial output.

**At a marked child.** Use $U$ equal to the full target private direction on the joint selected slots of Lemma 61.15. Let $b_F$ denote the pre-zero map recovered by the induction. At the level of the lists require only that the coordinates on $P$ of

$$
\Delta=m_F(b_F)o_{\rm src}+d^0_F(b_F)-o_{\rm dst}
$$

belong to $U[P]$ for each part $P$. This expression is tested using the displayed operands, before knowing that the assignment gives $b_F$. The displayed displacement and linear readings include the actual move of slots. Use the origins of Lemmas 61.5 and 61.7 in their respective characteristics.

**At the root.** Take $U=d(B)$ on all real slots of the original envelope. Require the coordinates of $z-d(b)$ on $P$ to belong to $U[P]$, again testing the expression on its displayed operands.

**Proof.** Every tuple satisfies the original exact equations. In the opposite direction perform the same induction as in Lemma 1. Once the whole pre-zero map has been recognized, its displayed coordinates are the values of that **one map**. The modified equations give $\Delta\in U_{\mathcal P}\leq U$. Both $o_{\rm dst}$ and $m_F(b_F)o_{\rm src}$ lie in $U$, the latter by transport of the full private image. Hence $d^0_F(b_F)\in U$. A single element of the target private kernel cancels it on the entire selected family. This element has trivial linear part there and fixes the entire exterior. The original product argument applies independently over each eligible selector, retaining every coupled family as a unit. No assumption on the characteristic of the old family was used at this step.

At the root the recovered genuine map belongs to $B$ by the shared identity. The modified equations give $z-d(b)\in d(B)$ and therefore $z\in d(B)\cap N=d(K_0)$. It is unnecessary to know whether $d(b)$ is $A$-invariant. This is why the root relaxation uses the original direction before taking invariants. $\square$

For example, for the direction $\{(a,a,b)\mid a,b\in\mathbb F_p\}$, singleton tests can forget the third displacement but retain both first equations. A joint test on the first two slots can retain only equality of their errors. Taking the two projected directions separately would lose that equality. In general, whenever $U^\perp$ has a spanning family on bounded lists of slots available together along paths, one can instead require that every member of that family kill the error. This tests exactly membership in $U$ by duality and gives the same proof. These conditions are sufficient for a structural bound and require no algorithm for finding a sparse spanning family.

## 3. Which cosets must remain distinct?

Choose the lists of Lemma 1, possibly with Proposition 2, or the stronger lists of Corollary 1a. For each list $P$ use its truth set $R_P$ in the product of its alphabets. A test using the same variable twice has one coordinate for it. We keep all initial alphabets intact.

The group $T$ acts by left multiplication on each $\Omega_y$ and by adding the corresponding root displacement on each initial alphabet. Here the physical **source labels** are fixed. The group $J$ transports the labels and cosets and acts linearly on the initial alphabets. Take all translates of the relations by these two actions. Every passing tuple still satisfies all of them. Indeed the set of full assignments supplied by $T$ is invariant under both actions, by Lemmas 61.2 and 61.6. No choice of affine origin needs to be invariant under $J$. The transported lists have the same bounds and are on the transported paths.

At an entering record distinguish values giving different bare address images. Do this also for transports of the distinction. For each other use of a record $y$, compare two values $a,b\in\Omega_y$ by the following rule. For every incident relation, and every assignment of its remaining coordinates, require

$$
(a,\text{remaining coordinates})\in R_P
\quad\Longleftrightarrow\quad
(b,\text{remaining coordinates})\in R_P .
$$

Use the rule also at entering records, in addition to distinguishing their bare images. Write $\sim_y$ for the resulting equivalence, and

$$
L_y=\{t\in T\mid tK_y\sim_y K_y\}.
$$

**Lemma 3.** The groups $L_y$ contain $K_y$, transport under $J$, and $\Omega_y/{\sim_y}$ is the $T$-set $T/L_y$. This is the coarsest equivariant identification at the individual variables preserving all the chosen truth sets and the stipulated address distinctions. An assignment satisfying the projected relations lifts by **arbitrary independent choices** of representatives to an assignment satisfying the original relations.

**Proof.** The translated family gives $T$-invariance and $J$-equivariance of the equivalences. The stabilizer of the identity class is precisely $L_y$, so the group and coset assertions follow by transitivity. A relation is constant on each product of classes, by changing one coordinate at a time. Every lift therefore works on every relation simultaneously. Any equivariant identification with this constancy property must identify only values with equal fibres in every incident relation and must preserve each required bare image. This proves maximality. $\square$

For a joint passing-tuple relation there is an equivalent subgroup test. Let $U$ be the intersection of the kernels of the other coordinates of this particular list, using the kernel of the corresponding displacement homomorphism for an initial coordinate. The values $K_y$ and $gK_y$ have identical fibres in this relation precisely when

$$
K_y g\ \subseteq\ U K_y .
$$

Indeed a context occurring with $K_y$ is obtained from some $k\in K_y$. Its representatives are $kU$, so it also occurs with $gK_y$ exactly when $k^{-1}g\in UK_y$. Inclusion of the fibres implies equality since the action by $g$ gives a bijection between them. This test uses the whole intersection for a list. Replacing it by separate tests for pairs can discard a joint relation.

## 4. Conditional depth and the translated diagrams

Start at the root with $H_{\rm root}=T$. Given $H=H_\beta$, let $d_y$ be the least nonnegative integer with $H^{[d_y]}\leq L_y$ at a fresh record born at $\beta$. This is the derived length of the permutation image on $H/(H\cap L_y)$, since $H^{[d_y]}$ is normal in $H$. Put

$$
K=H\cap K_y,\qquad
P_y=K H^{[d_y]}\leq H\cap L_y .
$$

For a child $\delta$ with designated entering record $e$ set $H_\delta=P_e$. These groups are chosen on the uncut system and transport under $J$. Inductively $H_\beta$ fixes the physical path, since $P_e$ fixes the bare entering image and the selector labels are fixed by $T$. Let $d=\max_y d_y$, with empty maximum zero.

**Theorem 4.** Under the ambient and structural hypotheses of the simultaneous comparison theorem, the initial row conclusion holds with logarithm of the block multiplier at most

$$
O_A\bigl((1+d+w\log(2+w))w^3 z\bigr),
\qquad z=\log_2(2q).
$$

Here $w$ is the single-position scale in (54.1). The row conclusion includes arbitrary finite fixed copies and transported constraints at the initial positions. The same proof permits any equivariant upper bounds in place of the $d_y$, using the resulting $P_y$ also in the recursion for the children.

**Proof.** We check the modifications to the coset-tree and simultaneous comparison arguments.

**Flags.** The subnormal defect of $K$ in $H$ is at most $1+2w_0$. Indeed the component image of $H$ at this block normalizes its bare address terminal. Intersecting with that terminal costs at most one normal step. There are at most $w_0$ chart parent edges to the fresh terminal by Lemma 58.6, and each gives at most two further normal steps by Lemma 38.21. Pull these chains back to $H$. The flag bound in Section 1 of [Comparison](Comparison.md) gives a flag with abelian steps from $H$ to $P_y$ of length at most $d_y+2w_0+1$. If $d_y=0$ the flag is empty. The construction is equivariant. The defect estimate was on the original kernel $K$. An arbitrary larger subgroup need not inherit that estimate.

**Tests.** Copies of $\beta$ have labels $aH_\beta$ for $a\in T$. The leaf $aP_y$ over a copy records the block coordinate and determines the class $aL_y$. A child with designated record $e$ attaches at the exact leaf $aP_e=aH_\delta$. Take a diagram for each list and each common multiplier $a\in T$ by marking all its path copies, its entering leaves, the leaves of its principal records, their paths within the flags and its initial positions. Omit all other prerequisites. Require one $t\in T$ carrying this diagram to its assigned image and realizing the listed initial values. Use this test even for the weaker relations of Lemma 1. It may be stronger than the projected relation.

On the diagrams at the identity, each assigned leaf image projects to a consistent value in $T/L_y$. Each list of such values with its initial entries lies in the image of the corresponding truth set, since a passing tuple supplies it. By Lemma 3 one simultaneous choice of representatives on the full system satisfies every truth set, hence gives the asserted initial output by Lemma 1. Conversely every true tuple works on all diagrams. This proves equality of the initial images without any need to lift a projected assignment to a common tuple.

The cuts and comparison of images in Section 2 of [Comparison](Comparison.md) use just a transitive diagram set for each original list, with equivariant projections to the traces of the marked paths. This holds here because the same $a$ is used throughout each diagram. All operands of a test survive together or the test is omitted. Traces stop at the last fully prescribed nodes, so all surviving diagrams with any one trace contain its whole fibre. Equality of the finite fibre sizes again gives equality of the images for witnesses with the same prefix. This gives the homogeneous difference groups and their restriction laws on all the actual cuts.

**Points and coefficients.** Use the actual fresh record as the name if different records with one terminal must be distinguished. Its short frame and moving count at the original block are given by Lemmas 59.11–59.12 and 61.10. Its perfect point lift on a short completion lies at the last component in $D_y$ by Lemma 58.4 and the projected mark containment of Lemma 59.19. Thus the enlarged-cover argument in Section 3 of [Comparison](Comparison.md) applies. In particular the interval for the conditional group runs from $H$ to $H\cap K_y$ with moving multiplicity at most $w_0$. Every flag term here contains that endpoint. Enlarging the endpoint can only decrease the moving multiplicity by Lemma 37.10. This gives the same estimate for all cells, including every translated leaf. The same interval comparison bounds the total moving multiplicity of the abelian sections along the shorter flag. The coefficient filtration and schedule of that note consequently use $O_A(1+d+w)$ stages and total extra count $O_A(w\log(2+w))$.

**Entry and end.** At a selected child one must fix the particular translated entering leaf $aP_e$, including its physical source label. Its short frame suffices to put all projected tests of its flag ancestors in the omitted frame by Lemma 59.13. Next fix the original bare address on the remaining support by Lemma 59.12. Include the additional high frame and the child label spaces as in Lemma 59.25. Thus the entry costs $O_A(w)+\Lambda_j$ at original depth $j$. This operation fixes the intended child copy since $P_e=H_\delta$. It makes no claim that an arbitrary element of $P_e$ fixes every chart prerequisite. None is required in a diagram.

At the end of a block the entering leaves of the selected path have already been treated. Every remaining test on this path requires only a bounded number of principal leaves or initial positions. Append their short frames in succession inside the remaining complements as in Lemma 59.24. The perfect lift fixing each leaf fixes its flag ancestors, so the same argument covers all stored marks there. This gives the stated end test bound even for translated lists. Child stars restrict from the parent by projection of marks. Once the path is prescribed, each diagram below it visits only one child copy, so the separate branch assignments combine.

These verifications give the same locality induction as Section 5 of the simultaneous comparison theorem with maximal flag length at most $d+2w_0+1$. Applying Corollary 53.10 to the unchanged initial image proves the result. $\square$

## 5. A depth test on the original alphabets

We spell out one way of bounding $d_y$ which uses the original map groups. It is enough that for $u\in H_\beta^{[D]}$ and every $t\in T$, the readings of $tu$ at $y$ can replace those of $t$ in every incident relation without affecting its truth value. Require the same on the transported records, and preserve the bare entry image at a designated key. This implies $d_y\le D$ by Lemma 3. The quantifier over $t$ takes care of the left translates. Exact agreement on the actual operands used in these relations is sufficient, by the composition rule on genuine maps. For Proposition 2, equality of the tested errors modulo the prescribed subgroups suffices at those uses.

At a record consider an ordered set of rounds of genuine observations. Start with $H_\beta$ and in each round pass to the subgroup with identity observations through that round. The new readings at the fixed sources must be homomorphisms on the preceding subgroup. One may include a whole family at once when each action is defined at its fixed source. In particular, before using separate maps at movable parents one must fix their positions. Observations determined by those already taken cost no step. Require the final subgroup to satisfy the replacement condition above. This is a sufficient test on the chosen readings and their qualifications, including any necessary attachment moves.

**Proposition 5.** Suppose there are at most $a$ rounds consisting of original affine maps at fixed parents with the original entrance top already fixed. For each remaining round let $s_j$ bound the derived length of the image of that round on the preceding subgroup. Then

$$
d_y\leq \sum_j s_j+ O_A\bigl(a\log(2+x)\bigr)
$$

at a literal comparison. The assertion includes original affine maps of characteristic different from the current $p$.

**Proof.** In one original affine action of characteristic $r$, the original top kernel at that parent has image $V_r\rtimes M_0$ as in Lemmas 14.15 and 29.4. Since the action here is at a fixed parent and the original entrance top is the identity, the linear image of the current subgroup lies in $M_0$. The group of tuples is a $p$-group, so that image is a $p$-group of order at most $|M_0|$. By Lemma 14.16 and the literal bound in Lemma 29.4, $\log_2|M_0|=O_A(x)$. A $p$-group of order $p^h$ has nilpotency class at most $h$, and its $i$-th derived group is contained in the lower central term of index $2^i$. Its derived length is therefore at most $\lceil\log_2(1+h)\rceil$. The translation kernel is abelian and is trivial if $r\ne p$. Hence the depth of this round is $O_A(\log(2+x))$, also on any joint image in a product of these groups by taking the maximum over the factors.

If the image of a round has derived length $s$, the $s$-th derived subgroup of its entering group lies in its kernel. Induction over the rounds puts the indicated derived subgroup of $H_\beta$ in the final subgroup, proving the claim. $\square$

For instance, an original affine path uses $O_A(\sqrt x)$ affine levels by Lemma 14.16. Parallel paths with all their parents fixed in the same order use the maximum number of levels. If each record admits $O_A(\sqrt x)$ such rounds and the remaining rounds have total depth $O_A(\sqrt x\log(2+x))$, Theorem 4 gives logarithmic block multiplier

$$
O_A\bigl(x^2\log(2+x)/\sqrt z\bigr)
$$

using $w=O_A(\sqrt{x/z})$. This is a sufficient regime for actual comparison data. The log orbit bound for a bare position does not bound the whole stationary map group at that position. Nor does the affine estimate apply before fixing the indicated parent and original top. A bound on the remaining distinguishable stationary and entrance actions in all measurements would be needed to obtain a uniform improvement by this route.
