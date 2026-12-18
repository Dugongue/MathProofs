# Arrow-type impossibility on free-group trees: complete classification of rigid three-letter forward rules

## Headline

**Complete classification of rigidity for every 3-letter rule of 2 voters (Theorem 6).** Let $F:A^2\to A$ with $|A|=3$. Then $F$ is non-rigid on the free group $F_2$ exactly in the following cases. (i) $F$ is a permutation dictator on a sub-alphabet. (ii) $F(b)=a\iff b_i\neq a$ for some letter $a$ and voter $i$. (iii) $F(b)=a\iff b_i=a$, and the residual two-letter rule on $C=A\setminus\{a\}$ is of one of three explicit "resettable" types. Here non-rigid means that some nonconstant measure in the weak closure of factor-of-IID processes lives on the solution space of $z(h)=F(z(s_1h),z(s_2h))$. Of the 792 rules that the repository note ForwardRuleRigidityAndCapacityEntropy left unclassified, 648 are rigid and 144 are not. In total, 16,719 of the 19,683 rules are rigid and 2,964 are not.

The proof needs three new general tools, valid for every alphabet and every $d$:
- a **cycle criterion** (Theorem 1). It is strictly stronger than "dictatorial on no sub-alphabet".
- a **pinning principle** (Theorem 3). It is a tree analogue of Kalai's noise-stability proof of Arrow's theorem.
- a **contraction principle** (Theorem 4). It is an endogeny argument in the sense of Aldous–Bandyopadhyay.

On the social-choice reading, the result says that dictatorship does not decide impossibility on a hierarchy. Among dictatorial rules with the same singleton-dictator structure, AND-, IMPLIES- and XOR-type residual committees behave differently from NAND/NOR-type ones, and the deciding property is whether the residual recursive tree process is endogenous.

**Ranking (honest):** about **#18–#20**. The result contains the current #20 theorem and its non-dictatorial generalisation, and it closes the named 3-letter case completely. It does not reach top-10 scope, because the classification for $|A|\ge4$ or $d\ge3$ is still open. Targets (B), an explicit quantitative Arrow gap, and (C), evasiveness, were not reached.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Cycle criterion. For every finite $A$ and $d\ge1$: if for every closed sub-alphabet $A_0$ the dictator-partition graph $\mathcal D(F,A_0)$ has no directed cycle, then $F$ is rigid and robustly rigid. This is strictly stronger than "dictatorial on no sub-alphabet" | PROVED |
| 2 | Term (clone) form of the criterion. $\mathcal D(F,A_0)$ has a cycle iff some read-once iterate $F^{(n)}$ is a self-reproducing $P$-dictator on $A_0$. The criterion is decidable | PROVED |
| 3 | Pinning principle. A nonconstant weak-closure solution with root law $\rho$ forces, for every continuous functional $\Phi$ of couplings and every value $\theta$ strictly between $\Phi(\Delta_\rho)$ and $\Phi(\rho\otimes\rho)$, an exchangeable fixed-point self-coupling $\pi$ of $\rho$ with $\Phi(\pi)=\theta$ | PROVED |
| 4 | Contraction principle. For $d=2$ rules with a singleton self-loop $F(b)=a\iff b_i=a$, endogeny of the residual recursive tree process (the disagreement of depth-$K$ approximations tends to $0$) implies non-rigidity | PROVED |
| 5 | Three-letter structure theorem, every $d\ge2$. A 3-letter rule that is a permutation dictator on no sub-alphabet is either rigid by 1, or has a unique self-loop $[F(b)=a]=\varepsilon\oplus[b_i=a]$ | PROVED |
| 6 | Complete classification for $\lvert A\rvert=3$, $d=2$, stated intrinsically. All 792 previously unclassified rules are decided: 612 are rigid by 1, 36 are rigid by pinning (XOR, NAND and NOR residuals), and 144 are non-rigid by contraction | PROVED |
| 7 | Partial results for $\lvert A\rvert=3$, $d\ge3$. The case $\varepsilon=1$ with $d\le3$ is non-rigid. The case $\varepsilon=0$ with the residual constant when every side voter reports $a$ is non-rigid for every $d$ | PROVED |
| 8 | (A) for $\lvert A\rvert\ge4$ or $d\ge3$. (B) an explicit gap as a function of distance from dictators. (C) evasiveness | OPEN |

---

## 0. Setting, dictionary, inputs

**Objects.** $\Gamma=F_d=\langle s_1,\dots,s_d\rangle$. A rule $F:A^d\to A$ defines the closed shift $X_F=\{z\in A^\Gamma: z(h)=F(z(s_1h),\dots,z(s_dh))\ \forall h\}$. Let $\mathfrak F_A$ be the weak closure of factor-of-IID (FIID) laws on $A^\Gamma$, with the conventions of the repository note ForwardRuleRigidityAndCapacityEntropy (henceforth "the note"). A measurable rule that computes $z(x)$ from i.i.d. labels at the vertices $wx$, for words $w$, using the same recipe at every $x$, is FIID.

$F$ is **rigid** if every $\mu\in\mathfrak F_A$ with $\mu(X_F)=1$ is a point mass at a constant fixed configuration. Otherwise $F$ is **non-rigid**.

By the compactness argument of the note's Theorem 2, rigidity is equivalent to robust rigidity: violation probability $\le\delta$ forces the root law to be $\varepsilon$-close to a constant fixed state. Non-rigidity is witnessed by FIID labellings $Z_p$ whose violation probability tends to $0$ and whose root laws stay away from point masses. A weak limit of such labellings lies in $\mathfrak F_A\cap\mathcal P(X_F)$ and is nonconstant, by the argument at the end of the note's Theorem 3.

