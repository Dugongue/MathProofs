# From finite communication to analytic completeness on a fixed graph

Consider a nonempty simple graph with computable vertex set in the natural numbers and a total algorithm returning the complete finite neighbor list at each vertex. Each edge is a wire carrying either one bit or one natural number, with type computable from the edge. Call the latter wires **open**. The input is a program enumerating forbidden local configurations. Each record forbids one tuple of incident values at one vertex, using increasing neighbor order. Ignore malformed records. Acceptance means the existence of a single simultaneous assignment avoiding every prohibition. The assignment need not be computable.

This is a machine with parallel guesses and indefinitely many finite checks. Its **index problem** asks which programs accept. All completeness statements use computable many-one reductions, for a fixed typed graph.

## Four exact machine types

| Open subgraph | Index problem | Equivalent acceptance test |
|---|---|---|
| No open wires | $\Pi^0_1$-complete | Every finite stage passes |
| Finitely many, at least one | $\Sigma^0_2$-complete | Some finite certificate passes every stage |
| Infinitely many, all components finite | $\Pi^0_3$-complete | Every demand has a finite certificate passing every stage |
| An infinite connected component | $\Sigma^1_1$-complete | A computable tree on the naturals has an infinite branch |

Components in this table use **only** open edges. No effective bound on finite component sizes is needed. For an additional decidable type, a finite graph of binary wires with a given finite list of prohibitions is decided by exhaustive search. The enumeration convention is essential to the first row.

**Compact coordinates.** With only bits, a finite prefix of the enumeration involves finitely many wires and can be checked by exhaustive search. Compactness of binary assignments shows these checks suffice. Equivalently, take a finitely branching tree of compatible restrictions to increasing finite sets of coordinates. Nonhalting reduces to this test by forbidding all tuples at one vertex if the machine halts. With a positive finite number of open wires, existentially choose their values first. For this fixed graph their list can be hardwired. Conversely implement any $\exists m\,\forall s\,R(e,m,s)$ with computable matrix by choosing a single open wire and forbidding value $m$ there upon finding a failed test. A partial prohibition is implemented by enumerating all its local completions in parallel.

**Finite open components.** Include isolated vertices as singleton components. From any vertex a breadth-first search in open edges terminates with its complete component. This search requires no uniform time bound. For each component, its finite set of incident bit wires is its boundary, including bit edges that return to the same component. A boundary assignment is allowed if some tuple of internal open values avoids every prohibition there. This is a $\Sigma^0_2$ condition. Existence of compatible assignments for a finite list of components is still $\Sigma^0_2$, using one shared tuple on their bit wires. Demand this for every finite list. For each component its allowed boundary assignments form a closed cylinder on the space of all bit assignments, regardless of how hard membership is. Compactness gives common bits, after which a least coded witnessing tuple can be chosen separately for each component. This proves the $\Pi^0_3$ upper bound.

For hardness, enumerate distinct open wires effectively. On wire $i$ require its value $m$ to satisfy $\forall s\,R(e,i,m,s)$. These independent conditions realize every $\forall i\,\exists m\,\forall s$ test. They work even on an open matching.

**Infinite open component.** A simultaneous assignment is a function on wire codes subject to arithmetical checks, giving the analytic upper bound. Fix a root in an infinite open component. Enumerate a breadth-first spanning tree, with one incoming tree edge for each discovered nonroot vertex. Given a computable tree $T$ of finite sequences of naturals, require that the incoming edge at depth $k$ carry a code of a length-$k$ node of $T$. At each nonroot vertex require the outgoing tree edges to extend its incoming sequence. All violations can be enumerated by dovetailing the local checks as the spanning tree grows. No test for eventual nondiscovery is involved.

An infinite path in $T$ supplies a solution by its successive prefixes. Conversely the locally finite infinite spanning tree has an infinite ray, whose labels give a path in $T$. A computable ray is unnecessary. For completeness of this source problem, a lightface analytic predicate starts with an existential function followed by an arithmetical matrix. Put the matrix in prenex form and encode witnesses for existential number quantifiers as functions of preceding universal numbers. Combining all these functions gives $\exists F\,\forall i\,P(e,F,i)$ with a total oracle test. For a finite candidate prefix of length $k$, reject if one of the first $k$ tests fails within $k$ steps using only available values. Failures persist on extension. An infinite branch is exactly a function passing all tests.

**Restrictions.** If a computable subset of open edges is changed to bit edges, compile a program back to the original network by forbidding every value above one there and copying the valid prohibitions. The solution sets agree literally. Successive restrictions compose by union of prohibitions. Thus an edge budget changes both the machine and its represented problem by the same local operation.

## Which entire phase diagrams occur?

Fix $d\ge1$ and boxes $a\in D=(\mathbb N\cup\{\infty\})^d$ ordered coordinatewise, with zero allowed. An edge is permanently binary or has a computable finite cost vector $q$ and is open precisely for $q\le a$. Let $E,M,I$ be the boxes with at least one open edge, infinitely many open edges, and an infinite open component, respectively.

**Realization theorem.** The exact possible triples are nested upward sets
$$
 I\subseteq M\subseteq E
$$
with the following effective descriptions.

* $E$ is a computably enumerable union of principal upsets of finite vectors.
* $M$ is $\Pi^0_2$.
* $I$ is $\Sigma^0_2$.

Every such triple is realized on the **same connected tree of maximum degree three**, a one-way infinite spine with a separate one-way infinite tooth at every vertex. All spine edges are permanently binary. The transformation is uniform on presentations satisfying the hypotheses. There is no requirement to decide those hypotheses.

