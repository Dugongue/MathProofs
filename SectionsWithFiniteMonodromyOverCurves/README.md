# Continuous sections of curve families with finite monodromy

**Status: written proof, not independently audited.** It inherits the singularity-theory inputs of the folder
`ContinuousSectionsOverCurves` and quotes the Dahmani–Guirardel algorithm for equations in hyperbolic groups.

Question: given a morphism f : V → S from a complex algebraic variety to a curve, with fibres of dimension one, does
f have a continuous section? Earlier folders decided this over P¹ with at most two degenerate fibres. Here the
number of degenerate fibres and the genus of the base are arbitrary, as long as the monodromy acting on the fibre's
fundamental group is finite.

## Results

| statement | status |
|---|---|
| Thm 1: section existence is decidable for every family of relative dimension one whose non-abelian fibre components have finite monodromy in Out(π₁), over any base curve and with any number of degenerate fibres | PROVED (written), given the cited inputs |
| Lemma 4: finiteness of the monodromy is decidable, so the algorithm runs on every family and either answers or reports infinite monodromy | PROVED (written) |
| Prop 3: if the universal cover of the base minus the atypical values is C (P¹ with ≤ 2 degenerations, or an elliptic base without degenerations), the monodromy is finite | PROVED (written; Teichmüller + Liouville) |
| Cor 2: decidable over an elliptic base without degenerations; recovers the two-degeneration case over P¹ | PROVED (written) |
| Lemma B: in general (any monodromy) the section problem is one equation in Ĝ = π₁(total space)/C(π₁ fibre) ≤ Aut(π₁ fibre), with unknowns in fixed cosets of the fibre group and in tube cosets | PROVED (written) |
| Mihailova encodings through the base directions (π₁ of the total space contains F₂ × F₂ when the base group is free) | KILLED for finite monodromy: the problem never sees the centraliser of the fibre group |

## Method

Write the section condition as ∏[x_j, y_j]∏λ_b = 1 with all projections to the base group fixed and λ_b in
N-conjugates of tube cosets. Divide the total-space group by the centraliser of the fibre group N. The quotient is a
subgroup of Aut(N); the quotient map is injective on each coset of N, and the equation's value lies in N, so nothing
is lost. With finite monodromy the quotient is virtually free or virtually a surface group, and every constraint is
a coset of a quasiconvex subgroup, so the Dahmani–Guirardel algorithm decides the equation.

## Open questions

1. Infinite monodromy in relative dimension one (P¹ with ≥ 3 degenerations, genus ≥ 1 with degenerations, Kodaira
   fibrations): decide one equation in a group Ĝ = extension of a free or surface group N by an infinite subgroup of
   Out(N), with unknowns constrained to cosets of N. Is this decidable when Ĝ is hyperbolic (convex cocompact
   pseudo-Anosov monodromy)?
2. Undecidability in higher relative dimension (fibre group F₂ × F₂) via Mihailova subgroups realised as tube
   subgroups.

## Credits

F. Dahmani and V. Guirardel (equations with rational constraints in virtually free and hyperbolic groups);
L. Ciobanu and M. Elder (survey of these statements); P. Papasoglu (computing hyperbolicity constants);
L. Bers, S. Kerckhoff, M. Culler, B. Zimmermann (Teichmüller theory, finite subgroups); B. Farb and L. Mosher
(convex cocompact subgroups); K. A. Mihailova. Earlier folders: `ContinuousSectionsOverCurves`,
`SectionsOverTheSphereWithOneDegeneration`, `SectionsOverTheSphereWithTwoDegenerations`. No novelty is claimed for
the group-theoretic inputs; the reduction (Lemma B) and Theorem 1 were not found in the literature in light searches.

Full proofs: [Proof.md](Proof.md).
