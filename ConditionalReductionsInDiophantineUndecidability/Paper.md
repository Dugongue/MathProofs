# Conditional reductions in Diophantine undecidability

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Informal mathematics.

## Abstract

Several recent statements about solution counting, infinitude and Diophantine definability rest on hypotheses that are announced or conjectural: finite-fold and single-fold Diophantine representations of c.e. sets, the definability of $\mathbb Z$ in $\mathbb Q$ announced by Bhargava and Burungale, and the finiteness of Tate–Shafarevich groups. This note separates them from what is proved unconditionally. Every result here is stated as an explicit implication "hypothesis ⇒ conclusion" and is proved in full from the hypothesis. Nothing unconditional is claimed. Results whose conditional proofs are not given here are listed at the end with their hypotheses.

## 1. Introduction

### 1.1 Hypotheses

Throughout, $\mathbb N=\{0,1,2,\dots\}$. A *representation* of $A\subseteq\mathbb N^k$ over a ring $R\supseteq\mathbb Z$ is a polynomial $P(\bar a,\bar x)$ with integer coefficients such that $A=\{\bar a\in\mathbb N^k:\exists\bar x\in R^m\ P(\bar a,\bar x)=0\}$. It is *finite-fold* if for each $\bar a$ there are finitely many such $\bar x$, and *single-fold* if there is at most one.

- **(FF)** Every c.e. $A\subseteq\mathbb N^k$ has a finite-fold representation over $\mathbb N$.
- **(SF)** Every c.e. $A\subseteq\mathbb N^k$ has a single-fold representation over $\mathbb N$.
- **(SF$_\mathbb Z$)** Every c.e. $A\subseteq\mathbb N^k$ has a single-fold representation over $\mathbb Z$, that is, with integer unknowns.
- **(BB)** $\mathbb Z$ is a Diophantine subset of $\mathbb Q$: there is $F\in\mathbb Z[t,x_1,\dots,x_m]$ with $\mathbb Z=\{t\in\mathbb Q:\exists\bar x\in\mathbb Q^m\ F(t,\bar x)=0\}$.
- **(Ш)** For every elliptic curve $E/\mathbb Q$ the group $Ш(E/\mathbb Q)$ is finite.

Status of the hypotheses. (FF) and (SF) are Matiyasevich's finite-fold and single-fold problems. A proof of (SF), hence of (FF), has been announced in 2026 in two independent preprints. One works over $\mathbb N$ with the curve $y^2=x^3-25x$ and a height window. The other, by Cantone and Omodeo (arXiv 2611.38234), uses $y^2=x^3-74$. Neither has been refereed. Both are over $\mathbb N$ only, and neither gives (SF$_\mathbb Z$).

(SF) implies (SF$_\mathbb Z$) as soon as $\mathbb N$ has a single-fold Diophantine definition in $\mathbb Z$. Whether it does is open. Lagrange's four squares give a finite-fold definition, not a single-fold one.

(BB) is Theorem A of Bhargava–Burungale, arXiv 2611.16130 (preprint, version 2). There $F$ is parameter-free with integer coefficients, and Corollary 1.2 records the DPRM property for $\mathbb Q$. (Ш) is a standard conjecture.

### 1.2 Results

| # | Implication |
|---|---|
| D1 | (FF) ⇒ "infinitely many solutions" is $\Pi_2$-complete and "finitely many" is $\Sigma_2$-complete, over $\mathbb N$ and over $\mathbb Z$ |
| D2 | (SF) ⇒ for every $M\subseteq\mathbb N\cup\{\infty\}$, "the number of solutions in $\mathbb N$ lies in $M$" is $\equiv_m\{e:|W_e|\in M\}$. In particular "exactly $k$" is $D_2$-complete for $k\ge1$ and $\Pi_1$-complete for $k=0$ |
| D3 | (SF$_\mathbb Z$) ⇒ the same over $\mathbb Z$ |
| D4 | (FF) and a finite-fold Diophantine model of $\mathbb N$ in a countable ring $R$ ⇒ Inf$_R$ is $\Pi_2$-hard. Under (SF) with a single-fold model, all counting problems over $R$ transfer |
| D5 | (FF) ⇒ a large field with a finite-fold Diophantine model of $\mathbb N$ has existential theory $\not\le_T0'$. In particular no computable large field has one |
| D6 | (BB) ⇒ H10 of every subring of $\mathbb Q$ is $\ge_m$ H10$(\mathbb Z)$, and 1-complete when the subring is computable. Inclusion of Diophantine subsets of $\mathbb Q$ is $\Pi_2$-complete |
| D7 | (BB) ⇒ Mazur's conjecture on real closures (in the form of Cornelissen–Zahidi, Conjecture 2.1) is false, already for smooth quasi-projective varieties |
| D8 | (Ш) ⇒ "infinitely many rational points on the plane curve $P(x,y)=0$" is decidable |

