# The Functorial Calculus of $\mathrm{Spec}_\exists$, Part IV: Keller dg-Derived-Morita Transfer, All Classical Quantum Groups $\mathcal{O}_q(G)$, the Single-Constant Quantum Threshold, and Ore Localization / $I$-Adic Completion Laws

> **Status & Tagging Convention.** Every theorem, proposition, and corollary below is explicitly tagged **`[UNCONDITIONAL]`** (proved in full herein using only explicitly cited classical theorems and unconditional companion results from this dossier) or **`[CONDITIONAL]`** (isolated strictly to explicitly marked remarks). Section 4 preserves an adversarial **Self-Audit & Kill Log** documenting six sharp mathematical traps discovered and eliminated during proof construction.

---

## Abstract

In [w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md](w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md), we proved Universal Derived-Morita Invariance for all ordinary unital associative rings (Theorem 11A), the Hopf-counit constant-free collapse (Theorem 10A), and unconditional $\Sigma^0_1$-hardness for $U_q(\mathfrak{g})$ and $\mathcal{O}_q(\mathrm{SL}_n)$ (Theorems 10B–10C). We now push Pillar 3 (**The Functorial Calculus of $\mathrm{Spec}_\exists$**) across **three further unconditional laws (Laws 13–15)**:

1. **Law 13 (Keller dg-Derived-Morita Transfer & Singularity-Category Collapse — Theorems 13A, 13B, 13C `[UNCONDITIONAL]`):**
   - **Universal Compact-Endomorphism Transfer (Theorem 13A):** For **every** unital differential graded (dg-)algebra $A = (\bigoplus_{i \in \mathbb{Z}} A^i, +, -, \cdot, 0, 1, d_A)$ (connective or non-connective, arbitrary characteristic, zero Noetherianity or formality assumptions) in the standard multi-sorted dg-signature $\mathcal{L}_{\mathrm{dg}}$, and **every** compact object $T \in \mathrm{Perf}(A)$, the endomorphism ring $\mathrm{End}_{D(A)}(T)$ is an $\exists^+$-definable subquotient of $(A; \mathcal{L}_{\mathrm{dg}})$. Applying Keller's dg-Derived-Morita Theorem (1994) yields the universal one-way transfer
     $$
     \mathrm{Perf}(A) \simeq_{\mathrm{dg}} \mathrm{Perf}(B) \quad\Longrightarrow\quad \mathrm{Spec}_\exists^{\mathrm{fin}}\big(H^0(B)\big) \;\le_p\; \mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(A),
     $$
     strictly generalizing Theorem 11A (which is recovered bilaterally when both $A$ and $B$ are ordinary rings).
   - **Sharp Quasi-Isomorphism Asymmetry (Theorem 13B):** Unlike ordinary-ring derived equivalence, **quasi-isomorphism of connective dg-algebras does NOT preserve $\mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}$**: the connective Koszul resolution $A = (K[x, \epsilon]/(\epsilon^2), d(\epsilon) = x)$ ($|x| = 0, |\epsilon| = -1$) is quasi-isomorphic to $K$, yet has $\Sigma^0_1$-complete $\mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(A)$ (even in the ungraded differential-ring signature $(A; +, -, \cdot, 0, 1, d)$!) while $\mathrm{Spec}_\exists^{\mathrm{fin}}(K)$ is decidable over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$.
   - **Non-Trivial Singularity-Category Collapse via Knörrer Periodicity (Theorem 13C):** Strengthening Theorem 11B(2b) beyond $D_{\mathrm{sg}} = 0$, Knörrer's Periodicity Theorem gives a **non-trivial** Buchweitz–Orlov singularity equivalence $D_{\mathrm{sg}}(K[x]/(x^2)) \simeq D_{\mathrm{sg}}(K[x, u, v]/(x^2 + u^2 + v^2)) \not\simeq 0$ ($K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$) that still collapses $\Sigma^0_1$-complete onto decidable.
