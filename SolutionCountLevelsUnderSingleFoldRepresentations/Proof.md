# Exact arithmetical levels of solution-count problems, after single-fold representations

Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Corrections from the audit are marked "Corrected:".

## 0. Setting, hypotheses, literature state

For a ring or semiring $R$ (here $\mathbb N$, $\mathbb Z$, or a polynomial ring $D[T]$) and a polynomial $P$ with coefficients in $R$, write $\#_RP=|\{x\in R^n:P(x)=0\}|\in\omega+1=\{0,1,2,\dots,\omega\}$ ($\omega$ for "infinitely many"). For $M\subseteq\omega+1$ put
$$S^R_M=\{P:\#_RP\in M\},\qquad C_M=\{e:|W_e|\in M\},$$
where $W_e$ is the $e$-th c.e. set. Davis (Proc. AMS 35, 1972) proved that $S^{\mathbb N}_M$ is undecidable for every $M\ne\emptyset,\omega+1$. Smoryński (JSL 42, 1977) proved for *exponential* Diophantine equations that the analogue of $S_M$ is c.e. iff $M=\emptyset$ or $M=\{\beta,\beta+1,\dots,\omega\}$. Raatikainen (JSL 68, 2003) proved that for exponential Diophantine equations "infinitely many solutions" is $\Pi_2$-complete and "finitely many" is $\Sigma_2$-complete. These three are KNOWN.

A Diophantine representation $a\in S\iff\exists w\,F(a,w)=0$ is *single-fold* (resp. *finite-fold*) if for every $a$ there is at most one (resp. finitely many) $w$.

**Hypothesis SF.** Every c.e. $S\subseteq\mathbb N^n$ has a single-fold Diophantine representation over $\mathbb N$ (all unknowns in $\mathbb N$).
**Hypothesis FF.** The same with finite-fold. SF implies FF.

Literature state (checked 2026-12-07).
1. SF and FF were open from 1974 (Matiyasevich, *Existence of noneffectivizable estimates in the theory of exponential Diophantine equations*, Zap. LOMI 40 (1974); J. Soviet Math. 8 (1977)) to 2026. Matiyasevich, *Towards finite-fold Diophantine representations*, J. Math. Sci. 171 (2010) 745–752, surveys the problem. Miller–Shlapentokh (Ann. Pure Appl. Logic 2021, arXiv 1706.03302, Question 1.2) restate it as open.
2. Known reductions. SF (resp. FF) follows from a single-fold (resp. finite-fold) representation of $\{(a,b):b=2^a\}$ (Matiyasevich 1974; as stated by Miller–Shlapentokh §1 and Cantone–Omodeo). Davis, Matiyasevich and Robinson (Proc. Symp. Pure Math. 28, 1976) observed that SF follows if Davis's quartic $9(u^2+7v^2)^2-7(r^2+7s^2)^2=2$ has only finitely many integer solutions. Cantone–Omodeo (Rend. Ist. Mat. Univ. Trieste 53 (2021) Art. 28) and Cantone–Casagrande–Fabris–Omodeo (Le Matematiche 76, 2021) propose further candidate quartics. Cantone–Omodeo record (their §6) the variant of Robinson's exponential-growth condition that Matiyasevich 2010 (p. 749) needs for finite-fold-ness: a finite-fold Diophantine $\rho(v,u)$ with $\rho(v,u)\Rightarrow v<u^u$ and, for every $w$, some $u<\gamma w^\beta$, $v>\delta\alpha^w$ with $\rho(v,u)$.
3. **SF is now claimed proved.** OpenAI, *Single-fold Diophantine representations*, preprint dated 24 September 2026, Theorem 1.1: for every c.e. $S\subseteq\mathbb N^n$ there is $P\in\mathbb Z[A,W]$ with $\#\{w\in\mathbb N^m:P(a,w)=0\}=1$ for $a\in S$ and $0$ otherwise. Corollary 1.2 there: solvability over $\mathbb N$ is undecidable under the promise "at most one solution", already for bounded degree and number of unknowns. The authors state that the main theorem is formalised in Lean. A simplified proof is given by Cantone–Omodeo, arXiv 2611.38234 (Nov./Dec. 2026). The constants of the polynomial are proved to exist but are not displayed. We did not check either proof. Every result below that uses SF or FF is labelled CONDITIONAL and names the hypothesis.

Corrected (audit 2026-12-07): the audit read the OpenAI preprint, Sections 2–7 (unique rational codes, the rank-one curve $y^2=x^3-25x$, the height window that selects the index $k^2$, the Pell quotient for $c=b^n$, binary containment, the counter-machine encoding) and re-derived the window estimate $\log(L_0/D_0)=2a_E(k^2-r)+e$, $|e|\le6c_E$, and the Pell quotient bound $0\le F/H-b^n<1$. No gap was found at that level of detail. The statement proved is exactly Hypothesis SF as written above: $S\subseteq\mathbb N^n$, all unknowns in $\mathbb N$, every auxiliary variable counted. It says nothing about integer unknowns; the preprint says so explicitly after Corollary 1.2. On formalisation: the authors' scope note states that Theorem 1.1 is formalised and that Corollary 1.2 is not; Cantone–Omodeo (their introduction) record community reports of independent Comparator runs and state that no independent human review of whether the formal statement matches the theorem is documented. We could not inspect the formal statement. SF therefore stays a named hypothesis here.
4. **Unconditional single-fold theorems in other rings** (Miller–Shlapentokh 2021). Theorem 4.9: if $D$ is an integral domain of characteristic $0$ and $T$ is transcendental over its fraction field, every c.e. set of rational integers has a single-fold Diophantine definition over $D[T]$. Theorem 5.2 and Corollary 5.12: every c.e. relation over $\mathcal O_k[T]$ ($k$ totally real) is finite-fold Diophantine, and "infinitely many solutions in $\mathcal O_k[T]$" is $\Pi_2$-complete there (KNOWN).

## 1. Cardinality index sets (pure computability)

Let $\chi=\chi_M$ on $\omega+1$. Let $m(M)=|\{k\in\omega:\chi(k)\ne\chi(k+1)\}|\in\omega\cup\{\infty\}$. If $m(M)<\infty$, let $\chi(\infty)$ be the eventual value of $\chi$ on $\omega$. A set is *$m$-c.e.* if it has a computable approximation $a(x,s)$ with $a(x,0)=0$, at most $m$ changes, and limit equal to its characteristic function. These form the $m$-th level $\Sigma^{-1}_m$ of the Ershov hierarchy ($1$-c.e. = c.e., $2$-c.e. = d.c.e.).

**Theorem 1.1.** Let $M\subseteq\omega+1$ with $M\cap\omega$ computable.
(A) If $m(M)<\infty$ and $\chi(\omega)=\chi(\infty)$, then $C_M$ is $m(M)$-c.e.-complete if $\chi(0)=0$, and co-$m(M)$-c.e.-complete if $\chi(0)=1$. For $m(M)=0$, $C_M$ is $\emptyset$ or $\omega$.
(B) Otherwise ($m(M)=\infty$, or $\chi(\omega)\ne\chi(\infty)$), $C_M$ is $\Sigma_2$-complete if $\omega\notin M$ and $\Pi_2$-complete if $\omega\in M$.
For arbitrary $M$, $M\cap\omega\le_mC_M$ via $k\mapsto$ an index of $\{0,\dots,k-1\}$. So $C_M$ is not arithmetical when $M\cap\omega$ is not.

*Proof.* Let $W_{e,s}$ be the stage-$s$ approximation, so $n_s=|W_{e,s}|$ is nondecreasing with $n_0=0$.
(A) Upper bound: $g(e,s)=\chi(n_s)$ is computable, and $g(e,0)=\chi(0)$. Along a nondecreasing sequence $\chi(n_s)$ changes only when $n_s$ passes a change point, so it changes at most $m=m(M)$ times. If $|W_e|=n<\omega$ the limit is $\chi(n)$. If $|W_e|=\omega$ the limit is $\chi(\infty)=\chi(\omega)$. So $g$ approximates $C_M$ with at most $m$ changes, starting at $\chi(0)$.
Hardness for $\chi(0)=0$: let $0=t_0<t_1<\dots<t_m$ be the points where $\chi$ changes ($\chi(t_j-1)\ne\chi(t_j)$ for $j\ge1$), so $\chi\equiv j\bmod2$ on $[t_j,t_{j+1})$ and on $[t_m,\omega]$. Let $A$ be $m$-c.e. with approximation $a(x,s)$, and let $c(s)$ be the number of changes of $a(x,\cdot)$ up to $s$. Then $a(x,s)=c(s)\bmod2$. Build $W_{f(x)}$: at stage $s$ enumerate fresh numbers until it has exactly $t_{c(s)}$ elements. This is possible because $c(s)$ is nondecreasing. The final size is $t_c$ with $c=\lim c(s)\le m$, and $\chi(t_c)=c\bmod2=A(x)$. For $\chi(0)=1$, apply this to the complement of $M$.
(B) Upper bound: if $\omega\notin M$, then $e\in C_M\iff\exists k\,[k\in M\wedge|W_e|=k]$, which is $\Sigma_2$ because $|W_e|=k$ is $\Delta_2$. If $\omega\in M$, the complement is $\Sigma_2$ in the same way.
Hardness, $\omega\notin M$: in case (B) $M\cap\omega$ is infinite. Either $m=\infty$, or $\chi(\infty)\ne\chi(\omega)=0$, so $M\cap\omega$ is cofinite. Let $\mu_0<\mu_1<\cdots$ enumerate $M\cap\omega$ computably. Given $e$, build $W'$ so that $|W'|=\mu_{|W_{e,s}|}$ at each stage. If $W_e$ is finite of size $n$, then $|W'|=\mu_n\in M$. If $W_e$ is infinite, then $|W'|=\omega\notin M$. This reduces the $\Sigma_2$-complete set $\mathrm{Fin}$ to $C_M$. For $\omega\in M$, use the dually infinite set $\omega\setminus M$, which reduces $\mathrm{Inf}$ to $C_M$. $\square$

Examples: $\{\#\ge k\}$ ($k\ge1$): $\Sigma_1$-complete. $\{0\}$: $\Pi_1$-complete. $\{k\}$, $k\ge1$: d.c.e.-complete. $\{1,3\}$: $4$-c.e.-complete. $\{k:k\ \text{even}\}$: $\Sigma_2$-complete. $\{k\text{ even}\}\cup\{\omega\}$: $\Pi_2$-complete. $\{1,2,\dots\}$ (finitely many but at least one): $\Sigma_2$-complete. In (A), $C_M$ is c.e. iff $m\le1$ and $\chi(0)=0$, i.e. $M=\emptyset$ or $M=\{\beta,\dots,\omega\}$. This is Smoryński's criterion, recovered.

## 2. Transfer to solution counts

**Lemma 2.1 (upper bounds, unconditional).** For $R\in\{\mathbb N,\mathbb Z\}$, and for $R=D[T]$ with $D$ a computable domain, $S^R_M\le_mC_M$.
*Proof.* $P\mapsto$ an index of the c.e. set of (codes of) zeros of $P$, which has cardinality $\#_RP$. $\square$

**Lemma 2.2 (lower bounds).** $C_M\le_mS^R_M$ in each of these cases:
(a) $R=\mathbb N$, CONDITIONAL on SF.
(b) $R=D[T]$, $D$ a computable integral domain of characteristic $0$, unconditionally (Miller–Shlapentokh Theorem 4.9).
(c) $R=\mathbb Z$, CONDITIONAL on FF, for those $M$ whose membership depends only on whether the count is $0$, finite nonzero, or $\omega$. The same holds conditional on SF together with the hypothesis that $\mathbb N$ has a single-fold Diophantine definition over $\mathbb Z$ (hypothesis $\mathrm{SF}_{\mathbb N\subseteq\mathbb Z}$), for every $M$.

*Proof.* (a) Apply SF to the c.e. relation $\{(e,x):x\in W_e\}\subseteq\mathbb N^2$. This gives $F(e,x,w)$ with exactly one $w$ for each $x\in W_e$ and none otherwise. For fixed $e$, the zeros $(x,w)\in\mathbb N^{1+m}$ of $F(e,x,w)$ are in bijection with $W_e$. So $e\mapsto F(e,\cdot,\cdot)$ reduces $C_M$ to $S^{\mathbb N}_M$.

(b) Let $\pi$ be the Cantor pairing polynomial, injective on $\mathbb N^2$, and $B=\{\pi(e,x):x\in W_e\}\subseteq\mathbb N\subseteq\mathbb Z$. By Theorem 4.9 there are single-fold definitions $f_B(c,y)$ of $B$ and $f_{\mathbb N}(x,y')$ of $\mathbb N$ over $D[T]$. The fraction field of $D[T]$ is not algebraically closed, so by Miller–Shlapentokh Prop. 3.1 the conjunction $f_{\mathbb N}(x,y')=0\wedge f_B(\pi(e,x),y)=0$ is again a single polynomial equation without new solutions. Its zeros $(x,y',y)\in D[T]^{1+m'+m}$ are: $x\in\mathbb N$ with $\pi(e,x)\in B$, i.e. $x\in W_e$, each with unique $(y',y)$. (A non-integer $x$, or a negative one, has no $y'$.) So the count is $|W_e|$.

(c) Replace every unknown $w_i$ of an FF representation over $\mathbb N$ by $s_{i1}^2+\dots+s_{i4}^2$ with integer unknowns (Lagrange). A natural number $n$ has $r_4(n)\in[1,\infty)$ integer representations. So each $\mathbb N$-zero turns into finitely many but at least one $\mathbb Z$-zero, and $\#_{\mathbb Z}$ is $0$, finite nonzero, or $\omega$ exactly when $\#_{\mathbb N}$ is. The constructions of Theorem 1.1 for the listed $M$ only use these three types. (Pad with one fixed extra zero when "nonzero" is needed.) Under $\mathrm{SF}_{\mathbb N\subseteq\mathbb Z}$, substitute that single-fold definition for each $\mathbb N$-unknown; counts are then preserved exactly. $\square$

**Theorem 2.3 (exact levels of all solution-count problems).** For every $M$ with $M\cap\omega$ computable, $S^R_M\equiv_mC_M$, so its exact level is the one given by Theorem 1.1:
* for $R=D[T]$ ($D$ a computable characteristic-$0$ domain, e.g. $\mathbb Z[T]$, $\mathbb Q[T]$, $\overline{\mathbb Q}[T]$): UNCONDITIONAL;
* for $R=\mathbb N$: CONDITIONAL on SF;
* for $R=\mathbb Z$: CONDITIONAL on FF for $M$ in the Boolean algebra generated by $\{0\}$ and $\{\omega\}$, and on SF + $\mathrm{SF}_{\mathbb N\subseteq\mathbb Z}$ for all $M$. Thresholds $\{\#\ge k\}$ and $\{0\}$ are unconditional (package ArithmeticalLevelsAboveHilbertTenth, Prop. 1.1).

In particular, under FF: $\mathrm{Inf}_{\mathbb Z}$ and $\mathrm{Inf}_{\mathbb N}$ are $\Pi_2$-complete, hence (Myhill) computably isomorphic to $\{e:W_e\ \text{infinite}\}$ and of Turing degree $0''$. $\mathrm{Fin}$ is $\Sigma_2$-complete. "Finitely many but at least one" is $\Sigma_2$-complete. Under SF: $\{P:\#_{\mathbb N}P=k\}$ is d.c.e.-complete for every $k\ge1$; in particular it is $\Sigma_1$-hard (this answers, conditionally, the question "is $\mathrm{Ex}_1$ $\Sigma_1$-hard?" left open in ArithmeticalLevelsAboveHilbertTenth, Open problem 1.3, over $\mathbb N$). Over $\mathbb Z[T]$ all of this is unconditional. The $\Pi_2$-completeness of $\mathrm{Inf}$ over $\mathcal O_k[T]$ is already Miller–Shlapentokh Corollary 5.12; the exact counts and the general $M$ are the extension here.

**Remark 2.4 (what is unconditional over $\mathbb Z$ and $\mathbb N$ without SF/FF).** Unconditionally realisable counts are generated, by disjoint unions (products of polynomials with disjoint zero sets) and products (sums of squares in disjoint variables), from constants and from "$0$ if $W=\emptyset$, $\omega$ otherwise" (a standard representation with one free variable). Every such count lies in $\{c,\ \omega\}$, with the choice made by a $\Sigma_1$ event. This yields exactly: $S_M$ is $\Sigma_1$-hard if some $k<\omega$ has $k\notin M\ni\omega$, and $\Pi_1$-hard if some $k\in M\not\ni\omega$. This is Davis's theorem with levels, and it is all that was known for $\mathbb Z$ before SF. It does not decide whether $\mathrm{Inf}_{\mathbb Z}$ is $\Pi_1$-hard, or whether it is above $0'$. Both follow from FF.

## 3. Noneffectivity of solution bounds

**Corollary 3.1.** Let $h$ be a total function on polynomials.
(a) CONDITIONAL on FF. If every integer zero of every $P\in\mathrm{Fin}_{\mathbb Z}$ has height at most $h(P)$, then $0''\le_Th\oplus0'$. In particular no such $h$ is computable, or even computable in $0'$. Some such $h$ is computable in $0''$.
(b) CONDITIONAL on SF. If the unique zero of every $P$ with $\#_{\mathbb N}P=1$ has height at most $h(P)$, then $0'\le_Th$. In particular no such $h$ is computable.
(c) Over $D[T]$, (a) and (b) hold unconditionally, with height = degree in $T$ plus the heights of the coefficients.
*Proof.* (a) $P\in\mathrm{Fin}\iff$ no zero of height $>h(P)$. Given $h(P)$, this is a $\Pi_1$ question, decided by $0'$. So $\mathrm{Fin}\le_Th\oplus0'$, and $\mathrm{Fin}$ is $\Sigma_2$-complete (Theorem 2.3). For the upper bound, $0''$ decides $\mathrm{Fin}$, and on $\mathrm{Fin}$ it computes the maximum height as the stage after which no new zero appears. (b) Take $F$ single-fold for $K$. Then $a\in K\iff F(a,\cdot)$ has a zero of height $\le h(F(a,\cdot))$. (c) The same proofs, using Lemma 2.2(b). $\square$

Corrected (audit 2026-12-07): in (c), "heights of the coefficients" is undefined for a general computable domain $D$. What the proof of (a) needs is a height on $D[T]$ with only finitely many elements below each bound; otherwise "infinitely many zeros $\Rightarrow$ a zero of height $>h(P)$" fails. Use the index in a fixed computable enumeration of $D[T]$ (or, for $D=\mathbb Z$, $\mathbb Q$, $\overline{\mathbb Q}$, degree in $T$ plus the Weil height and degree of the coefficients, which has the Northcott property). With that height (c) holds as stated.

Part (b) answers negatively, under SF, Tyszka's question (arXiv 1404.5975) whether a computable bound exists for the height of the solution of a Diophantine equation with a unique solution in positive integers (shift unknowns by $1$). The partial function "largest height of a zero", defined on $\mathrm{Fin}$, is limit-computable. The point of (a) is that no *total* bound is computable from $0'$.

The dichotomy asked for in the literature ("either finite-fold representations exist, or some effectivity theorem holds") is thus decided on the first branch if SF holds. The quantitative form is (a): every total bound function is high relative to $0'$, in the sense that $h\oplus0'\ge_T0''$. We did not read the "consequences of impossibility" section of Matiyasevich 2010, so we do not restate its effective alternative.

## 4. The fold property of a given polynomial

For $P(a;y)$ with parameters $a$ and unknowns $y$, call $P$ single-fold (finite-fold) if every fibre $\{y:P(a;y)=0\}$ has at most one (finitely many) elements.

**Theorem 4.1.** For $R\in\{\mathbb N,\mathbb Z,D[T]\}$:
(a) $\{P:P\ \text{single-fold}\}$ is $\Pi_1$-complete (unconditional).
(b) $\{P:P\ \text{finite-fold}\}$ is $\Pi_3$; it is $\Pi_3$-complete CONDITIONAL on FF for $\mathbb N,\mathbb Z$, and unconditionally for $D[T]$.
(c) $\{P:\text{all but finitely many fibres are infinite}\}$ is $\Sigma_3$; it is $\Sigma_3$-complete under the same conditions as (b).

*Proof.* Upper bounds: (a) $\forall a\,\neg\exists$ two distinct zeros, which is $\Pi_1$. (b) $\forall a$ [fibre finite], with the bracket $\Sigma_2$. (c) $\exists b\,\forall a>b$ [fibre infinite], with the bracket $\Pi_2$; $\exists\Pi_2$ is $\Sigma_3$. (For $\mathbb Z$ and $D[T]$, "$a>b$" means outside a finite set of parameters listed by size.)
(a) Hardness: $Q\mapsto Q(y)^2+(t(t-1))^2$ (over $\mathbb Z$ and $D[T]$, $t(t-1)=0$ still forces $t\in\{0,1\}$ in a domain), with no dependence on $a$. Every fibre has $2\#Q$ elements. Over $\mathbb N$ and $\mathbb Z$ a sum of squares defines the conjunction. Over $D[T]$, use the norm-form conjunction of Miller–Shlapentokh Prop. 3.1 instead, which is valid because the fraction field is not algebraically closed. The input $Q$ ranges over H10 instances of the ring, which are undecidable over $D[T]$ (Denef 1978).
(b) $\{e:\text{every column }W_e^{[a]}=\{x:\langle a,x\rangle\in W_e\}\text{ is finite}\}$ is $\Pi_3$-complete. Indeed, given $\forall a\,S(e,a)$ with $S$ $\Sigma_2$, $\Sigma_2$-completeness of $\mathrm{Fin}$ gives a computable $h$ with $S(e,a)\iff W_{h(e,a)}$ finite, and we place $W_{h(e,a)}$ in column $a$. Represent $\{(e,a,x):x\in W_e^{[a]}\}$ finite-fold (FF over $\mathbb N$; Lemma 2.2(b) over $D[T]$, which is even single-fold). Over $\mathbb Z$, use four squares for the unknowns, and add unknowns $s$ with $a=\sum s_i^2$ so that negative parameters have empty fibres. Then the fibre of $P_e(a;x,w)$ is finite iff column $a$ is finite.
(c) Reduce $\mathrm{Cof}$ ($\Sigma_3$-complete): column $a$ is $\mathbb N$ if $a\in W_e$ and empty otherwise. Then, as in (b), fibre $a$ is infinite iff $a\in W_e$. $\square$

Corrected (audit 2026-12-07). The proof of (c) is right over $\mathbb N$ and wrong as written over $\mathbb Z$ and $D[T]$. "As in (b)" adds the unknowns $a=\sum s_i^2$, which gives every parameter $a\notin\mathbb N$ an empty fibre. Over $\mathbb Z$ there are infinitely many negative parameters, so "all but finitely many fibres are infinite" then fails for every $e$, and the map is not a reduction. Over $D[T]$ every $a\notin\mathbb N$ has an empty fibre, with the same effect.
Repair over $\mathbb Z$. Fix the bijection $\zeta:\mathbb Z\to\mathbb N$, $\zeta(a)=2a$ for $a\ge0$ and $\zeta(a)=-2a-1$ for $a<0$, and the $\Sigma_3$-complete set $\mathrm{Cof}$. Let $R^+=\{(e,c,x):c\ge0,\ 2c\in W_e\}$ and $R^-=\{(e,c,x):c\ge1,\ 2c-1\in W_e\}$ (each column is $\mathbb N$ or empty). Take finite-fold representations $F^\pm(e,c,x,w)$ over $\mathbb N$ (FF), replace each natural unknown by four integer squares, and put
$$P_e(a;u)=G^+(e,a,u)\cdot G^-(e,a,u),$$
where $G^+$ asserts $a=\sum_{i\le4}s_i^2$ and $F^+(e,a,x,w)=0$, $G^-$ asserts $-a=\sum_{i\le4}s_i^2$ and $F^-(e,-a,x,w)=0$, both written as sums of squares in the same unknowns $u=(s,x\text{-squares},w\text{-squares})$. For $a>0$ only $G^+$ can vanish, for $a<0$ only $G^-$, and for $a=0$ only $G^+$ (as $F^-$ requires $c\ge1$). So fibre $a$ is infinite iff $\zeta(a)\in W_e$, and $P_e$ has all but finitely many fibres infinite iff $W_e$ is cofinite. This is (c) over $\mathbb Z$, conditional on FF.
Over $D[T]$ the repair needs the complement $D[T]\setminus\mathbb N$ to be Diophantine. Then a branch "$a\notin\mathbb N$, plus one free unknown" gives those fibres infinitely many points, and the other branch carries the extra unknown as $z=0$ through the conjunction gadget. This holds for $D=\mathcal O_k$, $k$ totally real (including $D=\mathbb Z$), where every c.e. subset of $D[T]$ is Diophantine (Denef for $\mathbb Z[T]$, Zahidi for $\mathcal O_k[T]$, as recorded in Miller–Shlapentokh §5). For a general computable characteristic-0 domain $D$ the statement (c) over $D[T]$ is **open** (GAP-OPEN). The variant with parameters restricted to $a\in\mathbb N$ holds for every $D$, by the proof above.

So checking that a proposed representation is single-fold is a $\Pi_1$ question, but checking finite-fold-ness is $\Pi_3$-complete. A finite-fold claim cannot in general be verified with fewer than three quantifier alternations.

## 5. The ladder

| Rung | Natural problem | Status |
|---|---|---|
| $\Sigma_1$ | H10; $\#P\ge k$ | unconditional |
| $\Pi_1$ | $\#P=0$; $P$ single-fold | unconditional |
| $m$-c.e. (all $m$) | $\#P\in M$, $M$ finite with $m$ changes | $\mathbb N$: SF; $D[T]$: unconditional; $\mathbb Z$: SF + $\mathrm{SF}_{\mathbb N\subseteq\mathbb Z}$ |
| $\Pi_2$ / $\Sigma_2$ | $\#P=\omega$ / $\#P<\omega$ | $\mathbb N,\mathbb Z$: FF; $D[T]$: unconditional (Miller–Shlapentokh for $\mathcal O_k[T]$); projection version unconditional over $\mathbb Z$ |
| $\Sigma_3$ | cofinitely many infinite fibres; "H10 decidable" over computable fields | FF / unconditional over $D[T]$; fields unconditional (ArithmeticalLevelsAboveHilbertTenth 4.1) |
| $\Pi_3$ | $P$ finite-fold | FF; unconditional over $D[T]$ |
| $\Sigma_4$ | "H10 Turing complete" over computable fields | unconditional (ArithmeticalLevelsAboveHilbertTenth 4.1) |

Every rung up to $\Pi_3$ is realised by a solution-count question about a single polynomial: unconditionally over $\mathbb Z[T]$, and over $\mathbb Z$ under FF. (Corrected: the $\Sigma_3$ rung over $\mathbb Z$ uses the two-sided construction added to Theorem 4.1(c); over $D[T]$ for general $D$ the $\Sigma_3$ rung is established only for parameters restricted to $\mathbb N$.) We did not establish a solution-count question over $\mathbb Z$ at exactly $\Sigma_4$. (The natural candidate, "only finitely many infinite fibres", is $\Sigma_4$, but we did not prove it complete.)

## 6. Open

1. $\mathrm{SF}_{\mathbb N\subseteq\mathbb Z}$: does $\mathbb N$ have a single-fold Diophantine definition over $\mathbb Z$? Equivalently, given SF: does every c.e. subset of $\mathbb Z^n$ have a single-fold representation with *integer* unknowns? Lagrange's theorem gives finite-fold with multiplicity $r_4$, and positivity seems to need a sum of squares. Consequence: d.c.e.-completeness of "exactly $k$ integer solutions".
2. Is "only finitely many infinite fibres" $\Sigma_4$-complete?
3. Independent verification of SF (it is used conditionally throughout).

## References

M. Davis, On the number of solutions of Diophantine equations, Proc. AMS 35 (1972). C. Smoryński, A note on the number of zeros of polynomials and exponential polynomials, JSL 42 (1977). P. Raatikainen, Some strongly undecidable natural arithmetical problems, with an application to intuitionistic theories, JSL 68 (2003). Yu. Matiyasevich, Existence of noneffectivizable estimates in the theory of exponential Diophantine equations (1974); Towards finite-fold Diophantine representations, J. Math. Sci. 171 (2010). M. Davis, Yu. Matiyasevich, J. Robinson, Hilbert's tenth problem: positive aspects of a negative solution (1976). R. Miller, A. Shlapentokh, On existential definitions of c.e. subsets of rings of functions of characteristic 0, Ann. Pure Appl. Logic (2021), arXiv 1706.03302. D. Cantone, E. G. Omodeo, "One equation to rule them all", revisited, Rend. Ist. Mat. Univ. Trieste 53 (2021); D. Cantone, A. Casagrande, F. Fabris, E. G. Omodeo, The quest for Diophantine finite-fold-ness, Le Matematiche 76 (2021); D. Cantone, L. Cuzziol, E. G. Omodeo, A brief history of singlefold Diophantine definitions, CILC 2023; D. Cantone, E. G. Omodeo, arXiv 2611.38234. OpenAI, Single-fold Diophantine representations (preprint, 24 Sep 2026). A. Tyszka, arXiv 1404.5975. R. Soare, Recursively Enumerable Sets and Degrees. Y. Ershov (difference hierarchy).