Known versus new. D1 and D2 are the expected consequences of (FF) and (SF), and their halves over $\mathbb N$ are folklore in the literature on Matiyasevich's problem. We know of no reference that states D2 for all $M$. D3 is not found in the literature; the point is that (SF) alone does not give it. D4 and D5 are not found in the literature. D6 consists of routine consequences of (BB), most of which Bhargava–Burungale state. D7 is a direct consequence of (BB). The implication "Mazur's conjecture ⇒ no Diophantine model of $\mathbb Z$ in $\mathbb Q$" is Cornelissen–Zahidi's Theorem 3.6, and for Diophantine definitions it goes back to Mazur himself. D8 is folklore: Faltings, Hasse–Minkowski, Mazur's torsion theorem and descent.

## 2. Preliminaries

**Index sets.** $W_e$ is the $e$-th c.e. set. Classical facts (Soare, Ch. IV and XII):
- $\mathrm{Inf}=\{e:W_e\text{ infinite}\}$ is $\Pi_2$-complete;
- $\mathrm{Fin}$ is $\Sigma_2$-complete;
- $\mathrm{Tot}=\{e:W_e=\mathbb N\}$ is $\Pi_2$-complete;
- $\{e:W_e=\emptyset\}$ is $\Pi_1$-complete.

**Uniformity.** Under (FF), let $U=\{\langle e,a\rangle:a\in W_e\}$, a c.e. set, and fix a finite-fold representation $P(u,\bar x)$ of it. Put $P_e(a,\bar x)=P(\langle e,a\rangle,\bar x)$, where $\langle\cdot,\cdot\rangle$ is the Cantor pairing polynomial (a polynomial with rational coefficients, injective on $\mathbb N^2$; clear denominators). For each $a\in W_e$, $P_e(a,\cdot)$ has finitely many and at least one zero in $\mathbb N^m$, and for $a\notin W_e$ it has none. The map $e\mapsto P_e$ is computable. Under (SF) there is exactly one zero for $a\in W_e$. The same holds under (SF$_\mathbb Z$) with zeros in $\mathbb Z^m$.

**Conjunctions.** If $R$ is a domain whose fraction field $L$ is not algebraically closed, there is a form $N(y_1,\dots,y_r)$ over $\mathbb Z$, for each $r$, whose only zero in $L^r$ is $0$. For example, iterate the norm form of a proper finite extension of $L$, made integral. Then $P_1=\dots=P_r=0$ and $N(P_1,\dots,P_r)=0$ have the same solutions. So systems may be used in place of single equations without changing solution sets. For $R=\mathbb Z,\mathbb Q$ take $N=\sum y_i^2$.

**Four squares.** Every $n\in\mathbb N$ is $y_1^2+y_2^2+y_3^2+y_4^2$ with $y\in\mathbb Z^4$, and with finitely many such $y$ (at most $(2\sqrt n+1)^4$).

## 3. Finite-fold and single-fold representations

**Theorem D1.** Assume (FF). Then $\mathrm{Inf}_\mathbb N=\{P:P=0\text{ has infinitely many solutions in }\mathbb N\}$ is $\Pi_2$-complete and $\mathrm{Fin}_\mathbb N$ is $\Sigma_2$-complete. The same holds over $\mathbb Z$.

