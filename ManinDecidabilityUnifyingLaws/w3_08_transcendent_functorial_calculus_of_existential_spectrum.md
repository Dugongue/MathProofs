# The Functorial Calculus of the Existential Spectrum $\mathrm{Spec}_\exists$: How the Core Functors of Modern Mathematics Transform Decidability and Complexity

> **Status & Tagging Convention.** Every theorem, proposition, and corollary below is explicitly tagged **`[UNCONDITIONAL]`** (proved in full herein, using only explicitly cited classical theorems and unconditional companion results from this dossier) or **`[CONDITIONAL]`** (isolated strictly to explicitly marked remarks). Section 8 preserves an adversarial **Self-Audit & Kill Log** documenting five sharp counterexamples where naive functoriality fails.

---

## Abstract

Across twenty-eight prior studies spanning Diophantine geometry, real and non-Archimedean analysis, Lie theory, operator algebras, birational and derived algebraic geometry, noncommutative projective geometry, and Homological Mirror Symmetry, individual decidability dichotomies have been established one object class at a time. In this monograph we elevate those isolated boundaries into a **single, axiomatic, functorial calculus**: we define the **Existential Spectrum** $\mathrm{Spec}_\exists$ as a structured, partially ordered computability-and-base-change invariant on pointed algebraic structures and geometric witness functors, and we prove **six unconditional Functorial Transformation Laws** governing how $\mathrm{Spec}_\exists$ behaves under the fundamental operations of modern mathematics:

1. **Law 1 (The Colimit–Spectrum & Completion–Tilt Law — Master Theorem 1 `[UNCONDITIONAL]`):** Establishes the exact logical union formula, the uniform-target cocone criterion for persistence, the Stone/Henselian spectral-shattering criterion for collapse, and the **dual quantitative obstructions** separating upward colimit explosion (uncomputable minimal witness stage $\delta(w)$) from downward colimit collapse ($\Pi^0_1$-hardness of every stage defect $\Delta_i = \mathrm{Eq}(R_\infty) \setminus \mathrm{Eq}(R_i)$), together with Scholze tilting transfer.
2. **Law 2 (The Gabriel–Serre Tail-Quotient Inversion Law — Master Theorem 2 `[UNCONDITIONAL]`):** Proves a general categorical criterion for Gabriel localizations $\mathrm{GrMod}(A) \mapsto \mathrm{GrMod}(A)/\mathcal{T}_{\mathcal{F}}$ along a non-Noetherian cofinal filter $\{J_D\}$ with a left-prefix non-absorption guard—showing that tail-quotient localization is the **exact categorical inverse** of Law 1, inverting decidable connected graded isomorphism (Profile $\mathbf{0}$) into characteristic-free base-immune $\Sigma^0_1$-completeness (Profile $\mathbf{II}_\forall$).
3. **Law 3 (The Base-Change & Frobenius-Descent Law — Master Theorem 3 `[UNCONDITIONAL]`):** Establishes the exact transformation calculus of $\mathrm{Spec}_\exists$ across the four universal base-change profiles ($\mathbf{0}, \mathbf{I}, \mathbf{II}_0, \mathbf{II}_\forall$) under complexification $(-) \otimes_{\mathbb{Q}} \mathbb{C}$ and characteristic-$p$ reduction $(-) \otimes_{\mathbb{Z}} \overline{\mathbb{F}}_p$, isolating Frobenius-Orbit Collapse and the four mechanisms that breach local finiteness.
4. **Law 4 (The Central-Extension & Bounded-Cocycle Law — Master Theorem 4 `[UNCONDITIONAL]`):** Proves via Smith Normal Form and polynomial-bit binary integer encoding that central extensions $1 \to \mathbb{Z}^r \to \widetilde{G} \to G \to 1$ classified by bounded semialgebraic $2$-cocycles $H^2_{b,\mathrm{sa}}(G, \mathbb{Z}^r)$ strictly preserve $\exists\mathbb{R}$ decidability, whereas unbounded bilinear central quotients into $\mathbb{R}/\mathbb{Z}$ jump from $\exists\mathbb{R}$ to $\Sigma^0_1$-completeness.
5. **Law 5 (The Categorification & Derived-Invariance Law — Master Theorem 5 `[UNCONDITIONAL]`):** Characterizes when passing from a geometric or algebraic object to $D^b(\mathrm{Coh}(X))$, $\mathrm{Perf}(A)$, $D^\pi\mathcal{F}(M)$, $D^\pi\mathcal{W}(W)$, or $D^b(\mathrm{mod}\,KQ)$ preserves Profile $\mathbf{II}_0$, collapses to Profile $\mathbf{0}$, or upgrades to Profile $\mathbf{II}_\forall$.
6. **Law 6 (Two Brand-New Predictions Proved Directly From the Calculus — Theorems 6A & 6B `[UNCONDITIONAL]`):**
   - **Theorem 6A (The De-Compactification / Open-Complement Phase-Transition Law):** Proves that for **every** smooth projective variety $\overline{X}/\mathbb{Q}$ of general type (arbitrary dimension $n \ge 1$) and arbitrary proper closed subschemes $Z_1, Z_2 \subset \overline{X}$, open-complement isomorphism $(\overline{X} \setminus Z_1)_K \cong_K (\overline{X} \setminus Z_2)_K$ ($K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$) remains **unconditionally decidable** (Profile $\mathbf{0}$) via Zariski's Main Theorem and finite computable $\mathrm{Bir}(\overline{X})$; by contrast, on the projective closure $\overline{X}$ of the $\mathrm{SL}_2$-character variety $\mathrm{Char}_{\mathrm{SL}_2}(\Sigma_g)$ ($g \ge 4$), polarized pair isomorphism is Profile $\mathbf{0}$ while the open-complement functor $\overline{X} \setminus \overline{Z}_w$ liberates infinite-degree birational automorphisms and triggers an unconditional phase transition $\mathbf{0} \to \mathbf{II}_0$ (collapsing back to $\mathbf{0}$ over $\overline{\mathbb{F}}_p$).
   - **Theorem 6B (The Matrix-Invariance & Künneth Tensor-Product Super-Additivity Law):** Proves exact polynomial-time invariance $\deg_\exists(A \otimes_k M_n(k)) = \deg_\exists(A)$ for all unital rings $A$ and all $n \ge 1$; proves **strict super-additivity** ($\mathsf{Dec} \otimes \mathsf{Dec} \longrightarrow \Sigma^0_1$-hard) for **both** the pure algebraic tensor product $\otimes_{\mathbb{R}}$ and the completed $C^*$-tensor product $\widehat{\otimes}_\varepsilon$ of the unconditionally decidable $1$-dimensional rings $C([0,1], \mathbb{R})$ and $C(S^1, \mathbb{R})$; and proves the sharp **Non-Archimedean Stone-Space Counter-Theorem**: $C(\mathbb{Z}_p, \mathbb{Q}_p)^{\widehat{\otimes} n} \cong C(\mathbb{Z}_p^n, \mathbb{Q}_p)$ stays unconditionally decidable for all $n \ge 1$ because zero-dimensionality ($0 + 0 = 0$) is preserved under finite products.

---

### Master Functorial Transformation Table of $\mathrm{Spec}_\exists$

| Core Mathematical Functor $F$ | Input $\mathrm{Spec}_\exists$ | Output $\mathrm{Spec}_\exists(F(\cdot))$ | Exact Controlling Invariant | Governing Law |
| :--- | :--- | :--- | :--- | :--- |
| **Filtered Colimit** $\varinjlim_i R_i$ | $\Sigma^0_1$-hard stages | **Persists** ($\Sigma^0_1$) OR **Collapses** ($\mathsf{Rec}$) | Uniform target cocone $R_\infty \to R_{\max}$ vs. Stone/Henselian stalk shattering | **Law 1** (Thm 1) |
| **Completion & Tilt** $\widehat{R}_I$, $(\cdot)^\flat$ | $\Sigma^0_1$-hard | **Persists** (Tate, tilt, $W^{1,p\ge 2}$) OR **Collapses** ($L^\infty$, $W^{1,1}$) | Survival of connected valuation/$\pi_1$-target vs. hyperstonean/$\pi_0$ shattering | **Law 1** (Cor 1.2) |
| **Gabriel–Serre Quotient** $A \mapsto \mathrm{QGr}(A)$ | **Profile $\mathbf{0}$** (decidable) | **Profile $\mathbf{II}_\forall$** (char-free $\Sigma^0_1$-complete) | Non-Noetherian cofinal filter $\{J_D\}$ + left-prefix non-absorption | **Law 2** (Thm 2) |
| **Base Change** $\otimes_{\mathbb{Q}} \mathbb{C}$ / $\otimes_{\mathbb{Z}} \overline{\mathbb{F}}_p$ | **Profile $\mathbf{I}$** / **Profile $\mathbf{II}_0$** | **Profile $\mathbf{0}$** (finite-type / $\overline{\mathbb{F}}_p$ orbits) vs. **$\mathbf{II}_\forall$** | Finite-type atlas vs. ind-scheme trapping vs. local finiteness of $\overline{\mathbb{F}}_p$ | **Law 3** (Thm 3) |
| **Central Extension** $G \to \widetilde{G}$ vs. $G \to G/\mathbb{Z}$ | $\exists\mathbb{R}$ | **Preserves** $\exists\mathbb{R}$ ($\widetilde{G}$) vs. **Jumps** to $\Sigma^0_1$ ($H_3(\mathbb{R})/\mathbb{Z}$) | Bounded semialgebraic $H^2_{b,\mathrm{sa}}(G, \mathbb{Z}^r)$ vs. unbounded bilinear $\mathbb{R}/\mathbb{Z}$ cocycle | **Law 4** (Thm 4) |
| **Categorification** $D^b$, $\mathrm{Perf}$, $\mathcal{F}$, $\mathcal{W}$ | $\mathbf{0}$ / $\mathbf{II}_0$ | $\mathbf{0}$ (proj., $\mathcal{F}$, $KQ$), $\mathbf{II}_0$ (aff. $D^b$), $\mathbf{II}_\forall$ ($\mathrm{Perf}$, $\mathcal{W}$) | Rigid canonical/FM-partner lattice vs. loop-space/group-ring homological invariants | **Law 5** (Thm 5) |
| **De-Compactification** $\overline{X} \mapsto \overline{X} \setminus Z$ | **Profile $\mathbf{0}$** (proj. pair) | **Profile $\mathbf{0}$** (gen. type) vs. **Profile $\mathbf{II}_0$** (char. var.) | Finite computable $\mathrm{Bir}(\overline{X})$ vs. liberated infinite non-arithmetic $\mathrm{Aut}(U)$ | **Law 6A** (Thm 6A) |
| **Tensor / Matrix** $A \otimes M_n$, $A \otimes B$ | $\mathsf{Dec}$ / $\mathsf{Dec} \otimes \mathsf{Dec}$ | **Invariant** ($M_n$), **Jumps** ($\Sigma^0_1$, $[0,1]^2$), **Stays $\mathsf{Dec}$** ($\mathbb{Z}_p^2$) | Additive covering dimension $\dim(X \times Y) = \dim X + \dim Y$ crossing $\dim = 2$ | **Law 6B** (Thm 6B) |

---

## 1. Axiomatic Foundations: The Existential Spectrum $\mathrm{Spec}_\exists$

To formulate functorial transformation laws across both **first-order existential theories of algebraic structures** (rings, algebras, Lie groups, $C^*$-algebras) and **geometric/categorical equivalence problems** (varieties, derived categories, Fukaya categories), we unify both into a single partially ordered invariant.

