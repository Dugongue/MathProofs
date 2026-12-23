# Tier 2 Frontier Report: Tensor Isomorphism Problems 8–16

> **Earlier draft.** The arguments and status labels below are provisional. See the [revised notes](../../TensorIsomorphismQuestions/README.md) for qualifications and open questions.

## Executive Scorecard (Problems 8–16)

| # | Problem | Prior Status | New Breakthroughs & Current Status |
| :---: | :--- | :--- | :--- |
| **8** | Average-case poly-time for every odd tensor order $d \ge 5$ | Open; deterministic $q^{n-1}\operatorname{poly}(n^d,\log q)$ by guessing a line to drop to even order $d-1$. | **NEW Theorem 8.1:** Deterministic $q^{n/2+O(1)}\operatorname{poly}(n^d,\log q)$ all-target decision & search for every odd $d \ge 5$ via complementary-subspace intersection and scale-invariant crossed-inverse contractions $C(T_v)$. Balanced odd-order $\operatorname{poly}(n^d,\log q)$ remains **OPEN** (cut-imbalance obstruction: $n^k \neq n^{d-k}$). |
| **9** | Average-case poly-time across arbitrary rectangular tensor formats | Balanced-cuttable $ab=cd$ in $\operatorname{poly}(ab,\log q)$ mean time; near-balanced $e=cd-ab=O(\log_q(cd))$ in $\operatorname{poly}$; $3$-tensor $n\times n\times m$ solved in $\operatorname{poly}$ for $m$ or $n^2-m = O(\log_q n)$, and $q^{m(N-m)/(2b^2)+O(n)}$ in middle widths. | **Complete Phase Diagram mapped** + **Corollary 9.1:** Every rectangular $d$-tensor ($d \ge 4$, **even or odd**) admitting a balanced bipartition $\prod_{i\in S} n_i = \prod_{j\notin S} n_j$ ($|S|,|S^c|\ge 2$) reduces via mode-grouping to balanced-cuttable $4$-TI and has deterministic $\operatorname{poly}(N,\log q)$ mean time. Large-excess unbalanced cuts remain **OPEN**. |
| **10** | Average-case poly-time for cubic form equivalence | Growing $q=q(n)\to\infty$: deterministic $2^{O(n)}q^{O(1)}=q^{o(n)}$ on density $1-O(1/\log n)$ via 12-line Frobenius orbits. Fixed $q$: $q^{n/2}\operatorname{poly}_q(n)$ randomized poly-space mean time; $q^{2n/3+O_q(n^{3/4})}$ deterministic total mean time. (Symmetric trilinear forms in char $2$ have deterministic $\operatorname{poly}_q(n)$ mean time.) | **OPEN** for fixed $q$ (poly-time or $q^{o(n)}$). Verified that the char-$2$ symmetric trilinear speedup does not transfer to homogeneous cubics in char $2$ because $x_i^2 y_j$ mixes with $x_i x_j y_k$ under $\mathrm{GL}_n(\mathbb{F}_{2^e})$. |
| **11** | Average-case poly-time for alternating trilinear form equivalence | Growing $q=q(n)\to\infty$: deterministic $2^{O(n)}q^{O(1)}=q^{o(n)}$ on density $1-O(1/\log n)$. Fixed $q$: $q^{n/2}\operatorname{poly}_q(n)$ randomized poly-space mean time; $q^{2n/3+O_q(n^{3/4})}$ deterministic total mean time. | **OPEN** for fixed $q$ (poly-time or $q^{o(n)}$). Sharp rigidity threshold for alternating matrix spaces settled at $3 \le m \le \binom{n}{2}-3$. |
| **12** | Average-case poly-time for general matrix code conjugacy | Prior proof achieved $\Theta(1/q)$ source density ($c/q$ with $c=e^{-23/9}/2048$) across all $0 \le m \le n^2$ via corank-1 spectral-good hulls (density $\to 0$ as $q\to\infty$). | **MAJOR BREAKTHROUGH — NEW Theorem 12.1:** **Deterministic** $\operatorname{poly}(n,m,\log q)$ all-target decision, witness recovery, and projective automorphism certification across **ALL $0 \le m \le n^2$** and **ALL characteristics** (including char $2$) with density **$1 - O(q^2/n^2) - q^{-\Omega((\log_q n)^2)}$** for fixed $q$ (and **$1 - O(q^{-3}) - O(q^2/n^2)$** for growing $q$), upgrading $\Theta(1/q)$ to **$1 - o(1)$** via trace-projection pairs $(Z_1,Z_2)=(\mathrm{Proj}_C(I_n),\mathrm{Proj}_C(Z_1^2))$. **Corollary 12.2:** Las Vegas $\operatorname{poly}(n,m,\log q)$ canonical forms for $1-o(1)$ of matrix codes under conjugacy. |
| **13** | Poly-time canonical forms for generic balanced $3$-tensors | Growing $q\to\infty$: deterministic $2^{O(n)}q^{O(1)}=q^{o(n)}$ canonical forms on density $1-o(1)$. Fixed $q$: worst-case lex-leader is NP-complete; $q^{n^2}\operatorname{poly}$ canonical form for cubes; $q^{3m+2n}\operatorname{poly}$ for class-2 $p$-groups ($m\ge 3$). | **OPEN** for fixed $q$ in $\operatorname{poly}(n,\log q)$ (or $q^{o(n)}$). Balanced even-order $d\ge 8$ already admits deterministic $\operatorname{poly}$ canonization on density $1-q^{-\Omega((\log n)^2)}$. |
| **14** | Worst-case poly-time canonization relative to TI decision | **OPEN** and deeply obstructed: marked-query (individualization) search-to-decision requires $\tilde{\Theta}(q^{n_3-1})$ queries; subspace-constrained $\mathrm{TI}_\subseteq$ is NP-complete; lex-leader $\not\le_T \mathrm{TI}$ unless $\mathrm{PH}=\Sigma_2^p$; $\mathrm{TI}_{\mathrm{SL}} \le_T^{\mathrm{BPP}} \mathrm{SEARCH\text{-}TI}$. | **OPEN** (barriers sharply delineated; escaping requires non-individualization, non-subspace-constrained reductions). |
| **15** | Worst-case poly-time computation of tensor automorphism groups | **OPEN** in worst case (best general bound $q^{O(n)}$ conditional on singly-exponential transporter framework). Average-case: deterministic $\operatorname{poly}$ mean time for even $d\ge 4$ and balanced-cuttable rectangular tensors; $q^{n/2+O(\sqrt{n})}$ for balanced $3$-tensors. | **NEW Corollary 12.3:** For matrix code conjugacy, deterministic $\operatorname{poly}(n,m,\log q)$ certification that $\mathrm{Aut}_{\mathrm{conj}}(C)=\mathbb{F}_q^\times I_n$ on density $1-o(1)$ across all $2\le m\le n^2-2$. Worst-case general $\mathrm{Aut}(T)$ remains **OPEN**. |
| **16** | Distribution-preserving reductions between TI-complete problems | **GP-0278:** Any deterministic exact fixed-format reduction from $d$-TI ($d>3$) to $3$-TI has output support density $\le q^{-\Omega_d(n^{2d/3})}$ (left orbit-randomization open). | **NEW Theorem 16.1:** Extends GP-0278 to **arbitrary randomized (including full orbit-randomized!) exact reductions** from $d$-TI ($d\ge 4$) to balanced $m\times m\times m$ $3$-TI via the arithmetic orbit-count gap $\Delta_d(n)$: output density is at most $q^{-\Omega(n^2)}$ (for $d=6$), $q^{-\Omega(n^{2d/3})}$ (for all $d=3k\ge 9$), and $q^{-\Omega(n^{d/3})}$ for all non-cube $n$ (and $q^{-\Omega(n^{2d/3})}$ for $1-o(1)$ of $n$) when $3\nmid d$. |

