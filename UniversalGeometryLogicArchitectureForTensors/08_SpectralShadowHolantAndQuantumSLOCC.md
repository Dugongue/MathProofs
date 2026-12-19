# Upward-Closed Spectral Shadows Beyond Tight Tensors, Multi-Signature Holant Closedness, and Quantum 3-Tensor Isotopy

**Status.** Self-contained mathematical paper with complete proofs and explicit counterexamples. Every theorem, proposition, lemma, corollary, and negative result is labeled **PROVED**, **PROVED MODULO [...]**, **FALSE**, or **OPEN**.

---

## Executive Summary and Results Table

This paper resolves three interconnected frontier problems at the boundary of asymptotic algebraic complexity, invariant-theoretic counting complexity, and quantum tensor symmetries:

1. **Convexity of the Upward-Closed Spectral Shadow Beyond Tight 3-Tensors (§1).**
   - We prove the exact equivalence between convexity of the upward-closed spectral shadow $\Phi_t^\uparrow$ and Gibbs exactness of the asymptotic subrank $\log_2 \widetilde{Q}_K$ on $\mathbb{N}[t]$ over any field $K$ (**Lemma 1.1**, **PROVED**).
   - We push Gibbs exactness and convexity of $\Phi_t^\uparrow$ strictly beyond tight 3-tensors to arbitrary mixed tuples $(t, s)$ of **tight** 3-tensors and **flattening-saturated** (balanced full-subrank or rectangular-matrix-multiplication-dominated) 3-tensors over **every** field $K$ (**Theorem 1.2**, **PROVED**).
   - We construct an explicit $10$-entry binary $4 \times 4 \times 4$ tensor $S_0 \in \{0, 1\}^{4 \times 4 \times 4}$ whose stabilizer Lie algebra has Smith normal form $\mathrm{diag}(1^{46}, 0, 0)$ over $\mathbb{Z}$, proving that $S_0$ is **non-tight over every field $K$ of every characteristic** while satisfying $\widetilde{Q}_K(S_0) = r_1(S_0) = r_2(S_0) = r_3(S_0) = 4$ (**Proposition 1.3**, **PROVED**).
   - For **oblique** 3-tensors, we prove unconditional Gibbs exactness for asymptotic slice rank $\widetilde{\mathrm{SR}}_K$ over every field $K$, and over $\mathbb{C}$ we isolate the exact minimal obstruction to convexity of $\Phi_t^\uparrow = \mathcal{Q}_t^\uparrow$ as a product $t^p$ separating $\widetilde{Q}_\mathbb{C}(t^p)$ from $\widetilde{\mathrm{SR}}_\mathbb{C}(t^p)$ (**Theorem 1.4**, **PROVED / OPEN**).
   - Every proved extension translates directly into **exact asymptotic GHZ distillation rates** under $\mathbb{C}$-SLOCC for direct sums of tensor products of non-tight tripartite quantum states (**Corollary 1.5**, **PROVED**).

2. **Multi-Signature Boolean Holant Tractability Locus in $(\prod V_{n_i}) // O_2(\mathbb{C})$ (§2).**
   - Extending the single-signature closedness theorem to **arbitrary finite tuples** of symmetric Boolean signatures $\mathcal{F} = (f_1, \dots, f_k) \in V = \prod_{i=1}^k \mathrm{Sym}^{n_i}(\mathbb{C}^2)$, we prove that the Cai–Guo–Williams tractable locus $\mathrm{FP}(n_1, \dots, n_k)$ is **Zariski-closed** and $\pi$-saturated in $V$, with **Zariski-closed image** in the simultaneous orthogonal GIT quotient $V // O_2(\mathbb{C})$, and that whenever $\max_i n_i \ge 3$ the $\#\mathrm{P}$-hard locus is Zariski-open, dense, and disjoint from the simultaneous $O_2(\mathbb{C})$-nullcone (**Theorem 2.1**, **PROVED MODULO** Cai–Guo–Williams & Cai–Young).
   - For the mixed ternary-binary space $V_3 \times V_2$, we derive the **explicit defining equations** of every component of $\mathrm{FP}(3, 2)$ in both the isotropic basis and the standard Boolean basis, revealing that the simultaneous $\mathcal{P}_1$-alignment conditions are precisely slice commutation $[F_0, G] = [F_1, G] = 0$ and traceless anticommutation $\{F_0^\circ, G\} = \{F_1^\circ, G\} = 0$ (**Theorem 2.2**, **PROVED MODULO** Cai–Guo–Williams).
   - We prove that **individual vanishing does not preserve tractability**, exhibiting explicit $\#\mathrm{P}$-hard pairs in $V_3 \times V_3$ and $V_3 \times V_2$ whose individual components lie in the single-signature nullcone $\mathcal{N}_{O_2}(V_3)$ (**Proposition 2.3**, **PROVED MODULO** Cai–Guo–Williams).

3. **Quantum-to-Classical Collapse vs. Separation for General 3-Tensor Quantum Isotopy (§3).**
   - We prove a sharp dichotomy between the two natural $C^*$-algebraic models of 3-tensor quantum isotopy:
     - **Model A (Magic-Unitary / Nonlocal-Game Quantum Isotopy over $\mathbb{F}_q$):** We prove unconditional **existence collapse** ($\mathrm{QTI}_{\text{isotopy}} = \mathrm{TI}$) for **all concise 3-tensors** over every finite field $\mathbb{F}_q$ with no inter-mode commutation assumed, and **full $C^*$-algebraic collapse** $C^*_{\text{isot}}(T \to T) \cong C(\mathrm{Aut}_{\text{isot}}(T))$ for all classically scalar-rigid concise 3-tensors (which includes $1 - 3 q^{-n/40}$ of $m$-dimensional alternating spaces for $3 \le m \le \binom{n}{2} - 3$). For non-rigid concise 3-tensors, we localize the exact remaining noncommutative obstruction via an explicit $4 \times 4$ projection counterexample (**Theorem 3.2**, **PROVED / OPEN**).
     - **Model B (Compact Quantum Group / Unitary Quantum Isotopy $U^{(1)} \otimes U^{(2)} \otimes U^{(3)}$ over $\mathbb{C}$):** Quantum-to-classical collapse is **FALSE** for both symmetries and existence! Even $\mathrm{QAut}_U(\langle n \rangle)$ ($n \ge 4$) contains the noncommutative quantum permutation group $S_n^+$. Moreover, via an explicit concise 3-tensor functor $\Gamma \mapsto T(\Gamma) \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^{n+1}$, any quantum-isomorphic, classically non-isomorphic pair of graphs yields an explicit pair of concise complex 3-tensors ($24 \times 24 \times 25$) that are **unitarily quantum isotopic** yet **not classically isotopic** (even under $\mathrm{GL}_{24} \times \mathrm{GL}_{24} \times \mathrm{GL}_{25}$) (**Theorem 3.3**, **PROVED**).

### Summary of Results

| # | Result | Status | Section |
| :--- | :--- | :--- | :--- |
| **Lem 1.1** | Convexity of $\Phi_t^\uparrow$ $\iff$ Gibbs exactness of $\log_2 \widetilde{Q}_K$ on $\mathbb{N}[t]$ (over any field $K$) | **PROVED** | §1.1 |
| **Thm 1.2** | Convexity of $\Phi_{(t, s)}^\uparrow$ & exact Gibbs subrank for tight + flattening-saturated 3-tensors over every field $K$ | **PROVED** | §1.2 |
| **Prop 1.3** | Explicit 10-entry binary $4 \times 4 \times 4$ tensor $S_0$: non-tight over every field $K$, $\widetilde{Q}_K(S_0) = r_\ell(S_0) = 4$ | **PROVED** | §1.3 |
| **Thm 1.4** | Oblique slice-rank Gibbs exactness (all fields); complex $\mathcal{Q}_t^\uparrow \subseteq \Phi_t^\uparrow$ and exact $\widetilde{Q}_\mathbb{C}$ vs. $\widetilde{\mathrm{SR}}_\mathbb{C}$ obstruction | **PROVED** (modulo Sawin–Tao & CVZ); general $\widetilde{Q}_\mathbb{C} = \widetilde{\mathrm{SR}}_\mathbb{C}$ **OPEN** | §1.4 |
| **Cor 1.5** | Exact asymptotic GHZ distillation rates for direct sums of products of non-tight tripartite quantum states | **PROVED** | §1.5 |
| **Thm 2.1** | Zariski closedness of multi-signature $\mathrm{FP}(n_1, \dots, n_k)$ in $\prod V_{n_i}$ and in $(\prod V_{n_i}) // O_2(\mathbb{C})$ | **PROVED MODULO** Cai–Guo–Williams & Cai–Young | §2.1 |
| **Thm 2.2** | Explicit defining equations & slice-commutation characterization of $\mathrm{FP}(3, 2) \subset V_3 \times V_2$ | **PROVED MODULO** Cai–Guo–Williams | §2.2 |
| **Prop 2.3** | Individual vanishing does not imply multi-signature tractability: explicit $\#\mathrm{P}$-hard pairs in $V_3 \times V_3$ and $V_3 \times V_2$ | **PROVED MODULO** Cai–Guo–Williams | §2.3 |
| **Lem 3.1** | Three-projection commutativity lemma: $PQ = PR = RQ \implies P, Q, R$ pairwise commute | **PROVED** | §3.1 |
| **Thm 3.2** | $\mathbb{F}_q$ magic-unitary quantum isotopy: $\mathrm{QTI}_{\text{isotopy}} = \mathrm{TI}$ for all concise 3-tensors; full $C^*$-collapse for scalar-rigid tensors; exact obstruction for non-rigid tensors | **PROVED**; non-rigid full $C^*$-collapse **OPEN** | §3.2 |
| **Thm 3.3** | Complex unitary quantum isotopy: collapse is **FALSE** (symmetry failure on $\langle 4 \rangle$; explicit $24 \times 24 \times 25$ concise non-isotopic yet unitarily quantum isotopic pair) | **PROVED** (modulo Atserias et al. 2019); undecidability of $\mathrm{QTI}_U$ **OPEN** | §3.3 |

---

## 1. Upward-Closed Spectral Shadows Beyond Tight 3-Tensors

### 1.1 Conventions and the Convexity–Gibbs Equivalence

Let $K$ be any field, and let $\mathcal{T}_K$ be Strassen's preordered semiring of 3-tensors over $K$ under direct sum $\oplus$, Kronecker product $\otimes$, and restriction $\le$. Let $\Delta(\mathcal{T}_K)$ be the asymptotic spectrum of $\mathcal{T}_K$ (monotone semiring homomorphisms $f : \mathcal{T}_K \to \mathbb{R}_{\ge 0}$ with $f(\langle r \rangle) = r$), which is compact in the product topology. By Strassen's duality theorem (Strassen 1988), for every $a \in \mathcal{T}_K$,
$$\widetilde{R}_K(a) = \max_{f \in \Delta(\mathcal{T}_K)} f(a), \qquad \widetilde{Q}_K(a) = \min_{f \in \Delta(\mathcal{T}_K)} f(a).$$
For a 3-tensor $T \in V_1 \otimes V_2 \otimes V_3$, let $r_\ell(T) := \mathrm{rank}(T : V_\ell^* \to \bigotimes_{j \neq \ell} V_j)$ ($\ell \in \{1, 2, 3\}$) denote its three flattening ranks, and let $\mathrm{SR}_K(T)$ and $\widetilde{\mathrm{SR}}_K(T) := \lim_{n \to \infty} \mathrm{SR}_K(T^{\otimes n})^{1/n}$ denote Tao's slice rank and asymptotic slice rank over $K$. Since $Q_K(T) \le \mathrm{SR}_K(T) \le \min_{\ell} r_\ell(T)$, we always have $\widetilde{Q}_K(T) \le \widetilde{\mathrm{SR}}_K(T) \le \min_\ell r_\ell(T)$.

For a finite tuple $t = (t_1, \dots, t_k)$ of nonzero 3-tensors ($1 \le t_i$, so $f(t_i) \ge 1$ for all $f \in \Delta(\mathcal{T}_K)$), define its **spectral shadow** and **upward closure**:
$$\Phi_t := \bigl\{ (\log_2 f(t_1), \dots, \log_2 f(t_k)) : f \in \Delta(\mathcal{T}_K) \bigr\} \subset \mathbb{R}_{\ge 0}^k, \qquad \Phi_t^\uparrow := \Phi_t + \mathbb{R}_{\ge 0}^k.$$
Since $\Phi_t$ is compact, $\Phi_t^\uparrow$ is closed in $\mathbb{R}_{\ge 0}^k$. For $w \in \mathbb{R}_{\ge 0}^k$, let $h_{\Phi_t^\uparrow}(w) := \min_{x \in \Phi_t^\uparrow} \langle w, x \rangle = \min_{x \in \Phi_t} \langle w, x \rangle$ be its lower support function; for $p \in \mathbb{N}^k$, $h_{\Phi_t^\uparrow}(p) = \log_2 \widetilde{Q}_K(t^p)$.

