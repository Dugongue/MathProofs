# HilbertTenthSandwichFunctionRings

**Status: informal proof, written once and re-derived once on a second reading (Lemma 2.1, Lemma 3.2, Theorem A, Theorem B); not independently audited. No priority claimed; no literature search beyond the earlier folders.**

## Main result

Let R be any commutative Q-algebra of functions. More precisely, R is any Q-algebra with a ring homomorphism to the continuous complex functions C(T, C) on a space T. Let g₁, g₂ ∈ R be such that the map (g₁, g₂) : T → C² has a continuous section over some non-empty open subset of C². Then Hilbert's tenth problem over R, with coefficients in Z[g₁, g₂], is undecidable.

In particular, it is undecidable for every ring R with

 Q[z₁, z₂] ⊆ R ⊆ C(C², C),

and the same reduction works uniformly for all of them.

## Results

| Claim | Status |
|---|---|
| A. On an explicit family of smooth affine surfaces W_G with a nodal curve A and regular boundary data f, these are equivalent: f extends regularly; holomorphically; continuously; the integer system G is solvable | PROVED-informal |
| B. Sandwich theorem (above) | PROVED-informal |
| C1. Polynomials, entire functions of finite order, of order ≤ ρ, of exponential type, O(C²), C^∞ and continuous functions on C² | PROVED-informal (from B) |
| C2. Any ring between Q[z] and C(D) for an open D ⊆ Cⁿ, n ≥ 2: O(ball), O(polydisc), H^∞(D), A(D), O of any domain | PROVED-informal (from B) |
| C3. O(X^an), and every ring between Q̄[X] and C(X(C)), for any irreducible affine variety X of dimension ≥ 2, with constants generating Q̄[X]; X may be singular or of general type | PROVED-informal (from B) |
| C4. O(X) for any reduced complex space X (in particular any Stein manifold) with two constants g₁, g₂ satisfying dg₁ ∧ dg₂ ≠ 0 somewhere | PROVED-informal (from B) |
| The earlier two-variable theorems hold without the Oka principle | PROVED-informal |
| One variable | OPEN |
| Z-algebras not containing Q | OPEN for this method |
| A single independent constant | OPEN |

This settles the two open items "finite order" and "arbitrary fixed Stein manifold of dimension ≥ 2" of the folder `HilbertTenthEntireTwoVariables`, the second one given two independent constants. It also shows that the regular-map extension problem left open in `EntireFunctionsHilbertTenth` §6 is undecidable on the family used here.

## Method

1. **Same encoding as before.** The construction follows `HilbertTenthEntireTwoVariables`:
   - target Ĉ, the punctured affine cone over a non-CM plane cubic E;
   - source W_G = (complete-intersection surface in E^m) minus curves D_s, whose classes span the lattice Λ cut out by the quadratic system G;
   - a cup-product criterion turning extensions into integer solutions.
2. **New normalisation.** The bundles O(D_s) are chosen as L(h_s), where L = P̃ + T and:
   - P̃ is the canonical quadratic lift Sym_m(Z) → Pic(E^m), with P̃(x xᵀ) = φ_x^*O(O), given by the theorem of the cube;
   - T is an explicit linear Pic⁰-twist.

   The Pic⁰ discrepancy between φ_n^*O(O) (suitably translated) and the bundles L(h_s) is bilinear in n, hence linear in n nᵀ, so it is absorbed once and for all. The two boundary curves are taken to be two coordinate axes meeting at the origin, so that the boundary curve is connected and has only constant units.
3. **Consequence.** If G is solvable, the extension is an explicit regular map defined over Q. If G is unsolvable, not even a continuous extension exists. So the forward direction is polynomial algebra and the backward direction is topology.
4. **Transfer to an arbitrary ring R.**
   - Forward: the polynomial solution maps into R ⊗ Q[W_G].
   - Backward: R ⊗ Q[W_G] maps to the continuous functions on the fibre product T ×_{C²} W_G. A local section of T → C² over a small ball, together with an affine rescaling of the Noether normalisation that puts all the topology of W_G over that ball, brings the continuous solution back to W_G.

No Oka theory, no Cartan Theorem B and no growth estimates are used.

## What it rests on

- DPRM.
- The Néron–Severi group of E^m for non-CM E.
- The Lefschetz hyperplane theorem.
- The theorem of the cube.
- Bertini-type choices, with a base curve that has one node.
- Effective semialgebraic triviality (for computability only).

## Weakest points

- The new Pic computation (Lemma 3.2 of Proof.md) was checked only once.
- The theorem's breadth, which reaches all rings of continuous functions, warrants an independent audit.
- Effectivity of the genericity choices.

## Credits

- The construction and criterion: folder `HilbertTenthEntireTwoVariables`, which builds on `EntireFunctionsHilbertTenth`.
- Polynomial rings over characteristic-0 domains: Denef (1978).
- O(Cⁿ) with an evaluation predicate: Pheidas–Vidaux (arXiv 1711.09412).
- Line bundles on abelian varieties: Mumford.

## Open questions

1. One variable: O(C), entire functions of finite order in one variable.
2. Rings that are not Q-algebras, for example entire functions with integral Taylor coefficients.
3. A single independent constant g on a Stein manifold of dimension ≥ 2.
4. Positive-existential definability of Z or of evaluation (not addressed; the reduction defines no integers).

See Proof.md for the full argument.
