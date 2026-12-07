# The Myhill collapse for Diophantine-type problems, and the upper-bound problem for function rings

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

## 0. Conventions

A *problem* is a pair $(I,P)$ with $I\subseteq\omega$ a computable infinite set of instance codes and $P\subseteq I$. We identify $I$ with $\omega$ by its increasing enumeration, so a problem is a subset of $\omega$. $K$ is the halting set. Reducibilities $\le_1,\le_m,\le_T$ as usual. "BB" means assuming Bhargava–Burungale (arXiv 2611.16130): $\mathbb Z$ is Diophantine in $\mathbb Q$.

$\Sigma^1_1$: definable by an existential quantifier over reals (or over a Polish space) followed by an arithmetical matrix.

## 1. The collapse

**Theorem 1.1 (Myhill, KNOWN).** For $A,B\subseteq\omega$: $A\equiv_1B$ iff there is a computable permutation $\pi$ of $\omega$ with $\pi(A)=B$. A c.e. set is $1$-complete iff it is creative.

**Lemma 1.2 (padding, KNOWN in substance).** Let $P$ be c.e. with $K\le_mP$. If $P$ has a *padding function*, a computable injection $h:\omega\times\omega\to\omega$ with $h(x,n)\in P\iff x\in P$, then $P$ is a cylinder, $K\le_1P$, and $P$ is computably isomorphic to $K$.

*Proof.* $h$ witnesses $P\times\omega\le_1P$, and $P\le_1P\times\omega$ by $x\mapsto(x,0)$; so $P$ is $1$-equivalent to a cylinder, hence a cylinder. A set $m$-reducible to a cylinder is $1$-reducible to it (Rogers, Thm 8-VI). So $K\le_1P$, $P\le_1K$ ($P$ c.e.), and Theorem 1.1 applies. $\square$

*Corrected (scope of the padding check):* for c.e. problems the padding hypothesis is redundant. If P is c.e. and K ≤_m P via f, then P is creative (if W_e is disjoint from P, then f⁻¹(W_e) is a c.e. set disjoint from K, and the productive function of the complement of K, applied to an index of f⁻¹(W_e), gives x with f(x) outside P and outside W_e), and a creative set is 1-complete (Myhill 1955). So "c.e. and m-hard" already gives computable isomorphism with K, for every row of the table, whether or not it pads. Padding matters only for non-c.e. sets (see the package EncodingSpectraOfCylinders). The padding functions below are correct but not needed.

Every problem below has an obvious padding function: add $n$ fresh unknowns $y_1,\dots,y_n$ with the equations $y_i=0$. This does not increase the number of products (fragments $H_n$, $Q_k$), the number of unknown functions that matter (germ and section problems), or any other structural parameter used to define a fragment. For degree-set membership use iterated barycentric subdivision of the triangulation of $M$, which changes the code and not the manifold. For PL recognition do the same.

**Corollary 1.3.** Every problem in the table of §2 marked "1-complete" is creative and computably isomorphic to $K$. No refinement of "undecidable" by Turing, $tt$, $m$ or $1$-degree, by computable isomorphism type, or by arithmetical level separates any two of them. The only degree-theoretic information left is (a) whether a $\Sigma_1$ upper bound is known (§3–§4), and (b) for which variants the level rises (package ArithmeticalLevelsAboveHilbertTenth).

## 2. The placement table

"Hardness" names an $m$-reduction from $K$ (or from $\mathrm{H10}(\mathbb Z)$, which is $1$-complete). "Upper" names a proof that the problem is c.e. All hardness reductions are computable maps on codes, so Lemma 1.2 applies wherever both columns are filled.

