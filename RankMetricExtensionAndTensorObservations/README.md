# Rank-metric extension and tensor observations

[Rank-metric extension](defect.md) determines the maximum number of inequivalent support-preserving maps and classifies the maximizing codes in all dimensions above the extension threshold.

Four companion papers examine how much information survives particular measurements of a tensor.

* [Matrix pencils](capacity.md) classifies when separate contraction-rank tables determine geometric semistability.
* [Subrank](geometry.md) gives an exact cut formula for sums of shared labels. Section 7 gives three-tensors whose extraction ranks agree through arbitrarily many prescribed powers before diverging.
* [Denominators](arithmetic.md) constructs locally equivalent integral cubes requiring two additional primes and families with unbounded support requirements.
* [Cuts](cuts.md) reduces cubic MaxCut to asymptotic rank of sparse direct sums using the rectangular multiplication theorem.

These are written proofs. The Python programs check examples and identities. They do not verify the general theorems. Run each with Python 3.10 or later, with assertions enabled. The two matrix checks use NumPy.

| Check | Coverage |
|---|---|
| [Extension](defect_check.py) | All generator multipliers in dimensions 8 through 11 over the ternary field |
| [Pencils](capacity_checks.py) | Contraction tables and spectra in small formats |
| [Cubes](arith_check.py) | Basis expansions, discriminants and norm certificates |
| [Profiles](geometry_check.py) | Star multiplicities and finite powers |
| [Delay](geometry_delay.py) | Three-tensor delay identities |
