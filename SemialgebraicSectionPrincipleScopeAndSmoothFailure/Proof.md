# The semialgebraic section principle: where it holds, where it fails, and the placement of function rings

Status: written proof, not independently audited.

## 0. Setting

$X\subseteq\mathbb R^N$ is a semialgebraic set. $\mathcal C\in\{C^0,C^k,C^\infty\}$. $\mathrm{H10}(\mathcal C(X))$ is the set of polynomial systems $P(x,y)=0$ (coefficients in $\mathbb Z$, the coordinates $x$ as constants) having a solution $y\in\mathcal C(X)^m$. A solution is a $\mathcal C$-section of the semialgebraic family $E=\{(x,y):x\in X,P(x,y)=0\}\to X$.

**Semialgebraic section principle** (as formulated in MyhillCollapseForDiophantineProblems, §4): SSP$_k$ says that if a semialgebraic family over $X$ has a $C^k$ section, then it has a semialgebraic $C^k$ section. Under SSP$_k$, $\mathrm{H10}(C^k(X))$ is $\Sigma_1$: enumerate semialgebraic candidates and check each with Tarski's decision procedure. "Is $C^k$ and satisfies $P=0$" is first-order over $\mathbb R$ for $k<\infty$.

## 1. SSP fails for $C^\infty$

**Proposition 1.1.** SSP$_\infty$ is false, already over $X=[-1,1]$ and over the circle $S^1$.

*Proof.* A semialgebraic $C^\infty$ function on an open semialgebraic set is a Nash function, hence real-analytic (Bochnak–Coste–Roy, *Real Algebraic Geometry*, Prop. 8.1.8). Consider the system
$$y^2=x\,g^2,\qquad y-1=(x-1)\,h$$
in the unknowns $y,g,h$ over $X=[-1,1]$ (on $S^1\subset\mathbb R^2$ use $x=x_1$ and the point $(1,0)$).

*It has a $C^\infty$ solution.* Let $g(x)=e^{1-1/x}$ for $x>0$ and $g=0$ for $x\le0$, and $y=\sqrt x\,g$ for $x>0$, $y=0$ for $x\le0$. Every derivative of $\sqrt x\,e^{-1/x}$ tends to $0$ as $x\to0^+$, so $y$ is $C^\infty$. $y(1)=1$, so $h=(y-1)/(x-1)$ is $C^\infty$ by Hadamard's lemma.

*It has no Nash (or real-analytic) solution.* On $[-1,0)$, $xg^2\le0\le y^2$ forces $y=0$. An analytic $y$ vanishing on an interval vanishes on the connected set $X$, contradicting $y(1)=1$. $\square$

**Corollary 1.2.** On compact $X$ of every dimension $\ge1$ (pull back along a coordinate), $\mathrm{Sol}(C^\omega(X))\subsetneq\mathrm{Sol}(C^\infty(X))$. The witness-ring transfer that gives $\mathrm{H10}(C^\omega)=\mathrm{H10}(\mathrm{Nash})$ (Coste–Ruiz–Shiota) cannot be used for $C^\infty$. The placement "$\mathrm{H10}(C^\infty(X))$ is $1$-complete under SSP" in the earlier table rests on a false principle. That entry should read: $\Sigma_1$-hard, $\le\Sigma^1_1$, upper bound open.

For $k<\infty$ the example is harmless: $g=x_+^{m}$, $y=x_+^{m+1/2}$ are semialgebraic and $C^k$ for $m$ large. So SSP$_k$, $k<\infty$, is untouched.

**Conjecture 1.3 (SSP$_\infty^{\exp}$).** If a semialgebraic family over a compact semialgebraic $X$ has a $C^\infty$ section, it has a $C^\infty$ section definable in $\mathbb R_{\exp}$.

**Proposition 1.4.** Assume SSP$_\infty^{\exp}$. Then $\mathrm{H10}(C^\infty(X))\in\Sigma^0_2$ relative to $\mathrm{Th}(\mathbb R_{\exp})$. If moreover Schanuel's conjecture holds, $\mathrm{H10}(C^\infty(X))\in\Sigma^0_2$, in particular arithmetical and not $\Sigma^1_1$-hard.

*Proof.* Solvable iff some $\mathbb R_{\exp}$-formula $\varphi$ defines a section that is $C^k$ for every $k$. For fixed $k$, "$\varphi$ defines a $C^k$ section" is a first-order sentence of $\mathbb R_{\exp}$ (derivatives of definable functions are definable). So solvability is $\exists\varphi\,\forall k$ [a sentence is in $\mathrm{Th}(\mathbb R_{\exp})$]. Under Schanuel, $\mathrm{Th}(\mathbb R_{\exp})$ is decidable (Macintyre–Wilkie). $\square$

## 2. Cases where SSP$_0$ holds

**Proposition 2.1 (finite fibres).** If every fibre $E_x$ is finite, every continuous section is semialgebraic. The same then holds for $C^k$ sections, so SSP$_k$ holds for all $k\le\infty$, with "semialgebraic" read as "the given section itself".

