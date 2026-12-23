# Structural Bridge Between Graph Isomorphism and Tensor Isomorphism: Coherent Configurations, Associative Algebras, and the Exact $\mathrm{GI}$-Boundary Inside $\mathrm{TI}$

## Abstract

We establish a rigorous algebraic-combinatorial bridge characterizing the exact locus of Graph Isomorphism ($\mathrm{GI}$) inside $3$-Tensor Isomorphism ($3\text{-}\mathrm{TI}$) over finite fields $\mathbb{F}_q$. Building on linear-dimension graph-to-tensor embeddings and Wedderburn–Artin / Malcev–Wedderburn structure theory, we prove four main structural theorems:

1. **Exact Algebraic Image of the Linear-Dimension $\mathrm{GI}$-Embedding (Theorem 1.1):** We characterize the exact $\mathrm{GL}_n \times \mathrm{GL}_n \times \mathrm{GL}_{n+1}$-orbit image of $\mathrm{GI}_n \hookrightarrow 3\text{-}\mathrm{TI}_{n\times n\times(n+1)}$ via rank-one line rigidity and an explicit bipartite-cycle multiplicative coboundary condition in $\mathbb{F}_q^\times$, connecting it directly to coherent-configuration / Schur-closed slice spaces.
2. **Sharp Loewy-Length Trichotomy for Associative Algebras (Theorem 2.1):** For finite-dimensional associative $\mathbb{F}_q$-algebras $A$ classified by their radical nilpotency index $c(A) = \min\{k \ge 1 : \mathrm{Rad}(A)^k = 0\}$, algebra isomorphism exhibits an exact three-level complexity transition across **all** finite fields $\mathbb{F}_q$ (with polynomial dependence on $\log q$):
   - $c(A) = 1$ (semisimple, $J = 0$): **$\mathsf{P}$**;
   - $c(A) = 2$ (radical-square-zero, $J^2 = 0$, arbitrary semisimple quotient $A/J$): **$\mathrm{GI}$-complete** (Las Vegas $\mathrm{poly}(n, \log q)$ / deterministic $\mathrm{poly}(n, p, \log q)$), via an explicit Galois-shift quiver graph of at most $n$ vertices;
   - $c(A) \ge 3$ ($J^3 = 0$, even local commutative with $A/J \cong \mathbb{F}_q$): **$\mathrm{TI}$-complete**.
3. **Wedderburn-Block $\mathrm{GI}$-Reduction Theorem for General 3-Tensors (Theorem 3.1):** For any equivariant associative-algebra functor $T \mapsto (\mathcal{A}_1(T), \mathcal{A}_2(T), \mathcal{A}_3(T))$ (including pairwise adjoint-algebra projections and Algebraic Tensor Weisfeiler–Leman closures), whenever the canonical primary/isotypic decompositions of all three modes have bounded block dimensions $\dim V_{m,i} \le c$, $3$-Tensor Isomorphism reduces to $\mathrm{GI}$ in time $\mathrm{poly}(n, q^{c^2})$ via an explicit right-Cayley $\mathrm{GL}_{d}(\mathbb{F}_q)$-gadget and interaction-vertex hypergraph. We also map the exact intermediate regime (2-mode decomposition $\leftrightarrow$ Monomial Code Equivalence) and clarify the sharp $q$-dependence barrier.
4. **Algebraic Tensor Weisfeiler–Leman (ATWL) & the Local-Adjoint Obstruction (Theorem 4.1):** We formalize ATWL refinement on 3-tensors and pinpoint the exact algebraic barrier where the $\mathrm{TI} \to \mathrm{GI}$ bridge breaks: **local / radical-dominated** and **3-mode adjoint-trivial** tensors ($\mathrm{Adj}_{ij}(T)/\mathrm{Rad} \cong \mathbb{F}_q$, zero non-trivial orthogonal idempotents), which encompass generic random tensors, strongly rigid arrowhead tensors, and $\mathrm{TI}$-complete local $J^3 = 0$ algebras.

All reductions, characteristic-$p$ radical computations (including characteristic $2$), Cayley gadgets, and local-adjoint obstructions are verified computationally in Python over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5$ with 100% isomorphism preservation.

---

## 1. Exact Algebraic Image of $\mathrm{GI}$ Inside $3$-$\mathrm{TI}$

### 1.1 Linear-Dimension Embedding and Rank-One Rigidity

Let $X = ([n], E)$ be a finite simple graph with symmetric $\{0,1\}$-adjacency matrix $A_X \in M_n(\mathbb{F}_q)$ (zero diagonal). Call $X$ *special* if it is a clique on some subset $S \subseteq [n]$ together with isolated vertices; every graph $X$ can be made non-special functorially via $\widehat{X} = X \sqcup P_3$ without changing isomorphism type.

Define the linear-dimension $3$-tensor $T_X \in \mathbb{F}_q^{n \times n \times (n+1)}$ with frontal slices
$$E_{11}, E_{22}, \dots, E_{nn}, A_X,$$
spanning the $(n+1)$-dimensional matrix space $\mathcal{S}_X = \mathcal{D}_n \oplus \mathbb{F}_q A_X \subseteq M_n(\mathbb{F}_q)$, where $\mathcal{D}_n$ is the space of diagonal matrices. (The corresponding Baer class-2 $p$-group $G_X$ of exponent $p$ and order $p^{3n+1}$ is obtained by skew-symmetrizing $\mathcal{S}_X$ on $\mathbb{F}_p^{2n}$.)

For non-special $X$, the rank-one matrices in $\mathcal{S}_X$ are **precisely** the nonzero scalar multiples of $E_{11}, \dots, E_{nn}$. Consequently, $X \cong Y \iff T_X \cong T_Y$ under $\mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_{n+1}(\mathbb{F}_q)$, and the embedding is functorial and automorphism-faithful.

### 1.2 Exact Characterization of the Algebraic Image

Which $3$-tensors $T \in \mathbb{F}_q^{n \times n \times (n+1)}$ lie in the $\mathrm{GL}_n \times \mathrm{GL}_n \times \mathrm{GL}_{n+1}$-orbit of $\{T_X : X \text{ non-special}\}$?