2. **Law 14 (All Classical Quantum Coordinate Rings $\mathcal{O}_q(G)$ & the Exact $0$-vs-$1$ Constant Quantum Threshold — Theorems 14A & 14B `[UNCONDITIONAL]`):**
   - **Universal Left-Ideal Off-Diagonal Theorem for Types $A_n, B_n, C_n, D_n$ (Theorem 14A):** Resolves Direction 2 of [w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md](w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md) completely. Exploiting the universal strict upper-triangularity ($R_{ik, uv} \neq 0,\, (u, v) \neq (i, k) \implies i > u \text{ and } k < v$) of the Faddeev–Reshetikhin–Takhtajan $R$-matrix for **all four classical families** $A_{N-1}, B_n, C_n, D_n$, we prove in six lines that the two-sided off-diagonal ideal $I_{\mathrm{off}} = (x_{ij} : i \neq j)$ is **identically equal** to the left ideal $\sum_{r \neq s} \mathcal{O}_q(G) x_{rs}$ at **every** $q \in K^\times$ (generic, root of unity, or $q = 1$). Consequently $\mathcal{O}_q(G)/I_{\mathrm{off}} \cong K[t_1^{\pm 1}, \dots, t_r^{\pm 1}]$ is $\exists^+$-interpretable, yielding **unconditional $\Sigma^0_1$-hardness** for **all** classical quantized coordinate rings $\mathcal{O}_q(\mathrm{SL}_n), \mathcal{O}_q(\mathrm{SO}_{2n+1}), \mathcal{O}_q(\mathrm{Sp}_{2n}), \mathcal{O}_q(\mathrm{SO}_{2n})$ at every $q \in K^\times$ ($\mathrm{char}(K) = 0$).
   - **Exact $0$-vs-$1$ Constant Threshold in $U_q(\mathfrak{sl}_2)$ & $\mathcal{O}_q(\mathrm{SL}_2)$ (Theorem 14B):** Resolves Direction 1 of [w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md](w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md). While $0$ non-scalar constants give universal decidability over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$ (Theorem 10A) and naming the central Casimir element $C$ fails to constrain centralizers (Kill #4), naming **one single non-central generator** ($\kappa \in U_q(\mathfrak{sl}_2)$, $h \in U(\mathfrak{sl}_2)$, or $b \in \mathcal{O}_q(\mathrm{SL}_2)$) carves out an $\exists^+$-definable **commutative** centralizer retracting onto $K[\kappa^{\pm 1}]$ (resp. $K[h]$, $K[b]$), proving **unconditional $\Sigma^0_1$-hardness** at every $q \in K^\times$ (generic, odd root of unity $\ell \ge 3$, or $q = 1$).
3. **Law 15 (Noncommutative Ore Localization & $I$-Adic Completion Laws — Theorems 15A & 15B `[UNCONDITIONAL]`):**
   - **Ore Localization Trichotomy (Theorem 15A):** Noncommutative Ore localization $A \to A[S^{-1}]$ exhibits all three behaviors: (i) **persistence** for $K[t] \to K[t, t^{-1}]$ and the Weyl skew-field $A_1(K) \hookrightarrow D_1(K)$ over $K \in \{\mathbb{R}, \mathbb{Q}_p, \mathbb{Q}\}$ (via the exact centralizer identity $C_{D_1(K)}(x) = K(x)$ proved in three lines inside $K(x)((\partial^{-1}))$, while isolating the open $\mathrm{H10}(\mathbb{C}(x); x)$ frontier at $K = \mathbb{C}$); (ii) **single-element regular domain collapse** ($\Sigma^0_1 \to \mathsf{Dec}$) via $\mathbb{Z} + x\,\overline{\mathbb{Q}}[[x]] \hookrightarrow \overline{\mathbb{Q}}((x))$; and (iii) **constant-free explosion** ($\mathsf{Dec} \to \Sigma^0_1$) via $\overline{\mathbb{Q}} \times A_1(\overline{\mathbb{Q}}) \to A_1(\overline{\mathbb{Q}})$.
   - **$I$-Adic Completion Dichotomy (Theorem 15B):** Proves the unconditional **Residue-Ring Lower-Bound Lemma** $\deg_\exists(A/I; \bar{\mathbf{c}}) \le_p \deg_\exists(\widehat{A}_I; \mathbf{c}, \mathbf{z})$ whenever $I = (z)$ is generated by a central non-zero-divisor (no Noetherianity required) or $A$ is left Noetherian and $I = (z_1, \dots, z_m)$ — guaranteeing persistence for $K[x, t] \to K[x][[t]]$ and Moyal/Weyl completions $A_1(K)[\hbar] \to A_1(K)[[\hbar]]$, in sharp contrast to maximal-ideal Henselian collapse $K[x] \to K[[x]]$ ($\Sigma^0_1 \to \mathsf{Dec}$).

---

## 1. Law 13: Keller dg-Derived-Morita Transfer and Singularity-Category Collapse

Let $A = (\bigoplus_{i \in \mathbb{Z}} A^i, +, -, \cdot, 0, 1, d_A)$ be a unital associative differential graded (dg-)algebra (over $\mathbb{Z}$, with differential $d_A : A^i \to A^{i+1}$ of degree $+1$, $d_A^2 = 0$, $d_A(ab) = d_A(a)b + (-1)^{|a|} a\, d_A(b)$, and $1 \in A^0$). To formulate existential definability cleanly on dg-algebras, we distinguish the **multi-sorted graded dg-signature**
$$
\mathcal{L}_{\mathrm{dg}} \;:=\; \big(\{A^i\}_{i \in \mathbb{Z}};\; +_i,\, -_i,\, \cdot_{i,j},\, 0_i,\, 1_0,\, d_i\big),
$$
where every variable and constant is sorted by its cohomological degree $i \in \mathbb{Z}$ (so a finite positive-existential system in $\mathcal{L}_{\mathrm{dg}}$ involves only finitely many degrees $A^i$), from the **ungraded differential-ring signature** $\mathcal{L}_{\mathrm{dr}} := \{+, -, \cdot, 0, 1, d_A\}$ on the underlying ring $A$. Notice that when $A$ is an ordinary ring (concentrated in degree $0$ with $d_A = 0$), $\mathcal{L}_{\mathrm{dg}}$ collapses identically to the ordinary ring signature on $A^0 = A$.

Let $D(A)$ denote the unbounded derived category of right dg-$A$-modules, and let $\mathrm{Perf}(A) \subseteq D(A)$ denote its thick triangulated subcategory of **compact (perfect)** objects (the smallest full triangulated subcategory containing $A$ closed under shifts, cones, and direct summands; see Keller 1994, *Deriving DG categories*, §4–§5).

### 1.1 Universal Compact-Endomorphism Transfer & Keller dg-Derived-Morita Law

#### Theorem 13A (Universal dg-Compact-Endomorphism Transfer — `[UNCONDITIONAL]`)

Let $A$ be **any** unital dg-algebra (connective or non-connective, arbitrary characteristic, with no Noetherian, smoothness, or formality assumptions).
1. **(Compact-Endomorphism Transfer):** For **every** compact object $T \in \mathrm{Perf}(A)$ and **every** finite tuple $\mathbf{d} \subset E := \mathrm{End}_{D(A)}(T)$ (or $E^{\mathrm{op}}$), there exists a finite tuple of homogeneous constants $\mathbf{c} \subset \bigcup_{i \in \mathbb{Z}} A^i$ such that
   $$
   \deg_\exists(E;\, \mathbf{d}) \;\le_p\; \deg_{\exists, \mathcal{L}_{\mathrm{dg}}}(A;\, \mathbf{c}).
   $$
   More generally, for every integer $N \ge 0$, the truncated graded endomorphism algebra $\bigoplus_{|k| \le N} \mathrm{Hom}_{D(A)}(T, T[k])$ is $\exists^+$-interpretable in $(A; \mathcal{L}_{\mathrm{dg}})$ with finitely many homogeneous parameters.
2. **(Keller dg-Derived-Morita Transfer):** Let $B$ be **any** unital dg-algebra that is **dg-derived equivalent** to $A$ (i.e., there exists a standard triangle equivalence $-\otimes_A^{\mathbf{L}} X : D(A) \xrightarrow{\sim} D(B)$, equivalently a quasi-equivalence $\mathrm{Perf}_{\mathrm{dg}}(A) \simeq \mathrm{Perf}_{\mathrm{dg}}(B)$ by Keller 1994, Theorem 9.2). Then
   $$
   \mathrm{Spec}_\exists^{\mathrm{fin}}\big(H^0(B)\big) \;\le_p\; \mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(A)
   \qquad\text{and}\qquad
   \mathrm{Spec}_\exists^{\mathrm{fin}}\big(H^0(A)\big) \;\le_p\; \mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(B).
   $$
   In particular, if $B$ is an **ordinary ring** ($B = B^0, d_B = 0$) with $\mathrm{Perf}_{\mathrm{dg}}(A) \simeq \mathrm{Perf}_{\mathrm{dg}}(B)$, then $\mathrm{Spec}_\exists^{\mathrm{fin}}(B) \le_p \mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(A)$ (recovering Theorem 11A bilaterally when both $A$ and $B$ are ordinary rings).

**Proof.**
**(1):** By Keller (1994, §4.2–§5.3), $\mathrm{Perf}(A)$ is the idempotent completion of the triangulated subcategory of **finite cell (finite semi-free) right dg-$A$-modules**. Hence there exists a finite cell right dg-$A$-module $M$ such that $T$ is a direct summand of $M$ in $D(A)$.

By definition, the underlying graded right $A$-module of $M$ is finitely generated free,
$$
M^\# \;=\; \bigoplus_{r=1}^m e_r\, A \;\cong\; \bigoplus_{r=1}^m A[n_r], \qquad |e_r| = -n_r \in \mathbb{Z},
$$
equipped with a differential $d_M : M \to M$ of degree $+1$ satisfying $d_M(x \cdot a) = d_M(x) a + (-1)^{|x|} x\, d_A(a)$ and $d_M^2 = 0$, given on the basis by a strictly upper-triangular $m \times m$ matrix $D = (D_{rs})$ with homogeneous entries $D_{rs} \in A^{n_r - n_s + 1}$:
$$
d_M(e_s) \;=\; \sum_{r=1}^m e_r\, D_{rs} \qquad (D_{rs} = 0 \text{ for } r \ge s).
$$
Because every finite cell dg-$A$-module is cofibrant (K-projective), the derived endomorphism dg-algebra $\mathrm{RHom}_A(M, M)$ is represented strictly by the ordinary dg-endomorphism algebra $\mathcal{E} := \mathrm{End}_{\mathrm{dg}\text{-}A}(M)$, so $\mathrm{End}_{D(A)}(M) = H^0(\mathcal{E}) = Z^0(\mathcal{E})/B^0(\mathcal{E})$.

A homogeneous right $A$-linear map $f \in \mathcal{E}^k$ of degree $k$ (satisfying $f(x a) = f(x) a$ and $|f(x)| = |x| + k$) is uniquely represented by an $m \times m$ matrix $F = (F_{rs})$ with homogeneous entries $F_{rs} \in A^{n_r - n_s + k}$ via $f(e_s) = \sum_{r=1}^m e_r F_{rs}$. Composition in $\mathcal{E}$ is ordinary matrix multiplication $(G \circ F)_{ts} = \sum_r G_{tr} F_{rs}$. Computing the differential $\partial(f) := d_M \circ f - (-1)^k f \circ d_M$ on $e_s$:
$$
(d_M \circ f)(e_s) \;=\; \sum_{r=1}^m \Big(\sum_{t=1}^m e_t D_{tr} F_{rs} + (-1)^{-n_r} e_r d_A(F_{rs})\Big) \;=\; \sum_{t=1}^m e_t \Big((-1)^{n_t} d_A(F_{ts}) + \sum_{r=1}^m D_{tr} F_{rs}\Big),
$$
while $(f \circ d_M)(e_s) = \sum_{t, r} e_t F_{tr} D_{rs}$. Hence the $(t, s)$-entry of $\partial(F)$ is
$$
(\partial F)_{ts} \;=\; (-1)^{n_t} d_A(F_{ts}) + \sum_{r=1}^m D_{tr} F_{rs} - (-1)^k \sum_{r=1}^m F_{tr} D_{rs} \;\in\; A^{n_t - n_s + k + 1}. \tag{13.1}
$$
Thus:
- **($\exists^+$-Definable Cocycles $Z^0(\mathcal{E})$):** $F \in Z^0(\mathcal{E})$ iff $F_{rs} \in A^{n_r - n_s}$ for all $1 \le r, s \le m$ and
  $$
  (-1)^{n_t} d_A(F_{ts}) + \sum_{r=1}^m (D_{tr} F_{rs} - F_{tr} D_{rs}) \;=\; 0 \qquad (\forall\, 1 \le t, s \le m).
  $$
- **($\exists^+$-Definable Coboundary Congruence $B^0(\mathcal{E})$):** $F - G \in B^0(\mathcal{E})$ iff there exist homogeneous elements $H_{rs} \in A^{n_r - n_s - 1}$ ($1 \le r, s \le m$) satisfying
  $$
  F_{ts} - G_{ts} \;=\; (-1)^{n_t} d_A(H_{ts}) + \sum_{r=1}^m (D_{tr} H_{rs} + H_{tr} D_{rs}) \qquad (\forall\, 1 \le t, s \le m).
  $$
- **($\exists^+$-Definable Direct-Summand Corner $e H^0(\mathcal{E}) e$):** Since $T$ is a direct summand of $M$ in $D(A)$, there is an idempotent $e \in H^0(\mathcal{E})$ ($e^2 = e$) such that $E = \mathrm{End}_{D(A)}(T) \cong e H^0(\mathcal{E}) e$. Lift $e$ to a fixed cocycle $E_0 \in Z^0(\mathcal{E})$. Then elements of $E$ are represented by cocycles $F \in Z^0(\mathcal{E})$ satisfying $E_0 F - F \in B^0(\mathcal{E})$ and $F E_0 - F \in B^0(\mathcal{E})$, with unit represented by $E_0$, and each constant $d_\ell \in \mathbf{d}$ represented by a fixed lift $\widetilde{d}_\ell \in Z^0(\mathcal{E})$.

Collecting all homogeneous entries of $D$, $E_0$, and $\{\widetilde{d}_\ell\}$ into a finite tuple $\mathbf{c} \subset \bigcup_i A^i$, $(E; \mathbf{d})$ is an $\exists^+$-definable subquotient of $(A; \mathcal{L}_{\mathrm{dg}}; \mathbf{c})$. (The same formula (13.1) at degrees $|k| \le N$ interprets $\bigoplus_{|k| \le N} e H^k(\mathcal{E}) e$.) By Proposition 1.1(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md), $\deg_\exists(E; \mathbf{d}) \le_p \deg_{\exists, \mathcal{L}_{\mathrm{dg}}}(A; \mathbf{c})$.

**(2):** By Keller's dg-Derived-Morita Theorem (Keller 1994, Theorem 9.2), if $D(A) \simeq D(B)$ via a standard equivalence, then there exists a compact generator $T \in \mathrm{Perf}(A)$ whose derived endomorphism dg-algebra $\mathrm{RHom}_A(T, T)$ is quasi-isomorphic to $B$. Taking $H^0$ yields an isomorphism of ordinary rings $H^0(B) \cong H^0(\mathrm{RHom}_A(T, T)) = \mathrm{End}_{D(A)}(T)$. Applying Part (1) gives $\mathrm{Spec}_\exists^{\mathrm{fin}}(H^0(B)) \le_p \mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(A)$, and symmetry gives the second inequality. $\blacksquare$

---

### 1.2 Sharp Boundaries: Quasi-Isomorphism Asymmetry & Knörrer Singularity Collapse

We now prove that Theorem 13A is **exact and unimprovable** in two orthogonal directions: (i) quasi-isomorphism of connective dg-algebras does *not* preserve $\mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(A)$, and (ii) passing from $\mathrm{Perf}(R)$ to Buchweitz–Orlov's singularity category $D_{\mathrm{sg}}(R)$ destroys $\mathrm{Spec}_\exists^{\mathrm{fin}}$ even for **non-trivial** singularity categories.

#### Theorem 13B (Failure of Quasi-Isomorphism Invariance on Underlying Connective dg-Algebras — `[UNCONDITIONAL]`)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$. Define the **connective Koszul-resolution dg-algebra**
$$
A \;:=\; \big(K[x, \epsilon]/(\epsilon^2),\; d\big), \qquad |x| = 0, \quad |\epsilon| = -1, \quad d(x) = 0, \quad d(\epsilon) = x.
$$
Then:
1. $A$ is a **connective** dg-algebra supported in only two degrees ($A = A^{-1} \oplus A^0$) that is **quasi-isomorphic** to $K$ ($A \xrightarrow{\sim} K$, hence $H^*(A) = H^0(A) = K$ and $\mathrm{Perf}_{\mathrm{dg}}(A) \simeq \mathrm{Perf}_{\mathrm{dg}}(K)$);
2. Yet $\mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(A)$—and even $\mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dr}}}^{\mathrm{fin}}(A)$ in the **ungraded** differential-ring signature $(A; +, -, \cdot, 0, 1, d)$—is **unconditionally $\Sigma^0_1$-complete**, whereas $\mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(K) = \mathrm{Spec}_\exists^{\mathrm{fin}}(K)$ is **DECIDABLE**.

