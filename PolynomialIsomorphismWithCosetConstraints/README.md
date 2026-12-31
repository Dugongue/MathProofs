# Polynomial-time graph isomorphism with coset constraints

**The whole earlier matching family built from Liston's groups admits deterministic polynomial-time isomorphism testing.** The proof also returns a witness and generators for all automorphisms. The hard examples still require logarithmic counting Weisfeiler–Leman dimension if the cited group lower bound holds. Finding the sparse correction and comparing the structure encoded in its positions are separate steps.

For a group $G$ of order $n$, take the cell graph of its multiplication table, then encode its edges as a matching in the [fixed seven-type template](../ListonGraphIsomorphism/Template.md). The polynomial test covers every odd-order group of class at most two with

$$
|G'|^{d(G')}\le n^c
$$

for fixed $c$, where $d(G')$ denotes the minimum number of generators of the derived subgroup. In particular it covers derived order 27 without restrictions on the quotient dimension. An invariant colour test gives additional families with derived dimension linear in $\log n$. The procedure recognizes the graph class from uncoloured inputs and can compare a member against an arbitrary graph.

## Proof map

| Result | What the proof supplies |
| --- | --- |
| [1. Adjoint rings](Adjoint.md) | A partial isometry between summands, in time polynomial in the sum of the sizes of individual faithful-action modules. The proof works over odd prime powers. |
| [2. Simultaneous transport](Derived.md) | With the maps on derived subgroups fixed, transport any list of named cosets in products of the groups. Arity, overlaps, repeated sorts and the number of sorts are unrestricted. |
| [3. Finding the derived maps](Coupling.md) | Invariant lists, a deterministic polynomial-index argument for many bounded local groups with shared lifts, and a separate bounded coset argument for private lifts. |
| [4–5. Uncoloured graphs](Graphs.md) | Polynomial GI on the earlier family and on dense hidden-table graphs with bounded error components satisfying an affine condition. |
| [6. Small fibres](Towers.md) | Grow a canonical labeling from bounded seeds using earlier neighbourhoods, with a bounded-parent tower version and a general record version. Two matching structures alone can encode all GI. |
| [7. Disconnected errors](Assembly.md) | Assemble arbitrarily large error components by recording how their internal classes meet recovered parts. |

## Dependencies and limits

The group and table comparison proofs in results 1–5 use elementary group and ring structure, including the finite division ring theorem. They do not assume any recent general GI running-time claim. The earlier [game transfer](../ListonGraphIsomorphism/Transfer.md) uses [Liston's Theorem A](https://doi.org/10.5281/zenodo.23579874) for the existence of the counting-width witnesses. The polynomial test works independently of that input.

The small local coset systems in result 3 admit the alternative logical treatment in [Liston's bounded-colour result](https://doi.org/10.5281/zenodo.23996260). Result 6 gives an explicit reduction to [Liston's tower operator](https://doi.org/10.5281/zenodo.24048227) in the bounded-parent case. The unbounded-parent and unrestricted-component canonization statements in results 6–7 use the earlier [local-symmetry theorem](../CanonizationWithLocalSymmetries/README.md) with its stated external dependencies. Retaining tied placements follows the symmetry argument in [Liston's canonization proof](https://doi.org/10.5281/zenodo.24024501).

These are AI-assisted mathematical proofs for review. No priority claim is made. The polynomial comparison result for group tables does not give a polynomial canonical form for those groups. Unrestricted graph isomorphism in polynomial time remains open here.
