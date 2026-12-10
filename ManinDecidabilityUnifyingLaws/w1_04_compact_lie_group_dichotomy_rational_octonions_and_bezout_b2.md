# The Grand Compact Connected Lie Group Dichotomy, Rational Quaternions & Octonions ($\mathbb{H}(\mathbb{Q}), \mathbb{O}(\mathbb{Q})$), and Rank-2 Completion Over Every Local Ring ($p = 2, 3, 5$) & Bézout-Transport Obstructions

**Status:** Self-contained research monograph with complete proofs, symbolic verification notes, and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Extends [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md), [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), and [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md), and advances Open Problem 9 of [RankThreeIntegerFactorizationCompletion](../RankThreeIntegerFactorizationCompletion/README.md).

---

## Executive Summary

This monograph resolves three major frontiers opened in [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md): (1) a complete complexity dichotomy for pure group equations in **every** compact connected Lie group $G$ (extending $\mathrm{SU}(2)$ to $\mathrm{SO}(3)$ and all compact connected non-abelian Lie groups, alongside $\mathrm{SL}_2(K)$), (2) a sharp structural dichotomy for pure multiplication in rational quaternions $\mathbb{H}(\mathbb{Q})$ and octonions $\mathbb{O}(\mathbb{Q})$ (proving both a first-order indefiniability barrier for addition via $p$-adic norm-shear automorphisms and $\mathrm{HT}(\mathbb{Q})$-completeness once $\neq$ is permitted), and (3) a decisive advance on rank-$2$ partial matrix completion that **completely removes the $|R/\mathfrak{m}| \ge 7$ barrier** for all discrete valuation rings (including $\mathbb{Z}_2, \mathbb{Z}_3, \mathbb{Z}_5, \mathbb{Z}_{(2)}, \mathbb{Z}_{(3)}, \mathbb{Z}_{(5)}, \mathbb{F}_2[[t]], \mathbb{F}_3[[t]], \mathbb{F}_4[[t]], \mathbb{F}_5[[t]]$) while proving a new **Cramer–Bézout Coupling Obstruction** for $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ and $B_2(\mathbb{Z})$.

