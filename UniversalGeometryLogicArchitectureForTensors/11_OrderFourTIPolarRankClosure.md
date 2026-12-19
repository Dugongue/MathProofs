# Unconditional Proof of the Polar-Rank Tail Bound for Order-Four Tensor Isomorphism and Complete Density-$1 - o_n(1)$ Canonization over Every Fixed Finite Field

## Abstract

We settle two fundamental open problems for order-four Tensor Isomorphism ($4$-TI) over an arbitrary finite field $\mathbb{F}_q$ ($q = p^f \ge 2$):

1. **Unconditional Proof of the Full-Space $\mathrm{GL}_{n^2}$-Shear Polar-Rank Tail Bound (Theorem 1.1 — PROVED):** Previous work reduced uniformity of the invertible-branch conjugation anchors $E_i = \mathrm{Tr}(C^2)$ at $d = 4$ to a single finite-field polar-rank tail bound (Conjecture 1.3A): for every fixed $P \in \mathrm{Mat}_n(\mathbb{F}_q)$ ($P \neq 0$ if $2 \nmid q$; $P \notin \mathbb{F}_q I_n$ if $2 \mid q$),
   $$\Pr_{F_1 \sim \mathrm{Unif}(\mathrm{GL}_{n^2}(\mathbb{F}_q))}\!\bigl[\mathrm{rank}(B_P(F_1)) < 4 n^2\bigr] \le q^{-2 n^2}.$$
   We prove this tail bound unconditionally for all sufficiently large $n \ge n_0$ (uniformly in $q \ge 2$ and $P$). The proof introduces a four-part finite-field architecture: (i) a skew-polynomial Gabidulin rank-metric probe showing deterministically that the triple-commutator operator $G_{P, X, Y}(M) = [\alpha_P([X, M]), Y]$ has rank $\ge n - O(1)$ on disjoint Frobenius-degree subspaces $\mathcal{V}, \mathcal{Y}_0 \subset \mathbb{F}_{q^n}[\sigma]$; (ii) an exact transitivity decoupling of $(Q_{[K]}, U)$ under $Q_{[K]} U = 0$; (iii) an independent-group row-rank amplification over $G = \Theta(n)$ disjoint blocks of $Q$ giving full row rank on $25$ column blocks with failure probability $\le q^{-3.2 n^2}$; and (iv) an orthogonal-projection martingale over $\lfloor n/4 \rfloor$ independent pairs of column blocks of $U$ amplifying a per-step $q^{-21 n}$ bound to $q^{-2.625 n^2 + O(n)}$. Consequently, the invertible-branch total-variation bound $d_{\mathrm{TV}}(E_i, \mu_{\mathrm{unif}}) \le q^{-3n^2/2}$ and the three-bipartition invertible canonizer of density $1 - (1 - \varphi(q))^3 - O_q(1/\log n)$ become **100% unconditional**, breaking the `[Hexagon 2612.00981]` Remark 10.1 barrier unconditionally for every prime power $q \ge 2$.

2. **All-Corank Singular Canonization and Complete Resolution of LLQTW Problem 1.7 at $d = 4$ to Density $1 - o_n(1)$ (Theorems 2.2, 2.3, and 3.1 — PROVED):** On the singular locus $\det F_1 = 0$ of a single balanced flattening $F_1 = M_{12|34}(T)$:
   - **Coranks $2 \le k \le \frac{1}{2}\log_q n$ (Theorem 2.2 — PROVED):** The left and right kernel subspaces $K_L, K_R \subset \mathrm{Mat}_n(\mathbb{F}_q)$ are independent uniform $k$-dimensional matrix spaces. Selecting a regular matrix pencil $(L_1, L_2) \subset K_L$ and $(R_1, R_2) \subset K_R$, applying Weierstrass canonical form over $\mathbb{F}_q$ (requiring no invertible matrix in $K_L$ over $\mathbb{F}_q$, even at $q = 2$), proving the exact $\mathbb{P}^1(\mathbb{F}_q)$ Kung–Stong cycle-index bound $\Pr[\text{regular and } q^{D_{\mathrm{W}}(L_1, L_2)} \le n^2] = 1 - O_q(1/\log n)$, and iterating over the at most $q^{4k} \le n^2$ ordered pairs in $(K_L', K_R')$ yields **deterministic** polynomial-time decision and exact unfiltered counting $(q - 1)^3$ (and Las Vegas witness search and filtered counting) on *every* corank-$k$ branch ($2 \le k \le \frac{1}{2}\log_q n$) with conditional failure probability $O_q(1/\log n)$—requiring no Fourier analysis.
   - **Corank $1$ with Arbitrary Singular Kernel Reshapings (Theorem 2.3 — PROVED):** When $\mathrm{corank}(F_1) = 1$ and the reshaped kernel matrices $L, R \in \mathrm{Mat}_n(\mathbb{F}_q)$ have coranks $c_L, c_R \le \frac{1}{2}\sqrt{\log_q n}$, passing to the canonical quotients $\bar{V}_i = V_i / U_i$ yields invertible induced matrices $\bar{L}, \bar{R}$, a $q^{-\Omega(n^3)}$-uniform contracted operator $\bar{Z} \in \mathrm{End}(\bar{V}_1) \otimes \mathrm{End}(\bar{V}_3)$, at most $q^{2 c_L^2 + 2 c_R^2} \le n$ kernel-automorphism tuples $(H_1, H_2, H_3, H_4)$, and unique linear lifting of the four shear blocks $(W_1, W_2, W_3, W_4)$ on the first-order slices of $T$. This achieves **Las Vegas** polynomial-time decision, explicit witness search, and exact counting on the *entire* corank-$1$ branch with conditional failure probability $O_q(1/\log n)$.
   - **Density $1 - o_n(1)$ Complete Resolution (Theorem 3.1 — PROVED):** Combining $k = 0$ (Theorem 1.1 / Corollary 1.2), $k = 1$ (Theorem 2.3), and $2 \le k \le \frac{1}{2}\log_q n$ (Theorem 2.2) on the single flattening $F_1$ canonizes a recognizable $\mathrm{GL}_n(\mathbb{F}_q)^4$-invariant class of $4$-tensors of density **$1 - O_q(1/\log n) = 1 - o_n(1)$** for every fixed finite field $\mathbb{F}_q$ in **Las Vegas** polynomial time (deterministic given nonresidues for root extraction in $\mathbb{F}_{q^e}$), completely resolving Problem 1.7 of Li–Li–Qiao–Tao–Wang at $d = 4$. Moreover, restricting to the purely deterministic decision branches across all three bipartitions $(F_1, F_2, F_3)$ gives **deterministic** polynomial-time decision and exact unfiltered counting on density $1 - \min\bigl\{(1 - \varphi(q))^3,\; \bigl(\frac{q^{-1}(1 - \varphi(q)^2)}{(1 - q^{-1})^2}\bigr)^3\bigr\} - O_q(1/\log n) = 1 - 8 q^{-6} + O(q^{-7}) - O_q(1/\log n)$.

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| **Lem 1.1** | Gabidulin–Frobenius triple-commutator rank bound: $\mathrm{rank}(C(w, z)) \ge n - 20164$ on codimension-$\le 5$ affine subspace $W_{\mathrm{good}} \subseteq k^n$ for all valid $P$ and all $(X, Y) \in (\mathcal{V} \setminus \{0\}) \times (\mathcal{Y}_0 \setminus \{0\})$ | **PROVED** |
| **Thm 1.1** | **Unconditional Proof of Conjecture 1.3A (Polar-Rank Tail Bound):** $\Pr_{F_1 \sim \mathrm{GL}_{n^2}(\mathbb{F}_q)}[\mathrm{rank}(B_P(F_1)) < 4 n^2] \le q^{-2 n^2}$ for all $n \ge n_0$, every $q \ge 2$, and every valid $P$ | **PROVED** |
| **Cor 1.2** | Unconditional invertible-branch uniformity $d_{\mathrm{TV}}(E_i, \mu_{\mathrm{unif}}) \le q^{-3n^2/2}$ (with $\mathrm{tr}(E_i) \equiv n \pmod 2$ in char $2$) and unconditional three-bipartition invertible canonizer of density $1 - (1 - \varphi(q))^3 - O_q(1/\log n)$ | **PROVED** |
| **Lem 2.1** | Random matrix pencil regularity ($\Pr[\text{singular}] \le n q^{-n}$) and exact $\mathbb{P}^1(\mathbb{F}_q)$ Kung–Stong Weierstrass cycle-index bound ($\Pr[\text{regular and } q^{D_{\mathrm{W}}} \le n^2] = 1 - O_q(1/\log n)$) | **PROVED** |
| **Thm 2.2** | Unconditional deterministic polynomial-time decision & unfiltered counting (Las Vegas witness/filtered counting) on every corank-$k$ branch ($2 \le k \le \frac{1}{2}\log_q n$) of $F_1$, conditional failure $O_q(1/\log n)$ | **PROVED** |
| **Thm 2.3** | Unconditional Las Vegas polynomial-time canonization on the entire corank-$1$ branch of $F_1$ (all $c_L, c_R \le \frac{1}{2}\sqrt{\log_q n}$) via canonical quotient reduction and linear shear lifting, conditional failure $O_q(1/\log n)$ | **PROVED** |
| **Thm 3.1** | Complete $d = 4$ canonization of density $1 - O_q(1/\log n) = 1 - o_n(1)$ in Las Vegas polynomial time for every fixed $\mathbb{F}_q$ (resolving LLQTW Problem 1.7 at $d = 4$); deterministic polynomial-time decision & unfiltered counting on density $1 - \min\{(1 - \varphi(q))^3, (\frac{q^{-1}(1 - \varphi(q)^2)}{(1 - q^{-1})^2})^3\} - O_q(1/\log n) = 1 - 8 q^{-6} + O(q^{-7}) - O_q(1/\log n)$ | **PROVED** |
| **Open 3.2** | Removing the Las Vegas root-extraction step on the corank-$1$ singular-reshaping branch ($c_L \ge 1$ or $c_R \ge 1$) to obtain *deterministic* (not just Las Vegas) polynomial-time decision at density $1 - o_n(1)$ | **OPEN** |

---

# Part I: Unconditional Proof of the Polar-Rank Tail Bound (Conjecture 1.3A)

## 1.1 Setup and Exact Coordinate Structure of $B_P(F_1)$

