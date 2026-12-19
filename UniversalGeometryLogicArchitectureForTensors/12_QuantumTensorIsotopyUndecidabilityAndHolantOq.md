# Undecidability of Unitary 3-Tensor Quantum Isotopy over $\mathbb{C}$, Non-Rigid $\mathbb{F}_q$ $C^*$-Collapse, and Higher-Domain Holant Closedness

**Status.** Self-contained mathematical paper with complete proofs. Every theorem, proposition, lemma, corollary, and open problem is explicitly labeled **PROVED**, **PROVED MODULO [...]**, **FALSE**, or **OPEN**.

---

## Executive Summary and Results Table

This paper resolves three frontier problems on quantum tensor isotopy and invariant-theoretic Holant complexity:

1. **Undecidability of Unitary 3-Tensor Quantum Isotopy over $\mathbb{C}$ (§1).**
   - Upgrading the graph-to-tensor functor of Model B to the concise $n \times n \times (n+2)$ complex 3-tensor
     $$\widetilde{T}(\Gamma) := \sum_{i=1}^n e_i \otimes e_i \otimes e_i \;+\; n \sum_{i, j=1}^n (A_\Gamma)_{i j}\, e_i \otimes e_j \otimes e_{n+1} \;+\; n^3 \sum_{i, j=1}^n (A_{\overline{\Gamma}})_{i j}\, e_i \otimes e_j \otimes e_{n+2},$$
     we prove **exact bidirectional quantum reflection** (**Theorem 1.3**, **PROVED**): for any finite simple graphs $\Gamma_1, \Gamma_2$ on $n \ge 2$ vertices that are neither empty nor complete,
     $$\widetilde{T}(\Gamma_1) \cong_{q\text{-isot}}^{\mathcal{M}} \widetilde{T}(\Gamma_2) \iff \Gamma_1 \cong_{\mathcal{M}} \Gamma_2$$
     in the **same** $C^*$-algebra $\mathcal{A}$, simultaneously across three quantum models:
     1. **Finite-dimensional ($q$-model):** general unitaries $U^{(\ell)} \in U_{n_\ell}(M_d(\mathbb{C}))$;
     2. **Tracial ($qc$-model):** general unitaries $U^{(\ell)} \in U_{n_\ell}(\mathcal{A})$ in any unital $C^*$-algebra $\mathcal{A}$ with a faithful tracial state $\tau$;
     3. **Arbitrary-$C^*$ biunitary ($U_n^+$-CQG model):** biunitaries $U^{(\ell)}, \overline{U^{(\ell)}} \in U_{n_\ell}(\mathcal{A})$ in any nonzero unital $C^*$-algebra $\mathcal{A}$.
   - The proof combines a **noncommutative slice Gram-matrix invariance lemma** (**Lemma 1.1**, **PROVED**) forcing $U^{(3)} = V \oplus w_1 \oplus w_2$, a **partial-isometry and magic-unitary rigidity theorem for $\langle n \rangle$** (**Lemma 1.2**, **PROVED**) showing that $p_{ka} = u^{(1)}_{ka}(u^{(1)}_{ka})^*$, $q_{ka} = (u^{(1)}_{ka})^* u^{(1)}_{ka} = u^{(2)}_{ka}(u^{(2)}_{ka})^*$, and $r_{ka} = (u^{(2)}_{ka})^* u^{(2)}_{ka}$ are three magic unitaries in $\mathcal{A}$, and phase-cancellation on the complementary adjacency slices $A_\Gamma, A_{\overline{\Gamma}}$.
   - Combined with the undecidability of quantum graph isomorphism (Atserias–Mančinska–Roberson–Šámal–Severini–Varvitsiotis 2019; Slofstra 2019; Ji–Natarajan–Vidick–Wright–Yuen 2020), **unitary 3-tensor quantum isotopy over $\mathbb{C}$ is UNDECIDABLE** in all three models ($q$, $qc$, and arbitrary-$C^*$ biunitary) (**Corollary 1.4**, **PROVED MODULO** Atserias et al. 2019 & Slofstra 2019 / JNVWY 2020).

