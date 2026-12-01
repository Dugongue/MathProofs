# Determinant classes of random square tensors over fixed finite fields

The main theorem decides special-linear isomorphism of \(n\times n\times n\) tensors over each fixed finite field with one ordinary TI decision query and Las Vegas expected \(q^{n/2}\operatorname{poly}_q(n)\) additional work. The guarantee holds for a \(1-o(1)\) fraction of uniform sources against every target. The earlier square-root bound held on a positive fraction of sources. The proof uses a two-anchor second moment and the random scalar-stabilizer theorem. [Proof of the density upgrade](DenseCollision.md)

Three additional results concern the data required before the determinant class can be recovered.

- [Three matched covectors](ThreeCovectors.md) gives polynomial-time extraction in all characteristics, using a bordered alternating form in odd characteristic and one ordinary TI decision query to check the marks.
- [Normal syndromes](NormalSyndromes.md) proves polynomial-time low-rank decoding on a \(1-q^{-\Omega(n)}\) fraction of sources and recovers a transporter from \(O(n/\log^2 n)\) supplied exact syndrome values.
- [Calibrated scoring](Calibration.md) proves a polynomial-time reduction from an orbitwise score with inverse-polynomial separation between determinant-class shifts.

The square-tensor polynomial-time reduction from ordinary TI decisions remains open here for fixed \(q>2\).

## Verification

The algorithms have written proofs. An independent read checked the concentration and birthday analysis, and a separate read checked the covector formulas and their density proof. [Finite controls](check_covectors.py) verify 1,054 instances of the covector formulas over the prime fields of orders \(2,3,5,7\). [Lean companion](Core.lean) checks the finite second-moment inequality used in the density argument.
