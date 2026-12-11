# Field classification of the concurrence wall at three

Status: informal, not independently audited.

## Question

DesarguesForcingAndTheConcurrenceWallAtThree shows the following for every infinite field K. Faithful realisability of point–line configurations in which every point lies on exactly 3 lines is polynomial-time equivalent to Th_∃⁰(K), the existential theory of K without parameters, and the reduction is the same for all K.

This note works out what that means field by field. It also asks where degree 3 behaves differently from degree 4, from H10 with parameters, from the full theory, or from Th_∃⁰ itself.

## Field table (Real₃(K) = configurations with every point on exactly 3 lines, realisable over K)

| field K | status of Real₃(K) | source |
|---|---|---|
| ℂ, ℚ̄, any algebraically closed field; ℂ(t), ℂ((t)), ℂ(t₁,…,t_n) | decidable; ≡_p Hilbert's Nullstellensatz problem: NP-hard, in PSPACE (in AM under GRH, char 0) | model completeness of ACF; Brownawell/Kollár, Koiran (cited) |
| ℝ, ℝ_alg, ℝ(t), ℝ((t)) | **∃ℝ-complete** | model completeness of RCF; Prop 2.3 |
| ℚ, ℚ(t₁,…,t_n), totally real number fields and their rational function fields | **Σ⁰₁-complete** | Bhargava–Burungale (arXiv 2611.16130, 2612.08971); Prop 2.3 |
| other number fields; ℚ^ab, ℚ^{ab,+} | ≡ H10(K) with coefficients; in Σ⁰₁; hardness open | §1.4 (repaired lemma) |
| ℚ^tr | decidable; NP-hard | Fried–Haran–Völklein (cited) |
| ℚ_p and finite extensions; ℚ_p(t), ℚ_p((t)); function fields of ℚ_p-varieties with a smooth ℚ_p-point | decidable; the same set for all of these | Ax–Kochen–Ershov; ampleness (Bary-Soroker–Fehm 1106.1310 Prop 2.1) |
| F_q((t)), F_q[[t]] | decidable | Anscombe–Fehm 1501.04522 Cor 7.5 |
| F_q(t) | **open**; c.e.; strictly larger than over F_q | §3.4 |
| PAC fields | ≡_T Root(K), the set of integer polynomials with a root in K; **every Turing degree occurs**, including Σ⁰₁-complete | Theorem P |
| infinite algebraic fields | Real₃(K) = Real₃(L) iff K ≅ L | Theorem 3.3 |
| finite fields F_q, q fixed | **finite set**, linear time, at every degree; Th_∃⁰(F_q) itself is NP-complete | §4.1 |
| finite fields, q part of the input | NP-complete | §4.3, modulo Lemma E |
| characteristic 2 and 3 | no degeneration; every Kahn characteristic set occurs at exact degree 3 | §5 |

## Theorems

1. **Rational function fields (Prop 2.3).** Th_∃⁰(k(t₁,…,t_n)) = Th_∃⁰(k) for every infinite k. So Real₃(ℚ(t)) is Σ⁰₁-complete, Real₃(ℝ(t)) is ∃ℝ-complete, and Real₃(ℚ_p(t)) is decidable.
2. **Ample fields (Prop 2.4).** For ample K, Real₃ is the same over K, over K((t)), and over the function field of any K-variety with a smooth K-point.
3. **Algebraic fields (Thm 3.3).** For infinite algebraic extensions K, L of one prime field: Real₃(K) ⊆ Real₃(L) iff K embeds in L. So exact-degree-3 configurations classify algebraic fields up to isomorphism. For each nonconstant f ∈ ℤ[x] there is an exact-degree-3 configuration C_f, with lines of at most 7 points, that is realisable over an infinite field iff f has a root there. This is MacLane's 8₃ phenomenon for every algebraic number.
4. **PAC fields (Thm P).** Th_∃⁰(K) ≡_T Root(K). There are PAC fields of characteristic 0 whose degree-3 wall has any prescribed Turing degree.
5. **Finite fields (§4).** For fixed q there is no wall at any degree. If q is part of the input, the problem is NP-complete, and the least q realising C_F is O((|C_F|² + log D)·log(|C_F| + log D)), where D bounds the denominators of a rational zero. Both statements depend on an effective completeness lemma whose degree count is only sketched. The second answers open question 3 of BoundedDegreeConcurrenceUniversality.
6. **Characteristic (§5).** The Desargues gadget is realisable over every infinite field: its 13 exactness conditions are linear with unit coefficients. Over a finite field it needs q ≥ 5. Every Kahn set of characteristics is realised at exact degree 3. The Fano plane gives {2}. Anti-Fano gives "char ≠ 2" only with a witness line.
7. **Shifts (§6).** Degree 3 versus 4: no shift over any infinite field. Degree 3 versus H10 with a parameter: decidable versus undecidable over ℝ(t), ℂ(t₁,t₂) and ℚ_p(t). One pinned cross-ratio restores H10 with the parameter. Degree 3 versus Th_∃⁰: the equivalence breaks only over finite fields, where Th_∃⁰ is NP-complete and the configuration problem is finite.

