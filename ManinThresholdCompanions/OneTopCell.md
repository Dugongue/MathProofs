# Extension into $\mathbb CP^n$ with one top cell

**Status.** Written informal proof, not independently audited. The case $n=1$ uses the decidability of single quadratic equations over $\mathbb Z$ (Siegel; Grunewald–Segal), not reread in the source.

Let $\mathrm{EXT}(Y)$ be the extension problem: given a finite simplicial pair $(X,A)$ and a simplicial map $f:A\to Y$, does $f$ extend over $X$? For $Y=\mathbb CP^n$ the first relation is $x^{n+1}=0$ in degree $2n+2$, so extension is decidable for pairs of cohomological dimension at most $2n+1$ and $\Sigma^0_1$-complete at dimension $2n+2$ ([TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md), Theorem 2). The theorem below shows that at the threshold, with a single relative top cell, the answer depends on $n$ through the length $n+1$ of the first differential, not on the threshold dimension alone.

## Theorem

**Theorem.** Let $n\ge1$, and let $\mathrm{EXT}^1(\mathbb CP^n)$ be $\mathrm{EXT}(\mathbb CP^n)$ restricted to inputs with $\dim X=\mathrm{cd}(X,A)=2n+2$ and exactly one relative $(2n+2)$-cell.
1. $\mathrm{EXT}^1(\mathbb CP^n)\equiv_m\mathrm{H10}_{\le n+1}$, the solvability over $\mathbb Z$ of a single polynomial equation of degree at most $n+1$ in arbitrarily many unknowns.
2. Consequently:
   - $n=1$ ($S^2=\mathbb CP^1$): $\mathrm{EXT}^1$ is decidable;
   - $n=2$: $\mathrm{EXT}^1(\mathbb CP^2)$ is decidable iff Hilbert's tenth problem for single cubic equations is decidable, a classical open problem;
   - $n\ge3$: $\mathrm{EXT}^1(\mathbb CP^n)$ is $\Sigma^0_1$-complete.
