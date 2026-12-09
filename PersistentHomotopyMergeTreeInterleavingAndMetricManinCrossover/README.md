# Persistent Homotopy Rank, Merge-Tree Interleaving, and Metric Moduli: A Manin-Programme Crossover

## Status and Provenance

- **Format**: Informal written mathematical proofs; not independently audited.
- **Unconditional results (modulo `arXiv:2612.13321` and classical theorems)**: Theorems 1.1, 1.2, 1.3, and 3.1(a) rely only on the definitions of persistent $Q$-rank and persistent corank from `arXiv:2612.13321v1` (Kanaginhal, Song, Ren, Ferry, Monod) together with classical theorems (Boone–Novikov, Higman 1951, Basu–Pollack–Roy, Thom–Ehresmann, Aho–Hopcroft–Ullman).
- **Conditional results**:
  - Theorems 2.1 and 3.2(a) are **Conditional on `hexagon:2612.00867v1`** (Santiago Pineda Montoya, *"A minimax characterization of the interleaving distance for merge trees"*, Hexagon `authorshipMode: mixed`, `humanUnderstanding: some`, unaudited).
  - Theorem 2.2 is **Conditional on `hexagon:2612.00893v1`** (Santiago Pineda Montoya, *"Sharp interleaving bounds and concave transport for finite merge trees"*, Hexagon `authorshipMode: mixed`, `humanUnderstanding: some`, unaudited).
  - Theorems 3.1(b) and 3.2(a) are **Conditional on `hexagon:2612.00904v1`** (Santiago Pineda Montoya, *"Inverse stability of Gromov-Wasserstein for measured merge trees: exact moduli from descendant mass"*, Hexagon `authorshipMode: mixed`, `humanUnderstanding: some`, unaudited).

---

## Summary of Results

| Result | Statement (Summary) | Provenance / Hypotheses |
|---|---|---|
| **Theorem 1.1** | Persistent $Q$-rank $\operatorname{rk}_Q^{s,t}$ is uniformly decidable in single-exponential time for every finite group $Q$, in $\mathrm{P}$ for every finite abelian $Q$, and **$\mathrm{NP}$-complete** for $Q = A_5$ (exact $3$-coloring reduction with $|\operatorname{im}(\varphi_{s,t}^*)| \in \{1, 121\}$). | Unconditional modulo `arXiv:2612.13321v1` |
| **Theorem 1.2** | Explicit 2-step finite 2-complex filtrations $X_s^{(r)} \hookrightarrow X_t^{(r)}(w)$ (via Higman-amalgamated $\widetilde{\Gamma}$ with no nontrivial finite quotients) where all persistent $H_k$-ranks ($k \ge 1$) and **all persistent $Q$-ranks for every finite group $Q$ simultaneously** vanish, yet persistent $\pi_1$-triviality is **$\Sigma^0_1$-complete** and persistent image-corank $\ge r$ is **$\Pi^0_1$-hard** ($\Pi^0_1$-complete for $r = 1$). | Unconditional modulo `arXiv:2612.13321v1`, Boone–Novikov, Higman (1951) |
| **Theorem 1.3** | Sharp decidability wall on **integer polynomial sublevel filtrations** $\{f \le t\} \cap \overline{B_R(0)}$ in $\mathbb{R}^5$: persistent $H_0$ (merge tree), persistent $H_k$, and persistent $Q$-rank (every finite $Q$) are decidable, while persistent $\pi_1$-triviality ($\Sigma^0_1$-complete) and persistent image-corank ($\Pi^0_1$-hard) remain undecidable. | Unconditional modulo `arXiv:2612.13321v1`, Basu–Pollack–Roy, Thom–Ehresmann |
| **Theorem 2.1** | Continuous-to-discrete collapse and **$\mathrm{NP}$-completeness** of exact merge-tree interleaving $d_I(T_1, T_2) \le \varepsilon$ for finite rational-height merge trees, with exact rational optimal values and $O(m^2)$-verifiable ancestor-preserving map certificates. | **Conditional on `hexagon:2612.00867v1`** (plus Agarwal–Fox–Nath–Sidiropoulos–Wang 2018) |
| **Theorem 2.2** | Ultrametric/tropical $\mathbb{F}_1$ sandwich ($d_B \le d_I \le \Phi_{\mu_{\min}}(\mathrm{GW}_p)$), scaled-permutation extremality in $\mathrm{NP}$ for $p > 1$, polynomial-time $O(m^2 \log m)$ collapse on common hierarchies without height-order reversals, and sharp measure-floor dichotomy as $\mu_{\min} \to 0$. | **Conditional on `hexagon:2612.00893v1`** |
| **Theorem 3.1** | Uniform power-law descendant-mass lower bound $\mu_f(T_p) \ge c_X(\ell/L)^n$ for every $L$-Lipschitz (in particular, bounded-degree/height polynomial) function on an Ahlfors $n$-regular compact geodesic probability space, yielding exact Hölder inverse stability of $\mathrm{GW}_p$ without tameness or finite branching. | Part (a) **Unconditional**; Part (b) **Conditional on `hexagon:2612.00904v1`** |
| **Theorem 3.2** | Exact moduli rigidity ($\mathrm{GW}_p = 0 \iff d_I = 0 \iff T_1 \cong T_2$) upgrading non-injective $\mathrm{dgm}_0$ to a faithful inverse-stable metric moduli space, contrasted with deterministic $O(m \log m)$ exact isomorphism testing vs. $\mathrm{NP}$-complete interleaving. | Part (a) **Conditional on `hexagon:2612.00904v1` & `hexagon:2612.00867v1`**; Part (b) **Unconditional** |

---

## 1. Persistent Homotopy Rank, $Q$-Rank Complexity, and the Four-Tier Decidability Wall

Let $X_\bullet = \{X_t\}_{t \in \mathbb{R}}$ be a filtration of pointed topological spaces with basepoint $x_0 \in \bigcap_t X_t$, inducing a persistence group $G_\bullet = \{G_t = \pi_1(X_t, x_0),\; \varphi_{s,t} : G_s \to G_t\}$ for $s \le t$. Following `arXiv:2612.13321v1` (Kanaginhal, Song, Ren, Ferry, Monod), for a finite group $Q$ we consider the restriction map
$$\varphi_{s,t}^* : \operatorname{Hom}(G_t, Q) \longrightarrow \operatorname{Hom}(G_s, Q), \qquad \rho \longmapsto \rho \circ \varphi_{s,t}.$$
The **persistent $Q$-rank** on $[s, t]$ is determined by the cardinality of the image
$$N_Q^{s,t}(G_\bullet) := \big|\operatorname{im}(\varphi_{s,t}^* : \operatorname{Hom}(G_t, Q) \to \operatorname{Hom}(G_s, Q))\big| \ge 1,$$
with logarithmic rank $\operatorname{rk}_Q^{s,t}(G_\bullet) := \log_{|Q|} N_Q^{s,t}(G_\bullet)$ (which equals $\dim_{\mathbb{F}_p} \operatorname{im}(H_1(X_s; \mathbb{F}_p) \to H_1(X_t; \mathbb{F}_p))$ when $Q = \mathbb{Z}/p\mathbb{Z}$). In particular, $\operatorname{rk}_Q^{s,t}(G_\bullet) > 0$ if and only if there exists a homomorphism $\rho : G_t \to Q$ whose restriction $\rho \circ \varphi_{s,t} : G_s \to Q$ is nontrivial.

