# Verification and scope

The geometric theorems are written proofs. The independent mathematical review checked the connected norm identity, weighted component counts, product cycles, composition fibers, coprime descent, and the square-tensor example over \(\mathbb F_3\). The construction uses the classical Lang isogeny and exact finite-group and torus calculations.

The [finite controls](check_weights.py) verified 2,560 independently iterated weighted fixed-point histograms and their cycle reconstructions, product-cycle formulas across the generated permutations, and 1,161 exact finite-field power comparisons for the explicit simplex threshold. These controls illustrate the laws. The proofs establish their full scopes.

The Lean 4.33.0 kernel checked the elementary prime orbit counting and divisibility cone lemmas in [WeightCore.lean](WeightCore.lean). Both `positive_fixed_count` and `weighted_cone_iff` depend only on `propext`. The audited source SHA-256 is `1f91bd8edc28b826d2745529e468053d5ab6d35660fa32c4f790b42e22609df8`. The fixed-statement research-route bridge for the second lemma also passed. The standard audit process timed out during three initial runs. The direct Lean kernel and axiom audit succeeded after using an import-free elementary source and running from its own workspace. The cover, the arbitrary-input transfer, and the geometric example have written proofs.

The ordinary TI reduction for arbitrary determinant-one instances remains open. The new single-extension theorem preserves the signed or norm-constrained predicate. External priority and peer review are open.

The modular counting argument received an independent mathematical review. Its triangular transporter routine was also tested against exact exhaustive enumeration in 150 cases over \(\mathbb F_2,\mathbb F_3,\mathbb F_5\), with 111 positive and 39 negative comparisons. These are finite controls on the local algorithm.
