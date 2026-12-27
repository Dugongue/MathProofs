# Collapse classes below the analytic wall for Engine discovery

### Compact observation spaces, a sharp Borel line, algebraic fields and growth-bounded witnesses

Status: Informal, for review.

**Summary.** The finite-witness theorem of UniversalEngineDiscovery uses compactness, and LinearShiftSystemsOverTheIntegersAreDecidable (Theorem 3) shows the price of losing it: over $\omega$-models of $\mathrm{ACA}_0$, "optimum $V\le b$" is $\Pi^1_1$-complete. No arithmetical procedure decides a $\Pi^1_1$-complete set, and nothing here claims otherwise. This package instead **shrinks the domain of the wall**: it identifies structural conditions under which Engine questions over non-elementary world classes fall back into the arithmetical hierarchy, with exact levels, and shows that the conditions are sharp. (i) A *topological finite-witness theorem*: a compact world space, continuous observations and open validity restore the full first-order picture ($\Sigma^0_1$, $D_2$, two finite certificates). (ii) A *sharp Borel line* for worlds in a $\sigma$-compact effective space: validities in $\Pi^0_2$ and observations in $\Delta^0_2$ keep every Engine question at level $\le\Sigma^0_3$, with exact levels $\Sigma^0_1/\Sigma^0_2/\Sigma^0_3$ for open/closed/$\Pi^0_2$ validity, while a single $\Sigma^0_2$ validity, a single $\Sigma^0_2$ observation, or a $\Pi^0_2$ (non-$\sigma$-compact) world space already gives $\Pi^1_1$-completeness. (iii) **The Engine over algebraic fields with root questions is $\Sigma^0_1$-complete**, one level below the $\Sigma^0_2$ bound left open earlier; the proof is a geometric criterion: $V<\infty$ iff the system has a point over the field of definition of every stratum of its component stratification. (iv) Growth bounds, bounded Cantor–Bendixson rank and countable arithmetical world classes give further collapses with exact costs, and an *index-of-compacta* principle recovers the arithmetical part of the analytic Hilbert-tenth ladder from Montel's theorem.

## Results

| # | Statement | Status |
|---|---|---|
| A | Algebraic extensions of a number field $k$, root questions, answers "solvable / unsolvable": $V(\Sigma)<\infty$ iff $X_\Sigma(k_\alpha)\ne\varnothing$ for every stratum $\alpha$ of the canonical component stratification, $k_\alpha$ its field of definition. $\{\Sigma:V<\infty\}$ and each $\{\Sigma:V\le b\}$ are $\Sigma^0_1$-hard; $\{V<\infty\}$ is $\Sigma^0_1$-complete; $V\le_{tt}\emptyset'$ and $\{V\le b\}\in\Delta^0_2$ | PROVED MODULO Hilbert irreducibility (Hilbert; Fried–Jarden), effective absolute decomposition, and undecidability of H10 over $k$ (Bhargava–Burungale for $\mathbb Q$; Alpöge et al., Bhargava–Burungale for all $k$) |
| A′ | For geometrically irreducible $X$ of positive dimension: $V<\infty\iff V=0\iff X(k)\neq\varnothing$ | PROVED (same inputs) |
| B | Topological finite-witness theorem: compact worlds, continuous bits, open validities $\Rightarrow$ (1) $\iff V<\infty$, with a finite tree and a finite clopen cover; the finite lower certificate of UniversalEngineDiscovery Thm 2 holds for every world class | PROVED |
| B′ | Effective form ($\Pi^0_1$ world class in Cantor space, truth-table bits, $\Sigma^0_1$ validities): $V<\infty$, $V\le b$ $\Sigma^0_1$-complete, $V=v$ $D_2$-complete | PROVED |
| C | Sharp Borel line ($\Sigma^0_2$ world class, $\Delta^0_2$ bits, $\Pi^0_2$ validities): $V\le b\in\Sigma^0_3$ ($\Pi^0_2$ for finite menus), $V<\infty\in\Sigma^0_3$. Exact: open validity $\Sigma^0_1$; closed validity $V<\infty$ $\Sigma^0_2$-complete; Boolean/$\Pi^0_2$ validity $V=0$ $\Pi^0_2$-complete and $V<\infty$ $\Sigma^0_3$-complete | PROVED |
| C′ | Each of: one $\Sigma^0_2$ validity; one $\Sigma^0_2$ bit with $\Sigma^0_1$ validities; a $\Pi^0_2$ world class with clopen bits and $\Sigma^0_1$ validity $\Rightarrow$ $\Pi^1_1$-complete | PROVED (Kleene normal form) |
| C″ | $\omega$-models of any c.e. $T$ true in second-order arithmetic, observations arithmetical in a distinguished set: Theorems C, C′ apply verbatim | PROVED |
| D | Growth: worlds in a $\Pi^0_1$ class of Baire space, bounded by $G$: $\Sigma^0_1(G)$; eventually bounded by $G$: $V\le b\in\Sigma^0_3(G)$, $\Pi^0_2(G)$ for finite menus | PROVED |
| E | Countable world classes: CB rank $\le n$ ($\Pi^0_1$ class in Cantor space), validities $\Sigma^0_m$: every leaf condition is $\Pi^0_{m+2n+1}$; computable ordinal rank: hyperarithmetic | PROVED (finite $n$); transfinite PROVED MODULO Cenzer–Clote–Smith–Soare–Wainer |
| F | Index of compacta: if a witness class is $\bigcup_{i\in I}K_i$ with $K_i$ uniformly effectively compact and $I\in\Pi^0_n$ ($n\ge1$), H10 over it is $\Sigma^0_{n+1}$; recovers $\Sigma^0_2(G)$ (growth rings), $\Sigma^0_3$ (computable growth), $\Sigma^0_4$ (coefficient-computable witnesses) | PROVED (upper bounds; hardness from the cited packages) |
| G | Theory reduction: for any world class $S$ and fragment $\Phi$ closed under Boolean combinations, Engine discovery over $S$ is computably equivalent, up to one existential quantifier, to the $\Phi$-theory of $S$ | PROVED |

