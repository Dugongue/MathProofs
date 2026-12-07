# Weihrauch degrees of Diophantine decision and search, from the integers to entire functions in two variables

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Informal proofs; cited facts of Weihrauch theory are marked.

## Abstract

We place the decision and search problems attached to Hilbert's tenth problem in the Weihrauch lattice. Over $\mathbb Z$, deciding solvability of one system is strictly below LPO, deciding whether some system in an input list is solvable is equivalent to LPO, its parallelisation to lim, and deciding whether infinitely many systems in a list are solvable to LPO$'$; the parallelisation of the one-system problem is strictly below lim. Over the ring $\mathcal O(\mathbb C^2)$ with $z_j,e^{2\pi iz_j}$, where solvability is $\Sigma^1_1$-complete, deciding solvability of a system with one entire parameter is equivalent to $\chi_{\Pi^1_1}$ (deciding well-foundedness of a tree), and finding a solution is equivalent to choice on Baire space $\mathrm C_{\mathbb N^{\mathbb N}}$; these two are incomparable, and the versions without parameters are strictly weaker. Weihrauch reducibility separates problems with literally the same set of solvable instances: over $\mathbb Z$ search is computable, while a family of two-variable systems whose solvable instances are exactly the halting set has no computable search, indeed no hyperarithmetical one. Finally, the subring of functions coded in an $\omega$-model $M$ is positive-existentially closed in $\mathcal O(\mathbb C^2)$ iff every computable ill-founded tree has a path in $M$, and closed for parameters from $M$ iff $M$ is a $\beta$-model.

## 1. Setting

**Represented spaces.** $\mathbb N$ (discrete; finite systems are natural numbers), Baire space $\mathbb N^{\mathbb N}$, Cantor space. Complex numbers are named by fast Cauchy sequences of Gaussian rationals. A tuple of entire functions on $\mathbb C^n$ is named by names of its Taylor coefficients together with bounds $(M_k)_k$ with $|a_\alpha|\le M_k2^{-k|\alpha|}$; evaluation at a point is computable on names, and the ring operations are computable.

**Weihrauch reducibility.** For multi-valued $f,g$ on represented spaces, $f\le_Wg$ iff there are computable $H,K$ such that for every name $p$ of an input of $f$, $K(p)$ names an input of $g$, and for every name $q$ of a $g$-output on that input, $H(p,q)$ names an $f$-output. $\hat f$ is the parallelisation (countably many instances at once). Cited facts (Brattka–Gherardi–Pauly, survey "Weihrauch complexity in computable analysis", 2021): LPO$:\mathbb N^{\mathbb N}\to\{0,1\}$, $p\mapsto[p=0^\omega]$; $\lim$ on convergent sequences in Baire space; $\lim\equiv_W\widehat{\mathrm{LPO}}$; LPO$'$ is LPO composed with lim (the jump), and a problem "decide a $\Sigma^0_2$ (equivalently $\Pi^0_2$) property of the input, uniformly" is $\le_W$LPO$'$. $\mathrm C_{\mathbb N^{\mathbb N}}$: given a tree $T\subseteq\mathbb N^{<\mathbb N}$ with an infinite path, output a path. $\chi_{\Pi^1_1}$: given a tree $T$, output $1$ iff $T$ is well-founded.

**Lightface $\Sigma^1_1$ decisions.** If $A\subseteq\mathbb N^{\mathbb N}$ is $\Sigma^1_1$ (lightface) then $\chi_A\le_W\chi_{\Pi^1_1}$: by the uniform Kleene normal form there is a computable $p\mapsto T_p$ with $p\in A$ iff $T_p$ is ill-founded; flip the answer.

## 2. The integers

$\mathrm{Dec}_{\mathbb Z}$: given a system (a number), decide solvability in $\mathbb Z$. $\mathrm{Dec}^\omega_{\mathbb Z}$: given a sequence of systems (an element of Baire space), decide whether some member is solvable. $\mathrm{Inf}^\omega_{\mathbb Z}$: given a sequence of systems, decide whether infinitely many members are solvable. $\mathrm{Find}_{\mathbb Z}$: given a solvable system, output a solution.

**Theorem 2.1.**
(a) $\mathrm{Dec}^\omega_{\mathbb Z}\equiv_W\mathrm{LPO}$ and $\widehat{\mathrm{Dec}^\omega_{\mathbb Z}}\equiv_W\lim$.
(b) $\mathrm{Dec}_{\mathbb Z}<_W\mathrm{LPO}$ and $\widehat{\mathrm{Dec}_{\mathbb Z}}<_W\lim$.
(c) $\mathrm{Inf}^\omega_{\mathbb Z}\equiv_W\mathrm{LPO}'$.
(d) $\mathrm{Find}_{\mathbb Z}$ is computable.

