# Ordinal certificates and proof strength for the Universal Engine

Status: Informal, for review.

**Summary.** Over ω-models of a c.e. theory the Engine question "$V\le b$" is $\Pi^1_1$-complete (LinearShiftSystemsOverTheIntegersAreDecidable, Theorem 3c), so no arithmetical or hyperarithmetical procedure decides it. That is the wall. This package does not move it. It *raises* it: it gives every solvable instance an ordinal, the **certificate rank** $\rho<\omega_1^{CK}$. This is the height of the cut-free ω-logic proofs that justify an optimal tree. The rank then measures exactly how much of the wall a given oracle or theory clears.

- Rank $\le n$ is decidable in exactly $\emptyset^{(n)}$.
- Rank $\le\gamma$ is decidable in $\emptyset^{(\gamma+1)}$ and is $\emptyset^{(\gamma-c)}$-hard, where $c$ is a fixed constant.
- Every $\Sigma^1_1$ family of solvable instances has bounded rank.
- A theory $U$ certifies only instances of rank below its proof-theoretic ordinal. Below that ordinal, rank and provability are incomparable.
- Reverse mathematics locates the Engine theorems at WKL₀, ACA₀, Σ¹₁-AC₀ and Π¹₁-CA₀.

What the upgrade does **not** do: for every recursive $\alpha$, rank $<\alpha$ leaves out solvable instances. The union of all levels is $\Pi^1_1$-complete and is decided by no hyperarithmetical procedure. Kleene's $\mathcal O$ is the exact oracle for the whole question.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Ordinal finite-witness theorem.** Over ω-models, $V\le b$ iff some tree of price $\le b$ has recursive cut-free ω-proofs of all its leaf sequents. Their heights are $<\omega_1^{CK}$. The whole $\Pi^1_1$ content sits in one well-ordering statement | PROVED MODULO ω-completeness (Henkin, Orey, Schütte) |
| 2a | Rank strata $R_n=\{\rho\le n\}$: $R_n\equiv_T\emptyset^{(n)}$ for $1\le n<\omega$ | PROVED |
| 2b | For infinite $\gamma=\lambda+n$: $\emptyset^{(\lambda+\max(n-c,0))}\le_m R_\gamma\le_T\emptyset^{(\lambda+n+1)}$, with a constant $c$ of the calculus | PROVED |
| 2c | Each $R_\gamma$ is hyperarithmetical, $\bigcup_\gamma R_\gamma=\{V\le b\}$, and the ranks are cofinal in $\omega_1^{CK}$ | PROVED |
| 3 | **Boundedness.** Every $\Sigma^1_1$ set of solvable instances lies in some $R_\gamma$, $\gamma<\omega_1^{CK}$. Hence no hyperarithmetical function bounds the rank of the optimum | PROVED MODULO Spector–Gandy boundedness |
| 3′ | Ordinal approximation: $V=\lim_{\gamma\to\omega_1^{CK}}V_\gamma$, nonincreasing. $V_\gamma$ is computable in $\emptyset^{(\gamma+2)}$. At most $V_{\gamma_0}-V$ drops occur, and the stage of the last drop has no hyperarithmetical bound | PROVED (with 3) |
| 4a | If $U$ is ACA₀, ATR₀ or Π¹₁-CA₀ (or any theory with a Π¹₁ ordinal analysis) and $U$ certifies $(\Pi,b)$, then the pure rank $\rho^{\rm ar}<\lvert U\rvert$ ($\varepsilon_0$, $\Gamma_0$ and $\psi_0(\Omega_\omega)$ respectively) | PROVED MODULO ordinal analysis |
| 4b | The pure ranks of $U$-certified instances are cofinal in $\lvert U\rvert$ | PROVED MODULO Pohlers's boundedness theorem |
| 4c | No threshold. Every consistent c.e. $U\supseteq\mathrm{ACA}_0$ fails to certify some pure-rank-1 instance. So $\mathcal E(U)$ and $R^{\rm ar}_\alpha$ are incomparable for $1\le\alpha<\lvert U\rvert$, while $\mathcal E(U)\subseteq R^{\rm ar}_{<\lvert U\rvert}$ | PROVED (with 4a, 4b) |
| 4d | Strict chain $\mathcal E(\mathrm{ACA}_0)\subsetneq\mathcal E(\mathrm{ATR}_0)\subsetneq\mathcal E(\Pi^1_1\text{-}\mathrm{CA}_0)\subsetneq\{V\le b\}$ | PROVED MODULO classical unprovability results |
| 5a | Over RCA₀, the finite-witness *certificate* theorem for compact instances is equivalent to WKL₀ | PROVED |
| 5b | Over RCA₀, existence of the optimum function for sequences of compact (open-validity) instances is equivalent to ACA₀ | PROVED |
| 5c | Over RCA₀, existence of the optimum function, or of the optimal-tree function, for sequences of $\Pi^1_1$ (Baire-open) instances is equivalent to Π¹₁-CA₀ | PROVED |
| 5d | Over ACA₀, choice of lower certificates for sequences of instances is equivalent to Σ¹₁-AC₀ | PROVED |
| 5e | ACA₀ proves the upper-certificate theorem. ATR₀ proves that the rank strata exist along every countable well-ordering | PROVED |
| 5f | Over ACA₀, existence of the strata along every well-ordering implies ATR₀ | CONJECTURE |
| 6 | **Ordinal two-certificate optimum.** If $V=v<\infty$ then (upper) a tree with recursive ω-proofs of rank $\rho^*<\omega_1^{CK}$, and (lower) at most $1+(k-1)D_{v-1}$ worlds coded by sets $X<_T\mathcal O$ with $\omega_1^X=\omega_1^{CK}$. Hyperarithmetical lower worlds do not suffice in general | PROVED MODULO Gandy basis, Kleene's tree |
| 7 | **Transfinite strategies** (positive prices): $V^\infty\in\mathbb N\cup\{\omega,\infty\}$, with $V^\infty\le\omega$ iff hypothesis (1). Over compact classes the value $\omega$ never occurs. Over ω-models $\{V^\infty\le\omega\}$ is $\Pi^1_1$-complete and $\{V^\infty=\omega\}$ is complete for differences of $\Pi^1_1$ sets. Well-founded ω-branching trees add nothing | PROVED |

## 0. Setting