Recall also that the **corank** of a group $H$ is
$$\operatorname{corank}(H) := \sup \{ r \ge 0 : \exists \text{ epimorphism } H \twoheadrightarrow F_r \},$$
where $F_r$ denotes the free group of rank $r$ ($F_0 = \{1\}$, $F_1 = \mathbb{Z}$). For a persistence morphism $\varphi_{s,t} : G_s \to G_t$, the **persistent image-corank** is $\operatorname{corank}(\operatorname{im}(\varphi_{s,t}))$.

### Theorem 1.1 (Abelian-vs-Nonabelian Complexity Dichotomy for Persistent $Q$-Rank)

*Unconditional modulo `arXiv:2612.13321v1`.*

Let $X_s \hookrightarrow X_t$ be a 2-step filtration of finite 2-dimensional CW (or simplicial) complexes with induced morphism $\varphi_{s,t} : G_s = \langle S_s \mid R_s \rangle \to G_t = \langle S_t \mid R_t \rangle$, and let $Q$ be a fixed finite group.

1. **(Uniform single-exponential decidability)** $N_Q^{s,t}(X_\bullet)$ and $\operatorname{rk}_Q^{s,t}(X_\bullet)$ are computable in time $O\big(|Q|^{|S_t|} \cdot (\sum_{r \in R_t} |r| + \sum_{g \in S_s} |\varphi_{s,t}(g)|)\big)$.
2. **(Polynomial-time collapse for abelian $Q$)** If $Q$ is a finite abelian group, then $N_Q^{s,t}(X_\bullet)$ is computable in deterministic polynomial time $\mathrm{P}$ in the size of the presentations.
3. **($\mathrm{NP}$-completeness for $Q = A_5$)** For $Q = A_5$, deciding whether $\operatorname{rk}_{A_5}^{s,t}(X_\bullet) > 0$ (equivalently, $N_{A_5}^{s,t}(X_\bullet) \ge 2$) is **$\mathrm{NP}$-complete**.

#### Proof

**Part 1.** A homomorphism $\rho : G_t \to Q$ is uniquely determined by a map $\rho_0 : S_t \to Q$ satisfying $\rho_0(r) = 1_Q$ for every $r \in R_t$. There are $|Q|^{|S_t|}$ candidate maps $\rho_0$; verifying all relations in $R_t$ takes $O(\sum_{r \in R_t} |r|)$ group multiplications in the fixed finite group $Q$. For each valid $\rho$, its restriction $\rho \circ \varphi_{s,t}$ is recorded by the tuple $(\rho(\varphi_{s,t}(g)))_{g \in S_s} \in Q^{|S_s|}$. Counting distinct tuples yields $N_Q^{s,t}(X_\bullet)$ in the stated time.

**Part 2.** If $Q$ is finite abelian, write $Q \cong \bigoplus_{i=1}^k \mathbb{Z}/m_i\mathbb{Z}$ by the structure theorem. Then $\operatorname{Hom}(G, Q) \cong \bigoplus_{i=1}^k \operatorname{Hom}(G^{\mathrm{ab}}, \mathbb{Z}/m_i\mathbb{Z})$ naturally in $G$, so $N_Q^{s,t}(G_\bullet) = \prod_{i=1}^k |\operatorname{im}(\varphi_{s,t}^* : \operatorname{Hom}(G_t^{\mathrm{ab}}, \mathbb{Z}/m_i\mathbb{Z}) \to \operatorname{Hom}(G_s^{\mathrm{ab}}, \mathbb{Z}/m_i\mathbb{Z}))|$. Computing the relation matrices of $G_s^{\mathrm{ab}}, G_t^{\mathrm{ab}}$ and the induced integer matrix of $\varphi_{s,t}^{\mathrm{ab}}$, the dual map between finite abelian groups $\operatorname{Hom}(G_t^{\mathrm{ab}}, \mathbb{Z}/m_i\mathbb{Z})$ and $\operatorname{Hom}(G_s^{\mathrm{ab}}, \mathbb{Z}/m_i\mathbb{Z})$ is computed explicitly via Smith normal form over $\mathbb{Z}$ in polynomial time (Kannan–Bachem 1979), yielding the exact image size in $\mathrm{P}$.

**Part 3.** Membership in $\mathrm{NP}$ is immediate: a witness is a map $\rho_0 : S_t \to A_5$; verifying $\rho_0(r) = 1$ for all $r \in R_t$ and checking that $\rho_0(\varphi_{s,t}(g)) \neq 1$ for at least one $g \in S_s$ takes polynomial time.

For $\mathrm{NP}$-hardness, we reduce from **Graph $3$-Coloring**. Let $H = (V, E)$ be a finite simple graph. Recall the standard $(2,3,5)$ presentation of the alternating group $A_5$:
$$A_5 \cong \langle s, t \mid s^2 = 1,\; t^3 = 1,\; (st)^5 = 1 \rangle$$
(realized e.g. by $s = (1\,2)(3\,4)$ and $t = (1\,3\,5)$, for which $st = (1\,4\,3\,5\,2)$ has order $5$). Define a 2-step diagram of finitely presented groups $\varphi_H : G_s \to G_t(H)$ by setting $G_s := \langle s, t \mid s^2 = t^3 = (st)^5 = 1 \rangle \cong A_5$ and
$$G_t(H) := \Big\langle s, t,\; \{x_v\}_{v \in V},\; \{y_e\}_{e \in E} \;\Big|\; s^2 = t^3 = (st)^5 = 1,\; [x_v, t] = 1\; (\forall v \in V),\; x_u x_v^{-1} = y_e t y_e^{-1}\; (\forall e = (u,v) \in E) \Big\rangle,$$
with $\varphi_H$ the canonical map sending $s \mapsto s$ and $t \mapsto t$. The presentation 2-complex inclusion $X_s = K(G_s) \hookrightarrow X_t(H) = K(G_t(H))$ (triangulated into a finite 2-dimensional simplicial complex) has size $O(|V| + |E|)$ and is constructed in polynomial time.

We claim that
$$N_{A_5}^{s,t}(X_\bullet(H)) = \begin{cases} 121 & \text{if } H \text{ is } 3\text{-colorable}, \\ 1 & \text{if } H \text{ is not } 3\text{-colorable}. \end{cases}$$

