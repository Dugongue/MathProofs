# Triple-point slicewise realisability: the number of concurrence points carries all the arithmetic

> **Correction 2026-12-10:** see [CORRECTIONS.md](CORRECTIONS.md). Theorem C(i) stands; a remark about τ = 7 is corrected.

**Status: informal, not independently audited.** All results unconditional; the
undecidability over `ℚ` is stated in equivalence form with `H10(ℚ)`, which is undecidable by
Bhargava–Burungale (`ℤ` is Diophantine in `ℚ`, arXiv:2611.16130).

Extends `ConcurrenceDegreeMasterTheorem` (`aa09927`) and `RealisabilityRecognitionDichotomy`
(`f85aaa9`), which locate the undecidability of point-line realisability at concurrence
degree 3 (three prescribed lines through a point). This package asks the quantitative
question: **how many** concurrence points are needed? Answer: no fixed number suffices.
Let `τ` be the number of points lying on at least three prescribed lines.

## Results

| # | Statement | Status |
|---|---|---|
| A | **Slicewise first-order.** For every infinite field `K` and every `k`, realisability over `K` restricted to `τ ≤ k` is first-order definable on the incidence structure (DLOGTIME-uniform `AC⁰`), decidable in time `O((n+m)³ poly(k))` given a finite table. Mechanism: the instance reduces to its `T`-pattern plus the finite set of local types of its open conditions; the rest of the configuration is an irreducible `K`-rational tower over the `T`-configuration. A single point on arbitrarily many lines is easy. | proved |
| B | **Where the arithmetic lives.** Over `ℝ` and over algebraically closed fields the tables are computable, so realisability is fixed-parameter tractable in `τ` although `∃ℝ`-complete in general. Over `ℚ` the tables are uniformly computable **iff** `H10(ℚ)` is decidable; by Bhargava–Burungale they are therefore **not** uniformly computable. **No finite hardness kernel:** no bounded number of concurrence points gives undecidability, and every reduction from an undecidable problem has unbounded `τ` — in contrast with Sun's 11-unknown kernel for Diophantine equations. | proved |
| C | **First slices.** For `τ ≤ 6` the answer depends only on the characteristic and is computable; at `τ = 7` characteristic-dependence appears (Fano); at `τ = 8` arithmetic beyond the characteristic appears (Möbius–Kantor `8_3`, realisable iff `x² − x + 1` has a root). | proved (C(ii),(iii) classical) |
| D | **Peelable stratum.** Configurations with empty 3-core (iteratively removable elements with `≤ 2` incidences — ruler constructions) have characteristic-0 realisability independent of the field and in `RP`, via polynomial identity testing. | proved; identity-testing hardness open |

**Upshot for the concurrence-degree picture.** The wall at concurrence degree 3 is a wall
for the *union* of the slices, not for any slice: hardness requires unboundedly many
concurrence points inside a nonempty 3-core. Over `ℚ` the undecidability (unconditional,
since `H10(ℚ)` is undecidable by Bhargava–Burungale) lives only at `τ = ∞`, as non-computability of a sequence of
finite tables.

## Open questions

1. Is `τ = 7` the first slice where the answer over `ℚ` differs from that over `ℂ`, or is
   every 7-point `T`-pattern with a complex realisation rationally realisable?
2. Growth of the slice tables: what is the least `k(s)` such that every Diophantine
   system of size `s` is encoded with `τ ≤ k(s)`? (Von Staudt gadgets give `k(s) = O(s)`;
   Theorem B shows `k(s) → ∞` is forced.)
3. Is the peelable stratum hard for polynomial identity testing?
4. Average case: for random configurations with `τ` growing, at what rate do non-rational
   tables appear?

See `Proof.md`.

## Credits

Extends ConcurrenceDegreeMasterTheorem (`aa09927`) and RealisabilityRecognitionDichotomy
(`f85aaa9`); companion to ConcurrenceTwoStratumFieldFreeAndFeasible. Cited: Sturmfels,
"On the decidability of Diophantine problems in combinatorial geometry", Bull. AMS 17
(1987) (rational realisability ≡ `H10(ℚ)`); Bhargava–Burungale arXiv:2611.16130 (`ℤ` is
Diophantine in `ℚ`, so `H10(ℚ)` is undecidable); Mnëv (1988) and Shor (1991) universality,
Kim–de Mesmay–Miltzow arXiv:2301.03221 (`∃ℝ`-completeness for rank 3); Lee–Vakil
(Mnëv–Sturmfels universality over `ℤ`); Sun Zhi-Wei (11 unknowns); Grünbaum,
*Configurations of Points and Lines* (Fano, Möbius–Kantor); Nazir–Yoshinaga
arXiv:1009.0202 (inductively connected arrangements); Ibarra–Moran / Schwartz–Zippel
(identity testing).

Co-Authored-By: Claude Opus 5.5 &lt;noreply@anthropic.com&gt;
