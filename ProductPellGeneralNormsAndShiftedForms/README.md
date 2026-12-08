# Product × Pell: general Pell norms, shifted forms, and an explicit Artin-type prime under the announced ERH

**Status: written proof, not independently audited; conditional results depend on the cited GRH statements.**

## Question

Repository packages decide integer solvability of

    pq = αr + βt,   r² − dt² = 1,   (p, q, r, t) ≡ (a, b, r₀, t₀) (mod m),   gcd(ab, m) = 1,

on the non-Lucas branches by a 2-adic Kummer criterion. Sufficiency needs an Artin-type hypothesis (H), which follows
from the announced extended Riemann hypothesis (ERH) for Dedekind zeta functions. Those packages list as open: Pell
equations r² − dt² = w with w ≠ 1, and shifted forms pq = αr + βt + c with c ≠ 0, described there as "not
divisibility-type". They also ask for an explicit form of (H). This package treats all three.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Any norm w ≠ 0, c = 0.** Each of the finitely many orbits ±γᵢεᵏ of r² − dt² = w gives the same structure as w = 1 with g replaced by gγᵢ. On instances whose orbits are all non-Lucas ((gγᵢ) ≠ (gγᵢ)′), the 2-adic Kummer criterion is necessary and sufficient, so solvability is decidable | necessity PROVED; sufficiency and decidability CONDITIONAL on announced ERH |
| Lemma 2.1 | **Shifted forms c ≠ 0.** Put Δ := dc² + wN(g). For a good prime ℓ, ℓ divides n_k = αr_k + βt_k + c iff εᵏ ∈ {ρ₊, ρ₋} in the residue field, where ρ± = (−c√d ± √Δ)/(gγ) are the roots of gγX² + 2c√d·X − (gγ)′ | PROVED |
| Thm 2 | **c ≠ 0 and Δ a rational square** (or Δ = 0): ρ± are norm-one elements of K = Q(√d). If neither is a unit, the criterion becomes a ∈ ±⟨C₊(k) ∪ C₋(k)⟩ (2-adic Kummer classes of ρ±ε^{−k}). It is necessary and computable, and sufficient. Example: pq = 11r + 19t − 1, r² − 2t² = 1 (Δ = 121) | necessity PROVED; sufficiency CONDITIONAL on announced ERH |
| Thm 3 | **c ≠ 0 and Δ not a rational square:** every good prime dividing any n_k splits in Q(√Δ). This gives an unconditional "genus" obstruction. Example: pq = t + 1, r² − 2t² = 1, (p, q, r, t) ≡ (5, 5, 1, 0) mod 12 is congruence-consistent and unsolvable | PROVED (unconditional) |
| Thm 4 | **Explicit (H).** There is an absolute C such that some admissible prime ℓ (Frobenius in C, ε near-primitive outside Q′) satisfies log ℓ ≤ C(κ·log(3 + n_M + log rad d_M + log ε) + log f), where κ ≤ [M : M^ab] and f is the conductor of M^ab. This is a Pell-unit analogue, with a Frobenius condition, of the Fan–Pollack bound | CONDITIONAL on announced ERH |
| Cor 5 | Solvable non-Lucas instances (and those of Thms 1–2) have solutions whose height is bounded explicitly. The bound is triple-exponential in the number of prime factors used | CONDITIONAL on announced ERH |
| Rem 6 | Bookkeeping gap in the earlier sufficiency proof: odd primes dividing q − 1 (from adjoined ζ_q) enter [M′ : Q] but were not put into Q′. Fix: close the set Q₂ under q ↦ odd prime factors of q − 1 | PROVED (correction; the result is unaffected) |
| Obs 7 | Neither GRH statement moves ν_exp, one-index Pell-exponential equations or rank-one Skolem instances. These are decidable directly or undecidable by definability. GRH only enters Pell problems through divisor distribution (Artin type) | observation |

Which GRH: every conditional item uses the **announced ERH** (L. Alpöge and coauthor, December 2026, statement
released without proof), for the non-abelian Kummer fields K(ζ_q, ε^{1/q}). The Lean-verified GRH for Dirichlet
L-functions (Alpöge with Claude, November 2026) does not suffice for any of them. It covers only the abelian layer
(classes modulo the conductor f), which the proofs use unconditionally through Brun–Titchmarsh anyway.

## Known versus new

- Known: Hooley's method (1967), and Lenstra (1977) and Moree–Stevenhagen (2001) for Frobenius and torus variants.
  The effective Chebotarev theorem under GRH is due to Lagarias–Odlyzko (1977), and the Brun–Titchmarsh inequality
  is due to Montgomery–Vaughan. Fan–Pollack (arXiv 2505.05601) show under GRH that the least prime with g as a
  primitive root is ≪ log¹⁹(2|g|). Johnston–Naik (arXiv 2610.08569) prove an almost-all version. Theorem 4 follows
  their pattern with a cruder, unspecified exponent, which also depends on κ.
- New here: the reduction of w ≠ 1 and of c ≠ 0 with square Δ to the existing criterion, the splitting obstruction
  of Theorem 3, the uniform Frobenius-conditioned bound of Theorem 4 (error terms controlled through the abelian
  part), and the bookkeeping correction in Remark 6. The earlier README statement that c ≠ 0 is "not
  divisibility-type" is corrected: it is a two-target divisibility problem.

## Weakest step

Theorem 4, range (b): the Brun–Titchmarsh loss is controlled only through the abelian quotient. This is why κ
appears in the exponent. A Chebotarev Brun–Titchmarsh bound uniform in non-abelian degree would remove it.
Theorem 2 reuses the earlier Lemmas 2–4 with target ρ±ε^{−k} in place of ωε^{−2k}. That substitution is checked
line by line, but only once.

## Open questions

- Theorem 3 case: sufficiency. Is "split in Q(√Δ)" together with a 2-adic Kummer condition in L = K(√Δ) complete?
  The expected answer is yes under ERH, by Hooley's method in L. The case is not written.
- Unit targets (one of ρ± a unit, e.g. pq = r + 3t + 1, d = 2, where ρ₋ = −1), and fixed multipliers. These are
  Lucas-type and expected to be unconditional.
- Remove κ from the exponent in Theorem 4, and replace the triple-exponential height bound of Corollary 5 by a
  polynomial-in-ℓ one.
- u, v ≠ 0 (r² − dt² = up + vq + w): not touched.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (ExtendedRiemannHypothesis).
L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026 (only to note what it does not
give here). C. Hooley; H. W. Lenstra Jr.; P. Moree and P. Stevenhagen; J. C. Lagarias and A. M. Odlyzko;
H. L. Montgomery and R. C. Vaughan; J.-P. Serre; S. Fan and P. Pollack; D. R. Johnston and S. Naik; A. Schinzel;
F. Bartolome, Yu. Bilu and F. Luca. Builds on repository packages ProductPellNonLucasBranches, ProductPellNonLucasBadPrimes,
ProductPellLucasBranches, ProductPellArtinHypothesisFromAnnouncedERH, ProductPellArtinHypothesisUnderAnnouncedERH.

Proofs: [Proof.md](Proof.md).
