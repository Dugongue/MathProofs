# The coupled-product principle: when Diophantine problems reach Σ¹₁, and when they cannot

Status: written proof, not independently audited.

## 0. Conventions

A *structure* $M$ is a commutative ring with a set $\mathcal L$ of extra constants and unary operations. $\mathrm{H10}(M)$ is the set of finite systems of equations between $\mathcal L$-terms with integer coefficients that have a solution in $M$. A set $X\subseteq M^j$ is *Diophantine* if it is defined by $\exists\bar y\,\bigwedge_i t_i(\bar x,\bar y)=s_i(\bar x,\bar y)$. When $M$ is a domain, finite disjunctions and conjunctions of such formulas are again Diophantine; in general we only use conjunctions.

$\mathrm{IF}=\{e: T_e\text{ has an infinite path}\}$ for a uniformly computable family of trees $T_e\subseteq\mathbb N^{<\mathbb N}$ chosen so that IF is $\Sigma^1_1$-complete (Kleene). $\mathrm{Succ}_{T}(a,b)$ means: $a=\langle\sigma\rangle$, $b=\langle\sigma^\frown j\rangle$ for some $j$, and $\sigma^\frown j\in T$. By DPRM there is one polynomial $U(e,a,b,\bar c)\in\mathbb Z[e,a,b,c_1,\dots,c_m]$ with
$$\mathrm{Succ}_{T_e}(a,b)\iff\exists\bar c\in\mathbb Z^m\ U(e,a,b,\bar c)=0 .$$
Write $P_e(a,b,\bar c)=U(e,a,b,\bar c)$.

**Lemma 0.** If integers $d_1,d_2,\dots$ satisfy $\mathrm{Succ}_{T}(d_k,d_{k+1})$ for all $k\ge1$, then $T$ has an infinite path.
*Proof.* $d_k=\langle\sigma_k\rangle$ with $\sigma_{k+1}$ a one-step extension of $\sigma_k$ and $\sigma_{k+1}\in T$. The union is infinite and each of its initial segments is an initial segment of some $\sigma_k\in T$, hence in $T$ (trees are closed under initial segments). $\square$

So no root condition is ever needed.

## 1. The abstract principle

**Definition 1.** A *sequence coding* in $M$ is a Diophantine set $S\subseteq M$, a map $\delta:S\to\mathbb Z^{\mathbb N}$, and a computable assignment $P\mapsto\Theta_P$ from polynomials $P\in\mathbb Z[a,b,c_1,\dots,c_m]$ to Diophantine formulas $\Theta_P(y,x_1,\dots,x_m)$ such that:

* (sound) if $y,x_i\in S$ and $M\models\Theta_P(y,\bar x)$, then $P(\delta(y)_k,\delta(y)_{k+1},\delta(x_1)_k,\dots,\delta(x_m)_k)=0$ for all $k$;
* (complete) if $d,c_1,\dots,c_m\in\mathbb Z^{\mathbb N}$ satisfy $P(d_k,d_{k+1},c_1(k),\dots,c_m(k))=0$ for all $k$, then there are $y,x_i\in S$ with $\delta(y)=d$, $\delta(x_i)=c_i$ and $M\models\Theta_P(y,\bar x)$.

**Theorem A.** If $M$ has a sequence coding, then $\mathrm{H10}(M)$ is $\Sigma^1_1$-hard. If moreover $M$ has a $\Sigma^1_1$ presentation (elements coded by reals, with an arithmetical set of codes and arithmetical graphs of the operations and of equality), then $\mathrm{H10}(M)$ is $\Sigma^1_1$-complete.

*Proof.* Map $e$ to the system $\exists y,\bar x\ [y\in S\wedge\bigwedge_ix_i\in S\wedge\Theta_{P_e}(y,\bar x)]$. Soundness and Lemma 0 give a path from a solution. From a path $\alpha$, take $d_k=\langle\alpha\restriction k\rangle$ and DPRM witnesses $c(k)$; completeness gives a solution. The upper bound is "there is a real coding a solution", with an arithmetical matrix. $\square$

**Theorem B (product form).** Suppose $M$ has ring homomorphisms $\rho_k:M\to A_k$ ($k\in\mathbb N$) into rings of characteristic $0$, and:

