# The Universal Engine over admissible sets: moving the analytic wall

Status: Informal, for review.

**Summary.** The finite-witness theorem of UniversalEngineDiscovery (if every complete observation record has a correct answer, then some finite decision tree works) rests on first-order compactness. LinearShiftSystemsOverTheIntegersAreDecidable (Theorem 3c) showed that over $\omega$-models the theorem fails. There, "$V\le b$" is $\Pi^1_1$-complete and "$V=v$" is $\Pi^1_1\wedge\Sigma^1_1$-complete. We call this the *analytic wall*.

This package restates the Engine contract over an arbitrary countable admissible set $\mathbb A$ and its fragment $L_{\mathbb A}$ of $L_{\omega_1\omega}$. We prove an $\mathbb A$-finite witness theorem by Barwise compactness and interpolation: condition (1) holds exactly when some $\mathbb A$-finite classifier works, supported by $\mathbb A$-finitely many axioms and questions. Discovery Theorem 1 is the special case $\mathbb A=\mathrm{HF}$. Over $\omega$-models the right $\mathbb A$ is $L_{\omega_1^{CK}}$, the least admissible set containing $\omega$. Condition (1) then means that a **hyperarithmetic** classifier exists. "$V\le b$" becomes a $\Sigma_1$ statement over $L_{\omega_1^{CK}}$, certified by an $L_{\omega_1^{CK}}$-finite infinitary proof. The lower certificate is a finite set of worlds of the same dimension bound as before, which can be taken recursive in Kleene's $\mathcal O$ and low for $\omega_1^{CK}$. These certificates can never be taken inside $L_{\omega_1^{CK}}$.

The exact price is $\mathcal O$. The optimum function is Turing equivalent to $\mathcal O$, an optimal tree is extracted with at most $2+V+kN_V$ queries to $\mathcal O$, and no hyperarithmetic function bounds $V$ on solvable presentations. Everything lifts to every countable admissible ordinal, and along the hyperjump tower to $\omega_{n+1}^{CK}=\omega_1^{\mathcal O^{(n)}}$.

**What this does not do.** No Turing-computable or arithmetical procedure decides a $\Pi^1_1$-complete set, and nothing here contradicts that. The upgrade *moves* the wall. Search over finite objects becomes search over $L_{\omega_1^{CK}}$, by $\omega_1^{CK}$-recursion, and the price of this is stated exactly.

## Results

| # | Statement | Status |
|---|---|---|
| A | **Admissible finite-witness theorem.** For a countable admissible $\mathbb A$ and a presentation $\Sigma_1$ on $\mathbb A$, (1) holds iff there are an $\mathbb A$-finite $B\subseteq T$, an $\mathbb A$-finite set $Q_0$ of questions and an $\mathbb A$-finite decision list of $L_{\mathbb A}$-propositional formulas over $Q_0$ correct on $\mathrm{Mod}\,B$. For $\mathbb A=\mathrm{HF}$ this is Discovery Thm 1 (c.e. $T$). | PROVED (modulo Barwise compactness and Barwise interpolation for $L_{\mathbb A}$) |
| A1 | $\omega$-models of a c.e. $T$: (1) iff a hyperarithmetic (Borel code in $L_{\omega_1^{CK}}$) classifier works; (1) is $\Pi^1_1$-complete; its failure is witnessed by $\le k$ worlds sharing one record, and $k$ is sharp | PROVED |
| A2 | $V<\infty$ iff (1) holds on some finite sub-menu. If (1) holds and $V=\infty$, no finite set of worlds has $V=\infty$ but a countable one does. $V=\infty$ is $\Sigma^1_1$-complete | PROVED |
| B | **Two-certificate optimum, $\mathbb A$-form.** Upper: optimal finite tree with $\mathbb A$-finite proofs of its leaf implications and an $\mathbb A$-finite $B_*$ with $V(\mathrm{Mod}\,B_*)=V$. Lower: finite $W$, $\lvert W\rvert\le1+(k-1)d_{v-1}$. $V\le b$ is $\Sigma_1(\mathbb A)$, $V=v$ is $D_2(\Sigma_1(\mathbb A))$, $V=\infty$ is $\Pi_1(\mathbb A)$; $V=0$ is already $\Sigma_1(\mathbb A)$-complete | PROVED (modulo Barwise completeness) |
| C1 | $\omega$-models: $V\le b$ is $\Sigma_1(L_{\omega_1^{CK}})$-complete via $L_{\omega_1^{CK}}$-finite certificates; $V=\lim_\alpha V_\alpha$ is nonincreasing along $\omega_1^{CK}$-recursion; $V\equiv_T\mathcal O$; optimal tree with $\le 2+V+kN_V$ queries to $\mathcal O$ | PROVED |
| C2 | Lower certificates: worlds $X\le_T\mathcal O$ with $\omega_1^X=\omega_1^{CK}$, hence in $L_{\omega_1^{CK}+1}$. **Sharp:** an instance with $V=1$ whose every lower certificate lies outside $L_{\omega_1^{CK}}$ | PROVED (Gandy basis, Kleene tree cited) |
| C3 | Search bounds: the certificate ordinal $\kappa_b<\omega_1^{CK}$ on $\{V\le b\}$; unbounded below $\omega_1^{CK}$; uniformly bounded on every $\Sigma^1_1$ family; $\{\kappa_b<\alpha\}$ is $\Delta^1_1$ | PROVED (modulo Spector $\Sigma^1_1$-bounding) |
| C4 | No hyperarithmetic function bounds $V$ on solvable $\omega$-model presentations. Every function $1+\min\{n:R(e,n)\}$ with $R\in\Pi^1_1$ is an Engine optimum | PROVED |
| C5 | The dictionary $\mathrm{HF}\leftrightarrow L_{\omega_1^{CK}}$, $0'\leftrightarrow\mathcal O$, low basis $\leftrightarrow$ Gandy basis: in both cases upper certificates lie in $L_{o(\mathbb A)}$ and lower ones in $L_{o(\mathbb A)+1}$. Same for any $L_\alpha$ with $\Sigma_1$-projectum $\omega$ | PROVED (modulo Barwise model existence) |
| D | Classifier rank $\rho<\omega_1^{CK}$ whenever (1) holds; $V<\infty$ iff $\rho=$ clopen; for two answers a rank-optimal classifier exists in $L_{\omega_1^{CK}}$; every $\xi<\omega_1^{CK}$ occurs; the algebraic-field Engine always has a recursive open classifier | PROVED (Louveau separation cited) |
| E | Higher admissibles: Theorems A–B for every countable admissible $L_\alpha$; for $Y$-computable presentations the wall is $\Sigma_1(L_{\omega_1^Y}[Y])$, $V\equiv_T\mathcal O^Y$; along the hyperjumps, level $\omega_{n+1}^{CK}$ | PROVED (relativization); identity $\omega_{n+1}^{CK}=\omega_1^{\mathcal O^{(n)}}$ CLASSICAL |
| F | Non-admissible limits $\omega_\lambda^{CK}$ | OPEN |

