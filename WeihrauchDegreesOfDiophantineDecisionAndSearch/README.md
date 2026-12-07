# Weihrauch degrees of Diophantine decision and search

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.**

Where the decision and search problems of Hilbert's tenth problem sit in the Weihrauch lattice, from $\mathbb Z$ to entire functions on $\mathbb C^2$ with $z_j,e^{2\pi iz_j}$ (where solvability is $\Sigma^1_1$-complete).

| # | Statement | Status |
|---|---|---|
| 2.1 | Over $\mathbb Z$: "some system in a list is solvable" $\equiv_W$ LPO, parallel $\equiv_W$ lim; one discrete system is strictly below LPO and its parallelisation strictly below lim; "infinitely many in a list" $\equiv_W$ LPO$'$; search computable | PROVED |
| 3.2 | Two-variable entire functions, one entire parameter: decision $\equiv_W\chi_{\Pi^1_1}$, search $\equiv_W\mathrm C_{\mathbb N^{\mathbb N}}$; these are incomparable; parameter-free versions strictly weaker; no hyperarithmetical search realizer | PROVED |
| 4.1 | A family of two-variable systems whose solvable instances are exactly the halting set, with no hyperarithmetical search, versus computable search over $\mathbb Z$: Weihrauch reducibility separates problems with the same solvable set | PROVED |
| 5.1 | The functions coded in an $\omega$-model $M$ form a positive-existentially closed subring iff every computable ill-founded tree has a path in $M$; with parameters iff $M$ is a $\beta$-model; HYP fails | PROVED |
| 6 | Section problems over $C^k(X)$: $\le_W\mathrm C_{\mathbb N^{\mathbb N}}$; computable under the semialgebraic section principle ($k<\infty$) | PROVED / CONDITIONAL |

What collapsed: the expectation "deciding one Diophantine equation over $\mathbb Z$ is Weihrauch-equivalent to LPO" is false for discrete instances; it holds for the list version.

Known versus new: the Weihrauch facts about LPO, lim, LPO$'$, $\chi_{\Pi^1_1}$, $\mathrm C_{\mathbb N^{\mathbb N}}$ and $\beta$-models are standard (Brattka, Gherardi, Pauly; Kihara, Marcone, Pauly; Simpson). The classifications of the Diophantine problems above were not found in the literature.

Files: [Paper.md](Paper.md). Companion: HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete.
