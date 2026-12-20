# Applications of computational universality

Part of [Foundations of computational universality](README.md).

## Applications to decision, approximation and selection

The following four chapters apply different parts of the theory. Each starts from an independently specified problem. The proof in each case identifies what the representation preserves and verifies the converse on arbitrary solutions or limits.

| Problem | Result | Decisive step |
|---|---|---|
| [Polynomial grammar zeroness](Orbit.md) | Exact decidability classification for finite one-variable substitution alphabets and for invertible affine maps with point evaluations in arbitrary dimension | Finite orbits admit polynomial invariants. Infinite orbits count decrements and certify all zero tests with one final observation. |
| [Approximating border rank](Tensor.md) | NP-hard constant gap for sparse symmetric binary arrays defining smooth projective hypersurfaces in every fixed odd degree at least three | A common subspace survives every degeneration and recovers almost all choices. The construction preserves smoothness even modulo two. |
| [Equations in groups of polynomial growth](Groups.md) | A dichotomy even when every finite quotient admits a solution, with a fixed-system version for the Heisenberg group | A top commutator exposes the tensor. Two auxiliary divisibility conditions vanish integrally while allowing arbitrary local corrections. |
| [Borel uniformization](Topology.md) | Complete second-level projective selection problem for two degree-stream equalities on a fixed retraction space | A diagonal argument makes every challenge solvable with identical component-space type while preserving the difficulty of choosing answers. |

### What the proofs use

The grammar chapter extends the invariant argument of [Activation §3](Activation.md) and addresses the polynomial version of a question of Schmude. It includes both an algorithm and a reduction proving where that algorithm cannot extend. The tensor chapter uses the reduction strategy at the level of a quantitative gap. The lower bound must work for approximating tensors with **no** imposed symmetry. It does so by passing a plane of simultaneous constraints to the limit. The group chapter uses the bilinear theorem of Ganz for the general case and gives an independent determinant construction in §4 for the Heisenberg group. The selection chapter uses the complete closed-relation problem of Adams and Kechris and the accompanying geometric realization theorem.

The finite-invariant argument, the bilinear theorem and the geometric realization each have specific hypotheses. The tensor argument requires a separate construction and rank estimates. These applications illustrate which parts of a reduction transfer between problems and where a proof specific to the target is indispensable. In particular a finite algorithm for detecting activation can expose an undecidable language without deciding its individual instances.

