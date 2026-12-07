# Product × Pell: non-Lucas branches

Status: **written proof, not independently audited.**

Problem. Decide integer solvability of

 pq = αr + βt,  r² − dt² = 1,  (p, q, r, t) ≡ (a, b, r_0, t_0) (mod m),  gcd(ab, m) = 1,

a sub-stratum of three-product linear systems. The companion package ProductPellLucasBranches settled L = t and
L = r. Here g := β + α√d, ω := g'/g, and the term sequence is n_k = αr_k + βt_k with 2√d·n_k = gε^{−k}(ε^{2k} − ω).
The new case is the **non-Lucas** one: ω not a unit, i.e. the ideal (g) is not Galois-stable (example: d = 2,
pq = r + 3t). We assume every prime dividing 2d·N(g) divides m.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | ℓ ∤ 2dN(g) divides n_k iff ε^{2k} = ω in the norm-one residue group G_ℓ | proved |
| Lemma 3 | The 2-adic Kummer image of ⟨ε, ω⟩ over Q^ab contains 2^{e₀}Z₂², e₀ = v₂(saturation index) + 1 | proved (Schinzel) |
| Thm A | Necessary: a ∈ ±⟨C(k)⟩ for some admissible k, where C(k) = residue classes of primes at which ωε^{−2k} has trivial 2-component | proved |
| Thm B | C(k) depends only on k mod 2^{e₀} and is computable from a finite Galois group | proved |
| Cor C | Unconditional certificate of unsolvability | proved |
| Thm D | Sufficient: the same condition, assuming an Artin-type hypothesis (H) (near-primitive roots with Frobenius condition; expected from GRH via Hooley–Lenstra and Moree–Stevenhagen) | conditional on (H) |
| Cor E | Decision procedure: correct always, terminating on all inputs under (H) | conditional on (H) |

Takeaway: as on the Lucas branches, size plays no role and odd primes do not obstruct; the only obstruction is a
2-adic Kummer condition, now on the pair (ε, ω) and the 2-adic class of the index k. Unlike the Lucas branches,
producing prime divisors of the sequence in a prescribed Frobenius class is an Artin-type problem, which is why
sufficiency is conditional.

## Open questions

- Prove (H) unconditionally in the needed cases, or find a decision procedure avoiding it. Unconditional lower bounds for the two-variable Artin problem and prime divisors of recurrences (arXiv:1711.06410) are a possible starting point; whether they can be combined with Frobenius conditions is not checked.
- Fixed multipliers (ω a unit other than ±1).
- Remove the assumption that m is divisible by all primes of 2d·N(g).
- Constant terms c ≠ 0 and u, v ≠ 0 in the Pell equation: not divisibility-type sequences.

## Credits

A. Schinzel (abelian binomials), H. W. Lenstra Jr. and C. Hooley (Artin's conjecture with Frobenius conditions under
GRH), P. Moree and P. Stevenhagen (prime divisors of the Lagarias sequence), J. C. Lagarias. Builds on the repository
packages ProductPellLucasBranches, ThreeProductSystemsStrata, ProductPellBrauerManinAndDivisorClasses.

Proofs: [Proof.md](Proof.md).