1. (vanishing) $J=\bigcap_k\ker\rho_k$ is Diophantine;
2. (integrality) there is a Diophantine $Z\subseteq M$ with $\rho_k(x)\in\mathbb Z$ for all $x\in Z$ and all $k$, such that every $d\in\mathbb Z^{\mathbb N}$ equals $(\rho_k(x))_k$ for some $x\in Z$;
3. (shift) there is a Diophantine relation $\mathrm{Sh}(x,y)$ such that for $x,y\in Z$, $\mathrm{Sh}(x,y)$ implies $\rho_k(y)=\rho_{k+1}(x)$ for all $k$, and for every $x\in Z$ there is $y\in Z$ with $\mathrm{Sh}(x,y)$.

Then $M$ has a sequence coding with $S=Z$, $\delta(x)=(\rho_k(x))_k$, and $\Theta_P(y,\bar x)=\exists y'\,[y'\in Z\wedge\mathrm{Sh}(y,y')\wedge P(y,y',\bar x)\in J]$. Hence $\mathrm{H10}(M)$ is $\Sigma^1_1$-hard.

*Proof.* Sound: $\rho_k(P(y,y',\bar x))=P(\rho_k y,\rho_{k+1}y,\rho_k\bar x)=0$ since $\rho_k$ is a ring homomorphism. Complete: realise $d$ and the $c_i$ by (2), get $y'$ by (3); then every $\rho_k(P(y,y',\bar x))$ vanishes, so $P(y,y',\bar x)\in J$. $\square$

### Instances

| Structure | $\rho_k$ / coding | Integrality | Shift | Source |
|---|---|---|---|---|
| $\mathcal O(\mathbb C^2)$ with $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$ | restriction to the line $z_2=k$ | integer constants on lines (Picard; $(z-c)\mid e^{2\pi iz}-1$) | through a function constant on vertical lines, at $(k,k)$ and $(k+1,k)$ | companion package, Thm 1; see below |
| $\mathcal O(\mathbb C_p^2)$ with $s(z_j)$ | restriction to $z_2=p^{-k}$ | Pell rigidity (Garcia-Fritz–Pasten, Lipshitz–Pheidas) | as above with $z_1\mapsto z_1/p$ | companion package, Thm 2 |
| $\mathcal O(\mathbb C^2)$ with Kronecker-tilted exponentials | via the definable slope | as above | as above | package KroneckerCoupledLinesOverEntireFunctions |
| $(\mathbb Z^{\mathbb N},+,\cdot,\sigma)$, $\sigma$ the left shift | projections | $Z=$ everything | $y=\sigma x$ | elementary |
| $W(\mathbb Z)$ with $V_2$; $W_{p^\infty}(\mathbb Z)$ with $V$ | Theorem A only: $\delta_k=(y_{2^k}-y_{2^{k-1}})/2^k$ is not a ring homomorphism | free, by Dwork's congruence | $F_2$ (definable from $V_2$) | package DiophantineProblemsOverWittVectors |

*Checking the first row against Theorem B (index set $\mathbb N$).* Write $s_2=e^{2\pi iz_2}-1$. (2): $Z$ = functions that are integer constants on every line $z_2=n$, $n\in\mathbb Z$ (Lemma 3.1 of the companion package); every $d$ is realised by interpolation, with value $0$ on negative lines. (1): $x\in J$ iff $\exists T_1,\dots,T_4\in Z$: $(z_2+1+\sum T_i^2)\,x\in(s_2)$. Indeed, on lines $k\ge0$ the first factor is a constant $\ge1$, so $x$ vanishes there. Conversely, if $x$ vanishes on the lines $k\ge0$, choose $T_i$ with $\sum T_i^2=-k-1$ on the lines $k<0$ (Lagrange), and then the product vanishes on every line. (3): $\mathrm{Sh}(x,y)$: $\exists G$ [$G$ is an integer constant on every vertical line $z_1=m$ $\wedge$ $x-G\in(s_2,z_1-z_2)$ $\wedge$ $y-G\in(s_2,z_1-z_2-1)$]. At $(k,k)$ this gives $x_k=g_k$, and at $(k+1,k)$ it gives $y_k=g_{k+1}=x_{k+1}$. For completeness take $g_m=x_m$.

*$\mathbb Z^{\mathbb N}$.* Without the shift, $\mathrm{H10}(\mathbb Z^{\mathbb N},+,\cdot)=\mathrm{H10}(\mathbb Z)$: use the diagonal embedding and the first projection. With the shift, Theorem B applies with $J=\{0\}$, and the space is a $\Sigma^1_1$ presentation. So $\mathrm{H10}(\mathbb Z^{\mathbb N},+,\cdot,\sigma)$ is $\Sigma^1_1$-complete. This is elementary. We did not find it stated, and we expect it to be folklore in the form "existential second-order arithmetic over sequences".

## 2. The cap: saturated or compact factors

The principle needs factors in which an unbounded discrete set (the integers) is Diophantine. If instead every factor is saturated or compact, a single coupling by a shift cannot go beyond $\Pi^0_1$.

**Theorem C.** Let $A$ be a ring with finitely many constants, and suppose that (i) $A$ is $\aleph_1$-saturated, or $A$ is a compact Hausdorff topological ring, and (ii) the existential theory of $A$ in its language with integer coefficients is decidable. Let $A^{\mathbb N}$ carry the coordinatewise ring operations, the diagonal constants and the left shift $\sigma$. Then $\mathrm{H10}(A^{\mathbb N},+,\cdot,\sigma)\in\Pi^0_1$.

*Proof.* A system in unknown sequences $X^{(1)},\dots,X^{(m)}$ is, coordinatewise, a quantifier-free conjunction of equations $\varphi(\bar x_k,\bar x_{k+1},\dots,\bar x_{k+r})$ required at every $k\ge0$, where $\bar x_k\in A^m$ and $r$ is the largest power of $\sigma$ occurring. For $K\in\mathbb N$ let $\chi_K$ be the existential sentence $\exists\bar x_0\dots\bar x_{K+r}\bigwedge_{k\le K}\varphi(\bar x_k,\dots,\bar x_{k+r})$.

The system is solvable iff every $\chi_K$ holds in $A$. "Only if" is clear. For "if": in the compact case the sets $C_K\subseteq(A^m)^{\mathbb N}$ of sequences satisfying the first $K$ constraints are closed, nonempty and decreasing, so their intersection is nonempty. In the saturated case, realise the sequence step by step. The set of formulas $\{\exists\bar x_1\dots\bar x_{K+r}\bigwedge_{k\le K}\varphi:K\in\mathbb N\}$ in the free variable $\bar x_0$ is countable and finitely satisfiable, so by $\aleph_1$-saturation some $\bar a_0$ realises it. Repeat over the finitely many parameters $\bar a_0,\dots,\bar a_j$ already chosen.

Each $\chi_K$ is decidable by (ii), uniformly in $K$, so solvability is $\forall K$ (decidable), i.e. $\Pi^0_1$. $\square$

**Instances of Theorem C.** $A=\mathbb C$ ($\mathrm{ACF}_0$ is uncountably categorical, so $\mathbb C$ is saturated; existential theory decidable): $\mathrm{H10}(\mathbb C^{\mathbb N},\sigma)\in\Pi^0_1$. $A=\mathbb Z_p$ (compact; Ax–Kochen, Ershov): $\mathrm{H10}(\mathbb Z_p^{\mathbb N},\sigma)\in\Pi^0_1$. The Witt-vector version (any finite set of $F_m,V_m$ over $\mathbb Z_p$) is Theorem 4 of the Witt package.

**Proposition D (finite factors).** For a finite field $\mathbb F_q$, $\mathrm{H10}(\mathbb F_q^{\mathbb N},+,\cdot,\sigma)$ is decidable.
*Proof.* With the notation above, the system defines a one-sided subshift of finite type on the finite alphabet $\mathbb F_q^m$, with windows of length $r+1$. It is nonempty iff the finite graph whose vertices are the allowed windows of length $r$, with an edge when two windows overlap in an allowed window of length $r+1$, has an infinite path. That holds iff some cycle is reachable, which is decidable. $\square$

**Proposition E (saturation is needed).** For $A=\mathbb R$, which is not $\aleph_1$-saturated, the system
$$\sigma z=z+1,\quad \sigma x=x,\quad x-z=y^2$$
(unknown sequences $x,y,z$) has every finite stage $\chi_K$ solvable and no solution: it forces $z_k=z_0+k$, $x_k=x_0$ and $x_0-z_0-k=y_k^2\ge0$ for all $k$. So the proof of Theorem C fails for $\mathbb R$. We do not know the complexity of $\mathrm{H10}(\mathbb R^{\mathbb N},\sigma)$.

**Summary of the dichotomy.** Products coupled by a shift: finite factors give decidability; compact or saturated factors with decidable existential theory give $\Pi^0_1$; factors in which $\mathbb Z$ is Diophantine give $\Sigma^1_1$-completeness. The two-variable entire-function rings and $W(\mathbb Z)$ are in the third class; $W(\mathbb Z_p)$ and $\mathbb C^{\mathbb N}$ are in the second.

## 3. Ordinal ranks of unsolvable instances

The complement $U$ of a $\Sigma^1_1$-complete $\mathrm{H10}(M)$ is $\Pi^1_1$-complete. A $\Pi^1_1$-norm $\varphi$ on $U$ assigns ordinals to unsolvable instances, with the relations $\le^*_\varphi,<^*_\varphi$ in $\Pi^1_1$:
$$x\le^*_\varphi y\iff x\in U\wedge(y\notin U\vee\varphi(x)\le\varphi(y)),\qquad x<^*_\varphi y\iff x\in U\wedge(y\notin U\vee\varphi(x)<\varphi(y)).$$
Kleene–Brouwer and well-founded-tree ranks pulled back along a reduction are examples.

**Proposition O.** Let $M$ be any of the structures of Theorem A, $e\mapsto\Psi_e$ the reduction of Theorem A built with the single DPRM polynomial $U(e,\cdot)$, and $\varphi$ any $\Pi^1_1$-norm on $U$. The instances $\Psi_e$ all have the same shape: the same unknowns, the same monomials and the same degree, and they differ only in one integer coefficient $e$. Nevertheless, for every unsolvable instance $\Psi^0$ (of any shape) there is $e$ with $\Psi_e$ unsolvable and $\varphi(\Psi_e)>\varphi(\Psi^0)$. So one fixed-shape family is cofinal in the ranks of all unsolvable instances, and no invariant of shape (degree, number of unknowns, number of equations) bounds the rank.

*Proof.* Suppose $\varphi(\Psi_e)\le\varphi(\Psi^0)$ for every $e$ with $\Psi_e\in U$. Then
$$\{e:\Psi_e\in U\}=\{e:\neg(\Psi^0<^*_\varphi\Psi_e)\},$$
because for $\Psi_e\notin U$ the right side fails ($\Psi^0\in U$). The right side is $\Sigma^1_1$, and the left side is $\Pi^1_1$, so it is $\Delta^1_1$. But the left side is the set of $e$ with $T_e$ well-founded, which is $\Pi^1_1$-complete. Contradiction. $\square$

So the question of whether the rank tracks a geometric invariant is answered negatively for shape invariants. Any rank attached through a reduction also depends on the reduction: replacing $T_e$ by a tree of strictly larger rank with the same paths changes the ranks and leaves solvability alone. An intrinsic, coding-free rank on unsolvable Diophantine instances is not known to us.

## References

* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955); M. Souslin; the Suslin–Kleene theorem.
* Y. N. Moschovakis, Descriptive Set Theory, Ch. 4 ($\Pi^1_1$-norms).
* M. Davis, H. Putnam, J. Robinson (1961); Y. Matiyasevich (1970).
* J. Ax, S. Kochen (1965); Yu. Ershov (1965): decidability of $\mathbb Q_p$, $\mathbb Z_p$.
* D. Lind, B. Marcus, An Introduction to Symbolic Dynamics and Coding (subshifts of finite type).
* N. Garcia-Fritz, H. Pasten, arXiv 1411.7109; L. Lipshitz, T. Pheidas, J. Symbolic Logic 60 (1995).
* Companion packages: AnalyticCompletenessOfDiophantineProblemsInTwoVariables, KroneckerCoupledLinesOverEntireFunctions, DiophantineProblemsOverWittVectors (same repository).