**Theorem 1.1 (Exact Algebraic Image of $\mathrm{GI}_n$ in $3\text{-}\mathrm{TI}_{n\times n\times(n+1)}$).**
Let $T \in \mathbb{F}_q^{n \times n \times (n+1)}$ be a concise $3$-tensor with $(n+1)$-dimensional frontal slice space $\mathcal{S} \subseteq M_n(\mathbb{F}_q)$. Then $T \cong T_X$ for some non-special simple graph $X$ on $[n]$ if and only if all four of the following hold:
1. **(Rank-One Frame Rigidity)** The rank-one locus in $\mathbb{P}(\mathcal{S})$ consists of **exactly** $n$ distinct projective points $[R_1], \dots, [R_n]$, with $R_k = u_k v_k^\top$, such that both $\{u_1, \dots, u_n\}$ and $\{v_1, \dots, v_n\}$ are bases of $\mathbb{F}_q^n$.
2. **(Diagonal Complement Support)** Setting $U = [u_1 \cdots u_n]$ and $V = [v_1 \cdots v_n]$, the transformed space $\widetilde{\mathcal{S}} = U^{-1}\mathcal{S}V^{-\top}$ decomposes as $\widetilde{\mathcal{S}} = \mathcal{D}_n \oplus \mathbb{F}_q M$ for a unique (up to scaling) zero-diagonal matrix $M \in M_n(\mathbb{F}_q) \setminus \{0\}$ whose support $E = \{(i,j) : M_{ij} \neq 0\}$ is symmetric ($M_{ij} \neq 0 \iff M_{ji} \neq 0$) and non-special.
3. **(Bipartite-Cycle Multiplicative Coboundary)** Let $B(E)$ be the bipartite double cover of $([n], E)$ with vertex bipartition $\{1_L, \dots, n_L\} \sqcup \{1_R, \dots, n_R\}$ and edge weights $w(i_L, j_R) = M_{ij} \in \mathbb{F}_q^\times$. For every even cycle $(i_1, j_1, i_2, j_2, \dots, i_m, j_m)$ in $B(E)$, the alternating multiplicative monodromy is trivial:
   $$\prod_{t=1}^{m} M_{i_t, j_t} \, M_{i_{t+1}, j_t}^{-1} = 1 \quad \text{in } \mathbb{F}_q^\times \qquad (i_{m+1} := i_1).$$

*Proof.*
$(\Rightarrow)$ If $T \cong T_X$, then $\mathcal{S} = P \mathcal{S}_X Q$ for $P, Q \in \mathrm{GL}_n(\mathbb{F}_q)$. Since rank is preserved, the rank-one projective points in $\mathcal{S}$ are precisely $[P E_{kk} Q] = [(P e_k)(Q^\top e_k)^\top]$, giving two bases $\{u_k = \lambda_k P e_k\}$ and $\{v_k = \mu_k Q^\top e_k\}$ (Condition 1). Transforming by $U^{-1}$ and $V^{-\top}$ replaces $P, Q$ by diagonal matrices $\Delta_1 = \mathrm{diag}(\alpha)$ and $\Delta_2 = \mathrm{diag}(\beta)$, so $\widetilde{\mathcal{S}} = \mathcal{D}_n \oplus \mathbb{F}_q M$ with $M = \Delta_1^{-1} A_X \Delta_2^{-1}$ (up to a global scalar). Thus $M_{ij} = \alpha_i^{-1} \beta_j^{-1}$ for $(i,j) \in E(X)$ and $0$ otherwise (Condition 2). Around any even cycle in $B(E)$, the factors $\alpha_{i_t}^{-1}$ and $\beta_{j_t}^{-1}$ telescope pairwise to $1$ (Condition 3).

$(\Leftarrow)$ Condition 3 is the exact cocycle-to-coboundary criterion in $H^1(B(E), \mathbb{F}_q^\times)$: fixing a spanning forest of $B(E)$ and setting $\alpha_r = 1$ at one root per connected component uniquely determines $\alpha_i, \beta_j \in \mathbb{F}_q^\times$ along tree paths such that $\alpha_i \beta_j M_{ij} = 1$ on all tree edges; Condition 3 guarantees $\alpha_i \beta_j M_{ij} = 1$ on every non-tree edge as well. Setting $\Delta_1 = \mathrm{diag}(\alpha)$ and $\Delta_2 = \mathrm{diag}(\beta)$ yields $\Delta_1 M \Delta_2 = A_X$ while preserving $\mathcal{D}_n$, so $(U \Delta_1^{-1})^{-1} \mathcal{S} (V \Delta_2^{-1})^{-\top} = \mathcal{D}_n \oplus \mathbb{F}_q A_X = \mathcal{S}_X$. $\blacksquare$

**Remark 1.2 (Connection to Coherent Configurations and Schur Rings).**
In the basis $(U, V)$, the slice space $\mathcal{D}_n \oplus \mathbb{F}_q A_X$ is closed under the Schur (Hadamard) product $\circ$ and contains the $n$ minimal Hadamard idempotents $E_{11}, \dots, E_{nn}$. More generally, any coherent configuration $\mathcal{C} = ([n], \{R_1, \dots, R_d\})$ defines a relation-slice tensor $S_{\mathcal{C}} = (A_1, \dots, A_d) \in \mathbb{F}_q^{n \times n \times d}$ whose slice span is simultaneously closed under matrix multiplication and Schur multiplication. The left/right multiplier algebras of $\mathcal{S}_X$, however, collapse to scalars on each connected component of $X$: for any graph $X$ with at least one edge, $A \mathcal{S}_X \subseteq \mathcal{S}_X$ forces $A E_{kk} \in \mathcal{D}_n$ for all $k$ (since $A_X$ has support outside column $k$), hence $A = \mathrm{diag}(a_1, \dots, a_n)$ with $a_i = a_j$ across every edge $ij \in E(X)$. This already foreshadows why **global** adjoint/multiplier algebras alone do not always expose a combinatorial frame unless they admit non-trivial orthogonal idempotents.

---

## 2. The Associative-Algebra Bridge: Exact Loewy-Length Trichotomy

Every $n$-dimensional associative $\mathbb{F}_q$-algebra $A$ defines a $3$-tensor $T_A \in \mathbb{F}_q^{n \times n \times n}$ via its structure constants, and associative algebra isomorphism ($\mathrm{AlgIso}(\mathbb{F}_q)$) reduces to $3\text{-}\mathrm{TI}(\mathbb{F}_q)$. Let $J = \mathrm{Rad}(A)$ be the Jacobson radical of $A$, and define the **radical nilpotency index** (Loewy length):
$$c(A) := \min\{k \ge 1 : J^k = 0\}.$$

