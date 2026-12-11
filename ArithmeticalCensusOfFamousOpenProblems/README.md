# An arithmetical census of famous open problems

**Status: informal, not independently audited.**

Where do famous open problems really sit in the arithmetical and analytical hierarchies? We place 40 named problems from number theory, combinatorics, real and complex geometry, analysis and PDE, dynamics, operator algebras, functional analysis and topology. Each row gives a proved upper bound as a ZFC-provable equivalence with a sentence of the stated level. Where a problem stays projective, the row gives its face-value cell and the reason the cell does not collapse. No row has a lower bound for the sentence itself: by the companion package CollapseDichotomyForAnalyticConjectures (Theorem 3), such a bound would be an independence proof.

Labels: **A** arithmetical, proved here or in the companion packages. **B** arithmetical modulo a named classical theorem not opened. **C** projective at face value, collapse plausible. **D** projective at face value, no collapse known.

## The table

| # | Problem | Level (upper bound) | Face value if higher | Method | Label |
|---|---|---|---|---|---|
| 1 | Riemann hypothesis | $\Pi^0_2$ (proved); $\Pi^0_1$ | $\forall s\in\mathbb C$ | compact rectangles; Davis–Matiyasevich–Robinson | A / B |
| 2 | Goldbach | $\Pi^0_1$ | — | bounded search | A |
| 3 | Twin primes | $\Pi^0_2$ | — | — | A |
| 4 | Collatz | $\Pi^0_2$ (generalised family $\Pi^0_2$-complete, Kurtz–Simon) | — | — | A |
| 5 | Lehmer | strong form $\Pi^0_1$, weak $\Sigma^0_2$ | — | computable Mahler measure | A |
| 6 | Schanuel | $\Pi^0_3$ | $\Pi^1_1$ | computable counterexamples (prior package) | A |
| 7 | abc | $\Pi^0_3$ | — | — | A |
| 8 | BSD (rank) | $\Pi^0_2$ | — | regulators, computable $L$-derivatives (modularity) | B |
| 9 | Littlewood | $\Pi^0_2$ | $\Pi^1_1$ | compactness | A |
| 10 | Erdős progressions ($k\ge4$) | $\Sigma^0_2$ per $k$; $\Pi^0_3$ | $\Pi^1_1$ | gluing | A |
| 11 | Erdős–Turán bases | $\Pi^0_2$ | $\Pi^1_1$ | compactness (closed counterexample class) | A |
| 12 | $R(5,5)=43$ | $\Delta^0_0$ | — | finite | A |
| 13 | Hadwiger–Nelson | each "$\chi\le k$" $\Pi^0_1$ | all colourings of $\mathbb R^2$ | de Bruijn–Erdős + Tarski | A |
| 14 | Erdős–Szekeres | $\Pi^0_1$ | — | Tarski per $n$ | A |
| 15 | Union-closed | $\Pi^0_1$ | — | — | A |
| 16 | Sunflower | $\Sigma^0_2$ | — | — | A |
| 17 | Lonely runner | $\Pi^0_1$ | $\Pi^1_1$ (real speeds) | reduction to integer speeds | B |
| 18 | Hadwiger (graphs) | $\Pi^0_1$ | — | — | A |
| 19 | Jacobian | $\Pi^0_1$ | over $\mathbb C$ | ACF$_0$ decidability | A |
| 20 | Sendov | $\Pi^0_1$ | over $\mathbb C$ | Tarski per degree | A |
| 21 | Smale 6 (relative equilibria) | $\Pi^0_1$ | real masses | Tarski, finiteness is first-order | A |
| 22 | Hilbert 16 (finiteness) | $\Pi^0_4$ | real fields, orbits | $\sigma$-compact + analytic return map | A |
| 23 | MLC / density of hyperbolicity | $\Pi^0_3$ / $\Pi^0_2$ | continuum | Carathéodory–Torhorst, computable $\psi$ | A |
| 24 | Navier–Stokes, periodic | $\Pi^0_3$ | $\Pi^1_1$ | Tao Thm 1.4 + density | A (modulo opened theorem) |
| 25 | Navier–Stokes, $\mathbb R^3$ (Clay) | — | $\Pi^1_1$ (∀ Polish, open matrix) | no compactness | D |
| 26 | 3D Euler blow-up | — | $\Sigma^1_1$ (∃ Polish, closed) | — | D |
| 27 | Kakeya, Hausdorff ($n\ge4$) | upper-Minkowski form $\Pi^0_2$ | $\Pi^1_1$ (∃ compact, $G_\delta$ for counterexamples) | dimension family $\Sigma^1_1$-complete | D |
| 28 | Square peg | — | $\Pi^1_1$ | squares degenerate | D |
| 29 | Furstenberg $\times2,\times3$ | — | $\Pi^1_1$ (∃ compact, $G_\delta$) | zero entropy is $G_\delta$ | D |
| 30 | Invariant subspace (Hilbert) | — | $\Pi^1_2$ | no weak compactness | D |
| 31 | Connes embedding (refuted) | $\Pi^0_2$ | beyond projective | Tsirelson + NPA | B |
| 32 | Kadison–Singer (solved) | $\Sigma^0_2$ | beyond projective | paving | B |
| 33 | Kaplansky zero-divisor/unit/idempotent | $\Pi^0_2$ | all groups | marked groups, compact | A |
| 34 | Banach–Mazur rotation | — | $\Pi^1_3$ (above Shoenfield) | exact transitivity | D |
| 35 | Andrews–Curtis | $\Pi^0_2$ | — | — | A |
| 36 | Smooth 4D Poincaré | $\Pi^0_2$ | — | PL = smooth in dim 4 | A |
| 37 | Whitehead asphericity | finite version $\Pi^0_3$ | $\Pi^1_1$ | infinite ambient complex | D |
| 38 | Borel conjecture | arithmetical in dim $\ge5$ via surgery (not established) | projective | — | C |
| 39 | Hilbert–Smith | — | $\Pi^1_1$ | non-compact action spaces | D |
| 40 | Hodge | arithmetical via Cattani–Deligne–Kaplan (not established) | $\Pi^1_1$ | — | C |

