# Definable families without given names

All transductions are ordinary vertex-set MSO with a fixed number of copies and unary parameters. A host class is universal if some such transduction produces all finite simple graphs. Let $P$ be a sort of points in a transduced structure and $\mathcal F$ a family of distinct subsets of $P$ given by a fixed MSO predicate on one set variable. These hypotheses give no vertex for a member. A simultaneous naming produces individual vertices in boundedly many tagged copies, one per specified member, and the incidence relation. The correct parameter choices must exist. All bounds refer to a fixed collection of instances.

## Weakly sparse families

**Theorem 1.** Assume nonuniversality. Suppose every $q$ distinct points lie together in at most $t$ members of $\mathcal F$, for fixed positive integers $q,t$. Then there is a constant $L$ such that the family of all members of size at least $L$ admits simultaneous naming. The incidence graph on these names and points has bounded treewidth. The abstract incidence graph including the smaller sets has bounded degeneracy.

This allows the intersection of two members to be arbitrarily large when $t\ge 2$. The [bounded intersection theorem](../SeeseOverlap/Overlap.md) is the case $t=1$.

**Proof.** Induct on $t$, allowing $t=0$, when no member has size at least $q$. For $t>0$ form the definable family of intersections of $t$ distinct members. Two different intersections share fewer than $q$ points. Indeed the union of their two witnessing lists has at least $t+1$ members. By the bounded intersection theorem, all intersections of size at least some fixed $a\ge q$ can therefore be named at once. Call these names anchors.

Associate to each original member $E$ the set of anchors whose intersections are contained in $E$. Call this its profile. Each anchor lies in at most $t$ profiles, counting even repetitions, since its intersection contains $q$ points. The family of distinct nonempty profiles is definable by quantifying the original member and checking the profile pointwise. By the [bounded point multiplicity lemma](../SeeseOverlap/Foundations.md) give each nonempty profile a vertex. It represents a group of between one and $t$ original members.

Join each group vertex to all points occurring in any member of its group. This definable bipartite graph excludes a fixed biclique. In fact, put $m=t(q-1)+1$. For any $m$ points adjacent to a group, some $q$ occur together in one of its members by pigeonhole. At most $t\binom mq$ groups can therefore see all $m$ points, as each original member belongs to only one group. By the [sparse graph lemma](../SeeseOverlap/Foundations.md) the union incidence has bounded treewidth and admits a bounded-outdegree orientation whose outgoing neighbors can be distinguished by unary colors. Consequently any fixed number of arbitrary subsets of its edges can be marked simultaneously by flags at tails, indexed by the color of the head.

Enumerate the members of each group in at most $t$ slots. Use a unary flag per slot on the group to mark occupation, and one edge subset per slot for membership in the corresponding set. This gives names for all members with nonempty profile. The enumeration does not have to be initially definable.

The remaining members form a definable family in the expansion. No $t$ distinct remaining members can meet in $a$ points since that would have given them a common anchor. The induction hypothesis with parameters $(a,t-1)$ gives names for all sufficiently large remaining members. Combining the two lists and filtering by size proves naming. Every transduction used above has fixed size once its predecessors have been chosen. The bound for a later application may depend on the earlier ones.

The named incidence graph still excludes a fixed biclique by the original hypothesis. Hence it has bounded treewidth. Adding vertices on the member side of degree less than $L$ preserves bounded degeneracy by eliminating them first. This proves the theorem.

The size threshold matters. On finite sets with no structure, all two-element subsets form a definable family with $q=2,t=1$. A bounded number of copies of the points cannot supply quadratically many distinct names. These inputs are nonuniversal since they have bounded clique-width, preserved by MSO transductions.

## A consequence for local orders and stable relations

**Theorem 2.** Consider a sequence of graphs whose clique-width tends to infinity. From each graph a fixed transduction supplies a point structure and a definable family as above with the same constants $q,t$. Suppose for every fixed $B$ all sufficiently late members of the sequence have no sets of sizes $1,\ldots,B$ in their families. Discard empty sets. Consider the following abstract structure on each instance.

