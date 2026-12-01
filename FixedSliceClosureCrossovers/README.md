# Consequences of deterministic fixed-slice orbit-closure intersection

The fixed-slice method places the growing endpoint groups in affine quotients and uses explicit Laurent witnesses to refine a system in a fixed number of slice variables. These proofs transfer the method to different group actions and extract information beyond the original intersection bit. [Starting proof](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/TensorIsomorphismFrontiers/OrbitClosure.md)

| Result | Exact scope |
| --- | --- |
| [Geometric closure intersection in fixed finite characteristic](FiniteFields.md) | Deterministic polynomial bit time for the original fixed-slice problem over the algebraic closure of any given finite field of fixed characteristic, including characteristic two. |
| [Acyclic quivers with special-linear vertex actions](QuiverQuotients.md) | Deterministic polynomial bit time for geometric closure intersection with a fixed vertex count, arbitrary dimensions and arrow count, and a fixed group mixing parallel arrows. |
| [Rectangular tensor quotient embedding](QuiverQuotients.md#rectangular-tensors) | A direct determinant-preserving reindexing extends the fixed-slice algorithm to independently growing endpoint dimensions. The invariant-ring embedding also works over algebraically closed fields of positive characteristic. |
| [Fixed-weight projective quiver GIT](QuiverQuotients.md#fixed-weight-projective-git-comparison) | Decides semistability and equality in the projective quotient with a specified weight and small arrow group, in polynomial time measured also in the weight's template size. |
| [Cyclic quivers with general-linear vertex actions](CyclicQuivers.md) | Deterministic geometric closure intersection with arbitrary vertex count and cycles when a fixed group mixes parallel arrows. |
| [Shared slice actions](SharedSlices.md) | Decides joint closure intersection for an unbounded collection of independently gauged tuples under one shared small group, including growing supplied polynomial slice representations. |
| [Full special-linear three-slice closure of a quiver](SignedQuivers.md) | Recovers all quiver orbits in the full target closure, with local scheme charts, exact transporter schemes and preservation of lengths of chains of one-parameter degenerations. |
| [Constructive fixed-slice transporter](Transporter.md) | Outputs actual special-linear changes of basis over a single explicitly presented number field of polynomial bit length, in polynomial time, whenever they exist. |
| [Chart cover of the entire transporter projection](TransportCharts.md) | Computes a polynomial-size semialgebraic description of all slice parameters and explicit ordinary endpoint transporter functions on each chart, with signed fibers described by determinant equations. |
| [Quotient limit data](LimitData.md) | Preprocesses an explicit regular Laurent arc to evaluate every subsequent supplied determinant semi-invariant exactly in polynomial time, at any supplied blowup size. |
| [Stable lattices for matrix arcs](StableLattices.md) | Gives a sharp denominator bound, a deterministic lattice and basis algorithm, and explicit specialization of adjugate chart limits in arbitrary characteristic. |
| [Effective modular specialization](Arithmetic.md) | Computes a polynomial-bit integer covering all exceptional primes for agreement between complex and geometric finite-field closure intersection. |
| [Directional one-step degeneration](OneStep.md) | Tests and witnesses a single slice-group degeneration in the endpoint quotient in polynomial time, allowing targets with nonclosed slice orbits. |

The finite-characteristic theorem extends the existing fixed-slice entry to a new coefficient regime. The acyclic-quiver algorithm, the complete special-linear quiver closure transfer, the modular specialization theorem and the transporter chart cover are the strongest candidates for a revised Grochow top ten. The rectangular theorem extends the original entry in its dimension parameters. The other results supply algorithms for different outputs or actions. Publication priority beyond the cited material is unverified.

The algorithms and scheme statements are written proofs. Lean independently checked the linear-independence step in constraint refinement and its span lemma. Exact finite controls checked 24 rectangular determinant reindexings and the marker-size conditions at 100 data sizes. [Lean companion](Core.lean) · [Finite controls](check.py)
