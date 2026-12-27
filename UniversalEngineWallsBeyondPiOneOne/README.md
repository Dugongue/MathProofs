# Walls beyond Π¹₁ for the Universal Engine

### Sharp limits, the Σ¹₁ side, β-models, absoluteness and a hierarchy of upgraded Engines

**Summary.** Over all models of a c.e. theory the Engine's optimum $V$ has finite certificates on both sides, and "$V\le b$" is $\Sigma^0_1$. Over $\omega$-models of a theory extending $\mathrm{ACA}_0$, "$V\le b$" is $\Pi^1_1$-complete (LinearShiftSystemsOverTheIntegersAreDecidable, Theorem 3c). That is the wall. This package does **not** decide any $\Pi^1_1$-complete set, which no arithmetical or hyperarithmetical procedure can do. It proves three kinds of results.

- **Sharp limits.** A Turing ideal decides the $\omega$-model Engine iff it contains Kleene's $\mathcal O$. More strongly, every *sound* procedure whose accepted set is $\Sigma^1_1(X)$ with $\omega_1^X=\omega_1^{CK}$ certifies only a hyperarithmetical, rank-bounded fragment. This holds even inside an ideal that contains every certificate of every instance.
- **The two sides of the wall.** The finite lower witness of UniversalEngineDiscovery (Theorem 2, with its dimension bound) survives over $\omega$-models verbatim. The finite-axiom upper witness fails. Lower witnesses are reals that can be chosen $\le_T\mathcal O$ and low for $\omega_1$, but not hyperarithmetical in general. The Engine's $\Sigma^1_1$ side ("$V>0$") is witness-equivalent to analytic Hilbert's tenth problem.
- **The next walls.** Over $\beta_k$-models the Engine is $\Pi^1_{k+1}$-complete. For $k=1$ Shoenfield absoluteness takes over the role of compactness: the value is absolute, and lower witnesses lie in $L_{\delta^1_2}$. For $k=2$ the value already depends on the universe, and if $0^\#$ exists it is not in $L$. Over full second-order semantics the Engine is $\Pi_2$-complete in the Lévy hierarchy and can encode CH. Over Henkin semantics it falls back to $\Sigma^0_1$.

Status: Informal, for review.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Ideal threshold: for a Turing ideal $\mathcal C$, $\{V\le b\}\in\mathcal C$ iff $V\in\mathcal C$ iff $\mathcal O\in\mathcal C$. Moreover $V\equiv_T\mathcal O$, and $\mathcal O$ computes an optimal tree and an obstruction uniformly | PROVED (Kleene basis cited) |
| 2 | Rank boundedness: let $X$ have $\omega_1^X=\omega_1^{CK}$. Every sound $\Sigma^1_1(X)$ certifier of "$V\le b$" accepts only instances of Engine rank $<\alpha$ for some $\alpha<\omega_1^{CK}$, and so a $\Delta^1_1$ fragment. If $\omega_1^X>\omega_1^{CK}$, a $\Delta^1_1(X)$ procedure decides everything | PROVED modulo Spector's theorem and the existence of $\Pi^1_1$ norms |
| 3 | Certificates are not decisions: there is a Turing ideal $\mathcal G\not\ni\mathcal O$ that contains an optimal tree, an $\omega$-proof and an obstruction for every instance. Every sound certifier from $\mathcal G$ is still rank-bounded | PROVED modulo Gandy basis |
| 4 | Over $\omega$-models the lower witness (Discovery Thm 2 with the bound $1+(k-1)d_b$) survives. The upper witness (2), with finitely many axioms, fails | PROVED |
| 5 | Lower witnesses can be chosen $\le_T\mathcal O$ and with $\omega_1^W=\omega_1^{CK}$. Some instances have no hyperarithmetical lower witness | PROVED modulo Kleene and Gandy basis |
| 6 | Certificate duality: no system of real certificates checks "$V\le b$" by a $\Sigma^1_1$ test, nor "$V>b$" by a $\Pi^1_1$ test | PROVED |
| 7 | $\{V>0\}$ over $\omega$-models of $\mathrm{ACA}_0$ and analytic H10 over entire functions are $m$-equivalent by witness-preserving reductions | PROVED modulo WitnessEffectivityLadderForAnalyticHilbertTenth |
| 8 | Analytic H10: the admissible Engine halts exactly on HYP-solvable or unsolvable systems. The remaining gap is $\Sigma^1_1$-complete. A uniform solver $X$ forces $\mathcal O\in\Sigma^0_1(X)$ | PROVED modulo the same |
| 9 | $\beta_k$-models ($k\ge0$; $k=0$ is $\omega$-models): "$V\le b$" is $\Pi^1_{k+1}$-complete and "$V=v$" is $\Pi^1_{k+1}\wedge\Sigma^1_{k+1}$-complete, for every true $T\supseteq\mathrm{ACA}_0$ | PROVED |
| 10 | $\beta$-models: $V$ is absolute between $V$, $L$ and every forcing extension. "$V>b$" is $\Sigma_1$ over $L_{\delta^1_2}$, with $\Delta^1_2$ lower witnesses, each of hyperdegree $\ge\mathcal O$ | PROVED modulo Shoenfield and Kondo–Addison |
| 11 | $\beta_2$-models: some instance has $V=0$ in $L$ and $V=\infty$ in $L[c]$. If $0^\#$ exists, the function $V$ is not in $L$. Under a proper class of Woodin cardinals all $\beta_k$ values are forcing-absolute | PROVED modulo Solovay; Woodin CLASSICAL |
| 12 | Henkin semantics: $\Sigma^0_1$ again. Full second-order semantics: "$V\le b$" is $\Pi_2$-complete (Lévy), and some instance has $V=0$ iff CH | PROVED modulo Väänänen |
| 13 | Hierarchy of upgraded Engines, each with its exact cost and the first problem it fails on (table in §7) | PROVED from 1–12 |

