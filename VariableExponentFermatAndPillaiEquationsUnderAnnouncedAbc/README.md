# Pillai, Fermat–Catalan and Beal with every exponent unknown, under the announced abc inequality

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

In December 2026 L. Alpöge and a coauthor announced, as Lean statements without proof, the abc inequality over Q with
an explicit constant, c ≤ tower(3, 12n+90) · rad(abc)^(1 + 1/(n+1)) for every n (`AbcInequalityRationals.lean`), and a
degree-uniform abc inequality over number fields with a root-discriminant term (`AbcInequalityFields.lean`). What does
this do for exponential Diophantine equations in which bases and exponents are all unknowns: Pillai's equation
x^m − y^n = k, Fermat–Catalan x^p + y^q = z^r, Beal, generalised Fermat a x^p + b y^q = c z^r? Where exactly is the
remaining wall?

Notation: tower(3, x) = 2^(2^(2^x)), K_n = tower(3, 12n + 90).

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Pillai: for k ≠ 0, every solution of x^m − y^n = k (x, y, m, n ≥ 2, (m,n) ≠ (2,2)) has max(x^m, y^n) ≤ K_5^36·\|k\|^42 | CONDITIONAL on `AbcInequalityRationals.lean`; qualitative form KNOWN-IMPLICATION |
| 1.2 | Any x^(f(x,y)) − y^(g(x,y)) = k with f, g ≥ 2 computable is decidable; e.g. x^y − y^x = k: all solutions below K_5^36·\|k\|^42 | CONDITIONAL, as 1.1 |
| 2.1 | Generalised Fermat a x^p + b y^q = c z^r, gcd(x,y,z) = 1, 1/p+1/q+1/r < 1: max term ≤ (K_41·\|abc\|^(85/42))^1764 | CONDITIONAL on `AbcInequalityRationals.lean` |
| 2.2 | Fermat–Catalan: z^r ≤ 2^(1764·2^(2^582)); Beal (p,q,r ≥ 3) is equivalent to the absence of a primitive solution with z^r ≤ 2^(144·2^(2^222)) | CONDITIONAL; finiteness KNOWN-IMPLICATION, the bounds new |
| 3.1 | Over every number field F of degree d (coprime x, z and y, z in O_F, hyperbolic on non-unit bases): h(x^p/z^r) ≤ 1764·[(43/42)(log 2 + log\|D_F\|/d) + C(d,41)]; exponents of non-unit bases bounded; finitely many ratios over all F of degree d and bounded root discriminant | CONDITIONAL on `AbcInequalityFields.lean` (SharpInequalityAllDegrees) |
| 4.1 | Signature spectrum Spec(a,b,c): membership is decidable relative to the Euclidean cells (3,3,3), (2,4,4), (2,3,6), hence Turing equivalent to them; the Euclidean cells reduce to rational points on explicit genus-one twists of j = 0 and j = 1728 curves; they contain Sylvester's cube-sum problem (open) | (i) CONDITIONAL; (ii) PROVED (sketch); (iii) KNOWN |
| 4.2 | For (2,2,r) the set of r with primitive solutions is divisor-closed and eventually periodic, computable; so "Σ ∩ Spec ≠ ∅" is decidable relative to the Euclidean cells for every Presburger set Σ of signatures | PROVED (sketch, unconditional) + CONDITIONAL for the hyperbolic part |

## Known versus new

Known: abc ⇒ Pillai's conjecture (see Waldschmidt's survey of Pillai's work), abc ⇒ Fermat–Catalan finiteness
(Darmon–Granville, Mauldin, Granville–Tucker), abc over number fields ⇒ generalised Fermat (Browkin, Elkies), Beukers'
parametrisation of the spherical case, Euler's (3,3,3). Unconditionally Pillai with four unknowns is open for every
\|k\| ≥ 2, and each hyperbolic Fermat signature is only ineffectively finite.

New here: the explicit bounds from the announced constant (so that Fermat–Catalan and Beal become checks below an
explicit bound), the observation that the uniformity in the exponents makes every exponent-linked variant (x^y − y^x = k)
decidable, the degree-uniform number-field bound, and the exact location of the remaining wall: under the announced
abc the whole variable-exponent generalised Fermat problem is equivalent to three families of genus-one problems with
j = 0 or 1728.

## Weakest step

Proposition 4.2 (ray-class periodicity for the (2,2,r) family, including the prime 2) is a sketch, as is the
coefficient bookkeeping of the (2,3,6) reduction in 4.1(ii). Theorem 4.1(i) uses the effectivity of Beukers'
parametrisations in the spherical case.

## Open questions

- The Euclidean cells themselves: Sylvester's cube-sum problem and the j = 1728 quartic twists. Abc gives no rank
  information, so this wall is untouched.
- Four-term relations with variable exponents (x^p + y^q + z^r = w^s): the announced statements cover only a common
  exponent (`FourTermEquation.lean`, see VariableExponentFourTermEquationsUnderAnnouncedBound).
- Practical bounds: the tower constant makes every search astronomical. A better constant at a single ε near 1/41
  would bring Beal within reach of a real computation.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. S. S. Pillai; E. Catalan
and P. Mihăilescu; H. Darmon and A. Granville; R. D. Mauldin; A. Granville and T. Tucker; J. Browkin; N. Elkies;
F. Beukers; L. Euler; J. J. Sylvester; M. Waldschmidt (survey of Pillai's work); C. L. Stewart and K. Yu; A. Baker.
Builds on repository packages TwoUnknownEquationsAndMordellWeilRanks and
VariableExponentFourTermEquationsUnderAnnouncedBound.

Proofs: [Proof.md](Proof.md).
