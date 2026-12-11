# UniformMordellCountClausesVacuityAndHierarchyPlacement

**Status: informal, not independently audited.**

**Label.** Results marked "given …" hold given the 41 announced statements (Alpöge, Dec 2026; proofs not public). They use statement 22 (`UniformMordellCount.lean`), statement 23 (`UniformMordellCountSharp.lean`, clauses `Count` and `Model`), statement 16 (`EffectiveMordellSharp.lean`) and statement 20 (`EffectiveFaltings.lean`). The other constants in the table are read from statements 4–9, 14–18. The derivations are proved; the redundancy and vacuity results are comparisons between announced clauses.

## The two clauses

- `Count`: every smooth projective curve of genus g ≥ 2 over a number field F of degree d has #C(F) ≤ ack(11, g + d + 5).
- `Model` (a strong Caporaso–Harris–Mazur form): if #C(F) > ack(18, g + 5), then C has a plane model of degree ≤ ack(18, g + 5) and height ≤ ack(18, g + d + 5)(1 + log|D_F|).

ack is Mathlib's Ackermann function: ack(m+1, n+1) = ack(m, ack(m+1, n)), monotone in both arguments.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **`Model` is vacuous below an Ackermann degree.** If g + d + 5 ≤ ack(18, g + 4), then no genus-g curve over any degree-d field has more than ack(18, g + 5) points. So `Model` constrains only fields of degree d > ack(18, g + 4) − g − 5 (for g = 2 the threshold ack(18, 6) − 11 already exceeds 2↑↑9 − 14) | PROVED given 23 `Count` |
| 2 | **Correction.** The repository package AnnouncedHeightLowerBoundsTorsionAndRanks, item 3.5, states that in a non-isotrivial genus-g family over Q the set of fibres with more than ack(18, g + 5) rational points is finite and computable. By 1 (d = 1) this set is **empty**. The statement is true but carries no information. The informative content there is the uniform bound ack(11, g + 6) | PROVED (comparison) |
| 3 | **`Model` is not vacuous in large degree.** For every g ≥ 2 and r ≥ 1 there is a multiquadratic field F with [F:Q] ≤ 2^r and a genus-g curve over Q with #C(F) ≥ 2r + 1. Taking r = ack(18, g + 5), the hypothesis of `Model` is met. For each such F, the F-isomorphism classes of genus-g curves over F with more than ack(18, g + 5) points are finitely many and computable | existence PROVED, unconditional; finiteness and computability PROVED given 23 `Model` and 16 |
| 4 | **Statement 22 is redundant and its bound is not primitive recursive.** Its bound degreeBound = jump^[16](b ↦ ack(4b + 21, b + 5)) dominates b ↦ ack(b, b), so it is not primitive recursive. It is ≥ ack(11, b + 5) pointwise, so 23 `Count` implies 22 | PROVED (comparison) |
| 5 | **Statement 20's "computable" constant is explicit.** `EffectiveFaltings.StatementWith a` gives a computable a with a(b) ≤ ack(17, b + 5). The height bound is monotone in a, so it holds with a := ack(17, · + 5). So 20 is explicit, not merely computable | PROVED (reading) |
| 6 | **Hierarchy placement** of every curve-related constant (table below). With g, d fixed, every decision procedure for curves derivable from the 41 statements is elementary. Non-elementary dependence enters only through the genus or dimension parameter of statements 9, 17, 18, 20, 23. The first natural problem whose best derivable procedure is non-elementary is listing the Shafarevich set Sh_Q(g, S) as a function of g (companion package ShafarevichSetsOfCurvesCountsAndListingComplexity) | PROVED (reading + derivations); non-elementarity of the problem itself OPEN |
| 7 | **The uniform count is far from sharp.** Let N(g, d) = max #C(F) over genus-g curves over degree-d fields. Then N(g, d) ≥ 8g + 12 for all d (Mestre's construction, cited by name, not opened), N(g, 2^r m) ≥ 2r + 1 for all r, m ≥ 1, and N(g, d) ≤ ack(11, g + d + 5). Nothing in the 41 statements decides whether N(g, d) is polynomial in (g, d) | lower bounds PROVED (Mestre cited); upper given 23 |

## Placement table

Constants as functions of their natural parameters; E^k is the k-th Grzegorczyk class, E^3 = elementary, E^2 ⊇ polynomials. ack(m, ·) ∈ E^m ∖ E^{m−1} for m ≥ 3 (standard).

| Statement | Constant | Class |
|---|---|---|
| 4 abc over Q | tower(3, 12n + 90) | E^3 |
| 5 abc over fields (all-degree) | tower(3, (d+3)!^{80(d+1)}(n+2)^{d+1}) | E^3 |
| 6 relative / slope-1 / slope-2 | 2^{2^{(r+3)!^{160}(n+2)²}}; 2^{2^{2^{16}(t+2)}}; 2^{(4096(t+1))^{864}} | E^3 |
| 8 Szpiro sharp | 7·2^{2^{(d+3)!^{160}(36m+42)²}} + 72; over Q tower(3, 12n + 150) | E^3 |
| 9 height conjecture | ack(28, g + n + d + 5), additive | E^28 |
| 14/15 effective Mordell | (15δd)^{2·10⁹d}, (15δd)^{4·10^{16}d} | E^3 (polynomial in δ for fixed d) |
| 16 sharp, all degrees, Siegel | δ^{2^{420}}·(H + log rd + (1 + log d)^{2^{55}}) | polynomial |
| 17 sharp Mordell (moduli) | ack(19, s + 5) | E^19 |
| 18 effective Shafarevich | ack(28, g + d + 5), multiplicative | E^28 |
| 20 effective Faltings | ≤ ack(17, b + 5) | E^17 |
| 22 uniform count | jump^[16](ack(4b+21, b+5)) | not primitive recursive (redundant) |
| 23 sharp count / model | ack(11, g + d + 5) / ack(18, ·) | E^11 / E^18 |

Induced problem placements (curves, g and d fixed unless stated): RAT≥2 over K ∈ NP and INT_hyp ∈ NP (earlier packages; only 16 is used, polynomial). Listing C(K): EXPTIME. Listing with an NP oracle: FP^NP with ≤ ack(11, g + d + 5) queries per point (constant). Sh_Q(g, S) listing: 2^{O_g(n)} candidates, with ack(28, g + 6) in the exponent as g varies. Abelian varieties of bounded Faltings height via 9: the Ackermann term is additive in the height and exponentiated in the count.

## Prior art

Caporaso–Harris–Mazur (Lang ⇒ uniform bounds; the strong form with finitely many exceptional curves). Mestre (curves with 8g + 16 points). Grzegorczyk hierarchy. Earlier repository packages: RationalPointsOnHigherGenusCurvesInNP (FP^NP listing), AnnouncedHeightLowerBoundsTorsionAndRanks (item 3.5, corrected here), UniformCountsOnCurveStrataOfProductSystems.

## Open questions

1. Is N(g, d) bounded by a polynomial, or even an elementary function, of (g, d)?
2. Is there a curve problem whose complexity in g is provably non-elementary (a lower bound, not just the best known procedure)?
3. Does `Model` say anything for fields of degree just above ack(18, g + 4), for example force exceptional curves to come from Q?

## Credits

Statements: L. Alpöge and coauthor (announced Dec 2026). Classical: Caporaso, Harris, Mazur; Mestre; Grzegorczyk; Ackermann.
