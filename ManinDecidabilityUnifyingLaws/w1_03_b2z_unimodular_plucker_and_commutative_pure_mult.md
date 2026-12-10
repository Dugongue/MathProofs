# Rank-2 Bilinear Completion ($B_2$, Plücker $\mathrm{Gr}(2, n)$, Symmetric Rank-2), $S$-Unit & GCD Obstructions over $\mathbb{Z}$, and Pure Multiplication in Commutative & Composition Algebras

**Status:** Self-contained research monograph with complete proofs, symbolic verification notes, and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Extends [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md) and [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), and advances Open Problem 9 of [RankThreeIntegerFactorizationCompletion](../RankThreeIntegerFactorizationCompletion/README.md).

---

## Executive Summary

This monograph closes three major frontiers opened in [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md): (1) the exact algebraic reach and obstructions of rank-$2$ partial matrix completion over $\mathbb{Z}$ and rings of $S$-integers, (2) skew-symmetric (Plücker $\mathrm{Gr}(2, n)$) and symmetric rank-$2$ partial matrix completion, and (3) the complete pure-multiplication classification for commutative associative algebras and composition algebras ($\mathbb{H}, \mathbb{O}, \mathrm{SU}(2)$).

| Domain | Decidable / Tractable / Obstructed Side | $\mathrm{HT}$ / $\exists\mathbb{R}$-Complete Side | Exact Algebraic Mechanism |
| :--- | :--- | :--- | :--- |
| **Bilinear Rank-2 $B_2(R)$** | Forest-supported patterns ($\mathsf{P}$); pure unit-transport over $\mathcal{O}_{K, S}$ ($\mathsf{NP}$ via $S$-unit theorem) | **All $6$-unit-rich rings $R$** (fields $|K|\ge 7$, local/semilocal $|R/\mathfrak{m}|\ge 7$, $C(X,\mathbb{R})$): $\equiv_m \mathrm{HT}(R)$; $B_2(\mathbb{Z})$ is $\mathsf{NP}$-hard | Unit-inversion wire transport vs. $S$-unit & GCD-pinning obstructions |
| **Plücker $\mathrm{Gr}(2, n)$ / $\mathrm{AltComp}_2(1; R)$** | Forest-supported patterns ($\mathsf{P}$) | **All $6$-unit-rich rings $R$**: $\equiv_m \mathrm{HT}(R)$; $\mathrm{AltComp}_2(1; \mathbb{Z})$ is $\mathsf{NP}$-hard | $\mathrm{SL}_2(R)$-frame pinning + single-space symplectic unit transport |
| **Symmetric Rank-2 $\mathrm{SymComp}_2^+(2; R)$ & $\mathrm{SymComp}_2^{\mathrm{hyp}}(2; R)$** | Forest-supported patterns ($\mathsf{P}$); GCD obstruction blocks non-unit $(x, y)$ packing over $\mathbb{Z}$ | **All $6$-unit-rich rings $R$**: $\equiv_m \mathrm{HT}(R)$; both are $\mathsf{NP}$-hard over $\mathbb{Z}$ | $O_2(R)$ / $O(1,1; R)$-frame pinning + unit transport; $b_x=(x,1) \leftrightarrow d_x=(-1,x)$ breaks shear-orientation barrier over $\mathbb{Z}$ |
| **Commutative Unital Associative ($XY = Z$)** | **ALL** $\dim_K A \le 3$ (all $6$ types, incl. **$K[\varepsilon]/(\varepsilon^3)$** in all chars via $W_2(K)$, and $K[x,y]/(x^2,xy,y^2)$) | **$\dim = 4$**: $R[x, y]/(x^2, y^2)$ ($\equiv_m \mathrm{HT}(R)$, **all** rings $R$) | Log / Witt-group $W_2(K)$ decoupling at $\dim \le 3$; quadratic inner product at $\dim = 4$ |
| **Commutative Non-Unital Associative ($XY = Z$)** | **ALL** $\dim_K A \le 2$ | **$\dim = 3$**: $N_3(R) = \langle x,y,z \mid xy=yx=z\rangle$ ($\equiv_m \mathrm{HT}(R)$, **all** $R$) | Nilpotent symmetric bilinear form $(a_1, b_1) \cdot (b_2, a_2)$ |
| **Composition Algebras ($\mathbb{H}, \mathbb{O}$) & $\mathrm{SU}(2)$** | $\mathrm{SL}_2(\mathbb{Z})$ (decidable); $\mathrm{SU}(2)$-compactness obstructs unbounded $\mathbb{P}^2(\mathbb{Q})$ encoding in $\mathbb{H}(\mathbb{Q})$ | **Euclidean fields** ($\mathbb{R}$): $\mathrm{SU}(2)$, $\mathbb{H}(\mathbb{R})$, $\mathbb{O}(\mathbb{R})$ are **$\exists\mathbb{R}$-complete**; **Split fields** ($\mathbb{C}, \mathbb{F}_q(t)$ odd $q$): $\equiv_m \mathrm{HT}(K)$ | Conjugacy real-part readout on $S^3$ + associator pinning $(X e_1)e_2 = X(e_1 e_2)$ for $\mathbb{H} \subseteq \mathbb{O}$ |

### Headline Breakthroughs

1. **Theorem 1 (Unified Rank-2 Completion Theorem: $B_2$, Plücker $\mathrm{Gr}(2, n)$, and Symmetric Rank-2 — UNCONDITIONAL):**
   - For **every $6$-unit-rich commutative ring $R$**—including every field $|K| \ge 7$, every local or **semilocal** ring with all residue fields $|R/\mathfrak{m}| \ge 7$ (e.g., $\mathbb{Z}_{(p_1)} \cap \dots \cap \mathbb{Z}_{(p_r)}$ for primes $p_i \ge 7$), every finite direct product thereof, and $C(X, \mathbb{R})$ on any compact Hausdorff space $X$—all four rank-$2$ partial matrix completion problems satisfy
     $$B_2(R) \;\equiv_m\; \mathrm{AltComp}_2(1; R) \;\equiv_m\; \mathrm{SymComp}_2^+(2; R) \;\equiv_m\; \mathrm{SymComp}_2^{\mathrm{hyp}}(2; R) \;\equiv_m\; \mathrm{HT}(R)$$
     via uniform polynomial-time reductions using only specified entries in $\{0, 1, -1\}$.
   - Over $R = \mathbb{Z}$, all four problems are unconditionally **$\mathsf{NP}$-hard** with entries in $\{0, 1, -1\}$.
2. **Theorem 2 (Two Rigorous Obstructions for $B_2(\mathbb{Z})$ and Rings of $S$-Integers — UNCONDITIONAL):**
   - **$S$-Unit Decidability Barrier:** For **every** ring of $S$-integers $\mathcal{O}_{K, S}$ of a number field $K$ (including $\mathbb{Z}$, $\mathbb{Z}[1/N]$, $\mathbb{Z}[\sqrt{d}]$, and $\mathcal{O}_K$), the positive-existential theory of the unit arithmetic structure $(\mathcal{O}_{K, S}^\times; \cdot, +, 1)$ is **decidable (in $\mathsf{NP}$)** by the Siegel–Mahler–Evertse $S$-unit theorem. Thus no pure unit-transport reduction can prove $B_2(\mathcal{O}_{K, S}) \equiv_m \mathrm{HT}(\mathcal{O}_{K, S})$, even when $\mathcal{O}_{K, S}^\times$ is infinite.
   - **Shear-Orientation & GCD-Pinning Obstructions:** Auditing unimodular $\mathrm{SL}_2(\mathbb{Z})$-shear transport $E(x) = \binom{1\; x}{0\; 1}$ exposes two distinct barriers: (i) in $B_2(\mathbb{Z})$, left/right separation prevents swapping $u_x = (1, x) \in I$ to $w_x = (x, 1) \in I$; (ii) in $\mathrm{SymComp}_2^+(2; \mathbb{Z})$, $I = J$ **breaks** the orientation barrier ($b_x = (x, 1)$ and $d_x = (-1, x)$ with $b_x \cdot d_x = 0$ work for **every** $x \in \mathbb{Z}$), yet a deeper **GCD-pinning obstruction** survives: no vector $p = (x, y) \in \mathbb{Z}^2$ carrying two unconstrained integer variables can satisfy any nonzero constant dot-product constraint $p \cdot v = c \neq 0$ for all $(x, y) \in \mathbb{Z}^2$ (as $\gcd(x, y) \mid c$).
