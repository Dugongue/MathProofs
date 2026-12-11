# Proofs: the collapse dichotomy for analytic conjectures

## 0. Conventions

A *computable Polish space* is a triple $(X,d,(q_i))$ with $(q_i)$ dense and $d(q_i,q_j)$ uniformly computable reals. Points are named by fast Cauchy sequences of indices. A *basic ball* is $B(q_i,r)$ with $r$ rational. A set $U\subseteq X\times\mathbb N^k$ is $\Sigma^0_1$ if it is a c.e. union of products of basic balls with singletons; $\Pi^0_1$ sets are complements; $\Sigma^0_2$ sets are uniformly c.e. unions of $\Pi^0_1$ sets, $\Pi^0_2$ sets their complements. Everything relativises to a parameter $z\in\mathbb N^{\mathbb N}$; "$A(x,z)$ is $\Pi^0_1$" means $\Pi^0_1$ relative to $z$, uniformly.

$X$ is *effectively compact* if it is compact and the set of finite tuples of basic balls that cover $X$ is c.e. $X$ is *effectively $\sigma$-compact* if $X=\bigcup_j K_j$ with $K_j$ compact and $\{(j,\tau):\tau$ a finite tuple of basic balls covering $K_j\}$ c.e. Examples: $2^{\mathbb N}$, $[0,1]^d$, the hyperspace $\mathcal K([0,1]^d)$ with the Hausdorff metric, $\mathcal P(\mathbb T)$ with a computable metric for the weak$^*$ topology (effectively compact); $\mathbb R^d$, $\mathbb C^d$ (effectively $\sigma$-compact, $K_j$ the closed balls of radius $j$); $\mathbb N^{\mathbb N}$, $\ell^2$, $C(S^1,\mathbb R^2)$, the Schwartz space (computable Polish, not $\sigma$-compact).

For $A\subseteq X\times Z$ put $E_A(z):\Leftrightarrow\exists x\in X\,A(x,z)$ and $U_A(z):\Leftrightarrow\forall x\in X\,A(x,z)$.

## 1. Theorem 1 (the cells)

**Theorem 1.** Let $X$ be a computable Polish space.

1. If $A$ is $\Sigma^0_1$ then $E_A$ is $\Sigma^0_1$. If $A$ is $\Pi^0_1$ then $U_A$ is $\Pi^0_1$.
2. If $X$ is effectively compact: $A\in\Pi^0_1\Rightarrow E_A\in\Pi^0_1$, and $A\in\Sigma^0_1\Rightarrow U_A\in\Sigma^0_1$.
3. If $X$ is effectively $\sigma$-compact: $A\in\Sigma^0_2\Rightarrow E_A\in\Sigma^0_2$, and $A\in\Pi^0_2\Rightarrow U_A\in\Pi^0_2$.
4. For every arithmetical $A$, $E_A\in\Sigma^1_1$ and $U_A\in\Pi^1_1$.
5. (Sharpness.) There are computable families making each of the following complete:
   (a) $X=\mathbb N^{\mathbb N}$ or $X=\ell^2$, $A\in\Pi^0_1$: $E_A$ is $\Sigma^1_1$-complete; dually $A\in\Sigma^0_1$ with $U_A$ $\Pi^1_1$-complete.
   (b) $X=2^{\mathbb N}$ or $X=[0,1]$, $A\in\Pi^0_2$: $E_A$ is $\Sigma^1_1$-complete; dually $A\in\Sigma^0_2$ with $U_A$ $\Pi^1_1$-complete.

*Proof.* (1) $A(\cdot,z)$ is a union of basic balls enumerated from $z$; every basic ball is non-empty (it contains its centre). So $E_A(z)$ iff the enumeration outputs at least one ball for $z$: $\Sigma^0_1$. The second claim is the dual, applied to the complement.

(2) $A(\cdot,z)$ is empty iff the balls enumerated into its complement cover $X$, iff (compactness) a finite subfamily covers $X$. Finite covers of $X$ are c.e., so emptiness is $\Sigma^0_1$ and $E_A$ is $\Pi^0_1$. Dually for $U_A$.

