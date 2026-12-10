# ExplicitSmoothProjectiveCounterexampleToMazur

**An explicit smooth projective counterexample to Mazur's conjecture on the topology of rational points, of dimension m + 3**

Let Φ(q, w_1, …, w_m) be any Diophantine definition of Z over Q. One exists by Bhargava–Burungale (arXiv:2611.16130), who give a quartic with at most r + 19 auxiliary variables, r unevaluated. From Φ we write down explicit equations of a projective variety 𝒵_Φ of dimension m + 3 and a morphism to P^1. The rational points of 𝒵_Φ map onto Z, up to the point ∞, and all of them are smooth points. Any resolution X_Φ of 𝒵_Φ is therefore a smooth projective geometrically integral variety whose real closure of rational points has infinitely many connected components (continuum many if Z is replaced by a Cantor-coded set).

The boundary is controlled by a single Châtelet surface bundle: Viray's explicit version of Poonen's family. It is pulled back along g = (s_0^2 + … + s_n^2)/s_0^2, whose indeterminacy locus has no real points. This costs relative dimension 2 in total instead of 2 per coordinate. Rational witnesses are made smooth by z^3 + z = Φ^2, using Fermat's descent.

The same device gives:

- a transfer of any dense affine counterexample V to a dense smooth projective one of dimension dim V + 2;
- lower bounds 3 (variety form) and 2 (dense form) on the dimension;
- an affirmative answer to Poonen's 2009 question that (n+2)-folds suffice for n-folds.

A computer-free substitute for Viray's family, y^2 + z^2 = x^4 + 5x^2 + 5x + 2 + λ^2(x^2 − 2)(3 − x^2), is proved by hand, at the cost of one extra dimension.

## Results

| Statement | Status |
|---|---|
| The quartic of [BB] is not explicit: r and the constant C_0 are not evaluated in the source. "Explicit" therefore means explicit in a given Φ. | PROVED (read at source) |
| Prop 2.2: the family y^2+z^2 = P̃ + λ^2 P_0, P̃ = x^4+5x^2+5x+2. The fibre over ∞ has no Q-point. Every fibre over Q is everywhere locally soluble. Fibres with 5 \| λ have dense Q-points. No machine computation. | PROVED |
| Lemma 2.4: one Châtelet bundle pulled back by g = N/s_0^2 kills every boundary rational point of P^n and keeps points over every interior rational point | PROVED |
| Thm 3.3: X_Φ smooth projective geometrically integral, dim m+3, explicit 𝒵_Φ, Z ⊆ f(X(Q)) ⊆ Z ∪ {∞}; infinitely many components (Mazur's Conj. 3 fails for smooth projective varieties, explicitly) | PROVED (uses [BB], [Vir09], [Isk71], [CTSSD87]; X is the output of any resolution algorithm) |
| Cor 3.4: Cantor-coded version, continuum many components, and some real component carrying continuum many | PROVED (which real component is not determined) |
| Remark 3.5: computer-free version, dim m+4 | PROVED |
| Thm 4.1: dense affine counterexample V gives dense smooth projective counterexample of dim V + 2 | PROVED |
| Cor 4.2: dense smooth projective counterexample of dim ≤ m + 2 | PROVED (existence; one Zariski closure is non-effective) |
| Prop 5.1/5.2: curves with infinitely many points are vertical; lower bounds 3 (variety form), 2 (dense form); density is automatic on fibred surfaces | PROVED |
| Thm 6.1: Poonen's Thm 1.3 with dim Y ≤ dim X + 2; deciding (n+2)-folds suffices for n-folds (Poonen 2009, §12 Question (i)) | PROVED; not found in print after a short search |
| Explicit dense smooth projective counterexample | OPEN (equivalent to an explicit dense affine one, by Thm 4.1) |
| Counterexample of dimension 2 (dense) or 3 (variety form) | OPEN |

Status line: written proof, not independently audited.

## Open questions

1. An explicit geometrically integral V/Q with V(Q) Zariski dense and a regular function with infinitely many values on V(Q), all in Z (or in another closed countable totally disconnected set).
2. Is there a smooth projective counterexample of dimension 2 (dense form) or 3 (variety form)?
3. Can the boundary be killed with relative dimension 1 instead of 2?

## Credits

- M. Bhargava, A. Burungale, arXiv:2611.16130: Z is Diophantine in Q, and the affine counterexample.
- B. Mazur (1992, 1995): the conjectures, and the implication from a Diophantine Z.
- G. Cornelissen, K. Zahidi (2000).
- B. Poonen, JEMS 2009 (arXiv:0712.1782): Châtelet bundles with one pointless fibre, Theorem 1.3, and the question answered in §6.
- B. Viray, arXiv:0908.4440: the explicit family used in §3.
- V. A. Iskovskikh (1971).
- J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer (1987): Hasse principle and weak approximation for Châtelet surfaces.
- J. Kollár, M. Mella (2017).
- H. Hironaka; O. Villamayor; E. Bierstone, P. Milman: resolution of singularities.
- Fermat: descent for x^4 + y^4 = z^2.
