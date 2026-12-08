# CyclicReductionInArithmeticProgressionsUniformDichotomy

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

Akbal and Güloğlu proved, under the generalized Riemann hypothesis for the fields Q(E[d])Q(ζ_n), that the primes
p ≡ a (mod n) at which E(F_p) is cyclic have density C_{E,a,n}, and asked when only finitely many such primes exist;
Jones and Lee answered their question with explicit families where C_{E,a,n} = 0 for non-obvious reasons. This package
proves, from the announced extended Riemann hypothesis and the announced uniform Serre open-image statement
(L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public), a dichotomy that
is uniform over all non-CM curves: for a fixed modulus n, the density is either zero, in which case essentially every
prime in the class has non-cyclic reduction, or bounded below by a constant depending only on n.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For non-CM E/Q and gcd(a, n) = 1: #{p ≤ x : p ≡ a (n), E(F_p) cyclic} = C_{E,a,n} li(x)(1 + o(1)), C_{E,a,n} the Haar measure of the good set with det ≡ a (mod n) | PROVED from ExtendedRiemannHypothesis.lean (Akbal–Güloğlu; KNOWN-IMPLICATION) |
| Thm 2 | (unconditional group theory) Let L ≥ 5 be such that the mod-ℓ image of E is GL₂(F_ℓ) for all ℓ > L, and M = lcm(n, ∏_{p≤L} p). Either C_{E,a,n} = 0, and then E(F_p) is non-cyclic for every prime p ≡ a (mod n) with p ∤ M·N_E; or C_{E,a,n} ≥ (1 − 1/(2L(L+1))) / \|G_E(M)\| ≥ 1/(2 \|GL₂(Z/n)\| ∏_{p≤L, p∤n} \|GL₂(F_p)\|) | PROVED (unconditional, about the constant) |
| Cor 3 | For every n there is an explicit c(n) > 0 such that for every non-CM E/Q and every a coprime to n: either all but finitely many primes p ≡ a (n) have non-cyclic reduction (the exceptions lie among p ≤ 2^(2^161) and p \| nN_E), or the cyclic ones have density ≥ c(n) = (2 \|GL₂(Z/n)\| ∏_{p ≤ 2^(2^161)} p⁴)^(−1) | PROVED from ExtendedRiemannHypothesis.lean and SerreUniformityQuestion.lean `SerreUniformityRatAbove (2^2^161)` |
| Thm 4 | Number fields: for [F:Q] ≤ d, n ≥ 1 and a Frobenius condition in Gal(F(ζ_n)/F), the same dichotomy holds with a constant depending only on d and n | PROVED from ExtendedRiemannHypothesis.lean and `LargeImageAbove (2^2^2^20)` (density statement: sketch) |

## Known versus new

Known: Theorem 1 (Akbal–Güloğlu, GRH for the Dedekind zeta functions of Q(E[d])Q(ζ_n), which the announced ERH
covers); "C_{E,a,n} = 0 implies finitely many cyclic primes" (Chebotarev; Jones–Lee, Remark 1.6). New: the uniform
lower bound c(n) and the sharper form of the zero case (exceptions confined to p | M N_E), both from the entanglement
lemma of CyclicReductionDensitiesUniformLowerBound extended to prime-power levels (Lemma 1 below). We did not find
uniform lower bounds for C_{E,a,n} in the literature.

## Weakest step

Theorem 4 uses the number-field version of the conditional density theorem with a Frobenius condition in F(ζ_n)/F,
which follows from Campagna–Stevenhagen's argument with the extra cyclotomic condition but is not stated there in
that form; over Q, Theorem 1 is Akbal–Güloğlu's theorem as stated.

## Open questions

1. The CM case (the entanglement lemma fails for Cartan normalisers).
2. A constant c(n) polynomial in 1/n with an absolute (not tower-type) factor; this would need Serre's uniformity with
   a small explicit bound, which is not part of the announcement.

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (alpo.ge/statements_only.tar.gz): ExtendedRiemannHypothesis,
SerreUniformityQuestion. Y. Akbal, A. M. Güloğlu; N. Jones, S. M. Lee; J.-P. Serre; F. Campagna, P. Stevenhagen;
L. E. Dickson.
