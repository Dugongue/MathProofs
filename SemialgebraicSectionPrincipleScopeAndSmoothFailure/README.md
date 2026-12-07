# The semialgebraic section principle: scope, a smooth counterexample, and the placement of function rings

**Status: written proof, not independently audited.**

Hilbert's tenth problem over rings of continuous or differentiable functions on semialgebraic sets is $\Sigma_1$ if every solvable system has a *semialgebraic* solution: the semialgebraic section principle (SSP). This package corrects the scope of that principle, proves it in two structural cases, and places every function ring we know of between $\Sigma_1$ and $\Sigma^1_1$.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1.1 | SSP fails for $C^\infty$: $y^2=xg^2$, $y(1)=1$ has a $C^\infty$ solution on $[-1,1]$ (and on $S^1$) and no semialgebraic $C^\infty$ (= Nash) solution | PROVED (KILLS the $C^\infty$ case of the principle) |
| Cor 1.2 | $\mathrm{Sol}(C^\omega(X))\subsetneq\mathrm{Sol}(C^\infty(X))$ for compact $X$; the "$1$-complete under SSP" placement of $C^\infty$ rings is withdrawn | PROVED |
| Conj 1.3 / Prop 1.4 | If $C^\infty$ sections can be taken definable in $\mathbb R_{\exp}$, then H10($C^\infty$) is $\Sigma^0_2$ relative to $\mathrm{Th}(\mathbb R_{\exp})$, and arithmetical under Schanuel | CONJECTURE / CONDITIONAL |
| Prop 2.1 | Families with finite fibres: every continuous section is already semialgebraic | PROVED (elementary, from Hardt) |
| Prop 2.2 | Semialgebraically locally trivial families over compact bases: SSP$_0$ holds | PROVED (from Delfs–Knebusch) |
| Rem 2.3 | The $\Sigma_1$ consequence of SSP needs no compactness ($C^0(\mathbb R^d)$) | PROVED |
| §3 | Upper-bound criterion (finite-code witnesses), hardness criterion (product of lines), and the placement table | PROVED / table |

## Known versus new

* KNOWN (cited): SSP$_0$ for linear systems (Fefferman–Kollár; Malagutti), $C^m$ semialgebraic bundles over the plane (Fefferman–Luli) and over curves (Bierstone–Campesato), definable Michael selection (Aschenbrenner–Thamrongthanyalak); semialgebraic $C^\infty$ = Nash (Bochnak–Coste–Roy).
* NEW here: the observation that the $C^\infty$ form of the principle is false and its consequence for the placement table; Propositions 2.1–2.2 as section principles (elementary consequences of known theorems); the criteria and the table.

## Open questions

1. SSP$_k$ for nonlinear families, $k<\infty$, at the degeneration strata (Prop 2.2 shows this is the only open part).
2. Is H10($C^\infty(X)$) arithmetical? Is Conjecture 1.3 true?
3. Is there a natural function-ring Diophantine problem strictly between arithmetical and $\Sigma^1_1$-complete?

## Credits

Hardt; Delfs and Knebusch; Bochnak, Coste and Roy; Coste, Ruiz and Shiota; Fefferman and Kollár; Malagutti; Fefferman and Luli; Bierstone and Campesato; Aschenbrenner and Thamrongthanyalak; Macintyre and Wilkie.

Files: [Proof.md](Proof.md). Companion: AnalyticCompletenessOfDiophantineProblemsInTwoVariables.
