# Exceptional tuples with several control bits

Use the Boolean edge model and delta exchange of [the arity-four theorem](Four.md). All local tables belong to a fixed finite library. We give an algorithm allowing arbitrary connections between an unbounded number of the following vertices, together with all coverable vertices and all vertices of arity at most four.

At one such vertex write $x$ for its core bits and $y$ for its control bits. Let $E$ be a nonempty even delta-matroid on a nonempty core. Every row with $x\in E$ is allowed, independently of $y$. Other allowed rows have the form
$$
                  x=z\in Z,\qquad y\in A_z,
$$
where every one-bit neighbor of each $z$ belongs to $E$. Thus the exceptional words have opposite parity to $E$. The tests $A_z$ may be different for every exceptional word. Each $A_z$ is a disjunction of signed literals of the controls, or the constantly true test. Empty tests can be discarded. Different exceptions can use opposite signs on the same bit. The number of control bits is arbitrary but fixed in each table.

**Theorem.** Feasibility and witness construction in this class take deterministic polynomial time. No bound on the number of exceptions in a solution is required.

These tables are delta-matroids. Between exceptional rows a requested core flip gives a regular row, and a requested control flip can accompany a core flip if the cores differ. For equal exceptional cores use exchange in the satisfying set of a clause. Indeed, if the requested flip destroys the last true literal, flip a second differing bit which makes a literal true at the target. From a regular row toward an exception, the controls are free. For a requested core flip with at least two core differences use even exchange toward the exceptional word with a different differing bit flipped. For just one core difference enter the exception, turning on a literal true at the target if necessary. From an exceptional row toward a regular row any core flip works, and a requested control change can accompany such a flip.

## 1. An auxiliary table

Write $N(E)$ for the words at Hamming distance one from $E$. The table with output bit $r$ given by
$$
      r=1:\ x\in E,\qquad r=0:\ x\in N(E)
$$
is an even delta-matroid. Wire a row of $E$ through coordinatewise binary addition modulo two with an error word. Require the error word together with $r$ to have exactly one selected bit. The addition tables are ternary parity relations. The assertion follows by composition. In particular the table is available to the base algorithm. A free $r$ allows $E\cup N(E)$.


## 2. What an unavailable regular row tells us

Separate all the indicated vertices into core and control parts. Keep the wires, using equality subdivisions to leave the severed ports distinct. Put the auxiliary table at each core. Initially leave all controls free. Later we may expose individual control bits as ground elements, complementing each as desired. Each physical control port is exposed at most once, with one chosen sign. The ground set consists of all $r_i$ and any oriented control bits introduced so far. Here and in the rest of the proof a marker means a ground element, either a core output or an exposed oriented control bit. The boundary supports generate an ordinary matroid by downward closure, as proved in [Section 2 of the arity-four theorem](Four.md). Reject if the initial network has no boundary word. Adding a control marker preserves all old possibilities since the newly exposed bit is unconstrained.

For an independent set $S$ not containing $r_i$, suppose $S+r_i$ is dependent. Throughout this proof an imposed set means that its bits are pinned to one and all others are free. Every realization of $S$ now has $r_i=0$. Call $z\in Z_i$ available if it occurs on core $i$ in such a realization.

**Invariance.** The available exceptional words are identical for every such $S$. Furthermore this list persists after any extension by new control markers of the stated kind, with arbitrary signs on the previously unexposed ports.

To prove the first assertion, expose the actual core $i$ in place of its auxiliary table. Keep all other markers exposed. The relation on these ports is a delta-matroid by composition. Starting with a witness for $z$, add a marker to $S$ while preserving independence. Exchange toward a witness of the enlarged requirements at the new marker. A second flip cannot alter any already imposed marker. It cannot touch the exposed core, since any one-bit change of $z$ admits $r_i=1$, contradicting dependence. Thus $z$ remains attainable. Extend to a basis, necessarily avoiding $r_i$.

Any two bases avoiding $r_i$ are linked by swaps through such bases, by basis exchange in the deletion. At each swap compare a witness of the old basis with a witness of the new one and exchange at the entering element. Again no change to the core is possible since the old basis would admit $r_i=1$ along with the entering element. A change of any other marker besides the leaving one is impossible since the boundary words of these bases are exactly their indicators. This proves transfer in both directions. Finally an old imposing set still forces $r_i$ off after adding markers and has exactly the old possibilities for $z$ since the new markers are unrestricted. Apply the first assertion again.

## 3. A repair lemma

For later use, if $u\in N(E)$ differs from $z\in Z$, some $d$ in their difference satisfies $u+d\in E$. Choose $h$ with $u+h\in E$. If $h$ is outside the difference, choose a differing $j$ and apply even exchange from $u+h$ toward $z+j$ at $h$. Its second flip gives the desired $d$.

In a genuine solution with as few exceptional vertices as possible, impose $r_i=1$ at all regular vertices of the construction. At each exceptional vertex preserve just one true literal of its actual test, or none for a constant test. Then no exceptional vertex can have $r_i=1$ under these requirements in the auxiliary network.

Here is the proof. Expose all originally exceptional cores without their auxiliary tables, retaining the imposed requirements elsewhere. This produces a delta-matroid $H$ containing the concatenation $z$ of the original exceptions. If the assertion fails there is a word $u$ of $H$ with each block in $E_i\cup N(E_i)$ and at least one block regular. Choose such a word nearest to $z$. If every remaining nonregular block agrees with $z$, the preserved literals give a genuine solution with fewer exceptions, a contradiction.

