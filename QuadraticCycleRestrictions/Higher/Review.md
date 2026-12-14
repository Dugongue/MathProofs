# Independent internal review of the higher-period support sieve

**Verdict.** The implications and checker logic pass this review. The conclusions concern denominator support. They leave the unrestricted period conjecture open.

I reproduced the mandatory sets for all lengths from 7 through 12,656 by separately iterating to the first repeated residue and keeping cycles returning to the initial point. The only exceptions to the twelve-prime screen were 7, 8, 9 and 12, with exactly the stated sets. Larger lengths have every initial test prime bad by the local period bounds.

I also recomputed the five active sets, the character vanishings at 9781 and 2767, and all the successive summand limits. For length seven the pairwise caps are 7, 7 and 6. For length eight the cap is 6. Restoring all common rotations of each recovered support is essential because different primes may pick different starting indices. Each actual support comes from a subset of the active primes. Repeated words and cancellations can only reduce the number required. In particular, attaining a minimum of five when five terms are available excludes any extra bad prime with vanishing character.

The checker compares full packed keys and retains every matched triple, including representations with zero padding. Negating two summands preserves their word labels. In the quinary routine, subtracting five for each pair of fours transforms every raw digit eight into three in the integer sum, independently of any temporary carry. I independently tested all 15,625 pairs of three-digit blocks repeated across eighteen lanes. All matched componentwise addition. For length twelve the coordinate truncation weakens the necessary condition and still permits cyclic reindexing of the underlying rational cycle. This review checked the implementation and separate arithmetic tests, without a second implementation of the full representation search.

## Source hashes (SHA-256 with published LF line endings)

- Proof.md — `568bbe0b1f4ebe7af881eaf7c9c4e4328c6b46cd5ef38d1de6293754fc49ab8c`
- Check.cpp — `d3d74d9ea9adbbb6124216999fb4ab36080ef86e148daa62bce6df6f42536382`
