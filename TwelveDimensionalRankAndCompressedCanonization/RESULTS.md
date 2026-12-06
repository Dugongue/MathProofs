# Dimension-twelve rank-eight exclusions and compressed one-row NAE

## Five independent AND gates

The dimension-twelve positive rank-two case is excluded when the nine-dimensional quotient of the restricted pencil is the codimension-one contraction model. This covers either kind of annihilating bivector, and allows a visible common radical. The new four-block cap in the decomposable case is 160. The three outer pivot slices then contribute at most 960 labels, fewer than the required 1024.

Additional exclusions use fixed output edges across the three pivot slices, small radicals of inner pivots, and separated rank-four and rank-two pencils. Two maximal-mass exterior hyperplane fibers have four-block caps of 128 and 148. Without a positive rank-two constraint, the compatibility exclusions treat rank-eight forms at dimension five, rank-eight forms with support outside eight covectors at dimension four, codimension-two isotropic directions at dimension five, and further five-equation low-rank cases.

The unrestricted five-gate rank bound remains open, including positive-pivot cases outside the sufficient hypotheses. The proof collection supplies the exact hypotheses and prior results used in each argument. [Dimension-twelve proofs](TwelveDimensionalRank.md)

## Arbitrarily many AND gates

A rank-at-most-\(2r\) quadratic presentation with \(m\) visible AND blocks has image size at most \(2^m(4^r+2^r)/2\). A positive compatibility pivot yields a product estimate. The full \(2m\) lower bound holds if every compatibility bias is nonpositive, or if a positive rank-two pivot makes all remaining compatibility equations affine on its three feasible slices. In particular this covers compatibility pencils of binary upper rank two, regardless of the number of gates or auxiliaries. [General rank bounds](GeneralOrdinaryImageCapacity.md)

## One-row NAE

One fixed planar read-two family gives a polynomial-time invariant of straight-line programs. A polynomial-time grammar-to-grammar canonizer exists exactly when \(P=NP\), even if the program syntax may vary across the fiber and only the expanded output must agree. Approximating minimum representative grammar size up to fixed positive powers has the same deterministic equivalence. The corresponding randomized and quantum estimation problems give \(NP=RP\) and \(NP\subseteq BQP\). Randomized overlap and nonuniform canonization have related exact characterizations. The equivalences leave \(P\) versus \(NP\) open. [Compressed canonization](CompressedOneRowCanonization.md)

The rank and complexity theorems are proved here in mathematical prose, with finite checks supplied where used. Three local grammar clock lemmas passed an axiom-free Lean audit. [Lean statements](FormalComponents.md)