Otherwise choose a changed nonregular block and a differing bit $d$ making it regular by the preceding observation. Apply exchange in $H$ toward $z$ at $d$. After the first flip all blocks are allowed by the auxiliary tables and at least two are regular. If the exchange ends here, or its second flip leaves all blocks allowed, at least one regular block survives, contradicting minimal distance.

The only other possibility is that the second flip $e$ disturbed a block that was in $N(E_j)$, taking it outside both classes. Denote the block just before that flip by $v$. Since $e$ differed from $z_j$, the observation gives a differing bit $h$ with $v+h\in E_j$. Necessarily $h\ne e$, so $h$ still differs from $z_j$. In the current word of $H$ apply exchange toward $z$ at $h$. The first flip restores the block to $v+e+h\in N(E_j)$ and leaves at least two regular blocks. Exactly the preceding alternatives apply to the possible second flip. This cannot continue indefinitely since every completed exchange reduces Hamming distance. This proves the assertion.

## 4. Deciding which control values to expose

Call an element a coloop if it belongs to every basis. In the current matroid choose any unprocessed $r_i$ that is not a coloop. Find a basis avoiding it by greedily building a maximum independent set in its deletion. This basis forces $r_i$ off. Compute the list $L_i$ of available words from $Z_i$ by testing each core word in place of its auxiliary table with the basis imposed. Compute the disjunction of all tests $A_z$ for $z\in L_i$.

* An empty list gives the singleton clause $r_i$.
* If the disjunction is identically true, impose no clause for $i$.
* Otherwise expose exactly the signed control literals in the disjunction, removing duplicates. No port occurs in both signs, since that would give the previous case. Form a clause consisting of $r_i$ and these control literals.

Mark $i$ processed and repeat in the enlarged matroid. When no further choice exists, require $r_j$ alone at all unprocessed vertices. The clauses are disjoint. Test them by matroid intersection as in [the disjoint clause algorithm](Four.md#2-freeing-one-end-of-an-edge). All independence and realization queries concern the base library, the even auxiliary tables and pinned or free ends. Coloop tests are rank comparisons. There are at most as many processing steps as vertices.

**Necessity.** Fix a genuine solution with the minimum number of exceptions. At every processed exceptional vertex its actual word belongs to $L_i$. Otherwise take the first failure. For each earlier processed exceptional vertex with a nonconstant combined test, a true literal of the actual word's test is among the exposed elements. At earlier vertices with identically true combined test no control bits were exposed, so we may expose a true literal of the actual test if needed. Do the same at the current and all later exceptional vertices. These additional orientations never conflict with previous ones. In this extended matroid impose the regular markers and the chosen true literals. By Section 3 these requirements force the current $r_i$ off. The invariance of Section 2 therefore puts the actual word in $L_i$, a contradiction. In the final matroid the solution supplies representatives for all processed clauses. Add every remaining $r_j$ simultaneously since they are coloops. This gives a common independent selection.

**Sufficiency.** Choose an independent selection meeting all clauses, maximizing the number of regular markers selected. One can first find a transversal and then use weighted matroid intersection, giving priority to the number of clauses hit. For a vertex without a clause include the option of a private dummy element freely selectable in the matroid, in a two-element block with $r_i$. Dummies count as nonregular choices. Write $S$ for the actual selection with dummies removed.

Every unselected $r_i$ is forced off under $S$, since otherwise we could replace the corresponding choice by $r_i$. Obtain a realizing assignment and fix its actual control bits at every vertex. These additional pins amount to exposing new signed control ports for previously invisible bits and fixing old bits to their realized values. For each unselected $r_i$ choose a word $z_i\in L_i$ whose test is true at those values. This is possible by the definition of the selected clause or the identically true disjunction.

First, $z_i$ can be attained individually with **all** these control values fixed. Indeed it is available under $S$ by invariance. Retain the pins of $S$, expose core $i$ instead of its table, and also expose the remaining control bits in place of their free ends. Compare a witness for $z_i$ with the chosen realization. Use exchange toward the latter on any differing control bit. A second flip cannot touch $z_i$, as that would permit $r_i=1$ under $S$. The control vector can thus be matched without losing $z_i$.

Second, the chosen words can all be attained together. Suppose some have already been realized. Expose those core blocks and the next block $i$ without their tables, keeping all controls fixed. In this projected delta-matroid start with a witness for the previous choices. Its block $u_i$ is in $N(E_i)$. Compare with the individual witness for $z_i$. If $u_i\ne z_i$, take a differing coordinate making $u_i$ regular by Section 3. Exchange toward the individual witness. A single flip would allow $r_i=1$. A second flip in a previously fixed block would make that block regular too, again impossible since both tables could be restored and $S$ would still hold. Thus the second flip is in block $i$, which returns to $N(E_i)$ with strictly smaller distance to $z_i$. Repeat. This proves simultaneous attainment. Actual witnesses can be recovered by the base algorithm with the chosen core words pinned and the regular tables imposed.

## 5. A case with no preferred orientation

Take even parity on $a,b,d,e$ with a free bit $c$. Add the core singleton $d$ only when $c=1$ and the core singleton $e$ only when $c=0$. The control slices are incomparable. For each core bit there are forbidden odd triples both containing it and omitting it, showing that neither direction of that bit is always safe either. The face $e=0$ is the four-coordinate noncoverable example after renaming and twisting coordinates. Coverability would pass to that face by pinning, so these vertices are noncoverable. Arbitrary graphs of such vertices, including edges between a control and another vertex's core, satisfy the theorem.

This is an unbounded-arity sufficient class in the fixed-library sense. The full-neighbor hypothesis on the exceptional core words and the form of their tests are used in the proof.
