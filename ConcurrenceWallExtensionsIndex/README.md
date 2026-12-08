# Concurrence wall: extensions and corrections (index)

Status: informal, not independently audited. This index collects ten packages that extend, sharpen and correct the concurrence-degree dichotomy of RealisabilityRecognitionDichotomy (`f85aaa9`), ConcurrenceDegreeMasterTheorem (`aa09927`) and GenericityAndScopeBelowTheConcurrenceWall (`c311205`).

## Corrected picture

The original claim was: incidence realisability is decidable at concurrence degree at most 2 and HTP-hard at degree exactly 3. The packages below replace it with the following.

1. **Invariant.** "Concurrence degree" must be read as point-degree in the configuration (or, in every rank, as the number of modular-cut generators per construction step). Read as polynomial degree, the decidable island collapses, because every Diophantine system is equivalent to a system of quadrics (Skolem).
2. **Below the wall.** Point-degree at most 2 is realisable over every infinite field exactly when the configuration is a partial linear space. There is an explicit integer witness, the test is AC⁰ and field-independent, and it is provable in PV₁. No resolution hypothesis is needed.
3. **Universality.** Point-degree at most 4 (lines of at most 5 points) is already universal: realisability over an infinite field K is equivalent to Th_∃⁰(K), the parameter-free existential theory, uniformly in K. **Universality at point-degree exactly 3 is open.** The earlier packages asserted it without a bounded-degree construction.
4. **Relative wall.** Incidence problems see only Th_∃⁰(K) of the fraction field. Consequences:
   - there is no wall at any degree over algebraically closed, real closed, p-adic and F_q((t)) fields, nor over Q^tr;
   - the wall equals H10 over number fields, Q^ab and Q^{ab,+};
   - over Q, finite configurations are equivalent to H10(Q), which is undecidable (Σ⁰₁-complete) because Z is Diophantine in Q (Bhargava–Burungale, arXiv 2611.16130); so finite realisability over Q at point-degree ≤4 is undecidable;
   - over the ring Z the wall is H10(Q), not H10(Z).
5. **Resources.** A single non-constructive incidence carries all of H10 (realisation space PGL_3(k) × {f = 0}). By contrast, for every fixed bound on the number of triple points realisability is first-order decidable over every infinite field, so the number of concurrence points must grow without bound.
6. **Curved objects.** With conics the wall is at two objects whenever k contains a non-square of its prime field, and it returns to three over quadratically closed fields.
7. **Height.** Periodic configurations are equivalent to H10 of the sequence ring with shift. They are Σ¹₁-complete over R, Q and R_alg at point-degree at least 3 (over Q without using Bhargava–Burungale), and combinatorial Π⁰₁ below. There are periodic real configurations whose realisability is equivalent to Con(T).

## Packages

| Package | Commit | Result | Status |
|---|---|---|---|
| ConcurrenceTwoStratumFieldFreeAndFeasible | `db9d776` | Degree-≤2 stratum: field-free AC⁰ test, explicit integer witness, PV₁ proof | proved |
| TriplePointSlicewiseRealisability | `15fb9dd` | Every bounded-τ slice first-order decidable; FPT over R, C; over Q tables computable ⟺ H10(Q) decidable | proved |
| BoundedDegreeConcurrenceUniversality | `60aced4` | Point-degree ≤4, line size ≤5 universal over every infinite field | proved; degree 3 open |
| RelativeConcurrenceWallEveryField | `133cec5` | Wall = Th_∃⁰(K) of the fraction field; field-by-field table | proved from cited theorems (incl. Bhargava–Burungale 2611.16130) |
| ModularCutConcurrenceWallInEveryRank | `5e724bc` | Modular-cut generator count in every rank; 2-generated ⇒ decidable; Dedekind explains 3; one assertion carries H10 | proved; Q case via Bhargava–Burungale (2611.16130) |
| CurvedIncidenceWallAtTwo | `893b336` | Conics move the wall to two | proved; Q^ab-type fields open |
| MurphysLawAtTheConcurrenceWall | `d896afd` | m assertions ⇒ PGL_3 × Spec Z[t]/(f_1..f_m); demand ≥ local equation count | proved; schemes-of-lines section rests on unaudited input |
| InfiniteConcurrenceAnalyticalHierarchy | `fd386c0` | Periodic chains ≡ H10(k^ℕ, σ); Σ¹₁-complete at degree ≥3 over R, Q, R_alg | proved; Q_p open |
| GodelianConfigurationsAtConcurrenceThree | `f26e069` | Periodic real configurations realisable iff Con(T) | proved; finite version over Q via Bhargava–Burungale (2611.16130) |
| ConcurrenceWallInTheTiersOfUndecidability | `55d3bf3` | Wall has the degree of H10 of the field; threshold law 3 or ∞ | proved; exact-degree-3 claim a sketch |

## Corrections to the base packages

- Degree-3 hardness over Q rests on two inputs: finite configurations are equivalent to H10(Q) (Sturmfels 1987), which is undecidable by Bhargava–Burungale (2611.16130); and a bounded-degree universality construction, which exists at point-degree 4 but not yet at 3.
- Degree-3 universality was asserted but never proved. Point-degree 4 is now proved; 3 is open.
- The step "residual degree ≤2 ⇒ decidable" is false; decidability comes from the rationality of the realisation space.
- The resolution hypothesis for F_q((t)) is unnecessary at every degree (Anscombe–Fehm 2016).
- Boege–Yashfe concerns algebraic matroids, not linear realisability over F_p(x).
- The pivot IFU(Q^tr) of TotallyRealAbelianTowerDividingLine (`d869ea2`) is false, because Th(Q^tr) is decidable (Fried–Haran–Völklein 1994).

## Open questions

- Is point-degree exactly 3 universal?
- The level of periodic configurations over Q_p.
- Fields such as Q^ab for the conic wall.
- NP-completeness of bounded-height realisability at the wall; the average-case density of hard instances.
- Cycle classes beyond Fermat on the concurrence scale.

## Credits

Builds on von Staudt, Mnëv, Sturmfels (1987), Kahn, Anscombe–Fehm (2016), Fried–Haran–Völklein (1994), Ovchinnikov–Pogudin–Scanlon, Bhargava–Burungale, and the earlier packages cited above.