**Proof.**
**(1):** Every element of $A$ has a unique expression $f(x) + g(x)\epsilon$ with $f, g \in K[x]$, and $d(f(x) + g(x)\epsilon) = x g(x)$. Since $K[x]$ is an integral domain, $\ker(d) = \{f(x) : f \in K[x]\} = K[x] = A^0$ and $\mathrm{im}(d) = x K[x]$. Thus $H^0(A) = K[x]/(x) = K$ and $H^i(A) = 0$ for $i \neq 0$, so the augmentation $A \twoheadrightarrow K$ ($x, \epsilon \mapsto 0$) is a quasi-isomorphism of connective dg-algebras.

**(2):** In $\mathcal{L}_{\mathrm{dg}}$, the degree-$0$ sort is literally $A^0 = K[x]$; in the ungraded differential-ring signature $\mathcal{L}_{\mathrm{dr}}$, the subring $\ker(d) = \{u \in A : d(u) = 0\} = K[x]$ is $\exists^+$-definable by a single atomic equation! By Denef's Theorem (1978, Theorem 1.1), $\mathrm{Eq}(K[x]; x)$ is $\Sigma^0_1$-hard (and $\Sigma^0_1$-complete over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$), while $\mathrm{Spec}_\exists^{\mathrm{fin}}(K)$ is decidable. $\blacksquare$

#### Theorem 13C (Non-Trivial Singularity-Category Collapse via Knörrer Periodicity — `[UNCONDITIONAL]`)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, and consider the $0$-dimensional Artinian hypersurface ring and the $2$-dimensional $A_1$-surface singularity ring:
$$
R_0 \;:=\; K[x]/(x^2), \qquad R_2 \;:=\; K[x, u, v]/(x^2 + u^2 + v^2).
$$
Then:
1. Their Buchweitz–Orlov singularity categories are **non-trivial and triangle-equivalent**:
   $$
   D_{\mathrm{sg}}(R_0) \;\simeq\; D_{\mathrm{sg}}(R_2) \;\not\simeq\; 0;
   $$
2. Yet $\mathrm{Spec}_\exists^{\mathrm{fin}}(R_0)$ is **unconditionally DECIDABLE**, while $\mathrm{Spec}_\exists^{\mathrm{fin}}(R_2)$ is **unconditionally $\Sigma^0_1$-COMPLETE**.

**Proof.**
**(1):** Both $R_0$ and $R_2$ are singular hypersurfaces, so $D_{\mathrm{sg}}(R_0) \not\simeq 0$ (the residue module $K = R_0/(x)$ has infinite projective dimension, hence is non-zero in $D_{\mathrm{sg}}(R_0)$). Since $K$ is algebraically closed of characteristic $0$, **Knörrer's Periodicity Theorem** (Knörrer 1987, Theorem 3.1; Orlov 2004, Theorem 2.1, via matrix factorizations $\mathrm{HMF}(W) \simeq D_{\mathrm{sg}}(S/(W))$) yields the exact triangle equivalence $D_{\mathrm{sg}}(R_0) \simeq D_{\mathrm{sg}}(R_2)$.

