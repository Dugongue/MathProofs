# Lifting graph comparison tests to trees of cosets

We give a way to use nonnormal point stabilizers in the comparison of [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), Chapters 58–60. The original tests ask for whole maps at several source points, all given by a single passing tuple for that test. We lift a test by translating **all** its operands together. After cutting the source, equal earlier prescriptions force equality of the two image sets of surviving translated tests. This permits taking differences even though no individual point stabilizer need be normal in the group of tuples.

We prove the group and restriction assertions of Definition 45.15 and the branch transition of Lemma 60.3 for this construction. The quantitative part states explicitly which point estimates it uses. The number of abelian steps and the costs of their point and coefficient actions are treated in [Simultaneous comparison with arbitrary map kernels](Transfer.md). The lifted trees serve in a proof of locality and need never be enumerated in a graph algorithm.

## 1. Copies and actions

Use the data of Definitions 58.1–58.3 and 58.14. Let $T$ be the finite $p$-group of passing tuples, with components $t_v$. Write $J$ for the operating transports. They act on $T$ by automorphisms. Write $j(t)$ for that action and $j\cdot y$ for transport of a physical occurrence. The initial readings are the positions of the homomorphism $t\mapsto d(t_0)$ into a direct sum of finite abelian groups. We use these positions unchanged.

For a physical occurrence $y=(\beta,v,D)$ put

$$
 K_y=\{t\in T\mid t_v\in D\}.
$$

The whole map of $t$ there is determined by the left coset $tK_y$, since the reading at the component is $t_v(C\cap D)$ with destination $t_v D t_v^{-1}$. For the root $\rho$ put $H_\rho=T$. For each physical child $\delta$ of $\beta$ let $e(\delta)$ be its designated entering key at $\beta$, and put

$$
 H_\delta=H_\beta\cap K_{e(\delta)}.
 \tag{1}
$$

Thus $H_\beta$ fixes $\beta$. Indeed an element fixing the parent and giving the identity whole map at the designated key fixes the bare address, and $T$ fixes the additional labels. This gives the assertion by induction. The subgroups in (1) are equivariant under $J$.

For each key $y$ at $\beta$ take a flag

$$
 H_\beta=H_{y,0}\trianglerighteq H_{y,1}
 \trianglerighteq\cdots\trianglerighteq
 H_{y,s_y}=H_\beta\cap K_y.
 \tag{2}
$$

Assume each next term is normal in the preceding one with abelian quotient. Use flags transported by the uncut operating action, the same over every copy of the physical key. Repetitions and zero lengths are allowed.

Here are the lifted objects. All physical labels on them are **source labels**.

* A copy of $\beta$ is $(\beta,aH_\beta)$. There is just one root.
* A level $i$ node at $y$ is $(y,i,aH_{y,i})$, over $(\beta,aH_\beta)$. The parent maps in the flag are coset projections. Level zero is the root of this key tree at that block copy.
* Attach $(\delta,aH_\delta)$ at the leaf $(e(\delta),s_{e(\delta)},aH_\delta)$. This is a bijective indexing for each fixed child label by (1). Different child labels using the same key give different attachments.

The leaf over a fixed block copy records precisely the whole map conditional on that copy. In fact the map

$$
 a(H_\beta\cap K_y)\longmapsto (aH_\beta,aK_y)
$$

is injective, with image the compatible pairs. It is important to retain the block coordinate even when the second coordinate alone does not determine it.

The tuple $t$ acts on every lifted object by left multiplication on the coset, leaving the source label unchanged. Thus $(\beta,aH_\beta)$ represents the physical image $a\cdot\beta$, and its translate represents $ta\cdot\beta$. A transport $j$ changes the source label by $j$ and replaces $a$ by $j(a)$. These actions respect every projection and attachment.

At each nonterminal node $x=(y,i,aH_{y,i})$ a reading specifies the bijection on **all** its children to the children of its image $x'$. It must be given there by a left multiplication in $T$ carrying $x$ to $x'$. The target of a node is given by its parent's action, starting from the fixed root, with the indicated key and attachment labels. At this point there is no requirement of a common multiplier across different nodes. We impose the joint tests below.

The children of $x$ form a right torsor under

$$
 V_x=H_{y,i}/H_{y,i+1}
$$

