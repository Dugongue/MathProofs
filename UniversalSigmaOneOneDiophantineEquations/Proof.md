# Universal $\Sigma^1_1$ Diophantine equations over Witt vectors and over entire functions in two variables

Status: informal, not independently audited.

## 0. Conventions

* $\pi(u,v)=\tfrac12(u+v)(u+v+1)+v$ is Cantor's pairing $\mathbb N^2\to\mathbb N$, and $\pi_3(a,x,y)=\pi(a,\pi(x,y))$. As a polynomial, $\pi_3$ has degree $4$ in $(x,y)$ and $8\pi_3\in\mathbb Z[a,x,y]$.
* $\langle\cdot\rangle: \mathbb N^{<\mathbb N}\to\mathbb N$ is a computable bijection with $\langle\emptyset\rangle=0$.
* $W_0,W_1,\dots$ is a standard enumeration of the c.e. subsets of $\mathbb N$.
* A **universal Diophantine polynomial** is $U\in\mathbb Z[z,v,w_1,\dots,w_\nu]$ such that for every c.e. $W\subseteq\mathbb N$ there is $v_0\in\mathbb N$ with
$$W=\{z\in\mathbb N: \ \exists w\in\mathbb N^\nu\ U(z,v_0,w)=0\}.$$
We write $\nu_U=\nu$ and $\delta_U=\deg U$ (total degree). Such $U$ exist: apply the Davis–Putnam–Robinson–Matiyasevich theorem (DPRM) to the c.e. set $\{\pi(z,v):z\in W_v\}$ and substitute $\pi(z,v)$. All sizes below are stated as functions of $(\nu_U,\delta_U)$. For a numerical instance we use the pair $(\nu_U,\delta_U)=(58,4)$ reported for J. P. Jones, *Universal Diophantine equation*, J. Symbolic Logic 47 (1982); we did not re-open that paper, so every number derived from $(58,4)$ is labelled "modulo Jones 1982". The theorems themselves do not depend on it.
* For a relation $R\subseteq\mathbb Z^2$, an **$R$-chain** is a sequence $(d_t)_{t\ge t_0}$ of integers with $R(d_t,d_{t+1})$ for every $t$. The starting index is irrelevant.

## 1. Chain normal form

For $k,a\in\mathbb N$ let
$$R_{k,a}=\{(x,y)\in\mathbb N^2:\ \pi_3(a,x,y)\in W_k\}.$$

**Theorem 1.1 (chain normal form).**
1. The set $\mathrm{Ch}=\{(k,a):R_{k,a}\text{ has a chain}\}$ is $\Sigma^1_1$.
2. For every $\Sigma^1_1$ set $S\subseteq\mathbb N$ there is $k$ with $S=\{a:(k,a)\in\mathrm{Ch}\}$.
3. Consequently there is $k_0$ such that $\{a:(k_0,a)\in\mathrm{Ch}\}$ is $\Sigma^1_1$-complete under many-one reductions.

*Proof.* (1) "$\exists d\in\mathbb N^{\mathbb N}\ \forall t\ \pi_3(a,d_t,d_{t+1})\in W_k$" is an existential function quantifier in front of a $\Pi^0_2$ matrix, hence $\Sigma^1_1$.

(2) By Kleene's normal form there is a computable relation $Q$ with $a\in S\iff\exists f\in\mathbb N^{\mathbb N}\ \forall n\ Q(a,f\restriction n)$. Put
$$T_a=\{\sigma\in\mathbb N^{<\mathbb N}:\ \forall\rho\sqsubseteq\sigma\ Q(a,\rho)\}.$$
$T_a$ is a tree (closed under initial segments), decidable uniformly in $a$, and its infinite paths are exactly the $f$ with $\forall n\,Q(a,f\restriction n)$. Let
$$\mathrm{Succ}(a;x,y)\iff\exists\sigma,j\ \big(x=\langle\sigma\rangle,\ y=\langle\sigma^\frown j\rangle,\ \sigma^\frown j\in T_a\big).$$
This is decidable, so $\{\pi_3(a,x,y):\mathrm{Succ}(a;x,y)\}$ is c.e., equal to some $W_k$. Then $R_{k,a}=\mathrm{Succ}(a;\cdot,\cdot)$.

