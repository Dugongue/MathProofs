# Büchi's problem is solved, and addition with squares is undecidable over every subring of every number field: proofs

Inputs used as theorems: the 41 statements of Alpöge et al. (Dec 2026), here only UniformBombieriLang (conjunct `Lang`);
Bhargava–Burungale (arXiv 2612.08971) together with abc over number fields (statement AbcInequalityFields), as assembled in
the package HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField (`7fb66de`). Classical input: Vojta's geometry of
the Büchi surfaces (2000), and Matiyasevich's theorem.

This package builds on BuchiProblemUniformOverNumberFields (`a2ae318`). That package proved Theorem 1 below *conditionally*
on the then-announced statement, and proved the undecidability in Theorem 2 only for ℚ, quadratic and multiquadratic
fields, each time with further conditional inputs. Both restrictions are removed here.

## 1. Definitions

Let R be a commutative ring with 1 of characteristic 0 (every ring below is a subring of a number field).

- A **Büchi sequence** of length M in R is (x_1, …, x_M) ∈ R^M with
  x_{i+2}² − 2x_{i+1}² + x_i² = 2 for 1 ≤ i ≤ M − 2.
  Equivalently, u_i := x_i² = i² + a i + b for some a, b in the fraction field K of R (second difference 2; a, b are
  determined by u_1, u_2, u_3).
- It is **trivial** if there is c ∈ K with x_i² = (c + i)² for all i, equivalently a² = 4b. For R = ℤ, c = ±x_1 − 1 ∈ ℤ.
- **Büchi's problem over R** (Büchi, ca. 1970; the list entry "Büchi's problem on sufficiently large sequences of square
  numbers with constant second difference" is the case R = ℤ): is there M such that every Büchi sequence of length M in R
  is trivial?
- X_n ⊂ A^n is the **Büchi surface** cut out by the n − 2 quadrics above. A **trivial line** is
  {(ε_1(c + 1), …, ε_n(c + n)) : c} for a fixed sign vector ε ∈ {±1}^n.
- Sq is the unary predicate "is a square in R". The **positive-existential theory** of (R; 0, 1, +, Sq) is the set of
  sentences ∃y ⋀_j φ_j with each φ_j an equation s = t between {0, 1, +}-terms or an atom Sq(t).
- H10(R): solvability in R of a polynomial equation with integer coefficients.

## 2. The inputs, read exactly

**(L) UniformBombieriLang, conjunct `Lang` (Alpöge et al., Dec 2026).** For every σ and N ≤ σ, every number field K with
[K : ℚ] ≤ σ, and every X ⊆ Q̄^N cut out by polynomials of degree ≤ σ: the K-points of X lie in the union of at most
B(σ) = ack(23, σ + 1) irreducible Zariski-closed subsets Z ⊆ X, none of which dominates a positive-dimensional variety of
general type. (Reading checked against UniformBombieriLang.lean in `a2ae318`, §0: there is no hypothesis on X; the bound
depends on σ only.) Such a Z is a point, a curve of geometric genus ≤ 1, or a variety of dimension ≥ 2 without a dominant
map onto a variety of general type.