(3) Write $A=\bigcup_m C_m$ with $C_m$ uniformly $\Pi^0_1$. Then $E_A(z)$ iff $\exists j,m\ (K_j\cap C_m(\cdot,z)\neq\emptyset)$. As in (2), $K_j\cap C_m=\emptyset$ iff finitely many balls from the complement of $C_m$ cover $K_j$, which is $\Sigma^0_1$ by effective $\sigma$-compactness. So $E_A$ is $\exists\,\Pi^0_1=\Sigma^0_2$. Dually for $U_A$.

(4) Replace $x$ by a name $f\in\mathbb N^{\mathbb N}$. "$f$ is a name" is $\Pi^0_1$, and the matrix becomes an arithmetical predicate of $(f,z)$. A function quantifier in front of an arithmetical matrix is $\Sigma^1_1$ (Kleene normal form).

(5a) Kleene: $\{e:$ the computable tree $T_e\subseteq\mathbb N^{<\mathbb N}$ has an infinite path$\}$ is $\Sigma^1_1$-complete, and $[T_e]$ is uniformly $\Pi^0_1$ in $\mathbb N^{\mathbb N}$. For $\ell^2$ use the computable closed embedding $\iota(f)=\sum_n 2^{-n}e_{\langle n,f(n)\rangle}$. Its image intersected with the preimage of $[T]$ is the set of $y$ with (i) $y_{\langle n,m\rangle}\in\{0,2^{-n}\}$ for all $n,m$; (ii) $\sum_m y_{\langle n,m\rangle}^2=4^{-n}$ for all $n$; (iii) for every $\sigma\notin T$ some $i<|\sigma|$ has $y_{\langle i,\sigma_i\rangle}=0$. Each condition is closed, (iii) being a finite disjunction of closed conditions for each $\sigma$, and the whole set is $\Pi^0_1$ uniformly in $T$. By (i) and (ii), each block $n$ carries exactly one non-zero coordinate, at $m=f(n)$. By (iii) the decoded $f$ lies in $[T]$. The dual statement follows by complementation.

(5b) Use the continued-fraction homeomorphism $\mathrm{cf}:\mathbb N^{\mathbb N}\to[0,1]\setminus\mathbb Q$. It is computable in both directions, and its image is $\Pi^0_2$: "$x\neq q$ for every rational $q$" is $\forall\,\Sigma^0_1$. For irrational $x$, the condition that the continued-fraction prefix $\sigma$ of $x$ lies in $T$ says $x\notin I_\sigma$ for every $\sigma\notin T$. Here $I_\sigma$ is the open interval with rational endpoints of irrationals with prefix $\sigma$. Each condition is closed. So $\mathrm{cf}[T]$ is (irrationals) $\cap$ ($\Pi^0_1$), a $\Pi^0_2$ set. For $2^{\mathbb N}$ use $f\mapsto 0^{f(0)}10^{f(1)}1\cdots$, whose image is "infinitely many 1s" ($\Pi^0_2$), with the same closed prefix condition. $\square$

**Corollary 1.1 (the cell table).** For one block of quantifiers over a computable Polish witness space $X$, with a matrix of the stated Borel class relative to the remaining variables:

| witness space | matrix | $\exists$ | $\forall$ |
|---|---|---|---|
| any Polish | open | $\Sigma^0_1$ | $\Pi^1_1$-complete in general |
| any Polish | closed | $\Sigma^1_1$-complete in general | $\Pi^0_1$ |
| compact | open / closed | $\Sigma^0_1$ / $\Pi^0_1$ | $\Sigma^0_1$ / $\Pi^0_1$ |
| $\sigma$-compact | $F_\sigma$ (incl. Boolean combinations of open and closed) | $\Sigma^0_2$ | $\Pi^1_1$-complete in general (already compact) |
| $\sigma$-compact | $G_\delta$ | $\Sigma^1_1$-complete in general (already compact) | $\Pi^0_2$ |

"In general" means: for some computable instance family, by Theorem 1(5). A Boolean combination of open and closed sets is a finite union of locally closed sets. Each of these is $F_\sigma$ in a metric space, uniformly so at the lightface level, so it falls in the $F_\sigma$ row.

So the arithmetical cells are exactly: existential with open matrix; universal with closed matrix; compact witness with open or closed matrix; $\sigma$-compact witness, existential with $F_\sigma$ matrix or universal with $G_\delta$ matrix. All other cells are complete at the first analytical level for suitable instance families.

