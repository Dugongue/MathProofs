# One prescribed value per hyperedge of a nonsplit 2×2×2 form

> **Update, 6 December 2026.** Statements below that decidability of the dual-number cube is open are superseded. [`DualNumberBinaryFeasibility`](../DualNumberBinaryFeasibility/DualCube.md) reduces rational polynomial feasibility to it. With the Bhargava–Burungale theorem the problem is computably enumerable complete. That reduction encodes rationals as ratios of reciprocals with a common scale and needs no visibility gadget, so the gadgets sought here are not necessary for undecidability. The structure and non-definability theorems here are unaffected.

**Status: informal written proofs, self-checked, for review. The main question is open.**

Fix a nondegenerate trilinear form T on Z² × Z² × Z². On a tripartite hypergraph each hyperedge prescribes one value T(x, y, z) = c in binary. Every such T is ℓ(xyz) on a two-dimensional commutative algebra A, and has the normal form

T_d = x₀y₀z₁ + x₀y₁z₀ + x₁y₀z₀ + d·x₁y₁z₁.

When d is a nonzero square (A = Q × Q) feasibility is computably enumerable complete: see [`OneValuePairingExtensions`](../OneValuePairingExtensions/ArityAndOutputs.md). This package studies the two nonsplit types: d = 0 (dual numbers) and d a nonsquare (a quadratic field). Both are NP-hard. **Whether they are decidable is not settled here.**

## What is proved

| Result | Status |
|---|---|
| Normal form T_d for every nondegenerate cube, on arbitrary lattices. | Proved |
| Squaring gadget for every d: two hyperedges on one pair of registers give w = s² − s + const. A chain of length k over a fixed label set forces an entry of size at least 2^(2^(k−1)). Feasible instances therefore need witnesses of exponential bit length, unlike rank-two bilinear forms. | Proved |
| The problem is decidable exactly when a computable witness bound exists, and any such bound is at least doubly exponential. | Proved |
| Torus law: a zero label says the classes of x, y, z in A*/Q* sum to a constant. For dual numbers this is addition of slopes in Q; for a field it is the norm-one torus. | Proved |
| A free vertex in one hyperedge gives the thick binary relation gcd(s + w, sw + d) \| c. For dual numbers with c = 1 this is coprimality. | Proved |
| Product reader: two hyperedges, one to a pinned vertex and one to a register, determine the full product xy as an affine function of the register. With a free x it gives the divisibility relation N(t + ω) \| w − t between two registers. | Proved |
| Dual numbers, register systems with no hyperedge on three scalar-type registers: NP-complete with polynomial-bit witnesses. | Proved |
| Dual numbers, squaring forests: decidable, with witness magnitude C^(2^depth), attained. | Proved |
| Dual numbers, instances whose nonzero-label hyperedges each have at most one vertex with a varying scalar part: decidable, by reduction to linear arithmetic over rationals, integers and reciprocals of integers. | Proved, one step cites Ax–Kochen–Ershov |
| Undecidability criterion for dual numbers: any gadget equating a scalar-type register (s, 1) with a slope-type register (1, t) makes the problem c.e.-complete. No gadget inside the decidable fragment does this. | Proved |
| No reduction to the existential theory of addition and divisibility can keep register values as integers, because s ↦ s² − s is definable. | Proved |
| Real quadratic fields: units and their products are definable and exponents add, but in instances built from pins, registers and unit vertices the units can be eliminated. The Pell-equation route to undecidability fails without free vertices. | Proved |
| A free vertex tied to two independent registers bounds one of them. | Proved; unit-twisted variant is a sketch |
| Succinct coprimality of chain-computed integers reduces to the dual-number cube. | Reduction proved; hardness of the source is heuristic |

## Where the open core sits

- **Dual numbers.** Scalar-type registers multiply and slope-type registers add. Every known link between the two sorts is a curve or a divisor-like surface. The unresolved instances are hyperedges with nonzero label and two or three scalar-varying vertices: the Selling quadric st + sw + tw = c on three independent registers, which with label 0 is 1/s + 1/t + 1/w = 0.
- **Quadratic fields.** There is no additive sort at all. The known relations among registers are affine copies, squaring maps, thin cubic surfaces, and the divisibility relation N(t + ω) | w − λt − μ. Deciding the existential theory of the integers with these relations would settle the standard cube.

## Files

- [Normal form, gadgets, witness size, literature](GadgetsAndWitnessSize.md)
- [Dual numbers: reductions, an NP-complete class, squaring forests](DualNumberDecidableClasses.md)
- [Reciprocal linear arithmetic, a decidable fragment, and the barrier](ReciprocalArithmeticAndBarrier.md)
- [Real quadratic cubes: units and divisibility](RealQuadraticUnits.md)

## Open questions

1. Is the dual-number cube decidable? Equivalently, is there a computable witness bound?
2. Is the cube of a quadratic field decidable? Does the answer differ between real and imaginary fields?
3. Does linear arithmetic with reciprocals together with affine links between the reciprocated integers define addition on them?
4. Do free vertices give anything beyond gcd-type and divisibility-type relations?
5. Is doubly exponential magnitude the worst case for witnesses?

## Weakest steps

- The decidability of reciprocal linear arithmetic uses openness of certain p-adic sets and an appeal to Ax–Kochen–Ershov, with no explicit bound.
- Residue-class bookkeeping in the squaring-forest algorithm is checked in outline only.
- All decidability results for dual numbers cover restricted instance classes.
- Several literature statements were read only as abstracts or in secondary sources; each file says which.

## Credits

Lipshitz and Bel'tyukov (addition and divisibility), Lechner–Ouaknine–Worrell, Martínez-Ranero (multiplication from addition and divisibility in rings with infinite unit group), Ax–Kochen–Ershov, Selling and Conway (conorms and the topograph), Bhargava (cubes), Schaefer (1-in-3-SAT), and the Davis–Putnam–Robinson–Matiyasevich theorem.
