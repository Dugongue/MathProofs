# Braid lifts and determinant identities

| Result | Verification |
| --- | --- |
| [Ardonne's Ising Pfaffian identity](ArdonnePfaffianIdentity.md) | Complete signed-matching proof for all even sizes. |
| [Amdeberhan's staircase binomial determinants](StaircaseBinomialDeterminants.md) | Complete proofs of both identities and weighted extensions. The second unweighted identity appears in Di Francesco, §3.2. |
| [Combining two quadratic determinants](QuadraticBlockDeterminants.md) | Complete construction over every commutative ring. The [polynomial instance](QuadraticBlockDeterminants.lean) was checked in Lean 4.33.1 with `propext`, `Classical.choice`, and `Quot.sound`. |
| [Central lifts from the three-strand braid group](BraidCentralLifts.md) | Lean checks the modular-group presentation, centrality, and the kernel parametrization of all lifts for the (2,3) presentation. The general coprime-exponent criterion is proved in the note. [Lean proof](BraidCentralLifts.lean) |
