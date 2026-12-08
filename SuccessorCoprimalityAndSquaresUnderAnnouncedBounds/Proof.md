# Successor, coprimality and squares under the announced Diophantine bounds: proofs

Notation. S is the successor on N = {0, 1, 2, ...}; x ⊥ y means gcd(x, y) = 1; Supp(x) is the set of primes
dividing x; rad(x) is the product of the primes in Supp(x). "Announced" refers to the Lean statements released by
L. Alpöge and coauthor in December 2026 without proofs; every result that uses one says which.

## 0. The announced statement used, read exactly

`AbcInequalityRationals.Statement` is: for every n ∈ N, for all natural numbers a, b, c with 0 < a, 0 < b,
gcd(a, b) = 1 and a + b = c,

    c ≤ K_n · rad(abc)^(1 + 1/(n+1)),   K_n = tower 3 (12n + 90) = 2^(2^(2^(12n+90))).

This is an explicit abc inequality over Q (integers only, explicit constant, explicit ε = 1/(n+1)). For a fixed n it is a
Π₁ sentence: the inequality is equivalent to c^(n+1) ≤ K_n^(n+1) · rad(abc)^(n+2), a decidable relation between
natural numbers.

`BombieriLangConjecture.Statement` contains the conjunct `BombieriLang`: for every number field k, every projective
variety V over k (given by a homogeneous prime ideal) whose function field is of general type in the birational
sense used in the file (n + 1 pluricanonical forms of some weight m with algebraically independent ratios, regular at
every divisorial valuation), and every number field F ⊇ k, there is a homogeneous form G not in the ideal of V that
vanishes on all F-points of V. This is the weak Bombieri–Lang conjecture: F-points are not Zariski dense. The
exceptional hypersurface is allowed to depend on F and is not claimed to be computable.

## 1. The theory of (N, S, ⊥) does not move

**Theorem 1.1 (KNOWN; Woods 1981, Richard 1982).** There is a computable translation Φ ↦ Φ* from sentences of
arithmetic (language +, ×) to sentences of the language (S, ⊥) with (N, +, ×) ⊨ Φ iff (N, S, ⊥) ⊨ Φ*. Hence Th(N, S, ⊥)
is many-one equivalent to true arithmetic, Th(N, +, ×), and has Turing degree 0^(ω).

*Source.* Woods' thesis interprets (N, +, ×) on a definable quotient of N by an (S, ⊥)-definable equivalence relation;
Richard's proof defines the structure (2^N, ·, ⊗) with 2^a ⊗ 2^b = 2^(ab), isomorphic to (N, +, ×), using the
Zsigmondy–Birkhoff–Vandiver theorem on primitive prime divisors. Both are described in the survey of Cégielski and
Richard (2018), Section 1. The reverse reduction is trivial because S and ⊥ are arithmetically definable. ∎

So the seed "abc ⇒ Erdős–Woods ⇒ Th(N, S, ⊥) undecidable" yields nothing at the level of the theory: undecidability, and
in fact the exact degree, are unconditional. What abc changes is definability on N itself.

**Open problem (Woods; Cégielski–Richard survey, Section 3).** Are ≤, + and × first-order definable in (N, S, ⊥)?
(The structure (N, ⊥, <) does define them, by Woods.) Woods showed that the Erdős–Woods conjecture implies that they
are.

**The Erdős–Woods conjecture (EW).** There is k such that for all positive integers x, y: if Supp(x + i) = Supp(y + i)
for i = 0, ..., k, then x = y. Write EW(k) for the statement with this k. EW is a Σ₂ sentence; EW(k) for a fixed k is
Π₁.

**Proposition 1.2 (PROVED, elementary).** The existential theory of (N, S, ⊥) (with 0 and the derived constants) is
decidable, unconditionally.

*Proof.* Every atomic or negated atomic formula of (N, S, ⊥) is equivalent, in N, to an existential formula of
(N, +, |, 0, 1):
- x ⊥ y ⟺ (x = 0 ∧ y = 1) ∨ ∃z (y | z ∧ x | z + 1). (⇒) For x ≥ 1 the Chinese remainder theorem gives z ≥ 0 with
  z ≡ 0 mod y and z ≡ −1 mod x (if y = 0 then x = 1 and z = 0 works). (⇐) A common divisor of x and y divides z and
  z + 1, hence is 1; and the second disjunct is false for x = 0 because z + 1 ≥ 1.
