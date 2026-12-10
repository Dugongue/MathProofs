# The Functorial Sandwich and Stalk-Collapse Law: Sheaf, Spectral, and Non-Archimedean Unification of Interval Undecidability vs. Colimit Decidability

> **Status & Tagging Convention.** Every theorem and proposition below is explicitly tagged **`[UNCONDITIONAL]`** (proved in full herein, modulo explicitly named classical theorems and companion-paper results) or **`[CONDITIONAL]`** (none required for the main theorems). A dedicated **Self-Audit & Kill Log** (Section 5) records every draft claim that was broken and repaired during verification.

---

## 1. Executive Overview: The Single Hidden Mechanism

Across the decidability frontier for Hilbert's tenth problem $\mathrm{H10}(R; \mathbf{c})$ and noncommutative polynomial equation problems $\mathrm{Eq}(R; \mathbf{c})$, two seemingly opposite structural laws govern the landscape:

1. **Interval Fusion (Sandwich Propagation):** Undecidability fuses entire intervals of rings $[R_{\min}, R_{\max}]$:
   - Complex analysis: $[\mathbb{Q}[z_1, z_2],\, C(D_1, \mathbb{C})]$ ($D_1 \subset \mathbb{C}^2$);
   - Real geometry: $[\mathcal{N}(\mathbb{R}^N)|_X,\, C(X, \mathbb{R})]$ ($\dim X \ge 2$);
   - Operator algebras: $[\mathbb{Q}[G],\, C^*(G)]$ ($\operatorname{rank}(G) \ge 4$) and $[\mathbb{Q}[T_1, T_2],\, \mathcal{B}(\mathcal{H})]$;
   - Non-Archimedean rigid geometry: Tate algebras $K\langle z_1, \dots, z_m\rangle$ over $p$-adic fields $K$.
2. **Direct-Limit & Zero-Dimensional Collapse:** Passing to a filtered colimit or relaxing continuity to a totally disconnected spectrum shatters undecidability back to decidability:
   - Arithmetic: $\varinjlim_K \mathcal{O}_K = \overline{\mathbb{Z}}$ (Rumely);
   - Complex analysis: $\varinjlim_{r \downarrow 0} \mathcal{O}(D_r) = \mathbb{C}\{z_1, z_2\}$;
   - Operator algebras: $C(\overline{D_1}, \mathbb{C}) \hookrightarrow L^\infty(D_1, \mu; \mathbb{C}) \cong C(X_{D_1}, \mathbb{C})$ (hyperstonean spectrum);
   - Non-Archimedean analysis: $K\langle z\rangle \hookrightarrow C(\mathcal{O}_K, K)$ (e.g., $\mathbb{Q}_p\langle z\rangle$ undecidable vs. $C(\mathbb{Z}_p, \mathbb{Q}_p)$ decidable).

### The Unifying Sheaf / Spectral Principle

Every ring $R$ above is the ring of **global sections** $\Gamma(X, \mathcal{O}_X)$ of a sheaf of rings $\mathcal{O}_X$ on a topological space or site $X$ (or a positive-existentially definable subquotient thereof). A finite system of polynomial equations $S(\mathbf{u}; \mathbf{c}) = 0$ over $\mathbb{Z}[\mathbf{c}]$ defines a **solution sheaf** $\mathcal{F}_S$ on $X$:
$$\mathcal{F}_S(U) := \big\{\mathbf{u} \in \mathcal{O}_X(U)^m : S(\mathbf{u}; \mathbf{c}|_U) = 0\big\},$$
and solvability of $S$ in $R$ is precisely the nonemptiness of its global sections $\Gamma(X, \mathcal{F}_S) \neq \emptyset$.

The single mechanism separating **interval fusion** from **colimit/spectral collapse** is the competition between **local triviality** and **global gluing obstruction**:

- **Fusion (Sandwich Propagation)** occurs whenever a computable family $G \mapsto S_G$ carries a **rigid global obstruction** (homotopy, Picard/cohomological monodromy, or a connected Berkovich Type-II Gauss valuation) that makes $\Gamma(X_{\max}, \mathcal{F}_{S_G}) = \emptyset$ for $G \notin A$ while $\Gamma(X_{\min}, \mathcal{F}_{S_G}) \neq \emptyset$ for $G \in A$. Any functorial morphism $R_{\min} \to D(R)/{\sim} \to R_{\max}$ (where $D(R)/{\sim}$ is a $\exists^+$-definable subquotient of $R$) pushes forward algebraic sections and pulls back global obstructions.
- **Collapse (Stone-Space & Colimit Shattering)** occurs whenever the underlying spectrum $X$ is **zero-dimensional (a compact Stone space)**—so every open cover refines to a pairwise-disjoint clopen partition with **zero overlaps and zero cocycle obstruction**, forcing global solvability to equal stalkwise solvability—or whenever a filtered colimit **breaks every uniform sandwich target** and lands in a Henselian/Artin-approximation stalk or a Stone-space sheaf of stalks with uniformly effective approximation into a decidable base theory.

### Summary of Main Results

| Result | Statement | Tag |
|---|---|---|
| **Theorem A.1** | Abstract Functorial $\exists^+$-Subquotient Sandwich Theorem (all algebraic signatures, commutative or noncommutative) | `[UNCONDITIONAL]` |
| **Proposition A.2** | Ringed-Space Solution-Sheaf Obstruction Criterion | `[UNCONDITIONAL]` |
| **Theorem A.3** | **Stone-Space Stalk-to-Global Collapse Law**: for *every* sheaf of rings $\mathcal{O}_X$ on a compact Stone space $X$, global solvability $\iff$ stalkwise solvability | `[UNCONDITIONAL]` |
| **Theorem B.1** | **Colimit Persistence vs. Colimit Collapse Dichotomy** + Quantitative Uncomputable Escape-Stage Obstruction | `[UNCONDITIONAL]` |
| **Theorem C.1** | **Non-Archimedean Berkovich-vs-Stone Dichotomy**: (1) $C(X, K)$ decidable for compact definable $\dim X \le 1$ (including $C(\mathbb{Z}_p, \mathbb{Q}_p)$); (2) **locally analytic functions** $\mathrm{LA}(\mathcal{O}_K^n, K) = \varinjlim_r R_r$ decidable for **all** $n \ge 1$ while every stage $R_r$ is $\Sigma^0_1$-hard; (3) **Monsky–Washnitzer dagger algebras** $K\langle z_1, \dots, z_m\rangle^\dagger$ and Henselian-ball sandwiches $\Sigma^0_1$-hard | `[UNCONDITIONAL]` |
| **Theorem C.2** | **Sobolev, Hölder, Gevrey & Ultradifferentiable Sandwiches**: $\Sigma^0_1$-hardness for supercritical $W^{s,p}$ ($sp > d$), $C^{k,\alpha}$, Gevrey $G^{\{s\}}, G^{(s)}$, Beurling/Roumieu $\mathcal{E}^{(M_p)}, \mathcal{E}^{\{M_p\}}$, and Besov algebras | `[UNCONDITIONAL]` |
| **Theorem C.3** | **Simple Nuclear $C^*$-Algebras & Rank-2 $*$-Equations**: $\Sigma^0_1$-hardness of $\mathrm{Eq}$ for topologically free crossed products $C(\mathbb{T}^4) \rtimes_{r,\alpha} \Gamma$ and $A_{\theta_1} \otimes A_{\theta_2} \otimes A_{\theta_3} \otimes A_{\theta_4}$; $\Sigma^0_1$-hardness of $\mathrm{Eq}^*$ for $A_{\theta_1} \otimes A_{\theta_2}$, $C(\mathbb{T}^2) \rtimes_\alpha \mathbb{Z}$, and $\ell^1(\Gamma) \subseteq \mathcal{A} \subseteq C^*(\Gamma)$ for groups with rank-2 abelianized commuting pairs (e.g., discrete Heisenberg $H_5(\mathbb{Z})$) | `[UNCONDITIONAL]` |

---

## 2. Part A: The Abstract Functorial Sandwich Theorem and Stone-Space Gluing Collapse

Let $\mathcal{L}$ be any finite algebraic signature (e.g., commutative unital rings, noncommutative unital rings, unital $*$-rings, differential rings $(R, \partial)$, or semirings). For an $\mathcal{L}$-structure $R$ and a finite tuple $\mathbf{c} = (c_1, \dots, c_r) \in R^r$, let $\mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c})$ denote the decision problem for solvability in $R$ of finite conjunctions of atomic $\mathcal{L}(\mathbf{c})$-equations (i.e., positive-existential $\mathcal{L}(\mathbf{c})$-sentences $\exists \mathbf{x}\, \bigwedge_{j=1}^k t_j(\mathbf{x}; \mathbf{c}) = s_j(\mathbf{x}; \mathbf{c})$). For commutative rings this is $\mathrm{H10}(R; \mathbf{c})$; for noncommutative rings it is $\mathrm{Eq}(R; \mathbf{c})$; for $*$-rings it is $\mathrm{Eq}^*(R; \mathbf{c})$.

### Definition 2.1 ($\exists^+$-Definable Subquotient and Sandwich Rigidity)

1. An **$\exists^+$-definable subquotient** of $(R; \mathbf{c})$ of arity $d \ge 1$ consists of:
   - a nonempty $\mathcal{L}$-substructure $D \subseteq R^d$ defined by a positive-existential $\mathcal{L}(\mathbf{c})$-formula $\alpha(\mathbf{x})$ (a finite disjunction is not even needed; a single $\exists \mathbf{y}\, \Phi_D(\mathbf{x}, \mathbf{y}; \mathbf{c})$ suffices), and
   - an $\mathcal{L}$-congruence $\sim$ on $D$ defined by a positive-existential $\mathcal{L}(\mathbf{c})$-formula $\beta(\mathbf{x}, \mathbf{x}') \equiv \exists \mathbf{z}\, \Phi_\sim(\mathbf{x}, \mathbf{x}', \mathbf{z}; \mathbf{c})$.
   (For rings, a congruence $\sim$ on a subring $D \subseteq R$ is equivalently a two-sided ideal $I \trianglelefteq D$ defined by $\exists \mathbf{z}\, \Phi_I(x, \mathbf{z}; \mathbf{c})$, with $x \sim x' \iff x - x' \in I$.)
   We equip $Q := D / {\sim}$ with the induced $\mathcal{L}$-structure and distinguished constants $\bar{\mathbf{c}}$ (assuming each $c_i$ is represented by a tuple in $D$, or more generally taking any finite tuple $\mathbf{d}$ of elements of $Q$ whose representatives in $D$ are $\mathcal{L}(\mathbf{c})$-terms).

2. Given two pointed $\mathcal{L}$-structures $(R_{\min}; \mathbf{c}_{\min})$ and $(R_{\max}; \mathbf{c}_{\max})$ and a set $A \subseteq \mathbb{N}$, a computable map $G \mapsto S_G$ sending $G \in \mathbb{N}$ to a finite system of atomic $\mathcal{L}(\mathbf{c})$-equations is **$(R_{\min}, R_{\max})$-rigid for $A$** if:
   - *(Completeness in $R_{\min}$)* $G \in A \implies R_{\min} \models \exists \mathbf{u}\, S_G(\mathbf{u}; \mathbf{c}_{\min})$;
   - *(Soundness in $R_{\max}$)* $R_{\max} \models \exists \mathbf{u}\, S_G(\mathbf{u}; \mathbf{c}_{\max}) \implies G \in A$.

### Theorem A.1 (Abstract Functorial $\exists^+$-Subquotient Sandwich Theorem) `[UNCONDITIONAL]`

