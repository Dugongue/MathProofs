# Simultaneous discrete logarithms modulo varying primes are decidable over every number field

**Status: written proof, not independently audited.**

All results rest on (★): ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, 2612.08971). This package uses only statement 1 of Alpöge et al. (ERH, confirmed).

## Summary

Fix a number field K, a finitely generated Γ ⊆ K^×, targets b_1, …, b_s in finite extensions of K, and Frobenius classes c_i in an abelian extension H/K. The problem SDL asks whether one γ ∈ Γ and pairwise distinct primes q_1, …, q_s of K (with degree-one primes 𝔮_i above them in the target fields) exist with Frob_{q_i}|_H = c_i and γ ≡ b_i mod 𝔮_i for every i. So γ must be a common discrete logarithm of all the targets at once, at primes that are not given in advance.

The earlier package handled this only when the groups ⟨Γ_f, b_i⟩ contain no roots of unity, the hypothesis (TF). The torsion-entangled case (for example b = −1) was left open, because its argument lowers ℓ-adic levels with a fixed γ, and that lowering destroys torsion Kummer symbols.

**Theorem 4.1.** Assume ERH (Alpöge et al., statement 1, confirmed). SDL is decidable, uniformly in all data, with no hypothesis on torsion.

The proof does not bound levels. After a finite case split, it writes the existence of a configuration of Frobenius elements at *any* level as one first-order sentence over ℚ_l for each prime l in a computable finite set P, and decides each sentence by the Ax–Kochen–Ershov theorem. Ingredients:
1. **Lemma 1.1.** Witnesses are equivalent to configurations at some level (Lenstra + ERH). The earlier realisation argument already works with torsion.
2. **Lemmas 2.1–2.2.** The profinite Galois group of the full ℓ-adic Kummer tower over the class field is a fibre product of the separate ℓ-adic towers over one finite level E_l = c_l + β_l. The proof combines a Sylow-order bound with Dedekind's modular law.
3. **Lemma 3.2.** In ℓ-adic Galois coordinates (v, u), the Kummer character of x = ξ·∏w_k^{n_k} is Σ n_k v_k + (u − 1)e/l^j. The torsion symbol is a polynomial in the cyclotomic coordinate, so the joint condition is semialgebraic.

## What changed versus earlier packages

- **TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersWhenTheUnitOrbitTargetsAreTorsionFree**: its Theorem 5.1 holds without (TF). Its §6 open item (the torsion-entangled sub-branch) is closed. Its level bounds E_l remain valid on torsion-free data. In general only a computable bound exists, and no explicit one is given.
- **TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo**: its single-prime decision with torsion targets is reproved as the case s = 1.
- The consequence for bilinear systems is stated in TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfEveryNumberField.

## Open questions

1. Is SDL in NP for fixed K and Γ? Lenstra's theorem gives density, not a least prime.
2. An explicit level bound in the torsion-entangled case, for example E_l + j + (l-divisibility of the target modulo Γ_f).
3. Without ERH: is SDL decidable for s ≥ 2?

## Credits

Alpöge et al. (Dec 2026, confirmed), statement 1; Bhargava–Burungale (2612.08971) for (★). H. W. Lenstra Jr. (Artin sets under GRH); Bashmakov, Ribet, Perucca–Sgobba–Tronto (Kummer open image); Ax–Kochen and Ershov (decidability of ℚ_p); Macintyre. Repository packages named above.
