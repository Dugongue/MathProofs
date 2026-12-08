# Coefficient-computable witnesses: Hilbert's tenth problem over entire functions is $\Sigma^0_4$-complete

Status: written proof, not independently audited.

## 0. Setting and the question

$\mathcal R=\mathcal O(\mathbb C^2)$ with the language $L=\{z_1,z_2,q_1,q_2\}$, $q_j=e^{2\pi iz_j}$, $s_j=q_j-1$. Companion packages:

* [A] *HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete* (Paper.md): Theorem A, the systems $\Phi_e$ of its §6, the facts (R1), (R2), (R3$'$), (R3), Lemma 4.1, Lemmas 5.1, 5.2.
* [W] *WitnessEffectivityLadderForAnalyticHilbertTenth*: Theorem 1 (transfer), Lemma 2.2, and the Remark after Theorem 1, which left open the exact level of H10 when witnesses are only required to have a computable sequence of Taylor coefficients (bounds there: $\Sigma^0_3$-hard, in $\Sigma^0_4$).

Definitions.
* $\mathcal R_{\mathrm{coef}}$: entire $F=\sum_\alpha a_\alpha z^\alpha$ whose coefficient sequence $(a_\alpha)$ is a computable sequence of complex numbers (one algorithm outputs a Gaussian rational within $2^{-k}$ of $a_\alpha$ on input $(\alpha,k)$).
* $\mathcal R_{\mathrm{loc}}$: entire $F$ such that for every $\rho\in\mathbb N$ the restriction of $F$ to the closed bidisc $\bar\Delta_\rho=\{\|z\|_\infty\le\rho\}$ is computable (has a computable sequence of polynomials $p_k$ with $\sup_{\bar\Delta_\rho}|F-p_k|\le2^{-k}$). The algorithm may depend on $\rho$; nothing is required uniformly in $\rho$.
* $\mathcal R_{\mathrm{REC}}$: entire functions with a computable name in the sense of [W] (uniformly in $\rho$).

**Theorem 1.** $\mathrm{H10}(\mathcal R_{\mathrm{coef}},L)$ is $\Sigma^0_4$-complete. More precisely, for the computable family $e\mapsto\Phi_e$ of [A, §6]:
$$\Phi_e\text{ is solvable in }\mathcal R_{\mathrm{coef}}\iff T_e\text{ has a path computable from }0'.$$

So coefficient-computable witnesses cost exactly one jump over computable witnesses ($\Sigma^0_3$-complete, [W]), and the problem is $\equiv_1\emptyset^{(4)}$, the same degree as witnesses computable from $0'$, although $\mathcal R_{\mathrm{coef}}\subsetneq\mathcal R_{0'}$.

## 1. Coefficient-computable = locally computable

**Proposition 1.1.** $\mathcal R_{\mathrm{coef}}=\mathcal R_{\mathrm{loc}}$, and $\mathcal R_{\mathrm{REC}}\subsetneq\mathcal R_{\mathrm{coef}}\subsetneq\mathcal R_{0'}$ (witnesses with a name computable from $0'$).

*Proof.* $\supseteq$: if $F|_{\bar\Delta_1}$ is computable, then $a_\alpha=(2\pi i)^{-2}\oint\oint F(\xi)\xi^{-\alpha-1}d\xi$ over the torus $|\xi_1|=|\xi_2|=1$ is computable uniformly in $\alpha$.

$\subseteq$: fix $\rho$. Since $F$ is entire, $C_\rho:=\sup_\alpha|a_\alpha|(2\rho)^{|\alpha|}<\infty$. Fix an integer $M\ge C_\rho$ (one number, hard-wired). On $\bar\Delta_\rho$, $|\sum_{|\alpha|>N}a_\alpha z^\alpha|\le M\sum_{d>N}(d+1)2^{-d}\le M(N+3)2^{-N}$, an explicit computable bound. So the truncations, with coefficients approximated, form a computable name of $F|_{\bar\Delta_\rho}$.

