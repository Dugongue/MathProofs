# Homotopy domination and degree-one maps are undecidable

> **Status.** Informal written proofs. Self-checked, then checked once by an independent pass that found no failing step. Not refereed. The handle-theoretic steps marked (H) in the proof are standard and given at sketch level. Prior art was searched but not exhaustively: we found no earlier undecidability result for either problem.

All spaces are simply connected finite complexes. *Y is dominated by X* means there are maps i: Y → X and r: X → Y with r ∘ i ≃ id. No inclusion is given in advance.

## Results

| | Statement | Where |
|---|---|---|
| 1 | **Domination is Σ⁰₁-complete.** Let Y be a simply connected Poincaré duality complex of dimension N that is not a rational H-space, whose first rational-cohomology relation lies in degree at most N − 1. Then the set of X dominating Y is Σ⁰₁-complete. Smallest example: Y = S² × S³, with X of dimension 5. | [Proof](Proof.md), §2 |
| 2 | **Degree-one maps are Σ⁰₁-complete.** For p ≥ 5 and q ≥ p + 3, existence of a map of degree ±1 from a simply connected closed manifold to S² × S^p × S^q is Σ⁰₁-complete. Smallest case: S² × S⁵ × S⁸, dimension 15. | [Proof](Proof.md), §3 |
| 3 | **Localization does not see it.** In Result 1 there is a family X_{e,t} such that Y is dominated by X_{e,t} exactly when t ∈ W_e, although Y[1/2] and Y[1/3] are always dominated by the localized spaces. | [Proof](Proof.md), §2 |
| 4 | **No undecidability cutoff for homotopy equivalence.** The mapping-cone transfer from extension problems gives retraction, not equivalence. Equivalence is an orbit problem for an arithmetic group. | [Proof](Proof.md), §1 |
| 5 | **Exact mapping degree sets.** For symmetric integer matrices G_1, …, G_s there is a simply connected closed manifold M_G whose set of degrees of maps to S² × S^p × S^q is exactly the set of first coordinates of common integer zeros of the quadratic forms. So every fixed nonzero degree is Σ⁰₁-complete, and existence of a map of nonzero degree is many-one equivalent to Hilbert's tenth problem over Q on this family. | [MappingDegreeSets](MappingDegreeSets.md) |

Results 1 and 2 reduce from the extension cutoff of [hexagon:2612.00484](https://hexagonmath.org/abs/2612.00484) (the first undecidable dimension of map extension is the degree of the first relation in rational cohomology). Result 2 uses only the 2-sphere case of that theorem.

## Context for Result 2

Duan and Wang (*Non-zero degree maps between 2n-manifolds*, arXiv math/0402119) open with the question, for closed oriented manifolds M and L of the same dimension: "can one decide if there is a map f: M → L of degree k ≠ 0?", in particular k = 1. They answer it positively, by explicit criteria on intersection forms, for (n−1)-connected 2n-manifolds and for maps from 4-manifolds to simply connected 4-manifolds. Result 2 shows that for k = ±1 no algorithm exists in general, even among simply connected manifolds and with a fixed target. The targets here are not highly connected, so there is no conflict with their criteria. Result 5 treats nonzero degree: on the same family it is exactly Hilbert's tenth problem over Q.

## The two rigidity ideas

- **Result 1.** If H_N(X, Y) = 0, the fundamental class of Y forces any section Y → X to be the given inclusion up to degree ±1. Domination then collapses to retraction, which is an extension problem.
- **Result 2.** A closed manifold of the same dimension always has classes dual to the new low-dimensional ones, so the first idea fails. Instead the top class of the target is a product x·z_p·z_q, and z_p, z_q lie in degrees where the source has no new classes. Evaluating across a cobordism forces x to restrict with coefficient ±1.

## Negative results

- With the 2-sphere as target, unspecified domination is trivially true on the extension instances: send one variable sphere by the identity.
- The targets S², S^{2k}, CP^n and S² × S² do not satisfy the hypothesis of Result 1.
- The target S² × S^m is not rigid for degree-one maps under this construction.
- Maps of nonzero degree give only rational solutions; Result 5 makes this exact.

## Caveat on Result 4

Decidability of homotopy equivalence for simply connected finite complexes is argued by Nabutovsky and Weinberger (*Algorithmic aspects of homeomorphism problems*, 1999), using Brown's Postnikov algorithm, the Sullivan–Wilkerson arithmeticity of self-equivalence groups and the Grunewald–Segal orbit algorithm. Their theorem is stated for one manifold of dimension at least five at a time, with a short sketch. We did not find a complete written proof of the general uniform statement; the case of torsion Postnikov classes is in the literature. So the contrast "equivalence decidable, domination undecidable" is conditional on that sketch.

## Open

- Domination among complexes of dimension at most 4.
- Smaller dimensions and other targets in Results 2 and 5.
- Whether every computably enumerable set containing 0 is a mapping degree set, and whether a single manifold pair can have a non-computable degree set.
- A cutoff theorem for unspecified domination, and the version after inverting a finite set of primes.
- Whether rational homotopy equivalence is decidable. It contains isomorphism of finite-dimensional graded-commutative Q-algebras, and the sources we found disagree on whether that is settled.

## Related packages

Retraction with a specified inclusion is treated in [ManinExtensionProgram](../ManinExtensionProgram/README.md) and [LocalExtensionUniversality](../LocalExtensionUniversality/README.md). The new content here is the unspecified, two-sided problem and the manifold statement.

## Files

- [Proof.md](Proof.md): statements and proofs of Results 1 to 4.
- [MappingDegreeSets.md](MappingDegreeSets.md): Result 5.
