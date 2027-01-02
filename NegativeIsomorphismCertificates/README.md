# Unique negative certificates for graph and tensor isomorphism

A unique negative certificate is a polynomially bounded word checked in deterministic polynomial time, with exactly one accepted word on a negative instance and none on a positive one. Its existence on all inputs is membership in $\mathsf{coUP}$. We study graph isomorphism, ordinary isomorphism of dense three-tensors over explicit finite fields, and special-linear isomorphism with determinant one in each ordered slot.

**What is proved.** There are equivalent single-object tests for unrestricted membership and explicit domains on which unique negative certificates exist. The domains also give unique positive certificates. Unrestricted membership remains open for each of the three problems. These are informal proofs for review.

## Equivalent tests on all inputs

[Fixed components](Fixed.md) identifies the negative cut of the [531 simultaneous profiles](../IsomorphismWorlds/Profiles.md) with three questions about symmetries of single objects. For graphs the question is whether every automorphism fixes each connected component. For tensors the question concerns permutations of geometric primitive idempotents by rational automorphisms. The special-linear version preserves a specified volume in each slot on each rational summand. The reverse reductions already work with two split summands. The same sum encodes both tensor answers.

[Complete groups](Complete.md) gives another exact criterion for graphs. It suffices to recognize completeness for certain groups given by permutation generators, even with the outer group promised trivial or of order two. [Unlabeled products](Multiplicity.md) proves that the total recognition language for **any nonempty polynomial-time test of factor multiplicities** in this family has the same equivalence. On promised products, recognizing a single repeated type has unconditional unique certificates.

## Constructions of certificates

* [Overlapping orbits](Paired.md) treats all three comparisons. A strict size inequality forces a particular next match whenever a comparison exists. The argument includes self-orbit certificates for large transitive sets and rank counts in affine matrix spaces of codimension at most two over arbitrarily large finite fields.
* [Paired lines](Lines.md) leaves exchange of two tensors available while fixing successive unordered pairs of lines. Short complete orbit lists give a unique transcript for the exact comparison count, including zero. One mode can suffice. A family with factorial permutation groups satisfies the all-mode criterion in a fixed proof degree.
* [Projected ratios](Ratios.md) removes the preliminary bound on Smith divisors from the all-mode proof. Only images needed during minimization have to be listed. The size bound on individual orbits and the bounded-degree test for omissions remain.
* [Extension spectra](Extensions.md) uses ordinary first-slot maps up to scalar over the algebraic closure. A short list with a verified exclusion of omissions gives one transcript describing **all extension degrees** permitting either kind of comparison. The two spectra are finite unions of sets of multiples. A single Smith calculation per orbit handles splitting of the residual matrix algebras over every extension.

A domain test in $\mathsf{UP}$ gives a total language when conjoined with the indicated answer. It does not by itself give an unambiguous procedure for detecting failure of the domain test. No unambiguous union of overlapping verification methods is assumed. The numerical order premise in one option of [Overlapping orbits](Paired.md) is unnecessary for the other constructions. The single-object tensor equivalences use the [determinant-preserving cube construction](../TensorDeterminantsOnCubes/Cycles.md).
