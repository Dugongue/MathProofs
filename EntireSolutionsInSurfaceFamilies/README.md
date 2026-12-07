# Entire solutions in families of affine surfaces

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem over the ring O(C) of entire functions (coefficients in Q̄[z]) is decidable for systems whose solution varieties are spray-fibred (Oka), and in fibre dimension one (repository packages EntireSolutionsInSprayFibredFamilies, UnconditionalPolynomialSectionsOfCurveFamilies). Fibre dimension two contains surfaces that are neither Oka nor hyperbolic. Which of them can be decided, and what exactly is left?

Answer. A large decidable class. It covers arrangement complements, A¹- and C*-fibred surfaces with classical multiplicities or with a hyperbolic orbifold base, and P² minus a smooth conic and a line. P² minus a smooth cubic is decidable conditionally on a family version of a 2026 preprint. The residual class is listed exactly. Its core is hyperbolic fibres varying along a base that has transcendental sections.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | P² minus 4 general lines has κ̄ = 2 and is not M_{0,5}, which is P² minus 6 lines (the complete quadrilateral) | proved (elementary) |
| 1.2 | P² minus any Galois-stable arrangement of ≥ 3 spanning lines is a closed subvariety of a twisted torus, hence decidable | proved, via the repository torus package |
| Thm 2.2 | A¹- or C*-fibred generic fibre, with the fibration defined over C(z) (automatic for κ̄ = 1 by Kawamata, and for κ̄ = −∞ with non-trivial Makar-Limanov invariant), classical multiplicities, principality (P): decidable | proved (a bounded-degree uniformity lemma is sketched) |
| Thm 2.3 | Same fibrations with a hyperbolic Campana base: three split points with Σ 1/μ < 1. Base sections are rational of computable degree (Nevanlinna's totally ramified values plus Riemann–Hurwitz), so the problem is decidable | proved (same sketch) |
| 3.1 | P² minus a smooth conic and a transversal line: a C*-fibration whose one degenerate fibre is reduced. Solvable iff local germs exist at the finitely many bad points | proved |
| Thm 3.3 | P² minus a smooth cubic: equivalent to representing ∏(z−b)^{k_b} by a smooth ternary cubic form over O(C). Local–global principle and decidability hold **conditional on (X1)**, a family version of Xie's ellipticity theorem for {F = 1} (arXiv 2608.02413, preprint) | conditional |
| 3.4 | κ̄ = 2: decidable conditional on a function-field Lang–Vojta statement for holomorphic sections (H_LGT) | conditional |
| §4 | Residual class in fibre dimension two, listed in six items | open |

## Known vs new

Known and cited: Green's theorem on P² minus four lines; the Miyanishi–Sugie–Fujita characterisation of κ̄ = −∞; Kawamata's C*-fibration theorem for κ̄ = 1; Nevanlinna's ramification theorem; Buzzard–Lu dominability of P² minus a smooth cubic; Xie's ellipticity of cubic complements (preprint, not checked here). The open problem "is P² minus a smooth cubic Oka?" is listed as open in Forstnerič's survey of Oka theory. Xie's preprint claims to settle it; we have not verified that claim. New here, as far as we found: the reductions and decidability statements, and the reformulation of the cubic case as representation by a cubic form. Hilbert's tenth problem over O(C) remains open.

## Open questions

1. Prove (X1). One route: check that Xie's construction from the 27 lines is holomorphic in families over discs of smooth cubics. If (X1) holds, P² minus a smooth cubic leaves the residual list.
2. Non-classical lifting sets on non-hyperbolic Campana bases. The rational half needs a truncated second main theorem over function fields with moving targets.
3. Fujita's κ̄ = 0 list: does every type that is not toric and not P² minus a cubic carry a K-rational C*-fibration?
4. Twisted products C × H, with H a hyperbolic curve, twisted over a base with transcendental sections. These are the simplest instance of the residual mechanism.

## Credits

M. Green; M. Miyanishi, T. Sugie, T. Fujita; Y. Kawamata; L. Makar-Limanov; R. Nevanlinna; G. Buzzard and S. Lu; S.-Y. Xie; F. Forstnerič; J. Noguchi; K. Yamanoi; M. H. Gizatullin; I. Arzhantsev, H. Flenner, S. Kaliman, F. Kutzschebauch, M. Zaidenberg (flexible varieties). Builds on the repository packages EntireSolutionsInSprayFibredFamilies, EntirePointsOnSubvarietiesOfTwistedTori, UnconditionalPolynomialSectionsOfCurveFamilies and LocalGlobalPrincipleAlongFibredTowers.

Proofs: [Proof.md](Proof.md).
