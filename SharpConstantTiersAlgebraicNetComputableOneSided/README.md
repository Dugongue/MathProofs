# Sharp constants come in three tiers: algebraic, net-computable, one-sided

**Status: written proof, not independently audited.**

## Summary

Three new sharp-constant results sit in the same place in the arithmetic hierarchy. They are the real Grothendieck constants of orders 3 and 4 (Hexagon 2612.01243), the Coulomb energy of 13 points (Hexagon 2612.01219), and the universal incompatibility visibility of three four-outcome measurements (D. Ganz, Hexagon 2612.00398). We sort sharp constants by the shape of their extremal problem:

- **Tier I.** The problem has a fixed compact semialgebraic configuration space. Then the sharp constant is a real algebraic number, computable together with its minimal polynomial.
- **Tier II.** The constant is a supremum over the number of "sites" of tier-I constants, and the problem has a merging modulus: sites with δ-close values can be merged at relative cost ω(δ). Then the constant is computable with an explicit rate. Upper and lower bounds both have finite certificates.
- **Tier III.** There is no merging modulus. Then the constant is only one-sided computable (left-c.e. or right-c.e.), and only one direction of bound has a finite certificate. Every left-c.e. real occurs.

The tier, not the field, decides which certificates exist. A lower bound for K_G(4), such as 2612.01243's 7984×7984 integer matrix, is a Σ⁰₁ certificate in every tier. An *upper* bound has a finite certificate exactly because the Grothendieck problem in fixed rank d has a merging modulus (Theorem 2). We prove (1−2ε)·K_G(d) ≤ K_G(d, N_ε) with N_ε ≤ (1+2/ε)^d.

## The law

**Sharp-constant tier law.**
(I) A sharp constant that is the optimum of a lower-semicontinuous semialgebraic objective over a compact semialgebraic set defined over ℚ is real algebraic, and its minimal polynomial is computable.
(II) If C = sup_n C_n with uniformly tier-I C_n, and merging δ-close sites costs a factor at most 1−ω(δ), then C_{N(δ)} ≥ (1−ω(δ))·C, so C is computable. Statements "C > q" and "C < q" are both Σ⁰₁.
(III) Without a modulus, C is left-c.e. Then "C > q" is Σ⁰₁, "C ≤ q" is Π⁰₁, and "C ≥ q" is Π⁰₂ in general. Every left-c.e. real is such a C.

## Instance table (recovered results)

| # | Instance | Tier | Source |
|---|---|---|---|
| 1 | Thomson energy of 13 points = 58.8532306117…, unique minimizer | I (value is algebraic: new remark) | Hexagon 2612.01219 |
| 2 | Universal visibility (1+cos(π/9))/3 for three four-outcome POVMs, attained in dimension 8 | I (cubic: v = (1+c)/3 with 8c³−6c−1 = 0) | D. Ganz, Hexagon 2612.00398 |
| 3 | Critical exponents on compact semialgebraic phase domains are rational | I (exponent form) | Hexagon 2612.01248; Bochnak–Risler (Łojasiewicz exponents rational) |
| 4 | 1.5055 < K_G(4) ≤ 1.5190; 1.4406 < K_G(3) ≤ 1.4452 via finite matrices and sphere averages | II | Hexagon 2612.01243 |
| 5 | Werner two-qubit locality threshold for projective measurements = 1/K_G(3) | II | Acín–Gisin–Toner, PRA 73 (2006) 062105 |
| 6 | Finite-measurement "shrinking factor" local models converging to the Werner threshold | II (dual side of the modulus) | Hirsch–Quintino–Vértesi–Navascués–Brunner, Quantum 1 (2017) 3; Designolle–Iommazzo–Besançon–Knebel–Gelß–Pokutta, PRR 5 (2023) 043059 |
| 7 | K_G (unbounded rank) computable | II via a dimension-free rounding | Raghavendra–Steurer, FOCS 2009 |

