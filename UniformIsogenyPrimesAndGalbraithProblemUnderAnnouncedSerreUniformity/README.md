# Uniform isogeny primes and Galbraith's problem under the announced Serre uniformity

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

L. Alpöge and a coauthor announced, December 2026 (alpo.ge/statements_only.tar.gz; full proof not yet public), a Lean statement `SerreUniformityQuestion.lean`. Its clause `LargeImageAbove` says: for every number field F and every non-CM elliptic curve over F, the mod-p image contains SL_2(F_p) as soon as p > c·[F:Q]^4, c = 2^(2^(2^20)), and is all of GL_2(F_p) if moreover p ∤ disc F. The bound is **polynomial in the degree and uniform over all fields of that degree**. We read off the consequences for isogenies, modular curves and Galois orbits.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 0 | `StrongUniformity` is implied by `LargeImageAbove`; `SerreUniformity` is implied by `LargeImageAbove` for degree ≥ 3 and by `SerreUniformityRatAbove` over Q, so it is new only over quadratic fields | PROVED (comparison of bounds) |
| Thm 1 | Over every field of degree ≤ d, no non-CM elliptic curve has a rational p-isogeny or a point of order p for p > c·d^4, even when p divides disc F | PROVED from the announced LargeImageAbove |
| Thm 2 | For p > c·d^4 and every H ∌ SL_2(F_p) with −I ∈ H, the points of degree ≤ d on X_H(p) are cusps or CM points; the same holds for X_0(N) and X_1(N) when N has a prime factor > c·d^4 | PROVED from the same |
| Cor 2a | **Galbraith's problem for large primes: X_0^+(p)(Q) = {cusp} ∪ {CM points} for every prime p > 16c.** The remaining primes are a finite computation with the announced effective Mordell | PROVED from the same (+ EffectiveMordell for the reduction) |
| Cor 2b | Q-curves: X_0^*(N)(Q) is trivial whenever N has a prime factor > c·16^{ω(N)} | PROVED from the same |
| Cor 2c | Strong uniformity for isogeny primes over all quadratic fields: the non-CM isogeny primes lie in [2, 16c] | PROVED from the same |
| Thm 3 | T(d) = largest non-CM isogeny prime over fields of degree ≤ d satisfies (12 − o(1))·d ≤ T(d) ≤ c·d^4 | lower bound PROVED unconditionally (gonality via Riemann–Roch + Hilbert irreducibility); upper bound from LargeImageAbove |
| Thm 4 | Large Galois orbits, uniform in the height: non-CM j_1, j_2 linked by a cyclic N-isogeny satisfy [Q(j_1, j_2):Q] ≥ (P(N)/c)^{1/4} | PROVED from LargeImageAbove |
| Thm 5 | The exceptional set Exc(F) ⊆ [2, c[F:Q]^4] is computable relative to the F-points of a fixed finite list of genus-one modular curves. Over Q, Serre's uniformity question is reduced to X_ns^+(p)(Q), 37 < p ≤ 2^2^161, each decidable | PROVED from LargeImageAbove + RatAbove + announced effective Mordell, with Mazur, Bilu–Parent–Rebolledo, BDMTV, Serre |

## Known versus new

Known:
- Merel (torsion primes, exponential in d).
- Mazur and Kenku (isogenies over Q).
- Larson–Vaintrob: finiteness of isogeny primes for a fixed field, under GRH.
- Momose and Banwait: quadratic fields.
- Galbraith's conjecture for genus ≤ 6 (BDMTV, Adžaga et al., Arul–Müller).
- Abramovich's gonality bound.
- Zywina's framework for images.

New here, conditional on the announcement:
- uniformity over all fields of a given degree;
- the polynomial threshold c·d^4;
- the large-p case of Galbraith's problem;
- the height-independent Galbraith-orbit bound;
- the two-sided T(d);
- the redundancy among the four clauses.

The strong-uniformity question for isogeny primes was posed as open (arXiv 2302.08350).

## Weakest step

The moduli step in Theorems 2 and 5: a non-cuspidal point of X_H with j ≠ 0, 1728 and −I ∈ H gives a curve over its residue field whose image lies in H. This is standard. Add the bookkeeping of the fields of definition of the X_H(p) in Thm 5.

## Open questions

1. Prime-power isogeny degrees ℓ^e for small ℓ are not controlled. The announcement speaks only about mod-p images.
2. The exponent 4 against the linear lower bound (12 − o(1))d.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. J.-P. Serre; B. Mazur; M. Kenku; L. Merel; E. Larson, D. Vaintrob; F. Momose; B. Banwait, M. Derickx and coauthors; S. Galbraith; J. Balakrishnan, N. Dogra, J. S. Müller, J. Tuitman, J. Vonk; N. Adžaga and coauthors; V. Arul, J. S. Müller; Yu. Bilu, P. Parent, M. Rebolledo; D. Zywina; D. Abramovich; P. Deligne, M. Rapoport; D. Masser, G. Wüstholz; N. Elkies (Q-curves).

Proofs: [Proof.md](Proof.md).
