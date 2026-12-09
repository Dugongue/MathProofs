# Shifted Quantum Affine Super-RTT Systems, Graded Terminal Bialgebras, and Overgroup Root-Extraction Witnesses in the Manin Hierarchy

**Status.** Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints (`arXiv:2612.13601`, `arXiv:2612.13228`, `arXiv:2612.12724`) and house facts.

---

## Summary of Main Results

This package establishes unconditional crossover theorems connecting three December 2026 arXiv preprints in representation theory, bialgebra theory, and finite group theory with the Manin project's bilinear/quadratic matrix-equation ($\mathrm{BLIN}$) hierarchy, $\mathbb{N}$-graded Pell–Chebyshev Diophantine walls, and finite-group equation complexity:

| Result | Cited Preprint(s) | Core Statement | Status / Hypotheses |
|---|---|---|---|
| **Theorem 1A** (Mode-Level $\mathrm{BLIN}$ Equivalence & $\mathbb{Z}/2$-Parity Invariance for Finite-Truncation RTT Systems) | `arXiv:2612.13601` (Leung–Tsymbaliuk) | For the trigonometric Perk–Schultz super $R$-matrix $R(u,v) = u R_+ - v R_-$ of type $A$ on $k^{m|n}$ ($N = m+n \ge 2$), the degree-$d$ truncated RTT equation $R(u,v) T_1(u) T_2(v) = T_2(v) T_1(u) R(u,v)$ expands into at most $N^4((d+2)^2 - 2)$ homogeneous bilinear equations in $N^2(d+1)$ variables. Conversely, a single $2 \times 2$ degree-$1$ diagonal RTT equation $T(u) = \operatorname{diag}(x + z u^{-1}, 1 + y u^{-1}, 0, \dots, 0)$ is equivalent to the multiplication gate $z = xy$ over every commutative ring $B$ with $q, q - q^{-1} \in B^\times$, **independently of the $\mathbb{Z}/2$-parity** $p : \{1,\dots,N\} \to \mathbb{Z}/2$. Hence affine-constrained finite-truncation RTT solvability over $B$ is polynomial-time many-one equivalent to $\mathrm{H10}(B)$ and $\mathrm{BLIN}(B)$, strictly invariant under super-grading. | Unconditional |
| **Theorem 1B** (Ring-Retraction Transfer & Universal Char-$0$ $\mathrm{H10}$ Undecidability for RTT Superalgebras) | `arXiv:2612.13601` + Bhargava–Burungale (`2611.16130`, `2612.08971`) | Every unital ring retraction $B \xrightarrow{\iota} A \xrightarrow{\pi} B$ ($\pi \circ \iota = \mathrm{id}_B$) induces $\mathrm{H10}(B) \le_m \mathrm{H10}(A)$ with zero auxiliary commutation equations. Via the scalar-series retraction $T^\pm(u) \mapsto f^\pm(u) I_N$, for every $(m,n)$ with $m+n \ge 1$, every $\mathbb{Z}/2$-parity $p$, and every characteristic-$0$ field $K$ (including $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$), both the degree-$d$ universal RTT superalgebra $\mathcal{A}_{m|n}(R, d)$ and the unshifted (or uniformly shifted $\mu = (s,\dots,s)$) quantum affine superalgebra $U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$ (`arXiv:2612.13601`) satisfy $\mathrm{H10}(K[t]) \le_m \mathrm{H10}(\cdot)$ and therefore have **undecidable** $\mathrm{H10}$ over every characteristic-$0$ field $K$ ($\Sigma^0_1$-complete over computable char-$0$ fields such as $\mathbb{Q}(q)$). For arbitrary antidominant shifts $\mu$, the shifted Drinfeld–Jimbo coproduct $\Delta_{\mu, 0}$ (`arXiv:2612.13601`) induces a central spectral deformation $U_\mu^{\mathrm{rtt}} \to U_\mu^{\mathrm{rtt}}[a_1]$, and any $1$-dimensional representation $\varepsilon_\mu : U_\mu^{\mathrm{rtt}} \to K$ yields $\mathrm{H10}(K) \le_m \mathrm{H10}(U_\mu^{\mathrm{rtt}})$ ($\Sigma^0_1$-complete over $\mathbb{Q}$ and all totally real number fields). | Unconditional modulo `arXiv:2612.13601` and house facts |
| **Theorem 2A** (Terminal-Object Functoriality & Automatic Diophantine Retractions) | `arXiv:2612.13228` (Foissy) | In any category $\mathcal{C}$ of graded $R$-bialgebras (or graded double bialgebras) with a terminal object $T$, the unique morphism $\phi_B : B \to T$ yields $\operatorname{Th}^+_\exists(B; R) \subseteq \operatorname{Th}^+_\exists(T; R)$ for all $B \in \mathcal{C}$, and any morphism $\iota : T \to B$ in $\mathcal{C}$ automatically satisfies $\phi_B \circ \iota = \mathrm{id}_T$, forcing $\mathrm{H10}(T) \le_m \mathrm{H10}(B)$. Moreover, for any $\mathbb{N}$-graded (possibly non-connected, possibly noncommutative) $R$-algebra $A$ with a character $\chi : A \to R$ such that $1 \in \chi(A_1)$, the grading-character twist $\Psi_\chi(a) = \chi(a) x^{\deg(a)}$ defines a unital graded retraction $R[x] \hookrightarrow A \twoheadrightarrow R[x]$, hence $\mathrm{H10}(R[x]) \le_m \mathrm{H10}(A)$. | Unconditional |
| **Theorem 2B** (Exact $\mathrm{H10}$ Complexity of Foissy's Two Graded Terminal Bialgebras & Non-Connected Persistence) | `arXiv:2612.13228` + Pell–Chebyshev ignition | Both of Foissy's graded terminal bialgebras (`arXiv:2612.13228`) — the terminal non-connected graded bialgebra $\mathcal{B}_{\mathrm{term}}$ and the terminal graded double bialgebra $\mathcal{D}_{\mathrm{term}}$ — receive the canonical graded double-bialgebra $(R[x], \Delta, \delta)$ ($\deg(x)=1$, $\Delta(x)=x\otimes 1+1\otimes x$, $\delta(x)=x\otimes x$, $\epsilon_\delta(x)=1$) as a retract via $\Psi_\chi$. Consequently, $\mathrm{H10}(\mathcal{B}_{\mathrm{term}})$ and $\mathrm{H10}(\mathcal{D}_{\mathrm{term}})$ are **$\Sigma^0_1$-complete** over $\mathbb{Z}$ and **undecidable over every characteristic-$0$ field $k$** (including $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$), demonstrating that non-connectedness ($T_0 \supsetneq k$) never breaks the $\mathbb{N}$-graded Diophantine wall as long as $\chi(T_1) \neq 0$. The same retraction transfers to every graded double bialgebra $H$ with $\epsilon_\delta(H_1) \neq 0$ (including Foissy's contraction–deletion graph double bialgebra with Bergman colorations). | Unconditional modulo `arXiv:2612.13228` |
| **Theorem 3A** (Sharp Overgroup Root-Extraction Witness Dichotomy: Central/Abelian vs. Alternating Groups) | `arXiv:2612.12724` (Galt) | Define $\mu_k(G, g) = \min\{|H| : G \le H,\; \exists x \in H,\; x^k = g\}$ and $\mu_k(G) = \max_{g \in G} \mu_k(G, g)$. Universally, $\mu_k(G) \le k |G|^k$ via the diagonal embedding $G \hookrightarrow G \wr C_k$. For every central element $g \in Z(G)$ (hence for every finite abelian group $G$), $\mu_k(G, g) \le k |G|$ (sharp on cyclic $p$-groups), giving additive witness bit-length overhead $\log_2 k$. By contrast, Galt (`arXiv:2612.12724`) proves $\mu_2(A_n) = 2 |A_n|^2$ for all $n \ge 251$ and $\mu_k(A_m) = k |A_m|^k$ for every fixed $k \ge 2$ and all sufficiently large $m \ge m_0(k)$, forcing the maximum possible multiplicative blowup factor $k$ in bit-length. | Unconditional modulo `arXiv:2612.12724` |
| **Theorem 3B** (Abelian-Factor Obstruction, Simultaneous Root Towers, & Equation-Frontier Comparison) | `arXiv:2612.12724` + Goldmann–Russell (2002) | For any direct product $G = A \times B$ with $A$ abelian, the fiber product $H_1 \times_{C_k} H_2$ yields $\mu_k(A \times B) \le k |A| |B|^k = k |G|^k / |A|^{k-1}$; hence **no** finite group with a nontrivial abelian direct factor attains the maximal bound $k |G|^k$ for any $k \ge 2$. For $r$ simultaneous power equations $\{x_j^{k_j} = g_j\}_{j=1}^r$, abelian groups require an overgroup of order at most $(\prod_{j=1}^r k_j) |G|$, whereas iterated wreath products bound general finite groups by $(\prod_{j=1}^r k_j^{\prod_{i=j+1}^r k_i}) |G|^{\prod_{j=1}^r k_j}$. Contrasting with fixed-group $\mathsf{POW}(G) \in \mathrm{P}$ and Goldmann–Russell's $\mathrm{P}$ vs. $\mathrm{NP}$-complete dichotomy for $\mathsf{EQN}(G)$ shows that overgroup root-extraction witness size exhibits an exponential-in-$k$ blowup already for a single $1$-variable power equation. | Unconditional modulo `arXiv:2612.12724` |

---

## 1. Pillar I: Shifted Quantum Affine Super-RTT Systems and the Bilinear ($\mathrm{BLIN}$) Hierarchy

### 1.1 Cited Results from `arXiv:2612.13601`

In `arXiv:2612.13601` (*"RTT approach to shifted quantum affine algebras in super type A"*), Kwing Lam Leung and Alexander Tsymbaliuk prove:

- **(LT-1)** *(RTT Realization in Super Type A)* Every antidominantly shifted quantum affine superalgebra of type $A$ admits an RTT realization (generalizing and confirming the non-super conjecture of Frassek–Pestun–Tsymbaliuk, `arXiv:2001.04929`).
- **(LT-2)** *(Shifted Drinfeld–Jimbo Coproducts)* These shifted quantum affine superalgebras admit shifted versions of the Drinfeld–Jimbo coproduct $\Delta_{\mu_1, \mu_2} : U_{\mu_1 + \mu_2}^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}) \to U_{\mu_1}^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}) \widehat{\otimes} U_{\mu_2}^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$, generalizing the non-super construction of Finkelberg–Tsymbaliuk (`arXiv:1708.01795`).

