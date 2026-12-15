# Tensor observations across arithmetic, coding and quantum information

A polynomial of degree below three is recorded at 25 field elements. One possible substitution raises the number of entries needed for recovery from three to five. In a pure quantum encoding that gives each coalition exactly its designated view, the same change raises the minimum dimension of the central register from **15,625 to 298,023,223,876,953,125**. The increase is in Hilbert-space dimension. Its logarithm gives the storage cost in qubits.

The [coded tables proof](CodedTables.md) explains both numbers. The argument uses the fact that any one entry might change while all others stay fixed. It applies even if no two errors can occur together.

## Six proofs

| Question | Result |
| --- | --- |
| [How much space does each site need?](ExactStorage.md) | A product of separately rounded square roots for pair messages, multiplied by the alphabet sizes of larger incident edges. Under a stated size condition, equality on graphs forces maximally entangled pairs. |
| [What does one corrupted entry cost?](CodedTables.md) | Sharp central dimensions for redundant linear codes before and after allowing one substitution. For Reed–Solomon tables the optimal dimensions and reading costs can be attained together. |
| [How many scalar probes recover a tree tensor?](TreeRecovery.md) | With genuine bond constraints, dimension plus one over sufficiently large finite fields, plus two per lie and one per erasure. The strict point-count lower bound works even in characteristic two over the smallest field. |
| [Which recovery prices can extension fields impose?](WitnessPrices.md) | One tensor prescribes delayed existence and an eventual adaptive recovery formula simultaneously at each fixed positive power. The same prices hold for quantum shares and for access through tensor isomorphism classes. |
| [Can tensor isomorphism implement a whole system of views?](StarObservations.md) | Every finite monotone partition system with a trivial empty view is realized by varying extension degree. A Fourier optimization gives the exact leading size for independent messages on an antichain in the directed star model. |
| [How hard is it to tell whether a query budget suffices?](QueryHierarchy.md) | For $d$ hidden bits and $ak<d$, insufficiency of $k$ binary contractions of the $a$th power can be complete for $2^{ak+1}$ changes of mind. A weighted version separates adaptive and fixed power schedules. |

## One decision problem in three representations

For a finite set of worlds, a question partitions the worlds by its replies. At a history keep the worlds consistent with the transcript. A leaf is valid exactly when their acceptable answer sets have a common member. At an internal node subtract the question price and require feasibility for each nonempty child. This recursion is exact by induction on finite trees. It is invariant under any invertible relabeling of the replies, including relabelings chosen separately for each question.

As a consequence, even the sharp computability levels in [Query hierarchy](QueryHierarchy.md) hold with either of two fixed observation devices. Fix $d,a,k$ in its range and the universal family constructed there. List all allowed binary contractions once. The vector of their replies for hidden $x$ is independent of the public program index because the sole public entry vanishes modulo two.

* Store the vector as pair labels on a quantum star with one free center. Each acquired leaf costs one. Pair measurements read the replies, and the transcript simulation in [Coded tables](CodedTables.md) rules out a cheaper exact quantum policy.
* Use the permutation construction in [Coded tables](CodedTables.md) with one prime per question. A paid observation is the isomorphism class at one of the designated extension degrees. It reveals precisely the corresponding reply.

For either device the encoded family and menu are fixed once $d,a$ are fixed. Only the required answer varies with the public program. Every budget is preserved in both directions. Hence the same completeness theorem holds even with these fixed finite devices. This conclusion concerns the mathematical existence of a successful policy per program. It does not give an algorithm producing one uniformly.

These are written proofs for independent review. The numerical induction in the storage proof was checked in Lean 4.33.0. The remaining proofs have no formal certification. No claim of priority or efficient implementation is made.