## 1. Setting

We use the contract of UniversalEngineDiscovery §1. A world $x$ answers a question $q$ by a bit $r_q(x)$. The answer set $A$ is finite and nonempty, and $G_a$ is the validity set of $a$. Prices $c_q$ are natural numbers. A tree has price $c_q+\max(p(t_0),p(t_1))$ at a node asking $q$, and $V(S)$ is the least price of a tree correct on all of $S$. The *record* of $x$ is $\rho(x)=(r_q(x))_q\in2^Q$. Hypothesis (1) of the Discovery package says: every world $x$ has an answer $a$ valid at every world with the record of $x$.

For a tree $t$ and leaf $\ell$, let $P_\ell$ be the conjunction of signed bits on the path to $\ell$ and $a_\ell$ the leaf answer. Then $t$ is correct on $S$ iff for every leaf, every $x\in S$ satisfies $P_\ell(x)\to G_{a_\ell}(x)$. We call this the **leaf condition**. Every complexity bound below is a bound on leaf conditions followed by an existential quantifier over finite trees. A *finite menu* means: for each $b$, the set $Q_b=\{q:c_q\le b\}$ is finite and computable from $b$, as in Discovery §3. Then there are finitely many reduced trees of price $\le b$, and "$V\le b$" is a finite disjunction of finite conjunctions of leaf conditions.

## 2. The topological finite-witness theorem (B, B′)

**Theorem B.** Let $W$ be a compact space, each $r_q$ continuous on $W$ (so each fibre $\{r_q=i\}$ is clopen) and each $G_a$ open. Then (1) holds iff $V(W)<\infty$. In that case there are finitely many questions $F$, a tree scanning $F$ of price $\le\sum_{q\in F}c_q$, and a finite clopen cover of $W$ certifying it.

*Proof.* Necessity is indistinguishability, as in Discovery Thm 1. For sufficiency fix $x$ and the answer $a$ from (1). The set $E_x=\{y\in W:\rho(y)=\rho(x)\}=\bigcap_q\{y:r_q(y)=r_q(x)\}$ is an intersection of clopen sets and lies in $G_a$. The closed sets $\{y:r_q(y)=r_q(x)\}\setminus G_a$ of the compact space $W\setminus G_a$ have empty intersection, so finitely many already do. Hence there is a finite partial record $P_x$ of $x$ with $P_x\subseteq G_a$; $P_x$ is clopen and contains $x$. The sets $P_x$ cover $W$, and compactness gives $P_{x_1},\dots,P_{x_k}$. Ask the union $F$ of their questions and return the answer of the first matching $P_{x_i}$. $\square$

UniversalEngineDiscovery Theorem 1 is the case where $W$ is the Stone space of complete types of $T$ and bits and validities are sentences, so every set involved is clopen. Theorem 3c of LinearShiftSystemsOverTheIntegersAreDecidable is a failure of openness: "$X$ finite" is $\Sigma^0_2$ and not open.

**The lower certificate is free.** UniversalEngineDiscovery Theorem 2 (the rank bound $|W'|\le1+(k-1)d_b$ for a set $W'$ of worlds defeating every tree of price $\le b$) uses only linear algebra over the finite set of reduced trees; it holds for *every* world class with finite $Q_b$. So above the wall, the two certificates behave differently. The lower certificate always exists and is finite. Only the upper one, and the search for it, can fail. For $\omega$-models with finite menus this gives a $\Sigma^1_1$ definition: $V>b$ iff there are at most $1+(k-1)D_b$ coded $\omega$-models of $T$ on which every reduced tree of price $\le b$ fails somewhere. This matches the $\Pi^1_1$ upper bound for $V\le b$ in Theorem 3c of the shift-systems package.

**Theorem B′ (effective form).** Let $W\subseteq2^\omega$ be a $\Pi^0_1$ class, the bits truth-table functionals (uniformly clopen), the validities $\Sigma^0_1$ (given by indices), and the prices computable. Then $\{V<\infty\}$ and $\{(\Pi,b):V\le b\}$ are $\Sigma^0_1$-complete and $\{V=v\}$ is $D_2$-complete for $v\ge1$. If moreover $W$ is decidable (a computable tree without dead ends), the validities are clopen and the menus finite, then $V\le b$ is decidable.

*Proof.* A leaf condition says that the $\Pi^0_1$ class $W\cap P_\ell\setminus G_{a_\ell}$ is empty, which is $\Sigma^0_1$ by König's lemma. An existential quantifier over trees keeps $\Sigma^0_1$, and $V=v$ is $\Sigma^0_1\wedge\Pi^0_1$. Under the extra hypotheses, $W\cap P_\ell\setminus G_{a_\ell}$ is the intersection of a decidable closed set with a clopen set, and its emptiness is decidable. For hardness, the space of complete consistent extensions of a c.e. theory is a $\Pi^0_1$ class with clopen sentence-bits. So the $\Sigma^0_1$ and $D_2$ lower bounds of Theorem 3a of LinearShiftSystemsOverTheIntegersAreDecidable transfer. $\square$