### 1.1 Degrees, Probes, and the Four Universal Profiles

Let $\Sigma^*$ denote the countable set of finite strings over a fixed finite alphabet, let $(\mathcal{D}_m, \le_m)$ be the upper semilattice of many-one computability degrees of subsets of $\Sigma^*$, and let $(\mathcal{D}_p, \le_p)$ be the polynomial-time many-one refinement. We write $\mathsf{Rec} \subset \mathcal{D}_m$ for the class of decidable (computable) sets, inside which $\mathcal{D}_p$ resolves the fine algebraic-complexity chain
$$
\mathsf{P} \;\le_p\; \mathsf{NP} \;\le_p\; \mathrm{HT}(\mathbb{C}) \;\le_p\; \exists\mathbb{R} \;\le_p\; \mathsf{PSPACE} \;\subset\; \mathsf{Rec},
$$
while above $\mathsf{Rec}$ sit the computability tiers $\Sigma^0_1\text{-hard}$, $\Pi^0_1\text{-hard}$, and higher arithmetic degrees. We order $\mathcal{D} := \mathcal{D}_m \times \mathcal{D}_p$ lexicographically (priority on $\mathcal{D}_m$, refined by $\mathcal{D}_p$ inside $\mathsf{Rec}$).

#### Definition 1.1 (Pointwise Existential Degree and the Existential Spectrum $\mathrm{Spec}_\exists$)

1. **Pointed Algebraic Structures:** Let $\mathcal{L}$ be a finite algebraic signature (rings, $*$-rings, groups, Lie algebras, etc.). For a pointed $\mathcal{L}$-structure $\mathcal{A} = (A; \mathbf{c})$ with finite distinguished constant tuple $\mathbf{c} \in A^r$, let $\mathrm{Eq}_{\mathcal{L}}(\mathcal{A}) \subseteq \Sigma^*$ denote the set of finite conjunctions of atomic $\mathcal{L}(\mathbf{c})$-equations solvable in $A$ (i.e., $\mathrm{Th}_\exists^+(A; \mathbf{c})$). Its **pointwise existential degree** is
   $$
   \deg_\exists(\mathcal{A}) \;:=\; \big([\mathrm{Eq}_{\mathcal{L}}(\mathcal{A})]_m,\; [\mathrm{Eq}_{\mathcal{L}}(\mathcal{A})]_p\big) \;\in\; \mathcal{D}.
   $$
2. **Witness-Functor Problems:** Let $R_0 \in \{\mathbb{Z}, \mathbb{Q}, \mathbb{F}_p\}$. A **witness-functor problem** over $R_0$ is a computable family of functors $\mathcal{P} = \{\mathcal{W}_w : \mathbf{CRing}_{R_0} \to \mathbf{Set}\}_{w \in \Sigma^*}$ (or $\mathbf{Grpd}$), assigning to each commutative $R_0$-algebra $R$ the decision set
   $$
   \mathcal{P}(R) \;:=\; \{ w \in \Sigma^* : \mathcal{W}_w(R) \neq \emptyset \}.
   $$
   (Every functorial family of $\mathcal{L}$-structures $R \mapsto (\mathcal{A}(R); \mathbf{c}_R)$ is a special case via $\mathcal{W}_S(R) := \mathrm{Sol}_S(\mathcal{A}(R); \mathbf{c}_R)$.)
3. **The Existential Spectrum $\mathrm{Spec}_\exists(\mathcal{P})$:** Let $\mathbf{Test}_{R_0}$ be the canonical probe spectrum of test bases over $R_0$:
   $$
   \mathbf{Test}_{\mathbb{Z}} \;:=\; \big\{\mathbb{Z},\; \mathbb{Q},\; \overline{\mathbb{Q}},\; \mathbb{C},\; \mathbb{R},\; \mathbb{Q}_p,\; \mathbb{F}_q,\; \overline{\mathbb{F}}_p,\; \mathbf{CRing}_{\mathbb{Q}}^{\neq 0},\; \mathbf{CRing}^{\neq 0}\big\}
   $$
   (restricting to char-$0$ probes when $R_0 = \mathbb{Q}$ and char-$p$ probes when $R_0 = \mathbb{F}_p$). The **Existential Spectrum** of $\mathcal{P}$ is the profile map
   $$
   \mathrm{Spec}_\exists(\mathcal{P}) : \mathbf{Test}_{R_0} \longrightarrow \mathcal{D}, \qquad
   \mathrm{Spec}_\exists(\mathcal{P})(R) \;:=\; \deg_\exists(\mathcal{P}(R)),
   $$
   where for a class $\mathcal{C} \in \{\mathbf{CRing}_{\mathbb{Q}}^{\neq 0}, \mathbf{CRing}^{\neq 0}\}$, we write $\mathrm{Spec}_\exists(\mathcal{P})(\mathcal{C}) \ge \Sigma^0_1$ to mean that there exists a fixed $\Sigma^0_1$-complete set $S$ with $S \le_m \mathcal{P}(R)$ uniformly (in fact $\mathcal{P}(R) = S$ on the witness family) for **every** $R \in \mathcal{C}$.
4. **The Four Universal Spectral Profiles:** We classify $\mathrm{Spec}_\exists(\mathcal{P})$ into four canonical regimes:
   - **Profile $\mathbf{0}$ (Universally Decidable):** $\mathrm{Spec}_\exists(\mathcal{P})(K) \in \mathsf{Rec}$ for all field probes $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$ in $\mathbf{Test}_{R_0}$.
   - **Profile $\mathbf{I}$ (Base-Sensitive Chameleon):** $\mathrm{Spec}_\exists(\mathcal{P})(\mathbb{Q}) \ge \Sigma^0_1$ (or varies over Turing degrees as $k$ varies over arithmetic fields), while $\mathrm{Spec}_\exists(\mathcal{P})(K) \in \mathsf{Rec}$ for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p\}$.
   - **Profile $\mathbf{II}_0$ (Char-$0$ Base-Immune / Frobenius-Collapsible):** $\mathrm{Spec}_\exists(\mathcal{P})(\mathbf{CRing}_{\mathbb{Q}}^{\neq 0}) \ge \Sigma^0_1$, while $\mathrm{Spec}_\exists(\mathcal{P})(\overline{\mathbb{F}}_p) \in \mathsf{Rec}$.
   - **Profile $\mathbf{II}_\forall$ (Characteristic-Free Base-Immune):** $\mathrm{Spec}_\exists(\mathcal{P})(\mathbf{CRing}^{\neq 0}) \ge \Sigma^0_1$ (or over all nonzero Noetherian rings $R$, simultaneously in char $0$ and char $p$).

### 1.2 The Existential Interpretability Preorder

#### Proposition 1.1 (Functorial Sandwich Monotonicity — `[UNCONDITIONAL]`)

Let $\mathcal{L}$ be a finite algebraic signature.
1. If $\Phi : (A; \mathbf{c}) \rightsquigarrow (B; \mathbf{d})$ is an effective $\exists^+$-definable subquotient interpretation (meaning $(A; \mathbf{c})$ is isomorphic to $D/{\sim}$ for $\exists^+$-definable $D \subseteq B^d$ and $\exists^+$-congruence $\sim$, with term-represented constants), then $\deg_\exists(A; \mathbf{c}) \le_p \deg_\exists(B; \mathbf{d})$.
2. More generally, if $(R_{\min}; \mathbf{c}_{\min}) \xrightarrow{\iota} (Q; \mathbf{d}) \xrightarrow{\pi} (R_{\max}; \mathbf{c}_{\max})$ is a sandwich of $\mathcal{L}$-homomorphisms through an $\exists^+$-definable subquotient $Q$ of $(B; \mathbf{c})$, and $G \mapsto S_G$ is an $(R_{\min}, R_{\max})$-rigid family for $A \subseteq \mathbb{N}$, then $A \le_m \mathrm{Eq}_{\mathcal{L}}(B; \mathbf{c})$.

**Proof.** Immediate from Theorem A.1 of [w2_01_topos_sandwich_and_colimit_collapse.md](w2_01_topos_sandwich_and_colimit_collapse.md): translating each equation of $S(\mathbf{u}; \mathbf{d})$ into membership in $D$ and congruence modulo $\sim$ runs in polynomial time in $|S|$, and positive-existential truth is preserved forward along $\iota$ and $\pi$. $\blacksquare$

> **Why a Functorial Calculus Is Nontrivial.** Proposition 1.1 handles *interpretations*, which are monotone on $\deg_\exists$. By contrast, the six core functors of modern mathematics ($\varinjlim$, $\widehat{\;\cdot\;}$, $\mathrm{QGr}$, $\otimes_k K$, $\widetilde{G} \to G$, $D^b/\mathcal{F}/\mathcal{W}$, $X \setminus Z$, and $\otimes$) are **not** monotone on $\mathrm{Spec}_\exists$: they can preserve, collapse, invert, or super-additively amplify existential complexity. The six laws below give the exact mathematical invariants governing each transformation.

---

## 2. Law 1: The Colimit–Spectrum & Completion–Tilt Transformation Law

Let $\{(R_i; \mathbf{c}_i), \varphi_{ij} : R_i \to R_j\}_{i \le j \in I}$ be a directed system of pointed $\mathcal{L}$-structures over a directed poset $I$, with filtered colimit $(R_\infty; \mathbf{c}_\infty) := \varinjlim_{i \in I} (R_i; \mathbf{c}_i)$ and canonical maps $\varphi_i : R_i \to R_\infty$.

### Master Theorem 1 (The Colimit–Spectrum Criterion — `[UNCONDITIONAL]`)

1. **(Exact Union Identity):**
   $$
   \mathrm{Eq}_{\mathcal{L}}\!\left(\varinjlim_{i \in I} R_i;\, \mathbf{c}_\infty\right) \;=\; \bigcup_{i \in I} \mathrm{Eq}_{\mathcal{L}}(R_i; \mathbf{c}_i).
   $$
2. **(Colimit Persistence Criterion — Uniform Target Cocone):** Suppose there exist a stage $i_0 \in I$, pointed $\mathcal{L}$-structures $(R_{\min}; \mathbf{c}_{\min})$ and $(R_{\max}; \mathbf{c}_{\max})$, an $(R_{\min}, R_{\max})$-rigid family $G \mapsto S_G$ for a $\Sigma^0_1$-hard set $A$, an $\mathcal{L}$-homomorphism $\iota : (R_{\min}; \mathbf{c}_{\min}) \to (R_{i_0}; \mathbf{c}_{i_0})$, and a **compatible cocone** of $\mathcal{L}$-homomorphisms $\pi_i : (R_i; \mathbf{c}_i) \to (R_{\max}; \mathbf{c}_{\max})$ ($i \ge i_0$, equivalently a single $\mathcal{L}$-homomorphism $\pi_\infty : (R_\infty; \mathbf{c}_\infty) \to (R_{\max}; \mathbf{c}_{\max})$). Then
   $$
   \deg_\exists\!\left(\varinjlim_{i \in I} R_i;\, \mathbf{c}_\infty\right) \;\ge_m\; A \qquad (\Sigma^0_1\text{-hard persistence!}).
   $$