* There are points, the nonempty sets, and occurrences $(E,p)$ for $p\in E$, with both projections.
* Each set carries a fixed finite list of relations on its own occurrences. Each list position gives either binary relations of uniformly bounded row Littlestone dimension, or partial orders with cover graphs excluding a fixed biclique. The local relations are given by fixed MSO formulas on the original instance using $E$ and the indicated points as arguments.
* Further unary colors are allowed. One may include global binary relations of the same two kinds if their tests are given by fixed MSO formulas on the represented arguments.

If a fixed MSO interpretation of these structures recovers the original graphs up to isomorphism, the graph class is universal. The conclusion also holds for families without any size restriction if individual names with incidence for all bounded-size members are available by transduction for each fixed size bound.

**Proof.** Suppose otherwise. Theorem 1 supplies the set vertices on a tail, or combine its names with the assumed additional names below its fixed threshold. Each incidence can be represented at the tail of its oriented edge by tagging a copy with its head color, as in the proof of Theorem 1. Hence both projections are available. There is no bound needed on the number of occurrences over any one point or set.

Use the local formulas to obtain the corresponding disjoint unions of relations, substituting a named set by its incidence neighborhood. A disjoint union of relations of row dimension at most $d$ has row dimension at most $d+1$. Indeed the positive branch of the first column query is confined to its component, where outside queries have constant negative answers. An extra all-zero row from an unused sort causes no problem. For partial orders, a disjoint union still has a cover graph excluding the same biclique. If desired use isolated elements outside the relevant sorts and the reflexive convention for equality. Each projection is a directed relation of outdegree at most one. Thus the [stable and ordered transfer theorem](../SeeseOverlap/Transfer.md) applies to the entire structure and contradicts nonuniversality. In the second variant the projection edges and any repeated names can be handled by separately tagging the two disjoint ranges of sizes. This proves the claim.

For example, one can simultaneously use a different linear order on each set, provided its local definition is supplied. These orders can disagree on overlaps. Testing which original pairs occur in increasing order somewhere then needs only quantification over occurrences and their projections.

## An alternative for stable set families

**Theorem 3.** Assume nonuniversality and uniformly bounded Littlestone dimension of $\mathcal F$, viewing its members as rows on $P$. There is a transduced dictionary of named subsets of $P$ with bounded point multiplicity, admitting a fixed MSO test on $(E,D)$ for a member $E$ and dictionary name $D$. For each member the test selects boundedly many names whose symmetric difference is exactly $E$. No sparse incidence assumption on $\mathcal F$ is needed.

**Proof.** Use the [dimension descent](../SeeseOverlap/Stable.md) with $F_0=\mathcal F$. Each higher family is a predicate on sets by quantifying the fixed list of predecessor sets and checking coordinatewise dissent and distinctness. The dimension drop and bounded-coordinate test bound are statements about the family of words itself. They require no names.

Run [elimination with bounded corrections](../SeeseOverlap/Controls.md). The only changes of representation are the following. The current word is an MSO set variable. Quantification over a level uses its predicate on sets. Each elimination step forms the family of nonempty supports of the transformed level, still a predicate on sets, with bounded point multiplicity by the test bound. Its names and all tests on them are therefore available just as in the original proof. During suppression the family of selections on the dictionary is again a predicate on sets by existentially choosing a word in the appropriate level. All choices of parameters are simultaneous for the family, independent of the input word. The levels are fixed in number.

After the last step, the distinct nonempty residuals also have bounded point multiplicity by the test bound at level zero. Give them individual names by the bounded point multiplicity lemma. Take the disjoint union of all level dictionaries and these residual names. Select each level's bounded list and the final residual when nonempty. The telescoping identity in the elimination proof gives the desired symmetric difference. This proves the theorem.

Theorem 3 provides short descriptions, while Theorem 1 supplies single vertices. The distinction is necessary even for the family of all pairs, whose dimension is at most two and for which the singleton dictionary suffices.