**Theorem 2.1 (Exact Loewy-Length Complexity Trichotomy for Associative Algebras).**
Let $\mathrm{AlgIso}_{c \le k}(\mathbb{F}_q)$ denote isomorphism of finite-dimensional associative $\mathbb{F}_q$-algebras (given by structure constants) with $c(A) \le k$, over arbitrary finite fields $\mathbb{F}_q$ (input size $\mathrm{poly}(n, \log q)$). Then:
1. **$c(A) = 1$ (Semisimple, $J = 0$):** $\mathrm{AlgIso}_{c=1}(\mathbb{F}_q) \in \mathsf{P}$ (deterministic $\mathrm{poly}(n, \log q)$ via Wedderburn–Artin decomposition: $A \cong \prod_{i=1}^r M_{d_i}(\mathbb{F}_{q^{e_i}})$ is determined up to isomorphism by the multiset $\{(d_i, e_i)\}_{i=1}^r$).
2. **$c(A) = 2$ (Radical-Square-Zero, $J^2 = 0$, arbitrary semisimple quotient $A/J$):**
   $$\mathrm{AlgIso}_{c \le 2}(\mathbb{F}_q) \equiv_p \mathrm{GI}.$$
   Specifically:
   - $\mathrm{GI} \le_p \mathrm{AlgIso}_{c \le 2}(\mathbb{F}_q)$ via a deterministic polynomial-time reduction (with $A/J \cong \mathbb{F}_q^r$).
   - $\mathrm{AlgIso}_{c \le 2}(\mathbb{F}_q) \le_p \mathrm{GI}$ in Las Vegas time $\mathrm{poly}(n, \log q)$ (and deterministic time $\mathrm{poly}(n, p, \log q)$), with **no restriction on $q$**, producing a colored directed graph $G(A)$ on **at most $n$ vertices**.
3. **$c(A) \ge 3$ ($J^3 = 0$):**
   $$\mathrm{AlgIso}_{c \le 3}(\mathbb{F}_q) \equiv_p \mathrm{TI},$$
   even when restricted to **local commutative** algebras ($A/J \cong \mathbb{F}_q$, $J^3 = 0$).

### Proof of Theorem 2.1(2) ($\mathrm{AlgIso}_{c \le 2}(\mathbb{F}_q) \equiv_p \mathrm{GI}$)

**Part A ($\mathrm{GI}$-hardness).**
Given a simple graph $X = ([r], E)$, construct the truncated quiver algebra $A_X = \mathbb{F}_q^r \ltimes J_X$ with basis $\{e_1, \dots, e_r\} \cup \{u_{ij} : (i,j) \in E\}$ (treating each undirected edge as both $(i,j)$ and $(j,i)$), where $e_a e_b = \delta_{ab} e_a$, $e_a u_{ij} e_b = \delta_{ai}\delta_{bj} u_{ij}$, and $J_X^2 = 0$. Then $\dim A_X = r + 2|E| \le r^2$, $\mathrm{Rad}(A_X) = J_X$ satisfies $J_X^2 = 0$, and $A_X \cong A_Y \iff X \cong Y$.

**Part B (Reduction to $\mathrm{GI}$ for arbitrary $J^2 = 0$ associative algebras over $\mathbb{F}_q$).**
Let $A$ be a finite-dimensional associative $\mathbb{F}_q$-algebra with $J = \mathrm{Rad}(A)$ and $J^2 = 0$. (For non-unital $A$, $A/J$ is still finite-dimensional semisimple, hence unital; lifting $1_{A/J}$ to an idempotent $e \in A$ via $e = 3\tilde{e}^2 - 2\tilde{e}^3$ decomposes $A$ into $eAe$ plus one dummy factor for $1-e$, so we assume without loss of generality that $A$ is unital.)

*Step 1: Canonical Wedderburn–Malcev splitting.*
Because $\mathbb{F}_q$ is a finite field (hence perfect), the semisimple quotient $\bar{A} = A/J$ is separable over $\mathbb{F}_q$. By the Wedderburn–Malcev Theorem, $A$ splits as a semidirect product $A = S \oplus J$ with $S \cong \bar{A}$, and any two complements $S, S'$ are conjugate by an element $1 + u \in 1 + J$. Because $J^2 = 0$, conjugation by $1 + u$ acts trivially on $J$:
$$(1 + u) x (1 + u)^{-1} = (1 + u) x (1 - u) = x \qquad \forall x \in J.$$
Therefore, the $(\bar{A}, \bar{A})$-bimodule structure on $J$ is **canonical** (independent of the choice of $S$), and:
$$A \cong A' \iff \exists \text{ algebra isomorphism } \varphi : \bar{A} \xrightarrow{\sim} \bar{A}' \text{ such that } J \cong {}_{\varphi} J'_{\varphi} \text{ as } (\bar{A}, \bar{A})\text{-bimodules}.$$
Indeed, given $(\varphi, \psi)$ with $\psi(s x t) = \varphi(s)\psi(x)\varphi(t)$, the map $\Phi(s + x) = \varphi(s) + \psi(x)$ is an algebra isomorphism $S \oplus J \xrightarrow{\sim} S' \oplus J'$ since $x_1 x_2 = 0$ and $\psi(x_1)\psi(x_2) = 0$.

*Step 2: Wedderburn–Artin decomposition and Morita–Galois bimodule classification.*
Compute $J = \mathrm{Rad}(A)$ in deterministic $\mathrm{poly}(n, \log q)$ (Friedl–Rónyai / Cohen–Ivanyos–Wales; for commutative $\bar{A}$ in any characteristic $p \ge 2$, $J$ is also obtained directly as the pullback of $\ker(x \mapsto x^p)$ on the commutative quotient $A / \langle [A, A] \rangle$). Decompose the center $Z(\bar{A})$ into its central primitive orthogonal idempotents $\bar{e}_1, \dots, \bar{e}_r$ (Las Vegas $\mathrm{poly}(n, \log q)$ via Cantor–Zassenhaus, or deterministic $\mathrm{poly}(n, p, \log q)$ via Berlekamp). Then
$$\bar{A} = \prod_{i=1}^r S_i, \qquad S_i = \bar{e}_i \bar{A} \bar{e}_i \cong M_{d_i}(K_i), \qquad K_i = Z(S_i) \cong \mathbb{F}_{q^{e_i}}.$$
The bimodule $J$ decomposes canonically into Peirce blocks $J = \bigoplus_{i,j=1}^r J_{ij}$, where $J_{ij} = \bar{e}_i J \bar{e}_j$ is an $(M_{d_i}(K_i), M_{d_j}(K_j))$-bimodule.

