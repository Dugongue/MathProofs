# Five-gate ordinary rank and one-row NAE canonization

## Ordinary rank

[Proofs and remaining scope](FiveGateRank.md). Rank eight for five independent AND gates has been reduced to effective dimension twelve or thirteen with at least three effective compatibility equations. Both two-equation normal forms are excluded, with arbitrary auxiliaries.

The new \(45\cdot2^m\) image cap for rank eight proves a rank lower bound of ten for six or more independent AND gates. Separately, a common isotropic subspace of codimension at most \(m\) now gives the exact \(2m\) rank bound for every gate count. Its proof uses the way a full family of affine images partitions the AND graph.

## One-row NAE

[Oracle-complexity classification](OneRowOracleComplexity.md). On a single fixed planar read-two family, shortest-length parity is \(\Theta_2^P\)-complete and a specified bit of the shortlex representative is \(\Delta_2^P\)-complete. Computing the whole shortlex word is \(FP^{NP}\)-complete. The lexicographic lower bounds apply on fibers that have just one possible word length. Arbitrary polynomial-time explicit canonization of the same family is equivalent to \(P=NP\). Five local pin and transcript statements were independently audited in Lean. [Formal components](FormalComponents.md)

The unrestricted five-gate rank bound and P versus NP remain open.
