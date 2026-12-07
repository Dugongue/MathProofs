# ProductPellNonLucasBadPrimes

**Status: written proof, not independently audited.**

## Question

The package `ProductPellNonLucasBranches` gave a 2-adic Kummer criterion for integer solvability of

    pq = αr + βt,   r² − dt² = 1,   with congruence conditions mod m,

on the non-Lucas branches, where ω = g′/g with g = β + α√d is not a unit. It assumed that every prime dividing 2d·N(g) divides m. That assumption keeps the "bad" primes out of p and q. Here it is removed.

## Results

| Statement | Status |
|---|---|
| **Lemma 1.** For every prime ℓ and s, the set {k : v_ℓ(n_k) ≥ s} is empty, everything, or one residue class modulo a computable period. This comes from a λ-adic analysis of gε^{2k} − g′. | Proved |
| **Theorem A′ (necessity, no saturation assumption).** Solvable ⇒ a ∈ ±⟨C(k)⟩·Bad(k) for an admissible k. Bad(k) is the set of residues of divisors of n_k supported on bad primes. The condition is periodic in k and computable. | Proved |
| **Theorem D′ / Corollary E′.** The same condition is sufficient, so the procedure is a decision procedure. | Conditional on the same Artin-type hypothesis (H) as before (expected under GRH) |
| **Theorem F.** If a ∈ ±Bad(k*) for an admissible k*, the instance is solvable with no hypothesis. | Proved |
| Unconditional proof of (H); fixed multipliers; nonzero constant terms. | Open |

## Method

- At a bad prime ℓ and λ | ℓ, either v_λ(g) ≠ v_λ(g′), and the valuation of n_k is constant in k, or ω is a λ-unit, and v_λ(n_k) ≥ s is the congruence ε^{2k} ≡ ω modulo a power of λ.
- Only valuations up to the order of ℓ in (Z/m)^* matter, so the bad contribution Bad(k) is periodic.
- In the sufficiency proof, the odd primes of that period are added to the set at which the auxiliary good primes are made to carry no condition, and the final Chinese remainder step also fixes k modulo the period.

## Open questions

- Prove the Artin-type hypothesis (H) unconditionally in the needed Frobenius classes, or decide the problem without it.
- Fixed multipliers (ω a unit other than ±1).
- Pell equations with nonzero constant or linear terms.

## Credits

- Builds on `ProductPellNonLucasBranches` and `ProductPellLucasBranches`.
- A. Schinzel (abelian binomials).
- H. W. Lenstra Jr. and C. Hooley (Artin's conjecture with Frobenius conditions).
- P. Moree and P. Stevenhagen (prime divisors of the Lagarias sequence).

Files: [Proof.md](Proof.md).
