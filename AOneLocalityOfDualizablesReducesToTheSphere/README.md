# A¹-locality of dualizable motivic spectra reduces to the sphere

**Status: written proof, not independently audited.** (Revised version: Theorem B now uses Burghardt's theorem and no longer needs a sum-of-squares hypothesis.)

## Summary

D. Park (*Motivic spectra are logarithmic*, arXiv 2612.15717, Cor. 1.2) proves the following. Over a perfect field k admitting resolution of singularities, the suspension spectrum X₊ ∈ MS(k) of every smooth proper X is A¹-local.

We show that statements of this kind are governed by a single object. Over any qcqs base S, the A¹-localization of a dualizable motivic spectrum A is A ⊗ L_{A¹}1. So A is A¹-local iff A ⊗ F_S = 0, where F_S = fib(1 → L_{A¹}1). Consequences:

1. **Reduction to the sphere, over any qcqs base S.** "The motivic sphere is A¹-invariant" is equivalent to "every dualizable motivic spectrum is A¹-local". It is also equivalent to each of the following:
   - the A¹-locality of a single X₊ with X smooth projective with a section;
   - the A¹-locality of one dualizable A with invertible Euler characteristic.

   The property is Zariski-local on S. The A¹-local dualizables always form a thick ⊗-ideal, and the Euler characteristic of each of them kills F_S. Everything holds with coefficients in any Λ ⊂ ℚ.
2. **Integral extension of Park's Cor. 1.2.** If k is perfect with resolution of singularities, every dualizable object of MS(k) is A¹-local. This includes all Thom spectra Th_X(ξ) of virtual bundles over smooth projective X, including the Spanier–Whitehead duals Th_X(−T_X), which are not suspension spectra.
3. **Park's Cor. 1.2 without resolution of singularities (smooth projective case).** Let S be regular noetherian and P the set of primes not invertible on S. Then A[P⁻¹] is A¹-local for every dualizable A ∈ MS(S). Special cases:
   - **Every field k of characteristic p** (perfect or not, no resolution): X₊[1/p] and X₊ ⊗ ℤ_(ℓ) (ℓ ≠ p) are A¹-local for every smooth projective X/k.
   - **Every regular noetherian ℚ-scheme:** all dualizables are A¹-local, integrally.
   - **Spec ℤ:** all dualizables are rationally A¹-local.

   The sphere input is Burghardt's theorem (arXiv 2610.11802, Thm. 3.1.1); the rest is Atiyah duality plus Theorem A.
4. **The remaining integral characteristic-p question is exactly one statement:** "X₊ is A¹-local for all smooth projective X/k" holds iff 1_k/p is A¹-local in MS(k).

## Main theorem (Theorem A)

For S qcqs, the following are equivalent:
1. 1_S ∈ MS(S) is A¹-local;
2. every dualizable object of MS(S) is A¹-local;
3. some A¹-local dualizable A has χ(A) ∈ π₀End(1_S)^×;
4. some smooth projective X → S with a section has X₊ A¹-local;
5. the same holds Zariski-locally on S.

In general, for dualizable A:
- L_{A¹}(A) ≃ A ⊗ L_{A¹}(1);
- the A¹-local dualizables are {A : A ⊗ F_S = 0}, a thick ⊗-ideal of MS(S)^{dual};
- χ(A) ⊗ id_{F_S} = 0 for each A¹-local dualizable A.

## What is new compared with Park / AHI / BPØ / Burghardt

- Park derives Cor. 1.2 for X₊ through the log comparison and his HHA theorem. Here A¹-locality of all dualizables is reduced formally to the unit. This gives every Thom spectrum, every dual, and every toric S_Σ₊ at once, over every base.
- Annala–Hoyois–Iwasa (*Atiyah duality*, Lemma 6.20) prove A ⊗ 1^{A¹} ≃ L_{A¹}A inside 1^{A¹}-modules. We use the same mechanism in MS(S) itself, through the defect object F_S. The equivalences (1)–(5), the ideal statement and the Euler-characteristic annihilation are new.
- Burghardt proves the A¹-invariance of 1_S[P⁻¹] but does not state any consequence for smooth projective or dualizable objects. Theorem B is that consequence. It answers the "remove resolution of singularities, with ℤ[1/p] or ℤ_(ℓ) coefficients" form of Park's Cor. 1.2 for smooth projective X over arbitrary fields of characteristic p, and over regular bases.

## Open questions

- Is 1_k/p A¹-local in MS(k) for k of characteristic p? By Theorem A and Burghardt, this is exactly the integral characteristic-p form of Park's Cor. 1.2.
- Is X₊ dualizable in MS(k) for X smooth proper but not projective in characteristic p?
- Over mixed-characteristic regular bases such as Spec ℤ, what is the ℓ-primary part of F_S for ℓ non-invertible? What is the annihilator of F_S in π₀End(1_S)?

## Credits

- D. Park: MS ≃ logSH; Cor. 1.2; toric dualizability.
- T. Annala, M. Hoyois, R. Iwasa: motivic spectra, Atiyah duality, A¹-colocalization.
- M. Hoyois: the motivic sphere without A¹-invariance.
- V. Burghardt: loyalty of the affine line; A¹-invariance of 1_S[P⁻¹].
- F. Binda, D. Park, P. A. Østvær: logSH.
- X. Chen: full faithfulness of ω^*.
- The first proof of Park's equivalence by an AI system is documented in Hexagon 2612.00199v2.

Files: [Proof.md](Proof.md).
