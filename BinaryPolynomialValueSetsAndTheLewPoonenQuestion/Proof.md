# Value sets of binary polynomials: proofs

## 0. The announced statement

`PolynomialValues.lean`, `Arithmetic.Deduction.BinaryValues.FewIfBelow`: for every f ∈ Q[x, y] such that the set
f(Z²) ⊂ Q is bounded below, there is a real C such that for every real N ≥ 2 and every finite set T of values of f on
Z² with |r| ≤ N for all r ∈ T, one has #T ≤ C·N/√(log N). Equivalently

  #(f(Z²) ∩ [−N, N]) ≤ C·N/√(log N)  for all N ≥ 2.

Nothing is claimed about f unbounded below (for those f(Z²) can be all of Z, e.g. f = x).

## 1. Theorem 1

**Theorem 1 (CONDITIONAL on `FewValues`).** If f ∈ Q[x, y] is bounded below on Z², then f(Z²) has asymptotic density 0
in the sense #(f(Z²) ∩ [−N, N]) = o(N). In particular f(Z²) ≠ Z≥0, and f(Z²) contains no set A ⊂ Z with
limsup #(A ∩ [0, N])/N > 0.

*Proof.* C·N/√(log N) = o(N). If f(Z²) = Z≥0 then f is bounded below and #(f(Z²) ∩ [−N, N]) = ⌊N⌋ + 1, contradicting
the bound for large N. The same for any A of positive upper density. ∎

Examples of sets that are therefore not contained in the value set of any bounded-below binary polynomial: Z≥0, any
residue class, the integers that are sums of three squares (density 5/6), the integers that are not squares.

## 2. Unconditional parts

**Proposition 2.**
(a) If f ∈ Q[x, y] has odd total degree d, then f is unbounded below on Z².
(b) If f has degree 2 and is bounded below on Z², then #(f(Z²) ∩ [−N, N]) = O(N/√(log N)).
(c) For f = x² + y² the count is ~ K·N/√(log N) with K > 0 (Landau), so the exponent 1/2 of log N in `FewValues` cannot
be improved.

*Proof.* (a) Let f_d ≠ 0 be the top homogeneous part. A nonzero binary form does not vanish on all of Z², so pick
(a, b) ∈ Z² with f_d(a, b) ≠ 0. Then g(t) = f(ta, tb) ∈ Q[t] has degree d (odd) and leading coefficient f_d(a, b), so
g(t) → −∞ as t → +∞ or as t → −∞. Hence f is unbounded below on Z².
(b) Write f = q + ℓ + c with q quadratic, ℓ linear. If q is indefinite or negative somewhere on Q², then along a rational
direction (a, b) with q(a, b) < 0, f(ta, tb) → −∞. So q is positive semidefinite. If q is degenerate, q = λ(αx + βy)²
with α, β coprime integers after scaling; if ℓ is not a multiple of αx + βy then along the integer direction (−β, α)
(where q vanishes) f is a nonconstant affine function of t, unbounded below; so ℓ = μ(αx + βy) and f is a polynomial in
the single integer u = αx + βy, with O(√N) values up to N. If q is positive definite, complete the square:
f(x, y) = q(x − x₀, y − y₀) + c′ with rational x₀, y₀; after scaling by a common denominator the values are those of an
integral positive definite binary quadratic form on a translate of a lattice, i.e. on a union of residue classes of the
form's arguments. Every value n of a primitive positive definite integral binary form has all primes inert in the
form's order (up to the conductor) occurring to even exponent; the number of such n ≤ N is O(N/√(log N)) (Landau for
x² + y², Bernays for general forms; or directly by the Selberg upper-bound sieve, which removes half of the primes with
density 1/2 in the Chebotarev sense). (c) Landau's theorem. ∎

So the Lew–Poonen question is open only in even degree ≥ 4; degrees 4 and 6 are settled (Xiao–Yamagishi; Xiao), and
Theorem 1 settles all even degrees ≥ 8 conditionally.

## 3. The exact number of variables

Let v* be the least v such that some polynomial F ∈ Q[x₁, …, x_v], bounded below on Z^v, has F(Z^v) = Z≥0.

**Theorem 3.** v* = 3, conditionally on `FewValues`. Unconditionally v* ∈ {2, 3}.

*Proof.* v = 1: a one-variable F bounded below on Z is constant or of even degree d ≥ 2 with positive leading
coefficient; then F(t) ≤ N forces |t| ≤ C·N^{1/d}, so at most O(N^{1/2}) values up to N. Not all of Z≥0.

v = 2: Theorem 1.

v = 3: F = x² + y² + z² + z. Values are ≥ 0 because z² + z ≥ 0 on Z. Given n ≥ 0, the number 4n + 1 is ≡ 1 or 5 mod 8
and odd, so it is not of the form 4^a(8b + 7); by the Gauss–Legendre three-square theorem 4n + 1 = X² + Y² + Z². Squares
are ≡ 0 or 1 mod 4, and the sum is ≡ 1 mod 4, so exactly one of X, Y, Z is odd; say X = 2x, Y = 2y, Z = 2z + 1 (choose
the sign of Z). Then 4n + 1 = 4x² + 4y² + 4z² + 4z + 1, i.e. n = x² + y² + z² + z. ∎

(The same argument with 8n + 1 gives Euler's and Sun's x² + y² + z(z+1)/2, with rational coefficients.)

## 4. Consistency

- Degrees 4 and 6: the announced bound implies the published theorems of Xiao–Yamagishi and Xiao (which do not need
  it). No conflict.
- Degree 2: the announced bound agrees with Proposition 2(b), (c), and is sharp there.
- A natural attempt at many values, f = (y² − x)² + x (bounded below: for x < 0 it is ≥ x² − |x| ≥ −1/4), has
  values n = u² − u + y² (u = y² − x free), i.e. 4n + 1 = (2u − 1)² + 4y², a binary quadratic form again, with
  O(N/√(log N)) values. This is the typical mechanism: bounded-below binary polynomials with many lattice points in
  {f ≤ N} reduce, after a polynomial change of variables, to quadratic forms. We found no candidate counterexample.

## Sources

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (`PolynomialValues.lean`).
- S. Y. Xiao, S. Yamagishi, arXiv:2307.05712 (2023); S. Y. Xiao, arXiv:2310.20021 (2023).
- E. Landau (1908); P. Bernays, dissertation (Göttingen, 1912).
- C. F. Gauss, Disquisitiones Arithmeticae; A.-M. Legendre; Z.-W. Sun, Mixed sums of squares and triangular numbers,
  Acta Arith. 127 (2007).