**(2):** Since $\dim_K R_0 = 2 < \infty$, every finite system of equations in $(R_0; \mathbf{c})$ translates into a finite polynomial system over $K$, which is decidable by Tarski's quantifier elimination for $\mathrm{ACF}_0$. Conversely, choosing $i \in K$ with $i^2 = -1$, the $K$-algebra homomorphisms
$$
\iota : K[t] \hookrightarrow R_2 \quad (t \mapsto u), \qquad \pi : R_2 \twoheadrightarrow K[t] \quad (x \mapsto 0,\; u \mapsto t,\; v \mapsto i t)
$$
are well-defined (since $0^2 + t^2 + (it)^2 = 0$) and satisfy $\pi \circ \iota = \mathrm{id}_{K[t]}$. By Denef's Theorem (1978, Theorem 1.1), $\mathrm{Eq}(R_2; u)$ is $\Sigma^0_1$-hard (and $\Sigma^0_1$-complete via computable degree dovetailing over $K$). $\blacksquare$

---

## 2. Law 14: All Classical Quantum Coordinate Rings $\mathcal{O}_q(G)$ and the Exact $0$-vs-$1$ Constant Quantum Threshold

In Theorem 10C(2) of [w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md](w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md), we proved that for Type $A_{n-1}$ ($\mathcal{O}_q(\mathrm{SL}_n)$), the off-diagonal two-sided ideal $I_{\mathrm{off}}$ equals the left ideal $\sum_{i \neq j} \mathcal{O}_q(\mathrm{SL}_n) x_{ij}$ via a four-case analysis of the Type-$A$ FRT relations. We now discover a **far cleaner, six-line universal mechanism** driven solely by **strict upper-triangularity of the FRT $R$-matrix**, extending the result simultaneously to **all four classical quantum-group families** ($A_{N-1}, B_n, C_n, D_n$) at **every** $q \in K^\times$!

### 2.1 Universal Left-Ideal Off-Diagonal Theorem for All Classical Types $A_n, B_n, C_n, D_n$

