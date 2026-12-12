# Two-left-unknown bilinear systems are decidable over every principal ring of S-integers

**Status: written proof, not independently audited.** The decidability theorem covers principal R. For non-principal R one branch is left open (§5).

## Summary

BLIN_2(R) asks: given matrices A₁, A₂ and a vector c over R, are there x ∈ R² and y ∈ R^N with (x₁A₁ + x₂A₂)y = c? Over ℤ it is NP-complete. Over O_K for K ≠ ℚ its decidability was open (FewLeftUnknownsOverEveryNumberField). We prove:

- **Theorem A.** BLIN_2(O_{K,S}) is decidable, uniformly in (K, S) and the input, whenever O_{K,S} is a principal ideal domain.
- **Corollary B.** For every K, BLIN_2(O_{K,S}) is decidable for all S containing a computable finite S₀ (primes generating the class group). In particular it is decidable over O_K for every K of class number one: ℤ[i], ℤ[ζ₃], ℤ[√2], ℤ[(1+√5)/2], …
- **Theorem C.** Over every O_{K,S}, line instances and the branches e₂ = 0 and n₂ ≥ 3 are decidable. The remaining class-twisted branch reduces to a class-group condition along unit orbits.

## Method

1. By a determinantal-divisor criterion (Smith form over each localisation, then local-to-global over a Dedekind domain), solvability at x is the ideal inclusion (g_j(x)) ⊆ (f_i(x)). Here f_i, g_j are binary forms (minors of the pencil), apart from finitely many lines, which are decided by fractional-ideal arithmetic and principality tests.
2. Factor out the common parts and use Macaulay bounds for coprime binary forms. The inclusion becomes m_p(x) ≤ C_p([x]) at every prime: a content bound against a locally constant, computable function on ℙ¹(K_p). Outside a computable finite set Σ it says that [x] avoids the zeros of one form D₂ modulo p.
3. In the principal case, primitive representatives suffice, and the problem is: integral points of ℙ¹ ∖ Z(D₂) over O_{K,S∪Σ} meeting compact open sets at Σ. This splits into four cases:
   - n₂ ≥ 3: finite, effective S-unit equations (Baker–Győry; Alpöge statement 16);
   - n₂ = 1: strong approximation;
   - n₂ = 2: a finitely generated unit group meeting a compact open set, decided in finite quotients;
   - e₂ = 0: weak approximation.

## What changed versus earlier packages

- **FewLeftUnknownsOverEveryNumberField** (open item "BLIN_2(O_K) decidable for K ≠ ℚ?"): answered yes for every principal O_{K,S}, so for every K after inverting a computable finite set of primes. The non-principal case is reduced to one branch.
- **TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField**: the ℤ branches (Thue, Pell, local) reappear as n₂ ≥ 3, n₂ = 2 non-split and the rest, now over any principal O_{K,S}.

## Open questions

1. The class-twisted branch for non-principal O_{K,S} (e₂ ≥ 1, n₂ ≤ 2). Is BLIN_2(O_K) decidable for every K?
2. Is BLIN_2(O_K) in NP for fixed K ≠ ℚ? This needs compact certificates for relative unit orbits.
3. Is it NP-hard over O_K, by transferring the ℤ hardness reduction?

## Credits

H. J. S. Smith and the determinantal-divisor criterion (see M. Newman, *Integral Matrices*); A. Baker and K. Győry (effective S-unit equations); L. Alpöge et al. (Dec 2026, confirmed: effective Siegel and Mordell over number fields); H. Cohen (algorithms over Dedekind domains); J. Lagarias (binary quadratic certificates).

Full statements and proofs: [Proof.md](Proof.md).
