# Growth bounds cut Hilbert's tenth problem over entire functions from $\Sigma^1_1$ to $\Sigma^0_2$

Status: written proof, not independently audited.

## 0. Statement

For $\rho,\sigma,C>0$ let $K_{\rho,\sigma,C}=\{F\in\mathcal O(\mathbb C^m):|F(z)|\le C\exp(\sigma\|z\|^\rho)\ \forall z\}$. A *growth ring* is a subring $G\subseteq\mathcal O(\mathbb C^m)$ that is a countable union of sets $K_{\rho_i,\sigma_i,C_i}$ with computable sequences of rational parameters. Examples (all are rings, and all contain $z_j$, $e^{2\pi iz_j}$ when $\rho\ge1$):
* $\mathcal E(\mathbb C^m)$, functions of exponential type: $\bigcup_{\sigma,C}K_{1,\sigma,C}$;
* $\mathcal E_\rho$, order $\le\rho$ and finite type: $\bigcup_{\sigma,C}K_{\rho,\sigma,C}$;
* $\mathcal H^{<\rho}$, order $<\rho$ ($\rho\in(1,\infty]$): $\bigcup_{\rho'<\rho,\ C}K_{\rho',1,C}$ (a function of order $<\rho'$ satisfies $|F|\le\exp(\|z\|^{\rho'})$ outside a ball, so $|F|\le C\exp(\|z\|^{\rho'})$ everywhere for some $C$);
* $\mathcal O_{\mathrm{fin}}=\mathcal H^{<\infty}$, all functions of finite order.

**Theorem 1 (ceiling).** If $G\subseteq\mathcal O(\mathbb C^m)$ is a growth ring and the named constants are computable points of $G$, then $\mathrm{H10}(G,L)\in\Sigma^0_2$. More generally, if the domain of a ring with computable operations is an effectively $\sigma$-compact subset of a computable Polish space, its H10 is $\Sigma^0_2$; if effectively compact, $\Pi^0_1$.

**Theorem 2 (sharpness).** For $L=\{z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}\}$ and every growth ring $G$ with $\mathcal E(\mathbb C^2)\subseteq G\subseteq\mathcal O(\mathbb C^2)$, $\mathrm{H10}(G,L)$ is $\Sigma^0_2$-hard. Hence $\mathrm{H10}(G,L)$ is $\Sigma^0_2$-complete for $G=\mathcal E,\ \mathcal E_\rho\ (\rho\ge1),\ \mathcal H^{<\rho}\ (\rho>1),\ \mathcal O_{\mathrm{fin}}$.

Compare: without growth restriction the same language gives a $\Sigma^1_1$-complete problem (companion package *HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete*, cited as [A]). So any growth bound of finite order, however weak, drops the problem from $\Sigma^1_1$ to $\Sigma^0_2$, and the level does not depend on the order.

## 1. Proof of Theorem 1

Fix $(\rho,\sigma,C)$. By Cauchy's estimates on the torus of polyradius $(r,\dots,r)$, every $F=\sum a_\alpha z^\alpha\in K=K_{\rho,\sigma,C}$ has $|a_\alpha|\le b_\alpha:=C\inf_{r>0}\exp(\sigma(\sqrt m\,r)^\rho)r^{-|\alpha|}$, a computable real (the infimum is attained at an explicit $r$) with $b_\alpha\to0$ faster than any geometric sequence: $b_\alpha\le C(e\sigma\rho m^{\rho/2}/|\alpha|)^{|\alpha|/\rho}$. Let $Q=\prod_\alpha\overline D(0,b_\alpha)$, an effectively compact space (product of uniformly computable closed discs whose radii tend to $0$ computably). For $a\in Q$ the series $F_a(z)=\sum a_\alpha z^\alpha$ converges with a tail bound $\sum_{|\alpha|>N}b_\alpha\|z\|_\infty^{|\alpha|}$ computable from $N$ and $z$ alone, so $F_a(z)$ is computable from $(a,z)$, uniformly. Then:
* $K$ corresponds to $\{a\in Q:\forall z\in\mathbb Q(i)^m\ |F_a(z)|\le C\exp(\sigma\|z\|^\rho)\}$, a $\Pi^0_1$ subclass of $Q$ (continuity handles irrational $z$);
* for a system $P_1,\dots,P_r$ in $k$ unknowns, $\{(a^1..a^k)\in Q^k:\text{each }F_{a^i}\in K,\ P_j(z,F_{a^1},..,F_{a^k})(z)=0\ \forall z\in\mathbb Q(i)^m\}$ is a $\Pi^0_1$ subclass of $Q^k$ (the constants of $L$ are computable functions, so $P_j(\dots)(z)$ is computable from the data).

Nonemptiness of a $\Pi^0_1$ subclass of an effectively compact space is $\Pi^0_1$ (its emptiness is witnessed by a finite open cover found by search). A solution in $G$ lies in some $K_i^k$ (take the maximum parameters among finitely many unknowns; growth rings are closed under this because each $K_{\rho,\sigma,C}\subseteq K_{\rho,\sigma',C'}$ for larger parameters and the union is over a computable list that we may close under coordinatewise maxima). So $\Phi\in\mathrm{H10}(G,L)\iff\exists i\,[\Pi^0_1]$, which is $\Sigma^0_2$. The general statement has the same proof. $\square$

## 2. Proof of Theorem 2

**The $\Sigma^0_2$-complete source.** Fix a deterministic counter machine $M$ with registers $r_1..r_\ell$ and states $1..s$ such that $A=\{e:\exists k\ M(e,k)\text{ never halts}\}$ is $\Sigma^0_2$-complete, where $M(e,k)$ starts in state $1$ with $r_1=e$, $r_2=k$, other registers $0$. (Every $\Pi^0_1$ predicate $Q(e,k)$ is "some machine on input $(e,k)$ does not halt", and multi-counter machines with inputs placed directly in registers compute all partial computable functions.) After $n$ steps every register is $\le e+k+n$.

**One step as a system with small witnesses.** For each instruction $\iota$ with state $a$: "INC $r_i$, goto $b$" gives the conjunction $q=a$, $q'=b$, $r'_i=r_i+1$, $r'_j=r_j$ ($j\ne i$); "if $r_i=0$ goto $b$ else DEC $r_i$, goto $c$" gives two disjuncts: ($q=a$, $r_i=0$, $q'=b$, $r'=r$) and ($q=a$, $r_i-1=u_1^2+u_2^2+u_3^2+u_4^2$, $q'=c$, $r'_i=r_i-1$, $r'_j=r_j$). The halting state has no instruction. $\mathrm{Step}(q,r,q',r',u)$ is the disjunction over all instructions, turned into a system by multiplying equations (valid in any domain, and the values are integers). If $(q,r)$ is a non-halting configuration with $r\in\mathbb N^\ell$, then $\mathrm{Step}$ holds exactly for its successor, with $|u|\le\sqrt{r_i}$; if $q$ is the halting state, $\mathrm{Step}$ fails.

