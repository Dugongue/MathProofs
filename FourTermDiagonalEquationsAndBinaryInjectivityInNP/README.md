# Four-term diagonal equations with a variable exponent are in NP; injectivity of x^n + c y^n is in coNP

**Status: informal, not independently audited.**

**Label.** Given the 41 announced statements (Alpöge, Dec 2026; proofs not public). Used: statement 35 (`FourTermEquation.lean`) and, for the c = 3 picture only, statement 36 (`FueterPolyaExplicit.lean`). The derivations are proved. Lemmas 1–4 are unconditional.

## Question

The announced four-term statement bounds the height of every solution of

  c₁x₁^N + c₂x₂^N + c₃x₃^N + c₄x₄^N = 0   (N ≥ 7, N ≠ 8, no vanishing two-term subsum)

over every number field F by

  N·h(x) ≤ h(c⁻¹) + ack(13, 28)·Σ_{v bad for c} log Nv + ack(13, [F:ℚ] + 29)·(1 + log|D_F|).

Earlier packages (VariableExponentFourTermEquationsUnderAnnouncedBound, InjectiveDiagonalBinaryFormsOverNumberFields) drew decidability and injectivity thresholds from it. This package uses the new information in the constants: the Ackermann row is fixed (13), and the right-hand side is linear in the coefficient data. Where does that put these problems in the complexity hierarchy?

## Results

Notation. Over ℚ, size(c) is the total bit length of the numerators and denominators of c₁, …, c₄. A = ack(13, 28) and A′ = ack(13, 30) are fixed integers. FT_F is the problem: given c ∈ (F^×)⁴, is there an N ≥ 7, N ≠ 8, and x ∈ F⁴ with Σ cᵢxᵢ^N = 0 and no vanishing two-term subsum?

| # | Statement | Status |
|---|---|---|
| Reading | Statement 35 is linear in the data. Over ℚ: N·h(x) ≤ B(c) := h(c⁻¹) + A·log rad(∏ num·den cᵢ) + A′ ≤ (1 + A)·size(c) + A′. The conclusion does not depend on whether the Lean height is absolute or relative | proved (reading) |
| Lemma 1 | Over ℚ: a solution of height 0 is proportional to a vector in {0, ±1}⁴. Whether one exists depends only on the parity of N, so checking N = 9 and N = 10 settles it. A solution of positive height has h(x) ≥ log 2 | proved, unconditional |
| **Thm 1** | **FT_ℚ is in NP** (certificate: N ≤ B(c)/log 2 and a primitive integer vector with log max\|xᵢ\| ≤ B(c)/N, so of size O(size(c))). Its complement is in coNP. The number of projective solutions of positive height is a #P function. The full solution set can be listed in time 2^{O(size(c))} | proved, given 35 |
| Cor 1.1 | Generalised Fermat with a variable exponent: for a, b, c ∈ ℚ^× (input), "ax^N + by^N + cz^N = 0 for some N ≥ 7, N ≠ 8, with xyz ≠ 0 and no vanishing two-term subsum" is in NP. The same holds for x₁^N + x₂^N = x₃^N + x₄^N-type equal-sums problems with coefficients in the input | proved, given 35 |
| Lemma 2 | Over F = ℚ(θ), f the monic minimal polynomial of θ with coefficients ≤ H: an element of absolute height ≤ η has power-basis coordinates of bit length O(dη + d² log(dH)) | proved, unconditional |
| **Thm 2** | **For each fixed degree d, FT_F is in NP**, uniformly over all fields F of degree d given by a defining polynomial. With the degree in the input, the decision procedure runs in time 2^{poly(s)·ack(13, d+29)}. So the uniform problem is primitive recursive, inside the Grzegorczyk class E^{13}, and elementary on each fixed-degree slice. The method gives nothing better, because the row-13 Ackermann term is the only non-polynomial dependence | proved, given 35 (E^{13}: by the standard placement of ack(13, ·), cited) |
| Lemma 3 | Exceptions for x^n + c y^n over ℚ, n odd: it is non-injective if c ∈ {±2, ±1/2} (collision of height 0) or c is an n-th power in ℚ (it vanishes on the line x = −s y when c = s^n). Otherwise every collision is a solution of the four-term equation with coefficients (1, c, −1, −c), with no vanishing two-term subsum and positive height | proved, unconditional |
| **Thm 3** | **INJ = {(c, n): n odd ≥ 7, x^n + c y^n injective on ℚ²}, with c and n in binary, is in coNP.** Non-injectivity has a certificate of height ≤ B(c)/n, where B(c) = h(c) + A·log rad(ab) + A′ for c = a/b. Also **UINJ = {c : injective for every odd n ≥ 7}** is in coNP | proved, given 35 |
| Cor 3.1 | c = 3. For every odd n ≥ 7, injectivity of x^n + 3y^n on ℚ² is decided by a finite search through heights ≤ B(3)/n. It holds for all odd n ≥ T = (2^x)^[6](421) (statement 36). It fails for n = 1 and n = 3 (unconditional: 3³ + 3·(−2)³ = 3 = 0³ + 3·1³). Only n = 5 is outside the reach of the 41 statements | proved, given 35 and 36 (n = 1, 3 unconditional) |
| Consistency | Statement 36 is not a quantitative consequence of 35: the 35-threshold B(3)/log 2 > ack(13, 30)/log 2 exceeds T by more than any fixed tower. The two statements are consistent, and 36 adds information | proved |

## What is new

New here:
- the NP and coNP placements and the #P count (Theorems 1–3);
- the fixed-degree NP result, and the reason the field-uniform problem lands in E^{13} rather than NP (Theorem 2);
- the exception list including n-th powers (Lemma 3);
- the c = 3 decision picture (Cor 3.1).

Earlier packages had decidability and the thresholds. This one sharpens VariableExponentFourTermEquationsUnderAnnouncedBound (Theorem 2 there: decidable, solution set computable) to membership in NP. It also sharpens InjectiveDiagonalBinaryFormsOverNumberFields (Cor 5 there: injective beyond an explicit threshold) to a coNP decision procedure for every (c, n).

Unconditionally, for no single N ≥ 5 is it known whether x₁^N + x₂^N = x₃^N + x₄^N has a non-trivial solution. Injectivity of x^7 + 3y^7 on ℚ² is the open Friedman–Zagier–Poonen question.

## Open questions

- Is FT_ℚ NP-hard? Is INJ coNP-hard? (Upper bound: NP or coNP, given 35. No lower bound is known.)
- Is the field-uniform FT in NP? This would follow from any version of 35 whose constant is polynomial in [F:ℚ].
- n = 5, and N = 5, 6, 8 for the four-term equation. These are outside the announced statement.
- Five terms with a common variable exponent: not covered.

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (`FourTermEquation.lean`, `FueterPolyaExplicit.lean`). H. Friedman (question), D. Zagier (x^7 + 3y^7), B. Poonen (Bombieri–Lang ⇒ injective polynomials, 2010). E. Dobrowolski and P. Voutier (height lower bounds, cited by name, not opened). A. Grzegorczyk, D. Ritchie, A. Cobham, H. E. Rose (subrecursive hierarchy, cited by name, not opened). A. K. Lenstra, H. W. Lenstra Jr., L. Lovász; S. Landau (polynomial factoring over ℚ and number fields, cited by name).

Proofs: [Proof.md](Proof.md).