*Proof.* Upper bound: $P\in\mathrm{Inf}$ iff for every $k$ there are $k$ distinct solutions, which is $\forall k\,\exists(\text{finite list})$ with a decidable matrix. So $\mathrm{Inf}\in\Pi_2$, and $\mathrm{Fin}$ is its complement within the decidable set of polynomials.

Lower bound over $\mathbb N$: the solutions of $P_e(a,\bar x)=0$ in $\mathbb N^{1+m}$ are the pairs $(a,\bar x)$ with $a\in W_e$, finitely many and at least one for each such $a$. So there are infinitely many iff $W_e$ is infinite, and $e\mapsto P_e$ reduces $\mathrm{Inf}$ to $\mathrm{Inf}_\mathbb N$.

Over $\mathbb Z$: replace each unknown $z$ of $P_e$ by $y_{z,1}^2+\dots+y_{z,4}^2$ with new integer unknowns. Each $\mathbb N$-solution has finitely many and at least one preimage, and every integer solution maps to an $\mathbb N$-solution. So the number of integer solutions is infinite iff the number of $\mathbb N$-solutions is. The upper bound is the same. ∎

**Theorem D2.** Assume (SF). For $P$ write $\#P\in\mathbb N\cup\{\infty\}$ for the number of zeros of $P$ in $\mathbb N^n$. For every $M\subseteq\mathbb N\cup\{\infty\}$, $S_M:=\{P:\#P\in M\}\equiv_m C_M:=\{e:|W_e|\in M\}$.

*Proof.* $C_M\le_m S_M$: by uniform (SF), the zeros of $P_e(a,\bar x)$ are in bijection with $W_e$, so $\#P_e=|W_e|$.

$S_M\le_m C_M$: given $P$, compute an index $g(P)$ of the c.e. set of codes of zeros of $P$ in $\mathbb N^n$ (enumerate $\mathbb N^n$ and test). Then $|W_{g(P)}|=\#P$. ∎

**Corollary D2′.** Under (SF):
- "exactly $k$ solutions" is $\Pi_1$-complete for $k=0$ and $D_2$-complete (complete for differences of c.e. sets) for $k\ge1$;
- "at least $k$" is $\Sigma_1$-complete for $k\ge1$;
- Inf is $\Pi_2$-complete.

*Proof.* By D2 it suffices to classify $C_M$. Take $k\ge1$. $\{e:|W_e|=k\}=\{|W_e|\ge k\}\setminus\{|W_e|\ge k+1\}$ is a difference of c.e. sets. For hardness, let $X=A\setminus B$ with $A,B$ c.e. Uniformly in $x$, enumerate a set $V_x$ as follows:
- put in $k-1$ fixed elements at once;
- add one new element when $x$ appears in $A$;
- add two new elements when $x$ appears in $B$.

Then $|V_x|=k-1+[x\in A]+2[x\in B]$, and this equals $k$ iff $x\in A\setminus B$. The cases $k=0$, "at least $k$" and Inf are the classical ones listed in §2. ∎

**Theorem D3.** Assume (SF$_\mathbb Z$). Then D2 and D2′ hold with zeros counted in $\mathbb Z^n$.

*Proof.* Repeat the proof of D2 with the uniform single-fold representation over $\mathbb Z$ from §2. The reduction $S_M\le_m C_M$ is unchanged. ∎

*Remark.* (SF) alone does not visibly give D3. The four-square substitution used for D1 multiplies counts by the number of representations, which is finite but not $1$, so it preserves "infinite" and "nonzero" but not exact counts. A single-fold Diophantine definition of $\mathbb N$ in $\mathbb Z$ together with (SF) gives (SF$_\mathbb Z$).

## 4. Models of $\mathbb N$ in other rings

A *finite-fold (single-fold) Diophantine model of $\mathbb N$* in a ring $R$ consists of the following:
- a set $N^*\subseteq R^d$ and a bijection $\iota:\mathbb N\to N^*$;
- finite-fold (single-fold) Diophantine definitions over $R$ of $N^*$, of $\{\iota(1)\}$, and of the graphs $\{(\iota a,\iota b,\iota(a+b))\}$ and $\{(\iota a,\iota b,\iota(ab))\}$.