| Problem | Hardness | Upper | Level |
|---|---|---|---|
| H10($\mathbb Z$) | MRDP | search | 1-complete (KNOWN) |
| H10($\mathcal O_K$), every number field | $\mathbb Z$ Diophantine in $\mathcal O_K$ (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman) | search | 1-complete (KNOWN) |
| H10($\mathbb Q$) | BB | search | 1-complete, assuming BB |
| H10($\mathbb Z[S^{-1}]$), $S$ c.e. | BB + Prop. 5.1 of HilbertTenthDegreesOfComputableFields | search | 1-complete, assuming BB |
| Product fragments $H_n$, $n\ge99$; $Q_k$, $k\ge51$ | Sun's universal system (arXiv 2609.01594), input in one constant term (ProductThresholdSignSavings) | search | 1-complete, conditional on Sun's system |
| Global function fields with parameter $t$ | Pheidas ($p$ odd), Videla ($p=2$), Shlapentokh, Eisenträger | search | 1-complete (KNOWN) |
| $\mathbb C(t_1,t_2)$ with $t_1,t_2$ | Kim–Roush | Prop. 3.2 | 1-complete |
| $\mathbb R(t)$ with $t$; $\mathbb R(t_1,\dots,t_n)$ | Denef | Prop. 3.2 | 1-complete |
| $\mathbb C[z]$ with $z$ | Denef 1978 (Pell equation over $R[z]$, $R$ a domain of characteristic 0); the fibre-dimension-11 refinement of ProductsOfPellToriOverPolynomialRings is conditional on Sun | Prop. 3.2 | 1-complete (KNOWN). *Corrected:* the hardness entry previously cited only the Sun-conditional refinement |
| $\mathbb Q((t))$, $\mathbb Q(t)^h$, Puiseux and Hahn series over $\mathbb Q$ (plain language) | BB + residue cores (HilbertTenthResidueCores, L9) | Prop. 3.3 | 1-complete, assuming BB |
| Any computably presentable field $L$ with $\mathbb Q\subseteq L\subseteq\mathbb Q((t))$ | same (L9 gives $\Sigma_1$-hardness for all intermediate fields) | search | 1-complete, assuming BB |
| Uniform degree-set membership $\{(M,N,d):d\in D(M,N)\}$; membership in a fixed $D(M,N)=\{0\}\cup\pm K$ | SymmetricComputablyEnumerableDegreeSets (Cor. H) | Löh–Uschold (simplicial approximation) | 1-complete |
| PL homeomorphism of $n$-manifolds, $S^n$ recognition, $n\ge5$ | Novikov | Pachner moves | 1-complete (KNOWN) |
| H10 over $C^\omega(M)$, $M\in\{S^n,T^n\}$, $n\ge2$; Nash rings | word problem (RealFunctionRingsDimensionDichotomy) | Prop. 3.5 | 1-complete (upper bound uses Coste–Ruiz–Shiota) |
| Germs at a point: formal, convergent, $C^\omega$, $C^\infty$ | — (decidable, conditionally, by RealFunctionRingsDimensionDichotomy) | Prop. 3.4 | $\Sigma_1$ (unconditional upper bound) |
| $C^0$, $C^k$ ($k<\infty$), $C^\infty$ global rings over compact $X$, $\dim X\ge2$ | word problem | **none known** | $\Sigma_1$-hard, $\le\Sigma^1_1$; 1-complete under (SSP) |
| $C^0$, $C^k$ germs at $0\in\mathbb R^n$, $n\ge3$ | cone construction | **none known** | $\Sigma_1$-hard, $\le\Sigma^1_1$; 1-complete under (SSP) |
| H10($\mathcal O(\mathbb C)$) with $z$ | only if $\{(c,e^{cz})\}$ is Diophantine | **none known** | $\le\Sigma^1_1$; both bounds OPEN |

The word-problem reductions: fix a finitely presented group whose word problem is $1$-complete (Novikov, Boone; the word problem of their groups is c.e. and $K$ $m$-reduces to it, and it has padding $w\mapsto w(aa^{-1})^n$). The reductions of RealFunctionRingsDimensionDichotomy send a word $w$ to a system that is solvable iff $w=1$, so $K\le_m$ each of those problems.

## 3. Upper bounds: transfer to a countable computable witness ring

**Lemma 3.1.** Let $R_0\subseteq R$ be rings with named constants (e.g. $z$, $t$, coordinates). If every positive-existential sentence true in $R$ is true in $R_0$, then $\mathrm{H10}(R)=\mathrm{H10}(R_0)$. If $R_0$ is computably presentable, the problem is c.e.

**Proposition 3.2 (polynomial and rational function rings).**
(a) $\mathrm{H10}(\mathbb C[z])=\mathrm{H10}(\overline{\mathbb Q}[z])$ and $\mathrm{H10}(\mathbb C(t_1,\dots,t_n))=\mathrm{H10}(\overline{\mathbb Q}(t_1,\dots,t_n))$, in the languages with the variables as constants.
(b) $\mathrm{H10}(\mathbb R(t_1,\dots,t_n))=\mathrm{H10}(\mathbb R_{\mathrm{alg}}(t_1,\dots,t_n))$.