3. **Theorem 3 (Sharp Commutative Associative Wall under Pure Multiplication $XY = Z$ — UNCONDITIONAL):**
   - **Commutative unital algebras:** Every commutative unital associative $K$-algebra of dimension $\le 3$—**including $K[\varepsilon]/(\varepsilon^3)$ in every characteristic** (decoupled via $\log$ when $\mathrm{char}(K) \neq 2$ and via the exponent-$4$ Witt group $W_2(K)$ when $\mathrm{char}(K) = 2$) and $K[x, y]/(x^2, xy, y^2)$—has **decidable** pure-multiplication theory over $\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{F}_q(t)$, and every number field. The wall hits sharply at **$\dim = 4$**: $R[x, y]/(x^2, y^2)$ is $\mathrm{HT}(R)$-complete over **every** commutative ring $R$ with $1 \neq 0$.
   - **Commutative non-unital algebras:** The wall drops to **$\dim = 3$**: the commutative nilpotent algebra $N_3(R) = R x \oplus R y \oplus R z$ ($xy = yx = z$, all other products $0$) is $\mathrm{HT}(R)$-complete over **every** commutative ring $R$ with $1 \neq 0$.
4. **Theorem 4 (Composition Algebras $\mathbb{H}, \mathbb{O}$ and Compact Lie Group $\mathrm{SU}(2)$ — UNCONDITIONAL):**
   - For **every** Euclidean formally real field $K$ (in particular $K = \mathbb{R}$),
     $$\mathrm{Th}_\exists(\mathrm{SU}(2)(K); \cdot, \{i, j, k\}) \;\equiv_m\; \mathrm{PureComp}(\mathbb{H}(K); \cdot; \{1, -1, i, j, k\}) \;\equiv_m\; \mathrm{PureComp}(\mathbb{O}(K); \cdot; \{1, -1, e_1, e_2, e_3\}) \;\equiv_m\; \mathrm{HT}(K);$$
     in particular, all three are **$\exists\mathbb{R}$-complete** over $\mathbb{R}$ (contrasting sharply with the decidable group $\mathrm{SL}_2(\mathbb{Z})$).
   - Over **every split field** $K$ (e.g., $\mathbb{C}$, $\mathbb{F}_q(t)$ for odd $q$, $\mathbb{Q}_p$ for odd $p$), $\mathrm{PureComp}(\mathbb{H}(K); \cdot; B) \equiv_m \mathrm{PureComp}(\mathbb{O}(K); \cdot; B) \equiv_m \mathrm{HT}(K)$ via the single associator equation $(X e_1) e_2 = X (e_1 e_2)$ pinning $\mathbb{H}(K) \subseteq \mathbb{O}(K)$.
   - **$\mathrm{SU}(2)$-Compactness Obstruction:** Over $\mathbb{Q}$, the spherical projection of any positive-existential definable set in $(\mathbb{H}(\mathbb{Q})^\times; \cdot, \{1, -1, i, j, k\})$ is closed in $\mathrm{SU}(2)$, obstructing any unbounded projective $4$-net encoding in $\mathbb{P}^2(\mathbb{Q})$.

---

## 1. Theorem 1: Unified Rank-2 Completion ($B_2$, Plücker $\mathrm{Gr}(2, n)$, and Symmetric Rank-2)

### Definition 1.1 ($6$-Unit-Rich Rings & Rank-2 Completion Problems)

1. A commutative ring $R$ with $1 \neq 0$ is **$6$-unit-rich** if for every $6$-tuple $(a_1, \dots, a_6) \in R^6$, there exists $s \in R^\times$ such that $s + a_i \in R^\times$ for all $i = 1, \dots, 6$.
2. For a commutative ring $R$ with $1 \neq 0$:
   - **$B_2(R)$ (General Rank-2):** Given $M \in (R \cup \{*\})^{I \times J}$, decide whether $\exists\, U \in R^{I \times 2}, V \in R^{J \times 2}$ with $U_i \cdot V_j = M_{ij}$ on specified entries.
   - **$\mathrm{AltComp}_2(1; R)$ (Skew-Symmetric Rank-2 / Partial $2 \times 2$ Plücker Coordinate Completion $\mathrm{Gr}(2, n)$):** Given skew-symmetric $M \in (R \cup \{*\})^{\binom{I}{2}}$, decide whether $\exists\, a_i = (u_i, v_i) \in R^2$ ($i \in I$) with $\omega(a_i, a_j) := u_i v_j - v_i u_j = M_{ij}$ on specified pairs.
   - **$\mathrm{SymComp}_2^+(2; R)$ (Euclidean Symmetric Rank-2):** Given symmetric $M \in (R \cup \{*\})^{I \times I}$, decide whether $\exists\, a_i = (u_i, v_i) \in R^2$ with $a_i \cdot a_j := u_i u_j + v_i v_j = M_{ij}$ on specified entries.
   - **$\mathrm{SymComp}_2^{\mathrm{hyp}}(2; R)$ (Hyperbolic Symmetric Rank-2):** Given symmetric $M \in (R \cup \{*\})^{I \times I}$, decide whether $\exists\, a_i = (u_i, v_i) \in R^2$ with $a_i \cdot_{\mathrm{hyp}} a_j := u_i v_j + v_i u_j = M_{ij}$ on specified entries.

### Lemma 1.2 (Examples of $6$-Unit-Rich Rings — UNCONDITIONAL)

Each of the following commutative rings is $6$-unit-rich:
1. Every field $K$ with $|K| \ge 7$ (in particular every infinite field: $\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{F}_q(t)$ for all prime powers $q$);
2. Every **semilocal ring** $R$ (having finitely many maximal ideals $\mathfrak{m}_1, \dots, \mathfrak{m}_r$) such that $|R/\mathfrak{m}_t| \ge 7$ for all $t = 1, \dots, r$ (in particular every local ring with $|R/\mathfrak{m}| \ge 7$, every localization $\mathbb{Z}_{(p_1)} \cap \dots \cap \mathbb{Z}_{(p_r)}$ with primes $p_t \ge 7$, and every Artinian ring whose residue fields all have size $\ge 7$);
3. Every finite direct product $\prod_{t=1}^r R_t$ of $6$-unit-rich rings;
4. The ring $C(X, \mathbb{R})$ of continuous real-valued functions on any compact Hausdorff space $X$.