## 0. Setting

A presentation $\Pi$ is defined as in LinearShiftSystemsOverTheIntegersAreDecidable §3. It consists of a c.e. theory $T$ in the two-sorted language $L_2$ of second-order arithmetic, effective menus of questions and answers ($k$ answers), $L_2$ formulas for bits and validity (possibly with free set variables, interpreted by an assignment), and computable natural-number prices. A **world** is a model of $T$ of the stated kind together with an assignment. $V(\Pi)$ is the least price of a finite tree correct in every world. The models are:
- all models (first-order, i.e. Henkin semantics);
- $\omega$-models;
- $\beta_k$-models, which are $\omega$-models $M$ such that every $\Sigma^1_k$ formula with parameters in $M$ has the same truth value in $M$ and in $(\omega,\mathcal P(\omega))$; $\beta=\beta_1$, and $\beta_0$ means $\omega$-model;
- full second-order models.

By downward Löwenheim–Skolem, countable coded models suffice in the $\omega$ and $\beta_k$ cases. For $\beta_k$, a countable elementary submodel of a $\beta_k$-model containing the parameters is again $\beta_k$. Write $P_\omega=\{(\Pi,b):V\le b\}$ for the $\omega$-model Engine. It is $\Pi^1_1$-complete (LinearShiftSystemsOverTheIntegersAreDecidable, Thm 3c).

Two facts are used throughout.
- (F1) For a coded $\omega$-model $M$, "$M\models T$" is $\Delta^1_1$ in the code, because the satisfaction class is computable from the $\omega$-jump of the code. Correctness of a fixed finite tree at a coded world is arithmetical in the code.
- (F2) $\mathcal O$ is $\Pi^1_1$-complete. $\mathcal O\in\Delta^1_1(X)$ iff $\omega_1^X>\omega_1^{CK}$ (C. Spector, 1955).

## 1. The ideal threshold (Theorem 1)

**Theorem 1.** $V\equiv_T\mathcal O$ on $\omega$-model presentations. Hence for a Turing ideal $\mathcal C$, $P_\omega\in\mathcal C$ iff $V\in\mathcal C$ iff $\mathcal O\in\mathcal C$. There is an $\mathcal O$-computable functional that sends each $\Pi$ to $V(\Pi)$, an optimal tree when $V<\infty$, and, for each $b<V$, an obstruction $W$ with $V(W)>b$.

*Proof.* $P_\omega$ is $\Pi^1_1$, so $P_\omega\le_m\mathcal O$. The set $\{\Pi:V<\infty\}=\{\Pi:\exists b\,(\Pi,b)\in P_\omega\}$ is $\Pi^1_1$ too, since $\Pi^1_1$ is closed under number quantifiers. So $\mathcal O$ decides whether $V<\infty$ and then finds $V$ by testing $b=0,1,\dots$. Conversely $\mathcal O\le_m P_\omega$ by $\Pi^1_1$-hardness, and $P_\omega\le_T V$. For each finite tree $t$, "$t$ is correct" is $\Pi^1_1$, so $\mathcal O$ finds an optimal $t$.

For $b<V$ the set of codes of tuples $W$ of worlds with $V(W)>b$ is a nonempty lightface $\Sigma^1_1$ class. It is nonempty by Discovery Thm 2, applied as in §3 below, and definable by (F1). By the Kleene basis theorem it has a member $\le_T\mathcal O$, found uniformly, for example as the leftmost path of a computable tree projecting onto the class. $\square$

## 2. Rank boundedness of sound certifiers (Theorems 2, 3)

**Engine rank.** For a finite tree $t$, let $S_{\Pi,t}$ be the canonical computable tree whose infinite paths are pairs (code of a world, satisfaction class) at which $t$ fails. Then $t$ is correct iff $S_{\Pi,t}$ is well-founded. For $(\Pi,b)\in P_\omega$ put

$$\rho(\Pi,b)=\min\{|S_{\Pi,t}| : \operatorname{price}(t)\le b,\ S_{\Pi,t}\text{ well-founded}\}<\omega_1^{CK}.$$

**Lemma 2.1.** $\rho$ is a $\Pi^1_1$ norm on $P_\omega$.

