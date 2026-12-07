# Variants of Hilbert's tenth problem above Σ1: exact arithmetical and Ershov levels

Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Corrections from the audit are marked "Corrected:".

## 0. Conventions

* $D_P\subseteq\mathbb Z^n$ is the zero set of $P\in\mathbb Z[x_1,\dots,x_n]$ (systems are coded as single equations by sums of squares over $\mathbb Z$ and $\mathbb Q$). $\#P=|D_P|\in\{0,1,\dots,\aleph_0\}$.
* $\Sigma_n,\Pi_n$: arithmetical hierarchy. $D_2$ (d.c.e.) $=\{A\setminus B: A,B\ \text{c.e.}\}$, the second level of the Ershov hierarchy. Completeness is for $\le_m$.
* $W_e$ is the $e$-th c.e. set. Classical index sets (Soare, *Recursively Enumerable Sets and Degrees*, Ch. IV and XII): $\{e:W_e=\emptyset\}$ is $\Pi_1$-complete; $\mathrm{Fin}$ is $\Sigma_2$-complete; $\mathrm{Inf}$ and $\{(a,b):W_a=W_b\}$, $\{(a,b):W_a\subseteq W_b\}$ are $\Pi_2$-complete; $\mathrm{Cof}$ and $\mathrm{Rec}=\{e:W_e\ \text{computable}\}$ are $\Sigma_3$-complete; $\mathrm{Comp}=\{e:W_e\equiv_T K\}$ is $\Sigma_4$-complete. These are KNOWN.
* "BB" = assuming Bhargava–Burungale, arXiv 2611.16130 ($\mathbb Z$ Diophantine in $\mathbb Q$).

## 1. Counting solutions over Z