Indeed, because $A_5$ is simple, every homomorphism $\psi : A_5 \to A_5$ is either trivial or an automorphism of $A_5$. Since $\operatorname{Aut}(A_5) \cong S_5$ has order $120$, we have $|\operatorname{Hom}(A_5, A_5)| = 121$. The trivial homomorphism always extends to $G_t(H)$ via the trivial map. Now let $\psi \in \operatorname{Aut}(A_5)$ be any automorphism. Then $\psi(t)$ is an element of order $3$ in $A_5$, i.e., a $3$-cycle. In $A_5$, there are $20$ three-cycles and all $20$ form a single $A_5$-conjugacy class (for instance, $(1\,3)(2\,4) \cdot (1\,3\,5) \cdot (1\,3)(2\,4) = (1\,5\,3) = (1\,3\,5)^2$). By orbit–stabilizer, $|C_{A_5}(\psi(t))| = 60/20 = 3$, hence
$$C_{A_5}(\psi(t)) = \{1, \psi(t), \psi(t)^2\}.$$
- If $\psi$ extends to $\rho : G_t(H) \to A_5$, then for each $v \in V$ the relation $[x_v, t] = 1$ forces $\rho(x_v) \in C_{A_5}(\psi(t)) = \{1, \psi(t), \psi(t)^2\}$, defining a unique color $c(v) \in \{0, 1, 2\}$ via $\rho(x_v) = \psi(t)^{c(v)}$. For every edge $e = (u, v) \in E$, the relation $x_u x_v^{-1} = y_e t y_e^{-1}$ forces $\psi(t)^{c(u) - c(v)}$ to be conjugate to $\psi(t) \neq 1$, hence $c(u) \neq c(v)$. Thus $c$ is a proper $3$-coloring of $H$.
- Conversely, if $c : V \to \{0, 1, 2\}$ is a proper $3$-coloring of $H$, then for every $\psi \in \operatorname{Aut}(A_5)$ we define $\rho(s) = \psi(s)$, $\rho(t) = \psi(t)$, and $\rho(x_v) = \psi(t)^{c(v)}$. For each edge $e = (u, v) \in E$, $c(u) - c(v) \equiv \pm 1 \pmod 3$, so $\rho(x_u)\rho(x_v)^{-1} = \psi(t)^{\pm 1}$ is a $3$-cycle in $A_5$ and hence conjugate to $\psi(t)$ by some element $\rho(y_e) \in A_5$. All relations of $G_t(H)$ hold, so all $120$ automorphisms $\psi$ extend.

Thus $\operatorname{rk}_{A_5}^{s,t}(X_\bullet(H)) > 0 \iff N_{A_5}^{s,t}(X_\bullet(H)) = 121 \iff H$ is $3$-colorable, proving $\mathrm{NP}$-completeness. $\square$

---

### Theorem 1.2 (Undecidability of Persistent $\pi_1$-Triviality and Image-Corank with Complete $Q$-Rank Blindness)

*Unconditional modulo `arXiv:2612.13321v1`, Boone–Novikov, and Higman (1951).*

Fix any integer $r \ge 1$. There exists a finitely presented group $\Gamma = \langle S \mid R \rangle$ with unsolvable word problem and a computable family of 2-step filtrations $X_s^{(r)} \hookrightarrow X_t^{(r)}(w)$ of finite 2-dimensional CW (or simplicial) complexes, indexed by words $w$ in the generators $S^{\pm 1}$, such that:

1. **(Homological blindness)** For every field $\mathbb{F}$ and every $k \ge 1$, the induced map $H_k(X_s^{(r)}; \mathbb{F}) \to H_k(X_t^{(r)}(w); \mathbb{F})$ is identically zero for all $w$.
2. **(Complete finite-quotient $Q$-rank blindness)** For **every finite group $Q$ simultaneously** and every word $w$,
   $$N_Q^{s,t}\big(X_\bullet^{(r)}(w)\big) = 1 \qquad \text{and} \qquad \operatorname{rk}_Q^{s,t}\big(X_\bullet^{(r)}(w)\big) = 0.$$
3. **(Exact undecidability of persistent $\pi_1$-triviality and persistent image-corank)**
   $$\operatorname{im}\!\big(\pi_1(X_s^{(r)}) \to \pi_1(X_t^{(r)}(w))\big) \cong \begin{cases} \{1\} & \text{if } w = 1 \text{ in } \Gamma, \\ F_r & \text{if } w \neq 1 \text{ in } \Gamma. \end{cases}$$
   Consequently, on finite 2-dimensional simplicial filtrations:
   - Deciding persistent $\pi_1$-triviality ($\operatorname{im}(\varphi_{s,t}) = \{1\}$) is **$\Sigma^0_1$-complete**.
   - Deciding persistent image-corank $\operatorname{corank}(\operatorname{im}(\varphi_{s,t})) \ge r$ is **$\Pi^0_1$-hard** for every $r \ge 1$, and **$\Pi^0_1$-complete** when $r = 1$ and $\pi_1(X_s) \cong \mathbb{Z}$.

#### Proof

Let $\Gamma = \langle S \mid R \rangle$ be a finitely presented group with $\Sigma^0_1$-complete word problem (Boone 1958; Novikov 1955).

**Step 1 (Embedding $\Gamma$ into a finitely presented group $\widetilde{\Gamma}$ with no nontrivial finite quotients).**
Form $\Gamma_1 := \Gamma * \langle z \rangle$. Under the retraction $\Gamma_1 \to \langle z \rangle$ killing $\Gamma$, both $z$ and every element $sz$ ($s \in S$) map to $z$, so each of $z$ and $sz$ ($s \in S$) has infinite order in $\Gamma_1$.

Recall Higman's 4-generator finitely presented group (Higman 1951):
$$H_4 := \langle a_1, a_2, a_3, a_4 \mid a_i a_{i+1} a_i^{-1} = a_{i+1}^2 \;\; (i \in \mathbb{Z}/4\mathbb{Z}) \rangle.$$
In $H_4$, $a_1$ has infinite order, and $H_4$ has **no nontrivial finite quotients**: if $\rho : H_4 \to Q$ is a homomorphism to a finite group and $d_i = \operatorname{ord}(\rho(a_i))$, suppose $\operatorname{lcm}(d_1, d_2, d_3, d_4) > 1$ and let $p$ be its smallest prime divisor. Choose $i$ with $p \mid d_{i+1}$. Conjugating $\rho(a_{i+1})$ by $\rho(a_i)^{d_i} = 1$ gives $\rho(a_{i+1}) = \rho(a_{i+1})^{2^{d_i}}$, so $p \mid d_{i+1} \mid 2^{d_i} - 1$. Hence the multiplicative order $m$ of $2 \bmod p$ divides both $p - 1$ and $d_i$. Since $p$ is the smallest prime dividing any $d_j$, $\gcd(p - 1, d_i) = 1$, forcing $m = 1$ and $p \mid 2^1 - 1 = 1$, a contradiction. Thus $d_i = 1$ for all $i$.

Now define $\widetilde{\Gamma}$ by starting with $\Gamma_1 = \Gamma * \langle z \rangle$ and iteratively amalgamating:
- $\langle z \rangle \subset \Gamma_1$ with $\langle a_1^{(0)} \rangle$ of a fresh copy $H_4^{(0)}$ of $H_4$, and
- for each $s \in S$, $\langle sz \rangle \subset \Gamma_1$ with $\langle a_1^{(s)} \rangle$ of a fresh copy $H_4^{(s)}$ of $H_4$.

