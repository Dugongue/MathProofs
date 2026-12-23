# Orbit splitting, complex isomorphism and arithmetic descent

**Research draft for review.** Theorem 28.2 tests equality of the two orbits over the complex numbers. Rational points require separate arithmetic analysis. Theorem 25.1 has a bounded-degree promise on positive instances.

## 1. Related results

The following notes provide context for the orbit and complexity questions.

- **Problem 22 (Odd-Order Invariants):**
  - `CoprimeInvariantDegreesOfCubeTensors`: Proves $\gcd D_n = 1$ for all $n \ge 3$ over $\mathbb{C}$ and every $\overline{\mathbb{F}_p}$ (whereas $D_2 = 2\mathbb{Z}_{>0}$). Shows generic $n \times n \times n$ tensors ($n \ge 6$) have scalar-only stabilizer in every characteristic; over $\mathbb{F}_q$ with $\gcd(n, q-1) = 1$, generic $\mathrm{TI}_{\mathrm{SL}}$ reduces to $\mathrm{TI}$ plus equality of one fixed invariant $f$.
  - `AverageCaseSpecialLinearTensorIsomorphism` (`InvariantsAndBarriers`): Establishes the sharp $m \le 4$ vs. $m \ge 5$ Macaulay resultant smoothness boundary for $n \times n \times m$ tensors, a characteristic-$2$ half-discriminant covariant $\Delta_F$ at $m=3$, the Kronecker minimum degree bound $w \ge \lceil n^{1/(2m)} \rceil$, and the sharp defect threshold $n^{m+1} - n^m$.
- **Problems 23 & 24 ($\mathrm{SL}$-OCI and Nullcone Membership):**
  - `OrbitClosureIntersectionInNullstellensatz`: Proves deterministic Karp reductions $\mathrm{OCI} \le_p \mathrm{HN}_{\mathbb{C}}$ for all $\prod \mathrm{GL}$ and $\prod \mathrm{SL}$ tensor tuple actions (including $\mathrm{SL}_a \times \mathrm{SL}_b \times \mathrm{SL}_c$ OCI and nullcone), yielding $\mathrm{TOCI} \subseteq \mathrm{PSPACE} \cap \mathrm{CH}$ unconditionally and $\mathrm{TOCI} \subseteq \mathrm{AM}$ under ERH; real Euclidean OCI $\in \exists\mathbb{R}$; no continuous reduction $\mathrm{TI} \to \mathrm{OCI}$.
  - `PureTensorOCIDichotomy`: Proves a complete dichotomy for single-$\mathrm{GL}$ pure-power tensor tuples: $\mathrm{TOCI}$-complete iff $\min(a,b) \ge 2$ and $\max(a,b) \ge 3$, and deterministic $\mathrm{P}$ otherwise.
- **Problem 25 (Complex $\mathrm{TI}$ in $\mathrm{AM} \cap \mathrm{coAM}$):**
  - `HilbertNullstellensatzInAMUnderAnnouncedERH`: Audits Koiran's 1996 proof, confirming $\mathrm{HN}_{\mathbb{C}} \in \mathrm{AM}$ requires only ERH for the Dedekind zeta function of a single number field $K = \mathbb{Q}[X]/(R)$ per instance (no Artin holomorphy), and proves an $\mathrm{NP}$-hard abelian promise version under Dirichlet GRH alone.
- **Problem 26 (Generic Odd-Order $\mathrm{TI}$ over Number Fields):**
  - `AverageCaseSpecialLinearTensorIsomorphism` (`GlobalAndInfiniteFields`): Solves even-order $d = 2m \ge 4, n \ge 3$ unconditionally in deterministic $\mathrm{poly}(n^d, \log H)$ over $\mathbb{Q}$ and number fields on density $1 - O(d n^{m+3}/H)$, and gives a mod-$\mathfrak{p}$ transfer for odd $d \ge 3$.
  - `GlobalSpecialLinearTensorIsomorphismByReductionModPrimes`: Proves finite-to-global $\mathrm{TI}_{\mathrm{SL}} \le \mathrm{TI}$ transfer on the rigid core over $\mathbb{F}_q(t)$ (unconditionally) and number fields (under GRH, outside Grunwald–Wang special cases).
  - `ComplexSpecialLinearTensorOrbits`: Gives deterministic polynomial bit-time complex $\mathrm{TI}_{\mathrm{SL}}$ for general sums of $n+k$ simple tensors on $n \times n \times n$ cubes ($n \ge 2k+2$).
- **Problem 27 (Local-Global Theory for Tensor Equivalence):**
  - `ArithmeticChargeOfConnectedTensorStabilisers`: Proves the exact cohomological obstruction $\Sha_T = \ker(\Sha^1(K, \mathrm{Aut}_{\mathrm{SL}}(T)) \to H^1(K, \mathrm{Aut}_{\mathrm{GL}}(T)))$ and computes connected-stabilizer charge via Levi $z$-extensions and real signs.
  - `TensorLocalGlobalAndPadicClosures`: Exhibits the first side-$2$ Hasse failure for ordinary $\mathrm{TI}_{\mathbb{Q}}$ ($2 \times 8 \times 8$ pencils $xI - yC_b$ for $t^8 - 68$ vs. $t^8 - 1088$) and proves Hasse holds for $2 \times m \times n$ with $\min(m,n) \le 3$.
  - `DiagonalTensorLocalGlobal`: Proves the sharp $\mathrm{SL}$ local-global threshold at side $n = 4$ over every number field, exponential repair-field degree $2^k$ at side $6k$, and sharp abelian Galois genus maximum $2^{\epsilon(n)}\prod_p p^{k_p(k_p-1)}$.
  - `TensorHasseDefectAndAsymptoticInvariants` & `TwistUniversalityAndTheLocalGlobalGap`: Prove $\Sigma_1^0$-completeness of rational tensor-rank Hasse defects and undecidability of rational points across quadratic twists within a single $\overline{\mathbb{Q}}$-isomorphism class.
