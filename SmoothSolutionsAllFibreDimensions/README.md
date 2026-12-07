# Smooth solutions in one complex variable: all fibre dimensions

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem over C^∞(C) (smooth complex-valued functions of one complex variable, with the constant z). The package SmoothSectionsHolomorphicGermCriterion proved that the holomorphic-germ criterion (HG) is necessary and decidable, and reduced sufficiency to a stratified smoothing statement (Lemma R). SmoothSolutionsFibreDimensionOne proved Lemma R when the generic fibre has dimension ≤ 1. This package removes the dimension restriction.

## Results

| # | Statement | Status |
|---|---|---|
| Cor. 1.2 | Finitely many algebraic curves in V give holomorphic sections through every connected component of every regular fibre | proved |
| Lemma 1.3 | There is an algebraic subfamily W ⊂ V of fibre dimension ≤ 1, containing given curves, meeting each component of each generic regular fibre in a non-empty connected set | proved (cites EGA IV §9.7) |
| Thm 1 | Lemma R (existence form) holds in every fibre dimension | proved |
| Thm 2 | For every system over Q̄[z]: solvable in C^∞(C) ⇔ (HG). Hence H10 over C^∞(C) with the constant z is decidable | proved (with the cited packages) |

Method. Instead of smoothing across chains of strata in V, replace the continuous section by one of an auxiliary curve-fibred subfamily W ⊂ V. W is the spread-out of a Galois-stable connected configuration of curves in the geometric generic fibre, so that inside each connected component of a generic fibre of V, W is connected; continuous sections over the base (which retracts onto collars of the holes plus a tree of arcs) can therefore be chosen in W. The finitely many new bad points of W are cut out as extra holes and filled with holomorphic sections of W taken from a covering family of algebraic curves. The fibre-dimension-one smoothing then applies to W.

## Open questions

- Real-analytic solutions: is (HG) for one horizontal irreducible component sufficient for C^ω when the generic fibre is singular?
- C^k for finite k ≥ 1.
- An explicit complexity bound for the decision procedure.

## Credits

R. Thom and J. Mather (isotopy lemmas), A. Grothendieck and J. Dieudonné (EGA IV, constructibility of connectedness of fibres), D. Mumford (curves through points of a variety), M. Artin (approximation), H. Whitney. Builds on the repository packages SmoothSectionsHolomorphicGermCriterion, SmoothSolutionsFibreDimensionOne and ContinuousComplexFunctionsOneVariable. Related general smoothing results for maps into triangulable singular targets exist (arXiv:1805.10834); no priority is claimed for the reduction technique.

Proofs: [Proof.md](Proof.md).
