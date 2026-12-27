# Growth rungs, generic ideals and computable growth for analytic Hilbert tenth problems

**Status: Informal, for review.**

This package fills the last gaps in the witness-effectivity ladder for Hilbert's tenth problem over $\mathcal O(\mathbb C^2)$ with the constants $L=\{z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}\}$. The restrictions here are on growth, not on effectivity, and they are combined with generic additions to Turing ideals.

1. For every notation $a\in\mathcal O$ there is a monotone function $G_a\le_TH_a$ with the following property. Let $\mathcal O[G_a]$ be the ring of entire functions with $|F(z)|\le C\,G_a(\|z\|_\infty+C)^C$ for some $C$. Then its H10 is $\Sigma^0_2(H_a)$-complete, i.e. $\equiv_1\emptyset^{(\alpha+2)}$ with $\alpha=|a|_{\mathcal O}$. This includes the rung $\emptyset^{(\lambda+2)}$ for limit $\lambda$, the only rung the ladder had not reached. Every rung $\emptyset^{(\beta)}$ with $2\le\beta<\omega_1^{CK}$ is now realized.
2. For every monotone $G$, H10 over $\mathcal O[G]$ lies in $\Sigma^0_2(G)$.
3. The ring of entire functions whose maximum modulus has a computable bound is $\Sigma^0_3$-complete. So is the ring of witnesses whose names are truth-table reducible to some fixed oracle $H\ge_{tt}\emptyset'$, whatever $H$ is. Truth-table witnesses therefore flatten the ladder.
4. *Generic blindness.* Adding a sufficiently generic real to a Turing ideal does not change its path problem. As a result, every value of the ladder ($\Sigma^0_3(H_a)$, $\Sigma^0_1(H_\lambda)$, $\Pi^1_1$, $\Sigma^1_1$) is attained by a Turing ideal that neither contains Kleene's $\mathcal O$ nor lies inside HYP.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For each $a\in\mathcal O$ there is a monotone $G_a\le_TH_a$ with $\mathrm{H10}(\mathcal O[G_a],L)$ $\Sigma^0_2(H_a)$-complete ($\equiv_1\emptyset^{(\alpha+2)}$). In particular $\emptyset^{(\lambda+2)}$ is realized for every limit $\lambda<\omega_1^{CK}$ | PROVED |
| Cor 2 | Every rung $\emptyset^{(\beta)}$, $2\le\beta<\omega_1^{CK}$, is the H10 degree of a growth-restricted or effectivity-restricted subring of $\mathcal O(\mathbb C^2)$ containing $L$ | PROVED (with the ladder package) |
| Prop 3 | Ceiling: $\mathrm{H10}(\mathcal O[G],L)\in\Sigma^0_2(G)$ for every monotone $G\ge e^{2\pi r}$; one variable likewise | PROVED |
| Thm 4 | $\mathcal O_{\rm cb}=\{F: M_F\le g$ for a computable $g\}$: H10 is $\Sigma^0_3$-complete. For witnesses with names $\le_{tt}H$, for any $H\ge_{tt}\emptyset'$, it is also $\Sigma^0_3$-complete, independent of $H$ | PROVED |
| Thm 5 | Generic blindness: if $G$ is 2-generic relative to every member of a Turing ideal $\mathcal C$, then $\mathrm{Path}(\mathcal C[G])=\mathrm{Path}(\mathcal C)$, so $\mathrm{H10}(\mathcal R_{\mathcal C[G]})=\mathrm{H10}(\mathcal R_{\mathcal C})$ | PROVED |
| Cor 6 | Turing ideals with $\mathcal O\notin\mathcal C\not\subseteq\mathrm{HYP}$ realize every value of the ladder: $\Sigma^0_3(H_a)$, $\Sigma^0_1(H_\lambda)$, $\Pi^1_1$, and $\Sigma^1_1$ (the last via a Gandy-basis ideal) | PROVED (Gandy basis theorem cited) |

## Earlier open questions settled