*Proof.* For indices of computable trees the relation $e\le^*e'$, meaning $e\in\mathrm{WF}\wedge(e'\notin\mathrm{WF}\vee|e|\le|e'|)$, is $\Pi^1_1$, and so is the strict version (classical; Y. N. Moschovakis, *Descriptive Set Theory*, §4B). Then $(\Pi,b)\le^*_\rho(\Pi',b')$ iff $\exists t\,\forall t'\,(S_{\Pi,t}\le^*S_{\Pi',t'})$, with $t,t'$ ranging over trees of price $\le b$, $\le b'$. This is $\Pi^1_1$ because the quantifiers are numerical. The strict relation is handled the same way. $\square$

**Theorem 2.** Let $X$ be a real and $A\subseteq P_\omega$ a $\Sigma^1_1(X)$ set, i.e. the instances certified by a sound procedure whose acceptances are $\Sigma^1_1(X)$. This includes every $X$-computable, $X$-arithmetical or $X$-hyperarithmetical search.
1. If $\omega_1^X=\omega_1^{CK}$, there is $x_0\in P_\omega$ with $\rho(y)<\rho(x_0)$ for all $y\in A$. So $A$ is contained in the $\Delta^1_1$ set $\{x:\rho(x)<\rho(x_0)\}$, and $A\ne P_\omega$.
2. If $\omega_1^X>\omega_1^{CK}$, then $P_\omega\in\Delta^1_1(X)$.

*Proof.* (2) follows from (F2), since $P_\omega\le_m\mathcal O\in\Delta^1_1(X)$.

(1) Suppose $\rho[A]$ is cofinal in $\rho[P_\omega]$. For $y\in P_\omega$, $\neg(y<^*_\rho x)$ says $x\in P_\omega$ and $\rho(x)\le\rho(y)$. So

$$P_\omega=\{x:\exists y\,(y\in A\wedge\neg(y<^*_\rho x))\}.$$

This is $\Sigma^1_1(X)$, because $<^*_\rho$ is lightface $\Pi^1_1$. Then $\mathcal O\le_m P_\omega$ is in $\Sigma^1_1(X)\cap\Pi^1_1\subseteq\Delta^1_1(X)$, contradicting (F2). So some $x_0\in P_\omega$ bounds $\rho[A]$; the norm has limit length $\omega_1^{CK}$ because $P_\omega$ is not $\Delta^1_1$. The set $\{x:\rho(x)<\rho(x_0)\}=\{x:x<^*x_0\}=\{x:\neg(x_0\le^*x)\}$ is both $\Pi^1_1$ and $\Sigma^1_1$. $\square$

Conversely, each fragment $\{x:\rho(x)<\alpha\}$ for $\alpha<\omega_1^{CK}$ is $\Delta^1_1$, so it is decided by some $H_a$. Every sound $\Sigma^1_1(X)$ Engine with $\omega_1^X=\omega_1^{CK}$ is therefore *exactly* an ordinal-ranked Engine of some recursive height. This is the sharp form of "no upgrade inside $\mathcal C$ unless $\mathcal O\in\mathcal C$".

**Theorem 3 (certificates are not decisions).** Let $\mathcal G$ be the Gandy-basis ideal of GrowthRungsGenericIdealsAndComputableGrowthForAnalyticHilbertTenth (Cor 6(iv)). Every $X\in\mathcal G$ has $\omega_1^X=\omega_1^{CK}$, $\mathcal O\notin\mathcal G$, and every computable tree with a path has a path in $\mathcal G$. Then:
- for every $\Pi$ with $V(\Pi)=v<\infty$, $\mathcal G$ contains an optimal tree (a finite object) and a computable $\omega$-proof of its correctness;
- for every $b<V(\Pi)$, $\mathcal G$ contains an obstruction $W$ with $V(W)>b$;
- yet $P_\omega\notin\mathcal G$, and every sound $\Sigma^1_1(X)$ certifier with $X\in\mathcal G$ is rank-bounded (Theorem 2(1)).

*Proof.* The $\omega$-proof: by the $\omega$-completeness theorem (L. Henkin 1954; S. Orey 1956), a sentence true in all $\omega$-models of a computable $T$ has an $\omega$-proof. The canonical search tree is a computable well-founded tree. The obstruction class is lightface $\Sigma^1_1$, hence the projection of the paths of a computable tree, which has a path in $\mathcal G$. The rest is Theorem 2 and $\mathcal O\notin\mathcal G$. $\square$

So in $\omega$-model Engine discovery the difficulty lies entirely in *recognising* certificates. Upper certificates are computable reals, and lower ones exist in a low ideal. Verifying an upper certificate is well-foundedness, a $\Pi^1_1$ test.

## 3. The two certificates over ω-models (Theorems 4–6)

**Theorem 4.**
- (a) Discovery Theorem 2 holds verbatim for $\omega$-model, $\beta_k$-model and full-model presentations. If $Q_b=\{q:c_q\le b\}$ is finite and $V>b$, there is a finite $W$ with $V(W)>b$ and $|W|\le1+(k-1)d_b\le 1+(k-1)D_b$. The same holds with the leading-term sharpness and the exact sandwich lower half $V(W)=V(S)$ at $b=V-1$.
- (b) The finite-axiom upper witness (2) of Discovery fails over $\omega$-models. There is $\Pi$ with $V(\omega\text{-Mod}\,T)=0$ but $V(\omega\text{-Mod}\,B)=\infty$ for every finite $B\subseteq T$.