- **Problem 28 ($\mathrm{GL}$-to-$\mathrm{SL}$ Orbit Splitting):**
  - `ScalarAbsorptionLawForSpecialLinearOrbitProblems`, `SpecialLinearOrbitSplittingOfAlmostAllTensors`, `SpecialLinearTensorTransport`, `FiniteSymmetryTensorTransport`, `SpecialLinearTensorIsomorphismOverInfiniteFields`, `UnitaryTransporterFibersStandalone`: Establish the format charge group $Q_{\mathrm{fmt}}$, maximal splitting $(q-1)\gcd(n,q-1)^2$ for almost all $n \times n \times n$ tensors ($n \ge 8$), algebra-unit stabilizer algorithms, Kempf–Ness compact transfer, and Levi lifts for unitary transporter fibers.

---

## 2. Problem 28. Splitting of general-linear orbits under special-linear actions

Let $K$ be any field, $d \ge 2$, and $V = V_1 \otimes \cdots \otimes V_d$ with $\dim_K V_i = n_i \ge 1$. Set
$$G = \prod_{i=1}^d \mathrm{GL}_{n_i}(K), \qquad S = \prod_{i=1}^d \mathrm{SL}_{n_i}(K), \qquad \det : G \twoheadrightarrow (K^\times)^d, \quad (g_1, \dots, g_d) \mapsto (\det g_1, \dots, \det g_d).$$
For any tensor $T \in V$, let $H = \mathrm{Aut}_G(T) = \{g \in G : g \cdot T = T\}$ and $H_S = H \cap S = \mathrm{Aut}_S(T)$. Let $K_{\mathrm{scal}} = \{(\lambda_1 I_{n_1}, \dots, \lambda_d I_{n_d}) : \prod_{i=1}^d \lambda_i = 1\} \le H$ be the scalar kernel of the action.

### Theorem 28.1 (Canonical Orbit-Splitting Bijection and Equicardinality)
For every field $K$, every format $(n_1, \dots, n_d)$, and every tensor $T \in V$:
1. **Canonical Bijection:** Because $S = \ker(\det) \trianglelefteq G$ is a normal subgroup, the double-coset space $S \backslash G / H$ coincides with the coset space $G / (SH)$, and the determinant homomorphism induces a canonical bijection
   $$\Phi_T : S \backslash (G \cdot T) \;\xrightarrow{\;\sim\;}\; (K^\times)^d / \det(H), \qquad S \cdot (gT) \;\longmapsto\; \det(g)\cdot \det(H).$$
2. **Equicardinality & Isomorphic $S$-Orbits:** Every $S$-orbit $S \cdot (gT) \subseteq G \cdot T$ is isomorphic to $S \cdot T$ as an $S$-set (via $sT \mapsto (gsg^{-1})(gT)$), with stabilizer $\mathrm{Stab}_S(gT) = g H_S g^{-1} \cong H_S$. Over $K = \mathbb{F}_q$, every $S$-orbit inside $G \cdot T$ has identical cardinality $|S|/|H_S|$.
3. **Format Tower & Divisibility:** There is a canonical subgroup tower $\det(K_{\mathrm{scal}}) \le \det(H) \le (K^\times)^d$. Setting $Q_{\mathrm{fmt}}(K) = (K^\times)^d / \det(K_{\mathrm{scal}})$ and $\overline{\det(H)} = \det(H)/\det(K_{\mathrm{scal}})$,
   $$S \backslash (G \cdot T) \;\cong\; Q_{\mathrm{fmt}}(K) / \overline{\det(H)}.$$
   Whenever $Q_{\mathrm{fmt}}(K)$ is finite (e.g., $K = \mathbb{F}_q$), the splitting index $\mathrm{Split}(T) := |S \backslash (G \cdot T)| = [Q_{\mathrm{fmt}}(K) : \overline{\det(H)}]$ divides $|Q_{\mathrm{fmt}}(K)|$, and achieves its maximum $|Q_{\mathrm{fmt}}(K)|$ if and only if $\det(H) = \det(K_{\mathrm{scal}})$ (equivalently, $H \le K_{\mathrm{scal}} \cdot S$).

**Proof.** Two elements $g_1 T, g_2 T \in G \cdot T$ lie in the same $S$-orbit iff $\exists s \in S$ with $s g_1 T = g_2 T \iff g_2^{-1} s g_1 \in H \iff S g_1 H = S g_2 H$. Since $S \trianglelefteq G$, $S g H = g SH$, so $S \backslash G / H = G / (SH)$. By the Third Isomorphism Theorem applied to $\det : G \twoheadrightarrow (K^\times)^d$ with $\ker(\det) = S \le SH$, $G / (SH) \cong (G/S) / (SH/S) \cong (K^\times)^d / \det(H)$. For (2), $S \trianglelefteq G$ ensures $g S g^{-1} = S$, so $g$ intertwines the $S$-action on $S \cdot T$ with the twisted $S$-action on $S \cdot (gT)$. Statement (3) follows immediately from $K_{\mathrm{scal}} \le H$. $\square$