For $\Sigma^0_2$ world classes $\bigcup_iW_i$, the same argument gives the $\Pi^0_2$ leaf bound of Theorem C.

## 3. The sharp Borel line (C, C′, C″)

**Theorem C.** Let $W=\bigcup_iW_i\subseteq2^\omega$ be a $\Sigma^0_2$ class, let every bit be $\Delta^0_2$ (given by a $\Sigma^0_2$ and a $\Pi^0_2$ index) and every validity $\Pi^0_2$. Then each leaf condition is $\Pi^0_2$. Hence "$V\le b$" is $\Sigma^0_3$ ($\Pi^0_2$ with finite menus), "$V<\infty$" is $\Sigma^0_3$, and "$V=v$" is $\Sigma^0_3\wedge\Pi^0_3$.

*Proof.* $\neg P_\ell$ is a finite disjunction of negated literals. Each is $\Delta^0_2$, hence $\Pi^0_2$, so $\neg P_\ell\vee G_a$ is $\Pi^0_2$: $\forall m\exists n\,R(X{\upharpoonright}n,m,n)$ with $R$ computable. For a $\Pi^0_1$ class $W_i$ with tree $T_i$,
$$\forall X\in W_i\ \exists n\ R(X{\upharpoonright}n,m,n)\iff\exists N\ \forall\sigma\in2^N\ \big(\sigma\notin T_i\ \vee\ \exists n\le N\ R(\sigma{\upharpoonright}n,m,n)\big),$$
by König's lemma. This is $\Sigma^0_1$. Quantifying $\forall i\,\forall m$ gives $\Pi^0_2$. Finitely many leaves and finitely many reduced trees (finite menus) keep $\Pi^0_2$, and the existential quantifier over trees and budgets gives $\Sigma^0_3$. $\square$

**Exact levels inside the line.** Take $W=2^\omega$, bits $X(n)$ at price 1.
1. *Open validities.* Theorem B′: $\Sigma^0_1$-complete, and the finite-witness theorem holds.
2. *Closed validities allowed.* A leaf with closed validity is $\Pi^0_1$, so $V\le b$ is $\Pi^0_1$ with finite menus and $V<\infty$ is $\Sigma^0_2$. **$V<\infty$ is $\Sigma^0_2$-complete, and (1) holds although no finite tree exists.** Let $x\in A\iff\exists s\forall t\,R(x,s,t)$, and put $\mathrm{good}(s)\iff\exists s_0\le s\ \forall t\,R(x,s_0,t)$, a $\Pi^0_1$ condition that is upward closed in $s$. Answer $b$ is valid on $X\ne0^\omega$ (open). Answer $a$ is valid on $\{0^\omega\}\cup\{0^s1Y:\mathrm{good}(s)\}$. This set is closed, since its complement $\bigcup\{[0^s1]:\neg\mathrm{good}(s)\}$ is effectively open. If $x\in A$ with witness $s_0$, read $X(0),\dots,X(s_0)$, answer $a$ if all are $0$ and $b$ otherwise: every world $0^s1Y$ with $s>s_0$ is good. If $x\notin A$, a tree reading $N$ bits on the zero path fails at $0^\omega$ if it answers $b$, and at $0^{N}1^\omega$ if it answers $a$. Hypothesis (1) always holds: $0^\omega$ gets $a$ and every other record gets $b$. In this example the problem is not compactness of the worlds but the closed validity.
3. *$\Pi^0_2$ (or Boolean $\Sigma^0_1$) validities.* **$V=0$ is $\Pi^0_2$-complete and $V<\infty$ is $\Sigma^0_3$-complete.** For $\Pi^0_2$-hardness let $x\in A\iff\exists^\infty s\,R(x,s)$. The class $P_x=\{0^\omega\}\cup\{0^n10^\omega:\forall s\ge n\ \neg R(x,s)\}$ is uniformly $\Pi^0_1$. Use one answer, valid on $(2^\omega\setminus P_x)\cup\{0^\omega\}$ (open $\cup$ closed). Then $V=0$ iff $P_x\subseteq\{0^\omega\}$ iff $x\in A$. For $\Sigma^0_3$, write $x\in A\iff\exists s\,B(x,s)$ with $B\in\Pi^0_2$, made upward closed in $s$ by $\exists s'\le s$. Repeat item 2 with answer $a$ valid on $\{0^\omega\}\cup\bigcup_s0^s1\,\theta_s$, where $\theta_s$ is the item-3 validity for $B(x,s)$. This set is still open $\cup$ closed, since the closed pieces converge to $0^\omega$. The argument of item 2 then goes through with "$\forall Y\,\theta_s(Y)$" in place of $\mathrm{good}(s)$.

