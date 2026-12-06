# Extensions and crossovers of the one-value pairing trichotomy

**Status: informal written proofs, self-checked, for review. No independent audit yet.**

The base result is [`OneValueIntegralPairings`](../OneValueIntegralPairings/README.md): fix an integral bilinear form B of rational rank r; on a bipartite graph each edge prescribes one value B(u_i, v_j) = c_ij in binary. Feasibility is in P for r ≤ 1, NP-complete for r = 2, and computably enumerable (c.e.) complete for r ≥ 3.

This package moves that theorem along four axes: the coefficient ring, the shape of the pairing, what an edge prescribes, and topological problems whose obstruction is such a pairing.

## Headline results

| Axis | Result | Status |
|---|---|---|
| Arity | For every d-linear form with d ≥ 3 the problem is NP-hard, so the polynomial phase disappears. Rank-one forms are NP-complete. | Proved |
| Arity | The split cube x₁y₁z₁ + x₂y₂z₂ is c.e.-complete although every bilinear slice has rank at most two. For diagonal forms of arity ≥ 3: NP-complete at rank 1, c.e.-complete from rank 2. Every threshold drops by one. | Proved |
| Arity | 2×2×2 forms by the discriminant of the slice pencil: degenerate NP-complete, nonzero square discriminant c.e.-complete. Dual-number and quadratic-field types are NP-hard with decidability open. | Proved / open |
| Outputs | Full matrix products XY on an a×r×b shape follow the scalar trichotomy in r alone. Square nonsingular labels are in P for every r. The monoid M_n(Z) is P / NP-complete / c.e.-complete at n = 1 / 2 / ≥ 3. | Proved |
| Ring | F_q[t] has the full integer trichotomy. Rank two over k[t] has polynomial-degree witnesses by a retraction of Nagao's amalgam, with no compressed word problems. | Proved |
| Ring | Z/N: P when at most one Smith entry is nonzero modulo every prime power of N, NP-complete otherwise. The c.e. phase disappears. Same for Z_p (decidable at every rank, NP-hard from rank two). | Proved |
| Ring | Rank one over a quadratic ring of integers with class number > 1 is equivalent to deciding whether an ideal has a divisor in a given class: in NP ∩ coNP, reducible to factoring, polynomial-time status open. | Proved |
| Ring | Rank ≥ 3 is c.e.-complete over Z[1/m], F_q[t] and Q[t]. | Proved from cited definability theorems |
| Labels | Residues modulo a fixed N: P exactly when N divides the second Smith entry, NP-complete otherwise. Per-edge moduli: rank one in P without factoring any modulus. | Proved |
| Labels | Sign labels: integer and real feasibility agree for strict signs at every rank, and with zeros at rank ≤ 2. From rank three they differ. | Proved (rank-three separation is known) |
| Labels | Absolute values: rank one P, rank two NP-complete, rank ≥ 3 NP-hard and c.e. with completeness open. | Proved / open |
| Counting | Rank one is Turing-equivalent to the divisor-count function, rank two is #P-hard, rank ≥ 3 is uncomputable. | Proved |
| Graphs | Forest instances are always feasible exactly when r ≥ 2 and the first two Smith entries agree. | Proved |
| Topology | Sphere-graph extension into a (k−1)-connected target is polynomially equivalent to the one-value problem for its Whitehead pairing. For odd k only even ranks occur. Deleting edge cells is NP-complete already at rank one. | Proved, homotopy inputs quoted |
| Topology | Prescribed algebraic intersection numbers of red and blue closed curves on a genus-g surface: trivial, NP-complete, c.e.-complete at g = 0, 1, ≥ 2. For simple closed curves g = 2 is open. | Proved / open |
| Topology | On closed 2k-manifolds the middle Betti number sets the phase. For embedded surfaces in simply connected 4-manifolds: CP² in P, S²×S² NP-complete, K3 c.e.-complete. | Proved, representability quoted |
| Lattices | Integral bipartite Gram dimension is computable from above and not computable. The real version is decidable. | Proved |

## Files

- [Coefficient rings](CoefficientRings.md): finite rings, the palette lemma for principal ideal domains, polynomial rings, class groups at rank one, local–global, p-adic integers, and the ring × rank table.
- [Arity, outputs and noncommutative scalars](ArityAndOutputs.md): the frame lemma in every arity, affine-line tests, d-linear hardness, the split cube, Bhargava cubes, matrix outputs, quaternion orders, one-sorted skew forms.
- [Labels and resources](LabelsAndResources.md): residue, sign and absolute-value labels, counting, forests, and the rank × label table.
- [Extension problems, curves and intersection forms](TopologyCrossovers.md): Whitehead pairings, explicit targets, cell deletion, curves on surfaces, intersection forms, integral Gram dimension.

## Open questions

1. Decidability for 2×2×2 forms of dual-number or quadratic-field type. No single-hyperedge multiplication gadget exists for them.
2. Rank two over Z[1/m], over real quadratic rings of integers, and over Z_p: no upper bounds beyond the general ones.
3. Is the class-divisor problem, and hence rank one over a ring with nontrivial class group, in P? Is it as hard as factoring?
4. Simple closed curves on the genus-two surface with prescribed algebraic intersection numbers.
5. Absolute-value labels at rank ≥ 3: c.e.-complete?
6. Matrix outputs with labels of corank one or two when r ≥ 3.
7. NP membership for one-sorted symmetric rank-two forms that are not unimodular.
8. Can the gap between integral and rational Gram dimension be unbounded?

## Weakest steps

- The general-lattice bookkeeping in the split-cube theorem, used for cubes that split only over Q.
- The explicit homotopy targets rest on Hilton's bases for homotopy groups of wedges of spheres, quoted without rereading.
- c.e.-completeness over Z[1/m] uses the cited fact that Z is Diophantine over Z[S⁻¹] for finite S.
- The composite-base case of the per-edge modulus algorithm.

## Credits

The arithmetic inputs are Shitov's partial-matrix construction, the Davis–Putnam–Robinson–Matiyasevich theorem, Nagao's theorem on SL₂(k[t]), Lohrey–Zetzsche on compressed exponent equations (through the base package), Schaefer's dichotomy for positive 1-in-3-SAT, Julia Robinson's definition of addition, Bernstein's coprime-base algorithm, Shallit–Shamir on the divisor function, Bhangale–Kopparty and Kopparty–Rao on sign rank, and Hilton's theorem on wedges of spheres. Each proof says where a cited theorem enters and whether it was read in the source.