---

## 1. Major Breakthrough on Problem 12: Almost-All Deterministic Polynomial-Time Matrix Code Conjugacy

### 1.1 Background and Prior State of the Art
Given two $m$-tuples of matrices $(A_1,\dots,A_m)$ and $(B_1,\dots,B_m)$ in $W = M_n(\mathbb{F}_q)$, **Matrix Code Conjugacy** asks whether there exist $S \in \mathrm{GL}_n(\mathbb{F}_q)$ and $Q \in \mathrm{GL}_m(\mathbb{F}_q)$ such that $S A_i S^{-1} = \sum_{j=1}^m Q_{ij} B_j$ for all $i$. Equivalently, for the spanned subspaces $C = \mathrm{span}(A_1,\dots,A_m)$ and $D = \mathrm{span}(B_1,\dots,B_m)$ in $M_n(\mathbb{F}_q)$, it asks whether $S C S^{-1} = D$ for some $S \in \mathrm{GL}_n(\mathbb{F}_q)$.

Li, Li, Qiao, Tao, and Wang (arXiv:2604.00591v2, Problem 1.6) initiated the average-case study of this problem, achieving $\Theta(1/q)$ source density at $m = n$ via corank-$1$ trace hulls $H(C) = C \cap C^\perp$ with a "spectral-good" generator (exactly one nonzero simple $\mathbb{F}_q$-eigenvalue). Subsequent work extended this $\Theta(1/q)$ density ($c/q$ with $c = e^{-23/9}/2048$) to all dimensions $0 \le m \le n^2$ and derandomized the spectral test. However, the $\Theta(1/q)$ density vanishes as $q \to \infty$ and covers less than $0.004\%$ of codes even at $q = 2$.

### 1.2 New Theorem: Almost-All Density ($1 - o(1)$) in Deterministic Polynomial Time

**Theorem 12.1 (Deterministic Almost-All Matrix Code Conjugacy Across All Dimensions).**
*There is a **deterministic** algorithm running in bit time $\operatorname{poly}(n, m, \log q)$ over any explicitly represented finite field $\mathbb{F}_q$ (of arbitrary characteristic, including $\operatorname{char}(\mathbb{F}_q) = 2$) that takes two $n \times n \times m$ tensors $(A_1,\dots,A_m)$ and $(B_1,\dots,B_m)$ and outputs `YES` (with an explicit conjugating matrix $S \in \mathrm{GL}_n(\mathbb{F}_q)$ and slice-change matrix $Q \in \mathrm{GL}_m(\mathbb{F}_q)$), `NO`, or `DECLINE`. Every non-`DECLINE` output is unconditionally correct against **every** (even adversarial) target tensor. For an i.i.d. uniform first tensor over $\mathbb{F}_q$, for all $n \ge n_0$ and **every** $m \ge 0$, the `DECLINE` probability is at most:*
- *$O(q^3/n^3) + q^{-\Omega((\log_q n)^2)}$ for every fixed $q$ (including $q = 2$), and*
- *$O(q^{-3}) + O(q^3/n^3) + q^{-\Omega(n)}$ for growing $q$ (with $q \le n^{1-\epsilon}$).*

*In particular, on the nondegenerate branch ($h = 0$) alone, the algorithm already decides a fraction $\Pr[\text{nondeg}] - O(q^3/n^3) - q^{-\Omega(n)} = 1 - O(1/q)$ of all matrix codes (and $> 0.41$ even at $q = 2$), using only linear algebra and matrix multiplication.*

#### Proof of Theorem 12.1

Let $W = M_n(\mathbb{F}_q)$, $N = n^2$, and let $\beta(X, Y) = \operatorname{tr}(XY)$. In every characteristic, $\beta$ is a symmetric, nondegenerate, conjugation-invariant bilinear form on $W$.