Let $\mathcal{L}$ be a finite algebraic signature, let $(R_{\min}; \mathbf{c}_{\min})$ and $(R_{\max}; \mathbf{c}_{\max})$ admit an $(R_{\min}, R_{\max})$-rigid family $G \mapsto S_G$ for a set $A \subseteq \mathbb{N}$. Let $(R; \mathbf{c})$ be any pointed $\mathcal{L}$-structure admitting an $\exists^+$-definable subquotient $Q = D/{\sim}$ (with term-represented constants $\mathbf{d}$) and $\mathcal{L}$-homomorphisms
$$(R_{\min}; \mathbf{c}_{\min}) \xrightarrow{\;\iota\;} (Q; \mathbf{d}) \xrightarrow{\;\pi\;} (R_{\max}; \mathbf{c}_{\max})$$
such that $\iota(\mathbf{c}_{\min}) = \mathbf{d}$ and $\pi(\mathbf{d}) = \mathbf{c}_{\max}$. Then:
$$A \;\le_{\mathrm{m}}\; \mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c}).$$
In particular, whenever $A$ is $\Sigma^0_1$-hard (e.g., $A = \mathrm{H10}(\mathbb{Z})$ or the word problem of a finitely presented group), $\mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c})$ is **undecidable and $\Sigma^0_1$-hard**.

**Proof.**
Because positive-existential $\mathcal{L}$-sentences are preserved upward under $\mathcal{L}$-homomorphisms, the chain $\iota \colon R_{\min} \to Q$ and $\pi \colon Q \to R_{\max}$ gives for every $G \in \mathbb{N}$:
$$G \in A \implies R_{\min} \models \exists \mathbf{u}\, S_G(\mathbf{u}; \mathbf{c}_{\min}) \implies Q \models \exists \mathbf{u}\, S_G(\mathbf{u}; \mathbf{d}) \implies R_{\max} \models \exists \mathbf{u}\, S_G(\mathbf{u}; \mathbf{c}_{\max}) \implies G \in A.$$
Hence $G \in A \iff Q \models \exists \mathbf{u}\, S_G(\mathbf{u}; \mathbf{d})$.

It remains to give a computable many-one reduction $\mathrm{Eq}_{\mathcal{L}}(Q; \mathbf{d}) \le_{\mathrm{m}} \mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c})$. Let $S(\mathbf{u}; \mathbf{d})$ be a finite system of atomic equations $t_j(u_1, \dots, u_m; \mathbf{d}) = s_j(u_1, \dots, u_m; \mathbf{d})$ ($1 \le j \le k$). Replace each unknown $u_i$ by a $d$-tuple of unknowns $\mathbf{x}_i = (x_{i,1}, \dots, x_{i,d})$ in $R$, replace each constant $d_\ell$ by its representing $\mathcal{L}(\mathbf{c})$-term $\tau_\ell(\mathbf{c}) \in D \subseteq R^d$, and form the system $\widetilde{S}$ in $R$ consisting of:
1. membership in $D$: $\Phi_D(\mathbf{x}_i, \mathbf{y}_i; \mathbf{c})$ for each $1 \le i \le m$ (with fresh tuples $\mathbf{y}_i$);
2. congruence for each equation: $\Phi_\sim\big(t_j(\mathbf{x}_1, \dots, \mathbf{x}_m; \boldsymbol{\tau}(\mathbf{c})),\, s_j(\mathbf{x}_1, \dots, \mathbf{x}_m; \boldsymbol{\tau}(\mathbf{c})),\, \mathbf{z}_j;\, \mathbf{c}\big)$ for each $1 \le j \le k$ (with fresh tuples $\mathbf{z}_j$).

Because $D$ is an $\mathcal{L}$-substructure of $R^d$ and $\sim$ is an $\mathcal{L}$-congruence on $D$, term evaluation commutes with the quotient map $D \twoheadrightarrow Q = D/{\sim}$. Therefore $(\mathbf{x}_1, \dots, \mathbf{x}_m, \mathbf{y}, \mathbf{z})$ solves $\widetilde{S}$ in $R$ if and only if each $\mathbf{x}_i \in D$ and the cosets $([\mathbf{x}_1], \dots, [\mathbf{x}_m]) \in Q^m$ solve $S$ in $Q$. Since $\alpha, \beta, \boldsymbol{\tau}$ are fixed, the map $G \mapsto \widetilde{S}_G$ is computable and reduces $A$ to $\mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c})$. $\blacksquare$

> **Unification Scope of Theorem A.1.** Theorem A.1 subsumes in a single 10-line argument:
> - all **commutative function-ring sandwiches** ($D = R, I = \{0\}$);
> - **matrix-algebra transfer** $M_k(R)$ ($D = \{E_{11}, S\}' = R \cdot I_k$, $I = \{0\}$);
> - **simple reduced group $C^*$-algebra centralizer sandwiches** $C^*_r(\mathbb{Z}^4 * \Gamma_0)$ ($D = \{\lambda_{a_1}, \dots, \lambda_{a_4}\}' = C^*_r(\mathbb{Z}^4)$, $I = \{0\}$);
> - **$\mathcal{B}(\mathcal{H})$ and properly infinite factor sandwiches** ($D = \{T_1, T_2\}' = H^\infty(\mathbb{D}^2)$, $I = \{0\}$);
> - **non-Archimedean affinoid / Tate / Henselian-ball sandwiches** ($D = \mathcal{A}^\circ$, $I = \mathcal{A}^{\circ\circ}$, $Q = \widetilde{\mathcal{A}}$);
> - **simple nuclear $C^*$-algebras and crossed products** (Theorem C.3 below).

---

### Proposition A.2 (Sheaf-Theoretic Solution-Obstruction Criterion) `[UNCONDITIONAL]`

Let $(X_{\max}, \mathcal{O}_{X_{\max}}) \xrightarrow{\;f\;} (X, \mathcal{O}_X) \xrightarrow{\;g\;} (X_{\min}, \mathcal{O}_{X_{\min}})$ be morphisms of ringed spaces (or ringed sites), with global sections $R_{\min} = \Gamma(X_{\min}, \mathcal{O}_{X_{\min}})$, $R = \Gamma(X, \mathcal{O}_X)$, and $R_{\max} = \Gamma(X_{\max}, \mathcal{O}_{X_{\max}})$, and distinguished global sections $\mathbf{c}_{\min} \in R_{\min}^r$ pulling back to $\mathbf{c} = g^\#(\mathbf{c}_{\min}) \in R^r$ and $\mathbf{c}_{\max} = f^\#(\mathbf{c}) \in R_{\max}^r$. Suppose $G \mapsto S_G$ is a computable family of finite polynomial systems whose solution sheaves $\mathcal{F}_{S_G}$ satisfy:
1. $G \in A \implies \Gamma(X_{\min}, \mathcal{F}_{S_G}) \neq \emptyset$;
2. $G \notin A \implies \Gamma(X_{\max}, \mathcal{F}_{S_G}) = \emptyset$.

Then $A \le_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$.

**Proof.** Global sections $\Gamma(-, \mathcal{O}_-)$ is a contravariant functor from ringed spaces to commutative unital rings, yielding ring homomorphisms $R_{\min} \xrightarrow{g^\#} R \xrightarrow{f^\#} R_{\max}$ preserving the distinguished constants, and $\Gamma(Y, \mathcal{F}_{S_G}) = \mathrm{Sol}_{S_G}(\Gamma(Y, \mathcal{O}_Y))$. Apply Theorem A.1 with $D = R$ and $I = \{0\}$. $\blacksquare$

---

### Theorem A.3 (The Stone-Space Stalk-to-Global Collapse Law) `[UNCONDITIONAL]`

Let $X$ be any **compact, Hausdorff, totally disconnected topological space** (a **Stone space**), and let $\mathcal{O}_X$ be **any** sheaf of (not necessarily commutative) unital rings on $X$ with global sections $R := \Gamma(X, \mathcal{O}_X)$ and stalks $\mathcal{O}_{X, x} = \varinjlim_{U \ni x} \mathcal{O}_X(U)$ ($x \in X$). For every finite system of polynomial equations $S(\mathbf{u}; \mathbf{c}) = 0$ with parameters $\mathbf{c} \in R^r$:
$$S(\mathbf{u}; \mathbf{c}) = 0 \text{ has a global solution in } R = \Gamma(X, \mathcal{O}_X) \quad\Longleftrightarrow\quad \forall x \in X,\; S(\mathbf{u}; \mathbf{c}_x) = 0 \text{ has a solution in the stalk } \mathcal{O}_{X, x}.$$
Equivalently, $\mathrm{Eq}(\Gamma(X, \mathcal{O}_X); \mathbf{c}) = \bigcap_{x \in X} \mathrm{Eq}(\mathcal{O}_{X, x}; \mathbf{c}_x)$. In particular, **every** locally solvable topological/cohomological obstruction vanishes identically on any Stone space.

**Proof.**
($\Rightarrow$) Restricting a global solution $\mathbf{u} \in R^m$ to the stalk at $x \in X$ via the canonical ring homomorphism $R \to \mathcal{O}_{X, x}$ gives a solution $\mathbf{u}_x \in \mathcal{O}_{X, x}^m$ of $S(\mathbf{u}; \mathbf{c}_x) = 0$.

($\Leftarrow$) Suppose that for every $x \in X$, there exists a stalk solution $\mathbf{u}^{(x)} \in \mathcal{O}_{X, x}^m$ of $S(\mathbf{u}; \mathbf{c}_x) = 0$. Because $S$ has only finitely many equations and finitely many unknowns $u_1, \dots, u_m$, and $\mathcal{O}_{X, x} = \varinjlim_{U \ni x} \mathcal{O}_X(U)$ is a filtered colimit, there exist an open neighborhood $U_x \ni x$ and a local section $\mathbf{v}^{(x)} \in \mathcal{O}_X(U_x)^m$ such that $S(\mathbf{v}^{(x)}; \mathbf{c}|_{U_x}) = 0$ in $\mathcal{O}_X(U_x)$.

Since $X$ is a Stone space, the clopen subsets of $X$ form a basis for its topology. For each $x \in X$, choose a clopen neighborhood $W_x$ with $x \in W_x \subseteq U_x$. By compactness of $X$, finitely many clopen sets $W_{x_1}, \dots, W_{x_N}$ cover $X$. Disjointify them inductively by setting
$$V_1 := W_{x_1}, \qquad V_k := W_{x_k} \setminus \bigcup_{j=1}^{k-1} W_{x_j} \quad (2 \le k \le N).$$
Each $V_k$ is clopen (hence open), $V_k \subseteq U_{x_k}$, $X = \bigsqcup_{k=1}^N V_k$, and $V_i \cap V_j = \emptyset$ for all $i \neq j$. Restricting $\mathbf{v}^{(x_k)}$ to $V_k$ yields sections $\mathbf{w}^{(k)} := \mathbf{v}^{(x_k)}|_{V_k} \in \mathcal{O}_X(V_k)^m$ solving $S(\mathbf{w}^{(k)}; \mathbf{c}|_{V_k}) = 0$. Because all pairwise overlaps $V_i \cap V_j$ ($i \neq j$) are **empty**, the compatibility condition on overlaps holds vacuously; by the sheaf gluing axiom for $\mathcal{O}_X$, there is a unique global section $\mathbf{u} \in \Gamma(X, \mathcal{O}_X)^m = R^m$ with $\mathbf{u}|_{V_k} = \mathbf{w}^{(k)}$ for every $k$. By the sheaf separation axiom, $S(\mathbf{u}; \mathbf{c})|_{V_k} = S(\mathbf{w}^{(k)}; \mathbf{c}|_{V_k}) = 0$ for all $k$ implies $S(\mathbf{u}; \mathbf{c}) = 0$ in $R$. $\blacksquare$

> **Remark 2.2 (Immediate Unifications of Theorem A.3).**
> 1. **Pierce's Theorem:** Taking $X = X(R)$ (the Stone space of the Boolean algebra of central idempotents of a ring $R$) and $\mathcal{O}_{X(R)}$ the Pierce structure sheaf immediately yields $\mathrm{Eq}(R; \mathbf{c}) = \bigcap_{x \in X(R)} \mathrm{Eq}(R_x; \mathbf{c}_x)$.
> 2. **Hyperstonean von Neumann Collapse:** On $L^\infty(D_1, \mu; \mathbb{C}) \cong C(X_{D_1}, \mathbb{C})$, the Gelfand spectrum $X_{D_1}$ is hyperstonean (hence a Stone space); the locally holomorphic solvability of the complex sandwich family $S'_G$ on $D_1$ therefore cannot create a global obstruction in $L^\infty(D_1, \mu; \mathbb{C})$.
> 3. **Non-Archimedean Collapse:** Both $C(\mathcal{O}_K, K)$ and $\mathrm{LA}(\mathcal{O}_K^n, K)$ are global sections of sheaves on the compact Stone space $\mathcal{O}_K^n$ (Theorem C.1).

---

## 3. Part B: The Colimit Persistence vs. Colimit Collapse Dichotomy

Let $(R_i, \phi_{ij})_{i \in I}$ be a filtered diagram of $\mathcal{L}$-structures with compatible distinguished constants $\mathbf{c}_i \in R_i^r$ ($\phi_{ij}(\mathbf{c}_i) = \mathbf{c}_j$), and let $(R; \mathbf{c}) := \varinjlim_{i \in I} (R_i; \mathbf{c}_i)$ be its filtered colimit. Because every finite system of equations $S(\mathbf{u}; \mathbf{c}) = 0$ involves only finitely many variables and relations, the solution functor $\mathrm{Sol}_S(-)$ commutes with all filtered colimits:
$$\mathrm{Sol}_S\Big(\varinjlim_{i \in I} R_i\Big) \;\cong\; \varinjlim_{i \in I} \mathrm{Sol}_S(R_i), \qquad \text{hence} \qquad \mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c}) \;=\; \bigcup_{i \in I} \mathrm{Eq}_{\mathcal{L}}(R_i; \mathbf{c}_i).$$
This single identity governs the exact dichotomy between **persistence** and **collapse** of undecidability under filtered colimits.

### Theorem B.1 (Colimit Persistence vs. Colimit Collapse Dichotomy) `[UNCONDITIONAL]`

Let $(R_i, \phi_{ij})_{i \in I}$ be a filtered system of pointed $\mathcal{L}$-structures with colimit $(R; \mathbf{c}) = \varinjlim_{i \in I} (R_i; \mathbf{c}_i)$.

1. **(Colimit Persistence via Uniform Target Cocone)** Suppose there exist a pointed $\mathcal{L}$-structure $(R_{\max}; \mathbf{c}_{\max})$, a compatible cocone of $\mathcal{L}$-homomorphisms $\psi_i \colon (R_i; \mathbf{c}_i) \to (R_{\max}; \mathbf{c}_{\max})$ ($\psi_j \circ \phi_{ij} = \psi_i$), and an index $i_0 \in I$ such that $(R_{i_0}, R_{\max})$ admits a rigid family for a set $A \subseteq \mathbb{N}$. Then:
   $$A \;\le_{\mathrm{m}}\; \mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c}).$$
   In particular, if $A$ is $\Sigma^0_1$-hard, undecidability **persists** in $\varinjlim_{i \in I} R_i$.

