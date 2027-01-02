# Reciprocal suborbits and a common verifier for graph comparison

For a single verifier the positive counts permitted by both $\mathsf{EP}$ and $\mathsf{MNP}$ reduce to one. Indeed every positive Mersenne number is odd and the only odd power of two is one. We construct such a verifier by testing a proposed symmetry group. All auxiliary choices below are made deterministically from **one** table.

The main observation is that after certifying a single point stabilizer one can compare two doubly pointed graphs with **both** full automorphism groups available. A different Sylow prime can be used for each such comparison. Moreover the unresolved possible images must participate in a simultaneous pairing of orbits. It is enough to rule out the pairing, even when some individual comparisons remain undecided.

**Theorem.** Fix a polynomial budget and the tests below. The graphs satisfying the condition of §4 form a language in $\mathsf{UP}$. Its conjunction on the source with graph isomorphism also belongs to $\mathsf{UP}$. The unique word gives the full source automorphism group, the least comparison and the number of actual isomorphisms. Section 5 gives a two-sided version with either comparison result and exact counts, and a way to combine the test with other sufficient conditions. No generators or promised group properties are part of the input.

These conclusions concern the stated domains. No universal bound on the tests for all graphs is assumed or proved.

## 1. Two marked vertices give two known groups

Let $Z$ be a finite graph, possibly colored and already carrying individual pins. Put $G=\operatorname{Aut}(Z)$ and suppose a subgroup $K\le G$ has been verified on generators. Fix a vertex $v$. The premise used at this step is

$$
G_v=K_v=:A.
$$

It will be established by backward induction. Write $O=Kv$ and $\Omega=Gv$. If $\Omega=O$, then $G=K$ by orbit-stabilizer.

Call an $A$-orbit outside $O$ a suborbit under consideration. The omitted vertices $\Omega\setminus O$, if present, consist of whole $K$-orbits and hence of whole suborbits. For any $g\in G$ with $w=gv\notin O$, put $z=g^{-1}v$. Then $z\notin O$, since otherwise $g^{-1}v=kv$ for some $k\in K$ and $k^{-1}g^{-1}\in A$. We have

$$
g K_{v,z} g^{-1}=K_{v,w}.
$$

Here two subscripts mean a pointwise stabilizer. Indeed $K_{v,z}=G_{v,z}$ and $K_{v,w}=G_{v,w}$, by the premise at $v$. In particular both groups are known from $K$ even if the stabilizers at $w$ and $z$ separately have not been certified. Existence of such a $g$ is exactly isomorphism of the two marked graphs

$$
 (Z,v,z)\quad\longrightarrow\quad (Z,w,v),
$$

where the first and second marks have distinct colors appended to the old colors. The displayed subgroups are their full automorphism groups.

There is an involution on the omitted suborbits

$$
 D=Aw\longmapsto D^*=Az.
$$

Changing $g$ without changing $w$ multiplies $g$ on the right by an element of $A$. Moving $w$ inside its suborbit can be achieved by left multiplication by an element of $A$. These changes preserve $Az$. Inversion gives the involution, and $|D|=|D^*|$ follows from the conjugacy above. All pairs of representatives in $D\times D^*$ occur since the two multiplications by $A$ allow independent choices. It therefore suffices to test one fixed pair per pair of suborbits, including equal ones. This strengthens the equal-size condition of [Isolation, §2](../ReciprocalComparison/Isolation.md) by using the complete marked groups and the consistency of partner choices.

## 2. Comparison with full groups available

Here are deterministic tests for the marked pair. A test returning no comparison must be sound when the groups are full. It can also report that it has not decided. Positive answers can always be checked by a map. First exclude any pair in which the proposed images of the marks disagree with their original colors.