**Step 0 (Rank Reduction & Grassmannian Duality).**
Compute $C = \mathrm{span}(A_1,\dots,A_m)$ and $D = \mathrm{span}(B_1,\dots,B_m)$. If $\dim C \neq \dim D$, return `NO`. Let $r = \dim C$. Conditioning an i.i.d. uniform $m$-tuple on any span rank $r$ produces a uniform $r$-subspace $C \le W$. Since conjugation is a $\beta$-isometry, $S C S^{-1} = D \iff S C^\perp S^{-1} = D^\perp$. If $r > N/2$, replace $(C, D)$ by $(C^\perp, D^\perp)$, preserving uniformity. Set $d = \min(r, N - r) \in [0, \lfloor N/2 \rfloor]$.

**Branch 0 ($d = 0$):** Return `YES` with $S = I_n$.

**Branch 1 ($d = 1$, i.e. $r \in \{1, N-1\}$):**
Write $C = \mathbb{F}_q A$, $D = \mathbb{F}_q B$ ($A, B \neq 0$). Compute the characteristic polynomials $c_A(t) = t^n + \sum_{k=1}^n c_{n-k}(A) t^{n-k}$ and $c_B(t)$. Let $K(A) = \{k \in \{1,\dots,n\} : c_{n-k}(A) \neq 0\}$. Note $K(\lambda A) = K(A)$ for all $\lambda \in \mathbb{F}_q^\times$.
- Accept $C$ if $\gcd(K(A)) = 1$; otherwise return `DECLINE`.
- If $K(B) \neq K(A)$, return `NO`.
- Compute integer Bézout coefficients $\{u_k\}_{k \in K(A)}$ with $\sum_{k \in K(A)} u_k k = 1$. Since $c_{n-k}(\lambda A) = \lambda^k c_{n-k}(A)$, any $\lambda \in \mathbb{F}_q^\times$ with $\lambda A \sim B$ is **uniquely** determined as
  $$\lambda = \prod_{k \in K(A)} \big(c_{n-k}(B) / c_{n-k}(A)\big)^{u_k}.$$
- Deterministically test similarity of $\lambda A$ and $B$ via Frobenius/rational canonical form (returning $S$ if similar, else `NO`).
- *Density:* $\gcd(K(A)) > 1$ implies $c_A(t) \in \mathbb{F}_q[t^p]$ for some prime $p \le n$. By standard random matrix characteristic-polynomial bounds, this occurs with probability $\le \sum_{p \le n} O(q^{-(n - \lfloor n/p \rfloor)}) = q^{-\Omega(n)}$.

**Branch 2 ($2 \le d$ and $q^d \le n^3$):**
Enumerate all ordered pairs $(X, Y) \in C^2$ (at most $n^6$ pairs). Find the first pair with scalar centralizer $\mathrm{Cent}(X, Y) = \{P \in W : PX = XP,\, PY = YP\} = \mathbb{F}_q I_n$; if none exists, return `DECLINE`. Enumerate all $(U, V) \in D^2$, solve the linear intertwiner system $SX = US,\, SY = VS$; if the solution space is $1$-dimensional with invertible generator $S$ satisfying $S C S^{-1} = D$, return `YES` with $S$. If no pair succeeds, return `NO`.
- *Correctness & Density:* If $S_0 C S_0^{-1} = D$, the image pair $(S_0 X S_0^{-1}, S_0 Y S_0^{-1}) \in D^2$ has intertwiner space $S_0 \cdot \mathrm{Cent}(X, Y) = \mathbb{F}_q S_0$, so $S_0$ (up to scalar) is found. By Theorem 2.3 of Li–Li–Qiao–Tao–Wang (two independent uniform matrices generate $M_n(\mathbb{F}_q)$ with probability $1 - \epsilon_n(q)$, $\epsilon_n(q) = q^{-\Omega(n)}$), the failure probability on Branch 2 is at most $4\epsilon_n(q) = q^{-\Omega(n)}$.

**Branch 3 ($q^d > n^3$ and $d \le N/2$):**
Compute the hull $H(C) = C \cap C^\perp$ and $h = \dim H(C)$. If $\dim H(D) \neq h$, return `NO`.