Strictness on the left: [W, Remark] gives $f\in\mathcal R_{\mathrm{coef}}$ whose maximum modulus on $|z|=2(e+1)$ is not computably bounded in $e$, so no computable name exists. Strictness on the right: a constant $c$ that is computable from $0'$ but not computable. Inclusion $\mathcal R_{\mathrm{coef}}\subseteq\mathcal R_{0'}$: the integer bounds $M_\rho$ above can be found by $0'$ (the condition $\forall\alpha\ |a_\alpha|(2\rho)^{|\alpha|}\le M$ is $\Pi^0_1$), uniformly in $\rho$, which gives a $0'$-computable name. $\square$

(The point of the proposition: coefficient-computability is the same as computability on every compact set, with the growth constant as non-uniform advice. This is presumably folklore in computable analysis; we did not find it stated.)

**Lemma 1.2 (closure).** $\mathcal R_{\mathrm{loc}}$ is a subring of $\mathcal R$ containing $L$, and it is closed under every *local operator* used in [A]:
1. ring operations;
2. exact division by $s_2$ (when $G\in s_2\mathcal R$) and by $s_1$;
3. $Q\mapsto B=\int_0^1\partial_1Q(\lambda+t(z_1-\lambda),z_2)\,dt$ for $\lambda\in\{z_2,z_2+1\}$ or a constant $\lambda=b_1\in\mathbb Z$, and the analogous $\partial_2$ integral;
4. $Q\mapsto C(w)=Q(\lambda(w),w)/s(w)$ when the quotient is entire (one variable, then viewed as a function of $z_2$), and $Q\mapsto Q(b_1,\cdot)$.