Necessity for $E$ and $M$ follows by enumerating edges and testing whether arbitrarily many distinct ones open. For $I$, some root must have an open ball of radius $r$ containing at least $r+1$ vertices for every $r$. Finite balls are computable.

### Synchronizing the three tests

Write
$$
 M(b)\iff\forall u\,\exists v\,R(b,u,v),\qquad
 I(a)\iff\exists z\,\forall s\,P(a,z,s)
$$
with computable predicates. Enumerate boxes $a_0,a_1,\ldots$ by increasing maximum finite coordinate, using zero if none. Thus every finite coordinate of $a_i$ is at most $i$. At level $k$ and finite $q$ with coordinates at most $k$ use the following semidecision $H(k,q)$.

1. Wait for an enumerated generator of $E$ below or equal to $q$.
2. For each $i<k$ with $q\le a_i$ and every $u\le k$, wait for some $v$ satisfying $R(a_i,u,v)$.

At any $b\notin M$, all sufficiently high levels fail for **every** $q\le b$, by the index of $b$ and one failed universal test. At $a\in M$, put $q_k(a)=\min(a,k)$ coordinatewise. For all sufficiently large $k$, $H(k,q_k(a))$ succeeds. Indeed $E(a)$ supplies a finite generator and for $i<k$ any $a_i$ above $q_k(a)$ must dominate $a$, since its finite coordinates are strictly less than $k$.

Split the teeth computably into three groups.

**First group.** Enumerate generators of $E$, retaining a generator only if no earlier retained one is below or equal to it. Only finitely many are retained by Dickson's lemma (successively pass to infinite nondecreasing subsequences in each coordinate). Give each retained emission an isolated first tooth edge at its cost. Use one tooth per computation step with at most one emission per step, so the labeling is computable even when the last emission cannot be recognized. These edges realize $E$ and never make infinitely many open edges.

**Second group.** Dovetail the tests $H(k,q)$ for all eligible pairs, emitting an isolated edge of cost $q$ once per success, again indexed by emission step. There are only finitely many pairs per level. The two properties of $H$ give infinitely many open edges exactly in $M$. Every activation lies in $E$.

**Third group.** Index teeth by $(i,z,p)$, where $p$ is a possible computation step of the generator enumeration. If no generator $g\le a_i$ was emitted at that step, leave the tooth permanently binary. Otherwise set
$$
 k_0=1+\max(i,z,p,\max_j g_j,\text{all finite coordinates of }a_i).
$$
For its successive edges use levels $k=k_0,k_0+1,\ldots$. At level $k$ first check $P(a_i,z,s)$ for every $s\le k$. If any check fails, use a permanent bit. Otherwise race $H(k,q_k(a_i))$ against the search for any failed $P(a_i,z,s)$. Give the edge cost $q_k(a_i)$ if the first search wins and make it permanently binary otherwise, resolving ties in favor of failure.

This algorithm is total. A false witness eventually fails. A true witness gives $I(a_i)$, hence $M(a_i)$, and the specified generator guarantees the first test of $H$ already at $k_0$. The second test succeeds by the same coordinate argument as above. Thus a true witness with a valid generator produces an entire open tooth at $a_i$. A false witness produces only finitely many potentially open edges. An infinite open component must lie on a tooth with a true witness, and its unbounded levels force the box to dominate $a_i$. This realizes exactly $I$ by upward closure.

Finally only finitely many third-group edges occur at any one level, because $k_0$ exceeds all three indices. Each potential opening has passed $H$, so the third group adds no unintended boxes to $E$ or $M$. This completes the simultaneous construction.

## A classifier for the classifier

Even for the comb with a computable binary type map and no varying box, detecting the analytic case is $\Sigma^0_2$-complete on the promise of a total presentation. For $\exists z\,\forall s\,P(e,z,s)$, make tooth $z$ open through edge $k$ exactly while all tests up to $k$ pass. Balls give the upper bound. Infinite edge count is $\Pi^0_2$-complete by putting an isolated open edge at each step when a new integer enters an enumerated set. Infinitude realizes any $\forall u\,\exists v\,R(e,u,v)$ by enumerating $k$ once all $u<k$ have witnesses. Nonemptiness is $\Sigma^0_1$-complete by a single isolated emission at halting. Thus the complete four-way classifier has precisely the Turing degree of the second jump, despite only two signal alphabets and degree three.

For comparison, on a one-dimensional budget the costs $1,2,\ldots$ on successive edges of one tooth give finite open segments at finite positive caps and analytic completeness at infinity. Making the same edges isolated instead gives identical edge counts at **every** cap but only $\Pi^0_3$-completeness at infinity. The distinguishing resource here is connected transmission of unbounded values.

## Background

For computable graph problems and their arithmetical classifications see [Gasarch and Guimarães, Binary Search and Recursive Graph Problems](https://www.cs.umd.edu/~gasarch/papers/binary.pdf) and [Gasarch and Hirst, Reverse Mathematics and Recursive Graph Theory](https://arxiv.org/abs/math/9404206). For analytic hardness through infinite local arrangements see [Harel, Recurring Dominoes](https://weizmann.elsevierpure.com/en/publications/recurring-dominoes-making-the-highly-undecidable-highly-understan-2/). The programs here may enumerate different prohibitions at different vertices. Finite constraint instances over a fixed infinite domain, and tilings with a fixed finite alphabet and a recurrence condition, have different input and acceptance conventions.