2. **(Colimit Collapse via Effective Stone-Stalk / Approximation Transfer)** Suppose $(R; \mathbf{c})$ is isomorphic to the ring of global sections $\Gamma(X, \mathcal{O}_X)$ of a sheaf of rings on a compact Stone space $X$ (including the one-point case $X = \{*\}$, where $R$ is a single stalk) such that there exist:
   - a decidable first-order theory $T$ in a language $\mathcal{L}_T$,
   - a computable family of $\mathcal{L}_T$-formulas $\Theta_S(x)$ (indexed by finite systems $S$ over $\mathbb{Z}[\mathbf{c}]$), and
   - an interpretation of $X$ as a definable set in a model $M \models T$
   satisfying, for every $S$ and every $x \in X$:
   $$\mathcal{O}_{X, x} \models \exists \mathbf{u}\, S(\mathbf{u}; \mathbf{c}_x) = 0 \quad\Longleftrightarrow\quad M \models \Theta_S(x).$$
   Then $\mathrm{Eq}(R; \mathbf{c})$ is **decidable**, even if $\mathrm{Eq}(R_i; \mathbf{c}_i)$ is $\Sigma^0_1$-hard for **every** $i \in I$.

3. **(Quantitative Collapse-Gap Obstruction in Sequential Collapse)** Suppose $I = (\mathbb{N}, \le)$ is sequential, $R = \varinjlim_{n \ge 0} R_n$ has **decidable** $\mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c})$, and $G \mapsto S_G$ is a computable family over $(R_0; \mathbf{c}_0)$ such that:
   - $S_G$ is solvable in $R_0$ if and only if $G \in \mathrm{H10}(\mathbb{Z})$, and
   - $S_G$ is solvable in $R$ for **every** $G \in \mathbb{N}$ (e.g., every $S_G$ is stalkwise solvable).
   Then the **colimit-collapse gap** $\mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c}) \setminus \mathrm{Eq}_{\mathcal{L}}(R_0; \mathbf{c}_0)$ is **$\Pi^0_1$-hard**, and the **escape-stage function** $n(G) := \min \{n \in \mathbb{N} : S_G \text{ is solvable in } R_n\}$ is total on $\mathbb{N}$ with $n(G) = 0 \iff G \in \mathrm{H10}(\mathbb{Z})$. Moreover, if $\mathrm{Eq}_{\mathcal{L}}(R_0; \mathbf{c}_0) \in \Sigma^0_1$ (e.g., $R_0 = \mathbb{Q}[z_1, z_2]$), the collapse gap is **$\Pi^0_1$-complete**.

**Proof.**
(1) By the universal property of the colimit $R = \varinjlim_{i \in I} R_i$, the compatible cocone $\{\psi_i \colon R_i \to R_{\max}\}_{i \in I}$ factors uniquely through an $\mathcal{L}$-homomorphism $\psi \colon (R; \mathbf{c}) \to (R_{\max}; \mathbf{c}_{\max})$. Together with the canonical colimit map $\iota_{i_0} \colon (R_{i_0}; \mathbf{c}_{i_0}) \to (R; \mathbf{c})$, we obtain the sandwich
$$(R_{i_0}; \mathbf{c}_{i_0}) \xrightarrow{\;\iota_{i_0}\;} (R; \mathbf{c}) \xrightarrow{\;\psi\;} (R_{\max}; \mathbf{c}_{\max}).$$
Theorem A.1 (with $D = R$ and trivial congruence) immediately gives $A \le_{\mathrm{m}} \mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c})$.

(2) By Theorem A.3 (Stone-Space Stalk-to-Global Collapse Law), a finite system $S(\mathbf{u}; \mathbf{c}) = 0$ is solvable in $R = \Gamma(X, \mathcal{O}_X)$ if and only if it is solvable in $\mathcal{O}_{X, x}$ for every $x \in X$, which by hypothesis holds if and only if $M \models \forall x \in X,\, \Theta_S(x)$. Since $X$ is definable in $M$ and $S \mapsto \Theta_S$ is computable, $\forall x \in X,\, \Theta_S(x)$ is a computable sentence in the decidable theory $T = \mathrm{Th}(M)$. Hence $\mathrm{Eq}(R; \mathbf{c})$ is decidable.

(3) Under the hypotheses of (3), for every $G \in \mathbb{N}$ we have $S_G \in \mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c})$, while $S_G \in \mathrm{Eq}_{\mathcal{L}}(R_0; \mathbf{c}_0) \iff G \in \mathrm{H10}(\mathbb{Z})$. Therefore
$$G \notin \mathrm{H10}(\mathbb{Z}) \;\Longleftrightarrow\; S_G \in \mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c}) \setminus \mathrm{Eq}_{\mathcal{L}}(R_0; \mathbf{c}_0),$$
giving a computable many-one reduction from the $\Pi^0_1$-complete complement $\overline{\mathrm{H10}(\mathbb{Z})}$ to $\mathrm{Eq}_{\mathcal{L}}(R; \mathbf{c}) \setminus \mathrm{Eq}_{\mathcal{L}}(R_0; \mathbf{c}_0)$. $\blacksquare$

### Table: Colimit Persistence vs. Colimit Collapse Across Three Worlds

| World | Colimit **Persistence** (Uniform Target Cocone) | Colimit **Collapse** (Target Shattered) |
|---|---|---|
| **Complex Analysis** | $\varinjlim_{r \downarrow 1} \mathcal{O}(D_r) = \mathcal{O}(\overline{D_1})$ in $\mathbb{C}^2$ (target $C(\overline{D_1}, \mathbb{C})$): **$\Sigma^0_1$-hard** | $\varinjlim_{r \downarrow 0} \mathcal{O}(D_r) = \mathbb{C}\{z_1, z_2\}$ (single Henselian stalk): **Decidable** |
| **Non-Archimedean Analysis** | $\varinjlim_{\rho \downarrow 1} K\langle z/\rho\rangle = K\langle z\rangle^\dagger$ (target $K\langle z\rangle$, connected Berkovich disc): **$\Sigma^0_1$-hard** (Thm C.1(3)) | $\varinjlim_{r \to \infty} \prod_{a \in (\mathcal{O}_K/\pi^r)^n} K\langle (z-a)/\pi^r\rangle = \mathrm{LA}(\mathcal{O}_K^n, K)$ (Stone space $\mathcal{O}_K^n$): **Decidable** (Thm C.1(2)) |
| **Operator Algebras** | $\varinjlim_{n \ge 4} C^*(\mathbb{Z}^n) = C^*(\mathbb{Z}^{(\infty)})$ (target $C(\mathbb{T}^4, \mathbb{C})$ via projection): **$\Sigma^0_1$-hard** | $\varinjlim_{\text{finite } \mathcal{P}} \mathbb{C}^{\mathcal{P}}$ (locally constant functions on Stone space $X$): **Decidable** |
| **Arithmetic** | $\varinjlim_{d} \mathcal{O}_K[1/p_1, \dots, 1/p_d]$? (open over $\mathbb{Q}$); $\varinjlim_n \mathbb{Z}[t_1, \dots, t_n]$ (target $\mathbb{Z}$ via $t_i \mapsto 0$): **$\Sigma^0_1$-hard** | $\varinjlim_{K/\mathbb{Q}\text{ fin.}} \mathcal{O}_K = \overline{\mathbb{Z}}$ (Rumely local-global principle): **Decidable** |

---

## 4. Part C: Three Brand-New Theorem Families

### 4.1 The Non-Archimedean Berkovich-vs-Stone Dichotomy

Let $K$ be a **$p$-adic field** (a finite extension of $\mathbb{Q}_p$) with valuation ring $\mathcal{O}_K$, uniformizer $\pi$, discrete value group $|K^\times| = q^{\mathbb{Z}}$, and finite residue field $\mathbb{F}_q = \mathcal{O}_K / \pi \mathcal{O}_K$.

Why is the Tate algebra $K\langle z\rangle$ undecidable while $C(\mathcal{O}_K, K)$ is decidable, despite the isometric Banach-algebra embedding $K\langle z\rangle \hookrightarrow C(\mathcal{O}_K, K)$?
Geometrically, $K\langle z\rangle = \mathcal{O}(\mathcal{M}(K\langle z\rangle))$ is the ring of global sections on the **Berkovich closed unit disc** $\mathcal{M}(K\langle z\rangle)$—which is **arcwise connected** and carries the Type-II Gauss point $\eta_{0,1}$, forcing its canonical reduction $K\langle z\rangle^\circ / \pi K\langle z\rangle^\circ = \mathbb{F}_q[z]$ to have Krull dimension $1$ ($z$ transcendental over $\mathbb{F}_q$). By contrast, $C(\mathcal{O}_K, K)$ is the ring of global sections on the **totally disconnected Stone space** $\mathcal{O}_K$, whose canonical reduction is $C(\mathcal{O}_K, \mathbb{F}_q)$ (Krull dimension $0$, satisfying $z^q = z$).