3. **(Colimit Collapse Criterion — Spectral / Stalk Shattering):** Suppose instead that $R_\infty = \varinjlim_i R_i$ is isomorphic to $\Gamma(X, \mathcal{O}_X)$ for a sheaf of rings $\mathcal{O}_X$ on a **compact Stone space** $X$ (including the one-point space $X = \{\mathrm{pt}\}$ for a single local ring). Then
   $$
   \mathrm{Eq}_{\mathcal{L}}(R_\infty; \mathbf{c}_\infty) \;=\; \bigcap_{x \in X} \mathrm{Eq}_{\mathcal{L}}(\mathcal{O}_{X, x}; \mathbf{c}_{\infty, x}).
   $$
   In particular, whenever stalkwise solvability over $X$ is uniformly decidable (e.g., via effective Artin approximation into a decidable base field, Rumely's local-global principle, or Michael zero-dimensional selection), $\deg_\exists(\varinjlim_i R_i; \mathbf{c}_\infty) \in \mathsf{Rec}$ **collapses**, even if every finite stage $R_i$ is $\Sigma^0_1$-hard.
4. **(Dual Quantitative Obstructions for Sequential Colimits $I = \mathbb{N}$):**
   - **(a) Upward Colimit Explosion (Decidable Stages $\to \Sigma^0_1$-Hard Colimit):** If $\mathcal{W}_w = \varinjlim_{d \in \mathbb{N}} \mathcal{W}_{w, d}$ is a computable filtered colimit of decidable finite-type stages whose colimit $\mathcal{P}(K) = \{w : \mathcal{W}_w(K) \neq \emptyset\}$ is $\Sigma^0_1$-hard, then the minimal witness-stage function $\delta(w) := \min\{d \in \mathbb{N} : \mathcal{W}_{w, d}(K) \neq \emptyset\}$ ($w \in \mathcal{P}(K)$) is **not bounded above by any total computable function**.
   - **(b) Downward Colimit Collapse ($\Sigma^0_1$-Hard Stages $\to$ Decidable Colimit):** If $R_\infty = \varinjlim_{i \in \mathbb{N}} R_i$ has decidable $\mathrm{Eq}_{\mathcal{L}}(R_\infty; \mathbf{c}_\infty)$, while at stage $i$ a computable family $G \mapsto S_G$ reduces a $\Sigma^0_1$-complete set $A$ to $\mathrm{Eq}_{\mathcal{L}}(R_i; \mathbf{c}_i)$ with $S_G \in \mathrm{Eq}_{\mathcal{L}}(R_\infty; \mathbf{c}_\infty)$ for all $G$ (e.g., every $S_G$ is stalkwise solvable), then the **stage-$i$ defect set**
     $$
     \Delta_i \;:=\; \mathrm{Eq}_{\mathcal{L}}(R_\infty; \mathbf{c}_\infty) \setminus \mathrm{Eq}_{\mathcal{L}}(R_i; \mathbf{c}_i)
     $$
     is **unconditionally $\Pi^0_1$-hard** (hence not computably enumerable), and no finite stage $i$ can capture $\mathrm{Eq}_{\mathcal{L}}(R_\infty; \mathbf{c}_\infty)$.

**Proof.**
(1) Since every atomic system $S(\mathbf{u}; \mathbf{c})$ has finitely many variables and equations, any solution $\mathbf{u} \in R_\infty^m$ lifts to a tuple in $R_i^m$ for some $i \in I$, and the finitely many equalities in $S$ hold at some later stage $j \ge i$; conversely, $\varphi_i$ preserves atomic equations.
(2) The composite $\varphi_{i_0} \circ \iota : R_{\min} \to R_\infty$ and $\pi_\infty : R_\infty \to R_{\max}$ form an $(R_{\min}, R_{\max})$-sandwich through $R_\infty$, so Proposition 1.1(2) gives $A \le_m \mathrm{Eq}_{\mathcal{L}}(R_\infty; \mathbf{c}_\infty)$.
(3) Immediate from the Stone-Space Stalk-to-Global Collapse Law (Theorem A.3 of [w2_01_topos_sandwich_and_colimit_collapse.md](w2_01_topos_sandwich_and_colimit_collapse.md)): every stalkwise solution extends to a clopen neighborhood, compactness extracts a finite clopen cover, disjointification eliminates all overlaps, and sheaf gluing yields a global solution.
(4a) If $\delta(w) \le f(w)$ for a total computable $f$, then $w \in \mathcal{P}(K) \iff \mathcal{W}_{w, f(w)}(K) \neq \emptyset$, making $\mathcal{P}(K)$ decidable, contradiction (cf. [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md), Theorem 2(2)).
(4b) Under the hypothesis, $S_G \in \mathrm{Eq}_{\mathcal{L}}(R_\infty; \mathbf{c}_\infty)$ for every $G$, while $S_G \in \mathrm{Eq}_{\mathcal{L}}(R_i; \mathbf{c}_i) \iff G \in A$. Hence $G \notin A \iff S_G \in \Delta_i$, giving a computable many-one reduction $\overline{A} \le_m \Delta_i$ from the $\Pi^0_1$-complete complement $\overline{A}$. $\blacksquare$

### Corollary 1.2 (Completions, Sobolev Closures, and Scholze Tilting — `[UNCONDITIONAL]`)

1. **(Non-Archimedean Berkovich vs. Stone Colimits):** Monsky–Washnitzer dagger algebras $K\langle z\rangle^\dagger = \varinjlim_{\rho \downarrow 1} K\langle z/\rho\rangle$ map compatibly onto $K\langle z\rangle$ (connected Berkovich Type-II Gauss valuation target) and **persist** at $\Sigma^0_1$-hard; by contrast, locally analytic functions $\mathrm{LA}(\mathcal{O}_K^n, K) = \varinjlim_r \prod_{a \in (\mathcal{O}_K/\pi^r)^n} K\langle (z-a)/\pi^r\rangle$ shatter into a sheaf on the Stone space $\mathcal{O}_K^n$ with Henselian stalks $K\{z_1, \dots, z_n\}$ and **collapse** to decidable in all dimensions $n \ge 1$ ([w2_01_topos_sandwich_and_colimit_collapse.md](w2_01_topos_sandwich_and_colimit_collapse.md), Theorem C.1).
2. **(Scholze Tilting Persistence):** For any $p$-adic field $K$ (or $\mathbb{C}_p$), the perfectoid Tate algebra $\mathcal{O}_K\langle z^{1/p^\infty}\rangle$ and its tilt $\mathcal{O}_{K^\flat}\langle z^{1/p^\infty}\rangle$ share the canonical residual target $\mathbb{F}_q[z^{1/p^\infty}]$ (modulo $\pi$ resp. $\pi^\flat$), so tilting $(\cdot)^\flat$ **preserves** $\Sigma^0_1$-hardness ([w2_02_inverted_dimension_sobolev_cliff_and_perfectoid_cstar.md](w2_02_inverted_dimension_sobolev_cliff_and_perfectoid_cstar.md), Theorem 4.1).
3. **(Analytic Completions — Regularity Cliff):** Completing $\mathbb{R}[x_1, \dots, x_d]$ ($d \ge 2$) in the $W^{1,p} \cap L^\infty$ norm preserves $\pi_1$-rigidity and $\Sigma^0_1$-hardness for all $p \ge 2$, whereas completing in $W^{1,1} \cap L^\infty$ (or $\mathrm{BV} \cap L^\infty$, or $L^\infty$ with hyperstonean spectrum) shatters $\pi_1$-rigidity into $\pi_0$-matching / Stone stalks and **collapses** to decidable ([w2_03_sobolev_below_2_padic_regularity_and_nondiscrete_tate.md](w2_03_sobolev_below_2_padic_regularity_and_nondiscrete_tate.md), Theorems 2.1–2.2).

---

## 3. Law 2: The Gabriel–Serre Tail-Quotient Inversion Law

Whereas Law 1 shows how filtered colimits can *collapse* $\Sigma^0_1$-hardness to decidability, we now prove that **Gabriel–Serre localization** along a non-Noetherian torsion filter performs the **exact reverse**: it turns a **Profile $\mathbf{0}$ (decidable)** algebra isomorphism problem into a **Profile $\mathbf{II}_\forall$ (characteristic-free base-immune $\Sigma^0_1$-complete)** categorical equivalence problem.

### Master Theorem 2 (The Gabriel–Serre Tail-Quotient Inversion Law — `[UNCONDITIONAL]`)

Let $R$ be any nonzero commutative ring.

1. **(Finite-Type Rigidity Before Localization — Profile $\mathbf{0}$):** For finitely presented **connected** $\mathbb{N}$-graded associative algebras $A = k_0\langle x_1, \dots, x_n\rangle / (r_1, \dots, r_m)$ ($\deg x_i = 1$, $k_0 \in \{\mathbb{Q}, \mathbb{F}_p\}$), the graded isomorphism functor $\underline{\mathrm{Isom}}_{\mathrm{gr}}(A, B)$ is a computable finite-type affine scheme over $k_0$. Consequently, graded isomorphism $A_K \cong_{\mathrm{gr}, K} B_K$ lies in **Profile $\mathbf{0}$** (unconditionally decidable over every $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$).
2. **(General Gabriel–Serre Quotient Equivalence Criterion):** Let $\pi : A \twoheadrightarrow A' = A/I_0$ be a surjective homomorphism of $\mathbb{N}$-graded associative $R$-algebras, and let $\mathcal{T}_{\mathcal{F}} \subseteq \mathrm{GrMod}(A)$ be the localizing Serre subcategory defined by a cofinal descending chain $\{J_D\}_{D \ge 1}$ of homogeneous two-sided ideals of $A$ (so $M \in \mathcal{T}_{\mathcal{F}} \iff \forall m \in M,\, \exists D \ge 1 : m \cdot J_D = 0$; e.g., $J_D = A_{\ge D}$ for Artin–Zhang $\mathrm{QGr}(A) = \mathrm{GrMod}(A)/\mathrm{Tors}(A)$). Let $\mathcal{T}_{\mathcal{F}'} \subseteq \mathrm{GrMod}(A')$ be the induced localizing subcategory, and let $\pi^* : \mathrm{GrMod}(A')/\mathcal{T}_{\mathcal{F}'} \hookrightarrow \mathrm{GrMod}(A)/\mathcal{T}_{\mathcal{F}}$ be the canonical full exact pullback embedding. Assume there exist a homogeneous element $w_0 \in I_0$ and a homogeneous **left-prefix guard** $s \in A_1$ such that:
   - **(a) Uniform Right-Annihilation:** $w_0 \cdot J_D = 0 \implies I_0 \cdot J_D = 0$ for every $D \ge 1$;
   - **(b) Left-Torsion Non-Absorption:** whenever $w_0 \notin \mathcal{T}_{\mathcal{F}}$, for every $D \ge 1$ there exists $u_D \in s \cdot J_D$ such that $u_D \cdot w_0 \notin \mathcal{T}_{\mathcal{F}}$.

   Then the following three conditions are **equivalent**:
   - **(i)** $I_0 \in \mathcal{T}_{\mathcal{F}}$ (equivalently, $\exists D \ge 1 : w_0 \cdot J_D = 0$);
   - **(ii)** $\pi^* : \mathrm{GrMod}(A')/\mathcal{T}_{\mathcal{F}'} \hookrightarrow \mathrm{GrMod}(A)/\mathcal{T}_{\mathcal{F}}$ is an equivalence of $R$-linear Grothendieck abelian categories;
   - **(iii)** $L\pi^* : D(\mathrm{GrMod}(A')/\mathcal{T}_{\mathcal{F}'}) \to D(\mathrm{GrMod}(A)/\mathcal{T}_{\mathcal{F}})$ is an equivalence of $R$-linear triangulated categories.
3. **(Profile Inversion $\mathbf{0} \longrightarrow \mathbf{II}_\forall$ and Noetherian Sharpness):**
   - Instantiating Part (2) with the computable family $(\widetilde{A}_M, \widetilde{A}'_M)$ of connected degree-$1$-generated finitely presented $\mathbb{N}$-graded algebras of [w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md](w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md) (Theorem 26) shows that applying the Artin–Zhang functor $A \mapsto \mathrm{QGr}(A)$ (and $D(\mathrm{QGr}(A))$) **inverts Profile $\mathbf{0}$ into Profile $\mathbf{II}_\forall$**: canonical $\mathrm{QGr}$-equivalence and derived $\mathrm{QGr}$-equivalence are unconditionally **$\Sigma^0_1$-complete over every nonzero commutative ring $R$** (simultaneously in all characteristics).
   - **Noetherian Sharpness:** By contrast, when $A$ is commutative (hence Noetherian, since $A$ is finitely generated), $\mathrm{QGr}(A) \simeq \mathrm{QCoh}(\mathrm{Proj}(A))$ and polarized isomorphism of $\mathrm{Proj}(A)$ remains in **Profile $\mathbf{0}$** ([w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md), Theorem 3). Thus **non-Noetherianity of the Gabriel filter** is the exact algebraic mechanism driving the inversion.

**Proof.**
(1) Any graded isomorphism $\phi : A_K \xrightarrow{\sim} B_K$ is uniquely determined by $\phi_1 \in \mathrm{GL}_n(K)$ preserving the finite-dimensional relation subspaces up to $d_{\max} = \max_j \deg r_j$, defining a computable finite-type affine scheme over $k_0$; decidability follows from Theorem 1 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) (see [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md), Theorem 18(1)).

(2) **(i) $\Rightarrow$ (ii), (iii):** If $I_0 \in \mathcal{T}_{\mathcal{F}}$, then $w_0 \cdot J_D = 0$ for some $D \ge 1$, so by (a), $I_0 \cdot J_D = 0$. For *every* graded right $A$-module $N$, $(N \cdot I_0) \cdot J_D = N \cdot (I_0 \cdot J_D) = 0$, hence $N \cdot I_0 \in \mathcal{T}_{\mathcal{F}}$. Thus the canonical quotient $N \twoheadrightarrow N / (N \cdot I_0)$ becomes an isomorphism $\pi_{\mathcal{F}}(N) \xrightarrow{\sim} \pi^*(\pi_{\mathcal{F}'}(N / N \cdot I_0))$ in $\mathrm{GrMod}(A)/\mathcal{T}_{\mathcal{F}}$. Since $\pi^*$ is full, faithful, and exact, it is an exact equivalence, and hence $L\pi^*$ is a triangulated equivalence.

**(ii) or (iii) $\Rightarrow$ (i):** Suppose $I_0 \notin \mathcal{T}_{\mathcal{F}}$; by (a), $w_0 \notin \mathcal{T}_{\mathcal{F}}$. Consider the cyclic graded right $A$-module $N := s A$. Because $\pi^*$ is a full exact embedding closed under subobjects and quotients, $\pi_{\mathcal{F}}(N)$ lies in the essential image of $\pi^*$ if and only if there exists a graded submodule $N' \subseteq s A$ with $(s A)/N' \in \mathcal{T}_{\mathcal{F}}$ and $N' \cdot I_0 \in \mathcal{T}_{\mathcal{F}}$. Given any such $N'$, applying the torsion condition to $s \in (s A)/N'$ yields $D \ge 1$ such that $s \cdot J_D \subseteq N'$. By (b), there exists $u_D \in s \cdot J_D \subseteq N'$ with $u_D \cdot w_0 \notin \mathcal{T}_{\mathcal{F}}$. Since $u_D \cdot w_0 \in N' \cdot I_0$, we have $N' \cdot I_0 \notin \mathcal{T}_{\mathcal{F}}$. Hence $\pi_{\mathcal{F}}(s A) \notin \mathrm{im}(\pi^*)$ (and taking $H^0$, $\pi_{\mathcal{F}}(s A)[0] \notin \mathrm{im}(L\pi^*)$).

(3) Immediate from Part (2) applied to Theorem 26 of [w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md](w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md) (where $J_D = \widetilde{A}_{\ge D}$, $w_0 = L q_0 R$, and $u_D = s^{D+1} \in s \cdot \widetilde{A}_{\ge D}$ satisfies $u_D \cdot w_0 \cdot t^k = s^{D+1} L q_0 R t^k \neq 0$ for all $k \ge 0$). $\blacksquare$

> **Categorical Duality Between Law 1 and Law 2.** In Law 1, taking a filtered colimit of *rings* $\varinjlim R_i$ shatters global obstructions into stalkwise solvability. In Law 2, taking the Gabriel quotient $\mathrm{GrMod}(A)/\mathcal{T}_{\mathcal{F}}$ takes the filtered colimit of *Hom-sets* $\varinjlim_{D \ge 1} \mathrm{Hom}_{\mathrm{Gr}}(J_D, N/t(N))$ over a non-Noetherian filter, internalizing the unbounded existential witness $\exists D \ge 1 : w_0 \cdot J_D = 0$ into the category itself!

---

## 4. Law 3: The Base-Change & Frobenius-Descent Transformation Law

We now codify the exact transformation rules of $\mathrm{Spec}_\exists(\mathcal{P})$ under the two fundamental base-change functors of algebraic geometry: **complexification / algebraic closure** $(-) \otimes_{\mathbb{Q}} \overline{K}$ and **characteristic-$p$ reduction** $(-) \otimes_{\mathbb{Z}} \overline{\mathbb{F}}_p$.

### Master Theorem 3 (The Base-Change & Frobenius-Descent Law — `[UNCONDITIONAL]`)

Let $\mathcal{P} = \{\mathcal{W}_w : \mathbf{CRing}_{R_0} \to \mathbf{Set}\}_{w \in \Sigma^*}$ be a computable witness-functor problem.

1. **(Finite-Type Collapse: $\mathbf{I} \xrightarrow{\;\otimes \overline{K}\;} \mathbf{0}$):** If each $\mathcal{W}_w$ is effectively represented by a finite-type Artin stack (resp. finite-type constructible set) over $R_0$, then $\mathrm{Spec}_\exists(\mathcal{P})(K) \in \mathsf{Rec}$ for every algebraically closed field $K$ over $R_0$ (resp. every $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$ over $R_0$).
2. **(Characteristic-$0$ Ind-Scheme Trapping: Profile $\mathbf{II}_0$):** If $R_0 = \mathbb{Q}$ and $\mathcal{P}$ satisfies base-change functoriality, finite-generation descent ($\mathcal{W}_w(k) = \varinjlim_{k_0 \subseteq k \text{ f.g.}} \mathcal{W}_w(k_0)$), rational completeness ($w \in S \implies \mathcal{W}_w(\mathbb{Q}) \neq \emptyset$ for a $\Sigma^0_1$-complete set $S$), and complex discrete-invariant soundness ($\mathcal{W}_w(\mathbb{C}) \neq \emptyset \implies w \in S$), then $\mathcal{P}(R) = S$ for **every** nonzero commutative $\mathbb{Q}$-algebra $R$ (so $\mathrm{Spec}_\exists(\mathcal{P})(\mathbf{CRing}_{\mathbb{Q}}^{\neq 0}) \ge \Sigma^0_1$).
3. **(Characteristic-$p$ Frobenius-Orbit Collapse: $\mathbf{II}_0 \xrightarrow{\;\otimes \overline{\mathbb{F}}_p\;} \mathbf{0}$):** Suppose $\mathcal{W}_w$ is a finite-point-set, $\mathrm{Hilb}^m$, or $\mathrm{Pic}^\tau$ orbit problem for a finitely generated subgroup $\Gamma \le \mathrm{Aut}(X)$ of a finite-type $\mathbb{Z}$-scheme $X$. Then over $\overline{\mathbb{F}}_p$ (any prime $p$), $\Gamma$ descends to a finite subfield $\mathbb{F}_q \subset \overline{\mathbb{F}}_p$, **every** $\Gamma$-orbit on finite subschemes / $\mathrm{Hilb}^m(\overline{\mathbb{F}}_p)$ / $\mathrm{Pic}^\tau(\overline{\mathbb{F}}_p)$ is **finite**, and $\mathrm{Spec}_\exists(\mathcal{P})(\overline{\mathbb{F}}_p) \in \mathsf{Rec}$ **collapses to decidable**.
4. **(Breaching Local Finiteness: Reaching Profile $\mathbf{II}_\forall$):** Characteristic-free base-immune $\Sigma^0_1$-hardness ($\mathrm{Spec}_\exists(\mathcal{P})(\mathbf{CRing}_{\mathrm{Noeth}}^{\neq 0}) \ge \Sigma^0_1$) is achieved unconditionally whenever the witness invariant escapes local finiteness of $\overline{\mathbb{F}}_p$ via any of four canonical mechanisms:
   - **(a) Laurent-polynomial ping-pong:** $F_2 \hookrightarrow \mathrm{SL}_2(R[t, t^{-1}])$ ([w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md), Theorem 11);
   - **(b) Noncommutative derived categories:** $\mathrm{Perf}(R[\Gamma])$ ([w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md), Theorem 12);
   - **(c) Non-Noetherian Gabriel quotients:** $\mathrm{QGr}(\widetilde{A}_M)$ (Master Theorem 2 / [w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md](w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md), Theorem 26);
   - **(d) Wrapped Fukaya categories:** $D^\pi\mathcal{W}(T^* M^4; R) \simeq \mathrm{Perf}(C_{-*}(\Omega M^4; R))$ ([w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md](w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md), Theorem 31(3)).

**Proof.**
Part (1) is Theorem 1 and Part (2) is Theorem 2 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md). Part (3) is Theorem 9 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) together with Theorem 10 of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md): because $\overline{\mathbb{F}}_p = \bigcup_{r \ge 1} \mathbb{F}_{p^r}$ is locally finite, the finite generating set of $\Gamma$ and any given finite subscheme/point $P \in \mathrm{Hilb}^m(X)(\overline{\mathbb{F}}_p)$ are simultaneously defined over a single finite field $\mathbb{F}_{p^r}$, so $\Gamma \cdot P \subseteq \mathrm{Hilb}^m(X)(\mathbb{F}_{p^r})$ is finite and computably enumerable by breadth-first search. Part (4) combines the four cited unconditional constructions, each of which traps a $\Sigma^0_1$-complete Adyan–Rabin or reversible-TM invariant that survives reduction modulo every maximal ideal $\mathfrak{m} \subset R$ regardless of $\mathrm{char}(R/\mathfrak{m})$. $\blacksquare$