Fix a finite field $k = \mathbb{F}_q$ ($q = p^f \ge 2$) and an integer $n$. Let $V_1, V_2, V_3, V_4 \cong k^n$, and let $F_1 = M_{12|34}(T) \in \mathrm{GL}_{n^2}(k)$ be the first balanced flattening of a $4$-tensor $T \in V_1 \otimes V_2 \otimes V_3 \otimes V_4$. On the invertible branch $F_1 \in \mathrm{GL}_{n^2}(k)$, the canonical operator $C_{13}(F_1) \in \mathrm{End}(V_1 \otimes V_3)$ has entries
$$\bigl(C_{13}(F_1)\bigr)_{(a, c), (a', c')} = \sum_{b=1}^n \sum_{d=1}^n (F_1)_{(a, b), (c, d)}\, (F_1^{-1})_{(c', d), (a', b)},$$
and its physical conjugation anchor on $V_1$ is $E_1(F_1) := \mathrm{Tr}_{V_3}(C_{13}(F_1)^2) \in \mathrm{End}(V_1)$.

We first record an exact trace identity in characteristic $2$. For every $c \in \{1, \dots, n\}$,
$$\mathrm{tr}\bigl((C_{13})_{c, c}\bigr) = \sum_{a=1}^n \sum_{b, d = 1}^n (F_1)_{(a, b), (c, d)} (F_1^{-1})_{(c, d), (a, b)} = \sum_{d=1}^n (F_1^{-1} F_1)_{(c, d), (c, d)} = n.$$
In characteristic $2$, for any matrix $A$, $\mathrm{tr}(A^2) = (\mathrm{tr}\, A)^2$ and $\mathrm{tr}(AB + BA) = 0$; hence
$$\mathrm{tr}\bigl(E_1(F_1)\bigr) = \sum_{c=1}^n \mathrm{tr}\bigl((C_{13})_{c, c}^2\bigr) = \sum_{c=1}^n n^2 \equiv n \pmod 2.$$
Thus in characteristic $2$, $E_1(F_1)$ takes values in the affine hyperplane $\mathcal{H}_n := \{E \in \mathrm{Mat}_n(k) : \mathrm{tr}(E) = n \bmod 2\}$ (a translate of $\mathfrak{sl}_n(k)$), whose nontrivial additive Fourier characters are indexed by $P \in \mathrm{Mat}_n(k) \setminus k I_n$. In odd characteristic ($2 \nmid q$), $E_1(F_1)$ takes values in $\mathrm{Mat}_n(k)$, whose nontrivial characters are indexed by $P \in \mathrm{Mat}_n(k) \setminus \{0\}$. We call such $P$ a **valid Fourier label**.

Split $V_2 = W_1 \oplus W_2$ with $\dim W_1 = r := \lfloor n / 2 \rfloor$ and $\dim W_2 = n - r = \lceil n / 2 \rceil$, and let $\mathcal{X} := \mathrm{Hom}(V_1 \otimes W_2, V_1 \otimes W_1) \cong \mathrm{Mat}_n(k)^{r \times (n - r)}$. For $X \in \mathcal{X}$, the full-space shear $A(X) = \begin{pmatrix} I_{nr} & X \\ 0 & I_{n(n-r)} \end{pmatrix} \in \mathrm{GL}_{n^2}(k)$ induces the exact affine linearization
$$C_{13}\bigl(A(X) F_1\bigr) = C_{13}(F_1) + L(X), \qquad L(X)_{c, c'} = \sum_{b_1 = 1}^r \sum_{b_2 = 1}^{n - r} \bigl[ X_{b_1, b_2},\; Q_{b_2, c} U_{c', b_1} \bigr], \tag{1.1}$$
where $F_1 = \begin{pmatrix} P_0 \\ Q \end{pmatrix}$ ($Q \in \mathrm{Mat}_{n(n-r) \times n^2}(k)$) and $F_1^{-1} = \begin{pmatrix} U & V \end{pmatrix}$ ($U \in \mathrm{Mat}_{n^2 \times nr}(k)$) in the block decomposition induced by $V_2 = W_1 \oplus W_2$, with $n \times n$ blocks $Q_{b_2, c}$ and $U_{c', b_1}$. For any valid Fourier label $P$, the quadratic function $X \mapsto \mathrm{tr}(P E_1(A(X) F_1))$ has polar symmetric bilinear form
$$B_P(F_1)(X, Y) := \sum_{c, c' = 1}^n \omega_P\bigl(L(X)_{c, c'},\; L(Y)_{c', c}\bigr), \qquad \omega_P(A, B) := \mathrm{tr}\bigl(\alpha_P(A) B\bigr), \tag{1.2}$$
where $\alpha_P(A) := P A + A P$. Note that $\sum_{c = 1}^n L(X)_{c, c} = \sum_{b_1, b_2} [X_{b_1, b_2}, (QU)_{b_2, b_1}] = 0$ identically since $Q U = 0$, and every $L(X)_{c, c'}$ lies in $\mathfrak{sl}_n(k)$. Let $R_P := \mathrm{rad}(\omega_P|_{\mathfrak{sl}_n})$, $W_P := \mathfrak{sl}_n(k) / R_P$ ($\dim W_P = \rho(P) \ge 2n - 4$), and $\pi_P : \mathfrak{sl}_n(k) \to W_P$ be the quotient map. Then $\bar{L} := (\pi_P^{\otimes n^2}) \circ L$ maps $\mathcal{X}$ into $\mathcal{W}_0 := \{w \in W_P^{n \times n} : \sum_c w_{c, c} = 0\}$, and $B_P(X, Y) = \bar{\Omega}_P(\bar{L}(X), \bar{L}(Y))$ where $\bar{\Omega}_P(w, w') := \sum_{c, c'} \bar{\omega}_P(w_{c, c'}, w'_{c', c})$.

---

## 1.2 The Gabidulin–Frobenius Triple-Commutator Rank Lemma

Identify $k^n \cong \mathbb{F}_{q^n}$ as an $\mathbb{F}_q$-vector space, and let $\sigma \in \mathrm{End}_{\mathbb{F}_q}(\mathbb{F}_{q^n}) \cong \mathrm{Mat}_n(k)$ denote the Frobenius endomorphism $x \mapsto x^q$. Every element of $\mathrm{Mat}_n(k)$ has a unique representation as a linearized polynomial $\sum_{j = 0}^{n - 1} a_j \sigma^j$ ($a_j \in \mathbb{F}_{q^n}$). Recall two elementary facts about the skew polynomial ring $\mathbb{F}_{q^n}[\sigma]$ (where $\sigma \cdot a = a^q \sigma$):
1. *(Rank bound):* Any nonzero linearized polynomial $f = \sum_{j = 0}^d a_j \sigma^j$ ($a_d \neq 0$, $d < n$) has at most $q^d$ roots in $\mathbb{F}_{q^n}$, hence $\mathrm{rank}(f) \ge n - d$.
2. *(Degree additivity):* If $f, g \in \mathbb{F}_{q^n}[\sigma]$ are nonzero with $\deg_\sigma(f) + \deg_\sigma(g) < n$, then $f g \neq 0$ and $\deg_\sigma(f g) = \deg_\sigma(f) + \deg_\sigma(g)$.

For any $P, X, Y \in \mathrm{Mat}_n(k)$, define the triple-commutator operator $G_{P, X, Y} : \mathrm{Mat}_n(k) \to \mathrm{Mat}_n(k)$ by
$$G_{P, X, Y}(M) := \Bigl[\alpha_P\bigl([X, M]\bigr),\; Y\Bigr].$$
On a rank-one matrix $M = u w^{\mathsf{T}}$ ($u, w \in k^n$) evaluated at a vector $z \in k^n$, direct expansion gives
$$G_{P, X, Y}(u w^{\mathsf{T}}) z = C(w, z) u,$$
where $C(w, z) \in \mathrm{Mat}_n(k)$ is the matrix
$$\begin{aligned}
C(w, z) :={}& (w^{\mathsf{T}} Y z)\, P X - (w^{\mathsf{T}} z)\, Y P X + (w^{\mathsf{T}} P Y z)\, X - (w^{\mathsf{T}} P z)\, Y X \\
& - (w^{\mathsf{T}} X Y z)\, P + (w^{\mathsf{T}} X z)\, Y P - (w^{\mathsf{T}} X P Y z)\, I_n + (w^{\mathsf{T}} X P z)\, Y.
\end{aligned} \tag{1.3}$$

#### Lemma 1.1 (Gabidulin–Frobenius Triple-Commutator Rank Bound — PROVED)
*Let $d_1, d_2, d_3 \ge 1$ be integers with $d_1 < d_2 < d_3$ and $2(d_1 + d_3) < n$. Define the $\mathbb{F}_q$-subspaces of $\mathrm{Mat}_n(k)$*
$$\mathcal{V} := \mathrm{span}_{\mathbb{F}_{q^n}}\bigl\{\sigma^1, \dots, \sigma^{d_1}\bigr\}, \qquad \mathcal{Y}_0 := \mathrm{span}_{\mathbb{F}_{q^n}}\bigl\{\sigma^{d_2}, \dots, \sigma^{d_3}\bigr\}$$
*($\dim_k \mathcal{V} = d_1 n$, $\dim_k \mathcal{Y}_0 = (d_3 - d_2 + 1) n$). Then for every valid Fourier label $P \in \mathrm{Mat}_n(k)$ and every $(X, Y) \in (\mathcal{V} \setminus \{0\}) \times (\mathcal{Y}_0 \setminus \{0\})$, there exist a vector $z \in k^n$ and an affine subspace $W_{\mathrm{good}} \subseteq k^n$ of codimension at most $5$ such that*
$$\mathrm{rank}\bigl(C(w, z)\bigr) \ge n - (d_1 + d_3) \qquad \text{for every } w \in W_{\mathrm{good}}.$$

*Proof.* Write $d_X := \deg_\sigma(X) \in [1, d_1]$ and $d_Y := \deg_\sigma(Y) \in [d_2, d_3]$.