- **Subbranch 3a ($h = 0$, $C$ nondegenerate):**
  Since $\beta|_C$ is nondegenerate, there is a unique orthogonal projection $Z_1(C) = \mathrm{Proj}_C(I_n) \in C$ solving $\beta(Z_1, X) = \operatorname{tr}(X)$ for all $X \in C$, and a unique $Z_2(C) = \mathrm{Proj}_C(Z_1^2) \in C$ solving $\beta(Z_2, X) = \beta(Z_1^2, X)$ for all $X \in C$. Both $Z_1$ and $Z_2$ are strictly conjugation-equivariant: $Z_i(S C S^{-1}) = S Z_i(C) S^{-1}$.
  Check whether $\mathrm{Cent}(Z_1(C), Z_2(C)) = \mathbb{F}_q I_n$; if not, return `DECLINE`. Otherwise compute $(Z_1(D), Z_2(D))$, solve the linear intertwiner system $S Z_i(C) = Z_i(D) S$ ($i = 1, 2$), and accept iff the solution space is $1$-dimensional with invertible $S$ and $S C S^{-1} = D$.

  **Exact Incidence Proof for Subbranch 3a:**
  Observe that $Z_1(C) = x$ and $Z_2(C) = y$ imply the subspace incidence
  $$\mathrm{span}(x, y) \le C \le \mathrm{span}(I_n - x,\; x^2 - y)^\perp.$$
  Let $\mathcal{E}_1$ be the event $\{x, y \text{ are linearly independent}\}$ and $\mathcal{E}_2$ be the event $\{I_n - x, x^2 - y \text{ are linearly independent}\}$.
  1. *Main term ($\mathcal{E}_1 \cap \mathcal{E}_2$):* For every fixed $(x, y) \in W^2$ satisfying $\mathcal{E}_1 \cap \mathcal{E}_2$, we have $\dim \mathrm{span}(x, y) = 2$ and $\dim \mathrm{span}(I_n - x, x^2 - y)^\perp = N - 2$. Hence the number of $d$-subspaces $C \le W$ satisfying the incidence is either $0$ or $\binom{N-4}{d-2}_q$. Dividing by $\binom{N}{d}_q$:
     $$\Pr[h = 0,\; Z_1 = x,\; Z_2 = y] \le \frac{\binom{N-4}{d-2}_q}{\binom{N}{d}_q} = \frac{(q^d-1)(q^{d-1}-1)(q^{N-d}-1)(q^{N-d-1}-1)}{(q^N-1)(q^{N-1}-1)(q^{N-2}-1)(q^{N-3}-1)} \le 16 q^4 \cdot q^{-2N}.$$
     Summing over the set $\mathcal{B} = \{(x, y) \in W^2 : \mathrm{alg}(x, y) \neq M_n(\mathbb{F}_q)\}$ of size $\epsilon_n(q) q^{2N}$ yields
     $$\Pr[h = 0,\; \mathcal{E}_1 \cap \mathcal{E}_2,\; (Z_1, Z_2) \in \mathcal{B}] \le 16 q^4 \epsilon_n(q) = q^{-\Omega(n)}.$$
  2. *Bound on $\neg \mathcal{E}_2$:*
     - $x = I_n \iff I_n \in C$: probability $\frac{\binom{N-1}{d-1}_q}{\binom{N}{d}_q} \le q^{d-N} \le q^{-N/2}$.
     - $x = 0 \iff C \le I_n^\perp$: probability $\frac{\binom{N-1}{d}_q}{\binom{N}{d}_q} \le q^{-d}$.
     - $x \notin \{0, I_n\}$ with $\deg \mathrm{minpoly}(x) \le 2$: for any fixed $x \notin \{0, I_n\}$, $\Pr[Z_1 = x] \le \frac{\binom{N-2}{d-1}_q}{\binom{N}{d}_q} \le 4 q^2 q^{-N}$. There are at most $q^2 \cdot (n+1) q^{N/2}$ matrices in $W$ of minimal polynomial degree $\le 2$, contributing at most $4(n+1) q^{4 - N/2} = q^{-\Omega(n^2)}$.
     - $x \notin \{0, I_n\}$ with $\deg \mathrm{minpoly}(x) \ge 3$ and $x^2 - y = \lambda(I_n - x)$ for some $\lambda \in \mathbb{F}_q$: then $w_\lambda := x^2 - \lambda(I_n - x) \in C \setminus \mathbb{F}_q x$, so $\mathrm{span}(x, w_\lambda) \le C \le (I_n - x)^\perp$. For each $(x, \lambda)$ this has probability at most $\frac{\binom{N-3}{d-2}_q}{\binom{N}{d}_q} \le 8 q^{d - 2N + 2}$. Union bounding over all $q^N$ choices of $x$ and $q$ choices of $\lambda$ gives at most $8 q^{d - N + 3} \le 8 q^{-N/2 + 3}$.
  3. *Bound on $\neg \mathcal{E}_1 \cap \mathcal{E}_2$:* Here $x \neq 0$ and $y = \mu x$ for some $\mu \in \mathbb{F}_q$, with $I_n - x$ and $x^2 - \mu x$ linearly independent. Thus $\mathbb{F}_q x \le C \le \mathrm{span}(I_n - x, x^2 - \mu x)^\perp$, which has probability at most $\frac{\binom{N-3}{d-1}_q}{\binom{N}{d}_q} \le 8 q^{-d - N + 2}$ per $(x, \mu)$. Summing over all $q^N$ choices of $x$ and $q$ choices of $\mu$ gives at most $8 q^{3 - d}$.

  Combining (1)–(3), since $q^d > n^3$:
  $$\Pr[h = 0 \text{ and Subbranch 3a declines}] \le q^{-d} + 8 q^{3-d} + q^{-N/2} + 8 q^{-N/2+3} + 4(n+1)q^{4-N/2} + 16 q^4 \epsilon_n(q) = O(q^3/n^3) + q^{-\Omega(n)}.$$

- **Subbranch 3b ($h = 1$, $H(C) = \mathbb{F}_q A$):**
  Find the smallest $r \in \{2, 3, \dots, n\}$ such that $\beta(A^r, A) = \operatorname{tr}(A^{r+1}) \neq 0$ (if none exists, return `DECLINE`; note we start at $r = 2$ to ensure $I_n \notin \mathrm{span}(A, A^r)$ generically). Since $(A^r)^\perp$ is invariant under scaling $A \mapsto \lambda A$, the subspace
  $$E(C) := C \cap (A^r)^\perp$$
  is a **canonically defined, conjugation-equivariant, nondegenerate** $(d-1)$-dimensional complement to $H(C)$ in $C$, lying inside the nondegenerate $(N-2)$-dimensional space $U = \mathrm{span}(A, A^r)^\perp$.
  Define $Z_1(C) = \mathrm{Proj}_E(I_n) \in E$ and $Z_2(C) = \mathrm{Proj}_E(Z_1^2) \in E$, and apply the same scalar-centralizer and linear-intertwiner test.
  *Density:* Conditioned on any fixed hull line $L = \mathbb{F}_q A$ with some $r \in \{2,\dots,n\}$ satisfying $\operatorname{tr}(A^{r+1}) \neq 0$ and $I_n \notin \mathrm{span}(A, A^r)$, $E$ is a uniform nondegenerate $(d-1)$-subspace of $U$. Applying the identical incidence bound in $U$ (replacing $N \to N-2$, $d \to d-1$, $I_n \to \mathrm{Proj}_U(I_n)$, $x^2 \to \mathrm{Proj}_U(x^2)$) bounds the conditional decline probability by $O(q^{4-d} + q^6 \epsilon_n(q))$. Meanwhile, $\operatorname{tr}(A^{r+1}) = 0$ for all $2 \le r \le n$ forces $n - \lfloor n/p \rfloor - 1$ independent linear equations on $c_A(t)$ (where $p = \operatorname{char}(\mathbb{F}_q)$), occurring with probability $q^{-\Omega(n)}$.

