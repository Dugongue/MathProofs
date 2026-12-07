# Hilbert's tenth problem for entire functions in two variables is $\Sigma^1_1$-complete

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

## Abstract

Let $\mathcal O(\mathbb C^2)$ be the ring of entire functions of two complex variables, with the constants $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$. We show that the set of finite systems of polynomial equations with coefficients in $\mathbb Z[z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}]$ that are solvable in $\mathcal O(\mathbb C^2)$ is $\Sigma^1_1$-complete. In particular it is not arithmetical and not hyperarithmetical, and there are solvable systems with no solution whose Taylor coefficients are hyperarithmetical. The same holds for entire functions on $\mathbb C_p^2$ with the constants $z_j$ and $s(z_j)$, $s(z)=\prod_{n\ge0}(1-p^nz)$. The mechanism: modulo $e^{2\pi iz_2}-1$, a function of two variables is an arbitrary sequence of entire functions of one variable, positive-existential formulas pass to this product factor by factor, and the transverse lines couple consecutive factors. We also show that, in one variable, a natural class of "integrality at every integer" problems without coupling is $\Pi^0_2$-complete, and we give conditional statements for the plain languages $\{z_1,z_2\}$ and $\{z\}$.

## 1. Introduction

Hilbert's tenth problem for a ring $R$ with a set $L$ of named elements, $\mathrm{H10}(R,L)$, is the set of finite systems of polynomial equations with coefficients in $\mathbb Z[L]$ that have a solution in $R$. For rings of functions the witnesses are infinite objects, so the trivial upper bound is $\Sigma^1_1$. The known undecidability results for rings of entire or meromorphic functions (Lipshitz–Pheidas for $p$-adic entire functions; Garcia-Fritz–Pasten in every characteristic; Pheidas–Vidaux in several complex variables with extra predicates; Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux for exponential polynomials; Pasten for bounded order) all proceed by interpreting $\mathbb Z$, which gives $\Sigma_1$-hardness. We show that with two variables the upper bound $\Sigma^1_1$ is attained.

**Theorem A.** $\mathrm{H10}(\mathcal O(\mathbb C^2),\{z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}\})$ is $\Sigma^1_1$-complete.

**Theorem B.** For every prime $p$, $\mathrm{H10}(\mathcal O(\mathbb C_p^2),\{z_1,z_2,s(z_1),s(z_2)\})$ is $\Sigma^1_1$-complete, where $s(z)=\prod_{n\ge0}(1-p^nz)$.

**Corollary C.** These sets are not hyperarithmetical; their complements are $\Pi^1_1$-complete. There is a system over $\mathbb Z[z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}]$ that is solvable in $\mathcal O(\mathbb C^2)$ but has no solution with hyperarithmetical Taylor coefficients; every solvable system has a solution computable from Kleene's $\mathcal O$.

**Theorem D (plain language, conditional).** Suppose that in $\mathcal O(\mathbb C)$ with the constant $z$ the set of integer constants is positive-existentially definable, and that some positive-existential formula $\sigma(S)$ is satisfied by $e^{2\pi iz}-1$ and only by functions vanishing on $\mathbb N$. Then $\mathrm{H10}(\mathcal O(\mathbb C^2),\{z_1,z_2\})$ is $\Sigma^1_1$-complete. Both hypotheses follow from positive-existential definability of $\{(c,e^{cz}):c\in\mathbb C\}$ in $\mathcal O(\mathbb C)$.

**Theorem E (one variable, conditional).** If in $\mathcal O(\mathbb C)$ with $z$ the set $I_{\mathbb N}=\{f:f(\mathbb N)\subseteq\mathbb Z\}$ is positive-existentially definable, and some positive-existential $\chi(f,g)$ implies $g(n)=f(n+1)$ for all $n\in\mathbb N$ and is satisfiable in $g$ for every $f$, then $\mathrm{H10}(\mathcal O(\mathbb C),\{z\})$ is $\Sigma^1_1$-complete.

**Proposition F (no coupling: $\Pi^0_2$).** The set of systems "$\exists W\in\mathcal O(\mathbb C)^k$: $Q_1(z,W),\dots,Q_r(z,W)\in I_{\mathbb N}$" with $Q_i\in\mathbb Z[\sqrt2][z,w]$ that are solvable is $\Pi^0_2$-complete.

