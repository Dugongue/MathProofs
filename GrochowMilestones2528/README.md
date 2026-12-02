# Four Grochow research problems

## 25. Parallel quotient-group decomposition

Deterministic uniform NC computes the finest disjoint-support decomposition of a permutation group. It also computes fully refined abstract factors when the solvable radical is trivial or is the elementary abelian center, and for class-two prime-power groups with elementary abelian center. The unrestricted abstract decomposition problem remains open. [Proof](QuotientDecomposition.md) · [Exact finite controls](check_quotient_decomposition.py) · [Lean central-difference lemma](CentralDifference.lean)

## 26. Generating sets from Cayley tables

A deterministic polynomial-time approximation scheme returns a generating set within \(1+\varepsilon\) of minimum for every fixed \(\varepsilon>0\), on arbitrary finite semigroup multiplication tables. The proof also extends exact one-element lifting to certain alternating chief powers with primitive factor actions and nontrivial outer automorphisms. The unrestricted exact problem remains open. [Proof and scope](SemigroupGeneration.md) · [Exact finite controls](check_semigroup.py)

## 27. Biclique homomorphism indistinguishability

A direct parity reduction proves \(\mathsf C_{=}\mathsf P\)-completeness independently of the existing interpolation proof. The reduction isolates a single oriented biclique coefficient on connected bipartite hosts. A second version proves hardness at diameter three, whereas connected bipartite hosts at diameter at most two admit a polynomial-time test. [Proof](BicliqueHardness.md) · [Exact finite controls](check_biclique.py)

## 28. Cubic systems with several Frobenius directions

A single scalar cubic has at most one invisible essential direction over an algebraically closed field. For cubic systems of generically full polarization rank, the result computes the finite image ring and the conductor at full-support points with any number of invisible directions. For an actual binary two-output orbit closure the normalization conductor at the pure boundary is \(I^2\), where \(I\) is the ideal of mixed coefficients. [Proof](CubicFrobenius.md) · [Exact finite controls](check_cubic_frobenius.py)

The main results are written proofs. The checked Lean lemma covers the central-difference homomorphism used in the parallel group merge.
