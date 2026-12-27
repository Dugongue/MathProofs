# Coefficient witnesses, zero sets and real shapes for analytic Hilbert tenth problems

**Status: Informal, for review.**

This package crosses four earlier packages: the witness-effectivity ladder, the zero-set criterion, the Weihrauch classification and resource-bounded isomorphism. Each is applied to an open question left by another, and five questions are settled. (1) Hilbert's tenth problem over the entire functions on $\mathbb C^2$ whose Taylor coefficients form a computable sequence is $\Sigma^0_4$-complete. (2) No subring of $\mathcal O(\mathbb C^2)$ that contains the computable functions can bring the ladder family down to $\emptyset'$ or $\emptyset''$. (3) Given the Diophantine definition of $\mathbb Z$ in $\mathbb Q$ (Bhargava–Burungale), the problem is $\Sigma^1_1$-complete with the constants $z_1,z_2,e^{z_1},e^{z_2}$; no $\pi$ is needed. The same holds for $\sin z_j$, for $e^{\beta z_j}-a$, for zero sets at the primes, and, using Schanuel's conjecture, for zero sets at $\{\log n\}$. (4) With real coefficients, two integer unknowns and one real coefficient in a linear equation already reach $\mathrm{LPO}'$. One integer unknown never does, and the linear one-unknown shape lies strictly between $\mathrm{LPO}$ and $\mathrm{LPO}'$. (5) The analytic $\Sigma^1_1$-complete problems, and every rung of the ladder, are complete under Dlogtime-uniform projections. Assuming Agrawal's theorem, each is therefore first-order isomorphic to the canonical complete set of its class.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | $\mathrm{H10}(\mathcal R_{\mathrm{coef}},\{z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}\})$ is $\Sigma^0_4$-complete (and $\equiv_1\emptyset^{(4)}$), where $\mathcal R_{\mathrm{coef}}$ is the ring of entire functions on $\mathbb C^2$ whose Taylor coefficient sequence is computable | PROVED (uses Lemma 2.2 of the ladder package) |
| Prop 2 | For every ring $\mathcal R'$ with $\mathcal R_{\mathrm{REC}}\subseteq\mathcal R'\subseteq\mathcal O(\mathbb C^2)$, $\mathrm{H10}(\mathcal R')$ is $\Sigma^0_3$-hard; so the rungs $\emptyset'$, $\emptyset''$ cannot come from any witness restriction of this kind. The rungs $\emptyset^{(n)}$, $n\ge3$, and $\emptyset^{(\lambda+n)}$, $n\ne2$, are realized | PROVED |
| Thm 3 | If $s$ is computable entire with simple zeros $D$, and $\mathbb Q$ is Diophantine over $(\mathbb C;D)$, then H10 of $\mathcal O(\mathbb C^2)$ with $z_1,z_2,s(z_1),s(z_2)$ is $\Sigma^1_1$-complete | PROVED MODULO Bhargava–Burungale (arXiv 2611.16130) and the zero-set criterion |
| Cor 4 | $\Sigma^1_1$-complete for $s=e^z-1$ (no $\pi$), $e^{\beta z}-a$ ($\beta,a\ne0$ computable), $\sin z$, $\cos z$, for $s$ with zero set the primes, and for $s$ with zero set $\{n^{a/b}\}$ | PROVED MODULO Bhargava–Burungale (primes also use Helfgott) |
| Thm 5 | For $s$ with zero set $\{\log n:n\ge1\}$: $\mathbb Q_{\ge0}$ is Diophantine over $(\mathbb C;D)$, so the problem is $\Sigma^1_1$-complete | PROVED MODULO Schanuel's conjecture (proved, OpenAI math release 2026) and Bhargava–Burungale |
| Rem 6 | $\mathbb Z$ is Diophantine in one-variable $\mathcal O(\mathbb C)$ with the constants $z,e^z$, so that H10 is undecidable | PROVED MODULO Bhargava–Burungale |
| Thm 7 | Real-coefficient shapes over $\mathbb Z$: the shape $a\,u-2v-1=0$ (two integer unknowns, one real coefficient, degree one) is $\equiv_W\mathrm{LPO}'$; so the least number of integer unknowns reaching $\mathrm{LPO}'$ is $2$ (was: four suffice) | PROVED |
| Thm 8 | Every one-unknown shape (any degree, any number of equations and real coefficients) is solved by a machine making finitely many, boundedly many, sequential $\mathrm{LPO}$ queries, and hence is $\le_W$ a finite compositional power of $\mathrm{LPO}$. No such machine solves $\mathrm{LPO}'$. So every one-unknown shape is $<_W\mathrm{LPO}'$ | PROVED |
| Thm 9 | The shape $c_1y+c_0=0$ is strictly between $\mathrm{LPO}$ and $\mathrm{LPO}'$ | PROVED |
| Thm 10 | H10 over $\mathcal O(\mathbb C^2)$ with $z_j,e^{2\pi iz_j}$, and over every criterion ring of Thm 3, is $\Sigma^1_1$-complete under Dlogtime-uniform projections. Likewise each ladder ring is projection-complete for its class ($\Sigma^0_{n+3}$, $\Sigma^0_4$ for $\mathcal R_{\mathrm{coef}}$, $\Pi^1_1$ for HYP). Within each class all these sets are first-order (Dlogtime-uniform $\mathrm{AC}^0$) isomorphic. Each is isomorphic to its one-bit padding, but not by a length-determined bijection | PROVED (projection-completeness) / PROVED MODULO Agrawal's uniform $\mathrm{AC}^0$ isomorphism theorem (isomorphism) |

## Earlier open questions settled

* **WitnessEffectivityLadderForAnalyticHilbertTenth**, open question 1 (the exact level for coefficient-computable witnesses: between $\Sigma^0_3$-hard and $\Sigma^0_4$): **$\Sigma^0_4$-complete** (Thm 1). Open question 2 (the rungs $\emptyset^{(\alpha+1)},\emptyset^{(\alpha+2)}$): **impossible** for $\emptyset'$ and $\emptyset''$ (Prop 2). The only rungs still unrealized are $\emptyset^{(\lambda+2)}$ for limit $\lambda$.
* **ZeroSetCriterionForAnalyticCompleteness**, open question 2 / §3.2 ("$e^{z_j}$ without $\pi$; is $\mathbb Z$ Diophantine over $(\mathbb C;2\pi i\mathbb Z)$?"): **yes**, modulo Bhargava–Burungale (Cor 4). Open question 3 (zero sets such as $\{\log n\}$): **yes** for $\{\log n\}$, modulo Schanuel and Bhargava–Burungale (Thm 5), and also for the primes.
* **WeihrauchAndReverseMathematicsOfDiophantineProblems**, open question 2 ("the least number of integer unknowns reaching $\mathrm{LPO}'$; four suffice"): **two**, and this is optimal (Thms 7, 8). The companion question "which shapes lie strictly between $\mathrm{LPO}$ and $\mathrm{LPO}'$" is answered by an explicit shape, $c_1y+c_0=0$ (Thm 9), and every one-unknown shape lies below $\mathrm{LPO}'$.
* **ResourceBoundedIsomorphismOfDiophantineProblems**: its collapse theorem and its length-convention boundary extend from the c.e. sets to $\Sigma^1_1$, $\Pi^1_1$ and the arithmetical rungs of the ladder (Thm 10).
* **AnalyticCompletenessOfDiophantineProblemsInTwoVariables** and **HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete**: a second $\Sigma^1_1$-complete family with *homogeneous* coupling lines ($z_1=2z_2$ in place of $z_1=z_2+1$; §1.2). Its witnesses survive the restriction to computable coefficients.

## Proofs

Notation. $\mathcal R=\mathcal O(\mathbb C^2)$, $L=\{z_1,z_2,q_1,q_2\}$ with $q_j=e^{2\pi iz_j}$, $s_j=q_j-1$. The packages cited by name are [A] (HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete, with its lemmas (R1)–(R4) and Lemma 3.1, the linewise transfer), [Lad] (WitnessEffectivityLadderForAnalyticHilbertTenth), [ZS] (ZeroSetCriterionForAnalyticCompleteness), [W] (WeihrauchAndReverseMathematicsOfDiophantineProblems) and [RB] (ResourceBoundedIsomorphismOfDiophantineProblems).

### 1. Coefficient-computable witnesses (Thm 1, Prop 2)

$\mathcal R_{\mathrm{coef}}$ is the set of $F=\sum_\alpha a_\alpha z^\alpha\in\mathcal R$ with $(a_\alpha)_\alpha$ a computable sequence of complex numbers. It is a ring containing $L$: coefficients of sums and products are finite Cauchy sums. Note that $\mathcal R_{\mathrm{coef}}$ is not of the form $\mathcal R_{\mathcal C}$ for a Turing ideal, so the ladder transfer theorem does not apply to it directly.

**Lemma 1.1 (upper bound and inclusion).** (a) $\mathcal R_{\mathrm{REC}}\subseteq\mathcal R_{\mathrm{coef}}\subseteq\mathcal R_{\le0'}$. (b) $\mathrm{H10}(\mathcal R_{\mathrm{coef}})\in\Sigma^0_4$.

*Proof.* (a) First inclusion: Taylor coefficients are computable from a name by Cauchy's formula. Second inclusion: fix $k$. Since $F$ is entire, $|a_\alpha|(2k)^{|\alpha|}\to0$, so there is $N$ with $|a_\alpha|\le 2^{-k-4}(2k)^{-|\alpha|}$ for all $|\alpha|>N$. For a given $N$ this is a $\Pi^0_1$ statement ($\le$ between computable reals is co-c.e.), so $0'$ finds such an $N$. The tail on the polydisc $\|z\|_\infty\le k$ is then at most $2^{-k-4}\sum_{j>N}(j+1)2^{-j}\le2^{-k-1}$, and a truncation with approximated coefficients is a name at precision $2^{-k}$. (b) "There are indices of total computable coefficient sequences [$\Sigma_1$ over $\Pi_2$] that are entire [$\forall k\,\exists C\,\forall\alpha\ |a_\alpha|\le C2^{-k|\alpha|}$, which is $\Pi_3$] such that every coefficient of every $P_j(z,X)$ vanishes [$\Pi_1$]." $\square$

**Lemma 1.2 (formal division).** Let $D\in\mathcal R_{\mathrm{coef}}$ have lowest nonzero homogeneous part $D_m$, with a known nonzero coefficient. If $N\in\mathcal R_{\mathrm{coef}}$ and $N/D$ is entire, then $N/D\in\mathcal R_{\mathrm{coef}}$.

*Proof.* Write $B=N/D=\sum_kB_k$ in homogeneous parts. Comparing degrees $m+k$ in $N=DB$ gives $D_mB_k=N_{m+k}-\sum_{i=1}^kD_{m+i}B_{k-i}$. The right side is computable from $B_0..B_{k-1}$. The exact division of a homogeneous polynomial by $D_m$, which exists because the formal quotient exists, is long division with respect to a monomial order in which the leading coefficient of $D_m$ is the known nonzero one. That is computable. $\square$

This applies to $D=s_2$ (lowest part $2\pi iz_2$), $s_1$, $s(w)$ in one variable, $z_1-z_2$, $z_1-2z_2$ and $z_2-1$ (lowest part $-1$).

**Lemma 1.3 (line gluing with $\Delta_2$ data).** Let $(g_{n,s})_{n\in\mathbb Z,s\in\mathbb N}$ be uniformly computable entire functions of $z_1$ (given by names). Suppose that for each $n$, $g_{n,s}=g_n$ for all large $s$, and that $g_{0,s}=g_0$ for all $s$. Then there is $Y\in\mathcal R_{\mathrm{coef}}$ with $Y(\cdot,n)=g_n$ for all $n\in\mathbb Z$. The same holds with the roles of $z_1,z_2$ exchanged.

*Proof.* Put $Y_0=g_0(z_1)$. List the pairs $(s,n)$ with $0<|n|\le s$ in a computable order $k=0,1,\dots$ that is nondecreasing in $s$. At step $k=(s,n)$, let $Y_{<k}$ be the sum of the terms so far and $\varphi_k=g_{n,s}-Y_{<k}(\cdot,n)$, a computable entire function of $z_1$ (a finite combination). Let $\ell_k(z_2)$ be the Lagrange polynomial with $\ell_k(n)=1$ and $\ell_k(m)=0$ for $m\in\{-s..s\}\setminus\{0,n\}$. Put
$$h_k=\varphi_k(z_1)\,(z_2/n)^{d_k}\,\ell_k(z_2).$$
Choose $d_k$ computably so that (i) $d_k\ge1$ and the $z_2$-degrees $[d_k,d_k+2s]$ of $h_k$ lie above every earlier block, and (ii) $\sup_{|z_1|,|z_2|\le|n|/2}|h_k|\le\sup_{|z_1|\le|n|/2}|\varphi_k|\cdot2^{-d_k}\sup_{|z_2|\le|n|/2}|\ell_k|\le2^{-k}$. Computable upper bounds for these sups exist. Let $Y=Y_0+\sum_kh_k$.

*Convergence.* Fix a bidisc of radius $\rho$. The terms with $|n|\ge2\rho$ are $\le2^{-k}$ there. For each of the finitely many $n$ with $|n|<2\rho$, all but finitely many $\varphi_k$ with that $n$ vanish. After line $n$ is corrected at step $(s,n)$ its value is $g_{n,s}$, later terms for other lines vanish on $z_2=n$, so the next correction is $g_{n,s'}-g_{n,s'-1}$, which is $0$ once $g_{n,\cdot}$ has stabilized. So the series converges locally uniformly and $Y$ is entire.

*Coefficients.* By Cauchy estimates the Taylor coefficients of $Y$ are the sums of those of the terms. By (i), the coefficient of $z_1^az_2^b$ comes from $Y_0$ if $b=0$, and otherwise from the unique block containing $b$ (or is $0$). Both are computable.

*Values.* Every $h_k$ vanishes at $z_2=0$, so $Y(\cdot,0)=g_0$. For $n\ne0$, after the last correction of line $n$ the value is $g_n$, and no later term changes it. $\square$

**1.2 A homogeneous-coupling family.** Let $T=T_e$ be a computable tree whose root is in $T$ (otherwise output a fixed unsolvable system). Let $\langle\cdot\rangle$, $\mathrm{Succ}_T$ and the DPRM polynomial $P_T(a,b,w)$ be as in [A, §4]. The system $\Psi_T$ has unknowns $F,G,W_1..W_m,T_1..T_4$ and witnesses:

* (a) $\zeta^h(F),\zeta^h(W_j),\zeta^h(T_i)$ and (b) $\zeta^v(G)$, exactly as in [A]. Here $\zeta(c)=\kappa(c)\wedge\exists Q\,(q-1=(z-c)Q)$ and $\kappa(c)$ is $\exists u,v\,[c(c-1)(cu-1)=0\wedge c(c-1)((c-1)v-1)=0]$.
* (c) $F-G\in(s_2,\ z_1-z_2)$.
* (d$'$) $(z_2+T_1^2+\dots+T_4^2)\,P_T(F,G,W)\in(s_2,\ z_1-2z_2)$.
* (e$'$) $F\in(z_1-1,\ z_2-1)$.

*Soundness (any solution in $\mathcal R$).* By [A, Lemma 3.1 and (R4)], $F,W,T$ are integer constants $c_n,w_n,t_n$ on each horizontal line $z_2=n$, and $G$ is an integer constant $g_n$ on each vertical line $z_1=n$. By [A, (R3)] (with $\lambda(z_2)=z_2$ and $\lambda(z_2)=2z_2$, same proof), condition (c) gives $c_n=g_n$ at $(n,n)$. Condition (d$'$) at $(2n,n)$, a point on horizontal line $n$ and vertical line $2n$, gives $(n+\sum t_{i,n}^2)P_T(c_n,c_{2n},w_n)=0$. For $n\ge1$ the first factor is $\ge1$, so $\mathrm{Succ}_T(c_n,c_{2n})$. Condition (e$'$) gives $c_1=0=\langle\emptyset\rangle$. By induction $c_{2^k}=\langle\sigma_k\rangle$ with $\sigma_k\in T$ of length $k$ and $\sigma_{k+1}\supset\sigma_k$. So $\alpha=\bigcup\sigma_k\in[T]$, and $\alpha\restriction k$ is decoded from $F(0,2^k)$.

*Completeness (data).* Given $\alpha\in[T]$, put $c_{m2^k}=\langle\alpha\restriction k\rangle$ for odd $m\ge1$, and $c_n=0$ for $n\le0$. Then $\mathrm{Succ}_T(c_n,c_{2n})$ holds for all $n\ge1$. Let $w_n$ be the least DPRM witness for $n\ge1$ and $w_n=0$ for $n\le0$. Let $t_n=0$ for $n\ge1$ and let $t_n$ be the least $4$-tuple with $\sum t_{i,n}^2=-n$ (Lagrange) for $n\le0$. Put $g_n=c_n$. All these sequences are computable from $\alpha$, and on line $0$ they are the fixed values $0$.

**Proof of Thm 1.** Lower bound: we show $e\in\mathrm{Path}(\mathcal C_{\le0'})\iff\Psi_{T_e}$ is solvable in $\mathcal R_{\mathrm{coef}}$. Since $\mathrm{Path}(\mathcal C_{\le0'})$ is $\Sigma^0_4$-complete ([Lad], Lemma 2.2, with $H_a=0'$), this gives $\Sigma^0_4$-hardness.

($\Leftarrow$) A solution in $\mathcal R_{\mathrm{coef}}\subseteq\mathcal R_{\le0'}$ (Lemma 1.1) yields $\alpha$, computable from the $0'$-computable integers $F(0,2^k)$.

($\Rightarrow$) Let $\alpha\in[T_e]$ be $\Delta_2$. The data of §1.2 are $\Delta_2$ sequences. By the limit lemma they have computable approximations that stabilize pointwise, and they are constant on line $0$. Every witness is then in $\mathcal R_{\mathrm{coef}}$:

* $F,W_j,T_i$ (horizontal constants), $G$ (vertical constants), and the $\kappa$-witnesses $u,v$ ($=1/c$ or $0$, eventually constant along the approximation): by Lemma 1.3.
* The $\zeta$-witnesses $Q$ with $Q(\cdot,n)=(e^{2\pi iz_1}-1)/(z_1-c_n)$: by Lemma 1.3, with $g_{n,s}=Q_{c_{n,s}}$, which is uniformly computable in the integer $c_{n,s}$. Vertical ones likewise.
* The quotients $C_j$ in the linewise lifts. Each left side lies in $\mathcal R_{\mathrm{coef}}$ and vanishes on every line $z_2\in\mathbb Z$ (resp. $z_1\in\mathbb Z$). It is divisible by $s_2$ (resp. $s_1$) by [A, (R3$'$)], and the quotient is in $\mathcal R_{\mathrm{coef}}$ by Lemma 1.2.
* (c) and (d$'$). Let $Q\in\mathcal R_{\mathrm{coef}}$ vanish at all $(\mu n,n)$, $\mu\in\{1,2\}$. The diagonal restriction $Q(\mu w,w)$ has coefficients $\sum_{a+b=k}Q_{a,b}\mu^a$, which are *finite* sums. So it lies in $\mathcal R_{\mathrm{coef}}$ and vanishes on $\mathbb Z$. Hence $C=Q(\mu w,w)/s(w)\in\mathcal R_{\mathrm{coef}}$ by Lemma 1.2. Next, $N=Q-s_2C(z_2)$ vanishes on $z_1=\mu z_2$, and $B=N/(z_1-\mu z_2)\in\mathcal R_{\mathrm{coef}}$ by Lemma 1.2. Then $Q=s_2C+(z_1-\mu z_2)B$. (This is where homogeneity matters. For the coupling line $z_1=z_2+1$ of [A], the restriction $Q(w+1,w)$ has coefficients given by infinite series, and it need not have computable coefficients.)
* (e$'$). $F$ depends on $z_2$ only (its corrections $\varphi_k$ are constants), $F(\cdot,1)=c_1=0$, and $F=(z_2-1)\cdot F/(z_2-1)$ with the quotient in $\mathcal R_{\mathrm{coef}}$ by Lemma 1.2.

The upper bound is Lemma 1.1(b). H10 is a cylinder (pad with $0=0$), so it is $\equiv_1\emptyset^{(4)}$. $\square$

**Proof of Prop 2.** In [Lad, Lemma 2.2] with $H_a=\emptyset$, every $\Sigma^0_3$ set $A$ is reduced to computable trees $U_x$. If $x\in A$, then $U_x$ has a computable path; if $x\notin A$, it has no path. Compose with $e\mapsto\Phi_e$ of [A]. If $x\in A$, the system is solvable in $\mathcal R_{\mathrm{REC}}\subseteq\mathcal R'$ ([Lad], Thm 1). If it is solvable in $\mathcal R'\subseteq\mathcal R$, then $U_x$ has a path and $x\in A$. So $A\le_m\mathrm{H10}(\mathcal R')$. A $\Sigma^0_3$-hard set is not $\Sigma^0_2$, which excludes $\emptyset'$ and $\emptyset''$. The realized rungs are those of [Lad, Thm 2], together with $\emptyset^{(4)}$ for $\mathcal R_{\mathrm{coef}}$, which coincides with the rung of $\mathcal C_{\le0'}$. $\square$

### 2. Zero sets (Thm 3, Cor 4, Thm 5, Rem 6)

**Proof of Thm 3.** Let $\mathbb Z=\{x\in\mathbb Q:\exists\bar r\in\mathbb Q^k\ P(x,\bar r)=0\}$ (Bhargava–Burungale, arXiv 2611.16130: $\mathbb Z$ is Diophantine in $\mathbb Q$). Substituting the Diophantine definition of $\mathbb Q$ over $(\mathbb C;D)$ for each rational variable gives a Diophantine definition of $\mathbb Z$ over $(\mathbb C;D)$, without extra constants. Apply [ZS, Thm 1]. $\square$

**Proof of Cor 4.** It suffices to define $\mathbb Q$ (or $\mathbb N$) over $(\mathbb C;D)$; inequations $d\ne0$ are written as $\exists v\,dv=1$.
* $s=e^{\beta z}-a$: $D=c+\tau\mathbb Z$ with $\tau=2\pi i/\beta$ and $c$ a logarithm of $a$ divided by $\beta$. Then $D-D=\tau\mathbb Z$ and $x\in\mathbb Q\iff\exists d_1..d_4\in D\ (x(d_3-d_4)=d_1-d_2\wedge d_3\ne d_4)$. The case $s=e^z-1$ is $\beta=a=1$: the language is $\{z_1,z_2,e^{z_1},e^{z_2}\}$, since $e^{z_j}-1$ is a polynomial in the constants. For $\sin z$, $D=\pi\mathbb Z$; for $\cos z$, $D=\pi/2+\pi\mathbb Z$. All zeros are simple.
* Zero set the primes: every $n\ge2$ is a sum of at most four primes. For odd $n\ge7$ this is Helfgott's ternary Goldbach theorem (arXiv 1501.05438). For even $n\ge10$ apply it to $n-3$. The cases $4,6,8$ are direct. So $x\in\mathbb N_{\ge2}\iff\exists p_1..p_4\in D\ \prod_{j=1}^4(x-p_1-\dots-p_j)=0$, and $\mathbb Z=\mathbb N_{\ge2}-\mathbb N_{\ge2}$. A computable entire function with simple zeros exactly at the primes exists, for example a Weierstrass product with genus $n$ for the $n$-th prime. Here $\mathbb Z$ is defined directly, without Bhargava–Burungale.
* $D=\{n^{a/b}:n\ge1\}$: $\{d^b:d\in D\}=\{n^a\}$, then Hilbert–Waring as in [ZS, Cor 2(3)], again without Bhargava–Burungale. $\square$

**Proof of Thm 5.** $D=\{\log n:n\ge1\}$ (real logarithms). Claim: $q\in\mathbb Q_{\ge0}\iff\exists d_1,d_2,d_3\in D\ (d_2\ne0\wedge qd_2=d_1\wedge q^2d_2=d_3)$.

($\Leftarrow$) Write $d_i=\ell_i(\log 2,\log3,\log5,\dots)$ with $\ell_i$ linear forms with nonnegative integer coefficients (unique factorization). Then $d_1^2=q^2d_2^2=d_2d_3$. The numbers $\log p$ ($p$ prime) are $\mathbb Q$-linearly independent, and by Schanuel's conjecture $\mathrm{trdeg}\,\mathbb Q(\log p_1,..,\log p_r)\ge r$, so they are algebraically independent. Hence $\ell_1^2=\ell_2\ell_3$ holds in the polynomial ring $\mathbb Q[X_p]$. If $\ell_1=0$, then $q d_2=0$ with $d_2\ne0$, so $q=0$. Otherwise $\ell_2\ne0$ divides $\ell_1^2$, and since linear forms are irreducible in a UFD, $\ell_2=\lambda\ell_1$ with $\lambda\in\mathbb Q^\times$. Here $\lambda>0$ because both forms have nonnegative coefficients. So $q=1/\lambda\in\mathbb Q_{>0}$.

($\Rightarrow$) For $q=a/b$ with $a\ge0$, $b\ge1$ take $d_2=\log2^{b^2}$, $d_1=\log 2^{ab}$, $d_3=\log 2^{a^2}$.

Then $\mathbb Q=\mathbb Q_{\ge0}-\mathbb Q_{\ge0}$, and Thm 3 applies with a computable entire $s$ with simple zeros at the points $\log n$ (Weierstrass product; the points are distinct and tend to infinity). $\square$

**Proof of Rem 6.** In $\mathcal O(\mathbb C)$ with constants $z,e^z$, the formula $\kappa(c)\wedge\exists Q\,(e^z-1=(z-c)Q)$ defines the constants in $2\pi i\mathbb Z$ (little Picard for $\kappa$, as in [A]). Ratios give $\mathbb Q$ among constants, and Bhargava–Burungale gives $\mathbb Z$. Then DPRM gives undecidability. $\square$

### 3. Real-coefficient shapes (Thms 7–9)

Shapes and $\mathrm{RDec}_\mathbb Z$ are as in [W, §2]: a fixed pattern of monomials, some with real input coefficients (given by Cauchy names), the rest with fixed integers. Decide whether there is an integer solution.

**Definition.** A *$k$-query machine* on a represented space computes an instance $H_1(x)$, receives $b_1=\mathrm{LPO}(H_1(x))$, computes $H_2(x,b_1)$, and so on up to $b_k$, and outputs $K(x,b_1..b_k)$. Here the $H_i$ and $K$ are computable (in particular continuous) on names. A problem solved by such a machine is $\le_W$ the $k$-fold compositional product of $\mathrm{LPO}$.

**Lemma 3.1.** If $\chi_A$ (on a Polish space $P$, via continuous maps) is solved by a $k$-query machine, then $A$ is a finite Boolean combination of open subsets of $P$.

*Proof.* Let $E_\emptyset=P$ and $E_{b_{<i}b_i}=E_{b_{<i}}\cap\{x:\mathrm{LPO}(H_i(x,b_{<i}))=b_i\}$. On $E_{b_{<i}}$ the map $H_i(\cdot,b_{<i})$ is defined and continuous, and $\{q:q=0^\omega\}$ is closed, so each step intersects with a relatively closed or a relatively open set. Each $E_b$ is then a finite Boolean combination of open sets. On $E_b$, $K(\cdot,b)$ is continuous into $\{0,1\}$, so $A\cap E_b=E_b\cap U_b$ with $U_b$ open. Then $A=\bigcup_{b\in\{0,1\}^k}(E_b\cap U_b)$. $\square$

**Lemma 3.2.** Let $S\subseteq\mathbb R$ be countable and dense with a computable enumeration $(d_j)$ by computable reals. Then (a) $\mathrm{LPO}'\le_W\chi_S$, and (b) no $k$-query machine solves $\chi_S$. Hence $\mathrm{LPO}'\not\le_W\mathrm{LPO}^{\star k}$ for every $k$, using that a problem $\le_W$ the compositional power is solved by a $k$-query machine (Brattka–Pauly's description of the compositional product).

*Proof.* (a) As in [W, 2.1(c)], an $\mathrm{LPO}'$ instance yields uniformly a bit sequence $r$ with infinitely many $1$s iff the answer is "yes". We build a name $(x_s)$ of a real $a$. We keep a closed rational interval $J$ and a target $t\in S\cap\mathrm{int}J$, and at stage $s$ we output $x_s$ within $2^{-s}$ of $t$. When $r_s=1$ ("a failure"), we choose a new closed rational interval $J'\subseteq J\cap[t-2^{-s-1},t+2^{-s-1}]$ of length $\le2^{-s}$ that avoids $t$ and $d_0,\dots,d_s$. This is possible: there are finitely many computable points, and a rational point at positive distance from all of them is found by approximation. We then choose a new target $t'\in S\cap\mathrm{int}J'$ by search. All later outputs stay within $2^{-s}$ of the earlier ones, so $(x_s)$ is a name of some $a$ with $|a-x_s|\le2^{-s+1}$. With finitely many failures, $a$ is the last target, which is in $S$. With infinitely many failures, $a$ lies in all the nested intervals and differs from every $d_j$, so $a\notin S$. So $\chi_S(a)$ answers the instance after a negation.

(b) Let $P=\{-1,0,1\}^{\mathbb N}$ and $\rho(p)=\sum_ip_i2^{-i-1}$. A signed-digit sequence computably yields a Cauchy name. $\rho$ maps every cylinder onto a nondegenerate interval, so $\rho^{-1}(S)$ and $\rho^{-1}(\mathbb R\setminus S)$ are both dense in $P$. $\rho^{-1}(S)=\bigcup_j\rho^{-1}(d_j)$ is $F_\sigma$, so its complement is a dense $G_\delta$. If a $k$-query machine solved $\chi_S$, then by Lemma 3.1 $\rho^{-1}(S)$ would be a finite Boolean combination of open sets, hence $\Delta^0_2$ and in particular a dense $G_\delta$. That gives two disjoint dense $G_\delta$ subsets of the compact space $P$, contradicting the Baire category theorem. $\square$

**Proof of Thm 7.** The shape $a\,u-2v-1=0$, with integer unknowns $u,v$ and real input $a$. If $u=0$, then $2v+1=0$ is impossible. So the instance is solvable iff $a\in S=\{(2v+1)/u:u\ne0\}$, which is countable, dense and computably enumerable. Lemma 3.2(a) gives $\mathrm{LPO}'\le_W$ the shape, and [W, 2.1(a)] gives the shape $\le_W\mathrm{LPO}'$. $\square$

**Proof of Thm 8.** Take a system of $r$ equations in one integer unknown $y$, of degrees $\le\delta$. Ask in turn, with one $\mathrm{LPO}$ query each, whether each coefficient is $0$ (a $\Pi^0_1$ property of the name; fixed integer coefficients need no query), from the top degree down, equation by equation, until a nonzero coefficient is found. For a nonzero one, search for $k$ with $|c|>2^{-k}$; this terminates. If every coefficient of every equation is $0$, answer "yes". Otherwise let $c$ be the leading coefficient of a nonzero equation. The Cauchy bound $B=1+\max_i|c_i|/|c|$ is computably bounded by an integer. The remaining question is "$\exists y,\ |y|\le B$, with all equations $=0$ at $y$". A bounded $\exists$ in front of a $\Pi^0_1$ matrix is $\Pi^0_1$ (by finiteness, $\exists y\le B\,\forall k\,\theta\iff\forall K\,\exists y\le B\,\forall k\le K\,\theta$), so one more query answers it. In total there are at most $r(\delta+1)+1$ queries. By Lemma 3.2(b), $\mathrm{LPO}'$ is not solved by any such machine. If $\mathrm{LPO}'\le_W$ a one-unknown shape, composing the reduction with the machine would give such a machine. $\square$

**Proof of Thm 9.** The shape $c_1y+c_0=0$. Lower bound: $c_1=1$ gives the shape $y-a$, which is $\equiv_W\mathrm{LPO}$ by [W, 2.1(b)]. Upper bound: Thm 8 gives $<_W\mathrm{LPO}'$.

Not $\le_W\mathrm{LPO}$: suppose the answer were $K(x,\mathrm{LPO}(H(x)))$. Work on the space of pairs of signed-digit names mapped onto $(c_0,c_1)$; this map is open, so the topological statements below transfer. Let $A_1=\{H(x)=0^\omega\}$ (closed) and $A_0$ its complement (open). The yes-set $Y$ and the no-set $N$ are each relatively open in $A_1$ and open within $A_0$. Consider a point over $(c_0,c_1)=(0,0)$, which is a yes-instance. Every neighbourhood of it contains no-instances ($c_1\ne0$ small, $c_0/c_1\notin\mathbb Z$). So the point is not in $A_0$: if it were, $Y\cap A_0$ would be an open set containing it. So it is in $A_1$, and some neighbourhood $W$ satisfies $W\cap A_1\subseteq Y$. Now take a point of $W$ over $(c_0,0)$ with $c_0\ne0$; this is a no-instance, so it lies in $A_0$, and since $N\cap A_0$ is open, a whole neighbourhood of it consists of no-instances. But the yes-instances $(c_0,-c_0/n)$ converge to $(c_0,0)$, and openness of the representation puts some of their names in that neighbourhood. This is a contradiction. $\square$

### 4. Projection-completeness and isomorphism (Thm 10)

Let $\Gamma$ be the class of the ring in question ($\Sigma^1_1$ for $\mathcal R$ and the criterion rings, and the classes of [Lad, Thm 2] and Thm 1 for the restricted rings). Let $A\in\Gamma$ be a set of strings. There is a computable $f$ with $x\in A\iff T_{f(x)}$ has a path (in the relevant ideal). So $T^{(N)}:=T_{f(x)}$, where $N=\mathrm{val}(1x)$, is a uniformly computable family. $\mathrm{Succ}_{T^{(N)}}(a,b)$ is decidable in $(N,a,b)$, so there is one DPRM polynomial $P(N,a,b,w)$ for all $N$.

Let $\Psi(K)$ be the system of §1.2 (or of [A] or [ZS]) with $P(K,\cdot)$ in place of $P_T$. Add the Horner chain $H_0=1$, $H_{i+1}=2H_i+b_i$ ($b_i$ the $i$-th bit of $x$), $K=H_{|x|}$; these equations force $K=N$ as a constant. Every symbol of the output system is a fixed symbol or a copy of one input bit, at a Dlogtime-computable position, exactly as in [RB, 1.3]. So $A$ reduces to H10 by a Dlogtime-uniform projection.

The classes $\Gamma$ are closed under $\mathrm{TC}^0$ reductions (indeed under all computable reductions). Agrawal's theorem (as used in [RB, 1.4]) says that sets complete under u-uniform $\mathrm{AC}^0$ reductions for such a class are u-uniformly $\mathrm{AC}^0$-isomorphic. This gives the isomorphisms. [RB, 2.3] applies verbatim to any projection-complete set, which gives the padding statement. $\square$

## Still open

1. The rung $\emptyset^{(\lambda+2)}$ ($\lambda$ limit) by a witness restriction. Also Turing ideals not containing $\mathcal O$ and not inside HYP.
2. One-variable $\mathcal O(\mathbb C)$: a Diophantine coupling of $f(n)$ and $f(n+1)$, and $\Sigma^1_1$-hardness. Rem 6 only gives undecidability with $z,e^z$.
3. A single exponential $\{z_1,z_2,e^{2\pi iz_2}\}$: on horizontal lines the language collapses to $\{z\}$, so the integer constants on lines need the one-variable plain-language problem.
4. $C^0$ germs at $0\in\mathbb R^3$, and whether solvability over $C^0$/$C^k$ is c.e. Nothing here settles the semialgebraic section principle near the degeneration strata. The obstacle is topological triviality of the family of maps $\pi_r$ over the radius, which Hardt's theorem gives only for sets.
5. A natural ring with $\Sigma^1_2$-complete H10. Remark: for rings of Borel functions into a locally compact ring, Arsenin–Kunugui uniformization (closed fibres are $\sigma$-compact) caps H10 at $\Pi^1_1$. A $\Sigma^1_2$ candidate needs fibres in a non-$\sigma$-compact space, such as Borel families of entire functions.
6. Theorem 5 without Schanuel. It needs only the absence of nontrivial quadratic relations $\ell_1^2=\ell_2\ell_3$ among logarithms of primes. Zero sets with generic (algebraically independent) points.
7. The base theory of the reverse-mathematics Lemma 3.2 of [W].

## Credits

M. Bhargava and A. Burungale ($\mathbb Z$ Diophantine in $\mathbb Q$, arXiv 2611.16130). Schanuel's conjecture (proved, OpenAI math release 2026). H. Helfgott (ternary Goldbach, arXiv 1501.05438). D. Hilbert (Waring). J. Denef. M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich (DPRM). S. C. Kleene. D. Cenzer and J. Remmel. C. Spector and R. Gandy. V. Brattka, G. Gherardi, A. Pauly (Weihrauch degrees; compositional product). M. Agrawal; M. Agrawal, E. Allender, R. Impagliazzo, T. Pitassi, S. Rudich (isomorphism theorems). R. Baire. V. Arsenin and K. Kunugui. R. Hardt. Earlier packages: HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete, AnalyticCompletenessOfDiophantineProblemsInTwoVariables, WitnessEffectivityLadderForAnalyticHilbertTenth, ZeroSetCriterionForAnalyticCompleteness, WeihrauchAndReverseMathematicsOfDiophantineProblems, ResourceBoundedIsomorphismOfDiophantineProblems, SemialgebraicSectionPrincipleScopeAndSmoothFailure, CeilingTheoremsForHilbertTenthProblems.

Authored by AI; not verified by humans.