The following theorem makes this dichotomy sharp and uncovers a brand-new non-Archimedean **direct-limit collapse** in all dimensions $n \ge 1$ alongside a **colimit-persistence** theorem for **Monsky–Washnitzer dagger algebras**.

#### Lemma 4.1 (Uniform Effective Artin Truncation in Characteristic $0$) `[UNCONDITIONAL]`

For every $n, d, m, s \ge 1$ and every finite polynomial system $P(\mathbf{a}, t_1, \dots, t_n; u_1, \dots, u_m) = 0$ of total degree $\le d$ over $\mathbb{Z}[a_1, \dots, a_s, t_1, \dots, t_n, u_1, \dots, u_m]$, there exists a **computable** integer $\beta = \beta(P) \ge 1$ such that for **every** field $L$ of characteristic $0$ and **every** $\mathbf{a} \in L^s$, the following are equivalent:
1. $P(\mathbf{a}, t; u) = 0$ has a solution in the formal power series ring $L[[t_1, \dots, t_n]]^m$;
2. $P(\mathbf{a}, t; u) = 0$ has a solution in the Henselization $(L[t_1, \dots, t_n]_{(t)}^h)^m$;
3. $P(\mathbf{a}, t; u) \equiv 0 \pmod{(t_1, \dots, t_n)^\beta}$ has a solution in $(L[t_1, \dots, t_n]/(t_1, \dots, t_n)^\beta)^m$.

When $L$ is a complete valued field of characteristic $0$ (Archimedean or non-Archimedean), (1)–(3) are also equivalent to:
4. $P(\mathbf{a}, t; u) = 0$ has a solution in the convergent power series ring $L\{t_1, \dots, t_n\}^m$.

**Proof.**
The equivalence $(1) \iff (2)$ holds for every field $L$ of characteristic $0$ by Popescu's Néron desingularization theorem / Artin's algebraic approximation theorem (Artin 1969, Theorem 1.10), and $(2) \iff (4)$ over any complete valued field $L$ of characteristic $0$ holds by Artin's analytic approximation theorem (Artin 1968, Theorem 1.2) since $L[t]_{(t)}^h \subseteq L\{t\} \subseteq L[[t]]$.

For $(1) \iff (3)$ with a **uniform computable** $\beta$: $(1) \Rightarrow (3)$ is immediate for every $\beta \ge 1$. For the converse, let $\mathrm{FL}_0$ be the recursively axiomatizable first-order theory of fields of characteristic $0$ in $\mathcal{L}_{\mathrm{ring}}$. For each $\beta \ge 1$, the condition (3) is expressed by an existential $\mathcal{L}_{\mathrm{ring}}$-formula $\psi_\beta(\mathbf{a})$ (expanding $u_j = \sum_{|\alpha| < \beta} u_{j,\alpha} t^\alpha$ and equating coefficients of $t^\gamma$ for $|\gamma| < \beta$). Meanwhile, an element of the Henselization $L[t]_{(t)}^h$ is represented by a pointed étale $L[t]_{(t)}$-algebra (defined by a finite system of polynomials $F(t, w) = 0$ over $L[t]$ with $\det(\partial F / \partial w)(0, w_0) \neq 0$ and $F(0, w_0) = 0$). Bounding the number of auxiliary variables and degrees of $F$ by $e \ge 1$, condition (2) is expressed by a computable countable disjunction $\bigvee_{e=1}^\infty \theta_e(\mathbf{a})$ of first-order $\mathcal{L}_{\mathrm{ring}}$-formulas.

We claim that $\mathrm{FL}_0 \cup \{\psi_\beta(\mathbf{a}) : \beta \ge 1\} \cup \{\neg \theta_e(\mathbf{a}) : e \ge 1\}$ is inconsistent. Indeed, let $(L, \mathbf{a})$ be any model of $\mathrm{FL}_0 \cup \{\psi_\beta(\mathbf{a}) : \beta \ge 1\}$, and take an $\aleph_1$-saturated elementary extension $(L^*, \mathbf{a}^*)$ of $(L, \mathbf{a})$. Then for every $\beta \ge 1$, $P(\mathbf{a}^*, t; u) \equiv 0 \pmod{(t)^\beta}$ is solvable in $L^*[t]/(t)^\beta$. By taking a nonprincipal ultraproduct of the truncated solutions (equivalently, by $\aleph_1$-saturation / Becker–Denef–Lipshitz–van den Dries 1979, Theorem 5.2, mapping $\prod_\beta (L^*[t]/(t)^\beta)/\mathcal{U}$ modulo $\bigcap_N (t)^N$ into $L^{**}[[t]]$ for an elementary extension $L^{**}$ of $L^*$), $P(\mathbf{a}^*, t; u) = 0$ has a solution in $L^{**}[[t]]^m$. By $(1) \Rightarrow (2)$, $P(\mathbf{a}^*, t; u) = 0$ has a solution in $(L^{**}[t]_{(t)}^h)^m$, so $L^{**} \models \theta_{e_0}(\mathbf{a}^*)$ for some $e_0 \ge 1$. Since $L \preceq L^{**}$, we get $L \models \theta_{e_0}(\mathbf{a})$, contradiction.

Thus $\mathrm{FL}_0 \cup \{\psi_\beta(\mathbf{a}) : \beta \ge 1\} \cup \{\neg \theta_e(\mathbf{a}) : e \ge 1\}$ is inconsistent. By **Gödel's Completeness and Compactness Theorem**, there exist finite $\beta, E \ge 1$ such that
$$\mathrm{FL}_0 \;\vdash\; \forall \mathbf{a},\; \Big(\psi_\beta(\mathbf{a}) \implies \bigvee_{e=1}^E \theta_e(\mathbf{a})\Big).$$
Because $\mathrm{FL}_0$ is recursively axiomatizable, enumerating first-order proofs from $\mathrm{FL}_0$ halts and computably outputs a valid $\beta = \beta(P)$. $\blacksquare$

---

#### Theorem C.1 (The Non-Archimedean Berkovich-vs-Stone Dichotomy) `[UNCONDITIONAL]`

Let $K$ be any $p$-adic field (finite extension of $\mathbb{Q}_p$) with valuation ring $\mathcal{O}_K$, uniformizer $\pi$, and residue field $\mathbb{F}_q$.

1. **(Stone-Space Decidability of $C(X, K)$ in Dimension $\le 1$)** Let $X \subseteq K^n$ be any nonempty compact $K$-definable set of $p$-adic dimension $\le 1$ (for instance $X = \mathcal{O}_K$, so $C(\mathbb{Z}_p, \mathbb{Q}_p)$). Then $\mathrm{H10}(C(X, K); x_1, \dots, x_n)$ is **decidable**.

2. **(Stone-Space Direct-Limit Collapse of Locally Analytic Functions $\mathrm{LA}(\mathcal{O}_K^n, K)$ in All Dimensions $n \ge 1$)** For every $n \ge 1$, the ring of locally analytic functions on $\mathcal{O}_K^n$ is the filtered colimit
   $$\mathrm{LA}(\mathcal{O}_K^n, K) \;=\; \varinjlim_{r \ge 0} R_r, \qquad R_r := \prod_{a \in (\mathcal{O}_K/\pi^r \mathcal{O}_K)^n} K\Big\langle \frac{z_1 - a_1}{\pi^r}, \dots, \frac{z_n - a_n}{\pi^r} \Big\rangle.$$
   - For **every** finite stage $r \ge 0$, $\mathrm{H10}(R_r; z_1, \pi)$ is **undecidable ($\Sigma^0_1$-hard)** (and for $K = \mathbb{Q}_p$, $\mathrm{H10}(R_r; z_1)$ is already $\Sigma^0_1$-hard with no $\pi$ constant needed);
   - Yet the directed colimit $\mathrm{H10}(\mathrm{LA}(\mathcal{O}_K^n, K); z_1, \dots, z_n)$ is **decidable** for every $n \ge 1$! (And likewise $\mathrm{H10}(\mathrm{LA}(\mathbb{Z}_p^n, \mathbb{C}_p); z_1, \dots, z_n)$ is **decidable**.)

3. **(Berkovich-Connected Colimit Persistence: Monsky–Washnitzer Dagger Algebras & Henselian-Ball Sandwiches)** Let $m \ge 1$, and let $R$ be **any** commutative ring with
   $$K[z_1, \dots, z_m] \;\subseteq\; R \;\subseteq\; K\langle z_1, \dots, z_m\rangle$$
   whose unit ball $R^\circ := R \cap \mathcal{O}_K\langle z_1, \dots, z_m\rangle$ is closed under $(1 + \pi u)^{1/\ell}$ for some prime $\ell \nmid q$ (for example, $R^\circ$ is $\pi$-adically Henselian). In particular, this includes:
   - the **Monsky–Washnitzer dagger algebra** $K\langle z_1, \dots, z_m\rangle^\dagger = \varinjlim_{\rho > 1} K\langle z_1/\rho, \dots, z_m/\rho\rangle$;
   - the **$\pi$-adic Henselization** $\mathcal{O}_K[z_1, \dots, z_m]^h_{(\pi)}[1/\pi]$;
   - the Tate algebra $K\langle z_1, \dots, z_m\rangle$.
   Then $\mathrm{H10}(R; z_1, \pi)$ is **undecidable ($\Sigma^0_1$-hard)** (and $\mathrm{H10}(R; z_1)$ is $\Sigma^0_1$-hard for $K = \mathbb{Q}_p$). More generally, the same holds for every reduced $K$-affinoid algebra $\mathcal{A}$ of dimension $\ge 1$ with spectral norm value group $\|\mathcal{A}\| \subseteq |K|^{1/e} \cup \{0\}$ (using a prime $\ell > e$ with $\ell \nmid q$).

**Proof.**

**(1)** Equip $K^n$ and $K^m$ with the ultrametric max-norm $\|v\| := \max_j |v_j|$. Given a finite polynomial system $P(x, u) = 0$ over $K[x_1, \dots, x_n, u_1, \dots, u_m]$ (with computable coefficients in a finite extension of $\mathbb{Q}$, or $\mathbb{Z}$-coefficients), we claim that $P(x, u) = 0$ is solvable in $C(X, K)^m$ **if and only if** $K$ satisfies the first-order sentence:
$$\forall x \in X,\; \exists u_0 \in K^m,\; \forall \varepsilon \in K^\times,\; \exists \delta \in K^\times,\; \forall y \in X,\; \Big(\|y - x\| < |\delta| \implies \exists v \in K^m,\; \|v - u_0\| < |\varepsilon| \wedge P(y, v) = 0\Big). \tag{4.1}$$