## 1. The contract over an admissible set

Fix a countable admissible set $\mathbb A$ (in the sense of Kripke–Platek set theory, possibly $\mathrm{HF}$) and a vocabulary $L\in\mathbb A$. Let $L_{\mathbb A}$ be the admissible fragment: infinitary formulas of $L_{\infty\omega}$ that are elements of $\mathbb A$, with conjunctions and disjunctions over $\mathbb A$-finite sets, that is, sets belonging to $\mathbb A$. For $\mathbb A=\mathrm{HF}$ this is first-order logic.

An **$\mathbb A$-presentation** $\Pi$ consists of:
- a theory $T\subseteq L_{\mathbb A}$, $\Sigma_1$-definable on $\mathbb A$;
- a question menu $Q\subseteq\mathbb A$, $\Sigma_1$ on $\mathbb A$, with bit sentences $\beta_q\in L_{\mathbb A}$ and natural-number prices $c_q$, the map $q\mapsto(\beta_q,c_q)$ being $\Delta_1$ on $\mathbb A$;
- a finite answer set $A$ of size $k\ge1$, with validity sentences $\gamma_a\in L_{\mathbb A}$.

Worlds are the models of $T$, and $r_q(M)=1$ iff $M\models\beta_q$. Free variables, such as the set variable $X$ in "$n\in X$", are handled by constants. Trees, prices and $V(S)$ are as in UniversalEngineDiscovery §1. Condition (1) is unchanged:
$$\forall M\ \exists a\ \forall N\quad (r(N)=r(M)\Rightarrow N\models\gamma_a).\tag{1}$$

**$\omega$-models.** Let $T$ be a c.e. theory in the two-sorted language of second-order arithmetic and let $\Omega$ be the sentence $\forall x\,(\mathsf N(x)\to\bigvee_{n\in\omega}x=\bar n)$. Then $\omega$-models of $T$ are exactly the models of $T^*=T\cup\{\Omega\}$. The sentence $\Omega$ belongs to $L_{\mathbb A}$ for every admissible $\mathbb A$ with $\omega\in\mathbb A$. The least such $\mathbb A$ is $L_{\omega_1^{CK}}$, since $\omega_1^{CK}$ is the least admissible ordinal above $\omega$. So $\omega$-model presentations are $L_{\omega_1^{CK}}$-presentations. **This is why the wall sits at $\Pi^1_1=\Sigma_1(L_{\omega_1^{CK}})$.** Admissibility forces it once $\omega$ must be named.

An **$\mathbb A$-classifier** over $Q_0\subseteq Q$ is a list $(\varphi_a)_{a\in A}$ of $L_{\mathbb A}$-propositional formulas in atoms $p_q$ ($q\in Q_0$) with $\bigvee_a\varphi_a$ a tautology. It answers the least $a$ (in a fixed order) whose formula is true of the record. It is correct on a class if the chosen answer is always valid there. For $\mathbb A=\mathrm{HF}$ the set $Q_0$ is finite, and a classifier is a finite Boolean case table, realized by the Engine's **scan** at price $\sum_{q\in Q_0}c_q$.

## 2. The admissible finite-witness theorem

**Theorem A.** For an $\mathbb A$-presentation the following are equivalent.
1. Condition (1).
2. There are $\mathbb A$-finite $B\subseteq T$ and $Q_0\subseteq Q$, and an $\mathbb A$-classifier over $Q_0$ that is correct on $\mathrm{Mod}\,B$.

