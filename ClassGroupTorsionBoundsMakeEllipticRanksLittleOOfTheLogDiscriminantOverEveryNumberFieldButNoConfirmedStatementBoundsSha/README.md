# Class-group torsion bounds make elliptic ranks o(log disc) over every number field, but no confirmed statement bounds Ш

**Status: written proof, not independently audited.** Uses the confirmed statements of Alpöge et al. (class-group ℓ-torsion, HeightGap, and Szpiro for the conductor form). §4 is an audit of the statement files.

## Summary

Which of the 41 confirmed statements give rank or Selmer information over a number field K, and does any of them decide the genus-one layer?

**Theorem 1 (2-Selmer bound).** For E: y² = f(x) over K with Δ = disc f and every g ≥ 1:

dim Sel²(E/K) ≤ 3ω_K(2Δ) + 3(r_1 + r_2) + (3 log|D_K| + log N(Δ))/((g+1) log 2) + 3 log₂ C(3d, 2, g).

The proof combines the x − T descent map, the S-unit/class-group count for L(S,2), and the confirmed bound #Cl(F)[2] ≤ C|D_F|^{1/(g+1)} applied to the cubic algebra K[x]/(f).

**Corollary 2.** rank E(K) ≤ η log N(Δ) + 3 log|D_K| + C(η, d) for every η > 0. So ranks are o(log N(Δ)) over every number field, with explicit constants. With the confirmed Szpiro inequality the same holds with the conductor in place of Δ.

**Theorem 3 (point counts).** #{P ∈ E(K) : ĥ(P) ≤ T} ≤ B(√(BT)+1)^{η log N(Δ) + 3 log|D_K| + C(η,d)}, which is N(Δ)^{o(1)} for fixed T. This uses the lattice-count clause of HeightGap.

**Corollary 4.** The reduction RANK(K) ≤_T GO(K) is truth-table with N(Δ)^{o(1)} queries for fixed K.

**Audit.**
- What the confirmed statements give: lower bounds for heights and regulators, upper bounds for torsion, counts, Selmer ranks and discriminants, and big Galois images.
- What none of them mentions: Ш, L(E,s), BSD, parity, rank stability, or an upper bound for regulators.
- What follows: they bound the size of every genus-one-hub computation, but they do not change its Turing degree.
- The families asked about each have the same status:
  - CM curves: nothing CM-specific among the 41.
  - Bounded conductor: decidable for each fixed bound, but not uniformly.
  - Full rational 2-torsion: explicit Sel² and second descent, but the same Ш failure set.

## What changed versus earlier packages

- **EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds** (Theorem 4, over ℚ): the rank bound is extended to every number field, with explicit dependence on d and D_K. The point-count and query-count consequences are added.
- **AnnouncedHeightLowerBoundsTorsionAndRanks**: its "the announcement does not compute ranks" observation is extended to the full list of 41 statements, now confirmed, for each family asked about.
- **ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain**: confirms that Ш/BSD stays in the "not discharged" column for the genus-one layer.

## Open questions

1. Does any combination of the 41 bound Ш[2] on average or in a thin family? Not from the statements as written.
2. An o(log N) rank bound of Mestre's shape, log N / log log N, needs GRH for L(E,s), which is not among the 41.
3. Sharpen 3ω_K(2Δ) using the norm condition and local images.

## Credits

Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971). A. Brumer and K. Kramer; A. Brumer and J. H. Silverman; E. Schaefer and M. Stoll; J. W. S. Cassels; C. Hermite. Ellenberg–Venkatesh observed the shape "ℓ-torsion bounds give strong rank bounds".
