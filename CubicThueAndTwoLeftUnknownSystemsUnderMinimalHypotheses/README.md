# Cubic Thue equations and two-left-unknown bilinear systems under minimal hypotheses

**Status: Theorem 1 and Corollary 2 are conditional on an effective polynomial Hall bound for Mordell curves, which follows from effective abc over Q. Theorem 3 is conditional on polynomial height bounds for Thue equations with the form in the input (hypothesis PolyThue). Proposition 4 is unconditional; it is a cited result plus a one-line reduction. Remark 5 is a sketch. Informal, not independently audited.**

BLIN_2 asks: given integer matrices A₁, A₂ and a vector c, is there x ∈ Z² and y ∈ Z^N with (x₁A₁ + x₂A₂) y = c? It is decidable and NP-hard under deterministic reductions (FewLeftUnknownsThreeToFive). Its decision procedure splits into eight branches (FewLeftUnknownsFeasibilityTable). Branches (i)–(v) have polynomial witnesses unconditionally. The other three are:

- (vi) a Thue equation P(a, b) = d with P irreducible of degree ≥ 4, where the degree is part of the input;
- (vii) the same with P cubic;
- (viii) a Pell equation in a residue class, P(a, b) = d with P indefinite quadratic, (a, b) primitive and ≡ (a₀, b₀) mod Q.

Two earlier statements disagree about what is needed. One says BLIN_2 is NP-complete conditional on an announced plane-curve height bound (TwoLeftUnknownBilinearSystemsAreNPComplete, `c7a092c`). The other says that under effective abc, BLIN_2 is in NP on 7 of 8 branches, with the Pell branch open and out of reach of abc (EffectiveABCPutsHyperbolicThreeTermFamiliesInNP, `ec1326f`; DividingLinesOfComplexityUnderABC, `db91ea4`). This package settles the hypotheses branch by branch.

## Results

| # | Statement | Hypothesis | Status |
|---|---|---|---|
| 1 | THUE₃ ∈ NP. Every integer solution of F(x, y) = m, with F a binary cubic of discriminant D ≠ 0 and m ≠ 0, has bit length polynomial in the input. With Baker's explicit abc the bound is explicit | effective polynomial Hall (⇐ effective abc over Q) | proved conditionally |
| 2 | Branch (vii) of BLIN_2 is in NP | same | proved conditionally |
| 3 | BLIN_2 is NP-complete under deterministic reductions | PolyThue (⇐ announced plane-curve bound, or ⇐ uniform effective abc over number fields with constant polynomial in the degree) | proved conditionally |
| 4 | Branch (viii) (Pell in a residue class) is in NP | none | cited (Lagarias; `c7a092c` for primitivity) |
| 5 | THUE₄ ∈ NP under an effective polynomial Lang–Stark bound for integral points on y² = x³ + Ax + B | effective polynomial Lang–Stark | sketch |
| 6 | Branch (vi) from effective abc over Q alone, i.e. Thue forms of unbounded degree: no route known | — | open |

## Hypotheses

- **Effective polynomial Hall (Hall_eff).** There are computable A, B such that every integral point (X, Y) on Y² = X³ + k, k ≠ 0, has log abs(X) ≤ A log abs(k) + B. Effective abc over Q implies it with any A > 2 (ec1326f, Theorem 4). Baker's explicit abc gives A = 48, B = 7.2·10¹² (ExplicitABCCertificateBounds, `4f97ed0`).
- **PolyThue.** There is a polynomial p such that, for every binary form F ∈ Z[x, y] of degree n ≥ 3 with nonzero discriminant and every m ≠ 0, every integer solution of F(x, y) = m has log max(abs(x), abs(y)) ≤ p(n, h(F), log abs(m)).

PolyThue follows from the announced plane-curve height bound. That bound reads h ≤ (15δ)^{2·10⁹}(1 + H) + (15δ)^{4·10¹⁶} over Q, which is polynomial in the degree δ with a fixed exponent. It also follows from uniform effective abc over number fields with C(1, D) ≤ D^{O(1)}, through Siegel's identity in the field of three roots, of degree ≤ n(n − 1)(n − 2). The sketch is as in ec1326f, Theorem 6, with fixed ε = 1. The bad primes and the root discriminant contribute only polynomially. The standard conjecture does not specify how C(ε, D) depends on D. The announced fixed-degree constant is a tower in D, which is not enough.

## Theorem 1 (cubic Thue in NP from a Hall bound)

**Theorem 1.** Assume Hall_eff. Let F = (a, b, c, d) be a binary cubic with discriminant D ≠ 0 and let m ≠ 0. Every integer solution of F(x, y) = m satisfies

log max(abs(x), abs(y)) ≤ κ · (A (log abs(432 D) + 2 log abs(m)) + B + h(F) + 1),

where κ is an absolute constant. In particular THUE₃ ∈ NP: the certificate is the solution itself.

*Proof.* Let H = (b² − 3ac) x² + (bc − 9ad) xy + (c² − 3bd) y² be the Hessian and G the cubic covariant (the Jacobian of F and H). The classical syzygy is 4H³ = G² + 27 D F². At a solution, multiplying by 16 gives (4G)² = (4H)³ − 432 D m². So (X, Y) = (4H(x, y), 4G(x, y)) is an integral point on the Mordell curve Y² = X³ + k with k = −432 D m² ≠ 0. By Hall_eff, h₀ := H(x, y) satisfies log abs(h₀) ≤ A log abs(k) + B.

