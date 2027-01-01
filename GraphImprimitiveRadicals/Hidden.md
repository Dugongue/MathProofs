# Hidden chains and the test against proper subgroups

Let $G=\operatorname{Aut}X$ on $n=p^k>1$ points, where $X$ is an explicit graph or a colored table of fixed arity. Suppose its solvable radical is transitive. This property passes to every induced action on an invariant partition by taking the image of the radical. We give conditions on the true groups only. No subgroup, partition or local order is supplied.

## 1. The structural promise

Start with $L=G$ on the original points. On the current set choose a Sylow $p$-subgroup $Q$ of $L$. It is transitive, since a Sylow containing a Sylow of a point stabilizer has full orbit by taking $p$-parts. Choices at later stages may always be made by taking images of the first Sylow.

Allow a step choosing any nontrivial normal $p$-subgroup $D$ of $L$. Put
$$
       r=d(D),\quad t=d(Q),\quad a=\log_p[Q:D].
$$
Here $d$ is generator number. The cost of the step is $r^2+ra$. Alternatively charge $r^2+tr^2$ if $Q/D$ embeds in $\mathrm{GL}_r(p)$. Pass to the induced action of $L$ on the $D$-orbits. Their common size is greater than one by normality and faithfulness. The choice is made in the **current** induced group. Its preimage in $G$ need not be a $p$-group.

At any point stop on $p^w$ remaining parts, at cost $w^2$, including zero at a singleton. Fix a constant $c$. Require the existence of one sequence of total cost at most $ck$. An additional optional step for large centers is given in [Centers](Centers.md).

**Theorem 3.** Under this promise one polynomial-time verifier has exactly one successful word recovering the full group. On two promised inputs a unique joint word gives the full comparison coset, including emptiness. Thus GI on the promise is in $\mathsf{UP}\cap\mathsf{coUP}$. A source promise alone gives positive UP.

## 2. Building a list from a Sylow candidate

