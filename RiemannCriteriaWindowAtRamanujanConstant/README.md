# Robin-type criteria for RH: a sharp window at Ramanujan's constant

**Status: written proof, not independently audited.**

## Summary

Robin's criterion, Lagarias's criterion, Ramanujan's conditional inequality and the colossally abundant monotonicity theorem of Hexagon 2612.01228 are four RH criteria that all compare σ(n)/n with e^γ log log n. We show they are points of one window. Write g(n) = e^γ log log n − σ(n)/n. Every eventual criterion "g(n) + E(n) > 0 for all large n" is equivalent to RH, provided two conditions hold: the perturbation is O(1/√log n), and it never dips below −c_R/√log n by a fixed margin. Here c_R = e^γ(2√2 − 4 − γ + log 4π) = 1.3932… is Ramanujan's constant. The window is sharp at both ends:
- at the bottom, a perturbation of −C/√log n with C above the true liminf c* ≥ c_R makes the criterion false under RH;
- at the top, Robin's unconditional inequality, with E = 0.6483/log log n, shows that a perturbation larger than (log n)^{−b} for every b < 1/2 turns the criterion into a theorem.

Syntactically every criterion in the window is an eventual statement (Σ⁰₂ or Σ⁰₃). The law shows that each is equivalent to the Π⁰₁ sentence RH.

## The law

**Window law.** Let S ⊆ ℕ contain all sufficiently large integers, or contain all colossally abundant numbers (see input (Ω_CA)). Let E: S → ℝ satisfy
(a) E(n) = O((log n)^{−1/2}) on S, and
(b) liminf_{n∈S} E(n)·√log n > −c_R.
Then RH ⇔ g(n) + E(n) > 0 for all sufficiently large n ∈ S.
Under RH the bottom edge is exactly c*_S = liminf_{n∈S} g(n)√log n ≥ c_R. With E = −C/√log n, the criterion is true when C < c*_S and false when C > c*_S.

## Instance table (recovered results)

| # | Instance | E(n) | Source |
|---|---|---|---|
| 1 | Robin: RH ⇔ σ(n) < e^γ n log log n for n > 5040 (eventual form) | 0 | G. Robin, J. Math. Pures Appl. 63 (1984) |
| 2 | Lagarias: RH ⇔ σ(n) ≤ H_n + e^{H_n} log H_n (eventual form) | e^γγ/log n + O(1/log²n) | J. Lagarias, Amer. Math. Monthly 109 (2002) |
| 3 | Ramanujan: under RH, limsup (σ(n)/n − e^γ log log n)√log n ≤ −c_R, and the corresponding inequality is RH-equivalent | −(c_R−δ)/√log n | Ramanujan, "Highly composite numbers" (annotated by Nicolas–Robin, Ramanujan J. 1 (1997)) |
| 4 | Along colossally abundant N: under RH the Lagarias difference tends to +∞; under ¬RH it is unbounded below | as in 2, S = CA | Hexagon 2612.01228 (the two halves of its argument) |
| 5 | Robin's unconditional σ(n) < e^γ n log log n + 0.6483 n/log log n (n ≥ 3), the top edge | 0.6483/log log n, violates (a) | Robin 1984 |

## New predicted cases (proved)

1. RH ⇔ σ(n) < e^γ n log log n − n/√(log n) for all sufficiently large n. The same holds with any constant C < 1.3932 in place of 1.
2. RH ⇔ H_n + e^{H_n} log H_n − σ(n) > n/√(log n) for all sufficiently large n. This is a quantitative Lagarias criterion whose margin is unbounded in absolute terms.
3. Both statements also hold with n restricted to the colossally abundant numbers, given input (Ω_CA).
4. Each of these eventual sentences is provably equivalent, in ZFC, to a Π⁰₁ sentence.

## Results

| Statement | Status |
|---|---|
| Thm 1 (window law over all large n) | PROVED from Robin's Ω-theorem and Ramanujan's conditional bound |
| Thm 1 over CA numbers | CONDITIONAL on (Ω_CA): Robin's oscillation along CA numbers, as used in Hexagon 2612.01228 |
| Thm 2 (sharp bottom edge at c*_S under RH) | PROVED |
| Prop 3 (top edge: (a) cannot be dropped) | PROVED (Robin's unconditional inequality) |
| Cor 4 (new criteria 1–2) | PROVED |
| Exact value of c* | OPEN; c* ≥ 1.3932 |
| E(n) = (log n)^{−b₀}, b₀ < 1/2: is the criterion ⇔ (every zero has Re ρ ≤ 1 − b₀)? | OPEN |

## Score

4.5/10. One law covers four classical criteria and the new CA monotonicity theorem, with a sharp window on both sides. Each implication is short once Robin's and Ramanujan's estimates are given, so this is an organizing law rather than new analytic number theory.

## Not-a-renaming test

No single instance determines the window: which perturbations preserve RH-equivalence, and where the two edges are. In particular the instances do not give criteria 1–2 with an unbounded margin, nor the observation that the top edge is crossed by Robin's own unconditional inequality.

## Open questions

- Determine c* = liminf g(n)√log n under RH, presumably in terms of the zeros through Ramanujan's explicit formula.
- The intermediate scale: for b₀ ∈ (0, 1/2), is "g(n) + (log n)^{−b₀} > 0 eventually" equivalent to the zero-free half-plane Re s > 1 − b₀?
- A difference (monotonicity) form of the window law that recovers 2612.01228 in full.

## Credits

- Hexagon 2612.01228, "The Riemann hypothesis and the Lagarias difference on colossally abundant numbers" (Chen Yanxi).
- G. Robin (1984); J. Lagarias (2002); S. Ramanujan, with J.-L. Nicolas and G. Robin (1997); G. Caveney, J.-L. Nicolas, J. Sondow (arXiv 1211.6944) for the constant c_R.
