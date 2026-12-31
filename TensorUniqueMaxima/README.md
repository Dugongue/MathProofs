# Unique maximum certificates for graph and tensor isomorphism

These are informal proofs for review. The main claim concerns **unrestricted dense finite-field tensor isomorphism**, including special-linear comparisons. The format allows variable order, repeated spaces, duals and simultaneous determinant conditions. The running time is polynomial in the explicit input size. Sparse or succinct encodings need separate analysis.

A source record reports a divisor of the stabilizer order. **Precisely one record reports the full order.** With that record there is exactly one positive comparison certificate on equivalent targets. Every positive certificate, even on a smaller record, implies equivalence.

Consequently isomorphism belongs to $M$, meaning that witnesses exist exactly on positive inputs and exactly one maximizes a polynomially bounded integer score there. Either decision admits smart Unique-SAT queries with at most one affirmative answer, and globally unambiguous alternating polynomial time. In addition, one final negative answer to a fixed language in $M\cap\mathsf{coNISZK}$ suffices to simulate adaptive calls for comparisons and orders, preserving each accepting path once. The oracle is a substantive part of this last statement. Membership in $\mathsf{UP}\cap\mathsf{coUP}$ remains open here.

## Proof map

1. [Maximum](Maximum.md) gives the witness construction, including the use of separate conjugation actions on the prime subgroups and the enlarged commutative algebra for the remaining central choices. It also gives a shorter proof for solvable stabilizers.
2. [Frames](Frames.md) selects one frame for each prescribed model and embedded component. [Classical](Classical.md) treats unbounded classical ranks via digit differentials. In bounded rank a free geometric action leads to descent via [ordinary Frobenius](Lang.md) and [Suzuki and Ree maps](Special.md).
3. [Full order](FullOrder.md) removes the auxiliary score priorities. A normal prime subgroup test on a permutation action and intrinsic choices of short lists ensure uniqueness at the full order itself.
4. [Consequences](Consequences.md) proves the complexity statements, including the single-answer simulation. [Abstract groups](Abstract.md) treats abstract isomorphism of implicit abelian stabilizers and groups with a self-centralizing normal abelian Hall subgroup of polynomial index. It also gives a separate signed proof.

The principal external input is [D. Ganz, *Power-of-two witnesses for graph and tensor isomorphism*, version 1](https://hexagonmath.org/pdf/2612.11552v1). We use the flag and prime subgroup algorithms and structural representation theorems in Sections 6–14, including finite simple group classification. Proposition 10.1 there asserts **signed mass** one at the maximum. Many words of opposite signs can give that mass. The frame and representative selections here are needed for actual uniqueness. The dependencies and these selections merit independent checking. No claim of priority or formal verification is made.

## Independent bounds

* [Graph games](Games.md) gives $O(\log^2 n)$ smart decision queries and alternating blocks for all vertex-transitive graph sources on $pq$ vertices for primes $p,q$. It also gives sublinear estimates with a bounded number of orbits and restrictions on small divisors of orbit sizes.
* [Advice](Advice.md) bounds advice and accepting paths for both graph answers using the sizes of invariant color classes or sparsity of binary relations.
* [Blocks](Blocks.md) allows arbitrary multiplicities on the two matrix modes. Under either of two explicit tests, the smart query bound depends on the number of block labels, with examples hard for graph isomorphism.

These last three chapters are independent of the unrestricted tensor frame argument.