Guess only the canonical table of a transitive group $H\le G$ as in the [overview](README.md). Compute a Sylow $p$-subgroup $P$ of $H$ by [Kantor's algorithm](https://doi.org/10.1016/0022-0000(85)90052-2). Start with $Q=P$ and work upwards from the original points. At a general prefix $Q$ is the image of $P$ on its current parts.

For each remaining budget try both prices in Section 1. At the first price list the subgroups of $Q$ for the proposed $r,a$ by [Lemma 1](Filtration.md), retaining exact parameters. At the other price use the alternative kernel list there for $r$ and check generator number. Retain nontrivial subgroups normal in $Q$. There is **no test of normality in $H$ at this stage**. Pass to the orbit partition and store the subgroup with its [graded orbit trees](Filtration.md#3-orbit-trees-and-coupled-comparisons) below the new parts. Also try stopping whenever affordable. Require at least one complete entry.

This is a polynomial list even counting dead prefixes. For a cost $u\ge1$ there are $p^{O(u)}$ choices including parameters, by Lemma 1 and the kernel list. The first price pays for $a+r$ as well since $r\ge1$. The second enumerates kernels without guessing $a$. Use the intrinsic sets of subgroups, removing duplicates. The number of sequences of positive costs of sum at most $ck$ is at most $2^{O(ck)}$, by compositions. There is one stopping test per prefix. Thus the total is $p^{O_c(k)}\operatorname{poly}(n)$. Trying a first-layer matrix for every stored subgroup also fits since the sum of $r^2$ is at most $ck$.

Every conjugating permutation of the starting Sylow candidates carries the list to the corresponding list. This concerns the sets of objects produced, independent of auxiliary central series, bases and traversal order. Corresponding graded trees admit the conjugating permutation on one simultaneous choice of matrices.

## 3. Certifying the Sylow subgroup before using the promise

For each completed entry the remaining transitive $p$-group on $p^w$ parts has a characteristic chain. Repeatedly take orbits of the elements of order dividing $p$ in its center and pass to the induced action. A nontrivial transitive $p$-group has nontrivial center, and every central element fixing a point fixes all points. Each step therefore gives regular elementary abelian actions on its fibers. Compute the center by trying the image of a single point and propagating commuting equations, followed by membership tests. Allow all affine bijections between the corresponding fibers in their translation structures. A width $p^e$ contributes at most $p^{e^2+e}$ to local orders. The path product above the stored trees is at most $p^{w^2+w}$. Conjugating maps of the top $p$-groups transport this entire construction.

Compare one completed entry with all entries for the same $P$. Match step types and graded lengths and try all matrices as above. Use the top chain just described and [the coupled comparison procedure](Filtration.md#3-orbit-trees-and-coupled-comparisons) on the entire tree. The product of the lower path bounds is at most $n$ since the consecutive orbit widths multiply to at most $n$. At every test require every graph automorphism returned to belong to $H$, by membership of a coset representative and the source subgroup generators. An empty result imposes nothing.

Every element of $N_G(P)$ is among these comparisons, even for a false proposal. Thus $N_G(P)\le H$. If $P$ were proper in a larger $p$-subgroup of $G$, its normalizer there would be strictly larger by the normalizer condition for finite $p$-groups. That contradicts the Sylow choice in $H$. Hence $P$ is Sylow in $G$. This is the normalizer argument of [GraphPrimePowerActions, Sylow Section 1](../GraphPrimePowerActions/Sylow.md#1-a-family-that-certifies-the-sylow-subgroup), used here with graded trees.

The list now includes the promised sequence. Indeed every true normal $p$-subgroup lies in the corresponding $Q$, whose image stays Sylow under every true quotient. A promise phrased using another initial Sylow is equivalent by conjugation.

## 4. Forcing all lifts at the top

For each completed entry whose stored partitions and subgroups are preserved by $H$ in the respective actions, perform the following extra tests. This check is automatic on the true sequence since $H\le G$. Write $\Omega$ for the final $p^w$ parts and $J=H^\Omega$. Use the tests below on *all* these entries, without assuming their partitions are $G$-invariant. Each test specifies a tree group on $\Omega$.

For each such group put its tree above the stored trees. Below it use every choice of the graded matrices from the entry to itself, allowing all their local intertwiners. Compute the graph automorphisms in each resulting comparison coset and require inclusion in $H$ as before. Always include the identity action on $\Omega$ as a test.

For soundness, fix the true sequence and write $L=G^\Omega$. We need no explicit quotient graph with group $L$. The important implication for each tested top group $U$ is
$$
                \{g\in G:g^\Omega\in U\}\ \subseteq H .
$$
Indeed every such $g$ conjugates each stored subgroup to itself on the corresponding parts, hence is included by one choice of the graded actions. In particular the identity test puts the kernel in $H$. This proves the theorem if $w=0$. Otherwise $Q=P^\Omega$ is Sylow in $L$.

### First tests on the remaining parts

Enumerate all $Q$-invariant partition chains on $\Omega$ with both endpoints. This costs $p^{O(w^2)}$. Starting at equality, adjoin pairs and close under equivalence and $Q$ until the desired next partition is obtained. To obtain any specified chain one can make these additions within the successive intended parts. Every strict enlargement multiplies the common class size by at least $p$, so at most $w$ pairs and a set of cuts suffice. Conversely test the results and remove duplicates.

At width $p^e$ on such a chain take the local action of $Q$ at one representative parent. Enumerate it up to order $p^{4e}$, skipping overflow. List all regular elementary abelian subgroups by trying $e$ generators in that image. Allow each resulting full affine group, copied by $Q$-transports to every parent at that depth. Use every combination over the depths, independently allowing local group elements at different nodes.

Let $A=\operatorname{Rad}L$ and $S=QA$. This is a transitive solvable group. On a maximal $S$-invariant chain its local groups are primitive solvable. Otherwise an intermediate block system transports by transitivity to a refinement of the chain. Each local group has a regular elementary abelian normal subgroup, by taking a minimal normal subgroup and using primitivity. The local group has order at most $p^{4e}$ by [Wolf, Theorem 3.1](https://doi.org/10.4153/CJM-1982-079-5) applied to the irreducible linear stabilizer.

At any parent $v$, $Q_v$ is Sylow in $S_v$ since $Q$ is Sylow in $S$ and $[Q:Q_v]=[S:S_v]$ by transitivity. Thus the local image of $Q_v$ contains the normal translations. The trials include them, and transport by $Q$ suffices because $Q\le S$. Some tested tree group contains $S$. The lift implication gives $A\le J$. The number of local choices at a depth is at most $p^{4e^2}$ and affine orders are at most $p^{e^2+e}$. As $\sum e=w$, the total cost is polynomial under $w^2\le ck$.

### Second tests on the remaining parts

Use every $J$-invariant chain, found among the chains already enumerated. At **every** depth use the quadratic option of [GraphTranslationRecovery, Recovery Sections 2–4](../GraphTranslationRecovery/Recovery.md#2-deterministic-trials), with the local action of $J$ and $J$-transports. More explicitly, use [the local theorem](../GraphTranslationRecovery/Local.md) to list groups containing the local proposal. Use every choice of one group per depth in the transported coordinates. The time and list sizes are $p^{O(e^2)}$ per depth apart from polynomial input costs and the local orders are at most $p^{e^2+e}$. Skip inapplicable trials, including local proposals exceeding this order or lacking a normal regular elementary abelian subgroup. All algorithms can be capped at their stated bounds. Every trial is filtered against the original graph.

We spell out why the cited forcing proof applies. Its group-theoretic argument after the first-stage inclusion needs only a transitive normal solvable subgroup $A$ of $L$, a known $A\le J\le L$ in the sense that $J$ is supplied and the inclusions hold, and containment of the intersections of $L$ with the tested tree groups in $J$. The last condition follows from the lift implication. On a maximal $L$-invariant chain the local image of the parent stabilizer in $A$ is transitive solvable normal. It contains the unique minimal normal translation group $V$ of the primitive local action. Thus $V$ lies in the local proposal, as required by the local theorem. No guess of the radical of the quotient is used.

At a depth without a listed cover of the full local action, the local theorem says the proposed linear stabilizer contains no nontrivial normal subgroup of the true linear group. The linear image of the local $A$-action is such a normal subgroup if nontrivial, so the local $A$-action equals $V$. Transport by $A$ now gives a homomorphism from $L$ onto that depth's linear group. This is exactly [Section 3](../GraphTranslationRecovery/Recovery.md#3-what-one-local-map-certifies). If there were any such depths, [the simultaneous commutator argument of Section 4](../GraphTranslationRecovery/Recovery.md#4-dealing-with-simultaneous-constraints) produces a nonidentity element in the joint linear image all of whose conjugates have lifts covered at every such depth simultaneously. At other depths use full covers. The tested containments therefore put the normal closure in the image of $J$, contradicting the absence of a nontrivial normal subgroup on a nontrivial projection. That argument includes diagonal identifications across depths. Consequently some tested group contains $L$, and the lift implication gives $H=G$.

Conversely $H=G$ always passes the inclusion tests, and its list is nonempty on the promise. Thus exactly one canonical table survives there.

## 5. Comparing the inputs

On two recovered inputs of equal degree compare entries as in Section 3, one source entry against the target list. If an isomorphism exists it can be composed with a target automorphism to carry the chosen Sylow subgroup to the chosen target Sylow subgroup. It then occurs in the comparisons. One successful representative and the recovered source group give the entire coset. Failure of every comparison proves nonisomorphism on the promise. All trials after guessing the group tables are deterministic. This proves Theorem 3.