**Theorem C′ (the line is sharp).** Each of the following families is $\Pi^1_1$-complete, even with no questions or with one question.
1. *One $\Sigma^0_2$ validity.* Let $T\subseteq\omega^{<\omega}$ be a computable tree. Decode $X$ with infinitely many 1s as $f_X\in\omega^\omega$ (gap lengths). Put $\theta_T(X)$ = "$X$ has finitely many 1s, or some decoded initial segment of $f_X$ leaves $T$" ($\Sigma^0_2$). With one answer of validity $\theta_T$, $V=0$ iff $T$ is well-founded.
2. *One $\Sigma^0_2$ bit with $\Sigma^0_1$ validities.* Use the question "$X$ has finitely many 1s" at price 1. Answer $b$ is valid on $X\ne1^\omega$, and answer $a$ on "a decoded segment leaves $T$". Then $V\le1$ iff $T$ is well-founded (for $\langle\rangle\in T$): ask the question, answer $b$ on yes and $a$ on no. No price-0 tree works, because $a$ fails at $0^\omega$ and $b$ fails at $1^\omega$.
3. *A $\Pi^0_2$ world class.* $W=\{X:X\text{ has infinitely many 1s}\}\cong\omega^\omega$. With no question and the single $\Sigma^0_1$ validity "a decoded segment leaves $T$", $V=0$ iff $T$ is well-founded.

The upper bound $\Pi^1_1$ holds in all three cases, because each leaf condition is a universal set quantifier over an arithmetical matrix. $\square$

So the wall sits exactly where the leaf condition becomes $\forall X\,\Sigma^0_2(X)$ over a compact space, or $\forall X\,\Sigma^0_1(X)$ over a non-$\sigma$-compact one. Both are Kleene normal forms of $\Pi^1_1$.

**Corollary C″ ($\omega$-models).** Let $T$ be c.e. and true in $(\omega,\mathcal P(\omega))$, for instance any c.e. subtheory of second-order arithmetic $\mathrm Z_2$ extending $\mathrm{ACA}_0$. Let the worlds be pairs $(M,X)$ with $M$ an $\omega$-model of $T$ and $X\in M$ named by a constant. Let the bits and validities be formulas without set quantifiers, so they are arithmetical in $X$. Then truth in $(M,X)$ depends only on $X$, because arithmetical formulas are absolute between $\omega$-models. Every $X$ lies in a countable $\omega$-model of $T$ (a countable elementary submodel of $(\omega,\mathcal P(\omega))$ containing $X$). Hence the world space is $2^\omega$ and Theorems C and C′ apply verbatim.

In the language of quantifier rank, the collapse holds when validities are $\Pi_2$ and bits are $\Delta_2$ in $X$. It fails at the first $\Sigma_2$ validity or non-$\Delta_2$ bit, and at the first set quantifier (Theorem 3c of the shift-systems package).

## 4. The Engine over algebraic fields is $\Sigma^0_1$-complete (A, A′)

Fix a number field $k$ inside $\bar{\mathbb Q}$. The worlds are the algebraic extensions $K$ of $k$. The questions are "$f$ has a root in $K$" for $f\in\mathcal O_k[x]$. The answers are "$\Sigma$ is solvable in $K$" and "$\Sigma$ is unsolvable in $K$", for a fixed finite system $\Sigma$ over $\mathcal O_k$ with zero scheme $X=X_\Sigma\subseteq\mathbb A^N_k$. For $k=\mathbb Q$ this is §4 of LinearShiftSystemsOverTheIntegersAreDecidable. There it is shown that (1) holds and that $V<\infty$ iff $\Sigma$ has finitely many minimal fields of solvability. The set $\{V<\infty\}$ was placed in $\Sigma^0_2$, and its exact level was left open.

*Topological view.* Subfields of $\bar{\mathbb Q}$ containing $k$ form a closed, hence compact, subset of $2^{\bar{\mathbb Q}}$. Root bits are clopen, because $f$ has a root in $K$ iff one of its finitely many roots lies in $K$. "Solvable" is open and "unsolvable" is closed. So Theorem C, item 2, gives $\Sigma^0_2$ again. The arithmetic geometry below removes one more quantifier.

**Notation.** For $P\in X(\bar{\mathbb Q})$ let $k(P)$ be its residue field. $\mathrm{Sol}=\{K:X(K)\ne\varnothing\}$ is upward closed, and every member contains a member of $\mathcal M(X)$, the set of minimal elements of $\{k(P)\}$, by descent in degree. For an irreducible closed $W\subseteq X_{\bar{\mathbb Q}}$, let $k_W\supseteq k$ be its field of definition, the fixed field of its stabiliser in $\mathrm{Gal}(\bar{\mathbb Q}/k)$. In characteristic $0$, $W$ is defined over $k_W$ and is geometrically irreducible there.

**Canonical stratification.** Put $Z_0=X_{\bar{\mathbb Q}}$. Given a closed Galois-stable $Z_j$ with irreducible components $Y_1,\dots,Y_r$, let $Y_i^\circ=Y_i\setminus\bigcup_{i'\ne i}Y_{i'}$, and let $Z_{j+1}=\bigcup_{i\ne i'}(Y_i\cap Y_{i'})$. This set is closed and Galois-stable, and properly smaller. The process stops by Noetherian induction. The strata are the $Y_i^\circ$ at all stages, with closures $\bar S_\alpha=Y_i$ and fields $k_\alpha=k_{Y_i}$.

**Lemma 1.** If $P\in S_\alpha$, then $k_\alpha\subseteq k(P)$.

