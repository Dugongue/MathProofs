# Ceiling theorems for Hilbert's tenth problem over arbitrary rings

Status: written proof, not independently audited.

For a commutative ring $R$ with a countable set $L$ of named elements, $\mathrm{H10}(R,L)$ is the set of finite systems of polynomial equations over $\mathbb Z[L]$ solvable in $R$, equivalently the set of true positive-existential $L$-sentences. We ask how complex this set can be, and what bounds it.

## 1. The presentation ladder

A *$\Gamma$-presentation* of $(R,L)$, for a pointclass $\Gamma$, is: a set $D\subseteq\mathbb N^{\mathbb N}$, relations $A,M\subseteq D^3$, an equivalence relation $E$ on $D$, and points $d_\ell\in D$ ($\ell\in L$), such that $E$ is a congruence for the total operations with graphs $A,M$ and $(D,A,M)/E\cong R$ with $[d_\ell]\mapsto\ell$; and $D,A,M,E$ and the singletons $\{d_\ell\}$ (uniformly in $\ell$) are in $\Gamma$.

**Theorem 1 (positivity ceiling).** Let $n\ge1$.
1. If $(R,L)$ has a $\Sigma^1_n$-presentation then $\mathrm{H10}(R,L)\in\Sigma^1_n$.
2. If it has a $\Sigma^1_2$-presentation (with real parameter $p$), each statement "$\Phi$ is solvable in $R$" is absolute between $V$ and every transitive model of ZF containing $p$ and $\omega_1$, in particular between $V$ and its forcing extensions and $L[p]$.
3. If $D$ is a countable c.e. set and $A,M,E$ are c.e., $\mathrm{H10}\in\Sigma^0_1$. If $D$ is an effectively $\sigma$-compact subset of a computable Polish space and $A,M,E$ are $\Pi^0_1$ there, $\mathrm{H10}\in\Sigma^0_2$; if effectively compact, $\Pi^0_1$.

*Proof.* Introduce a variable for every subterm of the polynomials. "$\Phi$ solvable" says: there are $x_1..x_N\in D$ such that finitely many instances of $A$, $M$, "$x_i=d_\ell$" hold and the outputs are $E$-equivalent to the code of $0$. Only $D,A,M,E$ and the singletons occur, all positively, under an existential real quantifier: $\Sigma^1_n$ is closed under $\wedge$ and $\exists^{\mathbb N^{\mathbb N}}$. (2) is Shoenfield absoluteness applied to the $\Sigma^1_2(p)$ sentence. (3): the first is clear; for the others, the witnesses range over a countable union of effectively compact sets and the conditions are $\Pi^0_1$, and nonemptiness of a $\Pi^0_1$ subclass of an effectively compact space is $\Pi^0_1$ (see the companion package *GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo*). $\square$

The point is positivity: neither $\ne$ nor $\neg E$ occurs, so quotients by complicated congruences cost nothing as long as the congruence itself is $\Sigma^1_n$.

**Corollary 2 ($\Sigma^1_1$ for everything analytic).** H10 is $\Sigma^1_1$ (relative to the parameters naming the constants) for: every Polish ring with continuous operations (rings of continuous, $C^k$, $C^\infty$, real-analytic or holomorphic functions on $\sigma$-compact manifolds or Stein spaces; separable Banach algebras); $\ell^\infty=C(\beta\mathbb N)$ (a Borel subset of $\mathbb R^{\mathbb N}$ with Borel operations), and $\ell^\infty/c_0\cong C(\beta\mathbb N\setminus\mathbb N)$ (quotient by the Borel congruence "difference tends to $0$") although it is a non-separable Banach algebra; reduced powers $\prod_nR_n/\mathcal F$ of Polish rings by analytic filters (the Fréchet filter included); rings of germs at a point or at infinity of continuous, smooth or analytic functions (quotients by the Borel congruence "agree near the point"). Third-order elements do not by themselves raise the complexity: what matters is whether the congruence and the domain are analytic.

