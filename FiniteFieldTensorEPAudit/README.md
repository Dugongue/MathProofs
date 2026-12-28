# An audit of power-of-two witnesses for finite-field tensor isomorphism

**Verdict.** The internal audit found a false statement about arbitrary commuting maps, and a basis convention that needs to be explicit when comparing distinct flags. Both have repairs. The argument below also avoids relying on either point. We found no unresolved gap in this version of the proposed theorem. This is a research proof for independent review.

## The proposed theorem

For explicitly presented finite fields and dense input,
$$
                 \mathrm{TI}_{\rm fin},\quad
                 \mathrm{TI}_{\rm SL,fin}\ \in\ \mathsf{EP}.
$$
A single polynomial-time verifier has no accepting binary words on a negative instance and a power of two on a positive one. More generally a binary base $b\ge2$ may be supplied, with positive count
$$
                         b^{T+(m+1)\Omega(|H|)} .
$$
Here $T,m$ are polynomially bounded parameters known to the verifier, $H$ is the source stabilizer under the homogeneous constraints and $\Omega$ counts prime factors with multiplicity. No order, generators, structure promise or transporter are part of the input.

Use a binary prime $p$ and a dense monic irreducible polynomial presenting the field $k$. Charge each named space dimension, every slot and all array entries. One basis change acts consistently on repeated occurrences, with the contragredient action on dual slots. Allow tuples and simultaneous equations $\prod_i\det(g_i)^{a_i}=\delta$ with signed binary exponents and nonzero right sides. Prescribing every determinant separately to be one gives the special-linear problem. Malformed instances reject. A zero-dimensional slot contributes no array constraint, an empty determinant is one and an order-zero tensor is a fixed scalar. The ambient group is the full product of the general linear groups. The comparison set $X$ is empty or $gH$ since the determinant products are homomorphisms.

The result concerns the number of specially encoded accepting words. The number of actual comparisons can have many odd divisors. The proof does not give a polynomial-time decision algorithm or a reduction of special-linear comparison to ordinary comparison.

## Corrections and their consequences

1. **Commutation and leaf spaces.** In [the earlier simultaneous orbit argument, Section 2](../SelfInjectiveAlgebrasAndSpinorComparison/counting.md), the unrestricted leaf-preservation assertion fails for two separate one-dimensional vertices with trivial group and a map interchanging the lines. For trees built within named blocks, require the commuting map to preserve the blocks. All the commuting factors used there do. [The subgroup audit](structure.md) proves the corrected assertion. Section 6 of [the source certificate](counting.md) gives an alternative that treats one prime at a time.
2. **Flag bases and determinants.** With splitting matrices $S,T$ and graded reference $r$, the constant factor in a determinant character is $\theta(TrS^{-1})$. It need not be $\theta(r)$. Over $\mathbb F_3$ take two-dimensional adapted bases $S=I$ and $T$ interchanging the two coordinate vectors, with $r=I$. The reference determinant in the original basis is $-1$. [The arithmetic note, Section 3](circuits.md) gives the complete formula. For self-comparison the basis determinants cancel. The revised proof uses graded sections only on the source and ungraded sections for the comparison itself.
3. **Which objects are counted.** A frame may kill different central subgroups under different quotient isomorphisms. Include every kernel. Number the outer labels with a frame without requiring that the normalizer fix that frame. At a large prime an elementary abelian subgroup may lie in several Sylow subgroups. The containing Sylow group occurs only in the proof of the count. These conventions are essential for a signed total of one.

## Proof and dependencies

| Note | What is established |
|---|---|
| [Arithmetic and graded sections](circuits.md) | Unique arithmetic transcripts, compatible embeddings, monomial equations and values of constant characters, triangular corrections, graded and ungraded sections, and a check of the original scale conversion. |
| [Subgroups and labels](structure.md) | Canonical prime-power codes and multiplication orbits, Fitting labels, the corrected joint orbit procedure and the two prime ranges for the frame count. |
| [Lie-type verification](algebra.md) | A common digit test over the algebraic closure in all ranks, including the rank-one relation and special twists. Unique affirmative Bruhat coordinates, lifts and outer actions. |
| [Source certificate](counting.md) | How the preceding ingredients certify the exact order of the hidden stabilizer. The highest occupied score has signed mass one, with every record there reporting the true order. |
| [Unsigned acceptance](matrix.md) | How to recover a signed decision supported on positives from just the source order and the prime rows, and remove the remaining multiplier by one complement. |

The last two notes form the main proof. The other three independently reconstruct its local inputs and examine alternatives in [the original proof](../PowerOfTwoWitnessesForFiniteFieldTensorIsomorphism/README.md). Repeated derivations are checks or alternative implementations. Fix one procedure throughout. Counting the alternatives together would add unintended witnesses.

### Why this version has fewer dependencies

* A linear separability test verifies semisimplicity even when the characteristic divides a matrix size. This removes the need to choose matrix units in the radical test. The Lie-type proof checks membership of every digit coefficient in the finite span and checks the allowed Laurent exponents on the whole highest-vector space. Arbitrary multiplicities are allowed.
* Write $h=|H|$. The earlier [prime records](../PowerCountsAndWitnessSeparation/structure.md) have count $(h/\ell^{v_\ell(h)})^2$ at the correct row for each ambient prime on positives. Those counts have gcd one. A signed source statistic can select the correct rows and attach Bézout coefficients. Every signed term contains a comparison record, so neither sign has witnesses on negatives. This replaces both the two-sided decorated comparison and a separate invocation of the unrestricted SPP theorem.
* The signed source statistic also supplies the complementary power $b^{L-e}$ for $e=(m+1)\Omega(h)$ and a known upper bound $L$. This replaces the interpolation polynomial. The last conversion is an actual nonnegative count using a domain fixed before taking a complement.

The source statistic gives an SPP predicate for each bit of the stabilizer order or its padded sorted prime factorization. The same holds for bits of the number of comparisons by using the supported decision count. The proof still uses major external theorems, in particular the classification of finite simple groups, cross-characteristic degree and conjugacy bounds, Steinberg's presentation and restriction theorems, and the automorphism and covering results cited in the notes. These are inputs to the audit. Optional algorithms for constructing explicit Lang conjugators and the unused cancellation arguments of the earlier SPP proof are outside the logical dependencies of this version. No assertion of historical priority or external verification is made.