*Proof.* (a) The proof of Discovery Thm 2 uses only that $V>b$, the finiteness of reduced trees at budget $b$, and linear algebra on the bit functions over the chosen worlds. It never uses compactness or the nature of the worlds.

(b) Take a free set variable $X$, $T=\mathrm{ACA}_0\cup\{\bar n\in X:n\in\mathbb N\}$, no questions, and one answer valid iff $\forall n\,(n\in X)$. In every $\omega$-model of $T$, $X=\mathbb N$, so $V=0$. A finite $B$ omits some axiom $\bar N\in X$. The arithmetical $\omega$-model with $X=\mathbb N\setminus\{N\}$ satisfies $B$, and there the unique answer fails, so $V=\infty$. $\square$

**Theorem 5 (complexity of lower witnesses).** For $\omega$-model presentations with $V>b$:
- an obstruction $W$ can be chosen with $W\le_T\mathcal O$ (Kleene basis);
- it can also be chosen with $\omega_1^W=\omega_1^{CK}$, so that $\mathcal O\not\le_h W$ (Gandy basis; R. Gandy 1960, see G. E. Sacks, *Higher Recursion Theory*, 1990);
- there is an instance with $V=\infty>0$ in which no obstruction is hyperarithmetical.

*Proof of the last clause.* Let $K$ be Kleene's computable tree with paths but no hyperarithmetical path. Take a free set variable $X$, $T=\mathrm{ACA}_0$, no questions, and one answer valid iff $X\notin[K]$. This is arithmetical. A world where the answer fails has $X\in[K]$, so any code of it computes a non-HYP real. Such worlds exist: the arithmetical-in-$X$ $\omega$-model for a path $X$. $\square$

**Theorem 6 (certificate duality).** No $\Sigma^1_1$ relation $R(x,c)$ on reals has $x\in P_\omega\iff\exists c\,R(x,c)$. No $\Pi^1_1$ relation has $x\notin P_\omega\iff\exists c\,R(x,c)$.

*Proof.* Either would make $P_\omega$ $\Sigma^1_1$, while it is $\Pi^1_1$-complete and not $\Delta^1_1$. $\square$

So the existing certificates are optimal in kind:
- upper certificate: a computable $\omega$-proof with a $\Pi^1_1$ (well-foundedness) check;
- lower certificate: finitely many reals with a $\Delta^1_1$ check.

$\{V=\infty\}$ and $\{V>b\}$ are $\Sigma^1_1$-complete, as complements of $\Pi^1_1$-complete sets. "$V=v$" is the difference class (LinearShiftSystemsOverTheIntegersAreDecidable, Thm 3c), so it needs both checks.

**Corollary (moving the wall, priced).** Since $\Pi^1_1=\Sigma_1(L_{\omega_1^{CK}})$ (Kreisel, Kripke, Platek; Spector–Gandy), "$V\le b$" is $\Sigma_1$ over $L_{\omega_1^{CK}}$. So $V$ is the limit of a nonincreasing $\omega_1^{CK}$-recursive sequence $(V_\alpha)$.
- By Theorem 2 there is no $\alpha_0<\omega_1^{CK}$ by which all instances stabilise.
- "$V>b$" is $\Pi_1$ but not $\Sigma_1$ over $L_{\omega_1^{CK}}$, and its witnesses need not lie in $L_{\omega_1^{CK}}$ (Theorem 5).
- Both sides are $\Delta_1$ over $L_{\omega_1^{CK}+1}$, which contains $\mathcal O$.

The admissible Engine thus fails first on "$V=v$" and on "$V>b$". One more level of $L$ (equivalently the oracle $\mathcal O$) decides both.

## 4. The Σ¹₁ side and analytic Hilbert's tenth problem (Theorems 7, 8)

Write [Lad] for WitnessEffectivityLadderForAnalyticHilbertTenth. Its Theorem 1 gives uniform computable maps between computable trees $U$ and polynomial systems $\Phi$ over entire functions on $\mathbb C^2$ with $z_j,e^{2\pi iz_j}$. Paths compute solutions and names of solutions compute paths. Hence solvability with witnesses in any Turing ideal $\mathcal C$ is equivalent to "$U$ has a path in $\mathcal C$".

**Theorem 7.** $\{\Pi:V(\Pi)>0\}$ (over $\omega$-models of $\mathrm{ACA}_0$) and analytic H10 are $m$-equivalent by reductions that carry witnesses to witnesses computably. Obstructions go to solutions, and solutions go to obstructions.

*Proof.* System to presentation: for $\Phi$ take the tree $U_\Phi$ of [Lad] and the presentation $\Pi_\Phi$ of the proof of Theorem 5 with $K$ replaced by $U_\Phi$. Then $V(\Pi_\Phi)>0$ iff $U_\Phi$ has a path iff $\Phi$ is solvable. An obstruction world contains a path, which computes a solution.

