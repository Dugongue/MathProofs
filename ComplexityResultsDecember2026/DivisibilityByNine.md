# Exact binary algebraic degree of divisibility by nine

**Status:** Complete informal proof; independently reproducible finite identities. For every integer n >= 1, let f_n on n bits indicate divisibility of the represented integer by 9. Let ell(n) be the length of the run of 1s ending at position n in the periodic binary expansion 1/9 = 0.(000111)_2. Then

    deg_{F_2}(f_n) = n - ell(n).

Equivalently, the degree is n for n mod 6 in {1,2,3}, n-1 for residue 4, n-2 for residue 5, and n-3 for residue 0.

## Proof

For S a subset of bit positions, the coefficient of the squarefree monomial on S in the algebraic normal form is the parity of multiples of 9 using only positions in S. Work in R = F_2[z]/(z^9-1), and write [z^0] for the coefficient of its zero residue. Thus

    c(S) = [z^0] product_{i in S} (1+z^{2^i}).                         (1)

The weights 2^i mod 9 have period six. For a complete period, set B = product_{i=0}^5 (1+z^{2^i}). Among 0,...,63, residue 0 occurs eight times and each other residue seven times. Hence B = 1+J, where J = sum_{r=0}^8 z^r. If P is any nonempty product of factors (1+z^a), its coefficient sum is zero, so JP = 0 and BP = P. Therefore a complete period can be erased from (1) whenever another selected bit remains.

The following finite identities finish the upper bound. For a five-bit period missing bit i, its residue-parity vector is A_i = sum_{u in U} z^{2^i u}, with U={1,3,5,7} modulo 9. This follows by checking i=0 (the 32 even numbers below 64) and multiplying residue exponents by 2^i; cyclic rotation of the six weights gives the other cases. In particular [z^0]A_i=0. For any i,j, [z^0]A_i A_j has parity |U intersect (-2^{j-i}U)|. For j-i mod 6 equal to 0,1,2,3,4,5, those six cardinalities are respectively 0,2,2,4,2,2; all vanish modulo two. Finally, for every four-bit subset of a period, direct enumeration of its 16 subset sums gives an even zero-residue count. In lexicographic order of the omitted pair (01,02,03,04,05,12,13,14,15,23,24,25,34,35,45), the counts are (2,2,4,2,2,2,2,4,2,2,2,4,2,2,2). The complete period also has even zero-residue count.

For n=6q+4, the top coefficient vanishes: n is a 1 digit of 1/9, equivalently the number of multiples below 2^n is even. For n=6q+5, consider a monomial missing at most one bit. If q>=2, erase a complete period and repeat. At n=5 the four- and five-bit identities apply. At n=11, if the omitted bit is in the final five positions, the first period is complete and can be erased; if it is in the first period, the two selected residue vectors are A_i and A_5, and their product has even zero coefficient by the intersection identity. Thus all coefficients above degree n-2 vanish. For n=6q with q>=1, consider a monomial missing at most two bits. If q>=3, erase a complete period and repeat. At n=6, the four-, five-, and six-bit identities apply. At n=12, two missing bits in one period leave the other complete and reduce to n=6; one missing bit in each period gives A_i A_j, whose zero coefficient is even. Thus all coefficients above degree n-3 vanish.

For the lower bounds, the top coefficient at length k is odd whenever the kth binary digit of 1/9 is zero, namely k mod 6 in {1,2,3}. Restricting all later variables to zero embeds f_k into f_n and cannot increase algebraic degree. Choose k=n-ell(n); then deg(f_n)>=k. This matches every upper bound.

The six finite intersection counts and fifteen four-bit counts are small exact certificates, not statistical evidence. A separate enumerator can reproduce them directly from (1). The argument proves the all-n result by periodic erasure.

## Context

The question and the weaker general lower bound appear in *Query complexity of arithmetic predicates on binary integers*, item 14. A search of general algebraic-degree literature found no earlier exact DIV_9 formula; this is a limited priority check, not a novelty claim. General definitions of algebraic normal form and degree are standard; see [Joly et al., *Probabilistic estimation of the algebraic degree of Boolean functions*](https://link.springer.com/article/10.1007/s12095-023-00660-4).