Here a Diophantine definition of $Y\subseteq R^j$ is finite-fold if each $y\in Y$ has finitely many witnesses. The constant $\iota(1)$ must be included. It cannot be defined positive-existentially from the graphs of $+$ and $\times$, because $n\mapsto0$ is an endomorphism of $(\mathbb N,+,\times)$, and positive-existential sets are closed under endomorphisms.

**Theorem D4.** Let $R$ be a domain with a finite-fold Diophantine model of $\mathbb N$, and let $\mathrm{Inf}_R$ be the set of finite systems of polynomial equations (with the model's parameters as constants) having infinitely many solutions in $R$. Assume (FF). Then $\mathrm{Inf}\le_m\mathrm{Inf}_R$. If $R$ is computable, $\mathrm{Inf}_R$ is $\Pi_2$-complete. If the model is single-fold and (SF) holds, then $C_M\le_m S^R_M$ for every $M$, where $S^R_M$ is the set of systems whose number of $R$-solutions lies in $M$; for computable $R$, $S^R_M\equiv_mC_M$. If the fraction field of $R$ is not algebraically closed, systems may be replaced by single equations (§2).

*Proof.* Write $P_e(a,\bar x)=0$ as $Q_1=Q_2$ with $Q_1,Q_2\in\mathbb N[a,\bar x]$. Evaluate $Q_1$ and $Q_2$ by straight-line programs whose steps are $z=1$, $z=u+v$ and $z=uv$, where $u,v$ are input variables or earlier $z$'s. Then require that the two output variables be equal.

Translate as follows:
- each $\mathbb N$-variable, input or intermediate, becomes a $d$-tuple of $R$-unknowns constrained to $N^*$;
- each step becomes the corresponding Diophantine definition (of $\{\iota(1)\}$, the graph of $+$, or the graph of $\times$), with fresh witness unknowns;
- the final equality becomes coordinatewise equality of tuples.

Call the resulting system $\widehat P_e$.

An $R$-solution of $\widehat P_e$ gives, through $\iota^{-1}$, an $\mathbb N$-solution of $P_e$ together with the values of all intermediate variables. Conversely, the intermediate values are determined by the $\mathbb N$-solution, and each graph and membership fact has finitely many and at least one witness tuple (exactly one, in the single-fold case). So the fibres of the map from $R$-solutions to $\mathbb N$-solutions are finite and nonempty (singletons). Hence $\#_R\widehat P_e$ is infinite iff $|W_e|$ is, and under (SF) with a single-fold model it equals $|W_e|$.

For computable $R$, the upper bounds hold as in D1 and D2: enumerate the $R$-points. ∎

**Theorem D5.** Assume (FF). Let $K$ be a large field (every smooth curve over $K$ with a $K$-point has infinitely many $K$-points), and suppose $K$ has a finite-fold Diophantine model of $\mathbb N$ with parameters $\bar c$. Let $H$ be the existential theory of $(K,\bar c)$, that is, the set of existential sentences, inequations allowed, in the constants $\bar c$ that are true in $K$. Then $H\not\le_T0'$. In particular:
- no computable large field has a finite-fold Diophantine model of $\mathbb N$;
- no large field whose existential theory with the model's constants is $\le_T0'$ has one.

*Proof.* There are two steps.

*Step 1: an existential criterion for infinitude.* Let $V=V(g_1,\dots,g_r)\subseteq\mathbb A^n$ be defined over $\mathbb Q(\bar c)$ or $\mathbb F_p(\bar c)$. Then $V(K)$ is infinite iff there exist $p\in K^n$ and $f_1,\dots,f_{n-1},h,a_{ji}\in K[\bar x]$ such that:
- (i) $p\in V$ and $f_i(p)=0$;
- (ii) the Jacobian of $(f_i)$ at $p$ has rank $n-1$;
- (iii) $h(p)\ne0$, and $hg_j=\sum_ia_{ji}f_i$ for all $j$.

($\Leftarrow$) By (ii), $V(\bar f)$ is smooth of dimension $1$ at $p$. So exactly one irreducible component $C$ of $V(\bar f)$ passes through $p$. It is a curve, smooth at the $K$-point $p$, hence geometrically integral. By (iii), $hg_j$ vanishes on $C$ and $h$ does not vanish identically on $C$, so $C\subseteq V$. The smooth locus of $C$ is a smooth curve with a $K$-point, so it has infinitely many $K$-points.

($\Rightarrow$) Let $Y$ be a positive-dimensional irreducible component of the Zariski closure of $V(K)$, with its reduced structure, so $Y(K)$ is dense in $Y$. The regular locus of $Y$ is dense open, so it contains some $p\in Y(K)$. At a $K$-rational point, regularity implies smoothness, since $\Omega_{Y/K}\otimes k(p)\cong\mathfrak m_p/\mathfrak m_p^2$ when $k(p)=K$. By the Jacobian criterion there are $u_1,\dots,u_{n-e}$ in the ideal of $Y$, where $e=\dim Y\ge1$, with independent differentials at $p$. Since $K$ is infinite, add $e-1$ linear forms through $p$ to reach rank $n-1$, giving $\bar f$; this yields (i) and (ii). The local ring $\mathcal O_{\mathbb A^n,p}/(\bar f)$ is regular of dimension $1$, hence a domain, and its zero germ is a curve contained in $Y\subseteq V$. So $g_j\in(\bar f)\mathcal O_{\mathbb A^n,p}$, and clearing denominators gives $h$ with (iii).

For fixed degree bounds $D$, (i)–(iii) form an existential sentence $\sigma_{V,D}$ in the unknown coefficients, computable from $(V,D)$. A nonzero minor and $h(p)\neq0$ are inequations. Hence $\{V:V(K)\text{ infinite}\}=\{V:\exists D\ \sigma_{V,D}\in H\}$ is $\Sigma_1^H$.

*Step 2.* By D4 (whose proof uses systems, so no conjunction form is needed), $e\mapsto\widehat P_e$ is a computable map with $W_e$ infinite iff $V(\widehat P_e)(K)$ is infinite. So $\mathrm{Inf}=\{e:W_e\text{ infinite}\}$ is $\Sigma_1^H$. If $H\le_T0'$, then $\Sigma_1^H\subseteq\Sigma_1^{0'}=\Sigma_2$. But $\mathrm{Inf}$ is $\Pi_2$-complete and therefore not $\Sigma_2$. Hence $H\not\le_T0'$. A computable field has c.e. $H$, so $H\le_T0'$ and the first bullet follows. ∎