Since every amalgamated subgroup is infinite cyclic, the normal form theorem for amalgamated free products ensures that $\Gamma \hookrightarrow \Gamma_1 \hookrightarrow \widetilde{\Gamma}$ is injective. Clearly $\widetilde{\Gamma}$ is finitely presented. Moreover, for any finite group $Q$ and any homomorphism $\rho : \widetilde{\Gamma} \to Q$, each copy $H_4^{(0)}, H_4^{(s)}$ maps trivially into $Q$; hence $\rho(z) = 1$ and $\rho(sz) = 1$ for all $s \in S$, forcing $\rho(s) = 1$ for all $s \in S$, so $\rho(\widetilde{\Gamma}) = \{1\}$.

**Step 2 (Construction of the 2-step filtration $X_s^{(r)} \hookrightarrow X_t^{(r)}(w)$).**
Let $F_r = \langle z_1, \dots, z_r \rangle$, and form the finitely presented group $\widetilde{\Gamma} * F_r$. Given any word $w$ in $S^{\pm 1}$, define the homomorphism
$$\varphi_w : F_r = \langle a_1, \dots, a_r \rangle \longrightarrow \widetilde{\Gamma} * F_r, \qquad \varphi_w(a_i) := u_i := [w, z_i] = w z_i w^{-1} z_i^{-1}.$$
Let $X_s^{(r)} := \bigvee_{i=1}^r S^1$ (with $\pi_1(X_s^{(r)}) = F_r$), let $K(\widetilde{\Gamma} * F_r)$ be the finite 2-dimensional presentation complex of $\widetilde{\Gamma} * F_r$, realize $\varphi_w$ by a cellular map $f_w : X_s^{(r)} \to K(\widetilde{\Gamma} * F_r)$, and set $X_t^{(r)}(w)$ to be the cellular mapping cylinder of $f_w$ (triangulated into a finite 2-dimensional simplicial complex). Then $X_s^{(r)} \hookrightarrow X_t^{(r)}(w)$ induces $\varphi_w$ on $\pi_1$.

**Step 3 (Verification of Parts 1–3).**
- *Part 1*: For $k \ge 2$, $H_k(\bigvee_{i=1}^r S^1; \mathbb{F}) = 0$. For $k = 1$, $\varphi_w(a_i) = [w, z_i]$ lies in the commutator subgroup of $\widetilde{\Gamma} * F_r$, so $(\varphi_w)_* : H_1(X_s^{(r)}; \mathbb{F}) \to H_1(X_t^{(r)}(w); \mathbb{F})$ is zero.
- *Part 2*: Let $Q$ be any finite group and $\rho : \widetilde{\Gamma} * F_r \to Q$ any homomorphism. Since $\widetilde{\Gamma}$ has no nontrivial finite quotients, $\rho|_{\widetilde{\Gamma}} = 1$, hence $\rho(w) = 1$. Therefore $\rho(\varphi_w(a_i)) = [\rho(w), \rho(z_i)] = [1, \rho(z_i)] = 1$ for all $i = 1, \dots, r$. Thus $\varphi_w^*(\operatorname{Hom}(\widetilde{\Gamma} * F_r, Q)) = \{1\}$, giving $N_Q^{s,t} = 1$ and $\operatorname{rk}_Q^{s,t} = 0$.
- *Part 3*: Since $\Gamma \hookrightarrow \widetilde{\Gamma}$ is injective, $w = 1$ in $\widetilde{\Gamma}$ if and only if $w = 1$ in $\Gamma$.
  - If $w = 1$ in $\Gamma$, then $u_i = [1, z_i] = 1$ for all $i$, so $\operatorname{im}(\varphi_w) = \{1\}$.
  - If $w \neq 1$ in $\Gamma$, then $w \in \widetilde{\Gamma} \setminus \{1\}$. Consider any nonempty freely reduced word $W = u_{i_1}^{\varepsilon_1} u_{i_2}^{\varepsilon_2} \cdots u_{i_m}^{\varepsilon_m}$ ($m \ge 1$, $\varepsilon_k \in \{\pm 1\}$, $(i_k, \varepsilon_k) \neq (i_{k+1}, -\varepsilon_{k+1})$) in the elements $u_i = w z_i w^{-1} z_i^{-1}$ and $u_i^{-1} = z_i w z_i^{-1} w^{-1}$. Inspecting all four boundary types between adjacent letters $u_i^\varepsilon u_j^\delta$ in the free product $\widetilde{\Gamma} * F_r$:
    1. $u_i u_j = w z_i w^{-1} \cdot z_i^{-1} \cdot w z_j w^{-1} z_j^{-1}$: no cancellation at $z_i^{-1} \cdot w$.
    2. $u_i u_j^{-1} = w z_i w^{-1} \cdot (z_i^{-1} z_j) \cdot w z_j^{-1} w^{-1}$: since $i \neq j$, $z_i^{-1} z_j \in F_r \setminus \{1\}$, so no further cancellation occurs.
    3. $u_i^{-1} u_j = z_i w \cdot (z_i^{-1} z_j) \cdot w^{-1} z_j^{-1}$: the adjacent $w^{-1} w$ cancels, leaving $z_i^{-1} z_j \in F_r \setminus \{1\}$ (since $i \neq j$) separating the preceding $w$ from the following $w^{-1}$.
    4. $u_i^{-1} u_j^{-1} = z_i w z_i^{-1} \cdot w^{-1} \cdot z_j w z_j^{-1} w^{-1}$: no cancellation at $w^{-1} \cdot z_j$.
    In every case, each factor $u_{i_k}^{\varepsilon_k}$ contributes at least one uncancelled $\widetilde{\Gamma}$-letter ($w$ or $w^{-1}$), and consecutive surviving $\widetilde{\Gamma}$-letters are separated by nontrivial $F_r$-elements. Hence the normal form of $W$ in $\widetilde{\Gamma} * F_r$ has length at least $2m > 0$, so $W \neq 1$. Thus $\operatorname{im}(\varphi_w) = \langle u_1, \dots, u_r \rangle \cong F_r$, which has corank $r$.

Finally, $\operatorname{im}(\varphi_{s,t}) = \{1\}$ is $\Sigma^0_1$ for general finite 2-complex filtrations (enumerate consequences of relations in $G_t$ until all generators of $G_s$ map to $1$), hence $\Sigma^0_1$-complete. When $\pi_1(X_s) = \mathbb{Z} = \langle a \rangle$, $\operatorname{corank}(\operatorname{im}(\varphi_{s,t})) \ge 1$ holds if and only if $\varphi_{s,t}(a)$ has infinite order in $G_t$, i.e. $\forall n \ge 1,\; \varphi_{s,t}(a)^n \neq 1$ in $G_t$, which is $\Pi^0_1$; combined with the reduction above for $r = 1$, it is $\Pi^0_1$-complete. $\square$

---

### Theorem 1.3 (Semialgebraic Polynomial Sublevel Decidability Floor vs. Non-Abelian Homotopy Wall)

