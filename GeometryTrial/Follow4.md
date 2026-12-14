# Unscored extension of N06 to four denominator primes

This follow-up came after the trial clock and does not enter the trial outcome. The calculations in Follow4.py use standard Python 3.9 or later with assertions enabled. They give a candidate unconditional four-prime result for independent verification.

**Proposition.** If the reduced denominator of rational c has at most four distinct prime factors, every rational periodic point of x ↦ x² + c has period at most three.

## Reduction of lengths

Write f(x) = x² + c. As in N06, suppose a rational cycle has length n greater than three. Exclude c = 0 directly by the equation x^(2^n) = x. By [Eliahou and Fares](https://arxiv.org/pdf/1903.08865), Theorems 1.3, 1.4, 2.12, Proposition 2.1 and Corollary 3.11, we have 6 ≤ n ≤ 2⁴ + 2 = 18. The denominator of c is D² with 4 dividing D and the cycle points are x_i = a_i/D in lowest terms. A bad prime means a prime dividing D.

For each odd good prime p and all reduced pairs (c,x), iterate until x returns in m steps, ignoring m > 18. Compute the multiplier as the product of 2 times each point in that orbit. By Theorem 2.11 in the same source, allow m and, for nonzero multiplier of order r, also mr and at p = 3 also 3mr. Restrict to 6 through 18. The exact enumerated lists are

| Good prime | Allowed periods |
| --- | --- |
| 3 | 6 |
| 5 | 8 |
| 7 | 6 |
| 11 | 6, 10, 15 |
| 13 | 6, 8, 12 |
| 17 | 6, 8, 16 |
| 19 | 6, 7, 9, 12, 18 |

At good 3 only (c,x,m,multiplier) = (0,1,1,2) mod 3 permits six. Then for h = f² under composition, δ = h(x) − x = (f(x) − x)(f(x) + x + 1) is nonzero and divisible by 9 in the 3-adics. With λ = h′(x) ≡ 1 mod 3, the difference h³(x) − x equals (1 + λ + λ²)δ modulo δ² by expansion at x. The coefficient is 3 mod 9 so this is nonzero, impossible. Thus 3 is bad.

At most two more bad primes remain after 2 and 3. Every listed length other than six is missing in at least three rows among 5 through 19. Six forces 5 bad. Hence at least one of 7 and 13 is good.

## Four-factor disjointness

For each bad prime p put b = v_p(D) − v_p(2), a positive integer. Label the numerators a_i by their two possible signs modulo p at odd primes, since the recurrence fixes their square modulo p. At 2 label them by the residues ±1 modulo 4. For equal labels the numerator sum has valuation exactly v_p(2). For opposite labels the numerator difference has this valuation.

For i ≠ j the nonzero differences obey

    x_(i+1) − x_(j+1) = (x_i − x_j)(x_i + x_j).

In particular all sums are nonzero. If the labels of the two rotations agreed forever, the difference valuation would decrease by b each step, violating periodicity. Thus all six rotations are distinct. Let d(i,j) be the number of initial agreements minus one. At the first disagreement the difference valuation is −b. Running the recurrence backwards through agreements shows the difference valuation is b d(i,j). The valuation of the sum is therefore b e(i,j) with

    e(i,j) = d(i+1,j+1) − d(i,j).

At every good prime each sum is integral, and their product over six cyclic shifts telescopes to 1. Hence all are units. Unique factorization of rationals up to sign now expresses the vector of squared pair sums at any odd good prime q as a coordinatewise product of at most four vectors from C_q. This set consists of (u^e(i,j)) over all 15 pairs, all binary words of length six with distinct rotations and all nonzero squares u mod q. Each bad prime contributes u = p^(2b) mod q. The all-ones vector is available for padding. Allowing every square and choosing words independently can only enlarge the possible image.

For each eligible reduced orbit at q, repeat it to length six, take its squared pair sums, and discard any target with a zero coordinate. Denote the resulting set by T_q. Form M_q = C_q C_q by coordinatewise multiplication. A target z lies in the four-factor image exactly when z/v lies in M_q for some v in M_q. The complete calculation gives

| q | Size of C_q | Size of M_q | Size of T_q | Targets attained by four factors |
| --- | --- | --- | --- | --- |
| 7 | 55 | 1,449 | 4 | 0 |
| 11 | 109 | 5,689 | 3 | 3 |
| 13 | 136 | 8,829 | 8 | 0 |

At 7 the full four-factor image independently has size 221,233 by converting squares to base-two logarithms modulo 3 and summing all pairs in the logarithmic double image. The check at 11 failed to exclude the targets, so no exclusion uses that row. The two zero intersections at 7 and 13 contradict the existence of the required good prime. This proves the stated extension subject to the reproducible finite enumeration.

The cited paper proves the two-prime case. This extension has no independent priority determination. The argument leaves unrestricted supports open.