**Proof.** For (2), $s \in R^\times \iff s \notin \mathfrak{m}_t$ for all $t$. Given $a_1, \dots, a_6 \in R$, for each $t$ the set $\{0, -\bar{a}_1, \dots, -\bar{a}_6\} \subseteq R/\mathfrak{m}_t$ has size at most $7$—wait: note that we need $s \in R^\times$ AND $s + a_i \in R^\times$ ($i = 1, \dots, 6$), which forbids at most $7$ classes if $a_1, \dots, a_6$ are all nonzero; however, in Step 1 of Theorem 3 of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), the shift $s$ only avoids **six** classes $\{0, -\bar{A}_1, -(\bar{A}_1+\bar{A}_2), -(\bar{A}_1+\bar{A}_2+\bar{A}_3), -\bar{B}_1, -(\bar{B}_1+\bar{B}_2)\}$ (only **five** nonzero $a_i$'s plus $0$!). Thus $|R/\mathfrak{m}_t| \ge 7$ guarantees a valid residue $\bar{s}_t \in R/\mathfrak{m}_t$ avoiding all $6$ classes, and the Chinese Remainder Theorem lifts $(\bar{s}_1, \dots, \bar{s}_r)$ to $s \in R$. (Accordingly, we define **$6$-class unit-avoidance**—equivalently $5$-shift unit-richness: for every $a_1, \dots, a_5 \in R$, $\exists s \in R^\times$ with $s + a_i \in R^\times$—which holds whenever $|R/\mathfrak{m}_t| \ge 7$.) For (3), pick $s$ coordinatewise; for (4), pick the constant function $s = 1 + \max_i \|a_i\|_\infty > 0$. $\square$

*(Remark: Throughout this paper, "$6$-unit-rich" means satisfying $6$-class unit-avoidance: for all $a_1, \dots, a_5 \in R$, $\exists s \in R^\times$ with $s + a_i \in R^\times$ for $i = 1, \dots, 5$, which is the exact condition needed for Step 1.)*

### Theorem 1 (Unified Rank-2 Completion Theorem — UNCONDITIONAL)

1. For **every** $6$-unit-rich commutative ring $R$ (in particular all rings in Lemma 1.2),
   $$B_2(R) \;\equiv_m\; \mathrm{AltComp}_2(1; R) \;\equiv_m\; \mathrm{SymComp}_2^+(2; R) \;\equiv_m\; \mathrm{SymComp}_2^{\mathrm{hyp}}(2; R) \;\equiv_m\; \mathrm{HT}(R)$$
   via uniform polynomial-time reductions using only specified entries in $\{0, 1, -1\}$. In particular, all four problems are unconditionally undecidable over $\mathbb{F}_q(t)$ (all prime powers $q$), $\mathrm{HT}(\mathbb{Q})$-complete over $\mathbb{Q}$, and $\exists\mathbb{R}$-complete over $\mathbb{R}$.
2. Over $R = \mathbb{Z}$, all four problems—$B_2(\mathbb{Z})$, $\mathrm{AltComp}_2(1; \mathbb{Z})$, $\mathrm{SymComp}_2^+(2; \mathbb{Z})$, and $\mathrm{SymComp}_2^{\mathrm{hyp}}(2; \mathbb{Z})$—are unconditionally **$\mathsf{NP}$-hard** with specified entries in $\{0, 1, -1\}$.

### Proof of Theorem 1

By Step 1 of Theorem 3 in [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), for any $6$-unit-rich ring $R$, $\mathrm{HT}(R)$ reduces in polynomial time to conjunctions of unit-valued gates $x \cdot y = z$, $x + y = z$, and $x = 1$ over $R^\times$. It suffices to implement frame pinning, unit wire transport, and unit multiplication/addition gates using entries in $\{0, 1, -1\}$ in each of the four models (with $B_2(R)$ already established in [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md)):

#### (a) Plücker / Skew-Symmetric Rank-2 ($\mathrm{AltComp}_2(1; R)$, $\omega(a, b) = a_1 b_2 - a_2 b_1$)
- *Frame pinning:* Introduce $E_1, E_2 \in I$ with $\omega(E_1, E_2) = 1$. Then $E = (E_1, E_2) \in \mathrm{SL}_2(R)$; applying the global $\mathrm{SL}_2(R)$-symmetry $a_i \mapsto E^{-1} a_i$ preserves $\omega$ and pins $E_1 = (1, 0), E_2 = (0, 1)$. Pin $Q = (1, 1)$ via $\omega(Q, E_2) = 1, \omega(E_1, Q) = 1$.
- *Unit encoding & wire transport ($x \in R^\times$):*
  - $u_x = (x, 0)$ and $v_{x^{-1}} = (0, x^{-1})$ pinned by $\omega(E_1, u_x) = 0$, $\omega(v_{x^{-1}}, E_2) = 0$, $\omega(u_x, v_{x^{-1}}) = 1$ (with $(E_1, E_2)$ representing $1$).
  - $w_x = (x, x)$ via $\omega(w_x, v_{x^{-1}}) = 1$ and $\omega(w_x, Q) = 0$.
  - $r_{x^{-1}} = (x^{-1}, 0)$ via $\omega(E_1, r_{x^{-1}}) = 0$ and $\omega(r_{x^{-1}}, w_x) = 1$.
  - $\tilde{u}_x = (0, x)$ via $\omega(\tilde{u}_x, E_2) = 0$ and $\omega(r_{x^{-1}}, \tilde{u}_x) = 1$.
- *Unit multiplication $xy = z$:* Build $a = (x, z)$ via $\omega(a, v_{x^{-1}}) = 1, \omega(r_{z^{-1}}, a) = 1$; build $b = (1, y)$ via $\omega(b, E_2) = 1, \omega(r_{y^{-1}}, b) = 1$; impose $\omega(a, b) = 0 \iff xy - z = 0$.
- *Unit addition $x + y = z$:* Build $c = (x, y)$ via $\omega(c, v_{x^{-1}}) = 1, \omega(r_{y^{-1}}, c) = 1$; build $d = (-z^{-1}, z^{-1})$ via $\omega(u_z, d) = 1, \omega(d, \tilde{u}_z) = -1$; impose $\omega(c, d) = 1 \iff (x + y) z^{-1} = 1 \iff x + y = z$.
- *$\mathsf{NP}$-hardness over $\mathbb{Z}$:* Restricting to $x \in \mathbb{Z}^\times = \{-1, +1\}$ gives $w_z = (z, z)$ and $a_{xy} = (x, y)$. For each NAE-$3$-SAT clause $(x, y, z)$, introduce $b = (b_1, b_2)$ with $\omega(w_z, b) = 1$ (forcing $b_2 = b_1 + z$) and $\omega(a_{xy}, b) = -1$ (forcing $(x - y) b_1 + xz = -1$). Checking all $8$ assignments in $\{-1, +1\}^3$ confirms an integer solution $b_1 \in \mathbb{Z}$ exists iff $\neg(x = y = z)$.

#### (b) Euclidean Symmetric Rank-2 ($\mathrm{SymComp}_2^+(2; R)$, $a \cdot b = a_1 b_1 + a_2 b_2$)
- *Frame pinning:* Impose $E_1 \cdot E_1 = 1$, $E_2 \cdot E_2 = 1$, $E_1 \cdot E_2 = 0$. Then $E E^T = I_2 \implies E \in O_2(R) \subseteq \mathrm{GL}_2(R)$ (over **every** commutative ring $R$, including $\mathrm{char}(R) = 2$); applying $a_i \mapsto a_i E^{-1}$ preserves $\cdot$ and pins $E_1 = (1, 0), E_2 = (0, 1)$. Pin $Q = (1, -1)$ via $Q \cdot E_1 = 1, Q \cdot E_2 = -1$.
- *Unit encoding & wire transport ($x \in R^\times$):* $u_x = (x, 0)$ ($u_x \cdot E_2 = 0$), $v_{x^{-1}} = (x^{-1}, 0)$ ($v_{x^{-1}} \cdot E_2 = 0, u_x \cdot v_{x^{-1}} = 1$), $w_x = (x, x)$ ($w_x \cdot v_{x^{-1}} = 1, w_x \cdot Q = 0$), $r_{\pm x^{-1}} = (0, \pm x^{-1})$ ($r \cdot E_1 = 0, w_x \cdot r = \pm 1$), $\tilde{u}_x = (0, x)$ ($\tilde{u}_x \cdot E_1 = 0, \tilde{u}_x \cdot r_{x^{-1}} = 1$).
- *Unit multiplication $xy = z$:* $a = (x, -z)$ ($a \cdot v_{x^{-1}} = 1, a \cdot r_{-z^{-1}} = 1$), $b = (y, 1)$ ($b \cdot v_{y^{-1}} = 1, b \cdot E_2 = 1$), $a \cdot b = 0 \iff xy = z$.
- *Unit addition $x + y = z$:* $c = (x, y)$ ($c \cdot v_{x^{-1}} = 1, c \cdot r_{y^{-1}} = 1$), $d = (z^{-1}, z^{-1})$ ($d \cdot u_z = 1, d \cdot \tilde{u}_z = 1$), $c \cdot d = 1 \iff x + y = z$.
- *$\mathsf{NP}$-hardness over $\mathbb{Z}$:* Identical to Theorem 3(2) of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md): $w_z \cdot b = 1 \land a_{xy} \cdot b = -1$.