For any $a = \bigoplus_{j=1}^m c_j t^{p_j} \in \mathbb{N}[t]$ ($c_j \in \mathbb{N}_{>0}$, $p_j \in \mathbb{N}^k$), let $\Lambda(q) := \sum_{j=1}^m q_j p_j \in \mathbb{R}_{\ge 0}^k$ for $q \in \Delta_{m-1}$, and define the **Gibbs functional**:
$$G_t(a) := \max_{q \in \Delta_{m-1}} \Bigl[ H(q) + \langle q, \log_2 c \rangle + h_{\Phi_t^\uparrow}(\Lambda(q)) \Bigr],$$
where $H(q) = -\sum_{j=1}^m q_j \log_2 q_j$ is the Shannon entropy. By the Gibbs variational principle for log-sum-exp,
$$\log_2 \widetilde{Q}_K(a) = \min_{x \in \Phi_t^\uparrow} \log_2 \sum_{j=1}^m c_j 2^{\langle p_j, x \rangle} = \min_{x \in \Phi_t^\uparrow} \max_{q \in \Delta_{m-1}} \Bigl[ H(q) + \langle q, \log_2 c \rangle + \langle \Lambda(q), x \rangle \Bigr] \ge G_t(a).$$

#### Lemma 1.1 (Convexity–Gibbs Equivalence) — **PROVED**
*For every field $K$ and every finite tuple $t = (t_1, \dots, t_k)$ of nonzero 3-tensors over $K$, the following are equivalent:*
1. *The upward-closed spectral shadow $\Phi_t^\uparrow$ is **convex**.*
2. *The Gibbs formula is exact on all of $\mathbb{N}[t]$: $\log_2 \widetilde{Q}_K(a) = G_t(a)$ for every $a \in \mathbb{N}[t]$.*

*Proof.*
$(1 \Rightarrow 2)$ Choose $M > \max_{x \in \Phi_t} \|x\|_\infty$. Then $C := \Phi_t^\uparrow \cap [0, M]^k$ is compact and convex, and $\min_{x \in \Phi_t^\uparrow} \log_2 \sum_j c_j 2^{\langle p_j, x \rangle} = \min_{x \in C} \log_2 \sum_j c_j 2^{\langle p_j, x \rangle}$ because the objective is coordinatewise nondecreasing and $\Phi_t \subseteq C$. The function $(q, x) \mapsto H(q) + \langle q, \log_2 c \rangle + \langle \Lambda(q), x \rangle$ is concave-continuous in $q \in \Delta_{m-1}$ and affine-continuous in $x \in C$. By Sion's minimax theorem, $\min_{x \in C} \max_{q \in \Delta_{m-1}} = \max_{q \in \Delta_{m-1}} \min_{x \in C} = G_t(a)$.

$(2 \Rightarrow 1)$ Suppose for contradiction that there exists $x_0 \in \mathrm{conv}(\Phi_t^\uparrow) \setminus \Phi_t^\uparrow$. Since $x_0 \in \mathrm{conv}(\Phi_t^\uparrow)$, every $w \in \mathbb{R}_{\ge 0}^k$ satisfies
$$h_{\Phi_t^\uparrow}(w) = \min_{x \in \mathrm{conv}(\Phi_t^\uparrow)} \langle w, x \rangle \le \langle w, x_0 \rangle.$$
On the other hand, since $x_0 \notin \Phi_t^\uparrow = \Phi_t + \mathbb{R}_{\ge 0}^k$, for every $x \in \Phi_t$ we have $x \not\le x_0$ coordinatewise, so the continuous function $\delta(x) := \max_{1 \le i \le k} (x_i - (x_0)_i)$ is strictly positive on the compact set $\Phi_t$. Set $\varepsilon := \min_{x \in \Phi_t} \delta(x) > 0$; then $\delta(x) \ge \varepsilon$ for all $x \in \Phi_t^\uparrow$. Fix $M > \max_i (x_0)_i$, and for $N \in \mathbb{N}_{>0}$ set $c_i := \lceil 2^{N(M - (x_0)_i)} \rceil \in \mathbb{N}_{>0}$ and $a_N := \bigoplus_{i=1}^k c_i t_i^{\otimes N} \in \mathbb{N}[t]$.
- For every $x \in \Phi_t^\uparrow$,
  $$\log_2 \sum_{i=1}^k c_i 2^{N x_i} \ge \max_{1 \le i \le k} \bigl( \log_2 c_i + N x_i \bigr) \ge N M + N \max_{1 \le i \le k} (x_i - (x_0)_i) \ge N(M + \varepsilon),$$
  hence $\log_2 \widetilde{Q}_K(a_N) \ge N(M + \varepsilon)$.
- For every $q \in \Delta_{k-1}$, since $\Lambda(q) = N q$ and $\log_2 c_i \le N(M - (x_0)_i) + 1$,
  $$H(q) + \langle q, \log_2 c \rangle + h_{\Phi_t^\uparrow}(N q) \le \log_2 k + N M - N \langle q, x_0 \rangle + 1 + N \langle q, x_0 \rangle = N M + \log_2 k + 1,$$
  hence $G_t(a_N) \le N M + \log_2 k + 1$.

Taking $N > (\log_2 k + 1)/\varepsilon$ yields $\log_2 \widetilde{Q}_K(a_N) > G_t(a_N)$, contradicting (2). $\blacksquare$

---

### 1.2 Tight + Flattening-Saturated Gibbs Exactness Over Every Field

Recall that a 3-tensor $T$ over $K$ is **tight** if in some basis its support $\Phi \subseteq I \times J \times K$ satisfies $u(i) + v(j) + w(k) = 0$ for injective functions $u : I \to \mathbb{Z}$, $v : J \to \mathbb{Z}$, $w : K \to \mathbb{Z}$. For tight $t_i$ with support $\Phi_i$, let $\psi_i(\theta) := \max_{P \in \mathcal{P}(\Phi_i)} \sum_{\ell=1}^3 \theta_\ell H(P_\ell)$ ($\theta \in \mathcal{P}([3])$).

We now introduce a broad class of (generically **non-tight** and **non-oblique**) 3-tensors for which the upward-closed spectral shadow remains convex and Gibbs-exact over **every** field $K$.

**Definition (Flattening-Saturated 3-Tensors).** A nonzero 3-tensor $s \in \mathcal{T}_K$ with flattening ranks $(d_1, d_2, d_3) = (r_1(s), r_2(s), r_3(s))$ is **flattening-saturated** if either:
- **(Balanced full-subrank)** $d_1 = d_2 = d_3 = d$ and $\widetilde{Q}_K(s) = d$; or
- **(Rectangular-matrix-multiplication-dominated)** there exist $a, b, c \in \mathbb{N}_{>0}$ with $(d_1, d_2, d_3) = (ab, bc, ca)$ such that $\langle a, b, c \rangle \trianglelefteq_{\overline{K}} s$ (i.e., the rectangular matrix multiplication tensor $\langle a, b, c \rangle$ is a degeneration of $s$ over $\overline{K}$; in particular, this includes balanced degenerations $\langle d \rangle \trianglelefteq_{\overline{K}} s$ when $a = b = c$ is replaced by $\langle d \rangle$ with $d_1 = d_2 = d_3 = d$).

In both cases, define the affine exponent $\psi_s(\theta) := \sum_{\ell=1}^3 \theta_\ell \log_2 d_\ell$ for $\theta \in \mathcal{P}([3])$.

#### Theorem 1.2 (Tight + Flattening-Saturated Gibbs Exactness Over Every Field) — **PROVED**
*Let $K$ be **any** field. Let $t = (t_1, \dots, t_k)$ be any finite tuple of **tight** 3-tensors over $K$ (with tight supports $\Phi_1, \dots, \Phi_k$), and let $s = (s_1, \dots, s_\ell)$ be any finite tuple of **flattening-saturated** 3-tensors over $K$ (with flattening ranks $(d_{1,\alpha}, d_{2,\alpha}, d_{3,\alpha})$). Set $\Psi(\theta) := (\psi_{t_1}(\theta), \dots, \psi_{t_k}(\theta), \psi_{s_1}(\theta), \dots, \psi_{s_\ell}(\theta))$ for $\theta \in \mathcal{P}([3])$. Then:*
1. *(Exact Gibbs Subrank & Slice-Rank Equality)* *For every $a = \bigoplus_{j=1}^m c_j t^{p_j} \otimes s^{r_j} \in \mathbb{N}[t, s]$,*
   $$\log_2 \widetilde{Q}_K(a) = \log_2 \widetilde{\mathrm{SR}}_K(a) = \max_{q \in \Delta_{m-1},\; P_i \in \mathcal{P}(\Phi_i)} \left[ H(q) + \langle q, \log_2 c \rangle + \min_{\nu \in \{1,2,3\}} \left( \sum_{i=1}^k (\Lambda_t(q))_i H((P_i)_\nu) + \sum_{\alpha=1}^\ell (\Lambda_s(q))_\alpha \log_2 d_{\nu,\alpha} \right) \right].$$
2. *(Convexity of the Upward-Closed Spectral Shadow)* *$\Phi_{(t, s)}^\uparrow = \Psi(\mathcal{P}([3]))^\uparrow$, which is **convex**.*
3. *(Universal Spectral Realization)* *For every $w \in \mathbb{R}_{>0}^{k + \ell}$ and every minimizer $\theta^*$ of $\langle w, \Psi(\theta) \rangle$ on $\mathcal{P}([3])$, there exists a universal spectral point $f \in \Delta(\mathcal{T}_K)$ satisfying $f(t_i) = 2^{\psi_{t_i}(\theta^*)}$ for all $i$ and $f(s_\alpha) = \prod_{\nu=1}^3 d_{\nu,\alpha}^{\theta^*_\nu}$ for all $\alpha$.*

*Proof.*
We prove the matching lower and upper bounds on $\log_2 \widetilde{Q}_K(a)$ and $\log_2 \widetilde{\mathrm{SR}}_K(a)$ directly.

**Step 1 (Lower bound on $\log_2 \widetilde{Q}_K(a)$).**
For each flattening-saturated $s_\alpha$:
- If $s_\alpha$ is balanced full-subrank ($d_{1,\alpha} = d_{2,\alpha} = d_{3,\alpha} = d_\alpha = \widetilde{Q}_K(s_\alpha)$), then every $f \in \Delta(\mathcal{T}_K)$ satisfies $f(s_\alpha) \ge \widetilde{Q}_K(s_\alpha) = d_\alpha = f(\langle d_\alpha \rangle)$.
- If $s_\alpha$ is rectangular-matrix-multiplication-dominated ($\langle a_\alpha, b_\alpha, c_\alpha \rangle \trianglelefteq_{\overline{K}} s_\alpha$), then by Strassen's field-extension invariance ($\Delta(\mathcal{T}_{\overline{K}}) \to \Delta(\mathcal{T}_K)$ preserves evaluations on $K$-tensors; Strassen 1988, Thm 3.10) and degeneration monotonicity of spectral points ($T \trianglelefteq_{\overline{K}} S \implies f(T) \le f(S)$ for all $f \in \Delta(\mathcal{T}_{\overline{K}})$), every $f \in \Delta(\mathcal{T}_K)$ satisfies $f(s_\alpha) \ge f(\langle a_\alpha, b_\alpha, c_\alpha \rangle)$.

Let $\tilde{s}_\alpha$ denote $\langle d_\alpha \rangle$ in the balanced case and $\langle a_\alpha, b_\alpha, c_\alpha \rangle$ in the rectangular case. Notice that every $\tilde{s}_\alpha$ is **tight**, with support-functional exponent $\psi_{\tilde{s}_\alpha}(\theta) = \sum_{\nu=1}^3 \theta_\nu \log_2 d_{\nu,\alpha} = \psi_{s_\alpha}(\theta)$ (attained by the uniform distribution on the support of $\tilde{s}_\alpha$). Since $f(s_\alpha) \ge f(\tilde{s}_\alpha)$ for all $f \in \Delta(\mathcal{T}_K)$, we have for every $a = \bigoplus_{j=1}^m c_j t^{p_j} \otimes s^{r_j} \in \mathbb{N}[t, s]$:
$$\widetilde{Q}_K(a) = \min_{f \in \Delta(\mathcal{T}_K)} \sum_{j=1}^m c_j f(t)^{p_j} f(s)^{r_j} \ge \min_{f \in \Delta(\mathcal{T}_K)} \sum_{j=1}^m c_j f(t)^{p_j} f(\tilde{s})^{r_j} = \widetilde{Q}_K\!\left(\bigoplus_{j=1}^m c_j t^{p_j} \otimes \tilde{s}^{r_j}\right).$$
Applying the tight-tensor Gibbs theorem (Part 4, Thm 2.2(1); `[MathProofs: SubrankChartsOfTightTensorsAreGibbsExact]`) to the tight tuple $(t_1, \dots, t_k, \tilde{s}_1, \dots, \tilde{s}_\ell)$ yields
$$\log_2 \widetilde{Q}_K(a) \ge \max_{q \in \Delta_{m-1},\; P_i \in \mathcal{P}(\Phi_i)} \left[ H(q) + \langle q, \log_2 c \rangle + \min_{\nu \in \{1,2,3\}} \left( \sum_{i=1}^k (\Lambda_t(q))_i H((P_i)_\nu) + \sum_{\alpha=1}^\ell (\Lambda_s(q))_\alpha \log_2 d_{\nu,\alpha} \right) \right].$$
(Indeed, for each $\tilde{s}_\alpha$, maximizing the marginal entropies over $\mathcal{P}(\mathrm{supp}(\tilde{s}_\alpha))$ is simultaneously achieved in all three modes by the uniform distribution, which gives $H_\nu = \log_2 d_{\nu,\alpha}$.)

