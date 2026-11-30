# Nine Ramanujan–Petersson transfers for the Complexity Lens

The new proofs build on the trace comparison and coefficient estimates in the Ramanujan–Petersson release. They extend the earlier graph, group, unitary and finite-field transfers. In the Lens, a decision test asks whether a witness exists, a witness test recovers a transporter, and a count test measures the full set of transporters. The results below specify which of these tasks each transfer preserves. [Axiom technical report](https://github.com/AxiomMath/RamanujanPetersson/blob/dd91d581966c5c49e9b1221afe2530e326718dba/TechnicalReport.pdf) · [Earlier Ramanujan–Petersson transfers](https://github.com/Dugongue/MathProofs/tree/main/RamanujanGrochowTransfers) · [Earlier exact Lens criteria](https://github.com/Dugongue/MathProofs/tree/main/ComplexityLensExactTransfer)

## Finite-field witnesses

1. **Finite test for universal count agreement.** A square-moment identity certifies equality of every finite-field witness count for a pair of tame finite étale covers of degrees $m,n$, using at most $\max(1,m^2+n^2+mn)$ consecutive extension degrees. The test needs no monodromy period and gives a version for wild ramification with bounded Swan conductors. [Proof](FiniteFiberCounts.md)
2. **Cyclic witnesses descend with one exact exception.** When a cyclic torsor has a witness at every finite-field point, a generic witness follows unless the action on the 2-primary part is noncyclic. In the exceptional case there are exactly two locally inhabited classes with identical local counts and only one generic witness class. A rank-eight marked tensor construction realizes the exception. [Proof](CyclicWitnesses.md)

## Marked unitary transport

3. **Exact transport in P for arbitrary algebraic alphabets.** After matching joint-simple marks, Smith form and compressed power products decide transport with all prescribed determinant conditions. They return a symbolic witness, its full parameter space, its dimension, its component count and the exact witness count when finite. Unnormalized orthogonal frames are allowed. [Proof](Phase.md#1-polynomial-time-exact-transport-with-an-arbitrary-algebraic-alphabet)
4. **Approximating the distance is NP-hard in the same marked class.** For one symmetric matrix and binary marks, exact transport is in P, while approximating its squared orbit distance to additive error one is NP-hard, even with determinant one. The hard-mark objective is exactly eight times the minimum number of uncut edges in the input cubic graph. [Proof](Phase.md#2-a-tractable-exact-orbit-problem-with-np-hard-orbit-distance-approximation)
5. **The determinant quotient is a torus with complete arithmetic invariants.** Integer relations give a complete certificate for prescribed determinants without constructing an ordinary transporter. For full support the quotient is one circle, and every realized determinant tuple has $\prod_i n_i/\operatorname{lcm}(n_i)$ witnesses. [Proof](DeterminantQuotient.md)
## Spectral graph transport

6. **Sparse graph compression preserves witnesses and low-degree proof certificates.** A common blend of independently presented commuting families preserves every linear intertwiner. At most $r-1$ colors are needed for $r$ distinct joint profiles, and this is sharp. The standard graph-isomorphism encodings mutually derive their equations by degree three. [Proof](Graphs.md#1-sparse-compression-preserves-every-intertwiner-and-low-degree-certificates)
7. **Bounded repetition of joint spectral rows gives exact graph transport in P.** The criterion allows noncommuting marks and does not bound the multiplicities of all eigenvalues. The algorithm returns the transporter coset, exact counts, and counts by determinant sign. [Proof](Graphs.md#2-joint-simple-spectral-rows-give-exact-polynomial-time-transport)

## Projective group transport

8. **Adjoint traces plus multiplication recover higher-rank projective transporters.** Short marked trace comparisons recover an adjoint intertwiner. A multiplication test selects the ordinary or inverse-transpose orientation, reconstructs the projective witness, and gives exact prescribed-determinant lift counts over finite fields. [Proof](Groups.md#1-an-exact-transport-and-counting-theorem-from-adjoint-data-and-multiplication)
9. **Dense Frobenius agreement forces one global projective conjugator.** For the stated residual images between $\mathrm{PSL}_n(\mathbb F_q)$ and $\mathrm{PGL}_n(\mathbb F_q)$, an augmented signature gives an explicit density cutoff. Over prime fields it is $O(1/q)$ if $\gcd(n,q-1)$ is bounded. [Proof](Groups.md#2-an-asymmetric-projective-signature-forces-high-rank-frobenius-conjugacy)

## Verification

The nine main theorems have written proofs. The rank-eight affine example passed an independent Lean kernel and transitive axiom audit for its four fixed-point counts and absence of a common fixed point. An independent enumeration of the cyclic-restriction obstruction over orders 2 through 128 agreed with the class formula. [Lean certificate](CyclicEight.lean) · [Audit](Verification.json)