**What is known and what is new.** Known: the undecidability results listed above; the first-order theory of $\mathcal O(\mathbb C)$ interprets second-order arithmetic (Becker–Henson–Rubel), which concerns full first-order logic, not existential sentences; Kleene's theorem that ill-foundedness of computable trees is $\Sigma^1_1$-complete; Harel's theorem that the recurring domino problem is $\Sigma^1_1$-complete, which is the combinatorial analogue of our mechanism (rows of a tiling coding a path). New, as far as a search of the literature in December 2026 found: Theorems A, B, D, E, Corollary C and Proposition F, and the product-of-lines mechanism for Diophantine problems. Unconditional undecidability of $\mathrm{H10}(\mathcal O(\mathbb C),\{z\})$ is a well-known open problem and is not addressed.

## 2. Preliminaries

$K$ is $\mathbb C$ or $\mathbb C_p$. $\mathcal A=\mathcal O(K)$, $\mathcal R=\mathcal O(K^2)$: power series converging on all of $K$, resp. $K^2$. Both are integral domains. Over $\mathbb C_p$ the Gauss norm $|f|_r=\max|a_{ij}|r^{i+j}$ is multiplicative (Gauss's lemma) and monotone in $r$; $f$ is entire iff $|f|_r<\infty$ for every $r$.

**Systems and disjunctions.** In a domain, $\{A_i=0\}_i\vee\{B_j=0\}_j$ is equivalent to $\{A_iB_j=0\}_{i,j}$, and existential quantifiers commute with conjunction and (in a nonempty structure) with disjunction. So every positive-existential formula is equivalent to an existentially quantified system, and $\mathrm{H10}(R,L)$ is the set of true positive-existential $L$-sentences. Ideal membership $X\in(g_1,\dots,g_k)$ is the existential formula $\exists A\,(X=\sum A_ig_i)$.

**Trees.** For a computable relation $R$ and $A=\{e:\exists f\in\mathbb N^{\mathbb N}\,\forall n\,R(e,f\restriction n)\}$ put $T_e=\{\sigma\in\mathbb N^{<\mathbb N}:\forall\tau\sqsubseteq\sigma\,R(e,\tau)\}$, a uniformly computable family of trees with $e\in A$ iff $T_e$ has an infinite path. By Kleene's normal form every $\Sigma^1_1$ set has this shape, so a computable map $e\mapsto S_e$ with "$S_e$ solvable iff $T_e$ has a path", valid for every uniformly computable family, proves $\Sigma^1_1$-hardness. Fix a computable bijection $\langle\cdot\rangle:\mathbb N^{<\mathbb N}\to\mathbb N$ with $\langle\emptyset\rangle=0$.

**Cited theorems.**
* (Little Picard.) An entire function on $\mathbb C$ omitting two values is constant.
* (DPRM.) Every c.e. relation on $\mathbb N^k$ is Diophantine over $\mathbb Z$, with integer witnesses, uniformly in an index; by Lagrange's four-squares theorem the relation can be taken over $\mathbb Z^k$ (inputs outside $\mathbb N^k$ rejected).
* (Weierstrass interpolation.) For every sequence $(w_n)_{n\in\mathbb Z}$ of complex numbers there is $f\in\mathcal O(\mathbb C)$ with $f(n)=w_n$.
* (Newton polygons over $\mathbb C_p$.) A nonconstant entire function on $\mathbb C_p$ has a zero; on each closed disc an entire function is a polynomial with its zeros in the disc times a unit of the Tate algebra (Weierstrass preparation).

## 3. The upper bound

**Proposition 3.1.** Let $L$ consist of elements of $\mathcal O(K^n)$ with computable Taylor coefficients. Then $\mathrm{H10}(\mathcal O(K^n),L)\in\Sigma^1_1$.

*Proof.* Represent $a\in\mathbb C$ by a fast Cauchy sequence of Gaussian rationals, and $a\in\mathbb C_p$ by a fast Cauchy sequence of algebraic numbers in a fixed computable presentation of $\overline{\mathbb Q}$ with its $p$-adic absolute value. A tuple of power series is coded by the names of its coefficients together with, for each $k$, a bound $M_k$ with $|a_\alpha|\le M_k2^{-k|\alpha|}$; this condition is $\Pi^0_1$ in the code and holds for some choice of bounds iff the series are entire. Each Taylor coefficient of $P(z,X)$, for $P$ a polynomial with coefficients in $\mathbb Z[L]$, is a finite polynomial expression in the coefficients of $X$ and of the elements of $L$, so "$P(z,X)=0$" is $\Pi^0_1$ in the code. Solvability is "there is a code with this $\Pi^0_1$ property". $\square$

## 4. Structure of the two-variable rings

Data:
* Complex: $D=\mathbb Z$, $\mu(w)=w+1$, $s(w)=e^{2\pi iw}-1$ (simple zeros exactly at $D$). In the language $s_j=q_j-1$ with $q_j=e^{2\pi iz_j}$.
* $p$-adic: $D=\{a_n=p^{-n}:n\ge0\}$, $\mu(w)=w/p$, $s(w)=\prod_{n\ge0}(1-p^nw)$. By Euler's identity $s(w)=\sum_k(-1)^kp^{k(k-1)/2}w^k/\prod_{j=1}^k(1-p^j)$; the $k$-th coefficient has absolute value $p^{-k(k-1)/2}$, so $s$ is entire, and its Newton polygon has one segment of each integer slope $k\ge0$ of length one, so its zeros are exactly the points $a_k$, all simple. $\mu(a_n)=a_{n+1}$.

**(R1) Restriction.** For $F\in\mathcal R$ and $d\in K$, $F(\cdot,d)\in\mathcal A$, and $F\mapsto F(\cdot,d)$ is a ring homomorphism sending $z_1\mapsto z$, $z_2\mapsto d$, $s_1\mapsto s$, $s_2\mapsto s(d)$ (and $q_1\mapsto q=e^{2\pi iz}$). Symmetrically for $F(d,\cdot)$.

**(R2) Extension.** For every family $(f_d)_{d\in D}$ in $\mathcal A$ there is $F\in\mathcal R$ with $F(\cdot,d)=f_d$ for all $d\in D$.

*Proof (complex).* $L_n(w)=(e^{2\pi iw}-1)/(2\pi i(w-n))$ is entire with $L_n(m)=\delta_{nm}$ on $\mathbb Z$. For $n\ne0$ let $M_n=\sup_{|z|\le|n|/2}|f_n|\cdot\sup_{|w|\le|n|/2}|L_n|$ and $k_n\ge0$ with $M_n2^{-k_n}\le2^{-|n|}$. Put $F=f_0(z_1)L_0(z_2)+\sum_{n\ne0}f_n(z_1)L_n(z_2)(z_2/n)^{k_n}$. On the bidisc of radius $\rho$ the terms with $|n|\ge2\rho$ are bounded by $2^{-|n|}$, so the series converges locally uniformly, and $F(z_1,m)=f_m(z_1)$.

*Proof ($p$-adic).* $c_n=\prod_{m\ge0,m\ne n}(1-p^{m-n})$ converges, $|c_n|=\prod_{m<n}p^{n-m}\ge1$. $L_n(w)=s(w)/((1-p^nw)c_n)$ is entire, $L_n(a_m)=\delta_{nm}$, and $|L_n|_r\le|s|_r$ since $|1-p^nw|_r=\max(1,p^{-n}r)\ge1$. For $n\ge1$ choose $k_n$ with $|f_n|_{p^{n/2}}p^{-nk_n/2}\le p^{-n}$; $k_0=0$. Put $F=\sum_nf_n(z_1)L_n(z_2)(p^nz_2)^{k_n}$. For $r\le p^{n/2}$ the $n$-th term has Gauss norm $\le|f_n|_{p^{n/2}}|s|_r(p^{-n}r)^{k_n}\le|s|_rp^{-n}$; so for each $r$ the terms tend to $0$ and the sum is entire. At $z_2=a_m$ only the $m$-th term survives and $(p^ma_m)^{k_m}=1$. $\square$

**(R3$'$) Division.** If $G\in\mathcal R$ vanishes on every line $z_2=d$, $d\in D$, then $G\in s_2\mathcal R$.

*Proof (complex).* Near $z_2=n$, $s_2=(z_2-n)u$ with $u$ a unit and $G=(z_2-n)\int_0^1\partial_2G(z_1,n+t(z_2-n))\,dt$. So $G/s_2$ is holomorphic everywhere.
*Proof ($p$-adic).* $G=\sum_iG_i(z_2)z_1^i$ with each $G_i$ vanishing on $D$. On each closed disc, $s$ is a polynomial with its (simple) zeros in the disc times a unit, and $G_i$ is divisible by that polynomial in the Tate algebra; the quotients glue to $H_i\in\mathcal A$ with $G_i=sH_i$ and $|H_i|_r=|G_i|_r/|s|_r$. Since $|G_i|_rr^i\to0$, $\sum H_i(z_2)z_1^i$ is entire and equals $G/s_2$. $\square$

Consequently restriction induces a ring isomorphism $\mathcal R/s_2\mathcal R\cong\prod_{d\in D}\mathcal A$ (injective by (R3$'$), surjective by (R2)).

**(R3) Point ideals.** Let $\lambda(w)\in\{w,\ w+1\}$ (complex) or $\lambda(w)\in\{w,\ w/p\}$ ($p$-adic). For $Q\in\mathcal R$: $Q$ vanishes at every point $(\lambda(d),d)$, $d\in D$, iff $Q\in(s_2,\ z_1-\lambda(z_2))$. As ideals $(s_2,z_1-z_2/p)=(s_2,pz_1-z_2)$, so all generators lie in $\mathbb Z[L]$. Also $Q(b_1,b_2)=0$ iff $Q\in(z_1-b_1,z_2-b_2)$.

*Proof.* "If": the generators vanish at those points. "Only if": $Q(z_1,z_2)-Q(\lambda(z_2),z_2)=(z_1-\lambda(z_2))B$ with $B$ entire: complex, $B=\int_0^1\partial_1Q(\lambda+t(z_1-\lambda),z_2)\,dt$; $p$-adic, $B=\sum_iQ_i(z_2)\sum_{j<i}z_1^j\lambda^{i-1-j}$ for $Q=\sum_iQ_i(z_2)z_1^i$, whose terms have Gauss norm at most $|Q_i|_{pr}(pr)^{i-1}\to0$. The one-variable function $Q(\lambda(w),w)$ vanishes on $D$, so it equals $s(w)C(w)$ (simple zeros; argument of (R3$'$)). The point statement is the same argument in each variable. $\square$

**Lemma 4.1 (linewise transfer).** Let $\varphi(\bar x)=\exists\bar y\bigwedge_jP_j(z,\bar e,\bar x,\bar y)=0$ be a system over $\mathcal A$ whose constants $\bar e$ are the one-variable constants ($z$, and $q$ resp. $s$). Let $\varphi^h(\bar X)$ be the $\mathcal R$-formula $\exists\bar Y\exists\bar C\bigwedge_jP_j(z_1,\bar e^{(1)},\bar X,\bar Y)=s_2C_j$. Then $\mathcal R\models\varphi^h(\bar X)$ iff $\mathcal A\models\varphi(\bar X(\cdot,d))$ for every $d\in D$. The vertical version $\varphi^v$ (roles of $z_1,z_2$ exchanged, $s_1$ for $s_2$) behaves the same on the vertical lines $z_1=d$.

*Proof.* ($\Rightarrow$) Restrict to $z_2=d$ with (R1); $s_2\mapsto s(d)=0$. ($\Leftarrow$) Choose witnesses $\bar y_d$ for each $d$, glue them with (R2) to $\bar Y$; then $P_j(z_1,\bar e^{(1)},\bar X,\bar Y)$ vanishes on every line $z_2=d$, so it lies in $s_2\mathcal R$ by (R3$'$). $\square$

## 5. One-variable definitions

**Lemma 5.1 (constants).** Complex: $\kappa(c)$: "$c(c-1)=0$, or $c$ and $c-1$ are units". $p$-adic: $\kappa(c)$: "$c=0$ or $c$ is a unit". In both cases $\kappa$ defines the constant functions.

*Proof.* Complex: a unit is a nowhere-vanishing entire function; if $c$ and $c-1$ are units then $c$ omits $0$ and $1$ and is constant by Picard; conversely constants $\ne0,1$ satisfy the second clause and $0,1$ the first. $p$-adic: units of $\mathcal O(\mathbb C_p)$ are the nonzero constants (Newton polygons). As systems: $c(c-1)(cv-1)=0,\ c(c-1)((c-1)v'-1)=0$, resp. $c(cv-1)=0$. $\square$

**Lemma 5.2 (integers, complex).** $\zeta(c)$: $\kappa(c)\wedge\exists Q\ (e^{2\pi iz}-1=(z-c)Q)$ defines $\mathbb Z$ (as constants) in $\mathcal O(\mathbb C)$ with constants $z,e^{2\pi iz}$.

*Proof.* For a constant $c$, $z-c$ divides $e^{2\pi iz}-1$ in $\mathcal O(\mathbb C)$ iff $e^{2\pi ic}=1$ iff $c\in\mathbb Z$ (negative integers included). $\square$

**Lemma 5.3 (Pell rigidity; Lipshitz–Pheidas, Garcia-Fritz–Pasten).** The solutions of $X^2-(z^2-1)Y^2=1$ in $\mathcal O(\mathbb C_p)$ are exactly $(\pm x_n,y_n)$, $n\in\mathbb Z$, where $x_n+y_n\sqrt{z^2-1}=(z+\sqrt{z^2-1})^n$.

Cited statement (Garcia-Fritz–Pasten, arXiv 1411.7109, Theorem 4.1): for an integral domain $R$ with a non-archimedean absolute value and $\mathrm{char}\,R\ne2$, the only solutions in $A_R$ (series $\sum c_nt^n$ with $|c_n|r^n\to0$ for every $r>0$) of $X^2-(t^2-1)Y^2=1$ are the pairs $(\pm x_n,y_n)$. For $R=\mathbb C_p$, $A_R=\mathcal O(\mathbb C_p)$; this case is due to Lipshitz–Pheidas.

*Proof (self-contained).* Substitute $z=(t+t^{-1})/2$; then $\sqrt{z^2-1}$ becomes $(t-t^{-1})/2$. For entire $X,Y$, $h(t)=X(z)+Y(z)(t-t^{-1})/2$ is a Laurent series converging on $\mathbb C_p^\times$ (substitution into an entire series converges in every Gauss norm on annuli), and the involution $t\mapsto t^{-1}$ fixes $z$, so $h(t)h(t^{-1})=X^2-(z^2-1)Y^2=1$. If a Laurent series $u=\sum a_kt^k$ converging on $\mathbb C_p^\times$ is a unit, then at every radius $r$ a single term attains $\max|a_k|r^k$ (two tying terms give a zero on $|t|=r$); the dominant index is nondecreasing in $r$ and can only change at a tie, so one index $k$ dominates for all $r$, and letting $r\to0,\infty$ shows $a_j=0$ for $j\ne k$. So $h=at^n$, and $h(t)h(t^{-1})=a^2=1$ gives $a=\pm1$. Then $X=\pm x_n$ and $Y=\pm y_n=y_{\pm n}$ (as $y_{-n}=-y_n$, $x_{-n}=x_n$). $\square$

**Lemma 5.4 (integers, $p$-adic).** $\zeta(c)$: $\kappa(c)\wedge\exists X,Y,Q\ (X^2-(z^2-1)Y^2=1\wedge Y-c=(z-1)Q)$ defines $\mathbb Z$ in $\mathcal O(\mathbb C_p)$ with constant $z$.

*Proof.* $y_n=\sum_k\binom n{2k+1}z^{n-2k-1}(z^2-1)^k$, so $y_n(1)=n$; with $y_{-n}=-y_n$, $\{Y(1)\}=\mathbb Z$ by Lemma 5.3, and for constant $c$, $Y-c\in(z-1)$ iff $Y(1)=c$. $\square$

## 6. Proof of Theorems A and B

Let $(T_e)$ be a uniformly computable family of trees. The relation $\mathrm{Succ}_e(a,b)$: "$a,b\in\mathbb N$, $a=\langle\sigma\rangle$, $b=\langle\sigma^\frown k\rangle$ for some $k$, and $\sigma^\frown k\in T_e$" is decidable uniformly in $e$. By DPRM there is $P_e\in\mathbb Z[a,b,w_1,\dots,w_m]$, computable from $e$, with $\mathrm{Succ}_e(a,b)\iff\exists w\in\mathbb Z^mP_e(a,b,w)=0$ for all $a,b\in\mathbb Z$. If $\emptyset\notin T_e$ output a fixed unsolvable system ($1=0$).

**The system $\Phi_e$.** Unknowns $F,G,W_1..W_m,T_1..T_4$ and the witnesses of the formulas used. Write $a_0=0$ (complex), $a_0=1$ ($p$-adic).

(a) $\zeta^h(F)$, $\zeta^h(W_j)$, $\zeta^h(T_i)$.
(b) $\zeta^v(G)$.
(c) $F-G\in(s_2,\ z_1-z_2)$.
(d) Complex: $(z_2+1+T_1^2+T_2^2+T_3^2+T_4^2)\,P_e(F,G,W)\in(s_2,\ z_1-z_2-1)$. $p$-adic: $P_e(F,G,W)\in(s_2,\ pz_1-z_2)$.
(e) $F\in(z_1-a_0,\ z_2-a_0)$.

$\Phi_e$ is a system over $\mathbb Z[L]$, computable from $e$.

Index the lines of $D$ by $n$ ($d=n$, resp. $d=a_n$). If $\Phi_e$ holds, Lemmas 4.1 and 5.1–5.4 give integers $c_n=F(\cdot,d)$, $w_{j,n}$, $t_{i,n}$ on the horizontal lines and $g_n=G(d,\cdot)$ on the vertical lines.

**Soundness.** Suppose $\Phi_e$ is solvable. (c) at $(d,d)$, which lies on the horizontal line $d$ and the vertical line $d$: $c_n=g_n$. (d) at $(\mu(d),d)$, on the horizontal line $d$ and the vertical line $\mu(d)$: complex, $(n+1+\sum_it_{i,n}^2)P_e(c_n,g_{n+1},w_n)=0$, and for $n\ge0$ the first factor is $\ge1$; $p$-adic, $P_e(c_n,g_{n+1},w_n)=0$. Hence $\mathrm{Succ}_e(c_n,c_{n+1})$ for all $n\ge0$. (e): $F(a_0,a_0)=0$, i.e. $c_0=0=\langle\emptyset\rangle$. By induction $c_n=\langle\sigma_n\rangle$ with $\sigma_n\in T_e$ of length $n$ and $\sigma_{n+1}$ extending $\sigma_n$ ($\langle\cdot\rangle$ is a bijection). So $\bigcup_n\sigma_n$ is an infinite path of $T_e$.

**Completeness.** Let $\alpha$ be a path of $T_e$. For $n\ge0$ put $c_n=g_n=\langle\alpha\restriction n\rangle$, let $w_n\in\mathbb Z^m$ witness $\mathrm{Succ}_e(c_n,c_{n+1})$, and $t_n=0$. In the complex case, for $n<0$ put $c_n=g_n=0$, $w_n=0$, and choose $t_n\in\mathbb Z^4$ with $\sum_it_{i,n}^2=-n-1$ (Lagrange). By (R2) choose $F,W_j,T_i$ equal to these constants on the horizontal lines and $G$ equal to $g_d$ on the vertical lines. (a), (b) hold by Lemma 4.1, since integer constants satisfy $\zeta$. The polynomials in (c), (d), (e) vanish at all the relevant points ($F(d,d)=c_d=g_d=G(d,d)$; at $(\mu(d),d)$ either $P_e(c_n,c_{n+1},w_n)=0$ or the padding factor is $0$; $c_0=0$), so (R3) gives the memberships. $\square$

With Proposition 3.1 this proves Theorems A and B.

## 7. Corollary C

A $\Sigma^1_1$-complete set is not $\Pi^1_1$ (hierarchy theorem), hence not $\Delta^1_1$ = hyperarithmetical (Suslin–Kleene); its complement is $\Pi^1_1$-complete. For the second statement take a computable tree $T$ with an infinite path but no hyperarithmetical path (Kleene) and the system $\Phi_T$. From any solution one computes a path: $F(0,n)$ is the integer $c_n$, computable from a name of $F$ by evaluating the power series to precision $1/3$, and $c_n$ decodes $\sigma_n$. So a hyperarithmetical solution would give a hyperarithmetical path. For the last statement: by the proof of Proposition 3.1 the set of codes of solutions (with growth bounds) is a $\Pi^0_1$ subset of Baire space, computably from the system; it is nonempty when the system is solvable, and by the Kleene basis theorem every nonempty $\Sigma^1_1$ subset of Baire space has a member computable from $\mathcal O$. (It is not computably bounded, so the low basis theorem does not apply.) $\square$

## 8. The plain languages (conditional)

**Proof of Theorem D.** Let $\zeta_0$ define $\mathbb Z$ in $\mathcal O(\mathbb C)$ with $z$, and let $\sigma$ be as in the hypothesis. For a one-variable formula $\psi$ write $\psi^{(2)}$ for its copy with $z_2$ in place of $z$; restriction to a vertical line $z_1=a$ is a homomorphism sending $z_2\mapsto z$, and $f\mapsto f(z_2)$ is a homomorphism back. In $\Phi_e$ replace $s_2,s_1$ by new unknowns $S_2,S_1$, add $\sigma^{(2)}(S_2)$ and $\sigma^{(1)}(S_1)$, and replace $\zeta$ by $\zeta_0$; complex data ($D=\mathbb Z$, $\mu(w)=w+1$).

Soundness: every vertical restriction of $S_2$ satisfies $\sigma$, so $S_2(a,n)=0$ for all $a$ and all $n\in\mathbb N$; likewise $S_1$ vanishes on the vertical lines $z_1=n$, $n\in\mathbb N$. The ($\Rightarrow$) half of Lemma 4.1 needs only that $S_2$ vanishes on the line, and the soundness argument of §6 uses only the lines and points with indices in $\mathbb N$, where $S_1,S_2$ vanish. Completeness: $S_j=e^{2\pi iz_j}-1$ satisfies $\sigma^{(j)}$ (pull back the one-variable witnesses), and then the completeness argument of §6 applies verbatim, with $\zeta_0$ satisfied by the integer constants on all lines. Upper bound: Proposition 3.1.

From (E), positive-existential definability of $\{(c,e^{cz})\}$ by $\varepsilon(c,u)$: $c\in\mathbb Z$ iff $\kappa(c)\wedge\exists u,u_1,Q\ (\varepsilon(1,u_1)\wedge\varepsilon(c,u)\wedge u-1=(u_1-1)Q)$, because $e^z-1$ has simple zeros at $2\pi i\mathbb Z$ and divides $e^{cz}-1$ iff $e^{2\pi ikc}=1$ for all $k$, iff $c\in\mathbb Z$. And $\sigma(S)$: $\exists\tau,v,U,Q\ (\tau v=1\wedge\varepsilon(\tau,U)\wedge S=U-1\wedge S=(z-1)Q)$ forces $S=e^{\tau z}-1$ with $e^\tau=1$, $\tau=2\pi ik\ne0$, so $S$ vanishes on $\frac1k\mathbb Z\supseteq\mathbb N$; $\tau=2\pi i$ gives $e^{2\pi iz}-1$. $\square$

**Proof of Theorem E.** Let $\iota$ define $I_{\mathbb N}$. "$Q(n)=0$ for all $n\in\mathbb N$" is $\iota(Q)\wedge\exists r\,(r^2=2\wedge\iota(rQ))$: an entire $r$ with $r^2=2$ is the constant $\pm\sqrt2$, and $Q(n),\sqrt2Q(n)\in\mathbb Z$ force $Q(n)=0$. System: $\iota(F)$, $\iota(W_j)$, $\chi(F,F')$, "$P_e(F,F',W)$ vanishes on $\mathbb N$", $F\in(z)$. Soundness: $c_n=F(n)\in\mathbb Z$, $F'(n)=c_{n+1}$, $\mathrm{Succ}_e(c_n,c_{n+1})$, $c_0=0$. Completeness: interpolate $F(n)=\langle\alpha\restriction n\rangle$ and the witnesses $W_j(n)$ (Weierstrass), take $F'$ from the hypothesis on $\chi$. Upper bound: Proposition 3.1. $\square$

## 9. Proposition F: the uncoupled class is $\Pi^0_2$-complete

*Proof.* By Weierstrass interpolation a PW-system is solvable iff for every $n\in\mathbb N$ there is $w\in\mathbb C^k$ with all $Q_i(n,w)\in\mathbb Z$: given such $w_n$, interpolate $W(n)=w_n$; conversely evaluate at $n$. For fixed $n$ this is $\exists m\in\mathbb Z^r$ [$\exists w\in\mathbb C^k\bigwedge_iQ_i(n,w)=m_i$], and the bracket is a decidable existential sentence of algebraically closed fields with algebraic parameters; so the class is $\Pi^0_2$. Hardness: for $\mathrm{Tot}=\{e:\forall n\,\varphi_e(n)\!\downarrow\}$ take, by DPRM, $P(e,n,x)$ with $\varphi_e(n)\!\downarrow\iff\exists x\in\mathbb Z^k\,P(e,n,x)=0$, and the PW-system $W_j\in I_{\mathbb N}$ ($j\le k$), $P(e,z,W)\in I_{\mathbb N}$, $\sqrt2P(e,z,W)\in I_{\mathbb N}$. It is solvable iff $\forall n\,\exists x\in\mathbb Z^kP(e,n,x)=0$ iff $e\in\mathrm{Tot}$. $\square$

The statement is unconditional as a statement about PW-systems; under the definability of $I_{\mathbb N}$ these are instances of $\mathrm{H10}(\mathcal O(\mathbb C),\{z\})$. Without coupling of values at different points, interpolation decouples the points: in one variable $\mathcal O(\mathbb C)/(\sin\pi z)\cong\prod_{n\in\mathbb Z}\mathbb C$, a product of fields, while in two variables $\mathcal O(\mathbb C^2)/(\sin\pi z_2)\cong\prod_n\mathcal O(\mathbb C)$ and the transverse lines provide the coupling.

## 10. Open problems

1. $\mathcal O(\mathbb C_p^2)$ in the plain language $\{z_1,z_2\}$: can a positive-existential system force a function with infinitely many zeros? All known witnesses (Pell solutions, constants) are polynomials or constants.
2. One complex variable: is $\mathrm{H10}(\mathcal O(\mathbb C),\{z\})$ $\Sigma^1_1$-hard, even assuming (E)? Is any coupling of $f(n)$ with $f(n+1)$ positive-existentially definable?
3. Positive characteristic: Garcia-Fritz–Pasten interpret $\mathbb Z$ through indices of Pell solutions, not as constants, so the linewise transport of constants does not apply as is.
4. Real-analytic or continuous functions on $\mathbb R^2$ with $\sin\pi x_j$: no linewise positive-existential definition of the integers as constants is known.
5. Is there a natural Diophantine problem over a ring of functions that is hyperarithmetical but not arithmetical?

## References

* J. Becker, C. W. Henson, L. Rubel, First-order conformal invariants, Ann. of Math. 112 (1980).
* D. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux, The Diophantine problem for rings of exponential polynomials, Ann. Sc. Norm. Super. Pisa (2022); arXiv 2004.00612.
* M. Davis, H. Putnam, J. Robinson, The decision problem for exponential Diophantine equations, Ann. of Math. 74 (1961); Y. Matiyasevich, Enumerable sets are Diophantine, Soviet Math. Dokl. 11 (1970).
* J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978).
* N. Garcia-Fritz, H. Pasten, Uniform positive existential interpretation of the integers in rings of entire functions of positive characteristic, J. Number Theory 156 (2015); arXiv 1411.7109 (Theorem 4.1 read).
* D. Harel, Effective transformations on infinite trees, with applications to high undecidability, dominoes, and fairness, J. ACM 33 (1986).
* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955); On the forms of the predicates in the theory of constructive ordinals II, Amer. J. Math. 77 (1955).
* L. Lipshitz, T. Pheidas, An analogue of Hilbert's tenth problem for p-adic entire functions, J. Symbolic Logic 60 (1995).
* H. Pasten, Hilbert's tenth problem for rings of holomorphic functions of bounded order, arXiv 2406.12791.
* T. Pheidas, X. Vidaux, Hilbert's tenth problem for complex meromorphic functions in several variables, arXiv 1711.09412.
* G. E. Sacks, Higher Recursion Theory, Springer 1990 (Kleene and Gandy basis theorems).