- ($\Rightarrow$) If $u \in C(X, K)^m$ solves $P(x, u(x)) = 0$, take $u_0 := u(x)$; continuity of $u$ at $x$ gives (4.1).
- ($\Leftarrow$) Assume (4.1). Because $X \subseteq K^n$ is compact Hausdorff and totally disconnected (a Stone space), by **Theorem A.3** it suffices to construct, for each $x \in X$, a clopen neighborhood $V_x \ni x$ in $X$ and a continuous solution $g_x \in C(V_x, K)^m$ of $P(y, g_x(y)) = 0$.

  Fix $x \in X$ and choose $u_0 \in K^m$ witnessing (4.1) at $x$. Taking $y = x$ and $|\varepsilon| \to 0$ gives $P(x, u_0) = 0$ by continuity of $P$. By (4.1) with $\varepsilon = 1$, there is a clopen ball $B_0 := \{y \in X : \|y - x\| < r_0\}$ on which the fiber $W_y := \{v \in K^m : P(y, v) = 0\}$ is nonempty. For every $y \in B_0$, $W_y$ is closed in $K^m$; if $u_0 \in W_y$ then $\min_{v \in W_y} \|v - u_0\| = 0$ is attained at $u_0$, and if $u_0 \notin W_y$ then $W_y \cap B(u_0, \rho) = \emptyset$ for some $\rho > 0$, so $\{\|v - u_0\| : v \in W_y\} \subseteq \{q^k : k \in \mathbb{Z}\} \cap [\rho, \infty)$ is well-ordered and therefore attains its minimum.

  Because the valuation ring $\mathcal{O}_K$ is first-order definable in $(K, +, \cdot)$ (Macintyre), the relation $\|a\| \le \|b\|$ is definable, and hence so is the nearest-point relation
  $$R(y, v) :\equiv y \in B_0 \;\wedge\; P(y, v) = 0 \;\wedge\; \forall w \in K^m,\; \big(P(y, w) = 0 \implies \|v - u_0\| \le \|w - u_0\|\big).$$
  Since $R$ has nonempty fiber over every $y \in B_0$, **definable Skolem functions in $p$-adic fields** (Scowcroft–van den Dries 1988, Theorem 3.2) yield a $K$-definable function $g \colon B_0 \to K^m$ satisfying $R(y, g(y))$ for all $y \in B_0$ (note $g(x) = u_0$). By **$p$-adic cell decomposition** (Denef 1984; Scowcroft–van den Dries 1988, Lemma 2.5 & Theorem 2.9), the discontinuity locus $D \subseteq B_0$ of $g$ is definable of dimension $< \dim(B_0) \le 1$, so $\dim(D) \le 0$ and therefore **$D$ is finite**. Choose $0 < r \le r_0$ such that the clopen neighborhood $V_x := \{y \in X : \|y - x\| < r\}$ contains no point of $D \setminus \{x\}$. Then $g|_{V_x}$ is continuous at every $y \in V_x \setminus \{x\}$. At $y = x$, for any $\varepsilon \in K^\times$, (4.1) gives $\delta \in K^\times$ such that for all $y \in V_x$ with $\|y - x\| < |\delta|$, some $v \in W_y$ satisfies $\|v - u_0\| < |\varepsilon|$; by minimality of $\|g(y) - u_0\|$, we get $\|g(y) - u_0\| \le \|v - u_0\| < |\varepsilon|$. Hence $g|_{V_x} \in C(V_x, K)^m$ solves $P(y, g(y)) = 0$ on $V_x$.

  Finally, (4.1) is a computable sentence in the decidable theory $\mathrm{Th}(K)$ (Ax–Kochen–Ershov / Macintyre), so $\mathrm{H10}(C(X, K); x_1, \dots, x_n)$ is decidable.

**(2)** First, for any fixed $r \ge 0$, we show $\mathrm{H10}(R_r; z_1, \pi)$ is $\Sigma^0_1$-hard. The ring $R_r$ is a uniform $K$-Banach algebra with norm $\|f\| \in |K| = \{q^k : k \in \mathbb{Z}\} \cup \{0\}$. Choose a prime $\ell \nmid q$. For every $f \in R_r$:
- if $\|f\| \le 1$, then $\|\pi f^\ell\| \le |\pi| < 1$, so $y = \sum_{j=0}^\infty \binom{1/\ell}{j} (\pi f^\ell)^j$ converges in $R_r$ and satisfies $y^\ell = 1 + \pi f^\ell$;
- if $\|f\| > 1$, then $\|f\| \ge |\pi|^{-1}$ in some factor $K\langle (z-a)/\pi^r\rangle$, so in that factor $\|\pi f^\ell\| = |\pi|\|f\|^\ell \ge |\pi|^{1-\ell} > 1$, whence $v_\pi(\|1 + \pi f^\ell\|) = 1 + \ell v_\pi(\|f\|) \equiv 1 \pmod \ell$, contradicting $v_\pi(\|y^\ell\|) \equiv 0 \pmod \ell$.

Thus $R_r^\circ = \{f \in R_r : \exists y \in R_r,\, y^\ell = 1 + \pi f^\ell\}$ and $I_r := \pi R_r^\circ$ are $\exists^+$-definable in $(R_r; \pi)$. The $\exists^+$-definable quotient is
$$\widetilde{R_r} \;=\; R_r^\circ / \pi R_r^\circ \;\cong\; \prod_{a \in (\mathcal{O}_K/\pi^r \mathcal{O}_K)^n} \mathbb{F}_q[w_{a, 1}, \dots, w_{a, n}], \qquad w_{a, j} := \frac{z_j - a_j}{\pi^r} \bmod \pi.$$
To obtain a single non-constant polynomial in $z_1$ reducing uniformly to a non-constant multiple of $w_{a, 1}$ in **every** factor, let $S_r \subset \mathcal{O}_K$ be a complete set of representatives of $\mathcal{O}_K / \pi^r \mathcal{O}_K$ (for $K = \mathbb{Q}_p$, take $S_r = \{0, 1, \dots, p^r - 1\}$). By additive translation invariance of $\mathcal{O}_K / \pi^r \mathcal{O}_K$, the valuation
$$c_r := v_\pi\Big(\prod_{b \in S_r \setminus \{a_1\}} (a_1 - b)\Big) \in \mathbb{Z}_{\ge 0}$$
is independent of $a_1 \in S_r$, and for $b \in S_r \setminus \{a_1\}$ the residue class of $(a_1 - b)/\pi^{v_\pi(a_1 - b)} \pmod \pi$ runs over the same multiset in $\mathbb{F}_q^\times$ independently of $a_1$, so
$$u_r := \pi^{-c_r} \prod_{b \in S_r \setminus \{a_1\}} (a_1 - b) \bmod \pi \;\in\; \mathbb{F}_q^\times$$
is a **nonzero constant independent of $a_1$**! Therefore, the single polynomial
$$g_r(z_1) := \pi^{-r - c_r} \prod_{b \in S_r} (z_1 - b) \;\in\; R_r^\circ$$
satisfies, in every factor $K\langle (z-a)/\pi^r\rangle$ (writing $z_1 = a_1 + \pi^r w_{a, 1}$),
$$g_r(a_1 + \pi^r w_{a, 1}) = w_{a, 1} \cdot \pi^{-c_r} \prod_{b \in S_r \setminus \{a_1\}} (a_1 - b + \pi^r w_{a, 1}) \;\equiv\; u_r \cdot w_{a, 1} \pmod{\pi}.$$
Thus the diagonal embedding $\mathbb{F}_q[t] \hookrightarrow \widetilde{R_r}$ sending $t \mapsto \overline{g_r(z_1)} = (u_r w_{a, 1})_a$ followed by projection to any single factor $\widetilde{R_r} \twoheadrightarrow \mathbb{F}_q[w_{0,1}, \dots, w_{0,n}] \xrightarrow{w_{0,j} \mapsto 0\;(j\ge 2)} \mathbb{F}_q[w_{0,1}]$ places $\widetilde{R_r}$ in the sandwich
$$\mathbb{F}_q[t] \;\longrightarrow\; \widetilde{R_r} \;\longrightarrow\; \mathbb{F}_q[t]$$
(up to the automorphism $t \mapsto u_r t$). By **Theorem A.1** and the $\Sigma^0_1$-hardness of $\mathrm{H10}(\mathbb{F}_q[t]; t)$ (Pheidas 1991 / Videla 1994), $\mathrm{H10}(R_r; z_1, \pi)$ is **$\Sigma^0_1$-hard** for every $r \ge 0$ (and for $K = \mathbb{Q}_p$, $\pi = p \in \mathbb{Z}$ needs no extra constant).

Second, we prove $\mathrm{H10}(\mathrm{LA}(\mathcal{O}_K^n, K); z_1, \dots, z_n)$ is **decidable** for every $n \ge 1$. The ring $\mathrm{LA}(\mathcal{O}_K^n, K)$ is the ring of global sections $\Gamma(\mathcal{O}_K^n, \mathcal{O}^{\mathrm{an}})$ of the sheaf of locally analytic $K$-valued functions on the compact Stone space $X = \mathcal{O}_K^n$, whose stalk at every $a \in \mathcal{O}_K^n$ is the convergent power series ring $K\{t_1, \dots, t_n\}$ (with $t_j = z_j - a_j$). Given a finite polynomial system $P(z_1, \dots, z_n; u_1, \dots, u_m) = 0$, compute $\beta = \beta(P)$ from **Lemma 4.1**. Then for every $a \in \mathcal{O}_K^n$:
$$K\{t\} \models \exists u\, P(a + t, u) = 0 \;\Longleftrightarrow\; K[t]/(t)^\beta \models \exists u\, P(a + t, u) = 0 \;\Longleftrightarrow\; K \models \psi_\beta(a).$$
By **Theorem B.1(2)** (via Theorem A.3), $P(z, u) = 0$ is solvable in $\mathrm{LA}(\mathcal{O}_K^n, K)$ if and only if
$$K \models \forall a \in \mathcal{O}_K^n,\; \psi_\beta(a),$$
which is a computable sentence in the decidable theory $\mathrm{Th}(K)$! (For $\mathrm{LA}(\mathbb{Z}_p^n, \mathbb{C}_p)$, the same formula $\psi_\beta(a)$ over $\mathbb{C}_p$ eliminates quantifiers in $\mathrm{ACF}_0$ to a computable quantifier-free formula $\tilde{\psi}_\beta(a)$, and $\mathbb{Q}_p \models \forall a \in \mathbb{Z}_p^n,\, \tilde{\psi}_\beta(a)$ is again decidable!)

**(3)** Let $K[z_1, \dots, z_m] \subseteq R \subseteq K\langle z_1, \dots, z_m\rangle$ with $R^\circ = R \cap \mathcal{O}_K\langle z_1, \dots, z_m\rangle$ closed under $(1 + \pi u)^{1/\ell}$ for a prime $\ell \nmid q$. For $x \in R$:
- if $x \in R^\circ$, then $x^\ell \in R^\circ$, so $y = (1 + \pi x^\ell)^{1/\ell} \in R^\circ \subseteq R$ solves $y^\ell = 1 + \pi x^\ell$;
- if $x \in R \setminus R^\circ$, then $\|x\| > 1$ in $K\langle z_1, \dots, z_m\rangle$, so as in (2) $y^\ell = 1 + \pi x^\ell$ has no solution even in $K\langle z_1, \dots, z_m\rangle$, hence none in $R$.

Therefore $R^\circ$ and $\pi R^\circ$ are $\exists^+$-definable in $(R; \pi)$. Because $\mathcal{O}_K[z_1, \dots, z_m] \subseteq R^\circ \subseteq \mathcal{O}_K\langle z_1, \dots, z_m\rangle$ and $\mathcal{O}_K[z]/\pi \mathcal{O}_K[z] = \mathbb{F}_q[z] = \mathcal{O}_K\langle z\rangle / \pi \mathcal{O}_K\langle z\rangle$, the $\exists^+$-definable quotient $R^\circ / \pi R^\circ$ is identically $\mathbb{F}_q[z_1, \dots, z_m]$, which projects onto $\mathbb{F}_q[z_1]$ via $z_2 = \dots = z_m = 0$. By **Theorem A.1** and Pheidas/Videla, $\mathrm{H10}(R; z_1, \pi)$ is $\Sigma^0_1$-hard.