* **WitnessEffectivityLadderForAnalyticHilbertTenth.** Open question 2 asked for the rungs $\emptyset^{(\alpha+1)},\emptyset^{(\alpha+2)}$. **Realized for all $\alpha$ by growth restriction** (Thm 1). The successor rungs $\alpha+1=\gamma+2$ are covered, and so is $\lambda+2$, the one rung left by *CoefficientWitnessesZeroSetsAndRealShapesForAnalyticHilbertTenth* (its Still-open 1, first half). The impossibility of $\emptyset',\emptyset''$ in that package concerns rings containing $\mathcal R_{\rm REC}$. Growth rings do not contain $\mathcal R_{\rm REC}$, and they reach $\emptyset''$ (consistent with the finite-order theorem of *GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo*, the case $a=0$).
* **WitnessEffectivityLadderForAnalyticHilbertTenth**, open question 3 (Turing ideals $\not\ni\mathcal O$, $\not\subseteq$ HYP). **Every ladder value occurs** (Cor 6). In particular $\mathcal O\in\mathcal C$ is not necessary for $\Sigma^1_1$, and leaving HYP does not by itself move $\mathrm{Path}$. A full classification of $\mathrm{Path}(\mathcal C)$ over all ideals is not claimed.
* **GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo.** Its $\Sigma^0_2$ ceiling relativizes (Prop 3). The "computable growth" ring sits exactly one level higher, at $\Sigma^0_3$ (Thm 4). These give a growth ladder parallel to the effectivity ladder.

## Proofs