A **closed** sub-alphabet is $A_0$ with $|A_0|\ge2$ and $F(A_0^d)=A_0$. A **permutation dictator** on $B$ means $F(B^d)\subseteq B$ and $F(b)=\sigma(b_i)$ on $B^d$ with $\sigma$ a permutation of $B$.

**Social-choice dictionary.** $F$ is an aggregation rule for a committee of $d$ voters with opinion set $A$. In a solution, every node's opinion is the aggregate of its $d$ delegates' opinions. An FIID solution is a local random protocol producing a consistent infinite hierarchical society. Rigidity is an impossibility theorem: such a society is unanimous and constant.

The note's Boolean dichotomy (Theorem 4) says that rigidity fails exactly for $b_i$ and $\neg b_i$, the dictator and the anti-dictator. These are precisely the non-null rules in Wilson's theorem on Arrow aggregation without Pareto. The iterate $F^{(n)}$ (§2) is the $n$-level hierarchy of committees.

**Inputs from the note** (we re-read the steps used and found no error):

* **(T1′)** The note's Theorem 1′ and its proof. Let $\mu=\lim\mu_k$ with $\delta(Z_k)\to0$ and root law $\rho$ not a point mass, and put $A_0=\operatorname{supp}\rho$.
  - Step 1: $F(A_0^d)=A_0$, and in the forward cone the values at each depth are i.i.d. with law $\rho$. In particular $F_*\rho^{\otimes d}=\rho$.
  - Step 2: for the noise coupling of the note's input (N), the pair law at the root is continuous in the noise parameter $t$, equals $\rho_k\otimes\rho_k$ at $t=0$, and equals the diagonal at $t=1$.
  - Step 3: in any weak limit $\nu$ of noise couplings, both coordinates lie in $X_F$, and the $d$ child pairs are independent with the root-pair law.
  - Step 5: there are nonconstant $v_j:A_0\to\mathbb R$ and indices $i_j$ ($j\ge0$) with $v_j(F(b))=v_{j+1}(b_{i_j})$ for all $b\in A_0^d$.
  - Conclusion: $F$ is dictatorial on $A_0$.
* **(T3)** The note's Theorem 3 and its marker construction. On the line $\langle s_i\rangle x$ put markers at the vertices whose uniform label is $<p$. Lines with distinct cosets use disjoint labels, so the constructions on them are independent. A rule $y(x)=\sigma(y(s_ix))$ is solved except at markers, with root law uniform on the alphabet.

Relabelling letters and permuting generators (an automorphism of $F_d$ that preserves Bernoulli shifts) preserve rigidity. All "up to symmetry" statements below use only these operations.

---

## 1. The cycle criterion

**Definition 1.1.** Let $A_0$ be closed. The **dictator-partition graph** $\mathcal D(F,A_0)$ has as vertices the nontrivial partitions $P$ of $A_0$, those with at least 2 classes. There is an edge $P\xrightarrow{i}P'$ when some bijection $\varphi:A_0/P'\to A_0/P$ satisfies

