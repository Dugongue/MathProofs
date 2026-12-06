# Nonsplit cube extensions for Manin/Lens

| Crossover | New result |
| --- | --- |
| Quadratic torus and stable-map evaluators | The guarded zero-label fragment with free vertices and pins has an exact Smith-normal-form evaluator. A uniform local–global guarantee holds if no Smith entry is divisible by \(8\). Every multiple of \(8\) gives all-place counterexamples in both quadratic signatures. The split and obstructed division fibres have identical local models and occur as complete degree-two stable-map evaluators in one smooth Manin target. [Torus evaluator proof](TorusEvaluators.md) |
| Reciprocal arithmetic and dual numbers | Elementary valuation compression gives explicit finite moduli for reciprocal arithmetic. Homogeneous systems are NP-complete even with modulus \(3\) alone. General reciprocal arithmetic and the dual-number F1 fragment are in NEXP. F1 is NP-hard for every fixed choice of full slot lattices. [Proof](ReciprocalArithmetic.md) |
| Merged quadratic networks | Two exact procedures handle compatible scaling networks with merges and cycles, and one-driver networks with unequal-squareclass Pell merges and extra Selling constraints. Both procedures produce integer witnesses in their stated classes. [Network proofs](QuadraticNetworks.md) |
| Real quadratic unit cubes | The pinned unit-only problem is NP-complete. An anchored free-vertex extension has a compressed NP procedure under the stated two-affine-factor hypothesis. The Boolean encoding gives \(S^{\omega(q)}\) modular witnesses at eligible \(q\), where \(S\) is the integral Boolean count. A fixed conic graph separates coherent and mixed CRT assignments by calibrated energy. [Unit and CRT proofs](QuadraticUnits.md) |

The general dual-number and quadratic-field one-value pairing problems remain open. These are written proofs. Lean verifies the eighth-division fixed-point table, which is the finite calculation in the all-place counterexample. [Lean proof](EighthDivision.md)

The input release is the [five-file nonsplit cube package](https://github.com/Dugongue/MathProofs/tree/45a546528d6317687c5fe2be0ccf047efd9897f7/NonsplitCubePairings). Each proof identifies the closest source statements and the additional scope.
