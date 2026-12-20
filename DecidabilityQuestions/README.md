# Decision boundaries for semirings and bilinear systems

These notes give proposed answers to [Ganz, Question 12.12(1–2)](https://hexagonmath.org/pdf/2612.00860v1#page=173), also listed as [problems 9 and 10](https://hexagonmath.org/pdf/2612.00860v1#page=177), and [Ganz, Remark 3.31(3)](https://hexagonmath.org/pdf/2612.00484v2#page=36). The numbering refers to the linked versions.

| Problem | Answer | Key step |
|---|---|---|
| Positive existential theory of $\mathbb B[\mathbb N]$ | [Computably enumerable complete](Semirings.md) | Finite supports certify positive-length grammar derivations. |
| Positive existential theory of $(\mathbb N,\max,\cdot)$ | [Decidable](Semirings.md) | Solve ties by prime valuations, then round inside strict inequalities. |
| Two pairs in Manin systems for multiplication on $O_K$ | [Decidable, so $\rho(B_K)\ge3$](TwoPairs.md) | Two independent regular equations become one factorization in a quadratic algebra. |
| Integer partial matrix completion in inner dimension two | [Decidable](Completion.md) | Primitive columns turn each edge into a rational constraint in a virtually free group. |

The semiring arguments use the named constants convention. They also give a finite versus infinite classification for Boolean semirings of finitely generated commutative monoids, and an existential decision procedure for ordered multiplication with arbitrary constants, primality and congruence tests. For prior work on ordered multiplication see [Krynicki and Zdanowski, Theorem 5.7](https://www.impan.pl/~kz/files/MKKZ_ArFM.pdf#page=17).

The two bilinear restrictions are independent. The number-field problem fixes the number of unknowns on each side and allows arbitrarily many linear combinations of products. The completion problem allows arbitrarily many vectors but only one scalar pairing per prescription. The separate two-output problem of Remark 3.31(1) is treated in [Ganz, Section 12](https://hexagonmath.org/pdf/2612.00539v1#page=45).

**Verification scope.** These are written proofs for review. A Lean proof at the end of [Semirings](Semirings.md) checks the bounded-certificate equivalence from the stated grammar recurrence. The reduction from the literature, translation into semiring equations, decision algorithms and classification statements are informal. No priority or independent peer review is claimed.