*Proof.* (2)⇒(1): a classifier is a function of the record.

(1)⇒(2). Take $k$ disjoint copies $L^{(a)}$ ($a\in A$) of $L$, a fresh unary predicate $U^{(a)}$ for each, and shared nullary atoms $p_q$ ($q\in Q$). Write $\chi^{(a)}$ for the copy of $\chi$ relativized to $U^{(a)}$. Let
$$\Theta=\bigcup_{a\in A}\Big(\{\exists x\,U^{(a)}x\}\cup T^{(a)}\cup\{p_q\leftrightarrow\beta_q^{(a)}:q\in Q\}\cup\{\neg\gamma_a^{(a)}\}\Big).$$
A model of $\Theta$ yields $k$ worlds with one common record, the $a$-th refuting $a$. So (1) says exactly that $\Theta$ is unsatisfiable. Since $\Theta$ is $\Sigma_1$ on $\mathbb A$, **Barwise compactness** (Barwise 1975, Ch. III) gives an unsatisfiable $\mathbb A$-finite $\Theta_0\subseteq\Theta$. By $\Delta_0$-separation, its $a$-part $\Theta_0^{(a)}$ is $\mathbb A$-finite. Put $\psi_a=\bigwedge\Theta_0^{(a)}\in L_{\mathbb A}$, so $\bigwedge_a\psi_a$ is unsatisfiable. The only nonlogical symbols shared between different $\psi_a$ are atoms $p_q$ with $q$ in an $\mathbb A$-finite set $Q_0$.

*Iterated interpolation.* We have $\psi_1\models\neg(\psi_2\wedge\dots\wedge\psi_k)$. The **interpolation theorem for countable admissible fragments** (Lopez-Escobar 1965 for $L_{\omega_1\omega}$; Barwise 1975, Ch. III, for $L_{\mathbb A}$) gives $\theta_1\in L_{\mathbb A}$ in the shared vocabulary with $\psi_1\models\theta_1\models\neg(\psi_2\wedge\dots\wedge\psi_k)$. Now $\psi_2\models\neg(\theta_1\wedge\psi_3\wedge\dots\wedge\psi_k)$, which gives $\theta_2$, and so on. The result is a list $\theta_a$ in vocabulary $\{=\}\cup\{p_q:q\in Q_0\}$ with $\psi_a\models\theta_a$ and $\bigwedge_a\theta_a$ unsatisfiable.

*Removing the domain.* In a countably infinite structure for the vocabulary $\{=\}$ plus nullary atoms, the truth of an $L_{\mathbb A}$-formula with free variables $\bar x$ depends only on the atoms and on the equality type of $\bar x$, because the automorphism group of $(\omega,=)$ acts transitively on each equality type. Define $\theta^\circ_e$, for a subformula $\theta$ and an equality type $e$ of its variables, by recursion on subformulas:
- atoms are kept, and equalities are evaluated by $e$;
- $\bigwedge,\bigvee,\neg$ commute with $^\circ$;
- $(\exists y\,\theta)^\circ_e=\bigvee_{e'}\theta^\circ_{e'}$, over the finitely many extensions $e'$ of $e$ to $y$.

This is a $\Sigma$-recursion, so $\theta_a^\circ\in L_{\mathbb A}$. Moreover $(\omega,=,r)\models\theta_a$ iff $r\models\theta^\circ_a$. Hence $\bigwedge_a\theta_a^\circ$ is false at every record. Set $\varphi_a=\neg\theta_a^\circ$, so $\bigvee_a\varphi_a$ is a tautology.

*Correctness.* Let $B\subseteq T$ be the union of the de-copied $T$-parts of $\Theta_0$; it is $\mathbb A$-finite. Let $M\models B$ and suppose the classifier answers $a$ at $r(M)$ although $M\models\neg\gamma_a$. By downward Löwenheim–Skolem for the countable fragment $L_{\mathbb A}$ we may take $M$ countable. Interpret $U^{(a)}$ as $M$ inside $M\sqcup\omega$, and the record atoms by $r(M)$. Then $\psi_a$ holds, so $\theta_a$ holds, so $\theta_a^\circ(r(M))$ is true and $\varphi_a$ is false. That contradicts the choice of $a$. $\square$

**Corollary (Discovery Theorem 1).** For $\mathbb A=\mathrm{HF}$, Barwise compactness is ordinary compactness for c.e. theories and interpolation is Craig's theorem. Here $Q_0$ is finite and the classifier is a finite case table, so Theorem A is Discovery Theorem 1 for c.e. $T$, with its finite axiom set $B$. The general-$T$ form needs only ordinary compactness.

**Corollary A1 ($\omega$-models).** Let $T$ be c.e., $\mathbb A=L_{\omega_1^{CK}}$, and let the worlds be the $\omega$-models of $T$.
1. (1) holds iff some classifier whose formulas are propositional $L_{\omega_1^{CK}}$-formulas works. These are exactly the hyperarithmetic Borel codes on $2^{Q}$, so (1) holds iff a $\Delta^1_1$ function of the record is correct.
2. (1) is $\Pi^1_1$-complete.
3. If (1) fails, there are $\le k$ worlds with a common record such that each answer fails on one of them, and $k$ cannot be lowered.

