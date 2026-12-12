# Finite precision and projective automorphisms

Six research drafts for independent verification, following the [ordinary isomorphism](https://github.com/Dugongue/MathProofs/tree/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism) and [point orbit](https://github.com/Dugongue/MathProofs/tree/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits) papers. The proposed results use no provisional arithmetic announcements.

## Main example

The [finite-precision paper](FinitePrecision.md) gives a sequence of smooth projective schemes over one fixed ring obtained by inverting finitely many primes in the integers. Take any two in the sequence.

* They become isomorphic over every algebra of positive characteristic over that ring, including all powers of every remaining prime.
* Over every nonzero algebra of characteristic zero, isomorphism has the same answer as over the original ring. Comparison with a fixed reference is complete for computably enumerable sets.
* At any one remaining prime, the existence of a **compatible** sequence of isomorphisms is undecidable. For a negative pair the graphs of witnesses to successively higher precisions eventually escape every finite list of Hilbert polynomials.

The complex varieties are simply connected, have Kodaira dimension zero and are mutually diffeomorphic. The construction does not give isomorphisms over local fields in negative cases.

## How the papers fit together

| Paper | Main proposed conclusion |
| --- | --- |
| [Group construction](AlgebraFurther.md) | An elementary proof of the paired substitution. A finitely generated full projective automorphism group has a linear-time word problem and universal conjugacy inside a single profinite conjugacy class. |
| [Finite precision](FinitePrecision.md) | The same group construction separates finite precision from actual isomorphism. |
| [Forms and involutions](Forms.md) | On products from that family, deciding whether there are two real forms or one is equivalent to detecting nontrivial torsion in the geometric automorphism group. |
| [Degrees and pencils](MapsFurther.md) | For one fixed embedded variety and one fixed smooth irreducible subvariety, the possible degrees of its translates form a c.e.-complete set. Even the hard input integers pass every congruence test. |
| [Rank-seven pencil](OrbitFurther.md) | A simply connected projective example of Kodaira dimension zero with finitely generated full automorphism group and a universal orbit relation on individual points. |
| [Alternative point proof](Bundle.md) | A separate way to enforce finite generation with no Picard number specialization. In the higher-rank case it uses a projective bundle and loses Kodaira dimension zero. |

Universality means that every computably enumerable equivalence relation reduces by a computable change of inputs to the relation in question. The claims on a fixed reference are many-one completeness statements.

## Review priorities

The quotient relation from the earlier group paper is shared throughout. Check the new elementary embedding and the lifting of both endpoints first. The finite-precision, forms and degree results use the earlier rank-five K3 construction. The rank-seven pencil instead needs the separation of critical values and the monodromy argument in §§4–5 of that paper. The alternative proof isolates which point-orbit conclusions survive without either rank calculation. The degree result also requires the lattice action, simultaneous squarefree values and the recovery from prime exponents in §§3–6 of that paper.

These are high-dimensional existential examples. No effective small dimension or practical running time for the geometric constructions is claimed.