*Proof.* In each case the restriction of the output to $\bar\Delta_\rho$ is computable from the restriction of the input(s) to $\bar\Delta_{\rho+2}$ (say), by a fixed algorithm. Ring operations and (3), (4)-restriction are clear (derivatives on a smaller polydisc by Cauchy). Division: for $|z_2|\le\rho$ and $N=\rho+1$, $H=G/s_2$ satisfies
$$H(z_1,z_2)=\frac1{2\pi i}\oint_{\Gamma}\frac{G(z_1,\xi)}{s(\xi)(\xi-z_2)}\,d\xi,$$
$\Gamma$ the boundary of the rectangle $|\mathrm{Re}\,\xi|\le N+\tfrac12$, $|\mathrm{Im}\,\xi|\le1+\rho$ (Cauchy's formula for the entire function $H(z_1,\cdot)$; $G=s_2H$). On the vertical sides $e^{2\pi i\xi}$ is a negative real, so $|s|\ge1$; on the horizontal sides $|e^{2\pi i\xi}|=e^{\mp2\pi(1+\rho)}$, so $|s|\ge1-e^{-2\pi}$. Hence the integrand is computable on $\Gamma$ from $G$ on a compact set, with an explicit lower bound for $|s|$. The one-variable quotient in (4) is the same formula. Since the algorithm for $\bar\Delta_\rho$ uses only the (non-uniform) algorithm for the input on a larger polydisc, the output is in $\mathcal R_{\mathrm{loc}}$. $\square$

## 2. Gluing Δ⁰₂ data

**Lemma 2.1 (limit gluing).** Let $c:\mathbb Z\times\mathbb N\to\mathbb N$ be computable such that $c_n:=\lim_sc(n,s)$ exists for every $n$, and let $\Theta$ be a computable map from $\mathbb N$ to names of entire functions of one variable. Then there is $F\in\mathcal R_{\mathrm{loc}}$ with $F(z_1,n)=\Theta(c_n)(z_1)$ for every $n\in\mathbb Z$. The same holds with the roles of $z_1,z_2$ exchanged.

*Proof.* Call $s$ a *change stage* for $n$ if $s=0$ or $c(n,s)\ne c(n,s-1)$; this is decidable, and each $n$ has finitely many. For a change stage $s>0$ with previous change stage $s'$ put $\Delta_{n,s}=\Theta(c(n,s))-\Theta(c(n,s'))$, and $\Delta_{n,0}=\Theta(c(n,0))$; then $\sum_{s\text{ change}}\Delta_{n,s}=\Theta(c_n)$ (finite telescoping sum). With $L_n(w)=(e^{2\pi iw}-1)/(2\pi i(w-n))$ as in [A, (R2)] ($L_n(m)=\delta_{nm}$ on $\mathbb Z$) put
$$\tau_{n,s}=\Delta_{n,s}(z_1)L_n(z_2)\Big(\frac{z_2}{n}\Big)^{k_{n,s}}\ (n\ne0),\qquad \tau_{0,s}=\Delta_{0,s}(z_1)L_0(z_2),$$
with $k_{n,s}$ the least $k$ such that a computable upper bound for $\sup_{|z_1|\le|n|/2}|\Delta_{n,s}|\cdot\sup_{|w|\le|n|/2}|L_n|$ is $\le2^{k-|n|-s}$. Then $\sup_{\bar\Delta_{|n|/2}}|\tau_{n,s}|\le2^{-|n|-s}$, and $k_{n,s}$ is computable from $(n,s)$. Let
$$F=\sum_{n\in\mathbb Z}\ \sum_{s\text{ change for }n}\tau_{n,s}.$$
*Entire.* On $\bar\Delta_\rho$, the terms with $|n|\ge2\rho$ are bounded by $2^{-|n|-s}$, summable; the terms with $|n|<2\rho$ are finitely many. So the series converges locally uniformly.
*Values.* $L_n(m)=\delta_{nm}$ and $(m/m)^k=1$ give $F(z_1,m)=\sum_s\Delta_{m,s}=\Theta(c_m)$.
*Locally computable.* Fix $\rho$ and let $s^*$ be a stage after which $c(n,\cdot)$ is constant for all $|n|<2\rho$ (finitely many $n$; $s^*$ is non-uniform advice). For precision $2^{-k}$ take $K=k+4$ and
$$P=\sum_{|n|<2\rho}\ \sum_{s\le s^*\text{ change}}\tau_{n,s}+\sum_{2\rho\le|n|\le K}\ \sum_{s\le K\text{ change}}\tau_{n,s},$$
a finite sum of computable functions. The omitted terms all have $|n|\ge2\rho$ and ($|n|>K$ or $s>K$), so on $\bar\Delta_\rho$ they sum to at most $\sum_{|n|>K}\sum_s2^{-|n|-s}+\sum_n\sum_{s>K}2^{-|n|-s}\le4\cdot2^{-K}+3\cdot2^{-K}<2^{-k-1}$. Approximating $P$ to $2^{-k-1}$ gives a name of $F|_{\bar\Delta_\rho}$. $\square$

The point of the construction: a later change of the data on the line $z_2=n$ is never made by *replacing* the term (which would cost the size of the old term, not small in the stage), but by *adding* a correction that is $2^{-s}$-small on the bidisc of radius $|n|/2$. Exactness on the line is kept because $(z_2/n)^k=1$ there.

## 3. Proof of Theorem 1

*Upper bound* ([W, Remark], made explicit). $\Phi$ (unknowns $X_1..X_k$) is solvable in $\mathcal R_{\mathrm{coef}}$ iff there are indices $i_1..i_k$ such that: each $\varphi_{i_j}$ is total and outputs fast Cauchy approximations to a coefficient sequence ($\Pi^0_2$); each sequence is entire, $\forall m\,\exists M\,\forall\alpha\ |a_\alpha|2^{m|\alpha|}\le M$ ($\Pi^0_3$); every Taylor coefficient of every $P(z,X)$ vanishes ($\Pi^0_1$ given totality: the coefficient at $\alpha$ is a finite polynomial expression in the coefficients of $X$ and of the elements of $L$ of degree $\le|\alpha|$). So $\Sigma^0_4$.