*Proof.* A solution in $\mathbb C[z]$ of degree $\le d$ is a $\mathbb C$-point of an affine variety over $\mathbb Q$ (the coefficients, with the polynomial identities expanded). A solution in $\mathbb C(t)$ with numerators and denominators of degree $\le d$ is a $\mathbb C$-point of a constructible set over $\mathbb Q$ (each denominator not identically zero: some coefficient $\neq0$, an existential condition with an inverse). For each $d$ the existence of such a point is an existential sentence of the field language with rational constants. $\overline{\mathbb Q}\preceq\mathbb C$ (model completeness of algebraically closed fields), and $\mathbb R_{\mathrm{alg}}\preceq\mathbb R$ (Tarski), so it holds in $\mathbb C$ iff it holds in $\overline{\mathbb Q}$, resp. $\mathbb R$ iff $\mathbb R_{\mathrm{alg}}$. $\square$

**Proposition 3.3 (valued fields over $\mathbb Q$; assuming nothing).** $\mathrm{H10}(\mathbb Q((t)))=\mathrm{H10}(\mathbb Q(t)^h)$; $\mathrm{H10}$ of the Puiseux series field over $\mathbb Q$ equals $\mathrm{H10}(\mathbb Q((t)))$; for a countable ordered abelian group $\Gamma$ with computable presentation, $\mathrm{H10}(\mathbb Q((t^\Gamma)))=\mathrm{H10}(\mathbb Q(t^\Gamma)^h)$. All are c.e.

*Proof.* Equicharacteristic $0$ Ax–Kochen–Ershov: a henselian valued field extension with the same residue field and the same value group is elementary. $\mathbb Q(t)^h\subseteq\mathbb Q((t))$ and $\mathbb Q(t^\Gamma)^h\subseteq\mathbb Q((t^\Gamma))$ are such extensions (residue field $\mathbb Q$, value group $\mathbb Z$ resp. $\Gamma$), so they are elementary, in particular existentially closed. The henselisations are computably presentable. A Puiseux solution lies in some $\mathbb Q((t^{1/n}))\cong\mathbb Q((t))$, and H10 has no parameters, so the sets coincide. $\square$

**Proposition 3.4 (germs at a point: formal = convergent = algebraic).** Let $k\in\{\mathbb C,\mathbb R\}$, $k_0=\overline{\mathbb Q}$ resp. $\mathbb R_{\mathrm{alg}}$, with the coordinates $x_1,\dots,x_n$ as constants. Then
$$\mathrm{H10}(k[[x]])=\mathrm{H10}(k\{x\})=\mathrm{H10}(k\langle x\rangle)=\mathrm{H10}(k_0\langle x\rangle),$$
and this set is c.e. By SmoothSectionsHolomorphicGermCriterion (local $C^\infty$ = $C^\omega$ = formal solvability), the same holds for $C^\infty$ and $C^\omega$ germs.

*Proof.* Artin (1969): $k\langle x\rangle$ (algebraic power series) has the approximation property, so a system with a solution in $k[[x]]$ has one in $k\langle x\rangle\subseteq k\{x\}\subseteq k[[x]]$. It remains to pass from $k\langle x\rangle$ to $k_0\langle x\rangle$. A tuple of algebraic power series is the formal implicit solution $Y(x)$ of a square polynomial system $G(x,Y)=0$ with $G(0,y_0)=0$ and $\det\partial_YG(0,y_0)\ne0$ (the étale description of the henselisation of $k[x]_{(x)}$). $h=P(x,Y(x))$ is algebraic over $k(x)$ of degree and height bounded computably in terms of the degrees of $G$ and $P$ (elimination). If $h\ne0$ and $Q(x,T)$ is a minimal polynomial with $Q(x,0)\ne0$, then $Q(x,0)\in h\cdot k[[x]]$, so $\mathrm{ord}\,h\le\deg_xQ$. Hence $h=0$ iff its Taylor coefficients vanish up to a computable order $B$. Those coefficients are polynomials in the coefficients of $G$ and in $y_0$, divided by powers of $\det\partial_YG(0,y_0)$ (Newton–Hensel iteration). So for each degree bound, "a solution of this shape exists" is an existential sentence of the field language over $\mathbb Q$. It transfers between $k$ and $k_0$ as in Proposition 3.2. $\square$

**Proposition 3.5 (Nash and global $C^\omega$ on compact Nash manifolds).** Let $M\subseteq\mathbb R^N$ be a compact Nash manifold defined over $\mathbb Q$ (e.g. $S^n$, $T^n$), with the coordinate functions as constants. Then $\mathrm{H10}(C^\omega(M))=\mathrm{H10}(\mathcal N(M))=\mathrm{H10}(\mathcal N_{\mathrm{alg}}(M))$, where $\mathcal N$ is the ring of Nash functions and $\mathcal N_{\mathrm{alg}}$ its subring with real-algebraic data. This set is c.e.

