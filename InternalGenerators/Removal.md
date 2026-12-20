# A calculus for internal generators and deletion

## What is being minimized?

Fix the representation, the allowed wiring rules and a finite menu of removable primitives. A generator certificate must exhibit a uniform polynomial-size construction, and a removal claim needs an upper bound on every remaining legal program. Here each generator is a table available for arbitrary reuse or an edge type available in every position allowed by its source and target. A program uses no outside evaluator for the missing instructions.

Use grades $0,1,2,\ldots,\infty$ for the graph classification, with positive finite levels alternating between existential-first odd and universal-first even depths, and infinity denoting unrestricted quantified compilation. These are structural certificates with matching completeness theorems. No separation of complexity classes is assumed.

## Exact factorization

For a resource inventory let:

* $L$ be the upward condition that some table or pair of tables has empty common preservation set.
* $D_j$ be the upward condition that some accepting walk visits repeatable letters in alternating order ending in E, of length at least $j$. A repeatable letter has a closed excursion at the visited vertex containing that letter. Connector letters need not be repeatable.
* $D_\infty$ require a reachable and co-reachable vertex with closed excursions of both kinds.

The [tables theorem](Tables.md) and [graph theorem](Graph.md) prove the exact structural test
$$
 \mathcal H_j=L\cap D_j,\qquad \mathcal H_\infty=L\cap D_\infty.
$$
In particular a mixed component permits alternating excursions of every length, and in its absence the finite component DAG bounds the length. For $j=1$ one productive E excursion suffices. A walk through a vertex can always splice in its excursions and proceed. This proves monotonicity without assuming a monotonicity theorem about complexity classes.

For each condition retain the inclusion-minimal enabling sets, called its frontier. Union of alternatives takes minimal union. Conjunction takes minimal pairwise unions of supports, since inventory is shared. Thus one can combine terminal obstructions with routing certificates even when a resource supplies multiple edges and tables. Replacing any primitive by a menu of implementations uses the same operations, provided every implementation respects the interface, has constant cost per occurrence and has no side effects at other ports. Otherwise the graph must include the extra interfaces.

For a finite algorithm, label each edge by the antichain of its alternatives. Use path closure with alternative union and shared conjunction, including the empty path on the diagonal. Closure can be computed by the usual intermediate-vertex recurrence since removing a repeated-vertex detour never increases required resources. For a closed excursion at $v$ through letter $a$, minimize over edges $u\xrightarrow{a}w$ the combined supports of $v\leadsto u$, the edge and $w\leadsto v$. For $D_\infty$ combine both at one vertex with access and exit. For finite $j$ join $j$ marked positions by path closure with access and exit, alternating backwards from E. Any longer qualifying sequence has such a suffix. This computes every minimal support including alternative implementations. Antichain output can be exponential.

## Removal and its cost

A deletion set destroys the level-$j$ certificate precisely when it hits every member of that frontier, restricting first to supports present in the original inventory. If any support survives, its compiler still works. If none survives, the graph and table upper bounds apply to the entire remaining language. An unremovable support makes deletion infeasible. These are exact claims about the classified architecture, without ruling out a collapse between the named complexity classes.

With disjoint table and edge costs the cheapest way to lose a grade is the cheaper of disabling the table condition and disabling the routing condition. The former needs just four weighted sums. The latter is NP-complete as a deletion decision problem already with unit costs on removable edges, even if the goal is to reach grade zero.

**Proof.** Reduce [vertex cover](https://www2.seas.gwu.edu/~simhaweb/champalg/tsp/papers/KarpOriginal.pdf) on a simple undirected graph. Give each vertex $v$ an input and output with one removable E edge from input to output. For each adjacency add fixed U edges from each output to the other input. A new start has transparent access to every input and all states accept. Keep one exact-one table fixed. If adjacent vertices both retain their E edges they form a mixed cycle. If no such pair survives, no directed cycle remains. The former gives grade infinity and the latter grade zero. Deleting the E edges at a vertex cover is therefore optimal. The decision is in NP by the finite tests. Even a single simple mixed directed cycle with one removable edge per step can require every one of arbitrarily many instructions for activation. This contrasts with the sharp two-table bound on the relation side.

## Synthesis and comparison

Any finite nested sequence of upward thresholds on a Boolean inventory, including a final unrestricted threshold, can be synthesized with a fixed complete table. For each minimal recipe at a positive finite level $j$, make a separate branch reached through one mandatory one-bit edge per resource in the recipe, each enabled by that resource. After this finite chain put $j$ singleton loops in alternating order ending in E, linked by transparent edges. Accept only at the far end. Use a mixed loop component for unrestricted recipes. Include a permanent ground branch. An incomplete chain contributes no accepted program. An enabled chain adds only bounded connector variables. Thus the graph test realizes exactly the requested thresholds. These are deliberately designed libraries.

If one complete-table graph has at least another's positive grade, the upper proof for the source and the compiler for the target give a uniform truth-preserving polynomial transformation for fixed graphs. At infinity use general quantified truth. For finite grades pad lower levels on the left. Map malformed programs to a fixed rejection. This is a decision-level simulation. A stronger literal substitution must preserve ports and allowed continuations. For instance replacing each edge by a typed path with the same fold and dummy binders and replacing each table by a conjunction of available tables without new variables preserves every enclosing prefix. Existential witnesses require a suitable final E scope and cannot be freely moved through U. Distinguishing these two forms of simulation prevents a missing edge from being mistaken for an impossibility of all reductions.
