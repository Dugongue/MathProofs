# Evasiveness of Hamiltonicity, connectivity and degree properties

The worst case for deciding Hamiltonicity requires querying every possible edge. The proofs here use a decision-tree prefix, a fixed-point test for the remaining graph complex, and cancellation in the signed sum of invariant graphs. The monotone graph evasiveness conjecture is addressed for the following families.

* [Hamiltonian cycles and paths](CombHamilton.md) treats every order. Two negative query answers in the cycle case specify the two attachment pairs that survive cancellation.
* [Long paths and cycles](CombLong.md) treats all length thresholds simultaneously for all sufficiently large orders. The result for cycles asks whether the circumference is **at least** the threshold.
* [Connectivity](CombConnectivity.md) treats all thresholds for vertex connectivity, edge connectivity and minimum degree, with additional conclusions for properties between those tests.
* [Degree sequences](CombDegrees.md) allows every nonconstant monotone graph property whose values on vertex-transitive graphs depend only on degree.

All statements concern deterministic decision trees for labelled simple undirected graphs with one adjacency bit per query. The arguments are mathematical manuscripts for independent review. The general conjecture is not asserted here.