## The count (the verdict on claim 2)

* **29/40 arithmetical**: 25 proved, 4 modulo named theorems. By level: $\Delta^0_0$ 1, $\Pi^0_1$ 10, Boolean $\Sigma^0_1/\Pi^0_1$ 1, $\Sigma^0_2$ 2, $\Pi^0_2$ 9, $\Pi^0_3$ 5, $\Pi^0_4$ 1. Nothing arithmetical needed more than four quantifiers.
* **16 of those 29 are projective at face value and collapse**: compactness (RH on rectangles, Littlewood, Erdős–Turán, Kaplansky, Kadison–Singer), $\sigma$-compactness with analyticity or Tarski (Hilbert 16, Jacobian, Sendov, Smale 6, Hadwiger–Nelson), gluing (Erdős progressions), computable counterexamples (Schanuel), quantitative PDE theory (periodic NS), conformal analysis (MLC), operator-algebra equivalences (Connes).
* **2/40 plausibly collapse** (Borel, Hodge).
* **9/40 projective at face value with no known collapse**. Seven sit at $\Sigma^1_1/\Pi^1_1$ (NS on $\mathbb R^3$, Euler, Kakeya-Hausdorff, square peg, Furstenberg, Whitehead, Hilbert–Smith), one at $\Pi^1_2$ (invariant subspace) and one at $\Pi^1_3$ (Banach–Mazur rotation, the only item above the Shoenfield ceiling at face value).
* **0/40 have, or can have without an independence proof, a projective lower bound.**
* **Calibration.** The resolved problems in the list (Connes refuted, Kadison–Singer proved, Kaplansky unit refuted; also Duffin–Schaeffer and the $k=3$ Erdős case outside the list) were all settled *after* or *through* an arithmetical reformulation. None was settled by exploiting projective structure.

## Relation to the thesis

**Claim 2** (famous problems hide $\Sigma^1_1$ structure; analysts do not classify by projective complexity; the programme is to audit and port): **mostly false, with a precise true kernel.**

* False as a general description. About three quarters of the problems, and 16 of the 27 face-value projective ones, are arithmetical, via the problem's own compactness or rigidity.
* False as sociology. The descriptive set theory of analysis is an established field (Kechris–Louveau, Kechris–Louveau–Woodin, Becker, Bourgain, Bossard, Mattila–Mauldin). Tao's quantitative Navier–Stokes theorem is exactly such a classification result.
* Methodologically corrected. For a single sentence only upper bounds are available without an independence proof. For a conjecture's own instance family, lower bounds are disproofs.
* True kernel. Seven famous problems have a counterexample of face-value $\Sigma^1_1$ form, with no known collapse. By the $\Sigma^1_1$-completeness of the project's rings, each is literally equivalent to the unsolvability of one explicit polynomial system over $\mathcal O(\mathbb C^2)$ with $z_j,e^{2\pi iz_j}$ (or over Witt vectors with Frobenius and Verschiebung). The compiled instance is exactly as hard as the original, so this transports and does not attack. For these problems the cell they sit in is the cell in which the field's known technical obstacle lives.

## Prior art

Arithmetical forms of RH (Davis–Matiyasevich–Robinson; Lagarias), of Schanuel (our prior package), of complexity separations (our AbsolutenessOfTheComplexitySeparationQuestions). Generalised Collatz completeness (Kurtz–Simon). de Bruijn–Erdős compactness. Tarski's decision procedure. Tao's quantitative Navier–Stokes theorem (opened). The paving reformulation of Kadison–Singer (Anderson) and the operator-algebraic equivalences behind Connes (Kirchberg, Ozawa, Fritz, Junge et al.; refuted by Ji–Natarajan–Vidick–Wright–Yuen). We know of no prior census of this kind with explicit levels and face-value cells.

## Open questions

1. Lower any D row to arithmetic. The most promising are Kakeya-Hausdorff, via a multi-scale discretised equivalence, and Whitehead, via Howie's reductions.
2. Is the Banach–Mazur rotation problem ZFC-equivalent to a $\Pi^1_2$ sentence, so that it is Shoenfield-absolute?
3. Make rows 38 (Borel, dim $\ge5$) and 40 (Hodge) rigorous.
4. Lower Hilbert 16 from $\Pi^0_4$ and periodic NS and MLC from $\Pi^0_3$.

## Credits

All authors named in the table and in Proof.md; companion packages CollapseDichotomyForAnalyticConjectures and ArithmeticalFormsOfSixAnalyticConjectures. Project context: D. Ganz, Hexagon 2612.00734.

Files: [Proof.md](Proof.md).