*Unconditional modulo `arXiv:2612.13321v1`, Basu–Pollack–Roy, and Thom–Ehresmann.*

Consider compact semialgebraic sublevel filtrations $X_t(f) := \{x \in \overline{B_R(0)} : f(x) \le t\}$ of integer polynomials $f \in \mathbb{Z}[x_1, \dots, x_n]$ of degree $d$ on a closed Euclidean ball $\overline{B_R(0)} \subset \mathbb{R}^n$ ($R \in \mathbb{Q}_{>0}$).

1. **(Decidable floor for homology, merge trees, and $Q$-rank)** For every $n, d, R$ and rational thresholds $s \le t$:
   - The merge tree $T(f)$ of $\pi_0(X_\bullet(f))$ is finite with at most $d(2d-1)^{n-1}$ leaves and is effectively computable.
   - The persistent homology ranks $\operatorname{rk}(H_k(X_s(f); \mathbb{F}) \to H_k(X_t(f); \mathbb{F}))$ ($0 \le k \le n$) are computable in single-exponential time $(d+2)^{O(n)}$.
   - For every finite group $Q$, the persistent $Q$-rank $\operatorname{rk}_Q^{s,t}(X_\bullet(f))$ is **effectively decidable**.
2. **(Undecidability wall in dimension $n = 5$)** For $n = 5$, there is an effective construction sending each word $w$ in the Boone–Novikov group $\Gamma$ of Theorem 1.2 to an integer polynomial $f_w \in \mathbb{Z}[x_1, \dots, x_5]$ and rational thresholds $s_w < t_w$ such that $(X_{s_w}(f_w), X_{t_w}(f_w))$ is homotopy equivalent to the pair $(X_s^{(r)}, X_t^{(r)}(w))$ of Theorem 1.2. In particular, even on integer polynomial sublevel filtrations in $\mathbb{R}^5$, persistent $\pi_1$-triviality is **$\Sigma^0_1$-complete** and persistent image-corank $\ge r$ is **$\Pi^0_1$-hard** ($\Pi^0_1$-complete for $r = 1$), while all persistent $H_k$-ranks ($k \ge 1$) and all persistent $Q$-ranks (for every finite $Q$) vanish identically.

#### Proof

**Part 1.** The Milnor–Thom / Petrovskii–Oleinik bound bounds the number of connected components of any sublevel set $\{f \le t\} \cap \overline{B_R(0)}$ and the number of local minima by $d(2d-1)^{n-1}$; the roadmap and Betti-number algorithms of Basu–Pollack–Roy compute the merge tree and persistent homology over $\mathbb{F}$ in single-exponential time $(d+2)^{O(n)}$. By effective semialgebraic triangulation (Collins CAD / Basu–Pollack–Roy), the pair $(X_s(f), X_t(f))$ is effectively triangulable as a finite simplicial pair $(K_s, K_t)$, from whose 2-skeleton one extracts finite presentations of $\pi_1(X_s(f))$ and $\pi_1(X_t(f))$ and the induced morphism $\varphi_{s,t}$. Applying Theorem 1.1(1) decides $\operatorname{rk}_Q^{s,t}(X_\bullet(f))$ for every finite group $Q$.

**Part 2.** By general position, every finite 2-dimensional simplicial complex embeds piecewise-linearly in $\mathbb{R}^5$. Given the finite 2-dimensional simplicial pair $X_s^{(r)} \hookrightarrow X_t^{(r)}(w)$ of Theorem 1.2, construct an explicit smooth 5-dimensional handlebody embedding $M_s \subset \operatorname{int}(M_t) \subset B_R(0) \subset \mathbb{R}^5$ (attaching 0-, 1-, and 2-handles in $\mathbb{R}^5$) such that $M_s$ deformation retracts onto $X_s^{(r)}$ and $M_t$ deformation retracts onto $X_t^{(r)}(w)$ compatibly with the inclusion. Construct an explicit $C^\infty$ function $\psi : \overline{B_R(0)} \to \mathbb{R}$ such that $0$ and $1$ are regular values of $\psi$, $\{\psi \le 0\} = M_s$, $\{\psi \le 1\} = M_t$, and $\psi \ge 2$ on $\partial B_R(0)$, with an explicit lower bound $\delta := \inf_{\partial M_s \cup \partial M_t} \|\nabla \psi\| > 0$.

By effective multivariate Bernstein polynomial approximation in $C^1(\overline{B_R(0)})$, compute a rational polynomial $p \in \mathbb{Q}[x_1, \dots, x_5]$ satisfying $\|p - \psi\|_{C^1(\overline{B_R(0)})} < \varepsilon_0$, where $\varepsilon_0 > 0$ is chosen small enough that for every $\tau \in [0, 1]$, the linear homotopy $\psi_\tau := (1 - \tau)\psi + \tau p$ has $0$ and $1$ as regular values and satisfies $\psi_\tau > 3/2$ on $\partial B_R(0)$. By Ehresmann's fibration theorem (Thom's isotopy lemma), there is a diffeomorphism of pairs $(\{p \le 0\} \cap \overline{B_R(0)},\; \{p \le 1\} \cap \overline{B_R(0)}) \cong (M_s, M_t) \simeq (X_s^{(r)}, X_t^{(r)}(w))$. Clearing denominators of $p$ by a positive integer $D$ gives $f_w := D p \in \mathbb{Z}[x_1, \dots, x_5]$ with $s_w = 0$ and $t_w = D$, transferring all conclusions of Theorem 1.2 verbatim to the polynomial sublevel filtration of $f_w$. $\square$

---

## 2. Merge-Tree Interleaving Minimax, Concave Transport, and the Ultrametric $\mathbb{F}_1$ Complexity Wall

For a coercive continuous function $f : X \to \mathbb{R}$ (such as a coercive polynomial $f \in \mathbb{Z}[x_1, \dots, x_n]$), the merge tree $T(f)$ is a rooted real height tree with an upper ray, encoding $\pi_0(\{f \le t\})$. Its **least-common-ancestor (LCA) height kernel** $h_T(u, v) := \operatorname{height}(\operatorname{lca}_T(u, v))$ satisfies the strong ultrametric inequality
$$h_T(u, w) \le \max\big(h_T(u, v),\; h_T(v, w)\big) \qquad \forall u, v, w \in T,$$
making $(T(f), h_T)$ a finite **tropical / $\mathbb{F}_1$ ultrametric shadow** of the semialgebraic filtration $\{f \le t\}$.

### Theorem 2.1 ($\mathrm{NP}$-Completeness and Continuous-to-Discrete Collapse of Merge-Tree Interleaving)

*Conditional on `hexagon:2612.00867v1` (plus Agarwal–Fox–Nath–Sidiropoulos–Wang 2018).*

Let $T_1, T_2$ be finite merge trees with rational node heights and total size $m = |V(T_1)| + |V(T_2)|$, and let $\varepsilon \in \mathbb{Q}_{\ge 0}$.

