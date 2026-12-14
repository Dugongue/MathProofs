# N06 independent audit

**F0 P1 T1.** The three-prime case passes as an unconditional partial result, subject to ordinary priority uncertainty. The valuation-to-monomial translation is general for lengths at least three and a good test prime. The disjointness certificate that returns an exclusion is restricted to the specified denominator case.

## Inputs and reasoning

* [Eliahou and Fares](https://arxiv.org/pdf/1903.08865), Theorems 1.3, 1.4, 2.11 and 2.12, Proposition 2.1 and Corollary 3.11 give the quoted inputs after changing parameter sign. In particular the bound on the extra exponent is p^(e−1) ≤ 2/(p−1), permitting only e=1 at 3 among odd primes. The period bound is 2^s + 2. Their Theorem 3.16 treats at most two primes.
* My enumeration at 3 yielded only (c,x,m,multiplier) = (0,1,1,2) for length six. Both factors of the second-iterate difference vanish mod 3. The first-order term has valuation exactly one greater than the difference, strictly below the valuation of the error since the difference is divisible by 9. Hence 3 must be bad. Lengths 7 and 9 fail at either 5 or 7, length 8 needs both 7 and 11 bad, and length 10 needs both 5 and 7 bad. This leaves only length six with 2,3,5 bad.
* At a bad prime, equal signs force the numerator sum valuation to be exactly that of 2. Opposite signs do the same for the difference. The multiplier of the previous difference is a pair sum, so the common-prefix valuation recursion has the correct direction. Distinct cyclic points cannot sum to zero, since the next ones would coincide. At every good prime the telescoping product makes each pair sum a unit. The sign lost by squaring only enlarges the necessary image.
* I reran N06check.py and separately used all 64 words, retaining those with six distinct rotations. For each pair let d(i,j) equal the first differing offset minus one. Use the vector d(i+1,j+1)−d(i,j) over F3 and take all scalar multiples. Adding these sets one, two, and three times gives 55, 1,449 and 23,733 vectors respectively. Raise 2 modulo 7 to each coordinate to compare with the target. The four eligible triples (c,x,m) mod 7 are (0,2,2), (0,4,2), (1,5,1), (5,6,1). Their four targets miss all three sets. The code and independent counts agree.

## Literature

The recent [period-three paper](https://arxiv.org/abs/2610.39820) also studies S-units of consecutive sums. [Stoll](https://arxiv.org/abs/0803.2836) gives a conditional six-cycle exclusion. Searches by the conjecture name, denominators, three primes of bad reduction and rational six-cycles did not find an unconditional prior result covering this case. Search coverage can miss unpublished or newly posted work.
