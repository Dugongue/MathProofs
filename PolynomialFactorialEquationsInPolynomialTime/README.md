# Polynomial–factorial equations are decidable in polynomial time for every fixed degree

**Status: written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.**

## Question

The factorial is Diophantine (Matiyasevich), so equations mixing polynomials and n! are a natural fixed-shape corner
of Hilbert's tenth problem. Luca (2002) showed that abc implies finiteness of P(x) = n! for every P ∈ Z[x] of degree
≥ 2; Overholt and Dąbrowski did n! + A = y^2. Unconditionally, finiteness is known only for special P (Berend–Harmse
for irreducible P). The abc inequality over Q with an explicit constant, c ≤ tower(3, 12n + 90)·rad(abc)^(1+1/(n+1))
(AbcInequalityRationals.lean, announced by L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz; full
proof not yet public), is now available. What is the exact complexity of these families?

Notation: h = log max(1, |c_0|, …, |c_d|) for P = Σ c_i x^i; M' = d^d·c_d^(d−1)·M.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Let P ∈ Z[x] have degree d ≥ 2 and M ∈ Z \ {0}. Every solution (x, n) of P(x) = M·n! has n ≤ e^(6d+2) + 2d·2^(2^(24d+90)) + 10d^3·(h + log 2d) + 4d·log\|M\| + 1 | PROVED, using AbcInequalityRationals.lean; finiteness KNOWN-IMPLICATION (Luca) |
| 2 | **For every fixed d ≥ 2, the problem "given P of degree d and M, does P(x) = M·n! have an integer solution?" is in P** (n is bounded linearly in the input length, so n! has polynomially many bits) | PROVED, same |
| 3 | If P is a constant times a d-th power of a linear form, unconditionally n ≤ max(10^4, 10L·log(L + 2)) with L = log_2\|M'\| + 1 | PROVED (unconditional; Bertrand-type prime count) |
| 4 | For A ≠ 0, every solution of y^m = n! + A with \|y\| ≥ 2, m ≥ 2 (y, m, n all unknown) has n ≤ 2·2^(2^114) + 6 log\|A\| + 5200 and m ≤ log(n! + \|A\|)/log 2; "given A, is n! + A a perfect power?" is in P | PROVED, using AbcInequalityRationals.lean |
| 5 | For P not a constant times a power of a linear form, the same holds with n! replaced by any integer sequence u_n with log rad(u_n) ≤ αn and log\|u_n\| ≥ βn log n (α, β > 0 fixed, u_n computable in time polynomial in its bit length), e.g. the superfactorial ∏_{k ≤ n} k! | PROVED, same |
| 6 | Before the announcement no decision procedure was known for P(x) = n! when P has a linear factor and is not a power of it (e.g. x(x+1) = n!, Erdős problem #393 context) | remark (literature as recorded in the catalogue) |

## Known versus new

Known: abc ⇒ finiteness of P(x) = n! (F. Luca, Glasnik Mat. 37 (2002) 269–273), of n! + 1 = m^2 (Overholt), of
n! + A = y^2 (Dąbrowski); irreducible P unconditionally (D. Berend and J. E. Harmse, cited from the literature, not
re-read); n! is never a perfect power for n ≥ 2 (Bertrand's postulate). These are entries I #5–#7 of the catalogue
ConditionalLiteratureDischargedByAnnouncedStatements.

New here: the explicit bound and its linearity in the height of P and in log|M| (which is what makes the decision
problem polynomial time for each fixed degree), the variable-exponent version n! + A = y^m with all three unknowns and
its polynomial-time decision, and the axiomatic form 5. We did not find these stated.

## Weakest step

The gcd bookkeeping in Lemma 1.2 (reducing y^d + Q(y) = M'·n! to a coprime abc triple when Q(0) = 0), and the crude
coefficient-height estimates for the Tschirnhaus transform. Neither affects the shape (linear in h) of the bound.

## Open questions

1. The constant 2^(2^(24d+90)) makes the polynomial-time algorithm purely theoretical. Is there a practical bound for
   x(x+1) = n!?
2. With d in the input, is the problem still in P? The bound is doubly exponential in d.
3. Equations F(x, n!) = 0 with F ∈ Z[x, z] arbitrary: components on which x is a polynomial in z (e.g. 2x = z) give
   infinitely many solutions; is the whole family decidable under the announced abc?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityRationals);
full proof not yet public. F. Luca; M. Overholt; A. Dąbrowski; D. Berend and J. E. Harmse; P. Erdős; J. Bertrand and
P. Chebyshev; J. B. Rosser and L. Schoenfeld; D. Masser and J. Oesterlé (abc); Y. Matiyasevich; A. K. Lenstra,
H. W. Lenstra and L. Lovász.

Proofs: [Proof.md](Proof.md).
