# Solution-count levels under single-fold representations

Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. See "Audit (2026-12-07)" below: one statement (4.1(c) over general $D[T]$) is open as stated, two proofs were repaired.

How hard is it to decide how many solutions a Diophantine equation has? Davis (1972) proved that $\{P:\#P\in M\}$ is undecidable for every nontrivial $M\subseteq\{0,1,\dots,\aleph_0\}$, but the exact arithmetical levels depended on Matiyasevich's finite-fold / single-fold problem. That problem is now claimed solved: an OpenAI preprint (24 Sep 2026) proves single-fold representations over $\mathbb N$, and Cantone–Omodeo (arXiv 2611.38234) give a simplified proof. This package works out the exact consequences, names the hypothesis wherever it is used, and identifies which parts are unconditional because of Miller–Shlapentokh's single-fold theorem over polynomial rings $D[T]$.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | For every $M\subseteq\omega+1$ with $M\cap\omega$ computable, $\{e:|W_e|\in M\}$ is $m$-c.e.-complete or co-$m$-c.e.-complete ($m$ = number of changes of $\chi_M$ on $\omega$, when finite and the limit agrees with $\chi_M(\omega)$). Otherwise it is $\Sigma_2$-complete ($\omega\notin M$) or $\Pi_2$-complete ($\omega\in M$). | PROVED (routine computability; not found stated) |
| 2.3 | $\{P:\#P\in M\}\equiv_m\{e:\lvert W_e\rvert\in M\}$, so its exact level is given by 1.1 | UNCONDITIONAL over $D[T]$ (any computable char-0 domain $D$, e.g. $\mathbb Z[T]$); CONDITIONAL on single-fold (SF) over $\mathbb N$; over $\mathbb Z$ CONDITIONAL on finite-fold for Inf/Fin-type $M$, and needs in addition a single-fold definition of $\mathbb N$ in $\mathbb Z$ for general $M$ |
| 2.3 | In particular "infinitely many integer solutions" is $\Pi_2$-complete (Turing degree $0''$) and "exactly $k$" is d.c.e.-complete | CONDITIONAL (FF / SF); unconditional over $\mathbb Z[T]$. Inf over $\mathcal O_k[T]$ KNOWN (Miller–Shlapentokh Cor. 5.12) |
| 2.4 | Without SF/FF, the constructions available over $\mathbb Z$ give only $\Sigma_1$/$\Pi_1$-hardness (Davis's theorem with levels) | PROVED |
| 3.1 | Any total bound $h$ on solution heights for equations with finitely many solutions satisfies $h\oplus0'\ge_T0''$; any bound for equations with a unique solution computes $0'$ | CONDITIONAL (FF / SF); unconditional over $D[T]$. Answers Tyszka's computable-bound question negatively under SF |
| 4.1 | "$P$ is a single-fold representation" is $\Pi_1$-complete; "$P$ is finite-fold" is $\Pi_3$-complete; "all but finitely many fibres infinite" is $\Sigma_3$-complete | (a) PROVED; (b),(c) CONDITIONAL on FF over $\mathbb N,\mathbb Z$; (b) unconditional over $D[T]$; Corrected: (c) over $D[T]$ only for $D=\mathcal O_k$ ($k$ totally real) or with parameters restricted to $\mathbb N$, open in general |
| 5 | Ladder $\Sigma_1,\Pi_1,$ all finite Ershov levels, $\Pi_2/\Sigma_2,\Sigma_3,\Pi_3$ realised by solution-count questions about one polynomial | as above |

## Known vs new

KNOWN and cited: Davis 1972; Smoryński 1977 (c.e. criterion for exponential equations, recovered here as a special case of 1.1); Raatikainen 2003 (exponential Inf/Fin are $\Pi_2$/$\Sigma_2$-complete); Matiyasevich 1974/2010; Davis–Matiyasevich–Robinson 1976; Miller–Shlapentokh 2021 (Thm 4.9 single-fold over $D[T]$; Cor. 5.12 Inf over $\mathcal O_k[T]$ $\Pi_2$-complete); the single-fold theorem (OpenAI preprint 2026; Cantone–Omodeo arXiv 2611.38234), which is not checked here.
New here (not found in the literature): the full level classification 1.1/2.3 for every computable $M$, the unconditional version over every $D[T]$, the bound-function degree statement 3.1(a), and the index sets of the fold properties (4.1).

## Open

* Does $\mathbb N$ have a single-fold Diophantine definition over $\mathbb Z$? (Needed for "exactly $k$ integer solutions" to be d.c.e.-complete over $\mathbb Z$.)
* Is "only finitely many infinite fibres" $\Sigma_4$-complete?
* Independent verification of the single-fold theorem.

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Sources read for the audit: the OpenAI single-fold preprint (Theorem 1.1, Corollary 1.2, Sections 2–7), Cantone–Omodeo arXiv 2611.38234 (introduction, Section 9, Appendix A), Miller–Shlapentokh arXiv 1706.03302 (Definition 1.1, Proposition 3.1, Section 4 including Theorems 4.3, 4.8, 4.9).

| Statement | Verdict | Note |
|---|---|---|
| 1.1 (index sets $C_M$) | VERIFIED | re-derived both directions; FOLKLORE-LIKELY (special cases classical: Smoryński's criterion, $\{e:|W_e|=k\}$ d.c.e.-complete) |
| 2.1 (upper bounds) | VERIFIED | |
| 2.2(a) over $\mathbb N$ | VERIFIED-MODULO [OpenAI Thm 1.1, read] | the theorem is exactly SF over $\mathbb N$, auxiliary variables counted |
| 2.2(b) over $D[T]$ | VERIFIED-MODULO [Miller–Shlapentokh Thm 4.9 and Prop. 3.1, read] | Thm 4.9 is for subsets of $\mathbb Z$; the use composes the Cantor polynomial with an unknown $x$ constrained to $\mathbb N$, which is legitimate because a Diophantine definition in their sense holds for all ring elements. The case $\mathbb Q\subseteq D$ is proved in the source only by reference ("verbatim" as their Theorem 3.14) |
| 2.2(c) over $\mathbb Z$ | VERIFIED | as an implication from FF, resp. SF together with $\mathrm{SF}_{\mathbb N\subseteq\mathbb Z}$ |
| 2.3, 2.4 | VERIFIED-MODULO (as 2.2) | |
| 3.1(a), (b) | VERIFIED | implications from FF / SF |
| 3.1(c) | GAP-REPAIRED | "height of coefficients" undefined for a general $D$; repaired with a height having finitely many elements below each bound |
| 4.1(a), (b) | VERIFIED | |
| 4.1(c) over $\mathbb N$ | VERIFIED | |
| 4.1(c) over $\mathbb Z$ | GAP-REPAIRED | the written proof gives negative parameters empty fibres, so the property never holds; repaired by a two-sided encoding |
| 4.1(c) over $D[T]$, general $D$ | GAP-OPEN | same defect for parameters $a\notin\mathbb N$; repaired only where $D[T]\setminus\mathbb N$ is Diophantine ($D=\mathcal O_k$, $k$ totally real, by Denef/Zahidi); the $\mathbb N$-parameter variant holds for all $D$ |
| 5 (ladder) | VERIFIED-MODULO | inherits 4.1(c) as corrected |

Hypothesis audit for this package: SF as used (unknowns in $\mathbb N$) matches the OpenAI statement exactly. Any use over $\mathbb Z$ with exact counts needs the separate hypothesis $\mathrm{SF}_{\mathbb N\subseteq\mathbb Z}$, which no source proves. The formalisation claim could not be inspected; Cantone–Omodeo note that no human check of the formal statement is documented.

## Credits

M. Davis; C. Smoryński; P. Raatikainen; Yu. Matiyasevich; J. Robinson; R. Miller and A. Shlapentokh; D. Cantone, E. G. Omodeo, L. Cuzziol, A. Casagrande, F. Fabris; A. Tyszka; the authors of the OpenAI single-fold preprint.