*Proof.* Item 1 is Theorem A. A direct route is the Suslin–Kleene theorem. The sets $E_a=\{r:\exists$ world with record $r$ refuting $a\}$ are $\Sigma^1_1$ and (1) says $\bigcap_aE_a=\varnothing$. Kleene's effective separation, iterated by separating $E_1$ from $E_2\cap\dots\cap E_k$, gives $\Delta^1_1$ sets $C_a\supseteq E_a$ with empty intersection, and the classifier answers the least $a\notin C_a$.

Item 2: with finitely many answers, $\neg(1)$ reads "there are worlds $y_1,\dots,y_k$ with equal records, $y_a\models\neg\gamma_a$", which is $\Sigma^1_1$. Hardness: no questions and one answer valid iff a $\Pi^1_1$ sentence $\sigma$, as in LinearShiftSystems Thm 3c.

Item 3 follows from the same normal form. For sharpness let world $i$ validate only answer $i$, all with one record. $\square$

For comparison, over c.e. first-order theories (1) is equivalent to $V<\infty$ and is $\Sigma^0_1$-complete. Over $\omega$-models, (1) is strictly weaker than $V<\infty$ but stays at the same level, $\Pi^1_1$. Prima facie (1) has the form $\forall\exists\forall$, which is $\Pi^1_2$; finiteness of $A$ collapses it.

**Proposition A2.**
1. $V(S)<\infty$ iff for some finite $J\subseteq Q$, (1) holds with records restricted to $J$.
2. If (1) holds and $V(S)=\infty$, every finite $W\subseteq S$ has $V(W)<\infty$, yet some countable $W$ has $V(W)=\infty$.
3. Over $\omega$-models, $\{V=\infty\}$ is $\Sigma^1_1$-complete.

*Proof.* 1. A tree reading $J$ gives (1) on $J$. Conversely, (1) on $J$ makes the answer a function of $r_J$, realized by a scan of $J$.

2. Let $W$ be finite. (1) restricts to $W$. Finitely many questions separate the finitely many distinct records, so a finite tree works on $W$. Conversely, enumerate finite menus $J_0\subseteq J_1\subseteq\dots$ exhausting $Q$. By item 1 each $J_n$ has worlds $y^n_a$ ($a\in A$) sharing their $J_n$-record with $y^n_a\models\neg\gamma_a$. Put $W=\{y^n_a\}$. A finite tree reads only questions in some $J_n$, so it gives one answer on all $y^n_a$ and fails on one of them.

3. Item 2 gives the $\Sigma^1_1$ form, and Thm 3c the hardness. $\square$

So under compactness the lower witness for $V=\infty$ is finite ($k$ worlds). Past the wall it is **necessarily infinite**, and $k\cdot\aleph_0$ worlds suffice. Example (Thm 3c.1, questions "$n\in X$", answers "$X$ finite/infinite"): one infinite $X$ together with finite $X_n$ agreeing with it below $n$.

## 3. The two-certificate optimum in admissible form

**Theorem B.** Let $\Pi$ be an $\mathbb A$-presentation.
1. *(Upper certificate.)* $V(S)\le b$ iff there are a finite tree $t$ of price $\le b$ and, for each leaf $\ell$, a derivation $\pi_\ell\in\mathbb A$ of $T\vdash P_\ell\to\gamma_{a_\ell}$ in the infinitary proof system of $L_{\mathbb A}$. The proofs of an optimal tree use an $\mathbb A$-finite set $B_*\subseteq T$ of axioms, and $V(\mathrm{Mod}\,B_*)=V(S)$.
2. *(Lower certificate.)* If $Q_b$ is finite and $V(S)>b$, some $W\subseteq S$ has $V(W)>b$ and $|W|\le1+(k-1)d_b\le1+(k-1)D_b$, with $d_b,D_b$ as in Discovery Theorem 2.
3. *(Levels.)*
   - $\{V\le b\}$ and $\{V<\infty\}$ are $\Sigma_1$ on $\mathbb A$;
   - $\{V=v\}$ is the intersection of a $\Sigma_1(\mathbb A)$ set and a $\Pi_1(\mathbb A)$ set;
   - $\{V=\infty\}$ is $\Pi_1(\mathbb A)$.
4. *(Hardness.)* $\{V=0\}$ is as hard as $L_{\mathbb A}$-validity. For each $v\ge1$, $\{V=v\}$ is as hard as every difference of two such sets.

*Proof.* 1. $t$ is correct iff $T\models P_\ell\to\gamma_{a_\ell}$ for every leaf, including impossible leaves. **Barwise's completeness theorem** for countable admissible $\mathbb A$ and $\Sigma_1(\mathbb A)$ theories says that each such consequence has a derivation in $\mathbb A$ (Barwise 1975, Ch. III). A derivation in $\mathbb A$ uses an $\mathbb A$-finite set of axioms, and a finite union of $\mathbb A$-finite sets is $\mathbb A$-finite. The tree remains correct on $\mathrm{Mod}\,B_*\supseteq S$, and enlarging a class does not lower its optimum.

