# Pell-type conic families are NP-hard

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

Question: fixed-shape families of conics with two points at infinity are NP-hard (under Las Vegas reductions) in the split case (bv + c)w = a and in the compact case x² + b y² = a. The non-compact non-split case x² − b y² = a was open, because for a fixed real quadratic field the fundamental unit absorbs every congruence the reduction needs.

| # | Statement | Status |
|---|---|---|
| 1 | x² − b y² = a (parameters a, b; Pell-type conic fibres, non-compact real locus) is NP-hard under Las Vegas reductions; it is in NP | PROVED from the announced ExtendedRiemannHypothesis (membership in NP: KNOWN, Lagarias) |
| 1.1 | For D = 9^k + 2 the units of Z[√D] are ±(9^k + 1 + 3^k√D)^j, all ≡ ±1 mod 3^k | PROVED (continued fraction [m; m, 2m]) |
| 2 | The split family needs only two parameters: (bv + 2)w = a is NP-hard under Las Vegas reductions | PROVED (Gallagher 1972; unconditional) |
| 3 | Every real type of conic family (split, compact, Pell) carries an NP-hard family: for binary quadrics the real place decides nothing | PROVED (from 1 and earlier results) |

Idea: let the field move with the instance. In Q(√(9^k + 2)) the fundamental unit is ≡ 1 mod 3^k, so the cyclic 3-adic quotient Z/3^{k−1} of (O/3^k)^×/(Z/3^k)^× survives, and choosing between a prime and its conjugate encodes PARTITION exactly as for the ellipse. The small regulator (≈ 2k log 3) makes sampling the primes polynomial.

Known versus new: membership in NP (Lagarias), the Manders–Adleman and Gallagher inputs, and effective Chebotarev (Lagarias–Odlyzko) are known. NP-hardness of a Pell-type conic family was not found in the literature.

Weakest step: Lemma 2.1, the prime sampling in a fundamental sector of the unit group, which uses the Lagarias–Odlyzko bound for the class field of a generalized ideal class group of the moving field; constants written once.

Open questions:
1. Remove the ERH input (a Gallagher-type theorem for these moving ray classes) or derandomise.
2. One-parameter conic families.
3. Norm-form tori of degree ≥ 3; the obstacle is jointly controlling the classes of the three degree-one primes above a split prime.

Credits: K. Manders and L. Adleman; J. C. Lagarias; J. C. Lagarias and A. M. Odlyzko; P. X. Gallagher; M. Agrawal, N. Kayal and N. Saxena. The announced ExtendedRiemannHypothesis is due to L. Alpöge (announced December 2026, full proof not yet public).