A **presentation** $\Pi$ consists of:
- a c.e. theory $T\supseteq\mathrm{ACA}_0$ in the two-sorted language $L_2$. The language has function and relation symbols for all primitive recursive functions and relations, and finitely many set constants are allowed;
- question sentences $\varphi_q$ and answer sentences $\gamma_a$, with $|A|=k<\infty$;
- prices $c_q\in\mathbb N$, whose sublevels $Q_b=\{q:c_q\le b\}$ are finite and given canonically from $b$. This is the setting of UniversalEngineDiscovery §4–5.

The worlds are the ω-models of $T$. By downward Löwenheim–Skolem, countable coded ω-models suffice. $V=V(\Pi)$ is the optimum of UniversalEngineDiscovery §1 over this class.

For a finite tree $t$ and a leaf $\ell$ answering $a_\ell$, the **leaf sequent** $\Delta_\ell$ is the finite set (read as a disjunction) of the negated signed question literals on the path together with $\gamma_{a_\ell}$. The tree $t$ is correct iff every $\Delta_\ell$ holds in every ω-model of $T$.

**The arithmetic class.** Here $T=\mathrm{ACA}_0+\tau(\bar X)$, with $\tau$ and every $\varphi_q,\gamma_a$ arithmetical in the set constants $\bar X$. The absoluteness argument of LinearShiftSystemsOverTheIntegersAreDecidable Theorem 3c shows that leaf $\ell$ is correct iff the $\Pi^1_1$ sentence

$$\sigma_\ell:=\forall\bar X\,(\neg\tau\vee\textstyle\bigvee\Delta_\ell)$$

is true. The hardness proofs of Theorem 3c already live in this class, so on it $V\le b$ is still $\Pi^1_1$-complete.

**The calculus.** We use Tait-style cut-free ω-logic for $L_2$. Sequents are finite sets of formulas in negation normal form.
- *Axioms:* a sequent containing a true closed atomic arithmetical formula, or a pair $s\in Y$, $t\notin Y$ with $s,t$ of equal value.
- *Rules:* $\wedge$, $\vee$; the **ω-rule**, which infers $\Gamma,\forall x\psi$ from $\Gamma,\psi(\bar n)$ for all $n$; numeral instantiation for $\exists x$; an eigenvariable rule for $\forall Y$; instantiation by a set variable or constant for $\exists Y$.
- *The $T$-rule:* infer $\Gamma$ from $\Gamma,\neg\tau$ for an axiom $\tau\in T$.

The height of a derivation is its ordinal rank. Let $|\Delta|_T$ be the least height of a derivation of $\Delta$ (or $\infty$). The **certificate rank** is

$$\rho(\Pi,b)=\min_{t:\ \mathrm{price}(t)\le b}\ \max_\ell |\Delta_\ell|_T,\qquad R_\gamma=\{(\Pi,b):\rho(\Pi,b)\le\gamma\}.$$

The minimum ranges over the finitely many reduced trees at budget $b$ (UniversalEngineDiscovery Theorem 2). $\rho$ is nonincreasing in $b$. The rank of the optimum is $\rho^*(\Pi)=\rho(\Pi,V(\Pi))$.

**Stages.** Let $\Gamma_{\rm op}(Z)$ be the set of sequents that are axioms or follow by one rule from premises in $Z$. Put $P_{\le\beta}=\Gamma_{\rm op}(\bigcup_{\gamma<\beta}P_{\le\gamma})$. Then $|\Delta|_T\le\beta$ iff $\Delta\in P_{\le\beta}$. The operator is monotone and arithmetical:
- the ω-rule clause is $\Pi^0_1(Z)$;
- the instantiation clauses and the $T$-rule are $\Sigma^0_1(Z)$, the latter because $T$ is c.e.;
- the remaining clauses are recursive in $Z$.

So $\Gamma_{\rm op}(Z)\le_T Z'$ uniformly.

## 1. The ordinal finite-witness theorem

**Theorem 1.** For every presentation and budget $b$:
1. $V\le b$ iff $\rho(\Pi,b)<\infty$ iff $\rho(\Pi,b)<\omega_1^{CK}$.
2. If $V\le b$, there are a tree $t$ of price $\le b$ and, for each leaf, a *recursive* cut-free ω-derivation of $\Delta_\ell$.
3. $V\le b$ iff there is such a $t$ whose canonical search trees $P_\ell$ (recursive, computed from $(\Pi,t)$) are all well-founded. Equivalently, the Kleene–Brouwer orderings $\mathrm{KB}(P_\ell)$ are well-orderings.

So a complete certificate consists of four parts:
- a finite tree;
- finitely many recursive trees, whose local correctness is a $\Pi^0_1$ check;
- the finite list of indices tying them together;
- a single well-ordering statement $\mathrm{WO}(\bigoplus_\ell\mathrm{KB}(P_\ell))$.

Only the last part is $\Pi^1_1$.

*Proof.* **Soundness.** We show by induction on height that every derivable sequent holds in every ω-model of $T$, under every assignment of the free set variables. The ω-rule is sound exactly because the number sort is standard. The $T$-rule is sound because $\tau$ holds.

**Completeness and recursiveness.** For $\Delta$ build Schütte's search tree $P_\Delta$. Each node carries a sequent. Its stages decompose formulas fairly:
- every $\forall x\psi$ branches over all numerals;
- every $\exists x\psi$ is eventually instantiated by every numeral, and every $\exists Y$ by every set term occurring;
- every $\forall Y$ receives a fresh variable;
- the $T$-rule is applied for the $j$-th enumerated axiom at stage $j$.

$P_\Delta$ is recursive uniformly in $(\Pi,\Delta)$. If it is well-founded, it is itself a cut-free derivation, of height equal to its rank. That rank is $<\omega_1^{CK}$, because it is a recursive well-founded tree (Kleene, Markwald).

If it is ill-founded, take an infinite branch. The literals that occur negatively on it define a structure:
- the number sort is $\mathbb N$, since every universal statement on the branch is refuted by a numeral;
- the set sort is the set terms on the branch, quotiented extensionally.

The usual induction shows that every formula on the branch is false in this structure. The $T$-rule puts every $\neg\tau$ on the branch, so every axiom $\tau$ of $T$ is true. This gives an ω-model of $T$ refuting $\Delta$ (Schütte 1977; Henkin 1954, Orey 1956 for ω-completeness).

Apply this to every leaf sequent of every tree at budget $b$, finitely many trees in all. $V\le b$ iff some tree has all leaves valid in all ω-models. That holds iff all their search trees are well-founded, iff $\rho<\omega_1^{CK}$. Item 3 uses the classical fact that a tree is well-founded iff its Kleene–Brouwer ordering is a well-ordering. $\square$