2. Discovery Theorem 2 is a statement about arbitrary sets of worlds and uses only the finiteness of $Q_b$ and $A$.

3. "$\pi$ is a derivation from $T$" is $\Delta_1$ on $\mathbb A$. The search over finite trees and over $\mathbb A$ is $\Sigma_1$. The other levels follow by complement and conjunction.

4. With no questions and one answer valid iff $\varphi$, $V=0$ iff $T\models\varphi$. For differences, use the construction of LinearShiftSystems Thm 3a with $L_{\mathbb A}$-sentences $\varphi,\varphi'$ in disjoint vocabularies, relativized to disjoint predicates, in place of $P,P'$. The answers are valid under $\varphi'\vee(\varphi\wedge B)$ and $\varphi'\vee(\varphi\wedge\neg B)$, and $B$ is an independent atom of price $v$. The three cases go through as there; disjointness lets a model of $\neg\varphi$ and a model of $\neg\varphi'$ be combined. $\square$

The uniform reductions here are $\Delta_1(\mathbb A)$ maps. For $\mathbb A=L_{\omega_1^{CK}}$ and sentences of second-order arithmetic they are ordinary many-one reductions, and item 4 becomes LinearShiftSystems Thm 3c.

## 4. The $\omega$-model Engine: exact price

Throughout this section $T$ is c.e., worlds are $\omega$-models, prices are computable and the sublevels $Q_b$ are finite and computably listed.

**Theorem C1.**
1. $\{(\Pi,b):V\le b\}$ is $\Sigma_1(L_{\omega_1^{CK}})$-complete. The witnesses are a finite tree and $L_{\omega_1^{CK}}$-finite infinitary proofs (§3).
2. Let $V_\alpha$ be the least price of a tree whose certificate lies in $L_\alpha$. The map $\alpha\mapsto V_\alpha$ is nonincreasing and $\Sigma_1$-definable over $L_{\omega_1^{CK}}$, and $V=V_\alpha$ from some $\alpha<\omega_1^{CK}$ on. So $V$ is upper semicomputable by $\omega_1^{CK}$-recursion, the exact analogue of Thm 3a.
3. $V\equiv_T\mathcal O$ as a function of $\Pi$, and $\{V\le b\}\equiv_1\mathcal O$.
4. With $\mathcal O$ as oracle, an optimal tree is extracted with at most $2+V+kN_V$ queries, where $N_V=\sum_{J\in\mathcal D_V}2^{|J|}$.

*Proof.* 1. This is Theorem B with the Spector–Gandy/Kreisel identification $\Pi^1_1=\Sigma_1(L_{\omega_1^{CK}})$ on $\omega$, together with Thm 3c.

2. A certificate is an element of $L_{\omega_1^{CK}}$, so it appears at a countable stage below $\omega_1^{CK}$.

3. "$V<\infty$" and "$V\le b$" are $\Pi^1_1$, hence many-one reducible to $\mathcal O$. Ask "$V<\infty$?" and then "$V\le b$?" for $b=0,1,\dots$. Conversely, $\{V=0\}$ is $\Pi^1_1$-complete. Myhill's theorem upgrades $m$-completeness to 1-completeness for these cylinders.

4. Use 1 query for "$V<\infty$" and then $V+1$ queries to find $V$. Run the dynamic program (5) of Discovery Theorem 3 with $U=V$. Each test (4), "every $\omega$-model of $T$ satisfying $P_p$ satisfies $\gamma_a$", is $\Pi^1_1$, one $\mathcal O$-query, and at most $kN_V$ tests are made (Discovery §4). $\square$

**Theorem C2 (lower certificates and their exact location).**
1. If $V>b$, a lower certificate $W$ as in Theorem B.2 exists whose worlds are coded by a real $X$ with $X\le_T\mathcal O$ and $\omega_1^X=\omega_1^{CK}$. Hence $W\in L_{\omega_1^{CK}+1}$. The same holds for the countable witness of Prop. A2 and for the $k$ worlds of Cor. A1.3.
2. There is an instance with $V=1$ such that no lower certificate for $b=0$ lies in $L_{\omega_1^{CK}}$.

*Proof.* 1. Code an $\omega$-model with its full satisfaction relation. "$X$ codes $N$ $\omega$-models of $T$ on which every reduced tree of price $\le b$ fails somewhere" is arithmetical in $X$, so these codes form a nonempty $\Sigma^1_1$ class. The **Gandy basis theorem** (Gandy 1960) gives a member with $X\le_T\mathcal O$ and $\omega_1^X=\omega_1^{CK}$. Sets recursive in $\mathcal O$ are first-order definable over $L_{\omega_1^{CK}}$, because $\mathcal O$ is $\Sigma_1$ there and number quantifiers are bounded.

2. Let $\mathcal K$ be **Kleene's** recursive tree with a path but no hyperarithmetic path, and let $\sigma$ be the false $\Pi^1_1$ sentence "$\mathcal K$ has no path". Take $T=\mathrm{ACA}_0$, one independent atom $B$ of price 1, and answers valid under $\sigma\vee B$ and $\sigma\vee\neg B$. Asking $B$ works, and $V\neq0$ because an $\omega$-model containing a path refutes $\sigma$, with $B$ free. Any $W$ with $V(W)>0$ must contain a world refuting $\sigma$. Such a world contains a path through $\mathcal K$, a non-hyperarithmetic set, while $L_{\omega_1^{CK}}\cap\mathcal P(\omega)=\mathrm{HYP}$. $\square$