If $f$ is a path of $T_a$, then $d_t=\langle f\restriction t\rangle$ is an $R_{k,a}$-chain. Conversely let $(d_t)$ be a chain, $d_t=\langle\sigma_t\rangle$. Then $\sigma_{t+1}$ is a one-step extension of $\sigma_t$ and $\sigma_{t+1}\in T_a$. The union $f=\bigcup_t\sigma_t$ is an infinite sequence. Every initial segment of $f$ is an initial segment of some $\sigma_t\in T_a$, hence lies in $T_a$. So $f$ is a path. No root condition is needed.

(3) Take $S$ $\Sigma^1_1$-complete (Kleene: $\{e: \text{the $e$-th computable tree has a path}\}$) and $k_0$ as in (2). $\square$

**Remark 1.2.** In (2) the relation $R_{k,a}$ is even decidable. Allowing c.e. relations costs nothing, because DPRM represents c.e. relations, and it makes the universal relation a single fixed c.e. set: $(k,a,x,y)\mapsto[\pi_3(a,x,y)\in W_k]$.

## 2. The integer core

Fix a universal $U$. Define the **core system** $\mathcal P(k,a;x,y;\bar s,\bar t,\bar r)$ in integer unknowns $x,y,s_1..s_4,t_1..t_4$, $r_{j,i}$ ($1\le j\le\nu_U$, $1\le i\le4$), with integer parameters $k,a$:
$$\mathcal P_1=x-\textstyle\sum_{i\le4}s_i^2,\qquad \mathcal P_2=y-\sum_{i\le4}t_i^2,\qquad \mathcal P_3=8^{\delta_U}\,U\Big(\pi_3(a,x,y),\ k,\ \big(\textstyle\sum_{i\le4}r_{j,i}^2\big)_{j\le\nu_U}\Big).$$

**Lemma 2.1.** For $k,a\in\mathbb N$ and $x,y\in\mathbb Z$: $(x,y)\in R_{k,a}$ iff $\mathcal P_1=\mathcal P_2=\mathcal P_3=0$ has an integer solution in $(\bar s,\bar t,\bar r)$.

The core has $m=4\nu_U+8$ witness unknowns, $3$ equations, integer coefficients (polynomial in $k,a$), and degree at most $D=4\delta_U$ in the unknowns $(x,y,\bar s,\bar t,\bar r)$.

*Proof.* Lagrange: an integer is a sum of four squares iff it is $\ge0$. So $\mathcal P_1=\mathcal P_2=0$ say $x,y\in\mathbb N$, and the $r$-sums range over $\mathbb N^{\nu_U}$. Choose $v_0=k$ in the definition of $U$ applied to $W_k$: then $\mathcal P_3=0$ is solvable iff $\pi_3(a,x,y)\in W_k$. Degree: a monomial $z^iv^lw^J$ of $U$ with $i+l+|J|\le\delta_U$ becomes a polynomial of degree $\le4i+2|J|\le4\delta_U$ in $(x,y,\bar r)$. The factor $8^{\delta_U}$ clears the denominators of $\pi_3$. $\square$

## 3. The universal equation over big Witt vectors

We use the ghost picture of the companion package *DiophantineProblemsOverWittVectors* (written [W] below): $W(\mathbb Z)$ is identified with the subring of $\mathbb Z^{\mathbb N_{\ge1}}$ cut out by Dwork's congruences $a_n\equiv a_{n/\ell}\pmod{\ell^{v_\ell(n)}}$; ring operations are coordinatewise; $(F_2a)_n=a_{2n}$; $(V_2a)_n=2a_{n/2}$ for even $n$ and $0$ for odd $n$. Write $v=v_2$, $E=V_2(1)$, and for $Y\in W(\mathbb Z)$, $t\ge1$,
$$\delta_t(Y)=\frac{y_{2^t}-y_{2^{t-1}}}{2^t}\in\mathbb Z .$$