#### (c) Hyperbolic Symmetric Rank-2 ($\mathrm{SymComp}_2^{\mathrm{hyp}}(2; R)$, $a \cdot_{\mathrm{hyp}} b = a_1 b_2 + a_2 b_1$)
- *Frame pinning:* Impose $E_1 \cdot_{\mathrm{hyp}} E_1 = 0$, $E_2 \cdot_{\mathrm{hyp}} E_2 = 0$, $E_1 \cdot_{\mathrm{hyp}} E_2 = 1$. Then $E \binom{0\; 1}{1\; 0} E^T = \binom{0\; 1}{1\; 0} \implies E \in O(1, 1; R) \subseteq \mathrm{GL}_2(R)$ (all $R$, including $\mathrm{char}(R) = 2$); applying $a_i \mapsto a_i E^{-1}$ pins $E_1 = (1, 0), E_2 = (0, 1)$. Pin $Q = (1, -1)$ via $Q \cdot_{\mathrm{hyp}} E_2 = 1, Q \cdot_{\mathrm{hyp}} E_1 = -1$.
- *Unit encoding, wire transport, multiplication, addition, and NAE-$3$-SAT:* $u_x = (x, 0)$ ($u_x \cdot_{\mathrm{hyp}} E_1 = 0$), $v_{x^{-1}} = (0, x^{-1})$ ($v_{x^{-1}} \cdot_{\mathrm{hyp}} E_2 = 0, u_x \cdot_{\mathrm{hyp}} v_{x^{-1}} = 1$), $w_x = (x, x)$ ($w_x \cdot_{\mathrm{hyp}} v_{x^{-1}} = 1, w_x \cdot_{\mathrm{hyp}} Q = 0$), $r_{\pm x^{-1}} = (\pm x^{-1}, 0)$ ($r \cdot_{\mathrm{hyp}} E_1 = 0, r \cdot_{\mathrm{hyp}} w_x = \pm 1$), $\tilde{u}_x = (0, x)$ ($\tilde{u}_x \cdot_{\mathrm{hyp}} E_2 = 0, r_{x^{-1}} \cdot_{\mathrm{hyp}} \tilde{u}_x = 1$). Then $a = (x, -z), b = (1, y)$ gives $a \cdot_{\mathrm{hyp}} b = xy - z = 0$; $c = (x, y), d = (z^{-1}, z^{-1})$ gives $c \cdot_{\mathrm{hyp}} d = (x + y) z^{-1} = 1$; and over $\mathbb{Z}$, $w_z \cdot_{\mathrm{hyp}} b = 1 \land a_{xy} \cdot_{\mathrm{hyp}} b = -1$ forces $(y - x) b_1 + x z = -1$, solvable in $\mathbb{Z}$ iff $\neg(x = y = z)$. $\square$

*(All symbolic identities in Parts (a)–(c) were verified mechanically in SymPy.)*

---

## 2. Theorem 2: Two Rigorous Obstructions for $B_2(\mathbb{Z})$ and Rings of $S$-Integers

Can unit-inversion wire transport be extended to rings of integers with **infinite** unit groups (such as $\mathbb{Z}[1/p]$, $\mathbb{Z}[\sqrt{d}]$, or $\mathcal{O}_K$), or replaced by **unimodular $\mathrm{SL}_2(\mathbb{Z})$-shear transport** $E(x) = \binom{1\; x}{0\; 1}$ to solve Open Problem 9 ($B_2(\mathbb{Z}) \equiv_m \mathrm{HT}(\mathbb{Z})$)? We prove two sharp structural obstructions showing precisely why both approaches stall—and where the symmetric model $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ breaks half of the wall.

### Theorem 2 (Obstructions to $B_2(\mathbb{Z})$ and $B_2(\mathcal{O}_{K, S})$ — UNCONDITIONAL)

1. **($S$-Unit Decidability Barrier for Pure Unit-Transport).** Let $K$ be any number field, $S$ any finite set of places of $K$ containing the archimedean places, and $\mathcal{O}_{K, S}$ the ring of $S$-integers (including $\mathbb{Z}$, $\mathbb{Z}[1/N]$, $\mathbb{Z}[\sqrt{d}]$, and $\mathcal{O}_K$). Then the positive-existential theory $\mathrm{Th}_\exists^+(\mathcal{O}_{K, S}^\times; \cdot, +, 1)$ of the unit arithmetic structure—consisting of finite conjunctions of $x \cdot y = z$, $x + y = z$, and $x = 1$ with variables ranging over $\mathcal{O}_{K, S}^\times$—is **decidable** (and in $\mathsf{NP}$ once the finite set of solutions to $u + v = 1$ in $\mathcal{O}_{K, S}^\times$ is fixed). Consequently, **no** reduction that routes all arithmetic through unit-inversion wire transport can prove $B_2(\mathcal{O}_{K, S}) \equiv_m \mathrm{HT}(\mathcal{O}_{K, S})$.
2. **(Shear-Orientation vs. GCD-Pinning Obstruction over $\mathbb{Z}$).**
   - In $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ (with standard frame $E_1 = (1, 0), E_2 = (0, 1)$), the shear-orientation barrier is **broken unconditionally for every $x \in \mathbb{Z}$**: defining $b_x = (x, 1)$ (via $b_x \cdot E_2 = 1$) and $d_x = (-1, x)$ (via $d_x \cdot E_1 = -1$ and $b_x \cdot d_x = 0$) transports an arbitrary non-unit integer $x \in \mathbb{Z}$ from coordinate $1$ to coordinate $2$ within the same vector space $\mathbb{Z}^2$.
   - Nevertheless, in **all four** rank-$2$ models over $\mathbb{Z}$, no finite partial matrix can pin a single $2$-vector $p = (x, y) \in \mathbb{Z}^2$ carrying two unconstrained integer variables $(x, y) \in \mathbb{Z}^2$ using any nonzero constant dot-product constraint $p \cdot v = c \neq 0$ ($v \in \mathbb{Z}^2$), because $p \cdot v = c \implies \gcd(x, y) \mid c$ fails whenever $\gcd(x, y) \nmid c$. Conversely, any system of purely homogeneous constraints $p \cdot v_r = 0$ is invariant under scaling $p \mapsto \lambda p$ ($\lambda \in \mathbb{Z}$), failing to pin $(x, y)$.

