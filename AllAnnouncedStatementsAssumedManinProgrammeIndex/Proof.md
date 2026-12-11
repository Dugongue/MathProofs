# Proofs and bookkeeping for the index

Label: given the 41 announced statements (Alpöge, Dec 2026; proofs not public).

## 1. The hierarchy facts used

Grzegorczyk classes. E^0 ⊆ E^1 ⊆ E^2 ⊆ ⋯ ⊆ PR, and E^3 is the class of Kalmár-elementary functions. Each E^n with n ≥ 3:
- contains 2^x and all polynomials;
- is closed under composition, bounded sums and products, and bounded minimisation.

Ackermann rows. ack(m+1, n) = ack(m)^[n+1](1). So row m + 1 arises from row m by an iteration whose length is a parameter, bounded by a function of the next level. This places ack(m, ·) in E^m \ E^{m−1} for m ≥ 3 (Grzegorczyk; Rose, *Subrecursion*; cited by name, not opened).

Two weaker facts suffice for everything below, and are elementary to check:
- (i) each row ack(m, ·) is primitive recursive;
- (ii) for fixed m, ack(m, x) ≤ ack(m′, x) for m ≤ m′.

Machine characterisation. For n ≥ 3, a predicate decidable by a Turing machine in time bounded by a function in E^n is in E^n (Ritchie; Cobham; cited by name).

**Lemma 1 (search lemma).** Suppose:
- every yes-instance of a problem has a certificate of height ≤ B(x), where x is the input;
- the number of candidates of height ≤ H is ≤ 2^{p(H, |x|)};
- each candidate is checked in time 2^{p(H, |x|)}, for a polynomial p;
- B ∈ E^n with n ≥ 3.

Then the problem is in E^n.

*Proof.* The search takes time ≤ 2^{2p(B(x), |x|)}, which is a composition of B with elementary functions, hence in E^n. Apply the machine characterisation. ∎

All procedures of this round are of this form. Northcott-type candidate counts are exponential in the height bound, and checking is polynomial in the bit length.

## 2. Theorem M

**Theorem M.** Every decision procedure of this round's packages lies in E^32. Each procedure using only statements 1–8, 11–16, 24 (heights), 33, 34, 39, 40 lies in E^3.

*Proof.* By Lemma 1 it suffices to read the class of the height or count bound used by each procedure, as recorded in Map A. The rows were read from the Lean files: the `ack k` and `tower` occurrences (`grep` over the 41 files) and the Statement definitions. Curve rows were cross-checked with UniformMordellCountClausesVacuityAndHierarchyPlacement; Section VI rows with LinearHeightUnitEquationsAndTheSubspaceComplexityMap and SkolemAndSimplePositivityTowerHeightsAndHardness.

The largest fixed row in the explicit clauses is 32: LangSilvermanConjecture.lean, B = (2d)^{ack(32, g)}. A composition of finitely many bounds from rows ≤ 32 with elementary functions stays in E^32. Each procedure composes a fixed finite number of bounds, independent of the input.

The only variable-row bounds in the files are:
- `jump^[16](b ↦ ack(4b+21, b+5))` in UniformMordellCount.lean (statement 22);
- `nestedBound` in SharpMordellConjecture.lean (statement 17), which uses the same diagonal f.

They are not primitive recursive, because f(b) ≥ ack(b, b). However:
- statement 23 asserts the identical predicate `UniformPoints` (definitions compared, identical) with ack(11, ·+5) ≤ f pointwise, so 22 is implied by 23;
- statement 17 contains the conjunct `AckermannBounds` with row 19.

No procedure needs the diagonal forms.

EffectiveFaltingsCosets.lean (21) defines `jump^[j] V` for every j. It also asserts jump^[j] V ≤ ack(12 + j, ·+5), and the procedures use only j ≤ 7, hence rows ≤ 19.

Procedures that use "computable" constants (10, 19, 27 hyperbolic clause, 38's C, 41) are outside the theorem's scope. Theorem M claims only decidability for them, and no package of this round uses them for a class placement. ∎

**Remark (internal claim of 21).** For all j the file asserts jump^[j] V ≤ ack(12 + j, b + 5). One jump of a function at Ackermann level m gives a function between levels m + 1 and m + 2 (jump G(b) ≥ ack(m+1, ack(m, b) − 1) when G ≥ ack(m, ·)). So the asserted uniform-in-j bound is consistent at the level of growth classes. Its exact constants were not checked. This is a Π⁰₁ claim about explicit functions that could in principle be refuted; we found no refutation.

## 3. Consistency checks across the round

- **22 versus 23.** Package 9 and the reading in §2 agree: 22 is implied by 23 and is not primitive recursive. No conflict.
- **35 versus 36.** Package 7: statement 36's threshold tower(6, 421) is far below the threshold derivable from 35 (more than ack(13, 30)), so 36 is independent information. No conflict.
- **Corrections recorded this round** to earlier packages:
  - SkolemProblemAtEveryFixedOrderInCoRP: e_N is elementary in N, and the polynomial range extends to triple-logarithmic orders (package 6).
  - AnnouncedHeightLowerBoundsTorsionAndRanks 3.5 concerns an empty set (package 9).
  - The real-closure copying in the dimension-shift lift (package 2).
- **Mazur Σ⁰₃.** Package 2 proves Σ⁰₃-hardness on general type unconditionally. This is compatible with Theorem M, which bounds procedures for decidable problems only.
- **ERH and the tiers.** Statement 1 is Π⁰₁ and moves no arithmetical tier, as recorded in RiemannHypothesesAndTheManinProjectIndex. Package 10 only changes randomised and deterministic time bounds.

## 4. The frontier theorem: which parts are proved

(1) This is the union of the decidability results of packages 1, 4, 6, 7, 8, 10 and the earlier packages cited in Map B, each with its class from Theorem M.

(2) Package 3 (given 24): every component of the Zariski closure of X(F) is arithmetically special. Unconditionally, the integers of a Diophantine definition over ℚ lie on components of dimension ≥ 2.

(3) Package 2 (Σ⁰₃ on general type, unconditional), Bhargava–Burungale (ℤ Diophantine in ℚ), and the absence of rank, Sha or BSD statements among the 41 (checked against the Statement definitions of all 41 files).

The claimed exactness of the a-special boundary is labelled a conjecture with evidence. It is not proved.
