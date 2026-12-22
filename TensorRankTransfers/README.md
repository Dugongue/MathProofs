# Tensor rank transfers

How much slice rank does a tensor need to have large asymptotic rank? How much can two large summands lose under direct sum? This directory collects proofs about those questions, rank descent over field extensions, and the geometry behind rectangular tensor formats.

The starting point is [Alman, Conner, Michałek and Vassilevska Williams, *The sharp universal exponent for asymptotic tensor rank*, v1](https://hexagonmath.org/2612.05793v1). Their theorem gives the sharp cubic exponent $2/\sqrt3$ over every field. The results here study consequences and intermediate inequalities. The five Lean files do not formalize the entire paper.

## Informal proofs

- **[Sharp slice rank tradeoffs](SliceRank.md)** proves that a tensor of side $n$ with lower asymptotic slice rate $n^t$ has asymptotic rank at most $n^{2/\sqrt{4-t^2}}$. Matching zero-one examples use a single histogram label. A separate symmetric construction has full flattening ranks under an ordinary slice rank cap. The last section determines the real tensor rank of the one-coordinate padding correction.
- **[Direct sums and curvature](Comparisons.md)** gives an exact optimization rule for unequal pairwise product bounds, a weighted independent-set formula for uniform bounds, and the optimal tangent loss under a second-moment budget.

These two notes contain mathematical arguments beyond the Lean statements. The theorem index below identifies what each formal file covers.

## Lean theorem index

### [HexDescent.lean](HexDescent.lean) · Field descent and Kronecker powers

**Search terms** — scalar extension, CP decomposition, Lagrange interpolation, power basis, tensor powers.

- `TensorDescent.descend` takes a base-field tensor of order $k+1$ decomposed into $R$ pure terms over an extension with a power basis of degree $d$. Given $k(d-1)+1$ distinct base-field elements, it produces a base-field decomposition with that many terms per original term.
- `TensorDescent.descend_power` uses at most $(k(d-1)+1)R^m$ terms for the $m$th power. The interpolation factor is paid once for the entire power.

**Why it works.** Write the entries of the first $k$ vectors as polynomials of degree below $d$ in the generator. Their product has degree at most $k(d-1)$. Interpolate at the given nodes. Evaluation at a node factors across the vectors. Multiply the last vector by the associated Lagrange polynomial evaluated at the generator and apply a base-linear functional fixing one. This recovers every original entry. For powers, first expand the extension-field decomposition into words of length $m$, then interpolate. For a cubic tensor over a quadratic extension, three nodes give $3R^m$ terms. The node assumption matters over small finite fields.

### [HexPadding.lean](HexPadding.lean) · Concise symmetric zero-one tensors

**Search terms** — local rank, flattening, full multilinear rank, symmetric padding, characteristic two.

For an arbitrary cubic tensor of side $n$, adjoin a coordinate $z$. Set the entries at $(z,z,z)$ and all permutations of $(i,i,z)$ to one for every old $i$. Set the other new entries to zero.

- `OnePointPadding.restrict` recovers the original block.
- `OnePointPadding.binary` and `OnePointPadding.symmetric` prove preservation of zero-one entries and symmetry respectively.
- `OnePointPadding.pivots` exhibits an identity submatrix in every flattening. For example, fixing the third index at $z$ gives the identity of side $n+1$.
- `OnePointPadding.cost` expands the correction into $3n+1$ pure terms.

The three-slice bound and exact real rank $2n$ for the correction are proved in [the informal note](SliceRank.md).

### [HexSum.lean](HexSum.lean) · Direct sums and graph constraints

**Search terms** — asymptotic spectrum, nonadditivity, weighted rounding, product inequalities.

- `HexSum.spectral_rounding` replaces values in $[0,1]$ satisfying $x_ix_j\le d^2$ on edges by values in $\{1,d,d^2\}$ without decreasing a chosen nonnegative weighted sum, for $0<d\le1$.
- `HexSum.complete_bound` bounds the sum on a complete graph of order $p$ by $\max(pd,1+(p-1)d^2)$.

For example, three values with pairwise products at most $1/16$ sum to at most $9/8$, achieved by $1,1/16,1/16$. This example concerns numbers. The spectral application and heterogeneous bounds are in [Comparisons.md](Comparisons.md).

### [HexDisk.lean](HexDisk.lean) · Rectangular formats and enclosing balls

**Search terms** — circumradius, smallest enclosing disk, balanced contacts, stability, real inner product space.

- `HexDisk.balanced_bound` bounds the sum of pairings with vectors summing to zero by the enclosing radius times their total length.
- `HexDisk.cycle_bound` applies this to successive differences along any permutation, including disjoint cycles.
- `HexDisk.center_stability` bounds displacement of a competing center with a penalty for imperfect balance.
- `HexDisk.contact_duality` proves optimality of both the radius and the pairing constant given a convex combination of boundary contacts centered at the proposed center.

**Geometric reading.** For balanced boundary contacts $p_i$ of weights $t_i$ around $z$ at radius $R$, expanding squares gives $\sum_i t_i\|p_i-y\|^2=R^2+\|y-z\|^2$. A competing ball of radius $C$ therefore has center within $\sqrt{C^2-R^2}$ of $z$. Choosing $v_i=t_i(p_i-z)$ realizes equality in the pairing bound.

### [HexArc.lean](HexArc.lean) · Tangent curvature and moment inequalities

**Search terms** — overlapping arcs, second variation, probability measures, single crossing, two-point extremizers.

- `HexArc.majorant` gives the pointwise inequality controlling the tangent loss.
- `HexArc.half_curvature` integrates it to prove $A-L\ge A/2$ under the stated radial budget, moment, crossing and integrability hypotheses.
- `HexArc.two_atom` checks the moment, budget and equality identities for the two-point family at $r=T=1$.

The radial integration-by-parts budget is an input. [Comparisons.md](Comparisons.md) derives an exact parameter-dependent bound and explains the difference between abstract moment laws and actual radial densities.

## Reading the sources

Each Lean file imports Mathlib directly and can be read independently. The original checks used Lean 4.33.0. The informal notes use ordinary mathematical notation and require no proof assistant.
