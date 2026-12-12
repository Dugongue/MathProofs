# A¹-locality of dualizable motivic spectra reduces to the sphere

**Status: written proof, not independently audited.**

## Summary

D. Park (*Motivic spectra are logarithmic*, arXiv 2612.15717, Cor. 1.2) proves that over a perfect field k admitting resolution of singularities, the suspension spectrum X₊ ∈ MS(k) of every smooth proper X is A¹-local. We show that this kind of statement is governed by a single object. Over any qcqs base S, the A¹-localization of a dualizable motivic spectrum A is A ⊗ L_{A¹}1. So A is A¹-local iff A ⊗ F_S = 0, where F_S = fib(1 → L_{A¹}1). Consequences:

1. Over **any** qcqs base S, "the motivic sphere is A¹-invariant" is equivalent to "every dualizable motivic spectrum is A¹-local". It is also equivalent to the A¹-locality of a single X₊ with X smooth projective with a section, and to the A¹-locality of one dualizable A with invertible Euler characteristic. The property is Zariski-local on S. The A¹-local dualizables always form a thick ⊗-ideal. The Euler characteristic of each of them kills F_S.
2. **Integral extension of Park's Cor. 1.2.** If k is perfect with resolution of singularities, every dualizable object of MS(k) is A¹-local. This covers all Thom spectra Th_X(ξ) of virtual bundles over smooth projective X, including the Spanier–Whitehead duals Th_X(−T_X), which are not suspension spectra.
3. **Rational version without resolution, in every characteristic.** Let S be regular noetherian with −1 a unit sum of squares in all henselian local rings. Examples are every regular 𝔽_p-scheme for every prime p, and every regular scheme over a non-formally-real field. Over such S, A ⊗ ℚ is A¹-local for every dualizable A, in particular X₊ ⊗ ℚ for X smooth projective over S. This uses Hoyois's identification 1_ℚ = HQ and needs no alterations.
4. Removing resolution of singularities from Park's Cor. 1.2 in characteristic p, with ℤ, ℤ[1/p] or ℤ_(ℓ) coefficients, is **equivalent** to the A¹-invariance of the corresponding sphere 1_k ⊗ Λ.

## Main theorem (Theorem A)

For S qcqs, the following are equivalent:
(1) 1_S ∈ MS(S) is A¹-local;
(2) every dualizable object of MS(S) is A¹-local;
(3) some A¹-local dualizable A has χ(A) ∈ π₀End(1_S)^×;
(4) some smooth projective X → S with a section has X₊ A¹-local;
(5) the same holds Zariski-locally on S.

In general, L_{A¹}(A) ≃ A ⊗ L_{A¹}(1) for dualizable A. The A¹-local dualizables are {A : A ⊗ F_S = 0}, a thick ⊗-ideal of MS(S)^{dual}, and χ(A) ⊗ id_{F_S} = 0 for each of them.

## What is new compared with Park / AHI / BPØ

- Park derives Cor. 1.2 for X₊ through the log comparison and Park's HHA theorem. Here, A¹-locality of all dualizables is reduced formally to the unit. This gives every Thom spectrum, every dual, and every toric S_Σ₊ at once.
- Annala–Hoyois–Iwasa (*Atiyah duality*, Lemma 6.20) prove A ⊗ 1^{A¹} ≃ L_{A¹}A inside 1^{A¹}-modules. We use the same mechanism in MS(S) itself, with the defect object F_S. The equivalences (1)–(5), the ideal statement and the Euler-characteristic annihilation are not stated there.
- Theorem B is the first A¹-locality statement for smooth projective motivic spectra in positive characteristic that we know of. It is rational and has no resolution hypothesis. It is a short combination of Hoyois's results with Lemma 1.3.

## Open questions

- Is 1_k ∈ MS(k) A¹-local for k perfect of characteristic p, integrally or after inverting p? By Theorem A this is exactly the characteristic-p form of Park's Cor. 1.2.
- Over bases with formally real residue fields (e.g. Spec ℤ, Spec ℚ as a base for families), is the minus part 1_ℚ^- A¹-local?
- Determine the annihilator of F_S in π₀End(1_S) in general.

## Credits

D. Park (MS ≃ logSH; Cor. 1.2; toric dualizability). T. Annala, M. Hoyois, R. Iwasa (motivic spectra, Atiyah duality, A¹-colocalization, the announced A¹-invariance of the sphere over regular ℚ-schemes). M. Hoyois (motivic sphere without A¹-invariance: 1_ℚ^+ = HQ, characterizations of Beilinson motives). F. Binda, D. Park, P. A. Østvær (logSH). X. Chen (full faithfulness of ω^*). The first proof of Park's equivalence by an AI system is documented in Hexagon 2612.00199v2.

Files: [Proof.md](Proof.md).
