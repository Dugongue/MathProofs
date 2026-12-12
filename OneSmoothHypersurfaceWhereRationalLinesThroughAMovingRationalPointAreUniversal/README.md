# One smooth hypersurface where rational lines through a moving rational point are universal

**Status: written proof, not independently audited.** Both theorems are short combinations of earlier results. The novelty is modest; see the score.

## Summary

**Theorem 1 (one hypersurface, one moving mark, degree one).** For every number field K there are:
- a smooth hypersurface H ⊂ ℙ^N_K;
- a closed immersion p: ℙ¹ → H;

such that for every c.e. set W_e,

  W_e = {n ∈ ℕ : some K-line of H passes through p(⟨e, n⟩)},

where ⟨·,·⟩ is a fixed polynomial pairing. In particular, "is there a K-rational line on H through this K-rational point of the curve p(ℙ¹)?" is c.e.-complete on one fixed smooth hypersurface. The marks p(m) have coordinates polynomial in m.

For K = ℚ this is unconditional, by (★) 2611.16130. For general K it uses BB 2612.08971 with abc_K (Alpöge statements 5/6).

Over ℂ, ℝ and 𝔽_q the same question on any fixed H is decidable: the set of points lying on a line is constructible, semialgebraic or finite.

**Theorem 2 (scroll equivalence of lines).** There is a smooth hypersurface X/ℚ with Fano scheme F(X) ≅ Y, the variety of Hexagon 2612.00539 Theorem A. Call two K-lines on X directly scroll-equivalent if they are two members of one K-family of lines parametrised by ℙ¹_K. In geometric terms, the family sweeps a rational scroll, possibly degenerate, contained in X. Take the generated equivalence relation. Then:
- (a) on computable ℚ-lines of X, scroll equivalence realises every c.e. equivalence relation under computable reductions, and this holds over every field K ⊇ ℚ;
- (b) over every K ⊇ ℚ, the scroll class of one fixed ℚ-line ℓ_a cuts out {(ℓ_{nP}, ℓ_{n²P}) : n ∈ ℤ} on a fixed family of lines. So (K, scroll class) positive-existentially interprets (ℤ, +, ×);
- (c) over ℂ and ℝ, the expanded field has the quantifier table of 2612.00539: Σ⁰₂ for one block, then Σ⁰_{s+1} over ℂ and Σ¹_{s−1} over ℝ.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Theorem 1 over ℚ | PROVED, using (★) |
| 1′ | Theorem 1 over every number field K | PROVED, using (★) for K: BB 2612.08971 with abc_K |
| 1″ | Decidable over ℂ, ℝ, 𝔽_q for every fixed H | PROVED (elementary) |
| 2 | Scroll equivalence on lines of one smooth hypersurface over ℚ: universal ceer, arithmetic interpreted over every K ⊇ ℚ | PROVED (transport of 2612.00539 Thm A through 2612.00619 Thm 2.1) |

## Which Top-20 items it combines
- #6, the moving-point form of lines universality (a65f333, Thm 3).
- #10, fixed-object universality.
- #8, R-equivalence on one fixed variety (2612.00539).
- (★), and Poonen's Châtelet-bundle compactification.

## Honest assessment and score

Theorem 1 is the degree-one, one-mark analogue of 2612.00619, Theorem "rational points and local tests on a fixed target": conics through two moving marks, c.e.-complete on one target. That paper also proves c.e.-completeness of line-chain connectivity of marks on one hypersurface. So the phenomenon is known; what is new is:
- the single mark;
- lines through a point;
- uniformity over every number field, using Poonen's bundle in place of the sum-of-squares ball, which fails over totally imaginary K.

Theorem 2 is a transport.

**Self-score: 5.**

Prior-art search: "lines through a point hypersurface undecidable", "rational lines through rational point fixed hypersurface computably enumerable" (arXiv and web). Nothing beyond the Ganz papers was found.

## Open questions
1. Degree threshold. For d ≤ N − 1, the lines through p ∈ X form a complete intersection of type (2, …, d) in ℙ^{N−2}. Is there a smooth Fano hypersurface (d ≤ N) on which the moving-point line problem is undecidable? For d = 2 it is decidable (Hasse–Minkowski). If d(d+1)/2 > N, the generic Λ_p is of general type, and uniform Bombieri–Lang (Alpöge) constrains it.
2. Does Theorem 2 hold with "line chains through a moving point" in place of scrolls?

## Credits
- D. Ganz, Hexagon 2612.00619 and 2612.00539.
- B. Poonen, "Existence of rational points on smooth projective varieties" (JEMS 2009; arXiv 0712.1782), Prop. 7.2.
- B. Viray, arXiv 0908.4440, for an explicit version over ℚ.
- M. Bhargava and A. Burungale, arXiv 2611.16130 and 2612.08971.
- Davis–Putnam–Robinson–Matiyasevich.