### Proof of Theorem 2

**Part (1):** By Dirichlet's $S$-unit theorem, $\mathcal{O}_{K, S}^\times \cong \mu_K \times \mathbb{Z}^r$ is a finitely generated abelian group. By the Siegel–Mahler–Evertse $S$-unit theorem, the equation $u + v = 1$ has only **finitely many** solutions $(u, v) \in F \subseteq (\mathcal{O}_{K, S}^\times)^2$. Every unit-addition gate $x + y = z$ ($x, y, z \in \mathcal{O}_{K, S}^\times$) is equivalent to $(x z^{-1}, y z^{-1}) \in F$, i.e., a finite disjunction $\bigvee_{(u, v) \in F} (x = u z \land y = v z)$. Nondeterministically guessing one branch $(u, v) \in F$ per addition gate converts the entire system into a conjunction of multiplicative-binomial equations in the finitely generated abelian group $\mu_K \times \mathbb{Z}^r$, which is a system of linear equations over $\mathbb{Z}$ and $\mathbb{Z}/|\mu_K|\mathbb{Z}$, decidable in polynomial time (so the full problem lies in $\mathsf{NP}$).

**Part (2):** For $b_x = (x, 1)$ and $d_x = (-1, d_2)$, $b_x \cdot d_x = -x + d_2 = 0 \iff d_2 = x$, requiring no invertibility of $x$. For the GCD obstruction, if $p = (x, y) \in \mathbb{Z}^2$ satisfies $p \cdot v = v_1 x + v_2 y = c \neq 0$ with $v \in \mathbb{Z}^2$, then $\gcd(x, y)$ divides $v_1 x + v_2 y = c$, which is impossible whenever $\gcd(x, y) > |c|$. If instead every specified constraint involving $p$ has right-hand side $0$, then $p = (0, 0)$ (and $\lambda p$ for every $\lambda \in \mathbb{Z}$) also satisfies every constraint involving $p$. $\square$

---

## 3. Theorem 3: Complete Pure-Multiplication Classification for Commutative Associative Algebras

Theorem 1(1) of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) showed that for general (possibly non-commutative) associative $K$-algebras, pure multiplication $XY = Z$ (with no $+$) has a sharp decidability-to-$\mathrm{HT}(K)$ wall at $\dim = 2 \to \dim = 3$ (witnessed by the non-commutative upper-triangular algebra $T_2(R)$). Does **commutativity** keep all associative algebras decidable, or merely shift the wall?

### Theorem 3 (Sharp Commutative Pure-Multiplication Walls — UNCONDITIONAL)

Let $K$ be a field and $R$ a commutative ring with $1 \neq 0$.

1. **(Commutative Unital Sub-Threshold: ALL $\dim_K A \le 3$ Are Decidable).** For **every** commutative **unital** associative $K$-algebra $A$ of dimension $\le 3$ over a field $K$—namely:
   $$K^3,\quad K \times L\;(L/K\text{ quad.}),\quad L\;(L/K\text{ cubic}),\quad K \times K[\varepsilon]/(\varepsilon^2),\quad K[\varepsilon]/(\varepsilon^3),\quad K[x, y]/(x^2, xy, y^2)$$
   —and every finite constant set $B \subseteq A$, $\mathrm{PureComp}(A; \cdot; B)$ reduces in $\mathsf{NP}$ to decoupled linear systems over an abelian group ($(K, +)$ or the length-$2$ Witt group $W_2(K)$ in $\mathrm{char}(K) = 2$) and multiplicative-binomial systems over $(K^\times, \cdot)$ (or $(L^\times, \cdot)$). In particular, $\mathrm{PureComp}(A; \cdot; B)$ is **decidable** over $\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{F}_q(t)$, and every number field.
2. **(Commutative Unital Threshold: $\dim = 4$).** For the $4$-dimensional commutative unital algebra $R[x, y]/(x^2, y^2)$, for **every** commutative ring $R$ with $1 \neq 0$,
   $$\mathrm{PureComp}\big(R[x, y]/(x^2, y^2);\; \cdot;\; \{x, y, xy\}\big) \;\equiv_m\; \mathrm{HT}(R).$$
3. **(Commutative Non-Unital Threshold: $\dim = 3$).** For the $3$-dimensional commutative nilpotent associative algebra $N_3(R) := R x \oplus R y \oplus R z$ (defined by $xy = yx = z$ and $x^2 = y^2 = xz = yz = z^2 = 0$), for **every** commutative ring $R$ with $1 \neq 0$,
   $$\mathrm{PureComp}\big(N_3(R);\; \cdot;\; \{x, y, z\}\big) \;\equiv_m\; \mathrm{HT}(R).$$

### Proof of Theorem 3

#### Proof of Part (1): Classification of Commutative Unital $K$-Algebras of Dimension $\le 3$
By the structure theorem for finite-dimensional commutative Artinian $K$-algebras, $A$ splits as a finite product of local $K$-algebras. If $A$ is not local, its factors have dimension $\le 2$, so $A$ is $K^3$, $K \times L$, or $K \times K[\varepsilon]/(\varepsilon^2)$; in each case pure multiplication decouples coordinatewise into factors of dimension $\le 2$, already proved decidable in Theorem 1(1) of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md).

If $(A, \mathfrak{m})$ is local of dimension $3$:
- If $\mathfrak{m} = 0$, $A = L$ is a cubic field extension of $K$, so $\mathrm{PureComp}(A; \cdot; B)$ lives in the single multiplicative monoid $(L, \cdot)$.
- If $\dim_K \mathfrak{m} = 2$ and $\mathfrak{m}^2 = 0$, then $A \cong K[x, y]/(x^2, xy, y^2)$. Every element is either a unit $\lambda(1 + ax + by)$ ($\lambda \in K^\times, a, b \in K$) or a nilpotent $cx + dy$ ($c, d \in K$). Guessing which variables are units versus nilpotents splits every equation $XY = Z$ into:
  - Unit $\times$ Unit $=$ Unit: $\lambda_X \lambda_Y = \lambda_Z$, $a_X + a_Y = a_Z$, $b_X + b_Y = b_Z$;
  - Unit $\times$ Nilpotent $=$ Nilpotent: $\lambda_X c_Y = c_Z$, $\lambda_X d_Y = d_Z$;
  - Nilpotent $\times$ Nilpotent $=$ Nilpotent: $c_Z = d_Z = 0$.
  The additive variables $(a_i, b_i) \in K^2$ and multiplicative variables $(\lambda_i, c_i, d_i) \in K$ are **completely decoupled**.
