# Exact zero-certificate complexity of divisibility by five

**Status:** Complete informal proof with a finite witness table. For n >= 7, the zero-certificate complexity of the Boolean predicate DIV_5 on n binary digits is

    C_0(DIV_5,n) = n-1  if n mod 20 is in {1,2,3,9,10,11,14,15,16,17,18},
                   n-2  otherwise.

The following proof gives both halves directly. 

## Signed-flip criterion

For a zero-input x, put u=x mod 5 in {1,2,3,4}. At position i set g_i=2^i mod 5 if x_i=0 and g_i=-2^i mod 5 if x_i=1. A set F of free bits is a zero-certificate subcube precisely when every nonempty subset T of F satisfies u+sum_{i in T}g_i != 0 mod 5. A direct check of the twenty unordered triples with entries in {1,2,3,4} shows that the only *safe* three-element multisets for each u are:

| u | safe triples of signed residues |
|---|---|
| 1 | 111, 233 |
| 2 | 114, 222 |
| 3 | 144, 333 |
| 4 | 223, 444 |

The check uses the seven nonempty subset sums of each triple. Thus if an input has no available triple of the two listed types, no certificate can leave three bits free. Its minimum zero-certificate fixes at least n-2 bits.

## The n-1 cases and the upper bound elsewhere

Every zero-input has at least three nonsensitive bits when n >= 7. Indeed g_i = -u (mod 5) is the condition for sensitivity. At even positions g_i lies in {1,4}; at odd positions it lies in {2,3}. The fixed value -u belongs to just one of these two pairs, so at most ceil(n/2) positions are sensitive, leaving at least floor(n/2) >= 3 nonsensitive positions. Thus every zero-input has a certificate fixing at most n-1 bits.

Suppose an input has no safe free pair. Every pair of nonsensitive positions must have signed residues adding to -u, because its two singleton flips are safe. With at least three such positions, all their signed residues equal g=-u/2. All other positions are sensitive and have g_i=-u. At each position i exactly one of ±2^i belongs to {-u,-u/2}; hence this condition fixes a unique four-periodic bit pattern for each u:

| u | bits at positions 0,1,2,3 | full-block residue | residues of prefixes of length 0,1,2,3 |
|---:|---|---:|---|
| 1 | 1001 | 4 | 0,1,1,1 |
| 2 | 1100 | 3 | 0,1,3,3 |
| 3 | 0011 | 2 | 0,0,0,4 |
| 4 | 0110 | 1 | 0,0,2,1 |

For n=4q+t, the candidate pattern represents residue q times its full-block residue plus the listed prefix residue, modulo 5. Requiring that residue to equal u gives:

| t | admissible q mod 5 |
|---:|---|
| 0 | 4 |
| 1 | 0,2,4 |
| 2 | 0,2,3,4 |
| 3 | 0,2,3 |

These are exactly the eleven stated n mod 20 classes. In each admissible class, the pattern itself is a zero-input with no safe free pair, so its minimum certificate fixes at least n-1 bits. In every other class, every zero-input has a safe free pair, proving C_0 <= n-2 there.

## Finite witnesses

For each line, x is the ordinary integer represented by the n bits; u=x mod 5. The tuple c lists the counts of signed residues 1,2,3,4, each capped at 3. Computing g_i from x gives the following exact table. The preceding two-triple test immediately verifies that each row has no safe free triple.

| n | x | u | c |
|---:|---:|---:|---|
| 7 | 1 | 1 | (1,2,1,3) |
| 8 | 17 | 2 | (0,2,2,3) |
| 12 | 307 | 2 | (0,1,3,3) |
| 13 | 307 | 2 | (1,1,3,3) |
| 19 | 13107 | 2 | (1,1,3,3) |
| 20 | 13107 | 2 | (1,1,3,3) |
| 24 | 1153433 | 3 | (0,3,2,3) |
| 25 | 1677721 | 1 | (1,3,1,3) |
| 26 | 1677721 | 1 | (1,3,1,3) |
| 27 | 1677721 | 1 | (1,3,1,3) |
| 28 | 18035507 | 2 | (0,2,3,3) |
| 32 | 322122547 | 2 | (0,1,3,3) |
| 33 | 322122547 | 2 | (1,1,3,3) |
| 39 | 13743895347 | 2 | (1,1,3,3) |

The first five rows cover all residue classes below 20 that remain open in the prior table. The last nine rows cover those nine classes between 20 and 39.

## Twenty-bit extension

In each of the last nine rows, at least one of c_1,c_4 equals 3 and at least one of c_2,c_3 equals 3. Append twenty new bits. At each new even-indexed position choose its bit so that its signed residue is a type already capped at 3 in {1,4}; at each new odd-indexed position choose one already capped at 3 in {2,3}. The signed-count tuple remains unchanged after capping. The chosen bit pattern repeats every four positions, because 2^i mod 5 does. Five copies of that pattern contribute zero to x mod 5. Hence u and c are unchanged, so the new input still has no safe free triple. Iterating by twenty bits extends each base row to every n >= 20 in its residue class. This proves C_0 >= n-2 in all remaining classes. The established upper bound gives equality.

## Verification and scope

Every entry in the finite table is reproducible by computing x mod 5 and the signed residues of its n positions. The two-triple classification checks only twenty possibilities per u. This proof determines C_0; it does not assert a new result for zero-sensitivity or block sensitivity. A limited literature search found no earlier exact all-n DIV_5 certificate formula; no priority claim is made.
