# The semialgebraic section principle: scope, a smooth counterexample, and the placement of function rings

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.**

Hilbert's tenth problem over rings of continuous or differentiable functions on semialgebraic sets (defined over $\mathbb Q$) is $\Sigma_1$ if every solvable system has a *semialgebraic* solution: the semialgebraic section principle (SSP). This package corrects the scope of that principle, proves it in two structural cases, and places the function rings we know of between $\Sigma_1$ and $\Sigma^1_1$.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1.1 | SSP fails for $C^\infty$: $y^2=xg^2$, $y(1)=1$ has a $C^\infty$ solution on $[-1,1]$ (and on $S^1$) and no semialgebraic $C^\infty$ (= Nash) solution | PROVED (verified) |
| Cor 1.2 | $\mathrm{Sol}(C^\omega(X))\subsetneq\mathrm{Sol}(C^\infty(X))$ for compact $X$, $\dim X\ge1$; the "$1$-complete under SSP" placement of $C^\infty$ rings is withdrawn | PROVED (proof repaired: the coordinate pull-back fails for disconnected $X$; a Nash-arc system is used) |
| Conj 1.3 / Prop 1.4 | If $C^\infty$ sections can be taken definable in $\mathbb R_{\exp}$ **without parameters**, then H10($C^\infty$) is $\Sigma^0_2$ relative to $\mathrm{Th}(\mathbb R_{\exp})$, and arithmetical under Schanuel | CONJECTURE / CONDITIONAL (hypothesis corrected) |
| Prop 2.1 | Families with finite fibres: every continuous section is already semialgebraic | PROVED (from Hardt) |
| Prop 2.2 | Semialgebraically locally trivial families over compact bases: SSP$_0$ holds | PROVED (second proof added, from the triangulation theorem) |
| Rem 2.3 | Under SSP$_0$ for the base $\mathbb R^d$, H10($C^0(\mathbb R^d)$) is $\Sigma_1$ (no compactness needed) | PROVED (corrected: "undecidable $\Rightarrow$ 1-complete" was a false inference) |
| §3 | Upper-bound criterion, hardness criterion (now stated precisely), Cor 3.1, placement table | PROVED / table (one row corrected) |

## Known versus new

* KNOWN (cited, not re-read during the audit): SSP$_0$ for linear systems (Fefferman–Kollár; Malagutti), $C^m$ semialgebraic bundles over the plane (Fefferman–Luli) and over curves (Bierstone–Campesato); definable selection results of Aschenbrenner–Thamrongthanyalak; semialgebraic $C^\infty$ = Nash (Bochnak–Coste–Roy).
* NEW here (not found in the literature; it is an elementary observation): the $C^\infty$ form of the principle is false globally (it is true for germs, by Artin approximation), and its consequence for the placement table; Propositions 2.1–2.2 as section principles (elementary consequences of known theorems); the criteria and the table.

## Audit (2026-12-07)

| Item | Verdict | Note |
|---|---|---|
| Prop 1.1 | VERIFIED | Nash functions are analytic (BCR 8.1.8); identity principle on the connected interval / circle |
| Cor 1.2 | FALSE as argued, GAP-REPAIRED | "pull back along a coordinate" fails on $[-1,-\tfrac12]\cup[\tfrac12,1]$ (analytic solution exists); repaired with a Nash arc and rational $a<b$ |
| Conj 1.3 / Prop 1.4 | GAP-REPAIRED | with real parameters the "$\exists c\,\forall k$" step is not first-order; parameter-free definability required |
| Prop 2.1 | VERIFIED-MODULO-UNREAD (Hardt triviality) | connectedness argument re-derived |
| Prop 2.2 | VERIFIED-MODULO-UNREAD (textbook triangulation) | Delfs–Knebusch relative comparison not read; replaced by a direct approximation-and-retraction argument |
| Rem 2.3 | FALSE inference corrected; one claim GAP-OPEN | "$\Sigma_1$ and undecidable $\Rightarrow$ 1-complete" is false (needs $m$-hardness); "no infinite discrete structure is Diophantine" is unproved unconditionally (equivalent in spirit to SSP$_0$) |
| Criterion U, Cor 3.1 | VERIFIED | |
| Criterion H | GAP-REPAIRED | restated with the exact hypotheses (R1)–(R4) and an injective orbit $\lambda^n(d_0)$ |
| Table | one row FALSE, corrected | $\mathbb C(t)$ is open, not settled; hardness rows rest on an earlier package not re-audited |
| Setting | GAP-REPAIRED | $X$ must be defined over $\mathbb Q$ (or $\mathbb R_{\mathrm{alg}}$) |

## Open questions

1. SSP$_k$ for nonlinear families, $k<\infty$, near the set where the family is not locally trivial.
2. Is H10($C^\infty(X)$) arithmetical? Is the parameter-free Conjecture 1.3 true?
3. Is there a natural function-ring Diophantine problem strictly between arithmetical and $\Sigma^1_1$-complete?
4. Unconditionally: can a positive-existential system over $C^0(\mathbb R^2)$ force a solution with infinitely many isolated zeros?

## Credits

Hardt; Delfs and Knebusch; Bochnak, Coste and Roy; Coste, Ruiz and Shiota; Fefferman and Kollár; Malagutti; Fefferman and Luli; Bierstone and Campesato; Aschenbrenner and Thamrongthanyalak; Macintyre and Wilkie; Artin.

Files: [Proof.md](Proof.md). Companion: AnalyticCompletenessOfDiophantineProblemsInTwoVariables.