*Contrast with UniversalEngineDiscovery Theorem 1.* There, compactness turns each leaf deduction into a finite object, so certificates are found by $\Sigma^0_1$ search. Here the leaf deductions are infinite but well-founded and recursive. The ordinal height is the exact replacement for "finite".

## 2. Exact levels of the rank strata

**Theorem 2.**
1. $R_0$ is decidable, and $R_n\equiv_T\emptyset^{(n)}$ for $1\le n<\omega$. Moreover True-$\Sigma^0_n$ and True-$\Pi^0_n$ are each $m$-reducible to $R_n$.
2. There is a constant $c$, depending only on the calculus, with the following property. For every infinite recursive $\gamma=\lambda+n$ ($\lambda$ a limit, $n<\omega$),
$$\emptyset^{(\lambda+\max(n-c,0))}\le_m R_\gamma\le_T\emptyset^{(\lambda+n+1)},$$
uniformly in notations. In particular $\emptyset^{(\lambda)}\le_T R_\lambda$, and $R_{<\lambda}=\bigcup_{\beta<\lambda}R_\beta$ is $\Sigma^0_1(\emptyset^{(\lambda)})$.
3. Every $R_\gamma$ is hyperarithmetical and $\bigcup_{\gamma<\omega_1^{CK}}R_\gamma=\{V\le b\}$. For every $\gamma<\omega_1^{CK}$ some solvable instance has rank $>\gamma$.

So the rank-$\gamma$ part of the wall costs exactly $\gamma$ jumps, up to a fixed finite shift, and exactly $n$ jumps at finite level $n$.

*Proof.* **Upper bounds.**
- $P_{\le0}$ (the axioms) is decidable, and $P_{\le\beta}\le_T(\bigoplus_{\gamma<\beta}P_{\le\gamma})'$. Induction gives $P_{\le n}\le_T\emptyset^{(n)}$.
- At a limit, $\bigcup_{\gamma<\lambda}P_{\le\gamma}\le_T\emptyset^{(\lambda)}$, where $\emptyset^{(\lambda)}$ is the $H$-set of a notation for $\lambda$, unique up to Turing degree by Spector's theorem. The successor step then gives $P_{\le\lambda+n}\le_T\emptyset^{(\lambda+n+1)}$.
- $(\Pi,b)\in R_\gamma$ quantifies over the canonically finite list of trees at budget $b$ and their finitely many leaves. The same bounds therefore hold for $R_\gamma$.
- $R_{<\lambda}$ is the union of a uniformly $\emptyset^{(\lambda)}$-computable sequence, hence $\Sigma^0_1(\emptyset^{(\lambda)})$.

**Finite lower bound.** A true prenex sentence with $n$ quantifiers and a primitive recursive matrix has a cut-free derivation of height $\le n$:
- the matrix instance is a true atomic axiom;
- each $\exists$ costs one numeral instantiation;
- each $\forall$ costs one ω-rule.

Given a sentence $\theta$, let $\Pi_\theta$ have $T=\mathrm{ACA}_0$, no questions, and one answer $\gamma=\theta$. Arithmetical truth is absolute for ω-models. So if $\theta$ is true then $\rho(\Pi_\theta,0)\le n$, and if $\theta$ is false then $V=\infty$, so $(\Pi_\theta,0)\notin R_n$. This $m$-reduces True-$\Sigma^0_n$ and True-$\Pi^0_n$ to $R_n$. Since True-$\Sigma^0_n\equiv_m\emptyset^{(n)}$, we get $R_n\equiv_T\emptyset^{(n)}$.

**Transfinite lower bound.** Fix $a\in\mathcal O$ with $|a|=\lambda$. Let $\tau_a(X)$ be the arithmetical sentence saying that the columns $X_u$, for $u\le_{\mathcal O}a$, follow the $H$-recursion:
- $X_1=\varnothing$;
- $X_{2^v}=(X_v)'$, written as $n\in X_{2^v}\leftrightarrow\exists\sigma\exists s\,[\Phi^\sigma_{n,s}(n){\downarrow}\wedge\sigma\subseteq X_v]$, with $\sigma\subseteq X_v$ expressed by a bounded universal over $j<|\sigma|$;
- $X_{3\cdot5^e}=\{\langle w,m\rangle:w<_{\mathcal O}3\cdot5^e,\ m\in X_w\}$.

In any ω-model, $X_u=H_u$ for all $u\le_{\mathcal O}a$, by induction on $|u|$ in the metatheory, because $<_{\mathcal O}\restriction a$ is really well-founded. Let $T_a=\mathrm{ACA}_0+\tau_a$.

*Height lemma.* There are constants $c_0,c_1$ such that for every $u\le_{\mathcal O}a$ and every $m$, the true literal ($m\in X_u$ or $m\notin X_u$) has a derivation of height $h(u)\le c_1\cdot|u|+c_0$. Here $c_1\cdot|u|$ is ordinal multiplication with the finite factor on the left.

*Proof of the height lemma.* Apply the $T$-rule with $\tau_a$. Instantiate $\neg\tau_a$ at $u,m$, which takes two steps. The side premise $u\le_{\mathcal O}a$ is a true $\Sigma^0_1$ statement, of height $\le2$. Then pick the disjunct of $\neg(\text{clause})$ that contains the complementary literal; its first conjunct is an axiom. The other conjunct depends on the case.
- *Successor $u=2^v$, positive.* It is the true $\exists\sigma\exists s[\dots]$. Instantiate the true $\sigma,s$, check the halting computation as an atomic axiom, and apply one ω-rule over $j$ whose live premises are true literals of $X_v$. These have height $\le h(v)$, and weakening is height-preserving.
- *Successor $u=2^v$, negative.* It is $\forall\sigma\forall s[\neg\mathrm{Halt}\vee\exists j<|\sigma|\,\sigma(j)\ne X_v(j)]$. Two ω-rules. Each instance is either an atomic axiom or an instantiation at a $j$ with a true literal of $X_v$, of height $\le h(v)$.
- *Limit $u=3\cdot5^e$.* The same pattern, using the true $\Sigma^0_1$ or $\Pi^0_1$ statement about $w<_{\mathcal O}u$ (height $\le2$) and a literal of $X_w$ with $w<_{\mathcal O}u$.