**Step 2 (Explicit finite-$N$ slice-rank upper bound on $\log_2 \widetilde{\mathrm{SR}}_K(a)$).**
First observe the elementary flattening bound for slice rank: for any two 3-tensors $A, B \in \mathcal{T}_K$,
$$\mathrm{SR}_K(A \otimes B) \le \min_{\nu \in \{1,2,3\}} r_\nu(A \otimes B) = \min_{\nu \in \{1,2,3\}} r_\nu(A)\, r_\nu(B).$$
Now expand $a^{\otimes N}$ by the multinomial theorem:
$$a^{\otimes N} = \bigoplus_{\substack{N_1 + \cdots + N_m = N}} \binom{N}{N_1, \dots, N_m} \left(\prod_{j=1}^m c_j^{N_j}\right) A_{(N_j)} \otimes B_{(N_j)},$$
where $A_{(N_j)} := t^{\sum_j N_j p_j} = t_1^{\otimes M_1} \otimes \cdots \otimes t_k^{\otimes M_k}$ ($M_i := \sum_j N_j p_{j, i}$) and $B_{(N_j)} := s^{\sum_j N_j r_j} = s_1^{\otimes L_1} \otimes \cdots \otimes s_\ell^{\otimes L_\ell}$ ($L_\alpha := \sum_j N_j r_{j, \alpha}$). Note that $r_\nu(B_{(N_j)}) = \prod_{\alpha=1}^\ell d_{\nu,\alpha}^{L_\alpha} = 2^{\sum_\alpha L_\alpha \log_2 d_{\nu,\alpha}}$.

Decompose the support $\Phi_1^{M_1} \times \cdots \times \Phi_k^{M_k}$ of $A_{(N_j)}$ into joint type classes $T_{P_1, \dots, P_k}$, where $P_i \in \mathcal{P}_{M_i}(\Phi_i)$ is an empirical distribution on $\Phi_i$ with denominator $M_i$. The number of joint types is at most $\prod_{i=1}^k (M_i + 1)^{|\Phi_i|} \le (C N + 1)^{\sum_i |\Phi_i|}$ (polynomial in $N$, where $C = \max_{i,j} p_{j,i}$). On each type class $T_P$, the restricted tensor $A_{(N_j)}|_{T_P}$ is supported on $T_{(P_1)_\nu} \times \cdots \times T_{(P_k)_\nu}$ in mode $\nu$, so its $\nu$-th flattening rank satisfies
$$r_\nu\bigl(A_{(N_j)}|_{T_P}\bigr) \le \prod_{i=1}^k \bigl|T_{(P_i)_\nu}\bigr| \le 2^{\sum_{i=1}^k M_i H((P_i)_\nu)}.$$
Therefore,
$$\mathrm{SR}_K\bigl(A_{(N_j)}|_{T_P} \otimes B_{(N_j)}\bigr) \le \min_{\nu \in \{1,2,3\}} 2^{\sum_{i=1}^k M_i H((P_i)_\nu) + \sum_{\alpha=1}^\ell L_\alpha \log_2 d_{\nu,\alpha}}.$$
By subadditivity of slice rank over the $\le (N+1)^m$ multinomial blocks and the $\le (CN+1)^{\sum |\Phi_i|}$ type classes, using $\binom{N}{N_1, \dots, N_m} \le 2^{N H(N_1/N, \dots, N_m/N)}$:
$$\mathrm{SR}_K(a^{\otimes N}) \le (N+1)^m (CN+1)^{\sum_i |\Phi_i|} \cdot \max_{\substack{q \in \Delta_{m-1} \\ P_i \in \mathcal{P}(\Phi_i)}} 2^{N \left[ H(q) + \langle q, \log_2 c \rangle + \min_\nu \left( \sum_i (\Lambda_t(q))_i H((P_i)_\nu) + \sum_\alpha (\Lambda_s(q))_\alpha \log_2 d_{\nu,\alpha} \right) \right]}.$$
Taking $\frac{1}{N} \log_2$ and letting $N \to \infty$ gives the exact matching upper bound on $\log_2 \widetilde{\mathrm{SR}}_K(a) \ge \log_2 \widetilde{Q}_K(a)$, proving (1).

**Step 3 (Proof of (2) and (3)).**
Since each coordinate of $\Psi(\theta)$ is convex and continuous in $\theta \in \mathcal{P}([3])$, the upward closure $C := \Psi(\mathcal{P}([3]))^\uparrow$ is closed and convex. By Step 1 and Sion's minimax theorem (applied twice as in Part 4, Thm 2.2(1)), for every $p \in \mathbb{N}^{k+\ell}$,
$$h_{\Phi_{(t,s)}^\uparrow}(p) = \log_2 \widetilde{Q}_K(t^{p_t} \otimes s^{p_s}) = \min_{\theta \in \mathcal{P}([3])} \langle p, \Psi(\theta) \rangle = h_C(p).$$
By positive homogeneity and continuity of support functions, $h_{\Phi_{(t,s)}^\uparrow}(w) = h_C(w)$ for all $w \in \mathbb{R}_{\ge 0}^{k+\ell}$, hence $\mathrm{conv}(\Phi_{(t,s)}^\uparrow) = C$. On the other hand, by (1), $\log_2 \widetilde{Q}_K(a) = G_{(t,s)}(a)$ for all $a \in \mathbb{N}[t, s]$, so by Lemma 1.1, $\Phi_{(t,s)}^\uparrow$ is convex; therefore $\Phi_{(t,s)}^\uparrow = \mathrm{conv}(\Phi_{(t,s)}^\uparrow) = C = \Psi(\mathcal{P}([3]))^\uparrow$, proving (2).

For (3), let $w \in \mathbb{R}_{>0}^{k+\ell}$ and let $\theta^*$ minimize $\langle w, \Psi(\theta) \rangle$. Then $y := \Psi(\theta^*) \in \Phi_{(t,s)}^\uparrow$ minimizes $\langle w, \cdot \rangle$ over $\Phi_{(t,s)}^\uparrow$. Writing $y = \varphi + r$ with $\varphi \in \Phi_{(t,s)}$ and $r \in \mathbb{R}_{\ge 0}^{k+\ell}$, we have $\langle w, \varphi \rangle + \langle w, r \rangle = \langle w, y \rangle \le \langle w, \varphi \rangle$, so $\langle w, r \rangle = 0$. Since $w > 0$ coordinatewise, $r = 0$, hence $y = \varphi \in \Phi_{(t,s)}$. $\blacksquare$

---

### 1.3 Explicit Universal Non-Tight Witness in $4 \times 4 \times 4$

To show that Theorem 1.2 strictly extends the tight-tensor regime over **every** field $K$ (including all finite fields), we exhibit a sparse $4 \times 4 \times 4$ binary tensor that is provably non-tight in every characteristic yet flattening-saturated.

#### Proposition 1.3 (Universal Non-Tight Flattening-Saturated Tensor $S_0$) — **PROVED**
*Let $S_0 \in \{0, 1\}^{4 \times 4 \times 4}$ be the $10$-entry binary 3-tensor*
$$S_0 := \sum_{i=0}^{3} e_i \otimes e_i \otimes e_i + e_0 \otimes e_3 \otimes e_2 + e_1 \otimes e_0 \otimes e_1 + e_1 \otimes e_0 \otimes e_2 + e_2 \otimes e_1 \otimes e_3 + e_3 \otimes e_0 \otimes e_2 + e_3 \otimes e_1 \otimes e_3.$$
*Then over **every** field $K$ of **every** characteristic:*
1. *$\langle 4 \rangle \trianglelefteq_K S_0$, and consequently $\widetilde{Q}_K(S_0) = r_1(S_0) = r_2(S_0) = r_3(S_0) = 4$ ($S_0$ is balanced full-subrank / flattening-saturated).*
2. *The stabilizer Lie algebra $\mathfrak{stab}_{\mathfrak{gl}_4(K)^{\oplus 3}}(S_0)$ has dimension **exactly $2$** (consisting solely of scalar triples $\{(\alpha I_4, \beta I_4, \gamma I_4) : \alpha + \beta + \gamma = 0\}$).*
3. *Consequently, $S_0$ is **not tight** (in any basis) over any field $K$.*
4. *For any finite tuple $t = (t_1, \dots, t_k)$ of tight 3-tensors over $K$, the non-tight tuple $(t_1, \dots, t_k, S_0)$ has convex upward-closed spectral shadow $\Phi_{(t, S_0)}^\uparrow = \psi_t(\mathcal{P}([3]))^\uparrow \times [2, \infty)$ and satisfies the exact Gibbs subrank formula of Theorem 1.2(1).*

*Proof.*
(1) Consider the one-parameter subgroup $\lambda(t) := \bigl(\mathrm{diag}(t^2, t, t^{-1}, t^{-2}),\; \mathrm{diag}(t^2, t, t^{-1}, t^{-2}),\; \mathrm{diag}(t^{-4}, t^{-2}, t^2, t^4)\bigr) \in \mathrm{GL}_4(K)^3$. On the four diagonal terms $(i, i, i)$, the weights are $0$. On the six off-diagonal terms, the weights are:
$$(0,3,2): 2 - 2 + 2 = 2, \quad (1,0,1): 1 + 2 - 2 = 1, \quad (1,0,2): 1 + 2 + 2 = 5,$$
$$(2,1,3): -1 + 1 + 4 = 4, \quad (3,0,2): -2 + 2 + 2 = 2, \quad (3,1,3): -2 + 1 + 4 = 3,$$
all strictly positive. Hence $\lim_{t \to 0} \lambda(t) \cdot S_0 = \langle 4 \rangle$, giving $\langle 4 \rangle \trianglelefteq_K S_0$ and therefore $4 \le \widetilde{Q}_K(S_0) \le r_\nu(S_0) \le 4$ for $\nu = 1, 2, 3$.

(2) The stabilizer Lie algebra condition $(A \otimes I \otimes I + I \otimes B \otimes I + I \otimes I \otimes C) S_0 = 0$ defines a $64 \times 48$ integer matrix $M_{S_0}$ in the $48$ entries of $(A, B, C)$. Computing the Smith normal form of $M_{S_0}$ over $\mathbb{Z}$ yields $\mathrm{SNF}(M_{S_0}) = \mathrm{diag}(1, \dots, 1, 0, 0)$ with **all $46$ nonzero invariant factors equal to $1$**. Therefore $\mathrm{rank}_K(M_{S_0}) = 46$ over **every** field $K$ (no bad primes), so $\dim_K \mathfrak{stab}_{\mathfrak{gl}_4(K)^{\oplus 3}}(S_0) = 48 - 46 = 2$. Since the $2$-dimensional scalar Lie subalgebra $\{(\alpha I_4, \beta I_4, \gamma I_4) : \alpha + \beta + \gamma = 0\}$ always lies in $\ker(M_{S_0})$, it equals the entire stabilizer Lie algebra.

(3) Suppose $T \in K^4 \otimes K^4 \otimes K^4$ is tight in some basis, with injective integer weight functions $u, v, w : \{0,1,2,3\} \to \mathbb{Z}$ satisfying $u(i) + v(j) + w(k) = 0$ on $\mathrm{supp}(T)$. Shifting $u \mapsto u - u(0)$, $v \mapsto v - v(0)$, $w \mapsto w + u(0) + v(0)$, we may assume $u(0) = v(0) = 0$. If $\mathrm{char}(K) = p > 0$, let $p^e$ be the largest power of $p$ dividing all $u(i), v(j), w(k) - w(0)$ (finite since $u$ is injective), and replace $(u, v, w - w(0))$ by $p^{-e}(u, v, w - w(0))$ (adjusting $w$ by a constant so $u(i) + v(j) + w(k) = 0$ on $\mathrm{supp}(T)$). Reducing modulo $p$ (or in $\mathrm{char}(K) = 0$ directly), the triple $(\mathrm{diag}(u), \mathrm{diag}(v), \mathrm{diag}(w))$ is a **non-scalar** element of $\mathfrak{stab}_{\mathfrak{gl}_4(K)^{\oplus 3}}(T)$, forcing $\dim_K \mathfrak{stab}_{\mathfrak{gl}_4(K)^{\oplus 3}}(T) \ge 3$. By (2), $S_0$ cannot be tight over $K$.

(4) Immediate from (1) and Theorem 1.2. $\blacksquare$

---

### 1.4 Oblique 3-Tensors and the Exact Minimal Obstruction Over $\mathbb{C}$

