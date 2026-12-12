# Extension into aspherical targets is not determined by homology cobordism type

Status: informal, not independently audited. Full proofs in `Proof.md`. Self-score: 6/10.

## Summary

Hexagon 2612.00484 (Top-20 item 7) proves that, for a simply connected or nilpotent finite target Y, the first undecidable dimension of the map-extension problem is read off the rational minimal model: it is d₀(Y) + 1, the degree of the first relation among cohomology indecomposables. Its Theorem F needs Y nilpotent. This package shows that the hypothesis cannot be dropped, and that no invariant of homology cobordism, cohomology ring, Massey products or Malcev completion of π₁ determines the cutoff once the target is aspherical but not nilpotent.

The engine is an exact dictionary. For a finite aspherical target Y = K(G, 1), extension from finite pairs is the Diophantine problem of G with constants. Item 19 (fixed universal commutator systems in every non-virtually-abelian nilpotent group) then makes every non-toral nilmanifold strongly universal on one fixed two-dimensional pair. On the other side, hyperbolic groups and right-angled Artin groups have decidable equations, so extension into closed hyperbolic manifolds and into Salvetti complexes is decidable in every dimension. Myers' theorem supplies a closed hyperbolic 3-manifold homology cobordant to the Heisenberg nilmanifold. The two targets share every invariant just listed, and their extension problems lie at opposite ends.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Dictionary.** For a finite connected aspherical complex Y with G = π₁Y, EXT(Y) on finite pairs is computably equivalent to the Diophantine problem DP(G) (finite systems of equations with constants), in both directions. Every DP(G) instance comes from a pair (X, A) with dim X = 2 and A a wedge of circles | PROVED (elementary obstruction theory) |
| Thm 2 | **Nilmanifold targets.** Let N be a compact nilmanifold. If N is a torus, EXT(N) is decidable in every dimension. Otherwise there are one fixed 2-dimensional pair (X*, A*), A* a wedge of circles, and boundary maps f_{e,n}: A* → N, varying only by degrees e and n on two circles, with f_{e,n} extendable ⟺ n ∈ W_e. Hence "the set of extendable degrees is finite / cofinite / decidable / Turing-complete" is Σ⁰₂- / Σ⁰₃- / Σ⁰₃- / Σ⁰₄-complete | PROVED modulo FixedSystemUniversalityInNilpotentGroups Thm 3.1 (item 19) |
| Thm 3 | **Decidable aspherical targets.** EXT(Y) is decidable in every dimension when π₁Y is hyperbolic (closed hyperbolic manifolds, closed surfaces of genus ≥ 2) or a right-angled Artin group (Salvetti complexes) | PROVED modulo Rips–Sela / Dahmani–Guirardel and Diekert–Muscholl |
| **Cor 4** | There is a closed hyperbolic 3-manifold M homology cobordant to the Heisenberg nilmanifold N_H. M and N_H have isomorphic integral cohomology rings, matching Massey products and isomorphic Malcev completions of π₁. Yet EXT(N_H) is strongly universal on one fixed 2-dimensional pair, and EXT(M) is decidable in every dimension | PROVED modulo Myers 1983, Stallings 1965 and Thms 2, 3 |
| Cor 5 | The rational prediction of Theorem F of 2612.00484 fails for non-nilpotent targets. Closed surfaces of genus ≥ 2 have their first cohomology relation in degree 2, but extension into them is decidable. In the other direction, for the closely related relative problem: lifting through a fixed map into the configuration space of four points (rationally a circle, so no relation at all) is Σ⁰₁-complete. The absolute extension problem for that target is OPEN (Prop 6(a)) | PROVED |
| Prop 6 | **Configuration space of four points.** Y₄ = UConf₄(ℂ) = K(B₄, 1), rationally S¹. (a) EXT(Y₄) ≡ DP(B₄), which is OPEN. (b) The commutator interface of item 19 is empty in B₄: no two braids have a nontrivial central commutator. (c) Based lifting through one fixed map j: ⋁S¹ → Y₄ is Σ⁰₁-complete. It is also a relative extension problem into the fixed pair (Cyl(j), ⋁S¹). With power-marked loops the answer sets are cosets (item 9 caveat) | (a) OPEN; (b), (c) PROVED modulo Birman–Lubotzky–McCarthy and item 9 |
| Prop 7 | Same split for the Salvetti complex S(C₅): EXT is decidable in every dimension (Thm 3), but based lifting through a fixed map ⋁S¹ → S(C₅) is Σ⁰₁-complete (Kazachkov) | PROVED |

