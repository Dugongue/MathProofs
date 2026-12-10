# WhereMazurConjectureSurvives

Mazur's conjecture (M) says that the closure of X(ℚ) in X(ℝ) has finitely many connected components. Bhargava–Burungale (arXiv 2611.16130) proved that ℤ is Diophantine in ℚ. With that, (M) is false for affine varieties, and the companion package MazurConjectureFailsForSmoothProjectiveVarieties shows it is also false for smooth projective varieties.

This package maps the other side: the classes of varieties for which (M), or the stronger density form (D) "the closure is a union of components of X(ℝ)", is a theorem, and the shape any counterexample must have. The positive classes are:
- curves;
- connected algebraic groups and abelian varieties;
- homogeneous spaces of connected linear groups, with any stabiliser;
- varieties with finitely many orbits of a linear group (toric, flag, spherical);
- varieties with real or weak approximation, and rational or stably rational varieties;
- Brauer–Manin varieties: Châtelet surfaces, dP₄, two-quadric intersections, compactifications of homogeneous spaces with connected stabiliser;
- ℙ¹-bundles over elliptic curves;
- several kinds of surfaces.

We prove that (D) is a birational invariant of smooth projective varieties. We do not know whether (M) is. A counterexample can be uniruled (κ = −∞): X₀ × ℙ^m is one. But any variety with the fibred shape produced by the existence proof cannot be ℚ-unirational. On such a variety, rational curves and positive-rank elliptic curves lie in fibres, abelian images lie in finitely many fibres, and the variety violates (D). Under Colliot-Thélène's conjecture no rationally connected counterexample exists. Under Bombieri–Lang no counterexample of general type has dense points. Under both, a counterexample surface is K3, Enriques, bielliptic, properly elliptic, or a conic bundle over an elliptic curve with singular fibres.

Status: **written proof, not independently audited.**

## Results

| Statement | Status |
|---|---|
| (M) for curves | PROVED (Faltings, Mordell; observed by Mazur) |
| (M) for connected algebraic groups, abelian varieties, torsors with a point | PROVED |
| (D) for homogeneous spaces of connected linear groups, any stabiliser | PROVED |
| (M) for varieties with finitely many orbits of a connected linear group; (D) for smooth toric varieties | PROVED |
| (D) for varieties with real approximation; ℚ-rational and stably rational smooth projective varieties | PROVED |
| (D) for Brauer–Manin varieties (Mazur 1995): Châtelet surfaces, dP₄ with a point, intersections of two quadrics, compactifications of homogeneous spaces with connected stabiliser | PROVED, using the cited weak-approximation theorems |
| (D) is invariant under ℚ-birational maps of smooth projective varieties | PROVED |
| (M) is a birational invariant | OPEN |
| (D) for ℙ¹-bundles over elliptic curves and their birational models | PROVED |
| (M) for surfaces with non-dense points, or with a map to a curve of genus ≥ 2 | PROVED |
| (M) for surfaces of general type | CONDITIONAL on Bombieri–Lang |
| (D) for rationally connected varieties (cubic surfaces, dP₁, dP₂, conic bundles, Fano) | CONDITIONAL on Colliot-Thélène's conjecture; OPEN unconditionally |
| K3, Enriques, bielliptic, elliptic surfaces; conic bundles over elliptic curves with singular fibres | OPEN |
| Counterexamples with κ = −∞ and dense points exist in every dimension above the least dimension d₀ | PROVED, from the companion theorem |
| If f: X → ℙ¹ has f(X(ℚ)) infinite and nowhere dense, then X is not ℚ-unirational, curves of genus ≤ 1 with infinitely many points lie in fibres, abelian images lie in finitely many fibres, and (D) fails | PROVED |
| Mazur's Conjectures 2 and 3 and the semialgebraic-closure form | FALSE (Bhargava–Burungale + Mazur; smooth projective too) |
| Mazur's Conjecture 1 (density form) | FALSE (Colliot-Thélène–Skorobogatov–Swinnerton-Dyer 1997) |
| Mazur's non-archimedean local-Zariski-closure question at v = ∞ | FALSE (short proof) |
| Hindry–Silverman F.5.2 arithmetic Bombieri–Lang form used by Koenigsmann | FALSE (Koenigsmann's corollary + Bhargava–Burungale) |
| Special-set form in Koenigsmann's survey | FALSE if the survey's deduction holds; deduction not re-checked |
| Geometric Bombieri–Lang, Lang, Vojta, Campana | OPEN (no contradiction known) |
| Closure of A(ℚ) semialgebraic for abelian A | OPEN; equivalent to H⁰ = B(ℝ)⁰ for an abelian subvariety B |

## Open questions

1. Is (M) a birational invariant of smooth projective varieties?
2. What is the least dimension d₀ of a smooth projective counterexample? Is there a counterexample surface, necessarily of κ ∈ {0, 1} or a conic bundle over an elliptic curve under Bombieri–Lang and Colliot-Thélène's conjecture?
3. Does (M) hold unconditionally for ℚ-unirational varieties, for example cubic surfaces?
4. What is the Kodaira dimension of a minimal counterexample? Can it have κ ≥ 0?
5. Is the closure of A(ℚ) always algebraic (a finite union of cosets of B(ℝ)⁰)?

## Credits

B. Mazur (conjectures; the curves and Brauer–Manin observations); G. Cornelissen and K. Zahidi (math/0006140); M. Bhargava and A. Burungale (arXiv 2611.16130); B. Poonen; J.-L. Colliot-Thélène, A. N. Skorobogatov, P. Swinnerton-Dyer; J.-L. Colliot-Thélène, J.-J. Sansuc; P. Salberger; M. Borovoi; V. Platonov, A. Rapinchuk (real approximation); J. Koenigsmann (arXiv 1011.3424, 1309.0441); M. Hindry, J. Silverman; G. Faltings; S. Lang, H. Nishimura. Full statements and proofs are in Proof.md.