1. **(Continuous-to-discrete collapse)** By `hexagon:2612.00867v1`, the merge-tree interleaving distance $d_I(T_1, T_2)$ equals the common minimum
   $$d_I(T_1, T_2) = \min_{(\alpha, \beta)} \max\Big\{ \|\Delta_h(\alpha)\|_\infty,\; \|\Delta_h(\beta)\|_\infty,\; \tfrac{1}{2}\|d_{T_1}(\mathrm{id}, \beta \circ \alpha)\|_\infty,\; \tfrac{1}{2}\|d_{T_2}(\mathrm{id}, \alpha \circ \beta)\|_\infty \Big\}$$
   over arbitrary continuous map pairs, over continuous ancestor-preserving map pairs, and over finite combinatorial ancestor-preserving map pairs (determined on leaves, edges, and upper rays by the finite leaf-map formula). In particular, the infinite-dimensional / real-algebraic ($\exists\mathbb{R}$) variational problem collapses to a finite discrete minimax problem with exact rational optimal value $d_I(T_1, T_2) \in \frac{1}{2}\mathbb{Q}_{\ge 0}$.
2. **(Exact $\mathrm{NP}$-completeness)** Deciding whether $d_I(T_1, T_2) \le \varepsilon$ is **$\mathrm{NP}$-complete**.

#### Proof

**Part 1.** This is a direct specialization of the scalar minimax theorem and finite leaf-map formula of `hexagon:2612.00867v1` to finite merge trees with rational heights. Since each of the four terms in the inner maximum is evaluated on finite leaf/node height differences and halved tree path distances (which are linear combinations of node heights with coefficients in $\{0, \pm 1, \pm \frac{1}{2}\}$), the optimum over the finite set of combinatorial ancestor-preserving map pairs is attained and belongs to $\frac{1}{2}\mathbb{Q}_{\ge 0}$.

**Part 2.** $\mathrm{NP}$-hardness of computing $d_I(T_1, T_2)$ for finite merge trees is proved by Agarwal–Fox–Nath–Sidiropoulos–Wang (2018). For $\mathrm{NP}$-membership, a nondeterministic verifier guesses a finite ancestor-preserving map pair $(\alpha, \beta)$ (represented by the images of the leaves and internal nodes of $T_1, T_2$ in $O(m)$ rational coordinates, using the finite leaf-map formula of `hexagon:2612.00867v1`), verifies ancestor preservation in $O(m^2)$ time, and evaluates the four suprema in $O(m^2)$ arithmetic operations over $\mathbb{Q}$, accepting iff their maximum is $\le \varepsilon$. By Part 1, an accepting certificate exists if and only if $d_I(T_1, T_2) \le \varepsilon$. $\square$

---

### Theorem 2.2 (Ultrametric Sandwich, Concave-Transport Extremality, and Measure-Floor Dichotomy)

*Conditional on `hexagon:2612.00893v1`.*

Let $(T_1, \mu_1)$ and $(T_2, \mu_2)$ be finite measured merge trees encoded by their ultrametric LCA height kernels $h_{T_1}, h_{T_2}$ on leaf samples of sizes $m_1, m_2$, with $m = m_1 + m_2$.

1. **(Tractable sandwich under a positive leaf-mass floor)** Assume every leaf carries positive mass $\ge \mu_{\min} > 0$. Then for every $p \in [1, \infty]$ and every coupling $\pi \in \Pi(\mu_1, \mu_2)$, the simultaneous leaf-cover construction of `hexagon:2612.00893v1` yields an explicit upper bound $\Phi_{\mu_{\min}, p}(\mathrm{dis}_p(\pi))$ (with optimal constant and leaf-mass exponent) sandwiching the $\mathrm{NP}$-complete interleaving distance:
   $$d_B\big(\mathrm{dgm}_0(T_1), \mathrm{dgm}_0(T_2)\big) \;\le\; d_I(T_1, T_2) \;\le\; \Phi_{\mu_{\min}, p}\big(\mathrm{GW}_p((T_1, \mu_1), (T_2, \mu_2))\big) \;\le\; \Phi_{\mu_{\min}, p}\big(\mathrm{dis}_p(\pi)\big),$$
   where the lower bound $d_B$ is computable in polynomial time $O(m^{1.5} \log m)$ and every feasible coupling $\pi$ provides an $O(m^2)$-verifiable upper certificate.
2. **(Concave-transport extremality and common-hierarchy $\mathrm{P}$-collapse)** By `hexagon:2612.00893v1`, every real-valued Monge scalar cost defines a concave coupling functional on $\Pi(\mu_1, \mu_2)$, strictly concave for power losses $p > 1$ on geometrically distinct samples. Consequently:
   - For equal-size uniform marginals ($\mu_1 = \mu_2 = \frac{1}{m_1}\mathbf{1}$), exact $\mathrm{GW}_p$ ($p > 1$) is attained at a **scaled permutation matrix** $\frac{1}{m_1} P_\sigma$ ($\sigma \in S_{m_1}$), with exact rational plan certificates, placing the decision problem "$\mathrm{GW}_p^p \le \varepsilon$" in $\mathrm{NP}$.
   - On a **common hierarchy** with a common probability vector and no global height-order reversals, the identity coupling attains the classical 1D scalar kernel-distribution lower bound, collapsing exact $\mathrm{GW}_p$ computation from non-convex quadratic assignment to **polynomial time** $O(m^2 \log m)$.
3. **(Sharp measure-floor dichotomy)** When the leaf-mass floor $\mu_{\min} \to 0$, no uniform inverse bound $d_I \le F(\mathrm{GW}_p)$ can hold: by the normalized interval examples of `hexagon:2612.00893v1` (confirming Pegoraro–Secchi non-domination), there exist sequences of finite measured merge trees with $\mathrm{GW}_p \to 0$ while $d_I$ remains bounded away from $0$.

#### Proof

**Part 1.** The lower bound $d_B(\mathrm{dgm}_0(T_1), \mathrm{dgm}_0(T_2)) \le d_I(T_1, T_2)$ is the classical stability inequality for $0$-dimensional persistence diagrams (since the elder-rule persistence module is functorial under interleavings), and bottleneck distance between finite diagrams of size $O(m)$ reduces to bipartite matching in $O(m^{1.5} \log m)$ time. The upper bound $d_I(T_1, T_2) \le \Phi_{\mu_{\min}, p}(\mathrm{dis}_p(\pi))$ for any coupling $\pi \in \Pi(\mu_1, \mu_2)$ is the simultaneous leaf-cover inverse stability theorem of `hexagon:2612.00893v1`; taking the infimum over $\pi \in \Pi(\mu_1, \mu_2)$ yields the $\mathrm{GW}_p$ bound, while evaluating $\mathrm{dis}_p(\pi)$ for any given rational coupling takes $O(m^2)$ operations.