### 1.2 Setup: Super Type $A$ Perk–Schultz $R$-Matrix and Finite-Truncation RTT Systems

Fix integers $m, n \ge 0$ with $N := m + n \ge 1$ and a $\mathbb{Z}/2$-parity function $p : \{1, \dots, N\} \to \mathbb{Z}/2 = \{0, 1\}$ with $|\{i : p(i) = 0\}| = m$ and $|\{i : p(i) = 1\}| = n$. Let $B$ be a commutative unital ring equipped with an invertible parameter $q \in B^\times$, and let $B^{m|n}$ be the free $\mathbb{Z}/2$-graded $B$-module with homogeneous basis $\{e_1, \dots, e_N\}$, $|e_i| = p(i)$. In the $\mathbb{Z}/2$-graded tensor product $\operatorname{End}_B(B^{m|n}) \otimes_B \operatorname{End}_B(B^{m|n})$, multiplication obeys the Koszul sign rule $(A \otimes C)(D \otimes F) = (-1)^{|C||D|} (AD \otimes CF)$, with $|E_{ij}| = p(i) + p(j) \pmod 2$.

The trigonometric Perk–Schultz super $R$-matrix of type $A$ is linear in the pair of spectral parameters $(u, v)$:
$$R(u, v) = u R_+ - v R_- \in \operatorname{End}_B(B^{m|n} \otimes B^{m|n})[u, v],$$
where
$$R_+ = \sum_{i=1}^N q^{1 - 2p(i)} E_{ii} \otimes E_{ii} + \sum_{i \neq j} E_{ii} \otimes E_{jj} + (q - q^{-1}) \sum_{i < j} (-1)^{p(i)p(j)} E_{ij} \otimes E_{ji},$$
$$R_- = \sum_{i=1}^N q^{2p(i) - 1} E_{ii} \otimes E_{ii} + \sum_{i \neq j} E_{ii} \otimes E_{jj} - (q - q^{-1}) \sum_{i > j} (-1)^{p(i)p(j)} E_{ij} \otimes E_{ji}.$$
(For $m = N, n = 0$, $p \equiv 0$ recovers the standard non-super Jimbo trigonometric $R$-matrix of $\widehat{\mathfrak{gl}}_N$.)

For an integer truncation degree $d \ge 0$, consider a degree-$d$ spectral matrix $T(u) = \sum_{r=0}^d T^{(r)} u^{-r}$ with $T^{(r)} = (t_{ij}^{(r)})_{1 \le i,j \le N}$ over a $\mathbb{Z}/2$-graded associative $B$-algebra $A$ (or over $B$ itself, concentrated in even parity $\bar{0}$). The **finite-truncation RTT equation** is
$$R(u, v)\, T_1(u)\, T_2(v) = T_2(v)\, T_1(u)\, R(u, v)$$
in $\operatorname{End}_B(B^{m|n} \otimes B^{m|n}) \otimes_B A[u, v, u^{-1}, v^{-1}]$, where $T_1(u) = \sum_{i,j} E_{ij} \otimes I \otimes t_{ij}(u)$ and $T_2(v) = \sum_{k,l} (-1)^{(p(k)+p(l))|I|} I \otimes E_{kl} \otimes t_{kl}(v) = \sum_{k,l} I \otimes E_{kl} \otimes t_{kl}(v)$ (with super-tensor product signs absorbed into the product $T_1(u) T_2(v)$).

Define the **Affine-Constrained Finite-Truncation RTT Solvability Problem** $\mathsf{RTT}_{m|n, p}(B)$:
- *Input*: An integer $d \ge 1$ (in unary) and a finite system of $B$-affine linear equations $\sum_{r,i,j} \alpha_{s;r,i,j} t_{ij}^{(r)} = \beta_s$ ($\alpha_{s;r,i,j}, \beta_s \in B$) on the entries of a degree-$d$ spectral matrix $T(u) = \sum_{r=0}^d T^{(r)} u^{-r} \in M_N(B)[u^{-1}]$ (with $B$ in even parity).
- *Question*: Does there exist $T(u) \in M_N(B)[u^{-1}]$ satisfying both the affine constraints and the super RTT relation $R(u,v) T_1(u) T_2(v) = T_2(v) T_1(u) R(u,v)$?

(Similarly, for multi-block instances, one may take a single $M$-fold system of degree-$1$ RTT equations on $2 \times 2$ sub-blocks linked by affine equations; we show below that a single $N \times N$ degree-$d$ matrix or decoupled $2 \times 2$ blocks already capture all of $\mathrm{H10}(B)$.)

---

### 1.3 Theorem 1A (Mode-Level $\mathrm{BLIN}$ Equivalence and $\mathbb{Z}/2$-Parity Invariance)

**Theorem 1A.** *Let $B$ be a commutative unital ring with $q, q - q^{-1} \in B^\times$, let $N = m + n \ge 2$, and let $p : \{1, \dots, N\} \to \mathbb{Z}/2$ be any parity function.*
1. *(Exact Mode-Level Homogeneous $\mathrm{BLIN}$ Expansion)* *For every $d \ge 0$, a degree-$d$ spectral matrix $T(u) = \sum_{r=0}^d T^{(r)} u^{-r}$ satisfies $R(u,v) T_1(u) T_2(v) = T_2(v) T_1(u) R(u,v)$ if and only if the mode matrices $T^{(0)}, \dots, T^{(d)}$ satisfy the homogeneous quadratic (bilinear) system*
   $$R_+ T_1^{(a)} T_2^{(b)} - T_2^{(b)} T_1^{(a)} R_+ = R_- T_1^{(a-1)} T_2^{(b+1)} - T_2^{(b+1)} T_1^{(a-1)} R_- \qquad (0 \le a \le d+1,\; -1 \le b \le d),$$
   *where $T^{(r)} := 0$ for $r \notin \{0, \dots, d\}$. This consists of at most $N^4 ((d+2)^2 - 2)$ homogeneous degree-$2$ equations in the $N^2(d+1)$ entry variables $t_{ij}^{(r)}$.*
2. *(Diagonal Multiplication-Gate Lemma)* *For any $x, y, z \in B$, the degree-$1$ diagonal spectral matrix*
   $$T(u) = \operatorname{diag}\bigl(x + z u^{-1},\; 1 + y u^{-1},\; 0, \dots, 0\bigr) \in M_N(B)[u^{-1}]$$
   *satisfies the super Perk–Schultz RTT equation $R(u,v) T_1(u) T_2(v) = T_2(v) T_1(u) R(u,v)$ if and only if*
   $$z = x y,$$
   *independently of the $\mathbb{Z}/2$-parity $p$.*
