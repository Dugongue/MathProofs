# Real lines on real hypersurfaces: topological universality, odd-degree existence, and ∃ℝ-completeness in even degree

**Status: informal written proofs, not independently audited.**

Hexagon 2612.00619 (D. Ganz) works over every infinite field, in particular over ℝ. This package records what that gives for *real* lines, and settles the complexity of deciding whether a real hypersurface contains a real line, as a function of the fixed degree d.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For every projective ℝ-scheme W there is a smooth real hypersurface X with F(X) ≅ W over ℝ. So the space of real lines F(X)(ℝ) is W(ℝ), and the real lines sweep an embedded W(ℝ) × ℝP¹ ⊂ X(ℝ). | PROVED (2612.00619 Thm 2.1 over ℝ) |
| 1.1 | Every compact smooth manifold M is diffeomorphic to F(X)(ℝ) for some smooth real hypersurface X whose Fano scheme F(X) is smooth and projective. | PROVED, given Nash–Tognoli in the projectively closed form of Akbulut–King and resolution over ℝ |
| 2 | Every real hypersurface of odd degree d in P^N with d ≤ 2N − 3 contains a real line, including singular ones. Even degree has no such statement: x₀^d + … + x_N^d has no real points. | PROVED from the Finashin–Kharlamov Euler number (2N−3)!! (arXiv:1112.3851), which is odd |
| 3 | Fix d. REAL-LINE_d asks, for a dense integer form of degree d in N + 1 variables with N part of the input, whether V(F) contains a real line. Then REAL-LINE_d is in P for d = 2 and for every odd d, and **∃ℝ-complete for every even d ≥ 4**. | PROVED (hardness from Schaefer's bounded-domain ETR) |
| 4 | With N fixed and d free, REAL-LINE is in P (Renegar). | PROVED |
| 5 | With the smoothness promise and sparse input, REAL-LINE is ∃ℝ-hard under randomised polynomial-time reductions. The hard instances have degree d = 2N + 1, which is odd but above the forcing range of row 2. | PROVED (sparse construction of the companion package, row 4) |
| Q1 | Smooth real quartics (dense input, N free): is deciding a real line ∃ℝ-hard? Row 3 uses very singular quartics (sums of squares). | OPEN |
| Q2 | For which (N, d) is every compact smooth manifold of dimension ≤ k realised as F(X)(ℝ) with X ⊂ P^N of degree d? | OPEN |

The dichotomy in row 3 is the real counterpart of the complex picture in ComplexityOfDetectingLinesOnSmoothHypersurfacesOverTheComplexNumbers. Over ℂ, every fixed degree is trivial, because lines are forced once d ≤ 2N − 3. Over ℝ, lines are forced only in odd degree (row 2). Even degree ≥ 4 already carries the full existential theory of the reals, through sums of squares.

## Prior art

- Finashin and Kharlamov (arXiv:1112.3851, *Abundance of real lines on real projective hypersurfaces*) prove that the signed count of real lines on a generic real hypersurface of degree 2N − 3 in P^N is (2N − 3)!!. Row 2 is the elementary mod-2 consequence for *every* real hypersurface of odd degree ≤ 2N − 3. For cubic surfaces it is classical (Schläfli, Segre). We did not find row 2 stated in this generality, but it is likely known to experts.
- ∃ℝ-completeness of feasibility on a bounded domain: M. Schaefer (2013, Lemma 3.9), as recorded in Schaefer–Cardinal–Miltzow, *The existential theory of the reals as a complexity class: a compendium* (arXiv:2407.18006, Thm 2.4).
- We found no complexity result on real lines of real hypersurfaces.

## Credits

D. Ganz (Hexagon 2612.00619); S. Finashin and V. Kharlamov; M. Schaefer, M. Schaefer and D. Štefankovič; J. Renegar (fixed-dimension decision for the reals); J. Nash, A. Tognoli, S. Akbulut and H. King (algebraic models of manifolds); H. Hironaka (resolution).