*Proof.* $C^\omega\Rightarrow$ Nash: *Corrected:* this step is the Coste–Ruiz–Shiota approximation theorem in its solution form (stated so in Coste–Ruiz–Shiota, Global problems on Nash functions, Rev. Mat. Complut. 17 (2004), section "Approximation Theorem"; original Amer. J. Math. 117, 1995): on a compact Nash manifold $M$, every analytic solution of a system $F_1(x,y)=\dots=F_q(x,y)=0$ with Nash (in particular polynomial) $F_i$ is approximated in the Whitney topology by a Nash solution. So an analytic solution yields a Nash solution directly; the earlier reparametrisation through $g_1$, and the worry about $C^1$- versus $C^0$-closeness, are unnecessary. Nash $\Rightarrow$ algebraic data: by the Artin–Mazur theorem (Bochnak–Coste–Roy, §8.4) a Nash function is the restriction of a polynomial map to a semialgebraic open subset $S$ of the nonsingular locus of an algebraic set $V$ over which a linear projection is a diffeomorphism onto $M$. "$V$ nonsingular of dimension $n$ along $S$, the projection maps $S$ homeomorphically onto $M$ with invertible differential, and $P(x,f)=0$" is first-order over the reals, with the degrees and complexities as parameters. So existence for given complexity is a first-order sentence over $\mathbb Q$. It transfers to $\mathbb R_{\mathrm{alg}}$ by Tarski, and its truth can be checked by quantifier elimination. Enumerating complexities gives a c.e. procedure. $\square$

*Corrected:* the former "Reliance" paragraph (worry that the approximation might only be $C^0$-close) is withdrawn; the solution form of the theorem makes it moot.

## 4. Where the upper bound is genuinely open

**Proposition 4.1.** For a compact semialgebraic $X$ and a class $\mathcal C\in\{C^0,C^k,C^\infty\}$, $\mathrm{H10}(\mathcal C(X))\in\Sigma^1_1$; the same for germs, for $\mathcal O(\mathbb C)$, and for every function ring in the table.

*Proof.* *Corrected:* (i) $X$ is assumed defined over $\mathbb R_{\mathrm{alg}}$ (or $\mathbb Q$), so that $X(\mathbb R_{\mathrm{alg}})$ is a computable dense subset of $X$; (ii) for singular $X$, values and moduli of derivatives on a dense subset of $X$ do not characterise $C^k(X)$. Define $C^k(X)$ as restrictions of $C^k$ functions on $\mathbb R^N$ (or on a neighbourhood of $X$) and code the ambient function: values of all partial derivatives up to order $k$ on $\mathbb Q^N$ with moduli of continuity on each ball. Holomorphic functions are coded by Taylor coefficients with a growth bound. The identity $P(x,f(x))=0$ on $X$ is checked on $X(\mathbb R_{\mathrm{alg}})$, a $\Pi^0_1$ condition on the code by continuity. Existence of a code is $\Sigma^1_1$. For germs, quantify also over the radius. $\square$

**The semialgebraic section principle.** (SSP$_k$, $0\le k\le\infty$): *if a semialgebraic family $\{P(x,y)=0\}$ over a compact semialgebraic base (or a germ of base) has a $C^k$ section, it has a semialgebraic $C^k$ section.*

**Proposition 4.2.** Under SSP$_k$, H10 over $C^k(X)$ (compact $X$) and over $C^k$ germs is $\Sigma_1$. Together with the hardness column, the global problems with $\dim X\ge2$ and the germ problems with $n\ge3$ are then $1$-complete.

*Proof.* Semialgebraic $C^k$ functions with rational data are enumerable. For each candidate, "it is $C^k$ and solves the system" is first-order for finite $k$ and is decided by Tarski. For $k=\infty$, semialgebraic $C^\infty$ functions are Nash, and Proposition 3.5's certificate applies. Witnesses with real-algebraic data suffice by Tarski transfer. $\square$

Evidence for SSP:
* SSP$_0$ holds for linear systems (Fefferman–Kollár, continuous solutions of linear equations; see also arXiv 2202.05815 for the semialgebraic-section form).
* SSP$_0$ holds over bases of dimension $\le1$ and for germs of local dimension $\le2$, because the decision procedures of ContinuousGermProblemsInThePlane and ContinuousGermProblemsOnSurfaceSingularities (Cor. C) output semialgebraic witnesses.
* In the undecidable families the solvable instances have Nash witnesses (RealFunctionRingsDimensionDichotomy).