**Corollary 3 (where it is exactly attained).** $\Sigma^1_1$ is attained (complete) by $\mathcal O(\mathbb C^2)$ with $z_j,e^{2\pi iz_j}$ (companion package *HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete*); $\Pi^1_1$ by the subring of hyperarithmetical entire functions (companion package *WitnessEffectivityLadderForAnalyticHilbertTenth*); $\Sigma^0_2$ by functions of finite order or exponential type with the same constants (companion package above).

## 2. Beyond the ceiling: three ways and their prices

**2.1 A parameter-free ZFC-definable ring whose H10 is independent of ZFC.** Let $V$ ($H$) be the ideal of $\mathbb F_2^{\mathbb R^2}$ of functions whose support meets every vertical (horizontal) line in a countable set, and $R_S=\mathbb F_2^{\mathbb R^2}/(V+H)$, with $L=\emptyset$.

**Proposition 4.** $1=0$ holds in $R_S$ iff CH. Consequently $\mathrm{H10}(R_S)$ = all systems under CH, and $=\mathrm{H10}(\mathbb F_2)$ (a decidable set) under $\neg$CH; which of the two is the case is independent of ZFC.

*Proof.* $1\in V+H$ iff $1=a+b$ with $a\in V$, $b\in H$; taking $A=\mathrm{supp}\,a$, $B=\mathrm{supp}\,b$ this says $\mathbb R^2=A\cup B$ with $A$ having countable vertical sections and $B$ countable horizontal sections (conversely from such a cover replace $B$ by $B\setminus A$). By Sierpiński's theorem (1919) such a cover exists iff CH. If $R_S\ne0$, it is a nonzero Boolean ring, so it has a homomorphism onto $\mathbb F_2$ (quotient by a maximal ideal) and contains $\mathbb F_2$; positive-existential sentences go up along $\mathbb F_2\to R_S$ and down along $R_S\to\mathbb F_2$, so $\mathrm{H10}(R_S)=\mathrm{H10}(\mathbb F_2)$. $\square$

