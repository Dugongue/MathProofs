# Can one rule out a single prime-order translation?

**Status.** AI-assisted informal proofs for review. The unrestricted unambiguous exclusion certificate remains open here. There is no claim of priority or of general GI membership in UP or coUP.

Let $p$ be a large prime. Consider graphs whose vertices are partitioned into $p$ labeled parts, with every automorphism translating the part labels by a common amount. Even when the subgroup fixing all parts is given exactly and has known square order coprime to $p$, it can still be necessary to compare two arbitrary graphs to decide whether a nonzero shift exists.

## Main results

| Result | What it establishes |
| --- | --- |
| [Theorem 1](Shift.md) | A unique polynomial certificate for excluding the shift on the whole promise would be equivalent to GI in both UP and coUP. Every order-$p$ symmetry moves every vertex. All point stabilizers are already known. The positive direction has a unique witness. |
| [Theorem 2](Verifier.md) | A proposed group can shorten the search for local permutations without being trusted as complete. A completed comparison certifies the full group. Under fixed polynomial search budgets each answer has at most one certificate, with exact coverage on the stated domain. |
| [Lemma 3](Rigidity.md) and [Theorem 4](Projection.md) | There are rigid negative instances where polynomial calculus refutations of the explicit cyclic action equations require size $\exp(\Omega(N^{\min(\epsilon,1/2)}))$ simultaneously over all fields, even with matrices for every power. The local group method decides those same instances in polynomial time. |
| [Theorem 5](Blocks.md) | A rational commutant test computes all elements satisfying $g^p=1$ when the blocks capable of carrying such an action have bounded multiplicity and $p$ is sufficiently large. No phase map is needed. |
| [Theorem 6](Prefixes.md) | For a fixed test and vertex order, the maximum number of surviving image lists modulo actual automorphisms on just the ordered self-comparison prefixes bounds the time to compute the group polynomially. A subset-action example separates linear feasibility from nonnegative feasibility. |
| [Theorem 7](Cells.md) | On equitable cells of size at most $p$, a nonconstant invariant matrix on one cell can determine an entire coupled rotation. The remaining mixed links include symmetric designs. |

## What is missing

A proof of absence must rule out the entire coset of maps adding one. The kernel determines all nonempty tuple stabilizers, but a putative map between two different parts belongs to none of the point stabilizers. The local tests succeed when their orbit lists or matrix blocks are controlled. An excess of cross-comparison orbits over an **exact** self-count proves exclusion. Merely exhausting a budget does not.

There is no general polynomial bound here on the number of partial-map orbits or the cost of aligning adjacency blocks. The lower bound concerns the stated equations and proof system only. It does not rule out other ways of establishing UP membership.

### Context

The starting point is the [single large-prime reduction for square automorphism orders](../SquareAutomorphismOrders/Prime.md). For context on general GI algorithms see [Babai](https://arxiv.org/abs/1512.03547) and the [Hajiaghayi–JafariRaviz preprint](https://arxiv.org/abs/2612.39483). For a certifying approach to full automorphism groups see [Drecun](https://arxiv.org/abs/2610.28928). The proof-system result here is about the particular shift equations, independently of any implementation or running-time claim for general GI.