*Proof.* (a) $\le$: enumerate pairs (index, candidate solution) and output the sequence that is $0$ until a solution is found; one LPO query. $\ge$: given $q$, let the $n$-th system be $1=0$ if $q(n)=0$ and $0=0$ otherwise; some member is solvable iff $q\ne0^\omega$. The parallel statement follows since $\lim\equiv_W\widehat{\mathrm{LPO}}$ and parallelisation is monotone.

(b) $\mathrm{Dec}_{\mathbb Z}\le_W\mathrm{Dec}^\omega_{\mathbb Z}$ (constant list). Not conversely: if $\mathrm{LPO}\le_W\mathrm{Dec}_{\mathbb Z}$ via $H,K$, then $K(0^\omega)$, a number, is determined by a prefix $0^s$, so every $p$ extending $0^s$ is sent to the same instance and receives the same answer bit $b$; $H(0^\omega,b)=1$ is determined by a prefix $0^t$; then $p=0^{\max(s,t)}10^\omega$ gets the wrong answer. Parallel: $\widehat{\mathrm{Dec}_{\mathbb Z}}\le_W\lim$ by (a). If $\lim\le_W\widehat{\mathrm{Dec}_{\mathbb Z}}$, then for every convergent $p$, $\lim p$ is computable from $p\oplus\emptyset'$ (the answers to a $p$-computable list of instances are computable from $p\oplus\emptyset'$). Take $x\ge_T\emptyset'$ and the $x$-computable sequence of stage approximations to the jump $x'$; its limit computes $x'$, so $x'\le_Tx\oplus\emptyset'\equiv_Tx$, a contradiction.

(c) $\le$: "infinitely many members are solvable" is $\Pi^0_2$ in the input; use the cited fact. $\ge$: an input of LPO$'$ is a sequence $(p_s)$ converging to $q$; under this promise $q=0^\omega$ iff $\forall n\,\forall s_0\,\exists s\ge s_0\ p_s(n)=0$, a $\Pi^0_2$ property $\forall a\exists b\,R(a,b)$ of the input. Let the $k$-th system be $0=0$ if at stage $k$ the least $a$ not yet confirmed (no $b<k$ with $R(a,b)$ found before stage $k$) receives its first confirmation, and $1=0$ otherwise. Infinitely many members are solvable iff every $a$ is confirmed.

(d) Unbounded search. $\square$

## 3. Entire functions in two variables

Let $\mathcal R=\mathcal O(\mathbb C^2)$ with $L=\{z_1,z_2,q_1,q_2\}$, $q_j=e^{2\pi iz_j}$, $s_j=q_j-1$, and a parameter symbol $\gamma$. Problems:

* $\mathrm{Dec}_{\mathcal R}$, $\mathrm{Find}_{\mathcal R}$: given a system over $\mathbb Z[L]$ (a number), decide solvability / output (a name of) a solution of a solvable one.
* $\mathrm{PDec}_{\mathcal R}$, $\mathrm{PFind}_{\mathcal R}$: given a system over $\mathbb Z[L,\gamma]$ and a name of $g\in\mathcal O(\mathbb C)$, with $\gamma$ read as $g(z_1)$, decide solvability / output a solution of a solvable one.