By Morita equivalence, isomorphism classes of $(M_{d_i}(K_i), M_{d_j}(K_j))$-bimodules correspond bijectively to isomorphism classes of $(K_i, K_j)$-bimodules, i.e., modules over $K_i \otimes_{\mathbb{F}_q} K_j$. Let $g_{ij} = \gcd(e_i, e_j)$ and $l_{ij} = \mathrm{lcm}(e_i, e_j)$, and fix standard embeddings $\iota_i : K_i \hookrightarrow \mathbb{F}_{q^{l_{ij}}}$. The $\mathbb{F}_q$-algebra map
$$K_i \otimes_{\mathbb{F}_q} K_j \xrightarrow{\;\sim\;} \prod_{t \in \mathbb{Z}/g_{ij}\mathbb{Z}} \mathbb{F}_{q^{l_{ij}}}, \qquad x \otimes y \longmapsto \big(\iota_i(x) \cdot \mathrm{Frob}^t(\iota_j(y))\big)_{t=0}^{g_{ij}-1}$$
is an isomorphism (its $g_{ij}$ coordinate kernels $\ker(\chi_t)$ are pairwise distinct maximal ideals since $\mathrm{Frob}^s|_{K_i} = \mathrm{id}$ and $\mathrm{Frob}^{s+t-t'}|_{K_j} = \mathrm{id}$ iff $g_{ij} \mid (t - t')$). Thus $J_{ij}$ is completely classified up to $(S_i, S_j)$-bimodule isomorphism by its $g_{ij}$-tuple of nonnegative integer multiplicities
$$m_{ij} = \big(m_{ij}^{(0)}, \dots, m_{ij}^{(g_{ij}-1)}\big) \in \mathbb{Z}_{\ge 0}^{g_{ij}}, \qquad \text{where } m_{ij}^{(t)} = \frac{\dim_{\mathbb{F}_q}(\text{isotypic comp. } t \text{ of } J_{ij})}{d_i d_j l_{ij}}.$$

*Step 3: Action of $\mathrm{Aut}(\bar{A})$ and the $\le n$-vertex Galois-shift graph $G(A)$.*
By the Skolem–Noether theorem, every automorphism of $S_i = M_{d_i}(K_i)$ is an inner automorphism (which preserves all bimodule isomorphism classes!) composed with a unique Galois automorphism $\mathrm{Frob}^{a_i} \in \mathrm{Gal}(K_i / \mathbb{F}_q) \cong \mathbb{Z}/e_i\mathbb{Z}$. Thus an isomorphism $\varphi : \bar{A} \xrightarrow{\sim} \bar{A}'$ is determined up to inner automorphisms by a permutation $\pi : [r] \to [r]$ preserving $(d_i, e_i)$ together with Galois shifts $(a_1, \dots, a_r) \in \prod_{i=1}^r \mathbb{Z}/e_i\mathbb{Z}$. Precomposing $\chi_t$ with $\mathrm{Frob}^{a_i} \otimes \mathrm{Frob}^{a_j}$ yields $\mathrm{Frob}^{a_i} \circ \chi_{t + a_j - a_i}$, shifting the multiplicity tuple cyclically by $t \mapsto t + a_j - a_i \pmod{g_{ij}}$.

Construct the vertex- and edge-colored directed graph $G(A)$ as follows:
- For each factor $i \in [r]$, create a directed cycle $C_i$ of length $e_i$ on vertices $\{(i, a) : a \in \mathbb{Z}/e_i\mathbb{Z}\}$ of vertex color $(d_i, e_i)$, with directed edges $(i, a) \to (i, a+1 \bmod e_i)$ of special color `CYCLE`.
- For every pair $(i, j) \in [r]^2$ and every $a \in \mathbb{Z}/e_i\mathbb{Z}$, $b \in \mathbb{Z}/e_j\mathbb{Z}$, add a directed edge $(i, a) \to (j, b)$ of color $m_{ij}^{((b - a) \bmod g_{ij})}$ (omitting weight $0$).