**The system $\Psi_e$.** Notation of [A]: $s_j=q_j-1$, $\zeta^h,\zeta^v$ (integers as constants on horizontal / vertical lines), ideals $(s_2,z_1-z_2)$ (points $(n,n)$) and $(s_2,z_1-z_2-1)$ (points $(n+1,n)$). Unknowns: horizontal $X=(Q,R_1..R_\ell)$, $U_1..U_4$, $T_1..T_4$, $V_1..V_4$; vertical $Y=(Q^v,R^v_1..R^v_\ell)$; and the witnesses of the formulas.
1. $\zeta^h$ for every horizontal unknown; $\zeta^v$ for every vertical one.
2. $X-Y\in(s_2,z_1-z_2)$ componentwise.
3. $(z_2+1+\sum T_i^2)\cdot E\in(s_2,z_1-z_2-1)$ for every equation $E(X,Y,U)$ of $\mathrm{Step}(X,Y,U)$.
4. Start at $(0,0)$: $Q-1$, $R_1-e$, $R_2-\sum V_i^2$, $R_j$ ($j\ge3$) all in $(z_1,z_2)$.

*Soundness (in $\mathcal O(\mathbb C^2)$, hence in every subring).* As in [A, §6]: on line $n$ the horizontal unknowns are integer constants $x_n,u_n,t_n,v_n$, the vertical ones are integers $y_m$ on vertical lines $m$, (2) gives $x_n=y_n$, (3) at $(n+1,n)$ gives $(n+1+\sum t_{i,n}^2)\mathrm{Step}(x_n,x_{n+1},u_n)=0$, so for $n\ge0$ the configuration $x_{n+1}$ is the successor of $x_n$; (4) makes $x_0$ the initial configuration on input $(e,k)$ with $k=\sum v_{i,0}^2\in\mathbb N$. By induction the registers stay in $\mathbb N$ and the run never halts. So $e\in A$.

