# Mazur's conjectures on the topology of rational points: prior art and synthesis

Mazur conjectured in 1992 that for every variety X over ℚ the closure of X(ℚ) in X(ℝ) has finitely many connected components (his Conjecture 3). The conjecture fails as soon as ℤ is Diophantine in ℚ, an implication Mazur observed himself. Bhargava–Burungale (arXiv 2611.16130) proved that ℤ is Diophantine in ℚ and recorded the resulting counterexample on an affine hypersurface; Kozachinskiy–Pasten–Vidaux (arXiv 2611.17124) stated the same for a general variety.

We quote Mazur's three conjectures and Poonen's Theorem 1.3 (JEMS 2009) from source, and survey what is in print. The smooth projective form, with X(ℚ) Zariski dense, was not found stated anywhere. We give a short self-contained proof of it: one real component carries continuum many components of the closure of X(ℚ). The proof combines Bhargava–Burungale, Poonen's theorem, resolution of singularities and a Baire argument. We also answer Mazur's non-archimedean question (Cornelissen–Zahidi, Question 4.1) negatively over ℚ at every place.

Finally we merge three companion packages into one table, with an honest scope section: existence versus explicit, and what depends on Bhargava–Burungale. The companions are MazurConjectureFailsForSmoothProjectiveVarieties, ExplicitSmoothProjectiveCounterexampleToMazur and WhereMazurConjectureSurvives.

## Results

| Statement | Status |
|---|---|
| Exact statements of Mazur's Conjectures 1–3 (Astérisque 228, 1995; same numbering as 1992), Cornelissen–Zahidi Conj. 2.1, Remark 2.4, Question 4.1, and Poonen 2009 Thm 1.3. Poonen's Y is regular projective with π(Y(k)) = U(k) exactly, and is not asserted to be integral. | quoted at source |
| Conjecture 3 fails for an affine hypersurface | proved in Bhargava–Burungale 2611.16130 (remark after Cor. 1.2) |
| Conjecture 1 fails | proved in Colliot-Thélène–Skorobogatov–Swinnerton-Dyer (1997), §5 |
| Smooth projective form: no paper found that states it (survey of Bhargava–Burungale, Kozachinskiy–Pasten–Vidaux, Sun, Cornelissen–Zahidi, Poonen 2003/2009/2025, Mazur 1995, arXiv searches) | novelty verdict: new in print, low depth |
| **Thm A:** a smooth projective geometrically integral X/ℚ with X(ℚ) Zariski dense and a real component C such that the closure of X(ℚ) ∩ C has exactly continuum many components; Conjectures 2 and 3 and the semialgebraic form fail for smooth projective varieties | PROVED (existence), using Bhargava–Burungale |
| **Prop B, B′:** Mazur's non-archimedean question (Cornelissen–Zahidi Q. 4.1) has a negative answer over ℚ at v = ∞ and at every prime p, also for smooth projective X with dense points | PROVED, using Bhargava–Burungale |
| Synthesis table of 25 statements from the four packages: explicit smooth projective X of dimension m+3; dense form in dimension ≤ m+2; lower bounds 2 (dense) and 3 (not dense); classes where finiteness holds; a Bombieri–Lang form refuted; conditional surface classification | see Proof.md §4 |

Status: written proof, not independently audited.

## Scope

- The smooth projective counterexamples with dense rational points are pure existence: they use Zariski closures of sets of rational points.
- The explicit counterexample is explicit relative to a given Diophantine definition of ℤ. The definition of Bhargava–Burungale has unevaluated constants, and the explicit X does not have dense rational points.
- All negative results use Bhargava–Burungale. The positive classes do not.

## Open questions

1. What is the least dimension of a counterexample with dense points (between 2 and m+2)? And without density (between 3 and m+3)?
2. Is there an explicit counterexample with dense rational points?
3. Is finiteness of components a birational invariant of smooth projective varieties?
4. Does it hold unconditionally for unirational varieties such as cubic surfaces?
5. Is the closure of A(ℚ) in A(ℝ) a finite union of cosets of B(ℝ)⁰ for every abelian variety A?

## Credits

- B. Mazur: the conjectures, and the implication from a Diophantine definition of ℤ.
- M. Bhargava and A. Burungale (arXiv 2611.16130): ℤ is Diophantine in ℚ; the affine counterexample.
- A. Kozachinskiy, H. Pasten, X. Vidaux (arXiv 2611.17124).
- B. Poonen: JEMS 2009, Theorem 1.3; JAMS 2003 (arXiv math/0306277); the 2025 note on Mazur's work.
- G. Cornelissen and K. Zahidi (arXiv math/0006140).
- J.-L. Colliot-Thélène, A. N. Skorobogatov, P. Swinnerton-Dyer (Acta Arith. 79, 1997).
- J. Koenigsmann (arXiv 1011.3424).
- B. Viray (arXiv 0908.4440).
- H. Hironaka (resolution of singularities).
- Z.-W. Sun (arXiv 2611.14605).
