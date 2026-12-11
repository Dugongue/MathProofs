# Mazur's finiteness property is Σ⁰₃-complete

Mazur's Conjecture 3 (1992/1995) predicts that, for every variety X over Q, the closure of X(Q) in X(R) has finitely many connected components. Bhargava–Burungale's theorem (Z is Diophantine in Q, arXiv 2611.16130) refutes it, and earlier packages give smooth projective counterexamples. Here we settle the logical complexity of the property itself.

For projective varieties over Q, "the closure of X(Q) has finitely many components" is a Σ⁰₃-complete property. For each j ≥ 1, "at most 2j components" is Π⁰₂-complete. So no algorithm, even one with access to the halting problem, decides whether a given projective variety satisfies Mazur's conjecture.

The hard instances form a computable family of geometrically integral projective varieties X_e, with c(X_e) equal to twice the number of runs of consecutive integers in the c.e. set W_e. The construction has four ingredients:
- a Diophantine "chain of gadgets" over Q;
- a stereographic compression of all witness coordinates, so that every gadget's rational points accumulate at two fixed junction points;
- Viray's explicit Châtelet bundle, which kills every rational boundary point;
- weak approximation on the remaining Châtelet fibres, which turns the closure into an exact product B × F.

On the positive side the property is always true on curves, on closed subvarieties of abelian varieties (via Faltings) and on homogeneous spaces. The number of components of a curve is computable from the effective Mordell bound announced by Alpöge et al., as used in Hexagon 2612.01144.

## Results

| Statement | Status |
|---|---|
| On projective X: "c(X) > k" is Σ⁰₂, "c(X) ≤ k" is Π⁰₂, "c(X) < ∞" is Σ⁰₃ | PROVED |
| Computable family X_e (geometrically integral, projective) with c(X_e) = 2·(number of runs of W_e) | PROVED (uses Bhargava–Burungale 2611.16130) |
| Mazur-finiteness for projective varieties over Q is Σ⁰₃-complete; not decidable relative to 0′ | PROVED |
| "c(X) ≤ 2j" is Π⁰₂-complete, and "c(X) > 2j" is Σ⁰₂-complete, for every j ≥ 1 | PROVED |
| Same results over every real number field in which Z is Diophantine (all totally real fields) | PROVED (same proof) |
| Closed subvarieties of abelian varieties are Mazur-finite | PROVED (Faltings 1991; likely folklore) |
| c(C) computable for curves of genus ≥ 2 | CONDITIONAL on the announced effective Mordell bound (Alpöge et al., as used in Hexagon 2612.01144) |
| Σ⁰₃-completeness on smooth projective varieties | OPEN; the "infinitely many components" half transfers to a resolution |
| Complexity on Zariski-dense instances; "connected" Π⁰₂-complete?; upper bound for non-proper X | OPEN |

Status: written proof, not independently audited.

## Open questions

1. Is Mazur-finiteness Σ⁰₃-complete on smooth projective varieties? On those with X(Q) Zariski dense?
2. Is "cl X(Q) connected" Π⁰₂-complete?
3. For X a subvariety of an abelian variety, is c(X) computable? This needs the closure of B(Q) in B(R), which is open beyond Waldschmidt's rank range.

## Credits

- M. Bhargava, A. Burungale, arXiv 2611.16130 (Z Diophantine in Q); Hexagon 2612.08971 (totally real fields).
- B. Viray, arXiv 0908.4440 (explicit Châtelet bundle with one pointless fibre); V. A. Iskovskikh (1971); Colliot-Thélène–Sansuc–Swinnerton-Dyer (1987, weak approximation for Châtelet surfaces); B. Poonen, JEMS 2009.
- B. Mazur (1992, 1995); G. Cornelissen, K. Zahidi, math/0006140; G. Faltings (1991).
- Hexagon 2612.01144 (Effective Campana and Faltings–Siegel bounds on abelian varieties) and 2612.01092 (Effective Shafarevich, isogeny and unfixed-conductor Northcott bounds), for the effective side.
- Builds on the packages MazurConjectureFailsForSmoothProjectiveVarieties, ExplicitSmoothProjectiveCounterexampleToMazur and WhereMazurConjectureSurvives, and on D. Ganz, Hexagon 2612.00860 (decidability frontier).