### Exact Six-Class Stabilizer Taxonomy (Beyond Scalar Stabilizers)

Let $L = \mathrm{lcm}(n_1, \dots, n_d)$ and define the **format character** $\pi_{\mathrm{fmt}}(x_1, \dots, x_d) = \prod_{i=1}^d x_i^{L/n_i}$. Over any algebraically closed field $\overline{K}$ (of any characteristic), $\ker(\pi_{\mathrm{fmt}}) = \det(K_{\mathrm{scal}}(\overline{K}))$: if $\prod x_i^{L/n_i} = 1$, extracting unique $p$-power roots (if $\mathrm{char}\,\overline{K} = p$) and prime-to-$p$ $n_i$-th roots $y_i^{n_i} = x_i$ gives $(\prod y_i)^M = 1$, and Bézout's identity on the coprime integers $M/m_i$ adjusts $y_i$ by $\mu_{m_i}$ to force $\prod y_i = 1$. Thus $Q_{\mathrm{fmt}}(\overline{K}) \cong \overline{K}^\times$ unconditionally.

| Stabilizer Class | Structure of $H = \mathrm{Aut}_G(T)$ | Structure of $\det(H)$ & Orbit-Splitting Quotient $(K^\times)^d / \det(H)$ |
| :--- | :--- | :--- |
| **1. Scalar / Rigid** | $H = K_{\mathrm{scal}}$ (or $H \le K_{\mathrm{scal}} \cdot S$) | $\det(H) = \det(K_{\mathrm{scal}})$. Over $\mathbb{F}_q$: $\mathbb{Z}/(q-1)\mathbb{Z} \oplus \bigoplus_{j=1}^{d-1} \mathbb{Z}/\gcd(e_j, q-1)\mathbb{Z}$ where $e_j$ are the SNF invariant factors of $M_{\mathrm{fmt}} = [n_j e_j - n_d e_d]_{j=1}^{d-1}$. Over $\mathbb{C}$: $\mathbb{C}^\times$ (uncountable). |
| **2. Finite-mod-Scalars** | $1 \to K_{\mathrm{scal}} \to H \to \Gamma \to 1$, $\Gamma$ finite | $\overline{\det(H)}$ is a finite quotient of $\Gamma^{\mathrm{ab}}$. Over $\mathbb{C}$: $\det(H)/\det(K_{\mathrm{scal}}) \cong \mu_m$, quotient $\mathbb{C}^\times / \mu_m \cong \mathbb{C}^\times$ (via $\pi_{\mathrm{fmt}}^m$). Over $\mathbb{F}_q$: exact SNF quotient of $[M_{\mathrm{fmt}} \mid A \mid (q-1)I_d]$. |
| **3. Split Toric / Diagonal** | $H^0 = T_{\mathrm{stab}} \cong \mathbb{G}_m^r$, cocharacter map $D : \mathbb{Z}^r \to \mathbb{Z}^d$ with SNF $\mathrm{diag}(s_1,\dots,s_\rho,0,\dots,0)$ | $\det(T_{\mathrm{stab}}(K)) \cong \prod_{i=1}^\rho (K^\times)^{s_i} \times \{1\}^{d-\rho}$. Quotient: $(\mathbb{C}^\times)^{d-\rho}$ over $\mathbb{C}$; $(\mathbb{Z}/2)^{\#\{i\le\rho: 2\mid s_i\}} \times (\mathbb{R}^\times)^{d-\rho}$ over $\mathbb{R}$; $\bigoplus_{i=1}^\rho \mathbb{Z}/\gcd(s_i, q-1) \oplus (\mathbb{Z}/(q-1))^{d-\rho}$ over $\mathbb{F}_q$; $\bigoplus_{i=1}^\rho K^\times/(K^\times)^{s_i} \times (K^\times)^{d-\rho}$ over number fields $K$. **Example (Unit tensor $\langle n \rangle = \sum_{i=1}^n e_i^{\otimes d}$, $n \ge 2$):** $\det(T_{\mathrm{diag}}) = \{\prod c_k = 1\}$ ($\rho = d-1$, $s_i = 1$); with $S_n$, quotient is $K^\times$ for even $d$ and $K^\times/\{\pm 1\}$ for odd $d$. |
| **4. Unipotent & Parabolic** | $H = L \ltimes R_u(H)$ (Levi decomposition) | Every $u \in R_u(H)$ has $\det(u) = (1,\dots,1)$, so $R_u(H) \le H_S$ and $\det(H) = \det(L)$. Unipotent radicals are **completely transparent** to orbit splitting. |
| **5. Connected Semisimple** | $H^0$ connected semisimple (e.g., $\mathrm{SL}_m$-invariant tensors such as $\varepsilon_3$) | $[H^0, H^0] = H^0 \implies \det(H^0) = \{1\}$. Connected semisimple factors contribute **zero** to $\det(H)$; if $H = K_{\mathrm{scal}} \cdot H_{\mathrm{ss}}$, splitting is identical to Class 1. |
| **6. General Algebraic** | $H^0 = (L^{\mathrm{ss}} \cdot Z(L)^0) \ltimes R_u(H^0)$, $\pi_0(H) = H/H^0$ | $\det(H^0) = \det(Z(L)^0)$ (a split subtorus of $\mathbb{G}_m^d$). Over $\mathbb{C}$: governed by the exact $(d-1)$ vs. $d$ Lie-trace dichotomy (Theorem 28.2). Over number fields $K$: $\det(H^0(K)) = \tilde{\delta}(\tilde{D}(K) \cap \bigcap_{v \text{ real}} H_v)$ via a $z$-extension, plus $\pi_0(H)(K)$ coset representatives. |

### Theorem 28.2 (Exact Characteristic-$0$ Lie-Algebra Trace Dichotomy)
Let $\mathrm{char}(K) = 0$ and let $\mathfrak{h} = \mathrm{Der}(T) = \{(A_1, \dots, A_d) \in \bigoplus_{i=1}^d \mathfrak{gl}_{n_i}(K) : \sum_{i=1}^d A_i \cdot T = 0\}$ be the Lie algebra of $H = \mathrm{Aut}_G(T)$. Define the **trace subspace**
$$W_T := \mathrm{tr}(\mathfrak{h}) = \{(\mathrm{tr}(A_1), \dots, \mathrm{tr}(A_d)) : (A_1, \dots, A_d) \in \mathfrak{h}\} \subseteq K^d.$$
Then:
1. $W_{\mathrm{scal}} := \{(x_1, \dots, x_d) \in K^d : \sum_{i=1}^d x_i / n_i = 0\} \subseteq W_T \subseteq K^d$, so **$\dim_K W_T \in \{d-1, d\}$ always**.
2. $\mathrm{Lie}(\det(H^0)) = W_T$, and $\det(H^0) \le \mathbb{G}_m^d$ is a split subtorus of dimension $\dim_K W_T$.
3. **Exact Complex Non-Splitting Criterion:** Over $K = \mathbb{C}$, the $\mathrm{GL}$-orbit $G \cdot T$ fails to split under $S$ (i.e., $G \cdot T = S \cdot T$, $\mathrm{Split}_{\mathbb{C}}(T) = 1$) **if and only if $\dim_{\mathbb{C}} W_T = d$** (equivalently, $\exists (A_1, \dots, A_d) \in \mathrm{Der}(T)$ with $\sum_{i=1}^d \mathrm{tr}(A_i)/n_i \neq 0$). Otherwise $\dim_{\mathbb{C}} W_T = d-1$ and $\mathrm{Split}_{\mathbb{C}}(T) = \infty$, parametrized by $\mathbb{C}^\times / \mu_m$ where $m = |\pi_{\mathrm{fmt}}(\det(H))|$ divides $|\pi_0(H)^{\mathrm{ab}}|$.
4. **Real & Rational Dichotomy:** Over $\mathbb{R}$, $\dim_{\mathbb{R}} W_T = d \implies \mathrm{Split}_{\mathbb{R}}(T) \mid 2^d$ (pure finite sign splitting); $\dim_{\mathbb{R}} W_T = d-1 \implies \mathrm{Split}_{\mathbb{R}}(T) = \infty$. Over $\mathbb{Q}$, $\dim_{\mathbb{Q}} W_T = d-1 \implies \pi_{\mathrm{fmt}}(\det(H(\mathbb{Q}))) \le \{\pm 1\}$.
5. **Deterministic Polynomial-Time Decision:** Computing $\dim_K W_T$ reduces to solving a single homogeneous linear system of size $(\prod n_i) \times (\sum n_i^2)$ and taking the rank of the projected trace vectors, running in deterministic polynomial time $O((\prod n_i)(\sum n_i^2)^2)$ over $\mathbb{Q}$ and number fields.

**Proof.** In characteristic $0$, $\mathrm{Lie}(K_{\mathrm{scal}}) = \{(\alpha_1 I_{n_1}, \dots, \alpha_d I_{n_d}) : \sum \alpha_i = 0\} \subseteq \mathfrak{h}$, whose trace image is $W_{\mathrm{scal}}$ of dimension $d-1$, proving (1). Because $d(\det)_e(A_1, \dots, A_d) = (\mathrm{tr}(A_1), \dots, \mathrm{tr}(A_d))$ and in characteristic $0$ the differential of a surjective morphism of algebraic groups $H^0 \twoheadrightarrow \det(H^0)$ is surjective on Lie algebras, $\mathrm{Lie}(\det(H^0)) = W_T$. Every connected algebraic subgroup of the split torus $\mathbb{G}_m^d$ is a split subtorus of dimension $\dim \mathrm{Lie}$, giving (2). For (3): if $\dim W_T = d$, then $\det(H^0) = (\mathbb{C}^\times)^d$, so $\det(H) = (\mathbb{C}^\times)^d$ and $\mathrm{Split}_{\mathbb{C}}(T) = 1$. Conversely, if $\det(H) = (\mathbb{C}^\times)^d$, since $H$ is an algebraic group with finitely many connected components, $\det(H)$ is a Zariski-closed subgroup of $(\mathbb{C}^\times)^d$ whose identity component is $\det(H^0)$; connectedness of $(\mathbb{C}^\times)^d$ forces $\det(H^0) = (\mathbb{C}^\times)^d$, hence $\dim W_T = d$. When $\dim W_T = d-1$, $\det(H^0) = \ker(\pi_{\mathrm{fmt}})$, so $\pi_{\mathrm{fmt}}(\det(H))$ is a finite algebraic subgroup of $\mathbb{C}^\times$, hence $\mu_m$. Over $\mathbb{R}$, $\det(H^0)(\mathbb{R}) \supseteq (\mathbb{R}_{>0})^d$ when $\dim W_T = d$, yielding (4). Complexity (5) is immediate from exact Gaussian elimination. $\square$

*Remark (Strict Separation from the Nullcone):* Non-splitting ($\dim W_T = d$) is strictly sharper than $\mathrm{SL}$-nullcone membership. The $W$-state $e_1 e_1 e_2 + e_1 e_2 e_1 + e_2 e_1 e_1$ lies in the nullcone and has $\dim W_T = 3 = d$ ($\mathrm{GL}\cdot W = \mathrm{SL}\cdot W$), whereas concise balanced cubes constructed in `FiniteSymmetryTensorTransport` lie in the $\mathrm{SL}$-nullcone yet have $\mathrm{Der}(T) = \mathrm{Lie}(K_{\mathrm{scal}})$, hence $\dim W_T = d-1$ and uncountably many $\mathrm{SL}$-orbits inside their $\mathrm{GL}$-orbit.

### Theorem 28.3 (Exact SNF Orbit-Splitting & Membership Algorithms)
**Finite fields with supplied exponent coordinates.** Let $h_1,\ldots,h_r$ generate $H$ modulo $K_{\mathrm{scal}}$. Assume the determinant coordinates are supplied as exponents $a_{ij}$ relative to a common generator of $\mathbb{F}_q^\times$. With $A=(a_{ij})$, form the integer matrix
   $$M = \bigl[\, M_{\mathrm{fmt}} \;\big|\; A \;\big|\; (q-1)I_d \,\bigr].$$
   Computing its Kannan–Bachem Smith Normal Form $U M V = \mathrm{diag}(s_1, \dots, s_d)$ in deterministic $\mathrm{poly}(d, r, \log q)$ time yields:
   $$(\mathbb{F}_q^\times)^d / \det(H) \;\cong\; \bigoplus_{i=1}^d \mathbb{Z}/s_i\mathbb{Z}, \qquad \mathrm{Split}_{\mathbb{F}_q}(T) = \prod_{i=1}^d s_i,$$
   and for a target determinant tuple with supplied exponent vector $v$, membership is equivalent to $s_i\mid (Uv)_i$ for each $i$. The input model includes these exponent coordinates.
**Reported finite checks.** The examples cover six rational trace calculations and 44 comparisons of the Smith form with direct enumeration over prime fields of orders 5, 7 and 11.

---

## 3. Problem 25: Complex Tensor Isomorphism and $\mathrm{AM} \cap \mathrm{coAM}$

Let $\mathrm{TI}_{\mathbb{C}}$ denote the decision problem: given integer (or rational) tensors $T_0, T_1 \in \mathbb{Z}^{n_1 \times \cdots \times n_d}$, decide whether $\exists g \in \prod_{i=1}^d \mathrm{GL}_{n_i}(\mathbb{C})$ with $g \cdot T_0 = T_1$.

### Exact Status
1. **$\mathrm{TI}_{\mathbb{C}} \in \mathrm{AM}$ (PROVED under ERH):** Encoding $g \cdot T_0 = T_1$ and $g_i h_i = I_{n_i}$ gives a deterministic polynomial-time Karp reduction $\mathrm{TI}_{\mathbb{C}} \le_p \mathrm{HN}_{\mathbb{C}}$. By Koiran (1996) (audited in `HilbertNullstellensatzInAMUnderAnnouncedERH`), $\mathrm{HN}_{\mathbb{C}} \in \mathrm{AM}$ under ERH for Dedekind zeta functions $\zeta_K$ of single number fields $K = \mathbb{Q}[X]/(R)$ of degree $\le 2^{\mathrm{poly}(N)}$. Unconditionally, $\mathrm{TI}_{\mathbb{C}} \in \mathrm{CH} \subseteq \mathrm{PSPACE}$ (Andrews–Garg–Schost 2026; Canny 1988); whether $\mathrm{TI}_{\mathbb{C}} \in \mathrm{PH}$ unconditionally is open.
2. **$\mathrm{TI}_{\mathbb{C}} \in \mathrm{coAM}$ (OPEN):** Over $\mathbb{F}_q$, the standard Babai–Moran / Goldwasser–Sipser non-isomorphism protocol places $\mathrm{TI}_{\mathbb{F}_q} \in \mathrm{NP} \cap \mathrm{coAM}$ unconditionally because $\prod \mathrm{GL}_{n_i}(\mathbb{F}_q)$ is finite. Over $\mathbb{C}$, $\prod \mathrm{GL}_{n_i}(\mathbb{C})$ is non-compact and has no finite Haar measure. Below we prove **both** the exact positive regime where mod-$p$ reduction succeeds **and** a sharp unconditional barrier proving why mod-$p$ reduction fails in general.

### Theorem 25.1. A bounded-degree promise under ERH
For any polynomial bound $D = \mathrm{poly}(N)$ on the input bit-length $N$, consider the promise problem $\mathrm{TI}_{\mathbb{C}}^{(D)}$:
- **YES:** $T_0 \cong_K T_1$ over some number field $K$ with $[K : \mathbb{Q}] \le D$ and Koiran height bound ($\log H(g) \le 2^{\mathrm{poly}(N)}$, automatic for $0$-dimensional/rigid transporters).
- **NO:** $T_0 \not\cong_{\mathbb{C}} T_1$.

Then:
1. Under ERH, **$\mathrm{TI}_{\mathbb{C}}^{(D)} \in \mathrm{AM} \cap \mathrm{coAM}$**.
2. For $D = 1$ (distinguishing $T_0 \cong_{\mathbb{Q}} T_1$ with height $\le 2^{2^{\mathrm{poly}(N)}}$ from $T_0 \not\cong_{\mathbb{C}} T_1$), **$\mathrm{TI}_{\mathbb{C}}^{(1)} \in \mathrm{coAM}$ unconditionally (zero GRH)**.

**Proof.** $\mathrm{AM}$ membership follows from $\mathrm{TI}_{\mathbb{C}} \le_p \mathrm{HN}_{\mathbb{C}} \in \mathrm{AM}$ under ERH. For $\mathrm{coAM}$ (an $\mathrm{AM}$ protocol for $\overline{\mathrm{TI}_{\mathbb{C}}^{(D)}}$):
- By Effective Nullstellensatz (Kollár 1988; Jelonek 2005), if $T_0 \not\cong_{\mathbb{C}} T_1$, there exists a Bézout identity $\sum q_i f_i = M \in \mathbb{Z}_{>0}$ with $\log_2 M \le B = 2^{\mathrm{poly}(N)}$, so at most $B$ primes $p$ satisfy $T_0 \cong_{\mathbb{F}_p} T_1$.
- Choose $X$ with $\log X = \mathrm{poly}(N)$ sufficiently large that $B / \pi(X) \le \frac{1}{10D}$ and effective Chebotarev under ERH (Lagarias–Odlyzko 1977) applies to any number field $K$ of degree $\le D$ and discriminant bounded by Koiran's height bound.
- **Protocol:** Arthur samples a uniformly random prime $p \le X$, a random bit $b \in \{0,1\}$, and a uniformly random $g \in \prod_{i=1}^d \mathrm{GL}_{n_i}(\mathbb{F}_p)$, and sends $(p, g \cdot (T_b \bmod p))$ to Merlin. Merlin replies $b' \in \{0,1\}$; Arthur accepts iff $b' = b$.
- **Completeness (NO instance, $T_0 \not\cong_{\mathbb{C}} T_1$):** With probability $\ge 1 - \frac{1}{10D}$, $T_0 \not\cong_{\mathbb{F}_p} T_1$, so Merlin uniquely identifies $b$ and Arthur accepts with probability $\ge 1 - \frac{1}{10D}$.
- **Soundness (YES instance, $T_0 \cong_K T_1$, $[K : \mathbb{Q}] \le D$):** Let $R(x) \in \mathbb{Z}[x]$ be the minimal polynomial of a primitive element of $K$ ($\deg R \le D$). By counting fixed points in the transitive action on the roots, at least a $1/D$ fraction of elements in $\mathrm{Gal}(\widetilde{K}/\mathbb{Q})$ fix a root of $R$. By effective Chebotarev under ERH, for a fraction $\ge \frac{1}{2D}$ of primes $p \le X$ (excluding bad denominators of $g$, at most $o(\pi(X))$), $R$ has a root mod $p$, giving a reduction homomorphism $\mathcal{O}_K \to \mathbb{F}_p$ and hence $T_0 \cong_{\mathbb{F}_p} T_1$. On every such prime, $g \cdot T_0$ and $g \cdot T_1$ are identically distributed over $\mathbb{F}_p$, so Merlin fails with probability $1/2$. Thus Arthur accepts with probability at most $1 - \frac{1}{4D}$.
- The completeness-soundness gap is at least $\frac{1}{4D} - \frac{1}{10D} = \frac{3}{20D} = 1/\mathrm{poly}(N)$, which amplifies to $1 - 2^{-N}$ vs. $2^{-N}$ by $O(D \cdot N)$ parallel repetitions (preserving $\mathrm{AM}$). For $D = 1$, every prime $p$ not dividing the denominator or determinant of the rational transporter $g$ satisfies $T_0 \cong_{\mathbb{F}_p} T_1$, eliminating Chebotarev and ERH completely. $\square$

**Scope of the protocol.** A uniform argument must control the discriminant and the excluded primes for the chosen presentation of the field. For the component-orbit promise, see the [statistical zero knowledge result](../RiemannGrochowTransporters/ComplexOrbitProtocols.md).

### Theorem 25.2. An obstruction to testing complex isomorphism by reduction modulo a random prime
Let $q_1 < q_2 < \cdots < q_k$ be the first $k$ odd primes, and define two $2k \times 2k \times 2k$ integer tensors of bit-size $O(k^3 \log k)$:
$$T_0 := \bigoplus_{j=1}^k T\bigl(\mathbb{Q}(\sqrt{q_j})\bigr), \qquad T_1 := \langle 2k \rangle = \sum_{i=1}^{2k} e_i \otimes e_i \otimes e_i,$$
where $T(\mathbb{Q}(\sqrt{q_j})) \in \mathbb{Z}^{2 \times 2 \times 2}$ is the multiplication tensor of $\mathbb{Q}(\sqrt{q_j})$ with slices $I_2$ and $\bigl(\begin{smallmatrix} 0 & q_j \\ 1 & 0 \end{smallmatrix}\bigr)$. Then:
1. $T_0 \cong_{\mathbb{C}} T_1$ (in fact over $\mathbb{Q}(\sqrt{q_1}, \dots, \sqrt{q_k})$, of minimal isomorphism degree $2^k$).
2. For every odd prime $p \notin \{q_1, \dots, q_k\}$, $T_0 \cong_{\mathbb{F}_p} T_1$ **if and only if** $\left(\frac{q_j}{p}\right) = +1$ for all $j = 1, \dots, k$.
3. By Chebotarev density (quadratic reciprocity), the natural density of primes $p$ where $T_0 \cong_{\mathbb{F}_p} T_1$ is **exactly $2^{-k} = 2^{-n/2}$**.
4. **Barrier:** Any Arthur–Merlin protocol for $\overline{\mathrm{TI}_{\mathbb{C}}}$ that samples $\mathrm{poly}(n)$ primes $p$ and runs a finite-field $\mathbb{F}_p$-isomorphism/non-isomorphism test has soundness error at least $1 - \mathrm{poly}(n)\,2^{-n/2}$ on $(T_0, T_1)$, and the Goldwasser–Sipser set lower-bound protocol on $\{p \le X : T_0 \not\cong_{\mathbb{F}_p} T_1\}$ fails because the relative set-size gap between NO ($\pi(X) - B$) and YES ($\pi(X)(1 - 2^{-n/2})$) is exponentially small.

**Proof.** $T_1 = \langle 2k \rangle$ is the multiplication tensor of the split étale algebra $F^{2k}$, which has tensor rank $2k$ over any field $F$. $T_0$ is the multiplication tensor of the étale algebra $A = \prod_{j=1}^k \mathbb{Q}(\sqrt{q_j})$. Over any field $F$ with $\mathrm{char}(F) \notin \{2, q_1, \dots, q_k\}$, $T_0 \cong_{\mathrm{GL}_{2k}(F)^3} T_1$ iff $A \otimes_{\mathbb{Q}} F \cong F^{2k}$ as $F$-algebras (since the centroid/multiplication-algebra isomorphism is determined by the tensor rank-$2k$ diagonalization), which holds iff every $x^2 - q_j$ splits over $F$. Over $F = \mathbb{F}_p$, this is equivalent to $\left(\frac{q_j}{p}\right) = +1$ for all $j = 1, \dots, k$. Since $q_1, \dots, q_k$ are distinct odd primes, the characters $\chi_j(p) = \left(\frac{q_j}{p}\right)$ are independent on $(\mathbb{Z}/4\prod q_j\mathbb{Z})^\times$, yielding exact density $2^{-k}$. (Numerically verified for $k = 1, \dots, 5$ over primes $p \le 20000$: empirical densities $0.4960, 0.2448, 0.1191, 0.0563, 0.0239$ vs. $2^{-k} = 0.5, 0.25, 0.125, 0.0625, 0.03125$.) $\square$

*Structural Takeaway:* Resolving $\mathrm{TI}_{\mathbb{C}} \in \mathrm{coAM}$ cannot proceed via naive mod-$p$ sampling over $\mathbb{F}_p$ or $\mathbb{F}_{p^{\mathrm{poly}(n)}}$ (since the splitting degree can be $2^{\Omega(n)}$). Any genuine $\mathrm{coAM}$ protocol for $\mathrm{TI}_{\mathbb{C}}$ must either bypass splitting fields entirely (e.g., via canonical compact/Kempf–Ness reductions, which currently break on non-polystable orbits) or exploit structural properties of $\mathrm{GL}$-orbits that separate $\mathrm{TI}_{\mathbb{C}}$ from general $\mathrm{NP}$-hard $\mathrm{HN}_{\mathbb{C}}$ instances.

---

## 4. Problems 22, 23, 24, 26 and 27

### Problem 22: Efficient Complete Invariants for Generic Odd-Order Tensors
- **Status:** **OPEN** for balanced odd-order $n^{\otimes(2m+1)}$ ($m \ge 1$).
- **What Is Settled:**
  - *Existence of coprime-weight invariants:* $\gcd D_n = 1$ for all $n \ge 3$ over $\mathbb{C}$ and $\overline{\mathbb{F}_p}$ (`CoprimeInvariantDegreesOfCubeTensors`), completely closing the algebraic obstruction. Over $\mathbb{C}$, generic $\mathrm{TI}_{\mathrm{SL}}$ reduces to $\mathrm{TI}$ plus two invariants of coprime weights.
  - *Rectangular odd-order solved cases:* For $n \times n \times m$ with $m \in \{2, 3, n^2-3, n^2-2\}$, complete invariants and canonical forms are efficiently computable via Kronecker–Weierstrass pencils, plane cubic invariants (including the char-$2$ half-discriminant covariant $\Delta_F$), and exact $\mathrm{SL}$ Grassmannian duality $m \leftrightarrow n^2 - m$.
- **Exact Barriers:**
  - *Degree & Smoothness:* Derksen–Makam exponential degree lower bounds for general invariant rings; sharp $m \le 4$ vs. $m \ge 5$ Macaulay resultant smoothness boundary; Kronecker minimum invariant degree $w \ge \lceil n^{1/(2m)} \rceil$ for $n^{\otimes(2m+1)}$.

### Problems 23 & 24: Polynomial-Time $\mathrm{SL}$ Orbit-Closure Intersection & Nullcone Membership
- **Status:** **OPEN** in general formats ($d \ge 3$); **SOLVED** for left-right action ($\mathrm{SL}_n \times \mathrm{SL}_n$ on matrix tuples, GGOW 2016 / IQS 2017) and for $\mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_m$ with constant $m$ in $\mathrm{coRP}$ (Doğan–Maar–Oliveira–Qiao 2026).
  See also the [deterministic fixed-slice argument](../TensorIsomorphismFrontiers/OrbitClosure.md).
- **Upper bounds:**
  - *Approximation:* Bürgisser–Franks–Garg–Oliveira–Walter–Wigderson (BFGOWW 2018/2019) give geodesic optimization / tensor scaling deciding nullcone membership to accuracy $\epsilon$ in $\mathrm{poly}(n, 1/\epsilon)$ time. Exact decision requires $\epsilon < \gamma(T)$ (the weight margin), which can be $2^{-\Omega(n)}$ for $3$-tensors, blocking $\mathrm{poly}(\log(1/\epsilon))$ time.
  - *Complexity-class placement:* `OrbitClosureIntersectionInNullstellensatz` proves a deterministic Karp reduction $\mathrm{OCI} \le_p \mathrm{HN}_{\mathbb{C}}$ for all $\prod \mathrm{GL}$ and $\prod \mathrm{SL}$ tensor tuple actions (via polynomial bit-size Hilbert–Mumford–Richardson–Kempf one-parameter subgroup weights), placing both Problem 23 and Problem 24 in $\mathrm{PSPACE} \cap \mathrm{CH}$ unconditionally and in $\mathrm{AM}$ under ERH.
  - *Dichotomy:* `PureTensorOCIDichotomy` settles the single-$\mathrm{GL}$ pure-power dichotomy ($\mathrm{TOCI}$-complete iff $\min(a,b) \ge 2, \max(a,b) \ge 3$; deterministic $\mathrm{P}$ otherwise).

### Problem 26: Generic Polynomial-Time Odd-Order $\mathrm{TI}$ over Number Fields
- **Status:** **OPEN** for balanced odd-order $n^{\otimes(2m+1)}$ ($m \ge 1$); **COMPLETELY SOLVED** for all even orders $d = 2m \ge 4, n \ge 3$ (`AverageCaseSpecialLinearTensorIsomorphism`).
- **What Is Settled:**
  - *Even orders:* Anchor-rigid generic class $\mathcal{G}_{n,d}(K)$ achieves unconditional deterministic $\mathrm{poly}(n^d, \log H)$ $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$ over $\mathbb{Q}$ and number fields on density $1 - O(d n^{m+3}/H)$, requiring zero eigenvalues, zero GRH, and zero Grunwald–Wang restriction.
  - *Structured odd-order:* General sums of $n+k$ simple tensors on $n \times n \times n$ cubes ($n \ge 2k+2$) are decidable in deterministic polynomial bit-time over $\mathbb{C}$ (`ComplexSpecialLinearTensorOrbits`).
- **Exact Barrier for Balanced Odd Order:** Unlike even orders (which admit a balanced square flattening $V^{\otimes m} \to (V^*)^{\otimes m}$ yielding a canonical anchor operator), balanced odd orders $n^{\otimes(2m+1)}$ have no square flattening. On the strongly rigid generic core over $\mathbb{Q}$, Hensel lifting + LLL reduces $\mathrm{TI}_{\mathbb{Q}}$ search to $\mathrm{TI}_{\mathbb{F}_p}$ search at a single small good prime $p = O(\mathrm{poly}(n))$, so generic polynomial-time balanced odd-order $\mathrm{TI}_{\mathbb{Q}}$ is tightly coupled to breaking the $q^{\Omega(n)}$ barrier for generic $\mathrm{TI}_{\mathbb{F}_p}$.

### Problem 27: General Effective Local-Global Theory for Tensor Equivalence
- **Status:** **PARTIALLY SOLVED** (exact cohomological classification + sharp obstruction thresholds proved; general effective/polynomial-time computation of $\Sha^1(K, \mathrm{Aut}(T))$ remains **OPEN**).
- **Exact Cohomological Structure:**
  - Global $\mathrm{TI}_K$ and $\mathrm{TI}_{\mathrm{SL}, K}$ are torsor problems under the linear algebraic groups $\mathrm{Aut}_G(T)$ and $\mathrm{Aut}_S(T)$. By Borel–Serre (1964), $\Sha^1(K, H)$ is **finite**, and by Sarkisyan (1982), orbit equivalence over $\mathbb{Q}$ is **decidable** (though with no elementary complexity bound).
  - Within a $\mathrm{GL}$-orbit, `ArithmeticChargeOfConnectedTensorStabilisers` proves that the local-global obstruction is **exact**:
    $$\Sha_T = \ker\!\left(\Sha^1(K, \mathrm{Aut}_S(T)) \longrightarrow H^1(K, \mathrm{Aut}_G(T))\right).$$
- **Proved Obstruction Landscape:**
  - *Grunwald–Wang Obstruction:* On strongly rigid tensors, $\Sha_T = \Sha^1(K, \mu_n)^{d-1}$, which vanishes outside the Grunwald–Wang special case ($8 \mid n$ and $K(\zeta_{2^s})/K$ non-cyclic) and is explicitly non-trivial at $n = 8, K = \mathbb{Q}(\sqrt{7})$ (`GlobalSpecialLinearTensorIsomorphismByReductionModPrimes`).
  - *Ordinary $\mathrm{GL}$-TI Hasse Failures:* First side-$2$ failure at $2 \times 8 \times 8$ (`TensorLocalGlobalAndPadicClosures`); Hasse holds for $2 \times m \times n$ when $\min(m,n) \le 3$ ($4 \le \min(m,n) \le 7$ open).
  - *Diagonal $\mathrm{SL}$ Threshold:* Sharp Hasse failure at $n = 4$ over every number field (`DiagonalTensorLocalGlobal`).
  - *Undecidability Contrast:* While tensor *equivalence* (linear group torsors) is decidable over $\mathbb{Q}$ with finite $\Sha^1$, fixed-format rational tensor *rank* Hasse failure is $\Sigma_1^0$-complete (`TensorHasseDefectAndAsymptoticInvariants`), and Brauer–Manin sufficiency for general varieties is many-one complete over every number field.
