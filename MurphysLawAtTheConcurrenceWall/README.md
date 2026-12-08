# Murphy's law at the concurrence wall: one non-constructive incidence per equation

**Status: informal, not independently audited.** Written proofs in `Proof.md`. No
computation used as proof. §4 rests on our own unaudited package SchemeOfLinesSharpBounds
and, for one impossibility range, on an unrefereed corollary of C. Yu.

The concurrence dichotomy (f85aaa9, aa09927) is about decidability. This note asks the
scheme-theoretic question: which schemes occur as realisation spaces on each side of the
wall, and how many concurrences are needed to encode a given scheme?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Exact Murphy's law.** For f_1, …, f_m ∈ Z[t], the explicit von Staudt ruler program with m assertions has realisation functor isomorphic to PGL_3 × Spec Z[t]/(f_1, …, f_m) over every ring. With no assertion it is PGL_3 × A^n. Each equation costs exactly one non-constructive incidence. | proved |
| 2 | Every affine Z-scheme of finite presentation with m equations is, up to PGL_3, the realisation scheme of an m-assertion program. Projective schemes are covered locally. | proved |
| 3 | **No Murphy below the wall.** Assertion-free programs, programs with only residually linear conic steps, and matroids with generator number ≤ 2 have smooth (in the matroid case also irreducible) realisation spaces. Every singular germ needs a three-generator step. | proved (from companions) |
| 4 | **Lower bound.** If a program with c assertions has a realisation germ ≅ (germ of W at p) × smooth, then c ≥ ε(W,p), the minimal number of equations of the germ. So max_p ε ≤ c(W) ≤ (equations in a presentation). For example the coordinate cross in A³ needs exactly 3 concurrences, and no fixed number suffices for all schemes. | proved |
| 5 | **Schemes of lines.** Every germ of F_1(X) for X a smooth degree-d hypersurface has concurrence demand ≤ d − 3, and this is attained. So a scheme realised as a scheme of lines (every projective scheme is one, arXiv:2612.00619) needs hypersurface degree ≥ 3 + max_p ε. Quartics give demand exactly 1 at singular points. The Fermat quartic threefold (N,d) = (4,4) is the first smooth hypersurface whose F_1 needs a concurrence through non-reducedness, and non-reduced F_1 occurs exactly for d ≥ N ≥ 4. | reformulation of Theorems A, B of SchemeOfLinesSharpBounds (unaudited; Yu's corollary unrefereed) |

## Answers to the guiding questions

- *Does every scheme arise at concurrence degree three?* Yes, and exactly: every affine
  scheme of finite presentation over Z arises, up to PGL_3, with three-generator steps.
  Nothing singular arises with two.
- *Minimal concurrence needed for a given scheme?* Between the maximal local equation
  count ε and the global equation count. It is unbounded over all schemes.
- *Non-reduced F_1 on the scale:* demand ≥ 1 always, exactly 1 for quartics. It first
  occurs at (4,4).

## Open questions

1. Is c(W) = max_p ε(O_{W,p}) for every affine W, or can the global count be strictly
   larger (an analogue of set-theoretic versus ideal-theoretic complete intersections)?
2. Matroid model: the same counts with all non-incidences enforced, and smooth equivalence
   in place of isomorphism (compare Lee–Vakil).
3. Projective schemes as exact realisation schemes: is there a projective incidence model
   whose realisation schemes include all projective schemes, with the same count?

## Credits

Extends RealisabilityRecognitionDichotomy (f85aaa9) and ConcurrenceDegreeMasterTheorem
(aa09927); uses ModularCutConcurrenceWallInEveryRank (5e724bc), CurvedIncidenceWallAtTwo
(893b336) and SchemeOfLinesSharpBounds (1e039be). Cited: hexagon arXiv:2612.00619 (every
projective scheme is a scheme of lines); C. Yu, arXiv:2610.38812, Cor. 6.4; Mnëv;
Lafforgue; Lee–Vakil (arXiv:1202.3934); Vakil (math/0411469).

Co-Authored-By: Claude Opus 5.5 &lt;noreply@anthropic.com&gt;
