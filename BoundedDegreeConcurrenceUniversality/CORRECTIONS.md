# Correction (2026-12-10)

## §6 (README item 5): "non-Pappus is realisable over no field" is false as stated

Under this package's own faithful semantics an undeclared line imposes nothing. A realisation of the non-Pappus scheme is therefore simply a realisation of the Pappus configuration in which the ninth line is not declared, and such realisations exist over every infinite field. The same applies to the anti-Fano example.

**Repair.** Add a witness: a new point W and a declared 3-point line through W and two points of the configuration, chosen so that faithfulness excludes the incidence that Pappus forces. The scheme is then unrealisable over every field, and all point-degrees stay at most 3. Treat anti-Fano the same way.

The main universality theorem of the package is not affected. Its completeness proof is still unaudited; it is used as an explicit hypothesis (DegreeFourInput) in the Lean package DesarguesForcingKernelChecked.
