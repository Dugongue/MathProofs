# Solution-count levels under single-fold representations

Status: written proof, not independently audited.

How hard is it to decide how many solutions a Diophantine equation has? Davis (1972) proved that $\{P:\#P\in M\}$ is undecidable for every nontrivial $M\subseteq\{0,1,\dots,\aleph_0\}$, but the exact arithmetical levels depended on Matiyasevich's finite-fold / single-fold problem. That problem is now claimed solved: an OpenAI preprint (24 Sep 2026) proves single-fold representations over $\mathbb N$, and Cantone–Omodeo (arXiv 2611.38234) give a simplified proof. This package works out the exact consequences, names the hypothesis wherever it is used, and identifies which parts are unconditional because of Miller–Shlapentokh's single-fold theorem over polynomial rings $D[T]$.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | For every $M\subseteq\omega+1$ with $M\cap\omega$ computable, $\{e:|W_e|\in M\}$ is $m$-c.e.-complete or co-$m$-c.e.-complete ($m$ = number of changes of $\chi_M$ on $\omega$, when finite and the limit agrees with $\chi_M(\omega)$). Otherwise it is $\Sigma_2$-complete ($\omega\notin M$) or $\Pi_2$-complete ($\omega\in M$). | PROVED (routine computability; not found stated) |
| 2.3 | $\{P:\#P\in M\}\equiv_m\{e:\lvert W_e\rvert\in M\}$, so its exact level is given by 1.1 | UNCONDITIONAL over $D[T]$ (any computable char-0 domain $D$, e.g. $\mathbb Z[T]$); CONDITIONAL on single-fold (SF) over $\mathbb N$; over $\mathbb Z$ CONDITIONAL on finite-fold for Inf/Fin-type $M$, and needs in addition a single-fold definition of $\mathbb N$ in $\mathbb Z$ for general $M$ |
| 2.3 | In particular "infinitely many integer solutions" is $\Pi_2$-complete (Turing degree $0''$) and "exactly $k$" is d.c.e.-complete | CONDITIONAL (FF / SF); unconditional over $\mathbb Z[T]$. Inf over $\mathcal O_k[T]$ KNOWN (Miller–Shlapentokh Cor. 5.12) |
| 2.4 | Without SF/FF, the constructions available over $\mathbb Z$ give only $\Sigma_1$/$\Pi_1$-hardness (Davis's theorem with levels) | PROVED |
| 3.1 | Any total bound $h$ on solution heights for equations with finitely many solutions satisfies $h\oplus0'\ge_T0''$; any bound for equations with a unique solution computes $0'$ | CONDITIONAL (FF / SF); unconditional over $D[T]$. Answers Tyszka's computable-bound question negatively under SF |
| 4.1 | "$P$ is a single-fold representation" is $\Pi_1$-complete; "$P$ is finite-fold" is $\Pi_3$-complete; "all but finitely many fibres infinite" is $\Sigma_3$-complete | (a) PROVED; (b),(c) CONDITIONAL on FF over $\mathbb N,\mathbb Z$, unconditional over $D[T]$ |
| 5 | Ladder $\Sigma_1,\Pi_1,$ all finite Ershov levels, $\Pi_2/\Sigma_2,\Sigma_3,\Pi_3$ realised by solution-count questions about one polynomial | as above |

## Known vs new

KNOWN and cited: Davis 1972; Smoryński 1977 (c.e. criterion for exponential equations, recovered here as a special case of 1.1); Raatikainen 2003 (exponential Inf/Fin are $\Pi_2$/$\Sigma_2$-complete); Matiyasevich 1974/2010; Davis–Matiyasevich–Robinson 1976; Miller–Shlapentokh 2021 (Thm 4.9 single-fold over $D[T]$; Cor. 5.12 Inf over $\mathcal O_k[T]$ $\Pi_2$-complete); the single-fold theorem (OpenAI preprint 2026; Cantone–Omodeo arXiv 2611.38234), which is not checked here.
New here (not found in the literature): the full level classification 1.1/2.3 for every computable $M$, the unconditional version over every $D[T]$, the bound-function degree statement 3.1(a), and the index sets of the fold properties (4.1).

## Open

* Does $\mathbb N$ have a single-fold Diophantine definition over $\mathbb Z$? (Needed for "exactly $k$ integer solutions" to be d.c.e.-complete over $\mathbb Z$.)
* Is "only finitely many infinite fibres" $\Sigma_4$-complete?
* Independent verification of the single-fold theorem.

## Credits

M. Davis; C. Smoryński; P. Raatikainen; Yu. Matiyasevich; J. Robinson; R. Miller and A. Shlapentokh; D. Cantone, E. G. Omodeo, L. Cuzziol, A. Casagrande, F. Fabris; A. Tyszka; the authors of the OpenAI single-fold preprint.