**Open problem 4.3.** Is H10 over $C^0$ germs at $0\in\mathbb R^3$ in $\Sigma_1$? Equivalently for our purposes, does SSP$_0$ hold for germs over $\mathbb R^3$? If it fails, is the problem still arithmetical? Every proof of undecidability in this class is a reduction from a $\Sigma_1$ problem, so neither $\Sigma_1$-completeness nor any higher lower bound is known. This is the first problem in our stock whose computable isomorphism type is undetermined.

**Open problem 4.4.** H10 over $\mathcal O(\mathbb C)$ with the constant $z$: is it c.e.? Is it $\Sigma_1$-hard? Hardness follows if $\{(c,e^{cz})\}$ is Diophantine (ExponentialsAndTorusFibresOverEntireFunctions). No algebraic-witness principle of the type of §3 can hold: the system $uv=1$, $u-1-z=z^2w$ is solvable in $\mathcal O(\mathbb C)$ ($u=e^z$), but not in $\mathbb C[z]$, whose units are constants, nor in any ring of entire functions algebraic over $\mathbb C(z)$ (those are polynomials). So any countable witness ring would have to contain transcendental functions such as exponentials, and which systems force which transcendental solutions is exactly what is open there. We know no argument placing this problem below $\Sigma^1_1$.

**Update.** SSP$_\infty$ is false: $y^2=xg^2$, $y(1)=1$ has a $C^\infty$ solution on $[-1,1]$ (take $g$ flat at $0$ and zero on $[-1,0]$) and no Nash solution, since a Nash $y$ vanishing on $[-1,0]$ vanishes identically. So Proposition 4.2 is to be read for finite $k$ for GLOBAL rings, and the table entry "1-complete under (SSP)" does not apply to $C^\infty$ global rings. *Corrected:* for GERMS, SSP$_\infty$ is true (a $C^\infty$ germ solution gives a formal solution by Taylor expansion, hence an algebraic, i.e. Nash, germ solution by Artin approximation), so the germ case of Proposition 4.2 holds for $k=\infty$ as well, consistently with Proposition 3.4. For $C^\infty$ global rings the entry reads: $\Sigma_1$-hard (if the word-problem reduction holds for $C^\infty$), $\le\Sigma^1_1$, upper bound OPEN. Also, "1-complete" in Proposition 4.2 needs the $m$-hardness of the word-problem reductions (package RealFunctionRingsDimensionDichotomy, not audited here) and $X$ defined over $\mathbb Q$ or $\mathbb R_{\mathrm{alg}}$. See SemialgebraicSectionPrincipleScopeAndSmoothFailure.

**Conjecture 4.5.** SSP$_k$ holds for all $k<\infty$. Consequently every undecidable real function-ring problem in our stock is $1$-complete, and the Myhill collapse is total on the stock except possibly for $\mathcal O(\mathbb C)$.

## 5. Summary of the collapse

* Every Diophantine-type problem in the stock with a proved $\Sigma_1$ upper bound and an $m$-reduction from $K$ is computably isomorphic to $K$. No degree-theoretic tier separates them.
* A separation by degree can only come from (i) problems without a known $\Sigma_1$ bound ($C^0/C^k$ rings in dimension $\ge2$ or $\ge3$, $\mathcal O(\mathbb C)$), (ii) structures built to have intermediate degree (package HilbertTenthDegreesOfComputableFields), or (iii) variants above $\Sigma_1$ (package ArithmeticalLevelsAboveHilbertTenth).

## References

J. Myhill, Creative sets (1955). H. Rogers, *Theory of Recursive Functions*. M. Artin, On the solutions of analytic equations (1968); Algebraic approximation of structures over complete local rings (1969). J. Ax, S. Kochen; Yu. Ershov (AKE). M. Coste, J. Ruiz, M. Shiota, Approximation in compact Nash manifolds, Amer. J. Math. 117 (1995). J. Bochnak, M. Coste, M.-F. Roy, *Real Algebraic Geometry*. C. Fefferman, J. Kollár, Continuous solutions of linear equations (2013). K. H. Kim, F. Roush (C(t1,t2)); J. Denef (R(t)); T. Pheidas, C. Videla, A. Shlapentokh, K. Eisenträger (function fields); P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (rings of integers); P. Novikov, W. Boone (word problem); C. Löh, M. Uschold (degree sets c.e.); Z.-W. Sun (universal system, arXiv 2609.01594); Bhargava, Burungale (arXiv 2611.16130). Repository packages named in the text.