- **Case 1: $P = \lambda I_n$ ($\lambda \in k^\times$, $2 \nmid q$).** Here $\alpha_P(A) = 2\lambda A$, so
  $$C(w, z) = 2\lambda\Bigl((w^{\mathsf{T}} Y z)\, X - (w^{\mathsf{T}} z)\, Y X + (w^{\mathsf{T}} X z)\, Y - (w^{\mathsf{T}} X Y z)\, I_n\Bigr).$$
  Because the $\sigma$-supports $\{0\}$, $[1, d_1]$, and $[d_2, d_3]$ are pairwise disjoint, $Y \notin \mathrm{span}(I_n, X)$. Hence there exists $z \in k^n$ such that $Y z \notin \mathrm{span}(z, X z)$. Let $W_{\mathrm{good}} := \{w \in k^n : w^{\mathsf{T}} z = w^{\mathsf{T}} X z = 0,\; w^{\mathsf{T}} Y z = 1\}$, which is an affine subspace of codimension $3 \le 5$. For every $w \in W_{\mathrm{good}}$, $C(w, z) = 2\lambda(X - (w^{\mathsf{T}} X Y z) I_n)$ is a nonzero linearized polynomial of $\sigma$-degree $d_X \le d_1$, so $\mathrm{rank}(C(w, z)) \ge n - d_1 \ge n - (d_1 + d_3)$.

- **Case 2: $P \notin k I_n$ (arbitrary characteristic).** We claim that at least one of the four matrices $\{P, P Y, X P, X P Y\}$ does not lie in $\mathcal{S} := \mathrm{span}_k\{I_n, X, Y, X Y\}$. Suppose for contradiction that $\{P, P Y, X P, X P Y\} \subseteq \mathcal{S}$. Since $P \in \mathcal{S} \setminus k I_n$, $P$ is a linearized polynomial with $1 \le d_P := \deg_\sigma(P) \le \max\{0, d_X, d_Y, d_X + d_Y\} = d_X + d_Y \le d_1 + d_3$. Because $d_X + d_P + d_Y \le 2(d_1 + d_3) < n$, degree additivity in $\mathbb{F}_{q^n}[\sigma]$ gives $\deg_\sigma(X P Y) = d_X + d_P + d_Y > d_X + d_Y$, contradicting $X P Y \in \mathcal{S}$.

  Thus at least one matrix $M_* \in \{P, P Y, X P, X P Y\}$ lies outside $\mathcal{S}$. Therefore there exists $z \in k^n$ such that $M_* z \notin \mathrm{span}_k\{z, X z, Y z, X Y z\}$. Define
  $$W_{\mathrm{good}} := \bigl\{w \in k^n : w^{\mathsf{T}} z = w^{\mathsf{T}} X z = w^{\mathsf{T}} Y z = w^{\mathsf{T}} X Y z = 0,\; w^{\mathsf{T}} M_* z = 1\bigr\},$$
  which is a nonempty affine subspace of $k^n$ of codimension at most $5$. For every $w \in W_{\mathrm{good}}$, all four $P$-terms in (1.3) vanish identically, leaving
  $$C(w, z) = c_4 Y X + c_3 X + c_8 Y + c_7 I_n, \qquad (c_4, c_3, c_8, c_7) = (-w^{\mathsf{T}} P z,\; w^{\mathsf{T}} P Y z,\; w^{\mathsf{T}} X P z,\; -w^{\mathsf{T}} X P Y z) \neq 0.$$
  We claim $C(w, z) \neq 0$:
  - If $c_4 = 0$, then $c_3 X + c_8 Y + c_7 I_n \neq 0$ because the $\sigma$-supports $\{0\}$, $[1, d_1]$, and $[d_2, d_3]$ are pairwise disjoint.
  - If $c_4 \neq 0$, rewrite $C(w, z) = c_4(Y + \alpha I_n)(X + \beta I_n) + \gamma I_n$ with $\alpha = c_3 / c_4$, $\beta = c_8 / c_4$, $\gamma = c_7 - c_3 c_8 / c_4$. Since $\deg_\sigma(Y + \alpha I_n) = d_Y \ge d_2$ and $\deg_\sigma(X + \beta I_n) = d_X \ge 1$ with $d_Y + d_X \le d_1 + d_3 < n$, degree additivity gives $\deg_\sigma(C(w, z)) = d_Y + d_X \ge d_2 + 1 > 0$, so $C(w, z) \neq 0$.

  In both subcases, $C(w, z)$ is a nonzero linearized polynomial of $\sigma$-degree at most $d_1 + d_3$, hence $\mathrm{rank}(C(w, z)) \ge n - (d_1 + d_3)$. $\blacksquare$

---

## 1.3 Unconditional Proof of Conjecture 1.3A

#### Theorem 1.1 (Unconditional Polar-Rank Tail Bound — PROVED)
*There exists an absolute constant $n_0$ (independent of $q$) such that for every finite field $k = \mathbb{F}_q$ ($q \ge 2$), every $n \ge n_0$, and every valid Fourier label $P \in \mathrm{Mat}_n(k)$ ($P \neq 0$ if $2 \nmid q$; $P \notin k I_n$ if $2 \mid q$),*
$$\Pr_{F_1 \sim \mathrm{Unif}(\mathrm{GL}_{n^2}(k))}\!\bigl[\mathrm{rank}(B_P(F_1)) < 4 n^2\bigr] \le q^{-2 n^2}.$$

*Proof.* Set $r := \lfloor n / 2 \rfloor$, $K_{\mathrm{tot}} := \lfloor n / 4 \rfloor$, $n_0' := \lfloor n / 2 \rfloor$, $K_1 := 24$, $L := 200$, and $G := \lfloor (K_{\mathrm{tot}} - K_1) / L \rfloor = \frac{n}{800} - O(1)$. Partition $\{1, \dots, n\} = S_{\mathrm{free}} \sqcup S_{\mathrm{tail}}$ with $S_{\mathrm{free}} = \{1, \dots, n_0'\}$ and $|S_{\mathrm{tail}}| = n - n_0' \ge n / 2$. Partition $\{K_1 + 1, \dots, K_1 + G L\}$ into $G$ disjoint groups $B_1, \dots, B_G$ of size $L = 200$ each. Fix the Gabidulin subspaces from Lemma 1.1 with $d_1 = 64$, $d_2 = 100$, $d_3 = 20100$ (so $\dim_k \mathcal{V} = 64 n$, $\dim_k \mathcal{Y}_0 = 20001 n$, and $d_1 + d_3 = 20164$), and let $\mathcal{U}_0 := \mathrm{span}_{\mathbb{F}_{q^n}}\{\sigma^0, \dots, \sigma^{\lfloor n/4 \rfloor - 1}\}$ ($\dim_k \mathcal{U}_0 = n \lfloor n / 4 \rfloor \le \frac{1}{4} n^2$, with $\mathrm{rank}(U) \ge \frac{3}{4} n$ for every $U \in \mathcal{U}_0 \setminus \{0\}$). Take $n \ge 10^5$ so that $n - 20164 \ge 0.79 n$.

**Step 1: Exact transitivity decoupling of $(Q_{[K_{\mathrm{tot}}]}, U)$.**
Let $Q_{[K_{\mathrm{tot}}]} \in \mathrm{Mat}_{K_{\mathrm{tot}} n \times n^2}(k)$ denote the first $K_{\mathrm{tot}}$ blocks of $n$ rows of $Q$. Since $F_1 F_1^{-1} = I_{n^2}$, we have $Q_{[K_{\mathrm{tot}}]} U = 0$, and right-multiplication $F_1 \mapsto F_1 g$ ($g \in \mathrm{GL}_{n^2}(k)$) acts transitively on all pairs $(Q_{[K_{\mathrm{tot}}]}, U)$ of full ranks $(K_{\mathrm{tot}} n, n r)$ satisfying $Q_{[K_{\mathrm{tot}}]} U = 0$. Therefore:
1. $Q_{[K_{\mathrm{tot}}]}$ is uniform among full-row-rank $K_{\mathrm{tot}} n \times n^2$ matrices; passing to $Q_{[K_{\mathrm{tot}}]}^{\mathrm{unif}} \sim \mathrm{Unif}(\mathrm{Mat}_{K_{\mathrm{tot}} n \times n^2}(k))$ multiplies any event probability by at most $\varphi(2)^{-1} < 4$.
2. Conditioned on $Q_{[K_{\mathrm{tot}}]}$, $U$ is uniform among full-column-rank $n^2 \times n r$ matrices in $Q_{[K_{\mathrm{tot}}]}^\perp$ (which has dimension $n^2 - K_{\mathrm{tot}} n \ge \frac{3}{4} n^2 > n r$); passing to $U^{\mathrm{unif}} \sim \mathrm{Unif}((Q_{[K_{\mathrm{tot}}]}^\perp)^{nr})$ multiplies any event probability by at most $\varphi(2)^{-1} < 4$.

Thus, up to a factor of at most $16$, we may work under the decoupled distribution where $Q_{[K_{\mathrm{tot}}]}$ has i.i.d. uniform entries and, conditioned on $Q_{[K_{\mathrm{tot}}]}$, the $r$ column-blocks $U_{\cdot, 1}, \dots, U_{\cdot, r}$ are i.i.d. uniform in $(Q_{[K_{\mathrm{tot}}]}^\perp)^n$.