## Corrections to the source and to neighbouring packages

- **Source, Theorem A, size remark.** In characteristic 2 the doubling chain needs the value 2μ = 0, which is forbidden, so completeness fails as written. The inherited normal form and the expansion of f(a − b) are also exponential in general. Repair: flatten first (one variable per subterm, all coefficients ±1, degree ≤ 2). The result stands, polynomial-time and uniform in every characteristic. Found independently in two checks.
- **Source, Theorem B, last sentence.** "Not decidable in linear time" should be "not in P". Th_∃⁰(K) is NP-hard for every field, so d* = 3 for every infinite K if P ≠ NP.
- **Source, line size.** It improves from 8 to 7 by a different triple system on multiplication lines. (Also found in a companion note.)
- **BoundedDegreeConcurrenceUniversality §6.** "Non-Pappus is realisable over no field" is false in faithful line-scheme semantics, because an undeclared line imposes nothing. It needs a witness line. The same goes for anti-Fano.
- **RelativeConcurrenceWallEveryField Lemma 5.1 (number fields).** The extension step fails, e.g. for K = ℚ(2^{1/4}) with √2 ↦ −√2. Repair: use a primitive element of K. The conclusion stands.

No error was found in the Desargues forcing itself. Lemma 1.1 and the table of Lemma 1.2 were rechecked entry by entry.

## Prior art

- Incidence problems see only Th_∃⁰ of the fraction field: RelativeConcurrenceWallEveryField, at degree 4. Its field list is reused here, and the source package lowers it to degree 3.
- Specialisation for k(t) and existential closedness of ample fields in K((t)) (Pop; Bary-Soroker–Fehm Prop 2.1) are standard.
- The PAC statement follows the classical embedding lemma for PAC fields (Fried–Jarden). Our proof is self-contained.
- MacLane (1936) gave the 8₃ configuration requiring a cube root of unity. Von Staudt, Mnëv and Sturmfels gave configurations for every algebraic number, but with unbounded point-degree.
- H10 with parameters: Denef, Kim–Roush, Pheidas, Videla, Shlapentokh, Eisenträger, as surveyed by Koenigsmann (arXiv 1309.0441, opened).

## Open questions

1. Is Th_∃⁰(F_q(t)), and hence degree-3 realisability over F_q(t), decidable?
2. Is H10 undecidable over number fields that are not totally real, over ℚ^ab, and over ℚ^{ab,+}? There it is the same question as the degree-3 wall.
3. Th_∃⁰(ℚ((t))) without the constant t: decidable?
4. The exact complexity over ℚ_p and over ℚ^tr.
5. Does field-dependent behaviour survive with lines of exactly 3 points ((n₃) configurations)?

## Credits

Source: DesarguesForcingAndTheConcurrenceWallAtThree. Inputs: BoundedDegreeConcurrenceUniversality, RelativeConcurrenceWallEveryField. Cited: G. Desargues; S. MacLane; K. G. C. von Staudt; N. Mnëv; B. Sturmfels; J. Kahn; M. Bhargava and A. Burungale; S. Anscombe and A. Fehm; L. Bary-Soroker and A. Fehm; F. Pop; M. Fried, D. Haran and H. Völklein; M. Fried and M. Jarden; J. Ax, S. Kochen, Yu. Ershov; J. Denef; K. H. Kim and F. Roush; T. Pheidas; C. Videla; A. Shlapentokh; K. Eisenträger; J. Koenigsmann; P. Koiran; W. D. Brownawell; J. Kollár.
