# RealFunctionRingsDimensionDichotomy

**Status: informal proofs, checked once by their author, not independently audited. The undecidable side is proved in full; the decidable side is proved for C⁰, for all classes on nonsingular curves, for C^∞, for C^k at ordinary singular points, and for the sheaf versions of C^ω and Nash, partly at sketch level. Two cases remain open. No priority claimed.**

## Question

Fix a real algebraic set X ⊂ R^N, defined over Q or over the real algebraic numbers. Take a class 𝒞 ∈ {C⁰, C^k, C^∞, C^ω, Nash} and let 𝒞(X) be the ring of functions of class 𝒞 on X. The constants are the integer polynomials in the coordinates. Is solvability of polynomial systems over 𝒞(X) (Hilbert's tenth problem for 𝒞(X)) decidable?

The folder `RealFunctionRingsHilbertTenth` answers "no" for X = Rⁿ, n ≥ 2, and `RealFunctionRingsOneVariable` answers "yes" for X = R. This folder treats general X.

## Results

| Claim | Status |
|---|---|
| **Undecidable for dim X ≥ 2**, for every class and every definition of 𝒞(X) (global restrictions, neighbourhood restrictions, local restrictions, intrinsic). Indeed undecidable for **every** ring of continuous functions on X containing the restrictions of global Nash functions; one computable family of systems works for all of them. X may be singular, reducible or non-compact. | PROVED-informal |
| Same for locally closed semialgebraic X with arbitrary real parameters (neighbourhood-type rings), and for all open semialgebraic U ⊂ Rⁿ, n ≥ 2 | PROVED-informal |
| Sⁿ, Tⁿ (n ≥ 2), the open disc, the upper half plane: undecidable. S¹, open intervals: decidable for all five classes | PROVED-informal |
| dim X ≤ 1, C⁰: decidable (finite constraint problem on a graph) | PROVED-informal |
| dim X ≤ 1, X nonsingular: decidable for all five classes; C^ω-solvable ⟺ Nash-solvable | PROVED-informal, conditional on the same cited theorems as `RealFunctionRingsOneVariable` (Artin, Greenberg, Hironaka, Efroymson) |
| dim X ≤ 1, C^∞, arbitrary singularities: decidable | PROVED-informal at sketch level |
| dim X ≤ 1, C^k, ordinary singular points (smooth branches, distinct tangents): decidable | PROVED-informal |
| dim X ≤ 1, C^ω and Nash sheaf rings, arbitrary singularities: decidable, same solvable systems | PROVED-informal at sketch level; identification with neighbourhood rings conditional on Cartan's Theorem B (C^ω), OPEN (Nash) |
| C^k at cusps, tacnodes and other non-ordinary singular points | OPEN |
| **Germs at 0 ∈ Rⁿ, C^k (0 ≤ k < ∞), n ≥ 3: undecidable** | PROVED-informal (homogeneous cone construction) |
| Germs at 0 ∈ Rⁿ, C^∞ / C^ω / Nash / formal, every n: decidable, all four coincide | CONDITIONAL on Artin approximation and strong approximation (quoted, not read) |
| Germs, n = 1: decidable. Germs, C⁰/C^k, n = 2 | n = 1 PROVED-informal; n = 2 OPEN (the method provably encodes nothing) |
| Companion folders re-checked | no error found |

## Method

**Undecidable side.**
- Pick a point where X is a d-dimensional manifold (d ≥ 2) and a rational codimension-(d−2) slice through it.
- A small sphere with rational centre near the slice cuts out, inside X, a circle C bounding a disc D ⊂ X. Strict convexity of the squared distance in a graph chart makes everything round. The sphere lies in a ball where X is a manifold, so the circle is the whole zero set: X's other components and singularities play no role.
- Loop data for a group word w are written on C by explicit polynomials. The target condition g(F) > 0 is the open-target trick of `RealFunctionRingsHilbertTenth`.
- If w ≠ 1, any continuous solution restricted to D is a forbidden null-homotopy. If w = 1, a model map factoring through the disc D is approximated by Nash maps (Efroymson). The divisibility witnesses are telescoping difference quotients.
- Adding rational equations of X to the divisibility ideal makes the ambient zero set exactly C. Then all witnesses are global Nash functions on R^N, which removes any need for coherence or Cartan's Theorem B, even for singular X.

**Decidable side.**
- A curve is a finite graph of Nash arcs. The one-variable chain criteria become finite constraint problems over the graph.
- Nonsingular curves: the one-variable theorems transfer, including a correction lemma over a curve base (no global coordinate needed), which completes the circle sketch of `RealFunctionRingsOneVariable`.
- At singular points: the conductor of the curve singularity reduces ring membership to finitely many jet conditions. A flat-extension lemma (C^∞), a cone-extension lemma (C^k at ordinary points), and a jet-interpolating Nash approximation (C^ω/Nash) do the rest.

**Germs.**
- For n ≥ 3 the loops are prescribed on the circles of the cone x₃² = x₁² + x₂² by homogeneous polynomial data.
- The target is the cone over the presentation-complex neighbourhood with the apex excluded, and positivity is forced only off 0.
- The discs x₃ = r avoid the apex, so the obstruction survives at every scale.
- Homogeneous witnesses are C^k but not C^∞. This matches decidability for C^∞ germs.

## What it rests on

- A finitely presented group with unsolvable word problem (Novikov, Boone).
- The sandwich lemma of `RealFunctionRingsHilbertTenth`.
- Semialgebraic Tietze, stratification, triangulation, Hardt triviality, Efroymson approximation and Nash tubular neighbourhoods (Bochnak–Coste–Roy).
- Tarski–Seidenberg.
- For smooth classes on curves: Artin approximation, Greenberg's strong approximation, resolution of singularities.
- For germs: Artin (1968, 1969), Pfister–Popescu (1975).

## Relation to earlier work

- `RealFunctionRingsHilbertTenth` (Rⁿ) and `RealFunctionRingsOneVariable` (R) are the two special cases generalised here.
- `HilbertTenthSandwichFunctionRings` is a sandwich theorem for complex-valued rings with complex constants. It does not cover real-valued rings, where the constants' image has empty interior in C².
- No statement of these results was found, but no new literature search was made.

## Open questions

- C^k on curves with non-ordinary singular points.
- Nash neighbourhood rings on singular curves (a Nash extension theorem would suffice).
- Germs of C⁰ or C^k functions at 0 ∈ R².
- Uniformity in X; complexity on curves.

Files: `Proof.md` (full statements, proofs, status of every step).
