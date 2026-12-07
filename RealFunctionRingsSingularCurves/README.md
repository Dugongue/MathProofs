# RealFunctionRingsSingularCurves

**Status: written proof, not independently audited.**

## Question

Let X ⊂ R^N be a real algebraic curve defined over the real algebraic numbers, possibly singular. Hilbert's tenth problem asks whether polynomial systems with coefficients in Z[x₁,…,x_N] have solutions in a ring of functions on X.

The folder `RealFunctionRingsDimensionDichotomy` proves that this problem is undecidable for every ring of functions on a set of dimension ≥ 2. On curves it proves decidability except in three cases:
- C^k at non-ordinary singular points (cusps, tacnodes);
- Nash rings defined by neighbourhood restrictions on singular curves;
- germs of C⁰ or C^k functions at 0 ∈ R².

This folder settles the first case for k = 1 and closes the second.

## Results

| Statement | Status |
|---|---|
| **C¹ on singular curves is decidable.** For every real algebraic curve X with arbitrary singularities, solvability of polynomial systems in C¹(X) is decidable. If a C¹ solution exists, one exists that is semialgebraic near the singular points. | Proved |
| C¹ restriction criterion at a curve point: C¹ along each half-branch with derivatives from one linear form, plus vanishing of finitely many cross-branch divided differences between half-branches with the same tangent | Proved (curve case of Whitney/Glaeser C¹ theory, in a finite form) |
| At the cusp y² = x³, the system f⁴ = x⁵, f·y = s² passes every jet test at the singular point and is C⁰-solvable, but has no C¹ solution | Proved |
| Real-analytic sets of dimension ≤ 1 are coherent | Proved (classical) |
| On a real algebraic curve, Nash (resp. analytic) functions defined locally, on neighbourhoods, or globally all coincide | Proved from cited extension theorems (Cartan; Coste–Ruiz–Shiota) |
| Hence the six analytic and Nash rings on a singular curve have the same solvable systems, and the problem is decidable for each | Conditional on the sketch-level Theorem 6 of `RealFunctionRingsDimensionDichotomy` |
| C^k, k ≥ 2, at cusps and tacnodes | Open |
| C⁰ / C^k germs at 0 ∈ R² | Open |

## Method

- **C¹.** Whitney's C¹ extension theorem, applied near a singular point, reduces C¹-extendability to two conditions:
  - one-sided C¹ regularity along each half-branch, with derivatives given by a single linear form L₀;
  - for each pair of half-branches with the same tangent half-line, the condition [f(h(t)) − f(h′(t)) − L₀(h(t) − h′(t))] / |h(t) − h′(t)| → 0.
  
  For a section problem, the existence of half-sections satisfying both is a first-order condition. A weighted nearest-point choice produces a semialgebraic witness, and Puiseux expansions control its derivative. Global assembly uses the graph structure and flexibility lemmas of the earlier folders.
- **Nash and analytic.** Coherence of curves, plus Cartan's Theorem B (analytic) and the Coste–Ruiz–Shiota extension theorem for coherent Nash sets (Nash), make local and global definitions agree.

## Open questions

- C^k for 2 ≤ k < ∞ at non-ordinary singular points. The obstacle is a semialgebraic-witness theorem for problems whose unknowns include a full Whitney field linked by differential relations.
- Germs of continuous or C^k functions at 0 ∈ R². A polar blow-up reduces this to a section problem over a half-open annulus. A conic-structure lemma over a two-dimensional base is missing.
- Complexity bounds on curves; uniformity in X.

## Credits

- Whitney (1934) and Glaeser (1958): C¹ extension.
- Cartan (1957): Theorem B.
- Coste, Ruiz and Shiota: Nash extension for coherent Nash sets.
- Fernando and Ghiloni (arXiv:2506.18347): the coherence/extension characterisation and its statement for curves.
- Aschenbrenner and Thamrongthanyalak: definable Whitney problems (context).

No earlier statement of the decidability results was found in a light search.

Files: [Proof.md](Proof.md).
