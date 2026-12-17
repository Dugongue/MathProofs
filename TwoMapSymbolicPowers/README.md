# Symbolic powers of two composable maps

Working results in commutative algebra and quiver geometry. These are informal mathematical proofs for review. No formal verification, independent validation or priority claim is intended.

## Main result and reading order

Let $Y,Z$ be two composable generic matrices with individual rank bounds $r,s$ and product rank bound $q$. For feasible triples the proposed symbolic Rees generators are the minors of $Y,Z,YZ$ of positive excess size over their respective bounds, placed in precisely that excess degree. This includes **all orbit closures for two consecutive arrows** under independent changes of basis. The zero-product proof covers nonexact complexes, where the two ranks sum to less than the middle dimension. The proof also allows nested rank restrictions at both ends.

1. [Weighted chains](Chains.md) identifies a minimum deletion cost with a maximum packing of antidiagonals.
2. [Block matrix](Block.md) applies the lemma and the Knutson–Miller theorem to obtain equality of symbolic initial ideals in enlarged coordinates.
3. [Complexes](Complexes.md) passes to an invertible corner and returns to the original polynomial ring.
4. [Orbit closures](OrbitClosures.md) allows positive product rank and gives minimal generators in the strict positive range.
5. [Prescribed factorizations](Fixed.md) treats the affine equations $YZ=D$ with fixed $D$.

The arguments are independent of the earlier representation-theoretic proof for complementary ranks. The present formula for one ideal at a time does not assert a simultaneous formula for intersections over different nonexact rank pairs.

## Consequences

* [Sharp degrees](Degrees.md) characterizes primary ordinary powers for flagged zero-product ideals. If equality fails at the second power, it fails at every higher power.
* [Blowups](Blowups.md) derives singularity properties of symbolic Rees algebras and associated graded rings.
* [Test and multiplier ideals](Thresholds.md) determines the whole filtration at divisible symbolic indices, including the jumps.
* [Valuations](Valuations.md) gives asymptotic resurgence with flags and finite integral-closure thresholds without flags.
* [Horn inequalities](Horn.md) treats the positive-product-rank containment problem by combining the generator formula with the invariant-factor theorem for products over a discrete valuation ring.

For the unflagged two-map orbit closure the height used in the threshold formula is

```math
 h=(m-r)(t-r)+(n-s)(t-s)+(r-q)(s-q).
```

Indeed the first two terms impose the individual ranks. At those ranks the image of the second map must meet the kernel of the first in dimension $s-q$. Choosing that intersection, its image in the quotient of the middle space and a lift gives codimension $(s-q)(r-q)$ inside the Grassmannian. For a positive common multiple $L$ of the generator weights, the jumping numbers of the fixed symbolic ideal of index $L$ are $(h+i)/L$ for integers $i\ge0$ when the prime is nonzero.

## Literature and limits

[Pandey, Tarasova and Walther](https://arxiv.org/abs/2310.01816) ask about finite generation for varieties of complexes. [Hoang and Tam](https://arxiv.org/abs/2612.20514) report finite generation. [De Stefani, Montaño, Núñez-Betancourt, Seccia and Varbaro](https://arxiv.org/abs/2305.18167) study symbolic blowups of mixed ladder determinantal ideals. The focus here is the explicit minor formula, its extension to positive product rank and two flags, and the consequences above. The principal external inputs are identified in the individual files. The first steps to audit are the endpoint capacities in the chain lemma and the use of specialization only after localization in the block argument.

The containment thresholds concern integral closures. General finite containment in the ordinary powers is left open. The characteristic-zero multiplier comparison uses reduction for each fixed exponent, with no uniform reduction claim over all exponents.