**Definition 3.1.** Unknowns $N,Y,X_1,\dots,X_m$ in $W(\mathbb Z)$, $m=4\nu_U+8$ (one $X$ for each witness unknown of the core). Put
$$\Delta_1=F_2Y-Y,\qquad\Delta_2=F_2^2Y-F_2Y,\qquad\Xi_j=F_2X_j-X_j,$$
and, with $D=4\delta_U$,
$$\mathcal Q_i=(2N)^D\,\mathcal P_i\Big(k,a;\ \frac{\Delta_1}{N},\ \frac{\Delta_2}{2N},\ \frac{\Xi_1}N,\dots,\frac{\Xi_m}N\Big)\qquad(i=1,2,3).$$
A monomial $x^\alpha y^\beta\bar w^\gamma$ of degree $s\le D$ becomes $2^{D-\beta}N^{D-s}\Delta_1^\alpha\Delta_2^\beta\bar\Xi^\gamma$, so $\mathcal Q_i$ is a polynomial with integer coefficients, homogeneous of degree $D$ in $(N,\Delta_1,\Delta_2,\bar\Xi)$. The **universal Witt equation** is
$$\mathfrak U_{k,a}:\qquad (F_2N-2N)^2+\big((E-2)(N-2)\big)^2+\mathcal Q_1^2+\mathcal Q_2^2+\mathcal Q_3^2=0 .$$

**Theorem 3.2.** For all $k,a\in\mathbb N$: $\mathfrak U_{k,a}$ has a solution in $W(\mathbb Z)$ iff $(k,a)\in\mathrm{Ch}$. Hence:
1. for every $\Sigma^1_1$ set $S\subseteq\mathbb N$ there is $k$ with $S=\{a: \ \mathfrak U_{k,a}\text{ is solvable in }W(\mathbb Z)\}$;
2. $a\mapsto\mathfrak U_{k_0,a}$ is a fixed one-parameter equation whose solvable set is $\Sigma^1_1$-complete; writing the parameter as an unknown $A$ with the extra summand $(A-a)^2$, the parameter occurs in one place only;
3. size: $m+2=4\nu_U+10$ unknowns, one equation, degree $\le2D=8\delta_U$ in the unknowns. Modulo Jones 1982: $242$ unknowns, degree $\le32$.

*Proof.* **One equation suffices.** The ghost map is an injective ring homomorphism into $\mathbb Z^{\mathbb N}$, and in $\mathbb Z$ a sum of squares vanishes iff every summand does. So $\mathfrak U_{k,a}$ is equivalent to the system $F_2N=2N$, $(E-2)(N-2)=0$, $\mathcal Q_1=\mathcal Q_2=\mathcal Q_3=0$.

**The scaling element** ([W], Thm 2, Step 2). $F_2N=2N$ and $(E-2)(N-2)=0$ have the unique solution $N_n=2^{v(n)+1}$: at odd $n$, $(E-2)_n=-2$ forces $N_n=2$, and $N_{2n}=2N_n$.

**Evaluation** ([W], Thm 2, Step 3). At the index $n=2^{t-1}$ we have $N_n=2^t$, $(\Delta_1)_n=N_n\,\delta_t(Y)$, $(\Delta_2)_n=2N_n\,\delta_{t+1}(Y)$, $(\Xi_j)_n=N_n\,\delta_t(X_j)$. Hence
$$(\mathcal Q_i)_n=(2N_n)^D\ \mathcal P_i\big(k,a;\ \delta_t(Y),\ \delta_{t+1}(Y),\ \delta_t(\bar X)\big).$$

*Soundness.* Given a solution, $N_n\ne0$, so for every $t\ge1$ the core holds at $(\delta_t(Y),\delta_{t+1}(Y))$ with integer witnesses $\delta_t(\bar X)$. By Lemma 2.1, $(\delta_t(Y),\delta_{t+1}(Y))\in R_{k,a}$ for all $t\ge1$: a chain.

*Completeness.* Let $(d_t)_{t\ge1}$ be a chain and choose integer witnesses $c(t)\in\mathbb Z^m$ for the core at $(d_t,d_{t+1})$. Put $f(0)=0$, $f(t)=f(t-1)+2^td_t$, $g_j(0)=0$, $g_j(t)=g_j(t-1)+2^tc_j(t)$, and let $Y,X_j$ have ghost coordinates $y_n=f(v(n))$, $(x_j)_n=g_j(v(n))$. Dwork's congruences hold: for odd $\ell\mid n$ the two coordinates coincide, and for $\ell=2$ their difference is $2^{v(n)}d_{v(n)}$ resp. $2^{v(n)}c_j(v(n))$. At an arbitrary index $n$ with $v=v(n)$: $N_n=2^{v+1}$, $(\Delta_1)_n=2^{v+1}d_{v+1}$, $(\Delta_2)_n=2^{v+2}d_{v+2}$, $(\Xi_j)_n=2^{v+1}c_j(v+1)$, so $(\mathcal Q_i)_n=(2^{v+2})^D\mathcal P_i(k,a;d_{v+1},d_{v+2},c(v+1))=0$.

