# Nine Ramanujan–Petersson transfers to the Grochow isomorphism program

Axiom's November 30 release gives a different proof of Deligne's bound for normalized holomorphic cuspidal Hecke eigenforms of integral weight \(k\ge 2\), arbitrary level and nebentypus, at primes away from the level. Its arithmetic–geometric comparison uses the Hecke recurrence, Frobenius traces of symmetric-power sheaves on an open modular curve, and Weil II. The upper bound and the comparison motivate the four routes below. [Announcement](https://x.com/axiommathai/status/2127432477455364502) · [Pinned report](https://github.com/AxiomMath/RamanujanPetersson/blob/dd91d581966c5c49e9b1221afe2530e326718dba/TechnicalReport.pdf) · [Pinned Lean challenge](https://github.com/AxiomMath/RamanujanPetersson/blob/dd91d581966c5c49e9b1221afe2530e326718dba/Challenge/Basic.lean)

## Graph spectra and permutation witnesses

1. A deterministic positive integer blend of low-prime supersingular Brandt matrices preserves every permutation transporter of the full Hecke family at the stated prime levels. Its automorphism group is identity and Frobenius. The proof also gives an exact witness-preserving residue encoding. [Proof](Spectral.md#1-a-single-low-prime-graph-that-preserves-every-permutation-witness)
2. In characteristic 997, swapping two rational Hecke factors yields nonisomorphic weighted graph families with identical joint spectra and identical full orbit multiplicities. A single-matrix pair has simple spectrum. The uncolored encoding preserves nonisomorphism and full multiplicities. [Proof](Spectral.md#2-equal-joint-spectra-and-equal-automorphism-actions-with-no-permutation-isomorphism)

## Projective group comparison

3. At most \(81(s+1)\) normalized trace comparisons on words of length at most 17 recover the unique projective conjugator for the stated marked \(2\times2\) tuples, and give exact determinant-one lift counts. The trace is the same weight-zero invariant used in the arithmetic application. [Proof](Groups.md#1-short-trace-tests-recover-a-marked-projective-transporter-and-its-lifts)
4. For the stated \(\mathrm{PSL}_2\) and \(\mathrm{PGL}_2\) residual image families, the proof gives exact Frobenius trace-agreement densities for the product and determinant fiber-product cases and a linear-conjugacy threshold. Axiom's bound gives a norm certificate for equality of the corresponding characteristic-zero signatures. [Proof](Groups.md#2-exact-densities-of-matching-projective-frobenius-traces)

## Tensor comparison and finite precision

5. One deterministically selected residue field preserves all transporters, determinants, and counts for the stated split-frame-marked tensors with bounded Hecke entries. [Proof](Tensors.md#1-one-small-finite-field-preserves-every-framed-transporter)
6. For Hecke-marked unitary tensors with totally unimodular phase incidence, the proof gives an explicit precision threshold forcing exact transport and repair over the coefficient field. [Proof](Tensors.md#2-a-polynomial-precision-gap-for-hecke-marked-unitary-transport)
7. For a fixed-size algebraic coefficient alphabet, a polynomial-bit precision bound works with arbitrary phase incidence, including determinant rows. Repaired phases have symbolic algebraic descriptions by products and roots. [Proof](FixedAlphabet.md)

## Frobenius counts in families

8. A square-root estimate gives exact recovery of the joint transporter-count histogram for tame finite étale covers over a curve. It certifies agreement of existence and witness counts at every finite-field point using finitely many extensions. [Proof](TransporterDistributions.md#1-exact-recovery-of-joint-transporter-counts)
9. Two six-dimensional multiplication tensor families have identical counts for every determinant triple in every finite fiber. The generic tensors are nonisomorphic. The proof gives explicit bases and exact split and nonsplit fiber counts. [Proof](TransporterDistributions.md#2-identical-determinant-filtered-witness-counts-over-every-finite-fiber)

## Verification

The nine theorems have written proofs. An independent Lean kernel and transitive axiom check verifies the binomial summation used in theorem 8. The projective mass formulas and the split-fiber formula were also checked on small fields. The original Axiom Lean targets were matched to the pinned source declarations. [Supporting Lean proof](BinomialError.lean) · [Axiom record](Verification.json)