3. *(Polynomial-Time $\mathrm{BLIN}$ / $\mathrm{H10}$ Equivalence & Parity Invariance)* *Consequently, over every commutative ring $B$ with $q, q - q^{-1} \in B^\times$, affine-constrained systems of degree-$1$ RTT equations of size $N \times N$ (with any parity $p$) are polynomial-time many-one equivalent to both $\mathrm{H10}(B)$ and the Manin homogeneous bilinear matrix-equation problem $\mathrm{BLIN}(B)$. In particular, the Diophantine complexity of the RTT wall is strictly invariant under the $\mathbb{Z}/2$-grading $(m|n)$.*

**Proof.**

*(1)* Substituting $R(u,v) = u R_+ - v R_-$ and $T(u) = \sum_{a=0}^d T^{(a)} u^{-a}$ into $R(u,v) T_1(u) T_2(v) - T_2(v) T_1(u) R(u,v)$ gives
$$\sum_{a=0}^d \sum_{b=0}^d u^{1-a} v^{-b} \bigl(R_+ T_1^{(a)} T_2^{(b)} - T_2^{(b)} T_1^{(a)} R_+\bigr) - \sum_{a'=0}^d \sum_{b'=0}^d u^{-a'} v^{1-b'} \bigl(R_- T_1^{(a')} T_2^{(b')} - T_2^{(b')} T_1^{(a')} R_-\bigr).$$
Re-indexing the second sum by $a = a' + 1$ and $b = b' - 1$ (so $-a' = 1-a$ and $1-b' = -b$), the coefficient of $u^{1-a} v^{-b}$ ($0 \le a \le d+1$, $-1 \le b \le d$) is precisely
$$\bigl(R_+ T_1^{(a)} T_2^{(b)} - T_2^{(b)} T_1^{(a)} R_+\bigr) - \bigl(R_- T_1^{(a-1)} T_2^{(b+1)} - T_2^{(b+1)} T_1^{(a-1)} R_-\bigr),$$
with the convention $T^{(r)} = 0$ for $r < 0$ or $r > d$. For $(a, b) = (0, -1)$ and $(a, b) = (d+1, d)$ both terms vanish identically, leaving $(d+2)^2 - 2$ matrix equations of size $N^2 \times N^2$, each entry of which is a homogeneous degree-$2$ polynomial (a $B$-linear combination of products $t_{ij}^{(r)} t_{kl}^{(s)}$) in the $N^2(d+1)$ variables.

*(2)* Let $T(u) = \operatorname{diag}(d_1(u), d_2(u), 0, \dots, 0)$ with $d_1(u) = x + z u^{-1}$, $d_2(u) = 1 + y u^{-1}$, and $d_i(u) = 0$ for $i \ge 3$. Since $B$ is commutative and concentrated in even parity, $T_1(u) T_2(v) = T_2(v) T_1(u) = \operatorname{diag}\bigl(d_i(u) d_j(v)\bigr)_{1 \le i,j \le N}$.

The operator $R(u, v)$ preserves the direct-sum decomposition of $B^{m|n} \otimes B^{m|n}$ into the $1$-dimensional subspaces $B(e_i \otimes e_i)$ ($1 \le i \le N$) and the $2$-dimensional subspaces $V_{ij} = B(e_i \otimes e_j) \oplus B(e_j \otimes e_i)$ ($1 \le i < j \le N$):
- On each $B(e_i \otimes e_i)$, $R(u,v)$ acts as a scalar, so it commutes identically with $T_1(u) T_2(v)$.
- On each $V_{ij}$ with $j \ge 3$, $d_j(u) = 0$ forces $d_i(u) d_j(v) = d_j(u) d_i(v) = 0$, so $T_1(u) T_2(v)|_{V_{ij}} = 0$, which commutes identically with $R(u,v)|_{V_{ij}}$.
- On $V_{12} = B(e_1 \otimes e_2) \oplus B(e_2 \otimes e_1)$, in the ordered basis $(e_1 \otimes e_2, e_2 \otimes e_1)$, we have
  $$R(u,v)\big|_{V_{12}} = \begin{pmatrix} u - v & \gamma u \\ \gamma v & u - v \end{pmatrix}, \qquad T_1(u) T_2(v)\big|_{V_{12}} = \begin{pmatrix} d_1(u) d_2(v) & 0 \\ 0 & d_2(u) d_1(v) \end{pmatrix},$$
  where $\gamma := (q - q^{-1})(-1)^{p(1)p(2)} \in B^\times$ (for every parity pair $(p(1), p(2)) \in (\mathbb{Z}/2)^2$). Direct matrix multiplication yields
  $$\bigl[R(u,v),\, T_1(u) T_2(v)\bigr]\big|_{V_{12}} = \begin{pmatrix} 0 & \gamma u \bigl(d_2(u) d_1(v) - d_1(u) d_2(v)\bigr) \\ \gamma v \bigl(d_1(u) d_2(v) - d_2(u) d_1(v)\bigr) & 0 \end{pmatrix}.$$
  Computing the difference gives
  $$d_1(u) d_2(v) - d_2(u) d_1(v) = (x + z u^{-1})(1 + y v^{-1}) - (1 + y u^{-1})(x + z v^{-1}) = (z - xy)(u^{-1} - v^{-1}).$$
  Because $\gamma \in B^\times$, the commutator vanishes identically in $M_2(B[u, v, u^{-1}, v^{-1}])$ if and only if $z - xy = 0$, i.e., $z = xy$.

*(3)* By part (1), any affine-constrained finite-truncation RTT system over $B$ translates in polynomial time into a system of homogeneous bilinear equations plus affine linear constraints over $B$ (hence reduces to $\mathrm{BLIN}(B)$ and $\mathrm{H10}(B)$). Conversely, given any polynomial system $f_1(\mathbf{w}) = \cdots = f_\ell(\mathbf{w}) = 0$ over $B$, introducing auxiliary variables for each multiplication gate reduces the system in polynomial time to a conjunction of affine linear equations and quadratic multiplication gates $z_s = x_s y_s$ ($1 \le s \le M$). By part (2), each gate $z_s = x_s y_s$ is encoded by a single $N \times N$ degree-$1$ diagonal RTT equation $T_{[s]}(u) = \operatorname{diag}(x_s + z_s u^{-1}, 1 + y_s u^{-1}, 0, \dots, 0)$ (with affine constraints setting all other entries to $0$ and $t_{22}^{(0)} = 1$, plus the original affine linear equations linking the variables across blocks). The construction is uniform across all parities $p : \{1,\dots,N\} \to \mathbb{Z}/2$. $\square$

---

### 1.4 Theorem 1B (Ring-Retraction Transfer and Universal Char-$0$ $\mathrm{H10}$ Undecidability for RTT Superalgebras)

We first record a completely general, equation-free Diophantine transfer principle for ring retractions.

**Lemma 1.1 (Ring-Retraction $\mathrm{H10}$ Lemma).** *Let $A$ and $B$ be associative unital rings, and let $\iota : B \hookrightarrow A$ and $\pi : A \to B$ be unital ring homomorphisms such that $\pi \circ \iota = \mathrm{id}_B$. Fix any subring $B_0 \subseteq B$ of coefficients (identified with $\iota(B_0) \subseteq A$). Then for every finite system $f_1, \dots, f_\ell \in B_0\langle x_1, \dots, x_r \rangle$ of (commutative or noncommutative) polynomial equations,*
$$\exists \mathbf{b} \in B^r \bigwedge_{j=1}^\ell f_j(\mathbf{b}) = 0 \iff \exists \mathbf{a} \in A^r \bigwedge_{j=1}^\ell f_j(\mathbf{a}) = 0.$$
*In particular, $\mathrm{H10}(B) \le_m \mathrm{H10}(A)$ with identical variable count, degree, and zero auxiliary commutation equations.*

**Proof.** If $\mathbf{b} \in B^r$ satisfies $f_j(\mathbf{b}) = 0$ for all $j$, applying the unital ring homomorphism $\iota$ gives $f_j(\iota(\mathbf{b})) = \iota(f_j(\mathbf{b})) = 0$ in $A$. Conversely, if $\mathbf{a} \in A^r$ satisfies $f_j(\mathbf{a}) = 0$ for all $j$, applying the unital ring homomorphism $\pi$ (which satisfies $\pi(\iota(c)) = c$ for all $c \in B_0$) gives $f_j(\pi(\mathbf{a})) = \pi(f_j(\mathbf{a})) = 0$ in $B$. $\square$