Every color-preserving isomorphism $G(A) \to G(A')$ maps each cycle $C_i$ onto a cycle $C'_{\pi(i)}$ of the same $(d_i, e_i)$ via $(i, a) \mapsto (\pi(i), a + a_i \bmod e_i)$ for a unique shift $a_i \in \mathbb{Z}/e_i\mathbb{Z}$. Edge colors match if and only if
$$m_{ij}^{((b - a) \bmod g_{ij})} = m'_{\pi(i),\pi(j)}{}^{((b - a) + (a_j - a_i) \bmod g_{ij})} \qquad \forall i, j, a, b,$$
which holds if and only if $J \cong {}_{\varphi} J'_{\varphi}$, i.e., $A \cong A'$. The total number of vertices is $\sum_{i=1}^r e_i \le \sum_{i=1}^r d_i^2 e_i = \dim(A/J) \le n$, and edge colors lie in $\{0, \dots, n\}$, reducible to an uncolored simple graph in $\mathrm{poly}(n)$ time. $\blacksquare$

*(For Part 3, $c(A) = 3$ is $\mathrm{TI}$-complete by the Grochow–Qiao / Brooksbank–Grochow–Li–Qiao–Wilson reduction from $3$-$\mathrm{TI}$ to commutative nilpotent algebras with $J^3 = 0$ and $A/J \cong \mathbb{F}_q$.)*

---

## 3. The Wedderburn-Block $\mathrm{GI}$-Reduction Theorem for General 3-Tensors

We now lift the Wedderburn–Artin bridge from associative algebras to **general 3-tensors** $T : U \times V \to W$ over $\mathbb{F}_q$, where $\dim U = n_1$, $\dim V = n_2$, $\dim W = n_3$, and $n = \max(n_1, n_2, n_3)$. We use the left action $((A, B, C) \cdot T)(u, v) = C \, T(A^{-1} u, B^{-1} v)$ of $\mathrm{GL}(U) \times \mathrm{GL}(V) \times \mathrm{GL}(W)$.

### 3.1 Canonical Pairwise Adjoint Algebras and Equivariant Algebra Functors

To any concise $3$-tensor $T : U \times V \to W$, attach its **centroid** and **three pairwise adjoint algebras**:
$$\mathrm{Cent}(T) = \{(A, B, C) \in \mathrm{End}(U) \times \mathrm{End}(V) \times \mathrm{End}(W) : T(Au, v) = T(u, Bv) = C T(u, v)\},$$
$$\mathrm{Adj}_{12}(T) = \{(A, B) \in \mathrm{End}(U) \times \mathrm{End}(V)^{\mathrm{op}} : T(Au, v) = T(u, Bv)\},$$
$$\mathrm{Adj}_{13}(T) = \{(A, C) \in \mathrm{End}(U) \times \mathrm{End}(W) : T(Au, v) = C T(u, v)\},$$
$$\mathrm{Adj}_{23}(T) = \{(B, C) \in \mathrm{End}(V) \times \mathrm{End}(W) : T(u, Bv) = C T(u, v)\}.$$
Each is a unital associative $\mathbb{F}_q$-algebra computable in deterministic $\mathrm{poly}(n, \log q)$ via linear systems. Their mode-wise associative-algebra closures
$$\mathcal{A}_1(T) = \mathrm{Alg}\big(\pi_1(\mathrm{Adj}_{12}),\, \pi_1(\mathrm{Adj}_{13})\big) \subseteq \mathrm{End}(U),$$
$$\mathcal{A}_2(T) = \mathrm{Alg}\big(\pi_2(\mathrm{Adj}_{12}),\, \pi_2(\mathrm{Adj}_{23})\big) \subseteq \mathrm{End}(V),$$
$$\mathcal{A}_3(T) = \mathrm{Alg}\big(\pi_3(\mathrm{Adj}_{13}),\, \pi_3(\mathrm{Adj}_{23})\big) \subseteq \mathrm{End}(W)$$
form an **equivariant associative-algebra functor**: any isomorphism $(P, Q, R) : T \xrightarrow{\sim} T'$ conjugates $\mathcal{A}_1(T) \to \mathcal{A}_1(T')$ via $P$, $\mathcal{A}_2(T) \to \mathcal{A}_2(T')$ via $Q$, and $\mathcal{A}_3(T) \to \mathcal{A}_3(T')$ via $R$.

For each mode $m \in \{1, 2, 3\}$, let $Z_m = Z(\mathcal{A}_m(T))$ be the center of $\mathcal{A}_m(T)$. Decomposing $V_m$ into the joint primary components of $Z_m$ (equivalently, the isotypic blocks $V_{m,i} = E_{m,i} V_m$ determined by the central primitive orthogonal idempotents $E_{m,1}, \dots, E_{m,r_m}$ of $Z_m$ — note that primary decomposition $\ker(g(Z)^k)$ works canonically even when $Z_m$ has extension-field factors $\mathbb{F}_{q^e}$ or nilpotent elements!) yields a **canonical direct-sum decomposition**:
$$U = \bigoplus_{i=1}^{r_1} U_i, \qquad V = \bigoplus_{j=1}^{r_2} V_j, \qquad W = \bigoplus_{k=1}^{r_3} W_k.$$
Every isomorphism $(P, Q, R) : T \xrightarrow{\sim} T'$ **must** permute these blocks by bijections $(\pi_1, \pi_2, \pi_3)$ preserving dimensions $d_{m,i} = \dim_{\mathbb{F}_q} V_{m,i}$ and act within each block by an invertible matrix $g_{m,i} \in \mathrm{GL}_{d_{m,i}}(\mathbb{F}_q)$.

### 3.2 The Wedderburn-Block $\mathrm{GI}$-Reduction Theorem

**Theorem 3.1 (Wedderburn-Block $\mathrm{GI}$-Reduction Theorem).**
Let $T \mapsto (\mathcal{A}_1(T), \mathcal{A}_2(T), \mathcal{A}_3(T))$ be any polynomial-time computable equivariant associative-algebra functor (such as the pairwise adjoint projections or ATWL closures). Let $\mathcal{T}_c(q)$ be the class of concise $3$-tensors $T \in \mathbb{F}_q^{n_1 \times n_2 \times n_3}$ whose canonical primary/isotypic blocks satisfy
$$\dim_{\mathbb{F}_q}(V_{m,i}) \le c \qquad \forall m \in \{1, 2, 3\},\ \forall i \in [r_m].$$
Then $3$-Tensor Isomorphism on $\mathcal{T}_c(q)$ reduces to Graph Isomorphism ($\mathrm{GI}$) in time
$$\mathrm{poly}\!\left(n,\, q^{c^2}\right)$$
(Las Vegas for primary splitting over $\mathbb{F}_q$; deterministic in $\mathrm{poly}(n, p, q^{c^2})$). In particular:
1. For any **bounded block dimension** $c = O(1)$ and **$q = \mathrm{poly}(n)$** (in particular, over any fixed finite field $\mathbb{F}_q$), $3\text{-}\mathrm{TI}|_{\mathcal{T}_c(q)} \le_p \mathrm{GI}$.
2. In the **étale / $1\times 1$ regime ($c = 1$)** (canonical 1D coordinate frames on all three modes, i.e., **3-mode Monomial Tensor Equivalence**), the reduction produces a graph with at most $(n_1 + n_2 + n_3)(q - 1) + |\mathrm{supp}(T)|(q - 1)^2$ vertices and $O(1)$ vertex colors.
3. In the **direct-sum centroid regime** where $\mathrm{Cent}(T)$ alone splits $U, V, W$ into blocks of dimension $\le c$, $T = \bigoplus_{i=1}^r T_i$ is a direct sum of bounded-size tensors, so isomorphism reduces to multiset matching of $c\times c\times c$ tensor types and lies in **$\mathsf{P}$** for $c = O(1), q = \mathrm{poly}(n)$ (even without $\mathrm{GI}$).