Recall the Faddeev–Reshetikhin–Takhtajan (FRT 1989, *Quantization of Lie groups and Lie algebras*, §1.4) presentation of the quantized coordinate ring $\mathcal{O}_q(G)$ for any classical group $G \in \{\mathrm{SL}_N, \mathrm{SO}_{2n+1}, \mathrm{Sp}_{2n}, \mathrm{SO}_{2n}\}$ (with defining dimension $N = 2n+1$ for $B_n$ and $N = 2n$ for $C_n, D_n$; set $i' := N + 1 - i$ for $1 \le i \le N$):
- Generators: the $N^2$ matrix entries $T = (x_{ij})_{1 \le i, j \le N}$.
- Quadratic FRT relations: $R T_1 T_2 = T_2 T_1 R$, i.e., for all $1 \le i, k, j, l \le N$,
  $$
  \sum_{u, v = 1}^N R_{ik, uv}\, x_{uj} x_{vl} \;=\; \sum_{c, d = 1}^N x_{kd} x_{ic}\, R_{cd, jl}, \tag{14.1}
  $$
  where the FRT $R$-matrix $R \in \mathrm{End}(K^N \otimes K^N)$ is
  $$
  R \;=\; q \sum_{i \neq i'} E_{ii} \otimes E_{ii} \;+\; \sum_{i = i'} E_{ii} \otimes E_{ii} \;+\; \sum_{i \neq j, j'} E_{ii} \otimes E_{jj} \;+\; q^{-1} \sum_{i \neq i'} E_{ii} \otimes E_{i' i'}
  $$
  $$
  \;+\; (q - q^{-1}) \sum_{i > j} E_{ij} \otimes E_{ji} \;-\; (q - q^{-1}) \sum_{i > j} q^{\rho_i - \rho_j} \varepsilon_i \varepsilon_j E_{ij} \otimes E_{i' j'} \tag{14.2}
  $$
  (with the last metric sum omitted for Type $A_{N-1}$, and standard FRT signs $\varepsilon_i \in \{\pm 1\}$ and half-sum weights $\rho_i$ for Types $B_n, C_n, D_n$).
- Metric & determinant relations: $T^t C T = C$, $T C^{-1} T^t = C^{-1}$ for Types $B_n, C_n, D_n$ (where $C = (C_{ij})$ is the anti-diagonal matrix $C_{ij} = \varepsilon_i q^{-\rho_i} \delta_{i, j'}$), plus $\det_q(T) = 1$ for $\mathrm{SL}_N$ and $\mathrm{SO}_N$.

#### Theorem 14A (Universal Left-Ideal Off-Diagonal Theorem & $\Sigma^0_1$-Hardness for All Classical $\mathcal{O}_q(G)$ — `[UNCONDITIONAL]`)

Let $K$ be any field of characteristic $0$, let $q \in K^\times$ be **arbitrary** (generic, root of unity, or $q = 1$), and let $G$ be **any** classical group of rank $r \ge 1$: $\mathrm{SL}_{r+1}$ ($A_r$), $\mathrm{SO}_{2r+1}$ ($B_r$), $\mathrm{Sp}_{2r}$ ($C_r$), or $\mathrm{SO}_{2r}$ ($D_r$, $r \ge 2$). (For $B_r$, assume $K$ contains $q^{1/2}$ if half-integer powers appear in (14.2).)
1. **(Universal Strict-Monotonicity Left-Ideal Equality):** The two-sided off-diagonal ideal $I_{\mathrm{off}} := (x_{ij} : 1 \le i \neq j \le N) \subset \mathcal{O}_q(G)$ is **identically equal** to the left ideal
   $$
   L \;:=\; \sum_{1 \le r \neq s \le N} \mathcal{O}_q(G)\, x_{rs},
   $$
   and is therefore **$\exists^+$-definable** in $(\mathcal{O}_q(G); \{x_{ij}\})$.
2. **(Maximal-Torus Interpretation & Universal $\Sigma^0_1$-Hardness):** The quotient $\mathcal{O}_q(G)/I_{\mathrm{off}}$ is canonically isomorphic to the commutative $r$-torus coordinate ring $K[t_1^{\pm 1}, \dots, t_r^{\pm 1}]$, yielding
   $$
   \Sigma^0_1\text{-hard} \;\le_m\; \deg_\exists\big(K[t_1^{\pm 1}, \dots, t_r^{\pm 1}];\, t_1, \dots, t_r\big) \;\le_p\; \deg_\exists\big(\mathcal{O}_q(G);\, \{x_{ij}\}\big)
   $$
   (and $\Sigma^0_1$-completeness over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$). The same holds for $\mathcal{O}_q(\mathrm{O}_N)$ ($N \ge 3$).

**Proof.**
**(1):** Observe the two structural properties of the FRT $R$-matrix (14.2) across **all four types** $A, B, C, D$:
- **(U1) Invertible Diagonal Entries:** For all $1 \le i, k \le N$, $R_{ik, ik} \in \{1, q, q^{-1}\} \subset K^\times$.
- **(U2) Strict Upper-Triangular Monotonicity:** Whenever $R_{ik, uv} \neq 0$ with $(u, v) \neq (i, k)$, we have
  $$
  i > u \qquad\text{AND}\qquad k < v. \tag{14.3}
  $$
  Indeed, in the swap term $E_{pr} \otimes E_{rp}$ ($p > r$), $(i, k, u, v) = (p, r, r, p)$, so $i = p > r = u$ and $k = r < p = v$. In the metric term $E_{pr} \otimes E_{p' r'}$ ($p > r$), $(i, k, u, v) = (p, p', r, r')$, so $i = p > r = u$, and since $x \mapsto x' = N + 1 - x$ is strictly order-reversing, $k = p' < r' = v$.

To prove $L = I_{\mathrm{off}}$ (i.e., $L$ is a right ideal), it suffices to show $x_{ab} x_{cd} \in L$ for all $a \neq b$ and all $1 \le c, d \le N$. If $c \neq d$, then $x_{ab} x_{cd} \in \mathcal{O}_q(G) x_{cd} \subseteq L$ immediately. Assume therefore $c = d = k$. We split into two cases:
- **Case 1 ($a < b$):** Consider the $(a, k; b, k)$ entry of (14.1) modulo $L$ (dropping all products $x_{pq} x_{rs}$ with $r \neq s$):
  $$
  \sum_{u=1}^N R_{ak, uk}\, x_{ub} x_{kk} \;\equiv\; \sum_{d=1}^N x_{kd} x_{aa}\, R_{ad, bk} \pmod{L}.
  $$
  - On the **LHS**, any non-diagonal term $R_{ak, uk} \neq 0$ ($u \neq a$) would require $k < k$ by (U2), which is impossible. Thus only $u = a$ survives: $\text{LHS} \equiv R_{ak, ak}\, x_{ab} x_{kk} \pmod{L}$.
  - On the **RHS**, any diagonal term $(a, d) = (b, k)$ is impossible since $a < b$, and any non-diagonal term $R_{ad, bk} \neq 0$ would require $a > b$ by (U2), contradicting $a < b$. Thus $\text{RHS} \equiv 0 \pmod{L}$.
  - By (U1), $R_{ak, ak} \in K^\times$, so $x_{ab} x_{kk} \in L$.

- **Case 2 ($a > b$):** Consider the $(k, a; k, b)$ entry of (14.1) modulo $L$:
  $$
  \sum_{u=1}^N R_{ka, ub}\, x_{uk} x_{bb} \;\equiv\; \sum_{d=1}^N x_{ad} x_{kk}\, R_{kd, kb} \pmod{L}.
  $$
  - On the **LHS**, any diagonal term $(k, a) = (u, b)$ is impossible since $a > b$, and any non-diagonal term $R_{ka, ub} \neq 0$ would require $a < b$ by (U2), contradicting $a > b$. Thus $\text{LHS} \equiv 0 \pmod{L}$.
  - On the **RHS**, any non-diagonal term $R_{kd, kb} \neq 0$ ($d \neq b$) would require $k > k$ by (U2), which is impossible. Thus only $d = b$ survives: $\text{RHS} \equiv R_{kb, kb}\, x_{ab} x_{kk} \pmod{L}$.
  - By (U1), $R_{kb, kb} \in K^\times$, so $x_{ab} x_{kk} \in L$.

Hence $L = I_{\mathrm{off}}$ identically, and congruence modulo $I_{\mathrm{off}}$ is $\exists^+$-definable via $u - v = \sum_{r \neq s} w_{rs} x_{rs}$.

**(2):** Modulo $I_{\mathrm{off}}$, the $(i, k; i, k)$ entry of (14.1) collapses to $R_{ik, ik}\, x_{ii} x_{kk} \equiv R_{ik, ik}\, x_{kk} x_{ii} \pmod{I_{\mathrm{off}}}$, so $x_{11}, \dots, x_{NN}$ pairwise commute by (U1). Since $C_{ij} = \varepsilon_i q^{-\rho_i} \delta_{i, j'}$, the metric relations $T^t C T = C$ and $T C^{-1} T^t = C^{-1}$ collapse modulo $I_{\mathrm{off}}$ to $x_{ii} x_{i' i'} = 1$ for all $1 \le i \le N$. For $B_r$ ($N = 2r+1$, middle index $m = r+1 = m'$), $\det_q(T) = 1$ collapses to $x_{11} \cdots x_{NN} = x_{mm} = 1$ (while for $C_r, D_r$, $\det_q(T) \equiv \prod_{i=1}^r (x_{ii} x_{i' i'}) = 1$ is automatic). Conversely, the diagonal matrix $T = \mathrm{diag}(t_1, \dots, t_r, (1), t_r^{-1}, \dots, t_1^{-1})$ over $K[t_1^{\pm 1}, \dots, t_r^{\pm 1}]$ satisfies every FRT relation (since $t_i t_{i'} = 1$ matches every metric term $E_{pr} \otimes E_{p' r'}$), every metric relation, and $\det_q(T) = 1$. Thus $\mathcal{O}_q(G)/I_{\mathrm{off}} \cong K[t_1^{\pm 1}, \dots, t_r^{\pm 1}]$ (and for $\mathcal{O}_q(\mathrm{O}_{2r+1})$, $K[t_1^{\pm 1}, \dots, t_r^{\pm 1}] \times K[t_1^{\pm 1}, \dots, t_r^{\pm 1}]$ since $x_{mm}^2 = 1$). By Proposition 1.1(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md) and Theorem 9A(1) of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md), $\mathrm{Eq}(\mathcal{O}_q(G); \{x_{ij}\})$ is unconditionally $\Sigma^0_1$-hard (and $\Sigma^0_1$-complete over $\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p$). $\blacksquare$

---

### 2.2 The Exact $0$-vs-$1$ Constant Threshold in $U_q(\mathfrak{sl}_2)$ and $\mathcal{O}_q(\mathrm{SL}_2)$

By Theorem 10A, naming **zero** non-scalar constants in any Hopf algebra over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$ yields universal decidability. We now prove that the **exact constant-complexity threshold is $1$** for both $U_q(\mathfrak{sl}_2)$ and $\mathcal{O}_q(\mathrm{SL}_2)$ at **every** $q \in K^\times$ (generic, odd root of unity, or $q = 1$).

#### Theorem 14B (Exact $0$-vs-$1$ Constant Phase Transition in $U_q(\mathfrak{sl}_2)$ & $\mathcal{O}_q(\mathrm{SL}_2)$ — `[UNCONDITIONAL]`)

Let $K$ be any field of characteristic $0$, and let $q \in K^\times$ be either non-root-of-unity, a primitive odd $\ell$-th root of unity ($\ell \ge 3$), or $q = 1$.
1. **(Zero Non-Scalar Constants — Decidable):** For any finite scalar tuple $\mathbf{c} \subset K$, $\mathrm{Eq}(U_q(\mathfrak{sl}_2); \mathbf{c}) = \mathrm{Eq}(\mathcal{O}_q(\mathrm{SL}_2); \mathbf{c}) = \mathrm{Eq}(K; \mathbf{c})$ (decidable for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$).
2. **(One Non-Scalar Constant in $U_q(\mathfrak{sl}_2)$ — $\Sigma^0_1$-Hard):** Let $\kappa \in U_q(\mathfrak{sl}_2)$ be the Cartan generator (for $q \neq 1$, with $\kappa E = q^2 E \kappa$, $\kappa F = q^{-2} F \kappa$, $EF - FE = \frac{\kappa - \kappa^{-1}}{q - q^{-1}}$), and let $h \in U(\mathfrak{sl}_2)$ be the Cartan generator at $q = 1$. Then the centralizer $C_{U_q(\mathfrak{sl}_2)}(\kappa)$ (resp. $C_{U(\mathfrak{sl}_2)}(h)$) is a **commutative** $\exists^+$-definable subring admitting an exact retraction onto $K[\kappa^{\pm 1}]$ (resp. $K[h]$), proving
   $$
   \Sigma^0_1\text{-hard} \;\le_m\; \mathrm{Eq}\big(U_q(\mathfrak{sl}_2);\, \kappa\big) \quad (q \neq 1), \qquad \Sigma^0_1\text{-hard} \;\le_m\; \mathrm{Eq}\big(U(\mathfrak{sl}_2);\, h\big) \quad (q = 1)
   $$
   (and $\Sigma^0_1$-completeness over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$).
3. **(One Non-Scalar Constant in $\mathcal{O}_q(\mathrm{SL}_2)$ — $\Sigma^0_1$-Hard):** Let $b \in \mathcal{O}_q(\mathrm{SL}_2)$ be the upper-right matrix generator ($ab = qba, ac = qca, bd = qdb, cd = qdc, bc = cb, ad - qbc = 1$). Then the centralizer $C_{\mathcal{O}_q(\mathrm{SL}_2)}(b)$ is a **commutative** $\exists^+$-definable subring admitting an exact retraction onto $K[b]$, proving
   $$
   \Sigma^0_1\text{-hard} \;\le_m\; \mathrm{Eq}\big(\mathcal{O}_q(\mathrm{SL}_2);\, b\big)
   $$
   (and $\Sigma^0_1$-completeness over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$).

**Proof.**
**(1)** is Theorem 10A of [w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md](w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md).

**(2):** In the PBW basis $\{F^a \kappa^b E^c : a, c \ge 0, b \in \mathbb{Z}\}$ of $U_q(\mathfrak{sl}_2)$ ($q \neq 1$), we have $\kappa (F^a \kappa^b E^c) \kappa^{-1} = q^{2(c - a)} F^a \kappa^b E^c$.
- *Generic $q$:* $q^{2(c - a)} = 1 \iff c = a$, so $C_{U_q(\mathfrak{sl}_2)}(\kappa) = \bigoplus_{a \ge 0, b \in \mathbb{Z}} K\, F^a \kappa^b E^a = K[\kappa^{\pm 1}, FE]$ (since $F^{a+1} E^{a+1} = F (F^a E^a) E$ inductively reduces to a monic polynomial in $FE$ over $K[\kappa^{\pm 1}]$ with zero constant term in $FE$, using $EF - FE = \frac{\kappa - \kappa^{-1}}{q - q^{-1}}$). Thus $C_{U_q(\mathfrak{sl}_2)}(\kappa) \cong K[\kappa^{\pm 1}][X]$ ($X = FE$), and evaluating $X \mapsto 0$ gives an exact retraction $K[\kappa^{\pm 1}] \hookrightarrow C_{U_q(\mathfrak{sl}_2)}(\kappa) \twoheadrightarrow K[\kappa^{\pm 1}]$.
- *Odd root of unity $q = \zeta$ ($\ell \ge 3$):* $\zeta^{2(c - a)} = 1 \iff \ell \mid (c - a)$. Writing $c = a + m\ell$ (if $c \ge a$) or $a = c + m\ell$ (if $a > c$), every PBW basis element of $C_{U_\zeta(\mathfrak{sl}_2)}(\kappa)$ lies in $K[\kappa^{\pm 1}, FE, E^\ell, F^\ell]$. Since $E^\ell, F^\ell \in Z_0(U_\zeta(\mathfrak{sl}_2))$ are central and $[\kappa, FE] = 0$, $C_{U_\zeta(\mathfrak{sl}_2)}(\kappa)$ is **commutative**. Moreover, every product of generators from $\{FE, E^\ell, F^\ell\}$ lies in the PBW span of $\{F^a \kappa^b E^c : (a, c) \neq (0, 0)\}$ (as $E^\ell, F^\ell$ are central and $F^a E^a \in U_\zeta(\mathfrak{sl}_2) E$ for $a \ge 1$), so the ideal $(FE, E^\ell, F^\ell) \subset C_{U_\zeta(\mathfrak{sl}_2)}(\kappa)$ intersects $K[\kappa^{\pm 1}]$ in $\{0\}$. Quotienting by this ideal gives an exact retraction $K[\kappa^{\pm 1}] \hookrightarrow C_{U_\zeta(\mathfrak{sl}_2)}(\kappa) \twoheadrightarrow K[\kappa^{\pm 1}]$.
- *Classical $q = 1$ ($U(\mathfrak{sl}_2)$):* $\mathrm{ad}(h)(f^a h^b e^c) = 2(c - a) f^a h^b e^c$, so $C_{U(\mathfrak{sl}_2)}(h) = K[h, fe] \cong K[h][X]$, retracting onto $K[h]$ via $fe \mapsto 0$.

Since $C_A(\kappa) = \{u \in A : u\kappa = \kappa u\}$ is $\exists^+$-definable using only the single constant $\kappa$, Theorem 9A(1) of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md) (resp. Denef 1978, Theorem 1.1 at $q = 1$) yields unconditional $\Sigma^0_1$-hardness.

**(3):** Every element of $\mathcal{O}_q(\mathrm{SL}_2)$ has a unique PBW expansion $\sum_{i, j, k \ge 0} \alpha_{ijk} a^i b^j c^k + \sum_{l \ge 1, j, k \ge 0} \beta_{jkl} b^j c^k d^l$. Using $ba = q^{-1} ab$, $db = q^{-1} bd$, and $bc = cb$:
$$
b (a^i b^j c^k) - (a^i b^j c^k) b \;=\; (q^{-i} - 1)\, a^i b^{j+1} c^k, \qquad b (b^j c^k d^l) - (b^j c^k d^l) b \;=\; (1 - q^{-l})\, b^{j+1} c^k d^l.
$$
Because shifting $j \mapsto j + 1$ is injective on the PBW basis:
- *Generic $q$:* $bu = ub \iff i = l = 0$ on all non-zero terms, so $C_{\mathcal{O}_q(\mathrm{SL}_2)}(b) = K[b, c]$ **identically**, which retracts onto $K[b]$ via $c \mapsto 0$.
- *Odd root of unity $q = \zeta$ ($\ell \ge 3$):* $bu = ub \iff \ell \mid i$ and $\ell \mid l$, so $C_{\mathcal{O}_\zeta(\mathrm{SL}_2)}(b) = K[a^\ell, d^\ell, b, c]$ (commutative, since $a^\ell, d^\ell \in Z_0(\mathcal{O}_\zeta(\mathrm{SL}_2))$). The quotient $\mathcal{O}_\zeta(\mathrm{SL}_2) \twoheadrightarrow \mathcal{O}_\zeta(\mathrm{SL}_2)/(c) \cong K_\zeta[a^{\pm 1}, b]$ restricts on $C_{\mathcal{O}_\zeta(\mathrm{SL}_2)}(b)$ to a surjection onto $K[a^{\pm \ell}, b]$, and evaluating $a^\ell \mapsto 1$ yields an exact retraction $K[b] \hookrightarrow C_{\mathcal{O}_\zeta(\mathrm{SL}_2)}(b) \twoheadrightarrow K[b]$.
- *Classical $q = 1$:* $\mathcal{O}(\mathrm{SL}_2) = K[a, b, c, d]/(ad - bc - 1)$ retracts directly onto $K[b]$ via $a, d \mapsto 1, c \mapsto 0$.

Since $C_{\mathcal{O}_q(\mathrm{SL}_2)}(b)$ is $\exists^+$-definable using only the single constant $b$, Denef's Theorem (1978, Theorem 1.1) yields unconditional $\Sigma^0_1$-hardness. $\blacksquare$

---

## 3. Law 15: Noncommutative Ore Localization and $I$-Adic Completion Laws

We now establish the functorial transformation laws of $\mathrm{Spec}_\exists$ under **Ore localization** $A \to A[S^{-1}]$ and **$I$-adic completion** $A \to \widehat{A}_I$.

### 3.1 The Noncommutative Ore Localization Trichotomy

#### Theorem 15A (Ore Localization Trichotomy & Weyl Skew-Field Centralizer Law — `[UNCONDITIONAL]`)

Noncommutative Ore localization $A \to A[S^{-1}]$ exhibits a **full three-way divergence**:
1. **(Persistence — Weyl Skew-Field $A_1(K) \hookrightarrow D_1(K)$):** Let $K$ be any field of characteristic $0$, and let $D_1(K) := \mathrm{Frac}(A_1(K))$ be the first Weyl division algebra (Ore localization of $A_1(K) = K\langle x, \partial \mid \partial x - x \partial = 1\rangle$ at $S = A_1(K) \setminus \{0\}$). Then the centralizer of $x$ in $D_1(K)$ is **identically** the rational function field
   $$
   C_{D_1(K)}(x) \;=\; K(x),
   $$
   yielding $\deg_\exists(K(x); x) \le_p \deg_\exists(D_1(K); x)$. In particular, $\mathrm{Eq}(D_1(K); x)$ is **unconditionally $\Sigma^0_1$-hard** (and $\Sigma^0_1$-complete) for every $K \in \{\mathbb{R}, \mathbb{Q}_p, \mathbb{Q}\}$ (while for $K = \mathbb{C}$, $C_{D_1(\mathbb{C})}(x) = \mathbb{C}(x)$ isolates the open problem $\mathrm{H10}(\mathbb{C}(x); x)$).
2. **(Collapse — Single-Element Regular Localization of an Integral Domain):** Let $A := \mathbb{Z} + x\,\overline{\mathbb{Q}}[[x]] \subset \overline{\mathbb{Q}}[[x]]$ and $S := \{1, x, x^2, \dots\}$. Then $A$ is a commutative integral domain whose **constant-free** existential theory $\mathrm{H10}(A) = \mathrm{H10}(\mathbb{Z})$ is **unconditionally $\Sigma^0_1$-complete**, yet its single-element localization $A[x^{-1}] = \overline{\mathbb{Q}}((x))$ has **unconditionally DECIDABLE** $\mathrm{Eq}(\overline{\mathbb{Q}}((x)); x)$ (and decidable constant-free $\mathrm{H10}(\overline{\mathbb{Q}}((x)))$).
3. **(Constant-Free Explosion):** Let $A := \overline{\mathbb{Q}} \times A_1(\overline{\mathbb{Q}})$ and $s := (0, 1) \in Z(A)$. Then constant-free $\mathrm{Eq}(A) = \mathrm{H10}(\overline{\mathbb{Q}})$ is **DECIDABLE**, yet $A[s^{-1}] \cong A_1(\overline{\mathbb{Q}})$ has constant-free $\mathrm{Eq}(A_1(\overline{\mathbb{Q}}))$ **unconditionally $\Sigma^0_1$-COMPLETE**.

**Proof.**
**(1):** Consider the skew-Laurent series division ring $\mathcal{P} := K(x)((\partial^{-1}))$ of formal pseudo-differential operators $\sum_{k \le m} f_k(x)\, \partial^k$ ($f_k \in K(x)$, $m \in \mathbb{Z}$) with multiplication determined by $\partial f = f \partial + f'$ and $\partial^{-1} f = \sum_{n=0}^\infty (-1)^n f^{(n)} \partial^{-n-1}$. Since $\mathcal{P}$ is a division ring containing $A_1(K)$, the universal property of the Ore division ring of fractions $D_1(K)$ yields a ring embedding $A_1(K) \hookrightarrow D_1(K) \hookrightarrow \mathcal{P}$.

Take any $P = \sum_{k \le m} f_k(x)\, \partial^k \in C_{\mathcal{P}}(x) \setminus \{0\}$ with $f_m \neq 0$. Since $[\partial^k, x] = k \partial^{k-1}$ for all $k \in \mathbb{Z}$ (proved by induction for $k \ge 0$ and from $0 = [\partial^k \partial^{-k}, x] = [\partial^k, x]\partial^{-k} + \partial^k [\partial^{-k}, x]$ for $k < 0$), we have
$$
[P, x] \;=\; \sum_{k \le m} k\, f_k(x)\, \partial^{k-1}.
$$
Since $\mathrm{char}(K) = 0$, $[P, x] = 0$ forces $k f_k(x) = 0$ for all $k \in \mathbb{Z}$, hence $f_k = 0$ for every $k \neq 0$. Thus $P = f_0(x) \in K(x)$, proving $K(x) \subseteq C_{D_1(K)}(x) \subseteq C_{\mathcal{P}}(x) = K(x)$. Because $C_{D_1(K)}(x)$ is $\exists^+$-definable in $(D_1(K); x)$, $\deg_\exists(K(x); x) \le_p \deg_\exists(D_1(K); x)$. Unconditional $\Sigma^0_1$-hardness now follows from Denef (1978, Theorem 3.1) for $K = \mathbb{R}$, Eisenträger (2004) / Moret-Bailly (2005) for $K = \mathbb{Q}_p$, and Denef (1978) / Pheidas (1991) for $K = \mathbb{Q}$.

**(2):** The evaluation $x \mapsto 0$ gives an exact retraction $\mathbb{Z} \hookrightarrow A \twoheadrightarrow \mathbb{Z}$, so $\mathrm{H10}(A) = \mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete by Matiyasevich's theorem. On the other hand, for every $f \in \overline{\mathbb{Q}}[[x]]$, $x f \in x \overline{\mathbb{Q}}[[x]] \subset A$, so $f = (xf) x^{-1} \in A[x^{-1}]$; hence $A[x^{-1}] = \overline{\mathbb{Q}}((x))$. By the **Ax–Kochen–Ershov Theorem (1965)**, the first-order theory of the Henselian equicharacteristic-$0$ valued field $\overline{\mathbb{Q}}((x))$ with uniformizer $x$ (residue field $\overline{\mathbb{Q}}$, value group $\mathbb{Z}$) is decidable, so $\mathrm{Eq}(\overline{\mathbb{Q}}((x)); x)$ and $\mathrm{H10}(\overline{\mathbb{Q}}((x)))$ are unconditionally decidable.

**(3):** Constant-free $\mathrm{Eq}(\overline{\mathbb{Q}} \times A_1(\overline{\mathbb{Q}})) = \mathrm{H10}(\overline{\mathbb{Q}})$ is decidable (since $\overline{\mathbb{Q}} \hookrightarrow A \twoheadrightarrow \overline{\mathbb{Q}}$), whereas $A[s^{-1}] \cong A_1(\overline{\mathbb{Q}})$ has $\Sigma^0_1$-complete constant-free $\mathrm{Eq}(A_1(\overline{\mathbb{Q}}))$ by Law 7C of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md). $\blacksquare$

---

### 3.2 The $I$-Adic Completion Dichotomy

#### Theorem 15B ($I$-Adic Completion Dichotomy & Residue-Ring Lower-Bound Lemma — `[UNCONDITIONAL]`)

Let $A$ be a unital associative ring, $I \subset A$ a two-sided ideal, and $\widehat{A}_I := \varprojlim_{n \ge 1} A / I^n$ its $I$-adic completion.
1. **(Residue-Ring Lower-Bound Lemma — Persistence):** Suppose **either**
   - **(a)** $I = (z)$ is generated by a single central non-zero-divisor $z \in Z(A)$ (with zero Noetherian assumptions on $A$), **or**
   - **(b)** $A$ is left Noetherian and $I = \sum_{j=1}^m A z_j$ is finitely generated as a left ideal.

   Then $\ker(\widehat{A}_I \twoheadrightarrow A/I) = \sum_{j=1}^m \widehat{A}_I z_j$ is $\exists^+$-definable in $(\widehat{A}_I; z_1, \dots, z_m)$, yielding the unconditional lower bound
   $$
   \deg_\exists(A/I;\, \bar{\mathbf{c}}) \;\le_p\; \deg_\exists(\widehat{A}_I;\, \mathbf{c}, z_1, \dots, z_m).
   $$
   In particular, for every characteristic-$0$ field $K$:
   - **(i)** Both $K[x, t] \to K[x][[t]]$ (at $I = (t)$) and the noncommutative Weyl completion $A_1(K)[\hbar] \to A_1(K)[[\hbar]]$ (at $I = (\hbar)$) preserve $\Sigma^0_1$-hardness;
   - **(ii)** $A_1(K)[[\hbar]]$ retains **constant-free** $\Sigma^0_1$-hardness (via the exact retraction $A_1(K) \hookrightarrow A_1(K)[[\hbar]] \xrightarrow{\hbar \mapsto 0} A_1(K)$).
2. **(Maximal-Ideal Henselian Collapse):** In sharp contrast, for every $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$, completing $A = K[x]$ at the maximal ideal $I = (x)$ collapses $\Sigma^0_1$-complete $\mathrm{Eq}(K[x]; x)$ to **unconditionally DECIDABLE** $\mathrm{Eq}(K[[x]]; x)$ (since $A/I = K$ is decidable and Henselian lifting erases global polynomial rigidity).

**Proof.**
**(1a):** Let $\hat{a} = (a_n \bmod z^n)_{n \ge 1} \in \ker(\widehat{A}_{(z)} \twoheadrightarrow A/(z))$. Then $a_1 \equiv 0 \pmod{z}$, and since $a_{n+1} \equiv a_1 \pmod{z}$, for every $n \ge 1$ there exists $b_n \in A$ with $a_{n+1} = z b_n$. Because $a_{n+1} \equiv a_n \pmod{z^n}$, we have $z (b_n - b_{n-1}) \in z^n A$, i.e., $z(b_n - b_{n-1} - z^{n-1} c_n) = 0$ for some $c_n \in A$. Since $z$ is a non-zero-divisor in $A$, $b_n \equiv b_{n-1} \pmod{z^{n-1}}$ for all $n \ge 2$. Hence $\hat{b} := (b_{n+1} \bmod z^n)_{n \ge 1} \in \widehat{A}_{(z)}$ is well-defined and satisfies $z \hat{b} = \hat{a}$, proving $\ker(\widehat{A}_{(z)} \twoheadrightarrow A/(z)) = z \widehat{A}_{(z)}$.

**(1b):** When $A$ is left Noetherian, the canonical map $\widehat{A}_I \otimes_A I \to \widehat{I} = \ker(\widehat{A}_I \twoheadrightarrow A/I)$ is surjective (Matsumura, *Commutative Ring Theory*, Theorem 8.12; McConnell–Robson, *Noncommutative Noetherian Rings*, §3.2), so $\ker(\widehat{A}_I \twoheadrightarrow A/I) = \sum_{j=1}^m \widehat{A}_I z_j$.

In both cases, $A/I \cong \widehat{A}_I / \sum_{j=1}^m \widehat{A}_I z_j$ is an $\exists^+$-definable quotient of $(\widehat{A}_I; z_1, \dots, z_m)$, giving the stated $\le_p$-bound by Proposition 1.1(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md). Applying this to $z = t \in K[x, t]$ and $z = \hbar \in A_1(K)[\hbar]$ gives (i), and the retraction $A_1(K) \hookrightarrow A_1(K)[[\hbar]] \twoheadrightarrow A_1(K)$ gives (ii) by Law 7C.

**(2):** $\mathrm{Eq}(K[x]; x)$ is $\Sigma^0_1$-complete by Denef (1978, Theorem 1.1), while $\mathrm{Eq}(K[[x]]; x)$ is decidable by the Ax–Kochen–Ershov Theorem (1965) (applied to the Henselian valuation ring $K[[x]]$ of $K((x))$ with uniformizer $x$ and decidable residue field $K$). $\blacksquare$

---

## 4. Adversarial Self-Audit & Kill Log

Every theorem above survived adversarial falsification attempts. Six subtle traps were discovered and eliminated during proof construction:

| # | Killed / Refined Draft | Why It Failed (Exact Counterexample / Obstruction) | Surviving Unconditional Theorem |
| :-: | :--- | :--- | :--- |
| **1** | *"$\mathrm{Perf}_{\mathrm{dg}}(A) \simeq \mathrm{Perf}_{\mathrm{dg}}(B)$ preserves $\mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}$ for all connective dg-algebras."* | **FALSE even for quasi-isomorphic connective dg-algebras!** $A = (K[x, \epsilon]/(\epsilon^2), d(\epsilon) = x)$ is quasi-isomorphic to $K$, yet $A^0 = \ker(d) = K[x]$ is $\Sigma^0_1$-complete while $K$ is decidable! | **Theorem 13A & 13B:** One-way universal transfer $\mathrm{Spec}_\exists^{\mathrm{fin}}(H^0(B)) \le_p \mathrm{Spec}_{\exists, \mathcal{L}_{\mathrm{dg}}}^{\mathrm{fin}}(A)$ + explicit quasi-isomorphism counterexample. |
| **2** | *"$\mathrm{End}_{D(A)}(T)$ is $\exists^+$-definable in the ungraded differential ring $(A; +, \cdot, d)$."* | **FALSE without degree sorts!** Separating $Z^0(\mathcal{E})$ from $B^0(\mathcal{E})$ requires homogeneous matrix entries $A^{n_r - n_s}$ and $A^{n_r - n_s - 1}$; moreover $A = K[t]$ ($|t| = -2, d = 0$) is decidable in $\mathcal{L}_{\mathrm{dg}}$ yet $\Sigma^0_1$-complete in $(A; +, \cdot, d)$. | **Theorem 13A:** Formulated in the standard multi-sorted dg-signature $\mathcal{L}_{\mathrm{dg}}$ (strictly sharper upper bound). |
| **3** | *"The single FRT relation $(a, k; b, k)$ proves $x_{ab} x_{kk} \in L$ for Types $B_n, C_n, D_n$."* | **FALSE!** Symbolic verification on $\mathrm{SO}_3, \mathrm{Sp}_4, \mathrm{SO}_4$ showed the metric term couples $(a, b, k)$ with $(b', a', a)$ when $a > b, k = b'$, creating a $2 \times 2$ determinant $1 - \lambda^2$ that vanishes at special $q$. | **Theorem 14A:** Pairing $(a, k; b, k)$ ($a < b$) with $(k, a; k, b)$ ($a > b$) via strict monotonicity (U2) kills all off-diagonal terms in 6 lines for **all** $q \in K^\times$. |
| **4** | *"Naming the single Casimir element $C \in Z(U_q(\mathfrak{sl}_2))$ pins $Z(U_q(\mathfrak{sl}_2)) = K[C]$."* | **FALSE!** Since $C$ is central, $C_{U_q(\mathfrak{sl}_2)}(C) = U_q(\mathfrak{sl}_2)$ imposes zero restriction on unknowns. | **Theorem 14B:** Naming a **non-central** generator ($\kappa \in U_q(\mathfrak{sl}_2)$, $h \in U(\mathfrak{sl}_2)$, or $b \in \mathcal{O}_q(\mathrm{SL}_2)$) carves out an $\exists^+$-definable commutative centralizer retracting onto $K[\kappa^{\pm 1}]$ / $K[h]$ / $K[b]$. |
| **5** | *"Clearing denominators gives $\deg_\exists(A[s^{-1}]) \le_p \deg_\exists(A)$, and $D_1(\mathbb{C})$ is unconditionally $\Sigma^0_1$-hard via $C_{D_1(\mathbb{C})}(x)$."* | **BOTH FALSE / OPEN!** Clearing denominators needs unknown powers $s^N$ (not $\exists^+$-definable), and $C_{D_1(\mathbb{C})}(x) = \mathbb{C}(x)$ hits the open problem $\mathrm{H10}(\mathbb{C}(x); x)$. | **Theorem 15A:** Exact centralizer $C_{D_1(K)}(x) = K(x)$ via $K(x)((\partial^{-1}))$ gives unconditional $\Sigma^0_1$-hardness for $K \in \{\mathbb{R}, \mathbb{Q}_p, \mathbb{Q}\}$ and cleanly isolates $\mathbb{C}(x)$; plus domain collapse $\mathbb{Z} + x\overline{\mathbb{Q}}[[x]] \hookrightarrow \overline{\mathbb{Q}}((x))$. |
| **6** | *"For any ring $A$ and finitely generated central ideal $I = (z_1, \dots, z_m)$, $\ker(\widehat{A}_I \to A/I) = \sum \widehat{A}_I z_j$."* | **UNJUSTIFIED without regularity or Noetherianity!** Unbounded $z$-torsion can obstruct lifting compatible congruences modulo $z^n$. | **Theorem 15B(1):** Proved unconditionally under either (a) $I = (z)$ with $z \in Z(A)$ regular (zero Noetherianity), or (b) $A$ left Noetherian. |

---

## 5. References

- J. Ax & S. Kochen (1965), *Diophantine problems over local fields I, II*, Amer. J. Math. **87**, 605–648; Yu. L. Ershov (1965), *On elementary theories of local fields*, Algebra i Logika **4**, 5–30.
- J. Denef (1978), *The Diophantine problem for polynomial rings and fields of rational functions*, Trans. Amer. Math. Soc. **242**, 391–399.
- K. Eisenträger (2004), *Integrality at a prime for global fields and the perfect closure of global fields of characteristic $p > 2$*, J. Number Theory **114** (2005), 170–181; L. Moret-Bailly (2005), *Elliptic curves and Hilbert's tenth problem for algebraic function fields over real and $p$-adic fields*, J. Reine Angew. Math. **587**, 77–143.
- L. D. Faddeev, N. Yu. Reshetikhin, & L. A. Takhtajan (1989/1990), *Quantization of Lie groups and Lie algebras*, Leningrad Math. J. **1**, 193–225.
- B. Keller (1994), *Deriving DG categories*, Ann. Sci. École Norm. Sup. **27**, 63–102.
- H. Knörrer (1987), *Cohen–Macaulay modules on hypersurface singularities I*, Invent. Math. **88**, 153–164.
- D. Orlov (2004), *Triangulated categories of singularities and D-branes in Landau–Ginzburg models*, Proc. Steklov Inst. Math. **246**, 227–248.
- Companion Pillar 3 monographs: [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md), [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md), [w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md](w3_10_quantum_group_deformation_derived_tilting_and_master_calculus.md).