*Remark.* Without (FF), the same argument shows unconditionally the following. If a large field $K$ with $H\le_T0'$ has a finite-fold Diophantine model of $\mathbb N$, then FF fails for the c.e. set $\{\langle e,a\rangle:a\in W_e\}$ used in the uniformity step.

## 5. Consequences of (BB)

**Lemma 5.1.** For every subring $R\subseteq\mathbb Q$ and $x\in R$: $x\neq0$ iff $\exists u,y_1,\dots,y_4\in R:\ xu=1+y_1^2+y_2^2+y_3^2+y_4^2$.

*Proof.* ($\Leftarrow$) The right side is $\ge1$. ($\Rightarrow$) $R=\mathbb Z[S^{-1}]$ for a set of primes $S$, and $x=n/s$ with $s$ a product of primes in $S$, $n\neq0$. Take $u=xs^2=ns\in R$. Then $xu-1=n^2-1\in\mathbb N$ is a sum of four integer squares. ∎

**Theorem D6.** Assume (BB).

(a) For every subring $R\subseteq\mathbb Q$, $\mathbb Z$ is a Diophantine subset of $R$, so $\mathrm{H10}(\mathbb Z)\le_m\mathrm{H10}(R)$. If $R=\mathbb Z[S^{-1}]$ with $S$ c.e., then $\mathrm{H10}(R)$ is 1-complete. In particular $\mathrm{H10}(\mathbb Q)$ is 1-complete.