Now (x, y) is a common zero of F − m and H − h₀. F and H have no common linear factor over Q̄: by SL₂-covariance it suffices to check F = xy(x + y), where H = x² + xy + y² does not vanish at the three roots. The two affine curves therefore share no component. A common component would make the degree-6 form m²H³ − h₀³F² vanish on it. Since F − m is not constant on any line through the origin, that form would vanish identically, forcing F² | H³, which is impossible. If h₀ = 0, then H = 0 is a pair of lines through the origin, on which F = m has at most six points.

After a unimodular change of variables of polynomial size, which makes both polynomials monic in y up to constants, the resultant R(x) = Res_y(F(x, y) − m, H(x, y) − h₀) is a non-zero polynomial of degree ≤ 6. Its coefficients have bit length polynomial in h(F), log abs(m) and log abs(h₀). An integer root x has abs(x) ≤ 1 + max abs(coefficient), and y is bounded in the same way. ∎

**Corollary 2.** Under Hall_eff, branch (vii) of BLIN_2 is in NP. *Proof.* The branch asks for a solution of P(a, b) = d in a residue class with primitivity, where d ranges over a computable list of divisors. By Theorem 1 every solution has polynomial bit length, so the extra conditions are checked on the witness. ∎

Compared with ec1326f, Theorem 6 (d = 3), the hypothesis drops from uniform effective abc over sextic fields to effective abc over Q, and in fact to the weaker Hall_eff. The mechanism is the one of `c7a092c`, Result 1, with the announced statement replaced by the abc-derived Hall bound.

## Theorem 3 (BLIN_2 NP-complete under PolyThue)

**Theorem 3.** Under PolyThue, BLIN_2 is NP-complete under deterministic polynomial-time reductions. It is not in coNP unless NP = coNP.

*Proof.* Membership: branches (i)–(v) are unconditional (FewLeftUnknownsFeasibilityTable). PolyThue gives (vi) and (vii), since all solutions of the Thue equation have polynomial bit length and the side conditions are checked on the witness. (viii) is Proposition 4. Once (x₁, x₂) is fixed, a solution y of polynomial size exists by the Hermite normal form. Hardness: the deterministic reduction of FewLeftUnknownsThreeToFive (R6.2). The coNP remark is the standard consequence of NP-hardness. ∎

This is `c7a092c`, Result 4, with the hypothesis isolated. The point of isolating it: **no form of abc used in the repository supplies PolyThue.** Effective abc over Q gives it for n = 3 (Theorem 1). Uniform effective abc over number fields gives it for each fixed n (`ec1326f`, Theorem 6), but not uniformly in n unless the constant is polynomial in the degree.

## Proposition 4 (the Pell branch is in NP, unconditionally)

Substitute a = a₀ + Qs and b = b₀ + Qt. Then "P(a, b) = d and (a, b) ≡ (a₀, b₀) mod Q" becomes the single binary quadratic Diophantine equation P(a₀ + Qs, b₀ + Qt) = d in (s, t), with coefficients of polynomial bit length. Lagarias proved that solvability of binary quadratic Diophantine equations is in NP, with certificates given by compact representations of quadratic integers (Buchmann–Thiel–Williams). The primitivity condition is handled in `c7a092c`, Result 3: the certificate includes the factorisation of d, and only primes p with p² | d need checking. So the branch is in NP. abc plays no role. The (2, 2) "line" of `db91ea4` bars height bounds there, but not NP-membership.

## Remark 5 (quartic Thue, sketch)

For a binary quartic F with invariants I, J, Hessian H (a quartic) and sextic covariant G, the classical syzygy expresses G² as a cubic polynomial in H with coefficients in Z[I, J]·F, F² and F³. At F(x, y) = m it gives an integral point on a Weierstrass curve Y² = X³ + A X + B with log max(abs(A), abs(B)) polynomial in the input. An effective polynomial Lang–Stark bound, log abs(X) ≤ α log max(abs(A), abs(B)) + β for integral points, then bounds H(x, y). As in Theorem 1, F and H are coprime, so THUE₄ ∈ NP. We did not check the normalising constants of the syzygy, and we know of no derivation of a polynomial Lang–Stark bound from abc. Hence: sketch, conditional on a named hypothesis.

## Open questions

1. Does effective abc over Q (with no degree uniformity) give PolyThue, or even THUE₄ ∈ NP?
2. Does some form of uniform abc over number fields, consistent with Masser's discriminant examples, have a constant polynomial in the degree? That would make BLIN_2 NP-complete from abc alone.
3. Is THUE₃ NP-hard? No hardness mechanism is known on genus-one curves with finitely many integral points.

## Credits

Classical: the Hessian and cubic covariant of a binary cubic and the syzygy 4H³ = G² + 27DF² (Cayley, Hermite; see Mordell's *Diophantine Equations* and Cremona's work on reduction of binary forms); Thue, Baker (effectivity); Hall's conjecture and its derivation from abc (Lang; Danilov and Elkies on optimality); Lagarias (succinct certificates for binary quadratic Diophantine equations); Buchmann, Thiel and Williams (short representations of quadratic integers); Siegel (identity for Thue equations); Vojta and Masser (abc over number fields with discriminant term); Baker (explicit abc, 2004). Repository packages cited by name and commit are informal and unaudited. New here: the reduction of the cubic branch to the Hall bound alone, the isolation of PolyThue as the exact hypothesis for NP-completeness of BLIN_2, and the reconciliation of the two earlier statements.