*Proof.* Let $\sigma$ fix $k(P)$. Then $\sigma$ permutes the components of the Galois-stable $Z_j$, and $\sigma(Y_i)$ contains $\sigma P=P$. Since $P$ lies on no other component, $\sigma Y_i=Y_i$, so $\sigma$ fixes $k_{Y_i}$. $\square$

**Lemma 2 (Hilbert step).** Let $W\subseteq X_{\bar{\mathbb Q}}$ be irreducible and closed, and let $k'\supseteq k_W$ be a finite extension. Then there is $P\in W(\bar{\mathbb Q})$ with $k(P)=k_W(P)$ and $k(P)\cap k'=k_W$.

*Proof.* If $\dim W=0$ take $P$ the point of $W$; then $k(P)=k_W$. Otherwise let $W^\circ=W\setminus\bigcup_{\sigma W\ne W}(W\cap\sigma W)$, over the finitely many conjugates. It is open and dense, and defined over $k_W$. As in Lemma 1, every $P\in W^\circ$ has $k(P)\supseteq k_W$, hence $k(P)=k_W(P)$. Choose an affine open $U\subseteq W^\circ$ and a finite surjection $\pi:U\to\mathbb A^d_{k_W}$ (Noether normalisation), of degree $n$. Choose a primitive element $y$ of $k_W(U)/k_W(t)$ with minimal polynomial $F(t,Y)$. Because $U$ is geometrically irreducible, $k'\otimes_{k_W}k_W(U)$ is a field, so $F$ stays irreducible over $k'(t)$. Number fields are Hilbertian. A Hilbert subset of $k'^d$ contains a Hilbert subset of $k_W^d$ (Fried–Jarden, *Field Arithmetic*, Cor. 12.2.3), and Hilbert sets meet every nonempty Zariski-open set. So there is $t_0\in k_W^d$, in the open set over which $\pi^{-1}$ is described by $F$, with $F(t_0,Y)$ irreducible over $k'$. The fibre point $P$ has $[k_W(P):k_W]=n=[k'(P):k']$, so $k_W(P)$ and $k'$ are linearly disjoint over $k_W$. If $E=k_W(P)\cap k'$ were larger than $k_W$, then $[k'(P):k']\le[k_W(P):E]<n$. $\square$

**Theorem A (geometric criterion).** The following are equivalent:
- (a) $\mathcal M(X)$ is finite, i.e. $V<\infty$;
- (b) for every irreducible closed $W\subseteq X_{\bar{\mathbb Q}}$, $X(k_W)\ne\varnothing$;
- (c) $X(k_\alpha)\ne\varnothing$ for every stratum $\alpha$ of the canonical stratification.

*Proof.* (b)⇒(c) is immediate.

(c)⇒(a). Every $P\in X(\bar{\mathbb Q})$ lies in some stratum $S_\alpha$, so $k(P)\supseteq k_\alpha$ by Lemma 1. And $k_\alpha\in\mathrm{Sol}$ by (c). So $k(P)$ contains a minimal field lying inside $k_\alpha$. Hence $\mathcal M(X)$ consists of subfields of the finitely many $k_\alpha$, and is finite.

(a)⇒(b). Let $\mathcal M(X)=\{M_1,\dots,M_m\}$, a set closed under conjugation, and let $k'$ be the Galois closure over $k$ of $k_WM_1\cdots M_m$. Lemma 2 gives $P$ with $L=k(P)\in\mathrm{Sol}$ and $L\cap k'=k_W$. Then $L$ contains some $M_j$, and $M_j\subseteq L\cap k'=k_W$. So $X(k_W)\supseteq X(M_j)\ne\varnothing$. $\square$

**Corollary A′.** If $X$ is geometrically irreducible over $k$ and $\dim X\ge1$, the only stratum of positive dimension has field $k$. So $V<\infty\iff X(k)\ne\varnothing\iff V=0$. For example, the conic $x^2+y^2+1=0$ over $\mathbb Q$ has $V=\infty$, and the pair of lines $x^2+1=0$ in $\mathbb A^2$ has $V=1$: its only stratum field is $\mathbb Q(i)$, and that field has points.

**Theorem A (complexity).**
1. $\{\Sigma:V<\infty\}$ is $\Sigma^0_1$-complete, for every number field $k$.
2. For each $b$, $\{\Sigma:V\le b\}$ is $\Sigma^0_1$-hard and lies in $\Delta^0_2$.
3. The function $\Sigma\mapsto V(\Sigma)$ is truth-table reducible to $\emptyset'$.

