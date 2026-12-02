# Lean reduction for rational tensor isomorphism

The target is a single computable predicate deciding ordinary three-mode tensor isomorphism over \(\mathbb Q\) with the dimensions encoded as part of the input. The Lean proof verifies the reduction to the arithmetic of the full stabilizer. The published mathematical decision proof uses Sarkisyan’s unconditional Galois cohomology algorithm. Formal verification of that general arithmetic algorithm remains open in this development. [Informal decision proof](../RationalTensorTransporters/Results.md) · [Sarkisyan, Theorem 1](https://www.mathnet.ru/php/getFT.phtml?jrnid=al&option_lang=eng&paperid=1710&what=fullt#page=3)

## Verified mathematical statements

- **Tensor equations.** An executable syntax generates rational polynomial transporter equations. Three auxiliary inverses to the determinants ensure invertibility. Existence of a solution over any extension field is equivalent to tensor isomorphism over that field.
- **Rational witness search.** One primitive-recursive checker uses rational fractions encoded by triples of natural numbers. A witness comprises the three changes of basis and right inverses. Unbounded search of witnesses is a partial recursive procedure that halts exactly on rational YES instances.
- **Geometric certificates.** A common zero over an algebraic closure has a certificate using one nonconstant polynomial and coordinate polynomials. An empty geometric transporter has a Nullstellensatz identity with coefficients in the base field. The raw sparse polynomial compiler and negative certificate checker are primitive recursive, uniformly in the tensor dimensions. Searching the certificates halts exactly when the geometric transporter is empty.
- **Finite Galois descent.** A geometric transporter lies in a finite Galois field. Its cocycle takes values in the actual full stabilizer of the input tensor. Rational equivalence holds precisely when this cocycle is a coboundary. This criterion applies to disconnected stabilizers.
- **A decidable cocycle class.** A finite supplied quotient and an equivariant split general-linear description of the kernel suffice to test cocycle triviality. The proof establishes matrix Hilbert 90 as the kernel step. Rational basis tables also admit primitive-recursive multiplication and verification of inverses and automorphism matrices. The reflection theorem takes a correct field multiplication table as input.

## Full decision target

`ComputablePred RationalTensorComputability.rationalTensorIsomorphism` is the target with unrestricted dimensions and stabilizers. For all encoded input pairs, the formal reduction proves that a negative answer has exactly one of two causes. The geometric transporter is empty, or a finite Galois transporter exists and its stabilizer cocycle is nontrivial. `rational_tensor_isomorphism_computable_of_arithmetic_search` combines the verified procedures with the explicit remaining hypothesis `REPred arithmeticObstruction`. A finite decision test on a supplied split kernel covers its stated class.

## Verification

The Lean sources were built with Lean 4.33.0 and Mathlib at `db584cd6d46c92f209a44c0f1c829460d327499d`. Compile the files in the order recorded by the audit, placing their compiled files on `LEAN_PATH`. Independent transitive-axiom checks passed for the recorded arithmetic, tensor encoding, and certificate modules. The combined replay timed out after compilation succeeded. [Reduction in Lean](GeometryCompiler.lean) · [Verification record](Audit.json)
