# Fixed objects over local fields have polynomial-time sections, so fixed-object universality is a global phenomenon

**Status: informal written proofs, not independently audited.** All rows are PROVED (unaudited) from classical quantifier elimination, except where KNOWN is stated.

Self-score: **4/10**. The ingredients are classical: Tarski, Chevalley, Macintyre. The contribution is the place-by-place table for fixed objects, together with a non-automatic example that separates the ℚ_p row from the affine row over ℤ.

## The question

Fixed-object universality (item 10) gives one fixed bilinear object over ℤ whose sections run through every c.e. set. Under NP = D (item 3) it can also be taken honest, with sections exactly the NP languages. Over ℚ the same holds through the Bhargava–Burungale definition of ℤ in ℚ (arXiv 2611.16130), cited as proved.

What happens at the completions of ℚ? Take a fixed polynomial Q(e, n, y) with integer coefficients, with integer parameters e and n and unknowns y in a field F. Its sections are R_e^F = {n ∈ ℕ : ∃y ∈ F^m, Q(e, n, y) = 0}.

## Results

| # | F | Sections R_e^F of one fixed Q | Status |
|---|---|---|---|
| 1 | ℂ, and any algebraically closed field | finite or cofinite, uniformly decidable in e | PROVED (Chevalley) |
| 2 | ℝ, and any real closed field | finite or cofinite, uniformly decidable in e | PROVED (Tarski) |
| 3 | ℚ_p, p any prime | **in P**: decidable in time polynomial in ℓ(e) + ℓ(n), with an algorithm computable from Q. In general neither finite nor cofinite, and **not p-automatic**: {n : ∃y ∈ ℚ₇³, n² − 2 = y₁²y₂, y₂y₃ = 1, y₂, y₃ ∈ ℤ₇} = {n : v₇(n² − 2) even} is not 7-automatic. The ℤ₇ conditions are themselves existential in ℚ₇. | PROVED |
| 4 | ℤ (unknowns in ℤ) | every c.e. set on one bilinear object; honestly exactly NP | KNOWN (repository packages FixedObjectUniversalityForDecisionProblems; OneFixedBilinearObjectRealisesExactlyNPWhileFixedAffineObjectsAreAutomatic) |
| 5 | ℚ | every c.e. set on one fixed object | KNOWN (via Bhargava–Burungale; repository package OneFixedPartialMatrixAndTensorAreUniversalOverNumberRings) |
| 6 | **Place law.** Hence no fixed object over any completion of ℚ is NP-hard under polynomial-time reductions unless P = NP, and none is undecidable. Universality appears only over ℤ and the global field ℚ, and it is lost at every place. | PROVED (from 1–3) |
| 7 | 𝔽_q((t)), for a fixed object with parameters entering through t-adic integers | decidable if the existential theory of 𝔽_q((t)) with t is decidable (Denef–Schoups: known assuming resolution of singularities in characteristic p) | CONDITIONAL on that decidability; the polynomial-time question is OPEN |

## Combination of Top-20 items

- Item 10: fixed-object universality, and the affine-automatic row of c6f8177.
- Item 3: NP = D, the honest row over ℤ.
- Item 5 / (★): ℤ is Diophantine in ℚ, the universal row over ℚ.

Row 3 is the new contrast. Over ℤ, *affine* fixed objects give automatic sections. Over ℚ₇, one fixed *quadratic* object gives sections that are already non-automatic, yet still in P. So "non-automatic" and "universal" separate. Locally, every fixed object sits in P. Globally, a bilinear one reaches NP and the c.e. sets.

## Open questions

1. Is there a fixed object over ℚ_p whose sections are P-hard under logspace reductions, or are all such sections in uniform TC⁰? Row 3 needs only p-adic valuations and residue tests of integer polynomial values, which suggests TC⁰.
2. Row 7 unconditionally. Anscombe and Fehm decide the existential theory of 𝔽_q((t)) without the constant t. Parameters entering through t need the constant.
3. Adelic objects. For a fixed object asked over ℚ_p for all p at once, or over the adeles, are the sections still decidable, in the spirit of local solubility being decidable for fixed varieties?

## Credits

A. Tarski; C. Chevalley; A. Macintyre (J. Symb. Logic 1976); J. Denef and H. Schoups; S. Anscombe and A. Fehm; M. Bhargava and A. Burungale; J. R. Büchi; A. Cobham; J. Yu (NP = D).
