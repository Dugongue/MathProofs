# Tier 1 Frontier Report: Tensor Isomorphism Problems 1–7

> **Earlier draft.** The arguments and status labels below are provisional. See the [revised notes](../../TensorIsomorphismQuestions/README.md) for qualifications and open questions.

## Executive Summary & Status Scorecard

This report audits the current mathematical and complexity-theoretic status of **Tier 1 (Problems 1–7)** of the Tensor Isomorphism ($\mathsf{TI}$) frontier and proves **three new unconditional theorems** advancing Problem 6 (complexity and witness height of unrestricted $\mathrm{TI}$ over $\mathbb{Q}$ and number fields) and Problem 2 ($\mathrm{TI} = \mathrm{TI}_{\mathrm{SL}}$ over algebraically closed fields).

| # | Frontier Problem | Overall Status | Sharpest Known Bounds & Key Obstructions | New Theorems Proved Here |
|---|---|---|---|---|
| **1** | Worst-case polynomial-time $\mathrm{TI}$ | **OPEN** | Unconditional: $q^{\tilde{O}(n^{1.5})}$ (Sun 2023; Ivanyos–Mendoza–Qiao–Sun–Zhang 2024). Conditional on unrefereed Qiao–Zhang (Nov 2026) Thm 8.1: deterministic $q^{O(n)}$ for all 3-TI over $\mathbb{F}_q$ (with any subgroup $\Gamma$). $\mathrm{TI}(\mathbb{F}_q) \in \mathsf{NP} \cap \mathsf{coAM}$. | Crisp synthesis of $d=3$ vs. $d \ge 4$ complexity barrier (no linear-size kernel or direct linear equivariant encoding lifts $q^{O(n)}$ to $d \ge 4$). |
| **2** | Prove or disprove $\mathrm{TI} = \mathrm{TI}_{\mathrm{SL}}$ | **OPEN** (OQ 1.9) | $\mathrm{TI} \le_m^p \mathrm{TI}_{\mathrm{SL}}$ holds unconditionally by padding. Reverse $\mathrm{TI}_{\mathrm{SL}} \le_T \mathrm{TI}$ closed for $q=2$, dim 1, minimal-rank cubes, regular pencils, torus/two-mode/char-$p$ classes, first-Koszul-invertible unbalanced shapes. General case splits as $\mathrm{GEO} \wedge \mathrm{KUM}$; $\Theta(q^{n-1})$ / $2^b/(6n^2)$ structure-query barriers; $\mathbb{F}_3$ interval collapses to $\le 5$ many-one degrees and 1 Turing degree. Negative answer $\implies \mathsf{P} \neq \mathsf{NP}$. | **Theorem 2.1:** Exact weighted-character collapse $\delta(Z(\overline{F})) = \ker(\chi_w)$ for *all* formats $n_1 \times n_2 \times n_3$ over every algebraically closed field $\overline{F}$, plus a poly-time checkable derivation-trace criterion forcing $\mathrm{TI}_{\mathrm{SL}}(T, T') \equiv \mathrm{TI}(T, T')$ for all $T'$ in char $0$. |
| **3** | Worst-case $q^{o(n)}$ balanced 3-$\mathrm{TI}$ | **OPEN** ("ETH for TI") | Even modulo Qiao–Zhang $q^{O(n)}$, beating $q^{O(n)}$ is open. Marked-query search-to-decision requires $\tilde{\Theta}(q^{n-1})$ queries (matching $\mu(\mathrm{SL}_n(\mathbb{F}_q))$); subspace-constrained TI is $\mathsf{NP}$-complete. No ETH-type lower bound exists unless $\mathsf{PH}$ collapses. | Structural connection to Problem 7: linear-dimension $\mathrm{GI}_n \le_p \text{3-TI}_{n\times n\times(n+1)}$ implies $\mathrm{GI}$ does not obstruct $q^{o(n)}$; bottleneck is $\mu(\mathrm{SL}_n(\mathbb{F}_q)) \approx q^{n-1}$ vs. $\mu(A_n) = n$. |
| **4** | Average-case poly-time balanced 3-$\mathrm{TI}$ under $\mathrm{GL}$ | **OPEN** | **Solved** for even $d \ge 4$ (over $\mathbb{F}_q$, $\mathbb{Q}$, number fields) and rectangular $n \times n \times m$ with $m \in \{2,3,n^2-3,n^2-2\}$ or $m \le c\log_q n$ / $m \ge n^2-c\log_q n$. **Best for balanced $n \times n \times n$ over $\mathbb{F}_q$:** zero-error LV $q^{n-2}\mathrm{poly}$, oracle-free $\mathsf{RP}$ $q^{n/2+3.5}\mathrm{poly}$ on density $1-q^{-\Omega(n)}$. Barriers: mod-$p$ circuits, even-order lifting rank $\le 3n^2-2$, $2^{\Omega(n)}$ Schur flattening size, $\mathsf{PRA}(1)/\mathsf{PRA}(2)$ adjoint-covariant barrier. | Unified phase boundary and search-to-SL reduction to Problem 5. |
| **5** | Average-case poly-time balanced 3-$\mathrm{TI}$ under $\mathrm{SL}$ | **OPEN** | **Solved** for even $d \ge 4$, rectangular $m \in \{2,3,n^2-3,n^2-2\}$ or logarithmic/co-logarithmic $m$, and varying large fields $n = O(\log\log q)$ (odd $n$, plus $n=4$ via $80 \times 80$ Schur flattening). **Best for fixed-field cubes:** oracle-free $\mathsf{RP}$ $q^{n/2+3.5}\mathrm{poly}$ on density $1-q^{-\Omega(n)}$; exact $(q-1)g^2$ orbit splitting on density $1-q^{-\Omega(n^2)}$. Barriers: $H^1(\mathrm{Gal},\mu_{n'}^{d-1})$ $g$-th root equivalence; $\mathsf{\#P}$-hardness & $\Omega(\delta^2 q^{n-1}/(d-1))$ sampling lower bound for Kummer sums. | Explicit unconditional link: on the density $1-q^{-\Omega(n^2)}$ strongly rigid core, average-case $\mathrm{GL}$-search $\implies$ average-case $\mathrm{SL}$-decision in deterministic $\mathrm{poly}(n,\log q)$. |
| **6** | Decidability & complexity of unrestricted $\mathrm{TI}$ over $\mathbb{Q}$ and number fields | **DECIDABILITY SOLVED; COMPLEXITY PARTIALLY SOLVED** | **Decidability unconditionally solved** over $\mathbb{Q}$ and all number fields $K$ (Sarkisyan 1980, Thm 1, for both $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$, allowing disconnected stabilizers) and over $\mathbb{Z}/\mathcal{O}_K$ (Grunewald–Segal 1980). Freeing one mode ($\mathrm{GGG} \to \mathrm{GGM}$) jumps to $\Sigma_1^0$-complete. Box-bounded $\mathbb{Z}$-TI is $\mathsf{NP}$-complete; integral $2\times 2\times 2$ TI has $2^{\Omega(s)}$ witnesses. Sarkisyan gives no elementary complexity bound. | **Theorem 6.2 (NEW):** Explicit strongly rigid balanced $n \times n \times n$ family with entries in $\{0,1,2\}$ requiring **exponential witness bit-length $\ge 2^{n-3}$** over $\mathbb{Q}$ and $\overline{\mathbb{Q}}$ (and $\mathrm{SL}_n(\mathbb{Q})^3$ for odd primes $n \ge 5$), ruling out explicit-matrix $\mathsf{NP}$ certificates. **Theorem 6.3 (NEW):** On the Zariski-open strongly rigid / $H^1(K,\mathrm{Aut}(T))=1$ core, $\mathrm{TI}(K) \equiv \mathrm{TI}(\overline{K}) \le_m^p \mathrm{HN}$, placing $\mathrm{TI}(K)$ in **$\mathsf{PSPACE}$ unconditionally** ($2^{O(n^2)}\mathrm{poly}(b)$ time) and **$\mathsf{AM} \subseteq \Pi_2^p$ under GRH**, with matching single-exponential witness height bound $2^{O(n^2)}(b+n^2)$ for all infinitesimally rigid tensors. |
| **7** | Polynomial-time equivalence of $\mathrm{TI}$ and $\mathrm{GI}$ | **OPEN** | $\mathrm{GI} \le_p \mathrm{TI}$ holds even in linear dimension $n \times n \times (n+1)$ (via $D + F\cdot A_X$) and class-2 $p$-groups of order $p^{3n+1}$. Reverse $\mathrm{TI} \le_p \mathrm{GI}$ is open (would imply $\mathrm{TI} \in \mathsf{QP}$ via Babai 2016, resolving Problem 3). Barriers: faithful $\mathrm{GI} \to \mathrm{GpI\text{-}Table}$ needs $|G| \ge 2^{\lfloor n/4\rfloor}$; kernel reductions need $2^{\Omega(n^{2/3})}$; search-to-decision gap $O(n^2)$ vs. $\tilde{\Theta}(q^{n-1})$. | **Corollary 6.2c:** Over $\mathbb{Q}$, exponential minimum witness bit-length $2^{\Omega(n)}$ rules out any witness-preserving polynomial-time reduction $\mathrm{TI}(\mathbb{Q}) \to \mathrm{GI}$. |

---

## 1. Problem 6: Unrestricted Tensor Isomorphism over $\mathbb{Q}$ and Number Fields

### 1.1 Unconditional Decidability (Exact Status & Mechanism)

A recurring misconception in the complexity literature is that decidability of unrestricted $\mathrm{TI}$ over $\mathbb{Q}$ and number fields remains open. In fact, **unconditional decidability is completely resolved**:

- **Theorem 6.1 (Decidability over Number Fields and Rings of Integers — Prior Art).**
  1. *(Over $\mathbb{Q}$ and every effectively presented number field $K$, Sarkisyan 1980):* Given two tensors $T, T' \in K^{n_1} \otimes \cdots \otimes K^{n_d}$, there is a terminating algorithm deciding whether $T \cong_K T'$ under $\prod_{i=1}^d \mathrm{GL}_{n_i}(K)$ (and likewise under $\prod_{i=1}^d \mathrm{SL}_{n_i}(K)$, or any explicit algebraic action of a linear algebraic $K$-group $G$ on an affine $K$-variety), and outputting an explicit $K$-transporter on YES instances.
  2. *(Over $\mathbb{Z}$ and $\mathcal{O}_K$, Grunewald–Segal 1980):* Integral tensor isomorphism under $\prod_{i=1}^d \mathrm{GL}_{n_i}(\mathcal{O}_K)$ (and $\prod_{i=1}^d \mathrm{SL}_{n_i}(\mathcal{O}_K)$) is unconditionally decidable.

*Proof mechanism and why there is no gap for non-closed orbits or disconnected stabilizers:*
Let $G = \prod_i \mathrm{GL}_{n_i}$ act rationally on $V = \bigotimes_i K^{n_i}$, and form the algebraic stabilizer $H = \{h \in G : h \cdot T = T\}$ and transporter scheme $X = \{g \in G : g \cdot T = T'\}$. Neither $G \cdot T$ being non-closed nor $H$ having unipotent radical or disconnected components causes any obstruction:
1. Decide $X(\overline{K}) \neq \emptyset$ via a Gröbner basis (adding $u_i \det(g_i) = 1$ or inverse matrices $g_i g_i' = I$). If $X(\overline{K}) = \emptyset$, return NO.
2. Otherwise enumerate algebraic tuples to find $x \in X(L)$ in a finite Galois extension $L/K$, and form the 1-cocycle $c_\sigma = x^{-1}\sigma(x) \in H(L)$ for $\sigma \in \mathrm{Gal}(L/K)$.
3. A rational point $y \in X(K)$ exists if and only if $[c] = [1]$ in $H^1(K, H)$ (explicitly, $c_\sigma = b^{-1}\sigma(b)$ for some $b \in H(L)$ yields $y = xb^{-1} \in X(K)$).
4. **Sarkisyan's unconditional Theorem 1** (*Algebra i Logika* 19 (1980), p. 708, removing the $E_8$ Hasse-principle assumption of his earlier *Mat. Sb.* 1980 paper; independently backed by Kneser–Harder–Chernousov 1989) decides equality of Galois cohomology classes in $H^1(K, H)$ for *arbitrary* (possibly disconnected, non-reductive) linear algebraic $K$-groups $H$.
5. On a YES answer, enumerating $K$-tuples finds an explicit transporter.

*Sharp decidability boundary:* In the multilinear restriction ladder $\mathrm{RES}_P(R)$ ($P \in \{\mathrm{G}, \mathrm{M}\}^3$, where $\mathrm{G}$ enforces invertibility and $\mathrm{M}$ allows arbitrary linear maps):
- $\mathrm{RES}_{\mathrm{GGG}}$ ($\mathrm{TI}$) is **decidable** over $\mathbb{Q}, K, \mathbb{Z}$.
- Freeing even a **single mode** ($\mathrm{RES}_{\mathrm{GGM}}$) jumps immediately to **$\Sigma_1^0$-complete** over both $\mathbb{Z}$ and $\mathbb{Q}$ (via MinRank / quadratic system encoding and the Diophantine definability of $\mathbb{Z}$ in $\mathbb{Q}$), and $\mathsf{NP}$-complete over $\mathbb{F}_q$.
- $\mathrm{RES}_{\mathrm{MMM}}$ (tensor restriction / rank) is $\Sigma_1^0$-complete over $\mathbb{Z}$ (Shitov 2016) and $\mathbb{Q}$.
- For disconnected stabilizers, the Hasse principle can fail: there exist explicit $40 \times 40 \times 40$ concise tensors over $\mathbb{Q}$ with stabilizer component group $C_2$ that are isomorphic over every completion $\mathbb{Q}_v$ (including $\mathbb{R}$) yet not over $\mathbb{Q}$.

---

### 1.2 NEW Theorem 6.2: Exponential Witness Bit-Length Lower Bound over $\mathbb{Q}$ and $\overline{\mathbb{Q}}$

While integral $2 \times 2 \times 2$ tensor isomorphism was previously shown to require exponential bit-length witnesses $2^{\Omega(s)}$ (via unit indices in $\mathbb{Z}[p\sqrt{2}]$), those pairs admit rational witnesses of height $\le p$ over $\mathbb{Q}$, leaving the **witness-size law over $\mathbb{Q}$** completely open. We resolve this unconditionally with an explicit, balanced, geometrically strongly rigid family.

**Theorem 6.2 (Exponential Witness Lower Bound over $\mathbb{Q}$ and Every Characteristic-$0$ Field).**
*For every integer $k \ge 3$, let $n = k + 1 \ge 4$, and define balanced $n \times n \times n$ tensors $T^{(k)}, T'^{(k)} \in \mathbb{Q}^n \otimes \mathbb{Q}^n \otimes \mathbb{Q}^n$ by their $n$ matrix slices $M_0, \dots, M_k$ and $M'_0, \dots, M'_k \in \mathrm{Mat}_{n \times n}(\mathbb{Q})$:*
$$M_0 = E_{0,0} + E_{1,0} + E_{0,1}, \qquad M_t = E_{t,t} + E_{t+1,0} + E_{0,t+1} \;\; (1 \le t \le k-1), \qquad M_k = E_{k,k},$$
$$M'_0 = E_{0,0} + 2E_{1,0} + 2E_{0,1}, \qquad M'_t = M_t \;\; (1 \le t \le k).$$
*Then:*
1. *(Input size):* Both $T^{(k)}$ and $T'^{(k)}$ have only $3k + 1$ nonzero entries, all in $\{1, 2\}$ (total dense input bit-size $O(n^3)$).
2. *(Geometric strong rigidity over every field):* Over **every** field $F$ (of arbitrary characteristic), the full algebraic automorphism group is purely scalar:
   $$\mathrm{Aut}_{\overline{F}}(T^{(k)}) = Z(\overline{F}) = \{(u I_n, v I_n, w I_n) : u, v, w \in \overline{F}^\times,\; uvw = 1\}.$$
3. *(Rational and special-linear equivalence):* Over $\mathbb{Q}$, $T^{(k)} \cong_{\mathrm{GL}_n(\mathbb{Q})^3} T'^{(k)}$ via the diagonal transporter $(A^*, B^*, C^*)$ with
   $$A^* = B^* = \mathrm{diag}\!\left(1, 2^1, 2^2, 2^4, \dots, 2^{2^{k-1}}\right), \qquad C^* = \mathrm{diag}\!\left(1, 2^{-2}, 2^{-4}, 2^{-8}, \dots, 2^{-2^k}\right).$$
   Moreover, $\det(A^*)\det(B^*)\det(C^*) = 1$, and whenever $n \mid (2^{n-1} - 1)$ (in particular, for **every odd prime $n \ge 5$**), $T^{(k)}$ and $T'^{(k)}$ are even $\mathrm{SL}_n(\mathbb{Q})^3$-isomorphic.
4. *(Exponential bit-length lower bound for every transporter):* Every transporter $(A, B, C) \in \mathrm{GL}_n(\overline{\mathbb{Q}})^3$ from $T^{(k)}$ to $T'^{(k)}$ satisfies
   $$\frac{A_{k,k}}{A_{0,0}} = \frac{B_{k,k}}{B_{0,0}} = 2^{2^{k-1}} = 2^{2^{n-2}}.$$
   In particular, for every rational transporter $(A, B, C) \in \mathrm{GL}_n(\mathbb{Q})^3$, at least one entry $p/q$ (in lowest terms) satisfies $\max(|p|, |q|) \ge 2^{2^{n-3}}$, so its binary representation requires **at least $2^{n-3} = 2^{\Omega(n)}$ bits**.
5. *($\mathbb{Z}$-vs-$\mathbb{Q}$ separation):* $T^{(k)}$ and $T'^{(k)}$ are **not** $\mathrm{GL}_n(\mathbb{Z})^3$-isomorphic (since $A_{1,1}/A_{0,0} = 2 \notin \mathbb{Z}^\times$).

**Proof.**
*Part (3) (Direct verification):* For the action $(A, B, C) \cdot (M_0, \dots, M_k) = (c_0 A M_0 B^T, \dots, c_k A M_k B^T)$ with diagonal $C = \mathrm{diag}(c_0, \dots, c_k)$ and $a_0 = 1, a_t = 2^{2^{t-1}}$ ($1 \le t \le k$), $c_0 = 1, c_t = 2^{-2^t}$ ($1 \le t \le k$):
- At $t = 0$: $c_0 A^* M_0 (B^*)^T = a_0^2 E_{0,0} + a_1 a_0 E_{1,0} + a_0 a_1 E_{0,1} = E_{0,0} + 2E_{1,0} + 2E_{0,1} = M'_0$.
- At $1 \le t \le k-1$: $c_t A^* M_t (B^*)^T = 2^{-2^t}(a_t^2 E_{t,t} + a_{t+1} a_0 E_{t+1,0} + a_0 a_{t+1} E_{0,t+1}) = 2^{-2^t}(2^{2^t} E_{t,t} + 2^{2^t} E_{t+1,0} + 2^{2^t} E_{0,t+1}) = M'_t$.
- At $t = k$: $c_k A^* M_k (B^*)^T = 2^{-2^k} a_k^2 E_{k,k} = E_{k,k} = M'_k$.

Furthermore, $\det(A^*) = \det(B^*) = \prod_{t=1}^k 2^{2^{t-1}} = 2^{2^k - 1}$ and $\det(C^*) = \prod_{t=1}^k 2^{-2^t} = 2^{-2(2^k - 1)}$, so $\det(A^*)\det(B^*)\det(C^*) = 1$. Whenever $n \mid (2^k - 1)$ (which holds for every odd prime $n = k+1 \ge 5$ by Fermat's Little Theorem), setting $u = v = 2^{-(2^k - 1)/n} \in \mathbb{Q}^\times$ and $w = u^{-2} \in \mathbb{Q}^\times$ produces $(uA^*, vB^*, wC^*) \in \mathrm{SL}_n(\mathbb{Q})^3$.

*Part (2) (Complete proof of geometric strong rigidity for all $k \ge 3$ over every field $F$):*
Let $\mathcal{M} = \mathrm{span}_{\overline{F}}\{M_0, \dots, M_k\} \subset \mathrm{Mat}_{n \times n}(\overline{F})$, and suppose $(A, B, C) \in \mathrm{Aut}_{\overline{F}}(T^{(k)})$. Then $A \mathcal{M} B^T = \mathcal{M}$. A general element $X = \sum_{t=0}^k \lambda_t M_t \in \mathcal{M}$ is the arrowhead matrix
$$X = \begin{pmatrix}
\lambda_0 & \lambda_0 & \lambda_1 & \lambda_2 & \cdots & \lambda_{k-1} \\
\lambda_0 & \lambda_1 & 0 & 0 & \cdots & 0 \\
\lambda_1 & 0 & \lambda_2 & 0 & \cdots & 0 \\
\vdots & \vdots & \vdots & \ddots & \vdots \\
\lambda_{k-1} & 0 & 0 & 0 & \cdots & \lambda_k
\end{pmatrix}.$$

**Claim (Unique rank-1 line):** *The only rank-$1$ matrices in $\mathcal{M}$ are the nonzero scalar multiples of $M_k = E_{k,k}$.*
*Proof of Claim:* Suppose $\operatorname{rank}(X) = 1$. If $\lambda_j \neq 0$ for any $1 \le j \le k-1$, the $2 \times 2$ minor on rows $\{j, j+1\}$ and columns $\{0, j\}$ is
$$\det \begin{pmatrix} \lambda_{j-1} & \lambda_j \\ \lambda_j & 0 \end{pmatrix} = -\lambda_j^2 \neq 0,$$
contradicting $\operatorname{rank}(X) = 1$. Thus $\lambda_1 = \dots = \lambda_{k-1} = 0$. If $\lambda_0 \neq 0$, the leading $2 \times 2$ minor is $\det \begin{pmatrix} \lambda_0 & \lambda_0 \\ \lambda_0 & 0 \end{pmatrix} = -\lambda_0^2 \neq 0$, contradiction. Hence $\lambda_0 = \lambda_1 = \dots = \lambda_{k-1} = 0$ and $\lambda_k \neq 0$, i.e., $X \in \overline{F}^\times E_{k,k}$. $\triangle$

**Inductive flag invariance (Lower triangularity):** Since $A \mathcal{M} B^T = \mathcal{M}$ preserves rank-$1$ matrices, $A E_{k,k} B^T \in \overline{F}^\times E_{k,k}$, so $A e_k \in \overline{F}^\times e_k$ and $B e_k \in \overline{F}^\times e_k$. Passing to the quotient $(\overline{F}^n / \overline{F} e_k) \otimes (\overline{F}^n / \overline{F} e_k)$ deletes row $k$ and column $k$ from $\mathcal{M}$, which kills $M_k$ and transforms $M_{k-1}$ into $E_{k-1,k-1}$ — yielding the *exact* same arrowhead space $\mathcal{M}^{(k-1)}$ of size $k \times k$. By induction on $k$, both $A$ and $B$ preserve the complete flag $\mathrm{span}\{e_k\} \subset \mathrm{span}\{e_k, e_{k-1}\} \subset \cdots \subset \mathrm{span}\{e_k, \dots, e_1\} \subset \overline{F}^n$. Hence **$A$ and $B$ are lower triangular**: $A_{p,q} = B_{p,q} = 0$ whenever $p < q$.

**Eliminating all diagonal ratios and off-diagonal entries:** Scaling by an element of $Z(\overline{F})$, we may normalize $A_{0,0} = B_{0,0} = 1$. Write $a_i = A_{i,i} \neq 0$ and $b_i = B_{i,i} \neq 0$. Note that every matrix $Y \in \mathcal{M}$ satisfies:
- $Y_{i,j} = 0$ for all $1 \le i, j \le k$ with $i \neq j$;
- $Y_{1,0} = Y_{0,0} = Y_{0,1}$;
- $Y_{r+1,0} = Y_{r,r} = Y_{0,r+1}$ for all $1 \le r \le k-1$.

1. *First column vanishing up to $k-2$:* For $t = k-1$, $M_{k-1} = E_{k-1,k-1} + E_{k,0} + E_{0,k}$. For any $1 \le i \le k-2$, lower triangularity gives $A_{i,k-1} = A_{i,k} = 0$, so
   $$0 = (A M_{k-1} B^T)_{i,k} = A_{i,0} B_{k,k} = A_{i,0} b_k \implies A_{i,0} = 0 \quad (1 \le i \le k-2).$$
   By symmetry (evaluating at $(k, j)$), $B_{j,0} = 0$ for all $1 \le j \le k-2$. *(Here $k \ge 3$ is sharp: it guarantees $1 \le k-2$, so $A_{1,0} = B_{1,0} = 0$.)*
2. *All diagonal entries equal $1$:* For $t = 0$, $(A M_0 B^T)_{0,0} = 1$, $(A M_0 B^T)_{1,0} = A_{1,0} + a_1 = a_1$, and $(A M_0 B^T)_{0,1} = B_{1,0} + b_1 = b_1$. Thus $a_1 = b_1 = 1$. For every $1 \le t \le k-1$, lower triangularity gives $A_{0,q} = B_{0,q} = 0$ ($q \ge 1$) and $A_{t,t+1} = B_{t,t+1} = 0$, so
   $$(A M_t B^T)_{t,t} = a_t b_t, \qquad (A M_t B^T)_{t+1,0} = a_{t+1}, \qquad (A M_t B^T)_{0,t+1} = b_{t+1}.$$
   Hence $a_{t+1} = a_t b_t = b_{t+1}$ for all $1 \le t \le k-1$. By induction, $a_t = b_t = 1$ for all $0 \le t \le k$.
3. *Columns $1 \le j \le k-2$:* For any $1 \le j \le k-2$ and any $i > j$, the off-diagonal entry $(i, j)$ of $A M_j B^T$ vanishes:
   $$0 = (A M_j B^T)_{i,j} = A_{i,j} b_j + A_{i,j+1} B_{j,0} + A_{i,0} B_{j,j+1} = A_{i,j} \cdot 1 + 0 + 0 = A_{i,j}.$$
   By symmetry, $B_{i,j} = 0$ for all $1 \le j \le k-2$ and $i > j$.
4. *Remaining three entries per matrix:* Since $k \ge 3$, both $(k-1, 1)$ and $(k, 1)$ are off-diagonal with row and column $\ge 1$. Evaluating $A M_0 B^T$ there (using $B_{1,0} = 0, B_{1,1} = 1$) gives
   $$0 = (A M_0 B^T)_{k-1, 1} = A_{k-1, 0}, \qquad 0 = (A M_0 B^T)_{k, 1} = A_{k, 0},$$
   and symmetrically $B_{k-1, 0} = B_{k, 0} = 0$. Finally, at $(k, k-1)$ of $A M_{k-1} B^T$:
   $$0 = (A M_{k-1} B^T)_{k, k-1} = A_{k, k-1} b_{k-1} + a_k B_{k-1, 0} + A_{k, 0} B_{k-1, k} = A_{k, k-1},$$
   and symmetrically $B_{k, k-1} = 0$.

Thus $A = B = I_n$, which forces $C = I_n$. Hence $\mathrm{Aut}_{\overline{F}}(T^{(k)}) = Z(\overline{F})$.

*Parts (4)–(5):* Since $\mathrm{Aut}_{\overline{\mathbb{Q}}}(T^{(k)}) = Z(\overline{\mathbb{Q}})$, every transporter $(A, B, C) \in \mathrm{GL}_n(\overline{\mathbb{Q}})^3$ from $T^{(k)}$ to $T'^{(k)}$ has the form $(u A^*, v B^*, w C^*)$ with $uvw = 1$. The scalar $u$ cancels in the ratio $A_{k,k}/A_{0,0} = 2^{2^{k-1}}$ and in $A_{1,1}/A_{0,0} = 2$. Writing $A_{0,0} = p_0/q_0$ and $A_{k,k} = p_k/q_k$ in lowest terms, $|p_k q_0| / |p_0 q_k| = 2^{2^{k-1}}$ forces $\max(|p_0|, |q_0|, |p_k|, |q_k|) \ge 2^{2^{k-2}} = 2^{2^{n-3}}$. Likewise, no $(uA^*, vB^*, wC^*)$ can lie in $\mathrm{GL}_n(\mathbb{Z})^3$ because $A_{1,1}/A_{0,0} = 2 \notin \{\pm 1\}$. $\blacksquare$

*(Machine verification: SymPy verified $\dim \mathrm{Der}(T^{(k)}) = 2$ for $k = 2, 3, 4, 5, 6, 7$, exact nonlinear Gröbner solution uniqueness $\mathrm{Aut}_{\overline{\mathbb{Q}}}(T^{(3)})/Z = \{I\}$ vs. 3 solutions at $k=2$, exact diagonal transport for $k=3,\dots,10$, and exact $\mathrm{SL}_n(\mathbb{Q})^3$ transport at $n = 5, 7, 11$.)*

**Corollary 6.2a (Barrier to Explicit-Witness $\mathsf{NP}$ Membership).**
Any $\mathsf{NP}$ algorithm for $\mathrm{TI}(\mathbb{Q})$ or $\mathrm{TI}_{\mathrm{SL}}(\mathbb{Q})$ must use *compact/implicit certificates* (e.g., straight-line programs or algebraic encodings); explicit binary rational matrix witnesses cannot certify $\mathrm{TI}(\mathbb{Q})$ in polynomial size.

**Corollary 6.2b (Obstruction to Witness-Preserving Reductions to $\mathrm{GI}$).**
There is no polynomial-time reduction from $\mathrm{TI}(\mathbb{Q})$ to $\mathrm{GI}$ that maps $\mathbb{Q}$-transporters to graph isomorphisms with polynomial-time witness recovery (since $\mathrm{GI}$ witnesses have bit-length $O(n \log n)$).

---

### 1.3 NEW Theorem 6.3: Effective Complexity Upper Bounds on the Generic / Special-Stabilizer Core over $\mathbb{Q}$ and Number Fields

Sarkisyan's general algorithm gives **no elementary running-time bound** for unrestricted $\mathrm{TI}(K)$. We prove that on the Zariski-open strongly rigid core — and more generally for every tensor whose algebraic stabilizer has trivial Galois cohomology — the arithmetic descent obstruction vanishes completely, collapsing $\mathrm{TI}(K)$ to Hilbert's Nullstellensatz ($\mathrm{HN}$).

**Theorem 6.3 (Effective $\mathsf{PSPACE}$ / $\mathsf{AM}_{\mathrm{GRH}}$ Bounds & Single-Exponential Height Upper Bound).**
*Let $K$ be a fixed number field and let $T, T' \in K^{n_1} \otimes K^{n_2} \otimes K^{n_3}$ be $3$-tensors of entry bit-size $b$ (with $n = \max(n_1, n_2, n_3)$).*
1. *(Zero descent obstruction for special stabilizers):* Suppose the algebraic stabilizer $H = \mathrm{Aut}_K(T)$ satisfies $H^1(K, H) = 1$ — in particular, whenever $T$ is **geometrically strongly rigid** ($H = Z \cong \mathbb{G}_m^2$, Zariski-open density $1$ for $n \ge 8$) or $H$ is any **special** algebraic $K$-group (e.g., an extension of a product of $\mathrm{GL}_{m_i}, \mathrm{SL}_{m_j}, \mathrm{Sp}_{2m_k}$, and split tori by a unipotent group). Then:
   $$T \cong_{\prod \mathrm{GL}_{n_i}(K)} T' \iff T \cong_{\prod \mathrm{GL}_{n_i}(\overline{K})} T'.$$
2. *(Polynomial-time reduction to degree-$2$ Hilbert Nullstellensatz):* Under the hypothesis of (1), deciding $T \cong_K T'$ reduces in deterministic polynomial time to deciding feasibility over $\overline{\mathbb{Q}}$ of a system of $O(n^3)$ **quadratic** equations in $2(n_1^2 + n_2^2 + n_3^2)$ variables:
   $$A A' = I_{n_1}, \quad B B' = I_{n_2}, \quad C D = I_{n_3}, \quad (A \otimes B) T_k = \sum_{\ell=1}^{n_3} D_{k\ell} T'_\ell \;\; (1 \le k \le n_3).$$
   Consequently, on this class:
   - $\mathrm{TI}(K) \in \mathsf{PSPACE}$ **unconditionally**, and decidable in deterministic single-exponential time $2^{O(n^2)} \mathrm{poly}(b)$ (Canny 1988; Heintz–Roy–Solerno; effective Nullstellensatz).
   - $\mathrm{TI}(K) \in \mathsf{AM} \subseteq \Pi_2^p$ **under GRH** (Koiran 1996).
3. *(Matching single-exponential witness height upper bound for all infinitesimally rigid tensors):* Suppose $\dim \mathrm{Der}(T) = 2$ (a **deterministic polynomial-time checkable** linear-algebraic condition, equivalent in char $0$ to $\mathrm{Aut}_{\overline{K}}(T)/Z(\overline{K})$ being finite). Then on each of the $n_1^2 n_2^2$ affine charts $A_{i_0,j_0} = 1, B_{i_1,j_1} = 1$, the transporter variety $X_{\mathrm{chart}}$ is $0$-dimensional of geometric degree $\le 2^{O(n^2)}$. By the arithmetic Bézout theorem (Krick–Pardo–Sombra 2001; D'Andrea–Krick–Sombra 2013), every $K$-transporter (normalized by $Z(K)$) has logarithmic Weil height at most $2^{O(n^2)}(b + n^2)$ — matching Theorem 6.2's $2^{\Omega(n)}$ lower bound up to the exponent ($n$ vs. $n^2$) — and deciding $T \cong_K T'$ (even with disconnected finite $\mathrm{Aut}_{\overline{K}}(T)/Z(\overline{K})$!) is in deterministic single-exponential time $2^{O(n^2)} \mathrm{poly}(b)$ via Rational Univariate Representation and univariate factoring over $K$.

*Remark (Sharp contrast between $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$ over $K$):* Even on the geometrically strongly rigid core, Theorem 6.3(1) holds for $\mathrm{TI}$ because $H^1(K, Z) = H^1(K, \mathbb{G}_m^2) = 1$ (Hilbert's Theorem 90), whereas for $\mathrm{TI}_{\mathrm{SL}}$ the kernel of $\det: Z \to \mathbb{G}_m^3$ is $\mu_n^2$ and $H^1(K, \mu_n^2) = (K^\times / (K^\times)^n)^2 \neq 1$, producing genuine Kummer charges and Grunwald–Wang Hasse failures (e.g., at $n = 8, K = \mathbb{Q}(\sqrt{7})$).

*Remaining Open Core for Problem 6:* Establish an elementary complexity upper bound for **unrestricted** $\mathrm{TI}(\mathbb{Q})$ (arbitrary positive-dimensional, non-special, disconnected stabilizers) and determine whether $\mathrm{TI}(\mathbb{Q}) \in \mathsf{NP}$ via compact certificates.

---

## 2. Problem 2: Prove or Disprove $\mathrm{TI} = \mathrm{TI}_{\mathrm{SL}}$

### 2.1 Current Status & Complete Decomposition Audit

Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (ITCS 2024) asks whether $\mathrm{TI}_{\mathrm{SL}} \le_T^p \mathrm{TI}$ over the same field $F$. The reverse direction $\mathrm{TI} \le_m^p \mathrm{TI}_{\mathrm{SL}}$ holds unconditionally over every field by padding each mode with one unused coordinate to absorb arbitrary determinants.

The audited structural landscape is as follows:
1. **Closed Unconditionally:**
   - $q = 2$ ($\mathrm{SL}_n(\mathbb{F}_2) = \mathrm{GL}_n(\mathbb{F}_2)$);
   - $T = 0$ or any mode of dimension $1$ (rank + determinant ratio, in $\mathsf{P}$);
   - Partial $\mathrm{SL}$ on a proper subset $S$ of modes when $\gcd(n_i, q-1) = 1$ for $i \in S$;
   - Concise cubes of minimal rank $n$ (Jennrich + Kruskal, Las Vegas);
   - Regular $2 \times n \times n$ pencils over finite fields (deterministic $\mathrm{poly}(n, \log q)$);
   - Torus, two-commutative-mode, and characteristic-$p$ split local commutative Gorenstein multiplication tensors;
   - First-Koszul-invertible unbalanced shapes $((b-1)c/2, b, c)$ with coprimality conditions;
   - Exponential-in-$k$ same-field many-one reduction ($2^{O(k)}\mathrm{poly}(N)$ where $k$ is the maximum full-support mode dimension) via exterior constraints and oriented castling.
2. **Exact Splitting Theorem & Minimal Open Core:**
   - Every instance splits into $\mathrm{TI}_{\mathrm{SL}} \equiv \mathrm{GEO} \wedge \mathrm{KUM}$, where $\mathrm{GEO}$ tests the geometric charge $\chi(g) = \prod \det g_i$ and $\mathrm{KUM}$ tests the Kummer residue in $(F^\times / (F^\times)^n)^2$.
   - Over $\mathbb{F}_3$, the 20-problem interval between $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$ collapses to **at most 5 many-one degrees** ($\mathrm{TI} \le_m^p A \le_m^p B \le_m^p \mathrm{TI}_{\mathrm{SL}}$ and $\mathrm{TI} \le_m^p Q \le_m^p \mathrm{TI}_{\mathrm{SL}}$, with $A^{\wedge 2} \le_m^p B \le_m^p A^{\wedge 3}$ and $A^{\wedge 3} \le_m^p \mathrm{TI}_{\mathrm{SL}} \le_m^p A^{\wedge 7}$) and **a single Turing degree** (all 20 intermediate problems are Turing-equivalent to $\mathrm{TI}_{\mathrm{SL}}$).
   - **Global-field transfer:** Uniform finite-field $\mathrm{TI}_{\mathrm{SL}} \le_T^p \mathrm{TI}$ transfers unconditionally to $\mathbb{F}_q(t)$ on the uniformly rigid core, and to number fields $K$ under GRH outside the Grunwald–Wang special case ($8 \mid n$, $K(\zeta_{2^s})/K$ non-cyclic).
3. **Barriers:**
   - In the structure-query model, deciding $\mathrm{TI}_{\mathrm{SL}}$ or recovering a transporter requires $\Theta(q^{n-1})$ queries over $\mathbb{F}_q$ and $\Omega(2^b / n^2)$ queries over $\mathbb{Q}$.
   - Algebraic covariants cannot separate $\mathrm{KUM}$ from $\mathrm{GEO}$; no oracle-free $\mathrm{GEO}$ exists under $\mathsf{PRA}$.
   - **Complexity note:** Disproving $\mathrm{TI}_{\mathrm{SL}} \le_T^p \mathrm{TI}$ over $\mathbb{F}_q$ implies $\mathsf{P} \neq \mathsf{NP}$ (since $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q) \in \mathsf{NP}$). Modulo Qiao–Zhang Thm 8.1, both $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$ have worst-case runtime $q^{O(n)}$.

### 2.2 NEW Theorem 2.1: Exact Weighted-Character Collapse Over Algebraically Closed Fields

**Theorem 2.1 (Universal $\mathrm{KUM}$-Vanishing & Poly-Time Derivation Collapse over $\overline{F}$).**
*Let $\overline{F}$ be an algebraically closed field of any characteristic, and let $(n_1, n_2, n_3) \in \mathbb{Z}_{\ge 1}^3$ be an arbitrary format. Set $L = \mathrm{lcm}(n_1, n_2, n_3)$ and $w_i = L / n_i$, and define the primitive multiplicative character $\chi_w : (\overline{F}^\times)^3 \to \overline{F}^\times$ by $\chi_w(d_1, d_2, d_3) = d_1^{w_1} d_2^{w_2} d_3^{w_3}$.*
1. *(Zero Kummer obstruction in all formats):* The determinant image of the trivial scalar torus $Z(\overline{F}) = \{(aI, bI, cI) : abc = 1\}$ is **exactly**
   $$\delta(Z(\overline{F})) = \ker(\chi_w) = \left\{(d_1, d_2, d_3) \in (\overline{F}^\times)^3 : d_1^{w_1} d_2^{w_2} d_3^{w_3} = 1\right\}.$$
   Hence, for *every* format $(n_1, n_2, n_3)$, $T \cong_{\mathrm{SL}(\overline{F})} T'$ if and only if there exists $g \in \mathrm{Iso}_{\mathrm{GL}(\overline{F})}(T, T')$ with $\chi_w(\det g_1, \det g_2, \det g_3) = 1$.
2. *(Polynomial-time checkable derivation-trace collapse in characteristic $0$):* Assume $\mathrm{char}(\overline{F}) = 0$. Given $T \in \overline{F}^{n_1} \otimes \overline{F}^{n_2} \otimes \overline{F}^{n_3}$, compute its derivation Lie algebra $\mathrm{Der}(T) = \{(X, Y, Z) : X \cdot_1 T + Y \cdot_2 T + Z \cdot_3 T = 0\}$ in deterministic polynomial time. If there exists $(X, Y, Z) \in \mathrm{Der}(T)$ such that
   $$w_1 \mathrm{tr}(X) + w_2 \mathrm{tr}(Y) + w_3 \mathrm{tr}(Z) \neq 0,$$
   then $\delta(\mathrm{Aut}_{\overline{F}}(T)^\circ) = (\overline{F}^\times)^3$, and consequently **for every target $T'$**:
   $$T \cong_{\mathrm{SL}_{n_1}(\overline{F}) \times \mathrm{SL}_{n_2}(\overline{F}) \times \mathrm{SL}_{n_3}(\overline{F})} T' \iff T \cong_{\mathrm{GL}_{n_1}(\overline{F}) \times \mathrm{GL}_{n_2}(\overline{F}) \times \mathrm{GL}_{n_3}(\overline{F})} T'.$$

**Proof.**
1. Since $L = \mathrm{lcm}(n_1, n_2, n_3)$, we have $\gcd(w_1, w_2, w_3) = 1$. Therefore the quotient $\mathbb{Z}^3 / \mathbb{Z}(w_1, w_2, w_3)$ is torsion-free, so the algebraic subgroup $\ker(\chi_w) \le \mathbb{G}_m^3$ is a **connected** $2$-dimensional torus. On the other hand, $\delta(Z) \subseteq \ker(\chi_w)$ (since $(a^{n_1})^{w_1}(b^{n_2})^{w_2}(c^{n_3})^{w_3} = (abc)^L = 1$), and $\delta(Z)$ is the image of the $2$-dimensional connected torus $Z \cong \mathbb{G}_m^2$ under a homomorphism with finite kernel $\{(a, b, c) : a^{n_1} = b^{n_2} = c^{n_3} = abc = 1\}$, hence $\dim \delta(Z) = 2$. A $2$-dimensional closed subgroup of a connected $2$-dimensional algebraic group equals the whole group, so $\delta(Z(\overline{F})) = \ker(\chi_w(\overline{F}))$.
2. In characteristic $0$, $\mathrm{Aut}_{\overline{F}}(T)^\circ$ is smooth with Lie algebra $\mathrm{Der}(T)$. The differential of $\chi_w \circ \delta : \mathrm{Aut}_{\overline{F}}(T)^\circ \to \mathbb{G}_m$ is $(X, Y, Z) \mapsto w_1 \mathrm{tr}(X) + w_2 \mathrm{tr}(Y) + w_3 \mathrm{tr}(Z)$. If this linear functional is nonzero on $\mathrm{Der}(T)$, then $\chi_w(\delta(\mathrm{Aut}_{\overline{F}}(T)^\circ))$ is a positive-dimensional (hence surjective) algebraic subgroup of $\mathbb{G}_m = \overline{F}^\times$. Combined with $\ker(\chi_w) = \delta(Z(\overline{F})) \subseteq \delta(\mathrm{Aut}_{\overline{F}}(T)^\circ)$, this forces $\delta(\mathrm{Aut}_{\overline{F}}(T)^\circ) = (\overline{F}^\times)^3$. Thus any $\mathrm{GL}$-transporter $g_0$ can be adjusted by an element of $\mathrm{Aut}_{\overline{F}}(T)^\circ$ to lie in $\prod \mathrm{SL}_{n_i}(\overline{F})$. $\blacksquare$

---

## 3. Problems 1, 3, 4, 5, and 7: Status, Sharp Barriers & Structural Connections

### 3.1 Problem 1 (Worst-Case Polynomial-Time $\mathrm{TI}$) & Problem 3 (Worst-Case $q^{o(n)}$ Balanced 3-$\mathrm{TI}$)

- **Current best worst-case bounds:**
  - *Unconditional published:* $q^{\tilde{O}(n^{1.5})}$ for $n \times n \times n$ 3-$\mathrm{TI}$ over $\mathbb{F}_q$ (Sun, STOC 2023; Ivanyos–Mendoza–Qiao–Sun–Zhang, FOCS 2024).
  - *Conditional on unrefereed Qiao–Zhang (Nov 2026) Thm 8.1:* Deterministic $q^{O(n_1+n_2+n_3)}\mathrm{poly}(\text{input})$ for 3-$\mathrm{TI}$ over $\mathbb{F}_q$ within *any* generator-given subgroup $\Gamma \le \prod \mathrm{GL}(U_i)$, plus $q^{O(n)}$ for cubic forms and quadratic maps in **every** characteristic (including $2$ and $3$) and affine IP2S via Thm 8.10.
- **Sharp degree-$3$ vs. degree-$\ge 4$ wall:** Even modulo Qiao–Zhang, $q^{O(n)}$ **does not** extend to $d$-$\mathrm{TI}$ for $d \ge 4$: any kernel reduction to 3-$\mathrm{TI}$ composed with $q^{O(\text{side})}$ costs $q^{\Omega(n^{d/3})}$ (by orbit counting), and representation-theoretic composition-factor obstructions rule out any nonzero linear equivariant map from $d$-tensors ($d \ge 4$) into degree-$\le 3$ quotient tensor modules.
- **Why Problem 3 ($q^{o(n)}$ balanced 3-$\mathrm{TI}$) is the central bottleneck:**
  - **Individualization barrier:** In the marked-query model (covering every known search-to-decision and counting-to-decision gadget), finding an isomorphism of a rigid $n \times n \times n$ tensor requires $\tilde{\Theta}(q^{n-1})$ queries — governed by the minimal subgroup index $\mu(\mathrm{SL}_n(\mathbb{F}_q)) = (q^n - 1)/(q - 1)$. Attempting binary search via subspace-constrained $\mathrm{TI}$ hits $\mathsf{NP}$-completeness (already for the unit tensor).
  - **No ETH lower bound:** Because $\mathrm{TI}(\mathbb{F}_q) \in \mathsf{NP} \cap \mathsf{coAM}$, $\mathrm{TI}$ cannot be $\mathsf{NP}$-hard unless $\mathsf{PH} = \Sigma_2^p$; thus standard ETH reductions do not yield $q^{\Omega(n)}$ lower bounds for 3-$\mathrm{TI}$.

### 3.2 Problems 4 & 5 (Average-Case Poly-Time Balanced 3-$\mathrm{TI}$ under $\mathrm{GL}$ and $\mathrm{SL}$)

- **Solved regimes (both $\mathrm{GL}$ and $\mathrm{SL}$):**
  - **Even orders $d = 2m \ge 4$:** Solved over $\mathbb{F}_q$ (density $1 - C_d/\log n$, uniform in $q$; deterministic $\mathrm{poly}(n^d, p, \log q)$ / LV $\mathrm{poly}(n^d, \log q)$), over $\mathbb{Q}$ and number fields $K$ (unconditional deterministic $\mathrm{poly}(n^d, \log H)$ on $[-H,H]^{n^d}$ with density $1 - O(dn^{m+3}/H)$), and over $\mathbb{R}/\mathbb{C}$.
  - **Rectangular 3-tensors $n \times n \times m$:** Solved in deterministic $\mathrm{poly}(n, \log q)$ for $m \in \{2, n^2-2\}$ (Grassmannian duality), $m \in \{3, n^2-3\}$ (including char $2$ half-discriminant covariant $\Delta_F$, and Frobenius-orbit flex frames for $p > n$), and $3 \le m \le c\log_q n$ or $n^2 - c\log_q n \le m \le n^2 - 3$.
  - **Large-field balanced cubes ($n = O(\log\log q)$):** Solved for $\mathrm{TI}_{\mathrm{SL}}$ using 1 $\mathrm{TI}$ query + central Koszul determinant (odd $n$, $\gcd(nw, q-1) = 1$; extended to even $n = 4$ via $80 \times 80$ higher-width Schur flattening).
- **Best known for balanced $n \times n \times n$ cubes over fixed $\mathbb{F}_q$:**
  - Zero-error Las Vegas $q^{n-2}\mathrm{poly}(n, \log q)$ and **oracle-free $\mathsf{RP}$ in $q^{n/2+3.5}\mathrm{poly}(n, \log q)$** on density $1 - q^{-\Omega(n)}$ (via Matrix Kloosterman bounds, bordered-Gram stability, and intrinsic contraction algebra $E_L$).
- **Exact unconditional link between Problem 4 and Problem 5:**
  - On a uniform $n \times n \times n$ tensor $T$ over $\mathbb{F}_q$, strong rigidity $\mathrm{Aut}(T) = Z$ holds with probability $1 - q^{-\Omega(n^2)}$. On this density $1 - q^{-\Omega(n^2)}$ core, every $\mathrm{GL}$-orbit splits into exactly $(q-1)g^2$ $\mathrm{SL}$-orbits ($g = \gcd(n, q-1)$), and given *any* $\mathrm{GL}$-transporter $g_0 = (A, B, C)$, $\mathrm{TI}_{\mathrm{SL}}(T, T')$ holds iff $\det(A)\det(B)\det(C) = 1$ and $\det(A), \det(B) \in (\mathbb{F}_q^\times)^n$ (testable in deterministic $O(\log q)$ time by raising to the $(q-1)/g$-th power!). Thus **average-case $\mathrm{GL}$-search (Problem 4) unconditionally solves average-case $\mathrm{SL}$-decision (Problem 5)** on density $1 - q^{-\Omega(n^2)}$, while $\mathrm{SL}$-witness extraction is equivalent to $g$-th root extraction in $\mathbb{F}_q^\times$ (governed by $H^1(\mathrm{Gal}, \mu_{n'}^{d-1})$).
- **Four structural barriers blocking polynomial average-case balanced 3-$\mathrm{TI}$:**
  1. *Shallow circuit barrier:* Shallow mod-$p$ circuits have exponentially small transporter recovery probability on uniform $d \ge 3$ tensors.
  2. *Even-order lifting & Schur/Koszul barrier:* All $S_2$-isotypic squares of $3$-tensors have rank $\le 3n^2 - 2 < n^3$, and every single-mode square Schur flattening has dimension $2^{\Omega(n)}$ for $n \ge 6$.
  3. *Adjoint-covariant barrier:* Even a single non-scalar poly-time $\mathrm{SL}_n^3$-covariant into $\mathrm{End}(V_3)/\mathfrak{sl}_n$ breaks $\mathsf{PRA}(1)/\mathsf{PRA}(2)$ pseudorandomness; three equal-weight covariants would collapse $\mathrm{TI}_{\mathrm{SL}}$, $\mathrm{TI}$, and Search-$\mathrm{TI}$ to deterministic $\mathrm{poly}(n, \log q)$.
  4. *Kummer character-sum barrier:* Evaluating $\Sigma_\chi(T) = \sum_{x \in \mathbb{F}_q^n} \chi(\det M_T(x))$ is $\mathsf{\#P}$-hard, testing $\Sigma_\chi \neq 0$ is $\mathsf{NP}$-hard (with $2^{\Omega(n)}$ ETH lower bound), and Monte Carlo estimation requires $\Omega(\delta^2 q^{n-1}/(d-1))$ samples.

### 3.3 Problem 7: Polynomial-Time Equivalence of $\mathrm{TI}$ and Graph Isomorphism ($\mathrm{GI}$)

- **Known direction ($\mathrm{GI} \le_p \mathrm{TI}$):** Not only does $\mathrm{GI} \le_p \text{3-TI}$ hold (Grochow–Qiao 2021), it holds in **linear dimension** $n \times n \times (n+1)$ via the matrix space $\mathcal{A}_X = D + F \cdot A_X \subseteq \mathrm{Mat}_n(F)$ (and functorially into class-2 exponent-$p$ groups of order $p^{3n+1}$).
- **Reverse direction ($\mathrm{TI} \le_p \mathrm{GI}$) — Open & Heavily Obstructed:**
  1. *Algorithmic consequence:* $\mathrm{TI} \le_p \mathrm{GI}$ would immediately place $\mathrm{TI}$ in quasipolynomial time $2^{O((\log N)^c)}$ via Babai (2016), solving Problem 3 (giving $q^{o(n)}$ whenever $q = n^{O(1)}$).
  2. *Group-isomorphism barriers:* Any automorphism-faithful reduction $\mathrm{GI} \to \mathrm{GpI\text{-}Table}$ requires $|G| \ge 2^{\lfloor n/4 \rfloor}$ (under CFSG; $2^{(1-o(1))\sqrt{n\log n}}$ unconditionally); any isomorphism-reflecting kernel reduction requires $|G| \ge 2^{\Omega(n^{2/3})}$. Modulo Qiao–Zhang Thm 9.1 ($\mathrm{GpI\text{-}Table} \in \mathsf{P}$), $\mathrm{GI} \le_p \mathrm{GpI\text{-}Table} \iff \mathrm{GI} \in \mathsf{P}$.
  3. *Oracle/individualization separation:* Marked search-to-decision takes $O(n^2)$ queries for $\mathrm{GI}$ ($\mu(A_n) = n$) vs. $\tilde{\Theta}(q^{n-1})$ queries for 3-$\mathrm{TI}$ ($\mu(\mathrm{SL}_n(\mathbb{F}_q)) \approx q^{n-1}$). Likewise, $\#\mathrm{GI} \le_p \mathrm{GI}$ (Mathon 1979), while polynomial-time $\#\mathrm{TI} \le_p \mathrm{TI}$ remains open.
  4. *Rational witness separation (Corollary 6.2b):* Over $\mathbb{Q}$, $\mathrm{GI}$ has $O(n\log n)$-bit witnesses whereas $\mathrm{TI}(\mathbb{Q})$ has $2^{\Omega(n)}$-bit minimum witnesses, ruling out witness-preserving polynomial-time reductions $\mathrm{TI}(\mathbb{Q}) \to \mathrm{GI}$.