*Proof.* *Upper bound.* The canonical stratification and the fields $k_\alpha$ are computable from $\Sigma$. Use absolute primary decomposition (Chistov–Grigoriev; Seidenberg's constructions in algebra). The field of definition of an absolutely prime ideal is generated by the coefficients of its reduced Gröbner basis. By (c), $V<\infty$ is a computable finite conjunction of the $\Sigma^0_1$ statements "$X(k_\alpha)\ne\varnothing$", proved by searching $k_\alpha^N$.

*Hardness.* H10 over $k$ (solvability in $k$ itself) is undecidable, hence $\Sigma^0_1$-complete. For $k=\mathbb Q$ this follows from $\mathbb Z$ being Diophantine in $\mathbb Q$ (Bhargava–Burungale, arXiv 2611.16130). For every number field it is Alpöge et al. and Bhargava–Burungale (arXiv 2612.08971). Given $P(x_1,\dots,x_n)$, let $C$ be a smooth conic over $k$ with $C(k)=\varnothing$, and put $X_P=(V(P)\times\mathbb A^2)\cup(\mathbb A^n\times C)$, the zero set of $P(x)\cdot q_C(y)$. If $P$ has a $k$-point, then $X_P(k)\ne\varnothing$ and $V=0$. Otherwise $X_P(k)=\varnothing$, and the geometrically irreducible component $\mathbb A^n\times C$ has field $k$, so $V=\infty$ by (b). Hence $P\mapsto X_P$ reduces H10$(k)$ to $\{V<\infty\}$ and to every $\{V\le b\}$.

*$\Delta^0_2$ and tt.* Suppose $V<\infty$. By Lemma 1 and (c), $\mathrm{Sol}$ is the set of $K$ containing a conjugate of some $F\subseteq k_\alpha$ with $X(F)\ne\varnothing$, so it is determined by finitely many bits $\beta_F=[X(F)\ne\varnothing]$. Given these bits, correctness of a fixed root-question tree is decidable. A leaf's realisers are the fields containing a chosen root of each positively asked polynomial and no root of the negatively asked ones. Its minimal realisers are finitely many composita, and both "all realisers lie in $\mathrm{Sol}$" and "no realiser lies in $\mathrm{Sol}$" reduce to finitely many tests on composita of number fields. Thus "$V\le b$" is a disjunction, over the finitely many bit vectors $\beta$, of "the bits equal $\beta$" (a Boolean combination of $\Sigma^0_1$ statements) and "some tree of price $\le b$ is correct for $\beta$" ($\Sigma^0_1$). This lies in $\Delta^0_2$. The value $V$ is computed from $\emptyset'$ with a computable list of queries. $\square$

So this algebraic Engine sits exactly at the c.e. level of the first-order Engine, although the finite-witness theorem fails for it.

## 5. Growth bounds and Baire-space worlds (D)

Codes of countable $\omega$-models live in Baire space, which is not $\sigma$-compact. Let $W\subseteq\omega^\omega$ be a $\Pi^0_1$ class. Let the bits be truth-table functionals (continuous with computable modulus on bounded pieces) and the validities $\Sigma^0_1$.

**Theorem D.**
1. If $W\subseteq\{f:f\le G\}$, then $W$ is $G$-effectively compact and Theorem B′ relativises: $V\le b$ and $V<\infty$ are $\Sigma^0_1(G)$, and the finite-witness theorem holds.
2. If $W\subseteq\{f:f\le^*G\}$ (eventually bounded), then $W=\bigcup_c\big(W\cap\{f:\forall n\ f(n)\le\max(G(n),c)\}\big)$ is a $\Sigma^0_2(G)$ union of $G$-compact classes. The leaf conditions are $\Pi^0_2(G)$, so $V\le b$ is $\Pi^0_2(G)$ with finite menus and $\Sigma^0_3(G)$ in general.
3. Without a bound, Theorem C′(3) applies: $\Pi^1_1$-complete.

*Proof.* Items 1 and 2 are the proofs of B′ and C relative to $G$, with König's lemma for $G$-bounded trees. Item 3 is C′(3). $\square$

*Remark ($\Sigma^1_1$ boundedness).* For a $\Pi^0_1$ class $W\subseteq\omega^\omega$ that is $\sigma$-bounded, Kechris's effective theory of $\sigma$-bounded sets (Trans. AMS 229, 1977) provides a hyperarithmetic dominating $G$. With such a $G$, item 2 places the Engine at $\Sigma^0_3(G)$, a hyperarithmetic level, i.e. $\Sigma^0_{\alpha+3}$ for the rank $\alpha$ of $G$. We record this as PROVED MODULO that theorem. The resulting picture is a Hurewicz-type dichotomy: either the world class is $\sigma$-bounded and the Engine is hyperarithmetic, or it contains a superperfect closed set and the Engine is boldface $\Pi^1_1$-complete over it.

## 6. Countable world classes (E)

**Theorem E.** Let $W\subseteq2^\omega$ be a $\Pi^0_1$ class with Cantor–Bendixson rank at most $n$ ($W^{(n)}=\varnothing$). Let the bits be clopen and the validities $\Sigma^0_m$. Then each leaf condition is $\Pi^0_{m+2n+1}$, so the Engine is arithmetical.

*Proof.*
1. *Isolated points of a $\Pi^0_1(H)$ class are computable in $H$.* If $P\cap[\sigma]=\{X\}$, then $X(j)=i$ iff the branch $X{\upharpoonright}j\,(1-i)$ dies, and exactly one branch dies at a finite stage, by compactness.
2. *The derived set.* "$P\cap[\sigma]$ is a singleton" is a $\Pi^0_2(H)$ property of $\sigma$, so $P'$ is $\Pi^0_1(H'')$. By induction, $W^{(j)}$ is $\Pi^0_1(\emptyset^{(2j)})$, and every point of rank $j$ is computable in $\emptyset^{(2j)}$, uniformly from an isolating $\sigma$.
3. *Leaf conditions.* A leaf condition reads: for all $j<n$ and all $\sigma$, either $\sigma$ does not isolate a point of $W^{(j)}$ ($\Sigma^0_{2j+2}$), or that point $X$ satisfies $\neg P_\ell\vee G_a$ ($\Sigma^0_m$ relative to $\emptyset^{(2j)}$, i.e. $\Sigma^0_{m+2j}$). This is $\Pi^0_{m+2n+1}$. $\square$

For a computable ordinal rank $\alpha$ the same induction runs along a notation for $\alpha$. Members of rank $\alpha$ are computable in $\emptyset^{(2\alpha)}$ (Cenzer–Clote–Smith–Soare–Wainer, APAL 31, 1986), and the bound becomes hyperarithmetic.

*Countable arithmetical families.* If the worlds are $\{X_e:e\in I\}$ with $I\in\Pi^0_n$ and $X_e=\Phi_e^H$ for $e\in I$, then with clopen bits and $\Sigma^0_1$ validities each leaf condition is $\forall e\,(e\notin I\vee\Sigma^0_1(H))$, i.e. $\Pi^0_{n+1}(H)$. The finite-witness theorem fails here: finite and infinite computable sets share all finite prefixes. Even so, the Engine is arithmetical. For the computable worlds ($I$ = total indices, $n=2$) and for truth-table images of $H$, this gives $\Pi^0_3(H)$.

## 7. Index of compacta and the analytic H10 ladder (F)

Let $\mathcal O(\mathbb C^2)$ carry the coefficient representation, and let the constants be $L=\{z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}\}$, as in WitnessEffectivityLadderForAnalyticHilbertTenth. For a polynomial system $P$ over $\mathbb Z[L]$ and a tuple $f$ of entire functions, each Taylor coefficient of $P(f)$ is a polynomial in finitely many coefficients of $f$ and of the constants. So "$P(f)=0$" is a $\Pi^0_1$ property of the coefficient names.