**Theorem 1.0 (Davis 1972, KNOWN).** For every $M\subseteq\{0,1,\dots,\aleph_0\}$ with $M$ and its complement nonempty, $\{P:\#P\in M\}$ is undecidable (Proc. AMS 35 (1972) 552–554; statement as summarised in the Davis overview, arXiv 2506.08588).

The exact levels, which Davis's theorem does not give:

**Proposition 1.1.**
(a) $\{P:\#P\ge k\}$ is $\Sigma_1$-complete for each $k\ge1$; $\{P:\#P=0\}$ is $\Pi_1$-complete.
(b) $\mathrm{Inf}_{\mathbb Z}=\{P:\#P=\aleph_0\}\in\Pi_2$ and $\mathrm{Fin}_{\mathbb Z}\in\Sigma_2$.
(c) $\mathrm{Ex}_k=\{P:\#P=k\}\in D_2$ for each $k$.
(d) $\mathrm{Inf}_{\mathbb Z}$ is $\Sigma_1$-hard and $\mathrm{Fin}_{\mathbb Z}$ is $\Pi_1$-hard; $\mathrm{Ex}_k$ is $\Pi_1$-hard for every $k\ge1$. Hence none of $\mathrm{Inf},\mathrm{Fin},\mathrm{Ex}_k$ ($k\ge1$) is c.e., and $\mathrm{Inf}$ is not co-c.e.

*Proof.* (a)–(c): "$\ge k$ solutions" is a search for $k$ distinct solutions; "infinitely many" is $\forall m\,\exists$ a solution of height $\ge m$; "$=k$" is "$\ge k$ and not $\ge k+1$". Hardness in (a): $Q\mapsto Q(x)^2+\big(\prod_{i=1}^k(t-i)\big)^2$ with a fresh variable $t$. Its zero set is $D_Q\times\{1,\dots,k\}$, which has $\ge k$ elements iff $Q$ is solvable.
(d) Given $Q(x)$ with $x=(x_1,\dots,x_n)$, let
$$P_Q(x,y,z)=\Big(\prod_{i=1}^k\big((y-i)^2+z^2+\textstyle\sum_jx_j^2\big)\Big)\cdot\big(Q(x)^2+y^2\big).$$
Its zeros are the $k$ points $(0,i,0)$ and the set $D_Q\times\{0\}\times\mathbb Z$ (the $z$-coordinate is free), which are disjoint because $y\ne0$ on the first part. So $\#P_Q=k$ if $Q$ is unsolvable and $\aleph_0$ otherwise. This reduces $\mathrm{H10}$ to $\mathrm{Inf}$ and its complement to $\mathrm{Ex}_k$ and to $\mathrm{Fin}$. $\square$

Corrected (audit 2026-12-07): the last sentence of (d), "none of $\mathrm{Inf},\mathrm{Fin},\mathrm{Ex}_k$ is c.e.", does not follow for $\mathrm{Inf}$. $\Sigma_1$-hardness of $\mathrm{Inf}$ shows that $\mathrm{Inf}$ is not co-c.e.; it says nothing against $\mathrm{Inf}$ being c.e. The proved statement is: $\mathrm{Fin}$ and $\mathrm{Ex}_k$ ($k\ge1$) are not c.e., and $\mathrm{Inf}$ is not co-c.e. That $\mathrm{Inf}$ is not c.e. follows from Theorem 1.2(a), i.e. under the finite-fold hypothesis (now claimed proved via the single-fold theorem over $\mathbb N$, see SolutionCountLevelsUnderSingleFoldRepresentations); without it, it is Open problem 1.3.

**Definition.** A Diophantine representation $x\in A\iff\exists y\,F(x,y)=0$ is *finite-fold* (resp. *single-fold*) if for every $x$ there are finitely many (resp. at most one) $y$. Whether every c.e. set has a finite-fold (resp. single-fold) representation is open (Matiyasevich, *Towards finite-fold Diophantine representations*, J. Math. Sci. 171 (2010)); for exponential Diophantine representations single-fold-ness was proved by Matiyasevich (1974).

**Theorem 1.2.**
(a) If every primitive recursive relation has a finite-fold Diophantine representation, then $\mathrm{Inf}_{\mathbb Z}$ is $\Pi_2$-complete and $\mathrm{Fin}_{\mathbb Z}$ is $\Sigma_2$-complete.
(b) If every c.e. set has a single-fold Diophantine representation, then $\mathrm{Ex}_k$ is $D_2$-complete for every $k\ge1$.
(c) Unconditionally, the solution-count tier of a Diophantine equation is a strictly finer question than its value-set tier: the *projection* versions $\mathrm{VInf}=\{P:\pi_1(D_P)\ \text{infinite}\}$ and $\mathrm{VEx}_k=\{P:|\pi_1(D_P)|=k\}$ are $\Pi_2$-complete and $D_2$-complete respectively.

*Proof.* (a) Let $\forall n\,\exists m\,R(n,m)$ be $\Pi_2$-complete with $R$ primitive recursive (uniformly in a parameter, suppressed). Let $S=\{(n,c)\}$ where $c$ is the least code of a tuple $(m_0,\dots,m_n)$ with $R(i,m_i)$ for all $i\le n$. $S$ is primitive recursive, contains at most one pair with first coordinate $n$, and is infinite iff the $\Pi_2$ statement holds (it is an initial segment in $n$). A finite-fold representation $F$ of $S$ has finitely many solutions over each element of $S$, so $\#F=\aleph_0$ iff $S$ is infinite. The parameter enters computably.
(b) $D_2$-complete: $\{(a,b):a\in K,b\notin K\}$. Let $F(a,y)$ be single-fold for $K$, and $B_b$ the polynomial $P_{Q_b}$ of 1.1(d) with $k=1$, where $Q_b$ is solvable iff $b\in K$. In disjoint variables, $F(a,y)^2+B_b(\cdot)^2$ has $\#=[a\in K]\cdot\#B_b$ solutions. That is $1$ iff $a\in K$ and $b\notin K$, and $0$ or $\aleph_0$ otherwise. For $k>1$ multiply the count by $k$ with a factor $\prod_{i\le k}(t-i)$ in a fresh variable.
(c) DPRM is uniform: $e\mapsto P_e$ with $\pi_1(D_{P_e})=W_e$. Then use $\mathrm{Inf}$ and $\{e:|W_e|=k\}$. The latter is $D_2$-complete: send $(a,b)$ to an index of $\{0,\dots,k-2\}\cup\{k-1: a\in K\}\cup\{k: a\in K\wedge b\in K\}$. $\square$

Corrected (audit 2026-12-07): two points.
(i) In (c) the original set $\{0,\dots,k-2\}\cup\{k-1:a\in K\}\cup\{k:b\in K\}$ has $k$ elements iff exactly one of $a\in K$, $b\in K$ holds, so it reduces the symmetric difference, not $\{(a,b):a\in K,\ b\notin K\}$. With $k$ enumerated only after both $a$ and $b$ have appeared (as now written), the size is $k-1+[a\in K]+[a\in K\wedge b\in K]$, which equals $k$ iff $a\in K$ and $b\notin K$.
(ii) In (b) the hypothesis must be read with integer unknowns: "every c.e. set has a single-fold Diophantine representation over $\mathbb Z$" (equivalently, given SF over $\mathbb N$: $\mathbb N$ has a single-fold Diophantine definition over $\mathbb Z$). The single-fold theorem now claimed (OpenAI preprint, 24 Sep 2026) is over $\mathbb N$ only and does not supply this; replacing natural unknowns by four squares multiplies counts by $r_4$, which destroys exact counts. Over $\mathbb N$ the analogue of (b) follows from SF directly (SolutionCountLevelsUnderSingleFoldRepresentations, Theorem 2.3).

**Open problem 1.3.** Is $\mathrm{Inf}_{\mathbb Z}$ c.e.? Is $\mathrm{Ex}_1$ $\Sigma_1$-hard? Unconditionally, $\mathrm{Inf}_{\mathbb Z}$ lies between "$\Sigma_1$-hard" and "$\Pi_2$". Its exact level is tied to finite-fold representations: (a) shows they force the top, and every known proof of a lower bound above $\Sigma_1$ for solution counts goes through them. This is the place in the Diophantine stock where the arithmetical level of a natural question is undetermined. (The exponential Diophantine analogue is $\Pi_2$-complete because of Matiyasevich's single-fold theorem.)

Update (audit 2026-12-07): an OpenAI preprint (24 Sep 2026; simplified proof Cantone–Omodeo, arXiv 2611.38234) claims single-fold representations over $\mathbb N$. Since finite-fold over $\mathbb N$ gives finite-fold over $\mathbb Z$ by four squares, that theorem, if correct, answers the first question negatively ($\mathrm{Inf}_{\mathbb Z}$ is $\Pi_2$-complete, so not c.e.) and makes $\mathrm{Ex}_1$ over $\mathbb N$ $\Sigma_1$-hard. $\mathrm{Ex}_1$ over $\mathbb Z$ remains tied to a single-fold definition of $\mathbb N$ in $\mathbb Z$.

**Corollary 1.4 (other rings).** For $R\in\{\mathbb Q\ (\text{BB}),\ \mathcal O_K,\ \mathbb Z[S^{-1}]\ (\text{BB}, S\ \text{c.e.})\}$, the value versions are exactly as in 1.2(c), using an integer-valued coordinate. For the counting versions: $\mathrm{Inf}_R\in\Pi_2$, $\Sigma_1$-hard, and $\mathrm{Fin}_R$, $\mathrm{Ex}_{k,R}$ are $\Pi_1$-hard. The polynomial of 1.1(d) works verbatim with $Q$ replaced by the $R$-translation of an integer instance (sums of squares become sums of squares over $\mathbb Q$, and still define the conjunction). $\Pi_2$-completeness of $\mathrm{Inf}_R$ follows if, in addition to the hypothesis of 1.2(a), $\mathbb Z$ has a *finite-fold* Diophantine definition in $R$ (for $\mathcal O_K$ the standard definitions are not finite-fold either).

Corrected (audit 2026-12-07): "works verbatim" is false as written. The $R$-translation of $Q$ introduces witness unknowns $w$ (for "$x_j\in\mathbb Z$"), and these are unconstrained on the first factor, so the $k$ points $(0,i,0)$ become infinitely many zeros $(0,i,0,w)$ and the count is always $\aleph_0$. Repair: add $\sum w_l^2$ to each sum of squares in the first factor, i.e. use $\prod_{i\le k}\big((y-i)^2+z^2+\sum x_j^2+\sum w_l^2\big)\cdot\big(\widetilde Q(x,w)^2+y^2\big)$, where $\widetilde Q=0$ is the system "$Q(x)=0$ and each $x_j$ satisfies the definition of $\mathbb Z$ with witnesses". Over $\mathbb Q$ and every formally real $R$ a sum of squares vanishes only if every term does; over $\mathcal O_K$ with $K$ not formally real use the norm-form conjunction instead. Then the first part has exactly $k$ zeros, the second part is empty or infinite ($z$ free), and the statements hold. For $\mathcal O_K$ the input is Koymans–Pagano, Theorem 1.2 ("$\mathbb Z$ is Diophantine over $\mathcal O_K$"); Alpöge–Bhargava–Ho–Shnidman, Corollary 1.2, as stated, gives a Diophantine model, which also suffices here if the model's domain and graphs replace the definition of $\mathbb Z$. For $\mathbb Z[S^{-1}]$ use in addition that $x\ne0$ is Diophantine in every subring of $\mathbb Q$: $x\ne0$ iff $xu=1+a^2+b^2+c^2+d^2$ for some $u,a,b,c,d$ in the ring.

## 2. Inclusion and equality of Diophantine sets

Let $R$ be $\mathbb Z$, $\mathcal O_K$, $\mathbb Q$ (BB), or any computable ring in which $\mathbb Z$ is Diophantine. A *Diophantine set* is $E_{P}=\{x\in R^k:\exists w\,P(x,w)=0\}$; a *zero set* is $D_P$.

**Proposition 2.1.** (a) $\{(P,Q):E_P\subseteq E_Q\}$ and $\{(P,Q):E_P=E_Q\}$ are $\Pi_2$-complete. (b) For zero sets, $\{(P,Q):D_P\subseteq D_Q\}$ and $\{(P,Q):D_P=D_Q\}$ are $\Pi_1$-complete.

*Proof.* (a) Upper: $\forall x\,(x\in E_P\to x\in E_Q)$ with $\Sigma_1$ memberships. Hardness: by DPRM and the Diophantine copy of $\mathbb Z$ in $R$, compute $P_a$ with $E_{P_a}=W_a\subseteq\mathbb N\subseteq R$, and use $\{(a,b):W_a\subseteq W_b\}$, resp. $W_a=W_b$. (b) Upper: membership in a zero set is decidable in a computable ring, so the inclusion is $\Pi_1$. Hardness: $Q\mapsto(D_Q,\emptyset)$ with $\emptyset=D_{1}$: $D_Q\subseteq\emptyset$ iff $Q$ is unsolvable; equality the same. $\square$

So "inclusion of Diophantine sets" splits: for zero sets it is $\Pi_1$-complete, for projected (Diophantine) sets $\Pi_2$-complete.

## 3. Mapping-degree sets

$D(M,N)=\{\deg f:f:M\to N\}$ for closed oriented connected $n$-manifolds. Upper bound (Löh–Uschold; KNOWN): from triangulations of $M,N$ one computes uniformly an enumeration of $D(M,N)$ (simplicial maps from iterated subdivisions of $M$; every map is homotopic to one).

**Hypothesis (U).** The one-signed theorem of OneSignedComputablyEnumerableDegreeSets is uniform: there is an algorithm $e\mapsto(M_e,N_e)$ (triangulated 8-manifolds) with $D(M_e,N_e)=\{0\}\cup W_e$ for every c.e. $W_e\subseteq\mathbb Z_{>0}$ (with $W_e$ coded into positive integers).

The algebraic part of that construction (the trilinear form $\mu$ from the polynomial) is explicit. The topological steps (Sullivan's realisation of cup forms, the aspherical building blocks, principal torus bundles, connected sums) are constructive in principle. We did not check that they are effective, so (U) is a hypothesis.

**Theorem 3.1 (transfer, under (U)).** For a class $\mathcal A$ of subsets of $\mathbb Z$ containing $0$, let $\mathrm{DS}(\mathcal A)=\{(M,N):D(M,N)\in\mathcal A\}$, $\mathrm{Ix}(\mathcal A)=\{e:W^{\mathbb Z}_e\in\mathcal A\}$ and $\mathrm{Ix}^+(\mathcal A)=\{e:\{0\}\cup W_e\in\mathcal A\}$ (with $W_e\subseteq\mathbb Z_{>0}$). Then $\mathrm{Ix}^+(\mathcal A)\le_m\mathrm{DS}(\mathcal A)\le_m\mathrm{Ix}(\mathcal A)$. The second reduction is unconditional.

**Corollary 3.2 (under (U); upper bounds unconditional).**

| Question about $D(M,N)$ | Level |
|---|---|
| $d\in D(M,N)$ (uniform) | $\Sigma_1$-complete (unconditional, package MyhillCollapseForDiophantineProblems) |
| $D(M,N)=\{0\}$ | $\Pi_1$-complete |
| $D(M,N)$ finite | $\Sigma_2$-complete |
| $D(M,N)$ infinite | $\Pi_2$-complete |
| $D(M,N)\subseteq D(M',N')$; $D(M,N)=D(M',N')$ | $\Pi_2$-complete |
| $D(M,N)\supseteq$ a cofinal segment of $\mathbb Z_{>0}$ | $\Sigma_3$-complete |
| $D(M,N)$ is a decidable set | $\Sigma_3$-complete |
| $D(M,N)$ is Turing complete | $\Sigma_4$-complete |

*Proof.* Upper bounds: Löh–Uschold uniformity and the classical form of each predicate on a c.e. set. Lower bounds: apply Theorem 3.1 with the corresponding classical index set. Note $\{0\}\cup W_e$ is computable iff $W_e$ is, Turing complete iff $W_e$ is, and so on. For inclusion/equality use pairs. $\square$

So among questions about one fixed kind of object (a degree set), the arithmetical hierarchy is realised up to $\Sigma_4$ by natural predicates. The finiteness classifications of the earlier packages (circle bundles over $\Sigma\times T^{2k}$) are instances of the $\Sigma_2$ question that turned out decidable on that family.

## 4. Computable fields: uniform H10 and classification index sets

Let $\mathrm{FI}$ be the set of $e$ such that $\varphi_e$ codes a computable field on $\omega$ (total operations satisfying the field axioms). $\mathrm{FI}$ is $\Pi_2$-complete: totality is $\Pi_2$, the axioms are then $\Pi_1$, and $\{e:\varphi_e\ \text{total}\}$ reduces to $\mathrm{FI}$ by a presentation of $\mathbb F_p^{(\infty)}$ whose operations on elements $\le n$ wait for $\varphi_e(0),\dots,\varphi_e(n)$. Write $K_e$ for the field coded by $e\in\mathrm{FI}$.

We use the uniform family $A\mapsto K_A=\mathbb F_p^{(N_A)}$ of HilbertTenthDegreesOfComputableFields (Theorem 2.2): from a c.e. index $a$ one computes $f(a)\in\mathrm{FI}$ with $\mathrm{H10}(K_{f(a)})\equiv_{ptt}W_a$, $W_a\le_1\mathrm{H10}(K_{f(a)})$, and $K_{f(a)}$ determined up to isomorphism by $W_a$ (since $N_A$ determines $A$).

**Theorem 4.1.**
(a) Uniform H10, $U=\{(e,\varphi):e\in\mathrm{FI},\ \varphi\in\mathrm{H10}(K_e)\}$, is $\Pi_2$-complete as a set. As a promise problem on $\mathrm{FI}$ it is $\Sigma_1$, uniformly in $e$.
(b) $\{e\in\mathrm{FI}:\mathrm{H10}(K_e)\ \text{decidable}\}$ is $\Sigma_3$-complete.
(c) $\{e\in\mathrm{FI}:\mathrm{H10}(K_e)\equiv_T K\}$ is $\Sigma_4$-complete.
(d) $\{(e,e')\in\mathrm{FI}^2:\mathrm{H10}(K_e)=\mathrm{H10}(K_{e'})\}$ (existential equivalence) is $\Pi_2$-complete. On the family $K_{f(a)}$ it coincides with isomorphism.
(e) $\{e\in\mathrm{FI}:\mathrm{H10}(K_e)\ \text{is }1\text{-complete}\}$ is $\Sigma_3$. Its exact level is not established here: by HilbertTenthDegreesOfComputableFields it is the image of $\{a:K\le_{ptt}W_a\}$ on the family, and we did not verify the $\Sigma_3$-hardness of ptt-completeness.

*Proof.* (a) Upper: $\mathrm{FI}$ is $\Pi_2$ and the second conjunct is $\Sigma_1$ given totality. Hardness: fix $\varphi$ = "$0=0$". Promise: search for solutions in $K_e$.
(b) Upper: $\exists i\,[\varphi_i$ total $0/1$-valued and $\forall\varphi\,(\varphi_i(\varphi)=1\leftrightarrow\varphi\in\mathrm{H10}(K_e))]$. The matrix is $\Pi_2$ (a $\Delta_2$ biconditional under $\forall$), and the conjunction with $\mathrm{FI}$ is $\Sigma_3$. Hardness: $a\mapsto f(a)$ reduces $\mathrm{Rec}$, since $\mathrm{H10}(K_{f(a)})\equiv_TW_a$.
(c) Upper: $\mathrm{H10}(K_e)$ is uniformly c.e. given $e\in\mathrm{FI}$, hence always $\le_TK$. So the condition is $\exists i\,[\Phi_i^{\mathrm{H10}(K_e)}=K]$, and the bracket is $\Pi_3$ by exactly the computation that shows $\mathrm{Comp}\in\Sigma_4$ (Soare, Ch. XII). With $\mathrm{FI}\in\Pi_2$ the whole is $\Sigma_4$. Hardness: $a\mapsto f(a)$ reduces $\mathrm{Comp}$.
(d) Upper: equality of two uniformly c.e. sets. Hardness: $\mathrm{H10}(K_{f(a)})=\mathrm{H10}(K_{f(b)})$ iff $\mathrm{Div}(N_{W_a})=\mathrm{Div}(N_{W_b})$ (H10 determines $\mathrm{Div}$ through the polynomials $g_n$, and $\mathrm{Div}$ determines $\mathrm{H10}$) iff $W_a=W_b$. The last equivalence: the fields are isomorphic iff the Steinitz numbers agree.
(e) Upper as in (b) with an $m$-reduction in place of the decision procedure. $\square$

Update (audit 2026-12-07): the exact level in (e) is settled in the companion package HilbertTenthIndexSetsAndDegreeSpectra (Theorem 5.2): the set is $\Sigma_3$-complete. The reduction is from $\mathrm{Cof}$. For each $e$ it builds a c.e. set $A_e$ such that $A_e$ is $m$-complete when $e\in\mathrm{Cof}$, and when $e\notin\mathrm{Cof}$ a c.e. set $D$ is constructed by a finite-injury argument with $D\not\le_{ptt}A_e$. This construction was not re-derived in this audit.

Remark (KNOWN, cited without re-reading). For arbitrary computable fields the isomorphism problem is $\Sigma^1_1$-complete (Calvert's index-set computations for computable fields; Friedman–Stanley Borel completeness of fields). Existential equivalence, by (d), is only $\Pi_2$. This is a clean example of two natural equivalence relations on the same family sitting at $\Pi^0_2$ and $\Sigma^1_1$.

## 5. Summary table

| Variant | Level | Status |
|---|---|---|
| $\#P\ge k$ ($k\ge1$) | $\Sigma_1$-complete | PROVED (easy) |
| $\#P=0$ | $\Pi_1$-complete | KNOWN |
| $\#P=k$ ($k\ge1$) | in $D_2$, $\Pi_1$-hard; $D_2$-complete under single-fold | PROVED / CONDITIONAL |
| $\#P=\aleph_0$ | in $\Pi_2$, $\Sigma_1$-hard; $\Pi_2$-complete under finite-fold | PROVED / CONDITIONAL; exact level OPEN |
| $|\pi_1D_P|=k$, $\pi_1D_P$ infinite | $D_2$-complete, $\Pi_2$-complete | PROVED |
| Zero-set inclusion / projected-set inclusion | $\Pi_1$-complete / $\Pi_2$-complete | PROVED |
| Degree-set questions (table 3.2) | $\Pi_1$ … $\Sigma_4$, each complete | CONDITIONAL on (U); upper bounds unconditional |
| Uniform H10 over computable fields | $\Pi_2$-complete; promise $\Sigma_1$ | PROVED |
| "H10 decidable" over computable fields | $\Sigma_3$-complete | PROVED |
| "H10 Turing complete" over computable fields | $\Sigma_4$-complete | PROVED |
| Existential equivalence of computable fields | $\Pi_2$-complete | PROVED |

## References

M. Davis, On the number of solutions of Diophantine equations, Proc. AMS 35 (1972). Yu. Matiyasevich, Existence of noneffectivizable estimates in the theory of exponential Diophantine equations (1974); Towards finite-fold Diophantine representations (2010). R. Soare, *Recursively Enumerable Sets and Degrees*. C. Löh, M. Uschold (degree sets are c.e.). W. Calvert (computable fields, index sets); H. Friedman, L. Stanley (Borel reducibility). Bhargava, Burungale (arXiv 2611.16130). Repository packages named in the text.
