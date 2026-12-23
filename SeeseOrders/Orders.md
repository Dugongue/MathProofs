# Gluing ordered pieces with stable families of equal traces

Use ordinary vertex-set MSO transductions with finitely many copies and unary parameters. A host is universal if it transduces every finite simple graph. We show that the parts of a matrix which distinguish columns can be ordered locally, even when their induced equivalences on the columns have unboundedly many classes and complicated overlaps.

**Theorem.** Suppose a fixed transduction yields bipartite matrices $M$ of unbounded clique-width with row side $R$ and column side $A$. Assume the following on these instances.

1. A fixed MSO predicate on sets, with parameters allowed, gives a cover of $R$ by distinct nonempty pieces $P$ of bounded point multiplicity.
2. The matrices $M[P,A]$ have uniformly bounded clique-width.
3. For each $P$, collect the classes of columns giving the same nonzero word on $P$. The family of all such classes, taken as subsets of $A$ over all pieces of this matrix, has uniformly bounded Littlestone dimension.

Then the host is universal. In item 2 one may instead require that each $P$ can be linearly ordered by a fixed MSO formula with parameters chosen individually for that piece. There is no length bound or common ordering. Item 3 refers to membership in entire classes, not to the entries of $M$.

Compare [stable and ordered modelizations](https://arxiv.org/abs/2505.00594). In this criterion the stable relation may initially have unnamed sets on one side. Compare also [laminar groups](../SeeseBranching/Contacts.md), where long inclusion chains are allowed. Here neither laminarity nor bounded intersection sizes are required. The theorem does not assert the existence of a cover of the stated kind on arbitrary inputs.

## A representation for unnamed stable families

Work under nonuniversality. Let a fixed MSO predicate give a family $\mathcal Q$ of distinct subsets of a named point set $A$ with uniformly bounded Littlestone dimension. The points and sets may use an earlier transduction. There is an MSO-transduced sort of names $D$ with associated supports $S_D\subseteq A$ and a test $f_D$ of subsets of $A$, with all the following properties for a fixed bound $b$.

* Every point belongs to at most $b$ supports, counting names.
* Each $f_D$ is a Boolean test of at most $b$ fixed positions in $A$ and vanishes on the empty set. The positions may depend on the name and the advice, independently of the tested set.
* Each $Q\in\mathcal Q$ passes at most $b$ tests, and
$$
 1_Q=\sum_{D:f_D(Q)=1}1_{S_D}
$$
over the binary field.

The membership and test predicates are available by MSO. We only require the existence of the bounded lists of positions for each test.

To prove this, apply the [dimension descent and test bound](../SeeseOverlap/Stable.md) to the family of words $1_Q$. At level zero quantify a set satisfying the family predicate instead of a row vertex. At every higher level quantify a fixed tuple of such sets for the leaves of a defining tree, evaluating each majority at an individual point and testing equality extensionally. Thus all family predicates needed in [elimination](../SeeseOverlap/Parity.md) and [suppression](../SeeseOverlap/Controls.md) remain MSO predicates. The Ramsey and dimension arguments use only distinct words. Suppression requires names only for its dictionary and for its large intersections, obtained from predicates on individual sets. No step to this point ever guesses an arbitrary collection of words by a unary parameter.

Use one name per dictionary support at each step and take the final suppressed unit tests there. They have the required properties by the bounded-coordinate invariant, including vanishing on zero. The telescoping identity still has a residual $T(1_Q)$, every bit of which is a bounded-coordinate Boolean test vanishing on zero. The dimension test bound at level zero implies that each actual column is in the residual support of only boundedly many distinct words. The nonempty residual supports are therefore simultaneously nameable by the [bounded multiplicity lemma](../SeeseOverlap/Foundations.md). Give each distinct residual support one further name. Use positive witnesses against nonsupersets and inversion on inclusion exactly as in the dictionary construction in [elimination](../SeeseOverlap/Parity.md). Each support needs one initial point and at most one point of its own against each other incident support not containing it. Intersecting supports admit a bounded proper coloring by bounded point multiplicity and the same naming lemma. Thus the lists are stored by unary marks per position and color. The resulting conjunction at a support is one on precisely its supersets among residual inputs. Invert by summing over strict supersets recursively in decreasing order of inclusion. There are boundedly many supersets because every support is nonempty and point multiplicity is bounded. This gives the unit tests on residual inputs and genuinely bounded-coordinate tests everywhere. The residual contributes at most one additional name per word and the identity follows.

## Sparse contacts

Apply the representation to the family in item 3. Give names to the pieces and a bounded coloring making like-colored pieces disjoint, by [bounded multiplicity](../SeeseOverlap/Foundations.md). Join $P$ to $D$ if some class $Q$ of $P$ passes $f_D$. This is MSO-definable by a representative column. For fixed $P,D$ at most $b$ classes of $P$ pass, since the classes are disjoint and each passing class contains a tested point.

The contact graph excludes a fixed biclique. Otherwise restrict to arbitrarily large rectangles with disjoint pieces. Fix $m$ of those pieces. For each common name and each retained piece choose a passing class. On enumerating the test positions of that name, give this cell the index of one position in the chosen class, a color from a palette of size $b$. We can ensure as many names as desired have the same vector of colors on the $m$ pieces by starting with sufficiently many names. Keep at least $m/b$ pieces using one common index. For every retained name its point at that index now lies in the chosen class in every retained piece. On any one piece each class passes at most $b$ tests. Greedily retain arbitrarily many names whose chosen classes are distinct on every retained piece, discarding at most $mb$ names at each choice. The corresponding points are common columns with pairwise distinct patterns on each retained piece. Letting $m$ grow contradicts the [common-column lemma](../SeeseBranching/Contacts.md).

## Recovering the matrix

Define the binary entry $L_P(r,D)$ for $r\in P$ as the sum of the bits at $r$ in the patterns of the passing classes of $P$ for $D$. The number of summands is bounded, so this is an MSO predicate by choosing representatives of precisely these distinct classes. For each $r\in P$ and $a\in A$ we have
$$
 M(r,a)=\sum_{D:a\in S_D} L_P(r,D).
$$
Indeed, expand the right side by classes and use the indicator identity. Only the class containing $a$ can contribute, and a column of zero pattern contributes nothing.

For any single piece, the graph of $L_P$ on $P$ and all names has bounded clique-width. Mark the piece and select one representative column per nonzero pattern by unary advice. On these representatives and $P$ the input graph has bounded clique-width by item 2. Link each name to the representatives of its passing classes. This relation has degree at most $b$ on each shore and hence bounded clique-width under nonuniversality by the [sparse graph lemma](../SeeseOverlap/Foundations.md). Both graphs occur together by transduction with suitable parameters. By the [joint width theorem](../SeeseOneSided/Covers.md) their joint structure, including unary tags, has bounded clique-width. The bounded sum giving $L_P$ is an interpretation in this structure.

Orient contacts with bounded outdegree by the sparse graph lemma. For each piece take its row vertices, its piece name and the dictionary names directed toward that piece. These domains have bounded overlap and are distinct. Use the restriction of $L_P$ on each domain, adding an edge from the piece name to every row in the piece and every dictionary name directed toward it. This preserves the local width bound by adding a single vertex. For the other contacts add an auxiliary directed edge from a row to a dictionary name whenever the row is in a piece directed toward that name and the bit in $L_P$ is one. This edge alone would lose the identity of the piece if rows occur several times. Instead first split the rows into copies by the bounded piece coloring, one copy per incident piece. The corresponding row has bounded outdegree in the auxiliary relation and its matching back to the original has outdegree one. Use the same copies in the local domains. Finally the support incidence from columns to dictionary names has bounded outdegree.

The [cover theorem with auxiliary relations](../SeeseOneSided/Covers.md) now applies, adding singleton domains for unused vertices if necessary. The local and auxiliary edges recover each $L_P$ row on its copy. The displayed sum uses boundedly many names and recovers the original entry on any copy. This contradicts unbounded clique-width.

If the pieces are individually orderable instead, select one piece and its parameters at a time. Direct its incidence from columns toward rows. For an arbitrary marked subset of rows, the parity on each column neighborhood is MSO-testable by alternating bits in the induced order, with fresh quantified sets for each column. This tests the whole binary map. The [one-sided operator theorem](../SeeseOneSided/Operators.md) implies item 2 under nonuniversality. Thus the same conclusion holds.
