# Exact finite-field tensor orbits and symmetry graph recognition

This packet uses geometric orbit closure over the algebraic closure of the input field. The finite-field tensor algorithms are deterministic polynomial bit-time for a fixed number of slices. The presented field, including its prime characteristic and extension degree, may vary. Both large sides can grow in the exact comparison theorem. [Previous uniform closure and complex directional results](../GrochowDirectionalAndGraphClosures/README.md)

| Result | Scope |
| --- | --- |
| [Exact finite-field slice isomorphism](ExactFinite.md) | Decides exact geometric \(\mathrm{GL}\) and \(\mathrm{SL}\) equivalence, including singular tensors and nonclosed orbits. A weighted rank test and a quotient-valued Hom pairing work in small characteristic. |
| [Explicit transporter charts](ExactFinite.md#construct-all-slice-charts-and-recover-geometric-witnesses) | Covers the entire geometric slice parameter locus with polynomially many constructible charts. Each gives an ordinary endpoint map, its signed locus, and a polynomial-time way to construct a signed witness in finite étale data. |
| [Full directional finite-field quotient comparison](DirectionFinite.md) | Decides Zariski membership after quotienting the two endpoint actions. Positive answers yield a Laurent arc. The effective curve normalization includes wild characteristic. |
| [Constructive modular separation](ConstructiveInvariant.md) | A negative fixed-slice intersection instance yields a polynomial-size circuit over the input field for one invariant of all three special-linear groups. The small-characteristic construction uses Steinberg sections. |
| [Exceptional Lie incidence graphs](GraphFamilies.md#exceptional-lie-graphs-via-neighborhood-quotients) | Raw recognition and one-input isomorphism for \(D_{m,m}(q)\) with \(5\leq m\leq10\), \(E_{6,1}(q)\), \(E_{7,7}(q)\), and their complements. |
| [Binary nonsingular orthogonality graphs](GraphFamilies.md#nonsingular-orthogonality-graphs-over-the-binary-field) | Recovers the quadratic space and constructs an isomorphism for both signs and every even dimension at least four. |
| [Spectrally certified affine nets](GraphFamilies.md#spectral-recovery-for-affine-nets-and-certified-peisert-orders) | Gives an exact model certificate for raw recognition and isomorphism. The ordinary Peisert graphs at the seven eligible prime square-root orders through 43 pass the certificate. |

The strongest Grochow top-ten candidates are the exact finite-field theorem and chart cover, the full directional theorem, and the modular invariant construction. The graph results extend the previous work on Grochow–Urisman Question 1.9 for the stated families. The question for the full symmetry-characterized class remains open. Publication priority beyond the cited results is unverified.

These are written mathematical proofs. Independent reviews checked the exact comparison and the directional curve normalization. Lean checked the row-priority inequality used by the weighted rank construction. The executable controls checked 2,994 weighted-minor cases and 96 modular conjugation cases. [Lean companion](Core.lean) · [Executable controls](check.py)