$$[F(b)]_P=\varphi([b_i]_{P'})\qquad\text{for all } b\in A_0^d .$$

$F$ is dictatorial on $A_0$ in the note's sense iff $\mathcal D(F,A_0)$ has at least one edge. Indeed, if $v(F(b))=v'(b_i)$ with $v$ nonconstant, let $P,P'$ be the level-set partitions of $v,v'$. Every value of $v'$ is a value of $v$, and every value of $v$ is attained because $F$ is onto $A_0$, so the induced map $A_0/P'\to A_0/P$ is a bijection. The converse is immediate.

**Theorem 1 (cycle criterion).** Suppose $\mathcal D(F,A_0)$ has no directed cycle for every closed $A_0\subseteq A$. Then $F$ is rigid and robustly rigid.

*Proof.* Let $\mu\in\mathfrak F_A$ with $\mu(X_F)=1$, and suppose its root law $\rho$ is not a point mass. Take $A_0=\operatorname{supp}\rho$, which is closed by (T1′) Step 1, and the sequence $(v_j,i_j)$ of (T1′) Step 5. Let $P_j$ be the level-set partition of $v_j$; it is nontrivial. Then $P_j\xrightarrow{i_j}P_{j+1}$:

* the $P_j$-class of $F(b)$ is the $v_j$-level containing the number $v_{j+1}(b_{i_j})$, so it depends only on $[b_{i_j}]_{P_{j+1}}$;
* distinct $P_{j+1}$-classes have distinct $v_{j+1}$-values, hence land in distinct $P_j$-classes;
* every $P_j$-class is hit because $F(A_0^d)=A_0$.

An infinite walk in a finite graph contains a directed cycle, which contradicts the hypothesis. So $\rho=\delta_a$, $\mu=\delta_{a^\Gamma}$ and $F(a,\dots,a)=a$. Robustness follows by the compactness argument of the note's Theorem 2. $\square$

*Strictness.* Take $A=\{0,1,2\}$, $d=2$ and $F(x,y)$ given by the table below. Then $[F=1]=[x=0]$, which gives the edge $\{\{1\},\{0,2\}\}\xrightarrow{1}\{\{0\},\{1,2\}\}$, so $F$ is dictatorial on $A$. However $[F=0]$ depends on both coordinates, so the target has no out-edge, and no 2-letter sub-alphabet is closed. Theorem 1 applies; the note's Theorem 1 does not.

| $x\backslash y$ | 0 | 1 | 2 |
|---|---|---|---|
| 0 | 1 | 1 | 1 |
| 1 | 2 | 0 | 0 |
| 2 | 0 | 0 | 0 |

Theorem 1 decides 612 of the 792 open 3-letter rules (§6).

## 2. Term form of the criterion

For $n\ge1$ let $F^{(n)}:A^{d^n}\to A$ be the read-once depth-$n$ tree term: $F^{(1)}=F$, and $F^{(n)}=F(F^{(n-1)}(x^{1}),\dots,F^{(n-1)}(x^{d}))$ on disjoint blocks of variables. A leaf $\ell$ is a word $i_0i_1\cdots i_{n-1}$.

**Proposition 2.** $\mathcal D(F,A_0)$ has a directed cycle iff there are $n\ge1$, a leaf $\ell$, a nontrivial partition $P$ of $A_0$ and a permutation $\pi$ of $A_0/P$ such that

$$[F^{(n)}(x)]_P=\pi([x_\ell]_P)\qquad (x\in A_0^{d^n}).$$

Every directed cycle has length at most the Bell number $B_{|A_0|}$, so the condition of Theorem 1 is decidable.

*Proof.* (⇒) Compose the bijections along a cycle of length $n$.

(⇐) Claim: if a depth-$n$ term satisfies $[t(x)]_P=\pi([x_\ell]_{P'})$ with $\pi$ a bijection, then there is a walk of length $n$ from $P$ to $P'$ with labels $i_0,\dots,i_{n-1}$. We prove this by induction on $n$; for $n=0$ it is trivial.

Write $t=F(t_1,\dots,t_d)$ on disjoint variable blocks. Each $t_k$ maps onto $A_0$, since $F(A_0^d)=A_0$. Varying the blocks $k\ne i_0$ therefore varies $b_k=t_k$ over all of $A_0$ while $t(x)\bmod P$ stays fixed. So $[F(b)]_P=\psi(b_{i_0})$ for some $\psi$ onto $A_0/P$. Let $P_1$ be its kernel partition, which gives an edge $P\xrightarrow{i_0}P_1$. Then $[t_{i_0}]_{P_1}=\bar\psi^{-1}\pi([x_\ell]_{P'})$, and induction applies.

With $P'=P$ the walk is closed, so it contains a cycle. $\square$

In social-choice terms, an impossibility can fail only if some level of the committee hierarchy has a member who dictates a partition of the opinions that reproduces itself.

## 3. The pinning principle

Let $\Delta_\rho$ be the diagonal coupling of $\rho$. A **fixed-point self-coupling** of $\rho$ is a symmetric probability $\pi$ on $A\times A$ with both marginals $\rho$ and

$$\pi=(F\times F)_*\big(\pi^{\otimes d}\big),$$

meaning that $\pi$ is the law of $(F(b),F(b'))$ when the pairs $(b_k,b'_k)$, $k=1,\dots,d$, are i.i.d. with law $\pi$.

**Theorem 3 (pinning).** Let $\mu\in\mathfrak F_A$ with $\mu(X_F)=1$ and root law $\rho$ not a point mass. Let $\Phi$ be a continuous function on probability measures on $A\times A$ with $\Phi(\Delta_\rho)\ne\Phi(\rho\otimes\rho)$. Then for every $\theta$ strictly between these two values there is a fixed-point self-coupling $\pi$ of $\rho$ with $\Phi(\pi)=\theta$. Moreover $\operatorname{Cov}_\pi(h(z),h(z'))\ge0$ for all $h$.

*Proof.* Take $Z_k$ with laws $\mu_k\to\mu$ and $\delta(Z_k)\to0$. Let $\pi_k(t)$ be the root pair law of the noise coupling at parameter $t$. By (T1′) Step 2 it is continuous in $t$, with $\pi_k(0)=\rho_k\otimes\rho_k\to\rho\otimes\rho$ and $\pi_k(1)=\Delta_{\rho_k}\to\Delta_\rho$. For large $k$ the intermediate value theorem gives $t_k$ with $\Phi(\pi_k(t_k))=\theta$.

A subsequence of the pair processes converges to an exchangeable $\nu$ with marginals $\mu$. Its root pair law $\pi$ satisfies $\Phi(\pi)=\theta$. By (T1′) Step 3 its child pairs are independent with law $\pi$, and the root pair is $(F,F)$ of the child pairs, so $\pi$ is a fixed point. Nonnegativity of covariances passes to the limit from the note's input (N). $\square$

**Corollary 3.1.** Suppose that for every non-point-mass $\rho$ with $F_*\rho^{\otimes d}=\rho$ and $F(\operatorname{supp}\rho^d)=\operatorname{supp}\rho$ there is such a $\Phi$ whose values on fixed-point self-couplings miss some $\theta$ strictly between $\Phi(\Delta_\rho)$ and $\Phi(\rho\otimes\rho)$. Then $F$ is rigid. In particular this holds if, for every such $\rho$, $\Delta_\rho$ is isolated among the fixed-point self-couplings of $\rho$; take $\Phi(\pi)=\pi(z\ne z')$.

This is the tree analogue of Kalai's Fourier/noise-stability route to Arrow's theorem. There, a non-dictator destroys the intermediate correlation of the aggregate; here, a rule is rigid as soon as no aggregation-stable correlated profile has intermediate correlation. The note's Theorem 1′ is the special case that pins the top eigenvalue at $1/2$. Corollary 3.1 is only sufficient. For example, $F((x_1,y_1),(x_2,y_2))=(x_1,\mathrm{NOR}(y_1,y_2))$ is rigid, but its diagonal is not isolated, because the $x$-part admits every coupling. There one pins $\Phi(\pi)=\pi(y\ne y')$ instead.

## 4. The contraction principle

**Setting.** Take $d=2$, a letter $a$, $C=A\setminus\{a\}$, a "line" voter $i$ and a "side" voter $j\ne i$, and assume

$$F(b)=a\iff b_i=a,\qquad F(b)=g_{b_j}(b_i)\in C\quad\text{when } b_i\in C, \tag{4.1}$$

where $g_s:C\to C$ for $s\in A$. Fix $q\in(0,1)$. A probability $\nu$ on $C$ is an **RDE fixed point** if $\nu$ is the law of $g_S(W)$, where $W\sim\nu$, $S=a$ with probability $q$ and $S\sim\nu$ otherwise, and $S,W$ are independent. Fixed points exist by Brouwer's theorem.

**Construction.** The i.i.d. labels at a vertex $x$ are a uniform $U(x)$, a type label $T(x)\in\{a,C\}$ with $\Pr(a)=q$, and $\xi(x),\xi'(x),\xi''(x)$ i.i.d. with law $\nu$.

* *Segments and types.* On each line $\langle s_i\rangle x$, cut segments at markers $U<p$. The type of $x$ is $T$ at the backward end of its segment, the last marker $s_i^{-m}x$ with $m\ge0$. Every vertex is of type $a$ with probability $q$. Types on distinct lines are independent. Along a line, the type of $x$ is independent of the markers at $s_i^kx$, $k\ge1$, and those markers are i.i.d.
* *Recursion.* For $x$ of type $C$ put

  $$W(x)=\begin{cases}V(s_ix) & s_ix\text{ not a marker},\\ \xi(x) & \text{otherwise},\end{cases}\qquad \sigma(x)=\begin{cases}a & s_jx \text{ of type } a,\\ V(s_jx) & \text{otherwise},\end{cases}\qquad V(x)=g_{\sigma(x)}(W(x)).$$

  If $s_ix$ is not a marker it has the type of $x$, so $V(s_ix)$ is needed only at type-$C$ vertices.
* *Approximations.* $V_K$ is defined by the same recursion with $V_{K-1}$ on the right and $V_0=\xi'$.

**Lemma 4.1 (independence structure).** For a type-$C$ vertex $x$, the following are independent:
- the marker indicator at $s_ix$;
- the family $(V_{K-1}(s_ix),\xi(x))$;
- the type of $s_jx$ together with $V_{K-1}(s_jx)$.

Conditionally on $s_ix$ not being a marker, $V_{K-1}(s_ix)$ has the law of $V_{K-1}(x)$ given type $C$.

*Proof.* $V_{K-1}(y)$ is a function of the labels on the $s_i$-lines that meet the forward cone of $y$. We show that the lines met by the forward cones of $s_ix$ and $s_jx$ are disjoint. Suppose $\langle s_i\rangle ws_ix=\langle s_i\rangle w's_jx$ with $w,w'$ positive words. Then $ws_i=s_i^mw's_j$ in $F_2$. The left side is a positive word ending in $s_i$. The right side is reduced and ends in $s_j$, because $w'$ is positive and cannot cancel $s_j$. This is impossible. The line $\langle s_i\rangle x$ is not met by the cone of $s_jx$ either, since $ws_j\notin\langle s_i\rangle$.

On the line of $x$, the computation at $x$ uses the type of $x$ and the markers at $s_i^kx$ for $k\ge1$. The computation at $s_ix$ uses the same type and the markers at $s_i^kx$ for $k\ge2$, which are i.i.d. and independent of whether $s_ix$ is a marker. $\square$

By Lemma 4.1 and induction on $K$, $V_K(x)\sim\nu$ given type $C$, for every $K$ and every independent boundary field with law $\nu$.

**Theorem 4 (contraction).** Assume (4.1). Let $D_K$ be the probability, given type $C$, that $V_K$ computed from the boundary $\xi'$ differs from $V_K$ computed from an independent boundary $\xi''$. If $D_K\to0$, then $F$ is non-rigid. Indeed, for every $p\in(0,1)$ there is an FIID labelling with violation probability at most $p$ and root law $(q,(1-q)\nu)$.

*Proof.*
1. *Convergence.* For $M>K$, $V_M$ computed from $\xi'$ equals $V_K$ computed from the field $\xi^{(M)}$ of values $V_{M-K}$ at the depth-$K$ frontier. That field is i.i.d. with law $\nu$ and independent of $\xi'$ and of the top $K$ levels (Lemma 4.1). Hence $\Pr(V_K\ne V_M)=D_K\to0$, and $V_K\to V$ in probability.
2. *The recursion holds.* Passing to the limit in $V_K(x)=g_{\sigma_K(x)}(W_K(x))$, which involves finitely many arguments, gives the recursion for $V$ a.s.
3. *The labelling.* Put $z(x)=a$ on type-$a$ vertices and $z(x)=V(x)$ on type-$C$ vertices. This is FIID, as a limit in probability of equivariant maps.
4. *Violations.* If $s_ix$ is not a marker: for $x$ of type $a$ we have $z(s_ix)=a$, so $F=a$; for $x$ of type $C$, $F(z(s_ix),z(s_jx))=g_{\sigma(x)}(W(x))=V(x)$. So violations occur only where $s_ix$ is a marker, with probability $p$. $\square$

**Lemma 4.2 (the disagreement recursion).** Suppose all $g_s$ are permutations of $C$ or constants. Write $r=\nu(u)$, where $u$ is a side letter with $g_u$ constant equal to $e$, and suppose the other side letter $u'$ has $g_{u'}$ a permutation, with $|C|=2$. Set $Q'=\Pr_\nu(g_{u'}(W)\ne e)$. If $g_a$ is a permutation, then

$$D_K\le D_{K-1}\Big[q+(1-q)\big(1-r-\tfrac12D_{K-1}+Q'\big)\Big].$$

*Proof.* Couple the two copies. The pair at the line child is shared with probability $p$ (both copies use $\xi(x)$) and otherwise has disagreement $D_{K-1}$; the side pair is independent of it (Lemma 4.1). The pairs are exchangeable, so for the side pair $\Pr(\text{both } u)=r-\tfrac12D_{K-1}$ and $\Pr(\text{both } u')=1-r-\tfrac12D_{K-1}$.

* A type-$a$ side (probability $q$) applies the same permutation $g_a$ to both copies: disagreement at most $D_{K-1}$.
* A type-$C$ side:
  - both copies see $u$: both give $e$, so they agree;
  - both see $u'$: one permutation is applied, giving disagreement at most $D_{K-1}$;
  - the copies differ (probability $D_{K-1}$): one gives $e$ and the other gives $g_{u'}(W)$, with $W\sim\nu$ independent, so they disagree with probability $Q'$. $\square$

## 5. Three letters: structure for every $d$

**Theorem 5.** Let $|A|=3$, $d\ge2$, and suppose $F$ is a permutation dictator on no sub-alphabet. Then either
- (a) every $\mathcal D(F,A_0)$ is acyclic, and $F$ is rigid by Theorem 1; or
- (b) $F(A^d)=A$, and there are unique $a\in A$, $i\le d$ and $\varepsilon\in\{0,1\}$ with $[F(b)=a]=\varepsilon\oplus[b_i=a]$ for all $b$.

Moreover, any nonconstant $\mu\in\mathfrak F_A\cap\mathcal P(X_F)$ has full-support root law.

*Proof.*
1. *Two-letter sub-alphabets.* On a closed 2-letter $B$, an edge means $F=\varphi(b_i)$ with $\varphi$ a bijection, which is a permutation dictator. So these graphs are empty. By (T1′) the support of a nonconstant $\mu$ is a closed set on which $F$ is dictatorial, so it must be $A$.
2. *Partitions of $A$ in the graph.* An edge into or out of the discrete partition forces both ends to be discrete, and then $F=\varphi(b_i)$ is a permutation dictator. So every edge of $\mathcal D(F,A)$ joins 2-class partitions $Q_c=\{\{c\},A\setminus\{c\}\}$. An edge $Q_c\to Q_{c'}$ with label $i$ means $[F=c]=\varepsilon\oplus[b_i=c']$.
3. *No two letters have out-edges.* Suppose distinct letters $c,c''$ have out-edges with labels $i,i'$.
   - If $i\ne i'$, both events $[F=c]$ and $[F=c'']$ are nonconstant functions of independent coordinates. Choosing $b_i$ to make the first true and $b_{i'}$ to make the second true gives $F(b)=c$ and $F(b)=c''$ at once, a contradiction.
   - If $i=i'$, the indicators of two letters, hence $F$ itself, depend only on $b_i$. Then $F=\varphi(b_i)$ with $\varphi$ onto, which is a permutation dictator.
4. *Conclusion.* At most one letter $c$ has an out-edge, and it has only one: two edges with different labels are excluded as in step 3, and with the same label $[b_i=c']$ and $[b_i=c'']$ cannot be equal or complementary. So a cycle must be a self-loop at $Q_a$, which is (b). $\square$

## 6. Three letters, two voters: the complete classification

Assume (b) with $d=2$. Let $j$ be the other voter, $C=\{c,c'\}=A\setminus\{a\}$, and for $\varepsilon=0$ let $g_s(x)=F(b)$ when $b_i=x\in C$ and $b_j=s$, so that (4.1) holds. Each $g_s:C\to C$ is $\mathrm{id}$, the swap, or a constant.

**Theorem 6 (classification).** A rule $F:A^2\to A$ with $|A|=3$ is non-rigid iff one of the following holds:

- **(i)** $F$ is a permutation dictator on some sub-alphabet.
- **(ii)** $F$ is onto and $F(b)=a\iff b_i\ne a$ for some $a$ and $i$.
- **(iii)** $F$ is onto, $F(b)=a\iff b_i=a$ for some $a$ and $i$, and one of the following holds:
  - (iii-a) $g_a$ is constant;
  - (iii-b) $g_c=g_{c'}$ is constant;
  - (iii-c) exactly one of $g_c,g_{c'}$ is constant and $g_x(x)=x$ for some $x\in C$, that is, $F(x,x)=x$: a one-letter subalgebra inside $C$.

Hence 2,964 of the 19,683 rules are non-rigid and 16,719 are rigid. The 792 rules left open by the note split as follows:

| | rules | reason |
|---|---|---|
| rigid | 612 | acyclic, Theorem 1 |
| rigid | 12 | XOR residual, §6.3 |
| rigid | 24 | NAND/NOR residual, §6.4 |
| non-rigid | 24 | (ii) |
| non-rigid | 72 | (iii-a) |
| non-rigid | 12 | (iii-b) |
| non-rigid | 36 | (iii-c) |

*Proof of the reduction to cases.*
1. *Already settled.* (i) is non-rigid by (T3). If $F$ is dictatorial on no sub-alphabet, the note's Theorem 1 gives rigidity, and none of (i)–(iii) holds, since (ii) and (iii) make $F$ dictatorial on $A$.
2. *The remaining rules.* Otherwise Theorem 5 applies. Case (a) is rigid, and Theorem 5's uniqueness shows that (ii) and (iii) fail there.
3. *Case (b), $\varepsilon=0$, with $g_a$ a permutation.* Not (i) excludes the following:
   - $g_c=g_{c'}$ a permutation, since $C$ is then a permutation dictator in voter $i$;
   - $g_c,g_{c'}$ two distinct constants, since $C$ is then a permutation dictator in voter $j$;
   - $g_a(x)=x=g_x(x)$ for some $x$, since $\{a,x\}$ is then a permutation dictator in voter $i$.

   In particular $g_a=\mathrm{id}$ forces $g_x(x)\ne x$ for both $x$.
4. *What is left.* With $g_a$ a permutation and (iii-b) failing, the remaining possibilities are:
   - $g_c,g_{c'}$ distinct permutations: the XOR class, §6.3;
   - one constant and one permutation, which is (iii-c) when a one-letter subalgebra exists and the NAND/NOR classes, §6.4, when it does not.

   The non-rigid cases are proved in §6.1–6.2.

The counts are an enumeration check (see Enumeration-only data); the proof does not depend on them. $\square$

### 6.1 Non-rigid: case (ii)

Up to symmetry, $F(b)=a\iff b_i\ne a$ and $F(b)=G(b_j)\in C$ when $b_i=a$. Apply (T3) to the quotient rule $y(x)=\neg y(s_ix)$, where $y=[z=a]$. This gives alternating phases on $s_i$-lines; phases on distinct lines are independent and fair. On a vertex with $y(x)=0$ put $z(x)=G(z(s_jx))$, following the $s_j$-path $x,s_jx,s_j^2x,\dots$ until the first vertex with $y=1$, whose value is $a$.

The vertices $s_j^kx$ lie on distinct $s_i$-lines, so the path stops after a geometric number of steps, almost surely. Where $y$ is exact:
- a vertex with $y=1$ has $z(s_ix)\in C$, so $F=a$;
- a vertex with $y=0$ has $z(s_ix)=a$, so $F=G(z(s_jx))=z(x)$.

So violations are at most those of $y$, and the root law is $(\tfrac12,\dots)$. Non-rigid.

For $d=3$ the same construction works with $z(x)=G(z(s_jx),z(s_kx))$. The dependency tree is Galton–Watson with offspring $\mathrm{Bin}(2,\tfrac12)$. It is critical and nondegenerate, so it is finite almost surely. This is item 7.

### 6.2 Non-rigid: case (iii), by Theorem 4

In each case below, $D_K\to0$.

* **(iii-a)** $g_a\equiv e$. A type-$a$ side gives $e$ in both copies. A type-$C$ side gives disagreement at most $2D_{K-1}$ (side pair or line pair). So $D_K\le2(1-q)D_{K-1}$, and $q>\tfrac12$ gives geometric decay. For every $d$, the same bound with $d-1$ sides gives $D_K\le[(1-q^{d-1})+(d-1)(1-q)]D_{K-1}$ when $G(\cdot,a,\dots,a)$ is constant, which contracts for $q$ near $1$ (item 7).
* **(iii-b)** $g_c=g_{c'}\equiv e$, and $g_a$ is the swap by step 3 of the reduction. A type-$C$ side gives $e$ in both copies, so $D_K\le qD_{K-1}$.
* **(iii-c)** One side letter $u$ has $g_u\equiv e$. The other, $u'$, has $g_{u'}$ a permutation, and $g_a$ is the swap: the case $g_a=\mathrm{id}$ is (i) by step 3 of the reduction. A one-letter subalgebra means $e=u$ or $g_{u'}=\mathrm{id}$. Three cases:
  - **$e=u$, $g_{u'}=\mathrm{id}$** (on $C$ this is AND up to relabelling). Then $Q'=1-r$. The RDE gives $r=q(1-r)+(1-q)r+(1-q)(1-r)r$, that is, $(1-q)r(1-r)=q(2r-1)$. Every solution in $[0,1]$ has $r>\tfrac12$, since the left side is positive when $0<r<1$ and $r=0,1$ are not solutions. Lemma 4.2 gives $D_K\le[1-(1-q)(2r-1)]D_{K-1}$: geometric.
  - **$e\ne u$, $g_{u'}=\mathrm{id}$** (on $C$, $x\vee\neg s$). Then $Q'=\Pr(W\ne u')=r$.
  - **$e=u$, $g_{u'}=$ swap** (on $C$, $\neg x\wedge s$). Then $Q'=\Pr(W\ne u')=r$.

    In these last two cases Lemma 4.2 gives $D_K\le D_{K-1}(1-\tfrac12(1-q)D_{K-1})$. So $D_K$ decreases to a limit $L$ with $L=L(1-\tfrac12(1-q)L)$, hence $L=0$.

In every case Theorem 4 gives non-rigidity, with root law $(q,(1-q)\nu)$ for any admissible $q$.

### 6.3 Rigid: the XOR class

Up to symmetry: $a=2$, $C=\{0,1\}$, $i=1$, $F(2,s)=2$, and $F(x,s)=x\oplus\chi(s)$ with $\chi(2)=1$, $\chi(0)=0$, $\chi(1)=1$. The case $\chi(0)=1,\chi(1)=0$ is symmetric. On $C$ this is XOR.

Suppose $\mu$ is nonconstant. Then $\rho$ has full support (Theorem 5). Let $\psi=\mathbf 1_C\cdot(-1)^{z}$ and pin $\Phi(\pi)=\operatorname{Cov}_\pi(\psi(z),\psi(z'))/\operatorname{Var}_\rho\psi$ at $\theta=\tfrac12$ (Theorem 3). This is legitimate because $\Phi(\rho\otimes\rho)=0$ and $\Phi(\Delta_\rho)=1$.

For any fixed-point self-coupling, $\psi(F(b))=\psi(b_1)(-1)^{\chi(b_2)}$. By independence of the child pairs,

$$\gamma:=\mathbb E_\pi[\psi(z)\psi(z')]=\gamma\,\kappa,\qquad \kappa:=\mathbb E_\pi\big[(-1)^{\chi(z)+\chi(z')}\big].$$

* If $\gamma=0$, then $\operatorname{Cov}=-(\mathbb E\psi)^2\le0$, which contradicts $\Phi(\pi)=\tfrac12$.
* If $\kappa=1$, then $\chi(z)=\chi(z')$ $\pi$-a.s., so $[z=0]=[z'=0]$. Here $z=0$ iff $b_1=\chi(b_2)$ with $b_1\in C$, and likewise $z'=0$ iff $b'_1=\chi(b'_2)=\chi(b_2)$. Conditioning on $\chi(b_2)=0$ and on $\chi(b_2)=1$, both of positive probability, gives $[b_1=0]=[b'_1=0]$ and $[b_1=1]=[b'_1=1]$ a.s. So the child coupling, which is $\pi$, is diagonal and $\Phi(\pi)=1$. Contradiction.

So the XOR class (12 rules) is rigid.

### 6.4 Rigid: the NAND and NOR classes

These are the (iii-c) configurations with no one-letter subalgebra in $C$. Up to symmetry: $a=2$, $C=\{0,1\}$, $i=1$, $F(2,s)=2$, and

* **NAND class** ($e\ne u$, $g_{u'}$ the swap, $g_a$ the swap): $F(x,0)=1$, $F(x,1)=\neg x$, $F(x,2)=\neg x$. On $C$ this is $\mathrm{NAND}$, and the side letter $2$ is read as $1$.
* **NOR class** ($g_a=\mathrm{id}$): $F(x,s)=\mathrm{NOR}(x,s)$ for $s\in C$ and $F(x,2)=x$.

Let $\mu$ be nonconstant. By Theorem 5, $\rho$ has full support, with $q=\rho(2)\in(0,1)$. A support inside $C$ is excluded by (T1′), because NAND and NOR are non-dictatorial. Let $\pi$ be any fixed-point self-coupling and put $s=\pi(2,C)=q-\pi(2,2)$ and $\beta=\pi(0,1)$.

**Step 1: the mixed block.** Here $z=2$ iff $b_1=2$, and $z'=F(b'_1,b'_2)$ with $b'_2\sim\rho$ independent of $(b_1,b'_1)$. Hence $v=\pi(2,\cdot)|_C$ satisfies $v=vK$ with $K(y,x)=\Pr_{s\sim\rho}(F(y,s)=x)$. $K$ is an irreducible stochastic matrix on $C$ in both classes:
- NAND: $K(0,1)=1$ and $K(1,0)>0$;
- NOR: all four entries are positive.

$\rho_C=\rho|_C/(1-q)$ is stationary for $K$ (the fixed-point equation restricted to $C$). So $\pi(2,x)=s\rho_C(x)$. With $m=1-q-s$ the remaining entries are determined by $\beta$.

**Step 2: NAND.** Put $w=\rho_C(1)$. The fixed-point law satisfies $1-w=w\lambda$ with $\lambda=q+(1-q)w$, that is $(1-q)w^2+(1+q)w-1=0$. Its root has $w>\tfrac12$, since the quadratic equals $(q-1)/4<0$ at $w=\tfrac12$.

Now $z=0\iff b_1=1\wedge b_2\ne0$, and $z'=1\iff b'_1=0\vee(b'_1=1\wedge b'_2=0)$. Hence

$$\beta=\beta\lambda+(wm-\beta)\big(\beta+s(1-w)\big).$$

* *$s=0$.* The solutions are $\beta=0$ (the diagonal) and $\beta=(1-q)(2w-1)$.
* *$s>0$.* The right side minus the left is at least $\beta\,(B(s)-\beta)$ with $B(s)=(1-q)(2w-1)-ws$. So every solution has $\beta\ge B(s)$.

Hence every non-diagonal fixed-point self-coupling has

$$\pi(z\ne z')=2s+2\beta\ \ge\ \eta_{\rm NAND}:=(1-q)(2w-1)>0 .$$

Indeed, if $s\le(1-q)(2w-1)/(2w)$ then $2\beta\ge(1-q)(2w-1)$, and otherwise $2s$ already exceeds $\eta$.

**Step 3: NOR.** Put $r=\rho_C(1)$. The fixed-point law gives $r=(1-r)^2$, so $r=(3-\sqrt5)/2<\tfrac12$ for every $q$. Expanding $\Pr(z=0,z'=1)$ over the four type cases of the side pair, with $\pi_{00}=(1-r)m-\beta$, $\pi_{11}=rm-\beta$ and $\alpha=q-s$:

$$\beta=\alpha\beta+s(1-r)(\pi_{00}+\pi_{11})+sr(\beta+\pi_{11})+\beta(2\pi_{00}+\beta),$$

which simplifies to

$$\beta^2-\beta\big[(1-q)(1-2r)-s(5-4r)\big]-sm(1-r+r^2)=0.$$

* *$s=0$.* The solutions are $\beta\in\{0,(1-q)(1-2r)\}$.
* *$s>0$.* The two roots have nonpositive product, so the admissible root is $\ge(1-q)(1-2r)-s(5-4r)$.

As in Step 2, every non-diagonal fixed-point self-coupling has

$$\pi(z\ne z')\ge\eta_{\rm NOR}:=\frac{(1-q)(1-2r)}{5-4r}>0 .$$

**Step 4: contradiction.** Pin $\Phi(\pi)=\pi(z\ne z')$ at $\theta\in(0,\min(\eta,1-\sum\rho^2))$ (Theorem 3). The pinned coupling is non-diagonal, since $\theta>0$, yet it has disagreement $\theta<\eta$. This contradicts Step 2 or Step 3, so both classes (24 rules) are rigid. $\square$

*Remark (why the boundary falls where it does).* With the line types shared, the bivariate fixed-point equation of the residual recursive tree process has the solution $D=2(1-2r)$, where $r$ is $\nu$ of the constant-side letter in the NAND/NOR normalisation. This is negative for AND and zero for the IMPLIES and $\neg x\wedge s$ types: there the process is endogenous, which by Aldous–Bandyopadhyay's criterion is equivalent to bivariate uniqueness, and Theorem 4 gives non-rigidity. For NAND and NOR, $D>0$: the process is not endogenous, and pinning with noisy types gives rigidity. Within this family, therefore, non-rigid is equivalent to endogenous.

---

## What is new relative to the sources

1. **Theorem 1.** Closest: the note's Theorem 1 (hypothesis: no edges at all). New: only cycles obstruct. It uses the same alive path.
2. **Proposition 2.** Closest: the polymorphism/clone formulations of impossibility in Szegedy–Xu ("Impossibility theorems and the universal algebraic toolkit", arXiv 1506.01315) and Dokow–Holzman (aggregation of binary evaluations). Those concern consistency domains for independent issues, not iterates on trees. No theorem of theirs is used or reproved.
3. **Theorem 3.** Closest: the note's Theorem 1′ (eigenvalue pinned at $\tfrac12$), Aldous–Bandyopadhyay bivariate uniqueness (couplings with shared innovations), and Kalai's noise-stability proof of Arrow. New: arbitrary functionals pinned on fully noised FIID couplings, used as an impossibility criterion.
4. **Theorem 4.** Closest: Aldous–Bandyopadhyay endogeny for recursive tree processes, and the marker constructions of the note's Theorem 3. New: an endogenous residual process embedded in the free-group line structure gives non-rigid weak-closure solutions where no finite block lift exists.
5. **Theorem 5.** No antecedent known to us.
6. **Theorem 6.** Closes the 792 cases that the note lists as open. It shows that rigidity is decided neither by dictatorship nor by the existence of a permutation-dictator subalgebra: 144 dictatorial rules without such a subalgebra are non-rigid, and 36 rules with self-loops are rigid. Our literature check is from memory, with no papers fetched. We know of no classification of forward rules or functional LCLs in the factor-of-IID weak closure, including in Brandt–Chang–Grebík–Grunau–Rozhoň–Vidnyánszky (arXiv 2106.02066), Backhausz–Szegedy–Virág, or Mossel's recursive-reconstruction papers.
7. **Item 7.** Direct extensions of the methods.

## Enumeration-only data

These are sanity checks, not proofs.

* `classify3.cpp` (C++, under one second) checks all 19,683 rules $F:\{0,1,2\}^2\to\{0,1,2\}$:
  - 16,071 non-dictatorial, 2,820 permutation dictators, 792 in the gap;
  - of the gap: 612 acyclic, 24 with $\varepsilon=1$, 72 with $g_a$ constant, 12 with $g_c=g_{c'}$ constant, 12 XOR, and 5 mixed classes of 12 each;
  - no rule violates the structural claims of Theorem 5 (out-degree at most 1; every cycle is a single self-loop);
  - the intrinsic predicate (i)∨(ii)∨(iii) of Theorem 6 marks exactly 2,964 rules non-rigid and agrees with the case-by-case verdict on every rule (0 mismatches).
* `couplings.cpp` (C++) builds, for each mixed class and $q\in\{\tfrac14,\tfrac12,\tfrac34\}$, the fixed-point self-couplings with the ansatz of §6.4 Step 1 (residual $<10^{-16}$). Minimal nonzero disagreement found:
  - NAND class: 0.272, 0.123 and 0.031;
  - NOR class: 0.354, 0.236 and 0.118 (that is, $2(1-q)(1-2r)$ at $s=0$);
  - the three non-rigid mixed classes: arbitrarily small disagreement. For the IMPLIES type $\beta\approx\sqrt s$, so the diagonal is not isolated, consistent with Theorem 4.

## Open questions

1. **(A) beyond three letters.** Is rigidity, for every finite $A$ and $d$, equivalent to "for every nonconstant fixed-point law $\rho$ and every map $f$ of $A$ that is nonconstant on $\operatorname{supp}\rho$, the $f$-disagreements of fixed-point self-couplings fill $(0,\theta_{\rm ind}(f))$"? This is the converse of Theorem 3, and it holds for $|A|=3$, $d=2$. Is rigidity decidable?
2. **Three letters, $d\ge3$.** Classify the residual processes for $\varepsilon=0$, and for $\varepsilon=1$ with $d\ge4$, where the dependency tree is supercritical. Is the dividing line again endogeneity?
3. **Clone criterion.** In the 3×2 case the final criterion is algebraic: it is stated by sub-algebras, one-letter subalgebras inside $C$ and constant translates $g_s$. Is rigidity an invariant of the clone generated by $F$ together with $d$?
4. **(B) quantitative Arrow on the tree.** Find explicit $\delta_F$ for NAND, NOR and majority with polynomial dependence on the distance from dictators. The pinning proofs are qualitative.
5. **(C) evasiveness.** Not addressed.

## Credits

D. Aldous and A. Bandyopadhyay (recursive distributional equations, endogeny and bivariate uniqueness, Ann. Appl. Probab. 2005). G. Kalai (Fourier-theoretic proof of Arrow's theorem). E. Mossel (quantitative Arrow theorem). R. Wilson (Arrow without Pareto). E. Dokow and R. Holzman (aggregation of binary evaluations). M. Szegedy and Y. Xu (universal-algebra impossibility theorems). Á. Backhausz, B. Szegedy and B. Virág (factors of IID on trees). S. Brandt, Y.-J. Chang, J. Grebík, C. Grunau, V. Rozhoň and Z. Vidnyánszky (local problems on trees, arXiv 2106.02066). L. Bowen (sofic entropy, the source of the star inequality used in the note). Repository notes: ForwardRuleRigidityAndCapacityEntropy (Theorems 1′, 2, 3, 4, inputs (S) and (N)) and FrontierTheoremsThirdRound (the free-group forward-rule theorem).
