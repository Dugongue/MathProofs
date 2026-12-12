# Semilocal rings at odd-type primes are Diophantine by one formula in every algebraic field

**Status: written proof, not independently audited. PARTIAL** toward the open problem "ℤ Diophantine in an infinite algebraic field", which this package does not settle.

## Context

All results rest on (★): ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, 2612.08971). In an infinite algebraic field L, the remaining route to ℤ was a *tower-uniform* existential definition of rings of integers: one formula defining O_F in F for every layer F of a tower exhausting L. This package proves the semilocal half of that, uniformly in every algebraic field at once.

## Main theorems

Fix distinct primes p, q ≥ 23 and a, b ∈ ℚ, a > 0, with (a, b)_ℚ ramified exactly at {p, q}. Let ψ_{p,q}(t) be Poonen's formula with 8 unknowns: t = 2x_1 + 2y_1, where x and y are quaternions of reduced norm 1.

- **Theorem 1.5 (number fields).** ψ_{p,q}(M) is the set of t integral at every prime of M above p or q with odd local degree.
- **Theorem 2.1 (every algebraic field).** For every algebraic L/ℚ, ψ_{p,q}(L) is the set of t integral at every *odd-type* prime of L above p or q. A prime is of odd type when all its finite-layer local degrees are odd. The proof combines Hasse–Minkowski in each layer, a Weil character-sum lemma (this is why p, q ≥ 23), weak approximation, and König's lemma on the tree of odd primes.
- **Corollary 2.2.** For every finite set Q of primes ≥ 23, one parameter-free formula, independent of L, defines integrality at the odd-type primes above Q in every algebraic field.
- **Corollary 2.3.** In fields all of whose primes above p and q are of odd type, ψ_{p,q} defines the full semilocal ring O_{L,{p,q}}. In unions of odd-degree fields every rational prime has an odd-type prime above it.
- **§3 (barriers).** This does not give ℤ. Three reasons:
  1. An existential formula controls only finitely many rational primes; the number-field definitions intersect over all quaternion algebras, which is a universal quantifier.
  2. Primes of even type are invisible to every Hilbert-symbol method over ℚ.
  3. A Diophantine-stable rank-one curve together with semilocal integrality gives only (ℤ, +) with p-adic valuation comparison. Its existential theory is decidable by Lipshitz.

## What changed versus earlier packages

- **H10EveryNumberFieldOpenProblemsAfterSevenRounds**, item 5 and Remark 1.3: the needed tower-uniform definition is now available for every semilocal ring at odd-type primes. The gap is narrowed to passing from finitely many fixed primes to all primes.
- **UniformDiophantineIntegersAcrossNumberFields** (no single formula defines ℤ along a cofinal family in a large field): semilocal rings, unlike ℤ, *are* uniformly definable in all algebraic fields at once. In large fields such as ℚ^tr the odd-type set may be empty, and then the formula defines L itself, which is consistent with Fehm's theorem.

## Open questions

1. Is O_L Diophantine in L for some infinite algebraic L, for example a union of odd-degree fields in which every prime is of odd type?
2. Is there an existential formula controlling infinitely many rational primes at once in some infinite algebraic field, for example through a family of quaternion algebras parametrised by a Diophantine subset of L?
3. Even-type primes: a non-quaternion local invariant (cyclic algebras of odd degree) for towers with 2-power local degrees.

## Credits

B. Poonen (the S + S construction), J. Koenigsmann, J. Park, K. Eisenträger–T. Morrison, A. Shlapentokh (definability in infinite algebraic extensions; overlap with these methods is likely), J. Robinson, L. Lipshitz, A. Weil. Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971).