Notation: [A] = HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete; [Lad] = WitnessEffectivityLadderForAnalyticHilbertTenth (Theorem 1, the transfer $e\mapsto\Phi_e$; Lemma 2.1, the uniform $\Pi^0_1$ singletons $p_a\equiv_TH_a$ of computable trees $S_a$; Lemma 2.2); [GB] = GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo. $M_F(r)=\sup_{\|z\|_\infty\le r}|F|$. For monotone $G:\mathbb N\to\mathbb N$ with $G(n)\ge e^{2\pi n}$, put
$$\mathcal O[G]=\{F\in\mathcal O(\mathbb C^2):\exists C\ \ M_F(r)\le C\,G(\lceil r\rceil+C)^C\ \forall r\}.$$
This is a ring: $C G(r+C)^C\cdot C'G(r+C')^{C'}\le C''G(r+C'')^{C''}$ with $C''=CC'+C+C'$ by monotonicity, and sums are similar. It contains $L$, since $|e^{2\pi iz_j}|\le e^{2\pi r}\le G(r)$.

### Lemma A (total completeness map)
There is a Turing functional $\Psi$ with the following properties. It is **total on all of $\mathbb N^{\mathbb N}$** and uniform in $e$. Whenever $\alpha\in[T_e]$, the value $\Psi(e,\alpha)$ is a tuple of names of a solution of $\Phi_e$.

*Proof.* Go through the completeness half of [Lad, Thm 1(b)].
* The integers $c_n=\langle\alpha\restriction n\rangle$ are total.
* The DPRM witness $w_n$: first decide $\mathrm{Succ}_{T_e}(c_n,c_{n+1})$, which is decidable because $T_e$ is a computable tree. If it holds, search for the least witness; the search terminates. Otherwise output $0$.
* The four-squares paddings: the search always terminates.
* The gluing exponents $k_n$, the $\kappa$-witnesses ($1/c$ or $0$) and $\zeta$-witnesses $Q_c$: total computations from integers.
* The quotients by $s_j$ and by linear forms: Cauchy integrals applied to a sequence of polynomials. Read as finitely many rational operations per output entry, they produce an output on every input.

The outputs on non-paths are meaningless but defined. $\square$

**Lemma B (growth transfer).** There is a total functional $\Xi$ with the following property. If $\alpha\in[T_e]$ and $\alpha(n)\le\beta(n)$ for all $n$, then every component $F$ of the solution $\Psi(e,\alpha)$ has $M_F(k)\le\Xi(e,\beta)(k)$.

*Proof.* The set $B_\beta=\prod_n[0,\beta(n)]$ is compact, and $\Psi(e,\cdot)$ is total on it. Fix an output entry $k$. Searching $s=0,1,\dots$ until $\Psi(e,\sigma)(k)\!\downarrow$ for all $\sigma\in\prod_{n<s}[0,\beta(n)]$ terminates, by König's lemma. Take the maximum of the codes found. A name entry $p_k$ with code $\le N$ is a polynomial whose sup on the polydisc of radius $k$ is bounded computably in $N$, and $M_F(k)\le\sup|p_k|+1$. $\square$

### Proof of Prop 3 (ceiling)
Fix $C$ and put $g(r)=CG(\lceil r\rceil+C)^C$. By Cauchy's estimates every $F$ with $M_F\le g$ has Taylor coefficients satisfying $|a_\alpha|\le b_\alpha:=\min_{j\le|\alpha|}g(2^j)2^{-j|\alpha|}$, a $G$-computable rational. Moreover $\sum_{|\alpha|>N}b_\alpha\rho^{|\alpha|}$ has a $G$-computable modulus of convergence: use $j$ with $2^j\ge2\rho$. So $Q=\prod_\alpha\overline D(0,b_\alpha)$ is $G$-effectively compact, and $a\mapsto F_a$ is $G$-computable on it. This is [GB, Thm 1] with $g$ in place of $C\exp(\sigma r^\rho)$.

The tuples of $Q$ whose functions satisfy $M_{F_a}\le g$ and the equations form a $\Pi^0_1(G)$ class, uniformly in $C$. Nonemptiness of a $\Pi^0_1(G)$ class in a $G$-effectively compact space is $\Pi^0_1(G)$. A solution in $\mathcal O[G]$ uses finitely many constants $C_i$; take their maximum. Hence $\Phi\in\mathrm{H10}(\mathcal O[G])\iff\exists C\,[\Pi^0_1(G)]$, which is $\Sigma^0_2(G)$. One variable: the same proof. $\square$

### Proof of Thm 1
Let $A\in\Sigma^0_2(H_a)$, $x\in A\iff\exists y\,\forall m\ R(x,y,m)$, with $R=\Theta^{H_a}$ total. Let $\Gamma$ be the uniform functional with $\Gamma(p_a)=H_a$ [Lad, Lemma 2.1]. Let $U_x$ be the computable tree of interleavings of $y$ (first entry) with a node $\sigma$ of $S_a$. A node is killed when $\Theta^{\Gamma(\sigma)}(x,y,m)$ is seen to converge to *false* for some $m$, using only oracle bits computed from $\sigma$.

Every path has $\sigma$-part $p_a$, the unique path of $S_a$. So along a path the oracle is $H_a$, and a path exists iff $\exists y\,\forall m\,R(x,y,m)$, i.e. iff $x\in A$. If $x\in A$ via $y$, the path $\alpha_x=(y,p_a)$ is bounded by $\beta_{y}:=y+\hat p_a$, where $\hat p_a(n)=\max_{i\le n}p_a(i)\le_TH_a$.

Let $u(x)$ be an index with $T_{u(x)}=U_x$. Define
$$G_a(n)=\max\Big(e^{2\pi n},\ \max_{x,y\le n,\ n'\le n}\Xi(u(x),\beta_y)(n')\Big).$$
It is monotone and $G_a\le_TH_a$ (Lemma B and $\hat p_a\le_TH_a$).

*Hardness.* Let $x\in A$ via $y$. By Lemmas A and B the solution $\Psi(u(x),\alpha_x)$ of $\Phi_{u(x)}$ has $M_F(k)\le\Xi(u(x),\beta_y)(k)\le G_a(k)$ for $k\ge\max(x,y)$. Its maximum modulus on the radii $k<\max(x,y)$ is a finite number, so $F\in\mathcal O[G_a]$. Let $x\notin A$. Then $U_x$ has no path, and by [Lad, Thm 1(a)] $\Phi_{u(x)}$ has no solution in $\mathcal O(\mathbb C^2)$ at all. So $x\mapsto\Phi_{u(x)}$ is an $m$-reduction of $A$ to $\mathrm{H10}(\mathcal O[G_a])$.

*Upper bound.* By Prop 3, $\mathrm{H10}(\mathcal O[G_a])\in\Sigma^0_2(G_a)\subseteq\Sigma^0_2(H_a)$. H10 is a cylinder, so it is $\equiv_1H_a''$, the degree $\emptyset^{(\alpha+2)}$. $\square$

*Remark.* The proof uses the singleton only to make the oracle checkable by a tree. The growth bound then replaces the totality quantifier, which costs $\Pi^0_2(H_a)$ in the effectivity ladder, by a single number quantifier over compact classes. This is why growth restrictions sit one jump below the corresponding Turing ideals: $\Sigma^0_2(H_a)$ against $\Sigma^0_3(H_a)$.

### Proof of Cor 2
Every ordinal $2\le\beta<\omega_1^{CK}$ has the form $\alpha+2$, or $\lambda+1$ with $\lambda$ a limit, or is itself a limit. Thm 1 covers the form $\alpha+2$. [Lad, Cor 3] covers $\lambda+1$ (the ideal $\bigcup_{b<a}\mathcal C_{\le H_b}$).

For a limit $\beta=\lambda$ read the rung $\emptyset^{(\lambda)}$ as in [Lad]: below $\lambda$, the union of the rungs. [Lad]'s table and *CoefficientWitnessesZeroSetsAndRealShapesForAnalyticHilbertTenth* list the rungs $\lambda+n$ with $n\ne2$ as realized. We claim nothing new for $\emptyset^{(\lambda)}$ itself. $\square$

### Proof of Thm 4
*Upper bound.* $\mathcal O_{\rm cb}=\bigcup_{g\text{ computable}}\{M_F\le g\}$, and this union is closed under $+$ and $\times$. A system is solvable iff $\exists e\,[\varphi_e$ is total $\wedge$ the compact class $\{M_F\le\varphi_e\}\cap\mathrm{Sol}$ is nonempty$]$. The first conjunct is $\Pi^0_2$. Given totality the second is $\Pi^0_1$, uniformly (Prop 3 with $G=\varphi_e$ and $C=1$; monotonize $\varphi_e$ first). So the set is $\Sigma^0_3$.

*Hardness.* Use [Lad, Lemma 2.2] with $H=\emptyset$: for $A\in\Sigma^0_3$ there are computable trees $U_x$ with a computable path if $x\in A$ and no path otherwise. Computable paths give computable solutions [Lad, Thm 1(b)], and a computable entire function has a computable bound on $M_F$, read off its name. With no path there is no solution in $\mathcal O(\mathbb C^2)$.

*tt-witnesses.* Let $\mathcal W_H$ be the set of $F$ with a name $\Phi^H$ for a functional $\Phi$ total on $2^{\mathbb N}$. It is a ring, because the sum and product maps on names are total on $\mathbb N^{\mathbb N}$. Every element has a computably bounded name: by compactness the entries of $\Phi^X$ are bounded uniformly in $X\in2^{\mathbb N}$, and the bound is computable by search. Hence $\mathcal W_H\subseteq\mathcal O_{\rm cb}$.

Conversely, let a system have a solution in $\mathcal O_{\rm cb}$. Its tuple of names is a computably bounded path of the computable tree $T_{e(\Phi)}$ of [Lad, Thm 1(c)], so the bounded subtree $T_h$ is infinite. The leftmost path of $T_h$ is computed from $\emptyset'$ by a functional that is total on all oracles: at each level it asks, for at most $h(n)+1$ candidates, whether the subtree above is infinite, and on inconsistent answers it outputs $h(n)$. So it is $\le_{tt}\emptyset'\le_{tt}H$, and it is a solution in $\mathcal W_H$.

Hence $\mathrm{H10}(\mathcal W_H)=\mathrm{H10}(\mathcal O_{\rm cb})$, which is $\Sigma^0_3$-complete for every $H\ge_{tt}\emptyset'$. $\square$

### Proof of Thm 5 and Cor 6
**Lemma C.** Let $G$ be 2-generic relative to $Y$, let $T$ be a computable tree, and suppose $\Phi^{Y\oplus G}\in[T]$. Then $T$ has a $Y$-computable path.

*Proof.* Consider the two sets of strings
* $S_1=\{\tau:\Phi^{Y\oplus\tau}\restriction n\notin T\text{ for some }n\}$, which is $\Sigma^0_1(Y)$;
* $S_2=\{\tau:\exists n\,\forall\tau'\supseteq\tau\ |\Phi^{Y\oplus\tau'}|<n\}$, which is $\Sigma^0_2(Y)$.