For the **Monsky–Washnitzer dagger algebra** $R = K\langle z_1, \dots, z_m\rangle^\dagger = \varinjlim_{\rho > 1} K\langle z_1/\rho, \dots, z_m/\rho\rangle$: if $u \in R^\circ$, then $u \in K\langle z/\rho\rangle$ for some $\rho > 1$ and $\|u\|_1 \le 1$. By continuity of the Gauss norm $\rho' \mapsto \|u\|_{\rho'}$ as $\rho' \downarrow 1$, there exists $\rho' \in (1, \rho]$ with $\|\pi u\|_{\rho'} = |\pi| \|u\|_{\rho'} < 1$; hence $\sum_{j=0}^\infty \binom{1/\ell}{j} (\pi u)^j$ converges in $K\langle z/\rho'\rangle \subseteq R$ and has $1$-norm $\le 1$, so it lies in $R^\circ$. Thus $R^\circ$ satisfies the hypothesis!

Finally, for a general reduced $K$-affinoid algebra $\mathcal{A}$ of dimension $\ge 1$ with $\|\mathcal{A}\| \subseteq |K|^{1/e} \cup \{0\}$ (which holds for every reduced $K$-affinoid algebra by Bosch–Güntzer–Remmert 6.2.1/4), pick a prime $\ell > e$ with $\ell \nmid q$. If $\|x\| > 1$, then $v_\pi(\|x\|) = -a/e$ for some integer $a \ge 1$, so $v_\pi(\pi x^\ell) = 1 - \ell a / e < 0$, whence $v_\pi(1 + \pi x^\ell) = 1 - \ell a / e \notin \frac{\ell}{e}\mathbb{Z}$ (since $e = \ell(a + b)$ is impossible for $\ell > e$), whereas $v_\pi(y^\ell) \in \frac{\ell}{e}\mathbb{Z}$. Hence $y^\ell = 1 + \pi x^\ell$ defines $\mathcal{A}^\circ$, and $x^e \in \pi \mathcal{A}^\circ$ defines $\mathcal{A}^{\circ\circ}$, making $\widetilde{\mathcal{A}} = \mathcal{A}^\circ / \mathcal{A}^{\circ\circ}$ an $\exists^+$-definable subquotient of $\mathcal{A}$. $\blacksquare$

---

### 4.2 Supercritical Sobolev, Hölder, Gevrey, and Ultradifferentiable Function-Ring Sandwiches

Applying **Theorem A.1** to the complex sandwich $[\mathbb{Q}[z_1, z_2], C(\overline{B^n}, \mathbb{C})]$ ($n \ge 2$) and the real Nash sandwich $[\mathcal{N}(\mathbb{R}^d)|_{\overline{B^d}}, C(\overline{B^d}, \mathbb{R})]$ ($d \ge 2$) immediately settles the Diophantine status of the major Banach and Fréchet function algebras of real and complex analysis, while highlighting a subtle difference in the lower bound $R_{\min}$.

#### Theorem C.2 (Sobolev, Hölder, Gevrey, and Ultradifferentiable Sandwiches) `[UNCONDITIONAL]`

Let $B^n_{\mathbb{C}} := \{z \in \mathbb{C}^n : |z| < 1\}$ ($n \ge 2$) and $B^d_{\mathbb{R}} := \{x \in \mathbb{R}^d : |x| < 1\}$ ($d \ge 2$).

1. **(Complex Function Algebras, $n \ge 2$)** For **every** ring $R$ in the following list, $\mathrm{H10}(R; z_1, z_2)$ is **undecidable ($\Sigma^0_1$-hard)**:
   - **Supercritical Sobolev algebras** $W^{s, p}(B^n_{\mathbb{C}}, \mathbb{C})$ for all $s \in \mathbb{Z}_{\ge 1}$, $1 \le p < \infty$ with $s p > 2n$ (and fractional Sobolev/Besov algebras $B^s_{p, q}(B^n_{\mathbb{C}}, \mathbb{C})$ with $s > 2n/p$);
   - **Hölder and Lipschitz algebras** $C^{k, \alpha}(\overline{B^n_{\mathbb{C}}}, \mathbb{C})$ for all $k \ge 0$ and $0 < \alpha \le 1$;
   - **Gevrey classes** $G^{\{s\}}(\overline{B^n_{\mathbb{C}}}, \mathbb{C})$ and $G^{(s)}(\overline{B^n_{\mathbb{C}}}, \mathbb{C})$ for all $s \ge 1$;
   - **Beurling and Roumieu ultradifferentiable algebras** $\mathcal{E}^{(M_p)}(\overline{B^n_{\mathbb{C}}}, \mathbb{C})$ and $\mathcal{E}^{\{M_p\}}(\overline{B^n_{\mathbb{C}}}, \mathbb{C})$ for every log-convex weight sequence $(M_p)_{p \ge 0}$ with $M_0 = 1$.