2. **Resolution of the Non-Rigid $\mathbb{F}_q$ $C^*$-Collapse Obstruction for Canonical Families (§2).**
   - In Model A (magic-unitary / nonlocal-game quantum isotopy over $\mathbb{F}_q$), we **refute** the possibility of embedding Wang's noncommutative quantum permutation group $S_4^+$ into $C^*_{\text{isot}}(\langle 4 \rangle_{\mathbb{F}_q})$: unlike Model B over $\mathbb{C}$, the single-mode subalgebras $C^*(P^{(\ell)})$ are always commutative over $\mathbb{F}_q$.
   - Going far beyond scalar-rigid tensors, we prove the **Stabilizer-Coset Commutativity & Regular-Orbit Collapse Theorem** (**Theorem 2.1**, **PROVED**): for every concise 3-tensor $\beta : V_1 \times V_2 \to V_3$ over $\mathbb{F}_q$ and every $y \in V_2$, the fiber-stabilizer coset projections $F^{(1)}_{g_1 K_1(y)}$, $p^{(2)}_{y, y'}$, and $F^{(3)}_{g_3 K_3(y)}$ pairwise commute; consequently, whenever $\bigcap_{y : K_1(y)=\{I\}} K_3(y) = \{I\}$ or $\bigcap_{y : K_3(y)=\{I\}} K_1(y) = \{I\}$, **full $C^*$-algebraic collapse** $C^*_{\text{isot}}(\beta \to \beta') \cong C(\mathrm{Isot}(\beta, \beta'))$ holds.
   - As immediate corollaries (**Corollary 2.2**, **PROVED**), full $C^*$-collapse holds for **all** unit tensors $\langle n \rangle_{\mathbb{F}_q}$ ($n \ge 1$), **all** rectangular matrix multiplication tensors $\langle a, b, c \rangle_{\mathbb{F}_q}$ ($a, b, c \ge 1$), **all** finite-dimensional unital associative $\mathbb{F}_q$-algebras, and all scalar-rigid concise 3-tensors.

3. **Higher-Domain ($q = 3$) Multi-Signature Holant and Non-Symmetric Boolean Holant Closedness (§3).**
   - By $O_q(\mathbb{C})$-invariance of Holant partition functions (Cai–Young 2025), the closure of any **single** $O_q(\mathbb{C})$-orbit of a tractable signature (symmetric or non-symmetric, any domain $q \ge 2$) remains in $\mathrm{FP}$ (**Proposition 3.1**, **PROVED MODULO** Cai–Young 2025).
   - For the domain-$3$ multi-signature product-type family $\mathcal{P}_1^{(3)}(n_1, \dots, n_k) \subset \prod_{i=1}^k \mathrm{Sym}^{n_i}(\mathbb{C}^3)$, we prove via an exact $3 \times 3$ orthonormal-basis Vandermonde non-degeneracy argument that **every** point in the Zariski closure $\overline{\mathcal{P}_1^{(3)}(n_1, \dots, n_k)}$ (for all $n_i \ge 2$, and also for mixed ternary-unary tuples $(3, 1)$ via a unicyclic-graph reduction) is polynomial-time tractable in $\mathrm{Holant}_3$ (**Theorem 3.2**, **PROVED**).

### Summary of Results

| # | Result | Status | Section |
| :--- | :--- | :--- | :--- |
| **Lem 1.1** | Noncommutative slice Gram-matrix invariance & block-diagonalization of $U^{(3)}$ | **PROVED** | §1.2 |
| **Lem 1.2** | Partial-isometry & three-magic-unitary rigidity of $\mathrm{QAut}_U(\langle n \rangle)$ (tracial & biunitary models) | **PROVED** | §1.3 |
| **Thm 1.3** | Exact bidirectional quantum reflection $\widetilde{T}(\Gamma_1) \cong_{q\text{-isot}} \widetilde{T}(\Gamma_2) \iff \Gamma_1 \cong_q \Gamma_2$ ($q$, $qc$, biunitary $C^*$) | **PROVED** | §1.4 |
| **Cor 1.4** | Undecidability of unitary 3-tensor quantum isotopy over $\mathbb{C}$ ($q$, $qc$, biunitary $C^*$); non-tracial non-biunitary case | **PROVED MODULO** Atserias et al. 2019 & Slofstra 2019 / JNVWY 2020; non-tracial non-biunitary **OPEN** | §1.5 |
| **Thm 2.1** | Stabilizer-coset commutativity & regular-orbit full $C^*$-collapse for non-rigid concise 3-tensors over $\mathbb{F}_q$ | **PROVED** | §2.1 |
| **Cor 2.2** | Non-embedding of $S_4^+$ into $C^*_{\text{isot}}(\langle 4 \rangle_{\mathbb{F}_q})$; full $C^*$-collapse for $\langle n \rangle_{\mathbb{F}_q}$, $\langle a,b,c \rangle_{\mathbb{F}_q}$, and unital $\mathbb{F}_q$-algebras | **PROVED**; doubly non-regular fiber case **OPEN** | §2.2 |
| **Prop 3.1** | Single-orbit closure preservation in $\mathrm{FP}_q$ for all domains $q \ge 2$ and non-symmetric Boolean signatures | **PROVED MODULO** Cai–Young 2025 | §3.1 |
| **Thm 3.2** | Zariski closedness of domain-$3$ multi-signature $\mathcal{P}_1^{(3)}(n_1, \dots, n_k)$ inside $\mathrm{FP}_3$ (all $n_i \ge 2$, plus $(3, 1)$) | **PROVED**; full $\mathrm{FP}_3$ closedness **OPEN** | §3.2 |

---

## 1. Undecidability of Unitary 3-Tensor Quantum Isotopy over $\mathbb{C}$

### 1.1 Exact $C^*$-Algebraic Models of Unitary 3-Tensor Quantum Isotopy

Let $T, T' \in \mathbb{C}^{n_1} \otimes \mathbb{C}^{n_2} \otimes \mathbb{C}^{n_3}$ be two complex 3-tensors with coordinates $(T_{abc})$ and $(T'_{ijk})$ in the standard orthonormal bases. Let $\mathcal{A}$ be a nonzero unital $C^*$-algebra. A matrix $U = (u_{ij}) \in M_n(\mathcal{A})$ is:
- **unitary** ($U \in U_n(\mathcal{A})$) if $U^* U = U U^* = I_n \otimes 1_{\mathcal{A}}$, i.e., $\sum_k u_{ki}^* u_{kj} = \delta_{ij} 1_{\mathcal{A}}$ and $\sum_k u_{ik} u_{jk}^* = \delta_{ij} 1_{\mathcal{A}}$;
- **biunitary** ($U \in U_n^{\mathrm{bi}}(\mathcal{A})$, as in Wang's free unitary compact quantum group $U_n^+$) if both $U$ and its entrywise adjoint $\overline{U} := (u_{ij}^*)$ are unitary (equivalently, $U$ and $U^{\mathsf T}$ are unitary);
- a **magic unitary** if each entry $p_{ij} \in \mathcal{A}$ is an orthogonal projection ($p_{ij}^2 = p_{ij}^* = p_{ij}$) and $\sum_j p_{ij} = \sum_i p_{ij} = 1_{\mathcal{A}}$ for all $i, j$ (every magic unitary is automatically biunitary and orthogonal).

A **unitary quantum isotopy** from $T$ to $T'$ over $\mathcal{A}$ is a triple $(U^{(1)}, U^{(2)}, U^{(3)}) \in U_{n_1}(\mathcal{A}) \times U_{n_2}(\mathcal{A}) \times U_{n_3}(\mathcal{A})$—with **no commutation assumed** among the entries of $U^{(1)}, U^{(2)}, U^{(3)}$—satisfying
$$\sum_{a=1}^{n_1} \sum_{b=1}^{n_2} \sum_{c=1}^{n_3} T_{a b c}\, u^{(1)}_{i a}\, u^{(2)}_{j b}\, u^{(3)}_{k c} = T'_{i j k}\, 1_{\mathcal{A}} \qquad \forall\, i \in [n_1],\; j \in [n_2],\; k \in [n_3]. \tag{1.1}$$
We distinguish three standard $C^*$-algebraic existence relations:
- **$T \cong_{q\text{-isot}}^{\mathrm{fd}} T'$ (finite-dimensional / $q$-model):** there exist $d \ge 1$ and general unitaries $U^{(\ell)} \in U_{n_\ell}(M_d(\mathbb{C}))$ satisfying (1.1).
- **$T \cong_{q\text{-isot}}^{\mathrm{tr}} T'$ (tracial / $qc$-model):** there exist a nonzero unital $C^*$-algebra $\mathcal{A}$ equipped with a faithful tracial state $\tau : \mathcal{A} \to \mathbb{C}$ and general unitaries $U^{(\ell)} \in U_{n_\ell}(\mathcal{A})$ satisfying (1.1). (Note: every finite-dimensional $C^*$-algebra $M_d(\mathbb{C})$ has the faithful normalized trace $\frac{1}{d}\mathrm{Tr}$, so $\cong_{q\text{-isot}}^{\mathrm{fd}} \implies \cong_{q\text{-isot}}^{\mathrm{tr}}$.)
- **$T \cong_{\mathrm{bi}\text{-}q\text{-isot}}^{C^*} T'$ (arbitrary-$C^*$ biunitary / $U_n^+$-CQG model):** there exist a nonzero unital $C^*$-algebra $\mathcal{A}$ (no trace assumed) and biunitaries $U^{(\ell)} \in U_{n_\ell}^{\mathrm{bi}}(\mathcal{A})$ satisfying (1.1).

Correspondingly, for two finite simple graphs $\Gamma_1, \Gamma_2$ on $n$ vertices with adjacency matrices $A_{\Gamma_1}, A_{\Gamma_2} \in \{0, 1\}^{n \times n}$, recall the three quantum graph isomorphism relations (Atserias–Mančinska–Roberson–Šámal–Severini–Varvitsiotis 2019; Lupini–Mančinska–Roberson 2020):
- **$\Gamma_1 \cong_q \Gamma_2$:** there exist $d \ge 1$ and a magic unitary $P \in M_n(M_d(\mathbb{C}))$ with $P A_{\Gamma_1} = A_{\Gamma_2} P$.
- **$\Gamma_1 \cong_{qc} \Gamma_2$:** there exist a nonzero unital $C^*$-algebra $\mathcal{A}$ with a faithful tracial state $\tau$ and a magic unitary $P \in M_n(\mathcal{A})$ with $P A_{\Gamma_1} = A_{\Gamma_2} P$.
- **$\Gamma_1 \cong_{C^*} \Gamma_2$:** there exist a nonzero unital $C^*$-algebra $\mathcal{A}$ and a magic unitary $P \in M_n(\mathcal{A})$ with $P A_{\Gamma_1} = A_{\Gamma_2} P$.

---

### 1.2 Noncommutative Slice Gram-Matrix Invariance

Write a 3-tensor $T \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^m$ in terms of its $m$ mode-$3$ slices $M_1, \dots, M_m \in M_n(\mathbb{C})$, where $(M_c)_{ab} := T_{abc}$, and similarly $M'_1, \dots, M'_m \in M_n(\mathbb{C})$ for $T'$.

#### Lemma 1.1 (Slice Gram-Matrix Invariance & Norm Separation) — **PROVED**
*Let $(U^{(1)}, U^{(2)}, U^{(3)}) \in U_n(\mathcal{A}) \times U_n(\mathcal{A}) \times U_m(\mathcal{A})$ be a unitary quantum isotopy from $T$ to $T'$ over a nonzero unital $C^*$-algebra $\mathcal{A}$.*
1. *(Exact Gram-Matrix Identity — no trace or biunitarity needed)* *For all $k, l \in [m]$,*
   $$\sum_{c, c'=1}^m \mathrm{Tr}(M_c^* M_{c'})\, (u^{(3)}_{k c})^* u^{(3)}_{l c'} = \mathrm{Tr}(M'^*_k M'_l)\, 1_{\mathcal{A}}. \tag{1.2}$$
2. *(Block-Diagonal Separation of Distinct-Norm Orthogonal Slices)* *Suppose the slices of $T$ (resp. $T'$) are pairwise Hilbert–Schmidt orthogonal ($\mathrm{Tr}(M_c^* M_{c'}) = d_c \delta_{c c'}$, $\mathrm{Tr}(M'^*_k M'_l) = d'_k \delta_{k l}$) with $d_c = d'_c$ for all $c \in [m]$ and*
   $$0 < d_1 = \dots = d_n < d_{n+1} < \dots < d_m.$$
   *If **either** (a) $\mathcal{A}$ has a faithful tracial state $\tau$, **or** (b) $U^{(3)}$ is biunitary ($\overline{U^{(3)}} \overline{U^{(3)}}^* = I_m$), then $U^{(3)}$ is block-diagonal:*
   $$U^{(3)} = V \oplus w_{n+1} \oplus \dots \oplus w_m,$$
   *where $V \in U_n(\mathcal{A})$ (resp. $U_n^{\mathrm{bi}}(\mathcal{A})$) and $w_{n+1}, \dots, w_m \in U(\mathcal{A})$ are unitaries in $\mathcal{A}$.*

*Proof.*
(1) From (1.1), $\sum_{a, b, c} (M_c)_{a b} u^{(1)}_{i a} u^{(2)}_{j b} u^{(3)}_{k c} = (M'_k)_{i j} 1_{\mathcal{A}}$. Taking the adjoint for index $k$, multiplying on the right by the equation for index $l$, and summing over $i, j \in [n]$ gives:
$$\mathrm{Tr}(M'^*_k M'_l)\, 1_{\mathcal{A}} = \sum_{i, j=1}^n \left(\sum_{a, b, c} \overline{(M_c)_{a b}}\, (u^{(3)}_{k c})^* (u^{(2)}_{j b})^* (u^{(1)}_{i a})^*\right) \left(\sum_{a', b', c'} (M_{c'})_{a' b'}\, u^{(1)}_{i a'} u^{(2)}_{j b'} u^{(3)}_{l c'}\right).$$
Summing first over $i$ uses $\sum_{i=1}^n (u^{(1)}_{i a})^* u^{(1)}_{i a'} = \delta_{a a'} 1_{\mathcal{A}}$ (from $U^{(1)*} U^{(1)} = I_n$), and summing next over $j$ uses $\sum_{j=1}^n (u^{(2)}_{j b})^* u^{(2)}_{j b'} = \delta_{b b'} 1_{\mathcal{A}}$ (from $U^{(2)*} U^{(2)} = I_n$). This collapses the right-hand side to $\sum_{c, c'=1}^m \mathrm{Tr}(M_c^* M_{c'}) (u^{(3)}_{k c})^* u^{(3)}_{l c'}$, proving (1.2).

(2) Setting $k = l$ in (1.2) yields
$$\sum_{c=1}^m d_c\, (u^{(3)}_{k c})^* u^{(3)}_{k c} = d_k\, 1_{\mathcal{A}} \qquad \forall\, k \in [m]. \tag{1.3}$$
- *Under hypothesis (a) (faithful tracial state $\tau$):* Define $t_{k c} := \tau\bigl((u^{(3)}_{k c})^* u^{(3)}_{k c}\bigr) = \tau\bigl(u^{(3)}_{k c} (u^{(3)}_{k c})^*\bigr) \ge 0$. By unitarity of $U^{(3)}$, $\sum_{c=1}^m t_{k c} = \tau(1_{\mathcal{A}}) = 1$ and $\sum_{k=1}^m t_{k c} = \tau(1_{\mathcal{A}}) = 1$, so $(t_{k c})$ is doubly stochastic. Applying $\tau$ to (1.3) gives $\sum_{c=1}^m d_c t_{k c} = d_k$. For $k = m$, since $d_c < d_m$ for all $c < m$ and $\sum_{c=1}^m t_{m c} = 1$, we must have $t_{m c} = 0$ for all $c < m$ and $t_{m m} = 1$. Since $\sum_{k=1}^m t_{k m} = 1$, we also have $t_{k m} = 0$ for all $k < m$. By faithfulness of $\tau$ and positivity of $(u^{(3)}_{k c})^* u^{(3)}_{k c}$, we obtain $u^{(3)}_{m c} = 0$ for all $c < m$ and $u^{(3)}_{k m} = 0$ for all $k < m$. Inducting downward over $k = m, m-1, \dots, n+1$ splits off $w_k := u^{(3)}_{k k} \in U(\mathcal{A})$ and leaves $V := (u^{(3)}_{k c})_{1 \le k, c \le n} \in U_n(\mathcal{A})$.
- *Under hypothesis (b) (biunitarity, no trace):* Since $\overline{U^{(3)}} \overline{U^{(3)}}^* = I_m$, we have $\sum_{c=1}^m (u^{(3)}_{k c})^* u^{(3)}_{k c} = 1_{\mathcal{A}}$ for every $k$. Subtracting (1.3) for $k = m$ from $d_m \cdot 1_{\mathcal{A}}$ gives
  $$\sum_{c=1}^{m-1} (d_m - d_c)\, (u^{(3)}_{m c})^* u^{(3)}_{m c} = 0.$$
  Since $d_m - d_c > 0$ and each $(u^{(3)}_{m c})^* u^{(3)}_{m c} \ge 0$ in the $C^*$-algebra $\mathcal{A}$, every term vanishes, so $u^{(3)}_{m c} = 0$ for all $c < m$. Hence $(u^{(3)}_{m m})^* u^{(3)}_{m m} = 1_{\mathcal{A}}$; combined with $\sum_{k=1}^m (u^{(3)}_{k m})^* u^{(3)}_{k m} = 1_{\mathcal{A}}$ (from $U^{(3)*} U^{(3)} = I_m$), this gives $\sum_{k=1}^{m-1} (u^{(3)}_{k m})^* u^{(3)}_{k m} = 0$, so $u^{(3)}_{k m} = 0$ for all $k < m$. Inducting downward over $k = m, \dots, n+1$ yields $U^{(3)} = V \oplus w_{n+1} \oplus \dots \oplus w_m$ with $V \in U_n^{\mathrm{bi}}(\mathcal{A})$ and $w_k \in U(\mathcal{A})$. $\blacksquare$

---

### 1.3 Partial-Isometry and Three-Magic-Unitary Rigidity of $\langle n \rangle$

We next characterize every unitary quantum isotopy of the unit tensor $\langle n \rangle = \sum_{a=1}^n e_a \otimes e_a \otimes e_a$ over a tracial or biunitary $C^*$-algebra.

#### Lemma 1.2 (Magic-Unitary Rigidity of $\mathrm{QAut}_U(\langle n \rangle)$) — **PROVED**
*Let $(U^{(1)}, U^{(2)}, V) \in U_n(\mathcal{A})^3$ satisfy the unitary quantum isotopy equation for $\langle n \rangle$:*
$$\sum_{a=1}^n u^{(1)}_{i a}\, u^{(2)}_{j a}\, v_{k a} = \delta_{i j k}\, 1_{\mathcal{A}} \qquad \forall\, i, j, k \in [n]. \tag{1.4}$$
1. *(Exact Algebraic Identities — no trace or biunitarity needed)* *For all $i, j, k, a, a' \in [n]$:*
   $$u^{(2)}_{j a}\, v_{k a} = \delta_{j k}\, (u^{(1)}_{j a})^*, \qquad u^{(1)}_{k a}\, u^{(2)}_{k a'} = \delta_{a a'}\, v_{k a}^*, \tag{1.5}$$
   $$u^{(1)}_{k a}\, (u^{(1)}_{k a'})^* = 0 \;\; (a \neq a'), \qquad v_{j a}^* v_{k a} = 0 \;\; (j \neq k), \qquad u^{(1)}_{k a} (u^{(1)}_{k a})^* = v_{k a}^* v_{k a}. \tag{1.6}$$
2. *(Three-Magic-Unitary Theorem)* *If **either** (a) $\mathcal{A}$ has a faithful tracial state $\tau$, **or** (b) $U^{(1)}, U^{(2)}, V$ are biunitary, then every entry $u^{(1)}_{k a}, u^{(2)}_{k a}$ is a **partial isometry** in $\mathcal{A}$, and the three matrices $P = (p_{k a})$, $Q = (q_{k a})$, $R = (r_{k a}) \in M_n(\mathcal{A})$ defined by*
   $$p_{k a} := u^{(1)}_{k a} (u^{(1)}_{k a})^* = v_{k a}^* v_{k a}, \qquad q_{k a} := (u^{(1)}_{k a})^* u^{(1)}_{k a} = u^{(2)}_{k a} (u^{(2)}_{k a})^*, \qquad r_{k a} := (u^{(2)}_{k a})^* u^{(2)}_{k a}$$
   *are **magic unitaries** in $\mathcal{A}$.*

*Proof.*
(1) Multiply (1.4) on the left by $(u^{(1)}_{i a'})^*$ and sum over $i \in [n]$. Using $\sum_{i=1}^n (u^{(1)}_{i a'})^* u^{(1)}_{i a} = \delta_{a' a} 1_{\mathcal{A}}$, we obtain
$$u^{(2)}_{j a'}\, v_{k a'} = \delta_{j k}\, (u^{(1)}_{j a'})^*,$$
which is the first identity in (1.5). Now multiply this identity on the left by $(u^{(2)}_{j a})^*$ and sum over $j \in [n]$: using $\sum_{j=1}^n (u^{(2)}_{j a})^* u^{(2)}_{j a'} = \delta_{a a'} 1_{\mathcal{A}}$, we get
$$\delta_{a a'}\, v_{k a'} = (u^{(2)}_{k a})^* (u^{(1)}_{k a'})^* = (u^{(1)}_{k a'}\, u^{(2)}_{k a})^*.$$
Taking adjoints and swapping $a \leftrightarrow a'$ gives the second identity in (1.5): $u^{(1)}_{k a} u^{(2)}_{k a'} = \delta_{a a'} v_{k a}^*$.

Now derive (1.6) from (1.5):
- For $a \neq a'$, multiplying $u^{(1)}_{k a} u^{(2)}_{k a'} = 0$ on the right by $v_{k a'}$ and using $u^{(2)}_{k a'} v_{k a'} = (u^{(1)}_{k a'})^*$ yields $u^{(1)}_{k a} (u^{(1)}_{k a'})^* = 0$.
- For $j \neq k$, multiplying $u^{(2)}_{j a} v_{k a} = 0$ on the left by $u^{(1)}_{j a}$ and using $u^{(1)}_{j a} u^{(2)}_{j a} = v_{j a}^*$ yields $v_{j a}^* v_{k a} = 0$.
- For all $k, a$, multiplying $u^{(2)}_{k a} v_{k a} = (u^{(1)}_{k a})^*$ on the left by $u^{(1)}_{k a}$ gives $u^{(1)}_{k a} (u^{(1)}_{k a})^* = u^{(1)}_{k a} u^{(2)}_{k a} v_{k a} = v_{k a}^* v_{k a}$.

(2) Fix $k \in [n]$ and set $y_a := u^{(1)}_{k a}$ for $a \in [n]$. By (1.6) and $U^{(1)} U^{(1)*} = I_n$, we have $y_a y_{a'}^* = 0$ for $a \neq a'$ and $\sum_{a=1}^n y_a y_a^* = 1_{\mathcal{A}}$.
- *Under hypothesis (a) (faithful tracial state $\tau$):* Let $\pi_\tau : \mathcal{A} \hookrightarrow \mathcal{M} := \pi_\tau(\mathcal{A})''$ be the GNS representation associated with $\tau$; since $\tau$ is faithful, $\pi_\tau$ is an injective $*$-homomorphism into the finite von Neumann algebra $\mathcal{M}$ with faithful normal tracial state $\tau$. Identify $\mathcal{A}$ with $\pi_\tau(\mathcal{A}) \subseteq \mathcal{M}$, and let $\ell_a, r_a \in \mathcal{M}$ be the left and right support projections of $y_a$. Since $y_a y_{a'}^* = 0$ for $a \neq a'$, the right supports are pairwise orthogonal ($r_a r_{a'} = 0$ for $a \neq a'$), so $\sum_{a=1}^n r_a \le 1$. By polar decomposition in $\mathcal{M}$, $\ell_a \sim r_a$, hence $\tau(\ell_a) = \tau(r_a)$. On the other hand, $0 \le y_a y_a^* \le \sum_{a'} y_{a'} y_{a'}^* = 1$ implies $y_a y_a^* \le \ell_a$. Therefore,
  $$1 = \tau(1) = \sum_{a=1}^n \tau(y_a y_a^*) \le \sum_{a=1}^n \tau(\ell_a) = \sum_{a=1}^n \tau(r_a) = \tau\!\left(\sum_{a=1}^n r_a\right) \le 1.$$
  Equality holds throughout. By faithfulness of $\tau$, $y_a y_a^* = \ell_a$ for every $a$ and $\sum_{a=1}^n r_a = 1$. Thus each $p_{k a} = y_a y_a^* = \ell_a$ is an orthogonal projection in $\mathcal{A}$, each $y_a = u^{(1)}_{k a}$ is a partial isometry, and $q_{k a} = y_a^* y_a = r_a$ is an orthogonal projection in $\mathcal{A}$ satisfying $\sum_{a=1}^n q_{k a} = 1_{\mathcal{A}}$.
- *Under hypothesis (b) (biunitarity, no trace):* From $y_a y_{a'}^* = 0$ ($a \neq a'$), the positive elements $q_{k a} = y_a^* y_a$ satisfy $q_{k a} q_{k a'} = y_a^* (y_a y_{a'}^*) y_{a'} = 0$ for $a \neq a'$. By biunitarity of $U^{(1)}$ ($\overline{U^{(1)}} \overline{U^{(1)}}^* = I_n$), $\sum_{a=1}^n q_{k a} = 1_{\mathcal{A}}$. Hence $q_{k a} = q_{k a} \sum_{a'} q_{k a'} = q_{k a}^2$, so each $q_{k a}$ is an orthogonal projection! In any $C^*$-algebra, if $y^* y$ is a projection then $y$ is a partial isometry ($(y y^* y - y)^*(y y^* y - y) = (y^* y)^3 - 2(y^* y)^2 + y^* y = 0$), so $p_{k a} = y_a y_a^*$ is also an orthogonal projection.

Now verify that $P, Q, R$ are magic unitaries in both cases:
- For $P$: $\sum_{a=1}^n p_{k a} = \sum_{a=1}^n u^{(1)}_{k a} (u^{(1)}_{k a})^* = 1_{\mathcal{A}}$ (from $U^{(1)} U^{(1)*} = I_n$) and $\sum_{k=1}^n p_{k a} = \sum_{k=1}^n v_{k a}^* v_{k a} = 1_{\mathcal{A}}$ (from $V^* V = I_n$).
- For $Q$: $\sum_{a=1}^n q_{k a} = 1_{\mathcal{A}}$ (proved above) and $\sum_{k=1}^n q_{k a} = \sum_{k=1}^n (u^{(1)}_{k a})^* u^{(1)}_{k a} = 1_{\mathcal{A}}$ (from $U^{(1)*} U^{(1)} = I_n$).
- To show $u^{(2)}_{k a} (u^{(2)}_{k a})^* = q_{k a}$: from (1.5), $(u^{(1)}_{k a})^* = u^{(2)}_{k a} v_{k a}$, and since $v_{k a} v_{k a}^* \le \sum_{a'} v_{k a'} v_{k a'}^* = 1_{\mathcal{A}}$, we have
  $$q_{k a} = (u^{(1)}_{k a})^* u^{(1)}_{k a} = u^{(2)}_{k a} (v_{k a} v_{k a}^*) (u^{(2)}_{k a})^* \le u^{(2)}_{k a} (u^{(2)}_{k a})^*.$$
  Summing over $a \in [n]$ gives $\sum_{a=1}^n \bigl(u^{(2)}_{k a} (u^{(2)}_{k a})^* - q_{k a}\bigr) = 1_{\mathcal{A}} - 1_{\mathcal{A}} = 0$. Since every summand is positive in $\mathcal{A}$, $u^{(2)}_{k a} (u^{(2)}_{k a})^* = q_{k a}$ for all $k, a$.
- Since $u^{(2)}_{k a} (u^{(2)}_{k a})^* = q_{k a}$ is a projection, $u^{(2)}_{k a}$ is a partial isometry and $r_{k a} := (u^{(2)}_{k a})^* u^{(2)}_{k a}$ is an orthogonal projection. For $a \neq a'$, $r_{k a} r_{k a'} = (u^{(2)}_{k a})^* q_{k a} q_{k a'} u^{(2)}_{k a'} = 0$ (since $Q$ is a magic unitary). Under (a), $\tau(r_{k a}) = \tau(q_{k a})$ gives $\tau(1 - \sum_a r_{k a}) = 0 \implies \sum_a r_{k a} = 1_{\mathcal{A}}$; under (b), $\sum_a r_{k a} = 1_{\mathcal{A}}$ directly from $\overline{U^{(2)}} \overline{U^{(2)}}^* = I_n$. Finally, $\sum_{k=1}^n r_{k a} = 1_{\mathcal{A}}$ from $U^{(2)*} U^{(2)} = I_n$. Thus $R = (r_{k a})$ is a magic unitary. $\blacksquare$

*Remark (Why trace or biunitarity is used in Lemma 1.2(2)).* In a non-tracial $C^*$-algebra such as the Cuntz algebra $\mathcal{O}_2$ (generated by isometries $S_1, S_2$ with $S_1^* S_2 = 0$), the elements $y_1 = \frac{1}{\sqrt{2}} S_1^*$, $y_2 = \frac{1}{\sqrt{2}} S_2^*$ satisfy $y_1 y_2^* = 0$ and $y_1 y_1^* + y_2 y_2^* = 1$ without $y_a y_a^*$ being projections. Thus the tracial or biunitary hypothesis genuinely enters the projection step.

---

### 1.4 Exact Bidirectional Quantum Reflection

For any finite simple graph $\Gamma$ on $n \ge 2$ vertices with adjacency matrix $A_\Gamma \in \{0, 1\}^{n \times n}$ and complement adjacency matrix $A_{\overline{\Gamma}} := J_n - I_n - A_\Gamma \in \{0, 1\}^{n \times n}$, define the complex 3-tensor $\widetilde{T}(\Gamma) \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^{n+2}$ by
$$\widetilde{T}(\Gamma) := \sum_{i=1}^n e_i \otimes e_i \otimes e_i \;+\; n \sum_{i, j=1}^n (A_\Gamma)_{i j}\, e_i \otimes e_j \otimes e_{n+1} \;+\; n^3 \sum_{i, j=1}^n (A_{\overline{\Gamma}})_{i j}\, e_i \otimes e_j \otimes e_{n+2}. \tag{1.7}$$

#### Theorem 1.3 (Exact Bidirectional Quantum Reflection for $\widetilde{T}(\Gamma)$) — **PROVED**
*Let $\Gamma_1, \Gamma_2$ be finite simple graphs on $n \ge 2$ vertices, neither empty ($E(\Gamma_\alpha) \neq \emptyset$) nor complete ($E(\overline{\Gamma}_\alpha) \neq \emptyset$). Then:*
1. *$\widetilde{T}(\Gamma_1)$ and $\widetilde{T}(\Gamma_2)$ are **concise** $n \times n \times (n+2)$ complex 3-tensors with integer entries.*
2. *For **each** of the three quantum models—finite-dimensional ($q$), tracial ($qc$), and arbitrary-$C^*$ biunitary ($C^*$)—we have the exact equivalence:*
   $$\widetilde{T}(\Gamma_1) \cong_{q\text{-isot}}^{\mathrm{fd}} \widetilde{T}(\Gamma_2) \iff \Gamma_1 \cong_q \Gamma_2,$$
   $$\widetilde{T}(\Gamma_1) \cong_{q\text{-isot}}^{\mathrm{tr}} \widetilde{T}(\Gamma_2) \iff \Gamma_1 \cong_{qc} \Gamma_2,$$
   $$\widetilde{T}(\Gamma_1) \cong_{\mathrm{bi}\text{-}q\text{-isot}}^{C^*} \widetilde{T}(\Gamma_2) \iff \Gamma_1 \cong_{C^*} \Gamma_2.$$
   *(In particular, taking $\mathcal{A} = \mathbb{C}$ gives the classical unitary reflection $\widetilde{T}(\Gamma_1) \cong_U \widetilde{T}(\Gamma_2) \iff \Gamma_1 \cong \Gamma_2$.)*

*Proof.*
(1) The mode-$3$ slices of $\widetilde{T}(\Gamma)$ are $M_1 = E_{11}, \dots, M_n = E_{nn}$, $M_{n+1} = n A_\Gamma$, and $M_{n+2} = n^3 A_{\overline{\Gamma}}$. Because $A_\Gamma$ and $A_{\overline{\Gamma}}$ have zero diagonal and disjoint off-diagonal supports—and both are nonzero since $\Gamma$ is neither empty nor complete—all $n + 2$ slices are nonzero and pairwise Hilbert–Schmidt orthogonal, hence linearly independent ($r_3 = n+2$). The first $n$ slices span all diagonal matrices, so $r_1 = r_2 = n$.

(2) **Forward direction ($\Leftarrow$).** Suppose $P = (p_{ia}) \in M_n(\mathcal{A})$ is a magic unitary in $\mathcal{A}$ with $P A_{\Gamma_1} = A_{\Gamma_2} P$. Since row and column sums of $P$ equal $1_{\mathcal{A}}$, we have $P J_n = J_n P$ and $P I_n = I_n P$, hence $P A_{\overline{\Gamma}_1} = A_{\overline{\Gamma}_2} P$ as well. Since $P$ is orthogonal unitary ($P^{\mathsf T} = P^* = P^{-1}$) and biunitary, setting $U^{(1)} = U^{(2)} = P$ and $U^{(3)} = P \oplus 1_{\mathcal{A}} \oplus 1_{\mathcal{A}} \in U_{n+2}^{\mathrm{bi}}(\mathcal{A})$ satisfies:
- $\sum_{a=1}^n p_{ia} p_{ja} p_{ka} = \delta_{ijk} 1_{\mathcal{A}}$ on the first $n$ slices,
- $\sum_{a, b=1}^n n (A_{\Gamma_1})_{ab} p_{ia} p_{jb} \cdot 1_{\mathcal{A}} = n (P A_{\Gamma_1} P^{\mathsf T})_{ij} = n (A_{\Gamma_2})_{ij} 1_{\mathcal{A}}$ on slice $n+1$,
- $\sum_{a, b=1}^n n^3 (A_{\overline{\Gamma}_1})_{ab} p_{ia} p_{jb} \cdot 1_{\mathcal{A}} = n^3 (P A_{\overline{\Gamma}_1} P^{\mathsf T})_{ij} = n^3 (A_{\overline{\Gamma}_2})_{ij} 1_{\mathcal{A}}$ on slice $n+2$.

This works in the exact same $C^*$-algebra $\mathcal{A}$ in all three models.

**Reverse direction ($\Rightarrow$).** Let $(U^{(1)}, U^{(2)}, U^{(3)})$ be a unitary quantum isotopy from $\widetilde{T}(\Gamma_1)$ to $\widetilde{T}(\Gamma_2)$ over $\mathcal{A}$ (in either the tracial model with faithful tracial state $\tau$, or the arbitrary-$C^*$ biunitary model).

*Step 1 (Equality of edge counts and block-diagonalization of $U^{(3)}$).*
The squared Frobenius norms of the orthogonal mode-$3$ slices of $\widetilde{T}(\Gamma_\alpha)$ are:
$$d_1(\Gamma_\alpha) = \dots = d_n(\Gamma_\alpha) = 1, \qquad d_{n+1}(\Gamma_\alpha) = 2 n^2 |E(\Gamma_\alpha)|, \qquad d_{n+2}(\Gamma_\alpha) = 2 n^6 |E(\overline{\Gamma}_\alpha)|.$$
Since $1 \le |E(\Gamma_\alpha)| \le \binom{n}{2} - 1$ and $n \ge 2$, we have the strict inequalities
$$1 < 2 n^2 \le d_{n+1}(\Gamma_\alpha) < n^2(n^2 - n) < 2 n^6 \le d_{n+2}(\Gamma_\alpha).$$
By Lemma 1.1(1), for every $k \in [n+2]$,
$$\sum_{c=1}^{n+2} d_c(\Gamma_1)\, (u^{(3)}_{k c})^* u^{(3)}_{k c} = d_k(\Gamma_2)\, 1_{\mathcal{A}}. \tag{1.8}$$
Pick a state $\varphi : \mathcal{A} \to \mathbb{C}$ (take $\varphi = \tau$ in the tracial model, or any state on the nonzero unital $C^*$-algebra $\mathcal{A}$ in the biunitary model). Set $s_{k c} := \varphi\bigl((u^{(3)}_{k c})^* u^{(3)}_{k c}\bigr) \ge 0$. In the tracial model, $\sum_c s_{k c} = \sum_c \tau(u^{(3)}_{k c} (u^{(3)}_{k c})^*) = 1$ and $\sum_k s_{k c} = 1$; in the biunitary model, $\sum_c s_{k c} = \varphi(\sum_c (u^{(3)}_{k c})^* u^{(3)}_{k c}) = 1$ and $\sum_k s_{k c} = 1$. Thus $(s_{k c})$ is doubly stochastic in both models. Applying $\varphi$ to (1.8) and summing over $k \in [n+2]$ gives
$$n + 2 n^2 |E(\Gamma_1)| + 2 n^6 |E(\overline{\Gamma}_1)| = n + 2 n^2 |E(\Gamma_2)| + 2 n^6 |E(\overline{\Gamma}_2)|.$$
Using $|E(\Gamma_\alpha)| + |E(\overline{\Gamma}_\alpha)| = \binom{n}{2}$ yields $2(n^2 - n^6)\bigl(|E(\Gamma_1)| - |E(\Gamma_2)|\bigr) = 0$; since $n \ge 2$, $|E(\Gamma_1)| = |E(\Gamma_2)|$, so $d_c(\Gamma_1) = d_c(\Gamma_2)$ for all $c \in [n+2]$. By Lemma 1.1(2), $U^{(3)} = V \oplus w_1 \oplus w_2$ with $V \in U_n(\mathcal{A})$ (resp. $U_n^{\mathrm{bi}}(\mathcal{A})$) and $w_1, w_2 \in U(\mathcal{A})$.

*Step 2 (Magic-unitary extraction from $\langle n \rangle$).*
Restricting (1.1) to $k \in [n]$ shows that $(U^{(1)}, U^{(2)}, V)$ satisfies (1.4). By Lemma 1.2(2), $u^{(1)}_{i a}$ and $u^{(2)}_{j b}$ are partial isometries in $\mathcal{A}$, and $P = (p_{i a})$, $Q = (q_{i a})$, $R = (r_{j b})$ with $p_{i a} = u^{(1)}_{i a} (u^{(1)}_{i a})^*$, $q_{i a} = (u^{(1)}_{i a})^* u^{(1)}_{i a} = u^{(2)}_{i a} (u^{(2)}_{i a})^*$, and $r_{j b} = (u^{(2)}_{j b})^* u^{(2)}_{j b}$ are magic unitaries in $\mathcal{A}$. Note that for any $a_0, b_0 \in [n]$,
$$p_{i a_0} u^{(1)}_{i a} = p_{i a_0} p_{i a} u^{(1)}_{i a} = \delta_{a_0 a}\, u^{(1)}_{i a_0}, \qquad u^{(2)}_{j b} r_{j b_0} = u^{(2)}_{j b} r_{j b} r_{j b_0} = \delta_{b b_0}\, u^{(2)}_{j b_0}. \tag{1.9}$$

*Step 3 (Phase elimination on $A_\Gamma$ and $A_{\overline{\Gamma}}$).*
Restricting (1.1) to slice $k = n+1$ (dividing by $n$ and multiplying on the right by $w_1^*$) gives
$$\sum_{a, b=1}^n (A_{\Gamma_1})_{a b}\, u^{(1)}_{i a}\, u^{(2)}_{j b} = (A_{\Gamma_2})_{i j}\, w_1^* \qquad \forall\, i, j \in [n].$$
Multiply on the left by $p_{i a_0}$ and on the right by $r_{j b_0}$. By (1.9), the double sum collapses to a single term:
$$(A_{\Gamma_1})_{a_0 b_0}\, u^{(1)}_{i a_0}\, u^{(2)}_{j b_0} = (A_{\Gamma_2})_{i j}\, p_{i a_0}\, w_1^*\, r_{j b_0} \qquad \forall\, i, j, a_0, b_0 \in [n]. \tag{1.10}$$
Whenever $(A_{\Gamma_1})_{a_0 b_0} = 1$ and $(A_{\Gamma_2})_{i j} = 0$, equation (1.10) gives $u^{(1)}_{i a_0} u^{(2)}_{j b_0} = 0$. Multiplying on the left by $(u^{(1)}_{i a_0})^*$ and on the right by $(u^{(2)}_{j b_0})^*$ yields
$$q_{i a_0}\, q_{j b_0} = \bigl((u^{(1)}_{i a_0})^* u^{(1)}_{i a_0}\bigr)\bigl(u^{(2)}_{j b_0} (u^{(2)}_{j b_0})^*\bigr) = (u^{(1)}_{i a_0})^* \bigl(u^{(1)}_{i a_0} u^{(2)}_{j b_0}\bigr) (u^{(2)}_{j b_0})^* = 0. \tag{1.11}$$

Repeating the identical calculation on slice $k = n+2$ (with $A_{\overline{\Gamma}}$ and $w_2^*$) gives $q_{i a_0} q_{j b_0} = 0$ whenever $(A_{\overline{\Gamma}_1})_{a_0 b_0} = 1$ and $(A_{\overline{\Gamma}_2})_{i j} = 0$. For $a_0 \neq b_0$ and $i \neq j$, this means $q_{i a_0} q_{j b_0} = 0$ whenever $(A_{\Gamma_1})_{a_0 b_0} = 0$ and $(A_{\Gamma_2})_{i j} = 1$. Finally, if $a_0 = b_0$ and $i \neq j$ (or $a_0 \neq b_0$ and $i = j$), then $q_{i a_0} q_{j b_0} = 0$ automatically because $Q$ is a magic unitary.

Hence $q_{i a} q_{j b} = 0$ whenever $(A_{\Gamma_1})_{a b} \neq (A_{\Gamma_2})_{i j}$, which is equivalent to $Q A_{\Gamma_1} = A_{\Gamma_2} Q$ in $\mathcal{A}$ (since $(Q A_{\Gamma_1})_{i b} = \sum_a (A_{\Gamma_1})_{a b} q_{i a} = \sum_{a, j} (A_{\Gamma_1})_{a b} q_{i a} q_{j b} = \sum_{a, j} (A_{\Gamma_2})_{i j} q_{i a} q_{j b} = \sum_j (A_{\Gamma_2})_{i j} q_{j b} = (A_{\Gamma_2} Q)_{i b}$). Thus $\Gamma_1$ and $\Gamma_2$ are quantum isomorphic in $\mathcal{A}$. $\blacksquare$

---

### 1.5 Undecidability of Unitary 3-Tensor Quantum Isotopy over $\mathbb{C}$

#### Corollary 1.4 (Undecidability of Unitary 3-Tensor Quantum Isotopy over $\mathbb{C}$)
1. **(Undecidability in $q$, $qc$, and Biunitary $C^*$ Models — PROVED MODULO Atserias et al. 2019 & Slofstra 2019 / Ji–Natarajan–Vidick–Wright–Yuen 2020)** *Given two concise integer 3-tensors $T, T' \in \mathbb{Z}^{n_1} \otimes \mathbb{Z}^{n_2} \otimes \mathbb{Z}^{n_3}$, each of the following three decision problems is **UNDECIDABLE**:*
   - *Finite-dimensional ($q$-model) unitary quantum isotopy: $T \cong_{q\text{-isot}}^{\mathrm{fd}} T'$ ($\mathrm{RE}$-complete).*
   - *Tracial ($qc$-model) unitary quantum isotopy: $T \cong_{q\text{-isot}}^{\mathrm{tr}} T'$ (co-$\mathrm{RE}$-hard).*
   - *Arbitrary-$C^*$ biunitary ($U_n^+$-CQG model) quantum isotopy: $T \cong_{\mathrm{bi}\text{-}q\text{-isot}}^{C^*} T'$.*
2. **(Non-Tracial, Non-Biunitary General Unitary Model — OPEN)** *Whether general (non-biunitary) unitary quantum isotopy over arbitrary (possibly non-tracial) unital $C^*$-algebras is undecidable—or whether Cuntz-type solutions can break $\langle n \rangle$-rigidity—remains **OPEN**.*

*Proof.*
By Atserias–Mančinska–Roberson–Šámal–Severini–Varvitsiotis (2019, Thm 5.13 & §5.3), there is a polynomial-time computable reduction mapping any linear binary constraint system (BCS) $\mathcal{F}$ to a pair of finite simple graphs $(\Gamma_1(\mathcal{F}), \Gamma_2(\mathcal{F}))$ on $n$ vertices (which can be taken non-empty and non-complete, e.g., by adding an isolated edge if needed, or directly from the construction for any nontrivial BCS) such that:
- $\Gamma_1(\mathcal{F}) \cong_q \Gamma_2(\mathcal{F})$ iff $\mathcal{F}$ has a finite-dimensional quantum satisfying assignment;
- $\Gamma_1(\mathcal{F}) \cong_{qc} \Gamma_2(\mathcal{F})$ iff $\mathcal{F}$ has a commuting-operator (tracial) satisfying assignment;
- $\Gamma_1(\mathcal{F}) \cong_{C^*} \Gamma_2(\mathcal{F})$ iff the universal BCS $C^*$-algebra $C^*(\mathcal{F})$ is nonzero (which, by Slofstra's solution-group embedding, holds iff $J \neq 1$ in the solution group $\Gamma(\mathcal{F})$, in which case the left regular representation on $\ell^2(\Gamma(\mathcal{F}))$ already provides a faithful tracial representation).

By Slofstra (2019, J. AMS / Forum Math. Pi) and Ji–Natarajan–Vidick–Wright–Yuen (2020, $\mathrm{MIP}^* = \mathrm{RE}$), deciding existence of a $q$-solution, a $qc$-solution, or a nonzero $C^*$-representation of a linear BCS is undecidable. Composing with the polynomial-time computable functor $\Gamma \mapsto \widetilde{T}(\Gamma)$ of Theorem 1.3 proves undecidability of all three unitary 3-tensor quantum isotopy problems. (For the $q$-model, for each fixed $d \ge 1$ the existence of $U^{(\ell)} \in U_{n_\ell}(M_d(\mathbb{C}))$ satisfying (1.1) is a first-order sentence over $\mathbb{R}$, hence decidable by Tarski–Seidenberg; enumerating $d = 1, 2, \dots$ places $T \cong_{q\text{-isot}}^{\mathrm{fd}} T'$ in $\mathrm{RE}$, making it $\mathrm{RE}$-complete.) $\blacksquare$

---

## 2. Resolving the Non-Rigid $\mathbb{F}_q$ $C^*$-Collapse Obstruction

### 2.1 Stabilizer-Coset Commutativity and Regular-Orbit Full $C^*$-Collapse

Recall Model A (magic-unitary / nonlocal-game quantum isotopy over a finite field $\mathbb{F}_q$): for concise bilinear maps $\beta : V_1 \times V_2 \to V_3$ and $\beta' : V'_1 \times V'_2 \to V'_3$ over $\mathbb{F}_q$, the universal unital $C^*$-algebra $C^*_{\text{isot}}(\beta \to \beta')$ is generated by three magic unitaries $P^{(\ell)} = (p^{(\ell)}_{v, w})_{v \in V_\ell, w \in V'_\ell}$ ($\ell = 1, 2, 3$), with **no commutation assumed between $P^{(1)}, P^{(2)}, P^{(3)}$**, such that each $P^{(\ell)}$ is a quantum $\mathbb{F}_q$-linear isomorphism and
$$p^{(1)}_{x, x'}\, p^{(2)}_{y, y'}\, p^{(3)}_{\beta(x, y), z'} = 0 \qquad \text{whenever } \beta'(x', y') \neq z'. \tag{2.1}$$

By the Three-Projection Commutativity Lemma (if projections $P, Q, R$ satisfy $PQ = PR = RQ$, then they pairwise commute), each single-mode subalgebra $C^*(P^{(\ell)})$ is commutative, with spectral partition of unity $\{E^{(\ell)}_{g_\ell}\}_{g_\ell \in \mathrm{Iso}(V_\ell, V'_\ell)}$ such that $p^{(\ell)}_{v, w} = \sum_{g_\ell(v) = w} E^{(\ell)}_{g_\ell}$. Moreover, by existence collapse for concise 3-tensors over $\mathbb{F}_q$, $C^*_{\text{isot}}(\beta \to \beta') \neq \{0\} \iff \mathrm{Isot}(\beta, \beta') \neq \emptyset$.

When $\mathrm{Isot}(\beta, \beta') \neq \emptyset$, choosing a classical basepoint $(\gamma_1, \gamma_2, \gamma_3) \in \mathrm{Isot}(\beta, \beta')$ gives a canonical isomorphism $C^*_{\text{isot}}(\beta \to \beta') \cong C^*_{\text{isot}}(\beta \to \beta)$, so without loss of generality we set $\beta' = \beta$. Let $I_{13} := \{(g_1, g_3) : \exists g_2,\; (g_1, g_2, g_3) \in \mathrm{Aut}_{\text{isot}}(\beta)\}$; by conciseness of $\beta$, for each $(g_1, g_3) \in I_{13}$ there is a **unique** $g_2 =: \phi(g_1, g_3) \in \mathrm{GL}(V_2)$ with $(g_1, g_2, g_3) \in \mathrm{Aut}_{\text{isot}}(\beta)$, and $E^{(1)}_{g_1} E^{(3)}_{g_3} = 0$ for all $(g_1, g_3) \notin I_{13}$.

Define the two **fiber subgroups** of $\mathrm{Aut}_{\text{isot}}(\beta)$ and, for each vector $y \in V_2$, their **point stabilizers**:
$$H_1 := \{g_1 \in \mathrm{GL}(V_1) : \exists g_2,\; (g_1, g_2, I_{V_3}) \in \mathrm{Aut}_{\text{isot}}(\beta)\}, \qquad K_1(y) := \{g_1 \in H_1 : \phi(g_1, I_{V_3})(y) = y\},$$
$$H_3 := \{g_3 \in \mathrm{GL}(V_3) : \exists g_2,\; (I_{V_1}, g_2, g_3) \in \mathrm{Aut}_{\text{isot}}(\beta)\}, \qquad K_3(y) := \{g_3 \in H_3 : \phi(I_{V_1}, g_3)(y) = y\}.$$
For each $y \in V_2$ and each coset $g_1 K_1(y)$ (resp. $g_3 K_3(y)$), define the coarse-grained spectral projections
$$F^{(1)}_{g_1 K_1(y)} := \sum_{h_1 \in g_1 K_1(y)} E^{(1)}_{h_1}, \qquad F^{(3)}_{g_3 K_3(y)} := \sum_{h_3 \in g_3 K_3(y)} E^{(3)}_{h_3}.$$

#### Theorem 2.1 (Stabilizer-Coset Commutativity & Regular-Orbit Full $C^*$-Collapse Over $\mathbb{F}_q$) — **PROVED**
*Let $\beta : V_1 \times V_2 \to V_3$ and $\beta' : V'_1 \times V'_2 \to V'_3$ be concise 3-tensors over any finite field $\mathbb{F}_q$ (with $\beta' = \beta$ after basepoint reduction).*
1. *(Universal Coset Commutativity)* *For **every** $y \in V_2$ and **every** $(g_1, g_2, g_3) \in \mathrm{Aut}_{\text{isot}}(\beta)$ with $y' := g_2(y)$, the three projections $F^{(1)}_{g_1 K_1(y)}$, $p^{(2)}_{y, y'}$, and $F^{(3)}_{g_3 K_3(y)}$ satisfy*
   $$F^{(1)}_{g_1 K_1(y)}\, p^{(2)}_{y, y'} = p^{(2)}_{y, y'}\, F^{(3)}_{g_3 K_3(y)} = F^{(1)}_{g_1 K_1(y)}\, F^{(3)}_{g_3 K_3(y)},$$
   *and hence **pairwise commute**.*
2. *(Regular-Orbit Full $C^*$-Collapse)* *If **either***
   $$\bigcap_{\substack{y \in V_2 \\ K_1(y) = \{I\}}} K_3(y) = \{I\} \qquad \text{or} \qquad \bigcap_{\substack{y \in V_2 \\ K_3(y) = \{I\}}} K_1(y) = \{I\}, \tag{2.2}$$
   *(in particular, if there exists a single $y_0 \in V_2$ with $K_1(y_0) = \{I\}$ and $K_3(y_0) = \{I\}$), then full $C^*$-algebraic collapse holds:*
   $$C^*_{\text{isot}}(\beta \to \beta') \cong C(\mathrm{Isot}(\beta, \beta')).$$

*Proof.*
(1) Recall from the proof of existence collapse that for all $(h_1, h_3) \in \mathrm{GL}(V_1) \times \mathrm{GL}(V_3)$ and all $w' \in V_2$,
$$E^{(1)}_{h_1}\, p^{(2)}_{y, w'}\, E^{(3)}_{h_3} = 0 \qquad \text{whenever } (h_1, h_3) \notin I_{13} \text{ or } \phi(h_1, h_3)(y) \neq w'. \tag{2.3}$$
Fix $(g_1, g_2, g_3) \in \mathrm{Aut}_{\text{isot}}(\beta)$ and set $y' := g_2(y)$. We verify three exact membership claims:
- *Claim A:* If $h_1 \in g_1 K_1(y)$ and $(h_1, h_3) \in I_{13}$ satisfies $\phi(h_1, h_3)(y) = y'$, then $h_3 \in g_3 K_3(y)$.
  *Proof:* Write $h_1 = g_1 a_1$ with $(a_1, k_2, I) \in \mathrm{Aut}_{\text{isot}}(\beta)$ and $k_2(y) = y$. Multiplying $(g_1, g_2, g_3)^{-1} (h_1, \phi(h_1, h_3), h_3)$ on the left by $(a_1, k_2, I)^{-1}$ gives $(I,\; k_2^{-1} g_2^{-1} \phi(h_1, h_3),\; g_3^{-1} h_3) \in \mathrm{Aut}_{\text{isot}}(\beta)$. Evaluating the middle component at $y$ gives $k_2^{-1} g_2^{-1}(y') = k_2^{-1}(y) = y$, so $g_3^{-1} h_3 \in K_3(y)$, i.e., $h_3 \in g_3 K_3(y)$.
- *Claim B:* If $h_3 \in g_3 K_3(y)$ and $(h_1, h_3) \in I_{13}$ satisfies $\phi(h_1, h_3)(y) = y'$, then $h_1 \in g_1 K_1(y)$.
  *Proof:* Write $h_3 = g_3 a_3$ with $(I, k'_2, a_3) \in \mathrm{Aut}_{\text{isot}}(\beta)$ and $k'_2(y) = y$. Multiplying $(g_1, g_2, g_3)^{-1} (h_1, \phi(h_1, h_3), h_3)$ on the right by $(I, k'_2, a_3)^{-1}$ gives $(g_1^{-1} h_1,\; g_2^{-1} \phi(h_1, h_3) (k'_2)^{-1},\; I) \in \mathrm{Aut}_{\text{isot}}(\beta)$. Evaluating at $y$ gives $g_2^{-1} \phi(h_1, h_3)(y) = g_2^{-1}(y') = y$, so $g_1^{-1} h_1 \in K_1(y)$, i.e., $h_1 \in g_1 K_1(y)$.
- *Claim C:* For all $h_1 \in g_1 K_1(y)$ and $h_3 \in g_3 K_3(y)$, we have $(h_1, h_3) \in I_{13}$ and $\phi(h_1, h_3)(y) = y'$.
  *Proof:* With $h_1 = g_1 a_1$ and $h_3 = g_3 a_3$ as above, $(g_1, g_2, g_3)(a_1, k_2, I)(I, k'_2, a_3) = (h_1, g_2 k_2 k'_2, h_3) \in \mathrm{Aut}_{\text{isot}}(\beta)$, and $(g_2 k_2 k'_2)(y) = g_2(k_2(y)) = g_2(y) = y'$.

Summing (2.3) using Claims A, B, C yields:
- $F^{(1)}_{g_1 K_1(y)}\, p^{(2)}_{y, y'}\, (1 - F^{(3)}_{g_3 K_3(y)}) = 0 \implies F^{(1)}_{g_1 K_1(y)}\, p^{(2)}_{y, y'} = F^{(1)}_{g_1 K_1(y)}\, p^{(2)}_{y, y'}\, F^{(3)}_{g_3 K_3(y)}$;
- $(1 - F^{(1)}_{g_1 K_1(y)})\, p^{(2)}_{y, y'}\, F^{(3)}_{g_3 K_3(y)} = 0 \implies p^{(2)}_{y, y'}\, F^{(3)}_{g_3 K_3(y)} = F^{(1)}_{g_1 K_1(y)}\, p^{(2)}_{y, y'}\, F^{(3)}_{g_3 K_3(y)}$;
- $F^{(1)}_{g_1 K_1(y)}\, (1 - p^{(2)}_{y, y'})\, F^{(3)}_{g_3 K_3(y)} = 0 \implies F^{(1)}_{g_1 K_1(y)}\, F^{(3)}_{g_3 K_3(y)} = F^{(1)}_{g_1 K_1(y)}\, p^{(2)}_{y, y'}\, F^{(3)}_{g_3 K_3(y)}$.

By the Three-Projection Commutativity Lemma, $F^{(1)}_{g_1 K_1(y)}$, $p^{(2)}_{y, y'}$, and $F^{(3)}_{g_3 K_3(y)}$ pairwise commute.

(2) Assume the first condition in (2.2) (the second is completely symmetric). Let $S := \{y \in V_2 : K_1(y) = \{I\}\}$. For every $y \in S$ and every $(g_1, g_3) \in I_{13}$, we have $F^{(1)}_{g_1 K_1(y)} = E^{(1)}_{g_1}$, so part (1) shows that $E^{(1)}_{g_1}$ commutes with $F^{(3)}_{g_3 K_3(y)}$. If $(g_1, g_3) \notin I_{13}$, then either $g_1$ extends to some $(g_1, \tilde{g}_3) \in I_{13}$ (and if $g_3 K_3(y)$ contains no element extending with $g_1$, then $E^{(1)}_{g_1} F^{(3)}_{g_3 K_3(y)} = 0$, which trivially commutes!) or $E^{(1)}_{g_1} = 0$. Hence for **every** $g_1 \in \mathrm{GL}(V_1)$, **every** $g_3 \in \mathrm{GL}(V_3)$, and **every** $y \in S$, $E^{(1)}_{g_1}$ commutes with $F^{(3)}_{g_3 K_3(y)}$.

Since $\bigcap_{y \in S} K_3(y) = \{I\}$, we have $\bigcap_{y \in S} g_3 K_3(y) = \{g_3\}$, and because the projections $\{F^{(3)}_{g_3 K_3(y)}\}_{y \in S}$ all lie in the commutative $C^*$-algebra $C^*(P^{(3)})$,
$$E^{(3)}_{g_3} = \prod_{y \in S} F^{(3)}_{g_3 K_3(y)}.$$
Therefore $E^{(1)}_{g_1}$ commutes with $E^{(3)}_{g_3}$ for all $g_1, g_3$!

Finally, for any $(g_1, g_2, g_3) \in \mathrm{Aut}_{\text{isot}}(\beta)$, $F := E^{(1)}_{g_1} E^{(3)}_{g_3}$ is an orthogonal projection. For every $y \in V_2$, $E^{(1)}_{g_1} (1 - p^{(2)}_{y, g_2(y)}) E^{(3)}_{g_3} = 0$ implies
$$F (1 - p^{(2)}_{y, g_2(y)}) F = E^{(3)}_{g_3} \bigl(E^{(1)}_{g_1} (1 - p^{(2)}_{y, g_2(y)}) E^{(3)}_{g_3}\bigr) E^{(1)}_{g_1} = 0,$$
hence $(1 - p^{(2)}_{y, g_2(y)}) F = 0$, i.e., $p^{(2)}_{y, g_2(y)} F = F$. Taking the product over all $y \in V_2$ inside the commutative algebra $C^*(P^{(2)})$ yields $E^{(2)}_{g_2} F = F$. Thus $E^{(1)}_{g_1} E^{(2)}_{h_2} E^{(3)}_{g_3} = 0$ whenever $(g_1, h_2, g_3) \notin \mathrm{Aut}_{\text{isot}}(\beta)$, and summing over $(g_1, g_3)$ expresses every $E^{(2)}_{g_2}$ as $\sum_{(g_1, g_2, g_3) \in \mathrm{Aut}} E^{(1)}_{g_1} E^{(3)}_{g_3}$. Hence $C^*_{\text{isot}}(\beta \to \beta)$ is commutative and isomorphic to $C(\mathrm{Aut}_{\text{isot}}(\beta))$. $\blacksquare$

---

### 2.2 Refutation of $S_4^+$ Embedding and Full Collapse for Major Non-Rigid Families

#### Corollary 2.2 (Full $C^*$-Collapse for Canonical Non-Rigid $\mathbb{F}_q$ Tensors) — **PROVED**
1. *(No $S_4^+$ Embedding Over $\mathbb{F}_q$ — **FALSE** as a counterexample)* *In contrast to Model B over $\mathbb{C}$, Wang's noncommutative quantum permutation group $S_n^+$ ($n \ge 4$) does **not** embed into $C^*_{\text{isot}}(\langle n \rangle_{\mathbb{F}_q})$ for any $n$ or any finite field $\mathbb{F}_q$. In fact, every single-mode subalgebra $C^*(P^{(\ell)})$ is commutative, and full $C^*$-algebraic collapse holds:*
   $$C^*_{\text{isot}}(\langle n \rangle_{\mathbb{F}_q} \to \langle n \rangle_{\mathbb{F}_q}) \cong C\bigl(S_n \ltimes ((\mathbb{F}_q^\times)^n \times (\mathbb{F}_q^\times)^n)\bigr).$$
2. *(Matrix Multiplication Tensors $\langle a, b, c \rangle_{\mathbb{F}_q}$)* *For all $a, b, c \ge 1$ and every finite field $\mathbb{F}_q$, the concise matrix multiplication tensor $\langle a, b, c \rangle_{\mathbb{F}_q} : M_{a \times b}(\mathbb{F}_q) \times M_{b \times c}(\mathbb{F}_q) \to M_{a \times c}(\mathbb{F}_q)$ satisfies full $C^*$-collapse: $C^*_{\text{isot}}(\langle a, b, c \rangle_{\mathbb{F}_q} \to \langle a, b, c \rangle_{\mathbb{F}_q}) \cong C(\mathrm{Aut}_{\text{isot}}(\langle a, b, c \rangle_{\mathbb{F}_q}))$.*
3. *(Finite-Dimensional Unital Associative Algebras)* *For every finite-dimensional unital associative $\mathbb{F}_q$-algebra $A$ with multiplication tensor $\mu_A : A \times A \to A$, full $C^*$-collapse holds: $C^*_{\text{isot}}(\mu_A \to \mu_A) \cong C(\mathrm{Aut}_{\text{isot}}(\mu_A))$.*
4. *(Scalar-Rigid Concise 3-Tensors)* *Every classically scalar-rigid concise 3-tensor over $\mathbb{F}_q$ satisfies (2.2) with any nonzero $y_0 \in V_2$, recovering full $C^*$-collapse for scalar-rigid tensors as a special case.*
5. *(Remaining Open Frontier — **OPEN**)* *Whether full $C^*$-collapse holds for concise 3-tensors over $\mathbb{F}_q$ where **both** fiber subgroups $H_1, H_3$ fail to satisfy (2.2) remains **OPEN**.*

*Proof.*
(1) For $\langle n \rangle_{\mathbb{F}_q}$, every classical isotopism has the form $(P_\sigma D_1, P_\sigma D_2, P_\sigma D_1 D_2)$ ($\sigma \in S_n$, $D_1, D_2 \in (\mathbb{F}_q^\times)^n$). Thus $H_1 = \{D_1\}$ acts on $V_2 = \mathbb{F}_q^n$ by $D_1^{-1}$ and $H_3 = \{D_3\}$ acts on $V_2$ by $D_3$. For the single vector $y_0 = (1, \dots, 1) \in \mathbb{F}_q^n$, $K_1(y_0) = K_3(y_0) = \{I\}$, so Theorem 2.1(2) applies.

(2) For $\langle a, b, c \rangle_{\mathbb{F}_q}$ ($V_1 = M_{a \times b}$, $V_2 = M_{b \times c}$, $V_3 = M_{a \times c}$), any $(g_1, g_2, I_{V_3}) \in \mathrm{Aut}_{\text{isot}}$ satisfies $g_1(X) g_2(Y) = X Y$ for all $X, Y$. Setting $X = E_{i j}$ shows $g_2(Y) = B Y$ for a unique $B \in \mathrm{GL}_b(\mathbb{F}_q)$ (and $g_1(X) = X B^{-1}$); symmetrically, any $(I_{V_1}, g_2, g_3) \in \mathrm{Aut}_{\text{isot}}$ has $g_2(Y) = Y C$ for a unique $C \in \mathrm{GL}_c(\mathbb{F}_q)$ (and $g_3(Z) = Z C$). If $b \le c$, every full-rank matrix $Y \in M_{b \times c}(\mathbb{F}_q)$ ($\mathrm{rank}(Y) = b$) has $K_1(Y) = \{I_b\}$, and $\bigcap_{\mathrm{rank}(Y) = b} K_3(Y) = \{C \in \mathrm{GL}_c(\mathbb{F}_q) : Y C = Y \;\forall\, \mathrm{rank}(Y) = b\} = \{I_c\}$ (since the row spaces of rank-$b$ matrices span $\mathbb{F}_q^c$). If $b \ge c$, symmetrically every rank-$c$ matrix $Y$ has $K_3(Y) = \{I_c\}$ and $\bigcap_{\mathrm{rank}(Y) = c} K_1(Y) = \{I_b\}$. Theorem 2.1(2) applies in both cases.

(3) For $\mu_A : A \times A \to A$, if $(g_1, g_2, I_A) \in \mathrm{Aut}_{\text{isot}}(\mu_A)$, then $g_1(x) g_2(y) = x y$ for all $x, y \in A$; setting $x = 1_A$ gives $g_1(1_A) g_2(y) = y$, so $u := g_1(1_A) \in A^\times$ and $g_2(y) = u^{-1} y$. Symmetrically, $(I_A, g_2, g_3) \in \mathrm{Aut}_{\text{isot}}(\mu_A)$ implies $g_2(y) = y v$ for $v \in A^\times$. At $y_0 = 1_A$, $u^{-1} \cdot 1_A = 1_A \implies u = 1_A$ and $1_A \cdot v = 1_A \implies v = 1_A$, so $K_1(1_A) = K_3(1_A) = \{I\}$. Theorem 2.1(2) applies.

(4) For scalar-rigid $\beta$, $H_1 = H_3 = \mathbb{F}_q^\times I$, so $K_1(y_0) = K_3(y_0) = \{I\}$ for any nonzero $y_0 \in V_2$. $\blacksquare$

---

## 3. Higher-Domain ($q = 3$) Multi-Signature Holant and Non-Symmetric Boolean Holant Closedness

### 3.1 Single-Orbit Closure Preservation in All Domains $q \ge 2$

Let $q \ge 2$ be any domain size, and let $V = \prod_{i=1}^k (\mathbb{C}^q)^{\otimes n_i}$ (or its symmetric subspace $\prod_{i=1}^k \mathrm{Sym}^{n_i}(\mathbb{C}^q)$) carry the simultaneous action of the complex orthogonal group $O_q(\mathbb{C})$.

#### Proposition 3.1 (Single-Orbit Closure Preservation in $\mathrm{FP}_q$) — **PROVED MODULO** Cai–Young (2025)
*For every domain $q \ge 2$, every tuple of arities $(n_1, \dots, n_k)$, and every (symmetric or non-symmetric) signature tuple $\mathcal{F} \in \prod_{i=1}^k (\mathbb{C}^q)^{\otimes n_i}$:*
1. *If $\mathcal{F} \in \mathrm{FP}_q$, then the entire $O_q(\mathbb{C})$-orbit closure $\overline{O_q(\mathbb{C}) \cdot \mathcal{F}}$ is contained in $\mathrm{FP}_q$ (indeed, $\mathrm{Holant}_G(\mathcal{F}^*) = \mathrm{Holant}_G(\mathcal{F})$ for every $\mathcal{F}^* \in \overline{O_q(\mathbb{C}) \cdot \mathcal{F}}$ and every Holant instance $G$).*
2. *(Non-Symmetric Boolean Example)* *For the non-symmetric arity-$3$ affine signature $f_0 := e_0 \otimes e_0 \otimes e_1 + i\, e_1 \otimes e_1 \otimes e_0 \in \mathscr{A} \subset (\mathbb{C}^2)^{\otimes 3}$, degenerating along the $\mathrm{SO}_2(\mathbb{C})$-torus $u \mapsto \varepsilon^{-1} u, v \mapsto \varepsilon v$ yields the non-symmetric $W$-type limit*
   $$f^* := \lim_{\varepsilon \to 0} (4 i \varepsilon)\, M(\varepsilon)^{\otimes 3} f_0 = -u \otimes u \otimes v + u \otimes v \otimes u + v \otimes u \otimes u,$$
   *which has pure $\mathrm{SO}_2$-weight $+1 > 0$ and therefore lies in the $O_2(\mathbb{C})$-nullcone $\mathcal{N}_{O_2}((\mathbb{C}^2)^{\otimes 3}) \subseteq \mathrm{FP}_2$.*

*Proof.*
(1) Every Holant partition function $\mathcal{F} \mapsto \mathrm{Holant}_G(\mathcal{F})$ is a polynomial in the entries of $\mathcal{F}$ that is invariant under simultaneous $O_q(\mathbb{C})$-transformations (Holant theorem; Cai–Young, arXiv:2509.10991, Thm 3.5). A continuous $O_q(\mathbb{C})$-invariant function is constant on every orbit closure $\overline{O_q(\mathbb{C}) \cdot \mathcal{F}}$, so $\mathrm{Holant}(\mathcal{F}^*)$ computes the exact same function as $\mathrm{Holant}(\mathcal{F})$ and has the identical complexity.

(2) In the isotropic basis $e_0 = \frac{1}{2}(u + v)$, $e_1 = \frac{1}{2i}(u - v)$, we have
$$8 i\, M(\varepsilon)^{\otimes 3} f_0 = (\varepsilon^{-1} u + \varepsilon v)^{\otimes 2} \otimes (\varepsilon^{-1} u - \varepsilon v) - (\varepsilon^{-1} u - \varepsilon v)^{\otimes 2} \otimes (\varepsilon^{-1} u + \varepsilon v) = 2 \varepsilon^{-1}(-uuv + uvu + vuu) + O(\varepsilon).$$
Multiplying by $\frac{\varepsilon}{2}$ and letting $\varepsilon \to 0$ gives $f^*$, which has uniform $\mathrm{SO}_2$-weight $+1$, hence lies in $\mathcal{N}_{O_2}((\mathbb{C}^2)^{\otimes 3})$ (every contraction on a $3$-regular graph vanishes identically). $\blacksquare$

---

### 3.2 Zariski Closedness of the Domain-$3$ Multi-Signature $\mathcal{P}_1^{(3)}$ Family

In domain $q = 3$, let $V_n^{(3)} := \mathrm{Sym}^n(\mathbb{C}^3)$, and for any finite tuple of arities $(n_1, \dots, n_k)$, define the simultaneous orthogonal product-type family
$$\mathcal{P}_1^{(3)}(n_1, \dots, n_k) := \left\{ \left( \sum_{r=0}^2 A_{i, r}\, (M e_r)^{\otimes n_i} \right)_{i=1}^k : M \in O_3(\mathbb{C}),\; A_{i, r} \in \mathbb{C} \right\} \subset \prod_{i=1}^k V_{n_i}^{(3)}.$$
Every $\mathcal{F} \in \mathcal{P}_1^{(3)}(n_1, \dots, n_k)$ is polynomial-time tractable in $\mathrm{Holant}_3$: on any connected graph $G$ with $m_i$ vertices of type $i$, $\mathrm{Holant}_G(\mathcal{F}) = \sum_{r=0}^2 \prod_{i=1}^k A_{i, r}^{m_i}$.

Because a multi-parameter family $\mathcal{P}_1^{(3)}$ allows coefficients $A_{i, r}(\varepsilon)$ to blow up as $M(\varepsilon) \to \infty$ in $O_3(\mathbb{C})$, closedness inside $\mathrm{FP}_3$ does **not** follow from Proposition 3.1 alone. We prove it unconditionally for all arities $n_i \ge 2$ (and for ternary-unary pairs $(3, 1)$).

#### Theorem 3.2 (Zariski Closedness of Domain-$3$ $\mathcal{P}_1^{(3)}$ Inside $\mathrm{FP}_3$) — **PROVED**
1. *(All Arities $n_i \ge 2$)* *For every finite tuple of arities $(n_1, \dots, n_k)$ with $n_i \ge 2$ for all $i$, the Zariski closure $\overline{\mathcal{P}_1^{(3)}(n_1, \dots, n_k)} \subset \prod_{i=1}^k \mathrm{Sym}^{n_i}(\mathbb{C}^3)$ is entirely contained in the polynomial-time tractable locus $\mathrm{FP}_3(n_1, \dots, n_k)$.*
2. *(Mixed Ternary-Unary Pair $(3, 1)$)* *For $(n_1, n_2) = (3, 1)$, $\overline{\mathcal{P}_1^{(3)}(3, 1)} \subset \mathrm{FP}_3(3, 1)$ as well.*

*Proof.*
Work in the isotropic basis $(u, e_2, v)$ of $\mathbb{C}^3$ in which the $O_3(\mathbb{C})$-invariant bilinear form is $\langle u, v \rangle = 1$, $\langle e_2, e_2 \rangle = 1$, and all other pairings vanish. By the curve selection lemma and Cartan decomposition of $O_3(\mathbb{C}((\varepsilon)))$, any point $\mathcal{F}^* = (f_1^*, \dots, f_k^*) \in \overline{\mathcal{P}_1^{(3)}(n_1, \dots, n_k)}$ is the limit as $\varepsilon \to 0$ of a meromorphic family with $M(\varepsilon) = L(\varepsilon) D(\varepsilon) R(\varepsilon)$, where $L(\varepsilon), R(\varepsilon) \in O_3(\mathbb{C}[[\varepsilon]])$ converge to $L_0, R_0 \in O_3(\mathbb{C})$ and $D(\varepsilon) = \mathrm{diag}(\varepsilon^{-d}, 1, \varepsilon^d)$ ($d \in \mathbb{Z}_{\ge 0}$) in the $(u, e_2, v)$ basis.
- If $d = 0$, $M(\varepsilon) \to L_0 R_0 \in O_3(\mathbb{C})$ and $\mathcal{F}^* \in \mathcal{P}_1^{(3)}(n_1, \dots, n_k) \subset \mathrm{FP}_3$.
- Assume $d > 0$. Reparametrizing $\varepsilon^d \mapsto \varepsilon$ and absorbing $L_0 \in O_3(\mathbb{C})$ into the ambient $O_3$-action, write the orthonormal columns of $R(\varepsilon)$ as $w_r(\varepsilon) = \alpha_r(\varepsilon) u + \beta_r(\varepsilon) e_2 + \gamma_r(\varepsilon) v$ ($r = 0, 1, 2$), converging to an orthonormal basis $w_r = \alpha_r u + \beta_r e_2 + \gamma_r v$ of $\mathbb{C}^3$, so that
  $$\sum_{r=0}^2 \alpha_r^2 = 0, \qquad \sum_{r=0}^2 \alpha_r \beta_r = 0, \qquad \sum_{r=0}^2 \beta_r^2 = 1. \tag{3.1}$$
  Under $D(\varepsilon) = \mathrm{diag}(\varepsilon^{-1}, 1, \varepsilon)$, we have $D(\varepsilon) w_r(\varepsilon) = \varepsilon^{-1} \alpha_r(\varepsilon) u + \beta_r(\varepsilon) e_2 + \varepsilon \gamma_r(\varepsilon) v$.

*Case 1 (Generic $R_0$: $\alpha_0 \alpha_1 \alpha_2 \neq 0$).*
Consider the $3 \times 3$ matrix $W := \begin{pmatrix} \alpha_0^2 & \alpha_1^2 & \alpha_2^2 \\ \alpha_0 \beta_0 & \alpha_1 \beta_1 & \alpha_2 \beta_2 \\ \beta_0^2 & \beta_1^2 & \beta_2^2 \end{pmatrix}$. We claim $\det(W) \neq 0$. Indeed, $\det(W) = \prod_{0 \le r < s \le 2} (\alpha_r \beta_s - \alpha_s \beta_r)$; if $\det(W) = 0$, then without loss of generality $\beta_0 / \alpha_0 = \beta_1 / \alpha_1 =: \lambda$. Using (3.1),
$$0 = \sum_{r=0}^2 \alpha_r \beta_r = \lambda(\alpha_0^2 + \alpha_1^2) + \alpha_2 \beta_2 = -\lambda \alpha_2^2 + \alpha_2 \beta_2 \implies \beta_2 = \lambda \alpha_2,$$
so $\beta_r = \lambda \alpha_r$ for all $r = 0, 1, 2$, which implies $1 = \sum_{r=0}^2 \beta_r^2 = \lambda^2 \sum_{r=0}^2 \alpha_r^2 = 0$, a contradiction!

Now fix any coordinate $i$ of arity $n_i \ge 2$, and expand $f_i(\varepsilon) = \sum_{r=0}^2 A_{i, r}(\varepsilon) (D(\varepsilon) w_r(\varepsilon))^{\otimes n_i}$. The coefficients of the three basis tensors $u^{\otimes n_i}$ (weight $n_i$), $\Sigma(u^{n_i - 1} e_2)$ (weight $n_i - 1$), and $\Sigma(u^{n_i - 2} e_2^2)$ (weight $n_i - 2$) are:
$$\varepsilon^{-n_i} \sum_{r=0}^2 A_{i, r}(\varepsilon) \alpha_r(\varepsilon)^{n_i}, \qquad \varepsilon^{-(n_i - 1)} \sum_{r=0}^2 A_{i, r}(\varepsilon) \alpha_r(\varepsilon)^{n_i - 1} \beta_r(\varepsilon), \qquad \varepsilon^{-(n_i - 2)} \sum_{r=0}^2 A_{i, r}(\varepsilon) \alpha_r(\varepsilon)^{n_i - 2} \beta_r(\varepsilon)^2.$$
The $3 \times 3$ coefficient matrix of these three linear forms in $(A_{i, 0}, A_{i, 1}, A_{i, 2})$ converges as $\varepsilon \to 0$ to $W \cdot \mathrm{diag}(\alpha_0^{n_i - 2}, \alpha_1^{n_i - 2}, \alpha_2^{n_i - 2})$, which is **invertible** since $\det(W) \neq 0$ and $\alpha_0 \alpha_1 \alpha_2 \neq 0$! Because all three expressions must remain $O(1)$ as $\varepsilon \to 0$, inverting this $3 \times 3$ matrix forces
$$A_{i, r}(\varepsilon) = O(\varepsilon^{n_i - 2}) \qquad (r = 0, 1, 2).$$
Consequently, every basis tensor of Cartan weight $w \in [-n_i, n_i]$ in $f_i(\varepsilon)$ carries a factor $\varepsilon^{-w} A_{i, r}(\varepsilon) = O(\varepsilon^{n_i - 2 - w})$, which vanishes as $\varepsilon \to 0$ whenever $w < n_i - 2$:
- For every $i$ with $n_i \ge 3$, $f_i^*$ is supported purely on **strictly positive** Cartan weights $w \in \{n_i, n_i - 1, n_i - 2\} \subset \mathbb{Z}_{\ge 1}$.
- For every $i$ with $n_i = 2$, $f_i^*$ is supported on **non-negative** Cartan weights $w \in \{2, 1, 0\} \subset \mathbb{Z}_{\ge 0}$.

In any connected Holant graph $G$ with signatures from $\mathcal{F}^*$: if $G$ contains at least one vertex of arity $n_i \ge 3$, the total Cartan weight of every nonzero assignment is strictly positive, so $\mathrm{Holant}_G(\mathcal{F}^*) = 0$; if $G$ contains only arity-$2$ vertices, $G$ is a cycle and $\mathrm{Holant}_G(\mathcal{F}^*)$ is a $3 \times 3$ matrix trace, computable in polynomial time. Thus $\mathcal{F}^* \in \mathrm{FP}_3$.

*Case 2 (Degenerate $R_0$: some $\alpha_r = 0$, say $\alpha_2 = 0$).*
Since $w_2 = \beta_2 e_2 + \gamma_2 v$ has unit norm $\langle w_2, w_2 \rangle = \beta_2^2 = 1$, we have $\beta_2 = \pm 1$. Consider the unipotent orthogonal transformation $L_1 \in \mathrm{SO}_3(\mathbb{C})$ defined in the $(u, e_2, v)$ basis by
$$L_1(u) = u - (\beta_2 \gamma_2) e_2 - \tfrac{1}{2} \gamma_2^2 v, \qquad L_1(e_2) = e_2 + (\beta_2 \gamma_2) v, \qquad L_1(v) = v.$$
Direct inner-product computation verifies $L_1 \in \mathrm{SO}_3(\mathbb{C})$ and $L_1(\beta_2 e_2) = w_2$, so $L_1^{-1} w_2 = \beta_2 e_2$ and $L_1^{-1} w_0, L_1^{-1} w_1 \in \mathrm{span}(u, v)$. Moreover, conjugating by $D(\varepsilon) = \mathrm{diag}(\varepsilon^{-1}, 1, \varepsilon)$ scales the weight-lowering entries of $L_1$ by $\varepsilon$ and $\varepsilon^2$, so $D(\varepsilon) L_1 D(\varepsilon)^{-1} \to I_3$ as $\varepsilon \to 0$. Absorbing $D(\varepsilon) L_1 D(\varepsilon)^{-1}$ into $L(\varepsilon)$ and replacing $R(\varepsilon)$ by $L_1^{-1} R(\varepsilon)$ reduces to $\gamma_2 = 0$, i.e., $w_2 = \pm e_2$ and $w_0, w_1 \in \mathrm{span}(u, v)$.

In that block-diagonal frame, $f_i(\varepsilon)$ splits into an orthogonal direct sum of a Boolean $\mathcal{P}_1(n_i)$ family on $\mathrm{span}(u, v) \cong \mathbb{C}^2$ (whose limit lies in $\mathcal{C}_5^+(n_i)$, having vanishing degree $\ge n_i - 1$ on $\mathbb{C}^2$, so every connected graph on $\mathrm{span}(u, v)$ with at least one vertex of arity $\ge 3$ evaluates to $0$!) and $A_{i, 2}(\varepsilon) (\pm e_2)^{\otimes n_i}$ on $\mathbb{C} e_2$ (whose limit is $c_i e_2^{\otimes n_i}$). Thus on any connected graph $G$ with at least one vertex of arity $\ge 3$, $\mathrm{Holant}_G(\mathcal{F}^*) = \prod_{i=1}^k c_i^{m_i}$, and on any cycle of arity-$2$ vertices it is a $3 \times 3$ matrix trace. Hence $\mathcal{F}^* \in \mathrm{FP}_3$, proving (1).

(2) For $(n_1, n_2) = (3, 1)$, in Case 2 the limit splits orthogonally into $\mathcal{C}_5^+(3, 1)$ on $\mathbb{C}^2$ (tractable by Cai–Guo–Williams) plus $c_1 e_2^{\otimes 3}, c_2 e_2$ on $\mathbb{C}$, which is in $\mathrm{FP}_3$. In Case 1 ($\alpha_0 \alpha_1 \alpha_2 \neq 0$), $f_1^*$ has Cartan weights in $\{3, 2, 1\}$ (all $\ge +1$), while $f_2^* \in \mathbb{C}^3$ has Cartan weights in $\{1, 0, -1\}$ (all $\ge -1$). In any connected Holant instance $G$ with $N_3$ vertices of $f_1^*$ and $N_1$ vertices of $f_2^*$, every nonzero assignment must have total Cartan weight $0$, which requires $N_3(+1) + N_1(-1) \le 0$, i.e., $N_1 \ge N_3$. On the other hand, the number of edges of $G$ is $|E(G)| = \frac{3 N_3 + N_1}{2} = |V(G)| + \frac{N_3 - N_1}{2} \le |V(G)|$. A connected graph with $|E(G)| \le |V(G)|$ is either a **tree** or a **unicyclic graph** (treewidth $\le 2$), on which $\mathrm{Holant}_G(f_1^*, f_2^*)$ is always computable in polynomial time! Hence $\mathcal{F}^* \in \mathrm{FP}_3(3, 1)$. $\blacksquare$

#### Remark 3.3 (Open Frontier for Full Domain-$3$ and Non-Symmetric Boolean Closedness — **OPEN**)
Theorem 3.2 establishes that the primary product-type component $\mathcal{P}_1^{(3)}(n_1, \dots, n_k)$ has Zariski closure completely contained in $\mathrm{FP}_3(n_1, \dots, n_k)$ (and hence in the GIT quotient $(\prod V_{n_i}^{(3)}) // O_3(\mathbb{C})$), with no new $\#\mathrm{P}$-hard boundary points emerging in its closure. Because a complete explicit complexity dichotomy for general complex domain-$3$ Holant (across all symmetric and non-symmetric signatures) remains open in the counting-complexity literature, whether the **entire** tractable locus $\mathrm{FP}_3(n_1, \dots, n_k)$ is Zariski-closed in $(\prod \mathrm{Sym}^{n_i}(\mathbb{C}^3)) // O_3(\mathbb{C})$ remains **OPEN**.

---

## References

- A. Atserias, L. Mančinska, D. E. Roberson, R. Šámal, S. Severini, A. Varvitsiotis, *Quantum and non-signalling graph isomorphisms*, J. Combin. Theory Ser. B **136** (2019), 289–328 (arXiv:1611.09837).
- M. Backens, *A new Holant dichotomy inspired by quantum computation*, ICALP 2018 (arXiv:1702.00767).
- J.-Y. Cai, H. Guo, T. Williams, *A complete dichotomy rises from the capture of vanishing signatures*, SIAM J. Comput. **45** (2016), 1671–1728 (arXiv:1204.6445).
- J.-Y. Cai, B. Young, *Planar Holant, invariant theory, and GIT quotients*, arXiv:2509.10991 (2025).
- Z. Ji, A. Natarajan, T. Vidick, J. Wright, H. Yuen, *$\mathrm{MIP}^* = \mathrm{RE}$*, Commun. ACM **64** (2021), 131–138 (arXiv:2001.04383).
- M. Lupini, L. Mančinska, D. E. Roberson, *Nonlocal games and quantum permutation groups*, J. Funct. Anal. **279** (2020), 108592 (arXiv:1712.01820).
- W. Slofstra, *The set of quantum correlations is not closed*, Forum Math. Pi **7** (2019), e1 (arXiv:1703.08618); *Tsirelson's problem and an embedding theorem for groups arising from non-local games*, J. Amer. Math. Soc. **33** (2020), 1–56 (arXiv:1606.03140).
- S. Wang, *Quantum symmetry groups of finite spaces*, Comm. Math. Phys. **195** (1998), 195–211.