**Single-prime test.** Let $L,M$ be the supplied full groups of the two marked graphs. A difference of orders rules out a comparison. For each prime $p$ at most the graph order compute a Sylow $p$-subgroup $P\le L$ and $Q\le M$, allowing the trivial subgroup. Use [Kantor's deterministic polynomial-time algorithm](https://darkwing.uoregon.edu/~kantor/PAPERS/ptimeSylow.pdf) for permutation groups. If $g$ is a comparison, $gPg^{-1}$ and $Q$ are conjugate inside $M$. Postcomposing $g$ by that conjugator preserves the marks and yields a comparison transporting $P$ to $Q$.

For precision, apply [the characteristic orbit trees and transport test, §§1–2](../UniqueComparison/Graphs.md) to $P,Q$. In a $p$-group start with $P_0=P$ and take $P_{i+1}=[P_i,P]P_i^p$ down to the identity. The successive orbit partitions in each $P$-orbit give a rooted tree. At a split the children of a block form an affine space over $\mathbb F_p$, since the transitive elementary abelian image on those children acts regularly. Conjugation carries these actions to one another by affine maps. Root signatures record the vertex color and the successive child counts including repetitions. The two systems must have equal signatures with multiplicities. If not, the pair is impossible.

Permit arbitrary permutations of the roots sharing a signature and independent affine changes at every split. Use the test when on **each** root-to-leaf path

$$
 r!\prod_i p^{d_i^2+d_i}\le B(n),
$$

where $r$ is the signature multiplicity of that root, $p^{d_i}$ are the child counts on the path and $B$ is a fixed polynomial in the original vertex count $n$. In particular the bound here includes the entire root factorial even for $r<p$. An arbitrary matching of equal signatures and child labels identifies the two underlying trees. If any comparison exists, at least one comparison lies in the resulting coset of the permitted group, by the Sylow conjugation argument. The cited transport test intersects that coset with the graph color and adjacency requirements. It splits on the image at the first branching node of a varying coordinate of the ordered pairs being tested. Each pair incurs at most the product of the local group sizes along its two paths, at most $B(n)^2$, giving polynomial cost. This decides the marked comparison when the bound holds. There is no need to test that the map found actually conjugates $P$ to $Q$.

Thus **one** suitable prime is sufficient for a given marked pair. This differs from certifying the order of a proposed group by checking the Sylow condition at every prime. The two full groups here follow from the single premise $K_v=G_v$.

**Branching on known orbits.** A separate comparison test uses the full groups without requiring any Sylow bound. At a node individualize corresponding vertices on the two sides and update both groups by taking point stabilizers. They remain full for the marked structures. Choose the next unused source vertex $a$ by a fixed rule. A possible image must have the same color, the same orbit size under its current full group and compatible adjacency to all pins. One may also test equality of the multisets of orbit sizes and colors for both further point stabilizers. For each surviving **target orbit** try only its least member. Any comparison to another member can be corrected by a target automorphism fixing all the earlier pins. This proves exhaustiveness by induction. At a leaf check the resulting map. Stop with an undecided result on exceeding $B(n)$ nodes. One can apply the preceding tree test at any node.

For example, if along every branch the product of the nonzero numbers of candidate target orbits is at most $C(n)$, then at most $(n+1)C(n)$ nodes are needed. Divide unit mass equally at each split. Leaves have mass at least $1/C(n)$ and depth at most $n$. The sizes of the target orbits themselves do not enter this bound. One can also try [partial-map compression](../ReciprocalComparison/Graphs.md) directly, since the two full groups are available. Failure of all states at any level excludes a comparison, while budget overflow alone excludes nothing.

## 3. Simultaneous constraints on the omitted maps

Here is a finite test even when some marked comparisons remain undecided. Write $r=|O|$, and retain all suborbits outside $O$. Use variables $u_D\in[0,1]$ for their activation and $x_{DE}\in[0,1]$ for partnership. Require

$$
 u_D=u_F\quad\text{if }D,F\text{ lie in the same }K\text{-orbit},
 \qquad x_{DE}=x_{ED},\qquad \sum_E x_{DE}=u_D .
$$

Impose $x_{DE}=0$ for unequal sizes or a marked comparison excluded by §2. Self-partners are allowed. Indeed in the true solution $u_D$ indicates that $D$ lies in $\Omega$ and $x_{DE}$ indicates $D^*=E$. For a proper extension $m=[G:K]$ we must have

$$
2\le m\le\lfloor |Z|/r\rfloor,\qquad
\sum_D |D|u_D=(m-1)r .
$$

Here $|Z|$ denotes the vertex count. Try every integer $m$ in this range. A $K$-orbit containing an activated suborbit must have size divisible by $r$, since $K_w\le G_w$ and $|G_w|=|K_v|$ there. Forbid activation otherwise.

We strengthen the test with moments, meaning counts of maps on partial assignments. Fix a constant $s\ge2$. For each partial injection $f$ of at most $s$ vertices use a nonnegative rational variable $y_f$. Its intended value for a proper extension is

$$
 y_f=\frac{|\{g\in G\setminus K:g\text{ extends }f\}|}{|A|}.
$$

The exclusion of $K$ is important. Both left and right multiplication by $K$ preserve the remaining maps. Require $y_\varnothing=(m-1)r$, equalities under left and right multiplication by the generators of $K$ and under inversion, and zero on color or adjacency mismatches. For $|f|<s$ and each unused source vertex $a$, require

$$
 y_f=\sum_{b\notin\operatorname{im}f}y_{f\cup\{a\mapsto b\}},
$$

and use the corresponding equation with a fixed unused target vertex. Set $y_{\{v\mapsto w\}}=0$ for $w\in O$, since any $g\in G$ taking $v$ into $O$ belongs to $K$. For $w\in D$ outside $O$ impose

$$
 y_{\{v\mapsto w\}}=u_D,\qquad
 y_{\{v\mapsto w,\ z\mapsto v\}}=\frac{x_{DE}}{|E|}\quad(z\in E).
$$

For the latter equality, when the partner is correct, a nonempty set of maps realizing the two pins is a coset of $A_z$, of size $|A|/|E|$. All maps in it are outside $K$.

In fact if $f$ includes $v\mapsto w$ for $w$ outside $O$, its nonzero value must be exactly

$$
 c_f=\frac{|K_{(\operatorname{dom}f)}|}{|A|}.
$$

Parentheses indicate pointwise stabilization. Indeed all extensions form a coset of the full pointwise stabilizer of the domain, and that group fixes $v$ so is known. Impose $y_f\le c_f$. When $v$ also lies in the image, force zero unless the source and target pointwise stabilizers have equal orders, and impose $y_f\le c_f x_{DE}$ when the two reciprocal pins belong to $f$. These bounds are linear because the orders are computed on the proposed table.

A useful stronger version tries, for each $D,E$, the additional equation $x_{DE}=1$ in a separate copy of the system. If infeasible, impose $x_{DE}=0$ globally for this $m$. Likewise for each $f$ with a prescribed outside image of $v$ try $y_f=c_f$, setting $y_f=0$ on failure. Repeat until no new zero is obtained. These tests are sound by the exact alternatives just proved. Any activated orbit or tuple in a true solution supplies a feasible solution to its own trial. The number of trials is polynomial for fixed $s$, since each productive round permanently removes at least one variable. The coefficients have polynomial bit length and feasibility is polynomial by [Khachiyan's linear programming theorem](https://www.sciencedirect.com/science/article/abs/pii/0041555380900610).

If every $m$ becomes infeasible, then $G=K$. No guessed rational solutions or choices of partners are part of the certificate. The true table need only make the omission tests fail. In particular, knowing that individual partner candidates exist in a relaxation does not require accepting them independently. For example, if two distinct suborbits activated together have just the same single possible partner, the two corresponding entries would both be one and violate the row sum at that partner.

### A prime test depending on the proposed index

One more option works separately at each $m$. For any prime $p\ge m$, let $R_p$ be the normal closure in $K$ of one Sylow $p$-subgroup of $K$. If $[G:K]=m$, then $R_p$ is normal in **$G$**. To see this let $G$ act on its $m$ cosets of $K$. The subgroup $K$ fixes one point, so each of its elements of $p$-power order acts trivially, since only $m-1$ points remain. These elements therefore lie in the core of $K$ in $G$. Conjugating any of them by any $g\in G$ gives another such element in $K$. They generate $R_p$ by Sylow conjugacy in $K$, proving the assertion. It works also at $p=m$.

Compute these subgroups for primes up to $|Z|$ by closing the Sylow generators under conjugation by generators of $K$. There are at most $\log_2|K|$ strict enlargements, and generating lists can be shortened after each. A true map preserves the sizes of the $R_p$-orbits on ordered tuples and whether two tuples lie in the same $R_p$-orbit. Use these as additional zero tests on $y_f$ whenever the tuples fit in its domain. The same holds for the subgroup generated by all the $R_p$ in question. At fixed tuple length these tests require only ordinary orbit calculations. Thus different proposed extension indices can impose different extra invariants without introducing any certificate choices.

## 4. The domain and the unique word

Fix the budget $B$, moment bound, deterministic test conventions and a polynomial-time rule for successive vertex pins. For instance take the vertices in label order. One may also use the proposed group at each step to choose the next vertex deterministically. For the definition of the domain run the following procedure with the **true** group of the input graph.

At each step use the current pinned graph $Z$, the current group $K$ fixing all earlier pins, and the chosen next vertex $v$. Require the test of §3 to exclude all proper extension indices. Mark $v$ individually and replace $K$ by $K_v$. The condition is success at every step. With the true group the marked comparisons in §1 are always negative because $w\notin Kv$. Hence the single-prime or branching bound need only succeed on the negative marked pairs used for exclusion.

For verification guess the canonical stabilizer-chain table of a subgroup of the source automorphism group. Check that its generators preserve the graph, reconstruct its table, and require equality with the guess. We use the polynomial-time group operations of [Targets, §3](../IsomorphismAndRestrictedCounts/Targets.md). The table consists of the least representatives for attainable point images at successive pointwise stabilizers in fixed order. It generates the group by successive coset decomposition and is uniquely determined by it. All other data, including any alternate pin orders, are computed from that table.

Use the proposed table to run the same tests. Their premise $K_v=G_v$ is needed only for the soundness proof, not to run them. At the end all vertices are pinned and the stabilizers are trivial. Working backwards, equality at the next step gives precisely $K_v=G_v$ at the current one. The exclusions in §3 force $G=K$. Thus the original group is full. In particular every successful table followed the same path as the true group, even for a table-dependent rule. Conversely success in the domain definition gives this single accepting table. Use canonical encodings and unique padding.

For positive comparison append a checked map $g$ from the source to the target. Require the least representative of $gK$ with $K$ the certified original group. All comparisons form this coset, so the positive input has exactly one accepting word. Its actual number of maps is $|K|$. The same verifier meets both acceptance restrictions.

## 5. Two-sided data and joint tests

For a two-sided domain use the graph with the two inputs as disjoint tagged parts and a separate marker adjacent to all vertices of each part. Give the markers the same new color, used nowhere else, and preserve the original colors on the two parts. Every automorphism either preserves the parts or exchanges them, including when a part is empty. Run the preceding group certificate on this graph. A swap exists precisely when some generator exchanges the markers. If there is no swap the comparison count is zero. Otherwise, with $h$ comparisons, there are $h^2$ elements of each orientation since the two maps can be chosen independently. The count is therefore $\sqrt{|K|/2}$. Conjoining the domain condition with either comparison answer or any polynomial-time test of the count gives a single accepting word on positives.

This certificate combines with other tests at two scales.

* At a pivot with the next stabilizer certified, one may also use the [reciprocal index exclusions](../ReciprocalComparison/Isolation.md). Their finite tests may be restricted to pairs and indices still possible by §3, since any actual extension survives both. One can also use any of the sound full-group tests on the residual graph, including the [Sylow normalizer test](../UniqueComparison/Graphs.md).
* At the whole-graph level run a fixed polynomial list of complete methods on the same proposed group, for instance several pin orders, the [simultaneous order bounds](../ReciprocalComparison/Orders.md) and the [compression test](../ReciprocalComparison/Graphs.md). Reconstruct their prescribed tables from the single table. Accept if any method certifies fullness. Each method by itself forces the same group. Hence recognition of this union of domains is unambiguous.

In particular the combined verifier covers the earlier domains and allows additional certificates using the two doubly pointed groups. No claim of strict separation between the domains is needed. The argument depends on using one common group for all tests. Independent guesses of which test to run could have created several accepting words.

## 6. One prime can suffice when the root test overflows

To compare the specific Sylow bounds, use a single initial vertex color, with no preliminary refinement except optional ordinary neighbor-count refinement. Take an odd prime $p\ge7$, put $a=(p+1)/2$ and let $Z$ be the disjoint union of a clique on $a$ vertices and a complete bipartite graph with two parts of size $a-1$. It has $n=3a-2$ vertices of degree $a-1$, so the initial color remains constant under that refinement. Its group is

$$
 S_a\times\big((S_{a-1}\times S_{a-1})\rtimes C_2\big).
$$

The two components have different sizes and the bipartition is unique up to exchange. Since $p=2a-1$ exceeds all three symmetric degrees, the Sylow $p$-subgroup is trivial. The [root Sylow orbit condition](../UniqueComparison/Graphs.md) would require $n!$ to be polynomially bounded, since the $n$ singleton roots have the same signature and $n\ge p$. This fails along the family for every fixed exponent.

Pin the clique first. While the pivot is in the clique, every outside pair $w,z$ being tested is in the bipartite component, since all earlier pins have their own colors. Each double marking therefore fixes a vertex of the bipartite component, ruling out the side exchange. At the first bipartite pivot all unpinned vertices are in its orbit, and at every subsequent step a side exchange is already impossible. Thus throughout the required marked comparisons the full groups are products of at most three symmetric groups on disjoint sets together with individually pinned vertices. We can discard pairs involving earlier pins immediately by their colors.

For any such product a Sylow $2$-subgroup has at most three unpinned orbits of any given size. In a symmetric factor of degree $l$, split $l$ by its binary expansion. On each block of size $2^j$ use the leaf action of the complete rooted binary tree group of height $j$. Its order is $2^{2^j-1}$, and the product has the full $2$-part of $l!$ since $\sum_{i\ge1}\lfloor l/2^i\rfloor$ is $l$ minus the number of binary ones. Sylow conjugacy permits this model. The central orbit tree of §2 splits such a block only by single binary levels. Indeed every invariant block in the leaf action is a prefix subtree, by independent actions in the two children of the shortest prefix spanning the block. The stabilizer of a parent centralizes the regular translations on the children by centrality of the series. The centralizer of a regular abelian action is itself abelian, whereas a split by two or more binary levels would permit noncommuting tree interchanges. Thus $d_i\le1$ at every level. Individual pin colors have multiplicity one. The bound in §2 is at most $3!n^2$ for each path.

Consequently the marked tests alone work with $B(n)=6n^2$ on this family. This separates the indicated numerical criteria. It makes no claim of difficulty for these graphs or of separation from every alternative refinement.
