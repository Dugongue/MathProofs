# Internal review of the common-support sieve

The reviewed source hashes (SHA-256 published files with LF line endings) are

    E9476D7FCB129C6E6DD000E7DB5EE0FFAA2355A5938D7C2144016D1551BBC4D6  Proof.md
    CC0A10CF1FC7801FFF7345046899C12C2E27D76C9EE495E88D14B0444E80A80F  Check.cpp

The reductions and implementation support the stated bounds given successful finite checks and the cited established inputs. The review included a second computation of intermediate data. It did not reproduce the entire final span search in a separate implementation.

- [Eliahou and Fares](https://arxiv.org/pdf/1903.08865), Theorem 2.11, allow an extra prime power only at 3 among odd good primes. The second-iterate difference at the surviving point there is divisible by 9. Its first-order contribution after three iterates has valuation exactly one larger, strictly below the valuation of the remainder. A separate first-return computation recovered exactly the four rows of forced primes through 59 for lengths 6 through 514.
- The numerator signs give difference valuation minus the adjusted denominator valuation at disagreement, including the prime 2. At agreement the recurrence lowers the difference valuation by that adjusted quantity. This forces primitive rotations. Products over all cyclic shifts telescope to one. For the opposite-pair orbit at even length the product counts the orbit twice, so its character sum vanishes because the character order is odd. Dropping one coordinate per orbit therefore respects rotation for the membership tests.
- Separate residue enumeration for all seven tests of lengths 7 through 9 gave the same numbers of compatible pairs and minimal-start representatives. The independent summand bounds in table order were 4, 4, 4, 4, 3, 4, 3. The ternary plane operations give addition coordinate by coordinate. The quinary key uses 18 digits and fits in 64 bits. Membership after adding one or two summands suffices by symmetry and zero padding.
- In period six the words depend on denominator primes, independently of the test prime. Complement normalization preserves exponents. Padding to ten distinct words remains valid when several primes have identical words. The projected coordinates have lengths 5, 5 and 2. Row reduction tests precisely the free-coordinate equations after eliminating pivots, including rank-deficient subsets. The checker keeps every target rotation. Independent orbit counting by the six powers of cyclic shift gives fixed-subset counts 8,436,285, 0, 0, 2,277, 0, 0. Their average is 1,406,427. Eight distinct misses together with the three mandatory bad primes suffice.

The six-cycle bound also applies when the support size is ten because that part uses the period-six row without relying on the upper bound of 514 for the whole period range. The proof does not settle the unrestricted conjecture.