**Remark 1.2 (witness complexity).** In the cell (compact, closed, $\exists$) a witness, when one exists, can be chosen low: this is the Jockusch–Soare low basis theorem for $\Pi^0_1$ classes, transported through a computable surjection from $2^{\mathbb N}$. In the $\sigma$-compact $F_\sigma$ cell a witness lies in some non-empty $K_j\cap C_m$, again a $\Pi^0_1$ class in an effectively compact space, so it can also be chosen low. In the complete cells there are instances with witnesses but no hyperarithmetical witness (Kleene: computable trees with paths and no hyperarithmetical path). This is the precise content of "infinite witness": a problem in a collapsing cell has, if it has a counterexample at all, a counterexample of low arithmetical complexity.

## 2. Theorem 2 (density transfer)

**Theorem 2.** Let $P\subseteq X$ be closed and $D\subseteq X$ dense. Then $\forall x\in X\,P(x)\iff\forall x\in D\,P(x)$.

*Proof.* $X\setminus P$ is open; if it were non-empty it would meet $D$. $\square$

**Corollary 2.1.** If a conjecture $\forall x\in X\,P(x)$ is proved for all $x$ in a dense set $D$ and is still open, then $P$ is not closed in $X$. Under any finer topology in which $D$ stays dense, $P$ is also not closed. So "the general case is open although a dense special case is known" forces the conjecture out of the universal-closed cell. The naive limiting argument (approximate $x$ by $x_k\in D$, take a limit of witnesses) fails exactly when the witnesses can degenerate. Example: inscribed squares of smooth Jordan curves can shrink to a point when the curves converge to a continuous one.

## 3. Theorem 3 (no lower bounds for sentences; no uniform collapse)

Fix a consistent c.e. theory $T\supseteq\mathrm{ACA}_0$. For a sentence $S$ of second-order arithmetic, say $S$ *has $T$-level $\le\Gamma$* if $T\vdash S\leftrightarrow S'$ for some $S'\in\Gamma$.

**Theorem 3.** (a) If $T\vdash S$ or $T\vdash\neg S$, then $S$ has $T$-level $\le\Delta^0_0$. Hence a proof that $S$ does not have $T$-level $\le\Sigma^0_n$ for some $n$ is a proof that $S$ is independent of $T$.
(b) There is no computable map $S\mapsto S^\ast$ from $\Sigma^1_1$ sentences to arithmetical sentences with $S\leftrightarrow S^\ast$ true for all $S$. More strongly, no such map exists with values of bounded arithmetical level, nor one into hyperarithmetical sentences coded in any computable notation.

*Proof.* (a) If $T\vdash S$ then $T\vdash S\leftrightarrow 0=0$; similarly with $0=1$.
(b) Truth of $\Sigma^1_1$ sentences is $\Sigma^1_1$-complete (Kleene). Truth of arithmetical sentences is computable from $\emptyset^{(\omega)}$, a hyperarithmetical set. A computable reduction would make a $\Sigma^1_1$-complete set hyperarithmetical, contradicting Kleene's hierarchy theorem ($\Sigma^1_1$-complete sets are not $\Delta^1_1$). The same argument covers sentences of level $\Sigma^0_\alpha$ for computable $\alpha$ given uniformly. $\square$

So upper bounds on the level of a fixed sentence are theorems ("ZFC proves $S\leftrightarrow S'$"), while lower bounds for a fixed sentence are independence results in disguise. Every collapse from a projective form to an arithmetical one is necessarily problem-specific: it must use mathematics particular to the problem, never a uniform translation.

## 4. Theorem 4 (own-family triviality)

**Theorem 4.** Let $C\equiv\forall x\in X\,Q(x)$ and let $(x_e)$ be any family of instances, e.g. the computable points. Put $F_C=\{e:Q(x_e)\}$. If $C$ is true then $F_C=\mathbb N$. Hence any non-trivial lower bound for $F_C$ (undecidable, $\Sigma^1_1$-hard, not arithmetical) refutes $C$.

*Proof.* Immediate. $\square$

The parametrised problem that can carry a completeness degree must therefore relax the conjecture's hypothesis. Examples: arbitrary effectively compact families of compact sets instead of Kakeya sets; Banach instead of Hilbert spaces for invariant subspaces; closed curves with a lower bound on the side of the square. Theorem 5 does this for the dimension problems behind Kakeya.