---

## 5. Law 4: The Central-Extension & Bounded-Cocycle Law

We next establish the exact cohomological transformation law for **covering spaces and central extensions** of connected real Lie groups, explaining why non-linearity *per se* does **not** trigger undecidability: boundedness of the defining $2$-cocycle is the sharp switch.

### Master Theorem 4 (The Central-Extension & Bounded-Cocycle Law — `[UNCONDITIONAL]`)

Let $G = \mathbf{G}(\mathbb{R})^0$ be a connected real linear algebraic group (so $\deg_\exists(G; \cdot, C) \le_p \exists\mathbb{R}$ for every finite algebraic constant set $C$).

1. **(Bounded Semialgebraic $2$-Cocycle Invariance: $H^2_{b,\mathrm{sa}}$ Preserves $\exists\mathbb{R}$):** Let
   $$
   1 \longrightarrow \mathbb{Z}^r \longrightarrow \widetilde{G} \xrightarrow{\;\pi\;} G \longrightarrow 1
   $$
   be a central extension realized on a global section $s : G \to \widetilde{G}$ ($\widetilde{G} = G \times \mathbb{Z}^r$ as sets, with multiplication $(g, m) \cdot (h, n) = (gh, m + n + c(g, h))$) whose $2$-cocycle $c : G \times G \to \mathbb{Z}^r$ is **bounded and computably semialgebraic**: there exists $B \in \mathbb{N}$ such that $c(G \times G) \subseteq [-B, B]^r$, and for each $v \in [-B, B]^r \cap \mathbb{Z}^r$, the fiber $c^{-1}(v) \subseteq G \times G$ is defined by an explicit semialgebraic formula over $\mathbb{Q}$. Then for **every** finite set of constants $C \subset \widetilde{G}$ with algebraic $G$-coordinates and integer $\mathbb{Z}^r$-coordinates:
   $$
   \mathrm{Th}_\exists^+(\widetilde{G}; \cdot, C) \;\le_p\; \exists\mathbb{R} \qquad (\text{in particular, unconditionally DECIDABLE!}).
   $$
   Consequently, $\widetilde{\mathrm{SL}_2(\mathbb{R})}$, $\widetilde{\mathrm{SE}(2)}$, and **every** universal cover $\widetilde{G}$ of a connected real semisimple Lie group satisfy $\deg_\exists(\widetilde{G}; \cdot, C_{\widetilde{G}}) = \exists\mathbb{R}$.