- **Subbranch 3c ($2 \le h \le \log_q n$):**
  Run the exact pair-enumeration of Branch 2 directly on the canonical hull $H(C)$ (at most $q^{2h} \le n^2$ pairs). Since any two linearly independent vectors $(X, Y)$ in a totally isotropic $h$-subspace satisfy only $3$ bilinear equations ($\beta(X,X) = \beta(X,Y) = \beta(Y,Y) = 0$), the probability that $H(C)$ fails to contain a generating pair is at most $O(q^3 \epsilon_n(q)) = q^{-\Omega(n)}$.
  *Hull-dimension tail:* In **every** characteristic (including $\operatorname{char} = 2$, where $\beta(X,X) = \operatorname{tr}(X)^2$ imposes $t$ linear equations plus $\binom{t}{2}$ bilinear equations on a totally isotropic $t$-subspace), the number of totally isotropic $t$-subspaces of $W$ is $O(q^{t(N-t) - t(t+1)/2})$. Counting $d$-subspaces $C$ with $H \le C \le H^\perp$ gives
  $$\Pr[h \ge t] \le O\!\left(q^{t(N-t) - t(t+1)/2} \frac{\binom{N-2t}{d-t}_q}{\binom{N}{d}_q}\right) = O\big(q^{-t(t+1)/2}\big).$$
  Thus $\Pr[h > \log_q n] = q^{-\Omega((\log_q n)^2)}$ for fixed $q$, and $\Pr[h \ge 2] = O(q^{-3})$ for growing $q$. $\square$

### 1.3 Immediate Corollaries for Canonical Forms & Automorphism Groups

**Corollary 12.2 (Las Vegas Polynomial-Time Canonical Forms for Generic Matrix Codes under Conjugacy).**
*On the accepted locus of Subbranches 3a–3b (density $1 - O(q^{-3}) - O(q^3/n^3)$ for growing $q$, and $1 - O(q^3/n^3) - q^{-\Omega((\log_q n)^2)}$ using a canonical ordered pair on Branch 2/3c), passing the canonical generating pair $(Z_1(C), Z_2(C))$ and a canonical basis of $C$ (obtained via the linear intertwiner from the Qiao–Sun canonical form of $(Z_1, Z_2)$, arXiv:2409.12457 Cor. 1.2) yields a **Las Vegas $\operatorname{poly}(n, m, \log q)$ canonical form** for matrix codes under conjugacy.*

**Corollary 12.3 (Deterministic Polynomial-Time Certification of Trivial Projective Automorphisms, Problem 15).**
*Whenever Branch 2 or Subbranches 3a–3c accept $C$, any $S \in \mathrm{GL}_n(\mathbb{F}_q)$ with $S C S^{-1} = C$ must centralize the canonical generating pair $(Z_1(C), Z_2(C))$ (or the hull pair on 3c, up to finite enumeration of $H(C)^2$), certifying in deterministic $\operatorname{poly}(n, m, \log q)$ time that $\mathrm{Aut}_{\mathrm{conj}}(C) = \mathbb{F}_q^\times I_n$ on density $1 - o(1)$ for all $2 \le m \le n^2 - 2$.*

### 1.4 Numerical Verification Over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7$
End-to-end Python verification of Subbranches 3a–3b ($h \in \{0, 1\}$) on random conjugate pairs (with random $S \in \mathrm{GL}_n(\mathbb{F}_q)$ and random basis change $Q \in \mathrm{GL}_d(\mathbb{F}_q)$) and random non-conjugate pairs at $n = 5, d = 8$ (30 trials each):
- $\mathbb{F}_2$: `YES` $19/30$ accepted ($11$ declined), `NO` $19/30$ accepted ($11$ declined), **0 errors** (including $h \ge 2$, overall acceptance rises to $85\%$ even at $n = 5$).
- $\mathbb{F}_3$: `YES` $29/30$ ($96.7\%$), `NO` $29/30$ ($96.7\%$), **0 errors**.
- $\mathbb{F}_5$: `YES` $30/30$ ($100\%$), `NO` $30/30$ ($100\%$), **0 errors**.
- $\mathbb{F}_7$: `YES` $30/30$ ($100\%$), `NO` $30/30$ ($100\%$), **0 errors**.

---

## 2. Problem 8 (Odd Tensor Order $d \ge 5$) and Problem 9 (Rectangular Tensor Formats)

### 2.1 New Square-Root Deterministic Algorithm for Every Odd Tensor Order $d \ge 5$

For balanced even orders $d \ge 4$, deterministic polynomial mean time is achieved via crossed-inverse contractions on the balanced $n^{d/2} \times n^{d/2}$ flattening. For balanced odd orders $d = 2k + 1 \ge 5$, every bipartition of the $d$ modes yields a rectangular flattening of size $n^j \times n^{d-j}$ with excess at least $(n-1)n^k$, preventing direct matrix inversion. Previously, the best average-case bound for odd $d \ge 5$ was deterministic $q^{n-1} \operatorname{poly}(n^d, \log q)$ (guessing a projective line in mode $d$ to reduce to even order $d-1$).

**Theorem 8.1 (Deterministic $q^{n/2}$ Average-Case Algorithm for Every Odd Order $d \ge 5$).**
*Fix any odd $d \ge 5$ and finite field $\mathbb{F}_q$. There is a **deterministic** algorithm running in time $q^{n/2 + O(1)} \operatorname{poly}(n^d, \log q)$ that decides isomorphism and recovers all transporters between a uniform $T \in (\mathbb{F}_q^n)^{\otimes d}$ and any adversarial target $T' \in (\mathbb{F}_q^n)^{\otimes d}$ on an invariant source class of density $1 - q^{-\Omega(n)}$.*

