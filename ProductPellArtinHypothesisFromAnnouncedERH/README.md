# ProductPellArtinHypothesisFromAnnouncedERH

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

The repository packages ProductPellNonLucasBranches and ProductPellNonLucasBadPrimes decide integer solvability of
the product × Pell systems

    pq = αr + βt,   r² − dt² = 1,   with congruence conditions modulo m,

on the non-Lucas branches, but only assuming an Artin-type hypothesis (H): a prime in a prescribed Frobenius class at
which the Pell unit ε is not a q-th power in the norm-one residue group, for every odd q outside a finite set. The
deduction of (H) from the generalized Riemann hypothesis had not been written. This package writes it, from the
announced extended Riemann hypothesis for Dedekind zeta functions of L. Alpöge and coauthor (December 2026, Lean
statement without proof), and computes the density exactly.

## Results

| # | Statement | Status |
|---|---|---|
| 1.2 | For odd q outside the exceptional set, "q divides the order of the norm-one residue group and ε is a q-th power there" holds iff Frob_ℓ ∈ {1, c_q} in K(ζ_q, ε^{1/q})/Q, where c_q is a central involution; density 1/(q(q − 1)) | PROVED |
| 2.1 | The Kummer fields K(ζ_q, ε^{1/q}) for distinct q are linearly disjoint over K, and their compositum is linearly disjoint from M over K | PROVED |
| Thm 0 | The primes required by (H) have natural density (\|C(τ)\|/[M:Q]) · ∏_{q ∉ Q′ odd} (1 − 1/(q(q − 1))) > 0; in particular (H) holds | CONDITIONAL on ExtendedRiemannHypothesis.lean (`Statement`) |
| 4.1 | Theorems D, D′ and Corollaries E, E′ of the two product × Pell packages: the 2-adic Kummer criterion is necessary and sufficient, and solvability on the non-Lucas branches is decidable | CONDITIONAL on ExtendedRiemannHypothesis.lean |
| 5.1 | The earlier ERH statement for totally real and CM fields does not suffice: the Kummer fields used are totally imaginary and not CM | PROVED |

## Known versus new

Known: Hooley's conditional proof of Artin's conjecture; Lenstra's extension to Frobenius conditions (split primes);
Moree–Stevenhagen's variant for inert primes and second-order recurrences; Lagarias–Odlyzko's conditional effective
Chebotarev theorem (which needs GRH only for the Dedekind zeta function of the Galois field). New here: the written
deduction of the specific hypothesis (H) used by the repository, including the identification of the bad events with
two central Frobenius elements, the disjointness lemma, the explicit density, and the resulting status change:
product × Pell non-Lucas branches decidable conditionally on the announced ERH instead of on an unproved hypothesis.

Reverse direction: the announced statement is used only in the form "GRH for ζ_F for every number field F"; it is a Π₁
statement for each field, consistent with the repository's table of logical forms. Nothing in the repository
conflicts with it.

## Relation to ProductPellArtinHypothesisUnderAnnouncedERH

The repository package ProductPellArtinHypothesisUnderAnnouncedERH, written independently and at the same time,
proves the same theorem with the same density. The two derivations agree, which is a cross-check. Differences in this
package: the two bad Frobenius elements are identified as the identity and a central involution c_q; the disjointness
of the Kummer fields is proved by a degree argument without Schinzel's theorem, and their disjointness from M by a
ramification argument; the middle range of the sieve is written with an error term free of the field degree
(Lemma 3.1(ii)); and Remark 5.1 shows that an ERH restricted to totally real and CM fields would not suffice.

## Weakest step

The middle range of Hooley's sieve (Lemma 3.1(ii) and the bound for R₁): the Chebotarev error for K(ζ_q, ε^{1/q})
must not carry the field degree ≈ 2q² as a factor. This holds for the two classes that occur (the identity and a
central involution), via the prime ideal theorem for ζ_L and the factorisation ζ_L = ζ_E · L(s, χ). Written once; it
follows the standard pattern.

## Open questions

1. An explicit version of Theorem 0 (a bound on the least admissible prime), giving a running-time bound for the
   decision procedure.
2. The product × Pell forms that are not Artin-type: fixed multipliers (ω a unit other than ±1), Pell equations with
   constant or linear terms, several Pell orbits.
3. Can (H) be proved unconditionally in the needed classes (e.g. by Heath-Brown-type "one of three" arguments)?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz
(ExtendedRiemannHypothesis). C. Hooley; H. W. Lenstra Jr.; P. Moree and P. Stevenhagen; J. C. Lagarias and
A. M. Odlyzko; J.-P. Serre (Hensel's bound for discriminants); E. Bach and J. Sorenson; H. L. Montgomery and
R. C. Vaughan (Brun–Titchmarsh); A. Schinzel. Builds on the repository packages ProductPellNonLucasBranches,
ProductPellNonLucasBadPrimes and ProductPellLucasBranches.

Proofs: [Proof.md](Proof.md).
