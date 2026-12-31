# Rank-one populations and unique maxima

Informal mathematical proofs for review. The main algorithm **finds a largest possible affine flat when the bound from noncommutative rank is attained**. The other results sharpen the rank-one population tests for unique maxima. The two meet in the first-row coordinates of a binary symmetric matrix of rank one.

For the complexity applications assume separately that ordinary and special-linear isomorphism of dense finite-field three-tensors are in $M$. The actions use three independent changes of basis on named spaces, from GL or SL respectively. Here $M$ means a polynomial-time scored relation with polynomial-length words and polynomially bounded integer scores, no words on negative inputs and exactly one highest-scoring word on positive inputs. Lower ties are unrestricted. We assume no ability to certify optimality or stabilizer order. The algorithms for quadratic systems are independent of these tensor assumptions.

## Affine flats in characteristic two

For a quadratic system on $n$ coordinates, form the matrix space of the polars and let $r$ be its noncommutative rank. Any affine flat of solutions has dimension at most $n-r/2$.

* [Block rank](BlockRank.md) proves that exact attainment is decidable constructively in deterministic polynomial time over every explicitly presented finite field of characteristic two. It includes an example where no single polar gives the sharp bound. For odd $r$ the theorem concerns exact equality only.
* [The affine algorithm](Flats.md) proves the underlying result for a single polar combination. It reduces the unknown translation to invariant Lagrangians and the characteristic-two quadratic constraints to one equation on each space of module maps.
* [Below half dimension](Deficiency.md) gives a deterministic parameterized algorithm over the binary field with a nonsingular specified polar. For shortfall $d$ and generated algebra dimension $a$ the time is $2^{O(a^3(d+1)^2)}\operatorname{poly}(N)$. With a prescribed solution on the flat, [Section 6](Flats.md) gives $2^{O(d^2a)}\operatorname{poly}(N)$.
* [Tensor charts](Charts.md) applies this geometry directly to affine families of allowed changes for either tensor action, with the inverse third matrix as coordinate. Conversely every quadratic system occurs inside such a family even for special linear changes of a one-slice tensor. The restriction to the family is material.

## From a unique maximum to a decision

[Two hyperplane sections](Wide.md) sharpen the [earlier construction](../UniqueMaximaAndTensorSymmetries/Sections.md). For an $M$ language their positive rank-one populations have exact ratio $2^a$ with known odd $a=D/2-O(\sqrt D)$ in matrix dimension $D$. The smaller side is indexed by the answer bit. Thus a verifier with exactly one accepting path for the larger-first order and none for the reverse gives both decisions unambiguously.

[Singleton tests](Singleton.md) instead guess a word, then verify that no higher row wins. One version always has one known point or at least $2^{D-O(\sqrt D)}$ points. Another only needs singleton proofs against one additional disjoint affine flat. Wrong guesses encounter the unique top row, so arbitrary behavior on lower tied rows cannot produce an accepting computation. For general circuits the latter singleton promise is equivalent to the zero side of zero-versus-one circuit satisfiability.

Three further sufficient tests are available.

* [Binary moments](Moments.md) recover the optimum in polynomial time when just its row has a suitable affine-product presentation. For example, on $w$ variable bits it suffices to use $w+O(1)$ binary AND gates and polynomially many affine gates at that row.
* The algorithm in [Quadratic relations](Quadratics.md) computes the dimension of the span of the rank-one points for systems admitting the indicated elimination, and gives a weaker multiplicative error test for comparing populations.
* The construction in [Signed graphs](Cuts.md) gives sparse systems concentrated on one flat and a comparison of fixed subset orbits. An additive bound on the fractional odd-cycle cover gap of just one graph suffices for total unambiguous optimization.

A total unambiguous optimizer has exactly one complete accepting computation on each input, including when a dummy wins. Keeping it only for the requested answer bit gives $\mathsf{UP}$ and $\mathsf{coUP}$. Each promise conclusion applies on its stated domain.

**Scope.** The singleton construction can supply an exponentially large flat without attaining the noncommutative rank bound. The calculation is in [Block rank, Section 4](BlockRank.md). Neither of the assumed tensor $M$ placements supplies the additional structure used by these tests in the present arguments. Unrestricted membership of either tensor problem in $\mathsf{UP}\cap\mathsf{coUP}$ remains unresolved here. No priority or formal verification claim is made.