- ¬(x ⊥ y) ⟺ ∃d (d | x ∧ d | y ∧ (d = 0 ∨ ∃e d = e + 2)).
- y = S(x) and y ≠ S(x) are linear, the latter as ∃e (y = x + e + 2 ∨ x = y + e).
So an existential (S, ⊥)-sentence becomes an existential (+, |)-sentence over N, after a case split on which variables
vanish. The existential theory of (N, +, |) is decidable (Bel'tyukov 1976; Lipshitz 1978). ∎

## 2. The announced abc gives the Erdős–Woods conjecture with an explicit window

**Theorem 2.1 (CONDITIONAL on `AbcInequalityRationals.Statement`; the argument is that of Shorey–Tijdeman 2016,
Theorem 9.1).** If 0 < n₁ < n₂ and Supp(n₁ + i) = Supp(n₂ + i) for i = 0, 1, 2, then

    n₂ < K_1² = 2^(2^(2^102 + 1)).

*Proof.* Put a = 1, b = n₂(n₂ + 2), c = (n₂ + 1)². Then a + b = c, a > 0, b > 0 and gcd(a, b) = 1. A prime dividing
abc divides one of n₂, n₂ + 1, n₂ + 2, say n₂ + i; by hypothesis it divides n₁ + i, hence it divides
(n₂ + i) − (n₁ + i) = n₂ − n₁. So rad(abc) = rad(n₂(n₂+1)(n₂+2)) divides n₂ − n₁ > 0, and rad(abc) ≤ n₂ − n₁ < n₂.
The announced inequality with n = 1 (ε = 1/2) gives

    n₂² < (n₂ + 1)² = c ≤ K_1 · rad(abc)^(3/2) < K_1 · n₂^(3/2),

so n₂^(1/2) < K_1 and n₂ < K_1². ∎

Larger n only increases the bound (K_n grows far faster than the exponent 1/(1 − ε) shrinks), and n = 0 (ε = 1) gives
nothing, so n = 1 is the right choice.

**Corollary 2.2 (CONDITIONAL, same statement).** EW(k₀) holds with k₀ = 2K_1² = 2^(2^(2^102 + 1) + 1). In words:
every positive integer x is determined by Supp(x), Supp(x + 1), ..., Supp(x + k₀).

*Proof.* Let 0 < x < y. If y ≥ K_1², Theorem 2.1 gives i ∈ {0, 1, 2} with Supp(x + i) ≠ Supp(y + i). If y < K_1²,
let p be a prime with y < p ≤ 2y (Bertrand) and i = p − x, so 0 < i < 2y < k₀. Then x + i = p, and y + i = p + (y − x)
with 0 < y − x < p, so p ∤ y + i and Supp(x + i) = {p} ≠ Supp(y + i). ∎

**Corollary 2.3 (CONDITIONAL on the same statement, and on Woods' theorem "EW ⇒ definability", which is cited, not
re-derived here).** The relations ≤, + and × are first-order definable in (N, S, ⊥). Consequently the definable subsets
of N in (N, S, ⊥) are exactly the arithmetical sets, and the open problem above is answered positively.

**Remarks.**
1. Logical form. The announced statement for n = 1 is Π₁, and Corollary 2.2 derives the Π₁ sentence EW(k₀) from it.
   Without explicit constants, abc gives only the Σ₂ sentence EW (Langevin; Balasubramanian–Langevin–Shorey–Waldschmidt
   1996 give finitely many exceptions at three terms). The explicit constant is what turns the conclusion into a
   bounded statement: the three-term problem (Erdős Problem 850) is reduced to a finite range n₂ < 2^(2^(2^102+1)).
2. Consistency check. For two terms the conjecture fails: x = 2^h − 2, y = 2^h(2^h − 2) have
   Supp(x) = Supp(y) and Supp(x + 1) = Supp(y + 1) (y + 1 = (2^h − 1)²). Applying abc to y + 1 = 1 + y gives
   c = (2^h − 1)² ≈ 4^h and rad(abc) ≥ (2^h − 1)(2^(h−1) − 1) ≈ 4^h / 2, so the triple has quality close to 1 and no
   abc inequality excludes it. The announced statement is consistent with this family, as it must be.
3. Nothing about the level of Th(N, S, ⊥) changes (Theorem 1.1). The change is a definitional collapse: under the
   announcement (N, S, ⊥) and (N, +, ×) have the same definable sets.

## 3. Squares and addition: Büchi's problem

**Büchi's problem B(R)** for R = Z or Q: is there M such that every sequence x_1, ..., x_M in R with
x_{n+2}² − 2x_{n+1}² + x_n² = 2 (n = 1, ..., M − 2) satisfies x_n = ±(x + n) for some x ∈ R and all n (with one sign
choice per n)? A positive answer for Q implies one for Z.

**Theorem 3.1 (KNOWN; Vojta 2000).** If rational points on the Büchi surfaces are not Zariski dense (the weak
Bombieri–Lang conjecture for these surfaces of general type over Q), then B(Q) has a positive answer.

*Source and outline.* The Büchi surface X_M ⊂ P^M is cut out by the M − 2 homogenised quadrics; for M ≥ 8 Vojta shows
it is a surface of general type and determines all its curves of geometric genus 0 and 1: they are the lines of
trivial sequences. Given non-density, the rational points lie on finitely many curves and finitely many points;
curves of genus ≥ 2 carry finitely many rational points (Faltings), so X_8 has finitely many non-trivial rational
points. A non-trivial sequence of length L ≥ 8 has at least L − 7 shifted windows of length 8, each a non-trivial
point of X_8, and they are pairwise distinct (shifting changes the linear coefficient of the quadratic n ↦ x_n²).
So the length of non-trivial sequences is bounded. As reported in the survey of Pasten, Pheidas and Vidaux (2010); we
did not re-read Vojta's curve classification.

**Corollary 3.2 (CONDITIONAL on `BombieriLangConjecture.Statement`, conjunct `BombieriLang`, applied with
k = F = Q to the Büchi surfaces).** B(Q), hence B(Z), has a positive answer.

**Theorem 3.3 (PROVED from a positive answer to B(R); Büchi's observation, written out).** Let R = Z or Q and suppose
B(R) holds with constant M. Then y = x² is defined in (R; 0, 1, +, Sq), where Sq(t) means "t is a square in R", by the
quantifier-free positive formula

    ⋀_{n=1}^{M} Sq(y + 2n·x + n²)

(here 2n·x abbreviates a sum of 2n copies of x and n² a sum of ones). Consequently multiplication is positive
existentially definable, and the positive existential theory of (R; 0, 1, +, Sq) is many-one equivalent to H10(R).

*Proof.* If y = x² then y + 2nx + n² = (x + n)². Conversely, if every s_n := y + 2nx + n² is a square w_n², then
w_{n+2}² − 2w_{n+1}² + w_n² = s_{n+2} − 2s_{n+1} + s_n = 2, so by B(R) there is z with w_n = ±(z + n), i.e.
y + 2nx + n² = z² + 2nz + n² for n = 1, ..., M. Two values of n give x = z and y = z². For multiplication,
w = xy ⟺ ∃u, v, t (u = (x + y)² ∧ v = x² ∧ t = y² ∧ u = v + t + w + w). For the reverse reduction, Sq(t) ⟺ ∃s t = s·s. ∎

**Corollary 3.4 (CONDITIONAL on `BombieriLang` and, for Q, on Bhargava–Burungale, arXiv 2611.16130).** The positive
existential theories of (Z; 0, 1, +, Sq) and of (Q; 0, 1, +, Sq) are Σ₁-complete (indeed 1-complete). For Z, the
hypothesis on Bhargava–Burungale is not needed (Matiyasevich).

**Remark 3.5.** For Z the input B(Z) is claimed unconditionally by S. Y. Xiao (arXiv 2412.16740, preprint, five
squares); if that proof stands, Corollary 3.4 for Z is unconditional and the announcement adds only the rational
version. Vojta's method and Xiao's are disjoint (Xiao's surface is a K3 surface, outside Bombieri–Lang).

**Remark 3.6 (explicit M, not pursued).** The second conjunct `BombieriLangWith` gives, for points outside an explicit
proper closed set (the zero set of all bounded integer polynomials in a transcendence basis), an explicit height
bound. Combined with Vojta's classification of genus 0 and 1 curves and with `EffectiveMordell.Statement` on the
remaining components, this would make the number of non-trivial points of X_8, hence M, explicitly bounded. We did not
check that X_8 admits the size data required by `BombieriLangWith`.

## 4. Self-check

- Quantifiers in Theorem 2.1: the announced inequality is used once, at n = 1, for one triple; nothing uniform beyond
  the statement is used. Coprimality of (1, b) is trivial. Integers, not rationals: the Lean statement is over N, as
  needed.
- Corollary 2.2: Bertrand's postulate needs y ≥ 1; fine since y > x > 0.
- Corollary 2.3 depends on Woods' implication, which we cite and did not re-derive. This is the weakest step of
  Section 2.
- Section 3: weak Bombieri–Lang (exceptional set depending on the field) is exactly what the announced `BombieriLang`
  asserts and exactly what Vojta's argument needs, since only F = Q is used. The weakest step is Vojta's classification
  of low-genus curves on X_M, which we cite through a survey.
- No statement here conflicts with a project theorem: the degree of Th(N, S, ⊥) is unconditional, and the Σ₁ levels
  in Section 3 agree with the Myhill collapse of the project (every Σ₁-complete problem of the stock is 1-complete).
