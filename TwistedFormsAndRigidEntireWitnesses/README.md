# TwistedFormsAndRigidEntireWitnesses

**Status: written proof, not independently audited.** Cited inputs: invariants of connected algebraic groups in characteristic 0, Galois descent, the Weierstrass theorem on open Riemann surfaces. No priority claimed.

## Question

Hilbert's tenth problem over the ring O(C) of entire functions with the constant z would be undecidable if the exponential set E = {(c, e^{cz})} were Diophantine, and that needs a witness variety V on which the coordinate e^{cz} is *rigid*: not moved by any deformation of the witness with fixed jets at finitely many points. An earlier package showed rigid coordinates must be invariant under all split G_a- and G_m-actions over C(z), and left twisted forms (symmetries defined only after a finite extension) as candidates. This package tests them.

## Results

| Claim | Status |
|---|---|
| **Theorem 1.** Any connected linear algebraic group over C(z), split or not, acting on V moves every non-invariant function of a witness while fixing jets on any finite set | PROVED |
| **Corollary 2.** Witness closures with a dense orbit of such a group (all forms of affine homogeneous spaces; all affine quadrics q(u) = c in ≥ 3 variables, any form) are never rigid in a transcendental function | PROVED |
| **Lemma 3.** Split G_a-actions whose Galois conjugates commute descend to G_a-actions over C(z) | PROVED |
| **Theorem 5.** Twisted Danielewski surfaces u² − d(z)v² = p(z, w), d squarefree (non-commuting conjugate G_a-actions, non-split torus only): no witness is rigid in any transcendental function at any finite set Σ with at most one zero of d (double-cover norm splitting on t² = d(z)) | PROVED |
| **Corollary 6.** None of these varieties can carry the witnesses of a Diophantine definition of E | PROVED |
| Non-squarefree d; several ramified points in Σ (a Z/2 sign obstruction); twisted forms without algebraic symmetry groups; non-isotrivial semi-abelian fibres; A¹-fibrations over complete bases; is E Diophantine | OPEN |

## Method

Theorem 1 uses the exponential of an entire multiple of a Lie algebra element over C(z): exp(εℓX) is an entire point of the group, congruent to the identity to high order where ℓ vanishes, and it moves the witness. Theorem 5 moves w by w + εℓFζ, which multiplies p(z, w) by an entire Φ ≡ 1 at Σ, and splits Φ as a norm A·σA on the Stein double cover t² = d(z): choose half of the zero divisor, descend the invariant unit and take its square root, and fix the residual signs at Σ with anti-invariant exponentials.

## Open questions

1. Twisted Danielewski surfaces with non-squarefree d, and rigidity at sets containing two or more zeros of d.
2. Twisted forms whose split symmetries generate no algebraic group over C(z).
3. Non-isotrivial semi-abelian fibres (a moving-target logarithmic Bloch–Ochiai theorem) and A¹-fibrations over complete bases.
4. Is E Diophantine over O(C)?

## Credits

- Standard tools: invariant theory of algebraic groups (A. Borel), Galois descent, Weierstrass theorem on open Riemann surfaces (H. Florack; O. Forster's book), locally nilpotent derivations and Danielewski surfaces (G. Freudenburg's book), flexibility (Arzhantsev–Flenner–Kaliman–Kutzschebauch–Zaidenberg).
- Earlier packages of this repository: `SplitGroupActionsAndRigidEntireWitnesses`, `EntireSectionsOfTwistedToriAreCosets`, `ExponentialsAndTorusFibresOverEntireFunctions`.

See [Proof.md](Proof.md).