Now let $K$ be a field of characteristic $0$ with $q \in K^\times$ not a root of unity (e.g., $K = \mathbb{Q}(q)$, or $K = \mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$ with a transcendental or non-root-of-unity $q \in K^\times$).
- Let $\mathcal{A}_{m|n}(R, d)$ denote the **universal degree-$d$ RTT superalgebra** over $K$, generated by the $N^2(d+1)$ indeterminates $t_{ij}^{(r)}$ ($1 \le i, j \le N$, $0 \le r \le d$) subject to the mode-level super RTT relations of Theorem 1A(1).
- Let $U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$ denote the **antidominantly shifted quantum affine superalgebra of type $A$** in the RTT realization of Leung–Tsymbaliuk (`arXiv:2612.13601`).

**Theorem 1B.** *Let $K$ be any field of characteristic $0$ with $q \in K^\times$ not a root of unity, let $N = m + n \ge 1$, and let $p : \{1, \dots, N\} \to \mathbb{Z}/2$ be any parity function.*
1. *(Universal Truncated RTT Superalgebras)* *For every $d \ge 0$, the maps $\iota : K[a_0, \dots, a_d] \to \mathcal{A}_{m|n}(R, d)$ ($\iota(a_r) = t_{11}^{(r)}$) and $\pi : \mathcal{A}_{m|n}(R, d) \to K[a_0, \dots, a_d]$ ($\pi(t_{ij}^{(r)}) = \delta_{ij} a_r$) form a unital $K$-algebra retraction ($\pi \circ \iota = \mathrm{id}$). Hence $\mathrm{H10}(K[a_0, \dots, a_d]) \le_m \mathrm{H10}(\mathcal{A}_{m|n}(R, d))$, so $\mathrm{H10}(\mathcal{A}_{m|n}(R, d))$ is **undecidable over every characteristic-$0$ field $K$** (including $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$), and $\Sigma^0_1$-complete over every computable characteristic-$0$ field $K$.*
2. *(Unshifted and Uniformly Shifted Quantum Affine Superalgebras, `arXiv:2612.13601`)* *For the unshifted ($\mu = 0$) or any uniformly shifted ($\mu = (s, \dots, s)$, $s \in \mathbb{Z}_{\le 0}$) quantum affine superalgebra $U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$ of Leung–Tsymbaliuk (`arXiv:2612.13601`), the scalar-series evaluation $T^+(u) \mapsto (c + a_1 u^{-1}) I_N$, $T^-(u) \mapsto c^{-1} u^s I_N$ defines a unital $K$-algebra retraction*
   $$K[c^{\pm 1}, a_1] \xrightarrow{\;\iota\;} U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}) \xrightarrow{\;\pi\;} K[c^{\pm 1}, a_1] \qquad (\iota(c) = t_{11,0}^+,\; \iota(a_1) = t_{11,1}^+).$$
   *Consequently, $\mathrm{H10}(K[c^{\pm 1}, a_1]) \le_m \mathrm{H10}(U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}))$, so $\mathrm{H10}(U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}))$ is **undecidable over every characteristic-$0$ field $K$** (and $\Sigma^0_1$-complete over computable characteristic-$0$ fields such as $\mathbb{Q}(q)$), invariantly under the $\mathbb{Z}/2$-parity $(m|n)$.*
3. *(Arbitrary Antidominant Shifts & Shifted Coproduct Transfer, `arXiv:2612.13601`)* *For every antidominant shift $\mu$, the shifted Drinfeld–Jimbo coproduct $\Delta_{\mu, 0} : U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}) \to U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}) \widehat{\otimes} U_0^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$ of `arXiv:2612.13601`, composed with the scalar-series evaluation $T^+(u) \mapsto (1 + a_1 u^{-1}) I_N$, $T^-(u) \mapsto I_N$ on the right factor $U_0^{\mathrm{rtt}}$, induces the central spectral-deformation homomorphism*
   $$\Phi_\mu : U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}) \longrightarrow U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}) \otimes_K K[a_1], \qquad T^+(u) \longmapsto (1 + a_1 u^{-1}) T^+(u),\quad T^-(u) \longmapsto T^-(u).$$
   *Moreover, whenever $U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$ admits a $K$-algebra augmentation $\varepsilon_\mu : U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}) \to K$ (a $1$-dimensional representation), Lemma 1.1 yields $\mathrm{H10}(K) \le_m \mathrm{H10}(U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}))$, which is $\Sigma^0_1$-complete over $\mathbb{Q}$ and every totally real number field $K$ (by Bhargava–Burungale `2611.16130`, `2612.08971`).*

**Proof.**

*(1)* Under $\pi(t_{ij}^{(r)}) = \delta_{ij} a_r$, the generating matrix specializes to $T(u) \mapsto f(u) I_N$ with $f(u) = \sum_{r=0}^d a_r u^{-r} \in K[a_0, \dots, a_d][u^{-1}]$. Because $K[a_0, \dots, a_d]$ is commutative and concentrated in even $\mathbb{Z}/2$-parity, $T_1(u) T_2(v) \mapsto f(u) f(v) (I_N \otimes I_N) = T_2(v) T_1(u)$, which commutes identically with $R(u,v)$ for every parity $p$. Thus $\pi$ is a well-defined unital $K$-algebra homomorphism. For $\iota(a_r) = t_{11}^{(r)}$: notice that in $\mathcal{A}_{m|n}(R, d)$, do the elements $t_{11}^{(0)}, \dots, t_{11}^{(d)}$ pairwise commute? Let us check! On the $1$-dimensional subspace $K(e_1 \otimes e_1)$, $R(u, v)(e_1 \otimes e_1) = (u q^{1-2p(1)} - v q^{2p(1)-1})(e_1 \otimes e_1)$, so the $(e_1 \otimes e_1, e_1 \otimes e_1)$ matrix entry of $R(u,v) T_1(u) T_2(v) = T_2(v) T_1(u) R(u,v)$ reads
$$(u q^{1-2p(1)} - v q^{2p(1)-1}) \bigl(t_{11}(u) t_{11}(v) - t_{11}(v) t_{11}(u)\bigr) = 0.$$
Since $q$ is not a root of unity, $u q^{1-2p(1)} - v q^{2p(1)-1}$ is a non-zerodivisor in $K[u,v]$, forcing $[t_{11}(u), t_{11}(v)] = 0$, i.e., $[t_{11}^{(r)}, t_{11}^{(s)}] = 0$ for all $0 \le r, s \le d$! Therefore $\iota : K[a_0, \dots, a_d] \to \mathcal{A}_{m|n}(R, d)$ is a well-defined unital $K$-algebra homomorphism with $\pi(\iota(a_r)) = \pi(t_{11}^{(r)}) = a_r$.

By Lemma 1.1, $\mathrm{H10}(K[a_0, \dots, a_d]) \le_m \mathrm{H10}(\mathcal{A}_{m|n}(R, d))$. Since $K[a_0, \dots, a_d]$ is a connected $\mathbb{N}$-graded integral domain over $K$ with nonzero degree-$1$ element $a_0$, Universal Pell–Chebyshev Ignition (`WittStandardIdentitiesBraidedHopfAndHallKLManinCrossover`, Lemma 2.1) implies that $(\mathbb{Z}; +, \cdot)$ is positively existentially interpretable in $(K[a_0, \dots, a_d]; +, \cdot, 0, 1, a_0)$. Hence $\mathrm{H10}(\mathcal{A}_{m|n}(R, d))$ is undecidable over every characteristic-$0$ field $K$ (and $\Sigma^0_1$-complete over computable $K$, since $\mathcal{A}_{m|n}(R, d)$ has a computable presentation).

*(2)* In $U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$ with uniform shift $\mu = (s, \dots, s)$ ($s \le 0$), the same $(e_1 \otimes e_1, e_1 \otimes e_1)$ RTT relation forces $[t_{11}^+(u), t_{11}^+(v)] = 0$, so $t_{11,0}^+$ (invertible) and $t_{11,1}^+$ commute and define a unital $K$-algebra homomorphism $\iota : K[c^{\pm 1}, a_1] \to U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$. Conversely, specializing $T^+(u) \mapsto (c + a_1 u^{-1}) I_N$ and $T^-(u) \mapsto c^{-1} u^s I_N$ over the commutative ring $K[c^{\pm 1}, a_1]$ (even parity) preserves the uniform shift $\mu = (s, \dots, s)$, the invertibility of the leading diagonal modes $c I_N$ and $c^{-1} I_N$, and all RTT relations $(+,+)$, $(-,-)$, $(+,-)$ because scalar matrices commute with $R(u,v)$. Clearly $\pi \circ \iota = \mathrm{id}_{K[c^{\pm 1}, a_1]}$.