(b) Every c.e. subset of $\mathbb Q^n$ is Diophantine over $\mathbb Q$, uniformly in a c.e. index.

(c) $\{(D,D'):D\subseteq D'\}$, for Diophantine $D,D'\subseteq\mathbb Q$ given by polynomials, is $\Pi_2$-complete, and equality is $\Pi_2$-complete too.

*Proof.* (a) A rational $q$ satisfies $F(t,q_1,\dots,q_m)=0$ iff there are $u_i,v_i\in R$ with $v_i\neq0$, $q_i=u_i/v_i$, and $\prod v_i^{\deg F}F(t,u_1/v_1,\dots)=0$. The last expression is a polynomial in $t,\bar u,\bar v$. With Lemma 5.1 for $v_i\neq0$ and the conjunction form $\sum y^2$, $\mathbb Z=\{t\in R:\exists\ldots\}$ is Diophantine in $R$. Replacing each integer unknown of an integer polynomial by an $R$-unknown constrained to $\mathbb Z$ gives $\mathrm{H10}(\mathbb Z)\le_m\mathrm{H10}(R)$. If $S$ is c.e., $\mathrm{H10}(R)$ is c.e. (enumerate $R$), and since $\mathrm{H10}(\mathbb Z)$ is creative, $\mathrm{H10}(R)$ is creative, hence 1-complete by Myhill's theorem.

(b) Let $A\subseteq\mathbb Q^n$ be c.e. Then $A^\sharp=\{(\bar a,\bar b)\in\mathbb Z^{2n}:b_i\neq0,\ (a_i/b_i)\in A\}$ is c.e., hence Diophantine over $\mathbb Z$ by DPRM. Then $\bar q\in A$ iff $\exists\bar a,\bar b\in\mathbb Z:\ b_iq_i=a_i\wedge(\bar a,\bar b)\in A^\sharp$, which is Diophantine over $\mathbb Q$ by (a). DPRM and (a) are uniform.

(c) Upper bound: $D\subseteq D'$ iff $\forall t\in\mathbb Q\,(t\notin D\vee t\in D')$, which is $\forall(\Pi_1\vee\Sigma_1)$, hence $\Pi_2$.

Hardness from $\mathrm{Tot}$: let $D=\mathbb N$, which is Diophantine by (a) and Lagrange, and $D'_e=W_e\subseteq\mathbb N\subseteq\mathbb Q$, uniformly Diophantine by (b). Then $D\subseteq D'_e$ iff $e\in\mathrm{Tot}$. For equality, use $D'_e\cap\mathbb N$, which is again uniformly Diophantine. ∎

**Theorem D7.** Assume (BB). Then:
- (i) there is a hypersurface $V\subseteq\mathbb A^{1+m}_\mathbb Q$ such that the closure of $V(\mathbb Q)$ in $V(\mathbb R)$ has infinitely many connected components;
- (ii) the same holds for some smooth quasi-projective variety over $\mathbb Q$.

So Mazur's conjecture in the form "for every variety $V/\mathbb Q$ the real closure of $V(\mathbb Q)$ has finitely many connected components" (Mazur's Conjecture 3; Cornelissen–Zahidi, Conjecture 2.1) is false, even when restricted to smooth varieties. So is the stronger version asking that the closure be semialgebraic (Cornelissen–Zahidi, Remark 2.4), since semialgebraic sets have finitely many connected components.

*Proof.* (i) Let $V=\{F=0\}$ with $F$ from (BB), $\pi(t,\bar x)=t$, and $\overline{V(\mathbb Q)}$ the real closure. By continuity, $\pi(\overline{V(\mathbb Q)})\subseteq\overline{\pi(V(\mathbb Q))}=\overline{\mathbb Z}=\mathbb Z$. Also $\pi(\overline{V(\mathbb Q)})\supseteq\pi(V(\mathbb Q))=\mathbb Z$. A connected component maps to a connected subset of $\mathbb Z$, which is a single point. So the components are infinite in number.