## Which Top-20 items are combined

- Item 7 (map-extension cutoff; Theorem F for nilpotent targets): the scope is tested and shown sharp.
- Item 19 (fixed universal commutator systems in nilpotent groups): it becomes a fixed-pair statement in topology.
- Item 9 (B₄ membership, coset caveat): it becomes a lifting problem in Conf₄(ℂ).
- Item 10 (fixed-object universality and index sets): Thm 2 is a new fixed-object instance with exact index sets.
- Item 13 (algorithmic topology): a homology cobordism separates decidable from universal.

## What is new

- Thm 2 in its fixed-pair, varying-degree form, for every non-toral nilmanifold. Theorem F(1)(b) of 2612.00484 fixes the boundary map and varies X.
- Cor 4 and Cor 5. Nothing in the minimal-model data that Theorem F reads can predict the cutoff for aspherical targets. A hyperbolic and a nilpotent 3-manifold with the same nilpotent tower lie at opposite ends.
- Prop 6(b) and Prop 7: equations and membership come apart on the same target.

The dictionary in Thm 1 is folklore (2612.00484 §bey uses it for Sol lattices and O⁺ ⋊ O^×). The decidability inputs of Thm 3 are classical.

## Prior art

| Item | Source |
|---|---|
| Rational cutoff for simply connected and nilpotent targets; extension into some solvable aspherical targets contains open DP questions | Hexagon 2612.00484 (D. Ganz), Thms E, F, §bey remarks |
| Equations with constants in torsion-free hyperbolic groups decidable; all hyperbolic groups | Rips–Sela, Invent. Math. 120 (1995); Dahmani–Guirardel, J. Topol. 3 (2010) |
| Equations with constants in graph groups decidable | Diekert–Muscholl, IJAC 16 (2006) |
| Every closed oriented 3-manifold is homology cobordant to a hyperbolic one | R. Myers, Trans. AMS 278 (1983) |
| Homology equivalences induce isomorphisms of all nilpotent quotients | J. Stallings, J. Algebra 2 (1965) |
| Solvable subgroups of mapping class groups are virtually abelian | Birman–Lubotzky–McCarthy, Duke 50 (1983) |
| Fixed universal systems in nilpotent groups | FixedSystemUniversalityInNilpotentGroups |

## Open questions

1. DP(B₄), equivalently EXT(UConf₄(ℂ)). Is it decidable? If not, it is a target that is rationally a circle with undecidable extension.
2. Is there a homology-cobordism-invariant (or quasi-isometry-invariant) characterisation of the aspherical 3-manifold targets with decidable extension? Non-toral Nil manifolds are universal and hyperbolic ones are decidable. Sol (equations in Sol lattices, left open by Gray–Levine as recorded in 2612.00484), Seifert fibred and graph manifolds are the open middle.
3. Strong (R_e = W_e) universality for some target where only membership-type mechanisms exist is impossible for power markings. Is there one with equation-type markings that is not nilpotent and not solvable?

## Credits

D. Ganz (Hexagon 2612.00484); E. Rips and Z. Sela; F. Dahmani and V. Guirardel; V. Diekert and A. Muscholl; R. Myers; J. Stallings; J. Birman, A. Lubotzky and J. McCarthy; I. Kazachkov; V. I. Arnold (cohomology of braid groups); D. Sullivan (minimal models); A. I. Malcev.