Presentation to system: $\{W:V_\Pi(W)>0\}$ is a lightface $\Sigma^1_1$ class, uniformly in $\Pi$. It is the projection of the paths of a computable tree $U'_\Pi$. Apply [Lad] to $U'_\Pi$. $\square$

**Theorem 8.** Consider the admissible Engine: search $L_{\omega_1^{CK}}$ for a hyperarithmetical solution of $\Phi$, or for a rank function of $U_\Phi$.
1. It halts exactly on $\mathrm{H10}(\mathcal R_{\rm HYP})\cup\{\text{unsolvable}\}$. Each half is $\Pi^1_1=\Sigma_1(L_{\omega_1^{CK}})$, and the first half is $\Pi^1_1$-complete by [Lad].
2. The gap $G=\{\Phi:\text{solvable, no HYP solution}\}$ is $\Sigma^1_1$-complete. So the admissible Engine fails exactly on a $\Sigma^1_1$-complete set of instances.
3. The oracle-$\mathcal O$ Engine decides solvability and outputs a solution uniformly. The solution can be the leftmost path, by the Kleene basis.
4. The ideal $\mathcal G$ of Theorem 3 contains a solution of every solvable system, yet does not decide solvability.
5. If $X=\bigoplus_e x_e$ is a uniform solver, i.e. $x_e$ is a solution whenever $\Phi_e$ is solvable, then $\mathcal O$ is c.e. in $X$, so $\mathcal O\le_TX'$.

*Proof.* (1) is HYP $=\mathcal P(\omega)\cap L_{\omega_1^{CK}}$ together with [Lad].

(2) $G$ is $\Sigma^1_1$ because it is the complement of the union in (1). For hardness, let $A=\{x:U_x\text{ has a path}\}$ be $\Sigma^1_1$-complete. Map $x$ to the system of the product tree $U_x\otimes K$, whose paths are pairs of paths. If $x\in A$ there are paths, and none is HYP because the $K$-component is not. If $x\notin A$ there are none.

(3) The Kleene basis, uniformly, together with [Lad].

(4) Theorem 3.

(5) Solvability holds iff $x_e$ is a path of $U_{\Phi_e}$. Through the transfer of [Lad] this is $\Pi^0_1(X)$ uniformly. So a $\Sigma^1_1$-complete set is $\Pi^0_1(X)$, and its complement, which is $\Pi^1_1$-complete, is $\Sigma^0_1(X)$. $\square$

*Answer to the question "does the upgraded Engine find the witnesses of $\Sigma^1_1$-complete analytic H10 instances?"*
- The admissible Engine does so only for HYP-solvable instances, and misses a $\Sigma^1_1$-complete gap.
- The oracle-$\mathcal O$ Engine finds all of them.
- Solutions can always be chosen low for $\omega_1$ (Gandy). By Theorem 2, finding them in a low ideal never yields a decision.

## 5. β_k-models: the Π¹_{k+1} walls (Theorem 9)

**Theorem 9.** Let $T\supseteq\mathrm{ACA}_0$ be c.e. and true in $(\omega,\mathcal P(\omega))$, and let $k\ge0$. Over $\beta_k$-models of $T$:
- "$V\le b$" and "$V<\infty$" are $\Pi^1_{k+1}$-complete;
- "$V=v$" ($v\ge1$) is complete for differences $\Pi^1_{k+1}\wedge\Sigma^1_{k+1}$.

The finite-witness Theorem 1 of Discovery fails for every $k$ (example of LinearShiftSystemsOverTheIntegersAreDecidable 3c(1), with the two worlds taken as countable elementary submodels).

*Proof.* *Being $\beta_k$ is $\Pi^1_k$ for $k\ge1$.* The clause "every true $\Sigma^1_k$ formula with parameters in $M$ holds in $M$" is $\forall(\neg\Sigma^1_k\vee\text{arith})$, which is $\Pi^1_k$. The converse clause follows from it by induction on $k$. A witness in $M$ to $M\models\exists Y\psi$, with $\psi$ $\Pi^1_{k-1}$, satisfies $\psi$ in reality by $\beta_{k-1}$-absoluteness.

*Upper bound.* "$V\le b$" iff $\exists t\,\forall c\,(c$ not a $\beta_k$-code of a model of $T$ with assignment, or $t$ correct at $c)$. The matrix is $\Sigma^1_k\vee\Delta^1_1\vee$arith, so the whole is $\Pi^1_{k+1}$. For $k=0$ use (F1).

*Hardness.* Let $\sigma=\forall X\psi(X)$ with $\psi\in\Sigma^1_k$. Take no questions and one answer valid iff $\sigma$. If $\sigma$ is true, every $\beta_k$-model satisfies it by absoluteness of $\psi(X)$ for $X\in M$. If $\psi(X_0)$ fails, a countable elementary submodel $M\prec(\omega,\mathcal P(\omega))$ with $X_0\in M$ is $\beta_k$ for all $k$, satisfies $T$, and satisfies $\neg\psi(X_0)$. So $V=0$ iff $\sigma$, and the map $x\mapsto\sigma_x$ is uniform for a $\Pi^1_{k+1}$-complete set.

