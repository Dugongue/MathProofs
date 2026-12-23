# Matching through an unnamed sequence of matrices

Fix a finite list of supplied binary predicates on a common finite domain, with their transposes and equality. A fixed number of tagged copies is permitted. The predicates have **one common assignment** of their parameters throughout a witness. A fixed number of different assignments can be included as separate predicates. External restrictions of rows and columns need no names.

**Theorem.** There is a single ordinary MSO matching test with a fixed number of extra unary parameters, independent of both $d$ and $s$, with the following property. For some finite threshold $N(s,d)$, if there are lists of $n\ge N(s,d)$ distinct points per list
$$
 L_0,L_1,\ldots,L_e,\qquad 1\le e\le d,
$$
with a nonsingular binary matrix of a listed predicate from each list to the next, then the test supplies a matching of size $s$ on restrictions of the two disjoint outer lists. Intermediate lists may overlap arbitrarily.

Consequently rank at least $N(s,d)$ in a product of at most $d$ restricted predicate matrices suffices. Expand a nonzero minor by Cauchy–Binet to obtain compatible nonsingular minors. The same reasoning works with arbitrary intermediate diagonal weights over an extension field. Coordinates in a common intermediate index set denote the same points at the two interfaces.

## Proof

Thin the lists successively. At one step order the surviving input signals as already arranged, initially arbitrarily. They have distinct rows on the entire next list by nonsingularity. For each ordered pair in increasing order choose a distinguishing column. By finite Ramsey on pairs and triples keep a long sequence with fixed endpoint bits and fixed bits strictly to the left and strictly to the right of a witnessing pair. Make disjoint successive pairs. If the exterior bits agree, retain the endpoint differing from them. If they differ, retain the endpoint agreeing with the right bit. In either case use the distinguishing column as the corresponding output signal. In the first case the resulting table is equality or its complement. In the second it is triangular up to complementation. The columns are distinct. Restrict the earlier lists correspondingly. Nonsingularity at the next step still gives distinct rows on the untouched next list.

After at most $d$ such steps, thin once more by singleton and pair Ramsey so that every predicate between every two lists depends only on comparison of signal indices. This includes equality. Keep $m=\max(s,3)$ interior signals and two extra signals at each end. These finite requirements, applied backwards, define a finite threshold. All previous nonconstant tables remain nonconstant. The threshold may be taken nondecreasing in both arguments.

Two lists are now identical pointwise or disjoint. Off-diagonal equality would force two different entries of one list to coincide, using three indices. Merge identical lists. Join two distinct lists when some predicate between them has a nonconstant comparison table. The two outer lists are connected, so take a shortest path between them. Between nonconsecutive lists on this path every predicate is constant. The path and its ordering are external.

Mark path vertices by their list position modulo four, interior status, and initial or final status. On every nonfinal list also mark the chosen outgoing predicate and table type. By complementation its table can be taken to be equality, a weak prefix or a strict prefix in each row. This uses only a fixed palette. We describe a uniform test for the next point of an interior signal.

* For equality, mark one spare row per such list, outside the interior. Compare the given interior row to marked spare rows of the same residue, predicate and mode on **interior** columns of the next residue. Its own spare gives a singleton difference at the desired column. Every eligible spare has constant trace on each interior column list, including its own target. On the intended list the given row has just one positive entry. As $m\ge3$, any singleton difference must therefore be exactly the intended one.
* For a prefix use **all** columns of the next residue. In the weak case seek a row of the same list residue and mode and predicate whose trace drops a single positive column and changes nothing else. In the strict case seek a row adding a single column. The preceding or following signal in the same list works. A row from a different list of the same residue is constant on the intended target list by shortestness. The given row has at least two bits of each kind there, ruling out that comparison. Within the list, the singleton operation selects precisely the desired index.

In both tests only the immediate successor among next-residue lists can have nonconstant entries from the source list. The predecessor has a different residue. Thus other lists do not interfere with the within-list comparisons. The test gives directed edges on the interior signals. Directed reachability between the marked first and last lists is ordinary MSO, by quantifying over sets closed under these edges. Restrict to $s$ pairs. $\square$

The number of predicates is fixed even when the length of the witness varies with the requested matching size. The required rank can grow very rapidly with that length. The theorem does not assert that an arbitrary sequence of nonsingular matrices of increasing dimension can be followed through an arbitrary increasing number of steps.
