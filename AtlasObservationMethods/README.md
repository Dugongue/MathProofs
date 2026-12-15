# Four problems on observation, reconstruction and control

These notes study four entries in the [December 13 ProofAtlas ranking](https://www.proofatlas.ai/open-problems/), edition 36, status correction 5. The numbers are identifiers in that edition. These are written proofs for independent review. We make no claim of priority or formal verification.

## A proposed answer by convergent limits

[359 · Witsenhausen control](AtlasControl.md) gives an absolutely convergent series for the global minimum and a sequence of policies selecting an optimal pair, even if there is more than one. Finite tables give certified cost errors. The estimate uses only a quadratic number of bits in the precision parameter to describe a candidate decoder at fixed input parameters. A single sequence selects an optimizer via stabilizing prefixes. A separate list covers every optimizer with explicit mean square errors. This is a limit representation. It does not provide a closed formula, practical benchmark evaluation or a general effective stopping rule for the distance to the particular selected pair.

## Three restricted results

* [164 · Perfect sharing](AtlasArithmetic.md) bounds how much mass a polynomial image or a nilpotent orbit can carry for almost all access structures. A bounded degree or class for one entire conditional support forces exponentially long shares. A matching exponent holds in a weaker overlap model. Arbitrary perfect schemes remain open.
* [241 · Nirenberg problem](AtlasGeometry.md) computes the eventual count along generic algebraic polynomial directions near constant curvature. It gives examples with quadratically many solutions in the degree, a cubic upper bound in the stated class, and lower bounds on linear information needed for deciding existence. General smooth data and an effective perturbation radius remain open.
* [438 · Maeda’s conjecture](AtlasTensor.md) propagates the conclusion at index two to infinite families of even indices. A published computation supplies the starting hypothesis through weight 12,000. Section 6 gives a separate condition at weight 30. General weights and indices remain open.

## How to check the arguments

[Finite checks](AtlasChecks.md) gives independent scripts for selected examples. Section 2 and Section 3 of the Maeda note also include the exact finite calculations used in its proof. The other proofs do not depend on the numerical checks.

The common question is what information suffices for an exact decision. Field observations lead to a restriction on secret sharing, measurement kernels to an obstruction for curvature tests, and hidden rank-one lines to a separation test for Hecke operators. In the control problem finite observations of a policy must remain consistent across every precision.