(1)–(2) follow from Theorem 1.1. (3): each $\mathcal Q_i$ has degree $D$ in linear forms of the unknowns; squaring doubles it; the other two summands have degree $2$. $\square$

**Corollary 3.3 (other Witt languages).**
1. *Verschiebung alone.* Since $Y=F_2X\iff V_2(Y)=V_2(1)\,X$ ([W], Step 1), replace $F_2N=2N$ by $2V_2(N)=EN$ and introduce $Y',Y'',X'_j$ with $V_2(Y')=EY$, $V_2(Y'')=EY'$, $V_2(X'_j)=EX_j$. The equation stays single (sum of squares); unknowns $2m+4=8\nu_U+20$, degree $\le8\delta_U$.
2. *$p$-typical vectors.* Over $W_{p^\infty}(\mathbb Z)$ with $F,V$, replace $2$ by $p$ throughout ([W], Thm 3): same size.
3. *Frobenius alone.* $\mathrm{H10}(W(\mathbb Z);+,\cdot,F_p)$ is $\Sigma^1_1$-complete by the companion package *FrobeniusAloneOverWittVectors*, so a universal equation exists there too. Its construction (ratio transfer plus an Archimedean countdown) has a larger but still linear size in $(\nu_U,\delta_U)$; we do not optimise it.

## 4. The universal system over $\mathcal O(\mathbb C^2)$

Language $\{z_1,z_2,q_1,q_2\}$ with $q_j=e^{2\pi iz_j}$; put $s_j=q_j-1$. We use the structure results (R1)–(R3) and the linewise transfer lemma of the companion package *AnalyticCompletenessOfDiophantineProblemsInTwoVariables* (written [A]).

**One-variable integrality.** In $\mathcal O(\mathbb C)$ with $z,q=e^{2\pi iz}$, let $\zeta(c)$ be the system in unknowns $u,v,Q$:
$$\zeta_1:\ c(c-1)(cu-1)=0,\qquad\zeta_2:\ c(c-1)\big((c-1)v-1\big)=0,\qquad\zeta_3:\ (z-c)Q-(q-1)=0 .$$
*Claim.* $\zeta(c)$ is solvable iff $c$ is an integer constant. In the domain $\mathcal O(\mathbb C)$, $\zeta_1\wedge\zeta_2$ says $c\in\{0,1\}$ or ($c$ and $c-1$ are units). In the second case $c$ omits $0$ and $1$, so it is constant by Picard's little theorem. A constant $c$ with $(z-c)\mid e^{2\pi iz}-1$ satisfies $e^{2\pi ic}=1$, so $c\in\mathbb Z$. Conversely, for $c\in\mathbb Z$ take $u=1/c$, $v=1/(c-1)$ (or anything if $c\in\{0,1\}$) and $Q=(q-1)/(z-c)$.

**Lifts.** $\zeta^h(X)$: unknowns $U,V,Q,C_1,C_2,C_3$ and the three equations $\zeta_\ell(X)$ with $z\mapsto z_1$, $q\mapsto q_1$, each written as "$=s_2C_\ell$". $\zeta^v(X)$: the same with the roles of the indices exchanged ($z_2,q_2$, right side $s_1C_\ell$). By [A, Lemma 3.1], $\zeta^h(X)$ is solvable iff every restriction $X(\cdot,n)$, $n\in\mathbb Z$, is an integer constant, and symmetrically for $\zeta^v$.

**Definition 4.1.** Unknowns $F,G,W_1,\dots,W_m,T_1,\dots,T_4$, the witnesses of the lifts, and $A_0,B_0,A_1,B_1,A_2,B_2,A_3,B_3$. The system $\Phi_{k,a}$:

* (a) $\zeta^h(F)$, $\zeta^h(W_j)$ $(j\le m)$, $\zeta^h(T_i)$ $(i\le4)$;
* (b) $\zeta^v(G)$;
* (c) $F-G=s_2A_0+(z_1-z_2)B_0$;
* (d) $\big(z_2+1+T_1^2+\dots+T_4^2\big)\,\mathcal P_i(k,a;F,G,\bar W)=s_2A_i+(z_1-z_2-1)B_i$ for $i=1,2,3$.

**Theorem 4.2.** $\Phi_{k,a}$ is solvable in $\mathcal O(\mathbb C^2)$ iff $(k,a)\in\mathrm{Ch}$. Size: $7m+50=28\nu_U+106$ unknowns, $3m+22=12\nu_U+46$ equations, degree $\max(4,D+2)=4\delta_U+2$. Modulo Jones 1982: $1730$ unknowns, $742$ equations, degree $18$.

*Proof.* By [A, (R3)], membership in $(s_2,z_1-\lambda(z_2))$ is equivalent to vanishing at the points $(\lambda(n),n)$, $n\in\mathbb Z$.

*Soundness.* By (a), (b) and the lifts, on the horizontal line $z_2=n$ the functions $F,\bar W,\bar T$ are integer constants $c_n,\bar w_n,\bar t_n$, and on the vertical line $z_1=n$, $G$ is an integer constant $g_n$. (c) at $(n,n)$ gives $c_n=g_n$. (d) at $(n+1,n)$, which lies on the horizontal line $n$ and the vertical line $n+1$, gives $(n+1+\sum_it_{i,n}^2)\,\mathcal P_i(k,a;c_n,c_{n+1},\bar w_n)=0$. For $n\ge0$ the first factor is $\ge1$, so the core holds and $(c_n,c_{n+1})\in R_{k,a}$ by Lemma 2.1. So $(c_n)_{n\ge0}$ is a chain.

*Completeness.* Given a chain $(d_n)_{n\ge0}$ with core witnesses $\bar w_n$, put $c_n=g_n=d_n$, $\bar t_n=0$ for $n\ge0$. For $n<0$ put $c_n=g_n=0$, $\bar w_n=0$ and choose $\bar t_n\in\mathbb Z^4$ with $\sum_it_{i,n}^2=-n-1$ (Lagrange). Glue line data with [A, (R2)]. The lifts hold because every line value is an integer constant. (c) and (d) hold at every relevant point (for $n<0$ the padding factor vanishes), hence by (R3).

*Count.* $F,G,\bar W,\bar T$: $m+6$ unknowns; lift witnesses $6(m+6)$; ideal witnesses $8$. Equations: $3(m+6)$ from (a),(b), one from (c), three from (d). Degrees: $\zeta_1,\zeta_2$ have degree $4$; (d) has degree $2+D$. $\square$

**Lemma 4.3 (conjunctions in $\mathcal O(\mathbb C^2)$).** For $a,b\in\mathcal O(\mathbb C^2)$: $a=b=0$ iff $a^2+z_1b^2=0$.

*Proof.* Suppose $a^2=-z_1b^2$ with $b\ne0$. Since $\mathbb C^2$ is connected, the germ of $b$ at the origin is nonzero. The local ring $\mathcal O_{\mathbb C^2,0}$ is a unique factorisation domain and $z_1$ is a prime element of it ($\mathcal O_{\mathbb C^2,0}/(z_1)\cong\mathcal O_{\mathbb C,0}$ is a domain). Comparing the exponents of $z_1$ on both sides gives $2\alpha=1+2\beta$, impossible. So $b=0$ and then $a=0$. $\square$

**Corollary 4.4 (one equation).** Combining the $r=3m+22$ equations of $\Phi_{k,a}$ in a balanced binary tree with Lemma 4.3 gives a single equation $\Phi^{(1)}_{k,a}$ over $\mathbb Z[z_1,z_2,q_1,q_2]$, equisolvable with $\Phi_{k,a}$, of degree $\le2^{\lceil\log_2r\rceil}(4\delta_U+2)$ in the unknowns, with the same unknowns. Modulo Jones 1982: degree $\le1024\cdot18=18432$.

Over $W(\mathbb Z)$ conjunction costs a factor $2$ in degree (sum of squares). Over $\mathcal O(\mathbb C^2)$, which is a domain over an algebraically closed field, sums of squares do not work and the factor is $2^{\lceil\log_2 r\rceil}$.

## 5. Solution spaces are chain spaces

Code elements of $W(\mathbb Z)$ by their ghost (equivalently Witt) coordinates, and entire functions by Cauchy names of their Taylor coefficients (the coding of [A, Prop. 2.1]).

**Theorem 5.1 (Medvedev equivalence).** Uniformly in $(k,a)$ there are computable maps
$$\mathrm{Sol}(\mathfrak U_{k,a})\ \rightleftarrows\ \mathrm{Ch}(R_{k,a})\ \rightleftarrows\ \mathrm{Sol}(\Phi_{k,a}),$$
where $\mathrm{Ch}(R)$ is the set of $R$-chains. The maps from solutions to chains are $(N,Y,\bar X)\mapsto(\delta_t(Y))_{t\ge1}$ and $(F,\dots)\mapsto(F(0,n))_{n\ge0}$; composing a chain map with a solution map in the other direction gives the identity on chains.

*Proof.* Solutions to chains: ghost coordinates are computable from the code, and $F(0,n)$ is a computable real known to be an integer, hence computable exactly. Chains to solutions: given a chain, the core witnesses at each step are found by unbounded search, which terminates because $R_{k,a}(d_t,d_{t+1})$ holds. The Witt solution of Theorem 3.2 is then given by explicit formulas. For $\mathcal O(\mathbb C^2)$, the gluing of [A, (R2)] is computable: the exponents $k_n$ are chosen from computable upper bounds of $|L_n|$ and of the line data, and the witnesses $Q=(q_1-1)/(z_1-c)$, the quotients by $s_2$ and the difference-quotient integrals of (R3) are computable operators on names. This is the computability bookkeeping already carried out in the companion package *WitnessEffectivityLadderForAnalyticHilbertTenth* (transfer theorem). $\square$

**Corollary 5.2.**
1. (Kleene) There are $(k,a)$ such that $\mathfrak U_{k,a}$ and $\Phi_{k,a}$ are solvable but have no hyperarithmetical solution (take $T_a$ a computable tree with paths but no hyperarithmetical path).
2. (Gandy basis theorem) Every solvable $\mathfrak U_{k,a}$ or $\Phi_{k,a}$ has a solution $X$ with $\omega_1^X=\omega_1^{\mathrm{CK}}$, and one computable from Kleene's $\mathcal O$ (Kleene basis theorem).
3. Every degree-theoretic statement about the classes $\mathrm{Ch}(R_{k,a})$, i.e. about nonempty $\Sigma^1_1$ classes, holds verbatim for solution sets of the universal equations, and conversely.

For $\mathcal O(\mathbb C^2)$, item 1 is contained in the witness ladder package (hyperarithmetical witnesses give a $\Pi^1_1$-complete problem). For $W(\mathbb Z)$ it is new as far as we found, and immediate from Theorem 5.1.

**Remark 5.3 (what the universal equation is, and is not).** The universal equation does for $\Sigma^1_1$ what Matiyasevich's universal equation does for $\Sigma^0_1$: every $\Sigma^1_1$ set is a section $\{a: \mathfrak U_{k,a}\text{ solvable}\}$. Theorem 5.1 says more: the compilation preserves the whole space of witnesses up to computable translation. In particular it adds no information. Everything a solution knows is a chain, and everything a chain knows is a solution.

## References

* S. C. Kleene, *Hierarchies of number-theoretic predicates*, Bull. AMS 61 (1955); *Arithmetical predicates and function quantifiers*, Trans. AMS 79 (1955) (normal form, $\Sigma^1_1$-completeness, basis theorem).
* R. O. Gandy, *Proof of Mostowski's conjecture*, Bull. Acad. Polon. Sci. 8 (1960) (Gandy basis theorem).
* M. Davis, H. Putnam, J. Robinson (1961); Y. Matiyasevich (1970) (DPRM).
* J. P. Jones, *Universal Diophantine equation*, J. Symbolic Logic 47 (1982) (sizes of universal equations; numbers used as reported).
* Z.-W. Sun, *Further results on Hilbert's tenth problem*, Sci. China Math. 64 (2021) (universal equations in few integer unknowns).
* B. Dwork (congruences); M. Hazewinkel, L. Hesselholt (Witt vectors).
* Companion packages: DiophantineProblemsOverWittVectors, FrobeniusAloneOverWittVectors, AnalyticCompletenessOfDiophantineProblemsInTwoVariables, WitnessEffectivityLadderForAnalyticHilbertTenth.