*Soundness.* Let $\Phi_e$ have a solution in $\mathcal R_{\mathrm{coef}}$. By [A, §6] (which holds for every solution in $\mathcal O(\mathbb C^2)$), $c_n=F(0,n)$ are the codes $\langle\alpha\restriction n\rangle$ of a path $\alpha$ of $T_e$. By Proposition 1.1, $F$ has a $0'$-computable name, so $n\mapsto F(0,n)$ (evaluate to precision $1/3$) is $0'$-computable, and $\alpha\le_T0'$.

*Completeness.* Let $\alpha\le_T0'$ be a path of $T_e$. By Shoenfield's limit lemma, $\alpha(i)=\lim_s\hat\alpha(i,s)$ for a computable $\hat\alpha$. Follow the completeness proof of [A, §6] and replace each use of (R2) by Lemma 2.1:

* $F$, $G$: data $c_n=g_n=\langle\alpha\restriction n\rangle$ for $n\ge0$, approximated by $\langle\hat\alpha(\cdot,s)\restriction n\rangle$, which stabilises; $c_n=g_n=0$ for $n<0$. Constant functions, $\Theta(c)=c$. $G$ uses the vertical version.
* $W_j$: at stage $s$ let $w_{n,s}$ be the first $w$ in a fixed enumeration of $\mathbb Z^m$, among the first $s$, with $P_e(c_{n,s},c_{n+1,s},w)=0$, else $0$. Once $c_n,c_{n+1}$ have settled and $s$ exceeds the position of the least true witness, $w_{n,s}$ is constant. For $n<0$, $w_n=0$.
* $T_i$: computable data ($0$ for $n\ge0$, a four-squares representation of $-n-1$ for $n<0$).
* Witnesses of $\zeta^h(F)$, $\zeta^h(W_j)$, $\zeta^h(T_i)$, $\zeta^v(G)$ (Lemma 4.1 ($\Leftarrow$) of [A]): on the line with integer constant $c$, the witnesses of $\kappa(c)$ are constants computable from $c$ ($v=1/c$, $v'=1/(c-1)$ if $c\notin\{0,1\}$, else $0$), and $Q_c=(e^{2\pi iz}-1)/(z-c)$ is computable uniformly from $c\in\mathbb Z$. So each is $\Theta(\text{line integer})$ for a computable $\Theta$, and the line integer is a limit as above; Lemma 2.1 glues them into $\mathcal R_{\mathrm{loc}}$.
* The quotients $C_j=P_j(\dots)/s_2$ in Lemma 4.1 and the witnesses $B$, $C$ of the ideal memberships (c), (d), (e) via (R3): these are obtained from polynomial expressions in the functions above by the local operators of Lemma 1.2, hence lie in $\mathcal R_{\mathrm{loc}}$.

The functions built have the same restrictions to the lines $z_2=n$ (resp. $z_1=n$) as in [A], and the equations of $\Phi_e$ are verified in [A] only through these restrictions and the point values at $(n,n)$, $(n+1,n)$, $(0,0)$; so they hold. By Proposition 1.1 the solution lies in $\mathcal R_{\mathrm{coef}}$.

*Completeness of the level.* $\{e:T_e$ has a path computable from $0'\}$ is $\Sigma^0_4$-complete: [W, Lemma 2.2] with $H_a=0'$ ($\Sigma^0_3(0')=\Sigma^0_4$). Combined with the upper bound, $\mathrm{H10}(\mathcal R_{\mathrm{coef}},L)$ is $\Sigma^0_4$-complete; both it and $\emptyset^{(4)}$ are cylinders (padding), so $\mathrm{H10}(\mathcal R_{\mathrm{coef}},L)\equiv_1\emptyset^{(4)}$. $\square$

## 4. Relativisation and consequences

**Corollary 4.1.** For a Turing ideal $\mathcal C$ let $\mathcal R^{\mathrm{coef}}_{\mathcal C}$ be the entire functions whose coefficient sequence is computable from some $X\in\mathcal C$, and $\mathcal C^+=\{Y:Y\le_TX'\text{ for some }X\in\mathcal C\}$ (a Turing ideal). Then $\Phi_e$ is solvable in $\mathcal R^{\mathrm{coef}}_{\mathcal C}$ iff $T_e$ has a path in $\mathcal C^+$. Hence, by [W, Theorem 2]: coefficients computable from $0^{(n)}$ give $\Sigma^0_{n+4}$-complete; for $\mathcal C=\mathrm{ARITH}$, $\mathrm{HYP}$, or ideals containing $\mathcal O$, $\mathcal C^+=\mathcal C$ and the coefficient and name versions coincide.

*Proof.* Relativise §§1–3 to $X\in\mathcal C$ (soundness gives a path $\le_TX'$; completeness takes a path $\le_TX'$, a limit of an $X$-computable approximation, and Lemma 2.1 relative to $X$). The class $\mathcal C^+$ is closed under $\oplus$ since $X'\oplus Y'\le_T(X\oplus Y)'$. $\square$

**Remark 4.2 (what this does not give).** Corollary 4.1 only moves along the same ladder ($\emptyset^{(\alpha+3)}$ rungs); it does not produce the rungs $\emptyset^{(\alpha+1)}$, $\emptyset^{(\alpha+2)}$ that remain open in [W].

## 5. The $\Sigma^1_2$ ceiling question (not resolved)

The second question attached to this problem, a *natural* ring with $\Sigma^1_2$-complete H10 or a proof that natural rings stay at $\Sigma^1_1$, is not resolved here. Two observations, both elementary:

1. Every ring obtained from $\mathcal O(\mathbb C^2)$ by a witness restriction "$F$ has a name (or coefficient sequence) in $\mathcal C$" for a Turing ideal $\mathcal C$ that is $\Sigma^1_1$-definable as a set of reals has H10 in $\Sigma^1_1$ (solvable iff there is a real in $\mathcal C$ that is a solution code; both conditions $\Sigma^1_1$). So witness restrictions cannot reach $\Sigma^1_2$ unless the ideal itself is beyond $\Sigma^1_1$ (e.g. the constructible reals, which by Shoenfield give back $\Sigma^1_1$, [W, Lemma 2.5]).
2. Rings of functions on $\mathbb R$ with Borel-type regularity and pointwise equations (Borel, Baire class $\alpha$) collapse to the pointwise problem whenever the solution sets are closed with $\sigma$-compact sections, by the Kuratowski–Ryll-Nardzewski selection theorem (used as cited); so these are not candidates either.

## 6. Open

1. A natural ring with $\Sigma^1_2$-complete H10 (or a definability-based theorem excluding one).
2. Witness classes defined by analytic (not computability-theoretic) conditions inside $\mathcal O(\mathbb C^2)$, e.g. bounded order: the companion growth-bound package gives $\Sigma^0_2$ for finite order and type; arbitrary type is open there.

## References

* [A], [W]: companion packages named in §0.
* J. Shoenfield, On degrees of unsolvability, Ann. of Math. 69 (1959) (limit lemma).
* D. Cenzer, J. Remmel, Index sets for $\Pi^0_1$ classes, Ann. Pure Appl. Logic 93 (1998) (used through [W, Lemma 2.2]).
* K. Kuratowski, C. Ryll-Nardzewski, A general theorem on selectors, Bull. Acad. Polon. Sci. 13 (1965) (used as cited).
* M. B. Pour-El, J. I. Richards, Computability in Analysis and Physics, Springer 1989 (background on computable functions on compact sets).
