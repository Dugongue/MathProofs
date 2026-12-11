# Real scaling is decidable iff the circle rotation is self-induced

**Summary.** The comparison law for independent scales (ComparisonLawForIndependentScales, d1a51e5) has one exception. In a purely additive ordered ambient, two scales 1 and α fail to ignite exactly in the "quadratic Ostrowski" case.

We prove that this logical exception is exactly a dynamical self-similarity. For irrational α, the theory of (ℝ, <, +, ℤ, x ↦ αx) is decidable iff the circle rotation by α is *renormalization-periodic*. That means some induced map of the rotation on a subinterval is an affinely rescaled copy of an induced map on a strictly smaller subinterval.

The dynamical half (Theorem A) is proved from scratch. Rauzy induction on a rotation is the subtractive Euclidean algorithm on the two interval lengths. A self-similarity forces a quadratic relation through a rank-2 lattice argument. The logical half is Hieronymi's theorem.

New result (Theorem C): the equivalence does **not** lift to dimension 2. The Tribonacci toral translation is self-induced, but the corresponding two-scale structure is undecidable.

## The equivalence and the translation F

- **P(α):** Th(ℝ, <, +, ℤ, x ↦ αx) is decidable. Two additive scales, ℤ and αℤ, with scalar multiplication. This is the non-igniting case of the comparison law.
- **F:** α ↦ R_α, the rotation x ↦ x + α mod 1 on the circle. α is first normalised to (0,1) by GL₂(ℤ), which preserves P.
- **Q(R_α):** there are intervals J′ ⊊ J such that the first-return maps of R_α to J and to J′ are two-interval exchanges that are affinely conjugate.
- **Theorem B:** for every irrational α, P(α) ⇔ Q(F(α)). Both are equivalent to α being a quadratic irrational. They are also equivalent to (Q′): the subtractive Euclidean algorithm on (1−α, α) is eventually periodic.

**Not a renaming.** Q is a statement about first-return maps of a measure-preserving system and never mentions fields or definability. P is about the decidability of a first-order theory. The bridge needs two nontrivial inputs on separate sides: Hieronymi's decision procedure and undecidability, and the lattice/Lagrange argument of Theorem A.

## Instance table (both sides known independently)

| α | P: Th(S_α) | source for P | Q: R_α renormalization-periodic | source for Q |
|---|---|---|---|---|
| 1/2 (degenerate) | decidable | Weispfenning (mixed real–integer linear arithmetic) | periodic map, Rauzy induction terminates | trivial |
| (√5−1)/2 | decidable | Hieronymi 1407.7002, 1505.08055 (golden ratio named) | yes, period 2, scale α² | Fibonacci renormalization, classical |
| √2 − 1 | decidable | Hieronymi 1505.08055 | yes, period 4, scale (√2−1)² (Proof §5) | Lagrange + Rauzy induction |
| 2^{1/3} − 1 | undecidable | Hieronymi–Tychonievich via 1505.08055 (non-quadratic) | no | Theorem A (⇒) |
| π − 3 | undecidable | same (transcendental) | no | Theorem A (⇒) |
| e − 2 | undecidable | same | no | Theorem A (⇒) |

## New predicted cases

1. **Dimension-2 analogue fails (Theorem C, proved from cited inputs).** The equivalence suggests that "k scales decidable ⇔ k-dimensional translation self-induced". This is false. The Tribonacci frequencies (f₁, f₂) give a self-induced toral translation (Rauzy 1982). But (ℝ, <, +, ℤ, f₁ℤ, f₂ℤ) is undecidable (Hieronymi–Tychonievich, since 1, f₁, f₂ are ℚ-independent). The proof pinpoints the reason: a self-similarity of a rank-r translation module forces only a degree-r relation.
2. **Explicit renormalization data predicted by the logic side and verified.** Decidability of S_{√2} predicts that R_{√2−1} renormalizes. Proof §5 computes the period (4 Rauzy steps) and the scale (3 − 2√2 = (1+√2)^{−2}).
3. **Period bound (Corollary A′).** The renormalization period is at most twice the sum of the partial quotients over one period of the continued fraction.

## Results

| Statement | Status |
|---|---|
| Lemma 1.4: Rauzy step on a rotation = subtractive Euclid step on the interval lengths | PROVED |
| Theorem A: R_α renormalization-periodic ⇔ α quadratic irrational | PROVED (self-contained, plus Lagrange) |
| Theorem B: Th(ℝ,<,+,ℤ,x↦αx) decidable ⇔ R_α renormalization-periodic | PROVED (Theorem A + Hieronymi 1505.08055, Hieronymi–Tychonievich) |
| Theorem C: no lift to toral translations (Tribonacci) | PROVED from cited theorems (Rauzy 1982; Hieronymi–Tychonievich) |
| §5: √2 − 1 has period 4, scale (√2−1)² | PROVED (hand computation) |
| Equivalence for the subgroup version (ℝ,<,+,ℤ,αℤ) | OPEN in the undecidable direction (decidable for quadratic α by 1407.7002) |

Status: written proof, not independently audited.

**Score: 3/10.** No named question is settled. The common pivot, "α quadratic", is visible in Hieronymi's own remark that his proof uses periodicity of the continued fraction. The content is the exact dynamical form of the exception and the dimension-2 obstruction.

**Bizarreness: 3/5.** Decidability of a first-order theory versus self-similarity of first-return maps.

**Prior art (K0).** Theorem A is a folklore form of Lagrange's theorem in Rauzy-induction language; compare Boshernitzan–Carroll (J. Anal. Math. 1997) on interval exchanges over quadratic fields. We found no source stating the logical–dynamical iff.

## Open questions

1. Does (ℝ, <, +, ℤ, αℤ) (subgroup, no scalar map) define multiplication on ℤ for every non-quadratic α? This would give the same equivalence for the subgroup version.
2. Is there a dynamical property of k-dimensional translations (finer than self-induction, perhaps "Pisot with a two-letter numeration") that is equivalent to decidability of the k-scale structure? Theorem C says self-induction is too weak.
3. Do Hieronymi–Nguyen–Pak's tower-height bounds for the quadratic case (1805.03624) track the renormalization period of Corollary A′?

## Credits

- P. Hieronymi, *When is scalar multiplication decidable?*, arXiv 1505.08055; *Expansions of the ordered additive group of real numbers by two discrete subgroups*, arXiv 1407.7002.
- P. Hieronymi, E. Tychonievich, PAMS 2014.
- P. Hieronymi, D. Nguyen, I. Pak, arXiv 1805.03624.
- G. Rauzy, Bull. SMF 110 (1982).
- M. Boshernitzan, C. Carroll (1997).
- V. Weispfenning (mixed real–integer arithmetic).
- J.-L. Lagrange.
- Programme context: ComparisonLawForIndependentScales (d1a51e5), OperationLawsIndex (a59358e), D. Ganz, Hexagon 2612.00860.