By Lemma 1.1, $\mathrm{H10}(K[c^{\pm 1}, a_1]) \le_m \mathrm{H10}(U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}))$. Moreover, $K[a_1]$ is a retract of $K[c^{\pm 1}, a_1]$ (via $c \mapsto 1$), so $\mathrm{H10}(K[a_1]) \le_m \mathrm{H10}(K[c^{\pm 1}, a_1]) \le_m \mathrm{H10}(U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}))$. Applying Pell–Chebyshev ignition (`WittStandardIdentitiesBraidedHopfAndHallKLManinCrossover`, Lemma 2.1) to $K[a_1]$ gives undecidability over every characteristic-$0$ field $K$ and $\Sigma^0_1$-completeness over computable $K$.

*(3)* Composing the shifted Drinfeld–Jimbo coproduct $\Delta_{\mu, 0}$ (`arXiv:2612.13601`) with $\mathrm{id} \otimes \pi_0$ (where $\pi_0 : U_0^{\mathrm{rtt}} \to K[a_1]$ sends $T^+(u) \mapsto (1 + a_1 u^{-1}) I_N$, $T^-(u) \mapsto I_N$) yields $\Phi_\mu$ directly (and independently, multiplying $T^+(u)$ by the central series $1 + a_1 u^{-1}$ preserves all homogeneous RTT relations and all antidominant leading-power constraints). Finally, if $\varepsilon_\mu : U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}) \to K$ is any unital $K$-algebra homomorphism, then $K \hookrightarrow U_\mu^{\mathrm{rtt}} \xrightarrow{\varepsilon_\mu} K$ is a ring retraction, so Lemma 1.1 yields $\mathrm{H10}(K) \le_m \mathrm{H10}(U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}))$; over $\mathbb{Q}$ and every totally real number field $K$, $\mathrm{H10}(K)$ is $\Sigma^0_1$-complete by Bhargava–Burungale (`2611.16130`, `2612.08971`). $\square$

---

## 2. Pillar II: Foissy's Two Graded Terminal Bialgebras and Non-Connected $\mathbb{N}$-Graded Diophantine Transfer

### 2.1 Cited Results from `arXiv:2612.13228`

In `arXiv:2612.13228` (*"Two graded terminal bialgebras"*), Loïc Foissy proves:

- **(F-1)** *(Terminal Non-Connected Graded Bialgebra)* There exists a graded bialgebra $\mathcal{B}_{\mathrm{term}}$ — constructed as a sub-object of both the graded dual and the Sweedler dual of a noncommutative bialgebra generalizing $\mathrm{NSym}$ — which is a **terminal object** in the category of (not necessarily connected) graded bialgebras equipped with a character, extending the classical terminality of $\mathrm{QSym}$ in the connected setting.
- **(F-2)** *(Terminal Graded Double Bialgebra)* There exists a sub-object $\mathcal{D}_{\mathrm{term}} \subseteq \mathcal{B}_{\mathrm{term}}$ equipped with a second coproduct $\delta$ cointeracting with the first coproduct $\Delta$, which is the **terminal object** in the category of graded double bialgebras.
- **(F-3)** *(Graph Contraction–Deletion & Bergman Colorations)* Applying the terminal morphism to a graded double bialgebra of graphs (with coproduct defined by contraction and deletion of edges) yields the notion of **Bergman coloration of edges** from matroid theory.

---

### 2.2 Theorem 2A (Terminal-Object Functoriality and Grading-Character Retractions)

**Theorem 2A.** *Let $R$ be a commutative unital ring.*
1. *(Terminal-Object Diophantine Functoriality)* *Let $\mathcal{C}$ be any category of graded $R$-bialgebras (possibly equipped with a character, or graded double bialgebras) whose morphisms are unital graded $R$-algebra homomorphisms, and let $T \in \mathcal{C}$ be a terminal object of $\mathcal{C}$.*
   - *For every $B \in \mathcal{C}$, the unique morphism $\phi_B : B \to T$ induces $\operatorname{Th}^+_\exists(B; R) \subseteq \operatorname{Th}^+_\exists(T; R)$.*
   - *For every $B \in \mathcal{C}$ admitting a morphism $\iota : T \to B$ in $\mathcal{C}$, terminality of $T$ forces $\phi_B \circ \iota = \mathrm{id}_T$, and therefore $\mathrm{H10}(T) \le_m \mathrm{H10}(B)$.*
2. *(Grading-Character Retraction Lemma)* *Let $A = \bigoplus_{n \ge 0} A_n$ be **any** $\mathbb{N}$-graded associative unital $R$-algebra (not assumed commutative, not assumed connected, and not assumed an integral domain) equipped with a character (unital $R$-algebra homomorphism) $\chi : A \to R$. Define the grading-character twist*
   $$\Psi_\chi : A \longrightarrow R[x], \qquad \Psi_\chi\Bigl(\sum_{n \ge 0} a_n\Bigr) := \sum_{n \ge 0} \chi(a_n)\, x^n \qquad (a_n \in A_n).$$
   *Then $\Psi_\chi$ is a unital graded $R$-algebra homomorphism. Consequently, if there exists $t \in A_1$ with $\chi(t) = 1$ (equivalently, when $R$ is a field, if $\chi(A_1) \neq \{0\}$), then $\iota : R[x] \to A$ ($\iota(x) = t$) and $\Psi_\chi : A \to R[x]$ satisfy $\Psi_\chi \circ \iota = \mathrm{id}_{R[x]}$, whence*
   $$\mathrm{H10}(R[x]) \le_m \mathrm{H10}(A)$$
   *(using the single parameter $t \in A_1$).*

**Proof.**

*(1)* Since $\phi_B : B \to T$ is a unital $R$-algebra homomorphism, any solution $\mathbf{b} \in B^r$ to a system of polynomial equations over $R$ maps to a solution $\phi_B(\mathbf{b}) \in T^r$, giving $\operatorname{Th}^+_\exists(B; R) \subseteq \operatorname{Th}^+_\exists(T; R)$. If $\iota : T \to B$ is a morphism in $\mathcal{C}$, then $\phi_B \circ \iota \in \operatorname{End}_{\mathcal{C}}(T) = \{\mathrm{id}_T\}$ by terminality of $T$, so $\phi_B \circ \iota = \mathrm{id}_T$, and Lemma 1.1 gives $\mathrm{H10}(T) \le_m \mathrm{H10}(B)$.

*(2)* Clearly $\Psi_\chi$ is $R$-linear and $\Psi_\chi(1) = \chi(1) x^0 = 1$ (since $1 \in A_0$). For homogeneous elements $a \in A_m$ and $b \in A_n$, we have $ab \in A_{m+n}$ because $A$ is $\mathbb{N}$-graded, so
$$\Psi_\chi(ab) = \chi(ab)\, x^{m+n} = \chi(a)\chi(b)\, x^m x^n = \Psi_\chi(a)\Psi_\chi(b).$$
By $R$-bilinearity, $\Psi_\chi : A \to R[x]$ is a unital graded $R$-algebra homomorphism. If $t \in A_1$ satisfies $\chi(t) = 1$, then $\iota(x) = t$ defines a unital graded $R$-algebra homomorphism $\iota : R[x] \to A$ (as $R[x]$ is free on one generator $x$), and
$$(\Psi_\chi \circ \iota)(x) = \Psi_\chi(t) = \chi(t)\, x^1 = x,$$
so $\Psi_\chi \circ \iota = \mathrm{id}_{R[x]}$. By Lemma 1.1, $\mathrm{H10}(R[x]) \le_m \mathrm{H10}(A)$. (When $R$ is a field and $\chi(A_1) \neq \{0\}$, pick $g \in A_1$ with $\chi(g) \neq 0$ and set $t := \chi(g)^{-1} g \in A_1$.) $\square$

---

### 2.3 Theorem 2B (Exact $\mathrm{H10}$ Complexity of Foissy's Two Graded Terminal Bialgebras and Non-Connected Persistence)

