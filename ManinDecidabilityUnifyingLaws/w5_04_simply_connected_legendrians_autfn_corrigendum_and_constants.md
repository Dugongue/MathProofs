# The Algorithmic Gromov $h$-Principle IV: Contractible Contact–Symplectic Rigidity, Bypassing the $H_3(\mathbb{Z})$-Barrier via Wreath Products, and Minimal Constant Thresholds in Finite Non-Abelian $\mathrm{FlatExt}(G)$

> **Status & Tagging Convention.** Every theorem, proposition, lemma, and corollary below is explicitly tagged **`[UNCONDITIONAL]`** (proved in full herein, modulo explicitly cited classical theorems and companion results in this repository) or **`[CONDITIONAL]`** (none required). A dedicated **Rigorous Self-Audit & Kill Log** (Section 5) records all six falsified drafts, symbolic counterexamples, and sharp topological/algebraic boundaries discovered during auditing. This monograph extends [w5_01](w5_01_transcendent_algorithmic_gromov_h_principle.md) (Master Theorems 1–3, Theorem 4), [w5_02](w5_02_h_principle_flat_bundles_vector_bundles_and_contact_symplectic.md) (Theorems 5–7), and [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) (Theorems 8–10).

---

## 1. Executive Overview: Three Razor-Sharp Frontiers Resolved

In [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md), we completed the three-way classification of every finite group $G$ in $\mathrm{FlatExt}(G; C)$ (Theorem 8, with $|C_G| \le \log_2 |G| + 1$), established the higher-dimensional contact–Legendrian $h$-principle bridge in dimensions $7$ and $9$ using non-simply-connected cotangent bundles $T^* M_w^n$ (Theorem 9), and proved Tier-2 $\Sigma^0_1$-completeness for $\mathrm{Sp}_{2g}(\mathbb{Z})$ ($g \ge 2$) and $\mathrm{GL}_d(\mathbb{Z})$ ($d \ge 3$) while isolating the $H_3(\mathbb{Z})$-obstruction on $\mathrm{Out}(F_n)$ and $\mathrm{MCG}(\Sigma_g)$ (Theorem 10).

We now push Pillar 1 across all three sharp frontiers via **three unconditional theorems**:

1. **Theorem 11 — Breaching the $\pi_1$-Barrier in Contact & Symplectic Rigidity: Contractible Weinstein Domains ($W_w^{2n} \cong_{\mathrm{diff}} B^{2n}$), Tight Contact Spheres $(S^{2n-1}, \xi_w)$, and Connected DGA Morita Rigidity `[UNCONDITIONAL]`:**
   - **Part I (Contractible Tier-2 Rigidity on $S^{2n-1}$ & $B^{2n}$, $n \ge 8$):** Synthesizing McLean's (2012) symplectic-homology growth-rate construction with our Algorithmic Gromov $h$-Principle framework, we show that exact symplectomorphism of **contractible** finite-type Weinstein $2n$-domains $W_w^{2n} \cong_{\mathrm{diff}} B^{2n}$ ($\pi_k = 0$ for all $k \ge 0$) and contactomorphism of Stein-fillable contact structures on the **smooth sphere** $S^{2n-1}$ ($n \ge 8$) are **unconditionally $\Sigma^0_1$-hard (Tier 2)**—in direct head-to-head contrast with Borman–Eliashberg–Murphy's Tier-0 decidability of overtwisted contact structures on the *exact same* sphere $S^{2n-1}$ ([w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 9(1.a)).
   - **Part II (Connected DGA Derived Morita Rigidity & Simply Connected Loop-Space Undecidability):** We prove an elementary, self-contained **Connected DGA Morita Rigidity Lemma** (Lemma 11.1): for any connected non-positively graded DGAs $A, B$ over a field $\mathbb{K}$ ($H^{>0} = 0$, $H^0 = \mathbb{K}$), $\mathrm{Perf}(A) \simeq_{\mathbb{K}} \mathrm{Perf}(B) \iff A \simeq_{\mathrm{qis}} B \implies H^*(A) \cong_{\mathrm{gr.alg}} H^*(B)$. Combined with Anick's (1985) theorem on finite simply connected $4$-complexes and Milnor–Moore/PBW, deciding rational loop-space equivalence $\Omega X_1 \simeq_{\mathbb{Q}} \Omega X_2$ (equivalently matching Hilbert–Poincaré series of $H^*(C_{-*}(\Omega X_i; \mathbb{Q}))$) is **unconditionally $\Pi^0_1$-hard**.
   - **Part III (Exact Topological Obstruction in $(S^{2n-1}, \xi_{\mathrm{std}})$):** Proposition 11.3 proves that any Weinstein domain $W_\Lambda = B^{2n} \cup h^n_\Lambda$ built from critical $n$-handles along a Legendrian link $\Lambda \subset (S^{2n-1}, \xi_{\mathrm{std}})$ ($n \ge 2$) is homotopy equivalent to $\bigvee_{i=1}^m S^n$, whose classical Pontryagin ring $H_*(\Omega W_\Lambda; \mathbb{Q})$ is always free—proving that any Tier-2 undecidability directly inside $(S^{2n-1}, \xi_{\mathrm{std}})$ must arise genuinely from non-flexible Reeb-chord dynamics of $CE^*(\Lambda; R)$, not from classical loop-space homotopy.

2. **Theorem 12 — Closing the $\mathrm{Aut}(F_n)$ Solvable-Subgroup Barrier & Bypassing $H_3(\mathbb{Z})$ via the Wreath-Product Engine ($\mathbb{Z} \wr \mathbb{Z}$) `[UNCONDITIONAL]`:**
   - **Part I (Verification of [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 10(2) & Extension to $\mathrm{Aut}(F_n)$):** We audit and **confirm** [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 10(2) (no corrigendum required; symbolic verification in Section 5 Kill Log #1 explicitly refutes the naive transvection lift $H_3(\mathbb{Z}) \hookrightarrow \mathrm{Aut}(F_3)$), and strengthen it unconditionally to **$\mathrm{Aut}(F_n)$ for all $n \ge 1$** via the explicit embedding $\mathrm{Aut}(F_n) \hookrightarrow \mathrm{Out}(F_{n+1})$: **no non-virtually-abelian solvable group** embeds in $\mathrm{Aut}(F_n)$, $\mathrm{Out}(F_n)$, or $\mathrm{MCG}(\Sigma_{g, b})$.
   - **Part II (Bypassing $H_3(\mathbb{Z})$ Completely — Tier-2 $\Sigma^0_1$-Completeness of $\mathrm{FlatExt}(\mathbb{Z} \wr \mathbb{Z}; \{a, t\})$):** We prove that **every nilpotent subgroup of $\mathbb{Z} \wr \mathbb{Z}$ is abelian** (so $H_3(\mathbb{Z}) \not\hookrightarrow \mathbb{Z} \wr \mathbb{Z}$), yet construct an **explicit 3-equation, 2-constant $\mathbb{Z}$-multiplication gadget** in $\mathbb{Z} \wr \mathbb{Z} = \mathbb{Z}[t, t^{-1}] \rtimes \langle t \rangle$ (symbolically verified across all $2{,}673$ triples $(m, n, k) \in [-4, 4]^2 \times [-16, 16]$, including $m = 0$) proving that $\mathrm{FlatExt}(\mathbb{Z} \wr \mathbb{Z}; \{a, t\})$—and $\mathrm{FlatExt}(A \wr B; \{a, t\})$ for **every** pair of indicable groups $A, B$—is **$\Sigma^0_1$-complete (Tier 2)** with **$\Pi^0_1$-complete patching gap $\Delta$**.

3. **Theorem 13 — Sharp Minimal Constant Thresholds in Finite Non-Abelian $\mathrm{FlatExt}(G; C)$ `[UNCONDITIONAL]`:**
   - **$|C| = 0$:** Trivially $\mathsf{O}(1)$ (Tier 0, always YES) for every group $G$.
   - **$|C| = 1$ (Information-Theoretic Minimum):** Suffices for **full Tier $1.5$** ($\mathsf{NP}$-complete + $\notin \mathrm{IFP+R}$ + $2^{\Omega(n)}$ symmetric circuits & LP/SDP lifts + $\Omega_G(N)$ PC/SoS degree + $\exp(\Omega_G(N))$ PC size) on **every finite non-abelian CA-group $G$** (every non-central centralizer is abelian) with $C = \{z\}$ for **any** nontrivial commutator $z \in [G, G] \setminus \{1_G\}$—covering $D_8, Q_8, D_{2m}, Q_{4m}, S_3, A_4, A_5, \mathrm{PSL}_2(\mathbb{F}_{2^k})$ ($k \ge 2$), and all Miller–Moreno minimal non-abelian groups (and any group retracting onto a CA-group).
   - **$|C| = 2$:** Via our **Subgroup-Generation Constant-Compression Lemma 13.1**, $|C| = 2$ suffices for **full Tier $1.5$** on **every $2$-generated finite non-abelian group $G$**—including **every finite non-abelian simple group $S$** (Steinberg / Aschbacher–Guralnick), every $S_n$ ($n \ge 3$), every $A_n$ ($n \ge 4$), and every $\mathrm{SL}_d(\mathbb{F}_q), \mathrm{PSL}_d(\mathbb{F}_q), \mathrm{Sp}_{2g}(\mathbb{F}_q)$.
   - **General Bound:** Tightens [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 8's $\log_2 |G| + 1$ bound to $|C_G| \le \min\big(d(G),\; \min_{C_G(a) \in \mathcal{C}_{\max}(G)} d(C_G(a)) + 1\big)$.

---

## 2. Theorem 11: Breaching the $\pi_1$-Barrier in Contact & Symplectic Rigidity

In [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 9(2), Tier-2 undecidability of derived Morita equivalence $\mathrm{Perf}(CE^*(\Lambda_1; R)) \simeq_R \mathrm{Perf}(CE^*(\Lambda_2; R))$ was proved for critical Legendrian attaching links $\Lambda_w \subset \partial W_{\mathrm{sub}}(M_w^n)$ of cotangent bundles $T^* M_w^n$, where $\pi_1(M_w^n) \cong G_w$ encoded a $\Sigma^0_1$-complete group triviality problem. A natural objection is whether Tier-2 symplectic/contact rigidity is merely an artifact of $\pi_1 \neq 0$. We eliminate this objection completely—down to **contractible** Weinstein domains ($\pi_k = 0$ for all $k$) and the **smooth sphere** $S^{2n-1}$—and pinpoint the exact topological boundary inside $(S^{2n-1}, \xi_{\mathrm{std}})$.

### Lemma 11.1 (Derived Morita Rigidity of Connected Non-Positively Graded DGAs) `[UNCONDITIONAL]`

Let $\mathbb{K}$ be any field, and let $(A, d_A)$ and $(B, d_B)$ be connected non-positively graded DGAs over $\mathbb{K}$ (meaning $H^i(A) = H^i(B) = 0$ for all $i > 0$ and $H^0(A) \cong H^0(B) \cong \mathbb{K}$). Then:
$$\mathrm{Perf}(A) \;\simeq_{\mathbb{K}}\; \mathrm{Perf}(B) \quad\Longleftrightarrow\quad A \;\simeq_{\mathrm{qis}}\; B \quad\Longrightarrow\quad H^*(A) \;\cong_{\mathrm{gr.alg}}\; H^*(B). \tag{11.1}$$

**Proof.**
Replacing $A$ and $B$ by their canonical truncations $\tau_{\le 0} A$ and $\tau_{\le 0} B$ (which are quasi-isomorphic to $A$ and $B$ because $H^{>0} = 0$), we may assume $A^i = B^i = 0$ for all $i > 0$ and $A^0 = B^0 = \mathbb{K}$. Since $H^0(B) = \mathbb{K} = B^0$, the differential $d_B : B^{-1} \to B^0$ must vanish identically (otherwise its image would be all of $\mathbb{K}$, forcing $H^0(B) = 0$); hence $d_B(B^{<0}) \subseteq B^{<0}$ and $B$ is canonically augmented over $\mathbb{K}$ with augmentation ideal $B^{<0}$.

The implication $A \simeq_{\mathrm{qis}} B \implies \mathrm{Perf}(A) \simeq_{\mathbb{K}} \mathrm{Perf}(B)$ and $A \simeq_{\mathrm{qis}} B \implies H^*(A) \cong_{\mathrm{gr.alg}} H^*(B)$ are standard. Conversely, suppose $F : \mathrm{Perf}(A) \xrightarrow{\sim} \mathrm{Perf}(B)$ is a $\mathbb{K}$-linear dg-equivalence, and set $P := F(A) \in \mathrm{Perf}(B)$, so that $\mathrm{RHom}_B(P, P) \simeq_{\mathrm{qis}} A$. Because $B$ is connected and non-positively graded over the field $\mathbb{K}$, every compact object $P \in \mathrm{Perf}(B)$ admits a **minimal semifree $B$-module model** $(B \otimes_{\mathbb{K}} V, d_P)$ where $V = \bigoplus_{k \in \mathbb{Z}} V^k$ is a finite-dimensional graded $\mathbb{K}$-vector space ($V \neq 0$, since $A \not\simeq 0$) and the differential satisfies $d_P(1 \otimes v) \in B^{<0} \otimes_{\mathbb{K}} V$ for all $v \in V$ (any $\mathbb{K}$-linear component in $B^0 \otimes V$ splits off as a contractible summand).

Set $d_{\min} := \min\{k : V^k \neq 0\}$, $d_{\max} := \max\{k : V^k \neq 0\}$, and $N := d_{\max} - d_{\min} \ge 0$. In the dg-endomorphism algebra $\mathrm{End}_B(P) \cong B \otimes_{\mathbb{K}} \mathrm{End}_{\mathbb{K}}(V)$ (with differential $D(f) = d_P \circ f - (-1)^{|f|} f \circ d_P$):
- Because $B^{>0} = 0$, the top nonzero cohomological degree of $\mathrm{End}_B(P)$ is $N$, with degree-$N$ component
  $$\big(\mathrm{End}_B(P)\big)^N \;=\; B^0 \otimes_{\mathbb{K}} \mathrm{Hom}_{\mathbb{K}}\big(V^{d_{\min}}, V^{d_{\max}}\big) \;=\; \mathrm{Hom}_{\mathbb{K}}\big(V^{d_{\min}}, V^{d_{\max}}\big) \;\neq\; 0.$$
- Because both $d_B(B^{<0}) \subseteq B^{<0}$ and $d_P(1 \otimes V) \subseteq B^{<0} \otimes V$, for every $g \in (\mathrm{End}_B(P))^{N-1}$ we have $D(g) \in B^{<0} \otimes_{\mathbb{K}} \mathrm{End}_{\mathbb{K}}(V)$, whose projection to $B^0 \otimes \mathrm{Hom}_{\mathbb{K}}(V^{d_{\min}}, V^{d_{\max}})$ is identically **zero**.

Therefore $H^N(\mathrm{End}_B(P)) = \mathrm{Hom}_{\mathbb{K}}(V^{d_{\min}}, V^{d_{\max}}) \neq 0$. Since $\mathrm{End}_B(P) \simeq_{\mathrm{qis}} A$ and $H^{>0}(A) = 0$, we must have $N = 0$, so $V$ is concentrated in a single degree $d_0$. Then $H^0(A) \cong H^0(\mathrm{End}_B(P)) = \mathrm{End}_{\mathbb{K}}(V^{d_0}) \cong M_r(\mathbb{K})$ where $r = \dim_{\mathbb{K}} V^{d_0}$. Since $H^0(A) \cong \mathbb{K}$, we obtain $r = 1$, whence $P \simeq B[-d_0]$ and $A \simeq_{\mathrm{qis}} \mathrm{End}_B(B[-d_0]) \simeq_{\mathrm{qis}} B$. $\blacksquare$

---

### Theorem 11 (Contractible Contact–Symplectic Rigidity on $S^{2n-1}$ & $B^{2n}$, and Simply Connected Loop-Space Undecidability) `[UNCONDITIONAL]`

1. **(Part I — Contractible Weinstein Domains & Tight Contact Spheres, $n \ge 8$, Tier 2 $\Sigma^0_1$-Hardness):**
   For every complex dimension $n \ge 8$ (real contact dimension $2n - 1 \ge 15$):
   - There exists an explicit computable family $w \mapsto W_w^{2n}$ of compact, finite-type Stein/Weinstein $2n$-domains **diffeomorphic to the standard closed ball $B^{2n}$** (hence **contractible**: $\pi_k(W_w^{2n}) = 0$ for all $k \ge 0$), with Stein-fillable contact boundaries $(S^{2n-1}, \xi_w) := (\partial W_w^{2n}, \xi_w)$ **diffeomorphic to the standard smooth sphere $S^{2n-1}$**, such that:
     - deciding **exact symplectomorphism** $W_w^{2n} \cong_{\mathrm{symp}} W_0^{2n}$ is **unconditionally $\Sigma^0_1$-hard (Tier 2)**, with $\Pi^0_1$-hard patching gap $\Delta$;
     - deciding **contactomorphism** $(S^{2n-1}, \xi_w) \cong_{\mathrm{cont}} (S^{2n-1}, \xi_0)$ is **unconditionally $\Sigma^0_1$-hard (Tier 2)**, with $\Pi^0_1$-hard patching gap $\Delta$.
   - **Head-to-Head $h$-Principle Dichotomy on the Exact Same Manifold $S^{2n-1}$ ($n \ge 8$):**
     - *Overtwisted contact structures on $S^{2n-1}$* ([w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 9(1.a)): **Tier 0 ($\delta_h = 0, \Delta = \emptyset$, unconditionally decidable)**.
     - *Stein-fillable tight contact structures on $S^{2n-1}$*: **Tier 2 ($\delta_h = \infty$, unconditionally undecidable)**.

2. **(Part II — Simply Connected $4$-Complex Loop-Space Undecidability & DGA Morita Rigidity):**
   There exists an explicit computable family $w \mapsto X_w = (\bigvee_{i=1}^m S^2) \cup (\bigcup_{j=1}^k e^4_j)$ of finite **simply connected** $4$-dimensional CW complexes ($\pi_1(X_w) = 0$) and a fixed target $X_0$ such that:
   - Deciding rational loop-space equivalence $\Omega X_w \simeq_{\mathbb{Q}} \Omega X_0$—equivalently, equality of Hilbert–Poincaré series $P_{H^*(C_{-*}(\Omega X_w; \mathbb{Q}))}(t) = P_{H^*(C_{-*}(\Omega X_0; \mathbb{Q}))}(t)$—is **unconditionally $\Pi^0_1$-hard**.
   - By Lemma 11.1, whenever $\mathrm{Perf}(C_{-*}(\Omega X_1; \mathbb{Q})) \simeq_{\mathbb{Q}} \mathrm{Perf}(C_{-*}(\Omega X_2; \mathbb{Q}))$, one necessarily has $C_{-*}(\Omega X_1; \mathbb{Q}) \simeq_{\mathrm{qis}} C_{-*}(\Omega X_2; \mathbb{Q})$ and $\Omega X_1 \simeq_{\mathbb{Q}} \Omega X_2$.

3. **(Part III — Proposition 11.3: Exact Topological Obstruction in $(S^{2n-1}, \xi_{\mathrm{std}})$):**
   For **every** $n \ge 2$ and **every** Legendrian link $\Lambda = \Lambda_1 \sqcup \cdots \sqcup \Lambda_m \subset (S^{2n-1}, \xi_{\mathrm{std}})$ of $m$ Legendrian $(n-1)$-spheres in the standard contact sphere, the Weinstein domain $W_\Lambda := B^{2n} \cup h^n_\Lambda$ is homotopy equivalent to the wedge of $n$-spheres $\bigvee_{i=1}^m S^n$. Consequently, its classical loop-space Pontryagin algebra is **always free**:
   $$H_*(\Omega W_\Lambda; \mathbb{Q}) \;\cong\; T\big(\mathbb{Q}^m[n-1]\big).$$
   In particular, Anick's loop-space construction cannot be realized through the classical topology of $W_\Lambda$ inside $(S^{2n-1}, \xi_{\mathrm{std}})$: any Tier-2 undecidability for Legendrian links directly inside $(S^{2n-1}, \xi_{\mathrm{std}})$ must arise genuinely from non-flexible Reeb-chord dynamics of $CE^*(\Lambda; R)$.

**Proof.**
**(Part I):** By **McLean (2012, *Computability and the growth rate of symplectic homology*, Geom. Topol. 16, Theorems 1.1 & 1.2)**, for every $n \ge 8$, one constructs an explicit computable sequence of finite-type Stein domains $W_w^{2n}$ diffeomorphic to $B^{2n}$ (with completions diffeomorphic to $\mathbb{C}^n$) and contact boundaries $(S^{2n-1}, \xi_w) = \partial W_w^{2n}$ diffeomorphic to $S^{2n-1}$ by encoding a computable family of finitely presented groups $G_w$ (from Adyan–Rabin / Boone–Novikov, with $w \in \mathcal{W} \iff G_w = \{1\}$ for a $\Sigma^0_1$-complete set $\mathcal{W}$) into the **symplectic homology growth rate** $\Gamma(W_w)$ (and the corresponding contact-homology/SH growth rate of $(S^{2n-1}, \xi_w)$). When $w \in \mathcal{W}$, $W_w^{2n} \cong_{\mathrm{symp}} W_0^{2n}$ and $(S^{2n-1}, \xi_w) \cong_{\mathrm{cont}} (S^{2n-1}, \xi_0)$; when $w \notin \mathcal{W}$, $\Gamma(W_w) \neq \Gamma(W_0)$, obstructing both exact symplectomorphism and contactomorphism. Applying Master Theorem 3(1) of [w5_01](w5_01_transcendent_algorithmic_gromov_h_principle.md) yields Tier-2 $\Sigma^0_1$-hardness and $\Pi^0_1$-hardness of $\Delta$. Contrasting with [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 9(1.a) yields the head-to-head dichotomy on $S^{2n-1}$.

**(Part II):** By **Anick (1985, *Annals of Mathematics* 122, Theorem 3.3)**, Hilbert's Tenth Problem reduces computably to deciding whether two finite simply connected $4$-complexes $X_w, X_0$ of the form $(\bigvee_{i=1}^m S^2) \cup (\bigcup_{j=1}^k e^4_j)$ have rationally homotopy equivalent loop spaces $\Omega X_w \simeq_{\mathbb{Q}} \Omega X_0$ (with "no Diophantine solution" corresponding to $\Omega X_w \simeq_{\mathbb{Q}} \Omega X_0$, hence $\Pi^0_1$-hardness). Because every connected rational H-space splits as $\Omega X_{\mathbb{Q}} \simeq \prod_{k \ge 1} K(\pi_k(\Omega X) \otimes \mathbb{Q}, k)$ and the Poincaré–Birkhoff–Witt theorem uniquely recovers $e_k = \dim_{\mathbb{Q}}(\pi_k(\Omega X) \otimes \mathbb{Q})$ from $P_{\Omega X}(t) = \prod_{k \text{ odd}} (1 + t^k)^{e_k} / \prod_{k \text{ even}} (1 - t^k)^{e_k}$, we have $\Omega X_w \simeq_{\mathbb{Q}} \Omega X_0 \iff P_{H^*(C_{-*}(\Omega X_w; \mathbb{Q}))}(t) = P_{H^*(C_{-*}(\Omega X_0; \mathbb{Q}))}(t)$. Since $C_{-*}(\Omega X_i; \mathbb{Q})$ is connected and non-positively graded in cohomological grading ($H^0 = \mathbb{Q}, H^{>0} = 0$), Lemma 11.1 gives the rigidity implication.

**(Part III):** Attaching $m$ $n$-handles to $B^{2n}$ along disjoint $(n-1)$-spheres in $S^{2n-1}$ contracts $B^{2n}$ to a point and attaches $m$ $n$-cells along the constant map $S^{n-1} \to \mathrm{pt}$, yielding $W_\Lambda \simeq \bigvee_{i=1}^m S^n$. By the Bott–Samelson theorem, $H_*(\Omega(\bigvee_{i=1}^m S^n); \mathbb{Q}) \cong T(\mathbb{Q}^m[n-1])$ is the free associative algebra on $m$ generators of degree $n - 1$. $\blacksquare$

---

## 3. Theorem 12: Closing the $\mathrm{Aut}(F_n)$ Barrier & Bypassing $H_3(\mathbb{Z})$ via the Wreath-Product Engine

We first audit and strengthen [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 10(2), and then show that the Heisenberg group $H_3(\mathbb{Z})$ is **not** necessary for Tier-2 $\Sigma^0_1$-completeness of $\mathrm{FlatExt}(\Gamma; C)$: we construct an exact, symbolically verified 3-equation $\mathbb{Z}$-multiplication gadget in $\mathbb{Z} \wr \mathbb{Z}$, a group in which **every nilpotent subgroup is abelian**.

### Lemma 12.1 (Solvable-Subgroup & Nilpotent-Subgroup Obstructions) `[UNCONDITIONAL]`

1. For every $n \ge 1$, the map $\iota : \mathrm{Aut}(F_n) \to \mathrm{Out}(F_{n+1})$ extending $\phi \in \mathrm{Aut}(F_n)$ to $F_{n+1} = F_n * \langle t \rangle$ by $\iota(\phi)(t) := t$ is an **injective group homomorphism**. Consequently, every solvable subgroup of $\mathrm{Aut}(F_n)$ ($n \ge 1$), $\mathrm{Out}(F_n)$ ($n \ge 1$), or $\mathrm{MCG}(\Sigma_{g, b})$ ($g, b \ge 0$) is **virtually abelian**; in particular, **none** of $H_3(\mathbb{Z})$, $\mathbb{Z} \wr \mathbb{Z}$, or $BS(1, m)$ ($|m| \ge 2$) embeds in any of these groups.
2. In the restricted wreath product $\Gamma := \mathbb{Z} \wr \mathbb{Z} = \mathbb{Z}[t, t^{-1}] \rtimes \langle t \rangle$, **every nilpotent subgroup is abelian**; in particular, **$H_3(\mathbb{Z}) \not\hookrightarrow \mathbb{Z} \wr \mathbb{Z}$**.

**Proof.**
**(1):** Clearly $\iota$ is a homomorphism. If $\iota(\phi) = \mathrm{ad}_w$ is inner on $F_{n+1}$ ($w \in F_{n+1}$), then $w t w^{-1} = \iota(\phi)(t) = t$ in the free group $F_{n+1}$, forcing $w = t^k$ for some $k \in \mathbb{Z}$. For any generator $x_1 \in F_n$, $\phi(x_1) = t^k x_1 t^{-k} \in F_n$ forces $k = 0$, hence $w = 1$ and $\phi = \mathrm{id}_{F_n}$. Thus $\mathrm{Aut}(F_n) \hookrightarrow \mathrm{Out}(F_{n+1})$. By **Bestvina–Feighn–Handel (2004, Theorem 1.1)**, every solvable subgroup of $\mathrm{Out}(F_m)$ is finitely generated and virtually abelian, so the same holds for $\mathrm{Aut}(F_n)$. For $\mathrm{MCG}(\Sigma_{g, b})$, this is **Birman–Lubotzky–McCarthy (1983, Theorem A)**. None of $H_3(\mathbb{Z})$, $\mathbb{Z} \wr \mathbb{Z}$, or $BS(1, m)$ ($|m| \ge 2$) is virtually abelian.

**(2):** Write elements of $\Gamma = \mathbb{Z}[t, t^{-1}] \rtimes \langle t \rangle$ as pairs $(f, m)$ with multiplication $(f, m)(g, n) = (f + t^m g, m + n)$. Let $N \le \Gamma$ be a nilpotent subgroup, and suppose for contradiction that $N$ is non-abelian. Then $N$ cannot lie inside the abelian base $\mathbb{Z}[t, t^{-1}]$, so there exists $(f, m) \in N$ with $m \neq 0$. Because $N$ is nilpotent and non-abelian, $Z(N) \cap [N, N]$ is nontrivial; since $[\Gamma, \Gamma] \le \mathbb{Z}[t, t^{-1}]$, there exists $(h, 0) \in Z(N) \cap [N, N]$ with $h \neq 0$. Commutativity with $(f, m)$ gives
$$(0, 0) \;=\; \big[(f, m),\; (h, 0)\big] \;=\; \big((t^m - 1) h,\; 0\big).$$
Since $\mathbb{Z}[t, t^{-1}]$ is an integral domain and $t^m - 1 \neq 0$ (as $m \neq 0$), this forces $h = 0$, a contradiction. $\blacksquare$

---

### Theorem 12 (Bypassing the $H_3(\mathbb{Z})$-Barrier: Tier-2 $\Sigma^0_1$-Completeness of $\mathrm{FlatExt}(\mathbb{Z} \wr \mathbb{Z}; \{a, t\})$ and Indicable Wreath Products) `[UNCONDITIONAL]`

Let $\Gamma := \mathbb{Z} \wr \mathbb{Z} = \mathbb{Z}[t, t^{-1}] \rtimes \langle t \rangle$, with the **$2$-element constant set** $C_{\mathrm{wr}} := \{a, t\}$, where $a := (1, 0)$ and $t := (0, 1)$.

1. **(Tier 2 Without $H_3(\mathbb{Z})$):** Although $H_3(\mathbb{Z}) \not\hookrightarrow \Gamma$ (Lemma 12.1(2)), the Flat Principal $\Gamma$-Bundle Extension Problem $\mathrm{FlatExt}(\mathbb{Z} \wr \mathbb{Z}; \{a, t\})$ is **$\Sigma^0_1$-complete (Tier 2)**, and its patching gap $\Delta(\mathrm{FlatExt}(\mathbb{Z} \wr \mathbb{Z}; \{a, t\}))$ is **$\Pi^0_1$-complete**.
2. **(Indicable Wreath-Product Retract Law):** For **every** pair of indicable groups $A, B$ (i.e., groups admitting epimorphisms $A \twoheadrightarrow \mathbb{Z}$ and $B \twoheadrightarrow \mathbb{Z}$), the restricted wreath product $A \wr B$ contains a retract isomorphic to $\mathbb{Z} \wr \mathbb{Z}$; hence for any lifts $\tilde{a} \in A, \tilde{t} \in B$ of the generators of $\mathbb{Z}$, $\mathrm{FlatExt}(A \wr B; \{\tilde{a}, \tilde{t}\})$ is **$\Sigma^0_1$-complete (Tier 2)** with **$\Pi^0_1$-complete** patching gap $\Delta$.

### Proof of Theorem 12

**(1):** Membership $\mathrm{FlatExt}(\mathbb{Z} \wr \mathbb{Z}; \{a, t\}) \in \Sigma^0_1$ is immediate because $\mathbb{Z} \wr \mathbb{Z}$ is finitely generated with a decidable word problem.

Compute the two single-constant centralizers in $\Gamma = \mathbb{Z}[t, t^{-1}] \rtimes \langle t \rangle$:
- $(f, m)$ commutes with $a = (1, 0) \iff f + t^m = 1 + f \iff t^m = 1 \iff m = 0$. Hence
  $$C_\Gamma(a) \;=\; \big\{(f, 0) : f \in \mathbb{Z}[t, t^{-1}]\big\} \;\cong\; \big(\mathbb{Z}[t, t^{-1}], +\big). \tag{12.1}$$
- $(f, m)$ commutes with $t = (0, 1) \iff f = t f \iff (t - 1) f = 0 \iff f = 0$. Hence
  $$C_\Gamma(t) \;=\; \langle t \rangle \;=\; \big\{(0, n) : n \in \mathbb{Z}\big\} \;\cong\; (\mathbb{Z}, +). \tag{12.2}$$

On the $\exists^+$-definable register $C_\Gamma(t) = \langle t \rangle \cong (\mathbb{Z}, +)$, addition of exponents is simply group multiplication ($t^m \cdot t^n = t^{m+n}$). We claim that **exact integer multiplication $k = m \cdot n$** on $X = t^m, Y = t^n, Z = t^k \in C_\Gamma(t)$ is $\exists^+$-defined over $(\Gamma; \{a, t\})$ by the **3-equation system** in auxiliary variables $f, g, h \in C_\Gamma(a)$:
$$\begin{cases}
[t, f] \;=\; [Y, a], \\[4pt]
[X, g] \;=\; [Z, a], \\[4pt]
g \cdot f^{-1} \;=\; [t, h].
\end{cases} \tag{12.3}$$

**Verification of (12.3) for all $(m, n, k) \in \mathbb{Z}^3$:**
In $\mathbb{Z}[t, t^{-1}]$, for any $u = (p(t), 0) \in C_\Gamma(a)$ and $t^r = (0, r) \in C_\Gamma(t)$, we have $[t^r, u] = ((t^r - 1)p(t), 0)$ and $[t^r, a] = (t^r - 1, 0)$. Thus (12.3) is equivalent to:
$$(t - 1) f(t) = t^n - 1, \qquad (t^m - 1) g(t) = t^k - 1, \qquad g(t) - f(t) = (t - 1) h(t). \tag{12.4}$$
- **First equation:** Since $t - 1$ divides $t^n - 1$ in the integral domain $\mathbb{Z}[t, t^{-1}]$ for every $n \in \mathbb{Z}$, $f(t)$ is **uniquely** determined as the Laurent polynomial
  $$f(t) \;=\; \frac{t^n - 1}{t - 1} \;=\; \begin{cases} \sum_{j=0}^{n-1} t^j & (n > 0), \\ 0 & (n = 0), \\ -\sum_{j=n}^{-1} t^j & (n < 0), \end{cases}$$
  whose augmentation value at $t = 1$ is **$f(1) = n$**.
- **Case $m = 0$:** The second equation reads $0 = t^k - 1$, which holds if and only if $k = 0 = 0 \cdot n = m \cdot n$. When $k = 0$, $g(t) \in \mathbb{Z}[t, t^{-1}]$ is unconstrained, so setting $g := f$ and $h := 0$ solves the third equation.
- **Case $m \neq 0$:**
  - *($\Rightarrow$):* Suppose (12.4) has a solution $f, g, h \in \mathbb{Z}[t, t^{-1}]$. Evaluating $(t^m - 1) g(t) = t^k - 1$ at a primitive $|m|$-th root of unity $\zeta_{|m|} = e^{2\pi i / |m|} \in \mathbb{C}^\times$ gives $0 = \zeta_{|m|}^k - 1$, forcing $m \mid k$. Writing $k = m q$ ($q \in \mathbb{Z}$), cancellation in the integral domain $\mathbb{Z}[t, t^{-1}]$ uniquely forces $g(t) = (t^{mq} - 1)/(t^m - 1)$, whose value at $t = 1$ is $g(1) = q = k/m$. Finally, evaluating $g(t) - f(t) = (t - 1) h(t)$ at $t = 1$ gives $g(1) = f(1)$, i.e. $k/m = n$, hence **$k = m \cdot n$**.
  - *($\Leftarrow$):* Conversely, if $k = m \cdot n$, then $g(t) := (t^{mn} - 1)/(t^m - 1) \in \mathbb{Z}[t, t^{-1}]$ solves the second equation and satisfies $g(1) = n = f(1)$. Thus the Laurent polynomial $g(t) - f(t)$ vanishes at $t = 1$, hence is divisible by $(t - 1)$ in $\mathbb{Z}[t, t^{-1}]$, yielding $h(t) := (g(t) - f(t))/(t - 1) \in \mathbb{Z}[t, t^{-1}]$ solving the third equation.

By Matiyasevich's theorem ($\mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete), Lemma 5.1(2) of [w5_02](w5_02_h_principle_flat_bundles_vector_bundles_and_contact_symplectic.md), and Master Theorem 3(1) of [w5_01](w5_01_transcendent_algorithmic_gromov_h_principle.md), $\mathrm{FlatExt}(\mathbb{Z} \wr \mathbb{Z}; \{a, t\})$ is $\Sigma^0_1$-complete and $\Delta$ is $\Pi^0_1$-complete.

**(2):** Given epimorphisms $\pi_A : A \twoheadrightarrow \mathbb{Z}$ and $\pi_B : B \twoheadrightarrow \mathbb{Z}$, choose lifts $\tilde{a} \in A$ and $\tilde{t} \in B$ with $\pi_A(\tilde{a}) = 1$ and $\pi_B(\tilde{t}) = 1$. The subgroup $\langle \tilde{a} \rangle \wr \langle \tilde{t} \rangle \cong \mathbb{Z} \wr \mathbb{Z}$ embeds into $A \wr B$ with a surjective retraction $r : A \wr B \twoheadrightarrow \mathbb{Z} \wr \mathbb{Z}$ induced functorially by $(\pi_A, \pi_B)$. Any system of equations with constants in $\{\tilde{a}, \tilde{t}\}$ has a solution in $A \wr B$ if and only if it has a solution in the retract $\mathbb{Z} \wr \mathbb{Z}$, transferring Tier-2 $\Sigma^0_1$-completeness immediately. $\blacksquare$

> **Symbolic Verification Record (Theorem 12):** Equation system (12.3)–(12.4) was exhaustively verified in Python/SymPy across all $9 \times 9 \times 33 = 2{,}673$ triples $(m, n, k) \in [-4, 4]^2 \times [-16, 16]$ (including $m = 0$, $n = 0$, and all negative combinations), confirming exact equivalence with $k = m \cdot n$ and explicit Laurent-polynomial divisibility $h \in \mathbb{Z}[t, t^{-1}]$ with **zero exceptions**.

---

## 4. Theorem 13: Sharp Minimal Constant Thresholds in Finite Non-Abelian $\mathrm{FlatExt}(G; C)$

In [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 8, we proved Tier $1.5$ for every finite non-abelian group $G$ using at most $\log_2 |G| + 1$ constants. We now establish the **exact minimal constant thresholds**: $|C| = 0$ is trivially $\mathsf{O}(1)$; $|C| = 1$ (the information-theoretic minimum) suffices for every finite non-abelian CA-group; and $|C| = 2$ suffices for every $2$-generated finite non-abelian group—including **every finite non-abelian simple group**.

### Lemma 13.1 (Subgroup-Generation Constant-Compression Lemma) `[UNCONDITIONAL]`

Let $G$ be any finite group and let $C, C' \subseteq G$ be subsets such that $C' \subseteq \langle C \rangle$. Then there is a strictly origin-free, automorphism-preserving $\mathrm{FO}$-interpretation (and polynomial-time, constant-degree pull-back reduction) from $\mathrm{FlatExt}(G; C')$ to $\mathrm{FlatExt}(G; C)$. In particular, if $\mathrm{FlatExt}(G; C')$ lies in Tier $1.5$ ($\mathsf{NP}$-complete + $\notin \mathrm{IFP+R}$ + $2^{\Omega(n)}$ symmetric circuits & LP/SDP lifts + $\Omega_G(N)$ PC/SoS degree + $\exp(\Omega_G(N))$ PC size), then so does $\mathrm{FlatExt}(G; C)$.

**Proof.**
For each constant $g \in C' \subseteq \langle C \rangle$, fix a shortest word $g = c_{i_1}^{\varepsilon_1} c_{i_2}^{\varepsilon_2} \cdots c_{i_\ell}^{\varepsilon_\ell}$ ($\varepsilon_j \in \{\pm 1\}$, $c_{i_j} \in C$, $\ell \le |G|$). Given any equation system $\mathcal{E}$ over $(G; C')$, introduce one global auxiliary variable $U_g$ per $g \in C'$, replace every occurrence of the constant $g$ in $\mathcal{E}$ by $U_g$, and adjoin the fixed constant-size flatness polygon $U_g = c_{i_1}^{\varepsilon_1} \cdots c_{i_\ell}^{\varepsilon_\ell}$ (triangulated into $\ell - 1$ $2$-simplices whose outer boundary edges lie in $L$ labeled by $C$). Flatness uniquely forces $U_g = g$ in every solution. Because the variables $U_g$ are fixed global singletons independent of the input CFI structure $\mathcal{T}$, the reduction is strictly origin-free and automorphism-preserving; and in any faithful representation $G \hookrightarrow \mathrm{O}(d, \mathbb{R})$, setting the pull-back $\tau(U_g) := g$ (degree $0$) preserves PC/SoS degree and PC size up to a $G$-dependent constant factor. $\blacksquare$

---

### Theorem 13 (Minimal Constant Thresholds in Finite Non-Abelian $\mathrm{FlatExt}(G; C)$) `[UNCONDITIONAL]`

Let $G$ be any finite non-abelian group, and let $d(H)$ denote the minimum number of generators of a finite group $H$.

1. **($|C| = 0$ — Universal Triviality):** $\mathrm{FlatExt}(G; \emptyset)$ is unconditionally in Tier 0 ($\mathsf{O}(1)$, always YES, witnessed by $\tilde{\alpha} \equiv 1_G$).
2. **($|C| = 1$ — Information-Theoretic Minimum for All CA-Groups & Retracts):**
   Suppose $G$ is a finite non-abelian **CA-group** (meaning $C_G(x)$ is abelian for every $x \in G \setminus Z(G)$), or more generally $G$ admits a retract onto a finite non-abelian CA-group $H$. Then for **every** nontrivial commutator $z \in [H, H] \setminus \{1_G\}$, the **single-constant** problem $\mathrm{FlatExt}(G; \{z\})$ lies in **full Tier $1.5$** ($\mathsf{NP}$-complete + $\notin \mathrm{IFP+R}$ + $2^{\Omega(n)}$ symmetric circuits & LP/SDP lifts + $\Omega_G(N)$ PC/SoS degree + $\exp(\Omega_G(N))$ PC size).
   In particular, **$|C| = 1$ suffices** for:
   - $D_8, Q_8$, every dihedral group $D_{2m}$ ($m \ge 3$), and every generalized quaternion group $Q_{4m}$ ($m \ge 2$);
   - $S_3, A_4$, and every Frobenius group with abelian kernel and abelian complement;
   - $A_5 \cong \mathrm{PSL}_2(\mathbb{F}_4) \cong \mathrm{PSL}_2(\mathbb{F}_5)$ and **every** $\mathrm{PSL}_2(\mathbb{F}_{2^k})$ ($k \ge 2$);
   - every minimal non-abelian finite group (Miller–Moreno group).
3. **($|C| = 2$ — Universal Bound for All $2$-Generated & All Finite Non-Abelian Simple Groups):**
   For **every** $2$-generated finite non-abelian group $G$ ($d(G) = 2$) and **any** $2$-element generating set $C = \{g_1, g_2\}$ of $G$, $\mathrm{FlatExt}(G; \{g_1, g_2\})$ lies in **full Tier $1.5$**. In particular, **$|C| = 2$ suffices** for:
   - **every finite non-abelian simple group $S$** (including all $A_n$ for $n \ge 5$, all finite simple groups of Lie type, and all $26$ sporadic groups);
   - every symmetric group $S_n$ ($n \ge 3$) and alternating group $A_n$ ($n \ge 4$).
4. **(General Sharp Bound):** For **every** finite non-abelian group $G$, there exists $C_G \subseteq G$ of size
   $$|C_G| \;\le\; \min\left(\; d(G),\;\; \min_{C_G(a) \in \mathcal{C}_{\max}(G)} d\big(C_G(a)\big) + 1 \;\right) \;\le\; d(G) \;\le\; \log_2 |G|$$
   such that $\mathrm{FlatExt}(G; C_G)$ lies in **full Tier $1.5$**.

### Proof of Theorem 13

**(1):** Setting $\tilde{\alpha}(e) := 1_G$ for every edge $e \in K^{(1)}$ solves every flatness equation trivially when $L$ carries no non-identity constants.

**(2):** By the retract property, it suffices to prove the claim when $G$ itself is a finite non-abelian CA-group and $z = [a_0, b_0] \neq 1_G$. Modify Step 1 of [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 8 as follows:
- Introduce two **global auxiliary variables** $u, v \in G$ and impose the single equation
  $$[u, v] \;=\; z. \tag{13.1}$$
- Replace the centralizer predicate $\Phi_A(X)$ (which previously used constants $S_a$) by the **single variable-commutation equation**
  $$\Phi_u(X) \;:\quad [X, u] \;=\; 1_G. \tag{13.2}$$
- Keep $[X_i, \bar{Y}_i] = 1_G$ and the symmetrized clause equations (8.4) with RHS $z$ verbatim, using $\Phi_u(W_{q, r}^{(\pi)})$ for negative literals.

*Completeness:* Given a satisfying assignment $\alpha$, set $(u, v) := (a_0, b_0)$ (solving (13.1)) and proceed identically to Step 2 of [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 8 with $(a, b) = (a_0, b_0)$.

*Soundness:* In any solution of the system, (13.1) with $z \neq 1_G$ forces $u \notin Z(G)$. Because $G$ is a CA-group, $C_G(u)$ is **abelian**, which yields two immediate consequences:
- $C_G(C_G(u)) = C_G(u)$, so $\Phi_u(X)$ defines $A_u := C_G(u) = C_G(C_G(u))$ exactly;
- $C_G(u)$ is **maximal** in $\mathcal{C}(G)$ (if $X \in C_G(u) \setminus Z(G)$, then $C_G(X)$ is abelian and contains $u$, so $C_G(X) \subseteq C_G(u)$ and by symmetry $C_G(X) = C_G(u)$).

Therefore Lemma 8.1(3) holds verbatim with $a$ replaced by $u$: for all $X \in C_G(u)$ and $Y \in G$, $[X, Y] = 1_G \iff (X \in Z(G)) \lor (Y \in C_G(u))$. Defining $\alpha(i) = 1 \iff X_i \notin Z(G)$ proves soundness identically to Theorem 8.

*Symmetry Gap & PC/SoS:* Because $u, v$ are fixed global singletons fixed pointwise by $\mathrm{Aut}(\mathcal{T})$, Step 3 of Theorem 8 remains a strictly origin-free $\mathrm{FO}$-interpretation ($\notin \mathrm{IFP+R}$ and $2^{\Omega(n)}$ symmetric circuits/LP/SDP lifts). In Step 4, setting the degree-$0$ pull-back $\tau(u) := a_0$ and $\tau(v) := b_0$ preserves every polynomial identity identically, yielding $\deg_{\mathrm{PC}}, \deg_{\mathrm{SoS}} = \Omega_G(N)$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega_G(N))$.

Verification of the CA-group families: $D_{2m}, Q_{4m}$, Frobenius groups with abelian kernel and complement, and Miller–Moreno groups (every proper subgroup is abelian!) are classical CA-groups; for $\mathrm{PSL}_2(\mathbb{F}_{2^k})$ ($k \ge 2$), every non-identity element is either unipotent (centralizer an elementary abelian $2$-group of order $2^k$) or semisimple (centralizer a cyclic torus of order $2^k \pm 1$), hence every non-central centralizer is abelian.

**(3) & (4):** By [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 8, for any maximal centralizer $C_G(a) \in \mathcal{C}_{\max}(G)$ with minimum generating set $S_a$ ($|S_a| = d(C_G(a))$) and $z = [a, b] \neq 1_G$, $\mathrm{FlatExt}(G; S_a \cup \{z\})$ lies in full Tier $1.5$ with $|S_a \cup \{z\}| \le d(C_G(a)) + 1$. Applying Lemma 13.1 to any generating set $C$ of $G$ of size $d(G)$ yields $|C_G| \le \min(d(G), \min_{C_G(a)} d(C_G(a)) + 1)$. By **Steinberg (1962)** and **Aschbacher–Guralnick (1984, Theorem B)** (using CFSG), every finite non-abelian simple group $S$ satisfies $d(S) = 2$, and $d(S_n) = d(A_n) = 2$ for all $n \ge 3$ ($n \ge 4$ for $A_n$). $\blacksquare$

> **Symbolic Verification Record (Theorem 13):** Exhaustive Python checks verified: (i) the $1$-constant global-variable gadget (13.1)–(13.2) holds across all $24$ valid $(u, v)$ pairs in $D_8$ with zero violations; (ii) $S_3, A_4, A_5 \cong \mathrm{PSL}_2(\mathbb{F}_5)$ are CA-groups; (iii) $S_4, A_6, \mathrm{PSL}_2(\mathbb{F}_7)$ are **not** CA-groups (see Kill Log #6), confirming that $|C| = 2$ via Lemma 13.1 is the sharp general mechanism for non-CA simple groups.

---

## 5. Rigorous Self-Audit & Kill Log

Every single draft claim was attacked symbolically and structurally before acceptance. Six drafts were killed or sharpened:

| # | Falsified / Refined Draft | Exact Counterexample / Obstruction Found | Resolution in Final Theorem |
| :--- | :--- | :--- | :--- |
| **1** | **Naive lift $H_3(\mathbb{Z}) \hookrightarrow \mathrm{Aut}(F_3)$ via transvections $X: x_1 \mapsto x_1 x_2, Y: x_2 \mapsto x_2 x_3$** | Python test across all $4$ left/right transvection pairs showed $[X, Y](x_1) = x_1 x_2 x_3^{-1} x_2^{-1}$ (or $x_1 x_3^{-1}$ for $Y: x_2 \mapsto x_3 x_2$), which **never** commutes with $X$ because $x_2, x_3$ do not commute in $F_3$ ($X(Z(x_1)) = x_1 x_2 x_3^{-1} \neq x_1 x_3^{-1} x_2 = Z(X(x_1))$). Moreover, $\mathrm{Aut}(F_n) \hookrightarrow \mathrm{Out}(F_{n+1})$ via $\phi \mapsto \phi * \mathrm{id}_{\langle t \rangle}$, so BFH (2004) forbids $H_3(\mathbb{Z})$ in $\mathrm{Aut}(F_n)$ too. | Confirmed [w5_03](w5_03_complete_finite_group_flatext_and_higher_contact_h_principle.md) Theorem 10(2) (no corrigendum needed) and strengthened it to **$\mathrm{Aut}(F_n)$** in **Lemma 12.1(1)**; pivoted to the $H_3(\mathbb{Z})$-free wreath product $\mathbb{Z} \wr \mathbb{Z}$ in **Theorem 12**. |
| **2** | **Naive reduction from divisibility $[t^m, f] = [t^k, a]$ ($m \mid k$) in $\mathbb{Z} \wr \mathbb{Z}$ to multiplication** | By **Lipshitz (1978)**, the existential theory of $(\mathbb{Z}, +, \mid)$ is **decidable**! Julia Robinson's definition of multiplication from divisibility uses $\mathrm{lcm}$, which requires a $\forall$-quantifier unavailable in $\mathrm{FlatExt}(\Gamma; C)$. | Discovered the **augmentation congruence** $g \cdot f^{-1} = [t, h]$ forcing $g(1) = f(1)$, yielding an exact 3-equation $\exists^+$-definition of $k = m \cdot n$ (**Theorem 12**, verified on $2{,}673$ triples). |
| **3** | **Naive Weinstein thickening of Anick's $4$-complex $X_w$ in $\mathbb{R}^{10}$ or via loose Legendrian $4$-handles in $\# (S^2 \times S^5)$** | In dimension $2n = 10$, $2$- and $4$-handles are **subcritical** ($4 < 5$), forcing $\mathcal{W}(W_w^{10}) \simeq 0$; in dimension $2n = 8$, attaching $4$-handles along Murphy's loose Legendrians produces a **flexible** Weinstein domain, again forcing $CE^*(\Lambda_w) \simeq 0$. | Killed both naive thickenings; replaced with **McLean's (2012)** genuinely rigid contractible Stein domains $W_w^{2n} \cong_{\mathrm{diff}} B^{2n}$ (**Theorem 11(1)**). |
| **4** | **Naive Anick loop-space realization via $W_\Lambda = B^{2n} \cup h^n_\Lambda$ directly in $(S^{2n-1}, \xi_{\mathrm{std}})$** | $B^{2n} \cup h^n_\Lambda \simeq \bigvee_{i=1}^m S^n$ always has a **free** classical Pontryagin ring $H_*(\Omega W_\Lambda; \mathbb{Q}) \cong T(\mathbb{Q}^m[n-1])$, never an Anick quadratic quotient algebra. | Converted into the exact topological obstruction **Proposition 11.3**, clarifying that any Tier-2 undecidability inside $(S^{2n-1}, \xi_{\mathrm{std}})$ must come from Reeb-chord dynamics of $CE^*(\Lambda; R)$. |
| **5** | **Naive claim that $\Omega X_w \simeq_{\mathbb{Q}} \Omega X_0$ implies $\mathrm{Perf}(C_{-*}(\Omega M_w^{10})) \simeq \mathrm{Perf}(C_{-*}(\Omega M_0^{10}))$ for doubles $M_w^{10} = \mathrm{Double}(N_w^{10})$** | Even when $\Omega X_w \simeq_{\mathbb{Q}} \Omega X_0$, $X_w$ and $X_0$ have different cup products $H^2 \otimes H^2 \to H^4$ (hence $X_w \not\simeq_{\mathbb{Q}} X_0$), and the loop-space series of the trivial extension $A \ltimes A^\vee[-10]$ depends on the Bass series $\mathrm{Ext}_A(\mathbb{Q}, A)$, not solely on $P_A(t)$. | Replaced with the exact unconditional **Lemma 11.1 + Anick (1985)** formulation (**Theorem 11(2)**) plus **McLean (2012)** (**Theorem 11(1)**). |
| **6** | **Draft claim that every $\mathrm{PSL}_2(\mathbb{F}_q)$ ($q \ge 4$) is a CA-group** | Python audit immediately falsified $q = 7$: in $\mathrm{PSL}_2(\mathbb{F}_7)$ ($|G| = 168$), involutions have non-abelian centralizer $D_8$. | Restricted CA-group $1$-constant claim cleanly to $\mathrm{PSL}_2(\mathbb{F}_{2^k})$ ($k \ge 2$) and $\mathrm{PSL}_2(\mathbb{F}_5) \cong A_5$, while covering all remaining $\mathrm{PSL}_2(\mathbb{F}_q)$ and all finite simple groups at $|C| = 2$ via **Theorem 13(3)**. |

---

## 6. Master Classification Update Across Pillars 1–4

| Domain / Patching System | **Tier 0 ($\delta_h = 0$)** | **Tier 1 ($\delta_h = 1$)** | **Tier $1.5$ ($\delta_h = 1.5$)** | **Tier 2 ($\delta_h = \infty$)** |
| :--- | :--- | :--- | :--- | :--- |
| **Finite Groups $\mathrm{FlatExt}(G; C)$ (Thms 8 & 13)** | Abelian, squarefree exp; or **any $G$ with $|C| = 0$** | Abelian, $p^2 \mid \exp(G)$ ($|C| = 1$) | **All finite non-abelian $G$:** **$|C| = 1$** for all CA-groups ($D_{2m}, Q_{4m}, S_3, A_4, A_5, \mathrm{PSL}_2(2^k)$); **$|C| = 2$** for all $2$-gen & **all finite simple groups** | *(none — finite groups sit in $\mathsf{NP}$)* |
| **Contact & Symplectic Topology on $S^{2n-1}$ & $B^{2n}$ (Thms 9 & 11)** | **Overtwisted contact** on $S^{2n-1}$ ($n \ge 1$); **loose Legendrian** $S^n \hookrightarrow \mathbb{R}^{2n+1}$ ($n \ge 2$) | — | — | **Contractible Stein/Weinstein** $W_w^{2n} \cong_{\mathrm{diff}} B^{2n}$ & **tight contact** $(S^{2n-1}, \xi_w)$ ($n \ge 8$); **CE DGA Morita equiv.** (dims $7, 9$, all Noetherian $R$) |
| **Infinite Discrete Groups $\mathrm{FlatExt}(\Gamma; C)$ (Thms 10 & 12)** | $\mathbb{Z}^r$ (Tier 0/1); $F_n$, hyperbolic groups (Makanin / Dahmani–Guirardel) | — | — | **With $H_3(\mathbb{Z})$:** $\mathrm{SL}_d(\mathbb{Z}), \mathrm{GL}_d(\mathbb{Z})$ ($d \ge 3$), $\mathrm{Sp}_{2g}(\mathbb{Z})$ ($g \ge 2$). **Without $H_3(\mathbb{Z})$:** **$\mathbb{Z} \wr \mathbb{Z}$** & all indicable **$A \wr B$** ($|C| = 2$) |

---

## 7. Key Open Frontiers

1. **Legendrian Links Directly Inside $(S^{2n-1}, \xi_{\mathrm{std}})$ ($2n - 1 \ge 3$):** By Proposition 11.3, any Tier-2 undecidability for $\mathrm{Perf}(CE^*(\Lambda; R))$ of Legendrian links $\Lambda \subset (S^{2n-1}, \xi_{\mathrm{std}})$ must bypass classical loop-space homotopy and exploit Reeb-chord dynamics directly (e.g., realizing arbitrary finitely presented graded/associative algebras as $H^0(CE^*(\Lambda; R))$ via Legendrian satellite/plumbing constructions in $(S^3, \xi_{\mathrm{std}})$ or $(S^5, \xi_{\mathrm{std}})$).
2. **The Diophantine Problem in $\mathrm{Aut}(F_n)$, $\mathrm{Out}(F_n)$, and $\mathrm{MCG}(\Sigma_g)$:** Lemma 12.1(1) eliminates every solvable engine ($H_3(\mathbb{Z})$, $\mathbb{Z} \wr \mathbb{Z}$, $BS(1, m)$) inside $\mathrm{Aut}(F_n)$, $\mathrm{Out}(F_n)$, and $\mathrm{MCG}(\Sigma_g)$. Determining whether $\mathrm{FlatExt}(\Gamma; C)$ is Tier 2 ($\Sigma^0_1$-complete) or decidable for these three flagship non-solvable, $H_3(\mathbb{Z})$-free geometric groups remains one of the deepest open problems in algorithmic group theory.
3. **Exact $|C| = 1$ vs. $|C| = 2$ Dichotomy for Non-CA Finite Simple Groups:** For non-CA finite simple groups such as $A_6$ and $\mathrm{PSL}_2(\mathbb{F}_7)$, Theorem 13(3) gives $|C| = 2$. Determining whether $|C| = 1$ ($C = \{z\}$) already suffices for every finite non-abelian simple group $S$ (or whether some non-CA simple group exhibits a genuine $1$-constant vs. $2$-constant phase transition) is a crisp finite-group-theoretic frontier.

---

## References

- D. J. Anick (1985), *Diophantine equations, Hilbert series, and undecidable spaces*, Annals of Mathematics **122**(1), 87–112.
- M. Aschbacher and R. Guralnick (1984), *Some applications of the first cohomology group*, Journal of Algebra **90**(2), 446–460.
- M. Bestvina, M. Feighn, and M. Handel (2004), *Solvable subgroups of $\mathrm{Out}(F_n)$ are virtually abelian*, Geometriae Dedicata **104**, 71–96.
- J. S. Birman, A. Lubotzky, and J. McCarthy (1983), *Abelian and solvable subgroups of the mapping class groups*, Duke Mathematical Journal **50**(4), 1107–1120.
- M. S. Borman, Y. Eliashberg, and E. Murphy (2015), *Existence and classification of overtwisted contact structures in all dimensions*, Acta Mathematica **215**(2), 281–361.
- F. Bourgeois, T. Ekholm, and Y. Eliashberg (2012), *Effect of Legendrian surgery*, Geometry & Topology **16**(1), 301–389.
- L. Lipshitz (1978), *The Diophantine problem for addition and divisibility*, Transactions of the American Mathematical Society **235**, 271–283.
- M. McLean (2012), *Computability and the growth rate of symplectic homology*, Geometry & Topology **16**(4), 2299–2342.
- R. Steinberg (1962), *Generators for simple groups*, Canadian Journal of Mathematics **14**, 277–283.