2. **(Unbounded Bilinear Central-Quotient Jump: $\exists\mathbb{R} \longrightarrow \Sigma^0_1$-Complete):** By contrast, let $H_3(\mathbb{R})$ be the $3$-dimensional real Heisenberg group (for which $\deg_\exists(H_3(\mathbb{R}); \cdot, C) = \exists\mathbb{R}$), and pass to the central quotient $H_3(\mathbb{R})/\mathbb{Z}$ ($1 \to \mathbb{R}/\mathbb{Z} \to H_3(\mathbb{R})/\mathbb{Z} \to \mathbb{R}^2 \to 1$, governed by the **unbounded** bilinear commutator pairing $\omega((x_1, y_1), (x_2, y_2)) = x_1 y_2 - y_1 x_2 \pmod{\mathbb{Z}}$). Then with four constants $\{X_1, X_{\sqrt{2}}, Y_1, Y_{\sqrt{2}}\}$:
   $$
   \deg_\exists\big(H_3(\mathbb{R})/\mathbb{Z};\; \cdot,\; \{X_1, X_{\sqrt{2}}, Y_1, Y_{\sqrt{2}}\}\big) \;=\; \Sigma^0_1\text{-complete} \quad (\equiv_m \mathrm{HT}(\mathbb{Z})).
   $$

**Proof.**
(1) Let $\mathcal{S}$ be a finite system of $k$ group word equations $w_j(\tilde{x}_1, \dots, \tilde{x}_m; C) = 1$ ($1 \le j \le k$) in $\widetilde{G}$, of total word length $L := \sum_{j=1}^k |w_j|$. Writing each unknown as $\tilde{x}_i = (g_i, n_i) \in G \times \mathbb{Z}^r$, multiplying out each word $w_j$ in $G \times \mathbb{Z}^r$ (expanding inversions via $(g, n)^{-1} = (g^{-1}, -n - c(g, g^{-1}))$) decomposes $\mathcal{S}$ into:
- the $k$ base equations $w_j(g_1, \dots, g_m; \pi(C)) = 1$ in the real linear algebraic group $G$ (polynomial equations over $\overline{\mathbb{Q}} \cap \mathbb{R}$); AND
- the linear integer system in $n = (n_1, \dots, n_m) \in \mathbb{Z}^{mr}$:
  $$
  A n \;=\; b - \Phi(g_1, \dots, g_m),
  $$
  where $A \in M_{kr \times mr}(\mathbb{Z})$ is the exponent-sum matrix of $\mathcal{S}$ (with $\|A\|_\infty \le L$), $b \in \mathbb{Z}^{kr}$ is the constant-coordinate sum, and each coordinate of $\Phi(g_1, \dots, g_m) \in \mathbb{Z}^{kr}$ is a sum of at most $2 L$ evaluations of $c(\cdot, \cdot)$ on prefix products of $g_1, \dots, g_m$ and $\pi(C)$.

Crucially, because $c(G \times G) \subseteq [-B, B]^r$, every coordinate of $\Phi(g)$ lies in the **polynomially bounded** integer interval $[-2 L B, 2 L B]$. Compute the **Smith Normal Form** $U A V = D = \mathrm{diag}(d_1, \dots, d_s, 0, \dots, 0)$ in polynomial time (Kannan–Bachem), where $U \in \mathrm{GL}_{kr}(\mathbb{Z})$, $V \in \mathrm{GL}_{mr}(\mathbb{Z})$, and $\|U\|_\infty, |d_\ell| \le 2^{\mathrm{poly}(|\mathcal{S}|)}$. Setting $y := U(b - \Phi(g)) \in \mathbb{Z}^{kr}$, an integer solution $n \in \mathbb{Z}^{mr}$ exists **if and only if**:
1. $y_\ell = 0$ for all $s < \ell \le kr$; and
2. for each $1 \le \ell \le s$, there exists $q_\ell \in \mathbb{Z}$ with $y_\ell = d_\ell q_\ell$.

Since $\|y\|_\infty \le kr \|U\|_\infty (\|b\|_\infty + 2 L B) \le 2^{P(|\mathcal{S}|)}$ for a fixed polynomial $P$, every required quotient $q_\ell$ satisfies $|q_\ell| \le 2^{P(|\mathcal{S}|)}$. We therefore encode each $q_\ell$ in $\exists\mathbb{R}$ using $P(|\mathcal{S}|) + 1$ real variables $s_\ell, e_{\ell, 0}, \dots, e_{\ell, P(|\mathcal{S}|)-1}$ constrained by $s_\ell^2 = 1$, $e_{\ell, t}(e_{\ell, t} - 1) = 0$, and $q_\ell = s_\ell \sum_{t=0}^{P(|\mathcal{S}|)-1} 2^t e_{\ell, t}$. Likewise, each of the at most $2 L$ cocycle evaluations $z_a = c(u_a, v_a) \in [-B, B]^r$ is encoded by introducing an indicator disjunction over the fixed finite box $[-B, B]^r \cap \mathbb{Z}^r$ (replacing each disjunction $\bigvee_{v} \psi_v$ by a polynomial product or indicator variables $\delta_{a, v} \in \{0, 1\}$ with $\sum_v \delta_{a, v} = 1$, using the explicit semialgebraic definitions of $c^{-1}(v)$). The resulting $\exists\mathbb{R}$-formula has size $\mathrm{poly}(|\mathcal{S}|)$ and is satisfiable over $\mathbb{R}$ iff $\mathcal{S}$ is solvable in $\widetilde{G}$. The universal-cover corollaries for $\widetilde{\mathrm{SL}_2(\mathbb{R})}, \widetilde{\mathrm{SE}(2)}$, and all semisimple universal covers follow via the bounded semialgebraic Iwasawa/Milnor–Domic–Toledo $2$-cocycles ([w1_06_nonreductive_trichotomy_universal_covers_and_so3q.md](w1_06_nonreductive_trichotomy_universal_covers_and_so3q.md), Theorem 2).

(2) Theorem 3 of [w1_05_universal_connected_lie_group_dichotomy.md](w1_05_universal_connected_lie_group_dichotomy.md): the commutator equation $[X_1, y] = 1$ in $H_3(\mathbb{R})/\mathbb{Z}$ cuts out the exact integer lattice $\mathbb{Z} \subset \mathbb{R}$, and the incommensurable pair $\{X_1, X_{\sqrt{2}}, Y_1, Y_{\sqrt{2}}\}$ synthesizes full ring arithmetic on $\mathbb{Z}$. $\blacksquare$

---

## 6. Law 5: The Categorification & Derived-Invariance Law

Passing from a geometric or algebraic object to its derived or Fukaya category is a non-monotone operation on $\mathrm{Spec}_\exists$ that cleanly splits into **four structural regimes**.

### Master Theorem 5 (The Categorification & Derived-Invariance Law — `[UNCONDITIONAL]`)

1. **(Affine Derived Faithfulness — Preserves Profile $\mathbf{II}_0$):** For reduced affine Noetherian schemes $X, Y$ over any field $k$, $D^b(\mathrm{Coh}(X)) \simeq_k D^b(\mathrm{Coh}(Y)) \iff X \cong_k Y$. Consequently, $X \mapsto D^b(\mathrm{Coh}(X))$ **preserves Profile $\mathbf{II}_0$** (unconditionally $\Sigma^0_1$-hard over every char-$0$ field $k$, including $\mathbb{C}$).
2. **(Projective & Compact Fukaya Collapse — Preserves Profile $\mathbf{0}$):** Let $X, Y/\mathbb{Q}$ be smooth projective varieties belonging to any of the following classes:
   - **(a) Canonical/Anticanonical Rigidity:** Fano varieties, canonically polarized varieties, or minimal smooth projective surfaces of general type (Bondal–Orlov / Kawamata: $D^b(X) \simeq D^b(Y) \implies X \cong Y$);
   - **(b) Effective Arithmetic Torelli / Finite Fourier–Mukai Partner Lattice:** Abelian varieties of arbitrary dimension $g \ge 1$ (Orlov + Grunewald–Segal), K3, Enriques, and bielliptic surfaces (Bridgeland–Maciocia + Discriminant-Kernel Bypass), minimal ruled surfaces including Uehara's torsion elliptic ruled exception (Good-Reduction Torsion Injection), and Jacobian or $p_g = 0$ minimal properly elliptic surfaces;
   - **(c) Compact Symplectic Tori (A-Side Mirror):** Polarized rational symplectic tori $(T^{2g}, \omega, B)$ ($g \ge 1$) over the Novikov field $\Lambda_{\mathbb{C}}$ (Abouzaid HMS + Bosch–Lütkebohmert + Orlov + Grunewald–Segal).

   Then derived / compact Fukaya equivalence $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ (resp. $D^\pi\mathcal{F}(T^{2g}, \omega_1, B_1) \simeq_{\Lambda_{\mathbb{C}}} D^\pi\mathcal{F}(T^{2g}, \omega_2, B_2)$) lies in **Profile $\mathbf{0}$** (unconditionally decidable over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, resp. $\Lambda_{\mathbb{C}}$).
3. **(Noncommutative & Wrapped Categorification Upgrade — $\mathbf{II}_0 \longrightarrow \mathbf{II}_\forall$):** Passing from commutative affine $D^b(\mathrm{Coh}(X))$ to **noncommutative perfect complexes** $\mathrm{Perf}(R[\Gamma])$ or to **wrapped Fukaya categories** $D^\pi\mathcal{W}(T^* M^4; R) \simeq \mathrm{Perf}(C_{-*}(\Omega M^4; R))$ (for closed spin $4$-manifolds $M^4$, and simultaneously exact Weinstein symplectomorphism of $T^* M^5$) **upgrades Profile $\mathbf{II}_0$ to Profile $\mathbf{II}_\forall$**: equivalence is unconditionally $\Sigma^0_1$-hard over **every** nonzero commutative Noetherian ring $R$ (all characteristics).
4. **(Representation-Theoretic Sharpness — Wild $\neq$ Undecidable):** For arbitrary finite acyclic quivers $Q_1, Q_2$ (including **all wild** quivers) over any algebraically closed field $K$ of any characteristic, and for smooth gentle algebras / $2$-dimensional partially wrapped Fukaya categories $D^\pi\mathcal{W}(\Sigma, \Lambda; \eta)$, unbounded derived / quasi-equivalence lies in **Profile $\mathbf{0}$** (unconditionally decidable).

