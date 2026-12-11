# The concurrence wall relativised to every field and every domain: incidence sees only the parameter-free existential theory

> **Correction 2026-12-10:** see [CORRECTIONS.md](CORRECTIONS.md). The main theorem stands; one step is repaired.

**Status: informal, not independently audited.** Written proof. Cited theorems are used as
stated: Tarski; Ax–Kochen–Ershov; Anscombe–Fehm; Fried–Haran–Völklein; J. Robinson;
Pheidas–Videla; Bhargava–Burungale ("ℤ Diophantine in ℚ", arXiv:2611.16130, and its
totally-real version), which makes Hilbert's tenth problem over ℚ undecidable.

## Setting

A *line-scheme* is the points–lines incidence datum of a simple rank-3 matroid. Its
*point-degree* is the largest number of declared lines through one point; this is the
concurrence degree of our earlier packages, read combinatorially. `Real_{≤d}(R)` is the set
of schemes of point-degree at most `d` that have a faithful realisation over the ring `R`.
`Th_∃⁰(K)` is the set of existential sentences with **integer** coefficients true in `K`,
that is, Hilbert's tenth problem over `K` with coefficients in the prime ring.

The companion package BoundedDegreeConcurrenceUniversality proves that degree at most 4 is
universal uniformly over every infinite field. This package works out what that means field
by field and ring by ring.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Relative concurrence theorem.** For every infinite field `K`: `Real_{≤2}(K)` is decidable in linear time by one algorithm independent of `K`, and `Real_{≤4}(K) ≡_m Real(K) ≡_m Th_∃⁰(K)`, by one reduction independent of `K`. For finite `K`, every `Real_{≤d}(K)` is decidable, and a scheme of degree at most 2 that passes the combinatorial test is realisable over `F_q` for all `q ≥ q_0(S)`. | proved |
| 2 | **Domains collapse to fraction fields.** For every integral domain `R`, `Real(R) = Real(Frac R)`. So the wall over ℤ is Hilbert's tenth problem over **ℚ**, not over ℤ; it is undecidable (Σ⁰₁-complete) by Bhargava–Burungale. Likewise `O_K → K`, `ℤ^ab → ℚ^ab`, `ℤ^tr → ℚ^tr`, and `F_q[[t]] → F_q((t))`. | proved |
| 3 | **Existential classification.** For infinite fields `K, L`: `Real_{≤4}(K) ⊆ Real_{≤4}(L)` holds exactly when `Th_∃⁰(K) ⊆ Th_∃⁰(L)`. So schemes of point-degree at most 4 classify infinite fields up to existential equivalence over ℤ. | proved |
| 4 | **No wall at any degree** over the following fields. Algebraically closed fields. Every field containing an algebraically closed field, e.g. `ℂ(t)`, `ℂ((t))` and function fields over `ℂ`. Real closed fields, and formally real fields containing one, e.g. `ℝ(t)`. `ℚ_p` and its finite extensions. **`F_q((t))`, unconditionally** (Anscombe–Fehm). **`ℚ^tr`** and `ℚ^tr(i)` (Fried–Haran–Völklein). Hence, by #2, also `ℤ^tr`, `F_q[[t]]` and `ℂ[t]`. | proved from cited theorems |
| 5 | **The wall is undecidable over ℚ and totally real number fields, and open exactly where Hilbert's tenth problem is still open.** For a number field `K`, or a field Galois over ℚ (ℚ^ab, ℚ^{ab,+}), `Real_{≤4}(K) ≡_m H10(K)` with coefficients in `K`. Hence the following. Over ℚ the wall is undecidable, Σ⁰₁-complete, since ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv:2611.16130). Totally real number fields are Σ⁰₁-complete by the totally-real form of that theorem. ℚ^ab, ℚ^{ab,+} and general number fields are open, and equivalent to H10. For `F_p(t)`, the wall is `Th_∃⁰(F_p(t))` **without** a constant for `t`; as far as we know it is open. | proved (equivalences); ℚ and totally real fields undecidable by Bhargava–Burungale; ℚ^ab, ℚ^{ab,+}, other number fields open |
| 6 | **Characteristic sets at degree 4.** For every point-degree-4 scheme, the set of characteristics of infinite fields over which it is realisable is either a finite set of primes or a cofinite set of primes together with 0. Every such set occurs. This is Kahn's theorem for general matroids, here at point-degree 4. | proved |
| 7 | **Corrections.** (a) The `EmbRes_p` hypothesis in ConcurrenceDegreeMasterTheorem `aa09927` is not needed for incidence realisability over `F_q((t))` at **any** degree (#4). It bears only on the master theorem with `t` as a coefficient (Denef–Schoutens), so "resolution buys exactly degree 2" is an artefact of mixing the two problems. (b) The pivot `IFU(ℚ^tr)` of TotallyRealAbelianTowerDividingLine `d869ea2` is **false**: Fried–Haran–Völklein proved that `Th(ℚ^tr)` is decidable, so ℤ is not Diophantine in the field ℚ^tr, and that package's Theorem 1 has a false hypothesis. The field-level open middle shrinks to `{ℚ^{ab,+}, ℚ^ab}`. At `ℚ^tr` the dividing line runs between the ring `ℤ^tr` (first-order undecidable, J. Robinson) and the field `ℚ^tr` (decidable). | proved from cited theorems |

## Key point

Incidence configurations contain **no constants**. Concurrence-degree hardness is therefore
governed by `Th_∃⁰(K)`, not by Hilbert's tenth problem with parameters. The two diverge
sharply:

- Over `ℂ(t)`, incidence realisability is decidable at every degree, while H10 with `t`
  as a coefficient is open.
- Over `F_q((t))`, incidence realisability is decidable unconditionally, while H10 with
  `t` is decidable only under resolution.
- Over `F_p(t)`, H10 with `t` is undecidable (Pheidas, Videla), while the incidence
  problem is the open parameter-free question.

The graded master theorem `aa09927`, which is about schemes over `O` with coefficients, and
the concurrence wall therefore relativise differently. They agree only over fields such as
number fields, where parameters can be eliminated by Galois conjugation.

## Open questions

1. Is `Th_∃⁰(F_p(t))` decidable? By #1, this is exactly the question whether point-degree-4
   realisability over `F_p(t)` is decidable.
2. Is `Th(ℚ^{ab,+})` decidable? If so, the totally-real part of the open middle closes
   completely, as it already has at `ℚ^tr`.
3. Is ℤ Diophantine in ℚ^ab (Shlapentokh's question)? By #5, this is now also the question
   of an incidence wall over ℚ^ab.
4. For which fields `K` does degree 3 already capture `Th_∃⁰(K)`? See the companion package.

## Credits

Companion: BoundedDegreeConcurrenceUniversality (this series). Cross-checked against
LineSchemeRecognitionDichotomy `3efa3e5`, ConcurrenceDegreeMasterTheorem `aa09927`,
RealisabilityRecognitionDichotomy `f85aaa9`, TotallyRealAbelianTowerDividingLine `d869ea2`,
and ArithmeticTowerIgnitionDictionary `40b1c2f`.

Cited:

- Tarski (algebraically closed and real closed fields);
- Ax–Kochen and Ershov (`ℚ_p`);
- S. Anscombe and A. Fehm, *The existential theory of equicharacteristic henselian valued
  fields*, Algebra & Number Theory 10 (2016);
- M. Fried, D. Haran and H. Völklein, *Real Hilbertianity and the field of totally real
  numbers*, Contemp. Math. 174 (1994);
- J. Robinson (`ℤ^tr`);
- Pheidas (1991) and Videla (1994) (`F_q(t)`);
- Denef–Schoutens;
- Kahn, *Characteristic sets of matroids* (1982);
- Bhargava–Burungale, ℤ is Diophantine in ℚ (arXiv:2611.16130), and the totally-real form
  (arXiv:2612.08971).