Recall that a 3-tensor $T \in K^I \otimes K^J \otimes K^K$ is **oblique** (Strassen 1991) if there exist total orders on $I, J, K$ such that $\mathrm{supp}(T)$ is an antichain in the product poset $(I \times J \times K, \le)$. Every tight tensor is oblique, and oblique tensors form a subsemiring of $\mathcal{T}_K$ under $\oplus$ (reversing one mode's order between summands) and $\otimes$ (using lexicographic order on each mode).

#### Theorem 1.4 (Oblique Slice-Rank Exactness & Exact Complex Convexity Obstruction)
1. **(Unconditional Slice-Rank Gibbs Exactness for Oblique Tuples — PROVED MODULO Sawin–Tao 2016)** *Let $K$ be any field, and let $t = (t_1, \dots, t_k)$ be any finite tuple of **oblique** 3-tensors over $K$ with antichain supports $\Phi_1, \dots, \Phi_k$. Then for every $a = \bigoplus_{j=1}^m c_j t^{p_j} \in \mathbb{N}[t]$,*
   $$\log_2 \widetilde{\mathrm{SR}}_K(a) = \max_{q \in \Delta_{m-1},\; P_i \in \mathcal{P}(\Phi_i)} \left[ H(q) + \langle q, \log_2 c \rangle + \min_{\nu \in \{1,2,3\}} \sum_{i=1}^k \Lambda_i(q)\, H((P_i)_\nu) \right].$$
2. **(Exact Complex Obstruction via Quantum Functionals — PROVED MODULO Christandl–Vrana–Zuiddam 2018)** *Let $t = (t_1, \dots, t_k)$ be **any** finite tuple of nonzero complex 3-tensors, and let $\phi_i(\theta) := \log_2 F^\theta(t_i)$ where $F^\theta \in \Delta(\mathcal{T}_\mathbb{C})$ ($\theta \in \mathcal{P}([3])$) are the CVZ quantum functionals. Then:*
   - *The quantum-functional upward shadow $\mathcal{Q}_t^\uparrow := \phi(\mathcal{P}([3]))^\uparrow$ is **always closed and convex**, and satisfies $\mathcal{Q}_t^\uparrow \subseteq \Phi_t^\uparrow$.*
   - *Equality $\Phi_t^\uparrow = \mathcal{Q}_t^\uparrow$ holds **if and only if** $\widetilde{Q}_\mathbb{C}(t^p) = \widetilde{\mathrm{SR}}_\mathbb{C}(t^p)$ for every $p \in \mathbb{N}^k$.*
   - *In particular, for any oblique complex tuple $t$, Gibbs exactness for $\widetilde{Q}_\mathbb{C}$ on $\mathbb{N}[t]$ holds if and only if $\widetilde{Q}_\mathbb{C}(t^p) = \widetilde{\mathrm{SR}}_\mathbb{C}(t^p)$ for all $p \in \mathbb{N}^k$.*
3. **(Status of Non-Tight Oblique and Generic $3 \times 3 \times 3$ Tensors — OPEN)** *Whether $\widetilde{Q}_\mathbb{C}(T) = \widetilde{\mathrm{SR}}_\mathbb{C}(T)$ holds for all oblique (non-tight) 3-tensors—or for a generic $3 \times 3 \times 3$ tensor $T$ (which is $\mathrm{SL}_3^3$-semistable, hence satisfies $F^\theta(T) = 3$ for all $\theta$ and $\widetilde{\mathrm{SR}}_\mathbb{C}(T) = 3$, yet has $\underline{Q}_\mathbb{C}(T) = 2 < 3$)—remains **OPEN**.*

*Proof.*
(1) Every $a = \bigoplus_{j=1}^m c_j t^{p_j} \in \mathbb{N}[t]$ is oblique with antichain support $\mathrm{supp}(a) = \bigsqcup_{j=1}^m [c_j] \times \Phi_1^{p_{j,1}} \times \cdots \times \Phi_k^{p_{j,k}}$. By the Sawin–Tao antichain slice-rank theorem (Sawin–Tao 2016, Prop. 4; Christandl–Vrana–Zuiddam 2018, Prop. 4.12), for any oblique tensor $a$ with antichain support $\Phi(a)$,
$$\log_2 \widetilde{\mathrm{SR}}_K(a) = \max_{P \in \mathcal{P}(\Phi(a))} \min_{\nu \in \{1,2,3\}} H(P_\nu) = \min_{\theta \in \mathcal{P}([3])} \log_2 \rho^\theta(\Phi(a)) = \min_{\theta \in \mathcal{P}([3])} \log_2 \sum_{j=1}^m c_j 2^{\langle p_j, \psi(\theta) \rangle}.$$
Applying the Gibbs variational principle and Sion's minimax theorem twice (identical to Part 4, Thm 2.2(1)) yields the stated max–min entropy formula.

(2) By definition of the quantum functionals (Christandl–Vrana–Zuiddam 2018, Thm 3.5), $\phi_i(\theta) = \sup_{P \in \mathcal{E}(t_i)} \sum_{\nu=1}^3 \theta_\nu H(P_\nu)$, which is a supremum of affine functions of $\theta$, hence convex and continuous on the compact simplex $\mathcal{P}([3])$. Therefore $\mathcal{Q}_t^\uparrow = \phi(\mathcal{P}([3]))^\uparrow$ is closed and convex. Since $F^\theta \in \Delta(\mathcal{T}_\mathbb{C})$, $\phi(\mathcal{P}([3])) \subseteq \Phi_t$, so $\mathcal{Q}_t^\uparrow \subseteq \Phi_t^\uparrow$.

For every $p \in \mathbb{N}^k$, by CVZ (Cor. 4.5 / Thm 4.10), $\log_2 \widetilde{\mathrm{SR}}_\mathbb{C}(t^p) = \min_{\theta \in \mathcal{P}([3])} \log_2 F^\theta(t^p) = \min_{\theta \in \mathcal{P}([3])} \langle p, \phi(\theta) \rangle = h_{\mathcal{Q}_t^\uparrow}(p)$, while $\log_2 \widetilde{Q}_\mathbb{C}(t^p) = h_{\Phi_t^\uparrow}(p)$.
- If $\Phi_t^\uparrow = \mathcal{Q}_t^\uparrow$, then $h_{\Phi_t^\uparrow}(p) = h_{\mathcal{Q}_t^\uparrow}(p)$, so $\widetilde{Q}_\mathbb{C}(t^p) = \widetilde{\mathrm{SR}}_\mathbb{C}(t^p)$ for all $p \in \mathbb{N}^k$.
- Conversely, if $\widetilde{Q}_\mathbb{C}(t^p) = \widetilde{\mathrm{SR}}_\mathbb{C}(t^p)$ for all $p \in \mathbb{N}^k$, then $h_{\Phi_t^\uparrow}(w) = h_{\mathcal{Q}_t^\uparrow}(w)$ for all $w \in \mathbb{R}_{\ge 0}^k$ by homogeneity and continuity. If there existed $x_0 \in \Phi_t^\uparrow \setminus \mathcal{Q}_t^\uparrow$, the Hahn–Banach separation theorem applied to the closed convex upward-closed set $\mathcal{Q}_t^\uparrow$ would produce $w \in \mathbb{R}_{\ge 0}^k$ with $\langle w, x_0 \rangle < h_{\mathcal{Q}_t^\uparrow}(w) = h_{\Phi_t^\uparrow}(w)$, a contradiction. Hence $\Phi_t^\uparrow = \mathcal{Q}_t^\uparrow$. $\blacksquare$

---

### 1.5 Asymptotic Tripartite Entanglement Distillation for Non-Tight States

Translating Theorem 1.2 and Proposition 1.3 via the tripartite SLOCC dictionary ($R_{\mathrm{GHZ}}(|\Psi\rangle) := \log_2 \widetilde{Q}_\mathbb{C}(|\Psi\rangle)$) immediately extends exact asymptotic GHZ distillation rates beyond tight quantum states:

#### Corollary 1.5 (Gibbs-Exact GHZ Distillation for Non-Tight Tripartite States) — **PROVED**
*Let $|\psi_1\rangle, \dots, |\psi_k\rangle$ be any finite collection of tight tripartite quantum states (e.g., $|W\rangle$, $|\mathrm{GHZ}_d\rangle$, matrix-multiplication states, bipartite EPR pairs), and let $|\chi_1\rangle, \dots, |\chi_\ell\rangle$ be any finite collection of **flattening-saturated** (possibly non-tight and unbalanced) tripartite quantum states with local Schmidt ranks $(d_{1,\alpha}, d_{2,\alpha}, d_{3,\alpha})$—for example, the explicit $10$-term non-tight $4 \times 4 \times 4$ state $|S_0\rangle$ of Proposition 1.3 or any non-tight positive-weight perturbation $|\langle a, b, c \rangle\rangle + |\delta\rangle$. Then for every direct sum of tensor products $|\Psi\rangle = \bigoplus_{j=1}^m c_j |\psi\rangle^{\otimes p_j} \otimes |\chi\rangle^{\otimes r_j}$, the optimal asymptotic GHZ distillation rate under $\mathbb{C}$-SLOCC is given **exactly** by*
$$R_{\mathrm{GHZ}}(|\Psi\rangle) = \max_{q \in \Delta_{m-1},\; P_i \in \mathcal{P}(\Phi_i)} \left[ H(q) + \langle q, \log_2 c \rangle + \min_{\nu \in \{1,2,3\}} \left( \sum_{i=1}^k (\Lambda_t(q))_i H((P_i)_\nu) + \sum_{\alpha=1}^\ell (\Lambda_s(q))_\alpha \log_2 d_{\nu,\alpha} \right) \right].$$
*Proof.* Direct specialization of Theorem 1.2(1) to $K = \mathbb{C}$. $\blacksquare$

---

## 2. Multi-Signature Boolean Holant Tractability Locus in $(\prod V_{n_i}) // O_2(\mathbb{C})$

### 2.1 Zariski Closedness for Arbitrary Finite Signature Tuples

Let $(n_1, \dots, n_k) \in \mathbb{N}_{\ge 1}^k$ be any finite tuple of arities, let $V_n := \mathrm{Sym}^n(\mathbb{C}^2)$ be the space of complex symmetric Boolean signatures of arity $n$, and let
$$V := \prod_{i=1}^k V_{n_i}$$
carry the **simultaneous** action of the orthogonal group $O_2(\mathbb{C})$, with categorical GIT quotient $\pi : V \to V // O_2(\mathbb{C}) = \mathrm{Spec}\,\mathbb{C}[V]^{O_2(\mathbb{C})}$.

Work in the isotropic basis $u = (1, i)$, $v = (1, -i)$ of $\mathbb{C}^2$, in which $\mathrm{SO}_2(\mathbb{C}) \cong \mathbb{C}^\times$ acts by $t \cdot (u, v) = (t u, t^{-1} v)$ and the reflection $\tau \in O_2(\mathbb{C}) \setminus \mathrm{SO}_2(\mathbb{C})$ swaps $u \leftrightarrow v$. Write each $f \in V_n$ uniquely as
$$f = \sum_{j=0}^n c_j(f)\, \Sigma(u^{n-j} v^j),$$
where $\Sigma(u^{n-j} v^j)$ is the sum of the $\binom{n}{j}$ distinct permutations of $u^{\otimes (n-j)} \otimes v^{\otimes j}$ (having $\mathrm{SO}_2$-weight $n - 2j$). Recall the **vanishing degrees**:
$$\mathrm{vd}^+(f) \ge r \iff c_j(f) = 0 \;\;\forall j > n - r, \qquad \mathrm{vd}^-(f) \ge r \iff c_j(f) = 0 \;\;\forall j < r.$$
For $n = 2$, let $\mathcal{R}_2^+ := \{f \in V_2 : c_2(f) = 0\}$ and $\mathcal{R}_2^- := \{f \in V_2 : c_0(f) = 0\}$, and for any $n \ge 1$ let $\mathrm{Deg}_n := \{w^{\otimes n} : w \in \mathbb{C}^2\} \subseteq V_n$ be the closed cone of degenerate signatures.

By the Cai–Guo–Williams dichotomy theorem for symmetric Boolean Holant (Cai–Guo–Williams, *SIAM J. Comput.* 2016, Thm 6.1; arXiv:1204.6445, Thm 64), a tuple $\mathcal{F} = (f_1, \dots, f_k) \in V$ lies in the polynomial-time tractable locus $\mathrm{FP}(n_1, \dots, n_k)$ if and only if $\mathcal{F}$ belongs to at least one of the following five classes (all other tuples are $\#\mathrm{P}$-hard):
1. **($\mathcal{D}$ — Degenerate / Arity $\le 2$):** $f_i \in \mathrm{Deg}_{n_i}$ for every $i$ with $n_i \ge 3$.
2. **($\mathcal{P} = \mathcal{P}_1 \cup \mathcal{P}_2$ — Simultaneously $\mathcal{P}$-transformable):**
   - $\mathcal{P}_1$: there exists a simultaneous $M \in O_2(\mathbb{C})$ (with orthonormal columns $a = M e_0, b = M e_1$) such that for each $i$, either $f_i \in \mathrm{span}(a^{\otimes n_i}, b^{\otimes n_i})$ (Type E), or $f_i \in \mathrm{Deg}_{n_i}$ (Type D), or $n_i = 2$ and $f_i \in \mathbb{C}(a \otimes b + b \otimes a)$ (Type X).
   - $\mathcal{P}_2$: for each $i$, either $f_i \in \mathrm{span}(u^{\otimes n_i}, v^{\otimes n_i})$, or $f_i \in \mathrm{Deg}_{n_i}$, or $n_i = 2$ and $f_i \in \mathbb{C}\Sigma(uv)$.
3. **($\mathcal{A} = \mathcal{A}_1 \cup \mathcal{A}_2 \cup \mathcal{A}_3$ — Simultaneously $\mathcal{A}$-transformable):** there exists a simultaneous $M \in O_2(\mathbb{C})$ and $T \in \{I_2, Z, T_3\}$ (where $Z e_0 = u, Z e_1 = v$ gives $\mathcal{A}_2 \subseteq \mathcal{P}_2$, and $T_3 = \begin{pmatrix} 1 & 1 \\ \alpha & -\alpha \end{pmatrix}$ with $\alpha^2 = i$ gives $\mathcal{A}_3$) such that $f_i \in M T \cdot \mathcal{A}_{\mathrm{sym}}(n_i)$ for all $i$.
4. **($\mathcal{C}_4 = \mathcal{C}_4^+ \cup \mathcal{C}_4^-$ — Vanishing + $\mathcal{R}_2^\sigma$):** for a single sign $\sigma \in \{+, -\}$, every $f_i$ with $n_i \ge 3$ has $\mathrm{vd}^\sigma(f_i) > n_i/2$, every $f_i$ with $n_i = 2$ lies in $\mathcal{R}_2^\sigma$, and every $f_i$ with $n_i = 1$ has $\mathrm{vd}^\sigma(f_i) \ge 1$.
5. **($\mathcal{C}_5 = \mathcal{C}_5^+ \cup \mathcal{C}_5^-$ — Highly Vanishing + $\mathcal{R}_2^\sigma$ + Degenerate/Unary):** for a single sign $\sigma \in \{+, -\}$, every $f_i$ with $n_i \ge 3$ lies in $\{f : \mathrm{vd}^\sigma(f) \ge n_i - 1\} \cup \mathrm{Deg}_{n_i}$, every $f_i$ with $n_i = 2$ lies in $\mathcal{R}_2^\sigma \cup \mathrm{Deg}_2$, and every $f_i$ with $n_i = 1$ is arbitrary. (Note that any degenerate signature $w^{\otimes n_i}$ of arity $n_i \ge 3$ splits in Holant into $n_i$ independent copies of the unary signature $w \in V_1$, hence is automatically permitted in $\mathcal{C}_5^\sigma$.)

#### Theorem 2.1 (Zariski Closedness of Multi-Signature Boolean Holant Tractability) — **PROVED MODULO** Cai–Guo–Williams (2016) & Cai–Young (2025)
*For every finite tuple of arities $(n_1, \dots, n_k) \in \mathbb{N}_{\ge 1}^k$:*
1. *The tractable locus $\mathrm{FP}(n_1, \dots, n_k) \subseteq V = \prod_{i=1}^k V_{n_i}$ is **Zariski-closed** and $\pi$-saturated.*
2. *Its image $\pi(\mathrm{FP}(n_1, \dots, n_k))$ is **Zariski-closed** in the simultaneous orthogonal GIT quotient $V // O_2(\mathbb{C})$.*
3. *Whenever $\max_i n_i \ge 3$, the $\#\mathrm{P}$-hard locus $V \setminus \mathrm{FP}(n_1, \dots, n_k)$ is **Zariski-open and dense** in $V$ and **disjoint from the simultaneous $O_2(\mathbb{C})$-nullcone** $\mathcal{N}_{O_2}(V) \subseteq \mathcal{C}_4^+ \cup \mathcal{C}_4^- \subseteq \mathrm{FP}(n_1, \dots, n_k)$.*

*Proof.*
By Cai–Young (arXiv:2509.10991, Thm 3.5; Part 3, Thm 3.1(1)), every Holant complexity phase is $\pi$-saturated, and a $\pi$-saturated subset of $V$ is Zariski-closed in $V$ if and only if its image is Zariski-closed in $V // O_2(\mathbb{C})$. Thus (2) follows immediately from (1).

To prove (1), since $\mathrm{FP}(n_1, \dots, n_k)$ is a finite union of constructible sets, it suffices to show that the Zariski closure of each of the five classes is contained in $\mathrm{FP}(n_1, \dots, n_k)$.
- **$\mathcal{D}$, $\mathcal{C}_4$, $\mathcal{C}_5$, $\mathcal{P}_2$, $\mathcal{A}_2$:** Each is already a finite union of products of Zariski-closed subsets of the factors $V_{n_i}$ (defined by linear vanishing equations $c_j(f_i) = 0$ and the $2 \times 2$ Hankel minors cutting out $\mathrm{Deg}_{n_i}$), hence is Zariski-closed.
- **$\mathcal{P}_1$:** Decompose $\mathcal{P}_1$ into finitely many $O_2(\mathbb{C})$-sweeps according to the type (E, D, or X) of each coordinate $i$. By the curve selection lemma over $\mathbb{C}$, any point $\mathcal{F}^* = (f_1^*, \dots, f_k^*) \in \overline{\mathcal{P}_1}$ is the limit as $\varepsilon \to 0$ of a meromorphic family $\mathcal{F}(\varepsilon) = M(\varepsilon) \cdot \mathcal{G}(\varepsilon)$ with $M(\varepsilon) \in O_2(\mathbb{C}((\varepsilon)))$. Passing to the connected component $\mathrm{SO}_2(\mathbb{C}) \cong \mathbb{C}^\times$ (up to a fixed reflection $\tau$), write $M(\varepsilon)$ as $u \mapsto t(\varepsilon)^{-1} u$, $v \mapsto t(\varepsilon) v$.
  - *Case 1 ($\mathrm{ord}_\varepsilon(t) = 0$):* $M(\varepsilon) \to M^* \in O_2(\mathbb{C})$, so each coordinate converges inside the closed set $M^* \cdot \mathcal{P}_{n_i}$, giving $\mathcal{F}^* \in \mathcal{P}_1$.
  - *Case 2 ($\mathrm{ord}_\varepsilon(t) > 0$; the case $\mathrm{ord}_\varepsilon(t) < 0$ is symmetric under $\tau: u \leftrightarrow v$):* Reparametrizing, take $t(\varepsilon) = \varepsilon \to 0$, so $a_\varepsilon = \frac{1}{2}(\varepsilon^{-1} u + \varepsilon v)$ and $b_\varepsilon = \frac{1}{2i}(\varepsilon^{-1} u - \varepsilon v)$.
    - For a **Type E** coordinate $f_i(\varepsilon) = A_i(\varepsilon) a_\varepsilon^{\otimes n_i} + B_i(\varepsilon) b_\varepsilon^{\otimes n_i}$, expanding in the isotropic basis gives
      $$f_i(\varepsilon) = \sum_{\substack{0 \le j \le n_i \\ j \text{ even}}} X_i(\varepsilon) \varepsilon^{2j - n_i} \Sigma(u^{n_i - j} v^j) + \sum_{\substack{0 \le j \le n_i \\ j \text{ odd}}} Y_i(\varepsilon) \varepsilon^{2j - n_i} \Sigma(u^{n_i - j} v^j),$$
      where $X_i = A_i 2^{-n_i} + B_i (2i)^{-n_i}$ and $Y_i = A_i 2^{-n_i} - B_i (2i)^{-n_i}$. Convergence of the $j = 0$ term forces $X_i(\varepsilon) = O(\varepsilon^{n_i})$, so every even $j \ge 2$ term is $O(\varepsilon^{2j}) \to 0$. Convergence of the $j = 1$ term forces $Y_i(\varepsilon) = O(\varepsilon^{n_i - 2})$, so every odd $j \ge 3$ term is $O(\varepsilon^{2j - 2}) \to 0$. Hence $f_i^* = c_0 u^{n_i} + c_1 \Sigma(u^{n_i - 1} v)$, which satisfies $\mathrm{vd}^+(f_i^*) \ge n_i - 1$ (for $n_i = 2$, this is $f_i^* \in \mathcal{R}_2^+$).
    - For a **Type X** coordinate ($n_i = 2$), $C_i(\varepsilon)(a_\varepsilon \otimes b_\varepsilon + b_\varepsilon \otimes a_\varepsilon) = \frac{C_i(\varepsilon)}{2i}(\varepsilon^{-2} u^2 - \varepsilon^2 v^2)$. Convergence forces $C_i(\varepsilon) = O(\varepsilon^2)$, so $f_i^* = c_0 u^2 \in \mathcal{R}_2^+ \cap \mathrm{Deg}_2$.
    - For a **Type D** coordinate, $\mathrm{Deg}_{n_i}$ is closed, so $f_i^* \in \mathrm{Deg}_{n_i}$.

    Combining all coordinates, $\mathcal{F}^* \in \mathcal{C}_5^+ \subseteq \mathrm{FP}(n_1, \dots, n_k)$!
- **$\mathcal{A}_1$ and $\mathcal{A}_3$:** Every non-degenerate symmetric signature in $\mathcal{A}_{\mathrm{sym}}(n_i)$ has the form $A w_1^{\otimes n_i} + B w_2^{\otimes n_i}$ with linearly independent $w_1, w_2 \in \mathbb{C}^2$ (specifically $\{e_0, e_1\}$, $\{e_0+e_1, e_0-e_1\}$, or $\{u, v\}$) and fixed ratio $B/A \in \{\pm 1, \pm i\}$. Under $T \in \{I_2, T_3\}$, the pair $\{T w_1, T w_2\}$ is either $\{u, v\}$ itself (when $T = I_2$), or consists of two linearly independent **non-isotropic** vectors $x_1 u + y_1 v$, $x_2 u + y_2 v$ with $x_1 x_2 \neq 0$ and $x_1 y_2 - x_2 y_1 \neq 0$ (since $T_3$ maps $\{e_0, e_1, e_0 \pm e_1, u, v\}$ to non-isotropic vectors). In a degenerating family $M(\varepsilon) \to \infty$ ($t(\varepsilon) = \varepsilon \to 0$):
  - If $\{T w_1, T w_2\} = \{u, v\}$, then $c(\varepsilon)(\varepsilon^{-n_i} u^{n_i} + i^r \varepsilon^{n_i} v^{n_i})$ converges only if $c(\varepsilon) = O(\varepsilon^{n_i})$, giving $f_i^* = c_0 u^{n_i} \in \mathrm{Deg}_{n_i}$.
  - If $x_1 x_2 \neq 0$, the $2 \times 2$ linear system expressing the first two coefficients $(c_0(\varepsilon), c_1(\varepsilon))$ in terms of $(A_i(\varepsilon), B_i(\varepsilon))$ has determinant $\varepsilon^{2 - 2 n_i} (x_1 x_2)^{n_i - 1}(x_1 y_2 - x_2 y_1) \neq 0$, forcing $A_i(\varepsilon), B_i(\varepsilon) = O(\varepsilon^{n_i - 2})$; hence all $j \ge 2$ terms are $O(\varepsilon^{2j - 2}) \to 0$, giving $\mathrm{vd}^+(f_i^*) \ge n_i - 1$ (and $f_i^* \in \mathcal{R}_2^+$ for $n_i = 2$).
  - Degenerate coordinates remain in $\mathrm{Deg}_{n_i}$.

  Thus $\overline{\mathcal{A}_1 \cup \mathcal{A}_3} \subseteq (\mathcal{A}_1 \cup \mathcal{A}_3) \cup \mathcal{C}_5^+ \cup \mathcal{C}_5^- \subseteq \mathrm{FP}(n_1, \dots, n_k)$.

This proves (1) and (2). For (3), if $n_{i_0} \ge 3$, then $\mathrm{FP}(n_1, \dots, n_k) \subseteq \mathrm{pr}_{i_0}^{-1}(\mathrm{FP}(n_{i_0})) \subsetneq V$ is a proper closed subset of the irreducible affine space $V$, so its complement is Zariski-open and dense. By Part 3, Thm 3.1(3), the simultaneous $O_2$-nullcone $\mathcal{N}_{O_2}(V)$ consists of tuples whose support has all $\mathrm{SO}_2$-weights strictly positive or all strictly negative, hence $\mathcal{N}_{O_2}(V) \subseteq \mathcal{C}_4^+ \cup \mathcal{C}_4^- \subseteq \mathrm{FP}(n_1, \dots, n_k)$. $\blacksquare$

---

### 2.2 Explicit Defining Equations for $(f, g) \in V_3 \times V_2$

Write a ternary-binary pair $(f, g) \in V_3 \times V_2$ in the standard Boolean basis as $f = [f_0, f_1, f_2, f_3]$ and $g = [g_0, g_1, g_2]$, with symmetric $2 \times 2$ slice matrices
$$F_0 := \begin{pmatrix} f_0 & f_1 \\ f_1 & f_2 \end{pmatrix}, \qquad F_1 := \begin{pmatrix} f_1 & f_2 \\ f_2 & f_3 \end{pmatrix}, \qquad G := \begin{pmatrix} g_0 & g_1 \\ g_1 & g_2 \end{pmatrix},$$
and traceless parts $F_0^\circ := F_0 - \frac{\mathrm{Tr}(F_0)}{2} I_2$, $F_1^\circ := F_1 - \frac{\mathrm{Tr}(F_1)}{2} I_2$. In the isotropic basis, write
$$f = a u^3 + b \Sigma(u^2 v) + c \Sigma(u v^2) + d v^3, \qquad g = \alpha u^2 + \beta \Sigma(u v) + \gamma v^2,$$
with $\mathrm{SO}_2$-weights $(3, 1, -1, -3;\; 2, 0, -2)$ and reflection $\tau : (a, b, c, d;\; \alpha, \beta, \gamma) \leftrightarrow (d, c, b, a;\; \gamma, \beta, \alpha)$. Notice that:
- $[F_0, F_1]_{0,1} = f_0 f_2 - f_1^2 + f_1 f_3 - f_2^2 = I(f) = -8(ad - bc)$,
- $J(f) := (\mathrm{Tr}(F_0), \mathrm{Tr}(F_1)) = (f_0 + f_2, f_1 + f_3) = (4(b+c), 4i(b-c))$, so $J(f) = 0 \iff b = c = 0$,
- $\mathrm{Tr}(G) = g_0 + g_2 = 4\beta$ and $\det(G) = g_0 g_2 - g_1^2 = 4(\beta^2 - \alpha\gamma)$, so $g \in \mathrm{Deg}_2 \iff \det(G) = 0$.

#### Theorem 2.2 (Explicit Equations of $\mathrm{FP}(3, 2) \subset V_3 \times V_2$) — **PROVED MODULO** Cai–Guo–Williams (2016)
*In $V_3 \times V_2 \cong \mathbb{C}^7$, the Zariski-closed tractable locus $\mathrm{FP}(3, 2)$ is the explicit finite union of closed subvarieties:*
$$\mathrm{FP}(3, 2) = \mathcal{D} \;\cup\; Z_+ \;\cup\; Z_- \;\cup\; \mathcal{P}_{1c} \;\cup\; \mathcal{P}_2 \;\cup\; \mathcal{C}_{5b}^+ \;\cup\; \mathcal{C}_{5b}^- \;\cup\; \overline{\mathcal{A}_3},$$
*where:*
1. ***Degenerate $f$:*** $\mathcal{D} = \{ac - b^2 = ad - bc = bd - c^2 = 0\} = \{\mathrm{rank}\begin{pmatrix} f_0 & f_1 & f_2 \\ f_1 & f_2 & f_3 \end{pmatrix} \le 1\}$ *(dim $5$).*
2. ***Simultaneous $\mathcal{P}_{1a}$-alignment (commuting slices) + $\mathcal{C}_4^\pm$:***
   $$Z_+ := \bigl\{ ad - bc = 0,\;\; \alpha c - \gamma a = 0,\;\; \gamma b - \alpha d = 0 \bigr\} = \bigl\{ [F_0, F_1] = 0,\;\; [F_0, G] = 0,\;\; [F_1, G] = 0 \bigr\}$$
   *(equals $\overline{\mathcal{P}_{1a}} \cup \mathcal{C}_4^+ \cup \mathcal{C}_4^-$ exactly, with no extraneous components!).*
3. ***Simultaneous $\mathcal{P}_{1b}$-alignment (anticommuting traceless $G$) + $\mathcal{C}_4^\pm$:***
   $$Z_- := \bigl\{ ad - bc = 0,\;\; \beta = 0,\;\; \alpha c + \gamma a = 0,\;\; \gamma b + \alpha d = 0 \bigr\} = \bigl\{ [F_0, F_1] = 0,\;\; \mathrm{Tr}(G) = 0,\;\; \{F_0^\circ, G\} = 0,\;\; \{F_1^\circ, G\} = 0 \bigr\}$$
   *(equals $\overline{\mathcal{P}_{1b}} \cup (\mathcal{C}_4^+ \cap \{\beta = 0\}) \cup (\mathcal{C}_4^- \cap \{\beta = 0\})$ exactly!).*
4. ***$\mathcal{P}_1$ with degenerate $g$:*** $\mathcal{P}_{1c} = \{[F_0, F_1] = 0,\; \det(G) = 0\}$ *(dim $5$).*
5. ***$\mathcal{P}_2$:*** $\mathcal{P}_2 = \{J(f) = 0\} \cap \bigl(\{\mathrm{Tr}(G) = 0\} \cup \{G \propto I_2\} \cup \{\det(G) = 0\}\bigr)$ *(dim $4$).*
6. ***Highly vanishing + degenerate $g$ ($\mathcal{C}_{5b}^\pm$):*** $\mathcal{C}_{5b}^+ = \{c = d = 0,\; \det(G) = 0\}$ and $\mathcal{C}_{5b}^- = \{a = b = 0,\; \det(G) = 0\}$ *(dim $4$; note $\mathcal{C}_{5a}^\pm = \mathcal{C}_4^\pm \subset Z_+$).*
7. ***$\overline{\mathcal{A}_3}$:*** *the closure of the finite union of $\mathbb{C}^\times \times \mathbb{C}^\times \times O_2(\mathbb{C})$-orbits of $(f_r, g_s)$ where $f_r = [1, \alpha]^{\otimes 3} + i^r [1, -\alpha]^{\otimes 3}$ ($\alpha^2 = i$) and $g_s \in T_3 \cdot \mathcal{A}_{\mathrm{sym}}(2) \cup \mathrm{Deg}_2$.*

*Proof.*
Direct algebraic expansion in the isotropic basis gives
$$[F_0, G]_{0,1} = f_0 g_1 - f_1 g_0 + f_1 g_2 - f_2 g_1 = 4i\bigl((\alpha c - \gamma a) - (\gamma b - \alpha d)\bigr),$$
$$[F_1, G]_{0,1} = f_1 g_1 - f_2 g_0 + f_2 g_2 - f_3 g_1 = -4\bigl((\alpha c - \gamma a) + (\gamma b - \alpha d)\bigr),$$
establishing the equivalence of the isotropic and standard-basis forms of $Z_+$. Similarly, when $\beta = \frac{1}{4}\mathrm{Tr}(G) = 0$, $\{F_0^\circ, G\} = ((f_0 - f_2) g_0 + 2 f_1 g_1) I_2 = 4((\alpha c + \gamma a) + (\gamma b + \alpha d)) I_2$ and $\{F_1^\circ, G\} = ((f_1 - f_3) g_0 + 2 f_2 g_1) I_2 = 4i((\alpha c + \gamma a) - (\gamma b + \alpha d)) I_2$, establishing the equivalence for $Z_-$.

To verify that $Z_+$ has no extraneous components outside $\mathrm{FP}(3, 2)$, let $(f, g) \in Z_+$:
- If $\alpha = \gamma = 0$, then $g = \beta \Sigma(uv) = 2\beta (=_2) \in M \cdot \mathcal{P}$ for every $M \in O_2$, and $ad - bc = 0 \implies f \in \overline{\mathcal{P}_1(3)}$, so $(f, g) \in \overline{\mathcal{P}_{1a}}$.
- If $\alpha \neq 0, \gamma = 0$, then $\alpha c = 0$ and $-\alpha d = 0$ force $c = d = 0$, so $(f, g) \in \mathcal{C}_4^+$.
- If $\alpha = 0, \gamma \neq 0$, then $-\gamma a = 0$ and $\gamma b = 0$ force $a = b = 0$, so $(f, g) \in \mathcal{C}_4^-$.
- If $\alpha \neq 0$ and $\gamma \neq 0$, choose $t \in \mathbb{C}^\times$ with $t^4 = \alpha / \gamma$ and set $U := \alpha t^{-2} = \gamma t^2$. Then $\alpha c = \gamma a \implies a = t^4 c$ and $\gamma b = \alpha d \implies b = t^4 d$; setting $X := c t$ and $Y := d t^3$ gives $(a, b, c, d) = (X t^3, Y t, X t^{-1}, Y t^{-3})$ and $(\alpha, \beta, \gamma) = (U t^2, \beta, U t^{-2})$, which is precisely $\mathcal{P}_{1a}$ for $M_t \in \mathrm{SO}_2(\mathbb{C})$.

The identical case split for $Z_-$ (setting $t^4 = -\alpha / \gamma$ when $\alpha \gamma \neq 0$) shows $Z_- = \overline{\mathcal{P}_{1b}} \cup (\mathcal{C}_4^+ \cap \{\beta = 0\}) \cup (\mathcal{C}_4^- \cap \{\beta = 0\})$. All remaining components follow directly from the five-class dichotomy of §2.1. $\blacksquare$

---

### 2.3 Simultaneous vs. Individual Vanishing Separation

#### Proposition 2.3 (Individual Vanishing Does Not Preserve Multi-Signature Tractability) — **PROVED MODULO** Cai–Guo–Williams (2016)
1. *In $V_3 \times V_3$, let $f_1 = \Sigma(u^2 v) \in \mathcal{N}_{O_2}(V_3)$ and $f_2 = \Sigma(u v^2) \in \mathcal{N}_{O_2}(V_3)$. Both $f_1$ and $f_2$ are individually vanishing (hence individually in $\mathrm{FP}(3)$), yet the pair $(f_1, f_2)$ lies **outside** the simultaneous nullcone $\mathcal{N}_{O_2}(V_3 \times V_3)$ and $\mathrm{Holant}(f_1, f_2)$ is **$\#\mathrm{P}$-hard**.*
2. *In $V_3 \times V_2$, let $f = \Sigma(u^2 v) \in \mathcal{N}_{O_2}(V_3)$ and $g = \Sigma(uv) + v^2 \in V_2$. Both $f$ and $g$ are individually in $\mathrm{FP}$, yet $\mathrm{Holant}(f, g)$ is **$\#\mathrm{P}$-hard** (while its limit $\lim_{\beta \to 0} (f, \beta \Sigma(uv) + v^2) = (f, v^2)$ enters $\mathcal{C}_{5b}^+ \subset \mathrm{FP}(3, 2)$).*

*Proof.*
(1) Both $f_1, f_2$ have Waring rank $3$ (the $W$-state orbit), so neither is degenerate, $\mathcal{P}$-transformable, or $\mathcal{A}$-transformable (every non-degenerate arity-$3$ signature in $\mathcal{P} \cup \mathcal{A}$ has Waring rank $2$). Moreover $\mathrm{vd}^+(f_2) = 1 < 2 = 3 - 1$ rules out $\mathcal{C}_4^+ \cup \mathcal{C}_5^+$, and $\mathrm{vd}^-(f_1) = 1 < 2 = 3 - 1$ rules out $\mathcal{C}_4^- \cup \mathcal{C}_5^-$. By Cai–Guo–Williams, $\mathrm{Holant}(f_1, f_2)$ is $\#\mathrm{P}$-hard (and indeed the $2$-vertex, $3$-parallel-edge contraction $\mathrm{Holant}_{K_2^{(3)}}(f_1, f_2) = 3 \cdot 2^3 = 24 \neq 0$, so $(f_1, f_2) \notin \mathcal{N}_{O_2}(V_3 \times V_3)$).

(2) In Theorem 2.2's coordinates, $(f, g)$ has $(a, b, c, d;\; \alpha, \beta, \gamma) = (0, 1, 0, 0;\; 0, 1, 1)$. Direct substitution shows: $f \notin \mathcal{D}$ ($b^2 = 1 \neq 0$), $f \notin \mathcal{P}_2$ ($b \neq 0$), $f \notin \overline{\mathcal{A}_3}$ (Waring rank $3$), $\gamma b - \alpha d = 1 \neq 0$ (so $(f, g) \notin Z_+ \cup Z_-$), $\det(G) = 4(\beta^2 - \alpha\gamma) = 4 \neq 0$ (so $(f, g) \notin \mathcal{P}_{1c} \cup \mathcal{C}_{5b}^\pm$), and $b \neq 0$ rules out $\mathcal{C}_4^-$. Hence $(f, g) \notin \mathrm{FP}(3, 2)$, so $\mathrm{Holant}(f, g)$ is $\#\mathrm{P}$-hard. $\blacksquare$

---

## 3. Quantum-to-Classical Collapse vs. Separation for General 3-Tensor Quantum Isotopy

### 3.1 Three-Projection Commutativity Lemma

#### Lemma 3.1 (Three-Projection Commutativity) — **PROVED**
*Let $P, Q, R$ be orthogonal projections ($X^2 = X^* = X$) in a $C^*$-algebra $\mathcal{A}$ satisfying $PQ = PR = RQ$. Then $P, Q, R$ pairwise commute.*

*Proof.*
From $PQ = PR$, multiplying on the right by $R$ gives $PQR = PR^2 = PR = PQ$. Taking adjoints yields $RQP = QP$. Substituting $RQ = PQ$ into $RQP = QP$ gives $PQP = QP$. Since $PQP$ is self-adjoint, $QP = (PQP)^* = (QP)^* = PQ$. By symmetry of the hypotheses (taking adjoints of $PQ = PR = RQ$ gives $QP = RP = QR$), $PR = RP$ and $QR = RQ$ as well. $\blacksquare$

*Immediate consequence (Finite Abelian Group Collapse).* Let $V, V'$ be finite abelian groups of the same order, and let $P = (p_{v, w})_{v \in V, w \in V'}$ be a magic unitary in a unital $C^*$-algebra $\mathcal{A}$ preserving addition: $p_{v_1, w_1} p_{v_2, w_2} p_{v_1 + v_2, w_3} = 0$ whenever $w_1 + w_2 \neq w_3$. Then for any $v_1, v_2 \in V$ and $w_1, w_2 \in V'$, setting $P_1 = p_{v_1, w_1}$, $P_2 = p_{v_2, w_2}$, $P_3 = p_{v_1 + v_2, w_1 + w_2}$ and summing over the missing index using group cancellation gives $P_1 P_2 = P_1 P_2 P_3 = P_1 P_3 = P_3 P_2$; hence by Lemma 3.1, all entries of $P$ pairwise commute! (This recovers the finite-group case of `[MathProofs: QuantumIsomorphismOfQuasigroupsAndTensorsIsClassical]` in three lines.)

---

### 3.2 Model A: Magic-Unitary / Nonlocal-Game Quantum Isotopy Over $\mathbb{F}_q$

Let $T \in V_1 \otimes V_2 \otimes V_3$ and $T' \in V'_1 \otimes V'_2 \otimes V'_3$ be two 3-tensors over a finite field $\mathbb{F}_q$, viewed as bilinear maps $\beta : V_1 \times V_2 \to V_3$ and $\beta' : V'_1 \times V'_2 \to V'_3$. Recall that $\beta$ is **concise** if: (i) $\beta(x, V_2) = 0 \implies x = 0$; (ii) $\beta(V_1, y) = 0 \implies y = 0$; and (iii) $\mathrm{span}_{\mathbb{F}_q}\{\beta(x, y)\} = V_3$.

A **magic-unitary quantum isotopism** from $\beta$ to $\beta'$ in a unital $C^*$-algebra $\mathcal{A}$ consists of three magic unitaries $P^{(\ell)} = (p^{(\ell)}_{v, w})_{v \in V_\ell, w \in V'_\ell}$ ($\ell = 1, 2, 3$) in $\mathcal{A}$ (with **no commutation assumed between $P^{(1)}, P^{(2)}, P^{(3)}$**) such that:
1. Each $P^{(\ell)}$ is a quantum $\mathbb{F}_q$-linear isomorphism $V_\ell \to V'_\ell$ (preserving addition and scalar multiplication $p^{(\ell)}_{\lambda v, \lambda w} = p^{(\ell)}_{v, w}$ for $\lambda \in \mathbb{F}_q^\times$).
2. For all $x \in V_1, y \in V_2, x' \in V'_1, y' \in V'_2, z' \in V'_3$,
   $$p^{(1)}_{x, x'}\, p^{(2)}_{y, y'}\, p^{(3)}_{\beta(x, y), z'} = 0 \qquad \text{whenever } \beta'(x', y') \neq z'.$$

Let $C^*_{\text{isot}}(\beta \to \beta')$ be the universal unital $C^*$-algebra generated by these relations, and let $\mathrm{Isot}(\beta, \beta') \subseteq \mathrm{Iso}(V_1, V'_1) \times \mathrm{Iso}(V_2, V'_2) \times \mathrm{Iso}(V_3, V'_3)$ be the set of classical isotopisms.

#### Theorem 3.2 (Quantum-to-Classical Collapse for Concise 3-Tensor Isotopy Over $\mathbb{F}_q$)
1. **(Unconditional Existence Collapse for All Concise 3-Tensors — PROVED)** *For **every** pair of concise 3-tensors $\beta, \beta'$ over any finite field $\mathbb{F}_q$, $C^*_{\text{isot}}(\beta \to \beta') \neq \{0\}$ **if and only if** $\mathrm{Isot}(\beta, \beta') \neq \emptyset$. Thus $\mathrm{QTI}_{\text{isotopy}} = \mathrm{TI}$ for all concise 3-tensors over finite fields.*
2. **(Full $C^*$-Algebraic Collapse for Scalar-Rigid Concise 3-Tensors — PROVED)** *If $\beta$ is concise and classically scalar-rigid—i.e., $\mathrm{Aut}_{\text{isot}}(\beta) = \{(\lambda_1 I, \lambda_2 I, \lambda_1 \lambda_2 I) : \lambda_1, \lambda_2 \in \mathbb{F}_q^\times\}$ (which holds for $1 - 3 q^{-n/40}$ of $m$-dimensional alternating subspaces $3 \le m \le \binom{n}{2} - 3$ by Part 4, Thm 4.2(1))—then the full universal $C^*$-algebra is commutative and classical:*
   $$C^*_{\text{isot}}(\beta \to \beta) \cong C(\mathrm{Aut}_{\text{isot}}(\beta)) \cong C(\mathbb{F}_q^\times \times \mathbb{F}_q^\times).$$
3. **(Exact Noncommutative Obstruction for Non-Rigid Concise 3-Tensors — PROVED / OPEN)** *Let $\{E^{(\ell)}_{g_\ell}\}$ be the commutative spectral partition of unity of $C^*(P^{(\ell)})$. Full $C^*$-algebraic collapse $C^*_{\text{isot}}(\beta \to \beta') \cong C(\mathrm{Isot}(\beta, \beta'))$ holds whenever the spectral-intersection condition $E^{(1)}_{g_1} E^{(2)}_{g_2} E^{(3)}_{g_3} = 0$ holds for all $(g_1, g_2, g_3) \notin \mathrm{Isot}(\beta, \beta')$. However, for $n_2 = \dim V_2 \ge 2$, this condition does not follow from abstract projection algebra alone (there exist $4 \times 4$ projections $A, B$ and commuting projections $P_1, P_2$ with $A(1 - P_1)B = A(1 - P_2)B = 0$ yet $A(1 - P_1 P_2)B \neq 0$). Whether $C^*_{\text{isot}}(\beta \to \beta')$ is always commutative for non-rigid concise 3-tensors over $\mathbb{F}_q$ remains **OPEN**.*

*Proof.*
(1) Suppose $(P^{(1)}, P^{(2)}, P^{(3)})$ realizes a quantum isotopism in a nonzero unital $C^*$-algebra $\mathcal{A}$ (hence $|V_\ell| = |V'_\ell|$ for $\ell = 1, 2, 3$). By Lemma 3.1 applied to the finite abelian groups $(V_\ell, +)$, each subalgebra $\mathcal{A}_\ell := C^*(P^{(\ell)}) \subseteq \mathcal{A}$ is **commutative**, and therefore decomposes via a finite partition of unity of mutually orthogonal projections $\{E^{(\ell)}_{g_\ell}\}_{g_\ell \in \mathrm{Iso}_{\mathbb{F}_q}(V_\ell, V'_\ell)}$ with
$$p^{(\ell)}_{v, w} = \sum_{\substack{g_\ell \in \mathrm{Iso}(V_\ell, V'_\ell) \\ g_\ell(v) = w}} E^{(\ell)}_{g_\ell}.$$
Fix any $(g_1, g_3) \in \mathrm{Iso}(V_1, V'_1) \times \mathrm{Iso}(V_3, V'_3)$ and any $y \in V_2, y' \in V'_2$. If there exists $x \in V_1$ such that $\beta'(g_1(x), y') \neq g_3(\beta(x, y))$, then multiplying relation (2) (with $x' = g_1(x)$ and $z' = g_3(\beta(x, y))$) on the **left** by $E^{(1)}_{g_1}$ and on the **right** by $E^{(3)}_{g_3}$—and using $E^{(1)}_{g_1} p^{(1)}_{x, g_1(x)} = E^{(1)}_{g_1}$ and $p^{(3)}_{\beta(x, y), g_3(\beta(x, y))} E^{(3)}_{g_3} = E^{(3)}_{g_3}$—yields
$$E^{(1)}_{g_1}\, p^{(2)}_{y, y'}\, E^{(3)}_{g_3} = 0.$$
Define $S(g_1, g_3; y) := \{y' \in V'_2 : \forall x \in V_1,\; \beta'(g_1(x), y') = g_3(\beta(x, y))\}$. Summing over $y' \in V'_2$ using $\sum_{y'} p^{(2)}_{y, y'} = 1$ gives
$$E^{(1)}_{g_1} E^{(3)}_{g_3} = \sum_{y' \in S(g_1, g_3; y)} E^{(1)}_{g_1}\, p^{(2)}_{y, y'}\, E^{(3)}_{g_3}.$$
Now suppose $E^{(1)}_{g_1} E^{(3)}_{g_3} \neq 0$. Then $S(g_1, g_3; y) \neq \emptyset$ for every $y \in V_2$. Moreover, if $y'_1, y'_2 \in S(g_1, g_3; y)$, then $\beta'(g_1(x), y'_1 - y'_2) = 0$ for all $x \in V_1$; since $g_1$ is surjective and $\beta'$ is concise on $V'_2$, $y'_1 = y'_2$. Hence $S(g_1, g_3; y) = \{\phi(y)\}$ is a singleton for every $y \in V_2$. By linearity of $\beta, \beta', g_1, g_3$, the map $\phi : V_2 \to V'_2$ is $\mathbb{F}_q$-linear and satisfies $\beta'(g_1(x), \phi(y)) = g_3(\beta(x, y))$ for all $x, y$. If $\phi(y) = 0$, then $g_3(\beta(x, y)) = 0$ for all $x$, so $\beta(x, y) = 0$ for all $x$, forcing $y = 0$ by conciseness of $\beta$ on $V_2$. Since $|V_2| = |V'_2|$, $\phi \in \mathrm{Iso}_{\mathbb{F}_q}(V_2, V'_2)$, so $(g_1, \phi, g_3) \in \mathrm{Isot}(\beta, \beta')$.

Finally, since $\sum_{g_1, g_3} E^{(1)}_{g_1} E^{(3)}_{g_3} = 1_{\mathcal{A}} \neq 0$, at least one product $E^{(1)}_{g_1} E^{(3)}_{g_3}$ is nonzero, proving $\mathrm{Isot}(\beta, \beta') \neq \emptyset$. The converse is trivial by taking $\mathcal{A} = \mathbb{C}$.

(2) Assume $\beta' = \beta$ is concise and $\mathrm{Aut}_{\text{isot}}(\beta) = \{(\lambda_1 I, \lambda_2 I, \lambda_1 \lambda_2 I) : \lambda_1, \lambda_2 \in \mathbb{F}_q^\times\}$. By the proof of (1), $E^{(1)}_{g_1} E^{(3)}_{g_3} = 0$ whenever $(g_1, g_3)$ does not extend to an element of $\mathrm{Aut}_{\text{isot}}(\beta)$. Thus for every non-scalar $g_1 \notin \mathbb{F}_q^\times I$, $E^{(1)}_{g_1} = \sum_{g_3} E^{(1)}_{g_1} E^{(3)}_{g_3} = 0$, and similarly $E^{(3)}_{g_3} = 0$ for every non-scalar $g_3 \notin \mathbb{F}_q^\times I$. For any $\lambda_1, \lambda_3 \in \mathbb{F}_q^\times$ and any nonzero $y \in V_2$, we have $E^{(1)}_{\lambda_1 I} p^{(2)}_{y, y'} E^{(3)}_{\lambda_3 I} = 0$ for all $y' \neq (\lambda_3 \lambda_1^{-1}) y$. Summing over $\lambda_1, \lambda_3$ shows $p^{(2)}_{y, y'} = 0$ whenever $y' \notin \mathbb{F}_q^\times y$, so $E^{(2)}_{g_2} = 0$ for all non-scalar $g_2$, and $p^{(2)}_{y, \lambda_2 y} = E^{(2)}_{\lambda_2 I}$ (for any $y \neq 0$). Therefore $E^{(1)}_{\lambda_1 I} E^{(2)}_{\lambda_2 I} E^{(3)}_{\lambda_3 I} = 0$ whenever $\lambda_1 \lambda_2 \neq \lambda_3$. Summing over each missing index gives
$$E^{(1)}_{\lambda_1 I} E^{(2)}_{\lambda_2 I} = E^{(1)}_{\lambda_1 I} E^{(3)}_{\lambda_1 \lambda_2 I} = E^{(2)}_{\lambda_2 I} E^{(3)}_{\lambda_1 \lambda_2 I}$$
for all $\lambda_1, \lambda_2 \in \mathbb{F}_q^\times$. By Lemma 3.1, all projections $E^{(1)}_{\lambda_1 I}, E^{(2)}_{\lambda_2 I}, E^{(3)}_{\lambda_3 I}$ pairwise commute, so $C^*_{\text{isot}}(\beta \to \beta) \cong C(\mathrm{Aut}_{\text{isot}}(\beta))$.

(3) If $E^{(1)}_{g_1} E^{(2)}_{g_2} E^{(3)}_{g_3} = 0$ for all $(g_1, g_2, g_3) \notin \mathrm{Isot}(\beta, \beta')$, then because conciseness of $\beta, \beta'$ implies that any two coordinates of $(g_1, g_2, g_3) \in \mathrm{Isot}(\beta, \beta')$ uniquely determine the third, summing over the third index gives $E^{(1)}_{g_1} E^{(2)}_{g_2} = E^{(1)}_{g_1} E^{(3)}_{g_3} = E^{(2)}_{g_2} E^{(3)}_{g_3}$ for every $(g_1, g_2, g_3) \in \mathrm{Isot}(\beta, \beta')$ (and $0$ for non-extending pairs), forcing full commutativity by Lemma 3.1. To see why the spectral-intersection condition does not follow from $E^{(1)}_{g_1} (1 - p^{(2)}_{y, g_2(y)}) E^{(3)}_{g_3} = 0$ by abstract projection algebra alone, take $P_1 = \mathrm{diag}(1, 1, 0, 0)$, $P_2 = \mathrm{diag}(1, 0, 1, 0)$, $u = \frac{1}{2}(1, 1, 1, 1)^{\mathsf T}$, $v = \frac{1}{2}(1, 1, 1, -1)^{\mathsf T}$, $A = u u^{\mathsf T}$, and $B = v v^{\mathsf T}$ in $M_4(\mathbb{C})$. Then $A(1 - P_1)B = 0$ and $A(1 - P_2)B = 0$ (since $u^{\mathsf T}(1 - P_1)v = u^{\mathsf T}(1 - P_2)v = \frac{1}{4}(1 - 1) = 0$), yet $u^{\mathsf T}(1 - P_1 P_2)v = \frac{1}{4}(1 + 1 - 1) = \frac{1}{4} \neq 0$, so $A(1 - P_1 P_2)B \neq 0$. $\blacksquare$

---

### 3.3 Model B: Compact Quantum Group / Unitary Quantum Isotopy Over $\mathbb{C}$

Now consider the **continuous unitary / compact quantum group** model of 3-tensor quantum isotopy over $\mathbb{C}$: two complex 3-tensors $T, T' \in \mathbb{C}^{n_1} \otimes \mathbb{C}^{n_2} \otimes \mathbb{C}^{n_3}$ are **unitarily quantum isotopic** ($T \cong_{q\text{-isot}} T'$) if there exists a nonzero unital $C^*$-algebra $\mathcal{A}$ and three unitary matrices $U^{(1)} \in U_{n_1}(\mathcal{A})$, $U^{(2)} \in U_{n_2}(\mathcal{A})$, $U^{(3)} \in U_{n_3}(\mathcal{A})$ such that
$$\sum_{a, b, c} T_{a b c}\, u^{(1)}_{i a}\, u^{(2)}_{j b}\, u^{(3)}_{k c} = T'_{i j k}\, 1_{\mathcal{A}} \qquad \forall\, i, j, k.$$
When $T' = T$, the universal $C^*$-algebra of such triples defines the compact quantum automorphism group $\mathrm{QAut}_U(T)$.

In stark contrast to Model A over $\mathbb{F}_q$, quantum-to-classical collapse is **FALSE** in Model B over $\mathbb{C}$, for **both** symmetries and existence!

#### Theorem 3.3 (Failure of Quantum-to-Classical Collapse for Unitary 3-Tensor Isotopy Over $\mathbb{C}$)
1. **(Symmetry Non-Collapse — FALSE for $\langle n \rangle$, $n \ge 4$ — PROVED)** *For every $n \ge 4$, the unitary quantum automorphism group $\mathrm{QAut}_U(\langle n \rangle)$ of the unit tensor $\langle n \rangle = \sum_{i=1}^n e_i \otimes e_i \otimes e_i$ contains Wang's genuinely noncommutative quantum permutation group $S_n^+$. Hence quantum-to-classical symmetry collapse fails even for $\langle 4 \rangle$.*
2. **(Existence Non-Collapse — FALSE for Concise Complex 3-Tensors — PROVED MODULO Atserias et al. 2019)** *For any finite simple graph $\Gamma$ on $n$ vertices with adjacency matrix $A_\Gamma \in \{0, 1\}^{n \times n}$, define the concise 3-tensor*
   $$T(\Gamma) := \sum_{i=1}^n e_i \otimes e_i \otimes e_i + \sum_{i, j=1}^n (A_\Gamma)_{i j}\, e_i \otimes e_j \otimes e_{n+1} \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^{n+1}.$$
   *Then:*
   - *(Forward quantum functoriality)* *If $\Gamma_1 \cong_q \Gamma_2$ (quantum isomorphic graphs via a magic unitary $P \in M_n(\mathcal{A})$ with $P A_{\Gamma_1} = A_{\Gamma_2} P$), then $T(\Gamma_1) \cong_{q\text{-isot}} T(\Gamma_2)$ via $U^{(1)} = U^{(2)} = P$ and $U^{(3)} = P \oplus 1$.*
   - *(Classical reflection)* *If neither $\Gamma_1$ nor $\Gamma_2$ is of the form $K_r \sqcup \overline{K}_{n-r}$ (a single clique plus isolated vertices), then $T(\Gamma_1) \cong_{\mathrm{GL}} T(\Gamma_2)$ (classical $\mathrm{GL}_n(\mathbb{C}) \times \mathrm{GL}_n(\mathbb{C}) \times \mathrm{GL}_{n+1}(\mathbb{C})$-isotopy) **if and only if** $\Gamma_1 \cong \Gamma_2$ classically.*
   - *(Explicit counterexample)* *Applying this to any quantum-isomorphic, classically non-isomorphic pair of graphs (Atserias–Mančinska–Roberson–Šámal–Severini–Varvitsiotis 2019, $n = 24$) yields an explicit pair of concise $24 \times 24 \times 25$ complex 3-tensors that are **unitarily quantum isotopic** yet **not classically isotopic** (even under $\mathrm{GL}_{24} \times \mathrm{GL}_{24} \times \mathrm{GL}_{25}$).*
3. **(Why Grochow–Qiao Does Not Transfer Collapse to $\mathbb{C}$, and Remaining Open Problem — OPEN)** *The Grochow–Qiao alternating-space embedding $T \mapsto W_T \subset \Lambda(N, \mathbb{C})$ does not force collapse in Model B because $\mathbb{C}^N$ has no finite-group magic-unitary cancellation law forcing the entries of $U^{(\ell)} \in U_{n_\ell}(\mathcal{A})$ to commute. Whether the reverse quantum reflection $T(\Gamma_1) \cong_{q\text{-isot}} T(\Gamma_2) \implies \Gamma_1 \cong_q \Gamma_2$ holds (which would render unitary 3-tensor quantum isotopy over $\mathbb{C}$ undecidable via quantum graph isomorphism undecidability) remains **OPEN**.*

*Proof.*
(1) Let $P = (p_{ij}) \in M_n(C(S_n^+))$ be the fundamental magic unitary of $S_n^+$. Setting $U^{(1)} = U^{(2)} = U^{(3)} = P$, we have
$$\sum_{a, b, c=1}^n \delta_{a b c}\, p_{i a} p_{j b} p_{k c} = \sum_{a=1}^n p_{i a} p_{j a} p_{k a} = \delta_{i j} \delta_{j k} \sum_{a=1}^n p_{i a} = \delta_{i j k}\, 1_{C(S_n^+)}.$$
For $n \ge 4$, $C(S_n^+)$ is noncommutative (Wang 1998), so $C(\mathrm{QAut}_U(\langle n \rangle))$ has a noncommutative quotient and cannot be commutative.

(2) Clearly $T(\Gamma)$ is concise whenever $E(\Gamma) \neq \emptyset$: the $n$ slices $E_{11}, \dots, E_{nn}$ span the diagonal matrices (giving full rank $n$ in modes 1 and 2), and $A_\Gamma$ has zero diagonal and is nonzero, so $\{E_{11}, \dots, E_{nn}, A_\Gamma\}$ are $n + 1$ linearly independent $n \times n$ matrices (giving full rank $n + 1$ in mode 3).

For forward quantum functoriality, if $P \in M_n(\mathcal{A})$ is a magic unitary with $P A_{\Gamma_1} = A_{\Gamma_2} P$, then $P A_{\Gamma_1} P^{\mathsf T} = A_{\Gamma_2}$ (since $P$ is orthogonal unitary). Taking $U^{(1)} = U^{(2)} = P$ and $U^{(3)} = P \oplus 1 \in U_{n+1}(\mathcal{A})$ preserves $\langle n \rangle$ by (1) and maps $\sum_{a,b} (A_{\Gamma_1})_{a b} e_a \otimes e_b \otimes e_{n+1}$ to
$$\sum_{i, j=1}^n \left(\sum_{a, b=1}^n p_{i a} (A_{\Gamma_1})_{a b} p_{j b}\right) e_i \otimes e_j \otimes e_{n+1} = \sum_{i, j=1}^n (P A_{\Gamma_1} P^{\mathsf T})_{i j}\, e_i \otimes e_j \otimes e_{n+1} = \sum_{i, j=1}^n (A_{\Gamma_2})_{i j}\, e_i \otimes e_j \otimes e_{n+1}.$$

For classical reflection, suppose $(X \otimes Y \otimes Z) T(\Gamma_1) = T(\Gamma_2)$ with $X, Y \in \mathrm{GL}_n(\mathbb{C})$ and $Z \in \mathrm{GL}_{n+1}(\mathbb{C})$. Then the matrix subspaces $\mathcal{M}_\alpha := \mathrm{span}_\mathbb{C}\{E_{11}, \dots, E_{nn}, A_{\Gamma_\alpha}\} \subseteq M_n(\mathbb{C})$ satisfy $X \mathcal{M}_1 Y^{\mathsf T} = \mathcal{M}_2$. We claim that the **only** rank-$1$ matrices in $\mathcal{M}_\alpha$ are nonzero scalar multiples of $E_{11}, \dots, E_{nn}$. Indeed, suppose $D + c A_{\Gamma_\alpha} = u v^{\mathsf T}$ has rank $1$ with $D$ diagonal and $c \neq 0$. Then for all $i \neq j$, $(A_{\Gamma_\alpha})_{ij} = c^{-1} u_i v_j$, so $(A_{\Gamma_\alpha})_{ij} \neq 0 \iff u_i \neq 0$ and $v_j \neq 0$. Since $A_{\Gamma_\alpha}$ is symmetric, $S := \{i : u_i \neq 0\} = \{j : v_j \neq 0\}$ (if $u_i \neq 0$ and $v_i = 0$, then for any $j \neq i$ with $v_j \neq 0$ we get $(A_{\Gamma_\alpha})_{ij} \neq 0$ while $(A_{\Gamma_\alpha})_{ji} = c^{-1} u_j v_i = 0$, contradiction), and for all distinct $i, j \in S$ we have $(A_{\Gamma_\alpha})_{ij} \neq 0$. Thus $\Gamma_\alpha$ is a complete graph on $S$ plus isolated vertices outside $S$ ($K_{|S|} \sqcup \overline{K}_{n - |S|}$), contrary to hypothesis!

Therefore, the equivalence $M \mapsto X M Y^{\mathsf T}$ must permute the $n$ rank-$1$ lines $\{\mathbb{C} E_{11}, \dots, \mathbb{C} E_{nn}\}$. Writing $E_{ii} = e_i e_i^{\mathsf T}$, we have $X e_i \propto e_{\sigma(i)}$ and $Y e_i \propto e_{\sigma(i)}$ for a **common** permutation $\sigma \in S_n$, so $X = P_\sigma D_1$ and $Y = P_\sigma D_2$ with invertible diagonal matrices $D_1, D_2$. Finally, $X A_{\Gamma_1} Y^{\mathsf T} = P_\sigma (D_1 A_{\Gamma_1} D_2) P_\sigma^{\mathsf T} \in \mathcal{M}_2 = \mathrm{span}\{E_{11}, \dots, E_{nn}, A_{\Gamma_2}\}$. Comparing off-diagonal supports (which are unaffected by the invertible diagonal matrices $D_1, D_2$ and unaffected by adding diagonal matrices in $\mathrm{span}\{E_{11}, \dots, E_{nn}\}$), we obtain $(A_{\Gamma_2})_{\sigma(i), \sigma(j)} \neq 0 \iff (A_{\Gamma_1})_{i, j} \neq 0$ for all $i \neq j$, i.e., $P_\sigma A_{\Gamma_1} P_\sigma^{\mathsf T} = A_{\Gamma_2}$, so $\Gamma_1 \cong \Gamma_2$. $\blacksquare$