*Completeness in $\mathcal E(\mathbb C^2)$.* Let $M(e,k)$ never halt. For $n\ge0$ let $x_n$ be the configuration at time $n$ and $u_n$ the four-squares witnesses, $t_n=0$; for $n<0$ let $x_n=0$, $u_n=0$, $t_n$ with $\sum t_{i,n}^2=-n-1$; $v_0$ with $\sum v_{i,0}^2=k$. All these integers are $O(1+|n|)$. Put $L_n(w)=(e^{2\pi iw}-1)/(2\pi i(w-n))$. Then $|L_n(w)|\le c\,e^{2\pi|w|}$ uniformly in $n$ (for $|w-n|\ge1$ directly; for $|w-n|<1$ by the maximum principle on $|w-n|=1$). Define each horizontal unknown with line values $(c_n)$ as
$$F=c_0L_0(z_2)+\sum_{n\ne0}c_nL_n(z_2)(z_2/n)^3,$$
which converges with $|F(z)|\le c'(1+\|z\|)^4e^{2\pi\|z\|}$: so $F\in\mathcal E$. Vertical unknowns likewise in $z_1$. The witnesses:
* $\kappa$: inverse constants $1/c$, $1/(c-1)$ (or $0$), bounded, glued the same way.
* $\zeta$: on line $n$, $Q_{c}(z_1)=(e^{2\pi iz_1}-1)/(z_1-c)$ with $c=c_n\in\mathbb Z$; $|Q_c(z)|\le e^{2\pi(|z|+1)}+1$ uniformly in $c$ (directly if $|z-c|\ge1$, else by the maximum principle on $|z-c|=1$). The glued $\sum_nQ_{c_n}(z_1)L_n(z_2)(z_2/n)^3$ is in $\mathcal E$.
* Divisions by $s_2$ (Lemma 4.1 of [A]): if $P\in\mathcal E(\mathbb C^2)$ vanishes on all lines $z_2\in\mathbb Z$, then $P/s_2\in\mathcal E$: $|s_2(w)|\ge\delta>0$ when $\mathrm{dist}(w,\mathbb Z)\ge1/4$, and near an integer apply the maximum principle in $z_2$ on the circle of radius $1/4$; so $|P/s_2|(z)\le\delta^{-1}\max_{\|\zeta-z\|\le1/4}|P(\zeta)|$.
* Point ideals ((R3) of [A]): $Q=(z_1-\lambda(z_2))B+s_2C$ with $B=\int_0^1\partial_1Q(\lambda+t(z_1-\lambda),z_2)\,dt$ (exponential type by Cauchy's estimate for $\partial_1Q$) and $C=Q(\lambda(z_2),z_2)/s_2$ (one-variable division, same estimate). The point ideals $(z_1,z_2)$ in (4) are handled by $Q=z_1B_1+z_2B_2$ with integral formulas.

Every unknown and witness is in $\mathcal E(\mathbb C^2)\subseteq G$, so $\Psi_e\in\mathrm{H10}(G,L)$. Thus $e\in A\iff\Psi_e\in\mathrm{H10}(G,L)$, $e\mapsto\Psi_e$ computable. With Theorem 1, $\Sigma^0_2$-complete for the growth rings listed. $\square$

## 3. Why the $\Sigma^1_1$ mechanism dies, and what survives

The mechanism of [A] codes a path $\alpha$ through an infinitely branching tree by integers on lines; a solution of growth $K_{\rho,\sigma,C}$ bounds the integer on line $n$ by $C\exp(\sigma(\sqrt2|n|)^\rho)$, so for fixed parameters the data range over a finitely branching tree and König's lemma applies. Theorem 1 is the global form of this: compactness of the growth classes (Montel) replaces the Baire-space quantifier by a number quantifier over the class index and a $\Pi^0_1$ condition. What survives is exactly $\Sigma^0_2$: a number quantifier ("which growth class", or "which input $k$") followed by a non-halting run coded with polynomially bounded data.

**One variable.** Theorem 1 also gives $\mathrm{H10}(\mathcal E(\mathbb C),\{z,e^{2\pi iz}\})\in\Sigma^0_2$ and $\mathrm{H10}(\mathcal O_{\mathrm{fin}}(\mathbb C),\{z\})\in\Sigma^0_2$. Pasten (arXiv 2406.12791) proved that $\mathbb Z$ is positive-existentially definable with the constant $z$ in $H^\rho=\{f:\text{order}\le\rho\}$ for every $\rho\ge0$, so H10 there is undecidable; $H^\rho$ (arbitrary type) is not of the form treated in Theorem 1, and its exact level is not determined here.

## 4. Open

1. $H^\rho$ (order $\le\rho$, any type), in one or two variables: arithmetical? (It is an intersection of the $\Sigma^0_2$ rings $\mathcal H^{<\rho+1/k}$; solvability there does not obviously reduce to them.)
2. Two variables, growth ring, plain language $\{z_1,z_2\}$: $\Sigma^0_2$-hard?
3. Is $\mathrm{H10}(\mathcal E(\mathbb C),\{z,e^{2\pi iz}\})$ $\Sigma^0_2$-complete, or lower?

## Weakest step

The effective compactness bookkeeping in Theorem 1 (the coefficient bounds $b_\alpha$ and the uniform tail bound); it is routine but was written out only once.

## References

* [A] HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete (companion package).
* H. Pasten, Hilbert's tenth problem for rings of holomorphic functions of bounded order, arXiv 2406.12791.
* N. Garcia-Fritz, H. Pasten, Hilbert's tenth problem for lacunary entire functions of finite order, arXiv 2308.05714.
* M. Minsky, Computation: Finite and Infinite Machines (1967), counter machines.