For differences, repeat the construction of LinearShiftSystemsOverTheIntegersAreDecidable 3a with sentences $\sigma,\sigma'$ in place of $P,P'$ and a question $B=$"$0\in Z$" of price $v$. The case "both false" uses one elementary submodel containing counterexamples to both. $\square$

So $V\equiv_T$ a $\Pi^1_{k+1}$-complete set, and the $\omega$-model wall is the case $k=0$. No oracle in $\Delta^1_{k+1}$ helps. In particular, for $k=1$, no iterate of the hyperjump inside $L_{\delta^1_2}$ helps, and the oracle-$\mathcal O$ Engine fails first on the $\beta$-model instance $\Pi_\sigma$ with $\sigma$ $\Pi^1_2$-complete.

## 6. Absoluteness as the next compactness (Theorems 10–12)

**Theorem 10 (β-models).** Let $\Pi$ be a $\beta$-model presentation.
1. $V(\Pi)$ computed in $V$, in $L$, and in any forcing extension (more generally, in any transitive model of ZFC containing $\omega_1$) is the same.
2. "$V>b$" is $\Sigma^1_2$, hence $\Sigma_1$ over $L_{\omega_1}$ and over $L_{\delta^1_2}$. When it holds, an obstruction can be chosen $\Delta^1_2$, hence in $L_{\delta^1_2}$.
3. Every code of a $\beta$-model of $\mathrm{ACA}_0$ has hyperdegree $\ge\mathcal O$. So the lower witnesses here are never hyperarithmetical.
4. If Shoenfield's theorem applies to the questions, the Engine is blind. Suppose the worlds are the transitive models of ZFC containing $\omega_1$, and the questions and answers are parameter-free $\Sigma^1_2$ or $\Pi^1_2$ sentences. Then all worlds have one record, so $V\in\{0,\infty\}$, and $V=0$ iff some answer is valid in $V$.

*Proof.* (1) "$V\le b$" is a $\Pi^1_2$ statement about the number $\ulcorner\Pi\urcorner$ (Theorem 9), so Shoenfield absoluteness applies (J. R. Shoenfield 1961).

(2) Use the classical identity $\Sigma^1_2\cap\mathcal P(\omega)=\Sigma_1(L_{\omega_1})$ and $L_{\delta^1_2}\prec_{\Sigma_1}L_{\omega_1}$. The class of obstruction tuples is a nonempty $\Pi^1_1$ class (being $\beta$ is $\Pi^1_1$; the rest is $\Delta^1_1$). By Kondo–Addison uniformization it contains a $\Pi^1_1$ singleton, and $\Pi^1_1$ singletons are $\Delta^1_2$.

(3) If $M$ is a $\beta$-model with code $c$, then for computable trees $U_e$: $U_e$ has a path iff $M\models\exists Y\,(Y\in[U_e])$. The right side is arithmetical in $c$, so $\overline{\mathcal O}$ (hence $\mathcal O$) is arithmetical in $c$.

(4) Shoenfield. $\square$

Compare the $\omega$-model case:
- $\omega$-models: the *upper* side is $\Sigma_1$ over $L_{\omega_1^{CK}}$ and the lower side needs reals outside it.
- $\beta$-models: the *lower* side is $\Sigma_1$ over $L_{\delta^1_2}$ and the upper side is $\Pi_1$ over $L_{\omega_1}$.

So the searchable side swaps, and Shoenfield absoluteness plays the role that compactness plays at $\Sigma^0_1$ and Barwise compactness at $\Pi^1_1$. It makes the value universe-independent and puts witnesses into a countable level of $L$. Both sides are decided in $L_{\delta^1_2+1}$.

**Theorem 11 (β₂: the value leaves L).**
1. Let $\sigma=\forall X\,(X\in L)$. This is $\Pi^1_3$, since $\{X:X\in L\}$ is $\Sigma^1_2$. The $\beta_2$-model presentation $\Pi_\sigma$ over $\mathrm{ACA}_0$ (no questions, one answer valid iff $\sigma$) has $V=0$ in $L$ and $V=\infty$ in $L[c]$ for a Cohen real $c$.
2. If $0^\#$ exists, the function $\Pi\mapsto V(\Pi)$ on $\beta_2$-presentations is not in $L$.
3. With a proper class of Woodin cardinals, every $\beta_k$-model value is absolute between $V$ and its set-forcing extensions.

*Proof.* (1) This is the proof of Theorem 9 run inside $L$ and inside $L[c]$. In $L[c]$ the counterexample is $c$.

(2) $V$ on $\beta_2$-presentations is Turing-equivalent to a $\Pi^1_3$-complete set (Theorem 9), and that set computes every $\Delta^1_3$ real. By Solovay's theorem, $0^\#$ is a $\Delta^1_3$ real, and it is not in $L$.

