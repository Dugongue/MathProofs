# Two-left-unknown bilinear systems are decidable over every ring of S-integers of class number at most two

**Status: written proof, not independently audited.** It settles the unit-orbit branch of BLIN_2 when the class number is two. For class groups of order at least 3, only the single-prime layer is decided.

## Summary

BLIN_2(O_{K,S}) was known to be decidable on every branch except the unit-orbit branch (UO). For class number two, (UO) is exactly a Frobenius-conditioned Artin question (FTA): is there a prime q of the nontrivial class with a ∈ ⟨Γ₀ mod q⟩? Here Γ₀ ⊆ K^× is finitely generated of positive rank and a = z_j⁻¹θ_i. The question was open because no criterion was known for when the relevant level conditions produce a witness.

**Theorem 4.1.** FTA is decidable, uniformly in (K, K′, c, Γ₀, a). The inputs are the Riemann hypothesis for all Dedekind zeta functions (Alpöge et al., Dec 2026, confirmed, statement 1) and Lenstra's 1977 theorem on Artin's conjecture with Frobenius conditions.

Proof outline.

1. **FTA is a union of Lenstra sets (Lemma 1.1).** FTA holds iff some M_k = M(K′, F_k, C_k, Γ₀, k) is nonempty, where F_k = H_R K′(ζ_k, a^{1/k}) and C_k = {σ|_{H_R} = c, σ fixes ζ_k and a^{1/k}}. One can take k to be the index of ⟨Γ₀ mod q⟩.
2. **Large primes play no role (Lemma 2.1).** Only primes of an explicit finite set P matter. The set is P = {l ≤ B₀}, with B₀ obtained from a Lehmer-type bound and the class number.
3. **Finite-level criterion (Proposition 2.3).** Lenstra's (4.6), together with ERH, says that M_k is infinite iff a finite-level Galois criterion Crit(k) holds. Conversely, every witness yields Crit(i_P).
4. **Exponent reduction (Proposition 3.3).** If Crit(k) holds with a large l-exponent, it also holds with exponent at most an explicit computable E*_l. The proof is a Dedekind modular-law argument in the ℓ-adic Kummer tower of a, or of an element γ ∈ Γ₀ when a is torsion. It uses that ζ_{l^{E+1}} is not in K′(ζ_{l^E}, a^{1/l^E}) beyond the stabilisation level, and a bound β_l on the l-part of the degree away from l.

So FTA reduces to finitely many finite Galois computations.

**Corollary 4.2.** BLIN_2(O_{K,S}) is decidable for every ring of S-integers of every number field with |Cl(O_{K,S})| ≤ 2.

**Corollary 4.3.** For every class group, the single-prime layer of (UO) is decidable: one prime of the target class dividing some g(z).

**Examples.** The Kummer obstruction of the earlier example (Γ₀ = ⟨π²⟩, a = −1 over ℚ(√−5)) is detected. The variant Γ₀ = ⟨π⟩, left open earlier, is solvable; this needs only Chebotarev, since K(√π) is ramified at (π) and the Hilbert class field K(i) is not.

## What changed versus earlier packages

- **TheUnitOrbitBranchOfTwoLeftUnknownBilinearSystemsHasAKummerObstructionBeyondTheNormClassTest**: its open question 1 (FTAP for class number two) is answered by a decision procedure. The procedure does not go through the conditions N_n; it applies Lenstra's criterion at each Kummer level. Its §3 variant is decided (solvable). Its status "branch open" becomes "decidable for |Cl| = 2".
- **TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch**: its §4 "Status: open" becomes decidable when |Cl(R)| = 2, and the single-prime layer is decided for every class group.
- **TwoLeftUnknownBilinearSystemsOverAFixedRingOfSIntegersHavePolynomialWitnessesOffTheUnitOrbitBranch**: unchanged. No NP bound on (UO) is claimed.

## Open questions

1. (UO) when |Cl(R)| ≥ 3: products of several prime classes need a joint Artin condition for two or more primes and the same z.
2. NP membership of (UO), which needs an explicit least witness in Lenstra's sets under ERH.
3. Whether the ERH input can be removed. Unconditional Artin-type results (Heath-Brown) give only "one of three" statements.

## Credits

Alpöge et al. (Dec 2026, confirmed), statement 1; Bhargava–Burungale (2612.08971) for the surrounding programme. H. W. Lenstra Jr. (Invent. Math. 1977); Cooke–Weinberger; Hooley. Dobrowolski, Voutier; Amoroso–Zannier. Bashmakov, Ribet, Perucca–Sgobba–Tronto (Kummer theory). P. Moree and P. Stevenhagen (two-variable Artin conjecture). Repository packages named above.