| Domain | Decidable / Obstructed Side | Complete / Hard Side | Exact Algebraic Mechanism |
| :--- | :--- | :--- | :--- |
| **Compact Connected Lie Groups $G$** ($\mathrm{Th}_\exists^+(G; \cdot, C)$ with $C \subset G_{\mathrm{tors}}$) | **Abelian** ($G \cong \mathbb{T}^n$): **$\mathsf{P}$** for every finite $C \subset \mathbb{T}^n_{\mathrm{tors}}$ (Smith Normal Form) | **Non-abelian**: **$\exists\mathbb{R}$-complete** with $\le 3$ finite-order constants $\{t_0, i, j\} \subset G_{\mathrm{tors}}$ | Single torsion element $t_0 \in (\ker \alpha)^0$ pinning connected $Z_G(S)$ + single-commutator Goto pin of $\mathrm{SU}(2)/\mathrm{SO}(3)$ + sign-free $\mathrm{SO}(3)$ arithmetic |
| **$\mathrm{SO}(3)(K)$ & $\mathrm{SL}_2(K)$** | Abelian subgroups ($\mathsf{P}$) | **$\mathrm{SO}(3)(K)$** ($\exists^+$): $\equiv_m \mathrm{HT}(K)$ for all real closed $K$; **$\mathrm{SL}_2(K)$** ($\exists^+$): $\equiv_m \mathrm{HT}(K)$ for all fields $\mathrm{char}(K) \neq 2, 3$ | $\mathrm{SO}(2)_x = \{U^2 : UI = IU\}$ + order-pin $w \ge a, b$ kills $|a-b|$ branch; Bruhat identity $u(t) u_-(s) u(t) = g W^{-1}$ in $\mathrm{SL}_2(K)$ |
| **Rational Quaternions $\mathbb{H}(\mathbb{Q})$ & Octonions $\mathbb{O}(\mathbb{Q})$** | **NO first-order formula** in $(A; \cdot, B)$ (any finite $B$, incl. $2, 1+i$) can define $+$ on $\mathbb{Q}$; $\mathrm{SU}(2)$-compactness persists for all finite $B$ in $\mathrm{Th}_\exists^+$ | **With $\neq$ ($\mathrm{Th}_\exists$):** $\mathrm{SO}(3)(\mathbb{Q}), \mathbb{H}(\mathbb{Q}), \mathbb{O}(\mathbb{Q})$ are **$\mathrm{HT}(\mathbb{Q})$-complete** (and $\mathrm{HT}(K)$-complete for all formally real $K$) | $p$-adic norm-shear automorphism $\Phi_{p,q}(x) = p^{v_q(N(x))} x$ vs. non-degenerate $\mathbb{P}^2(K)$ incidence $PL = -LP$ |
| **Rank-2 Completion over Small-Residue Local Rings & DVRs** | $u+v=w$ empty in $(\mathbb{Z}_2^\times)^3$ (blocks naive unit-addition) | **ALL DVRs** (incl. **$\mathbb{Z}_2, \mathbb{Z}_3, \mathbb{Z}_5, \mathbb{Z}_{(p)}, \mathbb{F}_q[[t]], \mathbb{F}_q[t]_{(t)}$** for ALL $p, q \ge 2$) and **ALL semilocal rings with $|R/\mathfrak{m}_t| \ge 5$**: all four models $\equiv_m \mathrm{HT}(R)$ | $1$-shifted unit addition $u_1 + u_2 = u_3 + 1$ works over **every** ring $R$; $\mathfrak{m}$-pinning via $1 - y^{q-1} \in R^\times$; $4$-class shift lowers $|R/\mathfrak{m}| \ge 7 \to 5$ |
| **Bézout-Transport in $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ & $B_2(\mathbb{Z})$** | Primitive vectors $v_x = (p_x, q_x)$ bypass GCD obstruction, but **Cramer–Bézout Coupling Obstruction** blocks $2 \times 2$ coupling of two unbounded variables | All four models remain unconditionally $\mathsf{NP}$-hard over $\mathbb{Z}$ | Cramer's rule forces $\frac{|\det(u(x), u'(y))|}{\|u(x)\|_\infty \|u'(y)\|_\infty} \to 0$; for affine wires $(x, 1), (y, 1)$, solution collapses to constant $(0, c_1)$ |

### Headline Breakthroughs

1. **Theorem 1 (The Grand Compact Connected Lie Group Dichotomy — UNCONDITIONAL):**
   For **every** compact connected Lie group $G$:
   - If $G$ is **abelian** ($G \cong \mathbb{T}^n$), then for **every** finite set of finite-order (rational-angle) constants $C \subset G_{\mathrm{tors}}$, the positive-existential group theory $\mathrm{Th}_\exists^+(G; \cdot, C)$ is decidable in **$\mathsf{P}$**.
   - If $G$ is **non-abelian**, there exists a finite set of **at most three finite-order constants** $C_G = \{t_0, i, j\} \subset G_{\mathrm{tors}}$ (two if $\mathrm{rank}(G) = 1$) such that $\mathrm{Th}_\exists^+(G; \cdot, C_G)$ is **$\exists\mathbb{R}$-complete**.
   In particular, $\mathrm{Th}_\exists^+(\mathrm{SO}(3)(K); \cdot, \{I, J\}) \equiv_m \mathrm{HT}(K)$ for every real closed field $K$ (including $\mathbb{R}$ and $\mathbb{R}_{\mathrm{alg}}$). We also note the non-compact counterpart: $\mathrm{Th}_\exists^+(\mathrm{SL}_2(K); \cdot, C) \equiv_m \mathrm{HT}(K)$ for every field $K$ with $\mathrm{char}(K) \neq 2, 3$.

2. **Theorem 2 (Sharp Dichotomy for Rational Quaternions $\mathbb{H}(\mathbb{Q})$ and Octonions $\mathbb{O}(\mathbb{Q})$ — UNCONDITIONAL):**
   - **($p$-adic Norm-Shear Automorphism Obstruction):** Let $A \in \{\mathbb{H}(\mathbb{Q}), \mathbb{O}(\mathbb{Q})\}$ and let $B \subset A$ be **any** finite set of constants (including non-unit-norm constants such as $2$ or $1 + i$). For any distinct primes $p \neq q$ not dividing the numerator or denominator of $N(b)$ for any $b \in B \setminus \{0\}$, the map $\Phi_{p, q}(x) := p^{v_q(N(x))} x$ (with $\Phi_{p, q}(0) = 0$) is a **multiplicative automorphism** of $(A; \cdot, B)$ fixing $B$ pointwise while destroying addition on $\mathbb{Q}$. Consequently, **no first-order formula** in $(A; \cdot, B)$ can define addition on $\mathbb{Q}$. Moreover, the $\mathrm{SU}(2)$-compactness obstruction persists for every finite $B \subset \mathbb{H}(\mathbb{R})^\times$ in $\mathrm{Th}_\exists^+$.
   - **(Existential Completeness with $\neq$):** Allowing disequality ($\neq$), for **every** formally real field $K$ (in particular $K = \mathbb{Q}$) and finite rational constant sets $B_0, B, B'$,
     $$\mathrm{Th}_\exists\big(\mathrm{SO}(3)(K); \cdot, B_0\big) \;\equiv_m\; \mathrm{Th}_\exists\big(\mathbb{H}(K); \cdot, B\big) \;\equiv_m\; \mathrm{Th}_\exists\big(\mathbb{O}(K); \cdot, B'\big) \;\equiv_m\; \mathrm{HT}(K).$$

3. **Theorem 3 (Complete Small-Residue Local Ring & DVR Rank-2 Completion Theorem — UNCONDITIONAL):**
   - **(All DVRs, Including $p = 2, 3, 5$ and $q = 2, 3, 4, 5$):** For **every** discrete valuation ring $(R, (\pi))$ with finite residue field $R/(\pi) \cong \mathbb{F}_q$ (in particular $\mathbb{Z}_p$ and $\mathbb{Z}_{(p)}$ for **every** prime $p \ge 2$ using only specified entries in $\{0, 1, -1\}$, and $\mathbb{F}_q[[t]], \mathbb{F}_q[t]_{(t)}$ for **every** prime power $q \ge 2$ using $\{0, 1, -1\} \cup \{1 + \zeta t\}$),
     $$B_2(R) \;\equiv_m\; \mathrm{AltComp}_2(1; R) \;\equiv_m\; \mathrm{SymComp}_2^+(2; R) \;\equiv_m\; \mathrm{SymComp}_2^{\mathrm{hyp}}(2; R) \;\equiv_m\; \mathrm{HT}(R).$$
     In particular, all four rank-$2$ completion problems are unconditionally **undecidable** over $\mathbb{F}_q[t]_{(t)}$ for **every** prime power $q \ge 2$ (including $q = 2, 3, 4, 5$).
   - **(Sharp Semilocal Threshold Drop $|R/\mathfrak{m}_t| \ge 7 \to 5$):** Theorem 1 of [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md) holds for every **$4$-unit-rich** ring $R$—including every semilocal ring with all residue fields $|R/\mathfrak{m}_t| \ge 5$ (e.g., $\mathbb{Z}_{(5)}$ and $\mathbb{Z}_{(5)} \cap \mathbb{Z}_{(7)}$)—using only entries in $\{0, 1, -1\}$.

4. **Theorem 4 (Cramer–Bézout Coupling Obstruction for $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ and $B_2(\mathbb{Z})$ — UNCONDITIONAL):**
   Although representing integers/rationals by primitive Bézout-witnessed vectors $v_x = (p_x, q_x) \in \mathbb{Z}^2$ ($\exists w_x : v_x \cdot w_x = 1$) bypasses the single-vector GCD-pinning obstruction and pins $v_x^\perp = \pm(-q_x, p_x)$, no $2 \times 2$ dot-product system $u(x) \cdot v = c_1 \land u'(y) \cdot v = c_2$ with constant $(c_1, c_2) \neq (0, 0)$ can pin an integer vector $v \in \mathbb{Z}^2$ coupling two independent unbounded variable encodings $u(x), u'(y) \in \mathbb{Z}^2$: any such system forces $\frac{|\det(u(x), u'(y))|}{\|u(x)\|_\infty \|u'(y)\|_\infty} \to 0$, and for affine wires $u(x) = (x, 1), u'(y) = (y, 1)$ forces $c_1 = c_2$ and collapses $v = (0, c_1)$ to a constant.

---

## 1. Theorem 1: The Grand Compact Connected Lie Group Dichotomy

For a group $G$ and a finite constant set $C \subset G$, let $\mathrm{Th}_\exists^+(G; \cdot, C)$ denote the decision problem of determining whether a finite system of pure group word equations $w_r(X_1, \dots, X_m; C) = 1$ ($1 \le r \le s$) admits a solution $(X_1, \dots, X_m) \in G^m$.

### Lemma 1.1 (Single Finite-Order Element Centralizer & Goto Commutator Pinning — UNCONDITIONAL)

Let $G$ be any compact connected **non-abelian** Lie group. Then there exists a **single finite-order element** $t_0 \in G_{\mathrm{tors}}$ such that the set
$$H := \big\{ g \in G : \exists\, u, v \in G,\; u t_0 = t_0 u \;\land\; v t_0 = t_0 v \;\land\; g = u v u^{-1} v^{-1} \big\}$$
is a closed subgroup of $G$ isomorphic to either $\mathrm{SU}(2)$ or $\mathrm{SO}(3)$.

#### Proof of Lemma 1.1
Let $T \subset G$ be a maximal torus of dimension $\ell = \mathrm{rank}(G) \ge 1$, with root system $\Phi = \Phi(G, T)$ and Weyl group $W = N_G(T)/T$. Since $G$ is compact, connected, and non-abelian, $\Phi \neq \emptyset$. Fix any root $\alpha \in \Phi$ and let $S := (\ker \alpha)^0 \subset T$ be the identity component of $\ker(\alpha: T \to S^1)$, so $S \cong \mathbb{T}^{\ell - 1}$ is a subtorus of codimension $1$ in $T$.

- **Case $\ell = 1$:** Then $S = \{1\}$, $t_0 = 1$, $Z_G(1) = G$, and $G$ itself is a compact connected non-abelian Lie group of rank $1$, hence $G \cong \mathrm{SU}(2)$ or $\mathrm{SO}(3)$.
- **Case $\ell \ge 2$:** Consider the centralizer $Z_G(S)$. Because $S$ is a torus in a compact connected Lie group $G$, $Z_G(S)$ is **connected** (Cartan–Borel theorem) with Lie algebra $\mathfrak{z}_{\mathfrak{g}}(S) = \mathfrak{t} \oplus \mathfrak{g}_\alpha \oplus \mathfrak{g}_{-\alpha}$ and Weyl group $W(Z_G(S), T) = \{1, s_\alpha\}$. For each $\beta \in \Phi \setminus \{\pm \alpha\}$, $\beta|_S \not\equiv 1$ (since $\Phi$ is reduced and $\dim S = \dim T - 1$), so $\ker(\beta) \cap S$ is a proper closed subgroup of $S$. Likewise, for each $w \in W \setminus \{1, s_\alpha\}$, the fixed-point subgroup $S^w := \{s \in S : w(s) = s\}$ is a proper closed subgroup of $S$ (otherwise $w$ acts trivially on $\ker \alpha$, forcing $w \in \{1, s_\alpha\}$). Since $\Phi$ and $W$ are finite,
  $$B := \bigcup_{\beta \in \Phi \setminus \{\pm \alpha\}} (\ker(\beta) \cap S) \;\cup\; \bigcup_{w \in W \setminus \{1, s_\alpha\}} S^w$$
  is a finite union of proper closed subgroups of $S$, so $S \setminus B$ is open and dense in $S$. Because the torsion subgroup $S_{\mathrm{tors}} \cong (\mathbb{Q}/\mathbb{Z})^{\ell - 1}$ is dense in $S$, there exists a **single finite-order element** $t_0 \in S_{\mathrm{tors}} \setminus B$.

We claim that $Z_G(t_0) = Z_G(S)$ (including connected components):
1. At the Lie algebra level, $\mathrm{Lie}(Z_G(t_0)) = \mathfrak{t} \oplus \bigoplus_{\beta(t_0) = 1} \mathfrak{g}_\beta = \mathfrak{t} \oplus \mathfrak{g}_\alpha \oplus \mathfrak{g}_{-\alpha} = \mathrm{Lie}(Z_G(S))$ because $t_0 \notin \ker(\beta)$ for all $\beta \notin \{\pm \alpha\}$. Since $Z_G(S)$ is connected, $Z_G(t_0)^0 = Z_G(S)$.
2. Let $g \in Z_G(t_0)$ be arbitrary. Then $g$ normalizes $Z_G(t_0)^0 = Z_G(S)$, so $g T g^{-1}$ is a maximal torus of the compact connected group $Z_G(S)$. By conjugacy of maximal tori in $Z_G(S)$, there exists $h \in Z_G(S)$ such that $n := h g \in N_G(T)$. Since $h, g \in Z_G(t_0)$, we have $n t_0 n^{-1} = t_0$, so the Weyl element $w = n T \in W$ fixes $t_0$. Since $t_0 \notin S^w$ for all $w \notin \{1, s_\alpha\}$, we must have $w \in \{1, s_\alpha\} = W(Z_G(S), T)$. Every element of $W(Z_G(S), T)$ has a representative in $Z_G(S)$ and $T \subset Z_G(S)$, so $n \in Z_G(S)$, hence $g = h^{-1} n \in Z_G(S)$. Thus $Z_G(t_0) = Z_G(S)$.

Finally, $Z_G(S) = S \cdot H_\alpha$ is an almost-direct product where $S$ is central in $Z_G(S)$ and $H_\alpha = [Z_G(S), Z_G(S)]$ is a compact connected semisimple Lie group of rank $1$, hence $H_\alpha \cong \mathrm{SU}(2)$ or $\mathrm{SO}(3)$. For any $u = s_1 h_1$ and $v = s_2 h_2$ in $Z_G(S)$ ($s_1, s_2 \in S$, $h_1, h_2 \in H_\alpha$), centrality of $S$ yields $[u, v] = [h_1, h_2] \in H_\alpha$. Conversely, every element of $\mathrm{SU}(2)$ is conjugate to $e^{\theta i} = \cos\theta + \sin\theta\, i$, which is the **single commutator**
$$[e^{(\theta/2)i},\; j] = e^{(\theta/2)i} j e^{-(\theta/2)i} j^{-1} = e^{(\theta/2)i} e^{(\theta/2)i} = e^{\theta i},$$
and the identical formula descends to $\mathrm{SO}(3) = \mathrm{SU}(2)/\{\pm 1\}$. Therefore $H = \{[u, v] : u, v \in Z_G(t_0)\} = H_\alpha \cong \mathrm{SU}(2)$ or $\mathrm{SO}(3)$. $\square$

---

### Lemma 1.2 ($\mathrm{SO}(3)(K)$ Is $\mathrm{HT}(K)$-Complete for Every Real Closed Field $K$ — UNCONDITIONAL)

Let $K$ be any real closed field (in particular $K = \mathbb{R}$ or $K = \mathbb{R}_{\mathrm{alg}}$), and let $I = [i], J = [j] \in \mathrm{SO}(3)(K) := \mathrm{SU}(2)(K)/\{\pm 1\}$ be the $180^\circ$ rotations about the $x$- and $y$-axes (with $K_0 := IJ = [k]$). Then
$$\mathrm{Th}_\exists^+\big(\mathrm{SO}(3)(K);\; \cdot,\; \{I, J\}\big) \;\equiv_m\; \mathrm{HT}(K).$$
In particular, $\mathrm{Th}_\exists^+(\mathrm{SO}(3); \cdot, \{I, J\})$ is **$\exists\mathbb{R}$-complete**.

#### Proof of Lemma 1.2
Every element of $\mathrm{SO}(3)(K)$ is an equivalence class $[q] = \{\pm q\}$ of $q \in \mathrm{SU}(2)(K)$. Note that $I^2 = J^2 = K_0^2 = 1$ and $I, J, K_0$ commute pairwise.

1. **Pinning $\mathrm{SO}(2)_x, \mathrm{SO}(2)_y, \mathrm{SO}(2)_z$ and $\mathbb{RP}^2$:**
   - In $\mathrm{SO}(3)(K)$, $Z_{\mathrm{SO}(3)}(I) = \mathrm{SO}(2)_x \cup J \cdot \mathrm{SO}(2)_x \cong O(2)(K)$. Every reflection in $J \cdot \mathrm{SO}(2)_x$ squares to $1 \in \mathrm{SO}(2)_x$, while every element of $\mathrm{SO}(2)_x$ is a square in $\mathrm{SO}(2)_x$ (since $K$ is real closed). Hence
     $$X \in \mathrm{SO}(2)_x \;\Longleftrightarrow\; \exists\, U \in \mathrm{SO}(3)(K) : U I = I U \;\land\; X = U^2,$$
     and symmetrically for $\mathrm{SO}(2)_y$ and $\mathrm{SO}(2)_z$.
   - The conjugacy class of $I$ in $\mathrm{SO}(3)(K)$ is precisely $\mathbb{RP}^2(K) = \{[p_1 i + p_2 j + p_3 k] : p_1^2 + p_2^2 + p_3^2 = 1\}$, pinned by $\exists G : G P = I G$ (which automatically excludes $P = 1$).
2. **Unsigned real-part readout via conjugacy:**
   For any $A = [q_A], B = [q_B] \in \mathrm{SO}(3)(K)$, because $K$ is real closed,
   $$\exists\, G \in \mathrm{SO}(3)(K) : G A = B G \;\Longleftrightarrow\; |\mathrm{Re}(q_A)| = |\mathrm{Re}(q_B)|.$$
   We represent any $a \in [0, 1] \subseteq K$ by $X_a = [a + \sqrt{1 - a^2}\, i] \in \mathrm{SO}(2)_x$, whose conjugacy class uniquely determines $a = |\mathrm{Re}(X_a)| \in [0, 1]$.
3. **Axis copying, exact multiplication, order relation, and dyadic constants:**
   - Pin $R_k \in \mathrm{SO}(2)_z$ by $R_k^2 = K_0$, so $R_k = [\frac{1}{\sqrt{2}}(1 \pm k)]$. For either sign branch, $R_k I R_k^{-1} = J$, so $R_k X_b = Y_b R_k$ uniquely copies $X_b \in \mathrm{SO}(2)_x$ to $Y_b = [b \pm \sqrt{1 - b^2}\, j] \in \mathrm{SO}(2)_y$.
   - **Multiplication $a \cdot b = c$ ($a, b, c \in [0, 1]$):** For all sign choices, $|\mathrm{Re}(X_a Y_b)| = |a b| = a b$, so $\exists G : G (X_a Y_b) = X_c G \iff a \cdot b = c$.
   - **Order $w \ge a$ ($a, w \in [0, 1]$):** Directly definable via multiplication as $\exists X_c \in \mathrm{SO}(2)_x : w \cdot |\mathrm{Re}(X_c)| = a$.
   - **Constants $1/2, 1/4, 1/8, 9/64$:** Pin $R_i \in \mathrm{SO}(2)_x$ by $R_i^2 = I$, so $|\mathrm{Re}(R_i)| = 1/\sqrt{2}$. Multiplying $R_i$ by itself gives $X_{1/2}$ ($|\mathrm{Re}(X_{1/2})| = 1/2$ unambiguously); repeated multiplication yields $X_{1/4}, X_{1/8}, X_{1/16}, X_{1/64}$, and addition (below) yields $X_{9/64}$.
4. **Sign-free unsigned addition $a + b = w$ for $a, b \in (0, 3/8]$:**
   Set $Q_0 := R_k \cdot I = [\frac{1}{\sqrt{2}}(i \pm j)] \in \mathbb{RP}^2(K)$. Given $X_a, X_b, X_w \in \mathrm{SO}(2)_x$ with $a, b \in (0, 3/8]$:
   - Impose $w \ge a$ and $w \ge b$ (using the order gadget above; note $w \ge a > 0$).
   - Introduce $P \in \mathbb{RP}^2(K)$ ($\exists G_1 : G_1 P = I G_1$) with $|\mathrm{Re}(P I)| = a$ and $|\mathrm{Re}(P J)| = b$. Since $a^2 + b^2 \le 9/32 < 1$, a solution $P = [a i + b j + \sqrt{1 - a^2 - b^2}\, k]$ exists in $\mathbb{RP}^2(K)$, and any solution has $P = [\varepsilon_1 a i + \varepsilon_2 b j + p_3 k]$ ($\varepsilon_1, \varepsilon_2 \in \{\pm 1\}$).
   - Introduce $Z \in \mathbb{RP}^2(K)$ ($\exists G_2 : G_2 Z = I G_2$) with $Z J = J Z$ and $|\mathrm{Re}(Z I)| = w$. In $\mathrm{SO}(3)(K)$, $Z J = J Z$ forces either $Z = J$ or $z_2 = 0$; since $|\mathrm{Re}(J I)| = |\mathrm{Re}(K_0)| = 0 < w$, the branch $Z = J$ is **ruled out**, forcing $Z = [\varepsilon_3 w i + z_3 k]$ (which exists in $K$ whenever $w = a + b \le 3/4$, as $1 - w^2 \ge 7/16 > 0$).
   - Impose $|\mathrm{Re}(P Q_0)| = |\mathrm{Re}(Z Q_0)|$ via conjugacy. For every sign branch of $R_k, P, Z$, this yields
     $$\frac{|a \pm b|}{\sqrt{2}} = \frac{w}{\sqrt{2}} \;\Longleftrightarrow\; |a \pm b| = w.$$
     Because $a > 0$ and $b > 0$, we have $|a - b| = \max(a, b) - \min(a, b) < \max(a, b) \le w$, so $|a - b| = w$ is **impossible**. Hence $w = a + b$ unconditionally.
5. **Polynomial-time reduction from $\mathrm{HT}(K)$:**
   By the Grigoriev–Vorobjov / Basu–Pollack–Roy ball bound and Tarski's transfer principle for real closed fields $K$, a polynomial system $P_r(\mathbf{x}) = 0$ of bit-length $L$ is solvable in $K^n$ iff it has a solution in $[-2^{2^{cL}}, 2^{2^{cL}}]^n$. Constructing the nonzero scale constant $e_m = 2^{-2^{m+1}}$ via $m = O(L)$ repeated squarings from $1/4$ and rescaling $y_i = e_m x_i$ reduces $\mathrm{HT}(K)$ in polynomial time to conjunctions of $x = 1/16$, $x + y = z$, and $x \cdot y = z$ with all variables in $[-1/16, 1/16]$. Shifting each $x \in [-1/16, 1/16]$ to $u_x := \frac{1}{8} + x \in [\frac{1}{16}, \frac{3}{16}] \subset (0, \frac{3}{8}]$ converts:
   - $x + y = z \iff u_x + u_y = u_z + \frac{1}{8}$ (all sums $\le 3/8$),
   - $x \cdot y = z \iff u_x u_y + \frac{9}{64} = u_z + \frac{1}{8}(u_x + u_y)$ (all intermediate terms in $[\frac{1}{256}, \frac{3}{8}]$).
   All gadgets were verified symbolically in SymPy across all sign branches. $\square$

---

### Theorem 1 (The Grand Compact Connected Lie Group Dichotomy — UNCONDITIONAL)

Let $G$ be any compact connected Lie group.
1. **(Abelian Case):** If $G$ is abelian ($G \cong \mathbb{T}^n = (\mathbb{R}/\mathbb{Z})^n$), then for **every** finite set of finite-order constants $C \subset G_{\mathrm{tors}} \cong (\mathbb{Q}/\mathbb{Z})^n$, $\mathrm{Th}_\exists^+(G; \cdot, C) \in \mathsf{P}$.
2. **(Non-Abelian Case):** If $G$ is non-abelian, there exist **at most three finite-order constants** $C_G = \{t_0, i, j\} \subset G_{\mathrm{tors}}$ (two if $\mathrm{rank}(G) = 1$) such that
   $$\mathrm{Th}_\exists^+(G; \cdot, C_G) \;\equiv_m\; \exists\mathbb{R}.$$
3. **(Non-Compact Counterpart $\mathrm{SL}_2(K)$):** For every field $K$ with $\mathrm{char}(K) \neq 2, 3$, there exist three constants $C = \{E, W, D\} \subset \mathrm{SL}_2(K)$ such that $\mathrm{Th}_\exists^+(\mathrm{SL}_2(K); \cdot, C) \equiv_m \mathrm{HT}(K)$ (in particular $\mathrm{SL}_2(\mathbb{R})$ is $\exists\mathbb{R}$-complete, $\mathrm{SL}_2(\mathbb{Q})$ is $\mathrm{HT}(\mathbb{Q})$-complete, and $\mathrm{SL}_2(\mathbb{F}_q(t))$ is undecidable).

#### Proof of Theorem 1
- **Part (1):** Every system of pure group equations in $(\mathbb{R}/\mathbb{Z})^n$ with constants in $(\mathbb{Q}/\mathbb{Z})^n$ is a linear system $A x \equiv b \pmod{\mathbb{Z}}$ with $A \in M_{m \times d}(\mathbb{Z})$ and $b \in (\mathbb{Q}/\mathbb{Z})^m$. Computing the Smith Normal Form $S = U A V = \mathrm{diag}(s_1, \dots, s_r, 0, \dots, 0)$ over $\mathbb{Z}$ in polynomial time transforms the system to $s_i y_i \equiv (Ub)_i \pmod{\mathbb{Z}}$. Since $\mathbb{R}/\mathbb{Z}$ is divisible, every equation with $s_i \neq 0$ is automatically solvable, so the system is solvable iff $(Ub)_i \in \mathbb{Z}$ for all $i > r$, checkable in $\mathsf{P}$.
- **Part (2):** By Lemma 1.1, a single finite-order constant $t_0 \in G_{\mathrm{tors}}$ defines $H_\alpha \cong \mathrm{SU}(2)$ or $\mathrm{SO}(3)$ via three pure group equations. Choosing the finite-order constants $i, j \in H_\alpha$ (order $4$ in $\mathrm{SU}(2)$, order $2$ in $\mathrm{SO}(3)$) yields $\exists\mathbb{R}$-hardness by Theorem 4(1) of [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md) (for $\mathrm{SU}(2)$) and Lemma 1.2 (for $\mathrm{SO}(3)$). For membership in $\exists\mathbb{R}$, every compact connected Lie group $G$ is the compact real form of a split reductive $\mathbb{Q}$-algebraic group and admits a faithful algebraic matrix representation $G \hookrightarrow \mathrm{O}(N, \mathbb{R})$ defined by polynomial equations over $\mathbb{R}_{\mathrm{alg}}$ in which the finite-order elements $t_0, i, j$ have algebraic coordinates; thus $\mathrm{Th}_\exists^+(G; \cdot, C_G) \le_m \exists\mathbb{R}$.
- **Part (3):** (Following the classical Mal'cev interpretability of $K$ in $\mathrm{SL}_2(K)$, made explicitly $\exists^+$:) Take $E = \binom{1\; 1}{0\; 1}$, $W = \binom{0\; -1}{1\; 0}$, $D = \binom{2\; 0}{0\; 1/2}$. The squares in $Z_{\mathrm{SL}_2(K)}(E)$ pin the unipotent subgroup $U = \{u(x) = \binom{1\; x}{0\; 1} : x \in K\} \cong (K, +)$ (so addition is $u(x)u(y) = u(z)$); $U_- = W U W^{-1}$; and $Z_{\mathrm{SL}_2(K)}(D)$ pins the diagonal torus $T = \{\mathrm{diag}(t, t^{-1})\}$. For $t \in K^\times$, the Bruhat identity $u(t) u_-(s) u(t) = g_t W^{-1}$ ($u_-(s) \in U_-, g_t \in T$) uniquely pins $g_t = \mathrm{diag}(t, t^{-1})$, giving $g_t u(y) g_t^{-1} = u(t^2 y)$. Since $\mathrm{char}(K) \neq 2, 3$, every $a \in K$ is a signed sum of four nonzero squares $a = t_1^2 - t_2^2 + t_3^2 - t_4^2$ ($t_r \in K^\times$), so $u(ab) = \prod_{r=1}^4 (g_{t_r} u(b) g_{t_r}^{-1})^{(-1)^{r-1}}$ implements full multiplication on $K$. $\square$

---

## 2. Theorem 2: Rational Quaternions $\mathbb{H}(\mathbb{Q})$ and Octonions $\mathbb{O}(\mathbb{Q})$

In [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md), we asked whether adding a single non-unit-norm constant such as $2$ or $1 + i$ to $\mathrm{PureComp}(\mathbb{H}(\mathbb{Q}); \cdot; B)$ breaks the $\mathrm{SU}(2)$-compactness and radial-automorphism obstructions and recovers $\mathrm{HT}(\mathbb{Q})$-completeness without $\neq$. We prove a sharp two-sided resolution: **no finite constant set $B$ can define addition on $\mathbb{Q}$ (even in full first-order logic!)**, yet allowing **disequality ($\neq$)** immediately yields $\mathrm{HT}(\mathbb{Q})$-completeness for $\mathrm{SO}(3)(\mathbb{Q}), \mathbb{H}(\mathbb{Q})$, and $\mathbb{O}(\mathbb{Q})$.

### Theorem 2 (Sharp Dichotomy for $\mathbb{H}(\mathbb{Q})$ and $\mathbb{O}(\mathbb{Q})$ — UNCONDITIONAL)

1. **($p$-adic Norm-Shear Automorphism Obstruction — First-Order Indefinability of $+$).** Let $A \in \{\mathbb{H}(\mathbb{Q}), \mathbb{O}(\mathbb{Q})\}$ and let $B \subset A$ be **any** finite set of constants (arbitrary, including non-unit-norm constants such as $2$ or $1 + i$). Let $p \neq q$ be any two distinct rational primes not dividing the numerator or denominator of $N(b) \in \mathbb{Q}_{>0}$ for any $b \in B \setminus \{0\}$. Then the map
   $$\Phi_{p, q} : A \longrightarrow A, \qquad \Phi_{p, q}(x) := \begin{cases} p^{v_q(N(x))} \cdot x & \text{if } x \neq 0, \\ 0 & \text{if } x = 0 \end{cases}$$
   is a **multiplicative monoid automorphism** of $(A; \cdot, B)$ that fixes every $b \in B$ pointwise while sending $(1, q, q + 1) \mapsto (1, p^2 q, q + 1)$ (destroying $1 + q = q + 1$). Consequently, **no first-order formula** in $(A; \cdot, B)$ can define the graph of addition on $\mathbb{Q}$. Furthermore, for **every** finite $B \subset \mathbb{H}(\mathbb{R})^\times$, the spherical projection of any $\exists^+$-definable subset of $(\mathbb{H}(\mathbb{R})^\times; \cdot, B)$ remains **closed** in $\mathrm{SU}(2)$.
2. **(Existential Completeness with $\neq$).** Let $K$ be any formally real field (in particular $K = \mathbb{Q}$). For the finite rational constant sets $B_0 = \{I, J, K_0, [i-j], [i+k]\} \subset \mathrm{SO}(3)(K)$, $B = \{1, -1, i, j, k, i-j, i+k\} \subset \mathbb{H}(K)$, and $B' = B \cup \{e_1, e_2\} \subset \mathbb{O}(K)$,
   $$\mathrm{Th}_\exists\big(\mathrm{SO}(3)(K); \cdot, B_0\big) \;\equiv_m\; \mathrm{Th}_\exists\big(\mathbb{H}(K); \cdot, B\big) \;\equiv_m\; \mathrm{Th}_\exists\big(\mathbb{O}(K); \cdot, B'\big) \;\equiv_m\; \mathrm{HT}(K).$$

#### Proof of Theorem 2
**Part (1):** In both $\mathbb{H}(\mathbb{Q})$ and $\mathbb{O}(\mathbb{Q})$, the reduced norm $N : A \to \mathbb{Q}_{\ge 0}$ is anisotropic ($N(x) = 0 \iff x = 0$) and strictly multiplicative ($N(xy) = N(x) N(y)$), and every $r \in \mathbb{Q}$ lies in the nucleus and center of $A$ (so $(r_1 x)(r_2 y) = (r_1 r_2)(xy)$). Hence $v_q(N(xy)) = v_q(N(x)) + v_q(N(y))$, which gives $\Phi_{p, q}(xy) = \Phi_{p, q}(x)\Phi_{p, q}(y)$. Since $p \neq q$, we have $v_q(N(\Phi_{p, q}(x))) = v_q(p^{2 v_q(N(x))} N(x)) = v_q(N(x))$, so $\Phi_{p, q}^{-1}(y) = p^{-v_q(N(y))} y$ is a two-sided inverse. By choice of $q$, $v_q(N(b)) = 0$ for all $b \in B \setminus \{0\}$, so $\Phi_{p, q}$ fixes $B$ pointwise. Because $q \nmid 1$ and $q \nmid (q + 1)$, $\Phi_{p, q}(1) = 1$ and $\Phi_{p, q}(q + 1) = q + 1$, whereas $\Phi_{p, q}(q) = p^{v_q(q^2)} q = p^2 q \neq q$, so $1 + q = q + 1$ is not preserved by $\Phi_{p, q}$. Finally, in $\mathbb{H}(\mathbb{R})^\times \cong \mathbb{R}_{>0} \times \mathrm{SU}(2)$, even when constants $b \in B$ have $|b| \neq 1$, every word equation still splits into a radial equation in $\mathbb{R}_{>0}$ and a closed spherical equation in $\mathrm{SU}(2)^{m+1}$, whose projection onto $\mathrm{SU}(2)$ is closed by compactness of $\mathrm{SU}(2)$.

**Part (2):** By Step 1 of Theorem 4 in [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md), the associator equation $(X e_1) e_2 = X(e_1 e_2)$ pins $\mathbb{H}(K) \subseteq \mathbb{O}(K)$. In $\mathbb{H}(K)$, nonzero pure imaginary vectors $\mathrm{Im}\,\mathbb{H}(K) \setminus \{0\}$ are pinned by $\exists G, G' : G G' = 1 \land G P = (-P) G \land P \neq 0$, and projective incidence $p \cdot \ell = 0$ in $\mathbb{P}^2(K) = \mathbb{P}(\mathrm{Im}\,\mathbb{H}(K))$ is $P L = -L P$. In $\mathrm{SO}(3)(K) = \mathbb{H}(K)^\times / K^\times$ (where $N(v) > 0$ for all $v \in \mathrm{Im}\,\mathbb{H}(K) \setminus \{0\}$ since $K$ is formally real), $\mathbb{P}^2(K)$ is pinned by $P^2 = 1 \land P \neq 1$, and incidence $p \cdot \ell = 0$ is $P L = L P \land P \neq L$.

Represent each $a \in K$ by the affine point $P_a = [a : 0 : 1]$ on the $x$-axis $L_x = [0 : 1 : 0]$ (pinned by $P_a \perp L_x$ and $P_a \not\perp L_\infty$ where $L_\infty = [0 : 0 : 1]$, i.e., one disequality!). Using the constants $X_\infty = [1 : 0 : 0] = i$, $Y_\infty = [0 : 1 : 0] = j$, $O = L_\infty = [0 : 0 : 1] = k$, $D_\infty = [1 : -1 : 0] = i - j$, and $P_1 = [1 : 0 : 1] = i + k$:
- **Addition $a + b = c$:** Form $B_y = (P_b \vee D_\infty) \wedge L_y = [0 : b : 1]$, $Q = (B_y \vee X_\infty) \wedge (P_a \vee Y_\infty) = [a : b : 1]$, and $P_c = (Q \vee D_\infty) \wedge L_x = [a + b : 0 : 1]$.
- **Multiplication $a \cdot b = c$:** Form $M_b = (B_y \vee X_\infty) \wedge (P_1 \vee Y_\infty) = [1 : b : 1]$, $R = (O \vee M_b) \wedge (P_a \vee Y_\infty) = [a : a b : 1]$, $R_y = (R \vee X_\infty) \wedge L_y = [0 : ab : 1]$, and $P_c = (R_y \vee D_\infty) \wedge L_x = [ab : 0 : 1]$.

Every join $U \vee V$ connects two provably distinct points (e.g., an affine point with $z \neq 0$ and a point on $L_\infty$ with $z = 0$, or $O = [0 : 0 : 1]$ and $M_b = [1 : b : 1]$), and every meet intersects two provably distinct lines, for **all** $(a, b) \in K^2$ (including $a = 0, b = 0, a = b$). Both $\Phi_{p, q}$ and the $\mathbb{P}^2(K)$ constructions were verified symbolically in SymPy. $\square$

---

## 3. Theorem 3: Cracking All Small-Residue Local Rings & DVRs ($p = 2, 3, 5$)

In [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md), Theorem 1 required $R$ to be $6$-unit-rich (needing $|R/\mathfrak{m}_t| \ge 7$), leaving $\mathbb{Z}_5, \mathbb{Z}_3, \mathbb{Z}_2$ and $\mathbb{F}_p[[t]]$ ($p \in \{2, 3, 5\}$) open—with $\mathbb{Z}_2$ and $\mathbb{F}_2[[t]]$ seemingly blocked by the fact that $u + v = w$ has **no solutions** in $(R^\times)^3$. We break this barrier completely via a **$1$-shifted unit-addition gate** that works over **every** commutative ring $R$ with $1 \neq 0$.

### Lemma 3.1 (Universal $1$-Shifted Unit Addition Gate — UNCONDITIONAL)

For **every** commutative ring $R$ with $1 \neq 0$ (including $\mathbb{Z}_2$ and $\mathbb{F}_2[[t]]$), in all four rank-$2$ completion models—$B_2(R)$, $\mathrm{AltComp}_2(1; R)$, $\mathrm{SymComp}_2^+(2; R)$, and $\mathrm{SymComp}_2^{\mathrm{hyp}}(2; R)$—the ternary relation on units
$$u_1 \oplus u_2 = u_3 \;\Longleftrightarrow\; u_1 + u_2 = u_3 + 1 \qquad (u_1, u_2, u_3 \in R^\times)$$
is implementable in constant size using only specified entries in $\{0, 1, -1\}$.

#### Proof of Lemma 3.1
Unit wire transport (producing $u_x = (x, 0)$, $\tilde{u}_x = (0, x)$, $v_{x^{-1}}, r_{x^{-1}}$ and arbitrary pairs $(x, y)$ for $x, y \in R^\times$) and unit multiplication $xy = z$ ($x, y, z \in R^\times$) in Theorem 1 of [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md) hold over **every** commutative ring $R$ with $1 \neq 0$, with no unit-richness hypothesis. Given $u_1, u_2, u_3 \in R^\times$:
- **In $B_2(R)$ and $\mathrm{SymComp}_2^+(2; R)$ ($a \cdot b = a_1 b_1 + a_2 b_2$):** Build $d = (u_2^{-1}, u_2^{-1})$ and $e = (u_1 u_3^{-1}, u_3^{-1})$ (since $u_1 u_3^{-1}, u_3^{-1} \in R^\times$). Pin $c = (c_1, c_2)$ by $c \cdot E_1 = 1$ (forcing $c_1 = 1$) and $c \cdot d = 1$ (forcing $u_2^{-1} + c_2 u_2^{-1} = 1 \iff c_2 = u_2 - 1$, **even when $u_2 - 1$ is not a unit!**). Impose $c \cdot e = 1$:
  $$1 \cdot (u_1 u_3^{-1}) + (u_2 - 1) u_3^{-1} = 1 \;\Longleftrightarrow\; u_1 + u_2 = u_3 + 1.$$
- **In $\mathrm{AltComp}_2(1; R)$ ($\omega(a, b) = a_1 b_2 - a_2 b_1$):** Build $d = (-u_2^{-1}, u_2^{-1})$ and $e = (-u_3^{-1}, u_1 u_3^{-1})$. Pin $c = (1, u_2 - 1)$ by $\omega(c, E_2) = 1$ and $\omega(c, d) = 1$. Then $\omega(c, e) = 1 \iff (u_1 + u_2 - 1) u_3^{-1} = 1 \iff u_1 + u_2 = u_3 + 1$.
- **In $\mathrm{SymComp}_2^{\mathrm{hyp}}(2; R)$ ($a \cdot_{\mathrm{hyp}} b = a_1 b_2 + a_2 b_1$):** Build $d = (u_2^{-1}, u_2^{-1})$ and $e = (u_3^{-1}, u_1 u_3^{-1})$. Pin $c = (1, u_2 - 1)$ by $c \cdot_{\mathrm{hyp}} E_2 = 1$ and $c \cdot_{\mathrm{hyp}} d = 1$. Then $c \cdot_{\mathrm{hyp}} e = 1 \iff u_1 + u_2 = u_3 + 1$. $\square$

---

### Theorem 3 (All DVRs & All $4$-Unit-Rich Semilocal Rings — UNCONDITIONAL)

1. **(Lowering the General Threshold to $|R/\mathfrak{m}_t| \ge 5$).** Let $R$ be any **$4$-unit-rich** commutative ring (meaning for all $a_1, a_2, a_3 \in R$, there exists $s \in R^\times$ with $s + a_i \in R^\times$ for $i = 1, 2, 3$—in particular every field $|K| \ge 5$ and every semilocal ring with all residue fields $|R/\mathfrak{m}_t| \ge 5$, such as $\mathbb{Z}_5, \mathbb{Z}_{(5)}, \mathbb{F}_5[[t]]$, and $\mathbb{Z}_{(5)} \cap \mathbb{Z}_{(7)}$). Then
   $$B_2(R) \;\equiv_m\; \mathrm{AltComp}_2(1; R) \;\equiv_m\; \mathrm{SymComp}_2^+(2; R) \;\equiv_m\; \mathrm{SymComp}_2^{\mathrm{hyp}}(2; R) \;\equiv_m\; \mathrm{HT}(R)$$
   via uniform polynomial-time reductions using only specified entries in $\{0, 1, -1\}$.
2. **(Every Discrete Valuation Ring, Including $p = 2, 3, 5$ and $q = 2, 3, 4, 5$).** Let $(R, \mathfrak{m})$ be **any** discrete valuation ring with uniformizer $\pi$ and finite residue field $R/\mathfrak{m} \cong \mathbb{F}_q$ ($q \ge 2$). Then
   $$B_2(R) \;\equiv_m\; \mathrm{AltComp}_2(1; R) \;\equiv_m\; \mathrm{SymComp}_2^+(2; R) \;\equiv_m\; \mathrm{SymComp}_2^{\mathrm{hyp}}(2; R) \;\equiv_m\; \mathrm{HT}(R).$$
   Specifically:
   - Over $\mathbb{Z}_p$ and $\mathbb{Z}_{(p)}$ for **every** prime $p \ge 2$ (including $p = 2, 3, 5$), the reductions use **only specified entries in $\{0, 1, -1\}$**.
   - Over $\mathbb{F}_q[[t]]$ and $\mathbb{F}_q[t]_{(t)}$ for **every** prime power $q \ge 2$ (including $q = 2, 3, 4, 5$), the reductions use $\{0, 1, -1\} \cup \{1 + \zeta t : \zeta \in \mathbb{F}_q\}$; in particular, all four rank-$2$ completion problems are **unconditionally undecidable** over $\mathbb{F}_q[t]_{(t)}$ for every prime power $q \ge 2$ (by Denef's theorem on $\mathrm{HT}(\mathbb{F}_q[t]_{(t)})$).

#### Proof of Theorem 3
**Part (1):** Represent every variable $x \in R$ as a sum of two units $x = u_x + v_x$ ($u_x, v_x \in R^\times$; always possible in a $4$-unit-rich ring by picking $u_x \in R^\times$ avoiding $\{0, x\}$). Every addition $(u_x + v_x) + (u_y + v_y) = u_z + v_z$ and every multiplication $(u_x + v_x)(u_y + v_y) = u_x u_y + u_x v_y + v_x u_y + v_x v_y = u_z + v_z$ reduces to iterating a single **$3$-to-$2$ unit-sum reduction** $u_1 + u_2 + u_3 = w_1 + w_2$ ($u_i, w_j \in R^\times$) and checking $a_1 + a_2 = b_1 + b_2$. To implement $u_1 + u_2 + u_3 = w_1 + w_2$: pick $w_1 \in R^\times$ avoiding the **four** forbidden residue classes $\{0, \bar{u}_1, \bar{u}_1 + \bar{u}_2, \bar{u}_1 + \bar{u}_2 + \bar{u}_3\}$ (guaranteed to exist by $4$-unit-richness and CRT), and enforce the three binary unit-addition gates
$$q_1 + w_1 = u_1, \qquad q_1 + u_2 = q_2, \qquad q_2 + u_3 = w_2.$$
Similarly, $a_1 + a_2 = b_1 + b_2$ is implemented by picking $t \in R^\times$ avoiding $\{0, -\bar{a}_1, -(\bar{a}_1 + \bar{a}_2), \bar{b}_1\}$ (four classes) and imposing $p_1 = a_1 + t$, $p_2 = p_1 + a_2$, $p_3 + b_1 = t$, $p_3 + b_2 = p_2$. Thus $\mathrm{HT}(R)$ reduces in polynomial time to unit multiplication and binary unit addition, completing Part (1).

**Part (2):** By Part (1), it remains to treat $q \in \{2, 3, 4\}$. Given a polynomial system $P_r(x_1, \dots, x_n) = 0$ of degree $d_r$ over $R$, substitute $y_i := \pi x_i \in \mathfrak{m}$ and multiply by $\pi^{d_r + 1}$:
$$\tilde{P}_r(y_1, \dots, y_n) := \pi^{d_r + 1} P_r(y_1/\pi, \dots, y_n/\pi) = 0.$$
Since $R$ is a domain and $\pi \neq 0$, $\tilde{P}_r(\mathbf{y}) = 0$ has a solution in $\mathfrak{m}^n$ iff $P_r(\mathbf{x}) = 0$ has a solution in $R^n$, and **every** coefficient of $\tilde{P}_r$ lies in $\mathfrak{m}$. Encode each $y \in \mathfrak{m}$ by the unit $u_y := 1 + y \in 1 + \mathfrak{m} \subseteq R^\times$. Using Lemma 3.1 ($\oplus$) and unit multiplication:
- **Addition $y_1 + y_2 = y_3$:** $u_{y_1} \oplus u_{y_2} = u_{y_3}$.
- **Multiplication $y_1 y_2 = y_3$:** Introduce $s, p \in R^\times$ with $u_{y_1} \oplus u_{y_2} = s$, $u_{y_1} \cdot u_{y_2} = p$, and $s \oplus u_{y_3} = p$. (Indeed, $s = 1 + y_1 + y_2 \in 1 + \mathfrak{m}$, and $s + u_{y_3} - 1 = 1 + y_1 + y_2 + y_3 = (1 + y_1)(1 + y_2) \iff y_1 y_2 = y_3$.)
- **Pinning $u \in 1 + \mathfrak{m}$ (excluding spurious units in $R^\times \setminus (1 + \mathfrak{m})$):**
  - **$q = 2$ ($\mathbb{Z}_2, \mathbb{Z}_{(2)}, \mathbb{F}_2[[t]], \mathbb{F}_2[t]_{(t)}$):** Automatic, since $R^\times = 1 + \mathfrak{m}$.
  - **$q = 3$ ($\mathbb{Z}_3, \mathbb{Z}_{(3)}, \mathbb{F}_3[[t]], \mathbb{F}_3[t]_{(t)}$):** Impose $\exists v \in R^\times : u \oplus v = 1$ (i.e., $u + v = 2$). For $u \equiv 1 \pmod{\mathfrak{m}}$, $v = 2 - u \equiv 1 \in R^\times$; for $u \equiv -1 \pmod{\mathfrak{m}}$, $v = 2 - u \equiv 0 \notin R^\times$.
  - **$q = 4$ ($\mathbb{F}_4[[t]], \mathbb{F}_4[t]_{(t)}, \mathbb{Z}_2[\zeta_3]$):** Impose the existence of units $u_2, s_1, s_2, u_3 \in R^\times$ witnessing $y_2 = y^2$ and $y_3 = y \cdot y_2 = y^3$ via the multiplication gadget above. For $y \in \mathfrak{m}$, all five values lie in $1 + \mathfrak{m} \subseteq R^\times$; for $y \equiv 1 \pmod{\mathfrak{m}}$, $u = 1 + y \equiv 0 \notin R^\times$; for $y \equiv \alpha, \alpha^2 \pmod{\mathfrak{m}}$, $s_2 = 1 + y + y^2 \equiv 0 \notin R^\times$ and $u_3 = 1 + y^3 \equiv 0 \notin R^\times$.
- **Constructing the uniformizer constant $u_\pi = 1 + \pi$:**
  - Over $\mathbb{Z}_2, \mathbb{Z}_{(2)}$ ($\pi = 2$): $(-1) \oplus (-1) = -3 \in R^\times$ and $(-1) \cdot (-3) = 3 = 1 + 2$, using only $\{0, 1, -1\}$.
  - Over $\mathbb{Z}_3, \mathbb{Z}_{(3)}$ ($\pi = 3$): $1 + 1 = 2 \in R^\times$ (unit addition) and $2 \cdot 2 = 4 = 1 + 3$, using only $\{0, 1, -1\}$.
  - Over $\mathbb{F}_q[[t]], \mathbb{F}_q[t]_{(t)}$ ($\pi = t$): include the specified entries $1 + \zeta t \in R^\times$ ($\zeta \in \mathbb{F}_q$).
All identities and finite-field checks were verified exhaustively in Python/SymPy. $\square$

---

## 4. Theorem 4: The Cramer–Bézout Coupling Obstruction in $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ and $B_2(\mathbb{Z})$

Can **Bézout-Transport**—encoding integers or rationals as **primitive** vectors $v_x = (p_x, q_x) \in \mathbb{Z}^2$ with $\gcd(p_x, q_x) = 1$, pinned primitive by a Bézout witness $w_x \in \mathbb{Z}^2$ with $v_x \cdot w_x = 1$—bypass the GCD-pinning obstruction (Theorem 2(2) of [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md)) and prove $\mathrm{SymComp}_2^+(2; \mathbb{Z}) \equiv_m \mathrm{HT}(\mathbb{Z})$?

Notice first that Bézout-Transport *does* achieve one non-trivial primitive operation over $\mathbb{Z}$: given any primitive $v_x = (p_x, q_x)$, imposing $v_x^\perp \cdot v_x = 0$ and $\exists w_x^\perp : v_x^\perp \cdot w_x^\perp = 1$ pins $v_x^\perp = \pm(-q_x, p_x)$ uniquely up to sign. However, when we attempt to **couple two independent variables** $x, y$ into a single integer vector $v \in \mathbb{Z}^2$ via two constant dot-product equations, we hit a sharp, second-generation arithmetic barrier:

### Theorem 4 (Cramer–Bézout Coupling Obstruction — UNCONDITIONAL)

Let $S_1, S_2$ be infinite sets and let $u : S_1 \to \mathbb{Z}^2$ and $u' : S_2 \to \mathbb{Z}^2$ be any two variable encodings. Suppose there exist integer constants $(c_1, c_2) \in \mathbb{Z}^2 \setminus \{(0, 0)\}$ such that for **every** $(x, y) \in S_1 \times S_2$, the $2 \times 2$ dot-product system
$$u(x) \cdot v = c_1, \qquad u'(y) \cdot v = c_2$$
admits an integer solution $v = v(x, y) \in \mathbb{Z}^2$. Then:
1. **(Asymptotic Collinearity Barrier):** For every $(x, y) \in S_1 \times S_2$ with $\det(u(x), u'(y)) \neq 0$,
   $$\frac{|\det(u(x), u'(y))|}{\|u(x)\|_\infty \|u'(y)\|_\infty} \;\le\; \frac{|c_1|}{\|u(x)\|_\infty} + \frac{|c_2|}{\|u'(y)\|_\infty}.$$
   In particular, if both $\|u(x)\|_\infty \to \infty$ and $\|u'(y)\|_\infty \to \infty$, then $\sin\angle(u(x), u'(y)) \to 0$, so **no** encoding with two non-collinear unbounded directions (including primitive rational wires $(p_x, q_x)$) can support $2 \times 2$ constant dot-product coupling.
2. **(Affine-Wire Collapse):** Even when both encodings share the same limiting direction—specifically for affine wires $u(x) = (x, 1)$ and $u'(y) = (y, 1)$ ($x, y \in \mathbb{Z}$)—solvability for all $(x, y) \in \mathbb{Z}^2$ forces $c_1 = c_2$ and collapses $v(x, y) = (0, c_1)$ to a **constant vector** with zero coupling between $x$ and $y$.

#### Proof of Theorem 4
Let $(x, y) \in S_1 \times S_2$ satisfy $\Delta := \det(u(x), u'(y)) \neq 0$. By Cramer's rule, the unique solution in $\mathbb{Q}^2$ is
$$v = \frac{1}{\Delta} \begin{pmatrix} c_1 u'_2(y) - c_2 u_2(x) \\ c_2 u_1(x) - c_1 u'_1(y) \end{pmatrix}.$$
Since $(c_1, c_2) \neq (0, 0)$, we have $v \neq (0, 0)$; since $v \in \mathbb{Z}^2$, at least one coordinate of $v$ has absolute value $\ge 1$, so $\|v\|_\infty \ge 1$. Taking $\ell_\infty$-norms gives
$$|\Delta| \;\le\; \max\big(|c_1 u'_2(y) - c_2 u_2(x)|,\; |c_2 u_1(x) - c_1 u'_1(y)|\big) \;\le\; |c_1| \|u'(y)\|_\infty + |c_2| \|u(x)\|_\infty.$$
Dividing by $\|u(x)\|_\infty \|u'(y)\|_\infty$ yields Part (1). For Part (2), substituting $u(x) = (x, 1)$ and $u'(y) = (y, 1)$ gives $\Delta = x - y$ and
$$v_1 = \frac{c_1 - c_2}{x - y}, \qquad v_2 = \frac{c_2 x - c_1 y}{x - y}.$$
For $v_1 \in \mathbb{Z}$ to hold when $|x - y| > |c_1 - c_2|$, we must have $c_1 = c_2$, which forces $v_1 = 0$ and $v_2 = c_1$, so $v = (0, c_1)$ is constant. $\square$

---

## 5. Adversarial Self-Audit & Kill Log

Every draft claim in this round was attacked symbolically and algebraically before inclusion. Four substantive draft ideas were **killed or sharply refined**:

| # | Draft Hypothesis / Construction | How It Broke (Exact Obstruction) | Surviving Theorem / Upgrade |
| :--- | :--- | :--- | :--- |
| **K1** | **Adding $2$ or $1 + i$ Makes $\mathrm{PureComp}(\mathbb{H}(\mathbb{Q}); \cdot; B)$ $\mathrm{HT}(\mathbb{Q})$-Complete Without $\neq$.** | **KILLED (Two Independent Barriers)!** (i) For **every** finite constant set $B \subset \mathbb{H}(\mathbb{Q})$ (or $\mathbb{O}(\mathbb{Q})$), the $p$-adic norm-shear map $\Phi_{p, q}(x) = p^{v_q(N(x))} x$ is a multiplicative automorphism fixing $B$ pointwise and destroying $+$ on $\mathbb{Q}$, killing even first-order definability of $+$ on $\mathbb{Q}$. (ii) Even with non-unit-norm constants, $\mathrm{SU}(2)$-compactness still makes the spherical projection of every $\exists^+$-definable set closed in $\mathrm{SU}(2)$. | **Theorem 2:** Proved the unconditional $p$-adic Norm-Shear Automorphism Obstruction for all finite $B$, AND proved that adding $\neq$ immediately yields $\mathrm{Th}_\exists(\mathrm{SO}(3)(K)) \equiv_m \mathrm{Th}_\exists(\mathbb{H}(K)) \equiv_m \mathrm{Th}_\exists(\mathbb{O}(K)) \equiv_m \mathrm{HT}(K)$ for every formally real $K$ (including $\mathbb{Q}$). |
| **K2** | **Direct $\mathrm{SU}(2) \to \mathrm{SO}(3)$ Transfer of Signed Addition on $[-1/4, 1/4]$.** | In $\mathrm{SO}(3) = \mathrm{SU}(2)/\{\pm 1\}$, conjugacy only detects $|\mathrm{Re}(q)|$, creating a $\pm$ branch ambiguity $|a \pm b| = w$ in the $\mathbb{RP}^2$ addition gadget, and $Z J = J Z$ admits the spurious solution $Z = J$. | **Lemma 1.2 & Theorem 1:** Replaced signed encoding with shifted positive encoding $u_x = \frac{1}{8} + x \in [\frac{1}{16}, \frac{3}{16}]$ and added order constraints $w \ge a, w \ge b$ (via multiplication $w \cdot c = a$), which simultaneously rule out $|a - b| = w$ and $Z = J$, completing the **Grand Compact Connected Lie Group Dichotomy**. |
| **K3** | **Bézout-Transport Coupling in $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ via Primitive Pairs $(p_x, q_x)$ or Affine Wires $(x, 1)$.** | Although primitive vectors bypass single-vector GCD-pinning and support $v_x \mapsto v_x^\perp$, any $2 \times 2$ dot-product coupling $u(x)\cdot v = c_1 \land u'(y) \cdot v = c_2$ hits **Cramer's rule**: $|\det(u(x), u'(y))| / (\|u(x)\|_\infty \|u'(y)\|_\infty) \to 0$, and affine wires collapse to constant $v = (0, c_1)$. | **Theorem 4:** Formalized the unconditional **Cramer–Bézout Coupling Obstruction** governing all $2 \times 2$ rank-$2$ integer couplings. |
| **K4** | **General Euclidean Formally Real Field Bound in $\mathrm{SO}(3)(K)$ Reduction.** | Reducing unbounded $\mathrm{HT}(K)$ to bounded $[-1/16, 1/16]$-arithmetic via repeated squarings $e_m = 2^{-2^{m+1}}$ requires a uniform doubly-exponential ball bound, which holds by Tarski's transfer principle for **real closed** fields $K$ but is not guaranteed for arbitrary non-real-closed Euclidean fields. | **Lemma 1.2:** Tightened the hypothesis cleanly to **real closed fields $K$** (covering $\mathbb{R}$, $\mathbb{R}_{\mathrm{alg}}$, and all real closed fields unconditionally with zero gaps). |

---

## 6. Open Problems Unlocked

1. **Positive-Existential Decidability vs. $\mathrm{HT}(\mathbb{Q})$-Completeness of $\mathrm{SO}(3)(\mathbb{Q})$ Without $\neq$:** Since Theorem 2 kills central addition on $\mathbb{Q}$ in $(\mathbb{H}(\mathbb{Q}); \cdot, B)$ via $\Phi_{p, q}$ (which acts as the identity on $\mathrm{SO}(3)(\mathbb{Q}) = \mathbb{H}(\mathbb{Q})^\times/\mathbb{Q}^\times$), does $\mathrm{Th}_\exists^+(\mathrm{SO}(3)(\mathbb{Q}); \cdot, B)$ (pure group equations *without* $\neq$) admit a bounded-rational encoding of $\mathrm{HT}(\mathbb{Q})$ (using Pythagorean/Lagrange four-square representations), or is it strictly weaker than $\mathrm{Th}_\exists(\mathrm{SO}(3)(\mathbb{Q}); \cdot, B)$?
2. **All Connected Real Lie Groups (Solvable & Levi Decomposition):** Theorem 1 classifies all compact connected Lie groups (abelian $\implies \mathsf{P}$, non-abelian $\implies \exists\mathbb{R}$-complete) and $\mathrm{SL}_2(\mathbb{R})$. Can this be extended to **every connected real algebraic / Lie group $G$** via Levi decomposition $G = R \rtimes L$ (testing the exact boundary between solvable Lie groups such as the Heisenberg group $H_3(\mathbb{R})$ vs. non-abelian semisimple $L$)?
3. **Beyond $2 \times 2$ Coupling in $B_2(\mathbb{Z})$ and $\mathrm{SymComp}_2^+(2; \mathbb{Z})$:** Theorem 4 rules out $2 \times 2$ constant dot-product coupling of two unbounded variables over $\mathbb{Z}$, while Theorem 3 shows $B_2(\mathbb{Z}_p) \equiv_m \mathrm{HT}(\mathbb{Z}_p)$ and $B_2(\mathbb{Z}_{(p)}) \equiv_m \mathrm{HT}(\mathbb{Z}_{(p)})$ for **every** prime $p \ge 2$ (including $p = 2, 3, 5$). Does $B_2(\mathbb{Z})$ admit a global (multi-vector / quadratic-form / Pell-equation) reduction from $\mathrm{HT}(\mathbb{Z})$, or is $B_2(\mathbb{Z})$ decidable (e.g., in $\mathsf{NP}$ or $\mathsf{PSPACE}$)?