**Theorem F.** Let $\mathcal R=\bigcup_{i\in I}K_i$, where the $K_i$ are uniformly $\Pi^0_1$ subclasses of uniformly computably bounded coefficient boxes. Then "$\exists f\in K_i\ P(f)=0$" is $\Pi^0_1$ uniformly in $i$, and $\mathrm{H10}(\mathcal R)$ is $\Sigma^0_{n+1}$ if $I\in\Pi^0_n$ ($n\ge1$), $\Sigma^0_2$ if $I$ is computable, and $\Pi^1_1$ if $I\in\Pi^1_1$.

*Proof.* The negation "$\forall f\in K_i\ \exists$ a coefficient of $P(f)$ that is nonzero" is an open cover of an effectively compact set, so it is $\Sigma^0_1$ by compactness. Then $\mathrm{H10}(\mathcal R)\iff\exists i\,(i\in I\wedge\Pi^0_1)$. $\square$

**Montel boxes.** For a monotone $G\ge e^{2\pi r}$, let $K_C=\{f:|a_{jk}|\le C\,G(r+C)^C/r^{j+k}\ \forall r\in\mathbb N_{\ge1}\}$. By Cauchy's estimates, the functions with $|F(z)|\le C\,G(\|z\|_\infty+C)^C$ lie in $K_C$. Conversely, summing with $s=\lceil r\rceil+1$, every $f\in K_C$ satisfies $M_f(r)\le C(r+2)^2G(r+C+2)^C$, which is a bound of the same form. So the growth ring $\mathcal O[G]$ of GrowthRungsGenericIdealsAndComputableGrowthForAnalyticHilbertTenth equals $\bigcup_CK_C$, and Montel's theorem is the compactness behind it. Theorem F then gives:

| Witness class | Compact pieces | Index set | Level from F | Known exact level |
|---|---|---|---|---|
| $\mathcal O[G]$ | Montel boxes $K_C$ | $\mathbb N$ | $\Sigma^0_2(G)$ | $\Sigma^0_2(G)$ (Growth Rungs, Prop 3; complete for $G_a$) |
| computable growth $\mathcal O_{\rm cb}$ | boxes for $\varphi_e$ | total indices, $\Pi^0_2$ | $\Sigma^0_3$ | $\Sigma^0_3$-complete (Growth Rungs, Thm 4) |
| coefficient-computable | singletons | entire indices, $\Pi^0_3$ | $\Sigma^0_4$ | $\Sigma^0_4$-complete (CoefficientWitnessesZeroSetsAndRealShapesForAnalyticHilbertTenth, Thm 1) |
| HYP witnesses | singletons | $\Pi^1_1$ | $\Pi^1_1$ | $\Pi^1_1$ (ladder) |
| all of $\mathcal O(\mathbb C^2)$ | not $\sigma$-compact | — | $\Sigma^1_1$ | $\Sigma^1_1$-complete (Ganz, Hexagon 2612.00734; UniversalSigmaOneOneDiophantineEquations) |

So **the arithmetical part of the analytic ladder is exactly the $\sigma$-compact part**. The rung is one more than the complexity of the index set of compact pieces. This is the existential dual of Theorems C and D: the Engine handles a ring class arithmetically when its witnesses form an arithmetically indexed union of compacta.

## 8. Theory reduction (G)

**Theorem G.** Let $S$ be any class of structures for a logic. Let $\Phi$ be a set of sentences closed under Boolean combinations and containing all bit and validity sentences, and put $\mathrm{Th}_\Phi(S)=\{\varphi\in\Phi:S\models\varphi\}$. Then $\{(\Pi,b):V\le b\}$ is $\Sigma^0_1(\mathrm{Th}_\Phi(S))$, and it is truth-table reducible to $\mathrm{Th}_\Phi(S)$ under finite menus. Conversely, $\mathrm{Th}_\Phi(S)\le_m\{\Pi:V=0\}$, using no questions and one answer valid iff $\varphi$.

