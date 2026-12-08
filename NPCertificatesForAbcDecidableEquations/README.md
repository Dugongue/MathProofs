# NP certificates for the equations the announced abc inequality decides

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

L. Alpöge and a coauthor announced in December 2026, as Lean statements without proof:
- abc over Q with the explicit constant tower(3, 12n+90) at ε = 1/(n+1) (`AbcInequalityRationals.lean`);
- abc over all number fields with a root-discriminant term (`AbcInequalityFields.lean`, `AbcInequalityRelative.lean`).

Abc decides many Diophantine families by bounding the height of every solution. Our question is when that bound is
polynomial in the input size. When it is, the family is in NP. Which families qualify, and how does this compare with
what is known unconditionally?

## Results

Notation: (A_Q) is `AbcInequalityRationals`; (A_d) is the fixed-degree conjunct of `AbcInequalityFields`; (A_all) is
its degree-uniform third conjunct, h(x) ≤ 2ρ(x) + C_0 (log rd M + (1 + log [M:Q])^{E_0}).

| # | Statement | Status |
|---|---|---|
| Thm 1 | S-unit equations u + v = 1 in any number field M: h(u) ≤ 2 Σ_{p∈S} log p + C_0 (log rd M + (1 + log[M:Q])^{E_0}); over Q, a u + b v = c gives max(|au|, |bv|) ≤ \|c\| K_0 (\|abc\| ∏_{p∈S} p)^2 | CONDITIONAL on (A_all), resp. (A_Q) |
| Thm 2 | Thue–Mahler F(x, y) = m p_1^{z_1}⋯p_s^{z_s}, with F (any degree n, at least three distinct linear factors), m and the primes all part of the input: log max(\|x\|, \|y\|) and all z_i are polynomial in (n, log H, log\|m\|, Σ log p_i) | CONDITIONAL on (A_all) |
| Thm 3 | Integral points of y^m = f(x), with f and m (unary) in the input and f having ≥ 3 roots if m = 2 or ≥ 2 roots if m ≥ 3: log\|x\| is polynomial in (n, m, log H). Method: Kummer cover, then Siegel identity, then abc over the (solution-dependent) field M; polynomial degree and root discriminant | CONDITIONAL on (A_all) |
| Cor 3.2 | Hall–Lang conjecture with explicit exponent: integral points on y^2 = x^3 + Ax + B satisfy \|x\| ≤ exp(48C* + 1200) · max(\|A\|, \|B\|, 2)^{577} | CONDITIONAL on (A_d), d ≤ 48 |
| Cor 3.3 | Mordell curves y^2 = x^3 + k: \|x\| ≤ (1.5 K_9)^4 \|k\|^{8.4} | CONDITIONAL on (A_Q) only (KNOWN-IMPLICATION in shape: abc ⇒ Hall) |
| Thm 4 | Triangle class, polynomial heights: rational points of y^m = f(x) (m ≥ 4, ≥ 3 roots); F(t) m-full at rational t (m ≥ 4, ≥ 3 roots) or integral t (m ≥ 3, ≥ 2 roots); hyperbolic generalized Fermat. Lemma 4.1: Campana and Darmon multiplicities descend to the splitting field at unramified primes | CONDITIONAL on (A_all) / (A_Q) |
| §4 | Outside the triangle condition a single abc identity gives no polynomial bound. In type (2,2,∞), the Pell families, minimal solutions are exponentially long, so no polynomial height bound exists at all | PROVED (the Pell lower bound is KNOWN, Lagarias 1980) |
| §5 | Integral points on genus-0 curves of fixed degree with ≥ 3 points at infinity: polynomial heights | CONDITIONAL, sketch |
| Thm 6 | Consequently THUE, THUE–MAHLER, SUPERELLIPTIC, WEIERSTRASS, MORDELL, S-UNIT (over Q and over number fields), the triangle class and genus-0 Siegel curves of fixed degree are in NP. Their "no solution" versions are in coNP and their solution counts are #P functions | CONDITIONAL as above |
| Prop 6.1 | S-unit equations over Q with a bounded number of primes are in P | CONDITIONAL on (A_Q) |

The constants: C_0 = 2^{2^{2^{17}}} and E_0 = 2^{2^{14}} (the third conjunct at t = 0);
C* = max_{d≤48} 2^{2^{4((d+3)!)^{160}}}; K_n = tower(3, 12n+90). They are astronomically large but fixed, so they add a
constant to bit lengths and do not affect polynomiality.

## Known versus new

**Known.**
- Each family above is decidable unconditionally (Baker, Coates, Győry, Bugeaud, Brindza) or under abc (Elkies,
  Surroca, Granville, Darmon–Granville). The unconditional bounds are exponential in the input size.
- Fixed-form Thue equations are in NP unconditionally (Bugeaud–Győry).
- Binary quadratic equations are in NP (Lagarias, using succinct certificates); over N they are NP-complete
  (Manders–Adleman).
- abc ⇒ Hall-type bounds for Mordell curves (Lang).

**New**, to our knowledge:
- Polynomial height bounds, and therefore NP membership, for these families with the form or polynomial itself part of
  the input. The mechanism: the degree-uniform root-discriminant form of the announced abc, applied over the
  solution-dependent Kummer field.
- The explicit Hall–Lang exponent from abc over number fields.
- The descent lemma for Campana multiplicities.
- The triangle criterion as the exact reach of a single abc identity.
- The polynomial-time result for fixed |S|.

## Weakest step

- §5 is a sketch.
- In Theorem 3, the root-discriminant bound for the Kummer field M uses the Hensel–Serre bound at the bad primes,
  including wild ramification above m.
- The constant bookkeeping in Corollary 3.2.
- Theorem 6's verification of number-field S-units uses a standard but unwritten coordinate-size estimate.

## Open questions

1. Is any of these NP problems NP-hard? Over Z with two unknowns none is known to be (compare Lagarias' open problem
   for binary quadratics). Even for S-unit equations over Q with |S| in the input we do not know.
2. Can the Belyi route of Elkies give polynomial bounds for all genus ≥ 2 rational-point problems? It cannot with the
   announced constants; see ComplexityLevelsOfAbcDecidableFragments.
3. Is Mordell's equation y^2 = x^3 + k in NP unconditionally?

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz
  (AbcInequalityRationals, AbcInequalityFields, AbcInequalityRelative).
- C. L. Siegel; A. Baker; J. Coates; K. Győry and K. Yu; Y. Bugeaud; B. Brindza; E. M. Matveev; N. Elkies; A. Surroca.
- A. Granville; H. Darmon and A. Granville; S. Lang; H. Stark; J.-P. Serre (root discriminant bound).
- J. C. Lagarias (binary quadratics, succinct certificates); K. Manders and L. Adleman; D. Poulakis; S. Smale.
- Related packages in this repository: AnnouncedAbcCrossoverIndexAndDependencyWeb,
  ConsecutiveAndThreeTermPowerfulNumbersUnderAnnouncedAbc, VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc,
  ThreeTermExponentialEquationsAndRadicalDefectUnderAnnouncedAbc, PowerfulPolynomialValuesDecidabilityBoundary.

Full proofs: [Proof.md](Proof.md).
