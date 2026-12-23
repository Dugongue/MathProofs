# Cancellation instead of successor closure

We give a second route to certifying counter computations in ordinary MSO. It allows dead ends at nonhalting states, including on paths from the start. We only need local cancellation of transition occurrences. In particular the logic need not choose one successor for every admitted tuple.

Use deterministic counter programs as in [the prefix test](Counters.md). A configuration consists of a control state and a tuple of vertex sets, one per register and a clock. Its numerical image uses cardinalities. Each transition is a legal machine step on sets. For a changed register add or delete one point, test zero by emptiness, leave all other registers unchanged, and add one new clock point. A transition is forbidden out of a halting state. Write $o$ for the start with all sets empty.

## The odd boundary test

Specify a finite multiset of transitions by an ordinary MSO predicate on source and target configurations and an additional witness. Distinct witnesses count separately. Witnesses are tuples of sets, individual vertices and tags of fixed arity. State choices and any finite tags can be expanded as finite disjunctions. Test that every occurrence obeys the indicated step.

A port at a configuration is an occurrence incident there, tagged by which end it uses. Require the following.

* At $o$ there are an odd number of ports.
* At every other nonhalting configuration there are an even number.
* There is no condition on the number at halting configurations.

Below we give ordinary tests sufficient for these two parity assertions. The assertions in isolation are mathematical conditions.

**Theorem.** Any finite instance passing these requirements certifies halting within the order of the graph. In fact if the true run has length $t$, the multiset contains an occurrence above each of its $t$ steps.

**Proof.** Map every configuration to its numerical image, retaining state, register sizes and clock size. Sum incident degrees modulo two over fibers of this map. The only odd nonhalting numerical vertex is the start. Extra set tuples with the same numerical image cause no change to this assertion.

All numerical transitions go from clock $j$ to clock $j+1$. At zero there are no incoming occurrences. Thus among nonhalting numerical vertices only the start has odd outgoing multiplicity. All its outgoing occurrences have the same target by determinism. If it does not halt at the next step, that target is the unique nonhalting vertex at level one with odd incoming multiplicity and hence with odd outgoing multiplicity. Induction gives the same statement at every step until halting. No outgoing transition exists beyond the full clock, so halting must occur. Each odd multiplicity is positive.

More generally one can work over any fixed field with signed weights, requiring outgoing minus incoming weight one at the start and zero at all other nonhalting configurations. Summing over numerical fibers proves the same assertion since all weights from one nonhalting numerical configuration go to the same next numerical configuration.

## Ordinary verification

One method marks a single exempt port at the start and pairs all other ports locally. Use a fixed formula with fresh parameters for each configuration and check that it gives a total fixed-point-free involution there after any exemption. The parameter choices may be made within universal quantifiers over the configuration sets. Pairs can be two arrivals or two departures. No fixed-point-free map is demanded at halting vertices.

A second method handles arbitrarily large solution spaces. Suppose a port is coded injectively by a bounded tuple of sets, with a supplied test giving exactly the port codes. Individuals can be encoded by singletons and tags by separate fixed indicator coordinates. Suppose at each configuration the set of port codes is a union of a fixed number of supplied sets of words, each empty or affine over the binary field. One can also allow different descriptions at each configuration by existentially choosing advice and **checking** coverage, reverse inclusion and the affine tests there.

Affineness for a nonempty piece is closure under $x+y+z$ for every triple in it. Translating by one member proves the equivalence with linearity. All intersections of pieces are empty or affine. Their sizes are odd precisely when they are singletons. Use the XOR of the singleton tests over all nonempty index subfamilies. This gives the union size modulo two because a point present in $j>0$ pieces occurs $2^j-1$ times in the sum. Every operation here is an ordinary MSO test. In particular a whole affine ambiguity with at least one free bit contributes zero, even without naming a free direction in advance.

One can first partition ports by finitely many tags and use either method separately, adding the resulting bits. For the signed version with weights $+1,-1$ it suffices to give, after exemption of one positive net port at the start, a locally verified bijection from positive to negative net ports. Reverse signs at targets.

The tests give ordinary sentences with rank bounded computably by the descriptions and the program. Parameters inside the local port tests are not quantified simultaneously over the family of configurations. Realizations for all halting programs at computably bounded cost therefore suffice for undecidability by [the growth argument](../SeeseGrowth/Counters.md). More generally a noncomputable lower growth of certified run lengths in this cost, in the sense of no computable majorant, suffices.

## A strict difference at the level of a proposed transition list

Use states $s,u,v,h$, start $s$ and halt $h$. Both $s,u$ jump to $v$, which jumps to $h$. Keep all registers zero. On two vertices $a,b$ use exactly the occurrences
$$
 (s,\varnothing)\to(v,\{a\}),\quad
 (u,\varnothing)\to(v,\{a\}),\quad
 (u,\varnothing)\to(v,\{b\}),\quad
 (v,\{b\})\to(h,\{a,b\}),
$$
displaying only the clock. The unique forward path from the start in this list stops at a nonhalting vertex. No successor-closed sublist containing the start exists. The odd boundary test succeeds by pairing at $u$ and at both copies of $v$. The numerical run has length two. This separates the tests on individual proposals, without claiming a separation of classes admitting some certificate of each kind.

## Direct use with approximate responses

Given any supplied possibly multivalued decoding of configurations, form a candidate occurrence predicate by locally choosing source and target answers, checking the step on the returned sets and any desired additional restrictions. One may count the underlying trials as witnesses, or discard them by existential projection and count distinct edges. These choices give different multisets and the port tests must be made on the chosen one. For instance the trials in [the pivot calculation](../SeeseGrowth/Pivots.md) can have different local checks at the two ends. No test of correctness of a guessed inverse is needed for soundness. The sufficient hypothesis now concerns incidence of the accepted trials, including their multiplicities. It has not been proved that arbitrary unbounded-width classes supply an odd start and complete cancellation elsewhere.
