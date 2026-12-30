# Linear ambiguity for disjoint regular orbits with advice

AI-assisted informal proofs. This is a black-box result. It does not separate graph isomorphism or graph nonisomorphism on explicit graphs from any complexity class.

## Theorem

There exists a group action oracle with one instance per input string such that the following statements hold.

* Same-orbit membership is in UP relative to the oracle.
* Different-orbit membership has polynomial-size nondeterministic oracle circuits with at most $O(n)$ accepting proof strings on any $n$-bit input.
* Every polynomial-size nondeterministic oracle circuit family deciding different-orbit membership needs $\Omega(n)$ accepting proof strings on some input at every sufficiently large length. This includes nonuniform circuits chosen with knowledge of the entire oracle.

Thus even placing the positive comparison in UP and allowing polynomial advice for its complement does not generically improve the [linear witness bound](../OrbitHitTranscripts/README.md) to sublinear ambiguity for this type of orbit comparison.

## The model

For a string $x$ of length $n\ge1$ let $G$ be a known cyclic group of size $N=2^{n^2}$, written multiplicatively. There are $M=N^4$ labels. Two disjoint regular orbits realize the left action of $G$ and all remaining labels are fixed. The row for $x$ gives two distinct marked moving labels and access to the action on any label by any group element. Encode addresses and values with polynomially many bits. A verifier may access other rows too. A proof is one fixed-length string with deterministic verification given its bits. We count accepting strings. For same-orbit membership the unique witness is the group element carrying the first mark to the second.

The [earlier exposure argument](../RigidActionOracles/README.md) assumed an ambiguity bound for every yes instance at a fixed tape. A fixed advice string can perform badly on many hypothetical instances. Here we bound the probability of a failure for a single random row, allowing the verifier to be arbitrarily ambiguous on exceptional rows. The [exposure proof](Exposure.md) uses a resampling argument and the local lemma. The [transfer proof](Transfer.md) handles other rows and advice and gives the matching upper bound.
