# Mazur's conjecture fails for smooth projective varieties

Using the theorem of Bhargava–Burungale (arXiv 2611.16130) that ℤ is Diophantine in ℚ, together with Poonen's Theorem 1.3 in "Existence of rational points on smooth projective varieties" (JEMS 2009), we prove that Mazur's Conjecture 3 (the closure of X(ℚ) in X(ℝ) has finitely many connected components) fails in its most restrictive natural form. There is a smooth projective geometrically integral variety X over ℚ and a single connected component C of X(ℝ) such that X(ℚ) ∩ C is Zariski dense in X and the closure of X(ℚ) ∩ C has exactly continuum many connected components. A morphism h: X → ℙ¹ maps this closure onto a totally disconnected compact set containing a Cantor set. The same rational points have Cantor sets of limit points, with the same binary labels, at every prime p and adelically, and their p-adic closure is not a countable union of p-adic analytic submanifolds. The proof is an existence proof: it passes through Zariski closures of sets of rational points and gives no explicit X.

## Results

| Statement | Status |
|---|---|
| Poonen 2009, Thm 1.3, checked at source: for X projective over a number field and U ⊆ X open there are a regular projective Y and π: Y → X with π(Y(k)) = U(k) (Y not asserted integral; algorithmic) | input, verified |
| A computable bounded set S ⊂ ℚ whose limit set at every place v is a Cantor set i_v(𝒞), with common binary labels; S = g(Y(ℚ)) for a projective Y → ℙ¹ | PROVED (§§2–3) |
| Every projective Y: Y(ℚ) is covered by images of finitely many smooth projective geometrically integral X_j with X_j(ℚ) Zariski dense | PROVED (§4, non-effective) |
| **Thm A/B:** smooth projective geometrically integral X/ℚ, a real component C with X(ℚ) ∩ C Zariski dense, closure of X(ℚ) ∩ C (and of X(ℚ)) has exactly continuum many components; Mazur's Conjecture 3 fails for smooth projective varieties with dense rational points | PROVED |
| Same X: closure of X(ℚ) is not semialgebraic, not o-minimally definable, not a countable union of connected sets, not a finite union of components of X(ℝ) | PROVED |
| Local form: a point z with every neighbourhood Ω giving closure of X(ℚ) ∩ Ω with continuum many components | PROVED |
| p-adic form: for every p, the closure of X(ℚ) in X(ℚ_p) maps onto a set with empty interior containing a Cantor set, so it is not a countable union of p-adic analytic submanifolds | PROVED |
| Adelic form: the closure of X(ℚ) ∩ C in X(𝔸_ℚ) maps onto a set containing the diagonal Cantor set {(i_v(ε))_v} | PROVED |
| dim X ≥ 2 for any such counterexample | PROVED (curves: genus 0, 1, Faltings) |
| Explicit X via the fixed variety of Hexagon 2612.00539 (ℤ inside one R-equivalence class) | KILLED: ample canonical bundle, only one class controlled, and the coding {(nP, n²P)} is dense in the real torus E(ℝ)² by Weyl |
| Explicit X with dimension or degree bounds | OPEN |

Status: written proof, not independently audited.

## Open questions

1. An explicit X (equations, dimension, degree). The non-effective step is the Zariski closure of a set of rational points in the decomposition lemma.
2. The least dimension of a counterexample: is a surface possible? A threefold?
3. Can X be taken with X(ℚ) ∩ Ω Zariski dense for every open Ω meeting the closure (no "thin" part)?
4. Non-archimedean question of Cornelissen–Zahidi (Question 4.1 in math/0006140) for smooth projective X over ℚ.

## Credits

- B. Mazur (Exp. Math. 1 (1992); Astérisque 228 (1995)) formulated the conjectures and observed that Conjecture 3 implies ℤ is not Diophantine in ℚ.
- M. Bhargava and A. Burungale (arXiv 2611.16130) proved that ℤ is Diophantine in ℚ and state the affine-hypersurface counterexample to Conjecture 3.
- B. Poonen (J. Eur. Math. Soc. 11 (2009)) proved Theorem 1.3, the key input for projectivity; Poonen's 2025 account records the numbering of Mazur's conjectures.
- J.-L. Colliot-Thélène, A. N. Skorobogatov, P. Swinnerton-Dyer (Acta Arith. 79 (1997)) refuted Conjecture 1.
- G. Cornelissen and K. Zahidi (arXiv math/0006140) on the semialgebraic and non-archimedean forms.
- Matiyasevich, Davis, Putnam, Robinson (MRDP); Hironaka and Kollár (resolution); Faltings; Weyl.
- D. Ganz, Hexagon 2612.00539, for the fixed variety examined in §8.
- An earlier package in this collection (RationalSubringsAndMazur) stated the real and p-adic Cantor form assuming a different, claimed definition of ℤ in ℚ. This package rests on 2611.16130, completes the proofs, and adds the Zariski density of X(ℚ) ∩ C and the local, p-adic-analytic and adelic forms.
