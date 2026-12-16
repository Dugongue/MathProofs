# Integral asymptotic tensor rank and universal computation

*Research proofs for independent review*

How much computation can the exponential growth of tensor rank encode over the ordinary integers? Two versions of the question have sharply different answers at a fixed gap.

**Fully specified tensors.** Fix the order and any two separated levels $q<u$. Some algorithm distinguishes $\rho_{\mathbb Z}(T)\le q$ from $\rho_{\mathbb Z}(T)\ge u$ under that promise, even in unbounded dimensions. Hence no computable map can encode halting by these two cases. The algorithm depends nonuniformly on the levels. We do not settle unrestricted exact comparison or uniform numerical computability.

**Independent integer completion.** Fix a three-way tensor pattern with independent blank entries and one specified integer input. The minimum of $\rho_{\mathbb Z}$ over completions can be $r$ for halting and $r+1$ otherwise. Every completion at every input has identical ordinary rank. One chooses the integers once and then uses unrestricted tensor powers. The extra existential choice is essential to this proof. Indeed the rate of each completed tensor in the construction is just its third flattening rank over the rationals.

Here $\rho_A(T)$ is the limit of $n$th roots of minimum lengths of decompositions of the grouped powers $T^{[n]}$ into simple terms over $A$. No restrictions are imposed on the terms, and the same tensor is repeated in every copy. All encodings above use integer entries and require no nilpotence decision.

## Proofs and scope

1. [Lattice tests](Lattices.md) give the gap obstruction, exact profinite closedness of each weak sublevel, and uniform bounds on factor sizes at near-optimal exponential cost.
2. [Independent completion](Completion.md) realizes any computably enumerable relation, with all other specified entries binary. It also gives a fixed-power decision problem for every sufficiently large power.
3. [Local formula](Local.md) identifies the integral rate of each fixed tensor with the largest rate over the rings of $p$-adic integers. It separates the fixed-tensor and completion quantifiers.
4. [Simultaneous congruence estimates](Congruences.md) control the finite powers uniformly in the tensor and prime for fixed format and tolerance.
5. [Relative thresholds](Thresholds.md) reduce uniform approximation in unbounded formats to distinguishing rates at most twice from rates at least three times the largest rational flattening rank. The threshold now grows with the input.
6. [Reproducible checks](Checks.md) exercise the circuit, coefficient identity, powered determinants and numerical calibration.

## Where a direct encoding could still enter

The lattice proof uses a fixed precision and bounded support after compression. It does not supply the finite lattices effectively as the precision or support bound changes. The relative comparison in the fifth note is a concrete target beyond the fixed-gap theorem. An undecidability reduction there would have to produce tensors on both sides of the promise, in particular tensors whose rate is strictly larger than their largest mode rank. The completion construction supplies no such tensors.