So the full optimum certificate costs **one level past the admissible**: the upper half in $L_{\omega_1^{CK}}$, the lower half in $L_{\omega_1^{CK}+1}$ and not lower.

**Proposition C5 (the dictionary).**
- For $\mathbb A=\mathrm{HF}$ and c.e. $T$, the lower worlds can be taken low ($X'\le_T0'$), hence in $L_{\omega+1}$. The reason is that the complete extensions of the c.e. theory "$N$ disjoint copies of $T$, each tree of price $\le b$ failing in one" form a $\Pi^0_1$ class, which has a low member by the Jockusch–Soare low basis theorem, and the Henkin model is computable from it.
- More generally, let $\mathbb A=L_\alpha$ be countable admissible with $\Sigma_1$-projectum $\omega$. A consistent $\Sigma_1(L_\alpha)$ theory has a model in $L_{\alpha+1}$. Run the Henkin construction for $L_{\mathbb A}$ (Barwise's model existence theorem) along a $\Sigma_1(L_\alpha)$ enumeration of $L_{\mathbb A}$ in type $\omega$. Each step asks a $\Pi_1(L_\alpha)$ consistency question, and $\omega$-recursion over first-order-definable steps is first-order definable over $L_\alpha$.

Hence the pattern **upper $\in L_{o(\mathbb A)}$, lower $\in L_{o(\mathbb A)+1}$** holds uniformly, with $0'\leftrightarrow\mathcal O$ and low basis $\leftrightarrow$ Gandy basis.

**Theorem C3 (search bounds).** For a presentation and a budget $b$, let $S^b_\Pi$ be the recursive tree, uniform in $(\Pi,b)$, whose paths code a tuple of countermodels, one for each reduced tree of price $\le b$. These trees are finitely many. Their satisfaction relations are coded with them, via the Kleene normal form of the $\Sigma^1_1$ condition. Then $S^b_\Pi$ is well-founded iff $V\le b$. Define the **certificate ordinal** $\kappa_b(\Pi)=\operatorname{rank}S^b_\Pi$.
1. $\kappa_b(\Pi)<\omega_1^{CK}$ whenever $V\le b$, and $\kappa_b$ is unbounded below $\omega_1^{CK}$ on $\{V\le b\}$.
2. (*$\Sigma^1_1$-bounding.*) Every $\Sigma^1_1$ family $F\subseteq\{V\le b\}$ has $\sup_F\kappa_b<\omega_1^{CK}$.
3. For each recursive $\alpha$, $\{\Pi:\kappa_b(\Pi)<\alpha\}$ is $\Delta^1_1$. These hyperarithmetic layers exhaust the $\Pi^1_1$-complete set.

*Proof.* Recursive well-founded trees have rank $<\omega_1^{CK}$. Item 2 is Spector's $\Sigma^1_1$-boundedness theorem applied to the $\Sigma^1_1$ set of indices $\{S^b_\Pi:\Pi\in F\}$. Item 3 is the classical uniform hyperarithmeticity of "rank $<\alpha$" for recursive $\alpha$. Unboundedness follows from item 3: a bound $\alpha<\omega_1^{CK}$ would make the $\Pi^1_1$-complete set $\Delta^1_1$. $\square$

The canonical search tree, read as a cut-free $\omega$-proof, is the $L_{\omega_1^{CK}}$-finite certificate of §3. So $\kappa_b$ is the explicit search bound: each instance is settled by stage $\kappa_b$, no stage below $\omega_1^{CK}$ settles all instances, and any $\Sigma^1_1$ family is settled uniformly.

**Theorem C4 (no hyperarithmetic price bound).**
1. For every $\Pi^1_1$ relation $R(e,n)$ there are uniformly computable $\omega$-model presentations $\Pi_e$ with $V(\Pi_e)=1+\min\{n:R(e,n)\}$, and $V(\Pi_e)=\infty$ if there is no such $n$.
2. No hyperarithmetic $g$ satisfies $V(\Pi)\le g(\Pi)$ for all solvable $\Pi$, although $V$ itself is $\mathcal O$-computable.

*Proof.* 1. Write $R(e,n)$ as a uniformly computable $\Pi^1_1$ sentence $\sigma_n$ (for fixed $e$). Let $T=\mathrm{ACA}_0+\{\sigma_n\to(Z\leftrightarrow B_n):n\in\omega\}$, with fresh atoms $Z,B_n$, questions $B_n$ at price $n+1$, and two answers "$Z$", "$\neg Z$". Let $n^*$ be least with $\sigma_{n^*}$ true. A true $\Pi^1_1$ sentence holds in every $\omega$-model, so $Z\leftrightarrow B_{n^*}$ holds throughout and asking $B_{n^*}$ costs $n^*+1$.

   A tree of price $\le n^*$ asks only $B_m$ with $m<n^*$. Take an $\omega$-model of $\mathrm{ACA}_0$ generated by counterexamples to $\sigma_0,\dots,\sigma_{n^*-1}$. Since these are arithmetical, they remain counterexamples, so those axioms impose nothing. Fix the $B_m$ ($m<n^*$), put $B_m=Z$ for $m\ge n^*$, and let $Z$ vary. The two resulting worlds look the same to the tree and need different answers. If no $\sigma_n$ is true, a tree reading up to $B_N$ fails in a model refuting $\sigma_0,\dots,\sigma_N$.

2. Let $R(\langle a,i\rangle,n)$ hold iff $a\in\mathcal O$, $\Phi_i^{H_a}(\langle a,i\rangle)\downarrow$ and $n>\Phi_i^{H_a}(\langle a,i\rangle)$. This is $\Pi^1_1$: given $a\in\mathcal O$, "$\Phi^{H_a}_i(x)=m$" can be written universally over all hierarchies along $a$. Every hyperarithmetic $g$ is $\Phi_i^{H_a}$ for some $a\in\mathcal O$ and $i$ (Kleene–Spector). At $e=\langle a,i\rangle$, $V(\Pi_e)=g(e)+2$, which is finite and exceeds $g(e)$. $\square$

This is the analogue of Discovery barrier 3, with halting time replaced by hyperarithmetic domination. The exact bound is $\mathcal O$-computable and no lower.

## 5. Ranks of admissible classifiers

Let the records live in $2^\omega$. For a correct classifier, its **rank** is the least $\xi$ such that all its answer regions are boldface $\Delta^0_{\xi+1}$ (rank $0$ means clopen).

**Theorem D.** For $\omega$-model presentations satisfying (1):
1. Some correct classifier has a hyperarithmetic code, hence rank $<\omega_1^{CK}$.
2. $V<\infty$ iff some correct classifier is clopen (rank 0).
3. For $k=2$ and $\Gamma\in\{\Sigma^0_\xi,\Pi^0_\xi\}$: if some correct classifier has its answer-1 region in boldface $\Gamma$, then one has a $\Gamma$ code that is $\Delta^1_1$.
4. Every $\xi<\omega_1^{CK}$ occurs.
5. The Engine over algebraic extensions of $\mathbb Q$ with root questions (LinearShiftSystems Thm 4) always has a correct classifier with a recursive $\Sigma^0_1$ code. Its optimum is finite iff that classifier can be made clopen.

*Proof.* 1. This is Cor. A1. Hyperarithmetic Borel codes have rank $<\omega_1^{CK}$.

2. A clopen subset of $2^\omega$ depends on finitely many coordinates, so Prop. A2.1 applies.

3. The answer-1 region $C$ must satisfy $E_2\subseteq C\subseteq\neg E_1$, with $E_1,E_2$ disjoint $\Sigma^1_1$ sets. **Louveau's separation theorem** (Trans. AMS 260, 1980) says that if a boldface $\Gamma$ separator exists, then one exists with a $\Delta^1_1$ $\Gamma$-code.

4. Take $T=\mathrm{ATR}_0$, questions "$n\in X$", and answers "$X\in C$" and "$X\notin C$", where $C$ has a recursive Borel code and is $\Sigma^0_\xi$ but not $\Pi^0_\xi$. In $\omega$-models of $\mathrm{ATR}_0$ the evaluation of a recursive Borel code along its truly well-founded tree exists and is correct, so validity is absolute. Every $X$ lies in some countable $\omega$-model of $\mathrm{ATR}_0$, for instance a countable elementary submodel of $(\omega,\mathcal P(\omega))$ containing $X$. The answer-1 region is therefore forced to be exactly $C$.

5. $\Sigma$ is solvable in $K$ iff some irreducible $f$ with a root in $K$ has $\Sigma$ solvable in $\mathbb Q[x]/(f)$. So the region is the recursive union $\bigvee_{(f,\text{solution})}p_f$. The rest is LinearShiftSystems Thm 4.2. $\square$

So the algebraic-field Engine sits on the first rung above the finite Engine: open and recursive. The $\omega$-model Engine climbs the whole Borel hierarchy below $\omega_1^{CK}$ and no further.

## 6. Higher admissibles

**Theorem E.**
1. Theorems A and B hold verbatim for every countable admissible $L_\alpha$, and for every countable admissible set.
2. *(Relativization.)* For a real $Y$, consider presentations computable in $Y$, or c.e. $T$ with a set constant axiomatized as $Y$, over $\omega$-models. Then $V\le b$ is $\Sigma_1(L_{\omega_1^Y}[Y])$-complete, that is, $\Pi^1_1(Y)$-complete. Upper certificates lie in $L_{\omega_1^Y}[Y]$. Lower worlds can be taken $\le_T\mathcal O^Y$ with $\omega_1^{X\oplus Y}=\omega_1^Y$, and $V\equiv_T\mathcal O^Y$.
3. *(Tower.)* Put $\mathcal O^{(0)}=\varnothing$ and $\mathcal O^{(n+1)}=\mathcal O^{\mathcal O^{(n)}}$. Then $\omega_1^{\mathcal O^{(n)}}=\omega_{n+1}^{CK}$, the $(n+1)$-st admissible ordinal above $\omega$. So $\mathcal O^{(n)}$-presentations have their wall exactly at $\Sigma_1(L_{\omega_{n+1}^{CK}})$, with price $\mathcal O^{(n+1)}$.

*Proof.* Items 1 and 2: Barwise compactness, completeness and interpolation, and the Gandy basis theorem all relativize.

Item 3 (CLASSICAL; Sacks, *Higher Recursion Theory*): if $Y\in L_\beta$ with $\beta$ admissible, then $L_\beta[Y]=L_\beta$ is $Y$-admissible, so $\omega_1^Y\le\beta$. Moreover $\mathcal O^{(n+1)}$ is $\Sigma_1$ over $L_{\omega_{n+1}^{CK}}$, hence lies in $L_{\omega_{n+1}^{CK}+1}$. Induct on $n$. $\square$

The Engine-internal reading is as follows. A presentation whose bits or validity predicates are $L_{\omega_{n+1}^{CK}}$-sentences is an $L_{\omega_{n+1}^{CK}}$-presentation, and Theorems A and B place it at that admissible. A $\Pi^1_1$ axiom set does not raise the level: "$M\models T$" contributes $\exists\varphi\,(\varphi\in T\wedge M\not\models\varphi)$ inside a universal set quantifier, which is still $\Pi^1_1$. A $\Sigma^1_1$ axiom set jumps outside the admissible tower, to $\Pi^1_2$.

At a limit $\omega_\lambda^{CK}$, for instance $\lambda=\omega$, the ordinal is not admissible: $n\mapsto\omega_n^{CK}$ is $\Sigma_1$ and cofinal. Barwise compactness is then unavailable. We do not settle the level there (open question 2).

## Earlier packages affected

- **UniversalEngineDiscovery.** Theorem 1 becomes the case $\mathbb A=\mathrm{HF}$ of Theorem A, and Theorem 2 holds unchanged for arbitrary worlds (Theorem B.2). The §1 caveat "restricting to a single intended structure would require a separate compactness argument" is now answered: the separate argument is Barwise compactness, at price $\mathcal O$. Barrier 3 has the exact analogue C4.
- **LinearShiftSystemsOverTheIntegersAreDecidable.** Theorem 3c gains the following:
  - (1) is $\Pi^1_1$-complete and equivalent to a hyperarithmetic classifier;
  - certificates in $L_{\omega_1^{CK}}$ above and $L_{\omega_1^{CK}+1}$ below, both sharp;
  - $V\equiv_T\mathcal O$;
  - the extraction bound $2+V+kN_V$.

  The algebraic-field Engine (Theorem 4) sits at rank $\Sigma^0_1$ (Theorem D.5).
- **WitnessEffectivityLadderForAnalyticHilbertTenth** and **GrowthRungsGenericIdealsAndComputableGrowthForAnalyticHilbertTenth.** The same split appears in the Engine: hyperarithmetic upper certificates go with $\Pi^1_1$, and Gandy-basis lower certificates go with $\Sigma^1_1$.

## Open questions

1. Rank-optimal $\mathbb A$-finite classifiers for $k\ge3$ answers (Theorem D.3 is for $k=2$). A decision list does not obviously inherit Louveau optimality.
2. The level of the Engine over $L_{\omega_\lambda^{CK}}$-presentations at non-admissible limits.
3. Lower certificates in $L_{\alpha+1}$ for admissible $\alpha$ whose $\Sigma_1$-projectum exceeds $\omega$.
4. A price theory for infinitary adaptive strategies, with ordinal-valued prices, under which (1) itself becomes a finite-price condition.
5. The exact level of "$V<\infty$" for the algebraic-field Engine. It is $\Sigma^0_2$ by LinearShiftSystems Thm 4 and open there.

## Credits

- J. Barwise, *Admissible Sets and Structures* (1975): Barwise compactness, completeness, interpolation and model existence for countable admissible fragments.
- E. G. K. Lopez-Escobar (1965): interpolation for $L_{\omega_1\omega}$.
- S. C. Kleene: the hierarchy $\mathcal O$, effective separation, the Suslin–Kleene theorem, and the tree with paths but no hyperarithmetic path.
- R. O. Gandy (1960): basis theorem.
- C. Spector: $\Sigma^1_1$-boundedness, and the identification $\Delta^1_1=$ HYP with Kleene.
- G. Kreisel and G. E. Sacks: $\Pi^1_1=\Sigma_1(L_{\omega_1^{CK}})$; Sacks, *Higher Recursion Theory* (1990).
- A. Louveau, "A separation theorem for $\Sigma^1_1$ sets", Trans. AMS 260 (1980).
- C. Jockusch and R. Soare: low basis theorem.
- J. Myhill: isomorphism theorem.
- S. Simpson, *Subsystems of Second Order Arithmetic*: $\mathrm{ACA}_0$, $\mathrm{ATR}_0$.

The Engine contract and its finite theorems come from UniversalEngineDiscovery, and the exact levels from LinearShiftSystemsOverTheIntegersAreDecidable. The Engine-specific statements here are new as far as a December 2026 web search shows (Theorems A, B, C1–C5, D and E as applied to the Engine). Their logical ingredients are classical and credited above.

Authored by AI; not verified by humans.