This shows the hypothesis "real-presented" in Theorem 1 cannot be dropped. Within real presentations, Theorem 1(2) is sharp at $\Sigma^1_3$: let $E$ on $D=\{0,1\}\subseteq\mathbb N^{\mathbb N}$ (constant sequences) identify $0$ and $1$ iff there is a non-constructible real; this $\Sigma^1_3$-presentation of a ring ($\mathbb F_2$ or $0$) has "$1=0$" in its H10 iff $\mathbb R\not\subseteq L$, which is independent of ZFC. (A toy; it only marks the boundary of Shoenfield's theorem.)

**2.2 Ultrapowers: every complexity, by choice of ultrafilter.** Let $U$ be a nonprincipal ultrafilter on $\mathbb N$, $R_U=\mathbb Z^{\mathbb N}/U$, $L=\{\omega\}$ with $\omega=[(n)_n]$.

**Proposition 5.** (a) $\mathrm{H10}(R_U,\{\omega\})\equiv_1\mathrm{tr}(U):=\{e:W_e\in U\}$.
(b) As $U$ varies, $\mathrm{tr}(U)$ takes $2^{\aleph_0}$ distinct values; so for all but countably many of these values the set is not definable in second-order arithmetic without parameters.
(c) For every $U$, $\mathrm{tr}(U)$ is $\Pi^0_2$-hard (hence not $\Sigma^0_2$), $\Sigma^0_1$-hard and $\Pi^0_1$-hard.
(d) There is $U$ with $\mathrm{tr}(U)\le_T\emptyset''$.

*Proof.* (a) For a system $\Phi(\omega,y)$ over $\mathbb Z[\omega]$, Łoś's theorem for the existential formula $\exists y\,\Phi(x,y)$ gives: solvable in $R_U$ iff $D_\Phi=\{n:\exists y\in\mathbb Z^k\ \Phi(n,y)\}\in U$. $D_\Phi$ is c.e. with an index computable from $\Phi$; conversely by DPRM each $W_e$ is $D_{\Phi_e}$ with $\Phi_e$ computable from $e$ (inputs outside $\mathbb N$ rejected). Both sets are cylinders.
(b) Let $\mathcal B$ be the Boolean algebra of computable sets modulo finite sets. It is countable and atomless (an infinite computable set splits into two infinite computable sets), so it has $2^{\aleph_0}$ ultrafilters $\mathcal V$. For each, the family of computable sets in $\mathcal V$ together with the cofinite sets has the finite intersection property; extend it to a nonprincipal $U_{\mathcal V}$. Distinct $\mathcal V$ give distinct traces (computable sets are c.e.). Only countably many sets of naturals are parameter-free definable in second-order arithmetic.
(c) $\mathrm{Inf}=\{e:W_e\text{ infinite}\}\le_m\mathrm{tr}(U)$ via $e\mapsto$ an index of $\{s:\exists t\ge s\ W_{e,t+1}\ne W_{e,t}\}$, which is $\mathbb N$ if $W_e$ is infinite and finite otherwise. $K\le_m\mathrm{tr}(U)$ via $x\mapsto$ ($\mathbb N$ if $x\in K$, $\emptyset$ otherwise), and $\overline K\le_m\mathrm{tr}(U)$ via $x\mapsto\{s:x\notin K_s\}$.
(d) Let $\mathcal B'$ be the Boolean algebra generated by the c.e. sets. Build $X_0=\mathbb N\supseteq X_1\supseteq\dots$, each a Boolean combination of $W_0..W_{e-1}$ and infinite: $X_{e+1}=X_e\cap W_e$ if this is infinite, else $X_e\setminus W_e$ (then infinite). "Infinite" is $\Pi^0_2$ for these sets, so $\emptyset''$ decides it. The sets $X_e$ generate a filter on $\mathcal B'$ containing no finite set and deciding every $W_e$; extend by cofinite sets to a nonprincipal $U$ on $\mathbb N$; $\mathrm{tr}(U)=\{e:X_{e+1}\subseteq W_e\}\le_T\emptyset''$. $\square$

So a ring of the most classical kind (an ultrapower of $\mathbb Z$, one named element) has H10 of every one of $2^{\aleph_0}$ complexities; but no specific nonprincipal ultrafilter is definable in ZFC, so this exceeds no ceiling for *definable* rings.

**2.3 Borel families: a $\Sigma^1_2$ ceiling, hardness open.** Let $\mathcal B(X,\mathcal O(\mathbb C^2))$ be the ring of Borel maps from a Polish space $X$ to $\mathcal O(\mathbb C^2)$, with pointwise operations. Elements are coded by Borel codes (a $\Pi^1_1$ set), equality is $\Pi^1_1$; equality occurs positively but its complexity is $\Pi^1_1$, so the presentation is $\Sigma^1_2$ and Theorem 1 gives $\mathrm{H10}\in\Sigma^1_2$, absolute. Solvability of a system with a parameter $\xi\in\mathcal B$ means: every fibre is solvable *and* there is a Borel selection; for fibres of the analytic type of the companion package a Borel selection can fail (relativize Kleene's tree with no hyperarithmetical path to a cone), so the problem is not just "all fibres solvable". We did not prove $\Sigma^1_2$-hardness for any such ring. OPEN: a natural ring with $\Sigma^1_2$-complete H10.

## 3. Which complexities can H10 have at all

**Proposition 6 (closure obstruction).** For every $(R,L)$, $\mathrm{H10}(R,L)$ is closed under conjunction: $\{\langle\Phi,\Psi\rangle:\Phi,\Psi\in\mathrm{H10}\}\le_1\mathrm{H10}$. If $R$ is a domain it is also closed under disjunction.

*Proof.* Rename the unknowns of $\Psi$ apart and take the union of the systems; for a domain, $\{A_i=0\}\vee\{B_j=0\}$ in disjoint unknowns is the system $\{A_iB_j=0\}$. $\square$

**Corollary 7.** Let $D_2$ be $m$-complete for the d.c.e. sets ($\Sigma^0_1\wedge\Pi^0_1$) and $\check D_2$ its complement. No domain has $\mathrm{H10}\equiv_mD_2$, and no ring at all has $\mathrm{H10}\equiv_m\check D_2$. So not every arithmetical (a fortiori not every $\Sigma^1_1$) $m$-degree is the degree of a Hilbert tenth problem; the answer to "is every $\Sigma^1_1$ set $m$-equivalent to H10 of some ring?" is no.

*Proof.* $D_2\vee D_2$ is $m$-hard for the class $\{X\cup Y: X$ d.c.e., $Y$ c.e.$\}$, which contains the 3-c.e. sets, and the difference hierarchy is proper, so $D_2\vee D_2\not\le_mD_2$. Dually $\check D_2\wedge\check D_2\not\le_m\check D_2$. Apply Proposition 6. $\square$

$D_2$ itself is realized by a ring with a zero divisor: if $R_1$ has $\Sigma^0_1$-complete and $R_2$ has $\Pi^0_1$-complete H10, then $R_1\times R_2$ with the idempotent $(1,0)$ named and the two languages interpreted in the two factors has H10 $=\{\Phi:\pi_1\Phi\in\mathrm{H10}(R_1)\wedge\pi_2\Phi\in\mathrm{H10}(R_2)\}$, which is $D_2$-complete (multiply a system of the first language by the idempotent to make its second projection trivial). Natural rings with $\Pi^0_1$-complete H10 are not known to us (compact rings give $\Pi^0_1$ upper bounds by Theorem 1(3); e.g. $\mathbb F_p[[t]]$ with $t$ has H10 in $\Pi^0_1$, and its decidability is open).

## 4. Summary of the ceiling

| presentation of $R$ | bound on H10 | attained |
|---|---|---|
| countable, c.e. | $\Sigma^0_1$ | $\mathbb Z$ |
| effectively compact | $\Pi^0_1$ | (natural example not known) |
| effectively $\sigma$-compact | $\Sigma^0_2$ | finite-order entire functions on $\mathbb C^2$ |
| Polish / analytic ($\Sigma^1_1$) | $\Sigma^1_1$ | $\mathcal O(\mathbb C^2)$ with $e^{2\pi iz_j}$ |
| $\Sigma^1_2$ | $\Sigma^1_2$, absolute | (completeness open) |
| $\Sigma^1_3$ | can be ZFC-independent | toy example |
| not real-presented | anything; ZFC-independent for a parameter-free definable ring | Sierpiński ring; ultrapowers ($2^{\aleph_0}$ values) |

## Weakest step

Proposition 4 rests on Sierpiński's theorem as cited (CH iff the plane is a union of a set with countable vertical sections and a set with countable horizontal sections); Proposition 5(b) on the countable atomless algebra having $2^{\aleph_0}$ ultrafilters. Both are standard.

## References

* W. Sierpiński, Sur un théorème équivalent à l'hypothèse du continu, Bull. Int. Acad. Sci. Cracovie (1919); see also Hypothèse du continu (1934).
* J. Shoenfield, The problem of predicativity, in Essays on the Foundations of Mathematics (1961).
* J. Łoś, Quelques remarques, théorèmes et problèmes sur les classes définissables d'algèbres (1955).
* Davis, Putnam, Robinson, Matiyasevich (DPRM).
* Yu. Ershov, On a hierarchy of sets I–III, Algebra i Logika (1968–70) (difference hierarchy).
* S. C. Kleene (trees without hyperarithmetical paths).