(3) "$V\le b$" is projective. Projective statements belong to the theory of $L(\mathbb R)$, which is generically absolute under a proper class of Woodin cardinals (W. H. Woodin; see P. Larson, *The Stationary Tower*, 2004). $\square$

This agrees with IndependenceForRingSolvabilityDoneCorrectly, where forcing independence first appears at $\Sigma^1_3$.

**Theorem 12 (all models of second-order theories).**
1. *Henkin semantics.* Models are two-sorted first-order structures. Discovery Theorem 1 and LinearShiftSystemsOverTheIntegersAreDecidable Thm 3a apply unchanged: "$V\le b$" is $\Sigma^0_1$-complete.
2. *Full semantics* (arbitrary signature, every model with its full power set). "$V\le b$" is $\Pi_2$-complete in the Lévy hierarchy of set theory.
3. Some full-semantics presentation with empty $T$ has $V=0$ iff CH, so its value is independent of ZFC.

*Proof.* (2) Upper bound: $\exists t\,\forall M\,\forall P\,(P=\mathcal P(M)\to(M\not\models_2T\vee t\text{ correct}))$. Here "$P=\mathcal P(M)$" is $\Pi_1$, so the matrix is $\Sigma_1$ and the whole is $\Pi_2$. Hardness: with no questions and one answer valid iff $\varphi$, $V=0$ iff $\varphi$ is second-order valid. Second-order validity is $\Pi_2$-complete (J. Väänänen, "Second-order logic and foundations of mathematics", Bull. Symbolic Logic 7 (2001); "Second order logic or set theory?", Bull. Symbolic Logic 18 (2012)).

(3) There is a second-order sentence of empty signature that is valid iff CH (classical). $\square$

So the semantics, not the language, places the wall. The same two-sorted syntax gives $\Sigma^0_1$ (Henkin), $\Pi^1_1$ ($\omega$), $\Pi^1_{k+1}$ ($\beta_k$) and $\Pi_2^{\rm ZF}$ (full).

## 7. The hierarchy of upgraded Engines (Theorem 13)

| Engine | Worlds | Exact level of "$V\le b$" | Upper certificate / check | Lower certificate | Exact cost to decide | First problem it fails on |
|---|---|---|---|---|---|---|
| Finite (Discovery) | all models, c.e. $T$ | $\Sigma^0_1$-complete; $V=v$ $D_2$ | finite tree + finite proof | $\le1+(k-1)d_b$ worlds | $0'$ | $\omega$-model instances (Thm 3c) |
| Finite, $\Sigma^0_n$ axioms | all models | $\Sigma^0_n$-complete | finite proof from a $\Sigma^0_n$ list | same | $0^{(n)}$ | $\omega$-models |
| Ordinal-ranked, height $\alpha<\omega_1^{CK}$ | $\omega$-models | decides $\{\rho<\alpha\}$, a $\Delta^1_1$ set | $\omega$-proof of rank $<\alpha$ | not covered | $H_a$ for a notation of a suitable ordinal | instances of rank $\ge\alpha$ (Thm 2) |
| Any sound $\Sigma^1_1(X)$, $\omega_1^X=\omega_1^{CK}$ (incl. $\mathcal G$) | $\omega$-models | a rank-bounded subset | as above | exists in $\mathcal G$ | (none suffices) | rank above its bound (Thms 2, 3) |
| Admissible ($L_{\omega_1^{CK}}$) | $\omega$-models | $\Pi^1_1=\Sigma_1(L_{\omega_1^{CK}})$, semi-decided | computable $\omega$-proof, $\Pi^1_1$ check | reals $\le_T\mathcal O$, low for $\omega_1$, not HYP in general | $\omega_1^{CK}$-recursion; no stabilisation bound | "$V>b$", "$V=v$"; analytic H10 gap $G$ ($\Sigma^1_1$-complete) |
| Oracle $\mathcal O$ ($=L_{\omega_1^{CK}+1}$) | $\omega$-models | decided, $V\equiv_T\mathcal O$ | as above, verified by $\mathcal O$ | computed by $\mathcal O$ | $\mathcal O$ exactly (Thm 1) | $\beta$-model instance with $\sigma$ $\Pi^1_2$-complete |
| $\beta$ (Shoenfield) | $\beta$-models | $\Pi^1_2$-complete; absolute | none with a $\Sigma^1_2$ check | $\Delta^1_2$, in $L_{\delta^1_2}$, hyperdegree $\ge\mathcal O$ | a $\Sigma^1_2$-complete set ($\in L_{\delta^1_2+1}$) | $\beta_2$ instance $\Pi_\sigma$, $\sigma=\forall X(X\in L)$ |
| $\beta_k$, $k\ge2$ | $\beta_k$-models | $\Pi^1_{k+1}$-complete; not ZFC-absolute | — | — | a $\Pi^1_{k+1}$-complete set; outside $L$ if $0^\#$ exists ($k=2$) | $\beta_{k+1}$ |
| Full second-order | full models | $\Pi_2$ (Lévy)-complete | — | — | $\Pi_2$ truth of $V$ | CH-instance; no set-sized oracle is absolute |