## New predicted cases (proved)

1. For every N, the minimal Coulomb (Thomson) energy E(N) on S² is a real algebraic number, and so is the optimal Riesz s-energy for every rational s > 0. The optimal Tammes cosine is algebraic, and the optimal logarithmic energy (Smale's 7th problem) is −log of a real algebraic number. In particular 58.8532306117… (2612.01219) is algebraic (Theorem 1, Corollary 1).
2. For every d ≥ 1, (1−2ε)·K_G(d) ≤ K_G(d, ⌊(1+2/ε)^d⌋) ≤ K_G(d). The same bound holds for the complex constant (with exponent 2d) and the positive-semidefinite constant K_G⁺(d). All three are computable reals with an explicit algorithm (Theorem 2).
3. The projective-measurement locality threshold p_c of the two-qubit Werner state is a computable real. With 2612.01243, 0.69193 < p_c < 0.69414; the previous best window was [0.6875, 0.6961] (Corollary 2).
4. For any finite numbers of measurements k and outcomes n, the dimension-free incompatibility visibility η*(k,n) = inf_d η(k,n,d) is right-c.e. It is algebraic whenever it is attained in finite dimension, as 2612.00398 shows for (k,n) = (3,4) (Proposition 3).

## Results

| Statement | Status |
|---|---|
| Thm 1 (tier I: algebraicity and computability of semialgebraic optima) | PROVED (Tarski–Seidenberg) |
| Cor 1 (Thomson, Riesz rational s, Tammes, log-energy optima algebraic / log-algebraic) | PROVED |
| Thm 2 (merging modulus for K_G(d), K_G^ℂ(d), K_G⁺(d); computability) | PROVED |
| Cor 2 (Werner threshold computable; numerical window) | PROVED, using Acín–Gisin–Toner and the bounds claimed in 2612.01243 |
| Prop 3 (η*(k,n) right-c.e.; algebraic when attained) | PROVED |
| Prop 4 (tier III: left-c.e. realization and the Π⁰₂ upper bound) | PROVED (elementary) |
| K_G(3) algebraic? attained by a finite matrix? | OPEN |
| η*(k,n) computable for all k, n? | OPEN |

## Score

4.5/10. The law organizes sharp-constant results from four areas: discrete geometry, Banach space theory, Bell nonlocality and measurement incompatibility. The computability statements are new as stated, but each rests on a standard tool, Tarski–Seidenberg or ε-nets. The merging argument is close in spirit to the shrinking-factor method of Hirsch et al.

## Not-a-renaming test

No single instance gives the certificate asymmetry. The tier separates constants whose upper bounds have finite certificates (K_G(d), Werner p_c, E(N)) from those that are only one-sided (η*(k,n) in general). It also predicts that a merging modulus is exactly what makes both directions finitely certifiable.

## Open questions

- Is K_G(3) attained by a finite matrix, and is it algebraic? (K_G(2) = √2 is attained at n = 2.)
- Is η*(k,n) computable for every k, n? Is there a dimension-reduction (merging) modulus for incompatibility?
- Does the polynomial in Theorem 1 for E(13) have degree bounded by a reasonable function of N?

## Credits

- Hexagon 2612.01243, "The real Grothendieck constant of order four exceeds 3/2" (Team Marseille).
- Hexagon 2612.01219, "Optimality and uniqueness of Coulomb energy minimizers for thirteen points on the sphere".
- Hexagon 2612.01248, "Critical Exponents of Noisy Harmonic Prediction under Coordinate Budgets" (A. Sadahiro).
- D. Ganz, Hexagon 2612.00398 (quantum incompatibility).
- A. Acín, N. Gisin, B. Toner; F. Hirsch, M. T. Quintino, T. Vértesi, M. Navascués, N. Brunner; S. Designolle et al.; P. Raghavendra, D. Steurer; J. Bochnak, J.-J. Risler; A. Tarski, A. Seidenberg.
