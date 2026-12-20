# How much alternation survives a deletion?

Fix a finite directed graph with a start state and accepting states. An edge wraps a subprogram with a one-bit existential fold E, a one-bit universal fold U, or a transparent type conversion. Read paths from outside to inside, ignoring transparent edges. Require the prefix word to be accepted, with a distinct bound variable per letter. Variables may be unused. The matrix is a conjunction of [library tables](Tables.md). Invalid programs are rejected. Neither the path nor a graph state is part of the computation's input data beyond the word itself. This model allows arbitrary terminal wiring and no unconstrained negation of folded results.

**Theorem.** The following finite test classifies the truth language of every fixed graph and every subgraph, without a promise about the intended parse.

1. If the terminal library has a common preserving operation, the language is in P for every graph.
2. Otherwise discard states off accepting paths. In each strongly connected component mark the nontransparent letters on internal edges. If any component has both letters, the language is PSPACE-complete.
3. Otherwise consider paths in the acyclic component graph. Read the singleton marks, omit empty marks and merge consecutive equal letters. Drop a final U if present. Let $d$ be the maximum remaining length, zero if there is no such path. At $d=0$ the problem is in P. Positive odd $d$ gives $\Sigma_d^P$-completeness and positive even $d$ gives $\Pi_d^P$-completeness.

The graph is fixed before measuring input complexity. Its size may depend on the chosen library. A deterministic classifier can use reachability and a longest alternating subsequence ending in E on the component DAG. No exponential list of paths is needed to compute $d$.

## Upper bound

Find an accepting run by reachability on pairs of states and word positions. The number of intercomponent letters along it is bounded by the number of states. Call them connectors. Every other letter lies in a monochrome component in case 3.

Replace each connector quantifier by the AND or OR of its two constant substitutions in the suffix. This duplicates the suffix only a constant number of times. Move equal remaining prefixes in the two copies into a common prefix, renaming their bound variables apart. For example, two independent subformulas joined by either AND or OR and both starting with the same quantifier may be combined using one block of that quantifier on both disjoint sets of bits. This follows by distributing the quantifier on one set past a formula independent of it, over a nonempty domain. Repeat under each fixed assignment of outer bits. The result has the monochrome prefix with at most a constant-factor increase in width.

Expand each fixed table by its forbidden tuples to constant-width CNF. Distributing the bounded number of connector disjunctions over conjunctions keeps polynomial size and constant clause width. Now eliminate a trailing universal block. Universal quantification distributes over conjunction, and in each nontautological clause all literals from that block can be deleted since the adversary can make them false simultaneously. Remove tautologies first. This explains why a final U by itself does not buy a full level.

The remaining block pattern is obtained by skipping unused components, coalescing equal letters and ending in E. Its length is at most $d$, since it is an alternating subsequence ending in E. Pad on the left by unused alternating blocks to reach the maximal pattern. This gives the asserted upper bound including the case of no blocks. In case 2 depth-first evaluation uses polynomial space.

## Matching compilers

When a component has both letters, fix a vertex and closed walks through one edge of each kind, returning to that vertex. A path to the vertex, one chosen walk for each desired quantifier, and a path to acceptance realize any desired word as a subsequence, with linear overhead. Use unwanted letters as dummy binders. The complete terminal library expresses every signed clause with constant-size existential gadgets by [the projection proof](Tables.md). Encode a polynomial-time verifier by its circuit constraints and put all gate and table witnesses in a last E block. For unrestricted quantified truth one may append that block. This proves PSPACE-hardness.

In the acyclic case choose a path realizing $d$. Inside each selected marked component repeat a closed walk containing its letter as many times as the corresponding block requires, using strong connectivity to enter and exit. All other letters are dummy. The desired alternating prefix ends existentially, so verifier witnesses merge into its last block. This reduces the standard complete problem at depth $d$ and proves the lower bound.

## A and B as individual internal instructions

Use states $p,r,q,s$ with start $p$ and accepting states $p,q,s$. The following edges are permanent.

| From | To | Operation |
|---|---|---|
| $p$ | $r$ | transparent |
| $q$ | $r$ | transparent |
| $q$ | $q$ | U |
| $q$ | $s$ | E |
| $s$ | $s$ | E |

Instruction **A** is the single E edge $r\to p$. Instruction **B** is the single U edge $p\to q$. With a complete terminal library the graph test gives:

| Retained | Repeatable structure | Classification |
|---|---|---|
| Neither | Ground evaluation | P |
| A | An existential loop | NP-complete |
| B | A universal loop followed by an existential response loop | $\Pi_2^P$-complete |
| Both | A mutually reachable U and E loop | PSPACE-complete |

An E response from $q$ through $s$ can never return to $p$. A changes this by permitting an existential result with a continuation back at $p$. B opens access to the universal component. The two instructions can feed each other. With only B, adding a dummy universal variable still permits existential search. Thus deleting A removes a **return route**, not all ways of expressing existential search.

If typing is removed and the only instructions are arbitrarily repeatable E and U, their singleton fragments instead give NP and P for this conjunctive matrix. With a free general circuit as terminal predicate the universal-only fragment would give coNP. Neither a raw count of instructions nor their names alone determines a complexity diagram.