*Proof.* By Hardt's triviality theorem there is a finite partition of $X$ into connected semialgebraic sets $C_i$ with $E|_{C_i}\cong C_i\times F_i$ semialgebraically over $C_i$, and $F_i$ finite. So $E|_{C_i}$ is the union of the graphs of finitely many continuous semialgebraic maps $\xi_{i,1},\dots,\xi_{i,r_i}$ with pairwise disjoint graphs. For a continuous section $\sigma$, the sets $\{x\in C_i:\sigma(x)=\xi_{i,j}(x)\}$ are closed in $C_i$, pairwise disjoint, and cover $C_i$. Since $C_i$ is connected, one of them is all of $C_i$. So $\sigma$ is piecewise semialgebraic with finitely many pieces, hence semialgebraic. $\square$

**Proposition 2.2 (locally trivial families).** Let $X$ be compact and $E\to X$ semialgebraically locally trivial (every point has a semialgebraic neighbourhood $U$ with $E|_U\cong U\times F$ over $U$). If a continuous section exists, a semialgebraic continuous section exists, homotopic to it through sections.

*Proof.* Take a semialgebraic triangulation of $X$ so fine that every closed simplex lies in a trivialising set. Induct over skeleta, carrying a semialgebraic section $\tau_k$ on the $k$-skeleton and a homotopy of sections from $\tau_k$ to $\sigma$ there. For a $(k+1)$-simplex $\Delta$, identify $E|_\Delta=\Delta\times F$. Sections over $\Delta$ are maps $\Delta\to F$. The homotopy extension property of $(\Delta,\partial\Delta)$, applied to $\sigma|_\Delta$ and the given homotopy on $\partial\Delta$, yields a continuous map $\rho:\Delta\to F$ extending $\tau_k|_{\partial\Delta}$ and homotopic to $\sigma|_\Delta$ by a homotopy extending the given one. The Delfs–Knebusch comparison theorem (semialgebraic homotopy classes of maps of semialgebraic pairs agree with topological ones, over $\mathbb R$) gives a semialgebraic $\tau_\Delta:\Delta\to F$ with $\tau_\Delta=\rho$ on $\partial\Delta$ and homotopic to $\rho$ rel $\partial\Delta$. Concatenating the two homotopies extends the homotopy to $\Delta$. Doing this on every $(k+1)$-simplex gives $\tau_{k+1}$. $\square$

Every family coming from an H10 system is locally trivial over a dense open semialgebraic subset (Hardt). So Proposition 2.2 locates the open part of SSP$_0$ exactly: the behaviour of sections at the finitely many strata where the family degenerates.

**Known cases (cited).**
* Linear systems $\sum_jf_jy_j=g$ with polynomial $f_j$ and semialgebraic $g$: a continuous solution implies a semialgebraic continuous one (Fefferman–Kollár, *Continuous solutions of linear equations*, 2013; extended to $\mathbb R^n$ and semialgebraic coefficients by Malagutti, arXiv 2202.05815).
* $C^m$ semialgebraic bundles (affine fibres) over the plane: a $C^m$ section implies a semialgebraic $C^m$ section (Fefferman–Luli, arXiv 2101.06334). Bundles over one-dimensional sets: Bierstone–Campesato (arXiv 2610.07210).
* Lower semicontinuous definable set-valued maps with nonempty closed convex values have definable continuous selections (Aschenbrenner–Thamrongthanyalak, definable Michael selection theorem, Rev. Mat. Iberoam. 35 (2019)).

**Remark 2.3 (non-compact base).** The $\Sigma_1$ consequence of SSP needs no compactness: over any semialgebraic base, including $\mathbb R^d$ with the coordinates as constants, candidates are enumerated and checked by Tarski. So $\mathrm{H10}(C^0(\mathbb R^d))$ is $\Sigma_1$, hence $1$-complete where it is undecidable, under SSP$_0$ for the base $\mathbb R^d$. With polynomial data the family has finitely many topological types along rays (Hardt), so no infinite discrete structure can be Diophantinely produced. This is the reason the $\Sigma^1_1$ mechanism of AnalyticCompletenessOfDiophantineProblemsInTwoVariables (a function vanishing on infinitely many lines) is unavailable for semialgebraic data.

## 3. Two general criteria and the placement of function rings

**Criterion U (upper bound).** Suppose there is a class $\mathcal W$ of witnesses with finite codes such that (i) every solvable system has a solution in $\mathcal W$, and (ii) "code $w$ is a solution of system $S$" is $\Pi^0_k$ (resp. decidable relative to an oracle $O$). Then $\mathrm{H10}\in\Sigma^0_{k+1}$ (resp. $\Sigma_1^O$). Instances: algebraic witnesses (Artin approximation, Nash, polynomial rings): $k=0$ with oracle Tarski / ACF, so $\Sigma_1$. Semialgebraic witnesses under SSP$_k$: $\Sigma_1$. $\mathbb R_{\exp}$ witnesses under SSP$_\infty^{\exp}$: $\Sigma^0_2$ relative to $\mathrm{Th}(\mathbb R_{\exp})$.