## 5. Theorem 5 (the Hausdorff-dimension family is $\Sigma^1_1$-complete; box dimension collapses)

**Theorem 5.** There is a uniformly computable sequence of continuous maps $\Phi_e:2^{\mathbb N}\to\mathcal K([0,1])$ such that:
(i) for every $e,x$: $\dim_H\Phi_e(x)\le\log 2/\log 10$ or $\dim_H\Phi_e(x)=\log 9/\log 10$;
(ii) $\{e:\exists x\ \dim_H\Phi_e(x)\le\log2/\log10\}$ is $\Sigma^1_1$-complete.
By contrast, for every uniformly computable family $\Psi_e:2^{\mathbb N}\to\mathcal K([0,1]^d)$ and rational $c$, the set $\{e:\exists x\ \overline{\dim}_B\Psi_e(x)<c\}$ is $\Sigma^0_2$.

*Proof.* By Theorem 1(5b) and its proof there is a computable family of $\Pi^0_2$ sets $G_e\subseteq2^{\mathbb N}$ with $\{e:G_e\neq\emptyset\}$ $\Sigma^1_1$-complete. Each has the normal form $G_e=\{x:\exists^\infty s\ R_e(x\restriction s)\}$ with $R_e$ decidable. For the sets built in 5(b), take $R_e(x\restriction s)$ to be "$x(s-1)=1$ and every decoded prefix of $x\restriction s$ lies in $T_e$". Then infinitely many $s$ satisfy $R_e$ iff $x$ has infinitely many 1s and all decoded prefixes lie in $T_e$. Once a bad prefix appears, $R_e$ fails forever.

*Construction.* Fix $e,x$. Define $N_s\in\{2,9\}$ for $s\ge1$ with a queue of pending thin blocks. At stage $s$, if $R_e(x\restriction s)$ holds, append one *thin block* to the end of the queue. When the $j$-th thin block starts to be served, at stage $t_j$, it is given length $L_j=j\cdot t_j$. Blocks are served one after another. Put $N_s=2$ while a block is being served, else $N_s=9$. All choices up to stage $s$ are functions of $x\restriction s$. Let
$$\Phi_e(x)=K_x=\Big\{\sum_{s\ge1}d_s10^{-s}:\ 0\le d_s<N_s\Big\}.$$
$K_x$ is compact and lies within Hausdorff distance $10^{-s}$ of the union $E_s$ of the $N_1\cdots N_s$ closed intervals of length $10^{-s}$ determined by $d_1,\dots,d_s$. $E_s$ is computable from $x\restriction s$, so $\Phi_e$ is computable and continuous.

*Infinitely many witnesses.* Then infinitely many blocks are queued, and every queued block is eventually served, because each block has finite length. The $j$-th block occupies stages $t_j,\dots,S_j=t_j+L_j-1$. Before $t_j$ at most $t_j-1$ levels are fat, so $N_1\cdots N_{S_j}\le 9^{t_j}2^{L_j}$. Covering $K_x$ by the $N_1\cdots N_{S_j}$ intervals of length $10^{-S_j}$ gives, for $\sigma>\log2/\log10$,
$$\mathcal H^\sigma_{10^{-S_j}}(K_x)\le 9^{t_j}2^{L_j}10^{-\sigma(t_j+L_j-1)}=10^{\sigma}\exp\Big(t_j\big[\log9-\sigma\log10+j(\log2-\sigma\log10)\big]\Big),$$
using $L_j=jt_j$. Since $t_j\ge1$ and the coefficient of $j$ is negative, the exponent tends to $-\infty$. So $\mathcal H^\sigma(K_x)=0$ for every $\sigma>\log2/\log10$, i.e. $\dim_HK_x\le\log2/\log10$.

*Finitely many witnesses.* Then only finitely many levels are thin. So there is $s_0$ with $N_s=9$ for $s\ge s_0$, and $K_x\supseteq 10^{-(s_0-1)}C_9$, where $C_9=\{\sum_{s\ge1}d_s10^{-s}:d_s\in\{0,\dots,8\}\}$. $C_9$ is the self-similar set of nine similarities of ratio $1/10$ satisfying the open set condition, with $\dim_HC_9=\log9/\log10$ (Moran–Hutchinson; classical). So $\dim_HK_x\ge\log9/\log10$. Conversely $K_x\subseteq$ a finite union of scaled copies of $C_9$, so $\dim_HK_x=\log9/\log10$.