2. **(Real Function Algebras, $d \ge 2$)** For **every** ring $R$ in the following list, $\mathrm{H10}(R; x_1, \dots, x_d)$ is **undecidable ($\Sigma^0_1$-hard)**:
   - **Supercritical Sobolev algebras** $W^{s, p}(B^d_{\mathbb{R}}, \mathbb{R})$ for all $s \in \mathbb{Z}_{\ge 1}$, $1 \le p < \infty$ with $s p > d$ (and $B^s_{p, q}(B^d_{\mathbb{R}}, \mathbb{R})$ with $s > d/p$);
   - **Hölder and Lipschitz algebras** $C^{k, \alpha}(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$ for all $k \ge 0$ and $0 < \alpha \le 1$;
   - **Roumieu Gevrey classes** $G^{\{s\}}(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$ for all $s \ge 1$, and **Beurling Gevrey classes** $G^{(s)}(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$ for all **$s > 1$**;
   - **Roumieu ultradifferentiable algebras** $\mathcal{E}^{\{M_p\}}(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$ for every log-convex $(M_p)$ with $M_0 = 1$ and $\liminf_{p \to \infty} (M_p/p!)^{1/p} > 0$, and **Beurling algebras** $\mathcal{E}^{(M_p)}(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$ whenever $(M_p/p!)^{1/p} \to \infty$.

**Proof.**
By the Sobolev Embedding Theorem (Adams, *Sobolev Spaces*, Theorem 4.12 & 4.39), whenever $s p > D$ on a bounded smooth domain $\Omega \subset \mathbb{R}^D$, $W^{s, p}(\Omega)$ is a Banach algebra (closed under pointwise multiplication) that embeds continuously into $C(\overline{\Omega})$ (and analogously for Besov spaces $B^s_{p, q}(\Omega)$ with $s > D/p$). For any log-convex weight sequence $(M_p)$ with $M_0 = 1$, $M_j M_{p-j} \le M_0 M_p = M_p$ implies by the Leibniz rule that both $\mathcal{E}^{(M_p)}(\overline{\Omega})$ and $\mathcal{E}^{\{M_p\}}(\overline{\Omega})$ are rings contained in $C^\infty(\overline{\Omega}) \subseteq C(\overline{\Omega})$.

- In **(1)** ($D = 2n \ge 4$), every polynomial $P \in \mathbb{Q}[z_1, \dots, z_n]$ has all derivatives of order $> \deg P$ identically zero, so $\mathbb{Q}[z_1, \dots, z_n] \subseteq R \subseteq C(\overline{B^n_{\mathbb{C}}}, \mathbb{C})$ for every listed algebra $R$. By Theorem A.1 and the complex sandwich theorem (companion-paper Theorem `D:t:sandwichB`), $\mathrm{H10}(R; z_1, z_2)$ is $\Sigma^0_1$-hard.
- In **(2)** ($D = d \ge 2$), every global Nash function $f \in \mathcal{N}(\mathbb{R}^d)$ is real-analytic on $\mathbb{R}^d$; hence on the compact ball $\overline{B^d_{\mathbb{R}}}$ there exist constants $C, h > 0$ with $\|\partial^\alpha f\|_\infty \le C h^{|\alpha|} |\alpha|!$ for all $\alpha$. Thus $f|_{\overline{B^d_{\mathbb{R}}}}$ lies in $W^{s,p}(B^d_{\mathbb{R}}, \mathbb{R})$, $C^{k,\alpha}(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$, $G^{\{s\}}(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$ ($s \ge 1$), $G^{(s)}(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$ ($s > 1$, since $h^p p! / (\varepsilon^p (p!)^s) \to 0$ for every $\varepsilon > 0$ when $s > 1$), $\mathcal{E}^{\{M_p\}}$ (when $\liminf (M_p/p!)^{1/p} > 0$), and $\mathcal{E}^{(M_p)}$ (when $(M_p/p!)^{1/p} \to \infty$). Therefore $\mathcal{N}(\mathbb{R}^d)|_{\overline{B^d_{\mathbb{R}}}} \subseteq R \subseteq C(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$. By Theorem A.1 and the real sandwich theorem (companion-paper Theorem `D:t:real(1)`), $\mathrm{H10}(R; x_1, \dots, x_d)$ is $\Sigma^0_1$-hard. $\blacksquare$

> **Remark 4.2 (The Subcritical Sobolev-Bounded Frontier).** When $1 \le p \le d$, $W^{1, p}(B^d)$ is not a ring, but $W^{1, p}(B^d) \cap L^\infty(B^d)$ **is** a Banach algebra containing discontinuous functions (e.g., $x/|x|$ for $p < d$). It sits strictly between $C(\overline{B^d})$ ($\Sigma^0_1$-hard) and $L^\infty(B^d)$ (decidable), and cannot be solved by piecewise-constant jumps because $W^{1, p}$ functions are absolutely continuous on almost all lines. Determining $\mathrm{H10}(W^{1, p}(B^d) \cap L^\infty(B^d); x)$ for $1 \le p \le d$ is an intriguing open problem at the continuity cliff.

---

### 4.3 Simple Nuclear $C^*$-Algebras: Crossed Products, Irrational Rotation Tensor Products, and Rank-2 $*$-Equations in Nilpotent Group $C^*$-Algebras

Prior noncommutative $C^*$-algebra undecidability results (e.g., $C^*_r(\mathbb{Z}^4 * \Gamma_0)$) produced **non-nuclear, non-amenable** simple $C^*$-algebras via free-product conjugacy classes. We now cross into the **nuclear / amenable** simple $C^*$-algebra world—covering **minimal crossed products** and **tensor products of irrational rotation algebras $A_\theta$**—and simultaneously drop the group-algebra rank threshold from $4$ to $2$ for $*$-polynomial equations $\mathrm{Eq}^*$ (covering the **discrete Heisenberg group $H_5(\mathbb{Z})$**).

#### Theorem C.3 (Simple Nuclear $C^*$-Algebras and Rank-2 $*$-Equation Sandwiches) `[UNCONDITIONAL]`

1. **(Topologically Free Crossed-Product Centralizer Sandwich)** Let $\alpha \colon \Gamma \curvearrowright X$ be a **topologically free** action of a discrete group $\Gamma$ on a compact Hausdorff space $X$ (meaning $\{p \in X : \alpha_\gamma(p) \neq p\}$ is dense in $X$ for every $\gamma \in \Gamma \setminus \{e\}$), and let $C(X) \rtimes_{r, \alpha} \Gamma$ be the reduced crossed product $C^*$-algebra with implementing unitaries $\{u_\gamma\}_{\gamma \in \Gamma}$.
   - If $f_1, \dots, f_r \in C(X)$ separate points of $X$, then
     $$\big(C(X) \rtimes_{r, \alpha} \Gamma\big) \cap \{f_1, \dots, f_r, f_1^*, \dots, f_r^*\}' \;=\; C(X).$$
   - In particular, when $X = \mathbb{T}^d$ with coordinate unitaries $z_1, \dots, z_d \in C(\mathbb{T}^d)$, no adjoints are needed:
     $$\big(C(\mathbb{T}^d) \rtimes_{r, \alpha} \Gamma\big) \cap \{z_1, \dots, z_d\}' \;=\; C(\mathbb{T}^d, \mathbb{C}).$$
   - Consequently, for **every** topologically free action $\Gamma \curvearrowright \mathbb{T}^4$ (in particular every minimal action of $\mathbb{Z}$, where $C(\mathbb{T}^4) \rtimes_\alpha \mathbb{Z}$ is a **simple, nuclear, amenable** $C^*$-algebra with no commutative quotients), $\mathrm{Eq}(C(\mathbb{T}^4) \rtimes_{r, \alpha} \Gamma;\, z_1, z_2, z_3, z_4)$ is **undecidable ($\Sigma^0_1$-hard)**.

2. **(Irrational Rotation Tensor Products — Plain $\mathrm{Eq}$ and Self-Adjoint $\mathrm{Eq}^*$)**
   - For any four irrational numbers $\theta_1, \theta_2, \theta_3, \theta_4 \in \mathbb{R} \setminus \mathbb{Q}$, the **simple, nuclear** $C^*$-algebra $A_{\theta_1} \otimes A_{\theta_2} \otimes A_{\theta_3} \otimes A_{\theta_4}$ (with commuting unitaries $U_j$ in the $j$-th factor) has **undecidable ($\Sigma^0_1$-hard)** $\mathrm{Eq}(A_{\theta_1} \otimes A_{\theta_2} \otimes A_{\theta_3} \otimes A_{\theta_4};\, U_1, U_2, U_3, U_4)$.
   - For any **two** irrational numbers $\theta_1, \theta_2 \in \mathbb{R} \setminus \mathbb{Q}$, the **simple, nuclear** $C^*$-algebra $A_{\theta_1} \otimes A_{\theta_2}$ has **undecidable ($\Sigma^0_1$-hard)** $*$-polynomial equation problem $\mathrm{Eq}^*(A_{\theta_1} \otimes A_{\theta_2};\, U_1, U_2)$ (requiring no $i \cdot 1$ constant). More generally, for every topologically free action $\Gamma \curvearrowright \mathbb{T}^2$, $\mathrm{Eq}^*(C(\mathbb{T}^2) \rtimes_{r, \alpha} \Gamma;\, z_1, z_2)$ is **$\Sigma^0_1$-hard**.

3. **(Rank-2 $*$-Equation Sandwich for Group Algebras, Including Nilpotent / Heisenberg Groups)** Let $\Gamma$ be any discrete group containing **two commuting** elements $a_1, a_2 \in \Gamma$ whose images in the abelianization $\Gamma^{\mathrm{ab}} = \Gamma / [\Gamma, \Gamma]$ are $\mathbb{Z}$-linearly independent (for example, the $5$-dimensional discrete Heisenberg group $H_5(\mathbb{Z}) = \langle x_1, y_1, x_2, y_2, z \mid [x_i, y_i] = z \rangle$ with $(a_1, a_2) = (x_1, x_2)$, or $H_3(\mathbb{Z}) \times \mathbb{Z}$). Then for **every** Banach $*$-algebra $\mathcal{A}$ with
   $$\ell^1(\Gamma) \;\subseteq\; \mathcal{A} \;\subseteq\; C^*(\Gamma)$$
   (including $\ell^1(\Gamma)$ and $C^*(\Gamma)$), the $*$-polynomial equation problem $\mathrm{Eq}^*(\mathcal{A};\, \delta_{a_1}, \delta_{a_2})$ is **undecidable ($\Sigma^0_1$-hard)**.

**Proof.**

**(1)** Let $E \colon C(X) \rtimes_{r, \alpha} \Gamma \to C(X)$ be the canonical faithful conditional expectation (sending $\sum_{\gamma \in \Gamma} f_\gamma u_\gamma \mapsto f_e$). For any $x \in C(X) \rtimes_{r, \alpha} \Gamma$ and $\gamma \in \Gamma$, define its $\gamma$-th Fourier coefficient $a_\gamma := E(x u_\gamma^{-1}) \in C(X)$. Recall that $E$ is a $C(X)$-bimodule map and $u_\gamma f u_\gamma^{-1} = f \circ \alpha_\gamma^{-1}$ for all $f \in C(X)$.

Suppose $x$ commutes with $f_1, \dots, f_r, f_1^*, \dots, f_r^*$. By the Stone–Weierstrass theorem, the unital $*$-subalgebra generated by $\{f_1, \dots, f_r\}$ is norm-dense in $C(X)$; by continuity of multiplication, $x$ commutes with every $f \in C(X)$. (When $X = \mathbb{T}^d$ and $x$ commutes with the unitaries $z_1, \dots, z_d$, $x$ also commutes with $z_j^* = z_j^{-1}$, so $x$ commutes with all Laurent polynomials $\mathbb{C}[z_1^{\pm 1}, \dots, z_d^{\pm 1}]$, which are norm-dense in $C(\mathbb{T}^d)$, requiring no adjoint constants.)

Hence for every $f \in C(X)$ and $\gamma \in \Gamma$:
$$f \cdot a_\gamma = E(f x u_\gamma^{-1}) = E(x f u_\gamma^{-1}) = E\big(x u_\gamma^{-1} (u_\gamma f u_\gamma^{-1})\big) = a_\gamma \cdot (f \circ \alpha_\gamma^{-1}).$$
Evaluating at any $p \in X$ gives $\big(f(p) - f(\alpha_\gamma^{-1}(p))\big) a_\gamma(p) = 0$. Whenever $\alpha_\gamma^{-1}(p) \neq p$, Urysohn's lemma yields $f \in C(X)$ with $f(p) \neq f(\alpha_\gamma^{-1}(p))$, forcing $a_\gamma(p) = 0$. Because $\alpha$ is topologically free, for every $\gamma \neq e$ the set $\{p \in X : \alpha_\gamma^{-1}(p) \neq p\}$ is dense in $X$; by continuity of $a_\gamma$, **$a_\gamma \equiv 0$ for all $\gamma \neq e$**.

Now set $y := x - a_e \in C(X) \rtimes_{r, \alpha} \Gamma$. Then $E(y u_\gamma^{-1}) = 0$ for all $\gamma \in \Gamma$. For any finite sum $b = \sum_{\gamma} g_\gamma u_\gamma$ in the dense crossed-product algebra $C(X)[\Gamma]$, we have $E(y b^*) = \sum_\gamma E(y u_\gamma^{-1}) g_\gamma^* = 0$; by density and continuity of $E$, $E(y y^*) = 0$. Since $E$ is faithful on $C(X) \rtimes_{r, \alpha} \Gamma$, we conclude $y = 0$, i.e., $x = a_e \in C(X)$.

When $X = \mathbb{T}^4$, $D := \{z_1, z_2, z_3, z_4\}' = C(\mathbb{T}^4, \mathbb{C})$ is an $\exists^+$-definable subring of $C(\mathbb{T}^4) \rtimes_{r, \alpha} \Gamma$. Applying **Theorem A.1** with the Banach/Gelfand sandwich on $C(\mathbb{T}^4, \mathbb{C}) \cong C^*(\mathbb{Z}^4)$ (companion-paper Corollary `D:c:banach(2)`) yields $\Sigma^0_1$-hardness of $\mathrm{Eq}(C(\mathbb{T}^4) \rtimes_{r, \alpha} \Gamma;\, z_1, z_2, z_3, z_4)$.

**(2)** Each irrational rotation algebra $A_\theta$ is isomorphic to $C(\mathbb{T}) \rtimes_{R_\theta} \mathbb{Z}$, where $R_\theta(z) = e^{2\pi i \theta} z$ is a minimal (hence free) rotation on $\mathbb{T}$. Therefore $A_{\theta_1} \otimes \dots \otimes A_{\theta_d} \cong C(\mathbb{T}^d) \rtimes_{\alpha} \mathbb{Z}^d$, where $\alpha_{(k_1, \dots, k_d)}(z_1, \dots, z_d) = (e^{2\pi i k_1 \theta_1} z_1, \dots, e^{2\pi i k_d \theta_d} z_d)$ is a minimal (hence free) action of the amenable group $\mathbb{Z}^d$ on $\mathbb{T}^d$. Thus $A_{\theta_1} \otimes \dots \otimes A_{\theta_d}$ is simple and nuclear, and for $d = 4$, part (1) immediately gives $\Sigma^0_1$-hardness of $\mathrm{Eq}(A_{\theta_1} \otimes A_{\theta_2} \otimes A_{\theta_3} \otimes A_{\theta_4};\, U_1, U_2, U_3, U_4)$.

For $d = 2$ and $*$-polynomial equations in $C(\mathbb{T}^2) \rtimes_{r, \alpha} \Gamma$ (in particular $A_{\theta_1} \otimes A_{\theta_2}$): consider the $\exists^+$-definable subring of $*$-rings
$$D_{\mathrm{sa}} := \big\{x \in C(\mathbb{T}^2) \rtimes_{r, \alpha} \Gamma : [x, z_1] = [x, z_2] = 0 \;\wedge\; x^* = x\big\}.$$
By part (1), $D_{\mathrm{sa}} = C(\mathbb{T}^2, \mathbb{C})_{\mathrm{sa}} = C(\mathbb{T}^2, \mathbb{R})$. Inside $D_{\mathrm{sa}}$, the $*$-terms $h_1 := z_1 + z_1^* = 2\cos\phi_1$ and $h_2 := z_2 + z_2^* = 2\cos\phi_2$ define a surjective map $(h_1, h_2) \colon \mathbb{T}^2 \to [-2, 2]^2$ admitting the explicit continuous section $\sigma(x, y) := (\arccos(x/2), \arccos(y/2)) \in [0, \pi]^2 \subset \mathbb{T}^2$. Pulling back along $(h_1, h_2)$ and along $\sigma$ gives the real ring sandwich
$$\mathcal{N}(\mathbb{R}^2)|_{[-2, 2]^2} \xrightarrow{\;\iota\;} C(\mathbb{T}^2, \mathbb{R}) \xrightarrow{\;\sigma^*\;} C([-2, 2]^2, \mathbb{R})$$
sending $(x, y) \mapsto (h_1, h_2) \mapsto (x, y)$. By **Theorem A.1** and the real sandwich theorem on $X = [-2, 2]^2$ (companion-paper Theorem `D:t:real(1)`), $\mathrm{Eq}^*(C(\mathbb{T}^2) \rtimes_{r, \alpha} \Gamma;\, z_1, z_2)$ is **$\Sigma^0_1$-hard**.

**(3)** Let $a_1, a_2 \in \Gamma$ commute and have $\mathbb{Z}$-linearly independent images $\bar{a}_1, \bar{a}_2$ in $\Gamma^{\mathrm{ab}}$. Let $h_j := \delta_{a_j} + \delta_{a_j}^* = \delta_{a_j} + \delta_{a_j^{-1}} \in \ell^1(\Gamma)_{\mathrm{sa}}$ ($j = 1, 2$). Note that $h_1, h_2$ commute and are self-adjoint.
- *(Lower map $\mathcal{N}(\mathbb{R}^2)|_{[-2, 2]^2} \to \mathcal{A}_{\mathrm{sa}}$)*: Every global Nash function $f \in \mathcal{N}(\mathbb{R}^2)$ is real-analytic on $\mathbb{R}^2$, so $F(\phi_1, \phi_2) := f(2\cos\phi_1, 2\cos\phi_2)$ is a real-valued real-analytic function on $\mathbb{T}^2$. Its Fourier coefficients $\hat{F}(m_1, m_2)$ decay exponentially and satisfy $\hat{F}(-m_1, -m_2) = \overline{\hat{F}(m_1, m_2)}$; hence $\iota(f) := \sum_{m_1, m_2 \in \mathbb{Z}} \hat{F}(m_1, m_2) \delta_{a_1^{m_1} a_2^{m_2}}$ converges absolutely in $\ell^1(\Gamma)_{\mathrm{sa}} \subseteq \mathcal{A}_{\mathrm{sa}}$ and defines a unital ring homomorphism $\iota \colon \mathcal{N}(\mathbb{R}^2)|_{[-2, 2]^2} \to \mathcal{A}_{\mathrm{sa}}$ sending $(x, y) \mapsto (h_1, h_2)$.
- *(Upper $*$-homomorphism $\mathcal{A} \to C([-2, 2]^2, \mathbb{C})$)*: The abelianization $\Gamma \twoheadrightarrow \Gamma^{\mathrm{ab}}$ induces a $*$-homomorphism $\chi \colon C^*(\Gamma) \twoheadrightarrow C^*(\Gamma^{\mathrm{ab}}) \cong C(\widehat{\Gamma^{\mathrm{ab}}}, \mathbb{C})$. Because $\bar{a}_1, \bar{a}_2$ are $\mathbb{Z}$-linearly independent in $\Gamma^{\mathrm{ab}}$, the subgroup $\langle \bar{a}_1, \bar{a}_2 \rangle \cong \mathbb{Z}^2$ embeds into $\Gamma^{\mathrm{ab}}$. Because $\mathbb{R}^2$ is a **divisible** (injective) abelian group, the standard inclusion $\langle \bar{a}_1, \bar{a}_2 \rangle \cong \mathbb{Z}^2 \hookrightarrow \mathbb{R}^2$ extends to a group homomorphism $\lambda \colon \Gamma^{\mathrm{ab}} \to \mathbb{R}^2$. Dualizing $\lambda$ gives a continuous group homomorphism
  $$\hat{\lambda} \colon \mathbb{R}^2 \longrightarrow \widehat{\Gamma^{\mathrm{ab}}}, \qquad \hat{\lambda}(t_1, t_2)(\gamma) := e^{i \langle (t_1, t_2),\, \lambda(\gamma) \rangle},$$
  satisfying $\hat{\lambda}(t_1, t_2)(\bar{a}_j) = e^{i t_j}$ for $j = 1, 2$. Composing $\hat{\lambda}$ with $(x, y) \mapsto (\arccos(x/2), \arccos(y/2))$ produces a continuous map $\sigma \colon [-2, 2]^2 \to \widehat{\Gamma^{\mathrm{ab}}}$ such that $\chi(h_1)(\sigma(x, y)) = 2\cos(\arccos(x/2)) = x$ and $\chi(h_2)(\sigma(x, y)) = y$. Hence $\pi := \sigma^* \circ \chi \colon \mathcal{A} \to C([-2, 2]^2, \mathbb{C})$ is a unital $*$-homomorphism sending $(h_1, h_2) \mapsto (x, y)$, and in particular maps every self-adjoint element of $\mathcal{A}$ into the real subring $C([-2, 2]^2, \mathbb{R})$.

Now let $G \mapsto S_G(x, y; u_1, \dots, u_m)$ be the real sandwich family on $X = [-2, 2]^2$ (companion-paper Theorem `D:t:real(1)`), fixing an arbitrary factor ordering in each monomial to view $S_G$ as a noncommutative polynomial system over $\mathbb{Z}\langle h_1, h_2\rangle$, and form the $*$-system $\widetilde{S}_G$ consisting of $S_G(h_1, h_2; X_1, \dots, X_m) = 0$ together with $X_t^* = X_t$ ($1 \le t \le m$).
- ($\Rightarrow$) If $G$ is a YES-instance, $S_G$ has a solution $u \in (\mathcal{N}(\mathbb{R}^2)|_{[-2, 2]^2})^m$. Since $h_1, h_2$ commute, $\iota(\mathcal{N}(\mathbb{R}^2)|_{[-2, 2]^2}) \subseteq \mathcal{A}_{\mathrm{sa}}$ is a commutative subring of self-adjoint elements, so $X_t := \iota(u_t)$ solves $\widetilde{S}_G$ in $\mathcal{A}$.
- ($\Leftarrow$) If $X \in \mathcal{A}^m$ solves $\widetilde{S}_G$, then because $\pi \colon \mathcal{A} \to C([-2, 2]^2, \mathbb{C})$ is a $*$-homomorphism into a commutative $*$-algebra and $X_t^* = X_t$, each $\pi(X_t)$ lies in $C([-2, 2]^2, \mathbb{R})$ and $(\pi(X_1), \dots, \pi(X_m))$ solves $S_G$ in $C([-2, 2]^2, \mathbb{R})$, forcing $G$ to be a YES-instance.

Hence $\mathrm{Eq}^*(\mathcal{A}; \delta_{a_1}, \delta_{a_2})$ is **$\Sigma^0_1$-hard**. $\blacksquare$

---

## 5. Rigorous Self-Audit & Kill Log

Every theorem above was subjected to adversarial stress-testing. Four subtle bugs/overclaims were caught and either killed or repaired:

| # | Draft Claim Attempted | How It Broke | Exact Repair Applied |
|---|---|---|---|
| **1** | For *every* uniform $K$-Banach algebra $\mathcal{A}$ over a $p$-adic field $K$, $y^\ell = 1 + \pi x^\ell$ ($\ell \nmid q$) defines the unit ball $\mathcal{A}^\circ$. | **KILLED.** If $\|\mathcal{A}\| \not\subseteq |K|$ (e.g., an element $x$ with $\|x\| = |\pi|^{-1/(2\ell)} > 1$), then $\|\pi x^\ell\| = |\pi|^{1/2} < 1$, so $(1 + \pi x^\ell)^{1/\ell}$ converges in $\mathcal{A}$ even though $\|x\| > 1$. | Repaired in **Theorem C.1(3)** by requiring $\|\mathcal{A}\| \subseteq |K|^{1/e} \cup \{0\}$ (automatic for all reduced $K$-affinoid algebras by BGR 6.2.1/4) and choosing a prime $\ell > e$ with $\ell \nmid q$, which forces $1 - \ell a/e < 0$ and $1 - \ell a/e \notin \frac{\ell}{e}\mathbb{Z}$. |
| **2** | Use Pas's quantifier elimination for $K((t))$ directly to show $\exists u \in K[[t]]^m\, P(a+t, u) = 0$ is first-order in $a \in K$. | **KILLED (gap).** The three-sorted Denef–Pas language has a residue map $\mathrm{res} \colon \mathcal{O}_L \to K$, *not* a constant cross-section $K \hookrightarrow \mathcal{O}_L$, so lifting $a \in K$ to a constant series $a \in K[[t]]$ is not directly expressible in $\mathcal{L}_{\mathrm{Pas}}$. | Replaced in **Lemma 4.1** by **Uniform Effective Artin Truncation** over $\mathrm{FL}_0$: strong Artin approximation + Gödel's Completeness/Compactness Theorem computably produces $\beta = \beta(P)$ such that solvability in $K\{t\}$ is equivalent to solvability in $K[t]/(t)^\beta$, which is a single existential $\mathcal{L}_{\mathrm{ring}}$-formula $\psi_\beta(a)$ in $K$. |
| **3** | Every Beurling ultradifferentiable algebra $\mathcal{E}^{(M_p)}(\overline{B^d_{\mathbb{R}}}, \mathbb{R})$ ($d \ge 2$) is $\Sigma^0_1$-hard via the real sandwich. | **KILLED for $M_p = p!$.** The real sandwich has $R_{\min} = \mathcal{N}(\mathbb{R}^d)|_{\overline{B^d_{\mathbb{R}}}}$ (global Nash functions, e.g., $(1 + x_1^2)^{-1}$), which are real-analytic but *not* entire; the Beurling analytic class $G^{(1)}(\overline{B^d_{\mathbb{R}}})$ contains only entire functions and does not contain $\mathcal{N}(\mathbb{R}^d)|_{\overline{B^d_{\mathbb{R}}}}$. | Separated complex ($R_{\min} = \mathbb{Q}[z]$, covering *all* log-convex Beurling/Roumieu classes) from real ($R_{\min} = \mathcal{N}(\mathbb{R}^d)|_{\overline{B^d_{\mathbb{R}}}}$, requiring $s > 1$ for Beurling $G^{(s)}$ and $(M_p/p!)^{1/p} \to \infty$ for $\mathcal{E}^{(M_p)}$) in **Theorem C.2**. |
| **4** | In Theorem C.3(3), the rank-2 $*$-equation sandwich holds for all rings $\mathbb{Q}[\Gamma] \subseteq \mathcal{A} \subseteq C^*(\Gamma)$ via the real Nash sandwich on $\mathcal{A}_{\mathrm{sa}}$ as a subring. | **KILLED (two errors).** (a) $\mathbb{Q}[\Gamma]$ does not contain non-polynomial Nash functions like $\sqrt{4 - h_1^2}$; (b) $\mathcal{A}_{\mathrm{sa}}$ is not a subring when $\mathcal{A}$ is noncommutative! | Repaired in **Theorem C.3(3)**: (a) replaced $\mathbb{Q}[\Gamma]$ by $\ell^1(\Gamma)$ (which contains all real-analytic functions of $h_1, h_2$ by exponential Fourier decay); (b) applied Theorem A.1 in the $*$-ring signature directly with $X_t^* = X_t$, noting that $\iota(\mathcal{N}(\mathbb{R}^2)|_{[-2,2]^2})$ is commutative in $\mathcal{A}_{\mathrm{sa}}$ while $\chi \colon \mathcal{A} \to C(\widehat{\Gamma^{\mathrm{ab}}}, \mathbb{C})$ is a $*$-homomorphism into a commutative $*$-algebra. Also proved existence of the continuous section $\sigma \colon [-2,2]^2 \to \widehat{\Gamma^{\mathrm{ab}}}$ rigorously via divisibility of $\mathbb{R}^2$. |

---

## 6. Open Frontiers Unlocked

1. **Higher-Dimensional Continuous $p$-Adic Functions $C(\mathbb{Z}_p^n, \mathbb{Q}_p)$ ($n \ge 2$):** Theorem C.1 proves $\mathrm{LA}(\mathbb{Z}_p^n, \mathbb{Q}_p)$ is decidable for *all* $n \ge 1$ and $C(\mathbb{Z}_p, \mathbb{Q}_p)$ is decidable for $n = 1$. In $n \ge 2$, the discontinuity locus $D$ of a definable nearest-point Skolem function has $\dim(D) \le n - 1$ rather than $0$. Is $\mathrm{H10}(C(\mathbb{Z}_p^2, \mathbb{Q}_p); z_1, z_2)$ decidable (via inductive ultrametric stratum gluing on the Cantor space $\mathbb{Z}_p^2$)?
2. **Low-Rank Simple Nuclear $C^*$-Algebras and $C^*(H_3(\mathbb{Z}))$:** Theorem C.3 resolves $A_{\theta_1} \otimes A_{\theta_2} \otimes A_{\theta_3} \otimes A_{\theta_4}$ (plain $\mathrm{Eq}$) and $A_{\theta_1} \otimes A_{\theta_2}$ ($\mathrm{Eq}^*$), as well as $C^*(H_5(\mathbb{Z}))$ ($\mathrm{Eq}^*$). What is the decidability status of a **single** irrational rotation algebra $A_\theta$ and of the $3$-dimensional discrete Heisenberg group $C^*$-algebra $C^*(H_3(\mathbb{Z}))$?
3. **The Subcritical Sobolev-Bounded Cliff $W^{1, p}(B^d) \cap L^\infty(B^d)$ ($1 \le p \le d$):** Sitting strictly between $C(\overline{B^d})$ (undecidable) and $L^\infty(B^d)$ (decidable), does the ACL property of $W^{1, p} \cap L^\infty$ preserve topological $H^1$/homotopy obstructions for $S'_G$, or does it allow a $W^{1, p}$-bounded solution?
4. **Nondiscrete Berkovich Algebras $\mathbb{C}_p\langle z\rangle$ (Plain $\mathrm{H10}$):** Theorem C.1(2) shows $\mathrm{LA}(\mathbb{Z}_p^n, \mathbb{C}_p)$ is decidable, while plain $\mathrm{H10}(\mathbb{C}_p\langle z\rangle; z)$ remains open due to the failure of power-root unit-ball definitions over nondiscrete value groups.