**Theorem 2B.** *Let $R$ be either $\mathbb{Z}$ or any field $k$ of characteristic $0$ (including $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$, and $\mathbb{Q}$), and let $T \in \{\mathcal{B}_{\mathrm{term}}, \mathcal{D}_{\mathrm{term}}\}$ be either of Foissy's two graded terminal bialgebras over $R$ (`arXiv:2612.13228`).*
1. *(Exact $R[x]$-Retraction)* *The polynomial algebra $R[x]$ ($\deg(x) = 1$) equipped with the primitive first coproduct $\Delta(x) = x \otimes 1 + 1 \otimes x$ ($\varepsilon(x) = 0$) and the grouplike second coproduct $\delta(x) = x \otimes x$ ($\epsilon_\delta(x) = 1$) is a graded double bialgebra over $R$. Its unique terminal morphism $\phi : R[x] \to T$ sends $x$ to a homogeneous element $t := \phi(x) \in T_1$ with $\chi(t) = 1$ (where $\chi = \epsilon_\delta$ on $\mathcal{D}_{\mathrm{term}}$ and $\chi = \zeta$ on $\mathcal{B}_{\mathrm{term}}$), and $\Psi_\chi \circ \phi = \mathrm{id}_{R[x]}$.*
2. *(Exact $\mathrm{H10}$ Complexity)* *Consequently:*
   - *Over $R = \mathbb{Z}$, $\mathrm{H10}(\mathbb{Z}) \le_m \mathrm{H10}(\mathbb{Z}[x]) \le_m \mathrm{H10}(T)$, so $\mathrm{H10}(T)$ is **$\Sigma^0_1$-complete**.*
   - *Over **every** characteristic-$0$ field $k$ (including $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$), $\mathrm{H10}(k[x]) \le_m \mathrm{H10}(T)$ is **undecidable** (and $\Sigma^0_1$-complete over every computable characteristic-$0$ field $k$).*
