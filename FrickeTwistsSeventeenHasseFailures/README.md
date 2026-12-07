# Fricke twists of X_0(17): elementary Hasse principle failures and infinite families

**Status: written proof, not independently audited.** Informal proofs. Classical inputs quoted: quadratic reciprocity
facts mod 17, Hensel's lemma, the Weil bound for genus one, Dirichlet's theorem, Hecke's theorem on primes in ray
classes. A machine evaluation of finitely many Legendre symbols was used only as a consistency check (Section 5 of
Proof.md), never as a proof step for the theorems.

## Question

Hexagon work 2612.00656 decides rational solubility of the 1218 nontrivial twists C_D : D y^2 = F(t),
F = t^4 + 2t^3 − 39t^2 − 176t − 212 (the Fricke twists of X_0(17)), |D| ≤ 2000, and finds 57 that are everywhere locally
soluble without rational points. Its proofs use modular symbols, Kolyvagin, and for five rank-one cases Gross–Zagier
and coset computations. Can these failures be proved by elementary descent, and are there infinitely many?

## Results

| # | statement | status |
|---|---|---|
| Lemma 1 | F(x,z) = N_{K/Q}((x + ωz)^2 + 4ε^{-1}z^2), K = Q(√17), ω = (1+√17)/2, ε = 4+√17; the two conjugate factors have resultant 17^2 | PROVED |
| Lemma 2 | For coprime x, z every prime p ≠ 17 dividing F(x,z) splits in Q(√17) | PROVED |
| Lemma 3 | If v_17(F(x,z)) is odd then it is 1 or 3 and F(x,z)/17^v ≡ 4z^4 (mod 17) | PROVED |
| Prop 4 | Closed form of local solubility: an odd prime p ≠ 17 dividing d must satisfy (p/17) = 1, and if p ≡ 1 (mod 4), ε must be a square modulo a prime above p (automatic when p ≡ 3 mod 4) | PROVED (agrees with Lemma 7.1 of 2612.00656) |
| Thm 6 | Descent over Q(√17): a rational point gives one of 2^k explicit classes δ (k = number of odd prime factors of d other than 17) satisfying explicit 2-adic, 17-adic and p-adic tests; if all classes fail, C_d is a Hasse failure | PROVED |
| Thm 7 | If d = 17m, C_d is everywhere locally soluble and ∏_{p∣m} (p/17)_4 = −1, then C_d(Q) = ∅ (a Reichardt-type argument over Q) | PROVED |
| Cor 8 | For every prime q ≡ 3 (mod 4), q ≡ 2, 8, 9, 15 (mod 17), both C_{17q} and C_{−17q} violate the Hasse principle. Infinitely many | PROVED |
| Cor 9 | Prime twists: q ≡ 3 (mod 4), (q/17) = 1, q = N(a + bω) with a + bω ≫ 0: if a + 5b ≡ 1 or q (mod 8) then C_q violates the Hasse principle. A dual criterion for C_{−q}, q ≡ 1 (mod 4) | PROVED |
| Cor 10 | Infinitely many primes q satisfy Cor 9(a) | PROVED (via Hecke) |
| Check | Theorem 6 proves emptiness for 33 of the 57 failures of 2612.00656, including all five with rank-one Jacobian, and rules out none of its 122 soluble twists | machine-evaluated instance of a PROVED criterion; 15 cases checked by hand |
| — | The other 24 failures (all prime-discriminant failures among them, e.g. D = 53, 149, 281) | CONDITIONAL on 2612.00656 |

## Method

F is a norm from Q(√17) of a binary quadratic form whose conjugates have resultant 17^2. As in Reichardt's proof for
2y^2 = x^4 − 17, this forces every prime factor of F(x,z) to be a square mod 17 and pins the 17-adic and 2-adic shape of
the factor. The descent class of a rational point is then determined up to 2^k choices, each tested locally.

## Open questions

1. The 24 remaining failures pass every test of Theorem 6. Is there an elementary (second-descent or Cassels–Tate)
   proof for D = 53?
2. Are there infinitely many prime fundamental discriminants D (Clark's "prime twists") with C_D a Hasse failure?
   2612.00656 gives 17 in |D| ≤ 2000, conditionally on that work.
3. Is the density of Hasse failures among locally soluble twists positive?

## Credits

- Hexagon 2612.00656, "Exactly 57 Fricke twists of X_0(17) with |D| ≤ 2000 fail the Hasse principle" (AI-produced, as
  stated there): the equation, Lemma 7.1 and the classification tables used for comparison.
- P. L. Clark, "Galois groups via Atkin–Lehner twists", Proc. AMS 135 (2007), and "An anti-Hasse principle for prime
  twists" (arXiv math/0609465); Gonzalez for the quartic.
- The Reichardt–Lind method. No priority is claimed beyond the statements given; a literature check found no earlier
  infinite family for this genus-one curve, but it was not exhaustive.