So $\exists x\ \dim_H\Phi_e(x)\le\log2/\log10$ iff $G_e\neq\emptyset$. That proves $\Sigma^1_1$-hardness. Membership in $\Sigma^1_1$: "$\dim_HK\le c$" iff for all rational $\sigma>c$, $\mathcal H^\sigma(K)=0$. For compact $K$, $\mathcal H^\sigma(K)=0$ iff for every $\delta>0$ some finite family of rational open intervals covers $K$ with $\sum r_i^\sigma<\delta$. This is $\Pi^0_2$ in a name for $K$, so Theorem 1(4) applies.

*Upper box dimension.* For compact $K\subseteq[0,1]^d$ let $N(K,\delta)$ be the least number of closed $\delta$-balls covering $K$. The set $\{K:N(K,\delta)\le M\}$ is closed in $\mathcal K$ by compactness of the centres. It is $\Pi^0_1$ uniformly in rational $\delta,M$: $K$ satisfies it iff every finite rational $2^{-m}$-approximation $K_m$ is covered by $M$ closed $(\delta+2^{-m})$-balls, a Tarski-decidable condition. Now $\overline{\dim}_BK<c$ iff there are rationals $c'<c$ and $C$ with $N(K,\delta)\le C\delta^{-c'}$ for all rational $\delta\in(0,1)$. The inner condition is $\Pi^0_1$, i.e. closed. So $\{e:\exists x\ \overline{\dim}_B\Psi_e(x)<c\}$ is $\exists c',C\ \exists x\in2^{\mathbb N}\ \Pi^0_1$, which is $\exists\,\Pi^0_1=\Sigma^0_2$ by Theorem 1(2). $\square$

**Corollary 5.1 (Kakeya).** Let $\mathfrak K_n\subseteq\mathcal K(\bar B)$ be the compact Kakeya sets in a closed ball of $\mathbb R^n$ (containing a unit segment in every direction). This is a $\Pi^0_1$ class: limits of compact sets containing segments in all directions contain such segments. Then:
(a) the upper-Minkowski Kakeya conjecture, "every $K\in\mathfrak K_n$ has $\overline{\dim}_BK=n$", is $\Pi^0_2$;
(b) the Hausdorff Kakeya conjecture, "every $K\in\mathfrak K_n$ has $\dim_HK=n$", is at face value $\Pi^1_1$. Its negation lies in the cell (compact, $G_\delta$, $\exists$), which Theorem 5 shows is $\Sigma^1_1$-complete already for dimension questions over effectively compact families.
The same computation as for (b) applies to the lower Minkowski dimension, since "$N(K,\delta)<M$" for open balls is an open condition and "$\underline{\dim}_BK<t$" is $G_\delta$.

*Proof of (a).* Its negation is $\exists c'<n,C\ \exists K\in\mathfrak K_n\ \forall\delta\ N(K,\delta)\le C\delta^{-c'}$: $\Sigma^0_2$ by the last part of Theorem 5 with $\mathcal K(\bar B)$ in place of $\Psi_e[2^{\mathbb N}]$. $\mathcal K(\bar B)$ is effectively compact. $\square$

## 6. Proposition 6 (absoluteness ceiling for the census)

**Proposition 6.** Every sentence of the census whose face-value form is $\Sigma^1_2$ or $\Pi^1_2$ (including all $\Sigma^1_1$ and $\Pi^1_1$ ones) is Shoenfield-absolute between transitive models of ZF + DC containing $\omega_1$, hence cannot be shown independent of ZFC by forcing or inner models. A face-value $\Pi^1_3$ sentence (the Banach–Mazur rotation problem, see the census package) is not covered by Shoenfield's theorem.

*Proof.* Shoenfield's absoluteness theorem. $\square$

This is prior art (repository packages LogicalFormOfDecidabilityQuestions, Theorem 6, and SetTheoreticIndependenceVersusTheDecidabilityHierarchy). It is restated only to mark the one census item above it.