3. *(Non-Connected Persistence vs. Connected Hopf Walls)* *The proof of (1)–(2) requires neither connectedness ($T_0 = R$), nor commutativity, nor absence of zero divisors: the grading-character twist $\Psi_\chi$ collapses the entire (possibly infinite-dimensional or non-reduced) degree-$0$ component $T_0$ to $R$ while preserving $t \in T_1$. By contrast, any finite-dimensional graded algebra $A$ over $k \in \{\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p\}$ (where $\chi(A_+) = \{0\}$ for every character $\chi$) has decidable $\mathrm{H10}(A)$, showing the condition $\chi(A_1) \neq \{0\}$ is sharp.*
4. *(Graph Contraction–Deletion Double Bialgebra, `arXiv:2612.13228`)* *For every graded double bialgebra $H$ over a characteristic-$0$ field $k$ with $\epsilon_\delta(H_1) \neq \{0\}$ (in particular, Foissy's contraction–deletion graph double bialgebra whenever its degree-$1$ edge generator has nonzero Bergman-coloration counit $\epsilon_\delta$), $\mathrm{H10}(k[x]) \le_m \mathrm{H10}(H)$ and $\mathrm{H10}(H)$ is undecidable over every characteristic-$0$ field $k$.*

**Proof.**

*(1)* We verify that $(R[x], m, \Delta, \varepsilon, \delta, \epsilon_\delta)$ is a graded double bialgebra:
- $(R[x], m, \Delta, \varepsilon)$ with $\Delta(x) = x \otimes 1 + 1 \otimes x$, $\varepsilon(x) = 0$ is a standard $\mathbb{N}$-graded bialgebra ($\deg(x) = 1$).
- $(R[x], m, \delta, \epsilon_\delta)$ with $\delta(x) = x \otimes x$, $\epsilon_\delta(x) = 1$ is a graded bialgebra (since $\delta(x^n) = x^n \otimes x^n$ is coassociative, multiplicative, graded in the first/second factors, and $\epsilon_\delta(x^n) = 1$ is a unital $R$-algebra homomorphism with $(\epsilon_\delta \otimes \mathrm{id})\delta(x^n) = x^n = (\mathrm{id} \otimes \epsilon_\delta)\delta(x^n)$).
- *Cointeraction axiom* $(\Delta \otimes \mathrm{id}) \circ \delta = m_{1,3,24} \circ (\delta \otimes \delta) \circ \Delta$: since both sides are unital $R$-algebra homomorphisms $R[x] \to R[x]^{\otimes 3}$ (as $R[x]$ is commutative), it suffices to check equality on the generator $x$:
  $$(\Delta \otimes \mathrm{id})(\delta(x)) = (\Delta \otimes \mathrm{id})(x \otimes x) = x \otimes 1 \otimes x + 1 \otimes x \otimes x,$$
  $$m_{1,3,24}\bigl((\delta \otimes \delta)(x \otimes 1 + 1 \otimes x)\bigr) = m_{1,3,24}\bigl(x \otimes x \otimes 1 \otimes 1 + 1 \otimes 1 \otimes x \otimes x\bigr) = x \otimes 1 \otimes x + 1 \otimes x \otimes x.$$
  Moreover, $(\varepsilon \otimes \mathrm{id}) \circ \delta(x) = \varepsilon(x) x = 0 = \varepsilon(x) \cdot 1$ and $(\varepsilon \otimes \mathrm{id}) \circ \delta(1) = 1 = \varepsilon(1) \cdot 1$.

Thus $(R[x], \Delta, \delta)$ lies in the category of graded double bialgebras (and forgetting $\delta$ while retaining the character $\zeta := \epsilon_\delta$, it lies in the category of graded bialgebras with a character). By Foissy's terminality theorems **(F-1)** and **(F-2)** (`arXiv:2612.13228`), there is a unique morphism $\phi : R[x] \to T$ preserving the $\mathbb{N}$-grading and character $\chi$. Hence $t := \phi(x) \in T_1$ satisfies $\chi(t) = \chi(\phi(x)) = \epsilon_\delta(x) = 1$. By Theorem 2A(2), $\Psi_\chi \circ \phi = \mathrm{id}_{R[x]}$.

*(2)* By Theorem 2A(2), $\mathrm{H10}(R[x]) \le_m \mathrm{H10}(T)$.
- Over $R = \mathbb{Z}$, evaluating $x \mapsto 0$ retracts $\mathbb{Z}[x]$ onto $\mathbb{Z}$, so $\mathrm{H10}(\mathbb{Z}) \le_m \mathrm{H10}(\mathbb{Z}[x]) \le_m \mathrm{H10}(T)$; by DPRM, $\mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete, and $T$ admits a computable graded presentation (as a graded dual / combinatorial bialgebra), giving $\Sigma^0_1$-completeness.
- Over any characteristic-$0$ field $k$, $k[x]$ is a connected $\mathbb{N}$-graded integral domain over $k$ with $x \in k[x]_1 \setminus \{0\}$, so Universal Pell–Chebyshev Ignition (`WittStandardIdentitiesBraidedHopfAndHallKLManinCrossover`, Lemma 2.1) yields that $\mathrm{H10}(k[x])$ is undecidable (with parameter $x$), hence $\mathrm{H10}(T)$ is undecidable over every characteristic-$0$ field $k$ (and $\Sigma^0_1$-complete when $k$ is computable).

*(3)* Every finite-dimensional $k$-algebra $A$ of dimension $d$ over $k \in \{\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p\}$ has $\mathrm{H10}(A) \le_m \mathrm{H10}(k)$ by expanding each variable in a $k$-basis of $A$, and $\mathrm{H10}(k)$ is decidable by Tarski–Seidenberg ($\mathbb{R}$), Nullstellensatz/elimination ($\mathbb{C}, \overline{\mathbb{Q}}$), and Ax–Kochen–Ershov / Macintyre ($\mathbb{Q}_p$). Notice also that in a finite-dimensional $\mathbb{N}$-graded $k$-algebra $A$, every element of $A_+$ is nilpotent, forcing $\chi(A_+) = \{0\}$ for every character $\chi : A \to k$.

*(4)* Immediate from Theorem 2A(2) and Lemma 2.1 of `WittStandardIdentitiesBraidedHopfAndHallKLManinCrossover`. $\square$

---

## 3. Pillar III: Overgroup Root-Extraction Witness Bounds and the Finite-Group Equation Frontier

### 3.1 Cited Results from `arXiv:2612.12724`

For a finite group $G$, an element $g \in G$, and an integer $k \ge 2$, define the **minimum overgroup root-extraction order**:
$$\mu_k(G, g) := \min\bigl\{|H| : G \le H,\; H \text{ finite},\; \exists x \in H,\; x^k = g\bigr\}, \qquad \mu_k(G) := \max_{g \in G} \mu_k(G, g).$$

In `arXiv:2612.12724` (*"The Minimum Order of an Overgroup Containing a Prescribed Root"*), Alexey Galt proves:

- **(G-1)** *(Square-Root Sharpness & Kourovka Problem 18.46)* Adjoining a square root of a single element of a finite group $G$ can require an overgroup of order $2|G|^2$; this bound is attained for every alternating group $A_n$ with $n \ge 251$. This answers Question 1 of Baranov and Klyachko (2012) and establishes the sharpness of the bound in Problem 18.46 of the Kourovka Notebook.
- **(G-2)** *(General $k$-th Root Sharpness)* For every fixed integer $k \ge 2$ and every alternating group $G = A_m$ of sufficiently large degree $m \ge m_0(k)$, there exists $g \in G$ such that
  $$\mu_k(A_m, g) = k |A_m|^k.$$
  This answers Questions 2 and 3 of Baranov and Klyachko (2012) affirmatively.

---

### 3.2 Theorem 3A (Sharp Overgroup Witness Dichotomy: Central/Abelian vs. Alternating Groups)

**Theorem 3A.** *Let $G$ be a finite group and $k \ge 2$ an integer.*
1. *(Universal Wreath-Product Upper Bound)* *For every $g \in G$, $\mu_k(G, g) \le k |G|^k$, witnessed uniformly by the regular wreath product $H = G \wr C_k = G^k \rtimes C_k$ with the diagonal embedding $\Delta : G \hookrightarrow G^k$.*
2. *(Central & Abelian Linear Witness Ceiling)* *For every central element $g \in Z(G)$ (in particular, for every finite abelian group $G$ and every $g \in G$),*
   $$\mu_k(G, g) \le k |G|,$$
   *witnessed by $H = (G \times \mathbb{Z}) / \langle (g^{-1}, k) \rangle$. This bound is sharp: if $G = C_{p^a}$ is a cyclic $p$-group, $g$ is a generator of $G$, and $k = p^b$ ($a, b \ge 1$), then $\mu_k(G, g) = k |G|$.*
3. *(Bit-Length Witness Separation via `arXiv:2612.12724`)* *Writing $\ell = \log_2 |G|$ for the bit-length of $|G|$:*
   - *For every finite abelian group $G$ (and every central target $g \in Z(G)$), $\log_2 \mu_k(G, g) \le \ell + \log_2 k$ (additive overhead $\log_2 k$, independent of $|G|$).*
   - *By Galt (`arXiv:2612.12724`), for $k = 2$ and all $n \ge 251$, $\log_2 \mu_2(A_n) = 2\ell + 1$; and for every fixed $k \ge 2$ and all $m \ge m_0(k)$, $\log_2 \mu_k(A_m) = k \ell + \log_2 k$ (the maximum possible multiplicative blowup factor $k$ in witness bit-length).*

**Proof.**

*(1)* Let $C_k = \langle \tau \mid \tau^k = 1 \rangle$ act on $G^k$ by cyclic shift $\tau (a_1, a_2, \dots, a_k) \tau^{-1} = (a_k, a_1, \dots, a_{k-1})$, and form $H = G \wr C_k = G^k \rtimes C_k$ of order $|H| = k |G|^k$. Embed $G$ diagonally via $\Delta(h) = (h, h, \dots, h) \in G^k$. Set $x := (g, 1, \dots, 1) \tau \in H$. By induction on $j \in \{1, \dots, k\}$:
- For $j = 1$, $x^1 = (g, 1, \dots, 1) \tau$.
- Assuming $x^j = (\underbrace{g, \dots, g}_{j}, 1, \dots, 1) \tau^j$ for $1 \le j < k$, we have $\tau^j (g, 1, \dots, 1) \tau^{-j} = (\underbrace{1, \dots, 1}_{j}, g, 1, \dots, 1)$, so
  $$x^{j+1} = (\underbrace{g, \dots, g}_{j}, 1, \dots, 1) (\underbrace{1, \dots, 1}_{j}, g, 1, \dots, 1) \tau^{j+1} = (\underbrace{g, \dots, g}_{j+1}, 1, \dots, 1) \tau^{j+1}.$$
At $j = k$, since $\tau^k = 1$, we obtain $x^k = (g, g, \dots, g) = \Delta(g)$. Hence $\mu_k(G, g) \le |H| = k |G|^k$.

*(2)* Let $g \in Z(G)$. Then $(g^{-1}, k) \in Z(G \times \mathbb{Z})$, so $N := \langle (g^{-1}, k) \rangle$ is a normal subgroup of $G \times \mathbb{Z}$. Let $H := (G \times \mathbb{Z}) / N$.
- *Injectivity of $G \to H$*: If $(h, 0) \in N$, then $(h, 0) = (g^{-m}, km)$ for some $m \in \mathbb{Z}$, forcing $km = 0 \implies m = 0 \implies h = 1$. Thus $G$ embeds into $H$ via $h \mapsto \overline{(h, 0)}$.
- *Root witness*: Setting $x := \overline{(1, 1)} \in H$, we have $x^k = \overline{(1, k)} = \overline{(g, 0)} = g$.
- *Order*: The projection $\pi : H \to \mathbb{Z}/k\mathbb{Z}$, $\pi(\overline{(h, m)}) = m \bmod k$, is well-defined and surjective with $\ker(\pi) = G$, so $|H| = k |G|$.

For sharpness on $G = C_{p^a} = \langle g \rangle$ with $k = p^b$: in any finite overgroup $H \ge G$ containing $x \in H$ with $x^{p^b} = g$, we have $\operatorname{ord}_H(x) = p^b \operatorname{ord}_H(g) = p^{a+b} = k |G|$ (since $x^{p^b} = g$ has order $p^a$, so $\operatorname{ord}_H(x) \mid p^{a+b}$ and $x^{p^{a+b-1}} = g^{p^{a-1}} \neq 1$). Hence $|H| \ge |\langle x \rangle| = k |G|$.

*(3)* Taking $\log_2$ of parts (1)–(2) and combining with Galt **(G-1)**–**(G-2)** (`arXiv:2612.12724`) yields the exact bit-length separation. $\square$

---

### 3.3 Theorem 3B (Abelian-Factor Obstruction, Simultaneous Root Towers, and the Finite-Group Equation Frontier)

**Theorem 3B.**
1. *(Abelian-Factor Obstruction to Maximal Blowup)* *Let $G = A \times B$ be a finite direct product with $A$ abelian, and let $k \ge 2$. Then*
   $$\mu_k(A \times B) \le k |A| |B|^k = \frac{k |G|^k}{|A|^{k-1}}.$$
   *In particular, **no** finite group $G$ possessing a nontrivial abelian direct factor ($|A| \ge 2$) attains the Galt–Baranov–Klyachko maximum $k |G|^k$ for any $k \ge 2$.*
2. *(Simultaneous Power-Equation Systems)* *Let $G$ be a finite group, $g_1, \dots, g_r \in G$, and $k_1, \dots, k_r \ge 2$. Define $\mu_{k_1, \dots, k_r}(G; g_1, \dots, g_r) := \min\{|H| : G \le H,\; \exists x_1, \dots, x_r \in H,\; \bigwedge_{j=1}^r x_j^{k_j} = g_j\}$.*
   - *If $G$ is abelian (or if $g_1, \dots, g_r \in Z(G)$), then*
     $$\mu_{k_1, \dots, k_r}(G; g_1, \dots, g_r) \le \Bigl(\prod_{j=1}^r k_j\Bigr) |G|.$$
   - *For an arbitrary finite group $G$, iterating the wreath-product embedding yields*
     $$\mu_{k_1, \dots, k_r}(G; g_1, \dots, g_r) \le \Bigl(\prod_{j=1}^r k_j^{\prod_{i=j+1}^r k_i}\Bigr) |G|^{\prod_{j=1}^r k_j}.$$
3. *(Separation from the Fixed-Group Equation Frontier)* *Comparing the three finite-group equation regimes across nilpotent vs. non-nilpotent groups:*
   - *Fixed-group single-variable power equations $\mathsf{POW}(G)$ ($\exists x \in G,\; x^k = g$) are decidable in polynomial time $O(|G| \log k)$ (and $O(1)$ for fixed $G$) for **every** finite group $G$.*
   - *Fixed-group multi-variable equation systems $\mathsf{EQN}(G)$ obey the Goldmann–Russell (2002) $\mathrm{P}$ vs. $\mathrm{NP}$-complete dichotomy (nilpotent $\iff \mathrm{P} \iff$ free-spectrum base $d(G) = 1$; non-nilpotent $\iff \mathrm{NP}$-complete $\iff d(G) \ge 2$; `OneRelatorHopfGeomorphismsAndGroupManinCrossover`, Theorem 3B).*
   - *Overgroup root-extraction witness size $\mu_k(G)$ for a **single $1$-variable equation** $x^k = g$ already separates abelian groups ($\le k|G|$) from non-abelian simple groups $A_m$ ($= k |A_m|^k$, `arXiv:2612.12724`), demonstrating that existential quantification over finite overgroups triggers a maximal degree-$k$ (exponential-in-$k$) witness explosion even where fixed-group solvability is trivial.*

**Proof.**

*(1)* Fix $(a, b) \in A \times B$.
- By Theorem 3A(2), $H_1 := (A \times \mathbb{Z}) / \langle (a^{-1}, k) \rangle$ has order $k |A|$, contains $A$, contains $x_1 = \overline{(1, 1)}$ with $x_1^k = a$, and admits a surjective homomorphism $\pi_1 : H_1 \to C_k = \mathbb{Z}/k\mathbb{Z}$ with $\ker(\pi_1) = A$ and $\pi_1(x_1) = 1 \bmod k$.
- By Theorem 3A(1), $H_2 := B \wr C_k = B^k \rtimes C_k$ has order $k |B|^k$, contains $\Delta(B) \le B^k$, contains $x_2 = (b, 1, \dots, 1)\tau$ with $x_2^k = \Delta(b)$, and admits the canonical projection $\pi_2 : H_2 \to C_k$ with $\ker(\pi_2) = B^k \ge \Delta(B)$ and $\pi_2(x_2) = 1 \bmod k$.

Form the fiber product
$$K := H_1 \times_{C_k} H_2 = \bigl\{(u, v) \in H_1 \times H_2 : \pi_1(u) = \pi_2(v)\bigr\}.$$
Then:
- $A \times B \cong A \times \Delta(B) \le \ker(\pi_1) \times \ker(\pi_2) \le K$;
- $(x_1, x_2) \in K$ (since $\pi_1(x_1) = 1 = \pi_2(x_2)$) and $(x_1, x_2)^k = (x_1^k, x_2^k) = (a, \Delta(b))$;
- Since $\pi_1$ and $\pi_2$ are surjective onto $C_k$, $|K| = |H_1| |H_2| / |C_k| = (k |A|)(k |B|^k)/k = k |A| |B|^k = k |G|^k / |A|^{k-1}$.

For $|A| \ge 2$ and $k \ge 2$, $|A|^{k-1} \ge 2 > 1$, so $\mu_k(A \times B) < k |G|^k$.

*(2)*
- If $g_1, \dots, g_r \in Z(G)$, let $N := \langle (g_1^{-1}, k_1 e_1), \dots, (g_r^{-1}, k_r e_r) \rangle \le Z(G \times \mathbb{Z}^r)$ (where $e_1, \dots, e_r$ is the standard basis of $\mathbb{Z}^r$) and $H := (G \times \mathbb{Z}^r) / N$. If $(h, 0) \in N$, then $(h, 0) = (\prod g_j^{-m_j}, \sum k_j m_j e_j)$ forces $k_j m_j = 0 \implies m_j = 0$ for all $j \implies h = 1$, so $G \hookrightarrow H$. The elements $x_j := \overline{(1, e_j)} \in H$ satisfy $x_j^{k_j} = \overline{(1, k_j e_j)} = \overline{(g_j, 0)} = g_j$, and the quotient $H / G \cong \prod_{j=1}^r (\mathbb{Z}/k_j \mathbb{Z})$ has order $\prod_{j=1}^r k_j$, so $|H| = (\prod_{j=1}^r k_j) |G|$.
- For arbitrary finite $G$, set $H_0 := G$ and inductively $H_j := H_{j-1} \wr C_{k_j}$ ($1 \le j \le r$) with diagonal embedding $H_{j-1} \hookrightarrow H_j$. By Theorem 3A(1), $g_j \in G \le H_{j-1}$ acquires a $k_j$-th root $x_j \in H_j \le H_r$, and $|H_j| = k_j |H_{j-1}|^{k_j}$. Inductively, $|H_r| = \bigl(\prod_{j=1}^r k_j^{\prod_{i=j+1}^r k_i}\bigr) |G|^{\prod_{j=1}^r k_j}$ (with the empty product $\prod_{i=r+1}^r k_i := 1$).

*(3)* For a finite group $G$ given by multiplication table, deciding $\exists x \in G,\; x^k = g$ checks each $x \in G$ via binary exponentiation in $O(\log k)$ group multiplications, taking $O(|G| \log k)$ time. Combining this with Goldmann–Russell (2002), `OneRelatorHopfGeomorphismsAndGroupManinCrossover` (Theorem 3B), and Theorem 3A(2)–(3) yields the stated three-way separation. $\square$

---

## 4. Open Questions

1. **Arbitrary Non-Uniform Antidominant Shifts in `arXiv:2612.13601`:** Does every antidominantly shifted quantum affine superalgebra $U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n})$ (with non-uniform shift $\mu$) admit a unital $K$-algebra retraction onto $K[t]$ (yielding undecidability of $\mathrm{H10}(U_\mu^{\mathrm{rtt}}(\widehat{\mathfrak{gl}}_{m|n}))$ over $\mathbb{R}$ and $\mathbb{C}$ unconditionally, without requiring an augmentation $\varepsilon_\mu$)?
2. **Double-Bialgebra $\mathrm{H10}$ Dichotomy Beyond $\chi(A_1) \neq 0$:** For a graded double bialgebra $H$ over $k \in \{\mathbb{R}, \mathbb{C}\}$ with $\epsilon_\delta(H_1) = 0$ but $\epsilon_\delta(H_m) \neq 0$ for some $m \ge 2$, does $\mathrm{H10}(H)$ remain undecidable (e.g., via a Veronese retraction or Pell–Chebyshev ignition in the image of $\phi_H : H \to \mathcal{D}_{\mathrm{term}}$)?
3. **Sharp Simultaneous Overgroup Root-Extraction Exponent:** For $r$ simultaneous square-root equations $x_1^2 = g_1, \dots, x_r^2 = g_r$ in $A_m$ ($m$ large), is the minimum overgroup order $\mu_{2,\dots,2}(A_m)$ doubly exponential in $r$ ($|A_m|^{\Theta(2^r)}$) or can simultaneous roots be extracted in a single overgroup of order $2^r |A_m|^{O(r)}$?
4. **Nilpotent Non-Abelian Overgroup Root-Extraction Scaling:** For a finite $p$-group (or nilpotent group) $G$ of nilpotency class $c \ge 2$, does $\mu_k(G)$ grow polynomially as $O_k(|G|^{f(c)})$ with $f(c) < k$ (reflecting the $\mathrm{P}$ side of Goldmann–Russell), or can class-$2$ nilpotent groups already approach $k |G|^k$?