**Proof.**
Synthesizes the unconditional results across our algebraic-geometric and symplectic series: Part (1) is Theorem 6 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md); Part (2) combines Theorem 3 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md), Theorem 13 of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md), Theorems 16 and 19 of [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md), Theorem 25 of [w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md](w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md), and Theorem 31(1) of [w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md](w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md); Part (3) combines Theorem 12 of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md) and Theorem 31(3)–(4) of [w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md](w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md); Part (4) is Theorem 33(3)–(4) of [w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md](w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md). $\blacksquare$

---

## 7. Law 6: Brand-New Predictions & Unconditional Proofs Directly From the Calculus

A genuinely predictive functorial calculus must generate **new, previously unproved theorems** about functors not yet analyzed in the dossier. We apply our framework to two fundamental operations—**de-compactification (open complements $\overline{X} \mapsto \overline{X} \setminus Z$)** and **tensor products ($A \mapsto A \otimes B$)**—and prove both resulting phase transitions unconditionally.

---

### 7.1 Prediction A: The De-Compactification / Open-Complement Phase-Transition Law

Laws 3 and 5 reveal a stark contrast between **projective varieties** (Profile $\mathbf{0}$) and **affine / quasi-affine varieties** (Profile $\mathbf{II}_0$). The calculus predicts that the **open-complement (de-compactification) functor** $(\overline{X}, Z) \mapsto \overline{X} \setminus Z$ triggers a sharp phase transition $\mathbf{0} \to \mathbf{II}_0$ **if and only if** removing the boundary liberates an infinite non-arithmetic birational automorphism group $\mathrm{Aut}(\overline{X} \setminus Z) \subseteq \mathrm{Bir}(\overline{X})$—and conversely, **general-type varieties must be completely immune to de-compactification**! We now prove both halves unconditionally.

#### Theorem 6A (The De-Compactification / Open-Complement Phase-Transition Law — `[UNCONDITIONAL]`)

1. **(General-Type Immunity to De-Compactification — Profile $\mathbf{0}$):** Let $\overline{X}/\mathbb{Q}$ be **any** smooth projective variety of **general type** (of arbitrary dimension $n \ge 1$), presented by homogeneous equations over $\mathbb{Q}$, and let $Z_1, Z_2 \subset \overline{X}$ be **any** two proper closed subschemes defined over $\mathbb{Q}$. Then for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, deciding whether the open complements are isomorphic as algebraic varieties over $K$,
   $$
   (\overline{X} \setminus Z_1)_K \;\cong_K\; (\overline{X} \setminus Z_2)_K,
   $$
   is **unconditionally DECIDABLE** (Profile $\mathbf{0}$, uniformly in $n, \overline{X}, Z_1, Z_2$).
2. **(Infinite-$\mathrm{Bir}$ De-Compactification Phase Transition — $\mathbf{0} \longrightarrow \mathbf{II}_0 \longrightarrow \mathbf{0}$):** Let $X := \mathrm{Char}_{\mathrm{SL}_2}(\Sigma_g) \subset \mathbb{A}^N$ ($g \ge 4$) be the affine $\mathrm{SL}_2$-character variety of a closed orientable surface of genus $g$ over $\mathbb{Q}$, let $\overline{X} \subset \mathbb{P}^N$ be its projective closure with hyperplane polarization $\mathcal{O}_{\overline{X}}(1)$, let $D_\infty := \overline{X} \setminus X_{\mathrm{sm}}$ be the boundary-plus-singular locus, and let $w \mapsto P_w \subset X_{\mathrm{sm}}(\mathbb{Q})$ be the computable family of finite rational point-sets indexing a $\Sigma^0_1$-complete set $\mathcal{W} \subseteq \Sigma^*$ from [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) (Theorems 2 and 8). Set $\overline{Z}_w := D_\infty \cup P_w \subset \overline{X}$. Then:
   - **(Before De-Compactification — Compact Polarized Pair):** Deciding polarized pair isomorphism
     $$
     \big(\overline{X},\, \mathcal{O}_{\overline{X}}(1),\, \overline{Z}_w\big)_K \;\cong_K\; \big(\overline{X},\, \mathcal{O}_{\overline{X}}(1),\, \overline{Z}_1\big)_K
     $$
     lies in **Profile $\mathbf{0}$** (unconditionally decidable over every $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$).
   - **(After De-Compactification — Open Complement):** Applying the open-complement functor $\overline{X} \setminus \overline{Z}_w = X_{\mathrm{sm}} \setminus P_w$ **jumps $\mathrm{Spec}_\exists$ from Profile $\mathbf{0}$ to Profile $\mathbf{II}_0$**: for **every** nonzero commutative $\mathbb{Q}$-algebra $R$ (including $\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p$),
     $$
     (\overline{X} \setminus \overline{Z}_w)_R \;\cong_R\; (\overline{X} \setminus \overline{Z}_1)_R \quad\Longleftrightarrow\quad w \in \mathcal{W} \qquad (\Sigma^0_1\text{-hard!}),
     $$
     while base-changing to $\overline{\mathbb{F}}_p$ collapses $(\overline{X} \setminus \overline{Z}_w)_{\overline{\mathbb{F}}_p} \cong_{\overline{\mathbb{F}}_p} (\overline{X} \setminus \overline{Z}_1)_{\overline{\mathbb{F}}_p}$ back to **Profile $\mathbf{0}$** (decidable).

#### Proof of Theorem 6A

**Part (1):** Because $\overline{X}$ is smooth projective of general type over $\mathbb{Q}$, Theorem 16 of [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md) unconditionally computes a pluricanonical integer $m \ge 1$ such that the rational map $\pi : \overline{X} \dashrightarrow X_{\mathrm{can}} \subset \mathbb{P}^{D_m}$ onto the canonical model $X_{\mathrm{can}} = \mathrm{Proj}\, R(\overline{X}, K_{\overline{X}})$ is an explicit birational map, and $\mathrm{Aut}_{\mathbb{Q}}(X_{\mathrm{can}}) \subseteq \mathrm{PGL}_{D_m + 1}$ is a computable **$0$-dimensional (finite)** algebraic group scheme over $\mathbb{Q}$ (since $\overline{X}$ is of general type, $\mathrm{Bir}_{\mathbb{C}}(\overline{X}) \cong \mathrm{Aut}_{\mathbb{C}}(X_{\mathrm{can}})$ is finite by Matsumura–Iitaka). Computing the finite set of $\overline{\mathbb{Q}}$-points of the $0$-dimensional scheme $\mathrm{Aut}_{\mathbb{Q}}(X_{\mathrm{can}})$ over a computable number field $L/\mathbb{Q}$ yields the **complete finite list** of all birational self-maps
$$
\mathrm{Bir}_{\mathbb{C}}(\overline{X}) \;=\; \mathrm{Bir}_{\overline{\mathbb{Q}}}(\overline{X}) \;=\; \big\{ \psi_1, \dots, \psi_M \big\}, \qquad \psi_j := \pi^{-1} \circ \bar{\psi}_j \circ \pi : \overline{X}_L \dashrightarrow \overline{X}_L,
$$
together with their explicit inverses $\psi_j^{-1}$.

Now let $U_1 := \overline{X} \setminus Z_1$ and $U_2 := \overline{X} \setminus Z_2$ (nonempty dense Zariski opens of $\overline{X}$). Every algebraic isomorphism $\phi : (U_1)_K \xrightarrow{\sim} (U_2)_K$ over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$ is a birational automorphism of $\overline{X}_K$, hence coincides on a dense open subset with $\psi_j$ for some unique $j \in \{1, \dots, M\}$. Thus $(U_1)_K \cong_K (U_2)_K$ holds **if and only if** there exists $j \in \{1, \dots, M\}$ such that $\psi_j$ restricts to an isomorphism $(U_1)_L \xrightarrow{\sim} (U_2)_L$.

For each fixed $j \in \{1, \dots, M\}$, compute via Gröbner-basis saturation the closed graph $\Gamma_j := \overline{\Gamma_{\psi_j}} \subset \overline{X}_L \times \overline{X}_L$ with its two proper birational projections $p_1, p_2 : \Gamma_j \to \overline{X}_L$. Because $\overline{X}_L$ is **smooth** (hence normal), **Zariski's Main Theorem** implies that $p_1 : p_1^{-1}(U_1) \to U_1$ is an isomorphism if and only if every fiber $p_1^{-1}(x)$ ($x \in U_1$) is finite (dimension $0$). By Chevalley's upper semicontinuity of fiber dimension, the locus
$$
E_1(\psi_j) \;:=\; \big\{ x \in \overline{X}_L : \dim p_1^{-1}(x) \ge 1 \big\}
$$
is a computable closed subset of $\overline{X}_L$ (computable explicitly by Gröbner elimination / flattening stratification on $p_1 : \Gamma_j \to \overline{X}_L$), and likewise $E_2(\psi_j) := \{ y \in \overline{X}_L : \dim p_2^{-1}(y) \ge 1 \}$. Therefore, $\psi_j$ restricts to an isomorphism $(U_1)_L \xrightarrow{\sim} (U_2)_L$ **if and only if**:
1. $E_1(\psi_j) \subseteq Z_1$ (so $\psi_j$ is regular on $U_1$, i.e., $p_1 : p_1^{-1}(U_1) \xrightarrow{\sim} U_1$);
2. $E_2(\psi_j) \subseteq Z_2$ (so $\psi_j^{-1}$ is regular on $U_2$, i.e., $p_2 : p_2^{-1}(U_2) \xrightarrow{\sim} U_2$); and
3. $p_1^{-1}(U_1) = p_2^{-1}(U_2)$ as open subsets of $\Gamma_j$, equivalently $\sqrt{I(p_1^{-1}(Z_1))} = \sqrt{I(p_2^{-1}(Z_2))}$ in $\Gamma_j$.

Each of (1)–(3) is decidable by Gröbner-basis radical ideal membership over the number field $L$. Testing all $j \in \{1, \dots, M\}$ unconditionally decides $(U_1)_K \cong_K (U_2)_K$.

**Part (2):**
- *Compact polarized pair:* As in Theorem 3(1) of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md), compute the complete linear system $H^0(\overline{X}, \mathcal{O}_{\overline{X}}(1))$ of dimension $D + 1$, embedding $\overline{X} \hookrightarrow \mathbb{P}^D$ with saturated homogeneous ideal $J_{\overline{X}}$ and saturated ideals $J_{\overline{Z}_w}, J_{\overline{Z}_1} \supseteq J_{\overline{X}}$. A polarized pair isomorphism $(\overline{X}, \mathcal{O}_{\overline{X}}(1), \overline{Z}_w)_K \xrightarrow{\sim} (\overline{X}, \mathcal{O}_{\overline{X}}(1), \overline{Z}_1)_K$ is uniquely given by $[g] \in \mathrm{PGL}_{D+1}(K)$ satisfying $g^*(J_{\overline{X}}) = J_{\overline{X}}$ and $g^*(J_{\overline{Z}_1}) = J_{\overline{Z}_w}$, which is a computable finite-type affine $\mathbb{Q}$-scheme inside $\mathrm{GL}_{D+1}$. By Master Theorem 3(1), this lies in **Profile $\mathbf{0}$** (decidable over $\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q$).
- *Open complement:* We have $\overline{X} \setminus \overline{Z}_w = X_{\mathrm{sm}} \setminus P_w = U_w$. By Theorems 2 and 8 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md), $(U_w)_R \cong_R (U_1)_R \iff w \in \mathcal{W}$ for every nonzero commutative $\mathbb{Q}$-algebra $R$ (Profile $\mathbf{II}_0$). Over $\overline{\mathbb{F}}_p$, since $\mathrm{Aut}_{\overline{\mathbb{F}}_p}(X_{\mathrm{sm}})$ acts through the finitely generated group $\Gamma$ descending to a finite field $\mathbb{F}_q$, Frobenius-Orbit Collapse (Master Theorem 3(3)) collapses the orbit problem back to decidable. $\blacksquare$

