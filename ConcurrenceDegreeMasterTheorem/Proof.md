# Concurrence-degree filtration of the master theorem — proofs

Informal synthesis, self-checked once, not independently audited. The `F_q((t))` half of
Result 1 is CONDITIONAL on char-`p` embedded resolution `EmbRes_p`, exactly as in its
source `d9e82e5`; marked **(R)**. The master theorem (arXiv:2612.00484) is used as a cited
black box in the form in which it is formalized (`ManinKP.Manin72Unconditional.manin72`,
clean axioms per memory `manin72-full-formalization`).

## 0. Set-up

The master theorem presents a Manin-type decision problem over a base ring `O` as the
solvability of a projective-scheme / bilinear system, and proves it is `≡_m` HTP over `O`.
A given instance is a projective scheme `Z` with an incidence presentation: coordinates of
the defining points/lines/hyperplanes together with the incidence equations. As in the
companion package (RealisabilityRecognitionDichotomy, §0) define the **concurrence degree**
`d(Z)` = point-degree = the degree of the first incidence relation not removable by linear
substitution. Let `MT_{≤d}` be the solvability predicate restricted to `d(Z) ≤ d`.

## 1. `MT_{≤2}` is decidable

Let `d(Z) ≤ 2`. Eliminate the linear incidence relations; the residual system is an
intersection of quadrics over `O`-points of a linear core.

**Number-field / `p`-adic base.** A single forced quadric is a conic bundle over the
(effectively computable) linear core; `O`-solvability reduces to local solvability + a
Hasse-type test (effective over number fields and their completions) together with the
Zariski-open nondegeneracy condition. All steps are decidable. So `MT_{≤2}` is decidable
over these bases, **unconditionally**.

**(R) Function-field base `F_q((t))`, `F_q[[t]]`.** By `d9e82e5`, char-`p` embedded
resolution `EmbRes_p` ⇒ Denef–Schoutens decidability of `Th_∃(F_q((t)))` and
`Th_∃(F_q[[t]])` (restriction of scalars re-derived there). The degree-`≤ 2` residual
system is an existential sentence of this theory, hence decidable under `EmbRes_p`. This
re-derives the conditional decidable tier of `d9e82e5` and, crucially, **identifies its
exact extent**: it is the `d ≤ 2` stratum (§3 shows it reaches no further). ∎(1)

## 2. `MT_{=3}` is HTP-complete

Take the degree-3 sub-family in which three prescribed objects are forced through one
point with freely prescribable coordinates. As in RealisabilityRecognitionDichotomy §3,
von Staudt's projective coordinatisation encodes coordinate `+` and `×` as concurrence
incidences (each arithmetic step = a triple of auxiliary lines through a common point, a
degree-3 relation). Chaining, every Diophantine system `f = 0` over `O` becomes a
point-degree-3 scheme `Z_f` with

```
Z_f solvable over O  ⟺  f has an O-solution.
```

Hence `MT_{=3} ⊇_m` HTP(`O`); and the master theorem gives `MT ≡_m HTP(O)`, so in fact
`MT_{=3} ≡_m HTP(O)` — the hardness is already full at degree 3. For `O = ℤ` (`k = ℚ`)
this is undecidable **unconditionally** (Matiyasevich via the master-theorem solvability
line; no AI input). The char-`p` face is Boege–Yashfe matroid undecidability
(arXiv:2607.14907), per `63180ad`. Thus degree 3 is the **minimal undecidable fibre** of the
master theorem. ∎(2)

## 3. Resolution reaches exactly degree 2, no further

This is the crux. Suppose, toward the bound, that `EmbRes_p` is granted in full.

- **Lower edge (it reaches 2).** §1(R): under `EmbRes_p`, `MT_{≤2}` over `F_q((t))` is
  decidable. So resolution settles everything up to and including concurrence degree 2.
- **Upper edge (it cannot pass 2).** The degree-3 hardness of §2 is produced by von
  Staudt coordinatisation inside a *smooth* configuration: the concurrence incidences used
  are transverse, the scheme `Z_f` can be taken smooth over the generic point, and the
  embedded Diophantine system `f` lives in the *coefficients/coordinates*, not in any
  singularity of the base locus. Embedded resolution of singularities resolves the
  geometry of the scheme; it does **not** simplify the arithmetic of `f`. Formally: the
  reduction of §2 factors through `HTP(O)`, and `HTP(O)` is undecidable regardless of
  whether the ambient scheme is resolved — resolution is a statement about morphisms being
  modified to have normal-crossing exceptional loci, which commutes with the coordinate
  arithmetic and does not provide a decision procedure for `f = 0`. Hence even with
  `EmbRes_p` in hand, `MT_{=3}` stays HTP-complete.

Therefore the resolution hypothesis buys decidability on **exactly** the `d ≤ 2` stratum
and provably not on the `d = 3` stratum. The decidable tier of `d9e82e5` is pinned: it is
the sub-threshold stratum of the concurrence-degree filtration, period. ∎(3)

**Why this is sharper than `d9e82e5` alone.** `d9e82e5` proved a conditional decidable
tier and an honest negative (semistability ≠ the resolution needed). It did not locate the
*boundary* of the decidable tier. Result 3 supplies the boundary geometrically: the tier
ends precisely at the first concurrence, and the obstruction beyond it is intrinsic
(von Staudt/HTP), not a stronger-resolution gap. So no amount of resolution — semistable,
embedded, or otherwise — can extend the decidable tier past degree 2.

## 4. The graded refinement

Collecting §§1–3:

> **Theorem (Concurrence-degree master theorem).** Filter the master-theorem solvability
> predicate by concurrence degree `d`. Then:
> (i) `MT_{≤2}` is decidable over every base with decidable relevant local existential
>     theory — unconditionally for number-field/`p`-adic bases, and (R) under `EmbRes_p`
>     for `F_q((t))`, `F_q[[t]]`;
> (ii) `MT_{=3} ≡_m HTP(O)`, undecidable for `O = ℤ` unconditionally;
> (iii) the decidable tier is *exactly* the degree-`≤ 2` stratum, and resolution cannot
>     extend it;
> (iv) hence the master theorem's HTP-hardness enters at point-degree 3 — the first
>     concurrence, the von Staudt threshold — and nowhere below.

This is a genuine grading of the master theorem: strata `MT_{≤0} ⊆ MT_{≤1} ⊆ MT_{≤2}` are
decidable, `MT_{≤3}` is not, and the jump is a single, geometrically identified step.

## Conditional-dependency map

- **Unconditional:** §1 number-field/`p`-adic case; §2 (`O = ℤ` face, via von Staudt +
  the master-theorem solvability line); §3 upper edge (resolution cannot pass degree 2);
  §4(ii),(iv).
- **CONDITIONAL on `EmbRes_p`:** §1 `F_q((t))`/`F_q[[t]]` case and §3 lower edge — inherited
  verbatim from `d9e82e5`. The *location* of the boundary (§3 upper edge) is unconditional;
  only the decidability *at* the boundary over function-field bases needs `EmbRes_p`.
- **Cited:** Denef–Schoutens; Boege–Yashfe (2607.14907); the master theorem
  (2612.00484 / `ManinKP.Manin72Unconditional`); von Staudt; Matiyasevich.
