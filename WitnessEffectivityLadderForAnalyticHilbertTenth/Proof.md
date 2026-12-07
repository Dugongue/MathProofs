# The witness-effectivity ladder for Hilbert's tenth problem over entire functions of two variables

Status: written proof, not independently audited.

## 0. Setting

$\mathcal R=\mathcal O(\mathbb C^2)$, language $L=\{z_1,z_2,q_1,q_2\}$ with $q_j=e^{2\pi iz_j}$. Companion package: *HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete* (cited below as [A]; its Theorem A says $\mathrm{H10}(\mathcal R,L)$ is $\Sigma^1_1$-complete, and we reuse its system $\Phi_T$ and its lemmas (R1)–(R3), 4.1, 5.1, 5.2 verbatim).

**Names.** A *name* of $F\in\mathcal R$ is a sequence $(p_k)_{k\in\mathbb N}$ of polynomials with Gaussian-rational coefficients, coded as an element of $\mathbb N^{\mathbb N}$, with $\sup_{\|z\|_\infty\le k}|F-p_k|\le2^{-k}$. This is the standard Cauchy representation of the Fréchet space $\mathcal R$. A sequence $(p_k)$ is a name of *some* entire function iff
$$(\ast)\qquad \sup_{\|z\|_\infty\le\min(j,k)}|p_j-p_k|\le 2^{-j}+2^{-k}\quad\text{for all }j,k,$$
a $\Pi^0_1$ condition (a sup of a polynomial over a polydisc is a computable real, and $\le$ between computable reals is $\Pi^0_1$). Sums and products of names are computable from the names, uniformly; evaluation $F(a)$ at a computable point is computable from a name.

**Turing ideals.** A *Turing ideal* is a nonempty $\mathcal C\subseteq2^{\mathbb N}$ closed under $\le_T$ and $\oplus$. Put
$$\mathcal R_{\mathcal C}=\{F\in\mathcal R:\ F\text{ has a name in }\mathcal C\}.$$
It is a subring containing $L$ (constants of $L$ are computable points; sums and products of names are computable from the join). Examples: $\mathrm{REC}$ (computable functions), $\mathcal C_{\le X}=\{Y:Y\le_TX\}$, $\mathrm{ARITH}$, $\mathrm{HYP}$, all of $2^{\mathbb N}$.

**Path problems.** Let $(T_e)_e$ be the standard enumeration of computable subtrees of $\mathbb N^{<\mathbb N}$ (e.g. $T_e=\{\sigma:\forall\tau\sqsubseteq\sigma\ \varphi_e(\tau)\!\downarrow\ne0\text{ within }|\sigma|\text{ steps}\}$; every computable tree occurs). $\mathrm{Path}(\mathcal C)=\{e:[T_e]\cap\mathcal C\ne\emptyset\}$, where paths are identified with elements of $2^{\mathbb N}$ via a fixed computable coding.

## 1. Transfer theorem

**Theorem 1.** For every Turing ideal $\mathcal C$, $\mathrm{H10}(\mathcal R_{\mathcal C},L)\equiv_1\mathrm{Path}(\mathcal C)$. More precisely, the single computable map $e\mapsto\Phi_e:=\Phi_{T_e}$ of [A, §6] satisfies, for every Turing ideal $\mathcal C$ simultaneously,
$$\Phi_e\text{ is solvable in }\mathcal R_{\mathcal C}\iff T_e\text{ has a path in }\mathcal C,$$
and there is a computable map $\Phi\mapsto e(\Phi)$, also independent of $\mathcal C$, with $\Phi$ solvable in $\mathcal R_{\mathcal C}$ iff $e(\Phi)\in\mathrm{Path}(\mathcal C)$.

*Proof.* (a) Soundness of [A, §6] only uses restriction to lines, little Picard and the definition of $\mathbb Z$; these hold for any solution in $\mathcal O(\mathbb C^2)$, so a solution of $\Phi_e$ in $\mathcal R_{\mathcal C}$ yields a path $\alpha$ with $\langle\alpha\restriction n\rangle=F(0,n)$. From a name of $F$ the integers $F(0,n)$ are computable (evaluate to precision $1/3$), so $\alpha\le_T$ the name, hence $\alpha\in\mathcal C$.