by multiplication on the right. The allowed bijections are exactly the isomorphisms of these torsors. Indeed any choice of the image of one child can be achieved by left multiplication, and this determines such an isomorphism. For a fixed target they therefore form a torsor under the abelian group $V_x$, acting by precomposition at the source. The transport of differences is the action on the quotient in (2). For example, $j(a)=ah$ at a fixed node can produce a shift in the choice of origin, but conjugating a right translation transports its parameter by $j$ alone.

## 2. Diagonal tests

For each original test take the entire augmented list of Definition 58.14. It contains its endpoint $\gamma$, the path blocks, all designated entering keys on the path, all principal entries and the specified prerequisites. For each $a\in T$ form a diagram by taking

$$
 (\alpha,aH_\alpha)\quad\text{at each path block},\qquad
 (y,s_y,aH_{y,s_y})\quad\text{at each named key}.
$$

Mark also the ancestors of every indicated leaf and retain the listed initial positions. Identify equal diagrams for this list. The resulting set $\mathcal D$ is a transitive $T$-set. The initial **positions** are fixed under $T$, and output values are not part of the diagram.

An assignment of the node actions maps the marked paths to paths with the same labels. The test requires **one** $t\in T$ whose left action gives those images and whose $d(t_0)$ agrees with the assigned values at the listed initial positions. The paths require agreement on the marked children at each action. Such agreement also gives agreement of the bijection there, by the torsor property. Take all diagrams separately for every list, including the empty principal list at every endpoint. We never require a single tuple to account for all translates of a given list.

**Lemma 1.** With the recognition condition of Definition 58.17 the uncut lifted problem has initial image $d(K_0)$.

**Proof.** Evaluate on the identity diagram at each list. The images of the identity block copies specify physical targets. The images of the identity leaves give whole maps by projection to $T/K_y$. A variable occurring at several tests has the same image each time. Each original list therefore has a representative in $T$ giving its specified readings, including the physical targets. This is an original witness. Conversely any passing tuple acts on every tree and realizes every diagram with its own output. Now use recognition and surjectivity of the root projection in Lemma 39.22. $\square$

## 3. Prefixes and cuts

Process the initial positions first. In a selected block copy, expose the actions in any transported order subject to the following requirements.

1. At every reached action all its ancestor actions are already completely prescribed. Within a block different keys may advance at different rates. All actions at a block are complete before selecting one of the attached child copies.
2. An action may be read in several additive steps along a transported subgroup filtration of $V_x$. Keep that filtration under further restrictions. A proper partial reading prescribes the action modulo a subgroup of $V_x$. During this refinement the action is still a single position, and no action below it has been reached.
3. An initial position or a reached action may be removed by a filter. Removing the action at $x$ keeps $x$ as a child in its parent's bijection and deletes **all** children of $x$ and their subtrees. All prescriptions at the removed action disappear. No filter selects individual children of a surviving action. In particular all later subtrees remain intact below an uncompleted action. Retest earlier positions even when no further key depends on them.
4. Selection of a child copy retains the prescribed path of block copies with all its surviving key trees and initial positions. At the last completed block it retains just the chosen attachment with its subtree. Earlier selections remain in force. These selections are made only at specified leaves of fully prescribed trees. Later cuts must keep the entering paths of the selected copies.

Waiting at a node takes a zero reading there. At an unfinished node this repeats the same quotient and the same cut rule. A finished key can wait at its leaves by using a separate zero position at each leaf, with no descendants or diagram requirements of its own. Cutting such a zero position leaves the leaf and its attachments unchanged. Removing an ancestor action also removes the zero positions below it.

A retained source tests a full diagram if all its marked paths, attachments and listed initial positions survive. Otherwise that diagram is deleted. We impose no test obtained by projecting a missing operand out of a larger diagram. The other original lists, including singleton and empty lists, are considered by the same rule. The structural rule requiring an allowed bijection at each surviving action is always in force, even at nodes no surviving diagram uses. All targets are in the uncut system.

A prescribed prefix gives the literal earlier bijections where complete, the partial readings where applicable and earlier initial values. A homogeneous prefix uses identities and zero translations. In particular changing from a prescribed prefix to a homogeneous prefix on an inherited source keeps **the same source**.

## 4. Comparison after a cut

