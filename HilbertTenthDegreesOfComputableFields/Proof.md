# Post's problem for Hilbert's tenth problem: the degrees of H10 over computable fields

Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed (see the Audit section of README.md).

## 0. Conventions

* For a ring $R$, $\mathrm{H10}(R)$ is the set of finite systems of polynomial equations with integer coefficients (no parameters) that have a solution in $R$. It is an isomorphism invariant of $R$.
* A *computable ring* is a ring with domain $\omega$ whose operations are computable. A ring is *computably presentable* if it is isomorphic to a computable ring. For a computable ring, $\mathrm{H10}(R)$ is computably enumerable (search for solutions).
* Reducibilities: $\le_1,\le_m$, $\le_d$ (disjunctive), $\le_{c}$ (conjunctive), $\le_{ptt}$ (positive truth-table), $\le_{tt}$, $\le_T$.
* $\mathrm{PB}(A)$ is the set of (codes of) positive Boolean formulas, built from the atoms $a_k$ ($k\in\omega$) and the constants $\top,\bot$ with $\wedge,\vee$, that are true when $a_k$ is read as "$k\in A$". Then $B\le_{ptt}A$ iff $B\le_m\mathrm{PB}(A)$; and $A\equiv_{ptt}B$ implies $\mathrm{PB}(A)\equiv_m\mathrm{PB}(B)$ (substitute formulas into formulas). $\mathrm{PB}(A)$ is a cylinder (pad with $\wedge\top$).
* $\ell_j$ is the $j$-th prime ($\ell_0=2$). A *Steinitz number* is a formal product $N=\prod_\ell \ell^{e_\ell}$, $e_\ell\in\{0,1,\dots,\infty\}$; $\mathrm{Div}(N)=\{n\ge1: n\mid N\}$. $N$ is infinite if $\mathrm{Div}(N)$ is infinite.
* For a prime $p$ and a Steinitz number $N$, $\mathbb F_p^{(N)}=\bigcup_{n\mid N}\mathbb F_{p^n}\subseteq\overline{\mathbb F}_p$. Every algebraic extension of $\mathbb F_p$ is one of these, and $\mathbb F_p^{(N)}\cong\mathbb F_p^{(N')}$ iff $N=N'$.

## 1. Two closure properties of H10 over integral domains

**Lemma 1.1.** Let $R$ be a computable integral domain. Then
(a) $\mathrm{PB}(\mathrm{H10}(R))\le_m\mathrm{H10}(R)$; hence $\mathrm{H10}(R)\equiv_m\mathrm{PB}(\mathrm{H10}(R))$;
(b) $\mathrm{H10}(R)$ is a cylinder, so every set $m$-reducible to it is $1$-reducible to it;
(c) for computable integral domains $R,S$: $\mathrm{H10}(R)\le_m\mathrm{H10}(S)\iff\mathrm{H10}(R)\le_{ptt}\mathrm{H10}(S)\iff\mathrm{H10}(R)\le_1\mathrm{H10}(S)$.

*Proof.* (a) $\top\mapsto\{0=0\}$, $\bot\mapsto\{1=0\}$ ($1\neq0$ in a domain). For $\wedge$, rename the variables of the two systems apart and take the union. For $\vee$, rename apart and take all products: $\{f\cdot g=0: f\in\Phi,\ g\in\Psi\}$. If $\Phi(x)$ holds then every product vanishes. Conversely, if all products vanish at $(x,y)$ and some $f(x)\ne0$, then $g(y)=0$ for all $g\in\Psi$, because $R$ has no zero divisors. Translate formulas recursively. (b) $\langle\Phi,n\rangle\mapsto\Phi\cup\{y_1=0,\dots,y_n=0\}$ with fresh variables is a computable injection with $\Phi\in\mathrm{H10}\iff\langle\Phi,n\rangle\mapsto$ yes, so $\mathrm{H10}(R)\equiv_1\mathrm{H10}(R)\times\omega$; a set $m$-reducible to a cylinder is $1$-reducible to it (Rogers, Thm 8-VI / Soare II.4). (c) from (a) and (b). $\square$

So for H10 over computable domains the $1$-, $m$- and $ptt$-degrees carry the same information. This is the exact form of the "Myhill collapse" for this class of problems: two $m$-equivalent such problems are computably isomorphic (Myhill), and $m$-equivalence is $ptt$-equivalence.

## 2. Algebraic extensions of finite fields

**Theorem 2.1.** Fix a prime $p$. There is a computable map $\varphi\mapsto(n_1,\dots,n_r)$ from systems to finite lists of positive integers such that for **every infinite** Steinitz number $N$:
$$\varphi\in\mathrm{H10}(\mathbb F_p^{(N)})\iff n_i\mid N\ \text{for some } i.$$
Also $\mathrm{Div}(N)\le_1\mathrm{H10}(\mathbb F_p^{(N)})$. Hence $\mathrm{H10}(\mathbb F_p^{(N)})\le_d\mathrm{Div}(N)$, $\mathrm{H10}(\mathbb F_p^{(N)})\equiv_{ptt}\mathrm{Div}(N)$ and $\mathrm{H10}(\mathbb F_p^{(N)})\equiv_1\mathrm{PB}(\mathrm{Div}(N))$, all uniformly in $N$.

*Proof.* Lower bound: let $g_n\in\mathbb Z[x]$ be the least (in a fixed enumeration) monic polynomial whose reduction mod $p$ is irreducible of degree $n$ over $\mathbb F_p$. Then $g_n$ has a root in $\mathbb F_p^{(N)}$ iff $\mathbb F_{p^n}\subseteq\mathbb F_p^{(N)}$ iff $n\mid N$. The map $n\mapsto\{g_n(x)=0\}$ is injective.

Upper bound. Let $V$ be the affine $\mathbb F_p$-scheme defined by $\varphi$ mod $p$. As in AlgebraicFieldsHilbertTenthSpectrum §3, let $\mathcal C$ be the smallest set of closed subvarieties of $V_{\overline{\mathbb F}_p}$ containing $V_{\mathrm{red}}$ and closed under taking irreducible components and intersecting finitely many irreducible components of a member. It is finite, stable under the Frobenius $\sigma$, all its members are defined over some $\mathbb F_{p^m}$, and it is computable from $\varphi$ (effective primary decomposition and absolute factorisation over finite fields). For irreducible $Z\in\mathcal C$ let $d_Z$ be the length of its $\sigma$-orbit.

*Claim 1.* For every algebraic extension $F$ of $\mathbb F_p$: if $V(F)\ne\emptyset$ then some irreducible $Z\in\mathcal C$ is $G_F$-stable. The proof of AlgebraicFieldsHilbertTenthSpectrum §3, (A)⇒(C), uses only that $\mathcal C$ is Galois-stable and that the point is Galois-fixed, so it applies verbatim: start from a component $C\ni P$, intersect its $G_F$-conjugates, and descend in dimension.

*Claim 2.* If $Z\in\mathcal C$ is irreducible and $G_F$-stable then $Z$ is defined over $F$ (perfect field, Galois descent of closed subsets) and geometrically irreducible.

*Claim 3 (Lang–Weil).* A geometrically irreducible affine variety $Z\subseteq\mathbb A^M$ over $\mathbb F_q$ of dimension $r$ and degree $\delta$ satisfies $|\#Z(\mathbb F_q)-q^r|\le(\delta-1)(\delta-2)q^{r-1/2}+C(\delta,M)q^{r-1}$ with $C$ computable (Lang–Weil 1954; an explicit constant is in Cafure–Matera, Finite Fields Appl. 2006). Hence $Z(\mathbb F_q)\ne\emptyset$ once $q>q_0(\delta,M)$, with $q_0$ computable. (For $r=0$, $Z$ is a single $\mathbb F_q$-rational point.)

Let $n_0$ be computable with $p^{n_0}>q_0$ for all members of $\mathcal C$. For $n\ge n_0$, $G_{\mathbb F_{p^n}}$ is generated by $\sigma^n$, so Claims 1–3 give
$$V(\mathbb F_{p^n})\ne\emptyset\iff\exists\,\text{irreducible }Z\in\mathcal C:\ d_Z\mid n .$$
For $n<n_0$, whether $V(\mathbb F_{p^n})\neq\emptyset$ is decided by finite search. Output the list consisting of the $n<n_0$ with $V(\mathbb F_{p^n})\ne\emptyset$ and the numbers $d_Z$.

Correctness. $\mathbb F_p^{(N)}$ is the directed union of the $\mathbb F_{p^n}$, $n\mid N$, and a solution has finitely many coordinates, so $V(\mathbb F_p^{(N)})\ne\emptyset$ iff $V(\mathbb F_{p^n})\neq\emptyset$ for some $n\mid N$. If such an $n$ is $<n_0$, it is on the list. If $n\ge n_0$, some $d_Z\mid n\mid N$. Conversely, if $d_Z\mid N$, then $N/d_Z$ is an infinite Steinitz number, so it has a divisor $m$ with $d_Zm\ge n_0$; then $n=d_Zm\mid N$ and $V(\mathbb F_{p^n})\ne\emptyset$.

The equivalences: $\le_d$ gives $\le_{ptt}$; with the lower bound, $\equiv_{ptt}$; then Lemma 1.1 gives $\mathrm{H10}\equiv_m\mathrm{PB}(\mathrm{H10})\equiv_m\mathrm{PB}(\mathrm{Div}(N))$, and both sides are cylinders. $\square$

Remark. Finite $N$ (finite fields) are excluded only because of the last step; for them H10 is decidable.

**Theorem 2.2 (realisation).** For $A\subseteq\omega$ put $N_A=\prod_{k\in A}\ell_{2k}\cdot\prod_{k\in\omega}\ell_{2k+1}$ and $K_A=\mathbb F_p^{(N_A)}$. Then
$$\mathrm{H10}(K_A)\equiv_{ptt}A,\qquad \mathrm{H10}(K_A)\equiv_1\mathrm{PB}(A),\qquad A\le_1\mathrm{H10}(K_A),$$
and if $A$ is c.e., $K_A$ is computably presentable, uniformly in a c.e. index of $A$.

*Proof.* $N_A$ is infinite and squarefree. $\mathrm{Div}(N_A)$ is the set of squarefree $n$ such that $k\in A$ whenever $\ell_{2k}\mid n$; this is a conjunctive reduction to $A$, and $k\mapsto\ell_{2k}$ is a $1$-reduction of $A$ to $\mathrm{Div}(N_A)$. So $\mathrm{Div}(N_A)\equiv_{ptt}A$ and Theorem 2.1 applies.

Presentation. Fix a computable presentation of $\overline{\mathbb F}_p$ in which the degree $\deg x=[\mathbb F_p(x):\mathbb F_p]$ is computable (for instance the union of an explicit tower $\mathbb F_{p^{n!}}$ with computable embeddings). Then $K_A=\{x:\deg x\in\mathrm{Div}(N_A)\}$ is a c.e. subfield when $A$ is c.e. Enumerate it without repetition as $c_0,c_1,\dots$ (it is infinite) and define $i\oplus j$ = the index of $c_i+c_j$ and $i\otimes j$ = the index of $c_ic_j$. Both searches terminate because $K_A$ is a field. This is a computable field isomorphic to $K_A$. $\square$

Audit addition (2026-12-07): the Galois data of $K_A$. $K_A$ is perfect of characteristic $p$ and algebraic over $\mathbb F_p$. Since $N_A$ is squarefree, $\mathrm{Gal}(\overline{\mathbb F}_p/K_A)\cong\prod_\ell\ell^{e_\ell}\mathbb Z_\ell\cong\prod_\ell\mathbb Z_\ell=\widehat{\mathbb Z}$; every infinite algebraic extension of $\mathbb F_p$ is PAC (Fried–Jarden, Cor. 11.2.4). So $K_A$ is **pseudo-finite** (perfect, PAC, one extension of each degree), hence bounded, and $\mathrm{Th}(K_A)$ is supersimple of SU-rank 1. The set $A$ is carried by the algebraic part, i.e. by the Steinitz number $N_A$. By Ax, $\mathrm{Th}(K_A)$ is determined by $p$ and $N_A$ and is decidable relative to $\mathrm{Div}(N_A)$; so the full first-order theory, not only H10, has the degree of $A$. This does not conflict with Ax's theorem, which is about the common theory of all (pseudo-)finite fields.

## 3. The spectrum of degrees

**Theorem 3.1.** Let $\mathfrak F$ be the class of computable fields.
(a) $\{\deg_T\mathrm{H10}(K):K\in\mathfrak F\}$ is exactly the set of c.e. Turing degrees, and the same holds for $tt$-degrees.
(b) $\{\deg_1\mathrm{H10}(K):K\in\mathfrak F\}=\{\deg_1\mathrm{PB}(A):A\ \text{c.e.}\}$, and $\deg_{ptt}A\mapsto\deg_1\mathrm{PB}(A)$ is an order isomorphism from the c.e. $ptt$-degrees onto this set (with $\le_1=\le_m$ on it).
(c) For each prime $p$ every one of these degrees is already realised by an algebraic extension of $\mathbb F_p$, and (Theorem 4.1) by an algebraic PAC field of characteristic $0$.

*Proof.* $\mathrm{H10}(K)$ is c.e. for $K\in\mathfrak F$. By Lemma 1.1, $\mathrm{H10}(K)\equiv_1\mathrm{PB}(\mathrm{H10}(K))$. Conversely, for c.e. $A$, Theorem 2.2 gives a computable field with $\mathrm{H10}\equiv_{ptt}A$, hence $\equiv_T$ and $\equiv_{tt}$, and $\equiv_1\mathrm{PB}(A)$. For the order isomorphism: $A\le_{ptt}B$ iff $\mathrm{PB}(A)\le_m\mathrm{PB}(B)$. $\square$

**Corollary 3.2 (Post's problem for H10).** There are computable fields $K$ with $\mathrm{H10}(K)$ undecidable and not Turing complete; there are computable fields $K_1,K_2$ with Turing-incomparable H10 (Friedberg–Muchnik), with H10 forming a minimal pair (Lachlan–Yates), with low H10, and so on: every configuration of c.e. Turing degrees occurs. In particular "undecidable" does not imply "computably isomorphic to the halting set" for H10 over computable fields, while it does for every problem in the table of the companion package MyhillCollapseForDiophantineProblems.

**Corollary 3.3.** A computable field $K$ whose H10 is undecidable but not Turing complete has no Diophantine model of $(\mathbb Z,+,\cdot)$ (a positive-existential interpretation with parameter-free formulas): such a model would give $\mathrm{H10}(\mathbb Z)\le_m\mathrm{H10}(K)$, so $\mathrm{H10}(K)$ would be $1$-complete. (Immediate; recorded because it separates "undecidable" from "interprets arithmetic" by a degree argument.)

Audit addition (2026-12-07). (i) For the fields of Theorems 2.2 and 4.1, which are algebraic over the prime field, parameters do not help: algebraic parameters are eliminated from existential formulas over a field by a fixed formula (package DiophantineInterpretabilityBetweenRings, Theorem 2.2, re-derived in the audit), so these fields have no Diophantine model of $\mathbb Z$ even with parameters when H10 is incomplete. (ii) For the characteristic-$p$ fields $K_A$ the statement holds for first-order interpretations with parameters and for every $A$, including $A$ complete: $K_A$ is pseudo-finite, its theory is simple, and $\mathrm{Th}(\mathbb Z)$ has the strict order property. (iii) For general (non-algebraic) computable fields the corollary must stay parameter-free: $\mathbb Q^{rc}(t)$ ($\mathbb Q^{rc}$ the real algebraic numbers) is computable with decidable parameter-free H10, while $\mathbb Z$ is Diophantine in it with the parameter $t$ (Denef).

Audit addition (2026-12-07): computable pseudo-finite field with 1-complete H10. Taking $A=K$ (the halting set) in Theorem 2.2 gives a computable pseudo-finite field of characteristic $p$ with $\mathrm{H10}$ $1$-complete (computably isomorphic to $\mathrm{H10}(\mathbb Z)$), every bounded-shape fragment decidable (only finitely many Steinitz divisors below the Lang–Weil threshold of the shape are queried), and no first-order interpretation of $\mathbb Z$ with parameters. This answers, in positive characteristic, question Q1 of the package GaloisSourcesOfUndecidability. The characteristic-$0$ version remains open.

## 4. Characteristic 0: PAC algebraic fields

**Theorem 4.1.** There is a computable PAC subfield $T\subseteq\overline{\mathbb Q}$ with decidable root set, and cyclic number fields $Q_e$ of distinct prime degrees $\ell_e$ ($e\in\omega$, computable from $e$), such that for every $A\subseteq\omega$ the field $K_A=T\cdot Q_A$, $Q_A=\prod_{e\in A}Q_e$, satisfies:
$$K_A\ \text{is PAC},\qquad A\le_1\mathrm{H10}(K_A),\qquad \mathrm{H10}(K_A)\le_{ptt}A .$$
If $A$ is c.e., $K_A$ is computably presentable, uniformly. Hence every c.e. $ptt$-degree, and every c.e. Turing degree, is the degree of H10 of a computable PAC algebraic field of characteristic $0$.

*Construction of $T$.* Run the construction of Theorem 4 of the package AlgebraicFieldsHilbertTenthSpectrum with $D=\emptyset$ (number fields $\mathbb Q=K_0\subseteq K_1\subseteq\cdots$, finite forbidden sets $R_s$, invariant "no $g\in R_s$ has a root in $K_s$", point steps and decision steps unchanged), but replace the coding step for $e$ by: choose a prime $\ell_e$ larger than all earlier $\ell$'s and than $[K_s:\mathbb Q]$; let $r_e$ be the least prime $\equiv1\bmod\ell_e$; let $Q_e$ be the subfield of degree $\ell_e$ of $\mathbb Q(\zeta_{r_e})$ and $g_e$ the minimal polynomial of its Gaussian period; put $g_e$ into $R$. Since $\ell_e\nmid[K_s:\mathbb Q]$ and $Q_e$ is Galois, $g_e$ has no root in $K_s$, so the invariant holds. $T=\bigcup_sK_s$ is PAC by the plane-curve criterion exactly as in that proof, every $g$ is decided at its decision step so $\mathrm{Root}(T)$ is decidable, and $Q_e\not\subseteq T$ for every $e$.

*Step 1: $T\cap N$ is computable for every finite Galois $N/\mathbb Q$.* A subfield $E\subseteq N$ embeds in $T$ iff the minimal polynomial of a primitive element of $E$ is in $\mathrm{Root}(T)$; every such $E$ is conjugate into $T\cap N$ (because $N$ is Galois), so $T\cap N$ has the maximal degree among them. Compute that degree, then enumerate $K_s\cap N$ until it reaches it.

*Step 2: the Galois structure of $TQ_G$.* $[Q_e:\mathbb Q]$ is prime and $Q_e\not\subseteq T$, so $Q_e\cap T=\mathbb Q$ and $TQ_e/T$ is cyclic of degree $\ell_e$. For finite $G$, $TQ_G/T$ is Galois with group embedded in $\prod_{e\in G}\mathbb Z/\ell_e$ and of degree divisible by each $\ell_e$, so it is cyclic of order $L_G=\prod_{e\in G}\ell_e$. Its intermediate fields are exactly $TQ_H$, $H\subseteq G$, with $[TQ_H:T]=L_H$.

*Step 3: membership.* If $\beta\in K_A$ then $\beta\in TQ_G$ for a finite $G\subseteq A$, so $T(\beta)=TQ_H$ with $H\subseteq G$ and $L_H=[T(\beta):T]\le\deg\beta$. Thus
$$\beta\in K_A\iff\exists H\subseteq B_\beta:\ H\subseteq A\ \wedge\ \beta\in TQ_H,\qquad B_\beta=\{e:\ell_e\le\deg\beta\}. \tag{$*$}$$
Whether $\beta\in TQ_H$ is decidable: take $N$ finite Galois containing $\beta$ and $Q_H$. Since $N/(T\cap N)$ is Galois and $T\cap N$ is the intersection, $T$ and $N$ are linearly disjoint over $T\cap N$, and $L\mapsto L\cap N$ is a bijection from fields $T\subseteq L\subseteq TN$ to fields $T\cap N\subseteq E\subseteq N$, inverse $E\mapsto TE$. Hence $TQ_H\cap N=(T\cap N)Q_H$, computable by Step 1.

*Step 4: the reductions.* $e\mapsto\{g_e(x)=0\}$: $g_e$ has a root in $K_A$ iff $Q_e\subseteq K_A$ iff $TQ_e\subseteq TQ_G$ for some finite $G\subseteq A$ iff $\ell_e\mid L_G$ for such $G$ iff $e\in A$. This is a $1$-reduction $A\le_1\mathrm{H10}(K_A)$.
Upper bound: let $\varphi$ define $V$, and let $\mathcal C$, $M$ be as in AlgebraicFieldsHilbertTenthSpectrum §3. For a PAC field $F$ of characteristic $0$, $V(F)\ne\emptyset$ iff some irreducible $Z\in\mathcal C$ is stable under $\mathrm{Gal}(M/M\cap F)$ (that package, Claim and "(C$_K$)⇒(B)"). Stability is monotone in $F$. Let $\gamma$ be a primitive element of $M\cap K_A$; by $(*)$, $M\cap K_A\subseteq TQ_{A\cap B_M}$ with $B_M=\{e:\ell_e\le[M:\mathbb Q]\}$. Hence
$$V(K_A)\ne\emptyset\iff\bigvee_{H\subseteq B_M}\Big[\bigwedge_{e\in H}(e\in A)\ \wedge\ \exists Z\in\mathcal C\ \text{stable under}\ \mathrm{Gal}(M/M\cap TQ_H)\Big].$$
The second conjunct is decidable from $H$ (Step 3), so this is a positive truth-table reduction to $A$.
PAC: algebraic extensions of PAC fields are PAC (Fried–Jarden, *Field Arithmetic*, Cor. 11.2.5).
Presentation: by $(*)$ and Step 3, $K_A$ is a c.e. subset of $\overline{\mathbb Q}$ when $A$ is c.e.; enumerate and present as in Theorem 2.2. $\square$

Audit addition (2026-12-07): the Galois data of $T$ and $K_A$. Characteristic $0$, perfect, algebraic over $\mathbb Q$; PAC by the plane-curve criterion (Fried–Jarden, Thm. 11.2.3) applied to the construction, with the point steps made possible by Hilbert irreducibility over the finite Galois extension that splits the forbidden polynomials (Fried–Jarden, Cor. 12.2.3); absolute Galois group projective (as for every PAC field), not otherwise controlled. Neither $T$ nor $K_A$ is bounded: $TQ_e/T$ are infinitely many cyclic extensions of distinct prime degrees, and the construction does not limit the number of extensions of a given degree; for $e\notin A$, $K_AQ_e/K_A$ is cyclic of degree $\ell_e$. The non-decidability enters only through which $Q_e$ ($e\in A$) are adjoined; $\mathrm{Root}(T)$ is decidable. Unbounded PAC fields have non-simple theories (Chatzidakis 1999), so the simplicity argument used for pseudo-finite fields is not available here. The upper bound $\mathrm{H10}(K_A)\le_{ptt}A$ was re-derived in the audit, including the linear-disjointness step $TQ_H\cap N=(T\cap N)Q_H$.

## 5. Comparison: subrings of Q, rings of integers, number fields

**Proposition 5.1 (assuming Bhargava–Burungale, arXiv 2611.16130).** For every set $S$ of primes, $\mathbb Z$ is Diophantine in $R_S=\mathbb Z[S^{-1}]$, uniformly. Hence $\mathrm{H10}(\mathbb Z)\le_1\mathrm{H10}(R_S)$, and every computably presentable subring of $\mathbb Q$ has $1$-complete H10.

*Proof.* Let $\mathbb Z=\{x\in\mathbb Q:\exists y\in\mathbb Q^m\,F(x,y)=0\}$. For $x\in R_S$ put $\Phi(x)$: $\exists u_j,a_{j1},\dots,a_{j4}\in R_S$ with $F(x,u_1/v_1,\dots,u_m/v_m)\prod_jv_j^{D}=0$, $v_j=1+\sum_ia_{ji}^2$, $D=\deg F$. The $v_j$ are positive, hence nonzero. If $\Phi(x)$ holds then $y_j=u_j/v_j$ is a rational witness. Conversely every rational $y_j$ is $u_j/v_j$ with $u_j\in\mathbb Z$ and $v_j\ge1$ an integer, and $v_j-1$ is a sum of four integer squares (Lagrange); integers lie in $R_S$. Substituting the definition into each variable reduces $\mathrm{H10}(\mathbb Z)$ to $\mathrm{H10}(R_S)$ injectively. $R_S$ is computably presentable iff $S$ is c.e., and then $\mathrm{H10}(R_S)$ is c.e. $\square$

Comparison with Eisenträger–Miller–Park–Shlapentokh (arXiv 1601.07158, Thm 4.1): for every c.e. $B\ge_T\mathrm{HTP}(\mathbb Q)$ they build a computably presentable $\mathbb Z[S^{-1}]$ with $S\equiv_T\mathrm{HTP}(\mathbb Z[S^{-1}])\equiv_TB$. Assuming Bhargava–Burungale, $\mathrm{HTP}(\mathbb Q)\equiv\emptyset'$, so their theorem realises only $\mathbf 0'$, and Proposition 5.1 shows nothing else is possible among subrings of $\mathbb Q$. Rings of integers of number fields have $1$-complete H10 (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman). So among the "arithmetic" rings the Post phenomenon does not occur; it occurs for PAC-type and finite-characteristic algebraic fields, where arithmetic cannot be interpreted.

Correction to a natural first guess. $\mathbb Q(\sqrt{p}:p\in S)$ does have $S\le_1\mathrm{H10}$ and H10 c.e. in $S$, but no upper bound $\mathrm{H10}\le_TS$ is known: that would need control of H10 over an infinite multiquadratic field, which is open (if $\mathbb Z$ were Diophantine there, H10 would be $1$-complete for every $S$). The PAC base $T$ is what makes the upper bound provable.

## 6. Open questions

1. Finitely generated structures. Conjecture: for every infinite finitely generated commutative ring or field $R$, $\mathrm{H10}(R)$ is decidable or $1$-complete (no intermediate degrees). Known instances: $\mathbb Z$, $\mathcal O_K$, $\mathbb Z[S^{-1}]$ and $\mathbb Q$ under Bhargava–Burungale, global function fields with parameters, function fields with a smooth rational point (package HilbertTenthResidueCores, under BB). Falsified by any finitely generated $R$ whose H10 is undecidable but not Turing complete.
2. Is there a natural (non-constructed) computable field with H10 of intermediate degree? The fields above are built from a given c.e. set.
3. Which $m$-degrees of c.e. sets of the form $\mathrm{PB}(A)$ are realised by H10 over computable *rings of integers of infinite algebraic extensions of $\mathbb Q$*?

## References

* J. Myhill, Creative sets, Z. Math. Logik 1 (1955). H. Rogers, *Theory of Recursive Functions and Effective Computability*. R. Soare, *Recursively Enumerable Sets and Degrees*.
* M. Fried, M. Jarden, *Field Arithmetic*, 3rd ed.
* S. Lang, A. Weil, Number of points of varieties in finite fields, Amer. J. Math. 76 (1954). A. Cafure, G. Matera, Improved explicit estimates on the number of solutions of equations over a finite field, Finite Fields Appl. 12 (2006).
* K. Eisenträger, R. Miller, J. Park, A. Shlapentokh, As easy as Q, Trans. AMS (2017), arXiv 1601.07158. K. Kramer, R. Miller, arXiv 1712.08686. R. Miller, arXiv 1907.03147.
* A. Bhargava, A. Burungale, arXiv 2611.16130 (used where stated).
* The repository package AlgebraicFieldsHilbertTenthSpectrum (Theorems 3 and 4, reused here).
