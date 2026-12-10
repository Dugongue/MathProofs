# Scale sets and the master flip law

**Status:** informal, not independently audited. Full proofs are in `Proof.md`. Inputs treated as proved: Bhargava–Burungale (2611.16130), Koymans–Pagano (2412.01768), MRDP. Garreta–Miasnikov–Ovchinnikov (1805.02573) Theorem 1.1, opened. One result (Theorem 2.4) is proved modulo the effective S-unit theorem (Mahler finiteness, effective by Baker's method), which is cited and not opened.

## Why a mathematician outside logic should care

Passing from the integers to the rationals usually makes problems easier: Hilbert's tenth problem is the famous exception that turned out not to be one. Some problems go the other way. Rank-two matrix completion and equations in the affine group ax + b are decidable over ℤ and undecidable over ℚ, and so is "solve these equations with all unknowns in [−1, 1]". This package explains when that happens. A problem reads a *scale set* from the number system: its units, or a bounded box. Over ℤ both scale sets are {0, ±1}. Over ℚ they rebuild the whole field in one step. In between, the two behave differently. For boxes, any denominator at all is enough. For units, the S-unit theorem (a statement about the equation a + b = c in numbers made of fixed primes) blocks the rebuilding until almost all primes are inverted. As a byproduct, rank-two matrix completion over ℤ_(7) is undecidable, a case left open before. We also show that ordinary rings and algebras never flip.

## Theorems

1. **Two keys over any scalar ring (Theorem 1.1).** A rank-2 free Λ-module with the read-out v ∈ Λu pe-interprets (Λ, +, ×). This is the Existential Transmission keys theorem with ℤ replaced by an arbitrary commutative ring. For Λ = ℚ the read-out is collinearity.
2. **Additive scale set (Theorem 2.1).** The boxed scale structure (R_U ∩ [−1, 1]; restricted +, ×) is decidable iff U = ∅, and Σ⁰₁-hard otherwise.
3. **Multiplicative scale set, cofinite side (Theorem 2.2).** If every non-inverted prime is ≥ 7 and there are finitely many of them, then H10(R_U) ≤_m UGATE(R_U), the unit gate problem (systems x = 1, xy = z, x + y = z over the units). Both are Σ⁰₁-hard. Every element is a difference of two units, and a "sum gadget" with one auxiliary unit avoiding six residues expresses all ring relations.
4. **Rank-2 completion over ℤ_(7) (Corollary 2.3).** For every semilocal subring of ℚ whose non-inverted primes are ≥ 7, rank-2 matrix completion is undecidable. This uses the unit-gate embedding of RankTwoCompletionAndTheUnitsOfTheRing, Theorem 1. That package's ample-units theorem required residue fields of size ≥ 8, so ℤ_(7) was open there.
5. **Multiplicative scale set, finite side (Theorem 2.4).** For finite U, the unit scale structure of ℤ[1/U] is decidable. In particular UGATE(ℤ[1/S]) is decidable. The units are infinite but additively sparse (S-unit theorem). This is proved modulo the effective S-unit theorem.
6. **No forward flip for rings (Theorem 3.1).** If A is finitely generated as an abelian group (any ring, possibly non-associative or non-unital) and D(A) is decidable, then D(A ⊗ ℚ) is decidable.
7. **Necessity fails in general (Theorem 4.1).** A uniform pe construction can be decidable over ℤ and Σ⁰₁-complete over ℚ while its ℚ-form has neither key: the halting-problem algebra of ExistentialTransmissionTheorem, transported into ℚ by MRDP and Bhargava–Burungale. A master law can only be an "iff" inside a class that excludes imported undecidability.
8. **Master flip law (Theorem 5.1, proved part; Conjecture 5.2).** A forward flip arises when the ℚ-side reads a scale set that generates ℚ in boundedly many pe steps and the ℤ-side reads its finite shadow {0, ±1}. In M2 the ℤ-side loses (K1), since everything is finite. In M1 it loses (K2), since the dilation read-out becomes v = ±u. The two keys have different phase boundaries on the subring axis: M2 at U ≠ ∅, M1 between finite and cofinite U. Conjecture: for algebraic-group, box and one-term constructions, these are the only forward flips. The test cases are anisotropic groups (ℚ-rank 0).

## Corollary and prior-art table

| Known | Here |
|---|---|
| ExistentialTransmissionTheorem, Theorem 2 (two keys over ℤ) | Theorem 1.1 is its Λ-version (same proof) |
| UnitDilationLaw (companion): dilation lemma, hypothesis (SD), ℤ-lattice obstruction | M1 half of Theorem 5.1(b); Conjecture 5.2 |
| AdelicCompactnessLawForBoundedEquations (companion) | M2 half; Theorem 2.1; byproduct H10(ℚ) ≤ H10(R_U) |
| RankTwoCompletionAndTheUnitsOfTheRing, Theorem 1 (UGATE ≤ COMPL₂) and Theorem 2 (residue fields ≥ 8) | Corollary 2.3 extends the undecidable cells to residue field F₇ for subrings of ℚ |
| GMO 1805.02573 Theorem 1.1 | Theorem 3.1 |
| Mahler; Baker; Evertse–Győry (S-unit equations) | Theorem 2.4 |
| Kharlampovich–López–Myasnikov 1903.10068 (v3: only quadratic equations in BS(1, k) decidable; the general claim withdrawn) | the open band for Aff(ℤ[1/p]) |
| **New (we did not find these stated):** Theorems 2.1, 2.2, 2.4 as a pair of scale-set phase boundaries; Corollary 2.3; Theorem 3.1 as a no-flip statement; Theorem 4.1 as the limit of any master law | |

## Phase table on the subring axis

| U (inverted primes) | boxed scale set | unit scale set / UGATE | rank-2 completion |
|---|---|---|---|
| ∅ (ℤ) | finite, decidable | finite, decidable | NP-complete |
| finite nonempty | Σ⁰₁-hard | decidable (mod effective S-unit) | open |
| infinite, co-infinite | Σ⁰₁-hard | open | open |
| cofinite, all non-inverted primes ≥ 7 | Σ⁰₁-hard | Σ⁰₁-hard | undecidable |
| cofinite, some non-inverted prime in {2, 3, 5} | Σ⁰₁-hard | open | open |
| P (ℚ) | Σ⁰₁-hard | Σ⁰₁-hard | undecidable |

## Open questions

1. ℤ_(2), ℤ_(3), ℤ_(5): is UGATE undecidable? The sum gadget needs a residue avoiding up to six values.
2. Infinite co-infinite U: is the unit scale structure decidable? The S-unit theorem fails for infinite S, and Theorem 2.2 needs a finite complement.
3. Conjecture 5.2, in particular the anisotropic test: is DP(SL₁(D)(ℚ)) decidable for a quaternion division algebra D?
4. Is ℤ[i] ⊂ ℚ(i) a reverse flip? This needs the status of H10(ℚ(i)).

## Credits

Bhargava and Burungale; Koymans and Pagano; Matiyasevich, Robinson, Davis and Putnam; Garreta, Miasnikov and Ovchinnikov; Mahler; Baker; Evertse and Győry; Kharlampovich, López and Myasnikov. The halting-problem algebra and the two keys come from ExistentialTransmissionTheorem. The unit gate embedding comes from RankTwoCompletionAndTheUnitsOfTheRing.
