# Neighborhoods cut into individually ordered stable pieces

A host is universal if an ordinary vertex-set MSO transduction with fixed finite copying and unary parameters produces all finite simple graphs. We work on selected outputs of a fixed such transduction. In particular the choices of parameters for a decomposition need only exist.

## Theorem

Let $V$ be a vertex sort and $\mathcal B$ a family of distinct subsets of $V$ given by a fixed MSO predicate on individual sets. Suppose $\mathcal B$ has bounded Littlestone dimension, treating members as words on $V$. For every vertex $v$ let a subfamily $\mathcal B_v$ and a strict linear order on that subfamily be given by fixed MSO formulas with $v$ as parameter. The order compares two **sets**. No names for the members or global order are required. Suppose every point belongs to at most $p$ members of $\mathcal B_v$ for some fixed $p$, separately for each $v$.

Define
$$
 R(v,x)=\sum_{E\in\mathcal B_v}[x\in E]\pmod 2.
$$

Allow any fixed finite number of these constructions on $V$, with different families and orders, and arbitrary unary colors. If an MSO transduction of the resulting relations and colors gives graphs of unbounded clique-width, the host is universal.

In particular this applies if each vertex neighborhood of an unbounded clique-width graph is partitioned into its own ordered list of pieces drawn from one stable family. The partitions can disagree at different vertices, and the same piece may occur in arbitrarily many lists. The theorem includes adjacency reconstructed by bounded Boolean combinations of such predicates.

## Proof

Assume nonuniversality. Use [the dictionary theorem](Extension.md) for $\mathcal B$. There are individual names $D$ for dictionary sets $S_D$, and each point lies in boundedly many of these sets, counting names. For each $E\in\mathcal B$ a definable set $A(E)$ of at most $b$ names satisfies
$$
 1_E=\sum_{D\in A(E)}1_{S_D}
$$
over the binary field. We use two details of the construction.

First, at every correction level each particular membership test $D\in A(E)$ depends on boundedly many bits of $E$, independently of $E$, and returns false on the empty word. Indeed the [unit tests](../SeeseOverlap/Parity.md) are bounded truth tables of bits of the current word, vanishing at zero. The [suppression operations](../SeeseOverlap/Controls.md) use boundedly many such tests and only delete selections. Each update queries only boundedly many selections at a given point by dictionary point multiplicity. These properties persist under fixed finite composition.

Second, the last residual name may require equality against an entire word. Nevertheless, if $D$ is such a name, fix any point in its nonempty support. For $D$ to be selected, the residual at that point must be one. This is again a bounded test vanishing at zero.

Consequently for every name there exists a set of at most $c$ input points which must be met by every member selecting that name, with $c$ uniform. These test sets are only used for counting. Each name is selected by at most $cp$ members of a given list $\mathcal B_v$. Thus the relation
$$
 T(v,D)=\sum_{E\in\mathcal B_v}[D\in A(E)]\pmod 2
$$
is ordinary MSO definable by bounded counting of distinct sets. Quantification over a fixed number of sets suffices.

### Parity on the active names

For a fixed $v$, assign each name satisfying $T(v,D)=1$ to the first member of $\mathcal B_v$ selecting it. This is a formula on $v,D$ and a set variable. Hence comparing the assigned members gives a definable total preorder on these names with classes of size at most $b$. We need no uniform tie breaking.

Given a subset $X$ of names, the parity of $X$ on the active names is definable. Mark by one existential set of names the classes where the inclusive prefix count is odd. Require the mark to be constant on classes. At the first class initialize by the parity of $X$ on that class. Between consecutive classes require a change exactly when the later class meets $X$ oddly. Class parity uses bounded counting. Read the mark at the last class, using zero if there are no classes. The set guessed in this formula can be quantified separately for each $v$. The relation $T$ is fixed independently of $X$.

### Recovery

On the tagged union of vertices and names take the relation $T$ directed from vertices to names and the relation $P(x,D)=[x\in S_D]$ in the same direction. Extend by zeros. Their joint binary linear map is MSO-testable by the preceding paragraph for $T$ and by bounded point multiplicity for $P$. This remains true for a fixed finite number of constructions. On the tagged structure recover
$$
 R(v,x)=\sum_{D:P(x,D)} T(v,D)\pmod 2
$$
by bounded counting. This identity follows by exchanging the two finite binary sums. The [one-direction parity theorem](../SeeseOneSided/Operators.md) gives universality, a contradiction.

## A sufficient condition using a common partition

Suppose $V$ has a definable partition into fibers $F$. For each directed neighborhood $N(v)$ assume the fibers meeting it are MSO-orderable with $v$ as a parameter. A single global order of fibers suffices. Assume the families
$$
 \{N(v)\cap F:v\in V\}
$$
have uniformly bounded Littlestone dimension $d$ separately on each fiber. The resulting relation satisfies the theorem.

Indeed take the family of all nonempty traces displayed above, over all fibers. This family is definable by quantifying $v$ and a fiber. Each trace determines its fiber by containment. The whole family has dimension at most $d+1$, since after a first positive answer all surviving traces are in the unique fiber of the queried point. The ordered lists of nonempty traces now partition the neighborhoods.