(ii) Stratify $V$ into finitely many smooth locally closed subvarieties $V_1,\dots,V_r$ defined over $\mathbb Q$; the singular locus is defined over $\mathbb Q$, so iterate. Then $V(\mathbb Q)=\bigcup V_i(\mathbb Q)$, and the closure of a finite union is the union of the closures. If each $\overline{V_i(\mathbb Q)}$ had finitely many components, the union would too. Each $V_i$ is a smooth quasi-projective variety. ∎

*Remarks.*
- This does not refute the version of Mazur's conjecture restricted to smooth projective varieties. Passing to a smooth compactification can join components at infinity, so the argument gives nothing there.
- Density versions of Mazur's conjectures were already refuted by Colliot-Thélène, Skorobogatov and Swinnerton-Dyer.
- The analogous situation for $\mathbb Z[S^{-1}]$ with $S$ of density one is unconditional (Poonen, J. Amer. Math. Soc. 16 (2003)).

## 6. Plane curves under finiteness of Ш

**Theorem D8.** Assume (Ш). There is an algorithm that decides, for $P\in\mathbb Q[x,y]$, whether $P(x,y)=0$ has infinitely many rational solutions.

*Proof.* If $P=0$, the answer is yes. If $P$ is a nonzero constant, the answer is no.

Otherwise, factor $P$ over $\mathbb Q$. The answer is yes iff it is yes for some irreducible factor. Let $P$ be irreducible over $\mathbb Q$.

If $P$ is not absolutely irreducible, its rational points lie in the intersection of two distinct conjugate geometric components, which is finite. The answer is no. Absolute irreducibility is decidable by factoring over a splitting field.

Otherwise $C=\{P=0\}$ is a geometrically integral affine curve. Let $X$ be the smooth projective curve birational to $C$; its genus $g$ is computable. $C(\mathbb Q)$ and $X(\mathbb Q)$ differ by finitely many points, because the normalisation is an isomorphism over the smooth locus. So $C(\mathbb Q)$ is infinite iff $X(\mathbb Q)$ is.

- $g\ge2$: $X(\mathbb Q)$ is finite (Faltings). The answer is no.
- $g=0$: $X$ is a conic (anticanonical model), and $X(\mathbb Q)$ is infinite iff it is nonempty, in which case $X\cong\mathbb P^1$. Nonemptiness is decidable: Hasse–Minkowski, with local conditions at the finitely many bad primes and at $\mathbb R$.
- $g=1$: $X(\mathbb Q)$ is infinite iff $X(\mathbb Q)\neq\emptyset$ and $\operatorname{rank}E(\mathbb Q)>0$, where $E=\operatorname{Jac}X$ (computable).

The positive answer is semi-decidable, unconditionally. Search for $P_0,P_1\in X(\mathbb Q)$ such that the class of $P_1-P_0$ in $E(\mathbb Q)$ is non-torsion. By Mazur's theorem the torsion points of $E(\mathbb Q)$ have order $\le12$, so it suffices to check $n[P_1-P_0]\neq0$ for $1\le n\le12$.

The negative answer is semi-decidable under (Ш), by two classical facts.

(i) Assuming $Ш(E)$ finite, $\operatorname{rank}E(\mathbb Q)$ is computable. For each $k$, the image of the $2^k$-Selmer group in the $2$-Selmer group contains $E(\mathbb Q)/2E(\mathbb Q)$. When $Ш(E)[2^\infty]$ is finite, of exponent $2^j$ say, the image equals $E(\mathbb Q)/2E(\mathbb Q)$ for $k>j$. That group has $\mathbb F_2$-dimension $\operatorname{rank}+\dim E(\mathbb Q)[2]$, and Selmer groups are computable. So upper bounds from descent and lower bounds from found points eventually agree.