**(V) Vojta (2000), Diagonal quadratic forms and Hilbert's tenth problem, Contemp. Math. 270.** For n ≥ 8 every
irreducible component of X_n is a surface of general type, and the only curves on X_n of geometric genus 0 or 1 are the
trivial lines. (Vojta used this to show that the Bombieri–Lang conjecture implies a positive answer to Büchi's problem.)

**(H) HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField (`7fb66de`), Theorem 3.1.** For every number field K
there is one computable map a ↦ H_a from ℕ to integer polynomials such that, for every subring R ⊆ K,
a ∈ HALT ⇔ H_a has a zero in R. (Its inputs are Bhargava–Burungale, arXiv 2612.08971, and abc over K, both theorems.)

## 3. Büchi's problem

**Lemma 3.1.** Let K be a field of characteristic 0 and n ≥ 3. A K-point of X_n is trivial iff it lies on a trivial line.
If x is nontrivial then every window (x_{j+1}, …, x_{j+8}) (n ≥ 8) is a nontrivial point of X_8, and distinct j give
distinct points.

*Proof.* If x_i² = (c + i)² for i ≤ n, the quadratics i² + ai + b and (c + i)² agree at n ≥ 3 points, so a = 2c, b = c²,
and c = a/2 ∈ K; the point lies on the trivial line with ε_i = x_i/(c + i) (any sign where c + i = 0). Conversely points of a
trivial line are trivial. The j-th window has squares i² + (a + 2j) i + (b + aj + j²), whose discriminant
(a + 2j)² − 4(b + aj + j²) = a² − 4b is nonzero; and the linear coefficients a + 2j are pairwise distinct. ∎

**Theorem 1 (Büchi's problem, positive answer).** Let σ ≥ 8 and M(σ) = ack(23, σ + 1) + 8. For every number field K with
[K : ℚ] ≤ σ and every subring R ⊆ K, every Büchi sequence in R of length ≥ M(σ) is trivial. In particular every Büchi
sequence of integers of length ≥ ack(23, 9) + 8 is trivial: x_i = ±(c + i) with c ∈ ℤ.

*Proof.* Apply (L) with N = 8 ≤ σ and X = X_8 (six quadrics, degree 2 ≤ σ). The K-points of X_8 lie in at most B(σ) sets Z.
No Z has dimension 2: a 2-dimensional irreducible closed subset of X_8 is a component, of general type by (V), and
dominates itself. A 1-dimensional Z is a curve not dominating a curve of general type, so its geometric genus is ≤ 1, and by
(V) it is a trivial line; its K-points are trivial by Lemma 3.1. Hence the nontrivial K-points of X_8 are among the
0-dimensional Z, so there are at most B(σ) of them.

A nontrivial Büchi sequence of length M in R ⊆ K gives, by Lemma 3.1, M − 7 distinct nontrivial K-points of X_8. So
M − 7 ≤ B(σ), i.e. M < M(σ). For R = ℤ take K = ℚ and σ = 8; the trivial c lies in ℤ by §1. ∎

So the list entry is settled as worded: the answer to Büchi's problem is yes, over ℤ, over ℚ and over every number field,
with one explicit M for all fields of degree ≤ σ.

## 4. Addition and squares

**Corollary 4.1 (one formula for squaring).** Let M = M(σ). For every subring R of every number field of degree ≤ σ and
all x, y ∈ R:

  y = x²  ⇔  Sq(y + 2ix + i²) holds in R for i = 1, …, M.

*Proof.* ⇒: y + 2ix + i² = (x + i)². ⇐: choose w_i ∈ R with w_i² = y + 2ix + i². The values have second difference 2 in
i, so (w_1, …, w_M) is a Büchi sequence in R, trivial by Theorem 1: y + 2ix + i² = (c + i)² for i = 1, …, M with c ∈ K.
Comparing the quadratics in i (M ≥ 3 points, characteristic 0): 2x = 2c and y = c², so y = x². Here 2ix + i² is the
term x + ⋯ + x (2i times) plus 1 + ⋯ + 1 (i² times). ∎

Multiplication is then positive-existential: z = xy ⇔ ∃s, p, q (s = (x + y)², p = x², q = y², s = p + q + z + z),
each squaring replaced by Corollary 4.1. No division is used, so this holds in every subring.

**Theorem 2.** For every number field K there is one computable map a ↦ θ_a from ℕ to positive-existential sentences of
(0, 1, +, Sq) such that, for **every** subring R ⊆ K,

  a ∈ HALT  ⇔  (R; 0, 1, +, Sq) ⊨ θ_a.

Hence the positive-existential theory of (R; 0, 1, +, Sq) is undecidable for every subring R of every number field: ℤ, O_K,
every ring of S-integers for any set S of primes, K itself. It is Σ⁰₁-complete whenever R is computably presented (for
example O_{K,S} with S finite, or K), and many-one equivalent to H10(R) by maps that depend only on [K : ℚ].

*Proof.* Write H_a from (H) as P_a = Q_a with P_a, Q_a having nonnegative integer coefficients. Introduce a variable for
every monomial and every partial product; each product z = xy is replaced by the positive-existential formula above, each
coefficient by a sum of 1s. This produces θ_a computably from a, with no dependence on R beyond the degree bound σ = max(8,
[K : ℚ]) that fixes M. By Corollary 4.1, θ_a holds in R iff H_a has a zero in R, iff a ∈ HALT by (H). Upper bound for
computable R: the theory is c.e. by enumerating witnesses. Conversely Sq(t) ⇔ ∃v v² = t reduces the theory to H10(R). ∎

## 5. What is new and what is not

- Known: Vojta (2000) deduced Büchi's problem over ℚ from the Bombieri–Lang conjecture; Yamagishi and Pasten noted the
  extension to number fields; Büchi showed that a positive answer over ℤ makes (ℤ; 0, 1, +, Sq) positive-existentially
  undecidable (with Matiyasevich). The window argument and the uniform M are in `a2ae318`.
- New here: (i) the statement is now a theorem, with the uniform Bombieri–Lang statement of Alpöge et al. as a theorem;
  (ii) Theorem 2 for every subring of every number field at once, by one reduction per field, where `a2ae318` had only ℚ,
  quadratic and multiquadratic fields and each under further conditional inputs. The combination is short; the content is
  Vojta's geometry, the uniform Bombieri–Lang statement and the subring-uniform definition of ℤ.

## 6. Self-check

- Quantifiers: B(σ) depends on σ only; σ ≥ 8 is forced by N = 8 ≤ σ. For [K : ℚ] > 8 take σ = [K : ℚ].
- Characteristic 0 is used in Lemma 3.1 and Corollary 4.1 (comparison of quadratics, 2x = 2c ⇒ x = c).
- Subrings: Büchi sequences in R are K-points; triviality is over K, which is all Corollary 4.1 needs.
- Weakest step: (V), Vojta's classification of genus ≤ 1 curves on X_8 and general type of its components, cited, not
  re-derived. Second: the fidelity of the Lean general-type predicate in (L), checked in `a2ae318` for the two uses made
  here (a curve of genus ≥ 2 and a surface of general type dominate themselves).
- M = ack(23, 9) + 8 is far beyond computation; it is an explicit bound, not a feasible one. The best known nontrivial
  integer Büchi sequences have length 4 (infinitely many); to our knowledge none of length 5 is known.
