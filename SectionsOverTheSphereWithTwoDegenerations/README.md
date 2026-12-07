# SectionsOverTheSphereWithTwoDegenerations

**Status: written proof, not independently audited.** Uses cited singularity theory (inherited from `ContinuousSectionsOverCurves`), Teichmüller theory, and cited algorithms for quasiconvex subgroups of hyperbolic groups.

## Question

Take a complex algebraic family f : V → P¹ defined over Q̄. Does it have a continuous section? Earlier folders settled:
- non-compact bases;
- abelian fibre groups;
- P¹ with one degenerate fibre.

With two degenerate fibres, the problem becomes a *twisted conjugacy problem between cosets* in the fundamental group of the fibre. Its decidability was open even for free fibre groups.

## Results

| Claim | Status |
|---|---|
| **Theorem 1.** Relative dimension one (generic fibre a smooth curve), at most two atypical values: existence of a continuous section over P¹ is **decidable** | PROVED (given cited inputs) |
| **Proposition 2.** Over C* = P¹ ∖ {two points}, a locally trivial algebraic family of curves of hyperbolic type is isotrivial; its monodromy has finite order in Out(π₁) (Teichmüller + Riemann extension + Liouville) | PROVED |
| **Theorem 3.** For N free or a closed surface group and λ acting by an automorphism of finite outer order, it is decidable whether two finitely generated subgroups of N ⋊ ⟨λ⟩ contain degree-one elements that are conjugate. This is twisted coset conjugacy for periodic automorphisms | PROVED (given cited hyperbolic-group algorithms) |
| Lemma (Step 4) | If Q′ ∩ γQγ^{-1} contains an element of infinite order, then the double coset Q′γQ contains an element of length ≤ 2δ + 2ε. This bound for quasiconvex Q, Q′ is proved in the text |
| Genus ≥ 1 bases with degenerations; P¹ with ≥ 3 degenerations; non-periodic monodromy (higher relative dimension) | OPEN |

## Method

1. The coupling criterion over P¹ ∖ {0, ∞} reduces existence of a section to this question: is a degree-one element of one Milnor-tube subgroup conjugate to a degree-one element of another?
2. In relative dimension one, the family over C* is isotrivial. Lift its classifying map to the Bers-bounded Teichmüller space over C minus a discrete set; it is constant. So the monodromy φ is periodic.
3. Periodicity gives a central element z = λ^m c^{-1}. The quotient Γ = G/⟨z⟩ is virtually free or virtually a surface group, so it is hyperbolic and every finitely generated subgroup is quasiconvex.
4. Degree-one elements of a subgroup lift uniquely from Γ. They are cut out by a homomorphism to Z/M, computed from the relators of the image subgroup.
5. Infinite-order solutions occur at boundedly short double-coset representatives. For each such representative, intersect the two subgroups and solve a linear problem over Z. Torsion solutions are finitely many conjugacy checks.

## Open questions

1. Families over P¹ with three or more degenerate fibres, or over higher-genus bases: twisted equations with coset constraints in free or surface groups, with non-periodic (possibly pseudo-Anosov) monodromy.
2. Twisted coset conjugacy for arbitrary automorphisms of free groups.
3. An undecidable encoding via Mihailova subgroups in higher relative dimension.

## Credits

- Earlier folders of this repository: `ContinuousSectionsOverCurves`, `SectionsOverTheSphereWithOneDegeneration`.
- Bers (embedding of Teichmüller space).
- Papasoglu (computing δ).
- I. Kapovich (detecting quasiconvexity).
- Kharlampovich, Miasnikov, Weil (Stallings graphs for quasi-convex subgroups, J. Algebra 2017).
- arXiv 1609.07924 (intersections of conjugate subgroups).
- Bridson–Haefliger (torsion and conjugacy in hyperbolic groups).
- Bogopolski, Martino, Maslakova, Ventura (twisted conjugacy in free groups).
- Singularity-theory inputs as in `ContinuousSectionsOverCurves`.

No priority is claimed for the isotriviality argument, which is classical in spirit. Light searches (2026-12-07) found no treatment of the decidability of continuous sections of algebraic families over P¹.

See [Proof.md](Proof.md).