(b) Conversely let $\alpha\in[T_e]\cap\mathcal C$. Every object in the completeness half of [A, §6] is computable from $\alpha$, uniformly:
* the integers $c_n=\langle\alpha\restriction n\rangle$, the DPRM witnesses $w_n$ (least witness by search; it exists since $\mathrm{Succ}_e(c_n,c_{n+1})$ holds), the four-squares paddings $t_n$ (search);
* the glued functions $F=\sum_n f_n(z_1)L_n(z_2)(z_2/n)^{k_n}$: the bound $M_n$ in (R2) is a computable real from $f_n$ (here a constant) and $L_n$, so $k_n$ is computable, and the tail estimate $2^{-|n|}$ on the bidisc of radius $\rho$ for $|n|\ge2\rho$ gives a name;
* the witnesses of $\kappa$ ($v=1/c$ when $c\notin\{0,1\}$), of $\zeta$ ($Q_c(z)=(e^{2\pi iz}-1)/(z-c)$, uniformly computable in $c\in\mathbb Z$), glued by (R2);
* the quotients in Lemma 4.1 and (R3): $B=\int_0^1\partial_1Q(\lambda+t(z_1-\lambda),z_2)\,dt$ is computable from a name of $Q$; a quotient $G/s_2$ that is known to be entire is computable from a name of $G$ by Cauchy's formula in $z_2$ on circles of radius $1/4$ around the integers and on the lines $\mathrm{Im}\,z_2=\pm\frac12$ elsewhere, where $|s_2|$ has an explicit positive lower bound.

So the solution is computable from $\alpha$ and lies in $\mathcal R_{\mathcal C}$.

(c) Reverse map. Given a system $\Phi$ in unknowns $X_1..X_k$, let $P_\Phi\subseteq\mathbb N^{\mathbb N}$ be the set of $k$-tuples of sequences satisfying $(\ast)$ such that the limits satisfy the equations. "$P(z,X)=0$" for the limit $X$ is $\Pi^0_1$ in the names (a name of $P(z,X)$ is computable from names of $X$ and of the constants, and a function with name $(r_k)$ is $0$ iff $\sup_{\|z\|\le k}|r_k|\le2^{-k}$ for all $k$). So $P_\Phi$ is a $\Pi^0_1$ class in Baire space, $P_\Phi=[T_{e(\Phi)}]$ for a computable $e(\Phi)$. A path in $\mathcal C$ is a tuple of names in $\mathcal C$, i.e. a solution in $\mathcal R_{\mathcal C}$; a solution in $\mathcal R_{\mathcal C}$ has names in $\mathcal C$ ($\mathcal C$ closed under $\oplus$), i.e. a path in $\mathcal C$.

(d) Both sets are cylinders (H10 by padding with $0=0$; $\mathrm{Path}(\mathcal C)$ by adding a dummy root coordinate), so mutual $m$-reducibility gives $\equiv_1$. $\square$