**Criterion H (hardness, from the companion package).** Suppose the ring has (a) a Diophantine element $s$ whose quotient surjects onto an infinite product $\prod_n\mathcal A_n$ of one-variable rings by restriction to lines, with division by $s$ for functions vanishing on the lines; (b) in each factor, uniformly, a positive-existential definition of the constants and of $\mathbb Z$ among them; (c) a transverse family of lines and the point ideals of the crossings. Then H10 is $\Sigma^1_1$-hard.

**Corollary 3.1 (no arithmetical witness class).** If H10 of a ring is $\Sigma^1_1$-complete, no witness class as in Criterion U with arithmetical verification exists. In particular, $\mathcal O(\mathbb C^2)$ with $e^{2\pi iz_j}$ has no countable arithmetically presented subring that satisfies every positive-existential sentence true in it.

**Placement table.**

| Ring (constants) | Lower bound | Upper bound | Status |
|---|---|---|---|
| $\mathbb C[z]$, $\mathbb C(t_1..t_n)$, $\mathbb R(t_1..t_n)$, henselian valued fields over $\mathbb Q$ | $\Sigma_1$-hard where undecidable | $\Sigma_1$ (algebraic witnesses) | 1-complete / decidable (KNOWN or earlier packages) |
| Germs: formal, convergent, $C^\omega$, $C^\infty$ | — | $\Sigma_1$ (Artin) | earlier packages |
| $C^\omega(M)$, Nash, compact Nash $M$ | $\Sigma_1$-hard ($\dim\ge2$) | $\Sigma_1$ | 1-complete |
| $C^0$, $C^k$ ($k<\infty$) on compact $X$ or $\mathbb R^d$, $d\ge2$; $C^0$/$C^k$ germs, $n\ge3$ | $\Sigma_1$-hard | $\Sigma^1_1$; $\Sigma_1$ under SSP$_k$ | OPEN; SSP$_k$ true for finite fibres, locally trivial families, linear systems |
| $C^\infty$ on compact $X$, $\dim\ge2$ | $\Sigma_1$-hard | $\Sigma^1_1$; $\Sigma^0_2$ under SSP$_\infty^{\exp}$ + Schanuel | OPEN; SSP$_\infty$ FALSE (Prop 1.1) |
| $\mathcal O(\mathbb C)$, $z$ | $\Sigma_1$-hard under (E) | $\Sigma^1_1$ | OPEN; $\Sigma^1_1$-complete under integrality + shift hypotheses |
| $\mathcal O(\mathbb C^2)$, $z_1,z_2$ | $\Sigma^1_1$-hard under (E) | $\Sigma^1_1$ | CONDITIONAL |
| $\mathcal O(\mathbb C^2)$, $z_j,e^{2\pi iz_j}$ | $\Sigma^1_1$-hard | $\Sigma^1_1$ | $\Sigma^1_1$-complete (PROVED) |
| $\mathcal O(\mathbb C_p)$, $z$ | $\Sigma_1$-hard (Lipshitz–Pheidas) | $\Sigma^1_1$ | OPEN |
| $\mathcal O(\mathbb C_p^2)$, $z_j,s(z_j)$ | $\Sigma^1_1$-hard | $\Sigma^1_1$ | $\Sigma^1_1$-complete (PROVED) |
| Entire functions, char $p$, $t$ | $\Sigma_1$-hard (Garcia-Fritz–Pasten) | $\Sigma^1_1$ | OPEN |

No natural function-ring problem strictly between the arithmetical sets and $\Sigma^1_1$-complete was found.

## References

* J. Bochnak, M. Coste, M.-F. Roy, Real Algebraic Geometry, Springer 1998.
* M. Coste, J. M. Ruiz, M. Shiota, Approximation in compact Nash manifolds, Amer. J. Math. 117 (1995).
* H. Delfs, M. Knebusch, Semialgebraic topology over a real closed field II, Math. Z. 178 (1981).
* R. Hardt, Semi-algebraic local triviality in semi-algebraic mappings, Amer. J. Math. 102 (1980).
* C. Fefferman, J. Kollár, Continuous solutions of linear equations (2013), arXiv 1103.0964.
* L. Malagutti, Semialgebraic and continuous solution of linear equations with semialgebraic coefficients, arXiv 2202.05815.
* C. Fefferman, G. K. Luli, C^m semialgebraic sections over the plane, arXiv 2101.06334.
* E. Bierstone, J.-B. Campesato, C^m solutions of semialgebraic equations on curves, arXiv 2610.07210.
* M. Aschenbrenner, A. Thamrongthanyalak, Whitney's extension problem in o-minimal structures, Rev. Mat. Iberoam. 35 (2019).
* A. Macintyre, A. Wilkie, On the decidability of the real exponential field (1996).