*Proof.* A leaf condition is the membership $(P_\ell\to G_{a_\ell})\in\mathrm{Th}_\Phi(S)$. $\square$

Hence every collapse is a computation of a fragment theory. Examples:
- **Decidable first-order theories:** with finite menus, $V\le b$ is decidable.
- **The real exponential field, worlds = points of $\mathbb R^n$:** the leaf conditions are sentences of $\mathrm{Th}(\mathbb R_{\exp})$, which is decidable by Macintyre–Wilkie given Schanuel's conjecture, now a theorem (openai/math, Lean). So $V\le b$ is decidable with finite menus, and $V<\infty$ is $\Sigma^0_1$. For the questions "$x\in(1/(n+1),1/n]$", "$x\in[-1/n,-1/(n+1))$" ($n\ge1$) and "$|x|>1$" and the answers "$x=0$" / "$x\neq0$", hypothesis (1) holds although $V=\infty$. So in o-minimal settings the finite-witness theorem fails, while discovery stays decidable.
- **$\omega$-models with $L_2$ sentences:** $\mathrm{Th}_\Phi$ is the set of $\Pi^1_1$ truths plus Boolean combinations, which is the content of Theorem 3c of the shift-systems package.

## Earlier packages that change

- **LinearShiftSystemsOverTheIntegersAreDecidable**:
  - Open question 4 (the exact level of $\{\Sigma:V<\infty\}$ over algebraic fields) is settled: **$\Sigma^0_1$-complete** (Theorem A), and the same holds over every number field.
  - The minimal-field criterion of its Theorem 4 now has a geometric form, (b)/(c).
  - Its Theorem 3c failure is identified as a failure of openness of validity. Theorem C locates the line exactly at $\Sigma^0_2$ validity.
- **UniversalEngineDiscovery**:
  - Theorem 1 generalises to compact world spaces with continuous bits and open validity (Theorem B).
  - Theorem 2 (the lower certificate) is noted to hold for arbitrary world classes.
  - The caveat in §1 about "a separate compactness argument" is now quantified by Theorems B–E.
- **GrowthRungsGenericIdealsAndComputableGrowthForAnalyticHilbertTenth**, **CoefficientWitnessesZeroSetsAndRealShapesForAnalyticHilbertTenth** and **WitnessEffectivityLadderForAnalyticHilbertTenth**: their upper bounds ($\Sigma^0_2(G)$, $\Sigma^0_3$, $\Sigma^0_4$) are unified by Theorem F via Montel compactness, and the arithmetical rungs are characterised as the $\sigma$-compact witness classes.

## Open questions

1. The exact level of $\{\Sigma:V\le b\}$ over algebraic fields for $b\ge1$. It is $\Sigma^0_1$-hard and in $\Delta^0_2$, and $V$ is not monotone in the set of solvable subfields, which suggests $D_2$-completeness.
2. Theorem A for algebraic extensions of global function fields (Goel's DPRM over $\mathbb F_q(t)$ supplies the hardness), and for questions richer than roots.
3. Is the family of instances whose world space is a *countable* $\Pi^0_1$ class with a $\Sigma^0_2$ validity, with rank unbounded over computable ordinals, $\Pi^1_1$-complete?
4. A Scott-rank analogue of Theorem E for $\omega$-model worlds with $L_2$ observations: does bounded Scott rank of the coded models give hyperarithmetic Engine questions?
5. A converse to Theorem F: is every arithmetical rung of a witness class whose H10 is arithmetical realised by a $\sigma$-compact subclass with the same H10?

## Credits

- D. Hilbert (irreducibility theorem); M. Fried and M. Jarden, *Field Arithmetic* (Hilbert sets under finite extensions).
- A. Weil (fields of definition).
- E. Noether (normalisation).
- A. L. Chistov and D. Yu. Grigoriev; A. Seidenberg (effective absolute decomposition).
- M. Bhargava and A. Burungale (arXiv 2611.16130: $\mathbb Z$ Diophantine in $\mathbb Q$; arXiv 2612.08971); L. Alpöge et al. (Hilbert's tenth problem over number fields).
- S. C. Kleene (normal form for $\Pi^1_1$); D. Kőnig (König's lemma).
- W. Hurewicz; A. S. Kechris (Trans. AMS 229, 1977: effective $\sigma$-boundedness).
- G. Kreisel; D. Cenzer, P. Clote, R. Smith, R. Soare, S. Wainer (members of countable $\Pi^0_1$ classes, APAL 31, 1986).
- P. Montel (normal families); A. Cauchy (coefficient estimates).
- A. Macintyre and A. Wilkie (decidability of $\mathbb R_{\exp}$ given Schanuel's conjecture); Schanuel's conjecture (openai/math, Lean).
- D. Ganz (Hexagon 2612.00734); D. Goel (Hexagon 2612.04094).
- The packages UniversalEngineDiscovery, LinearShiftSystemsOverTheIntegersAreDecidable, GrowthRungsGenericIdealsAndComputableGrowthForAnalyticHilbertTenth, CoefficientWitnessesZeroSetsAndRealShapesForAnalyticHilbertTenth, WitnessEffectivityLadderForAnalyticHilbertTenth and UniversalSigmaOneOneDiophantineEquations.

Authored by AI; not verified by humans.