---

### 7.2 Prediction B: The Matrix-Invariance & Künneth Tensor-Product Super-Additivity Law

How does $\mathrm{Spec}_\exists$ behave under the **tensor product functor** $(A, B) \mapsto A \otimes B$? Our calculus predicts **three** distinct regimes:
1. Tensoring with a finite-dimensional matrix algebra $M_n(k)$ must be **strictly invariant** ($\equiv_p$);
2. Tensoring two decidable $1$-dimensional Archimedean continuous-function rings must be **strictly super-additive** ($\mathsf{Dec} \otimes \mathsf{Dec} \longrightarrow \Sigma^0_1$-hard) because covering dimension is additive ($\dim([0,1] \times [0,1]) = 1 + 1 = 2$) and crosses the real-analytic $\pi_1$-rigidity cliff—and by the Sandwich Theorem, this must happen **already for the pure algebraic tensor product $\otimes_{\mathbb{R}}$**!
3. Tensoring two decidable $p$-adic Stone-space rings $C(\mathbb{Z}_p, \mathbb{Q}_p)$ must **NOT** jump, because $0 + 0 = 0$ preserves Stone-space zero-dimensionality!

We now prove all parts unconditionally.

#### Theorem 6B (Matrix Invariance & Künneth Tensor-Product Super-Additivity Law — `[UNCONDITIONAL]`)

1. **(Exact Matrix Stabilization Invariance):** Let $R$ be **any** associative unital ring (or $*$-ring, or $C^*$-algebra) with finite constant tuple $\mathbf{c} \in R^r$, and let $n \ge 1$. Let $E_{11}, S \in M_n(R)$ be the matrix unit and cyclic permutation matrix. Then
   $$
   \deg_\exists\big(M_n(R);\, \mathbf{c} \cdot I_n, E_{11}, S\big) \;=\; \deg_\exists(R; \mathbf{c}) \qquad (\text{exact } \equiv_p\text{-invariance!}).
   $$
   In particular, for any $k$-algebra $A$ ($k$ a field), $A \mapsto A \otimes_k M_n(k)$ strictly preserves $\deg_\exists$.
2. **(Archimedean Super-Additivity: $\mathsf{Dec} \otimes \mathsf{Dec} \longrightarrow \Sigma^0_1$-Hard):**
   - **(Decidable $1$D Factors):** Both $\mathrm{H10}\big(C([0,1], \mathbb{R});\, t\big)$ and $\mathrm{H10}\big(C(S^1, \mathbb{R});\, \cos\theta, \sin\theta\big)$ are **unconditionally DECIDABLE**.
   - **(Super-Additivity of Pure Algebraic AND Completed Tensor Products):** Yet **every** ring $R$ in the tensor-product chains
     $$
     C([0,1], \mathbb{R}) \otimes_{\mathbb{R}} C([0,1], \mathbb{R}) \;\hookrightarrow\; C([0,1], \mathbb{R}) \widehat{\otimes}_\varepsilon C([0,1], \mathbb{R}) \;\cong\; C([0,1]^2, \mathbb{R})
     $$
     (with constants $t \otimes 1, 1 \otimes t$) and
     $$
     C(S^1, \mathbb{R}) \otimes_{\mathbb{R}} C(S^1, \mathbb{R}) \;\hookrightarrow\; C(S^1, \mathbb{R}) \widehat{\otimes}_\varepsilon C(S^1, \mathbb{R}) \;\cong\; C(\mathbb{T}^2, \mathbb{R})
     $$
     (with constants $\cos\theta_1, \sin\theta_1, \cos\theta_2, \sin\theta_2$) is **unconditionally $\Sigma^0_1$-hard**! In particular, $\deg_\exists$ is **strictly super-additive** under both $\otimes_{\mathbb{R}}$ and $\widehat{\otimes}_\varepsilon$.
3. **(Non-Archimedean Stone-Space Counter-Theorem: $\mathsf{Dec} \widehat{\otimes} \mathsf{Dec} \longrightarrow \mathsf{Dec}$):** By sharp contrast, for every prime $p$ and every $n \ge 1$, the $n$-fold completed $p$-adic Banach tensor product of the decidable ring $C(\mathbb{Z}_p, \mathbb{Q}_p)$ satisfies
   $$
   C(\mathbb{Z}_p, \mathbb{Q}_p)^{\widehat{\otimes}_{\mathbb{Q}_p}\, n} \;\cong\; C(\mathbb{Z}_p^n, \mathbb{Q}_p),
   $$
   and $\mathrm{H10}\big(C(\mathbb{Z}_p^n, \mathbb{Q}_p);\, z_1, \dots, z_n\big)$ remains **unconditionally DECIDABLE** for **all** $n \ge 1$!
4. **(Simple Nuclear $C^*$-Tensor Amplification):** For irrational rotation $C^*$-algebras $A_{\theta_i}$ (whose single-copy $\mathrm{Eq}^*$ decidability is open), the minimal $C^*$-tensor product $A_{\theta_1} \otimes_{\min} A_{\theta_2}$ has unconditionally $\Sigma^0_1$-hard $\mathrm{Eq}^*$, and $A_{\theta_1} \otimes_{\min} \cdots \otimes_{\min} A_{\theta_4}$ has unconditionally $\Sigma^0_1$-hard plain $\mathrm{Eq}$.

#### Proof of Theorem 6B

**Part (1):**
- *Lower bound ($\deg_\exists(R; \mathbf{c}) \le_p \deg_\exists(M_n(R); \mathbf{c} I_n, E_{11}, S)$):* The centralizer $D := \{X \in M_n(R) : X E_{11} = E_{11} X \land X S = S X\}$ is an $\exists^+$-definable subring of $M_n(R)$ equal to $R \cdot I_n \cong R$, carrying $\mathbf{c} \cdot I_n \leftrightarrow \mathbf{c}$. Proposition 1.1(1) gives $\mathrm{Eq}(R; \mathbf{c}) \le_p \mathrm{Eq}(M_n(R); \mathbf{c} I_n, E_{11}, S)$.
- *Upper bound ($\deg_\exists(M_n(R); \mathbf{c} I_n, E_{11}, S) \le_p \deg_\exists(R; \mathbf{c})$):* Given any finite system of atomic polynomial equations $\mathcal{S}(X_1, \dots, X_m; \mathbf{c} I_n, E_{11}, S) = 0$ in $M_n(R)$ (introducing auxiliary variables to reduce every term to binary additions and multiplications $U + V = W$ and $U V = W$, which increases size linearly), replace each matrix variable $X_i$ by $n^2$ scalar variables $(x_{i, ab})_{1 \le a, b \le n}$ in $R$ and expand each binary matrix equation entrywise ($n^2$ scalar equations per matrix equation, using the known $\{0, 1\}$-entries of $E_{11}, S$ and the diagonal entries $\mathbf{c}$ of $\mathbf{c} I_n$). Since $n$ is fixed, this is a polynomial-time many-one reduction to $\mathrm{Eq}(R; \mathbf{c})$ (and for $*$-rings, $(X^*)_{ab} = (x_{ba})^*$ preserves the $*$-signature verbatim).

**Part (2):**
- *Decidability of $C([0,1], \mathbb{R})$ and $C(S^1, \mathbb{R})$:* Let $P(t; u_1, \dots, u_m) = 0$ be a finite polynomial system over $\mathbb{Z}[t, u_1, \dots, u_m]$, defining the real algebraic set $V := \{(t, u) \in [0, 1] \times \mathbb{R}^m : P(t, u) = 0\}$ with projection $\pi : V \to [0, 1]$. By Collins's effective **Cylindrical Algebraic Decomposition (CAD)** over $\mathbb{R}$ (and Hardt's semialgebraic triviality theorem), we computably partition $[0, 1]$ into finitely many real algebraic points $0 = t_0 < t_1 < \dots < t_N = 1$ and open intervals $I_r = (t_{r-1}, t_r)$ ($1 \le r \le N$) such that over each $I_r$, the semialgebraic set $\pi^{-1}(I_r)$ decomposes into finitely many computable path-connected components $K_{r, 1}, \dots, K_{r, k_r}$, each of which is a semialgebraically trivial fiber bundle $\pi|_{K_{r, \alpha}} : K_{r, \alpha} \to I_r$ over $I_r$ with path-connected fibers. We claim that $P(t; u) = 0$ has a continuous solution $u \in C([0, 1], \mathbb{R})^m$ **if and only if** there exists a sequence of components $(\alpha_1, \dots, \alpha_N)$ satisfying:
  1. $\overline{K_{1, \alpha_1}} \cap \pi^{-1}(0) \neq \emptyset$ and $\overline{K_{N, \alpha_N}} \cap \pi^{-1}(1) \neq \emptyset$; and
  2. for every interior node $1 \le r \le N - 1$, the exact point-matching intersection is nonempty:
     $$
     \overline{K_{r, \alpha_r}} \;\cap\; \overline{K_{r+1, \alpha_{r+1}}} \;\cap\; \pi^{-1}(t_r) \;\neq\; \emptyset.
     $$
  - ($\Rightarrow$) Given a continuous section $u : [0, 1] \to V$, for each $1 \le r \le N$ the connected image $u(I_r)$ lies in a unique connected component $K_{r, \alpha_r}$ of $\pi^{-1}(I_r)$. By continuity, $q_r := u(t_r) \in \pi^{-1}(t_r)$ lies in $\overline{K_{1, \alpha_1}}$ for $r = 0$, in $\overline{K_{N, \alpha_N}}$ for $r = N$, and simultaneously in $\overline{K_{r, \alpha_r}} \cap \overline{K_{r+1, \alpha_{r+1}}}$ for every $1 \le r \le N - 1$.
  - ($\Leftarrow$) Conversely, given points $q_0 \in \overline{K_{1, \alpha_1}} \cap \pi^{-1}(0)$, $q_N \in \overline{K_{N, \alpha_N}} \cap \pi^{-1}(1)$, and $q_r \in \overline{K_{r, \alpha_r}} \cap \overline{K_{r+1, \alpha_{r+1}}} \cap \pi^{-1}(t_r)$ ($1 \le r \le N - 1$), the **Semialgebraic Curve Selection Lemma** yields for each $r$ continuous sections $\gamma_r^- : [t_{r-1}, t_{r-1} + \varepsilon] \to \overline{K_{r, \alpha_r}}$ starting at $\gamma_r^-(t_{r-1}) = q_{r-1}$ and $\gamma_r^+ : [t_r - \varepsilon, t_r] \to \overline{K_{r, \alpha_r}}$ ending at $\gamma_r^+(t_r) = q_r$ (with $\varepsilon > 0$ small). Because $\pi|_{K_{r, \alpha_r}} : K_{r, \alpha_r} \to I_r$ is a trivial fiber bundle with path-connected fibers, $\gamma_r^-(t_{r-1} + \varepsilon)$ and $\gamma_r^+(t_r - \varepsilon)$ are joined by a continuous section over $[t_{r-1} + \varepsilon, t_r - \varepsilon]$ inside $K_{r, \alpha_r}$. Since consecutive interval sections meet at the identical point $q_r$ at each $t_r$, they glue directly into a global continuous section $u \in C([0, 1], \mathbb{R})^m$ solving $P(t; u) = 0$.

  Because each closure $\overline{K_{r, \alpha}}$ is explicitly semialgebraic, conditions (1)–(2) are first-order $\mathrm{RCF}$ sentences decidable by Tarski–Seidenberg quantifier elimination, and testing all finitely many tuples $(\alpha_1, \dots, \alpha_N)$ unconditionally decides $\mathrm{H10}(C([0,1], \mathbb{R}); t)$. For $C(S^1, \mathbb{R})$ (with $\cos\theta, \sin\theta$), the identical argument on a cyclic CAD partition of $S^1$ with the cyclic matching condition $\overline{K_{N, \alpha_N}} \cap \overline{K_{1, \alpha_1}} \cap \pi^{-1}(t_0) \neq \emptyset$ unconditionally decides $\mathrm{H10}(C(S^1, \mathbb{R}); \cos\theta, \sin\theta)$.
