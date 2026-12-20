# Placed prices and arithmetic universality of integral tensors

**Main result.** The proposed classification settles the single-copy binary case left open by the tensor-power argument. For partial restriction of a fixed nonzero integral tensor, the only decidable cases are products of unary factors and rank-two matrices on disjoint pairs of sites. Every other case is computably enumerable complete.

The problem asks whether integer vectors can be assigned to list positions at each site so that **selected individual entries** of the resulting tensor take prescribed integer values. Grouping sites allows arbitrary joint vectors. This is a particular observation model, distinct from computing tensor rank or testing ordinary tensor isomorphism.

## The price rule

Gather the sites in $S$ at one location and all the others at a second location one unit away. Write $c(S)$ for the price in bits, the base-two logarithm of the rational flattening rank. A site is active if its singleton price is positive.

Partial restriction is decidable exactly when both tests pass.

1. Every site costs at most one bit by itself.
2. Every active site has a partner such that the pair costs zero against the rest.

No price for a larger subset is needed. For example the two-site bit passes. The three-site bit fails the second test. Two bits sharing an endpoint fail the first.

| Geometry | First hard grouped power | Least number of site changes in a two-entry comparison needed for hardness |
|---|---:|---:|
| No active sites | Never | 2 |
| Disjoint rank-two pairs, some active sites | 2 | 1 |
| All other nonzero tensors | 1 | 0 |

The comparison column assumes at least two sites and retains individual observations. The hard families can be taken in fixed formats with rational, real and integral $p$-adic solutions at every prime.

## Proofs and applications

* [Classification, products and comparison radius](Classification.md) proves the price rule and connects two-term Manin systems to the geometry of the sites. It also gives the finite-field contrast. Every nonsimple tensor over a fixed finite field already gives NP-complete partial restriction.
* [Binary arithmetic](Binary.md) treats every concise $2\times2\times2$ integral tensor by one construction, including nonsplit pencils and distorted lattices. It uses Bhargava–Burungale's Diophantine definition over the rationals and Poonen's projective encoding. A fixed parameter has three prescribed cells.
* [Planar price precision](Planar.md) gives one planar placement distinguishing all decidable and hard shared-index networks on a fixed number of sites. The optimal worst-case relative separation is $2^{-\Theta(n^{3/2})}$. This one-reading result is for the network family only.
* [Intersection tensors](Geometry.md) gives a dimension and Picard-number classification for prescribed top intersections of line bundles. A finite difference of the intersection polynomial produces a placed tensor whose normalized price recovers the Picard number. Its second difference across Cartesian powers measures Hodge endomorphisms of the first cohomology.
* [Matrix and higher mode foundations](Foundation.md) includes the earlier frame, high-rank and two-site arguments to make the reduction readable independently.

**Status.** Research proofs for review. The doubling and squaring identities and one parameter identity in the binary construction have a Lean proof. The classification, reductions, analytic estimates and geometric applications are informal. No priority or independent peer review is claimed.
