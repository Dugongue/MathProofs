# Twelve follow-up theorems on symmetry and equivalence

The useful part of Google's assessment is its choice of interfaces: small quotient data, Polynomial Calculus certificates, cycle indices, and the exceptional locus of tensor stabilizers. The four independent lines below turn those ideas into twelve scoped theorems. The strongest new statements allow growing mixing groups on scalar quiver data and give a sharp asymptotic for exceptions among random tensors with full flattenings.

## Assessment of the five starting results

| Starting result | What the evidence supports |
| --- | --- |
| Fixed-slice orbit closures | The existing algorithms compare geometric orbit closures over the algebraic closure of the input field. The extra slice dimension is fixed. In the rectangular extension the two side dimensions may grow independently. Uniformity across finite-field characteristics follows from the particular lattice, sampling, and comparison constructions. [Fixed-slice problem](https://doi.org/10.4230/LIPIcs.CCC.2026.32) |
| Polynomial Calculus | GGPS Open Question 7.3 explicitly asks about degree and size. The existing work gives exact degree profiles for stated conjugacy and congruence encodings. The inverse axioms, finite-field equations, and geometric versus arithmetic interpretation matter. The proof-size results have their own hypotheses. [Question 7.3](https://arxiv.org/html/2305.19320#S7.SS3) |
| Graph multiplicities | Grochow–Urisman Question 1.8 asks about representation-theoretic multiplicities, which determine the automorphism cycle index. The Golay-based construction concerns those multiplicities. A subgraph census is a separate invariant, and the stated prime-square range is a sufficient family. A sharp threshold would require evidence on the other side of the cutoff. [Question 1.8 and Theorem 6.5](https://arxiv.org/html/2606.26244v2) |
| Quiver quotients | The earlier comparison allows cyclic quivers for ordinary vertex general linear groups. The acyclic special-linear argument uses a fixed vertex bound. Both use a fixed-dimensional extra arrow-mixing group. This motivates seeking growing mixing groups under structural hypotheses. [Quiver invariant generators and degree bounds](https://arxiv.org/abs/1610.06617) |
| Random cubic tensors | For uniform ordered trilinear tensors over a fixed finite field, deficient flattenings give the leading contribution to the probability of a larger ordinary stabilizer. The diagonal tensor has full flattenings and still has nonscalar symmetries. This motivates conditioning on full flattenings and counting the remaining symmetries. [Narayanan, Qiao and Tang, Conjecture 1](https://eprint.iacr.org/2024/368.pdf#page=16) · [Starting stabilizer theorem](https://github.com/Dugongue/MathProofs/blob/bba4cd5/LatticeProofTransfers/TensorStabilizers.md) |

Taken together, the five starting results support further research on specific quotient and transport mechanisms. A claim about general derandomization, worst-case Tensor Isomorphism, or cryptographic hardness would require an additional theorem connecting those mechanisms to the unrestricted problem.

## The new results

| Topic | Three proved statements |
| --- | --- |
| [Geometric orbit closures](orbit.md) | **O1** gives a deterministic polynomial-time test with growing special-linear blocks and a growing split torus. **O2** gives a split-flag quiver algorithm parameterized by a cover of the active columns. **O3** compresses ordinary quiver orbit-closure comparison to paired path matrices on a feedback set, with a characteristic-independent determinant test. |
| [Polynomial Calculus](pc.md) | **P1** transfers refutation degree under restriction of scalars for module-valued quivers. **P2** reduces matrix-tuple congruence over commutative Frobenius algebras to labelled field congruence with an invertible anchor. **P3** transfers refutation degree for square-zero deformations with split semisimple residue to an explicit quiver on multiplicity spaces. |
| [Graphs](graph.md) | **G1** recovers a vertex-transitive cograph up to complement from its automorphism cycle index. **G2** recovers the base cycle index from a fixed wreath product in product action. **G3** gives bounded-subgraph-census reconstruction from an ordered anchor with homogeneous attachment classes. |
| [Tensors](tensor.md) | **T1** determines the sharp residual exceptional probability conditional on full flattenings. **T2** identifies the typical exceptional stabilizers, the corresponding special-linear orbit counts, and the top-dimensional geometric strata. **T3** gives an exact determinant-one comparison and transporter algorithm at split flattening corank one over truncated discrete valuation rings. |

The twelve theorem proofs are written mathematics. Finite controls exercise selected formulas and small cases. The Lean companion files independently check algebraic identities used in the transfer and stabilizer arguments. Publication priority is unverified.