- *$\Sigma^0_1$-hardness of both $\otimes_{\mathbb{R}}$ and $\widehat{\otimes}_\varepsilon$:* For $[0,1]^2$, we have the canonical chain of unital $\mathbb{R}$-algebra homomorphisms
  $$
  \mathbb{R}[x_1, x_2] \;\hookrightarrow\; C([0,1], \mathbb{R}) \otimes_{\mathbb{R}} C([0,1], \mathbb{R}) \;\hookrightarrow\; C([0,1]^2, \mathbb{R})
  $$
  sending $x_1 \mapsto t \otimes 1 \mapsto (t_1, t_2) \mapsto t_1$ and $x_2 \mapsto 1 \otimes t \mapsto (t_1, t_2) \mapsto t_2$. By the $2$-dimensional real continuous-function sandwich (Theorem 3.1 of [w2_02_inverted_dimension_sobolev_cliff_and_perfectoid_cstar.md](w2_02_inverted_dimension_sobolev_cliff_and_perfectoid_cstar.md) and Theorem C.2 of [w2_01_topos_sandwich_and_colimit_collapse.md](w2_01_topos_sandwich_and_colimit_collapse.md)), there is a computable $(\mathbb{R}[x_1, x_2], C([0,1]^2, \mathbb{R}))$-rigid family $G \mapsto S_G$ for $\mathrm{H10}(\mathbb{Z})$. By Proposition 1.1(2), **every** intermediate ring—including the pure algebraic tensor product $C([0,1], \mathbb{R}) \otimes_{\mathbb{R}} C([0,1], \mathbb{R})$ and its completion $C([0,1]^2, \mathbb{R})$—is unconditionally $\Sigma^0_1$-hard! The exact same sandwich
  $$
  \mathbb{R}[\cos\theta_1, \sin\theta_1, \cos\theta_2, \sin\theta_2] \;\hookrightarrow\; C(S^1, \mathbb{R}) \otimes_{\mathbb{R}} C(S^1, \mathbb{R}) \;\hookrightarrow\; C(\mathbb{T}^2, \mathbb{R}) \longrightarrow C([0,1]^2, \mathbb{R})
  $$
  (restricting to an embedded closed disc $B^2 \subset \mathbb{T}^2$ with polynomial coordinate chart) proves unconditional $\Sigma^0_1$-hardness for $C(S^1, \mathbb{R}) \otimes_{\mathbb{R}} C(S^1, \mathbb{R})$ and $C(\mathbb{T}^2, \mathbb{R})$.

**Part (3):** For compact ultrametric spaces $X, Y$, the completed non-Archimedean Banach tensor product satisfies $C(X, \mathbb{Q}_p) \widehat{\otimes}_{\mathbb{Q}_p} C(Y, \mathbb{Q}_p) \cong C(X \times Y, \mathbb{Q}_p)$ (e.g., via Mahler / locally constant bases), hence $C(\mathbb{Z}_p, \mathbb{Q}_p)^{\widehat{\otimes} n} \cong C(\mathbb{Z}_p^n, \mathbb{Q}_p)$. By the **Inverted Dimension Spectrum Law** (Theorem 2.1 of [w2_02_inverted_dimension_sobolev_cliff_and_perfectoid_cstar.md](w2_02_inverted_dimension_sobolev_cliff_and_perfectoid_cstar.md)), $\mathrm{H10}(C(\mathbb{Z}_p^n, \mathbb{Q}_p); z_1, \dots, z_n)$ is unconditionally decidable for **all** $n \ge 1$.

**Part (4):** Theorem C.3 of [w2_01_topos_sandwich_and_colimit_collapse.md](w2_01_topos_sandwich_and_colimit_collapse.md). $\blacksquare$

---

## 8. Adversarial Self-Audit & Kill Log

Every candidate functorial law in this monograph was actively stress-tested for counterexamples. Five naive drafts were killed and replaced by the sharp theorems above:

| # | Killed Naive Claim | Exact Counterexample / Flaw | Unconditional Repair |
| :--- | :--- | :--- | :--- |
| **1** | *"When a filtered colimit $\varinjlim R_i$ collapses $\Sigma^0_1$-hard stages to decidable, the escape-stage function $\eta(S)$ is uncomputably unbounded."* | **Direction error:** A computable bound on $\eta(S)$ would reduce a *decidable* set ($\mathrm{Eq}(R_\infty)$) to an *undecidable* set ($\mathrm{Eq}(R_{f(S)})$), which is not a contradiction! | **Master Theorem 1(4):** Split into the exact dual pair: **upward** (decidable $\to \Sigma^0_1$) forces uncomputable $\delta(w)$; **downward** ($\Sigma^0_1 \to$ decidable) forces **$\Pi^0_1$-hardness** of every stage defect $\Delta_i = \mathrm{Eq}(R_\infty) \setminus \mathrm{Eq}(R_i)$. |
| **2** | *"Passing from a linear Lie group $G$ to a non-linear universal cover $\widetilde{G}$ jumps $\deg_\exists$ from $\exists\mathbb{R}$ to $\Sigma^0_1$."* | $\widetilde{\mathrm{SL}_2(\mathbb{R})}$ and $\widetilde{\mathrm{SE}(2)}$ are non-linear yet **unconditionally decidable ($\exists\mathbb{R}$-complete)**! | **Master Theorem 4:** The exact switch is **bounded semialgebraic $2$-cocycles** $H^2_{b,\mathrm{sa}}(G, \mathbb{Z}^r)$ (preserves $\exists\mathbb{R}$) vs. **unbounded bilinear $\mathbb{R}/\mathbb{Z}$-cocycles** ($H_3(\mathbb{R})/\mathbb{Z}$, jumps to $\Sigma^0_1$). |
| **3** | *"De-compactification $\overline{X} \mapsto \overline{X} \setminus Z$ always jumps projective decidability to $\Sigma^0_1$-hardness."* | On any smooth projective variety $\overline{X}$ of **general type**, $\mathrm{Bir}(\overline{X})$ is finite and computable, so $(\overline{X} \setminus Z_1)_K \cong_K (\overline{X} \setminus Z_2)_K$ stays **decidable** for *all* proper closed $Z_1, Z_2$! | **Theorem 6A:** Proved both halves—general-type immunity via Zariski's Main Theorem, vs. $\mathbf{0} \to \mathbf{II}_0$ phase transition when $\mathrm{Bir}(\overline{X})$ is infinite and non-arithmetic ($\overline{\mathrm{Char}_{\mathrm{SL}_2}(\Sigma_g)}$). |
| **4** | *"Tensoring two infinite-dimensional decidable function algebras always jumps to $\Sigma^0_1$-hardness."* | $C(\mathbb{Z}_p, \mathbb{Q}_p) \widehat{\otimes}_{\mathbb{Q}_p} C(\mathbb{Z}_p, \mathbb{Q}_p) \cong C(\mathbb{Z}_p^2, \mathbb{Q}_p)$ stays **unconditionally decidable**! | **Theorem 6B:** Pinpointed the exact topological Künneth invariant: $\dim([0,1]^2) = 1 + 1 = 2$ crosses the real $\pi_1$-cliff (even for pure $\otimes_{\mathbb{R}}$), whereas $\dim(\mathbb{Z}_p^2) = 0 + 0 = 0$ preserves Stone-space zero-dimensionality. |
| **5** | *"In Theorem 6B(2), gluing $1$D continuous sections at an interior CAD node $t_r$ only requires $p_r^+, p_{r+1}^-$ to lie in the same connected component $F_{r, \beta_r}$ of $\pi^{-1}(t_r)$."* | A path inside $\pi^{-1}(t_r)$ connecting $p_r^+ \neq p_{r+1}^-$ has constant $t$-coordinate $t_r$ and is **not** a continuous section over $[0,1]$! | **Proof of Theorem 6B(2):** Replaced component-matching by the exact point-intersection condition $\overline{K_{r, \alpha_r}} \cap \overline{K_{r+1, \alpha_{r+1}}} \cap \pi^{-1}(t_r) \neq \emptyset$, which is still first-order in $\mathrm{RCF}$ and glues sections **on the nose** via Curve Selection + Hardt trivialization. |

---

## 9. Open Frontiers of the Functorial Calculus

1. **The Derived-Morita & Hochschild-Cohomology Transfer Law:** Determine when the Hochschild-cohomology / center functor $A \mapsto Z(A), HH^*(A)$ or **tilting / derived Morita equivalence** $A \mapsto \mathrm{End}_{D^b(A)}(T^\bullet)$ preserves vs. collapses $\mathrm{Spec}_\exists$ across arbitrary finite-dimensional and smooth noncommutative algebras (extending Theorem 33 of [w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md](w3_07_pioneer_homological_mirror_symmetry_cluster_algebras_and_quiver_moduli.md) beyond hereditary and gentle algebras).
2. **Global Nilpotency $\mathrm{QGr}(B) = 0$ & Abstract Connected $\mathrm{QGr}$-Inversion:** Upgrade Law 2 from *canonical* $\pi_M^*$ equivalence to *abstract* $R$-linear equivalence $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$ for connected $\mathbb{N}$-graded algebras by resolving the global connected nilpotency problem $B_{\ge D} = 0$ via $2$D aperiodic tiling complexes (bypassing the Square-Zero and Aperiodic-Nilsemigroup barriers of [w3_06_unconditional_hk4_nonminimal_surfaces_and_global_qgr_nilpotency.md](w3_06_unconditional_hk4_nonminimal_surfaces_and_global_qgr_nilpotency.md), Theorem 30).
3. **Quantization & Deformation Functors ($\hbar$-Deformation $\mathcal{O}(X) \mapsto \mathcal{O}_\hbar(X)$):** Formulate and prove a **Law 7 (Deformation-Quantization Law)** for $\mathrm{Spec}_\exists$ under star-product / Kontsevich deformation quantization and $q$-deformation—explaining how passing from commutative $C(\mathbb{T}^2)$ ($\Sigma^0_1$-hard) to noncommutative $A_\theta$ (open for a single copy!) or from $\mathbb{C}[x,y]$ to the Weyl algebra $A_1(\mathbb{C})$ transforms existential solvability.