**Lemma 2.** On a retained source, two witnesses with the same prefix have the same image of its retained trees and, separately for every original list, the same image of its surviving diagrams.

**Proof.** Each witness is injective on nodes, preserving levels, key and attachment labels. This follows inductively from bijectivity on children and the separate tags at each attachment. The places where a subtree is removed have their locations in the image fixed by the prefix. In a cut at an action it is the location of the node itself that is needed, and the parent has already prescribed it. At a selection the specified leaf is already prescribed. Everything below an uncompleted action is either absent by removal of the action or full. Thus the retained tree images coincide. This reasoning also applies with a partial coefficient prescription.

For a fixed original list, work in its **uncut** transitive diagram set $\mathcal D$. In a surviving diagram follow its marked paths from the root. The *source trace* consists of the source nodes along each path up to and including the last node reached using only fully prescribed actions and deterministic attachments. Stop before traversing the children of an uncompleted action, even when some quotient of it is prescribed. Record the levels used for this trace.

Fix these levels for the moment. Projection to the indicated coordinates is a $T$-map from $\mathcal D$ onto one orbit, so all its fibres have equal cardinality. Every diagram in the fibre of the source trace survives and has this same trace. Indeed filters met before the stopping nodes depend on those named source nodes. A filter at a stopping node keeps or deletes its entire action. It kept that action whenever a marked path must go farther. Beyond it there are no cuts or selections. All selected attachments encountered lie in the trace. Membership of the listed initial positions is constant for the list. This argument permits different stopping patterns in different fibres.

The witness sends this whole fibre injectively into the fibre over the prescribed target trace. Membership in $\mathcal D$ follows from the diagram test. Injectivity follows from injectivity on the marked paths. Equality of finite cardinalities makes this a bijection. The target trace uses only the common prefix, so taking the union over source traces proves the assertion. $\square$

**Theorem 3.** With homogeneous earlier readings the joint attainable current differences form a subgroup of the direct sum of the current coefficient groups. With any earlier readings the attainable tuples are either empty or a coset of that same subgroup in compatible torsor coordinates. These assertions hold on every inherited source and every further cut as above. The homogeneous groups restrict and transport as in Definition 45.15(3).

**Proof.** Identity actions and zero outputs are a homogeneous witness. By Lemma 2 every homogeneous witness permutes the retained trees and the surviving diagrams of each list. Compose the bijections and add initial translations. For a test use a representative at the source diagram followed by a representative at its image, with the same original list. Their product realizes the composition since the output is a homomorphism. Taking preimages and inverse representatives gives inverses. The homogeneous earlier partial readings are preserved since their allowed displacements form subgroups and the nodes at those readings are fixed. Thus the homogeneous witnesses form a group.

For two witnesses $f,g$ with the same prefix form $f^{-1}g$ using their common tree image, subtracting the initial translations of $f$ from those of $g$. For a source diagram $P$ use the representative of $g$ at $P$ and the inverse of the representative of $f$ at the unique surviving diagram $P'$ with $f(P')=g(P)$. Existence is the diagram assertion of Lemma 2. The two representatives involve precisely the same initial positions. This gives a homogeneous witness. Conversely precomposing $f$ with a homogeneous witness preserves its prefix and passes all tests by the composition argument.

At a current action the source node is fixed for homogeneous witnesses. If the previous partial reading leaves subgroup $L\le V_x$ and the next leaves $L'\le L$, the current differences lie in $L/L'$. Reading the translations there is a homomorphism on homogeneous witnesses, as is reading the initial positions at the initial stage. This proves the subgroup and coset assertions. The target of a current action is given by its prescribed ancestors, which stay present on every source retaining that action. Its previous partial reading is also common. Origins can thus be chosen once per position and prefix on all such sources.

A witness restricts by forgetting deleted actions and outputs. Every surviving diagram on a smaller source was tested on the larger one. Transport follows from the actions of $J$ on the flags, diagram lists, initial outputs and cuts, using the current operating subgroup for later refinements. These arguments require no surjectivity of restrictions and no equivariant choice of origins. $\square$

## 5. Marks and the price of a diagram

We give the end argument in the setting of Definitions 59.10 and 59.17. We specify the point input separately so that the argument applies to different choices of flags.