So $h(2^v)\le h(v)+c_1$ and $h(3\cdot5^e)\le\sup_{w<_{\mathcal O}u}h(w)+c_1$ for a suitable constant $c_1$, and induction gives $h(u)\le c_1\cdot|u|+c_0$ for $c_0\ge c_1$. The limit case uses two facts:
- $c_1\cdot\mu=\mu$ for every limit $\mu$, since $\mu=\omega\delta$ and $c_1\omega=\omega$;
- $c_1\cdot|w|+c_0<|u|$ when $|w|<|u|$ is a limit, since $c_1(\mu'+k)=\mu'+c_1k<\mu'+\omega\le|u|$.

This proves the height lemma.

So every true literal of $X_a$ has height $\le\lambda+c_0$. Next, every $\Sigma^0_n(H_a)$ set $A$ has a normal form
$$m\in A\iff \exists x_1\forall x_2\cdots \exists\sigma\,[\,|\sigma|=f(m,\bar x)\wedge\sigma\subseteq X_a\wedge R(m,\bar x,\sigma)\,],$$
with $R,f$ primitive recursive. The $\exists\sigma$ is merged into the innermost block, or turned into $\forall\sigma(\sigma\not\subseteq X_a\vee\dots)$ when the innermost block is universal. The true instances then have height $\le\lambda+c_0+n+c_2$.

Map $m$ to the instance $\Pi_m$ with theory $T_a$, no questions, and one answer given by that sentence. It is in $R_{\lambda+n+c}$ when $m\in A$ (with $c=c_0+c_2$), and has $V=\infty$ otherwise. Since $\emptyset^{(\lambda+n)}$ is $\Sigma^0_n(H_a)$-complete up to $\equiv_m$, this gives $\emptyset^{(\lambda+n)}\le_m R_{\lambda+n+c}$, which is item 2. Using all $u<_{\mathcal O}a$ uniformly gives $\emptyset^{(\lambda)}\le_T R_\lambda$, because $h(u)<\lambda$ for $|u|<\lambda$.

**Item 3.** The strata are hyperarithmetical by item 2, and their union is $\{V\le b\}$ by Theorem 1. If all solvable ranks were $\le\gamma$, then $\{V\le b\}=R_\gamma$ would be hyperarithmetical, contradicting $\Pi^1_1$-completeness. $\square$

**The partial procedure.** For each notation $a$ of $\gamma$, the oracle machine with $\emptyset^{(\gamma+1)}$ that decides $R_\gamma$ answers "$V\le b$, certified at rank $\le\gamma$" exactly on $R_\gamma$. On every other instance it answers "no certificate of rank $\le\gamma$". By item 2 this cost is optimal up to the constant shift. The procedure is sound and decides the promise problem ($R_\gamma$ versus $V>b$). It never decides $\{V\le b\}$ itself.

## 3. Boundedness, and what it rules out

**Theorem 3.** Let $\mathcal A$ be a $\Sigma^1_1$ set of pairs $(\Pi,b)$ with $V(\Pi)\le b$. Then $\mathcal A\subseteq R_\gamma$ for some $\gamma<\omega_1^{CK}$.

*Proof.* Extend $\Gamma_{\rm op}$ to an operator $\Gamma^*$ on sequents, triples $(\Pi,b,t)$ and pairs $(\Pi,b)$:
- $(\Pi,b,t)$ enters once all leaf sequents of $t$ are present;
- $(\Pi,b)$ enters once some $(\Pi,b,t)$ with $\mathrm{price}(t)\le b$ is present.

$\Gamma^*$ is still monotone and arithmetical. Its fixed point contains $(\Pi,b)$ iff $V\le b$, entering at stage $\rho(\Pi,b)+2$. For monotone arithmetical (indeed $\Pi^1_1$) inductive definitions on $\mathbb N$, the stage function is a $\Pi^1_1$-norm, and every $\Sigma^1_1$ subset of the fixed point lies inside a stage below $\omega_1^{CK}$. This is Spector's boundedness principle (Spector 1961; Gandy; Moschovakis, *Elementary Induction on Abstract Structures*, 1974; Sacks, *Higher Recursion Theory*, 1990). $\square$

**Corollary 3.1 (every effective discovery method is dominated).** Let $D$ be a sound discovery procedure, meaning it outputs "yes" only on solvable pairs, and let its yes-set be $\Sigma^1_1$. This covers every arithmetical or hyperarithmetical procedure, and every procedure that searches for certificates of a fixed $\Sigma^1_1$ form. Then $D$'s yes-set lies in some $R_{\gamma_D}$. The single stratum procedure of §2 at $\gamma_D$ therefore subsumes $D$, at cost $\emptyset^{(\gamma_D+1)}$. By Theorem 2.3, $D$ misses solvable instances of every rank above $\gamma_D$.

**Corollary 3.2 (no hyperarithmetical rank bound).** Suppose $f$ is a hyperarithmetical function from presentations to $\mathcal O$. Then $|f(\Pi)|<\rho^*(\Pi)$ for some solvable $\Pi$. This is the ordinal analogue of barrier 3 of UniversalEngineDiscovery.

*Proof.* The range of $f$ is a $\Sigma^1_1$ subset of $\mathcal O$, so by Spector it is bounded by some $\beta<\omega_1^{CK}$. If $f$ bounded $\rho^*$, then $\{V<\infty\}=\{\Pi:\exists b\,(\Pi,b)\in R_\beta\}$ would be hyperarithmetical. But it is $\Pi^1_1$-hard: by Theorem 3c, with no questions and one answer, $V\in\{0,\infty\}$. $\square$

**Theorem 3′ (ordinal approximation).** Put $V_\gamma(\Pi)=\min\{b:(\Pi,b)\in R_\gamma\}$. This sequence is nonincreasing in $\gamma$, and $V_\gamma=V$ for all $\gamma\ge\rho^*(\Pi)$. Each $V_\gamma$ is computable uniformly in $\emptyset^{(\gamma+2)}$, and $\emptyset^{(\gamma+1)}$ suffices to approximate it from above. Once $V_{\gamma_0}<\infty$, at most $V_{\gamma_0}-V$ strict drops follow. By Corollary 3.2 the stage of the last drop is not hyperarithmetically bounded.

This is the transfinite counterpart of $V=\lim_sV_s$ in LinearShiftSystemsOverTheIntegersAreDecidable Theorem 3a. Time $s<\omega$ is replaced by rank $\gamma<\omega_1^{CK}$, and computable stages by $\emptyset^{(\gamma+2)}$-computable ones.

## 4. Proof strength: what a theory certifies

Work in the arithmetic class. A c.e. theory $U$ **certifies** $(\Pi,b)$ if some tree of price $\le b$ has $U\vdash\sigma_\ell$ for every leaf. Write $\mathcal E(U)$ for the set of certified pairs.

Define the truth complexity $\mathrm{tc}(\sigma)$ of $\sigma=\forall\bar X\theta$ as the least height of a cut-free ω-derivation of $\theta(\bar X)$, with $\bar X$ free and no $T$-rule (Pohlers). The **pure rank** is

$$\rho^{\rm ar}(\Pi,b)=\min_t\max_\ell\mathrm{tc}(\sigma_\ell),\qquad R^{\rm ar}_\gamma=\{\rho^{\rm ar}\le\gamma\}.$$

A pure derivation of $\neg\tau,\Delta_\ell$ followed by one $T$-rule derives $\Delta_\ell$, so

$$\rho(\Pi,b)\le\rho^{\rm ar}(\Pi,b)+1. \tag{4.0}$$

The reverse inequality can fail badly. With the axioms of ACA₀ available through the $T$-rule, the $T$-rule acts like cuts on arithmetical formulas, so ACA₀-provable leaves may have small $\rho$. Proof strength is therefore measured by $\rho^{\rm ar}$.

Theorems 1–3 hold verbatim for $\rho^{\rm ar}$ on the arithmetic class, with the same proofs: in the height lemma, $\neg\tau_a$ sits in the sequent and is decomposed directly instead of being introduced by the $T$-rule.

**Theorem 4.**
1. *(Soundness and bound.)* Let $U$ be ACA₀, ATR₀ or Π¹₁-CA₀, or more generally any $\Pi^1_1$-sound theory whose $\Pi^1_1$-ordinal $|U|$ is known in Pohlers's sense, $|U|=\sup\{\mathrm{tc}(\sigma):U\vdash\sigma,\ \sigma\in\Pi^1_1\}$. Then $\mathcal E(U)\subseteq\{V\le b\}\cap R^{\rm ar}_{<|U|}$. Here $|\mathrm{ACA}_0|=\varepsilon_0$, $|\mathrm{ATR}_0|=\Gamma_0$ and $|\Pi^1_1\text{-}\mathrm{CA}_0|=\psi_0(\Omega_\omega)$.
2. *(Cofinality.)* For every $\alpha<|U|$ some $(\Pi,b)\in\mathcal E(U)$ has $\rho^{\rm ar}>\alpha$.
3. *(No threshold.)* Let $U\supseteq\mathrm{ACA}_0$ be consistent and c.e. Then some $(\Pi,0)\in R^{\rm ar}_1$ is not in $\mathcal E(U)$. Hence for $1\le\alpha<|U|$, neither $R^{\rm ar}_\alpha\subseteq\mathcal E(U)$ nor $\mathcal E(U)\subseteq R^{\rm ar}_\alpha$.
4. *(Strict chain.)* $\mathcal E(\mathrm{ACA}_0)\subsetneq\mathcal E(\mathrm{ATR}_0)\subsetneq\mathcal E(\Pi^1_1\text{-}\mathrm{CA}_0)\subsetneq\{V\le b\}$, and the separations can be taken at any budget and any optimum $v$.
5. *($U$-Engine.)* $\mathcal E(U)$ is $\Sigma^0_1$, and the "$U$-optimum" $V_U=\min\{b:(\Pi,b)\in\mathcal E(U)\}\ge V$ is upper semicomputable. $V_U=V$ holds exactly on the instances that have an optimal tree with $U$-provable leaves.

*Proof.*
1. $\Pi^1_1$-soundness gives $\mathcal E(U)\subseteq\{V\le b\}$. Each $U\vdash\sigma_\ell$ gives $\mathrm{tc}(\sigma_\ell)<|U|$. This is classical:
   - for ACA₀, via $\Pi^1_1$-conservativity over $\mathrm{PA}(X)$ and Gentzen–Schütte cut elimination below $\varepsilon_0$;
   - for ATR₀, $\Gamma_0$ by Friedman–McAloon–Simpson (1982) with the Feferman–Schütte analysis;
   - for Π¹₁-CA₀, $\psi_0(\Omega_\omega)$ by Buchholz (1986) and Buchholz–Feferman–Pohlers–Sieg (1981);
   - Pohlers (*Proof Theory*, 2009) proves that the truth-complexity and well-ordering characterisations of $|U|$ agree.

   Hence $\rho^{\rm ar}<|U|$, and $\rho<|U|$ by (4.0), since all three ordinals are limits.
2. Let $\prec$ be the standard notation system for $|U|$, and $\alpha<|U|$. $U$ proves $\mathrm{TI}(\prec\restriction(\alpha+1),X)$. Let $\Pi$ have $\tau=\top$, no questions, and one answer "if $X$ is $\prec\restriction(\alpha+1)$-progressive then $X$ contains its field". This is arithmetical in $X$, $V=0$, and $(\Pi,0)\in\mathcal E(U)$. Pohlers's boundedness theorem bounds the order type of $\prec\restriction(\alpha+1)$ by the truth complexity of this transfinite-induction sentence. So $\rho^{\rm ar}(\Pi,0)\ge\alpha+1$.
3. Take $\tau=\top$ and the answer $\mathrm{Con}(U)$, a true $\Pi^0_1$ sentence with primitive recursive matrix. Its truth complexity is $1$, so $(\Pi,0)\in R^{\rm ar}_1$. By Gödel's second theorem $U\nvdash\mathrm{Con}(U)$, so $(\Pi,0)\notin\mathcal E(U)$. Item 2 gives elements of $\mathcal E(U)$ above every $\alpha<|U|$.
4. Use the transfinite-induction instances of item 2:
   - $\mathrm{ATR}_0\vdash\mathrm{TI}(\varepsilon_0)$ but $\mathrm{ACA}_0\nvdash$ (Gentzen);
   - $\Pi^1_1\text{-}\mathrm{CA}_0\vdash\mathrm{TI}(\Gamma_0)$ but $\mathrm{ATR}_0\nvdash$;
   - $\mathrm{TI}(\psi_0(\Omega_\omega))$ is true but unprovable in Π¹₁-CA₀.

   For budget $b$ and optimum $v$, add an independent unit-price bit that the answer must also predict, as in the gap constructions of UniversalEngineDiscovery §6.
5. Enumerate $U$-proofs, as in UniversalEngineDiscovery §5. $\square$

**Reading.** A theory's proof-theoretic ordinal is an upper bound on what it can certify, not a promise. Ordinal analysis says nothing about which instances below $|U|$ a theory reaches. Theorem 4.3 shows the gap is real even at rank 1, where it consists of consistency-type truths. The only uniform way to certify all of rank $\le\gamma$ is the oracle $\emptyset^{(\gamma+1)}$ of §2, or equivalently ω-logic truncated at height $\gamma$.

## 5. Reverse mathematics of the Engine theorems

Two kinds of instance are formalised in $L_2$.
- **Compact instance.** Worlds are the paths $[K]$ of a tree $K\subseteq2^{<\omega}$. Questions read coordinates at price 1. There are $k$ answers, with open validity sets $G_a=\bigcup_j[\sigma_{a,j}]$ given by sequences of strings, and "no string" entries are allowed.
- **Baire-open instance.** The same, with worlds $f\in\omega^\omega$, questions "$f(i)=j$", and open $G_a\subseteq\omega^\omega$.

By the absoluteness argument of §0, the arithmetic-class ω-model presentations are equivalent, in the metatheory, to instances with arithmetical world classes and validities. Baire-open instances already carry the $\Pi^1_1$-completeness.

**Theorem 5.**
1. **WKL₀.** Over RCA₀, WKL₀ is equivalent to the *finite-witness certificate theorem* for compact instances. The theorem says: if every world has a valid answer, then there are a depth $d$ and, for each $\sigma\in2^d$, either $\sigma\notin K$ or an answer $a$ and an index $j$ with $\sigma_{a,j}\subseteq\sigma$.
2. **ACA₀.** Over RCA₀, ACA₀ is equivalent to: for every sequence of compact instances, the function $n\mapsto V_n\in\mathbb N\cup\{\infty\}$ exists.
3. **Π¹₁-CA₀.** Over RCA₀, Π¹₁-CA₀ is equivalent to each of:
   - for every sequence of Baire-open instances, $n\mapsto V_n$ exists;
   - for every such sequence, the function giving the least-code optimal tree exists.
4. **Σ¹₁-AC₀.** Over ACA₀, the schema Σ¹₁-AC₀ is equivalent to *lower-certificate choice*. Lower-certificate choice says: for every arithmetically given sequence of instances with $V_n>b_n$ for all $n$, there is a sequence $(W_n)$ of finite world lists such that every tree of price $\le b_n$ fails on a member of $W_n$.
5. **ACA₀ and ATR₀.**
   - ACA₀ proves the upper-certificate theorem: a tree is correct on a Baire-open instance iff the Kleene–Brouwer orderings of its leaf trees are well-orderings.
   - ATR₀ proves that for every countable well-ordering $W$ (with parameters) the stage hierarchy $(P_{\le w})_{w\in W}$ of §0 exists, and hence so do the strata $R_w$.

*Proof.*
1. ($\Rightarrow$) This is Heine–Borel for $2^\omega$, equivalent to WKL₀ (Simpson, *Subsystems of Second Order Arithmetic*, IV.1.2). The union of the $[\sigma_{a,j}]$ together with the complement of $[K]$ covers $2^\omega$, and a finite subcover yields $d$. ($\Leftarrow$) Let $K$ be an infinite tree with no path. Take worlds $2^\omega$ and one answer with $G=\bigcup\{[\sigma]:\sigma\notin K\}$, which is Δ⁰₁ in $K$. Every world is valid. The certificate makes every $\sigma\in2^d$ extend a string outside $K$, so $K$ is finite, a contradiction. Hence every infinite tree has a path.
2. ($\Rightarrow$) In WKL₀, "$t$ correct on $[K_n]$" is equivalent to a $\Sigma^0_1$ statement, namely the cover certificate of item 1 restricted to the leaves. So $V_n\le b$ is arithmetical, and arithmetical comprehension forms the function. ($\Leftarrow$) Given $f$, let instance $n$ have no questions and one answer with $G_n=2^\omega$ if $\exists j\,f(j)=n$ (string $\langle\rangle$ listed at position $j$) and $G_n=\varnothing$ otherwise. Then $V_n=0$ iff $n\in\mathrm{rng}f$. The range exists, which is ACA₀ (Simpson III.1.3).
3. ($\Rightarrow$) "$\exists t$ (a number) with price $\le b$ such that $\forall f$ ($t$ correct at $f$)" is $\Pi^1_1$. Π¹₁-CA₀ forms $\{(n,b):V_n\le b\}$ and $\{(n,t):t\text{ correct}\}$, and the functions follow by Δ⁰₁ minimisation. ($\Leftarrow$) Given trees $T_n\subseteq\omega^{<\omega}$, let instance $n$ have no questions and one answer with $G_n=\bigcup\{[\sigma]:\sigma\notin T_n\}$. Then $V_n=0$ iff $T_n$ has no path, and $V_n=\infty$ otherwise. So $\{n:T_n\text{ has a path}\}$ exists, which is Π¹₁-CA₀ (Simpson VI.1.1).
4. ($\Rightarrow$) Apply Σ¹₁-AC₀ to the pairs $(n,t)$ with $t$ ranging over the finitely many trees at budget $b_n$. The matrix "$X$ is a world of instance $n$ on which $t$ fails" is arithmetical. Then assemble the $W_n$. ($\Leftarrow$) Given an arithmetical $\theta$ with $\forall n\exists X\theta(n,X)$, let instance $n$ have world class $\{X:\theta(n,X)\}$, no questions, and one answer valid nowhere. Then $V_n=\infty>0$. A lower certificate must defeat the one-leaf tree, so $W_n$ contains some $X$ with $\theta(n,X)$. Selecting the first entry gives the choice sequence.
5. The first part is the Kleene normal form theorem in ACA₀ (Simpson V.1.4), together with the equivalence in ACA₀ between well-foundedness of a tree and well-ordering of its Kleene–Brouwer ordering (Simpson V.1.3). For the second part, $\Gamma_{\rm op}$ is an arithmetical operator, and ATR₀ is exactly arithmetical transfinite recursion along countable well-orderings (Simpson V). $\square$

**Answer to "which theory proves the optimum theorems".**
- The *compact* finite-witness theorem is WKL₀.
- Computing optima *uniformly* is ACA₀ on the compact side and Π¹₁-CA₀ on the ω-model side.
- For a single ω-model instance, the existence of certificates is a matter of ACA₀ (upper) and of choice principles at the level of Σ¹₁-AC₀ (lower).
- The ordinal stratification of the wall lives in ATR₀.

**Conjecture 5f.** Over ACA₀, "for every countable well-ordering $W$ and every parameter $Z$, the strata along $W$ exist" implies ATR₀.

The natural proof goes through the height lemma of §2. It would read off the jump hierarchy along $W$ from the literals of $X_w$ entering at stage $c_1w+c_0$. The difficulty is to verify inside ACA₀ that exactly one literal of each pair enters, without already having the hierarchy as a model.

## 6. The ordinal two-certificate optimum

**Theorem 6.** Let $V(\Pi)=v<\infty$ over ω-models, $v>0$, $|A|=k$, and let $D_{v-1}$ be as in UniversalEngineDiscovery §3.
1. *(Upper.)* There is a tree of price $v$ with recursive cut-free leaf derivations of height $\le\rho^*(\Pi)<\omega_1^{CK}$ (Theorem 1). Given a notation for $\rho^*$, checking it costs $\emptyset^{(\rho^*+1)}$ (Theorem 2).
2. *(Lower.)* There is a list $W$ of at most $1+(k-1)D_{v-1}$ ω-models of $T$, defeating every tree of price $\le v-1$, coded by a single set $Y=\bigoplus W$ with $Y\le_T\mathcal O$ and $\omega_1^Y=\omega_1^{CK}$. In particular $Y<_h\mathcal O$. Verifying a given $Y$ costs $Y^{(\omega+1)}$: satisfaction in a coded countable ω-model is computable in $Y^{(\omega)}$, and "model of $T$" is $\Pi^0_1$ in that.
3. *(Sharpness.)* There are instances in which no world is hyperarithmetical, so no lower certificate is hyperarithmetical.

*Proof.* Item 1 is Theorem 1. For item 2, the rank bound of UniversalEngineDiscovery Theorem 2 is pure linear algebra on an arbitrary class of worlds and uses no compactness. So some defeating $W$ of that size exists. The set of codes $Y$ of such lists is $\Sigma^1_1$: "codes ω-models of $T$" is $\Delta^1_1(Y)$, and failure of each of the finitely many trees on some member is arithmetical in the satisfaction relation. This set is nonempty. The Gandy basis theorem gives a member with $\omega_1^Y=\omega_1^{CK}$, and the Kleene basis theorem gives one recursive in $\mathcal O$. Gandy's proof yields both at once. For item 3, let $K$ be Kleene's recursive tree with no hyperarithmetical path, let $T=\mathrm{ACA}_0+\text{"}X\in[K]\text{"}$, and let the one answer be valid nowhere. Every world contains the non-hyperarithmetical $X$. $\square$

So, compared with the first-order sandwich $W\subseteq S\subseteq\mathrm{Mod}\,B_*$ of UniversalEngineDiscovery §3:
- the upper certificate becomes *ordinal-ranked* instead of finite;
- the lower certificate keeps its finite size and its dimension bound, but its worlds rise from arbitrary to *Gandy-low, $\mathcal O$-computable and, in general, non-hyperarithmetical*.

Checking "$V=v$" in full therefore combines a $\Pi^1_1$ part (one well-ordering) with a $\Sigma^1_1$ part (one Gandy-low code). This matches the $\Pi^1_1\wedge\Sigma^1_1$-completeness of Theorem 3c.

## 7. Transfinite strategies and ordinal prices

Assume $c_q\ge1$ and countably many questions. A **transfinite strategy** maps each partial record that arises along a well-ordered sequence of queries either to a next question or to an answer. At limit stages it sees the union of the records so far. The price of a run is the ordinal sum of the prices of the questions asked. The price of the strategy is the supremum over all bit patterns, so that impossible paths count, as in UniversalEngineDiscovery §1. $V^\infty$ is the least price of a strategy correct on $S$.

Let (1) be the full-information hypothesis of UniversalEngineDiscovery §2.

**Theorem 7.**
1. If $V^\infty<\omega$ then $V^\infty=V$.
2. $V^\infty\le\omega$ iff (1) holds iff $V^\infty<\infty$. Hence $V^\infty\in\mathbb N\cup\{\omega,\infty\}$.
3. For first-order classes (all models of $T$), $V^\infty=\omega$ never occurs.
4. Over ω-models of c.e. $T\supseteq\mathrm{ACA}_0$, $\{\Pi:V^\infty\le\omega\}$ is $\Pi^1_1$-complete, and $\{\Pi:V^\infty=\omega\}$ is complete for $\{A\setminus B:A,B\in\Pi^1_1\}$.
5. Well-founded strategy trees with ℕ-valued questions compute only functions continuous in the record. In particular they still give $V=\infty$ on the example of Theorem 3c(1).

*Proof.*
1. A finite price $n$ bounds every run by $n$ queries, since prices are $\ge1$. So the strategy is a finite binary tree of depth $\le n$.
2. If (1) holds, read all questions in order type ω. The price is $\sum_{i<\omega}c_{q_i}=\omega$. At stage ω answer with a valid answer for the full record. Conversely, a correct strategy of any price sends worlds with equal records along the same run to the same answer, which is (1).
3. Here (1) implies $V<\infty$ (UniversalEngineDiscovery Theorem 1).
4. **The set $\{V^\infty\le\omega\}$.** Write (1) as $\forall X\bigvee_a\forall Y[\dots]$, a $\Pi^1_1$ statement since $\bigvee_a\forall Y\psi_a\equiv\forall Y_1\dots Y_k\bigvee_a\psi_a(Y_a)$. With no questions, (1) says $V=0$, which is $\Pi^1_1$-hard.

   **The set $\{V^\infty=\omega\}$.** It is (1) together with $\neg\exists b\,(V\le b)$, a $\Pi^1_1\wedge\Sigma^1_1$ condition. For hardness, take $\Pi^1_1$ sentences $\sigma,\sigma'$, a set constant $X$, questions "$n\in X$" at price 1, and answers valid under $\sigma'\vee(\sigma\wedge X\text{ infinite})$ and $\sigma'\vee(\sigma\wedge X\text{ finite})$.
   - If $\sigma'$ is true, $V=0$.
   - If $\sigma'$ is false and $\sigma$ is true, (1) holds by cases on whether $\sigma'$ holds in the model. Every finite tree fails on a pair of ω-models $\mathrm{ARITH}(X\oplus Z)$, $\mathrm{ARITH}(X'\oplus Z)$, where $Z$ is a counterexample to $\sigma'$ and $X,X'$ are a finite and an infinite set agreeing on the bits read. So $V^\infty=\omega$.
   - If both are false, a model containing counterexamples to both has no valid answer, so (1) fails.

   So $V^\infty=\omega$ iff $\sigma\wedge\neg\sigma'$.
5. Every path of a well-founded tree is finite, so the answer depends on finitely many values. With binary questions König's lemma makes the tree finite. With ℕ-valued questions, a finite and an infinite $X$ agreeing on the finitely many values read still exist in the example. $\square$

So ordinal *lengths* add exactly one value, $\omega$, and that value marks the full-information gap. Ordinal *ranks of proofs* (§§1–3) are the measure that grows through all of $\omega_1^{CK}$.

## Cost summary

| Procedure | Oracle or theory | Covers | First failure |
|---|---|---|---|
| Finite certificates (first-order classes) | $\Sigma^0_1$ search | all, under compactness | ω-model classes (Theorem 3c) |
| $U$-certified Engine | $\Sigma^0_1$ search in $U$ | $\mathcal E(U)\subseteq R^{\rm ar}_{<\lvert U\rvert}$ | rank 1 (Con$(U)$) and every rank in $[\lvert U\rvert,\omega_1^{CK})$ |
| Rank stratum $\gamma$ | $\emptyset^{(\gamma+1)}$, optimal up to $\pm c$ | $R_\gamma$ | rank $\gamma+1$ |
| Any $\Sigma^1_1$ sound procedure | — | inside some $R_\gamma$ | above that $\gamma$ |
| Full ω-model Engine | Kleene's $\mathcal O$, $\{V\le b\}\equiv_m\mathcal O$ | everything | — |
| Transfinite-length strategies | — | adds only the value $\omega$ | same $\Pi^1_1$ wall |

## Earlier packages that change

- **UniversalEngineDiscovery.** Theorem 1 gains an ω-model form (Theorem 1 here), in which finite deductions become recursive well-founded derivations. Theorem 2, the rank bound, holds verbatim over ω-models and gives the lower half of Theorem 6. Barrier 3 gains its ordinal analogue (Corollary 3.2).
- **LinearShiftSystemsOverTheIntegersAreDecidable**, Theorem 3c. The $\Pi^1_1$-complete set "$V\le b$" is now stratified into hyperarithmetical ranks of known jump level (Theorem 2). Its upper semicomputability ($V=\lim V_s$, Theorem 3a) extends transfinitely (Theorem 3′).
- **WitnessEffectivityLadderForAnalyticHilbertTenth.** The ladder's "hyperarithmetical witnesses give $\Pi^1_1$, all witnesses give $\Sigma^1_1$" has an Engine counterpart: lower certificates need Gandy-low, generally non-hyperarithmetical worlds (Theorem 6.3), while upper certificates are recursive (Theorem 1).
- **UniversalSigmaOneOneDiophantineEquations** and the $\Pi^1_1$-complete analytic problem of D. Ganz (Hexagon 2612.00734). They sit at the same level as the full ω-model Engine. Theorem 2 gives each of their instances a rank; arithmetical instances have rank below $\omega$ (§2), and the transfinite levels require the hierarchy construction of §2.

## Open questions

1. Can the constant in Theorem 2.2 be removed, giving $R_\gamma\equiv_T\emptyset^{(\gamma)}$ or $\emptyset^{(\gamma+1)}$ exactly for infinite $\gamma$? And which of the two holds at limits?
2. Conjecture 5f (the strata along every well-ordering imply ATR₀). Also: does the single-instance lower-certificate theorem need finite Σ¹₁ choice, or Σ¹₁ induction, beyond ACA₀?
3. Is $\rho^*$ a natural invariant? For instance, is it preserved up to a fixed ordinal function under the reductions between presentations in UniversalEngineReductions and UniversalEngineTransport?
4. Is there a natural theory $U$ with $\mathcal E(U)\supseteq R_\alpha$ for a given $\alpha$? For example, ACA₀ plus all true $\Pi^0_n$ sentences for finite $\alpha=n$. And what is the transfinite analogue with ω-rule reflection?
5. Can the size bound $1+(k-1)D_{v-1}$ in Theorem 6 be achieved by Gandy-low worlds that are moreover low for hyperarithmetic, or of minimal hyperdegree?

## Credits

- L. Henkin (1954) and S. Orey (1956): ω-completeness.
- K. Schütte (*Proof Theory*, 1977): search trees and cut elimination for ω-logic.
- S. C. Kleene ($\mathcal O$, normal form, the recursive tree with no hyperarithmetical path) and W. Markwald (ranks of recursive well-founded trees).
- C. Spector (1961, boundedness and inductive definitions; uniqueness of $H$-sets).
- R. Gandy (basis theorem).
- Y. N. Moschovakis (*Elementary Induction on Abstract Structures*, 1974) and G. E. Sacks (*Higher Recursion Theory*, 1990): stage comparison and boundedness.
- G. Gentzen and K. Schütte: $\varepsilon_0$.
- H. Friedman, K. McAloon and S. G. Simpson (1982), and S. Feferman: $\Gamma_0$ and ATR₀.
- W. Buchholz, and Buchholz–Feferman–Pohlers–Sieg (1981): $\psi_0(\Omega_\omega)$ for Π¹₁-CA₀.
- W. Pohlers (*Proof Theory: The First Step into Impredicativity*, 2009): truth complexity, boundedness theorem.
- S. G. Simpson (*Subsystems of Second Order Arithmetic*): III.1.3, IV.1.2, V.1.3–1.4, V (ATR₀), VI.1.1.
- K. Gödel (second incompleteness theorem).
- D. Ganz (Hexagon 2612.00734).
- Earlier packages: UniversalEngineDiscovery, LinearShiftSystemsOverTheIntegersAreDecidable, WitnessEffectivityLadderForAnalyticHilbertTenth, UniversalSigmaOneOneDiophantineEquations, UniversalEngineReductions, UniversalEngineTransport.

The admissible-set and ordinal-analysis machinery is classical. What is new is the set of Engine-specific statements:
- the certificate rank and its exact strata;
- the transfer of boundedness to discovery procedures;
- the theory-certification chain and its no-threshold theorem;
- the reverse-mathematics placements;
- the ordinal two-certificate optimum;
- the transfinite-strategy trichotomy.

Authored by AI; not verified by humans.
