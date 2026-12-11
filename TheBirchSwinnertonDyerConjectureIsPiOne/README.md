# The Birch–Swinnerton-Dyer conjecture is a Π⁰₁ statement

**Status: informal, not independently audited.** No computation is used as proof. BSD is **not** claimed for any new curve.

**Question.** Where does the Birch–Swinnerton-Dyer conjecture sit in the arithmetical hierarchy? Its three ingredients look expensive:
- "rank E(ℚ) ≥ r" is Σ⁰₁ (search for points);
- "ord_{s=1} L(E,s) ≥ r" is Π⁰₁ (vanishing of computable reals);
- "Ш(E/ℚ) is finite" is Σ⁰₂ (package TateShafarevichFinitenessIsSigmaTwo), so "Ш finite for every E/ℚ" is a Π⁰₃ sentence.

A naive count therefore puts the conjecture for all curves at Π⁰₂ or Π⁰₃.

**Answer.** The full conjecture, formula included, is Π⁰₁, like the Riemann hypothesis. The set of elliptic curves over ℚ for which BSD fails is computably enumerable, so a counterexample, if one exists, has a finite certificate. The formula is what lowers the level: it bounds itself. With #Ш ≥ 1, the formula gives a computable upper bound on the regulator, and so a bounded search for generators. With an effective lower bound for canonical heights, it gives a computable lower bound for the first non-vanishing derivative L^{(r)}(E,1), and so a decision procedure for the analytic rank. Every unbounded search left in the statement is universal.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | There is an algorithm that sends each Weierstrass equation E/ℚ to a Π⁰₁ formula Ψ(E) with Ψ(E) ⇔ BSD(E): rank = analytic rank r, Ш finite, and L^{(r)}(E,1)/r! = Ω·Reg·#Ш·∏c_p/#E(ℚ)_tors². So {E : BSD(E) fails} is c.e., and "BSD holds for every E/ℚ" is equivalent to a Π⁰₁ sentence | PROVED, modulo cited effectivity facts (L-derivatives computable via modularity; Silverman's explicit bound on h − ĥ; computability of n-Selmer groups), all cited by name, not opened |
| 2 | The half "rank ≤ analytic rank" of weak BSD, for all E/ℚ, is Π⁰₁. Weak BSD (rank = analytic rank) for all E/ℚ is Π⁰₂. It becomes Π⁰₁ given two computable bounds, a regulator upper bound ρ(E) (as in Lang's conjecture) and a lower bound λ(E, r) for the leading coefficient |L^{(r)}(E,1)| at r = ord; either one alone leaves Π⁰₂ | PROVED (elementary). Π⁰₁-ness of weak BSD alone: OPEN |
| 3 | Diophantine form: there is an explicit polynomial F ∈ ℤ[a, b, x₁, …, x_m] such that E_{a,b} fails BSD ⇔ F(a, b, x) = 0 has a solution in ℚ^m. So BSD for all curves is equivalent to the nonexistence of rational zeros of one polynomial | PROVED from Thm 1 + MRDP + Bhargava–Burungale (ℤ Diophantine in ℚ, arXiv 2611.16130) |
| 4 | Over a global function field K, BSD(E/K) is **decidable**, uniformly in E | PROVED modulo Tate's inequality rank ≤ ord and the Kato–Trihan theorem (cited by name, not opened); likely folklore in the Artin–Tate form |
| 5 | Same as Thm 1 for E over a number field K and for modular abelian varieties over ℚ, whenever the L-function is known to have analytic continuation and functional equation (e.g. through modularity) and Selmer groups are computable | PROVED modulo those inputs (remark) |
| 6 | Logical consequences: if full BSD is undecidable in a sound theory containing Robinson arithmetic, it is true; the conjecture cannot be "false but unrefutable" | PROVED (standard for Π⁰₁ sentences) |

## The hierarchy picture

| Statement over all E/ℚ | Naive level | Level proved here |
|---|---|---|
| rank ≤ analytic rank | Π⁰₁ | Π⁰₁ |
| analytic rank ≤ rank | Π⁰₂ | Π⁰₂ (Π⁰₁ under computable regulator upper and leading-coefficient lower bounds) |
| Ш finite | Π⁰₃ | Π⁰₃ (TateShafarevichFinitenessIsSigmaTwo) |
| full BSD (rank, Ш, formula) | Π⁰₃ | **Π⁰₁** |
| BSD over F_q(t), one curve | — | decidable |

The formula is the strongest statement and the lowest in the hierarchy. Each weakening removes one self-bound and climbs a level.

## Prior art and novelty

Manin observed that BSD makes ranks computable (folklore, credited); our Theorem 1 is a different statement (the truth set of BSD is co-c.e.). That RH is Π⁰₁ is classical (Davis–Matiyasevich–Robinson; Lagarias's criterion). We did not find Theorem 1 stated. A recent survey of number-theoretic Π⁰₁ statements (Nayebi, arXiv 2311.09464, checked) does not mention BSD. The ingredients are standard, and the theorem may be folklore. Theorem 4 is close to the known use of the Artin–Tate formula to verify the Tate conjecture for given surfaces.

## Open questions

1. Is weak BSD (no formula) for all E/ℚ equivalent to a Π⁰₁ sentence without extra effective bounds (regulator from above, leading Taylor coefficient from below)?
2. Is "Ш(E/ℚ) finite for all E" Π⁰₂, or even Π⁰₁, without the formula? (TateShafarevichFinitenessIsSigmaTwo, Row 8.)
3. Over number fields without known modularity, is BSD even arithmetical in a useful sense? (The L-function is then not known to be defined at s = 1.)

## Credits

B. Birch, H. P. F. Swinnerton-Dyer, J. Tate, Yu. I. Manin, J. H. Silverman (difference of heights), H. Minkowski, J. Cremona (algorithms for L-derivatives, periods, Tamagawa numbers), S. Siksek (saturation), J. W. S. Cassels, E. Schaefer, M. Stoll (descent), A. Wiles, R. Taylor, C. Breuil, B. Conrad, F. Diamond (modularity), K. Kato, F. Trihan, J. S. Milne, T. Shioda (function fields), M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich (MRDP), M. Bhargava, A. Burungale (ℤ Diophantine in ℚ), J. Lagarias. Builds on the packages TateShafarevichFinitenessIsSigmaTwo and AnnouncedHeightLowerBoundsTorsionAndRanks.

Files: [Proof.md](Proof.md).