We use the following from the companion paper (HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete, audited): (R1) restriction to lines is a homomorphism; (R2) any family $(f_n)_{n\in\mathbb Z}$ in $\mathcal O(\mathbb C)$ is the family of horizontal restrictions $F(\cdot,n)$ of some $F\in\mathcal R$ (and symmetrically); (R3$'$) a function vanishing on all lines $z_2=n$ is divisible by $s_2$; (R3) vanishing at all points $(n,n)$, resp. $(n+1,n)$, is membership in $(s_2,z_1-z_2)$, resp. $(s_2,z_1-z_2-1)$; Lemma 4.1 there (a one-variable system holds on every horizontal line iff its lift $\varphi^h$ holds), and the formula $\zeta$ defining the integer constants in $\mathcal O(\mathbb C)$ with $z,e^{2\pi iz}$ ($\kappa$: constants via little Picard; $(z-c)\mid e^{2\pi iz}-1$).

**Lemma 3.1 (the parametrised reduction).** There is a computable map $T\mapsto g_T$ from trees to names of entire functions, and a fixed system $\Psi$ over $\mathbb Z[L,\gamma]$, such that $\Psi(g_T)$ is solvable iff $T$ has an infinite path, and from any solution a path is computable uniformly.

*Proof.* Let $L_m(w)=(e^{2\pi iw}-1)/(2\pi i(w-m))$, so $L_m(n)=\delta_{mn}$ on $\mathbb Z$, and for $m\ne0$ fix computable $k_m$ with $\sup_{|w|\le|m|/2}|L_m|\,2^{-k_m}\le2^{-|m|}$. Put $g_T=\sum_{m\in\mathbb Z}\chi(m)L_m(z)(z/m)^{k_m}$ (the $m=0$ term without the factor), where $\chi(m)=1$ iff $m\ge0$ and $m=\langle\sigma\rangle$ with $\sigma\in T$. Since $|\chi|\le1$ the tail bounds do not depend on $T$, so a name of $g_T$ is computable from $T$; $g_T(m)=\chi(m)$ on $\mathbb Z$.

Let $P\in\mathbb Z[a,b,w]$ be a DPRM polynomial for the computable relation $\mathrm{Succ}(a,b)$: "$a,b\in\mathbb N$, $a=\langle\sigma\rangle$, $b=\langle\sigma^\frown k\rangle$ for some $k$" (no tree). $\Psi$ has unknowns $F,G,H,W_1..W_m,T_1..T_4$ (and the witnesses) and the conditions, with $\Pi=z_2+1+\sum_iT_i^2$:

(a) $\zeta^h(F),\zeta^h(H),\zeta^h(W_j),\zeta^h(T_i)$; (b) $\zeta^v(G)$; (c) $F-G\in(s_2,z_1-z_2)$; (d) $\Pi\cdot P(F,G,W)\in(s_2,z_1-z_2-1)$; (d$'$) $H-G\in(s_2,z_1-z_2-1)$; (d$''$) $\exists A,B:\ \Pi\cdot(\gamma-1)=s_2A+(z_1-H)B$; (e) $F\in(z_1,z_2)$.

Soundness. Lines carry integer constants $c_n,h_n,w_n,t_n$ (horizontal) and $g_n$ (vertical). (c): $c_n=g_n$. (d) at $(n+1,n)$ for $n\ge0$: $\mathrm{Succ}(c_n,c_{n+1})$. (d$'$) at $(n+1,n)$: $h_n=c_{n+1}$. (d$''$) restricted to the line $z_2=n\ge0$: $(n+1+\sum t_{i,n}^2)(g_T(z)-1)=(z-h_n)b(z)$ with a nonzero constant factor, so $g_T(c_{n+1})=1$, i.e. $c_{n+1}$ codes a node of $T$. (e): $c_0=0=\langle\emptyset\rangle$. So $c_n=\langle\sigma_n\rangle$ with $\sigma_n\in T$ increasing, and $\bigcup\sigma_n$ is a path; it is computable from a name of $F$ ($c_n=F(0,n)$, evaluated to precision $1/3$).

Completeness. Given a path $\alpha$: $c_n=g_n=\langle\alpha\restriction n\rangle$, $h_n=c_{n+1}$, DPRM witnesses $w_n$, $t_n=0$ for $n\ge0$; for $n<0$: $c_n=g_n=h_n=0$, $w_n=0$, $\sum t_{i,n}^2=-n-1$. Build $F,G,H,W,T$ by (R2). (a), (b) by Lemma 4.1; (c), (d), (d$'$), (e) by (R3). For (d$''$): on the line $n\ge0$, $g_T(z)-1$ vanishes at $c_{n+1}$, so $g_T-1=(z-c_{n+1})b_n$ with $b_n$ entire; on lines $n<0$ the factor $\Pi$ restricts to $0$ and $b_n=0$. Glue the $b_n$ to $B$ by (R2); then $\Pi(\gamma-1)-(z_1-H)B$ vanishes on every horizontal line and is $s_2A$ by (R3$'$). $\square$

**Theorem 3.2.**
(a) $\mathrm{PDec}_{\mathcal R}\equiv_W\chi_{\Pi^1_1}$.
(b) $\mathrm{PFind}_{\mathcal R}\equiv_W\mathrm C_{\mathbb N^{\mathbb N}}$.
(c) $\chi_{\Pi^1_1}$ and $\mathrm C_{\mathbb N^{\mathbb N}}$ are Weihrauch-incomparable. Hence deciding and finding are incomparable for this ring, whereas over $\mathbb Z$ finding is computable and deciding is not.
(d) $\mathrm{Dec}_{\mathcal R}<_W\chi_{\Pi^1_1}$ and $\mathrm{Find}_{\mathcal R}<_W\mathrm C_{\mathbb N^{\mathbb N}}$; $\mathrm{Find}_{\mathcal R}$ has no computable realizer, and no hyperarithmetical one.

*Proof.* (a) $\le$: by the proof of the $\Sigma^1_1$ upper bound (companion paper, Prop. 3.1, relativised to the name of $g$), solvability is a lightface $\Sigma^1_1$ property of the input; use §1. $\ge$: Lemma 3.1 with $T\mapsto(\Psi,g_T)$, answer flipped.

(b) $\le$: the set of augmented names of solutions (coefficient names plus growth bounds) is a $\Pi^0_1$ subset of Baire space relative to the input: each condition (Cauchy-name validity, growth bounds, vanishing of each Taylor coefficient of each equation, the latter being finite expressions in the coefficients) is $\Pi^0_1$. A tree whose paths are exactly these names is computable from the input; apply $\mathrm C_{\mathbb N^{\mathbb N}}$ and forget the bounds. $\ge$: Lemma 3.1.

(c) $\mathrm C_{\mathbb N^{\mathbb N}}\not\le_W\chi_{\Pi^1_1}$: otherwise a path of every computable ill-founded tree would be computable from the tree and one bit, hence computable; but there are computable ill-founded trees without hyperarithmetical paths (Kleene). $\chi_{\Pi^1_1}\not\le_W\mathrm C_{\mathbb N^{\mathbb N}}$: suppose $H,K$ witness it. For every tree $T$, $K(T)$ is ill-founded and every path $f$ of $K(T)$ gives $H(T,f)=\chi_{\Pi^1_1}(T)$. Then $T$ is ill-founded iff $\exists f\,(f\in[K(T)]\wedge H(T,f)\!\downarrow=0)$ and well-founded iff $\exists f\,(f\in[K(T)]\wedge H(T,f)\!\downarrow=1)$; both are lightface $\Sigma^1_1$, so ill-foundedness would be $\Delta^1_1$, contradicting Kleene's $\Sigma^1_1$-completeness.

(d) The discrete problems have realizers computable from one fixed oracle: $\mathrm{Dec}_{\mathcal R}$ from the set $A=\mathrm{H10}(\mathcal R,L)$; $\mathrm{Find}_{\mathcal R}$ from $X=\bigoplus_ns_n$ for chosen solutions $s_n$ of the solvable instances. If $\chi_{\Pi^1_1}\le_W\mathrm{Dec}_{\mathcal R}$, then for every $Y$ the well-foundedness of $Y$-computable trees would be decidable in $Y\oplus A$; take $Y\ge_TA$: the set of well-founded $Y$-computable trees is $\Pi^1_1(Y)$-complete, not $\le_TY$. If $\mathrm C_{\mathbb N^{\mathbb N}}\le_W\mathrm{Find}_{\mathcal R}$, then every $X$-computable ill-founded tree would have an $X$-computable path; the relativised Kleene tree refutes this. The reductions $\le$ are restrictions of (a), (b). The last claim: a solution of $\Phi_T$ (the companion paper's system for a computable tree $T$ without hyperarithmetical path) computes a path. $\square$

## 4. Same solvable instances, different search problems

**Theorem 4.1.** There is a computable family of systems $(\Theta_e)_e$ over $\mathbb Z[L]$ with $\{e:\Theta_e\text{ solvable in }\mathcal R\}=K$ (the halting set), such that every solution of every $\Theta_e$ computes a path through a fixed computable tree with no hyperarithmetical path. In particular "given $e\in K$, find a solution of $\Theta_e$" has no hyperarithmetical realizer, while "given $e\in K$, find a solution of the MRDP system for $e$ over $\mathbb Z$" is computable: the two search problems have literally the same domain $K$ and are not Weihrauch equivalent.

*Proof.* Fix a computable tree $T_0$ with a path but no hyperarithmetical path, and $P_K(e,v)$ with $e\in K\iff\exists v\in\mathbb Z^k\,P_K(e,v)=0$. $\Theta_e$ is the companion paper's system $\Phi_{T_0}$ together with new unknowns $V_1..V_k$, conditions $\zeta^h(V_i)$, and $P_K(e,V)\in(z_1,z_2)$. Soundness: the $V_i$ are integer constants on the line $z_2=0$, and the point condition at $(0,0)$ gives $P_K(e,v)=0$; and $\Phi_{T_0}$ yields a path, computable from the solution. Completeness: a path of $T_0$ and a witness $v$, glued by (R2). $\square$

So Weihrauch reducibility sees the witness relation, not the set: $1$-equivalent (indeed equal) solvability sets can carry search problems of different strength. This is consistent with the fact that every solvable system over $\mathbb Z$ has a finite witness.

## 5. Witness rings inside $\omega$-models

For a Turing ideal $M\subseteq\mathcal P(\mathbb N)$ let $\mathcal R_M$ be the set of elements of $\mathcal R$ having a name in $M$. It is a subring containing $L$ (ring operations are computable on names).

**Theorem 5.1.**
(a) Every positive-existential $L$-sentence true in $\mathcal R$ is true in $\mathcal R_M$ iff every computable ill-founded tree has a path in $M$.
(b) Every positive-existential sentence with parameters from $\mathcal R_M$ true in $\mathcal R$ is true in $\mathcal R_M$ iff every tree in $M$ with an infinite path has an infinite path in $M$, i.e. (Simpson, Subsystems of Second Order Arithmetic, Ch. VII) iff $M$ is a $\beta$-model.
(c) The ideal HYP of hyperarithmetical sets (the least $\omega$-model of $\Sigma^1_1$-AC$_0$) fails (a). Every $\beta$-model satisfies (a) and (b).

*Proof.* (a) $\Leftarrow$: a solvable system has a nonempty $\Pi^0_1$ class of augmented solution names, the set of paths of a computable tree, which has a path in $M$; the solution it names lies in $\mathcal R_M$. $\Rightarrow$: for a computable ill-founded $T$, $\Phi_T$ is solvable, so it has a solution in $\mathcal R_M$, which computes a path; $M$ is closed under $\le_T$. (b) $\Leftarrow$: as in (a), the tree of solution names is computable from the names of the parameters, hence in $M$. $\Rightarrow$: for $T\in M$ with a path, $g_T(z_1)\in\mathcal R_M$ and $\Psi(g_T)$ is solvable (Lemma 3.1), so it has a solution in $\mathcal R_M$, which computes a path of $T$. (c) Kleene's tree; $\beta$-models contain paths of their ill-founded trees. $\square$

This sharpens the remark that no arithmetically presented countable subring of $\mathcal R$ is positive-existentially closed: no subring whose elements are all hyperarithmetical is.

## 6. Function-ring sections

For compact semialgebraic $X$ defined over $\mathbb Q$ and $\mathcal C\in\{C^0,C^k,C^\infty\}$, let $\mathrm{Sec}_{\mathcal C(X)}$: given a solvable system, output a solution. By the argument of Theorem 3.2(b) (names of continuous functions with moduli, checked on a computable dense set), $\mathrm{Sec}_{\mathcal C(X)}\le_W\mathrm C_{\mathbb N^{\mathbb N}}$ restricted to computable inputs. Under the semialgebraic section principle SSP$_k$ ($k<\infty$) it is computable: enumerate semialgebraic candidates and check each by Tarski's procedure. For $C^\infty$ the principle fails, and we know no lower bound above computable for $\mathrm{Sec}_{C^\infty(X)}$. Open.

## 7. What collapses, what is open

* The target "$\mathrm{Dec}_{\mathbb Z}\equiv_W\mathrm{LPO}$, its parallelisation $\equiv_W\lim$" is false as stated for one discrete system (Theorem 2.1(b)); it holds for the natural list version.
* For the two-variable ring, choice on Baire space is exactly the search problem (with one entire parameter), and decision is exactly $\chi_{\Pi^1_1}$; neither reduces to the other.
* Open: the proof-theoretic strength of "for every tree $T$, $T$ has a path iff $\Phi_T$ has a solution" over RCA$_0$ (we expect ACA$_0$ suffices; not checked). Whether the parameter in Theorem 3.2(a), (b) can be removed by allowing a list of systems (we believe not: finitely many coefficients cannot carry an oracle tree, and countable disjunctions of finite-information instances only define open conditions on the input).
* Open: Weihrauch lower bounds for $\mathrm{Sec}_{C^0(X)}$ and $\mathrm{Sec}_{C^\infty(X)}$.

## References

* V. Brattka, G. Gherardi, A. Pauly, Weihrauch complexity in computable analysis, in: Handbook of Computability and Complexity in Analysis, Springer 2021 (cited for LPO, lim, LPO$'$, parallelisation; read second-hand).
* T. Kihara, A. Marcone, A. Pauly, Searching for an analogue of ATR$_0$ in the Weihrauch lattice, J. Symbolic Logic 85 (2020) (background on $\mathrm C_{\mathbb N^{\mathbb N}}$ and $\chi_{\Pi^1_1}$; not used in proofs).
* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955).
* G. E. Sacks, Higher Recursion Theory, Springer 1990.
* S. G. Simpson, Subsystems of Second Order Arithmetic, 2nd ed., Cambridge 2009 (β-models, Ch. VII; HYP and $\Sigma^1_1$-AC$_0$, Ch. VIII).