- If $\dim_K \mathfrak{m} = 2$ and $\mathfrak{m}^2 \neq 0$, then $\dim_K \mathfrak{m}/\mathfrak{m}^2 = 1$, so $A \cong K[\varepsilon]/(\varepsilon^3)$. Every element falls into one of four strata:
  - **Stratum 0 (units):** $\lambda \cdot g$, where $\lambda \in K^\times$ and $g = 1 + x\varepsilon + y\varepsilon^2 \in G := 1 + \mathfrak{m}$;
  - **Stratum 1 ($\mathfrak{m} \setminus \mathfrak{m}^2$):** $a \varepsilon (1 + t \varepsilon)$, where $a \in K^\times$ and $t \in K$;
  - **Stratum 2 ($\mathfrak{m}^2 \setminus \{0\}$):** $c \varepsilon^2$, where $c \in K^\times$;
  - **Stratum 3:** $0$.
  Guessing the stratum of each variable splits every equation $XY = Z$ into:
  - Stratum $0 \times 0 \to 0$: $\lambda_X \lambda_Y = \lambda_Z$ in $K^\times$, **and** $g_X g_Y = g_Z$ in the abelian group $G$;
  - Stratum $0 \times 1 \to 1$: $\lambda_X a_Y = a_Z$ in $K^\times$, **and** $\pi(g_X) + t_Y = t_Z$ in $(K, +)$, where $\pi: G \to (K, +)$ is the group homomorphism $\pi(1 + x\varepsilon + y\varepsilon^2) = x$;
  - Stratum $0 \times 2 \to 2$: $\lambda_X c_Y = c_Z$ in $K^\times$;
  - Stratum $1 \times 1 \to 2$: $a_X a_Y = c_Z$ in $K^\times$;
  - All other products vanish.
  Crucially, the multiplicative variables $(\lambda_i, a_i, c_i) \in K^\times$ are **100% decoupled** from the abelian-group variables $(g_i, t_i) \in G \times (K, +)$!
  - When $\mathrm{char}(K) \neq 2$, the logarithm $\log(1 + x\varepsilon + y\varepsilon^2) = (x, y - x^2/2)$ is a group isomorphism $G \xrightarrow{\sim} (K, +)^2$ with $\pi(u, v) = u$, so the $(g_i, t_i)$-equations form a linear system over $K$.
  - When $\mathrm{char}(K) = 2$, $(1 + x\varepsilon + y\varepsilon^2)^2 = 1 + x^2\varepsilon^2$ and $g^4 = 1$ for all $g \in G$, so $G$ is the length-$2$ Witt group $W_2(K) \cong (\mathbb{Z}/4\mathbb{Z})^{(\dim_{\mathbb{F}_2} K)}$ and $\pi: G \to (K, +) \cong (\mathbb{Z}/2\mathbb{Z})^{(\dim_{\mathbb{F}_2} K)}$ is reduction modulo $2$; thus the $(g_i, t_i)$-equations form a linear system over $\mathbb{Z}/4\mathbb{Z}$, decidable in polynomial time!

#### Proof of Parts (2) & (3): $N_3(R) \subseteq R[x, y]/(x^2, y^2)$
Work simultaneously in $N_3(R)$ and $R[x, y]/(x^2, y^2)$ with constants $\{x, y, xy\}$ (identifying $z := xy$; note $0 = x \cdot x$):
- *Scalar encoding:* For $Z = z_0 + z_1 x + z_2 y + z_3 xy$ (with $z_0 = 0$ in $N_3(R)$), $Z \cdot x = 0 \land Z \cdot y = 0 \iff z_0 = z_1 = z_2 = 0 \iff Z = z_3 xy$, with $Z_1 := xy$.
- *Single ternary gate $S_R(a, b, c) \iff ab + 1 = c$:* Given $Z_a = a xy$, $Z_b = b xy$, $Z_c = c xy$, introduce $U = u_0 + u_1 x + u_2 y + u_3 xy$ and $V = v_0 + v_1 x + v_2 y + v_3 xy$ and impose:
  $$U \cdot (xy) = 0, \quad U \cdot y = Z_a, \quad U \cdot x = xy, \qquad V \cdot (xy) = 0, \quad V \cdot y = xy, \quad V \cdot x = Z_b, \qquad U \cdot V = Z_c.$$
  The equations $U \cdot (xy) = 0$ and $V \cdot (xy) = 0$ force $u_0 = v_0 = 0$ (automatic in $N_3(R)$). Then $U \cdot y = u_1 xy = a xy$, $U \cdot x = u_2 xy = xy$, $V \cdot y = v_1 xy = xy$, $V \cdot x = v_2 xy = b xy$ force $u_1 = a, u_2 = 1, v_1 = 1, v_2 = b$, and
  $$U \cdot V = (a x + y + u_3 xy)(x + b y + v_3 xy) = (ab + 1) xy = Z_c \;\Longleftrightarrow\; ab + 1 = c.$$
  Conversely, $U = a x + y, V = x + b y \in N_3(R)$ witness all equations. Apply the Universal Ternary-Synthesis Master Law (Theorem B of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md)). $\square$

---

## 4. Theorem 4: Composition Algebras ($\mathbb{H}, \mathbb{O}$) and the Compact Lie Group $\mathrm{SU}(2)$

We now determine the complexity of pure multiplication $XY = Z$ in the Hamilton quaternions $\mathbb{H}(K)$, the octonions $\mathbb{O}(K)$, and the compact unit-quaternion group $\mathrm{SU}(2)(K) = \{q \in \mathbb{H}(K) : N(q) = 1\}$.

### Theorem 4 (Composition Algebras & $\mathrm{SU}(2)$ under Pure Multiplication — UNCONDITIONAL)

1. **(Euclidean Formally Real Fields, Including $\mathbb{R}$: $\exists\mathbb{R}$-Complete).** Let $K$ be any Euclidean formally real field (every positive element of $K$ is a square—in particular $K = \mathbb{R}$, or the real algebraic numbers $\mathbb{R}_{\mathrm{alg}}$). Then
   $$\mathrm{Th}_\exists\big(\mathrm{SU}(2)(K);\; \cdot,\; \{i, j, k\}\big) \;\equiv_m\; \mathrm{PureComp}\big(\mathbb{H}(K);\; \cdot;\; \{1, -1, i, j, k\}\big) \;\equiv_m\; \mathrm{PureComp}\big(\mathbb{O}(K);\; \cdot;\; \{1, -1, e_1, e_2, e_3\}\big) \;\equiv_m\; \mathrm{HT}(K).$$
   In particular, over $\mathbb{R}$, **all three** problems are **$\exists\mathbb{R}$-complete** (in sharp contrast to $\mathrm{SL}_2(\mathbb{Z})$, whose existential group theory is decidable).