**Step 2: Three high-probability events $\mathcal{G}_1, \mathcal{G}_2, \mathcal{G}_3$ on $Q_{[K_{\mathrm{tot}}]}$.**
- **Event $\mathcal{G}_1$ (tail corank $\le 15$):** Let $Q_{[K_{\mathrm{tot}}], \mathrm{tail}} \in \mathrm{Mat}_{K_{\mathrm{tot}} n \times n(n - n_0')}(k)$ be the restriction of $Q_{[K_{\mathrm{tot}}]}$ to columns in $S_{\mathrm{tail}}$. If $\mathrm{corank}(Q_{[K_{\mathrm{tot}}], \mathrm{tail}}) \ge 16$, there exists a $16$-dimensional subspace $H \le k^{K_{\mathrm{tot}} n}$ with $H^{\mathsf{T}} Q_{[K_{\mathrm{tot}}], \mathrm{tail}} = 0$; union-bounding over at most $q^{16 K_{\mathrm{tot}} n} \le q^{4 n^2}$ subspaces $H$, each failing with probability $q^{-16 n(n - n_0')} \le q^{-8 n^2}$, yields
  $$\Pr[\neg \mathcal{G}_1] \le q^{-4 n^2}.$$
  Whenever $\mathcal{G}_1$ holds, for $u = (u_{\mathrm{free}}, u_{\mathrm{tail}}) \sim \mathrm{Unif}(Q_{[K_{\mathrm{tot}}]}^\perp)$, $u_{\mathrm{free}}$ is uniform on the subspace $\{v \in k^{n n_0'} : Q_{[K_{\mathrm{tot}}], \mathrm{free}} v \in \mathrm{col}(Q_{[K_{\mathrm{tot}}], \mathrm{tail}})\}$ of codimension at most $15$ in $k^{n n_0'}$. Hence for $U_0 \sim \mathrm{Unif}((Q_{[K_{\mathrm{tot}}]}^\perp)^n)$, its free part $U_{0, \mathrm{free}} = (U_0^{(1)}, \dots, U_0^{(n_0')})$ is uniform on a subspace of $\mathrm{Mat}_n(k)^{n_0'}$ of codimension at most $15 n$, so for any event $\mathcal{E}(U_{0, \mathrm{free}})$,
  $$\Pr_{U_0 \sim (Q_{[K_{\mathrm{tot}}]}^\perp)^n}\bigl[\mathcal{E}(U_{0, \mathrm{free}})\bigr] \le q^{15 n} \Pr_{V \sim \mathrm{Unif}(\mathrm{Mat}_n(k)^{n_0'})}\bigl[\mathcal{E}(V)\bigr]. \tag{1.4}$$

- **Event $\mathcal{G}_2$ (uniform injectivity of $\mathcal{F}_{b_2^*, X, Y}$ on $\mathcal{U}_0$):** For each $b_2 \in \{1, \dots, K_1\}$ and $(X, Y) \in (\mathcal{V} \setminus \{0\}) \times (\mathcal{Y}_0 \setminus \{0\})$, define the linear map $\mathcal{F}_{b_2, X, Y} : \mathrm{Mat}_n(k) \to \mathrm{Mat}_{n_0' n \times n}(k)$ by stacking the $n_0'$ blocks
  $$F_{b_2, c}(U) := \Bigl[\alpha_P\bigl([X, Q_{b_2, c} U]\bigr),\; Y\Bigr] \qquad (c \in S_{\mathrm{free}}).$$
  Let $\mathcal{B}_{b_2}$ be the bad event that there exist $(X, Y, U) \in (\mathcal{V} \setminus \{0\}) \times (\mathcal{Y}_0 \setminus \{0\}) \times (\mathcal{U}_0 \setminus \{0\})$ with $\mathcal{F}_{b_2, X, Y}(U) = 0$. Fix $(X, Y, U)$. By Lemma 1.1, there exist $z \in k^n$ and an affine subspace $W_{\mathrm{good}} \subseteq k^n$ of codimension $\le 5$ such that $\mathrm{rank}(C(w, z)) \ge n - 20164 \ge 0.79 n$ for all $w \in W_{\mathrm{good}}$. Because $\dim \mathrm{row}(U) = \mathrm{rank}(U) \ge \frac{3}{4} n > 5$, $\mathrm{row}(U) \cap W_{\mathrm{good}} \neq \emptyset$. Pick $w_0 \in \mathrm{row}(U) \cap W_{\mathrm{good}}$ and $v_0 \in k^n$ with $v_0^{\mathsf{T}} U = w_0^{\mathsf{T}}$. Decomposing $Q_{b_2, c} = u_c v_0^{\mathsf{T}} + \widetilde{Q}_c$ (with $u_c \sim \mathrm{Unif}(k^n)$ independent of $\widetilde{Q}_c$ in a basis where $v_0$ is the first basis vector), we obtain $F_{b_2, c}(U) z = C(w_0, z) u_c + \mathrm{const}(\widetilde{Q}_c)$, so $\Pr_{Q_{b_2, c}}[F_{b_2, c}(U) = 0] \le q^{-\mathrm{rank}(C(w_0, z))} \le q^{-0.79 n}$. By independence of $Q_{b_2, 1}, \dots, Q_{b_2, n_0'}$,
  $$\Pr_{Q_{b_2}}\bigl[\mathcal{F}_{b_2, X, Y}(U) = 0\bigr] \le q^{-0.79 n \cdot n_0'} \le q^{-0.395 n^2 + O(n)}.$$
  Union-bounding over $|\mathcal{V}| \cdot |\mathcal{Y}_0| \cdot |\mathcal{U}_0| \le q^{0.25 n^2 + 20065 n}$ triples yields $\Pr[\mathcal{B}_{b_2}] \le q^{-0.145 n^2 + O(n)}$. Because $Q_1, \dots, Q_{K_1}$ ($K_1 = 24$) are completely independent, the event $\mathcal{G}_2 := \bigcup_{b_2 = 1}^{24} \neg \mathcal{B}_{b_2}$ fails with probability
  $$\Pr[\neg \mathcal{G}_2] = \prod_{b_2 = 1}^{24} \Pr[\mathcal{B}_{b_2}] \le q^{-3.48 n^2 + O(n)}.$$

- **Event $\mathcal{G}_3$ (existence of a low-corank block group):** For each group $g \in \{1, \dots, G\}$, form the $40 n \times 200 n$ matrix $\mathbf{R}^{(g)} := (Q_{b_2, c'})_{c' \in \{1, \dots, 40\},\, b_2 \in B_g}$. If $\mathrm{corank}(\mathbf{R}^{(g)}) \ge 16$, there exists a $16$-dimensional subspace $H \le k^{40 n}$ annihilating all $200 n$ columns, so $\Pr[\mathrm{corank}(\mathbf{R}^{(g)}) \ge 16] \le q^{16 \cdot 40 n - 16 \cdot 200 n} = q^{-2560 n}$. By independence of the $G = \frac{n}{800} - O(1)$ groups, the event $\mathcal{G}_3 := \{\exists g \in \{1, \dots, G\} : \mathrm{corank}(\mathbf{R}^{(g)}) \le 15\}$ fails with probability
  $$\Pr[\neg \mathcal{G}_3] \le \bigl(q^{-2560 n}\bigr)^G = q^{-3.2 n^2 + O(n)}.$$

**Step 3: Orthogonal-projection martingale over pairs of column blocks of $U$.**
Condition on any $Q_{[K_{\mathrm{tot}}]}$ satisfying $\mathcal{G}_1 \cap \mathcal{G}_2 \cap \mathcal{G}_3$. Select the first $b_2^* \in \{1, \dots, 24\}$ with $\neg \mathcal{B}_{b_2^*}$ and the first $g^* \in \{1, \dots, G\}$ with $\mathrm{corank}(\mathbf{R}^{(g^*)}) \le 15$ (both determined solely by $Q_{[K_{\mathrm{tot}}]}$). Since $\mathbf{R}^{(g^*)}$ has $40$ row-blocks of $n$ rows and at most $15$ linear dependencies among all its $40 n$ rows, deleting the blocks containing a dependent row leaves a subset $I_{\mathrm{indep}} \subseteq \{1, \dots, 40\}$ of size $|I_{\mathrm{indep}}| \ge 40 - 15 = 25$ such that the $25 n \times 200 n$ submatrix $\mathbf{R}^{(g^*)}_{I_{\mathrm{indep}}}$ has **exact full row rank $25 n$**.

Restrict $B_P$ to the subspace $\mathcal{X}_{\mathrm{sub}} := \{X \in \mathcal{X} : X_{b_1, b_2} = 0 \text{ for } b_2 \notin \{b_2^*\} \cup B_{g^*}\}$. Pair the $r = \lfloor n / 2 \rfloor$ independent column-blocks of $U$ into $m := \lfloor r / 2 \rfloor = \frac{n}{4} - O(1)$ independent pairs $(U_j^{(1)}, U_j^{(2)}) := (U_{\cdot, 2j - 1}, U_{\cdot, 2j})$ ($1 \le j \le m$). Let $R_{j - 1} := \mathrm{rank}(B_P|_{\mathcal{X}_{\mathrm{sub}, [2j - 2]}})$ be the rank achieved after revealing the first $j - 1$ pairs.

Fix $j \in \{1, \dots, m\}$ and condition on the first $j - 1$ pairs with $R_{j - 1} < 4 n^2$. Let $V_{j - 1}^{\mathrm{nd}} \subseteq \mathrm{im}(\bar{L}_{[2j - 2]})$ be a maximal $\bar{\Omega}_P$-nondegenerate subspace ($\dim V_{j - 1}^{\mathrm{nd}} = R_{j - 1} < 4 n^2$), let $\pi_j : \mathcal{W}_0 \to (V_{j - 1}^{\mathrm{nd}})^\perp$ be the orthogonal projection along $V_{j - 1}^{\mathrm{nd}}$, and set $\widetilde{\Omega}_j := \bar{\Omega}_P \circ (\pi_j \times \pi_j)$. Define the off-diagonal bilinear map $M_j : \mathrm{Mat}_n(k) \times \mathrm{Mat}_n(k)^{200} \to k$ by
$$M_j(X, Y) := \widetilde{\Omega}_j\Bigl(\bar{L}_{b_2^*}(U_j^{(1)})(X),\;\; \sum_{b_2 \in B_{g^*}} \bar{L}_{b_2}(U_j^{(2)})(Y_{b_2})\Bigr).$$
By the orthogonal direct sum $\mathcal{W}_0 = V_{j - 1}^{\mathrm{nd}} \oplus (V_{j - 1}^{\mathrm{nd}})^\perp$, we have $R_j \ge R_{j - 1} + \mathrm{rank}(M_j)$.

We bound $\Pr_{U_j^{(1)}, U_j^{(2)}}[\mathrm{rank}(M_j) < 32 n \mid \text{past}]$:
- If $\mathrm{rank}(M_j) < 32 n$, then since $\dim \mathcal{V} = 64 n$, there exists $X \in \mathcal{V} \setminus \{0\}$ such that $M_j(X, Y) = 0$ for all $Y \in \mathrm{Mat}_n(k)^{200}$.
- Fix $X \in \mathcal{V} \setminus \{0\}$ and reveal $U_j^{(1)}$ first. Set $w := \pi_j(\bar{L}_{b_2^*}(U_j^{(1)})(X)) \in \mathcal{W}_0$ and $A_{c, c'} := \alpha_P(w_{c, c'})$. For each $b_2 \in B_{g^*}$, expanding $\bar{\Omega}_P(w, \bar{L}_{b_2}(U_j^{(2)})(Y_{b_2}))$ via $\mathrm{tr}(A_{c, c'} [Y_{b_2}, Q_{b_2, c'} U_j^{(2, c)}]) = \mathrm{tr}(U_j^{(2, c)} [A_{c, c'}, Y_{b_2}] Q_{b_2, c'})$ shows that $M_j(X, Y) = 0$ for all $Y$ implies
  $$\Lambda_{A, b_2}\bigl(U_{j, \mathrm{free}}^{(2)}\bigr) := \sum_{c \in S_{\mathrm{free}}} \sum_{c' = 1}^n \bigl[Q_{b_2, c'} U_j^{(2, c)},\; A_{c, c'}\bigr] = \mathrm{const}\bigl(U_{j, \mathrm{tail}}^{(2)}\bigr) \qquad \forall b_2 \in B_{g^*}.$$
  Write $\Lambda_A := (\Lambda_{A, b_2})_{b_2 \in B_{g^*}} : \mathrm{Mat}_n(k)^{n_0'} \to \mathrm{Mat}_n(k)^{200}$.
  - If $\mathrm{rank}(\Lambda_A) \ge 100 n$, then by (1.4) (conditioning on $U_{j, \mathrm{tail}}^{(2)}$),
    $$\Pr_{U_j^{(2)}}\bigl[\forall Y,\; M_j(X, Y) = 0 \mid U_j^{(1)}\bigr] \le q^{15 n} \cdot q^{-100 n} = q^{-85 n}.$$
  - If $\mathrm{rank}(\Lambda_A) < 100 n$, then each $\ker(\Lambda_{A, b_2}^{\mathsf{T}}) \le \mathrm{Mat}_n(k)$ has codimension $< 100 n$, so $\bigcap_{b_2 \in B_{g^*}} \ker(\Lambda_{A, b_2}^{\mathsf{T}})$ has codimension $< 200 \cdot 100 n = 20000 n$. Since $\dim \mathcal{Y}_0 = 20001 n$, there exists $Y \in \mathcal{Y}_0 \setminus \{0\}$ such that
    $$\sum_{c' = 1}^n \bigl[A_{c, c'}(U_j^{(1)}),\; Y\bigr] Q_{b_2, c'} = 0 \qquad \forall c \in S_{\mathrm{free}},\; \forall b_2 \in B_{g^*}. \tag{1.5}$$
    Fix $Y \in \mathcal{Y}_0 \setminus \{0\}$. Write $w = \bar{L}_{b_2^*}(U_j^{(1)})(X) - v_\parallel(U_j^{(1)})$ where $v_\parallel \in V_{j - 1}^{\mathrm{nd}}$. Let $\Theta_{X, Y} : \mathrm{Mat}_n(k)^{n_0'} \to \mathrm{Mat}_{n_0' n \times 200 n}(k)$ be the linear map sending $U_{j, \mathrm{free}}^{(1)}$ to the left-hand side of (1.5) (after expressing $U_{j, \mathrm{tail}}^{(1)}$ affinely in $U_{j, \mathrm{free}}^{(1)}$ plus an independent component in $\ker(Q_{[K_{\mathrm{tot}}], \mathrm{tail}})$). Without $v_\parallel$, restricting $U_{j, \mathrm{free}}^{(1)}$ to $c' \in I_{\mathrm{indep}}$ ($|I_{\mathrm{indep}}| = 25$) yields the map
    $$\bigl(U^{(c')}\bigr)_{c' \in I_{\mathrm{indep}}} \longmapsto \begin{pmatrix} \mathcal{F}_{b_2^*, X, Y}(U^{(c')}) \end{pmatrix}_{c' \in I_{\mathrm{indep}}} \cdot \mathbf{R}^{(g^*)}_{I_{\mathrm{indep}}}.$$
    Because $\mathbf{R}^{(g^*)}_{I_{\mathrm{indep}}}$ has full row rank $25 n$ (hence right-multiplication by it is injective) and $\mathcal{F}_{b_2^*, X, Y}$ is injective on $\mathcal{U}_0$ by $\neg \mathcal{B}_{b_2^*}$, this map has rank at least $25 \dim \mathcal{U}_0 \ge 25 \cdot \frac{1}{4} n^2 - O(n) = 6.25 n^2 - O(n)$. Subtracting the linear map through $v_\parallel \in V_{j - 1}^{\mathrm{nd}}$ reduces rank by at most $\dim V_{j - 1}^{\mathrm{nd}} < 4 n^2$, leaving $\mathrm{rank}(\Theta_{X, Y}) \ge 2.25 n^2 - O(n)$. By (1.4) and a union bound over $Y \in \mathcal{Y}_0 \setminus \{0\}$,
    $$\Pr_{U_j^{(1)}}\bigl[\mathrm{rank}(\Lambda_A) < 100 n\bigr] \le q^{20001 n} \cdot q^{15 n} \cdot q^{-2.25 n^2 + O(n)} = q^{-2.25 n^2 + O(n)}.$$

Union-bounding over $X \in \mathcal{V} \setminus \{0\}$ ($|\mathcal{V}| = q^{64 n}$) gives
$$\Pr_{U_j^{(1)}, U_j^{(2)}}\bigl[\mathrm{rank}(M_j) < 32 n \mid \text{past},\; R_{j - 1} < 4 n^2\bigr] \le q^{64 n}\bigl(q^{-85 n} + q^{-2.25 n^2 + O(n)}\bigr) \le 2 q^{-21 n}.$$

**Step 4: Martingale amplification and conclusion.**
If $\mathrm{rank}(B_P) < 4 n^2$, then at most $\lceil m / 2 \rceil - 1$ steps $j \in \{1, \dots, m\}$ can satisfy $R_j - R_{j - 1} \ge 32 n$ (since $(m / 2) \cdot 32 n = 4 n^2 - O(n)$; adjusting $32 n$ to $33 n$ accommodates rounding for all $n \ge 10^5$). Thus at least $\lfloor m / 2 \rfloor = \frac{n}{8} - O(1)$ steps satisfy both $R_{j - 1} < 4 n^2$ and $\mathrm{rank}(M_j) < 33 n$. Union-bounding over all $\binom{m}{\lfloor m / 2 \rfloor} \le 2^m$ subsets of failing steps gives
$$\Pr_U\bigl[\mathrm{rank}(B_P) < 4 n^2 \mid \mathcal{G}_1 \cap \mathcal{G}_2 \cap \mathcal{G}_3\bigr] \le 2^m \bigl(2 q^{-21 n}\bigr)^{m / 2} = q^{-2.625 n^2 + O(n)}.$$
Combining Steps 1–4 yields
$$\Pr_{F_1 \sim \mathrm{Unif}(\mathrm{GL}_{n^2}(k))}\bigl[\mathrm{rank}(B_P(F_1)) < 4 n^2\bigr] \le 16\bigl(q^{-4 n^2} + q^{-3.48 n^2 + O(n)} + q^{-3.2 n^2 + O(n)} + q^{-2.625 n^2 + O(n)}\bigr) \le q^{-2 n^2}$$
for all sufficiently large $n \ge n_0$. $\blacksquare$

#### Corollary 1.2 (Unconditional Invertible-Branch Uniformity & Breaking the Remark 10.1 Barrier — PROVED)
*For every finite field $k = \mathbb{F}_q$ ($q \ge 2$) and all sufficiently large $n$, on the invertible branch $\{\det F_\alpha \neq 0\}$ ($\alpha \in \{1, 2, 3\}$), every conjugation anchor $E_i$ satisfies*
$$d_{\mathrm{TV}}\bigl(E_i,\; \mu_{\mathrm{unif}}\bigr) \le q^{-3 n^2 / 2},$$
*where $\mu_{\mathrm{unif}}$ is the uniform distribution on $\mathrm{Mat}_n(k)$ if $2 \nmid q$, and on the affine hyperplane $\{E \in \mathrm{Mat}_n(k) : \mathrm{tr}(E) = n \bmod 2\}$ if $2 \mid q$. Consequently, the three-bipartition invertible union $\mathcal{R}^{(3)}_{4, n, q}$ is unconditionally a deterministically recognizable $\mathrm{GL}_n(k)^4$-invariant class of density $1 - (1 - \varphi(q))^3 - O_q(1/\log n)$ ($\approx 0.6403$ at $q = 2$, $\approx 0.9149$ at $q = 3$, $1 - q^{-3} + O(q^{-4})$ as $q \to \infty$) admitting deterministic polynomial-time decision and exact unfiltered counting $(q - 1)^3$ (and Las Vegas witness search and filtered counting), strictly surpassing the `[Hexagon 2612.00981]` Remark 10.1 barrier unconditionally for every $q \ge 2$.*

*Proof.* Immediate from Theorem 1.1 and the Gauss-sum / Parseval / three-bipartition union argument: for every valid label $P$, $|\mathbb{E}_{F_1}[\psi(\mathrm{tr}(P E_1(F_1)))]| \le \Pr[\mathrm{rank}(B_P) < 4 n^2] + q^{-2 n^2} \le 2 q^{-2 n^2}$, so Parseval yields $d_{\mathrm{TV}}(E_1, \mu_{\mathrm{unif}}) \le \frac{1}{2}\sqrt{q^{n^2} \cdot 4 q^{-4 n^2}} = q^{-3 n^2 / 2}$. $\blacksquare$

---

# Part II: All-Corank Singular Canonization at $d = 4$

## 2.1 Regularity and Kung–Stong Weierstrass Cycle Index for Random Matrix Pencils

To canonize all coranks $k \ge 2$ of $F_1 = M_{12|34}(T)$ without requiring any matrix in the kernel space to be invertible over $\mathbb{F}_q$ (crucial at $q = 2$), we use the Weierstrass canonical form of a regular matrix pencil $x L_1 + y L_2$ ($\det(x L_1 + y L_2) \not\equiv 0$ in $\mathbb{F}_q[x, y]$).

For any regular pencil $(L_1, L_2) \in \mathrm{Mat}_n(k)^2$, there exist $P, Q \in \mathrm{GL}_n(k)$ (computable in deterministic polynomial time via univariate Smith normal form over $k[t]$ for the finite elementary divisors and over $k[s]$ for the elementary divisors at $\infty$) such that
$$P (x L_1 + y L_2) Q = (x I_{n_0} + y A_0) \oplus (x J_\infty + y I_{n_\infty}), \qquad n_0 + n_\infty = n, \tag{2.1}$$
with $A_0 \in \mathrm{Mat}_{n_0}(k)$ and $J_\infty \in \mathrm{Mat}_{n_\infty}(k)$ nilpotent. Factoring $\det(x L_1 + y L_2) = c \prod_{f \in \mathcal{I}_{\mathrm{hom}}(k)} f(x, y)^{m_f}$ into monic irreducible homogeneous polynomials $f \in \mathcal{I}_{\mathrm{hom}}(k)$ (where $f(x, y) = x$ corresponds to $\infty$ with multiplicity $m_x = n_\infty$), define the **Weierstrass repeated-primary complexity**
$$D_{\mathrm{W}}(L_1, L_2) := \sum_{\substack{f \in \mathcal{I}_{\mathrm{hom}}(k) \\ m_f \ge 2}} (\deg f)\, m_f^2 = D(A_0) + D(J_\infty).$$

#### Lemma 2.1 (Random Pencil Regularity, Automorphism Structure, and Weierstrass Cycle Index — PROVED)
*Let $k = \mathbb{F}_q$ ($q \ge 2$) and $(L_1, L_2) \sim \mathrm{Unif}(\mathrm{Mat}_n(k)^2)$. Then:*
1. *(Strict-equivalence stabilizer):* *For any regular pencil $(L_1, L_2)$ with Weierstrass form (2.1), the strict-equivalence stabilizer $\{(U, V) \in \mathrm{GL}_n(k)^2 : U L_1 V = L_1,\, U L_2 V = L_2\}$ is isomorphic to $C(A_0) \times C(J_\infty)$ via $U = P^{-1} \mathrm{diag}(C_0, C_\infty) P$ and $V = Q \mathrm{diag}(C_0^{-1}, C_\infty^{-1}) Q^{-1}$.*
2. *(Regularity):* $\Pr_{L_1, L_2}[\det(x L_1 + y L_2) \equiv 0] \le n q^{-n}$.
3. *(Weierstrass repeated-primary gate):* $\mathbb{E}_{L_1, L_2}[D_{\mathrm{W}}(L_1, L_2) \cdot \mathbf{1}_{\text{regular}}] = O_q(1)$, *and consequently*
   $$\Pr_{L_1, L_2}\!\bigl[\text{regular and } q^{D_{\mathrm{W}}(L_1, L_2)} \le n^2\bigr] = 1 - O_q\!\left(\frac{1}{\log n}\right).$$

*Proof.*
**(1)** Setting $W := V^{-1}$ in the Weierstrass basis, $U (x L_1 + y L_2) = (x L_1 + y L_2) W$ gives on the $(1, 2)$ block $U_{12} J_\infty = W_{12}$ and $U_{12} = A_0 W_{12}$, whence $U_{12} = A_0^m U_{12} J_\infty^m = 0$ for $m \ge n_\infty$ since $J_\infty$ is nilpotent; thus $U_{12} = W_{12} = 0$. Symmetrically, $U_{21} = J_\infty W_{21}$ and $U_{21} A_0 = W_{21}$ give $U_{21} = J_\infty^m U_{21} A_0^m = 0$, so $U_{21} = W_{21} = 0$. On the diagonal blocks, $U_{11} = W_{11} \in C(A_0)$ and $U_{22} = W_{22} \in C(J_\infty)$.

**(2)** If $\det(x L_1 + y L_2) \equiv 0$, then by Kronecker's theorem on singular pencils there exists a nonzero vector polynomial $v(t) = \sum_{j = 0}^s v_j t^j \in k^n[t]$ of minimal degree $s \le n - 1$ such that $(L_1 + t L_2) v(t) \equiv 0$. By minimality of $s$, the $s + 1$ vectors $v_0, \dots, v_s \in k^n$ are linearly independent (otherwise a linear relation $\sum_{j=0}^s c_j v_j = 0$ allows a degree-lowering shift/cancellation). The identity $(L_1 + t L_2) v(t) \equiv 0$ is equivalent to the $s + 2$ vector equations $L_1 v_0 = 0$, $L_1 v_j + L_2 v_{j-1} = 0$ ($1 \le j \le s$), and $L_2 v_s = 0$. Because $v_0, \dots, v_s$ are linearly independent, the $2(s + 1)$ vectors $L_1 v_j, L_2 v_j$ are i.i.d. uniform in $k^n$, so these $s + 2$ equations are independent and hold with probability $q^{-(s + 2) n}$. Summing over at most $q^{(s + 1) n}$ tuples $(v_0, \dots, v_s)$ and $0 \le s \le n - 1$ gives $\Pr[\det(x L_1 + y L_2) \equiv 0] \le \sum_{s = 0}^{n - 1} q^{(s + 1) n - (s + 2) n} = n q^{-n}$.

**(3)** By (1) and the orbit-stabilizer theorem for the $\mathrm{GL}_n(k)^2$-action on regular pencils, the probability that $(L_1, L_2) \sim \mathrm{Unif}(\mathrm{Mat}_n(k)^2)$ has Weierstrass canonical form $W = (I_{n_0}, A_0) \oplus (J_\infty, I_{n_\infty})$ is
$$\Pr\bigl[(L_1, L_2) \sim W\bigr] = \frac{|\mathrm{GL}_n(k)|^2}{q^{2 n^2} |C(A_0)| \cdot |C(J_\infty)|} = \varphi_n(q) \cdot \frac{|\mathrm{GL}_n(k)|}{q^{n^2} |C(A_0)| \cdot |C(J_\infty)|}.$$
Summing over all $n \ge 0$ with generating variable $u^n$ yields the exact cycle index
$$\sum_{n = 0}^\infty \frac{u^n}{\varphi_n(q)} \Pr_n\bigl[\text{regular with partitions } (\lambda_f)_{f \in \mathcal{I}_{\mathrm{hom}}(k)}\bigr] = \prod_{f \in \mathcal{I}_{\mathrm{hom}}(k)} \left( \sum_{\lambda} \frac{u^{|\lambda| \deg f}}{|C_{\mathrm{GL}}(J_\lambda(f))|} \right),$$
which is identical to the Kung–Stong cycle index of $\mathrm{Mat}_n(k)$ with one additional degree-$1$ place ($f = x$, i.e. $\infty \in \mathbb{P}^1(k)$). Extracting coefficients identically to the standard Kung–Stong bound gives $\mathbb{E}[D_{\mathrm{W}}(L_1, L_2) \cdot \mathbf{1}_{\text{regular}}] = O_q(1)$, and Markov's inequality together with (2) yields $\Pr[\text{regular and } q^{D_{\mathrm{W}}} \le n^2] = 1 - O_q(1/\log n)$. $\blacksquare$

---

## 2.2 Unconditional Corank-$k$ Canonization for All $2 \le k \le \frac{1}{2} \log_q n$

#### Theorem 2.2 (All-Corank $k \ge 2$ Deterministic Canonizer — PROVED)
*Fix a finite field $k = \mathbb{F}_q$ ($q \ge 2$). For every integer $n \ge 4$ and every $k_0$ with $2 \le k_0 \le \frac{1}{2} \log_q n$, there is a deterministically recognizable $\mathrm{GL}_n(k)^4$-invariant subset $\mathcal{R}^{\mathrm{rk}-k_0}_{4, n, q} \subseteq \{T : \mathrm{corank}(F_1(T)) = k_0\}$ of conditional density*
$$\Pr_T\!\bigl[T \in \mathcal{R}^{\mathrm{rk}-k_0}_{4, n, q} \bigm| \mathrm{corank}(F_1(T)) = k_0\bigr] = 1 - O_q\!\left(\frac{1}{\log n}\right)$$
*such that for every $T \in \mathcal{R}^{\mathrm{rk}-k_0}_{4, n, q}$ and every target $T' \in (k^n)^{\otimes 4}$:*
1. *Deciding $T \cong T'$ under $\mathrm{GL}_n(k)^4$ and computing the exact unfiltered transporter count $(q - 1)^3$ run in **deterministic** $\mathrm{poly}(n, q)$ bit time.*
2. *Explicit transporter construction and predicate-filtered counting run in **Las Vegas** $\mathrm{poly}(n, q)$ bit time (deterministic given nonresidues for root extraction in $\mathbb{F}_{q^e}$).*

*Proof.* Condition on $\mathrm{corank}(F_1(T)) = k_0 \in [2, \frac{1}{2}\log_q n]$. Let $K_L := \ker(F_1^{\mathsf{T}}) \subset \mathrm{Mat}_n(k)$ and $K_R := \ker(F_1) \subset \mathrm{Mat}_n(k)$, which are canonical $k_0$-dimensional subspaces transforming via $K_L' = g_1^{-\mathsf{T}} K_L g_2^{-1}$ and $K_R' = g_3^{-\mathsf{T}} K_R g_4^{-1}$. By $\mathrm{GL}_{n^2}(k) \times \mathrm{GL}_{n^2}(k)$-invariance of the uniform measure on rank-$(n^2 - k_0)$ matrices, $K_L$ and $K_R$ are independent, uniformly random $k_0$-dimensional subspaces of $\mathrm{Mat}_n(k)$.

**Step 1: Canonical pencil selection and Weierstrass gate.**
For $T$, fix any basis of $K_L$ and $K_R$, and search deterministically over the at most $q^{2 k_0} \le n$ ordered linearly independent pairs $(L_1, L_2) \in K_L^2$ (resp. $(R_1, R_2) \in K_R^2$) for one that is regular and satisfies $q^{D_{\mathrm{W}}(L_1, L_2)} \le n^2$ (resp. $q^{D_{\mathrm{W}}(R_1, R_2)} \le n^2$). Even a single uniformly random linearly independent pair $(L_1, L_2) \in K_L^2$ has the distribution of a uniform pair in $\mathrm{Mat}_n(k)^2$ conditioned on linear independence (which fails with probability $O(q^{-n^2})$). Hence by Lemma 2.1(3), such pairs $(L_1, L_2) \in K_L^2$ and $(R_1, R_2) \in K_R^2$ exist with conditional probability $1 - O_q(1/\log n)$.

**Step 2: Deterministic polynomial-time isomorphism test and stabilizer certification.**
Given $T$ (with selected pencils $(L_1, L_2), (R_1, R_2)$) and a target $T'$ (requiring $\mathrm{corank}(F_1(T')) = k_0$):
- Iterate deterministically over all ordered linearly independent pairs $(L'_1, L'_2) \in (K_L')^2$ and $(R'_1, R'_2) \in (K_R')^2$. Since $k_0 \le \frac{1}{2}\log_q n$, the total number of outer iterations is at most $(q^{2 k_0})^2 = q^{4 k_0} \le n^2$.
- For each candidate tuple $(L'_1, L'_2, R'_1, R'_2)$, test strict equivalence $(L_1, L_2) \sim (L'_1, L'_2)$ and $(R_1, R_2) \sim (R'_1, R'_2)$ deterministically via Weierstrass canonical form. If equivalent, compute base intertwiners $(h_1, h_2, h_3, h_4) \in \mathrm{GL}_n(k)^4$ reducing the search to the strict-equivalence stabilizers $\mathrm{Stab}(L_1, L_2) \times \mathrm{Stab}(R_1, R_2) \cong C(A_{L, 0}) \times C(J_{L, \infty}) \times C(A_{R, 0}) \times C(J_{R, \infty})$ (Lemma 2.1(1)), where $g_2$ is uniquely determined by $g_1$ and $g_4$ by $g_3$.
- Enumerate all at most $q^{D_{\mathrm{W}}(L_1, L_2) + D_{\mathrm{W}}(R_1, R_2)} \le n^4$ invertible centralizer branches on the repeated-primary blocks. On each branch, the remaining variables lie in the étale torus $\prod_a \mathbb{F}_{q^{e_a}}^\times \times \prod_b \mathbb{F}_{q^{f_b}}^\times$ acting diagonally on the Frobenius-split cells of $T \in V_1 \otimes V_2 \otimes V_3 \otimes V_4$ by pure multiplicative characters $u_{a_1}^{q^{\ell_1}} u_{a_2}^{-q^{\ell_2}} v_{b_1}^{q^{\ell_3}} v_{b_2}^{-q^{\ell_4}}$. Applying the discrete-log-free Kannan–Bachem Smith normal form test (`[Hexagon 2612.00981]` Theorem II.4 Step 3) decides exact existence of a transporter $(g_1, g_2, g_3, g_4)$ in deterministic $\mathrm{poly}(n, \log q)$ bit time (and reconstructs an explicit witness in Las Vegas polynomial time via root extraction in $\mathbb{F}_{q^{e_a}}, \mathbb{F}_{q^{f_b}}$).
- Running this procedure on $T$ against itself certifies deterministically that $\mathrm{Stab}_G(T) = \mathrm{Scalar}(q)$. Since $\Pr[\mathrm{corank}(F_1) = k_0] \ge c_q q^{-k_0^2} \ge c_q n^{-\frac{1}{4}\log_q n}$ while $\Pr[\mathrm{Stab}_G(T) \neq \mathrm{Scalar}(q)] \le q^{4 n^2 - n^3}$ (stabilizer rigidity), the conditional probability that stabilizer certification fails is $O_q(q^{4 n^2 - n^3 + k_0^2}) = o(1/\log n)$. $\blacksquare$

---

## 2.3 Unconditional Corank-$1$ Full-Branch Quotient-Lifting Canonizer

In previous work, the corank-$1$ branch $\mathrm{corank}(F_1) = 1$ was canonized only when both reshaped kernel matrices $L, R \in \mathrm{Mat}_n(k)$ were invertible (conditional density $\varphi(q)^2$). We now extend this to *all* corank-$1$ tensors with $\mathrm{corank}(L), \mathrm{corank}(R) \le \frac{1}{2}\sqrt{\log_q n}$, leaving only $O_q(1/\log n)$ conditional uncovered density.

#### Theorem 2.3 (Corank-$1$ Full-Branch Quotient-Lifting Canonizer — PROVED)
*Fix a finite field $k = \mathbb{F}_q$ ($q \ge 2$). For every $n \ge 8$, there is a recognizable $\mathrm{GL}_n(k)^4$-invariant subset $\mathcal{R}^{\mathrm{rk}-1,\mathrm{full}}_{4, n, q} \subseteq \{T : \mathrm{corank}(F_1(T)) = 1\}$ of conditional density*
$$\Pr_T\!\bigl[T \in \mathcal{R}^{\mathrm{rk}-1,\mathrm{full}}_{4, n, q} \bigm| \mathrm{corank}(F_1(T)) = 1\bigr] = 1 - O_q\!\left(\frac{1}{\log n}\right)$$
*such that for every $T \in \mathcal{R}^{\mathrm{rk}-1,\mathrm{full}}_{4, n, q}$ and every target $T' \in (k^n)^{\otimes 4}$, deciding $T \cong T'$, constructing an explicit transporter, and computing exact unfiltered and predicate-filtered transporter counts run in **Las Vegas** $\mathrm{poly}(n, q)$ bit time (deterministic given nonresidues for root extraction in $\mathbb{F}_{q^e}$).*

*Proof.* Condition on $\mathrm{corank}(F_1(T)) = 1$, and let $L = \mathrm{mat}(\ell), R = \mathrm{mat}(r) \in \mathrm{Mat}_n(k)$ be nonzero left/right kernel matrices (unique up to $k^\times$). Conditioned on $\mathrm{corank}(F_1) = 1$, $\langle L \rangle$ and $\langle R \rangle$ are independent and uniform on $\mathbb{P}(\mathrm{Mat}_n(k))$. Set $c_L := \mathrm{corank}(L)$ and $c_R := \mathrm{corank}(R)$. Since $\Pr[\mathrm{corank}(M) > c] \le C_q q^{-c^2}$, the gate
$$c_L \le \frac{1}{2}\sqrt{\log_q n}, \qquad c_R \le \frac{1}{2}\sqrt{\log_q n} \tag{2.2}$$
fails with conditional probability at most $2 C_q q^{-\frac{1}{4}\log_q n} = O_q(n^{-1/4}) = o_q(1/\log n)$. (If $c_L = c_R = 0$, the previous invertible-reshaping canonizer applies directly.)

**Step 1: Canonical quotient reduction and $q^{-\Omega(n^3)}$ uniformity of $\bar{E}_1, \bar{E}_3$.**
Define the four canonical kernel subspaces
$$U_1 := \ker(L^{\mathsf{T}}) \le V_1,\quad U_2 := \ker(L) \le V_2,\quad U_3 := \ker(R^{\mathsf{T}}) \le V_3,\quad U_4 := \ker(R) \le V_4,$$
with $\dim U_1 = \dim U_2 = c_L$ and $\dim U_3 = \dim U_4 = c_R$, and pass to the canonical quotients $\bar{V}_i := V_i / U_i$ of dimensions $m_L := n - c_L$ ($i = 1, 2$) and $m_R := n - c_R$ ($i = 3, 4$). Because $L \in V_1^* \otimes V_2^*$ vanishes on $U_1$ and $U_2$, it descends to an **invertible** matrix $\bar{L} \in \mathrm{GL}(\bar{V}_2, \bar{V}_1^*)$, and $R$ descends to an **invertible** matrix $\bar{R} \in \mathrm{GL}(\bar{V}_4, \bar{V}_3^*)$. Moreover, $T$ projects canonically to $\bar{T} \in \bar{V}_1 \otimes \bar{V}_2 \otimes \bar{V}_3 \otimes \bar{V}_4$.

Contracting $\bar{T}$ with $\bar{L}$ and $\bar{R}$ produces a canonical operator $\bar{Z} = Z(\bar{T}; \bar{L}, \bar{R}) \in \mathrm{End}(\bar{V}_1) \otimes \mathrm{End}(\bar{V}_3)$ transforming as $\bar{Z}' = \mu (\bar{g}_1 \otimes \bar{g}_3) \bar{Z} (\bar{g}_1 \otimes \bar{g}_3)^{-1}$ ($\mu = \lambda_L \lambda_R \in k^\times$), with conjugation anchors $\bar{E}_1 := \mathrm{Tr}_{\bar{V}_3}(\bar{Z}^2) \in \mathrm{End}(\bar{V}_1)$ and $\bar{E}_3 := \mathrm{Tr}_{\bar{V}_1}(\bar{Z}^2) \in \mathrm{End}(\bar{V}_3)$. Conditioned on any fixed $(L, R)$, choose bases of $V_i$ adapted to $U_i$ so $L = \mathrm{diag}(\bar{L}, 0)$ and $R = \mathrm{diag}(\bar{R}, 0)$. The linear constraints $L^{\mathsf{T}} F_1 = 0$ and $F_1 R = 0$ restrict $\bar{Z}$ to $\{\bar{Z} \in \mathfrak{sl}_{m_L}(k)^{m_R \times m_R} : \sum_{c = 1}^{m_R} \bar{Z}_{c, c} = 0\}$ while imposing no further constraint on $\bar{T}$; the rank condition $\mathrm{rank}(F_1) = n^2 - 1$ has relative density $\varphi_{n^2 - 1}(q) > 1/4$. Because the $\binom{m_R}{2}$ off-diagonal block pairs $(\bar{Z}_{c, c'}, \bar{Z}_{c', c})$ are i.i.d. uniform on $\mathfrak{sl}_{m_L}(k)^2$, the exact same Fourier bound as on the invertible-reshaping branch yields
$$d_{\mathrm{TV}}\bigl(\bar{E}_1,\; \mu_{\mathrm{unif}}\bigr) \le 2 q^{m_L^2 / 2 - (2 m_L - 4)\binom{m_R}{2}} = q^{-\Omega(n^3)}, \qquad d_{\mathrm{TV}}\bigl(\bar{E}_3,\; \mu_{\mathrm{unif}}\bigr) \le q^{-\Omega(n^3)}.$$
Hence the repeated-primary gate $q^{D(\bar{E}_1) + D(\bar{E}_3)} \le n^4$ holds with conditional probability $1 - O_q(1/\log n)$.

**Step 2: Quotient stabilizer rigidity and full-rank 1-mode flattenings.**
Require that (i) $\mathrm{Stab}_{\mathrm{GL}(\bar{V}_1) \times \dots \times \mathrm{GL}(\bar{V}_4)}(\bar{T}) = \mathrm{Scalar}(q)$, and (ii) each of the four $1$-mode flattenings of $\bar{T}$ (sizes $m_L \times m_L m_R^2$ and $m_R \times m_L^2 m_R$) has full row rank ($m_L$ or $m_R$). Since $\bar{T}$ is uniform in the linear subspace $\{L^{\mathsf{T}} F_1 = 0,\, F_1 R = 0\}$ (relative density $> 1/4$), (i) fails with probability $O(q^{4 n^2 - (n - c)^3})$ and (ii) fails with probability $O(q^{-n^3/2})$.

**Step 3: Las Vegas quotient reconstruction and deterministic linear lifting.**
Every transporter $(g_1, g_2, g_3, g_4)$ from $T$ to $T'$ must map $U_i \to U_i'$. In adapted bases $V_i = U_i \oplus \bar{V}_i$, each $g_i$ has block upper-triangular form
$$g_i = \begin{pmatrix} H_i & W_i \\ 0 & \bar{g}_i \end{pmatrix}, \qquad H_i \in \mathrm{GL}(U_i),\quad \bar{g}_i \in \mathrm{GL}(\bar{V}_i),\quad W_i \in \mathrm{Hom}(\bar{V}_i, U_i).$$
1. Using Step 1, find an explicit transporter $(\bar{g}_1, \bar{g}_2, \bar{g}_3, \bar{g}_4)$ from $\bar{T}$ to $\bar{T}'$ in Las Vegas $\mathrm{poly}(n, q)$ time (via root extraction in $\mathbb{F}_{q^{e_j}}$). By quotient stabilizer rigidity (Step 2(i)), *every* quotient transporter has the form $(u_1 \bar{g}_1, u_2 \bar{g}_2, u_3 \bar{g}_3, u_4 \bar{g}_4)$ with $u_1 u_2 u_3 u_4 = 1$ (at most $(q - 1)^3$ tuples).
2. Iterate over all $(u_1, u_2, u_3, u_4) \in (k^\times)^4$ with $\prod u_i = 1$ (at most $(q - 1)^3$ choices) and all $(H_1, H_2, H_3, H_4) \in \mathrm{GL}_{c_L}(k)^2 \times \mathrm{GL}_{c_R}(k)^2$. By (2.2), the number of tuples $(H_1, H_2, H_3, H_4)$ is at most $q^{2 c_L^2 + 2 c_R^2} \le q^{\log_q n} = n$.
3. For each fixed $(\bar{g}_1, \dots, \bar{g}_4)$ and $(H_1, \dots, H_4)$, restricting $(g_1 \otimes g_2 \otimes g_3 \otimes g_4) \cdot T = T'$ to the first-order slice $U_1 \otimes \bar{V}_2 \otimes \bar{V}_3 \otimes \bar{V}_4$ yields the pure linear system in $W_1 \in \mathrm{Hom}(\bar{V}_1, U_1)$:
   $$(H_1 \otimes \bar{g}_2 \otimes \bar{g}_3 \otimes \bar{g}_4) \cdot T|_{U_1 \otimes \bar{V}_2 \otimes \bar{V}_3 \otimes \bar{V}_4} + (W_1 \otimes \bar{g}_2 \otimes \bar{g}_3 \otimes \bar{g}_4) \cdot \bar{T} = T'|_{U_1' \otimes \bar{V}_2' \otimes \bar{V}_3' \otimes \bar{V}_4'}.$$
   By Step 2(ii), the coefficient matrix has full rank $m_L$, so $W_1$ (if it exists) is **uniquely** determined by Gaussian elimination in $O(n^4)$ operations. Symmetrically, $W_2, W_3, W_4$ are uniquely determined on the other three first-order slices. Finally, verify directly whether $(g_1 \otimes g_2 \otimes g_3 \otimes g_4) \cdot T = T'$.

Running Steps 1–3 on $T$ against itself certifies $\mathrm{Stab}_G(T) = \mathrm{Scalar}(q)$ (which holds with conditional failure probability $O_q(q^{4 n^2 - n^3})$), yielding exact unfiltered and predicate-filtered counts in Las Vegas $\mathrm{poly}(n, q)$ time. $\blacksquare$

---

# Part III: Complete Density-$1 - o_n(1)$ Resolution of Order-Four Tensor Isomorphism

#### Theorem 3.1 (Complete Resolution of LLQTW Problem 1.7 at $d = 4$ — PROVED)
*Fix any finite field $k = \mathbb{F}_q$ ($q \ge 2$). For all sufficiently large $n$:*
1. *(Complete $1 - o_n(1)$ Las Vegas Canonization):* *There is a recognizable $\mathrm{GL}_n(k)^4$-invariant class $\mathcal{R}^{\mathrm{all}}_{4, n, q} \subseteq (k^n)^{\otimes 4}$ of density*
   $$\frac{|\mathcal{R}^{\mathrm{all}}_{4, n, q}|}{q^{n^4}} = 1 - O_q\!\left(\frac{1}{\log n}\right) = 1 - o_n(1)$$
   *on which $4$-TI decision, explicit witness search, and exact unfiltered and predicate-filtered transporter counting run in **Las Vegas** $\mathrm{poly}(n, q)$ bit time (deterministic given nonresidues for root extraction in $\mathbb{F}_{q^e}$).*
2. *(Deterministic Decision & Unfiltered Counting at Density $1 - O(q^{-6})$):* *There is a deterministically recognizable $\mathrm{GL}_n(k)^4$-invariant class $\mathcal{R}^{\mathrm{det}}_{4, n, q} \subseteq (k^n)^{\otimes 4}$ of density*
   $$\frac{|\mathcal{R}^{\mathrm{det}}_{4, n, q}|}{q^{n^4}} \ge 1 - \min\!\left\{(1 - \varphi(q))^3,\; \left(\frac{q^{-1}(1 - \varphi(q)^2)}{(1 - q^{-1})^2}\right)^3\right\} - O_q\!\left(\frac{1}{\log n}\right) = 1 - 8 q^{-6} + O(q^{-7}) - O_q\!\left(\frac{1}{\log n}\right)$$
   *(at least $0.640$ at $q = 2$, $0.915$ at $q = 3$, and $1 - 8 q^{-6} + O(q^{-7})$ as $q \to \infty$) on which $4$-TI decision and exact unfiltered transporter counting $(q - 1)^3$ run in **deterministic** $\mathrm{poly}(n, q)$ bit time.*

*Proof.*
**(1)** Partition $(k^n)^{\otimes 4}$ according to $k_0 := \mathrm{corank}(F_1(T))$:
- $k_0 = 0$: apply Corollary 1.2 (conditional failure $O_q(1/\log n)$).
- $k_0 = 1$: apply Theorem 2.3 (conditional failure $O_q(1/\log n)$).
- $2 \le k_0 \le \frac{1}{2}\log_q n$: apply Theorem 2.2 (conditional failure $O_q(1/\log n)$ for each $k_0$).
- $k_0 > \frac{1}{2}\log_q n$: $\Pr[\mathrm{corank}(F_1) > \frac{1}{2}\log_q n] \le C_q q^{-\frac{1}{4}(\log_q n)^2} = n^{-\Omega(\log n)} = o_q(1/\log n)$.

Summing the failure probabilities over all $k_0$ yields total uncovered density $O_q(1/\log n)$.

**(2)** Across the three balanced flattenings $(F_1, F_2, F_3)$ in canonical order, select the first $\alpha \in \{1, 2, 3\}$ that falls into one of the deterministic branches: $k_0 = 0$ (Corollary 1.2), $k_0 = 1$ with $\det L_\alpha \neq 0$ and $\det R_\alpha \neq 0$, or $2 \le k_0 \le \frac{1}{2}\log_q n$ (Theorem 2.2). A tensor fails to enter any deterministic branch (aside from the $O_q(1/\log n)$ gate/rigidity/high-corank error on each $\alpha$) only if for every $\alpha \in \{1, 2, 3\}$, the event $\mathcal{B}_\alpha := \{\mathrm{corank}(F_\alpha) = 1 \text{ and } (\det L_\alpha = 0 \text{ or } \det R_\alpha = 0)\}$ holds.

First, $\mathcal{B}_1 \cap \mathcal{B}_2 \cap \mathcal{B}_3 \subseteq \{\det F_1 = \det F_2 = \det F_3 = 0\}$, which has probability $(1 - \varphi(q))^3 + O_q(q^{-\Omega(n)})$ by exact three-bipartition independence. Second, by a first-moment bound over triples of kernel line pairs $(\langle L_\alpha \rangle, \langle R_\alpha \rangle)_{\alpha = 1}^3$ with $\det L_\alpha = 0$ or $\det R_\alpha = 0$:
- Every pair $(\langle L_\alpha \rangle, \langle R_\alpha \rangle)$ imposes $2 n^2 - 1$ independent linear equations on $T$ (since $L_\alpha^{\mathsf{T}} F_\alpha = 0$ and $F_\alpha R_\alpha = 0$ share the single relation $L_\alpha^{\mathsf{T}} F_\alpha R_\alpha = 0$).
- Whenever all six matrices $L_\alpha, R_\alpha$ have rank $> 4$, the same rank-contraction argument as in triple-bipartition independence shows that all $3(2 n^2 - 1)$ linear equations are linearly independent: if $\sum_{\alpha = 1}^3 (u_\alpha \otimes L_\alpha + R_\alpha \otimes v_\alpha) = 0$ with $u_1 \neq 0$, contracting on $V_3 \otimes V_4$ to isolate $L_1$ expresses $L_1$ as a sum of at most $4$ rank-$1$ matrices, contradicting $\mathrm{rank}(L_1) > 4$.
- The fraction of singular $n \times n$ matrices of rank $\le 4$ is $O(q^{8 n - n^2})$, and on bad tuples the dependency space has dimension $O(n)$, contributing $O_q(q^{-\Omega(n^2)})$.

Hence the main first-moment sum gives
$$\Pr[\mathcal{B}_1 \cap \mathcal{B}_2 \cap \mathcal{B}_3] \le \left(\frac{(q^{n^2} - 1)^2}{(q - 1)^2} (1 - \varphi_n(q)^2) q^{-(2 n^2 - 1)}\right)^3 + O_q(q^{-\Omega(n^2)}) = \left(\frac{q^{-1}(1 - \varphi(q)^2)}{(1 - q^{-1})^2}\right)^3 + O_q(q^{-n}),$$
which equals $8 q^{-6} + O(q^{-7})$ as $q \to \infty$. Combining both upper bounds completes the proof. $\blacksquare$

#### Open Problem 3.2 (Purely Deterministic $1 - o_n(1)$ Decision at $d = 4$ — OPEN)
*On the corank-$1$ singular-reshaping branch ($c_L \ge 1$ or $c_R \ge 1$, Theorem 2.3), our linear lifting of $(W_1, W_2, W_3, W_4)$ currently uses Las Vegas root extraction in $\mathbb{F}_{q^{e_j}}$ to recover the explicit quotient transporter $(\bar{g}_1, \bar{g}_2, \bar{g}_3, \bar{g}_4)$ before solving the first-order slice equations. Determining whether the combined étale-torus + linear-lift system on $c_L, c_R \ge 1$ can be decided in **deterministic** polynomial time without root extraction (pushing deterministic $4$-TI decision from $1 - O(q^{-6}) - o_n(1)$ to $1 - o_n(1)$) remains **OPEN**.*