$G$ meets neither of them: meeting $S_1$ contradicts $\Phi^{Y\oplus G}\in[T]$, and meeting $S_2$ contradicts totality. So some $\sigma\subset G$ has no extension in $S_1\cup S_2$. Start from $\tau_0=\sigma$ and let $\tau_{k+1}$ be the first $\tau'\supseteq\tau_k$ found with $|\Phi^{Y\oplus\tau'}|>k$; it exists because $\tau_k\notin S_2$. The union of the outputs is total, and it lies in $[T]$ because no $\tau_k$ is in $S_1$. It is $Y$-computable. $\square$

**Thm 5.** Put $\mathcal C[G]=\{X:X\le_TY\oplus G,\ Y\in\mathcal C\}$. Let $T_e$ have a path $\le_TY\oplus G$. By Lemma C it has a $Y$-computable path, which lies in $\mathcal C$. The ring statement follows from [Lad, Thm 1]. $\square$

**Lemma D.** If $A\le_TB\oplus G$ and $G$ is 1-generic relative to $A\oplus B$, then $A\le_TB$.

*Proof.* Let $A=\Phi^{B\oplus G}$. The set $\{\tau:\exists x\ \Phi^{B\oplus\tau}(x)\!\downarrow\ne A(x)\}$ is $\Sigma^0_1(A\oplus B)$, and $G$ does not meet it. So some $\sigma\subset G$ has no extension in it. Then $A(x)$ is the value $\Phi^{B\oplus\tau}(x)$ for any $\tau\supseteq\sigma$ on which it converges, and this is found by search. $\square$