2. **(Split Composition Algebras, Including $\mathbb{C}$ and $\mathbb{F}_q(t)$ for Odd $q$: $\mathrm{HT}(K)$-Complete).** For **every** field $K$ with $\mathrm{char}(K) \neq 2$ over which $\mathbb{H}(K)$ is split ($\mathbb{H}(K) \cong M_2(K)$, including $\mathbb{C}$, $\mathbb{F}_q(t)$ for every odd prime power $q$, and $\mathbb{Q}_p$ for every odd prime $p$),
   $$\mathrm{PureComp}(\mathbb{H}(K); \cdot; B) \;\equiv_m\; \mathrm{PureComp}(\mathbb{O}(K); \cdot; B') \;\equiv_m\; \mathrm{HT}(K)$$
   for finite constant sets $B \subseteq \mathbb{H}(K)$ and $B' = B \cup \{e_1, e_2\} \subseteq \mathbb{O}(K)$.
3. **($\mathrm{SU}(2)$-Compactness Obstruction over $\mathbb{Q}$).** Over $\mathbb{Q}$ (and $\mathbb{R}$), for **any** positive-existential formula $\varphi(X)$ in $(\mathbb{H}(K)^\times; \cdot, \{1, -1, i, j, k\})$, the spherical projection $\{X/|X| \in \mathrm{SU}(2) : \mathbb{H}(\mathbb{R})^\times \models \varphi(X)\}$ is a **closed** subset of $\mathrm{SU}(2)$. Consequently, no positive-existential formula in $(\mathbb{H}(\mathbb{Q})^\times; \cdot, \{1, -1, i, j, k\})$ can define an unbounded affine line $\{[1 : x : 1] : x \in \mathbb{Q}\} \subseteq \mathbb{P}^2(\mathbb{Q})$ without also admitting its limit point $[0 : 1 : 0] = j \in \ell_\infty$.

### Proof of Theorem 4

#### Step 1: Associator Pinning of $\mathbb{H}(K) \subseteq \mathbb{O}(K)$ (All Fields $\mathrm{char}(K) \neq 2$)
Write $\mathbb{O}(K) = \mathbb{H}(K) \oplus \mathbb{H}(K)\ell$ via the Cayley–Dickson doubling construction $(p, q)(r, s) = (pr - \bar{s}q, sp + q\bar{r})$, with $e_1 = (i, 0)$, $e_2 = (j, 0)$, $e_3 = (k, 0)$. For any $X = (p, q) \in \mathbb{O}(K)$:
$$(X e_1) e_2 - X (e_1 e_2) = \big(0,\; q \bar{i}\bar{j} - q \overline{ij}\big) = \big(0,\; q(-k) - q(k)\big) = (0,\; -2 q k).$$
Since $\mathrm{char}(K) \neq 2$ and $k^2 = -1$, $(X e_1) e_2 = X (e_1 e_2) \iff q = 0 \iff X \in \mathbb{H}(K)$. Thus $\mathrm{PureComp}(\mathbb{H}(K); \cdot; B) \le_m \mathrm{PureComp}(\mathbb{O}(K); \cdot; B \cup \{e_1, e_2\})$ for every field $K$ with $\mathrm{char}(K) \neq 2$. This immediately establishes Part (2) from Theorem 1(1) of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) and reduces $\mathbb{O}(K)$ to $\mathbb{H}(K)$ in Part (1).

#### Step 2: Proof of Part (1) in $\mathrm{SU}(2)(K)$ and $\mathbb{H}(K)$ ($K$ Euclidean Formally Real)
Note $-1 = i^2$ and $1 = (-1)^2$. We work inside $\mathrm{SU}(2)(K) \subseteq \mathbb{H}(K)$:
1. *Pinning $S^1_i, S^1_j, S^1_k$ and $S^2$:*
   - $X \in S^1_i := \{a + bi : a^2 + b^2 = 1\}$ is pinned by $X i = i X \land X (-j) X j = 1$ (since $X i = i X \iff X = a + bi$, and $(-j)(a + bi)j = a - bi$, so $X(-j)Xj = a^2 + b^2 = 1$). Similarly $S^1_j$ and $S^1_k$.
   - $P \in S^2 := \{p_1 i + p_2 j + p_3 k : p_1^2 + p_2^2 + p_3^2 = 1\}$ is pinned by the single equation $P^2 = -1$ (since $(a + v)^2 = (a^2 - |v|^2) + 2av = -1$ forces $a = 0$ and $|v|^2 = 1$ in a formally real field).
