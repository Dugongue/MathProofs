# Provability of reductions between tensor isomorphism problems, and the logical form of TI_SL versus TI

Status: informal, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.** OQ 1.9 asks whether special-linear 3-tensor isomorphism TI_SL reduces in polynomial time to tensor isomorphism TI. This package answers three logical questions about OQ 1.9:
- what kind of arithmetical sentence it is;
- what a proof of either answer in a weak theory of arithmetic would have to yield;
- which weak theories prove the partial reductions that are known.

The general theorems hold for any pair of NP problems. OQ 1.9 is one corollary.

## Background

Bounded arithmetic in this package:
- PV, Cook's equational theory of polynomial-time functions, taken in its first-order universal form;
- Buss's S¹₂ and S²₂.

The tools are Parikh's theorem, Buss's witnessing theorem and the Krajíček–Pudlák–Takeuti (KPT) witnessing theorem. All are used in their standard published form. Their theorem numbers were not re-opened, so only the statements are used.

TI and TI_SL are in NP, with witnesses a transporter in GL³ and in SL³ respectively. The determinant is a PV function, computed by Gaussian elimination over F_q.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Arithmetical form.** Fix a candidate reduction, given by a machine M and a clock. Its correctness Corr(M) is a Π⁰₁ sentence; more precisely it is ∀x of a bounded formula. OQ 1.9 is a Σ⁰₂ sentence in each of its versions: deterministic or randomised, many-one or Turing, and almost-everywhere with an explicit rate. Its negation is Π⁰₂. Consequences: (i) if OQ 1.9 is false, every candidate reduction is refuted by a finite counterexample, and Robinson's Q proves it wrong; (ii) OQ 1.9 is absolute, so no forcing or set-theoretic independence is possible, and independence from ZFC could only be of Gödel type. | proved |
| 2 | **Weak refutations prove P ≠ NP.** For any A ∈ NP and any B with a yes- and a no-instance: PV ⊢ ∀S [S decides SAT within clock c → M_S decides A with zero B-queries]. Hence any theory T ⊇ PV that proves ¬OQ 1.9 (as a scheme over clocks) proves P ≠ NP (as the scheme "no clocked machine decides SAT"). | proved |
| 3 | **Refuters from S²₂-proofs.** Suppose S²₂ proves that no machine with clock c reduces TI_SL to TI. Then there is an FP^NP algorithm that, given any candidate reduction M, outputs an input of length poly(\|M\|) on which M errs. The same holds for every pair A ≤ B of NP problems, and for S¹₂-proofs. | proved (Parikh + Buss) |
| 4 | **PV-provable reductions are witness-producing.** Let A, B ∈ NP with PV-definable witness relations, and let M be a polynomial-time Turing reduction from A to B with PV ⊢ Corr(M). Then there is a polynomial-time W with the following property. Given x, a transcript of M on x with output YES, and B-witnesses for all YES-answers in the transcript, W outputs either an A-witness for x or a B-witness refuting one of the transcript's NO-answers. Corollary: a PV-provable positive answer to OQ 1.9 converts TI transporters for the reduction's own YES queries into an SL³-transporter in polynomial time. | proved (KPT); likely folklore in general form |
| 5 | **Provability of the known reductions.** The zero-padding reduction TI ≤ TI_SL (both directions, with explicit witness maps) is provable in PV, given the PV-correctness of Gaussian elimination. Reductions that convert transporters by multiplying general determinants are provable in PV + DET_mult (det(AB) = det A·det B). Whether PV proves DET_mult is not known to us. Almost-everywhere results (rigidity of random tensors, charge pseudorandomness, generic invariants) use counting over exponentially large sets, so their natural proofs need approximate counting beyond PV. Barrier theorems (Theorem G) are, for each (n, q), Π⁰₁ facts about finite groups, proved in ZFC using Landazuri–Seitz. | proved for padding (sketch of the formalisation); classification of the rest by inspection |
| 6 | **What independence from PV or S¹₂ would mean.** (a) If PV is consistent with P = NP, then PV does not prove ¬OQ 1.9 (by 2). (b) Any PV-provable positive resolution yields, by 4, a polynomial-time conversion of the reduction's TI certificates into SL certificates. So "OQ 1.9 is true but not PV-provable" is the only way a positive answer can avoid producing such a conversion. (c) A negative answer provable in S²₂ would come with an explicit FP^NP refuter (3), a much stronger object than P ≠ NP alone. | proved consequences |

## Reading

OQ 1.9 is a Σ⁰₂ question of exactly the same logical shape as "P = NP". Its positive side is witnessed by a single machine whose correctness is a Π⁰₁ statement. Its negative side is a Π⁰₂ statement that weak theories cannot reach without proving P ≠ NP.

Proofs of the positive side in a weak theory are automatically constructive. They turn the oracle's own certificates into an SL-transporter. This is a real constraint on what a PV-style proof of OQ 1.9 can look like. The reduction's YES queries must carry, in their transporters, enough of Aut(T)'s determinant image to correct the charge.

## Prior art

- Cook (PV, 1975).
- Buss (bounded arithmetic, witnessing; 1986).
- Parikh (1971).
- Krajíček, Pudlák, Takeuti (KPT witnessing; 1991).
- Shoenfield (absoluteness).
- Soltys and Cook (linear algebra in weak theories, including the status of determinant identities): recalled, not re-opened.
- Jeřábek (approximate counting in bounded arithmetic): recalled, not re-opened.

The witness-production statement (4) is an immediate application of KPT. We have not found it stated for Turing reductions, but it is likely folklore.

Related project result: S¹₂ proves NP = D (package BoundedArithmeticNPEqualsD), which shows the same pattern. A weak theory proves an equivalence by explicit witness maps, while the separation direction stays out of reach.

## Open questions

1. Does PV prove DET_mult over F_q? A positive answer would make every known transporter-converting reduction PV-provable.
2. Is there a natural theory between PV and S²₂ in which ¬OQ 1.9 is equivalent to a known unprovable statement, such as a circuit lower bound?
3. Can witness production (4) be combined with the model-S search bound (Corollary C of TensorStructureQueriesSeeOnlyDeterminants) to exclude PV-provable reductions of a restricted shape?

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9). S. A. Cook; S. R. Buss; R. Parikh; J. Krajíček, P. Pudlák, G. Takeuti; J. R. Shoenfield; M. Soltys; E. Jeřábek; V. Landazuri, G. M. Seitz. Companion packages: TensorStructureQueriesSeeOnlyDeterminants, ChargePseudorandomnessForSpecialLinearTI, SpecialLinearTensorIsomorphismOverInfiniteFields (zero padding).

Proofs: [Proof.md](Proof.md).