*Remark (why names, not coefficients).* If "computable entire function" is read as "Taylor coefficients form a computable sequence", the ring changes: there are such functions whose maximum modulus is not computably bounded (take $f=\sum_e((e+1)^{-1}z)^{n_e}$ over the $e$ that halt, $n_e$ the halting time; $\max_{|z|=2(e+1)}|f|\ge2^{n_e}$). That ring $\mathcal R_{\mathrm{coef}}$ satisfies $\mathcal R_{\mathrm{REC}}\subseteq\mathcal R_{\mathrm{coef}}\subseteq\mathcal R_{\mathcal C_{\le0'}}$ (the moduli $\sup_\alpha|a_\alpha|2^{k|\alpha|}$ are uniformly left-c.e.). Hence $\mathrm{H10}(\mathcal R_{\mathrm{coef}})$ is $\Sigma^0_3$-hard (the trees of Lemma 2.2 below have a computable path whenever they have one) and lies in $\Sigma^0_4$ ("entire" is $\Pi^0_3$ in a coefficient sequence). Its exact level is left OPEN.

## 2. The levels

**Lemma 2.1 (uniform singletons).** There is a partial computable $a\mapsto S_a$ such that for every $a\in\mathcal O$ (Kleene's notations) $S_a$ is a computable subtree of $\mathbb N^{<\mathbb N}$ with exactly one path $p_a$, and $p_a\equiv_TH_a$ via Turing functionals $\Gamma,\Delta$ independent of $a$ ($H_a=\Gamma(a,p_a)$, $p_a=\Delta(a,H_a)$).

*Proof.* Effective transfinite recursion on $<_{\mathcal O}$. $S_1$: the single path $0^\infty$. Successor $a=2^b$: $p_a=p_b\oplus h$ where $h(x)=0$ if $\varphi^{H_b}_x(x)\!\uparrow$ and $h(x)=s+1$ if it converges at stage exactly $s$. The tree $S_a$ keeps $\sigma\oplus\tau$ iff $\sigma\in S_b$ and, for every $x<|\tau|$: if $\tau(x)=s+1$ then the computation with oracle $\Gamma(b,\sigma)$ converges at stage exactly $s$ using only bits computed from $\sigma$; if $\tau(x)=0$ then it has not converged within $|\sigma|$ steps using bits so computed. Along the unique path $p_b$ the oracle is $H_b$, so the only surviving $\tau$ is $h$ (a wrong value $0$ is killed once the convergence is seen; a wrong value $s+1$ is killed once the oracle bits are computed). $p_a\equiv_TH_b'\equiv_TH_a$. Limit $a=3\cdot5^e$: $p_a=\bigoplus_np_{\varphi_e(n)}$, $S_a$ the corresponding product tree; $H_a$ is uniformly equivalent to $\bigoplus_nH_{\varphi_e(n)}$. $\square$

(This is the classical fact that the $H$-sets are uniformly Turing equivalent to $\Pi^0_1$ singletons of Baire space; the proof is given to make the uniformity explicit.)

**Lemma 2.2 ($\Sigma^0_3$ relative to $H_a$).** For $a\in\mathcal O$, $\mathrm{Path}(\mathcal C_{\le H_a})$ is $\Sigma^0_3(H_a)$-complete. For $a=n$ (finite): $\Sigma^0_{n+3}$-complete. For $\mathrm{REC}$: $\Sigma^0_3$-complete (KNOWN for $\Pi^0_1$ classes, Cenzer–Remmel).

*Proof.* Upper bound: $e\in\mathrm{Path}$ iff $\exists i\,[\varphi^{H_a}_i\text{ total}\wedge\forall n\ \varphi^{H_a}_i\restriction n\in T_e]$; the bracket is $\Pi^0_2(H_a)$. Hardness: let $A\in\Sigma^0_3(H_a)$, $x\in A\iff\exists y\,\forall m\,\exists k\ R(x,y,m,k)$ with $R\le_TH_a$, say $R=\Psi^{H_a}$, total. Let $U_x$ consist of the interleavings of $y$ (first entry), a node $\sigma$ of $S_a$, and $k_0,k_1,\dots$, killed as soon as $\Psi^{\Gamma(a,\sigma)}(x,y,m,k_m)$ is seen to converge to "false". Any path has $\sigma$-part $p_a$, so it witnesses $x\in A$. If $x\in A$ via $y$, the path $(y,p_a,(\text{least }k_m))$ is $H_a$-computable. So $x\in A\iff U_x$ has a path in $\mathcal C_{\le H_a}$ (and $\iff U_x$ has any path). $\square$

**Lemma 2.3 (limit unions).** For a limit notation $a$ let $\mathcal C_{<a}=\bigcup_{b<_{\mathcal O}a}\mathcal C_{\le H_b}$. Then $\mathrm{Path}(\mathcal C_{<a})$ is $\Sigma^0_1(H_a)$-complete. In particular $\mathrm{Path}(\mathrm{ARITH})$ is $\Sigma^0_1(0^{(\omega)})$-complete.

*Proof.* Upper: $e\in\mathrm{Path}$ iff $\exists b<_{\mathcal O}a$ [$e\in\mathrm{Path}(\mathcal C_{\le H_b})$]; "$b<_{\mathcal O}a$" is c.e. and the bracket is $\Sigma^0_3(H_b)$, decided by $H_{b+3}\le_TH_a$ uniformly. Hardness: let $x\in A$ iff $\Theta^{H_a}(x)\!\downarrow$. A halting computation queries finitely many bits, each a bit of some $H_b$, $b<_{\mathcal O}a$ (via the uniform decomposition of $H_a$). Let $U_x$ consist of: a finite list $b_1..b_r$ of notations with proofs of $b_i<_{\mathcal O}a$ (c.e., finite witnesses), a finite oracle table $\tau$, a halting computation of $\Theta^\tau(x)$, and the interleaved singletons $p_{b_1},\dots,p_{b_r}$; a node is killed when some entry of $\tau$ disagrees with a bit computed by $\Gamma$ from the $p$-parts. Paths exist iff $x\in A$; every path is computable from $\bigoplus p_{b_i}\le_T H_{\max b_i}$, so it lies in $\mathcal C_{<a}$. $\square$

**Lemma 2.4 (hyperarithmetic).** $\mathrm{Path}(\mathrm{HYP})$ is $\Pi^1_1$-complete.

*Proof.* Upper bound: $\exists X\in\mathrm{HYP}\ \theta(X)$ with $\theta$ arithmetical is $\Pi^1_1$ (Kleene; it says $\exists a\in\mathcal O\,\exists i\,[\varphi_i^{H_a}$ is total and $\theta(\varphi_i^{H_a})]$, and "$a\in\mathcal O$", "$Y=H_a$" make this $\Pi^1_1$). Hardness: by the Spector–Gandy theorem every $\Pi^1_1$ set has the form $\{x:\exists X\in\mathrm{HYP}\ \theta(x,X)\}$ with $\theta$ arithmetical. Write $\theta$ in prenex form and let $U_x$ consist of pairs $(X,Y)$ where $Y$ lists Skolem functions for the existential quantifiers of $\theta$ and the node is killed when the matrix fails on an argument tuple already covered. Every path witnesses $\theta(x,X)$; if $X\in\mathrm{HYP}$ witnesses $\theta(x,X)$, the least Skolem functions are computable in a finite jump of $X$, so the path is HYP. $\square$

**Lemma 2.5 (the top).** If $\mathcal C\ni\mathcal O$ (Kleene's $\mathcal O$), or $\mathcal C$ is the second-order part of a $\beta$-model, or $\mathcal C=$ the constructible reals, then $\mathrm{Path}(\mathcal C)=\mathrm{Path}(2^{\mathbb N})$, which is $\Sigma^1_1$-complete.

*Proof.* Kleene basis theorem (a nonempty $\Sigma^1_1$ class has a member $\le_T\mathcal O$); $\beta$-models are $\Sigma^1_1$-correct; Shoenfield absoluteness for $L$. $\Sigma^1_1$-completeness: Kleene. $\square$

## 3. The ladder theorem

**Theorem 2.** The single computable family $e\mapsto\Phi_e$ of systems over $\mathbb Z[z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}]$ has solvability set, with witnesses restricted to $\mathcal R_{\mathcal C}$:

| witness ring | solvability set of $\{\Phi_e\}$ = $\mathrm{H10}(\mathcal R_{\mathcal C})$ up to $\equiv_1$ |
|---|---|
| computable entire functions | $\Sigma^0_3$-complete |
| computable from $0^{(n)}$ | $\Sigma^0_{n+3}$-complete |
| computable from $H_a$, $a\in\mathcal O$ | $\Sigma^0_3(H_a)$-complete (degree $0^{(\alpha+3)}$ for $\alpha=|a|_{\mathcal O}$) |
| arithmetical | $\Sigma^0_1(0^{(\omega)})$-complete |
| $\bigcup_{b<_{\mathcal O}a}$ ($a$ limit) | $\Sigma^0_1(H_a)$-complete |
| hyperarithmetical | $\Pi^1_1$-complete |
| computable from Kleene's $\mathcal O$; constructible; all | $\Sigma^1_1$-complete |

*Proof.* Theorem 1 and Lemmas 2.2–2.5. $\square$

So one family of equations climbs the whole hyperarithmetic hierarchy, jumps to $\Pi^1_1$ at HYP, and lands at $\Sigma^1_1$ as soon as the witnesses may compute $\mathcal O$. Note the inversion at the top: HYP is the union of all the rungs below, yet its problem is $\Pi^1_1$ rather than $\Sigma^0_1$ of anything hyperarithmetical; and $\Pi^1_1$ and $\Sigma^1_1$ are incomparable, so the ladder is not monotone in $m$-degree at its last step although $\mathcal R_{\mathrm{HYP}}\subseteq\mathcal R$.

**Corollary 3 (rungs).** For every computable ordinal $\alpha$ there is a ring of the form $\mathcal R_{\mathcal C}$ whose Hilbert tenth problem is $\equiv_1$ to $\emptyset^{(\alpha+3)}$ (in the $H$-set sense), and for every limit $\lambda$ one that is $\equiv_1\emptyset^{(\lambda+1)}$.

*Weakest step.* Lemma 2.1's uniformity at limit notations (the identification of $H_{3\cdot5^e}$ with the join along $\varphi_e$ up to a uniform Turing equivalence); this is standard but was not rechecked against a written source. Lemma 2.4 relies on the cited Spector–Gandy theorem.

## 4. Open

1. Exact level for coefficient-computable witnesses (between $\Sigma^0_3$-hard and $\Sigma^0_4$).
2. Rungs $\emptyset^{(\alpha+1)},\emptyset^{(\alpha+2)}$ for successor $\alpha$ by a witness restriction of the same kind.
3. Turing ideals $\mathcal C\not\ni\mathcal O$ that are not contained in HYP (e.g. ideals of non-$\beta$ $\omega$-models of $\mathrm{ATR}_0$): $\mathrm{Path}(\mathcal C)$ is a subset of a $\Sigma^1_1$ set; its definability is not determined here.

## References

* [A] HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete (companion package).
* D. Cenzer, J. Remmel, Index sets for $\Pi^0_1$ classes, Ann. Pure Appl. Logic 93 (1998); see also P. Brodhead, D. Cenzer, on c.e. degrees realizable in $\Pi^0_1$ classes.
* R. Gandy, Proof of Mostowski's conjecture, Bull. Acad. Polon. Sci. 8 (1960); C. Spector, Hyperarithmetical quantifiers, Fund. Math. 48 (1960).
* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955).
* J. Shoenfield, The problem of predicativity (1961).
* G. E. Sacks, Higher Recursion Theory, Springer 1990.