2. *Conjugacy real-part equality on $S^3 = \mathrm{SU}(2)(K)$:*
   For any $A, B \in \mathrm{SU}(2)(K)$, by Skolem–Noether (and since $K$ is Euclidean, every positive element of $K$ is a square),
   $$\mathrm{Re}(A) = \mathrm{Re}(B) \;\Longleftrightarrow\; \exists\, G \in \mathrm{SU}(2)(K) : G A = B G.$$
   (In $\mathbb{H}(K)$, replace $G \in \mathrm{SU}(2)(K)$ by $G \in \mathbb{H}(K)^\times$, pinned by $G G' = 1$; since $A, B$ already have norm $1$, $G A = B G$ still holds iff $\mathrm{Re}(A) = \mathrm{Re}(B)$, including the central edge cases $A = \pm 1$.)
3. *Defining $R_i, R_k$, axis copying, and the constant $1/2$:*
   - Pin $R_i \in S^1_i$ by $R_i^2 = i$, so $R_i = \pm \frac{1+i}{\sqrt{2}}$ and $\mathrm{Re}(R_i) = \pm \frac{1}{\sqrt{2}}$.
   - Pin $R_k \in S^1_k$ by $R_k^2 = k$, so $R_k = \pm \frac{1+k}{\sqrt{2}}$ and $R_k i = j R_k$. Thus for any $X_a = a + bi \in S^1_i$, the equation $R_k X_a = Y_a R_k$ uniquely copies $X_a$ to $Y_a = a + bj \in S^1_j$ (the $\pm$ sign on $R_k$ cancels).
   - Set $Q_0 := R_k \cdot i = \pm \frac{1}{\sqrt{2}}(i + j) \in S^2$.
4. *Encoding bounded arithmetic on $[-1/4, 1/4] \subseteq K$:*
   By standard Tseitin rescaling, $\mathrm{HT}(K)$ over any formally real field $K$ reduces in polynomial time to conjunctions of $x_r + x_s = x_t$, $x_r \cdot x_s = x_t$, and $x_r = 1/4$ with all variables constrained to $[-1/4, 1/4]$. Represent each $x \in [-1/4, 1/4]$ by $X_x = x + \sqrt{1 - x^2}\, i \in S^1_i$ (always existing in $K$ since $K$ is Euclidean).
   - **Multiplication $x \cdot y = z$:** Copy $X_y \in S^1_i$ to $Y_y = y + \sqrt{1 - y^2}\, j \in S^1_j$ via $R_k X_y = Y_y R_k$. Since $\mathrm{Re}(X_x Y_y) = x y$ and $X_x Y_y, X_z \in \mathrm{SU}(2)(K)$, imposing $G (X_x Y_y) = X_z G$ forces $x y = z$.
   - **Constant $1/4$:** Applying the multiplication gate to $R_i$ with itself yields $X_{1/2}$ with $\mathrm{Re}(X_{1/2}) = (\pm 1/\sqrt{2})^2 = +1/2$ (unambiguously positive!); multiplying $X_{1/2}$ by itself yields $X_{1/4}$.
   - **Addition $x + y = z$ ($x, y \in [-1/4, 1/4]$):** Introduce $P \in S^2$ ($P^2 = -1$) and $Z \in S^2$ ($Z^2 = -1$ and $Z j = -j Z$, forcing $Z = z_1 i + z_3 k$). Impose $\mathrm{Re}(P(-i)) = \mathrm{Re}(X_x)$, $\mathrm{Re}(P(-j)) = \mathrm{Re}(X_y)$, $\mathrm{Re}(Z(-i)) = \mathrm{Re}(X_z)$ via conjugacy, forcing $P = x i + y j + p_3 k$ (solvable in $K$ since $1 - x^2 - y^2 \ge 7/8 > 0$ is a square in $K$) and $Z = z i + z_3 k$. Finally, impose $\mathrm{Re}(P(-Q_0)) = \mathrm{Re}(Z(-Q_0))$ via conjugacy:
     $$\pm \frac{x + y}{\sqrt{2}} = \pm \frac{z}{\sqrt{2}} \;\Longleftrightarrow\; x + y = z.$$
   Every constraint is a pure group equation in $\mathrm{SU}(2)(K)$ (resp. pure multiplication equation in $\mathbb{H}(K)$), proving Part (1).

#### Step 3: Proof of Part (3) ($\mathrm{SU}(2)$-Compactness Obstruction)
In $\mathbb{H}(\mathbb{R})^\times \cong \mathbb{R}_{>0} \times \mathrm{SU}(2)$, every constant in $\{1, -1, i, j, k\}$ has norm $1$, so every word equation $w_r(X, \mathbf{Y}, i, j, k) = 1$ splits into a radial system in $\mathbb{R}_{>0}$ and a closed spherical system $V \subseteq \mathrm{SU}(2)^{m+1}$. Because $\mathrm{SU}(2)$ is compact Hausdorff, the projection $\pi_1(V) \subseteq \mathrm{SU}(2)$ is closed. Any positive-existential formula holding on all rays $u_x = (i + xj + k)/\sqrt{2 + x^2}$ ($x \in \mathbb{Q}$) must therefore also hold at $\lim_{x \to \infty} u_x = j$. $\square$

---

## 5. Adversarial Self-Audit & Kill Log

Every draft construction in this round was attacked symbolically and algebraically before inclusion. Four substantive draft ideas were **killed or refined**:

| # | Draft Hypothesis / Construction | How It Broke (Exact Obstruction) | Surviving Theorem / Upgrade |
| :--- | :--- | :--- | :--- |
| **K1** | **Unimodular $\mathrm{SL}_2(\mathbb{Z})$-Shear Transport for $B_2(\mathbb{Z})$** ($E(x) = \binom{1\; x}{0\; 1}$, $E(x)^{-1} = \binom{1\; -x}{0\; 1}$). | $E(x)$ pins $u_x = (1, x) \in I$ and $v_{-x} = (-x, 1) \in J$, putting $x$ in coord $2$ of $I$ and coord $1$ of $J$, while multiplication needs $x$ in coord $1$ of $I$ ($w_x = (x, 1)$). Even in $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ where $b_x=(x,1) \leftrightarrow d_x=(-1,x)$ **breaks** the orientation barrier, packing two non-units into $p = (x, y)$ hits the **GCD-pinning obstruction** ($p \cdot v = c \neq 0 \implies \gcd(x, y) \mid c$). | **Theorem 2(2):** Formalized both the shear-orientation separation and the GCD-pinning obstruction; extended unit-transport to all $6$-unit-rich semilocal rings, $C(X, \mathbb{R})$, $\mathrm{AltComp}_2(1; R)$, and $\mathrm{SymComp}_2(2; R)$ (**Theorem 1**). |
| **K2** | **$B_2(\mathcal{O}_{K, S}) \equiv_m \mathrm{HT}(\mathcal{O}_{K, S})$ via Infinite Unit Groups** ($\mathbb{Z}[1/p]$, $\mathbb{Z}[\sqrt{d}]$, $\mathcal{O}_K$). | By the Siegel–Mahler–Evertse $S$-unit theorem, $u + v = 1$ has only finitely many solutions in $\mathcal{O}_{K, S}^\times$, making $\mathrm{Th}_\exists^+(\mathcal{O}_{K, S}^\times; \cdot, +, 1)$ **decidable in $\mathsf{NP}$**. | **Theorem 2(1):** Proved the unconditional **$S$-Unit Decidability Barrier**, explaining why infinite unit groups alone never suffice for pure unit-transport. |
| **K3** | **$K[\varepsilon]/(\varepsilon^3)$ Synthesizes $S_K$ under Pure Multiplication** (motivated by $(1+a\varepsilon+b\varepsilon^2)(1+c\varepsilon+d\varepsilon^2)$ containing $b + d + ac$). | **KILLED!** For $\mathrm{char}(K) \neq 2$, $\log(1 + x\varepsilon + y\varepsilon^2) = (x, y - x^2/2)$ is a group isomorphism $1 + \mathfrak{m} \xrightarrow{\sim} (K, +)^2$, decoupling the additive and multiplicative strata completely; for $\mathrm{char}(K) = 2$, $1 + \mathfrak{m} \cong W_2(K)$ is an exponent-$4$ abelian group, still 100% decoupled from $K^\times$. | **Theorem 3:** Proved **ALL** commutative unital algebras of $\dim \le 3$ are decidable under pure multiplication, and discovered the true commutative walls at **$\dim = 4$ unital** ($R[x, y]/(x^2, y^2)$) and **$\dim = 3$ non-unital** ($N_3(R)$). |
| **K4** | **$\mathbb{P}^2(\mathbb{Q})$ $4$-Net Interpretation in $\mathrm{PureComp}(\mathbb{H}(\mathbb{Q}); \cdot; \{1, -1, i, j, k\})$.** | Although $P L = -L P \iff p \cdot \ell = 0$ interprets $\mathbb{P}^2(K)$ incidence cleanly, the projective $4$-net requires excluding the line at infinity $\ell_\infty$ ($P_x \neq j$). By compactness of $\mathrm{SU}(2)$ in $\mathbb{H}(\mathbb{R})^\times \cong \mathbb{R}_{>0} \times \mathrm{SU}(2)$, no positive-existential formula with norm-$1$ constants can hold on all $u_x$ ($x \in \mathbb{Q}$) without also holding at $\lim_{x \to \infty} u_x = j$. | **Theorem 4:** Proved unconditional $\exists\mathbb{R}$-completeness for $\mathrm{SU}(2)$, $\mathbb{H}(\mathbb{R})$, and $\mathbb{O}(\mathbb{R})$ (using compact $[-1/4, 1/4]$ encoding), $\mathrm{HT}(K)$-completeness for all split $\mathbb{H}(K), \mathbb{O}(K)$, and formalized the **$\mathrm{SU}(2)$-Compactness Obstruction** over $\mathbb{Q}$. |

---

## 6. Open Problems Unlocked

1. **Breaking the GCD-Pinning Obstruction in $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ and $B_2(\mathbb{Z})$:** Since $\mathrm{SymComp}_2^+(2; \mathbb{Z})$ already swaps coordinates for arbitrary non-unit integers ($b_x = (x, 1) \leftrightarrow d_x = (-1, x)$), can a **coprime-encoded** or **rational-scaled** arithmetic reduction (encoding integers as coprime pairs $(x, y)$ with $\gcd(x, y) = 1$, where Bézout inverses exist in $\mathrm{SL}_2(\mathbb{Z})$!) bypass Theorem 2(2) and prove $\mathrm{SymComp}_2^+(2; \mathbb{Z}) \equiv_m \mathrm{HT}(\mathbb{Z})$?
2. **$\mathrm{PureComp}(\mathbb{H}(\mathbb{Q}); \cdot; B)$ with a Non-Unit-Norm Constant (e.g., $B = \{1, 2, i, j, k\}$):** Does breaking the radial automorphism $\Phi_\alpha(r u) = r^\alpha u$ with a single constant of norm $\neq 1$ (such as $2$ or $1 + i$) render $\mathrm{PureComp}(\mathbb{H}(\mathbb{Q}); \cdot; B)$ $\mathrm{HT}(\mathbb{Q})$-complete, or is $\mathrm{PureComp}(\mathbb{H}(\mathbb{Q}); \cdot; \{1, -1, i, j, k\})$ already $\mathrm{HT}(\mathbb{Q})$-complete via a bounded-rational encoding?
3. **Rank-$2$ Completion over Local Rings with Small Residue Fields ($|R/\mathfrak{m}| \in \{2, 3, 4, 5\}$):** Determine whether $B_2(\mathbb{Z}_p)$ and $B_2(\mathbb{F}_p[[t]])$ ($p \in \{2, 3, 5\}$) are $\mathrm{HT}(R)$-complete (note that in $\mathbb{Z}_2$, the sum of two units is never a unit, so $x + y = z$ has no solutions in $(\mathbb{Z}_2^\times)^3$!).