*Proof.* Each row combines the theorem it names. "Exact cost" means: the decision problem is Turing-equivalent to the stated set (rows 1, 2, 6, 7, 8 by Theorems 1, 9 and LinearShiftSystemsOverTheIntegersAreDecidable 3a–b), or exactly computable at the stated level (row 3, Theorem 2 converse). "First problem it fails on" is the hardness instance of the next row, which lies outside the row's class by the hierarchy theorems for $\Sigma^1_n$ and for the Lévy classes. $\square$

## Earlier packages affected

- **UniversalEngineDiscovery.** Of its two certificates, the finite lower witness and its dimension bound hold over $\omega$-, $\beta_k$- and full models (Thm 4a). The finite-axiom upper witness (2) fails over $\omega$-models (Thm 4b). Its §1 caveat about separate compactness is now quantified up the whole projective hierarchy and into the Lévy hierarchy (Thms 9, 12).
- **LinearShiftSystemsOverTheIntegersAreDecidable.** Theorem 3c is the case $k=0$ of Theorem 9. Its "differences" clause now has its $\Sigma^1_1$ half identified: lower witnesses are $\le_T\mathcal O$, low for $\omega_1$, and not HYP in general.
- **WitnessEffectivityLadderForAnalyticHilbertTenth.** Its HYP rung ($\Pi^1_1$) is exactly what the admissible Engine finds. Its top rung ($\Sigma^1_1$) is witness-equivalent to the Engine's "$V>0$" (Thms 7, 8). New: the gap is $\Sigma^1_1$-complete, and uniform solving costs $\mathcal O\in\Sigma^0_1(X)$.
- **GrowthRungsGenericIdealsAndComputableGrowthForAnalyticHilbertTenth.** Its Gandy-basis ideal, Cor 6(iv), is the ideal $\mathcal G$ that contains every Engine certificate without deciding (Thm 3).
- **IndependenceForRingSolvabilityDoneCorrectly.** The Engine analogue of its "independence first at $\Sigma^1_3$" is Theorem 11.

## Open questions

1. Does some uniform solver $X$ for analytic H10 have $\mathcal O\not\le_TX$? Theorem 8(5) gives only $\mathcal O\in\Sigma^0_1(X)$. By Selman's theorem there are $X$ that enumerate $\overline{\mathcal O}$ without computing it, but making such an $X$ also supply paths is open.
2. The exact Turing degree of the β-model lower witnesses for $T=\mathrm{ACA}_0$. Can they always be chosen $\le_T\mathcal O^{\mathcal O}$, or $\le_h\mathcal O$?
3. A natural, non-logical $\beta$-model Engine instance (for example from a ring problem) that is $\Pi^1_2$-complete. This is the Engine form of the open "natural $\Sigma^1_2$-complete ring" question.
4. The exact ordinal cost of the rank fragments $\{\rho<\alpha\}$ in terms of $H_a$, i.e. a level-by-level calibration of the norm of Lemma 2.1.
5. A dimension-type bound on the *rank* of upper certificates. Is there an analogue of $1+(k-1)d_b$ for the heights of $\omega$-proofs?

## Credits

- S. C. Kleene: $\mathcal O$, the basis theorem, and the computable tree without hyperarithmetical paths.
- C. Spector: $\omega_1^X>\omega_1^{CK}$ iff $\mathcal O\le_hX$; boundedness.
- R. Gandy: basis theorem.
- G. Kreisel, S. Kripke, R. Platek, C. Spector, R. Gandy: $\Pi^1_1=\Sigma_1(L_{\omega_1^{CK}})$.
- Y. N. Moschovakis: $\Pi^1_1$ norms, *Descriptive Set Theory*.
- G. E. Sacks: *Higher Recursion Theory*, 1990.
- L. Henkin and S. Orey: $\omega$-completeness.
- J. R. Shoenfield: absoluteness, 1961.
- M. Kondo and J. W. Addison: uniformization.
- R. M. Solovay: $0^\#$ is $\Delta^1_3$.
- W. H. Woodin; P. Larson: generic absoluteness.
- J. Väänänen: second-order validity is $\Pi_2$-complete.
- A. L. Selman: enumeration reducibility.
- S. G. Simpson: *Subsystems of Second Order Arithmetic*, for $\omega$- and $\beta$-models.
- D. Ganz (Hexagon 2612.00734): a $\Pi^1_1$-complete analytic problem, the source of the analytic side.
- Earlier packages: UniversalEngineDiscovery, LinearShiftSystemsOverTheIntegersAreDecidable, WitnessEffectivityLadderForAnalyticHilbertTenth, GrowthRungsGenericIdealsAndComputableGrowthForAnalyticHilbertTenth, IndependenceForRingSolvabilityDoneCorrectly, UniversalSigmaOneOneDiophantineEquations.

Most of the recursion-theoretic and set-theoretic tools are classical. What is new is their Engine-specific form: Theorems 1–13 as stated for Engine presentations, the Engine rank norm, the certificate duality, the witness equivalence with analytic H10, and the hierarchy table.

Authored by AI; not verified by humans.