**Part 2.** By `hexagon:2612.00893v1`, concavity of the coupling functional forces minimizers over the compact convex polytope $\Pi(\mu_1, \mu_2)$ to occur at extreme points. For equal-size uniform marginals, the Birkhoff–von Neumann theorem identifies the extreme points of $\Pi(\frac{1}{m_1}\mathbf{1}, \frac{1}{m_1}\mathbf{1})$ with scaled permutation matrices $\frac{1}{m_1} P_\sigma$, yielding an $O(m_1 \log m_1)$-bit certificate whose rational objective value is verified in $O(m_1^2)$ time. In the common-hierarchy regime without global height-order reversals, `hexagon:2612.00893v1` proves that the identity coupling achieves the 1D Wasserstein lower bound between the kernel distributions of $h_{T_1}$ and $h_{T_2}$, which is computed by sorting the $m_1^2$ kernel entries in $O(m_1^2 \log m_1)$ time.

**Part 3.** Directly follows from the normalized interval non-domination family constructed in `hexagon:2612.00893v1` as leaf masses tend to zero. $\square$

---

## 3. Descendant-Mass Inverse Stability, Polynomial Moduli, and Exact Tree-Isomorphism Rigidity

### Theorem 3.1 (Ahlfors-Regular Geodesic Descendant-Mass Profile for Lipschitz and Polynomial Sublevel Trees)

Let $(X, d_X, \nu)$ be a compact geodesic probability space satisfying the Ahlfors $n$-regular lower volume bound
$$\nu(B_X(x, r)) \ge c_X r^n \qquad \forall x \in X,\; \forall r \in (0, r_0]$$
(in particular, $X = \overline{B_R(0)} \subset \mathbb{R}^n$ with normalized $n$-dimensional Lebesgue measure $\nu$ satisfies this with $r_0 = R$ and $c_X = (2R)^{-n}$). Let $f : X \to \mathbb{R}$ be $L$-Lipschitz ($L > 0$), and let $(T(f), \mu_f)$ be its measured merge tree (equipped with the pushforward Borel probability measure $\mu_f$ of $\nu$ onto $T(f)$).

1. **(Unconditional geometric descendant-mass lower bound)** Every point $p \in T(f)$ whose descendant subtree $T_p \subseteq T(f)$ has vertical length $\ge \ell$ (for $0 < \ell \le L r_0$) satisfies
   $$\mu_f(T_p) \;\ge\; c_X \left(\frac{\ell}{L}\right)^n,$$
   with **no tameness, Morse, or finite-branching assumption** on $f$. In particular, every integer polynomial $f \in \mathbb{Z}[x_1, \dots, x_n]$ of degree $\le d$ and coefficient height $\le H$ on $\overline{B_R(0)}$ obeys this uniform power-law profile with explicit Lipschitz constant $L \le d H \binom{n+d}{d} \max(1, R)^{d-1}$.
2. **(Conditional on `hexagon:2612.00904v1`: Exact Hölder inverse stability on polynomial moduli)** Let $\mathcal{F}_{n,L}(X)$ be the class of all $L$-Lipschitz functions on $(X, d_X, \nu)$ (containing all polynomials of degree $\le d$ and height $\le H$ on $\overline{B_R(0)}$). For every $p \in [1, \infty]$, there exists an exact inverse modulus $\omega_{n, L, c_X, p}$ (from `hexagon:2612.00904v1`, with optimal Hölder exponent and constant in the small-distortion regime) such that for all $f, g \in \mathcal{F}_{n,L}(X)$,
   $$d_I\big(T(f), T(g)\big) \;\le\; \omega_{n, L, c_X, p}\Big(\mathrm{GW}_p\big((T(f), \mu_f), (T(g), \mu_g)\big)\Big).$$

#### Proof

**Part 1.** Let $p \in T(f)$ lie at height $t$, representing a connected component $C$ of $\{x \in X : f(x) \le t\}$. Suppose the descendant subtree $T_p$ has vertical length at least $\ell \in (0, L r_0]$. By definition of the merge tree, for every $\varepsilon \in (0, \ell)$ there exists a point $x_\varepsilon \in C$ with $f(x_\varepsilon) \le t - (\ell - \varepsilon)$.

Consider the open metric ball $B_X(x_\varepsilon, (\ell - \varepsilon)/L)$. For any $y \in B_X(x_\varepsilon, (\ell - \varepsilon)/L)$, since $(X, d_X)$ is a geodesic space, there exists a minimizing geodesic $\gamma : [0, 1] \to X$ from $x_\varepsilon$ to $y$ of length $d_X(x_\varepsilon, y) < (\ell - \varepsilon)/L$. For every $s \in [0, 1]$,
$$f(\gamma(s)) \;\le\; f(x_\varepsilon) + L \cdot d_X(x_\varepsilon, \gamma(s)) \;<\; t - (\ell - \varepsilon) + L \cdot \frac{\ell - \varepsilon}{L} \;=\; t.$$
Thus the entire path $\gamma([0, 1])$ lies in $\{f \le t\}$, so $y$ belongs to the same connected component $C$ of $\{f \le t\}$ as $x_\varepsilon$. Hence $B_X(x_\varepsilon, (\ell - \varepsilon)/L) \subseteq C$, and by Ahlfors regularity (since $(\ell - \varepsilon)/L < r_0$),
$$\mu_f(T_p) = \nu(C) \;\ge\; \nu\big(B_X(x_\varepsilon, (\ell - \varepsilon)/L)\big) \;\ge\; c_X \left(\frac{\ell - \varepsilon}{L}\right)^n.$$
Letting $\varepsilon \downarrow 0$ yields $\mu_f(T_p) \ge c_X (\ell/L)^n$.

For a polynomial $f(x) = \sum_{|\alpha| \le d} c_\alpha x^\alpha \in \mathbb{Z}[x_1, \dots, x_n]$ with $|c_\alpha| \le H$, each partial derivative $\partial_i f$ has at most $\binom{n+d}{d}$ terms of degree $\le d-1$ and coefficients bounded by $d H$, giving $\|\nabla f(x)\|_\infty \le d H \binom{n+d}{d} \max(1, R)^{d-1}$ on $\overline{B_R(0)}$ (and for $\overline{B_R(0)}$, any ball $B(x, r)$ with $x \in \overline{B_R(0)}$ and $r \le R$ contains a ball of radius $r/2$ inside $\overline{B_R(0)}$, giving $\nu(B_X(x, r)) \ge (r/(2R))^n$).

**Part 2.** By Part 1, every $(T(f), \mu_f)$ with $f \in \mathcal{F}_{n,L}(X)$ satisfies the uniform power-law descendant-mass lower profile $\varphi(\ell) = c_X (\ell/L)^n$ on $(0, L r_0]$. Applying the descendant-mass inverse stability theorem of `hexagon:2612.00904v1` directly yields the exact inverse modulus $\omega_{n, L, c_X, p}$ with optimal Hölder exponent and constant in the small-distortion regime. $\square$

---

### Theorem 3.2 (Exact Moduli Rigidity vs. Poly-Time Isomorphism and $\mathrm{NP}$-Complete Interleaving)