* Use an operating group over a supported scalar preserving the selected path of copies and the inherited source. Keep the high omissions of Lemma 59.11 and the stable dimension room, with presentation constants enlarged if needed.
* Use short point coverage for initial positions and individual lifted nodes, **including leaves**, at any selected block copy. Namely, on a supported subblock in the stable range under a perfect operating subgroup covering its scalar and fixing the selected path, the stabilizer of such a point covers the complementary scalar off a frame of rank $O_A(w)$. This includes earlier selected blocks and nodes of the uncut action there. For the lifted nodes see [Lemma 2 of the transfer theorem](Transfer.md). Use Lemma 59.12 for the initial positions and the bare point of an entering address at the last selected parent.
* At each reached position take the equivariant least signed mark from its point stabilizer as in Lemma 59.19. Retain all earlier tests by projection on shrinking the support. For the initial positions include the intrinsic columns as there. Let $r_\ast=O_A(w)$ bound the short completions, increasing its constant uniformly. Keep the entering tests of the selected path in the omitted frames.

At a frame $X$ take the cuts of Section 3 by testing containment of every applicable old projected mark and the current marks in $X$. A current node's stabilizer fixes its ancestors. The perfect point lift over its least mark fixes those ancestor names and the position of each earlier partial reading there or at this node. The corresponding projected old signed spaces are invariant under the pointwise scalar of the least mark and short. Lemma 59.13 puts them in that mark, as in Lemma 59.19. Thus the current positions of the star are exactly those passing the current tests. The stars transport, increase under frame inclusion and give the full source at the full frame. Advancing a step at the same support can only shrink the star at a fixed frame since all old filters remain. Repeating an exposure on a frozen star retains its diagram tests exactly.

The following point matters for the large augmentations. Physical prerequisite names alone would not specify which **translated leaves** must survive.

**Lemma 4.** Work on a supported subblock as above. A frame of rank at most $r_\ast$ suffices to contain the projected old tests of a given leaf $(y,s_y,aH_{y,s_y})$ on the selected path and of all the prerequisite leaves compatible with it in a diagonal diagram. This holds simultaneously for every representative $a$ of the given leaf.

**Proof.** Take a short frame for the leaf and the perfect terminal $B$ of its stabilizer over the complementary scalar. It covers that scalar. This group fixes the physical key $y$ and the physical translated key $a\cdot y$. Indeed for $j\in B$ we have

$$
 a^{-1}j(a)\in H_\beta\cap K_y,
$$

which fixes $y$ under the physical action. Both prerequisite lists are therefore preserved by $B$. Each has size at most $N_\ast$ by Lemma 58.10. Lemma 36.9 in the room of Definition 59.10 fixes both lists pointwise, just as in Lemma 59.19.

Let $p=(\alpha,u,E)$ be any prerequisite. Its translate $a\cdot p$ has node $a_u E a_u^{-1}$. The component image of $B$ at $u$ is a perfect group normalizing both nodes. Its scalar fixes their ordinary marks pointwise. Indeed the projections of the ordinary spaces into the short complementary support are invariant and of dimension smaller than that support, hence zero. Here we used the original chart cap and the stable room. Lemma 39.19 now gives

$$
 j_u\in E\cap a_u E a_u^{-1},\qquad
 (a^{-1}j(a))_u=a_u^{-1}j_u a_u j_u^{-1}\in E
 \quad(j\in B).
$$

Since $\alpha$ is on the path to $\beta$, we have $H_\beta\le H_\alpha$. Thus $a^{-1}j(a)\in H_\alpha\cap K_p$. This fixes the lifted leaf at $p$ under $j$, including its original label. The argument applies to each representative of the first leaf with **the same** group $B$.

Every ancestor action of the leaves in question is consequently fixed as a position by $B$. Each stored mark there was equivariant under a group containing $B$. Its projection to the short complementary support is invariant under the full scalar there and has dimension smaller than that support. It is zero in each sign. This proves the required containment. $\square$

**Corollary 5.** At the end of a selected block, in the room of Lemma 59.24, every surviving test on the completed path is covered by one end star of rank at most $\ell r_\ast$, where $\ell$ is the principal list bound. A single structural action is covered at cost at most $r_\ast$.