**Cor 6.** Let $G$ be 2-generic relative to $\mathcal O$.
* (i) $\mathcal C_{\le H_a}[G]$ has Path $\Sigma^0_3(H_a)$-complete.
* (ii) $\mathcal C_{<a}[G]$ ($a$ a limit) has Path $\Sigma^0_1(H_a)$-complete.
* (iii) $\mathrm{HYP}[G]$ has Path $\Pi^1_1$-complete.

These follow from Thm 5 and [Lad, Lemmas 2.2–2.4], because every member of these ideals is $\le_T\mathcal O$, so $G$ is 2-generic relative to each of them. None of the ideals lies inside HYP: $G\not\le_T\mathcal O$ by Lemma D with $B=\mathcal O$, so $G\notin$ HYP. None contains $\mathcal O$: if $\mathcal O\le_TH_b\oplus G$, then Lemma D (with $A=\mathcal O$, $B=H_b$, and $A\oplus B\equiv\mathcal O$) gives $\mathcal O\le_TH_b$, which is false.

(iv) $\Sigma^1_1$. List the computable trees with a path as $T_{e_0},T_{e_1},\dots$. Put $Y_0=\emptyset$ and $Y_{k+1}=Y_k\oplus X_k$, where $X_k\in[T_{e_k}]$ satisfies $\omega_1^{Y_k\oplus X_k}=\omega_1^{Y_k}$. Such an $X_k$ exists by the Gandy basis theorem relativized to $Y_k$: a nonempty $\Sigma^1_1(Y)$ class has a member $X$ with $\omega_1^{X\oplus Y}=\omega_1^Y$. By induction $\omega_1^{Y_k}=\omega_1^{CK}$. Let $\mathcal C=\bigcup_k\mathcal C_{\le Y_k}$. Then:
* $\mathrm{Path}(\mathcal C)=\mathrm{Path}(2^{\mathbb N})$, which is $\Sigma^1_1$-complete;
* $\mathcal O\notin\mathcal C$, since $\mathcal O\le_TY_k$ would force $\omega_1^{Y_k}>\omega_1^{CK}$;
* $\mathcal C\not\subseteq$ HYP, since Kleene's computable tree has paths but none hyperarithmetical. $\square$

## Still open

1. One-variable $\mathcal O(\mathbb C)$ with $z,e^z$: a Diophantine coupling of $f(n)$ with $f(n+1)$, and $\Sigma^1_1$-hardness. Systems that couple only pointwise give at most $\Pi^0_2$. Growth versions are bounded by Prop 3 but have no matching lower bound.
2. The single-exponential language $\{z_1,z_2,e^{2\pi iz_2}\}$.
3. $C^0$ germs at $0\in\mathbb R^3$: $\Sigma_1$ or not; the semialgebraic section principle near the degeneration strata. Nothing here bears on it.
4. A natural ring with $\Sigma^1_2$-complete H10. Borel families $\mathcal B(2^{\mathbb N},\mathcal O(\mathbb C^2))$ with a named point-encoding element reduce to "a closed-valued Borel map has a Borel selection". The exact complexity of that index set was not determined.
5. A classification of $\mathrm{Path}(\mathcal C)$ over all Turing ideals. For example, is there an ideal whose Path is neither $\Sigma^1_1$- nor $\Pi^1_1$-hard but properly above every arithmetical-in-HYP level?
6. Pasten's ring of order $\le\rho$ with arbitrary type (open question 1 of [GB]): it is not of the form $\mathcal O[G]$, and the $\Sigma^0_3$ method of Thm 4 does not apply, because the "order $\le\rho$" bound need not be dominated computably.

## Credits

S. C. Kleene ($\mathcal O$, the tree without hyperarithmetical paths); R. Gandy (basis theorem; see G. E. Sacks, *Higher Recursion Theory*, 1990); C. Spector; D. Cenzer and J. Remmel; P. Cohen (genericity; C. Jockusch for 1- and 2-genericity in computability theory); D. König; A. Cauchy; P. Montel; H. Pasten (bounded-order rings, arXiv 2406.12791); M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich (DPRM). Earlier packages: HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete, WitnessEffectivityLadderForAnalyticHilbertTenth, GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo, CoefficientWitnessesZeroSetsAndRealShapesForAnalyticHilbertTenth, CeilingTheoremsForHilbertTenthProblems. A web search (December 2026) found no complexity classification of analytic H10 under growth or tt restrictions.

Authored by AI; not verified by humans.