3. For $n\ge3$, undecidability already holds with a fixed skeleton. There are a fixed finite complex $L\supset A=S^2$ and fixed $\varphi_1,\dots,\varphi_M\in\pi_{2n+1}(L)$ such that
$$\{c\in\mathbb Z^M:\ \mathbb CP^1\subset\mathbb CP^n\text{ extends over }L\cup_{\sum c_\alpha\varphi_\alpha}e^{2n+2}\}$$
is $\Sigma^0_1$-complete.
4. For $S^2$ with $s$ top cells, extension is $\equiv_m$ systems of $s$ quadratic equations. With $s=1$ it is decidable. With some fixed $s_0$ it is undecidable; this uses a fixed-coefficient-array form of the bilinear undecidability theorem (see §4 of [PortfolioTop30/ManinExtensions.md](https://github.com/Dugongue/MathProofs/blob/main/PortfolioTop30/ManinExtensions.md)) and is quoted, not reproved here.

**Status of the parts.** (1) and (3) are proved. In (2), the case $n=1$ uses Siegel and Grunewald–Segal (not reread in the source), and the case $n\ge3$ uses the Davis–Putnam–Robinson–Matiyasevich theorem.

So one family carries three phases in the single-top-cell regime: decidable, equivalent to the cubic case of Hilbert's tenth problem, and $\Sigma^0_1$-complete.

## Proof

**Step 1 (exact obstruction).**
- $S^{2n+1}\to\mathbb CP^n\to\mathbb CP^\infty=K(\mathbb Z,2)$ is a fibration. It is the sphere bundle of $(n+1)\gamma$, with Euler class $x^{n+1}$.
- The fibre is $2n$-connected. So for $\dim X\le2n+2$, a map $f:A\to\mathbb CP^n$ extends iff some extension $u:X\to K(\mathbb Z,2)$ of the class of $f$, taken rel $A$ (these form a torsor under $H^2(X,A)$), has vanishing relative primary obstruction $o(u)\in H^{2n+2}(X,A;\mathbb Z)$. This obstruction is the relative form of $u^*x^{n+1}$.
- Also $[K,\mathbb CP^n]=H^2(K)$ for $\dim K\le2n$.

**Step 2 (upper bound, without cochain formulas).** Let $\Omega\in H^{2n+2}(\mathbb CP^\infty,\mathbb CP^n)\cong\mathbb Z$ be the universal obstruction. Restriction to $H^{2n+2}(\mathbb CP^\infty)$ is an isomorphism sending $\Omega$ to $x^{n+1}$. Let $\mu$ be the H-space sum on $\mathbb CP^\infty$. The group $H^{2n+2}(\mathbb CP^\infty\times\mathbb CP^\infty,\ \mathbb CP^n\times*)$ injects into $H^{2n+2}(\mathbb CP^\infty\times\mathbb CP^\infty)$, so
$$\mu^*\Omega=p_1^*\Omega+\sum_{j\ge1}\binom{n+1}{j}x^{n+1-j}\,y^j_{\mathrm{rel}} .$$
Pulling back along $(u_0,v)$ with $v\in H^2(X,A)$ gives
$$o(u_0+v)=o(u_0)+\sum_{j\ge1}\binom{n+1}{j}u_0^{\,n+1-j}\cup v^j\quad\text{in }H^{2n+2}(X,A).$$
With one top cell this group is cyclic, $\mathbb Z/m$ with $m\ge0$. Writing $v$ in coordinates on generators of $H^2(X,A)$, the condition $o(u_0+v)=0$ is one integer polynomial equation $P(w)-mt=0$ of degree at most $n+1$ in the coordinates $w$ of $v$ plus one unknown $t$ for the modulus.

**Step 3 (lower bound and realisation).**
- Given $Q(y_1,\dots,y_r)$ of degree at most $n+1$, let $F(y_0,y)=y_0^{n+1}Q(y/y_0)=\sum_{|\alpha|=n+1}f_\alpha y^\alpha$.
- Let $K=(\mathbb CP^\infty)^{r+1}$ with the product cell structure and $L=K^{(2n)}$. The top cells $e_\alpha$ of $K^{(2n+2)}$ ($|\alpha|=n+1$) are attached by $\varphi_\alpha\in\pi_{2n+1}(L)$.
- Put $c_\alpha=\alpha!\,f_\alpha\in\mathbb Z$ and $\psi=\sum c_\alpha\varphi_\alpha$, using a pinch of multidegree $c$. The map of cofibres $C_\psi\to K^{(2n+2)}$ is the identity on $L$ and sends $[e]\mapsto\sum c_\alpha[e_\alpha]$.
- So for $u=\sum y_ix_i$ we get $\langle u^{n+1},[e]\rangle=\sum c_\alpha\cdot\frac{(n+1)!}{\alpha!}\,y^\alpha=(n+1)!\,F(y)$.
- Take $A=S^2_0\subset L$ with $f$ the inclusion $\mathbb CP^1\subset\mathbb CP^n$. Then $y_0=1$ is forced, and every $y\in\mathbb Z^r$ occurs (Step 1).
- $A$ has dimension $2<2n+2$ and lifts over $S^2$ are unique, so the relative and absolute obstructions agree. Hence $f$ extends iff $(n+1)!\,Q(y)=0$ for some $y$.
- $\dim C_\psi=\mathrm{cd}=2n+2$, with one top cell.

**Step 4 (consequences).**
- $n=1$: a single quadratic equation in any number of unknowns is decidable (C. L. Siegel, *Zur Theorie der quadratischen Formen*, Nachr. Akad. Wiss. Göttingen 1972; F. Grunewald and D. Segal, *On the integer solutions of quadratic equations*, J. reine angew. Math. 569 (2004); both not reread in the source).
- $n\ge3$: by the Davis–Putnam–Robinson–Matiyasevich theorem over $\mathbb Z$, every c.e. set is $\{a:\exists y\in\mathbb Z^\nu\ U(a,y)=0\}$ with $\nu$ fixed. Skolem's degree reduction (fixed auxiliary variables for monomials, then a sum of squares) makes $U$ of degree at most $4$ in $y$, with coefficients polynomial in $a$. Since $4\le n+1$, Step 3 with $r=\nu$ fixed gives (3). Membership is c.e. (enumerate $y$ and $t$).
- (4): Step 2 with $s$ top cells gives $s$ equations, and Step 3 with $s$ attaching maps realises $s$ forms. $\square$

## Checks

- $n=1$, $X=\mathbb CP^2\supset S^2$: extension iff $1=0$, never. Correct: a map $\mathbb CP^2\to S^2$ cannot have degree one on $H^2$.

## Remark

For $S^2$ with one relative top cell in dimension $4$ the problem is decidable: the condition is one integral quadratic equation or a congruence (Siegel, not reread in the source). Two top cells, that is pairs of integral quadratic equations, are open.