(ii) Assuming $Ш(E)$ finite, it is decidable whether the torsor $X$ has a rational point. Local solubility everywhere is decidable. If $X$ is everywhere locally soluble, then $[X]\in Ш(E)$, and $[X]\neq0$ iff the Cassels–Tate pairing $\langle[X],\cdot\rangle$ is nonzero on $Ш(E)$, because the pairing is nondegenerate on the finite group $Ш(E)$. Equivalently, the Brauer–Manin obstruction is the only one (Manin). That nonvanishing is exhibited by a finite computation, an $n$-descent on $X$ for suitable $n$. So "no point" is semi-decidable, and "a point exists" is semi-decidable by search.

Running both semi-decision procedures in parallel decides the question. ∎

Verdict of the inputs: (i) and (ii) are classical and were not re-derived in full here. Faltings, Mazur and Hasse–Minkowski are cited.

## 7. Conditional results recorded but not proved here

| Statement | Hypothesis | Where |
|---|---|---|
| Degree-set index sets $\Pi_1$ … $\Sigma_4$-complete | uniformity (U) of a topological construction | package ArithmeticalLevelsAboveHilbertTenth, §3 |
| $C^k$ function rings: Diophantine problems $\Sigma_1$ | a semialgebraic section principle SSP$_k$ | packages MyhillCollapseForDiophantineProblems, SemialgebraicSectionPrincipleScopeAndSmoothFailure |
| H10 over entire functions in two variables $\Sigma^1_1$-complete in the plain language | a hypothesis on entire-function Diophantine definitions | package HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete |
| H10 in two unknowns over $\mathbb Z$ decidable | an effective form of Siegel's/Mordell's theorem | folklore |
| $H_n$ undecidable for $n=99$ | Sun's universal system, arXiv 2609.01594 (preprint), and a product count made in those packages, not by Sun (another package's count gives 107) | packages GenericDecidabilityAtFixedShape, UndecidabilityThresholdsOfFragmentFamilies. For some $n$ this is unconditional (Jones plus Skolem) |
| Count classification over $D[T]$ | none (Miller–Shlapentokh Thm 4.9); unconditional, so not in scope | package SolutionCountLevelsUnderSingleFoldRepresentations |

## 8. Open problems

1. Does $\mathbb N$ have a single-fold Diophantine definition in $\mathbb Z$? A positive answer together with (SF) gives D3.
2. Does $\mathbb Z$ have a finite-fold Diophantine definition in $\mathbb Q$ (under BB), or in $\mathcal O_K$? Either, together with (FF), makes Inf $\Pi_2$-complete there by D4.
3. Is the smooth projective form of Mazur's conjecture consistent with (BB)?
4. Under (FF), can a large field whose existential theory is not $\le_T0'$ carry a finite-fold Diophantine model of $\mathbb N$? D5 does not exclude it.

## References

- M. Bhargava, A. Burungale, $\mathbb Z$ is Diophantine in $\mathbb Q$, arXiv 2611.16130 (preprint).
- D. Cantone, E. G. Omodeo, arXiv 2611.38234 (preprint).
- G. Cornelissen, K. Zahidi, Topology of Diophantine sets: remarks on Mazur's conjectures, arXiv math/0006140.
- J.-L. Colliot-Thélène, A. Skorobogatov, P. Swinnerton-Dyer, Double fibres and double covers: paucity of rational points, Acta Arith. 79 (1997).
- B. Mazur, The topology of rational points, Experiment. Math. 1 (1992); Questions of decidability and undecidability in number theory, J. Symbolic Logic 59 (1994).
- Yu. Matiyasevich, Hilbert's Tenth Problem, MIT Press 1993 (finite-fold and single-fold problems).
- J. Myhill, Creative sets, Z. Math. Logik Grundlagen Math. 1 (1955).
- B. Poonen, Hilbert's tenth problem and Mazur's conjecture for large subrings of $\mathbb Q$, J. Amer. Math. Soc. 16 (2003).
- F. Pop, Little survey on large fields — old and new (2014).
- R. Soare, Recursively Enumerable Sets and Degrees, Springer 1987.
- G. Faltings (1983); B. Mazur, Modular curves and the Eisenstein ideal (1977); Yu. I. Manin, Le groupe de Brauer–Grothendieck en géométrie diophantienne (1971); J. W. S. Cassels, Lectures on Elliptic Curves (1991).