The same proof works for a definable cover of bounded point multiplicity, provided each vertex can order the pieces meeting its neighborhood. Choose an owner for every point by unary advice using the [bounded overlap naming and coloring lemma](../SeeseOverlap/Foundations.md). Each point can record its owner's color because overlapping pieces receive different colors. Restrict pieces to their owned points and ignore empty parts. Restriction cannot increase the dimension. The remaining orders are inherited from the original ones.

## Scope

The common partition criterion permits arbitrary instability across fibers. For example, cuts of a linearly ordered sequence of arbitrarily large fibers, with one arbitrary point added or deleted per fiber for each neighborhood, have within-fiber traces among the empty set, singletons, complements of singletons and the whole fiber. At the first queried point a positive answer retains at most one singleton and the complements omitting other points, plus the full set. At a different second point, the negative branch then has at most two words. Thus the dimension is bounded. Taking just the cuts already realizes arbitrarily long ladders.

The theorem requires an available order of the pieces in each list. It does not establish existence of such lists in every nonuniversal host.

## Unions and arbitrary predicates of the covering count

In the theorem we may replace parity by any predicate of the number of members in the list containing the point, with the same bound $p$. This includes ordinary union.

For a Boolean function $f$ on the counts from zero to $p$, choose binary coefficients so that
$$
 f(n)=\sum_{j=0}^p c_j\binom nj\pmod2.
$$
This is possible by triangular substitution with diagonal one. A constant contribution needs no lists. For fixed $j>0$ take the nonempty intersections of increasing $j$-tuples of members of the list. Keep an intersection just when an odd number of tuples give it. This test is definable since at a point in the intersection all participating members belong to a list of at most $p$ covering members, so at most $\binom pj$ tuples can give that nonempty intersection. Order the retained intersections by their first generating tuples in lexicographic order. Point multiplicity is at most $\binom pj$, and the binary sum of the new indicators realizes the binomial term.

For clarity, the family of all $j$-fold intersections has bounded Littlestone dimension. This is an instance of [closure under Boolean composition](https://proceedings.mlr.press/v125/alon20a/alon20a.pdf). A direct proof uses the tree bound cited in the [stable argument](../SeeseOverlap/Stable.md). A long ladder of intersections against points, with ones on and above the diagonal, would permit choosing one factor responsible for each zero below the diagonal. Color each pair of indices by the chosen factor for its lower triangular entry. Finite Ramsey gives a long homogeneous subladder on which that factor alone realizes the ladder, contradicting bounded dimension by median splits. Hence ladders are bounded, and the tree bound gives the claim. Apply the theorem separately to the finitely many terms and take their binary sum in the recovery interpretation.

## Removing the multiplicity bound

**Stronger theorem.** In the theorem at the start of this note remove the bound $p$ entirely. Instead of the binary sum, allow any relation such that $R(v,x)$ is MSO definable in the original host and has the same value on any two points agreeing on membership in every member of $\mathcal B_v$. In this formulation the order may even use extra unary parameters chosen separately for each $v$, provided the subfamily and $R$ are independent of those extra choices.

**Proof.** This includes union and all fixed threshold tests by quantification over individual sets. When list members also have individual vertex names it includes every regular language of the ordered membership bits, by marking the positions with the states of a finite automaton. Within the list for $v$, take all dictionary names $D$ selected by at least one list member. Call these names active. Order them by their first selecting member, obtaining a total preorder with classes of size at most $b$.

Make the graph of all dictionary names in which two different names are adjacent if their supports share a point. By bounded point multiplicity and the [small trace argument](../SeeseOverlap/Foundations.md) this graph has bounded degeneracy. Orient in a degeneracy order and use the [orientation encoding](../SeeseOverlap/Foundations.md) with unary advice. Every nonempty clique has a unique source, and the remaining members form a subset of its bounded list of outgoing neighbors. Thus all nonempty cliques have simultaneous names in a fixed number of tagged copies of their sources. Use tags for subsets of the outgoing colors, requiring all indicated colors to be present and the decoded set to be a clique. In particular there are only boundedly many names at any one source.

Include these relations on separate tagged sorts.

* From a point $x$ record all names containing it in their supports.
* From a clique name record all its members.
* From $v$ record its active names.
* From $v$ record each nonempty clique of active names for which some point $y$ has exactly that clique as its active incident names and $R(v,y)$ holds.
* By a unary color record whether some point with no active incident names satisfies $R(v,y)$.

All these relations are definable independently of the order. For the first two relations the outgoing lists have bounded size. For the third, the first selecting member preorder has bounded classes. For the fourth, use the preorder of the sources, which are active, and the fixed bound on clique names at a source. Thus all row parities are MSO-testable by the prefix argument above. In the local parameter version, existentially choose an order separately in each row parity test and verify it orders the specified list by quantification over individual sets. Every verified order computes the same parity.

Given $v,x$, intersect the active names at $v$ with the incident names at $x$. The result is empty or a clique. In the first case use the unary color. Otherwise consult the recorded relation on its unique clique name. This works because points giving the same intersection agree on membership in every list member, by the dictionary identity, and therefore have the same value of $R$. Apply [one-direction parity](../SeeseOneSided/Operators.md) as before.
