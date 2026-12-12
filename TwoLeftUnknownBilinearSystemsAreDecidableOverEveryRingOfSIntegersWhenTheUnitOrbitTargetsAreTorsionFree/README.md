# Two-left-unknown bilinear systems are decidable over every ring of S-integers when the unit-orbit targets are torsion-free

**Status: written proof, not independently audited. PARTIAL** for class groups of order ≥ 3: one sub-branch (two or more primes, a target torsion-entangled with the unit group) is not decided.

## Summary

BLIN_2(O_{K,S}) was decidable off the unit-orbit branch (UO) for every ring, and on (UO) when |Cl| ≤ 2. For |Cl| ≥ 3, (UO) needs a single z such that several primes of prescribed classes divide g(z) at once: a joint Artin condition with linked discrete logarithms, which Lenstra's sets do not cover directly.

This package decides that joint condition whenever the targets are torsion-free.

**Theorem 5.1.** Assume ERH (Alpöge et al., Dec 2026, confirmed, statement 1). For every ring R = O_{K,S}, every class group, and every (UO) case datum satisfying (TF), the joint problem JFTA is decidable uniformly. It holds iff a finite *configuration* of Frobenius elements exists at levels bounded by explicit computable E_l. (TF) says that the groups ⟨Γ_f, a_iζ^{-1}⟩ contain no roots of unity.

**Corollary 5.2.** BLIN_2(R) is decidable over every ring of S-integers of every number field on all instances whose unit-orbit data are torsion-free, in particular whenever every root target is multiplicatively independent of Γ₀ modulo roots of unity.

**Corollary 5.3.** The only undecided part of BLIN_2 over any ring of S-integers is now: |Cl(R)| ≥ 3, at least two primes, and some target torsion-entangled with Γ₀ (the shape of the earlier Kummer-obstruction example, a = −1).

Proof ingredients:
1. **Shortening.** A target class needs at most |Cl| − 1 primes, by a zero-sum argument.
2. **CRT decomposition.** The joint condition splits into l-primary parts. For l outside a computable finite set P it is automatic once the primes have pairwise coprime large parts of Nq − 1 and P-supported indices.
3. **Realisation.** Under ERH, a configuration is realised one prime at a time by Lenstra's theorem. Each new prime avoids the large prime divisors of the earlier Nq_j − 1 by a disjoint-ramification argument. Repeated primes ("twins") are replaced by distinct primes with the same Frobenius data.
4. **Level reduction.** In a witness, the exact level v_l(Nq − 1) can be lowered to E_l = c_l(W) + β_l without breaking the joint condition. The proof uses ℓ-adic open image for Kummer theory of 𝔾_m and Dedekind's modular law, as in the class-number-two package, now for groups of any rank. This is where (TF) is used.

## What changed versus earlier packages

- **TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo**: its open question 1 ((UO) for |Cl| ≥ 3) is answered on the torsion-free part. Its §6 "Lenstra's sets do not cover this joint condition" is resolved by sequential realisation with coprimality constraints.
- **TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch**: §4 status becomes "decidable on torsion-free targets for every class group".
- Atlas row BLIN_2(O_{K,S}): decidable for |Cl| ≤ 2, and for every class group on torsion-free targets; open only on the torsion-entangled multi-prime sub-branch.

## Open questions

1. The torsion-entangled multi-prime sub-branch. A bound must move the torsion coordinate ζ ∈ μ_Γ together with the level.
2. NP membership of (UO).
3. Removing ERH.

## Credits

Alpöge et al. (Dec 2026, confirmed), statement 1; Bhargava–Burungale (2612.08971) for the programme. H. W. Lenstra Jr. (Invent. Math. 1977). Bashmakov, Ribet; Perucca–Sgobba–Tronto (Kummer theory of 𝔾_m). Dobrowolski, Voutier. Repository packages named above.
