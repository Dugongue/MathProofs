# Robust identification from prime-alphabet width sets

We combine the three-pair length problem of [Nunley](https://hexagonmath.org/pdf/2612.05512v1), the matrix transfer of [Nunley, Theorem 6](https://hexagonmath.org/pdf/2612.05482v2), the undirected construction of [Nunley, §6](https://hexagonmath.org/pdf/2612.05480v2), and the prime spectra question of [Ganz](https://hexagonmath.org/pdf/2612.03101v1). The arithmetic input in one variant is the four-shift radical inequality. We give a separate proof of the coding bound on a dense set of integers without that input.

A prime record of a graph assigns to each prime $p$ the gcd of the positive widths permitting an index broadcast of length three times the width at alphabet size $p$, with gcd zero if none exists. We consider arbitrary zero-error coding and also prime-field linear coding. For records differing at finitely many primes decode the value at each prime to an $L$-bit mask as specified below. Measure distance by the sum of $\log p$ per differing bit at prime $p$. All logarithms are natural unless indicated otherwise.

## Theorem 1. A sharp size bound with errors in the prime record

Fix an integer $L\ge 2$. For all large $N$ one can associate to each integer $N\le y<2N$ a single undirected graph of rate three with at most four interferers per receiver and order

$$
O_L(\log N/\log\log N).
$$

Its two prime records coincide and take values in a fixed set of size $2^L$. On a subset of density tending to one in this interval the minimum distance is at least

$$
(2L-2-o(1))\log N.
$$

The order bound is optimal up to constants even for mere distinctness on this subset. The minimum distance approaches the largest possible leading coefficient for these support records as $L$ increases, in relative terms.

**Graph construction.** At prime $p$ let $I_p(y)=\{0\le i<L:p\mid y+i\}$. Assign a different fixed integer $d_I\ge3$ to every subset. We will realize the record $d_{I_p(y)}$.

Use complementary pairwise orthogonal idempotents $E_I$ summing to the identity in a system of matrix equations. In the corner for $I$ require $(y+i)E_I=0$ for $i\in I$, and a matrix inverse of $(y+i)E_I$ within that corner for all other positions. Thus only the correct block can be nonzero. On each block require a partition into $d_I$ equivalent orthogonal idempotents. Equivalence of two idempotents $P,Q$ means there are maps $X=QXP,Y=PYQ$ with $YX=P,XY=Q$. This is the equal-rank mechanism for encoding equal margins of integer tables. By taking dimensions, the exact positive model dimensions over the prime field are the multiples of $d_{I_p(y)}$. Conversely use coordinate blocks of equal size and scalar inverses on the active corner.

We spell out how to include network constraints as well. Given any fixed balanced unit network on three pairs for each $I$, with feasible length monoid $S_I$ as in Nunley's network paper, one can instead realize the record $3\gcd S_{I_p(y)}$. On each corner use three equivalent blocks, and on the first image impose a separate idempotent partition for every positive unit pair margin in the table of that paper's Theorem 4. The pieces are indexed by entries contributing to that margin, omitting entries touching a zero margin. Match the three copies of each entry by the equivalence equations. Their ranks give precisely the nonnegative integer table, since each partition sums to the same first image. Conversely each integral table gives coordinate partitions independently for the different margins. Thus the active dimensions are precisely $3S_I$. In particular the record can retain an externally specified feasible-length invariant at every prime.

To form the scalar $y$, take a base $B$ of order $\sqrt{\log N}$, a power of two. Form all digits times the identity by addition, and apply Horner's rule using one multiplication by the preformed $BI$ and one addition per digit. This costs $O(\sqrt{\log N}+\log N/\log\log N)$ wires and gates, and all remaining costs are bounded independently of $N$ for the fixed data.

Apply Nunley's prime spectra Theorem 6. All positive model dimensions are at least three, so they give exactly the successful widths in both models by that theorem and its linear constructions in Lemma 10, Corollary 13 and Lemma 14. There are linearly many messages and interference pairs in the system size. Indeed each ordinary input and each test has boundedly many interferers and there are only three outputs. Proposition 18 there produces an undirected graph of linear order and missing degree at most four. Each undirected success goes back at the same width, and each directed linear success goes forward at every sufficiently large multiple of its width. Consecutive multiples have gcd the original width, proving the record assertion. The interference triangle gives the rate lower bound. The directed prime-field codes with one extra symbol at every width go forward at ratios at most $3+3/t$ for initial width $t$. The limit extends to arbitrary bases by packing words with rounding and concatenation.

**Distance.** Write $R_L(y)=\operatorname{rad}(\prod_{i<L}(y+i))$ for the product of distinct prime factors. For distinct starts $x,y$ put

$$
B_L=\prod_{p<L,\ p\text{ prime}}p^L.
$$

An agreeing prime with nonempty mask divides $y-x$.

More precisely the weight of the intersection of the two bit supports is at most $\log |y-x|+\log B_L$ since only primes smaller than $L$ can appear at multiple positions. Each shared bit forces divisibility of the difference, even for overlapping windows. Therefore

$$
\operatorname{dist}(x,y)\ge
\log R_L(x)+\log R_L(y)-2\log|y-x|-2\log B_L.
$$

For almost every start in the interval, each of the $L$ entries loses at most $\sqrt{\log N}$ in logarithmic size when replaced by its radical. Indeed the average loss for a single position is at most

$$
3\sum_p\sum_{j\ge2}\frac{\log p}{p^j}<\infty,
$$

by bounding the count of multiples up to $3N$. Apply Markov's inequality and a union bound. Repetitions across positions lose at most $\log B_L$ more. The desired distance follows. Each individual support has weight at most $L\log(3N)$, which gives the relative comparison. Even charging just once for each corrupted prime, the minimum distance on that scale is at least $(L-1)\log N-o(\log N)$. Indeed count one distinguishing prime for each prime of the larger window whose entire mask does not agree, losing at most the prime factors of the difference.

Finally at order at most $v$ there are only $\exp(O(v\log(2+v)))$ possible graphs under the missing-degree bound by listing the at most four missing neighbors per vertex. Distinguishing $(1-o(1))N$ starts forces the matching order lower bound. ∎

## Theorem 2. Worst-case arithmetic separation

Take $L=4r$. Assuming the radical estimate of [Four consecutive integers, Theorem 1](https://hexagonmath.org/pdf/2612.04228v2), the same graphs on the **whole** interval have minimum bit distance at least

$$
2(1.001r-1)\log N-O_L(1).
$$

The minimum distance charging once per changed prime is at least $(1.001r-1)\log N-O_L(1)$. Even four positions thus permit errors of total prime weight a positive constant times $\log N$ without ambiguity. This statement uses the cited estimate as an input, including its finite verification, which we do not independently certify.

**Proof.** Partition the entries into disjoint groups of four. The cited lower bound on the radical of each group gives $\log R_L(y)\ge 1.001r\log N-\log B_L$ after accounting for repetitions. Apply the two distance arguments above. Any two candidates compatible with a received word at less than half the stated distance would violate the triangle inequality. ∎