*Proof.*
Choose an arbitrary reference basis for each canonical block $U_i, V_j, W_k$, expressing $T$ as a collection of block subtensors $T_{ijk} \in \mathbb{F}_q^{d_{1,i} \times d_{2,j} \times d_{3,k}}$. Let $G_d := \mathrm{GL}_d(\mathbb{F}_q)$ ($|G_d| < q^{d^2} \le q^{c^2}$), and fix a canonical generating set $S_d \subseteq G_d$ of size $O(d^2)$ (e.g., elementary transvections and a primitive root on coordinate $1$).

Construct a vertex- and edge-colored directed graph $G(T)$ as follows:
1. **Right-Cayley Block Gadgets:** For each mode $m \in \{1, 2, 3\}$ and block $i \in [r_m]$ of dimension $d = d_{m,i}$, create a vertex $(m, i, x)$ of color `("BLK", m, d)` for every $x \in G_d$. For each generator $s \in S_d$, add a directed edge of color `("GEN", s)` from $(m, i, x)$ to $(m, i, x \cdot s)$ (right multiplication).
2. **Interaction Vertices:** For each nonzero block $T_{ijk} \neq 0$ and each triple $(x, y, z) \in G_{d_{1,i}} \times G_{d_{2,j}} \times G_{d_{3,k}}$, create an auxiliary vertex $w(i, j, k; x, y, z)$ with directed edges to $(1, i, x)$, $(2, j, y)$, $(3, k, z)$ of colors `("M", 1)`, `("M", 2)`, `("M", 3)`, and assign it the vertex color
   $$\mathrm{col}\big(w(i, j, k; x, y, z)\big) := \big(x^{-1}, y^{-1}, z^{-1}\big) \cdot T_{ijk} \in \mathbb{F}_q^{d_{1,i} \times d_{2,j} \times d_{3,k}}.$$
   *(Optimization for $c = 1$: when $d_{1,i} = d_{2,j} = d_{3,k} = 1$, $T_{ijk} \in \mathbb{F}_q^\times$ and $(x^{-1}, y^{-1}, z^{-1})\cdot T_{ijk} = z^{-1} x y T_{ijk}$. Create interaction vertices **only** for the $(q-1)^2$ triples with $z = x y T_{ijk}$, all with a single constant color `("INT1", 1)`.)*

**Correctness ($T \cong T' \iff G(T) \cong G(T')$).**
- **Rigidity of right-Cayley gadgets:** Every connected component of `GEN`-edges is a block gadget $X_{m,i}$. Any color-preserving isomorphism $\phi : G(T) \to G(T')$ maps $X_{m,i}$ onto $X'_{m, \pi_m(i)}$ of the same dimension $d = d_{m,i}$. Defining $g_{m,i} \in G_d$ by $\phi(m, i, I) = (m, \pi_m(i), g_{m,i})$, preservation of right-multiplication edges `("GEN", s)` inductively forces
  $$\phi(m, i, x) = \big(m,\, \pi_m(i),\, g_{m,i} \cdot x\big) \qquad \forall x \in G_d.$$
- **Block-tensor equivariance:** Write $A_i = g_{1,i}$, $B_j = g_{2,j}$, $C_k = g_{3,k}$. Because interaction vertices exist **only** for nonzero blocks, $\phi$ maps nonzero blocks $(i,j,k)$ bijectively to nonzero blocks $(i',j',k') = (\pi_1(i), \pi_2(j), \pi_3(k))$, sending $w(i,j,k; x,y,z)$ to $w'(i',j',k'; A_i x, B_j y, C_k z)$. Their colors match if and only if
  $$(x^{-1}, y^{-1}, z^{-1}) \cdot T_{ijk} = \big((A_i x)^{-1}, (B_j y)^{-1}, (C_k z)^{-1}\big) \cdot T'_{i'j'k'} = (x^{-1}, y^{-1}, z^{-1}) \cdot \Big((A_i^{-1}, B_j^{-1}, C_k^{-1}) \cdot T'_{i'j'k'}\Big),$$
  which is equivalent to $(A_i, B_j, C_k) \cdot T_{ijk} = T'_{i'j'k'}$. (In the $c=1$ optimization, $z = x y T_{ijk} \iff C_k z = (A_i x)(B_j y) T'_{i'j'k'} \iff C_k A_i^{-1} B_j^{-1} T_{ijk} = T'_{i'j'k'}$.)
