# Exact binary algebraic degree of divisibility by eleven

**Status:** Complete proof with five finite coefficient checks. Let f_n on n bits indicate that the represented integer is divisible by 11. For every n>=1,

    deg_{F_2}(f_n) = n-1  if n mod 10 is in {0,4,6,7,8},
                     n    otherwise.

This gives the exact all-n answer even where the trailing-1-run lower bound is not sharp. For example, n=7 has a run of two 1s in 1/11, but its degree is six.

## Proof

For a support S of bit positions, its algebraic-normal-form coefficient is

    c(S)=[z^0] product_{i in S}(1+z^{2^i})

in F_2[z]/(z^11-1). The full coefficient at length n is the parity of the number floor(2^n/11)+1 of multiples below 2^n. Thus it is zero precisely when the nth digit of 1/11 is one. The expansion is 1/11=0.(0001011101)_2, so those positions are n mod 10 in {0,4,6,7,8}. In the other positions the degree is n.

For the five positions of one period where the top coefficient vanishes, the following codimension-one coefficients are one. The omitted bit is indexed from zero. Each assertion follows by counting the multiples supported on the remaining bits modulo two, or by the companion exact five-case certificate.

| n | omitted bit i | c({0,...,n-1} minus {i}) |
|---:|---:|---:|
| 4 | 0 | 1 |
| 6 | 0 | 1 |
| 7 | 2 | 1 |
| 8 | 3 | 1 |
| 10 | 0 | 1 |

Now 2^10=93·11+1. In the same group algebra, the product B of ten consecutive bit factors is 1+J, where J=sum_{a=0}^{10}z^a: residue zero occurs 94 times among 0,...,1023 and the other residues 93 times. Any nonempty product P of bit factors has coefficient sum zero, so JP=0 and BP=P. The ten factors starting at any index have the same product B, since their weights are a cyclic permutation of the full period. Append any number of complete ten-bit blocks to each base support above. Its nonzero coefficient persists at codimension one. The top coefficient remains zero by periodicity, so the degree is exactly n-1 on all five residue classes.

## Scope

This is an exact fixed-modulus complexity formula. It does not imply that the trailing-1-run formula holds for all odd moduli. No literature-priority claim is made.
