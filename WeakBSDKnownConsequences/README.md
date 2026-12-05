# Weak Birch and Swinnerton-Dyer over Q: consequences of known theorems, and dead routes

**Status: the weak Birch and Swinnerton-Dyer conjecture remains open. This folder does not prove
it, and proves no case of analytic rank >= 2.** It records what a systematic elimination of 42
candidate routes left standing: short deductions from published theorems, an exact list of the
missing inputs, and the reasons the other routes fail. Written proofs, checked once by a hostile
internal read, not independently refereed. Most statements are likely folklore and no novelty
is claimed.

Full text: [Proof.md](Proof.md).

Notation: r = rank E(Q), a = ord_{s=1} L(E,s), s_p = corank of the p^inf-Selmer group.

## What is proved (unconditional, from cited theorems)

- **Rank <= order in small Selmer corank.** If r > a, then a >= 2, r >= 3 and s_p >= a + 2 >= 4
  at every prime p. So r <= a whenever s_p <= 3 at one prime, p = 2 included. Inputs:
  Gross-Zagier-Kolyvagin and the p-parity theorem of T. and V. Dokchitser.
- **Density.** With Bhargava-Shankar's average of 6 for the 5-Selmer group, r <= a holds for at
  least 619/624 > 99.19% of curves ordered by height. This is the half "rank <= order" only; for
  full weak BSD the best unconditional figure remains 66.48% (Bhargava-Skinner-Zhang).
- **Sandwich.** At a prime satisfying W. Zhang's hypotheses, s_p and a have the same parity,
  each is <= 1 exactly when the other is, and so they are equal whenever both are <= 3.
- **Shape of a counterexample.** Any failure has a >= 2. If Sha[p^inf] is finite at one
  admissible prime, the smallest possible shapes are (r, a) = (2,4), (4,2), (3,5), (5,3);
  otherwise (0,2) and (1,3) with infinite Sha.
- **Iwasawa chain at one prime** (non-CM): r <= s_p <= ord_T L_p. The half r <= a follows from
  the single inequality ord_T L_p <= a. Full weak BSD at one prime needs exactly three open
  inputs: Sha[p^inf] finite, a nonzero p-adic regulator, and ord_T L_p = a.
- **Logical form.** "r <= a for every E" is equivalent to a Pi^0_1 sentence (a counterexample has
  a finite certificate), and weak BSD is Pi^0_2.

## What is conditional

Section 5 states versions that hold at every prime under an unrefereed AI-generated manuscript
(a Selmer converse at every prime). They are labelled as such and nothing else depends on them.

## What does not work

Section 6 lists the routes tried with the exact reason each fails, including corank-two
converses via Heegner points, the function-field transfer, base change, density theorems,
generalized Kato classes, derived Kolyvagin classes, and p-adic transcendence. The common
obstruction: every congruence or p-adic route to analytic rank >= 2 passes through either a
rank-r regulator (which needs the points and Sha) or the p-adic L-function (which needs its
order compared with that of the complex L-function).