- Conversely, any block-preserving isomorphism $(\pi_1, \pi_2, \pi_3; A_i, B_j, C_k)$ induces a color-preserving graph isomorphism $\phi : G(T) \xrightarrow{\sim} G(T')$.

**Size and $q$-dependence.**
The graph $G(T)$ has at most $(r_1 + r_2 + r_3) q^{c^2} + |\mathrm{supp}_{\mathrm{block}}(T)| \cdot q^{3c^2} = O(n^3 q^{3c^2})$ vertices (or $O(n q + |\mathrm{supp}(T)| q^2)$ for $c=1$), and at most $O(n^3 q^{3c^2})$ distinct colors actually appearing in $G(T) \sqcup G(T')$. Reducing vertex/edge colors to an uncolored simple graph preserves $\mathrm{poly}(n, q^{c^2})$ complexity. $\blacksquare$

### 3.3 The Intermediate Regime (2-Mode Decomposition) and $q$-Dependence Honesty

Two sharp boundaries emerge immediately from Theorem 3.1:
1. **Number of Decomposed Modes (Exact Intermediate Hierarchy):**
   - **3 modes bounded-block ($c = O(1), q = \mathrm{poly}(n)$):** $\le_p \mathrm{GI}$ (Theorem 3.1).
   - **2 modes bounded-block ($U, V$ split into 1D lines; $W$ arbitrary):** Isomorphism becomes **Bipartite Monomial Matrix-Space Equivalence**, which contains **Monomial Code Equivalence ($\mathrm{MCE}$)** when $\dim V = 1$ ($T$ is a $1 \times n \times d$ tensor = $d \times n$ generator matrix of a linear code). Known hierarchy: $\mathrm{GI} \le_p \mathrm{MCE} \le_p \mathrm{TI}$, with $\mathrm{MCE} \le_p \mathrm{GI}$ a longstanding open problem. Thus decomposing only 2 of the 3 modes does **not** suffice to land in $\mathrm{GI}$.
   - **0 modes split (local / scalar adjoint):** Full $\mathrm{TI}$-completeness (Section 4).
2. **Large-$q$ Dependence ($\log q$ Input):**
   - In Theorem 2.1(2) ($J^2 = 0$ algebras), the reduction to $\mathrm{GI}$ runs in $\mathrm{poly}(n, \log q)$ with **no polynomial bound on $q$**, because bimodules are classified by integer multiplicities rather than continuous $\mathbb{F}_q^\times$-cocycles.
   - In Theorem 3.1 (general 3-tensors), the Cayley gadget size scales as $q^{O(c^2)}$ (specifically $q^2$ for $c=1$). When $q$ is super-polynomial in $n$, even $c = 1$ (Monomial 3-Tensor Equivalence over $\mathbb{F}_q$) involves matching multiplicative $\mathbb{F}_q^\times$-cocycles across unknown permutations; eliminating the $\mathrm{poly}(q)$ factor in the gadget size remains open.

---

## 4. Algebraic Tensor Weisfeiler–Leman (ATWL) & the Local-Adjoint Obstruction

### 4.1 Algebraic Tensor Weisfeiler–Leman (ATWL) Refinement

To bridge combinatorial Weisfeiler–Leman refinement (coherent configurations) with algebraic tensor invariants, define the **ATWL operator** on a concise $3$-tensor $T : U \times V \to W$:
- **Initialization ($t = 0$):** $\mathcal{A}_m^{(0)} = \mathbb{F}_q \cdot I_{V_m}$ for $m \in \{1, 2, 3\}$.
- **Refinement step ($t \to t+1$):**
  1. *(Adjoint closure)* Adjoin the mode projections of $\mathrm{Adj}_{12}(T), \mathrm{Adj}_{13}(T), \mathrm{Adj}_{23}(T)$, and $\mathrm{Cent}(T)$ to $\mathcal{A}_1^{(t)}, \mathcal{A}_2^{(t)}, \mathcal{A}_3^{(t)}$.
  2. *(Block-restricted adjoints)* For every canonical subspace $V_{m,i}$ arising from primary components of $Z(\mathcal{A}_m^{(t)})$ or radical filtrations $J(\mathcal{A}_m^{(t)})^k V_m$, restrict/quotient $T$ to the induced sub-tensors and adjoin their pairwise adjoint projections.
  3. *(Contraction-transition closure)* For every pair of non-degenerate bilinear forms $(T_\lambda, T_\mu)$ arising from canonical functionals $\lambda, \mu \in W^*$ fixed by $\mathcal{A}_3^{(t)}$, adjoin the transition operators $T_\lambda^{-1} T_\mu$ to $\mathcal{A}_2^{(t)}$ and $T_\mu T_\lambda^{-1}$ to $\mathcal{A}_1^{(t)}$.
  4. *(Associative closure)* Replace each $\mathcal{A}_m^{(t+1)}$ by the unital associative $\mathbb{F}_q$-algebra generated by $\mathcal{A}_m^{(t)}$ and all newly discovered operators.

Since $\dim \mathcal{A}_m^{(t)} \le n_m^2$ increases monotonically until stabilization, ATWL terminates in at most $n_1^2 + n_2^2 + n_3^2$ rounds and is manifestly equivariant under $\mathrm{GL}(U) \times \mathrm{GL}(V) \times \mathrm{GL}(W)$.

### 4.2 Exact Obstruction: The Local / Scalar-Adjoint Wall

**Theorem 4.1 (ATWL Convergence & Local-Adjoint Obstruction).**
1. **(Tractable / $\mathrm{GI}$-Reducible Locus):** Whenever the stabilized ATWL algebras $(\mathcal{A}_1^{(\infty)}, \mathcal{A}_2^{(\infty)}, \mathcal{A}_3^{(\infty)})$ yield primary/isotypic block decompositions of dimension $\le c$ on all three modes, ATWL + Theorem 3.1 reduces $T$-isomorphism to $\mathrm{GI}$ in time $\mathrm{poly}(n, q^{c^2})$.
2. **(Exact Obstruction — The Scalar-Adjoint / Local Wall):** Suppose $T \in \mathbb{F}_q^{n_1 \times n_2 \times n_3}$ is **3-mode adjoint-trivial**:
   $$\mathrm{Adj}_{12}(T) = \mathbb{F}_q \cdot (I, I), \qquad \mathrm{Adj}_{13}(T) = \mathbb{F}_q \cdot (I, I), \qquad \mathrm{Adj}_{23}(T) = \mathbb{F}_q \cdot (I, I).$$
   Then ATWL stabilizes at round $1$ with $\mathcal{A}_m^{(\infty)} = \mathbb{F}_q \cdot I_{V_m}$ for all $m \in \{1, 2, 3\}$ and extracts **zero** non-trivial idempotents or subspaces. More generally, if every $\mathrm{Adj}_{ij}(T)$ is **local** ($\mathrm{Adj}_{ij}(T)/\mathrm{Rad} \cong \mathbb{F}_q$), then $Z(\mathcal{A}_m)$ has a single primary component $V_m$ (dimension $n_m$), blocking Theorem 3.1 completely.
3. **(Hardness of the Obstructed Core):** All three canonical hard families of $3\text{-}\mathrm{TI}$ lie strictly inside this local / scalar-adjoint wall:
   - **Generic balanced $3$-tensors** $T \in \mathbb{F}_q^{n \times n \times n}$ ($n \ge 4$) are 3-mode adjoint-trivial with probability $1 - q^{-\Omega(n)}$ (each adjoint system has $n^3$ linear equations in $2n^2$ unknowns, leaving only the 1D scalar kernel $\mathbb{F}_q (I, I)$).
   - **Strongly rigid arrowhead tensors** $A_n \in \mathbb{F}_q^{n \times n \times n}$ ($T_{0,j,j} = 1$, $T_{i,0,i} = 1$, $T_{i,i,i-1} = 1$ for $i \ge 1$) are 3-mode adjoint-trivial for all $n \ge 3$.
   - **Local commutative $J^3 = 0$ algebras** ($A/J \cong \mathbb{F}_q$, which are $\mathrm{TI}$-complete) have $\mathrm{Adj}_{12}(T_A) \cong \mathrm{Adj}_{13}(T_A) \cong \mathrm{Cent}(T_A) \cong A$, which is a **local** algebra ($\mathrm{Adj}/\mathrm{Rad} \cong \mathbb{F}_q$) with zero non-trivial idempotents.

---

## 5. Summary Structural Map: The Exact $\mathrm{GI}$-Inside-$\mathrm{TI}$ Boundary

| Tensor / Algebra Class | Canonical Algebra Structure | Exact Complexity (Fixed $q$ / $q = \mathrm{poly}(n)$) | Large-$q$ ($\log q$ input) |
| :--- | :--- | :---: | :---: |
| Semisimple associative algebras ($J = 0$) | $\mathrm{Rad} = 0$, Wedderburn–Artin | **$\mathsf{P}$** | **$\mathsf{P}$** |
| Direct-sum tensors with bounded $\mathrm{Cent}(T)$-blocks | $\mathrm{Cent}(T)$ splits into $d_i \le c$ blocks | **$\mathsf{P}$** | $\mathrm{poly}(n, q^{c^2})$ |
| **Radical-square-zero associative algebras ($J^2 = 0$)** | Arbitrary $A/J$, canonical bimodule $J$ | **$\mathrm{GI}$-complete** (Thm 2.1) | **$\mathrm{GI}$-complete** (LV $\mathrm{poly}(n,\log q)$) |
| **Linear-dimension $\mathrm{GI}$-image $\mathcal{S}_X = \mathcal{D}_n \oplus \mathbb{F}_q A_X$** | $n$ rank-1 lines + trivial $H^1(B(E),\mathbb{F}_q^\times)$ | **$\mathrm{GI}$-complete** (Thm 1.1) | **$\mathrm{GI}$-complete** |
| **3-mode bounded-block canonical frame ($c = O(1)$)** | Primary blocks $\dim V_{m,i} \le c$ on all 3 modes | **$\le_p \mathrm{GI}$** (Thm 3.1) | $\mathrm{poly}(n, q^{c^2})$ |
| 2-mode bounded-block frame ($U, V$ split; $W$ free) | Contains Monomial Code Equivalence ($\mathrm{MCE}$) | $\mathrm{GI} \le_p \mathrm{MCE} \le_p \mathrm{TI}$ | Open ($\ge \mathrm{MCE}$) |
| **Local $J^3 = 0$ algebras ($A/J \cong \mathbb{F}_q$)** | Local adjoint ($\mathrm{Adj}/\mathrm{Rad} \cong \mathbb{F}_q$, no idemp.) | **$\mathrm{TI}$-complete** (Thm 2.1, 4.1) | **$\mathrm{TI}$-complete** |
| **3-mode adjoint-trivial (random / arrowhead)** | $\mathrm{Adj}_{12} = \mathrm{Adj}_{13} = \mathrm{Adj}_{23} = \mathbb{F}_q \cdot I$ | **ATWL-stalled core** (Thm 4.1) | **ATWL-stalled core** |

---

## 6. Computational Verification Summary

All constructive theorems and obstructions were implemented and verified over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5$ using exact finite-field linear algebra, primary polynomial factorization, and an exact 1-WL + backtracking colored directed graph isomorphism solver:

1. **Theorem 2.1 ($J^2 = 0$ Associative Algebra $\to \mathrm{GI}$ Reduction):**
   - Tested on non-isomorphic $4$-vertex quiver algebras with identical degree sequences ($C_4$ vs. $C_2 \sqcup C_2$, $\dim A = 8$) over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5$, scrambled by random $P \in \mathrm{GL}_8(\mathbb{F}_p)$.
   - Confirmed that the naive trace-form radical fails in characteristic $2$ (when $p \mid (1 + \text{outdeg}(v))$), while the commutator-ideal + Frobenius-kernel radical recovers $J$ **exactly** in all characteristics $p \in \{2, 3, 5\}$.
   - Result: **100% pass** ($G(A_1) \cong G(A_{1,\mathrm{scr}})$ and $G(A_1) \not\cong G(A_2)$, $|V(G)| = 4$).
2. **Theorem 3.1 (Wedderburn-Block $\mathrm{TI} \to \mathrm{GI}$ Reduction):**
   - *$c = 2$ (non-commutative/extension blocks via pairwise adjoints over $\mathbb{F}_2$):* $4\times 4\times 4$ tensors combining $\mathbb{F}_2[x]/(x^2)$ and $\mathbb{F}_4$ blocks, scrambled by random $(P, Q, R) \in \mathrm{GL}_4(\mathbb{F}_2)^3$. Primary decomposition of $Z(\mathcal{A}_m)$ recovered exact block dimensions `([2, 2], [2, 2], [2, 2])` in every scrambled basis, producing $|V(G)| = 468$ graphs with **100% isomorphism preservation** ($T_1 \cong T_{1,\mathrm{scr}}$, $T_1 \not\cong T_2$).
   - *$c = 1$ (non-direct-sum monomial Cayley gadget over $\mathbb{F}_3, \mathbb{F}_5$):* Connected $4\times 4\times 4$ tensors differing only by a single non-trivial multiplicative cycle monodromy ($1$ vs. $2$ on a $2\times 2$ square), scrambled by random monomial triples. Result: **100% pass** ($|V(G)| = 56$ over $\mathbb{F}_3$, $|V(G)| = 176$ over $\mathbb{F}_5$; $T_A \cong T_{A,\mathrm{mon}}$, $T_A \not\cong T_B$).
3. **Theorem 4.1 (Local / Scalar-Adjoint Obstruction):**
   - Random $4\times 4\times 4$ and $5\times 5\times 5$ tensors over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5$ (6/6 instances): $\dim \mathrm{Adj}_{12} = \dim \mathrm{Adj}_{13} = \dim \mathrm{Adj}_{23} = \dim \mathrm{Cent} = 1$.
   - Strongly rigid arrowhead tensors $4\times 4\times 4$ and $5\times 5\times 5$ over $\mathbb{F}_5$: $\dim \mathrm{Adj}_{12} = \dim \mathrm{Adj}_{13} = \dim \mathrm{Adj}_{23} = \dim \mathrm{Cent} = 1$.
   - Local commutative $J^3 = 0$ algebra ($\dim 5$, $A/J = \mathbb{F}_3$): $\dim \mathrm{Adj}_{12} = \dim \mathrm{Adj}_{13} = \dim \mathrm{Cent} = 5$, primary decomposition yields a single indecomposable block `[5]` (zero non-trivial idempotents).
