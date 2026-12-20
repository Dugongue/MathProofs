# Tensor powers and arithmetic universality

These are informal research proofs for review. One weighted matrix identity has a Lean proof. No claim of priority or full formal verification is made.

## Main result

Take a fixed integral tensor. Apply arbitrary integral linear maps locally and prescribe selected entries of the resulting array. How much arithmetic can the missing entries conceal?

| Fixed source | Existence of an integral realization |
|---|---|
| Zero or a single product | Decidable at every power |
| Any mode rank at least three | Computably enumerable complete |
| Any tensor other than zero or a single product | Computably enumerable complete at every grouped power from two onward |
| Two-site identity of size two | Decidable at one copy, complete at two |

The [power theorem](Powers.md) uses just one prescribed value per observation. In the hard families one entry varies, the shape is fixed, and solutions exist over the rationals, reals and every ring of $p$-adic integers. Padding gives the same result for coordinate sections of a fixed special-linear orbit. The constraints are partial and the grouped powers allow arbitrary local vectors across copies. These qualifications matter.

## Three further results

* [Shared indices and the W tensor](Networks.md). For products of shared diagonal tensors on a hypergraph, the decidable case consists exactly of disjoint ordinary two-site bits after trivial factors are removed. Two bits sharing an endpoint already encode integer arithmetic. A separate reciprocal construction gives completeness for the integral W tensor using the Diophantine definition of the integers in the rationals. The general one-copy problem for arbitrary binary formats remains open here.
* [Defect probes and placed tensors](Prices.md). The capacity of the character probes is exactly the index of the subgroup of additive translations. In particular the zero, finite nonzero and infinite defect regimes give respectively zero, bounded positive and unbounded shared-bit cost at a fixed nontrivial placement. Two copies of each local row suffice to recover a full prime-sized diagonal from every nonlinear function on a prime field.
* [Section counts on projective varieties](Sections.md). On the square of every fixed smooth connected complex projective variety of dimension at least two, one equality of section counts realizes true arithmetic under quantification over ample line bundles. The compared split bundles have equal ranks, isomorphic determinants and identical integral Chern classes below the top degree. The proof uses the top finite difference of a section count to recover the intersection tensor.

The geometric distinction is between adding observations and specifying one entry at a time. With affine substitutions one can take additive differences directly. With individual tensor coordinates the minors of two-slot contractions detect the interaction, and grouping two copies turns a nonzero minor into an arithmetic gate.