1. **(Conditional on `hexagon:2612.00904v1` and `hexagon:2612.00867v1`: Exact zero-distortion moduli rigidity)** Let $\mathcal{M}(\varphi)$ be the moduli space of compact measured merge trees (with compact closed height slabs) satisfying a positive lower descendant-mass profile $\varphi : (0, \delta_0] \to (0, 1]$ (in particular, all measured merge trees $(T(f), \mu_f)$ for $f \in \mathcal{F}_{n,L}(X)$ in Theorem 3.1). For any $(T_1, \mu_1), (T_2, \mu_2) \in \mathcal{M}(\varphi)$ and any $p \in [1, \infty]$,
   $$\mathrm{GW}_p\big((T_1, \mu_1), (T_2, \mu_2)\big) = 0 \;\iff\; d_I(T_1, T_2) = 0 \;\iff\; T_1 \cong T_2 \text{ (height-preserving isomorphism)}.$$
   Thus equipping merge trees with descendant-mass measures upgrades the non-injective $0$-dimensional persistence diagram $\mathrm{dgm}_0$ into a **faithful, inverse-stable metric moduli space**.
2. **(Unconditional: Exact zero-distance rigidity is in $O(m \log m)$ vs. $\mathrm{NP}$-complete positive-distance interleaving)** For finite rational-height merge trees $T_1, T_2$ of total size $m$, deciding exact zero-distance rigidity $d_I(T_1, T_2) = 0$ (equivalently, height-preserving isomorphism $T_1 \cong T_2$) is solvable in deterministic time **$O(m \log m)$**, in sharp contrast to the $\mathrm{NP}$-completeness of deciding $d_I(T_1, T_2) \le \varepsilon$ for $\varepsilon > 0$ (Theorem 2.1).

#### Proof

**Part 1.** If $T_1 \cong T_2$ via a height-preserving isomorphism, then $d_I(T_1, T_2) = 0$ trivially. Conversely, if $\mathrm{GW}_p((T_1, \mu_1), (T_2, \mu_2)) = 0$, then by `hexagon:2612.00904v1`'s exact inverse modulus $\omega_\varphi$ (which satisfies $\omega_\varphi(0) = 0$), we obtain $d_I(T_1, T_2) = 0$. Since every bounded closed height slab of $T_1, T_2$ is compact, `hexagon:2612.00867v1` guarantees that the interleaving infimum $d_I(T_1, T_2) = 0$ is **attained** by a pair of ancestor-preserving maps $(\alpha, \beta)$ with zero height error and zero return path-distance error, i.e., $\beta \circ \alpha = \mathrm{id}_{T_1}$, $\alpha \circ \beta = \mathrm{id}_{T_2}$, and $h_{T_2} \circ \alpha = h_{T_1}$, which is a height-preserving isomorphism $T_1 \cong T_2$. (Note that $\mathrm{GW}_p = 0$ implies $d_I = 0 \iff T_1 \cong T_2$ even when $\mu_1, \mu_2$ are arbitrary measures in $\mathcal{M}(\varphi)$; when $\mu_1, \mu_2$ are pushforwards under the isomorphism, $\mathrm{GW}_p = 0$ holds as well.)

**Part 2.** First reduce each finite merge tree $T_i$ to its canonical minimal form by suppressing degree-$2$ internal nodes (which does not change the real height tree or $d_I$). Two reduced finite merge trees are height-preserving isomorphic if and only if they are isomorphic as rooted trees with rational node-height labels. By the Aho–Hopcroft–Ullman bottom-up canonical tree isomorphism algorithm (processing nodes in non-decreasing order of height, assigning each node an integer canonical ID determined by the sorted tuple of its height and its children's canonical IDs via lexicographic radix/comparison sort), isomorphism of $T_1$ and $T_2$ is decided in deterministic $O(m \log m)$ time. $\square$

---

## Open Questions

1. **Extension-corank undecidability for fixed $r = 2$**: Theorem 1.2 establishes $\Pi^0_1$-hardness of persistent *image-corank* $\operatorname{corank}(\operatorname{im}(\varphi_{s,t})) \ge r$ for all $r \ge 1$. Is the *extension-corank* $\max\{r : \exists \psi : G_t \to F_r \text{ with } \psi(\varphi_{s,t}(G_s)) = F_r\} \ge 2$ also undecidable ($\Sigma^0_1$-complete) for finite 2-complex filtrations?
2. **Dimension threshold for polynomial sublevel homotopy undecidability**: Theorem 1.3 realizes the $\pi_1$-undecidability wall for integer polynomials in $n = 5$ variables via smooth 5-dimensional handlebodies. Can the dimension be lowered to $n = 4$ (using 4-dimensional handlebodies for 2-complexes with boundary) or $n = 3$?
3. **Effective approximation factor for merge-tree interleaving via concave transport**: Under a uniform descendant-mass profile $\varphi(\ell) = c\ell^\alpha$, does entropy-regularized Gromov–Wasserstein (`hexagon:2612.00893v1`) yield a polynomial-time constant-factor or Hölder-factor approximation algorithm for $d_I(T_1, T_2)$ on polynomial sublevel trees?
4. **Higher homotopy persistent $Q$-ranks**: Can the $Q$-rank dichotomy of Theorem 1.1 be extended to persistent $\pi_k$-invariants ($k \ge 2$) via finite Postnikov truncations, and where does the $\mathrm{P}$ / $\mathrm{NP}$ / $\Sigma^0_1$ boundary lie for simply connected 3-complex filtrations?

---

## References and Credits

- **`arXiv:2612.13321v1`**: Neha Kanaginhal, Yulin Song, Isaac Ren, Kamillo Ferry, and Anthea Monod, *"Notions of Rank for Persistent Homotopy"*, `math.AT` / `math.GR`, 2026.
- **`hexagon:2612.00867v1`**: Santiago Pineda Montoya, *"A minimax characterization of the interleaving distance for merge trees"*, Hexagon (`authorshipMode: mixed`, `humanUnderstanding: some`, unaudited), 2026.
- **`hexagon:2612.00893v1`**: Santiago Pineda Montoya, *"Sharp interleaving bounds and concave transport for finite merge trees"*, Hexagon (`authorshipMode: mixed`, `humanUnderstanding: some`, unaudited), 2026.
- **`hexagon:2612.00904v1`**: Santiago Pineda Montoya, *"Inverse stability of Gromov-Wasserstein for measured merge trees: exact moduli from descendant mass"*, Hexagon (`authorshipMode: mixed`, `humanUnderstanding: some`, unaudited), 2026.
- **Classical foundations**: P. K. Agarwal, K. Fox, A. Nath, A. Sidiropoulos, Y. Wang (2018), *"Computing the Gromov-Hausdorff distance for metric trees"* / merge-tree interleaving $\mathrm{NP}$-hardness; A. V. Aho, J. E. Hopcroft, J. D. Ullman (1974), *The Design and Analysis of Computer Algorithms*; S. Basu, R. Pollack, M.-F. Roy (2006), *Algorithms in Real Algebraic Geometry*; W. W. Boone (1958) & P. S. Novikov (1955), unsolvability of the word problem for finitely presented groups; G. Higman (1951), *"A finitely generated infinite simple group"*, J. London Math. Soc. 26, 61–64; R. Kannan & A. Bachem (1979), polynomial-time Smith normal form.