**Proof.** For a principal leaf use Lemma 4. For an initial position use the initial point argument of Lemma 59.24. Append the frame for each entry in the paired complement of the preceding ones, using the terminal derived subgroup of the preimage over that complement. The projections compose as in Lemma 36.2. For a structural action use just its point and ancestors. The designated entering leaves of the selected path, together with all compatible prerequisite leaves, have their tests in omitted frames by the entry argument below. Thus no additional cost is needed for those operands, even at an empty list. $\square$

## 6. Entry and union of branches

Consider a retained attachment $(\delta,aH_\delta)$ of original depth $d$ at a completed parent. Suppose the current support has dimension greater than $e_d+E_{\rm site}$, with

$$
 e_d=O_A(w)+\Lambda_d.
$$

Here $\Lambda_d$ bounds the total signed dimension of the extra labels in Definition 58.2. First use Lemma 4 on the precise entering leaf indexed by $aH_\delta$. Retain the perfect point terminal over its remaining scalar. Under this subgroup take a short frame for the **original bare address** of $\delta$ by Lemma 59.12 and pass to its perfect point terminal. This sequential choice gives simultaneous fixation. The name of the key alone would not fix the bare address.

Include the projections of the additional high frame of Lemma 59.11 and the signed label spaces for this child. Completing these in the remaining support costs $O_A(w)+\Lambda_d$ in total by Lemma 36.2. Write $X_\delta$ for the resulting frame. Take the terminal derived subgroup of the preimage of the remaining scalar inside the last subgroup. It fixes the child label, the original physical child and its chosen copy. The entering marks and all compatible prerequisite tests are omitted by Lemma 4. This proves the omission assertion used inductively in Corollary 5, starting with no entering tests at the root.

Keep the entire prescribed path with its retained actions, the chosen child copy and its surviving subtree. For any frame $X$ in the new support the first child star is contained in the parent end star on $X_\delta+X$. Indeed projection off $X_\delta$ tests each old mark exactly by this rule. New tests only delete further actions. The attachment is retained, and any surviving diagram in the child problem remains a full diagram of the parent problem. Thus parent witnesses restrict, independently for each $X$.

**Theorem 6.** Under the stated point hypotheses the lifted problem satisfies the branch transition of Lemma 60.3 with the same form of additive entry cost $e_d$. Let $b_{\rm child}\ge E_{\rm site}$ be a uniform first-stage locality radius for the possible child copies. Given a completed-path reserve $b_{\rm path}$ as in Definition 60.2, one may take

$$
 b_{\rm end}=\max\{b_{\rm path},e_d+b_{\rm child}\}.
$$

At a terminal block $b_{\rm path}$ alone suffices.

**Proof.** Use a completed-path reserve covering the dimension room and $\ell r_\ast$ as in Definition 60.2. At or below the total allowance use the full star. Otherwise all prescribed structural actions and all tests at completed endpoints are verified by Corollary 5. Distinct attachments have distinct targets because their leaf actions are bijections and the attachment labels are retained.

For each child copy use the frame and inclusion just proved. The assumed parent end witnesses through the allowance give witnesses on every first child star through the child radius. Child locality, with its current readings left free, therefore gives an extension to the whole inherited branch for that copy. These extensions agree on all common variables because those are prescribed on the completed path. Every diagram below the last selected block goes through a single attached copy, by the common multiplier in its definition. The union thus passes every diagram and structural test. This also proves the terminal case when there are no remaining children. $\square$

## 7. An elementary nonnormal case

The function space in [Abelian steps](Depth.md), Section 4, illustrates the distinction. Let $V$ be over $\mathbb F_2$, let $A$ be its even-sum function space and take $T=A\rtimes V$, with $V$ translating the argument. At a root key take $K_y=N=\{f\in A\mid f(0)=0\}$. The intersection of the conjugates of $N$ is trivial. The short flag

$$
 T\trianglerighteq A\trianglerighteq N
$$

has a natural first coefficient and a static bit as second coefficient under the linear action. The bit positions lie over the points of $V$. A diagram translates simultaneous evaluations by a common group element, preserving every joint relation imposed by its list. The method never needs the entire function space as a single coefficient. In particular this local example imposes no requirement to prove thinness of the extra interval down to the core. The argument gives no bound on the flag lengths for arbitrary graph comparisons.