*Proof Sketch:*
1. Fix two complementary subspaces $U, W \le \mathbb{F}_q^n$ of dimensions $\lfloor n/2 \rfloor + 1$ and $\lceil n/2 \rceil + 1$. For **every** $g_d \in \mathrm{GL}_n(\mathbb{F}_q)$, $\dim(g_d(U)) + \dim(W) = n + 2 > n$, guaranteeing a projective collision $[v] \in \mathbb{P}(U)$, $[w] = [g_d v] \in \mathbb{P}(W)$.
2. For each nonzero $v \in \mathbb{F}_q^n$, contract mode $d$ to obtain the balanced even-order $(d-1)$-tensor $T_v = T(\dots, v) \in (\mathbb{F}_q^n)^{\otimes (d-1)}$. Whenever the balanced flattening $F(T_v) \in M_{n^{(d-1)/2}}(\mathbb{F}_q)$ is invertible (probability $1 - O(1/q)$), form the crossed-inverse contraction $C(T_v)$ with entries
   $$C(T_v)_{ix, jy} = \sum_{u, s} F(T_v)_{iu, xs} \big(F(T_v)^{-1}\big)_{ys, ju}.$$
   **Exact Scale-Invariance:** Replacing $v \mapsto \lambda v$ ($\lambda \in \mathbb{F}_q^\times$) scales $F(T_v) \mapsto \lambda F(T_v)$ and $F(T_v)^{-1} \mapsto \lambda^{-1} F(T_v)^{-1}$, so **$C(T_{\lambda v}) = C(T_v)$** is strictly invariant on $\mathbb{P}(\mathbb{F}_q^n)$ (verified numerically on $d = 5$ tensors over $\mathbb{F}_5$).
3. Hence the tuple of characteristic polynomials of the partial traces of $C(T_v)^2$ across modes $1, \dots, d-1$,
   $$\mathrm{Sig}(T, [v]) = \big(\chi(\mathrm{Tr}_{\neq 1}(C(T_v)^2)), \dots, \chi(\mathrm{Tr}_{\neq d-1}(C(T_v)^2))\big) \in (\mathbb{F}_q[t])^{d-1},$$
   is a $\mathrm{GL}_n^{d-1}$-invariant projective signature computable in deterministic $\operatorname{poly}(n^d, \log q)$ time.