---

## References and Credits

- **Leung, K. L., & Tsymbaliuk, A.** (`arXiv:2612.13601`, Dec 2026), *"RTT approach to shifted quantum affine algebras in super type A"*.
- **Foissy, L.** (`arXiv:2612.13228`, Dec 2026), *"Two graded terminal bialgebras"*.
- **Galt, A.** (`arXiv:2612.12724`, Dec 2026), *"The Minimum Order of an Overgroup Containing a Prescribed Root"*.
- **Frassek, R., Pestun, V., & Tsymbaliuk, A.** (`arXiv:2001.04929`), *"Lax matrices from antidominantly shifted Yangians and quantum affine algebras"*.
- **Finkelberg, M., & Tsymbaliuk, A.** (`arXiv:1708.01795`), *"Multiplicative slices, relativistic Toda and shifted quantum affine algebras"*.
- **Baranov, D., & Klyachko, A.** (2012), *"Economical adjunction of square roots to groups"*, Sib. Math. J. 53, 201–206 (and Kourovka Notebook, Problem 18.46).
- **Bhargava, M., & Burungale, A.** (`2611.16130`, `2612.08971`), Hilbert's Tenth Problem over $\mathbb{Q}$ and totally real number fields (house facts).
- **Goldmann, M., & Russell, A.** (2002), *"The complexity of solving equations over finite groups"*, Inform. and Comput. 178(1), 253–262.
- **Cross-referenced companion packages:** `WittStandardIdentitiesBraidedHopfAndHallKLManinCrossover` (Lemma 2.1: Universal Pell–Chebyshev ignition), `OneRelatorHopfGeomorphismsAndGroupManinCrossover` (Theorems 3A–3B: finite-group equation and free-spectrum dichotomy).