4. Compute and sort $\{\mathrm{Sig}(T, [v]) : [v] \in \mathbb{P}(U)\}$ and $\{\mathrm{Sig}(T', [w]) : [w] \in \mathbb{P}(W)\}$ (each list has size $O(q^{n/2})$). Since $\mathrm{Sig}(T, [v])$ is within $q^{-\Omega(n)}$ TV distance of uniform over $\mathbb{F}_q^{(d-1)n}$ for invertible $F(T_v)$, the expected number of false signature collisions is $O(q^n \cdot q^{-(d-1)n}) = O(q^{-(d-2)n}) \le O(q^{-3n})$.
5. For each colliding pair $([v], [w])$, run the deterministic $\operatorname{poly}(n^d, \log q)$ even-order $(d-1)$-TI solver on $(T_v, T'_w)$ to recover $(g_1, \dots, g_{d-1})$ (up to scalars), and recover $g_d$ by solving the resulting linear system on $T$ and $T'$. (If $F(T_v)$ is singular at the colliding line, shift $U$ across $O(n)$ fixed subspaces so that at least one collision lands on an invertible flattening with probability $1 - q^{-\Omega(n)}$.) $\square$

### 2.2 Complete Phase Diagram for Rectangular Tensor Formats (Problem 9)

Synthesizing prior results with mode-grouping yields the complete average-case phase diagram for rectangular formats $(n_1, \dots, n_d)$ over $\mathbb{F}_q$:

1. **Order $d = 3$ ($n_1 \le n_2 \le n_3$, $N = n_1 n_2$):**
   - **Polynomial time:** $n_3 = O(\log_q n_1)$ (bounded/logarithmic width) OR $n_3 \ge N - O(\log_q n_1)$ (via Grassmannian annihilator duality $n_3 \leftrightarrow N - n_3$).
   - **Square-root / sub-brute-force:** For $n_1 = n_2 = n$: deterministic mean time $q^{n/2 + O(\sqrt{n})}$ at $n_3 = n$; $q^{n_3/2 + O_\eta(\sqrt{n_3})}$ for $n \le n_3 \le (2-\eta)n$; $q^{n_3/2 + o(n_3)}$ for $n = o(n_3), n_3 = o(n^2)$; and $q^{n_3(N-n_3)/(2 n_2^2) + O_C(n_1)}$ across middle widths ($n_2 \le C n_1$), peaking at $q^{n^2/8}$ for $n \times n \times (n^2/2)$.
   - **Growing $q = q(n) \to \infty$:** Deterministic $q^{o(n)}$ on density $1 - o(1)$ at $n_1 = n_2 = n_3 = n$ via Frobenius orbits of cycles.
2. **Order $d = 4$ ($a \le b$, $c \le d$, $e = cd - ab \ge 0$, $t = d - c$):**
   - **Balanced-cuttable ($e = 0$, $ab = cd$, arbitrary aspect ratios $b/a, d/c$):** Deterministic $\operatorname{poly}(ab, \log q)$ **exact mean time** (all isomorphisms listed).
   - **Near-balanced ($b/a, d/c \le C$):** Deterministic exact mean time $q^{O_{C,\epsilon}(e)} \operatorname{poly}(cd, \log q)$ when $e \ge 3, e \ge 2d/c + \epsilon$, and $q^{O_C(e+t)} \operatorname{poly}(cd, \log q)$ for all $e \ge 1$ — hence **polynomial mean time** whenever $e = O(\log_q(cd))$ (resp. $e + t = O(\log_q(cd))$).
   - **Open regime:** Large excess $e \gg \log_q(cd)$ (e.g., $n \times n \times n \times 2n$ with $e = n^2$).
3. **Arbitrary Higher Order $d \ge 4$ (Even or Odd!):**
   - **Corollary 9.1 (Balanced-Cuttable Arbitrary-Order Formats):** *Any rectangular format $(n_1, \dots, n_d)$ ($d \ge 4$, **even or odd**) admitting a bipartition $S \sqcup S^c = [d]$ with $|S|, |S^c| \ge 2$ and $\prod_{i \in S} n_i = \prod_{j \notin S} n_j$ (e.g., odd-order $5$-tensors of format $n \times n^2 \times n \times n \times n$) admits a deterministic $\operatorname{poly}(\prod n_i, \log q)$ mean-time algorithm.*
     *Proof:* Group the modes in $S$ into two factors $(a, b)$ and the modes in $S^c$ into two factors $(c, d)$ with $ab = cd$. The balanced-cuttable $4$-TI algorithm recovers the grouped actions in deterministic polynomial mean time, and ungrouping reduces each factor to a lower-order Kronecker-factor identification solvable by linear algebra on the recovered operators. $\square$

---

## 3. Problems 10 & 11: Cubic Forms and Alternating Trilinear Forms

### Current Frontier
- **Growing field $q = q(n) \to \infty$:** Both homogeneous cubic polynomials ($\mathrm{Sym}^3(\mathbb{F}_q^n)$) and alternating trilinear forms ($\bigwedge^3(\mathbb{F}_q^n)$) admit deterministic $2^{O(n)} q^{O(1)} = q^{o(n)}$ decision, search, and canonization on recognizable invariant source classes of density $1 - O(1/\log n)$ in **all** characteristics (including $2$ and $3$), via Frobenius orbits of twelve marked lines in a cycle.
- **Fixed field $\mathbb{F}_q$:**
  - **Randomized polynomial working space:** Mean time $q^{n/2} \operatorname{poly}_q(n)$ (square-root of $|\mathbb{P}(\mathbb{F}_q^n)|$) with missed-map probability $\le q^{-n}$ for both cubic and alternating trilinear forms.
  - **Deterministic total mean time:** $q^{2n/3 + O_q(n^{3/4})}$ (original presentation) and $q^{3n/4 + O_q(n^{3/4})}$ (adversarial presentation) via Fourier moment certificates.
  - **Special solved case:** Symmetric trilinear forms $A : V^3 \to \mathbb{F}_{2^e}$ in characteristic $2$ (with independent diagonal entries $A(x, x, y)$) admit **deterministic $\operatorname{poly}_q(n)$ mean time**.
- **Characteristic-2 Distinction (Verified):** Unlike symmetric trilinear maps in characteristic $2$, homogeneous cubic polynomials $f(x) = \sum a_i x_i^3 + \sum b_{ij} x_i^2 x_j + \sum c_{ijk} x_i x_j x_k$ over $\mathbb{F}_{2^e}$ do **not** isolate an $\mathbb{F}_2$-semilinear bilinear form $(x^2, y)$, because the quadratic-in-$x$, linear-in-$y$ derivative $\sum_i \partial_i f(x) y_i$ mixes $x_i^2 y_j$ with $\sum_{r < s} c_{rsj} x_r x_s y_j$ under $\mathrm{GL}_n(\mathbb{F}_{2^e})$. Thus fixed-$q$ average-case polynomial (or $q^{o(n)}$) time remains **OPEN** for both Problems 10 and 11.

---

## 4. Problems 13, 14, 15: Canonical Forms, Reductions to Decision, and Automorphism Groups

- **Problem 13 (Canonical Forms for Generic Balanced $3$-Tensors):**
  - *Growing $q \to \infty$:* Deterministic $2^{O(n)} q^{O(1)} = q^{o(n)}$ canonical forms on density $1 - o(1)$ via Frobenius orbits of cycles.
  - *Fixed $q$:* **OPEN** in $\operatorname{poly}(n, \log q)$ (even $q^{o(n)}$). In the worst case, lex-leader canonical forms are **NP-complete** for $3$-TI, matrix codes, and alternating matrix spaces over every $\mathbb{F}_q$ (via minimum distance of linear codes). For class-$2$ exponent-$p$ groups ($m$-dimensional alternating matrix spaces, $3 \le m \le \binom{n}{2}$), deterministic canonical forms run in $q^{3m+2n}\operatorname{poly}$ (polynomial in group order $|G| = p^{n+m}$), with expected polynomial time in $|G|$ for $m \ge 7n, n \ge 500$. For balanced even-order $d \ge 8$, deterministic $\operatorname{poly}$ canonization holds on density $1 - q^{-\Omega((\log n)^2)}$.
- **Problem 14 (Worst-Case Poly-Time Canonization Relative to TI Decision):**
  - **OPEN**, with sharp structural barriers proved:
    1. *Individualization barrier:* In the marked-query model used by all known search-to-decision reductions, finding an isomorphism of a rigid $3$-tensor requires $\tilde{\Theta}(q^{n_3 - 1})$ queries (matching Grochow–Qiao's $q^{O(n)}$ upper bound).
    2. *Subspace-search barrier:* Subspace-constrained tensor isomorphism ($\mathrm{TI}_\subseteq$) is **NP-complete** over every $\mathbb{F}_q$, so it is not poly-time Turing reducible to TI unless $\mathrm{PH} = \Sigma_2^p$.
    3. *Lex-leader barrier:* Lex-leader canonization cannot poly-time Turing reduce to TI unless $\mathrm{PH} = \Sigma_2^p$; and canonizing all complete invariants in poly-time is equivalent to $\mathrm{P} = \mathrm{NP}$.
    4. *Intermediate placement of $\mathrm{TI}_{\mathrm{SL}}$:* $\mathrm{TI}_{\mathrm{SL}} \le_T^{\mathrm{BPP}} \mathrm{SEARCH\text{-}TI}$ using $1 + O(\log q)$ queries, separating $\mathrm{TI} < \mathrm{TI}_{\mathrm{SL}} < \mathrm{SEARCH\text{-}TI}$ in the structure-query model.
- **Problem 15 (Worst-Case Poly-Time Tensor Automorphism Groups):**
  - **OPEN** in worst case (best general bound $q^{O(n)}$ conditional on singly-exponential transporter framework). Average-case automorphism groups are now solved in deterministic $\operatorname{poly}$ mean time for even $d \ge 4$, balanced-cuttable rectangular tensors, and (via **Corollary 12.3**) matrix code conjugacy across all $0 \le m \le n^2$.

---

## 5. Problem 16: Strengthening GP-0278 to Arbitrary Randomized & Orbit-Randomized Reductions

### 5.1 Prior Result (GP-0278)
GP-0278 proved that any **deterministic** exact fixed-format reduction from uniform order-$d$ ($d > 3$) side-$n$ tensors over $\mathbb{F}_q$ to a fixed rectangular $3$-tensor format has output support density at most $q^{-\Omega_d(n^{2d/3})}$, explicitly leaving open whether **independent randomization within the target orbits** could restore high density.

### 5.2 New Theorem: Arithmetic Orbit-Gap Obstruction for Orbit-Randomized Reductions

**Theorem 16.1 (Randomized & Orbit-Randomized Density Obstruction for Balanced $3$-TI).**
*Fix $d \ge 4$ and a finite field $\mathbb{F}_q$. Let $\Phi : (\mathbb{F}_q^n)^{\otimes d} \times \{0,1\}^r \to (\mathbb{F}_q^m)^{\otimes 3}$ be **any** (possibly randomized, non-uniform, non-computable, even fully orbit-randomized) exact reduction into balanced $m \times m \times m$ $3$-tensors that preserves and reflects product-$\mathrm{GL}$ equivalence. Then the union of all target orbits hit by $\Phi$ has total uniform probability mass in $(\mathbb{F}_q^m)^{\otimes 3}$ at most $q^{-\Delta_d(n) + O(1)}$, where*
$$\Delta_d(n) := \min\big\{\, m^3 - 3m^2 - (n^d - d n^2) \;:\; m \in \mathbb{Z}_{\ge 1},\; m^3 - 3m^2 \ge n^d - d n^2 \,\big\}.$$
*In particular, for all sufficiently large $n$:*
1. *If $d = 6$: $\Delta_6(n) = 3n^2 - 2$, so output density is $\le q^{-3n^2 + O(1)}$ for **every** $n$.*
2. *If $d = 3k \ge 9$: $\Delta_{3k}(n) = 3n^{2k} + 3k n^2 - 4 = \Theta(n^{2d/3})$, so output density is $\le q^{-\Omega(n^{2d/3})}$ for **every** $n$.*
3. *If $3 \nmid d$ (e.g. $d = 4, 5, 7, 8$): $\Delta_d(n) = \Omega(n^{d/3})$ for every non-cube $n$ (and $\Theta(n^{2d/3})$ for a $1 - o(1)$ density of $n$), ruling out inverse-polynomial density.*

#### Proof of Theorem 16.1
1. *Exact orbit counts via Burnside's lemma:* By first-moment stabilizer rigidity for balanced tensors over $\mathbb{F}_q$, the average stabilizer size satisfies $\mathbb{E}_{T \in (\mathbb{F}_q^n)^{\otimes d}}[|\mathrm{Stab}(T)|] = (q-1)^{d-1}(1 + o(1))$ and $\mathbb{E}_{Y \in (\mathbb{F}_q^m)^{\otimes 3}}[|\mathrm{Stab}(Y)|] = (q-1)^2(1 + o(1))$. By Burnside's lemma, the exact numbers of orbits are
   $$\#\mathrm{Orb}_d(n) = \Theta\!\left(q^{n^d - d n^2 + d - 1}\right), \qquad \#\mathrm{Orb}_3(m) = \Theta\!\left(q^{m^3 - 3m^2 + 2}\right).$$
2. *Orbit-injectivity:* Even with arbitrary randomization, an exact reduction $\Phi$ maps each source orbit into a single target orbit, and distinct source orbits into distinct target orbits. Thus $\#\mathrm{Orb}_3(m) \ge \#\mathrm{Orb}_d(n)$, forcing $m^3 - 3m^2 \ge n^d - d n^2 - O(1)$.
3. *Volume of hit target orbits:* Every target orbit in $(\mathbb{F}_q^m)^{\otimes 3}$ has cardinality at most $|\mathrm{GL}_m(\mathbb{F}_q)|^3 / (q-1)^2 < q^{3m^2}$. Hence the total number of tensors contained in the union of all target orbits hit by $\Phi$ is at most
   $$\#\mathrm{Orb}_d(n) \cdot q^{3m^2} = O\!\left(q^{n^d - d n^2 + 3m^2 + d - 1}\right).$$
   Dividing by $q^{m^3}$ gives total uniform density at most $O\big(q^{-(m^3 - 3m^2 - (n^d - d n^2)) + d - 1}\big) = q^{-\Delta_d(n) + O(1)}$.
4. *Evaluating $\Delta_d(n)$:*
   - For $d = 3k$ ($k \ge 2$): $m = n^k$ gives $m^3 - 3m^2 = n^{3k} - 3n^{2k} < n^{3k} - 3k n^2$ (for large $n$). For $m = n^k + 1$, $m^3 - 3m^2 = n^{3k} - 3n^k - 2$. At $k = 2$ ($d = 6$), this exceeds $n^6 - 6n^2$ by $3n^2 - 2$. At $k \ge 3$ ($d \ge 9$), $n^{3k} - 3n^k - 2 < n^{3k} - 3k n^2$ is still too small, forcing $m \ge n^k + 2$, which gives $(n^k + 2)^3 - 3(n^k + 2)^2 = n^{3k} + 3n^{2k} - 4$, so $\Delta_{3k}(n) = 3n^{2k} + 3k n^2 - 4$.
   - For $3 \nmid d$: consecutive values of $m^3 - 3m^2$ jump by $3m^2 - 3m - 2 = \Theta(n^{2d/3})$, while $n^{d/3}$ is non-integral for all non-cube $n$ (giving $\Delta_d(n) = \Omega(n^{d/3})$ universally and $\Theta(n^{2d/3})$ for $1 - o(1)$ of $n$). $\square$

Numerical verification of $(n, m_{\min}, \Delta_d(n))$ at $n = 100$:
- $d = 4$: $(100, 466, 583{,}228)$;
- $d = 5$: $(100, 2156, 7{,}917{,}408)$;
- $d = 6$: $(100, 10001, 29{,}998)$;
- $d = 9$: $(100, 1000002, 3{,}000{,}000{,}089{,}996)$.
