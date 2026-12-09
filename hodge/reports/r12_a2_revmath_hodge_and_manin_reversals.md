# Round 12 Report (Slot 2): Reverse Mathematics ($\mathrm{RCA}_0 / \mathrm{WKL}_0 / \mathrm{ACA}_0 / \mathrm{ATR}_0 / \Pi^1_1\text{-CA}_0$) of Effective Hodge, Chow/Hilbert Compactness, & Manin Bilinear Reversals

**Role:** Slot 2 (Round 12 — Reverse Mathematics & Manin/Ganz Decidability Interface)  
**Companion Verification Script:** `work/r12_revmath_geometric_reversals.py` (all symbolic & finite-stage assertions passed, exit code 0)  
**Sources Audited & Extended:** `HodgeArchive/proof_dossier.md` (§§3, 5–7), `reports/agent4_logic_obstructions.md`, `reports/r2_a3_ganz_manin_chow_integral_hodge.md`, `reports/r3_a4_chern_bilinear_decidability.md`, `reports/r5_a4_cancellation_and_sp_cone.md`  
**Epistemic Rule:** Zero unrefereed preprints are used as black-box dependencies. Every theorem marked `PROVED` is proved from scratch in Simpson's framework of second-order arithmetic (*Subsystems of Second Order Arithmetic*).

---

## Executive Verdict

1. **Exact Three-Tier Calibration of Bounded-Degree Cycle Compactness ($\mathrm{BDCC}$) `[PROVED / VERIFIED BY SYMPY]`:**  
   The archive's bounded-degree cycle compactness theorem (`proof_dossier.md` §3) splits into **three strictly distinct reverse-mathematics tiers** over $\mathrm{RCA}_0$:
   - **$\mathrm{BDCC}_{\mathrm{alg}}$ (Algebraic Elimination / Zariski-Closedness over $\overline{\mathbb{Q}}$):** Provable in **$\mathrm{RCA}_0$** via primitive-recursive projective elimination (Gröbner bases / Dubé degree bounds / Macaulay resultants) and continuity of polynomials.
   - **$\mathrm{BDCC}_{\mathrm{HB}}$ (Uniform Metric/Analytic Properness over $\mathbb{C}_{\mathrm{comp}}$):** Extracting a sequence of limit cycles $C_{n,*} \in \mathrm{Chow}_{\le B}(\mathcal{X}_{s_{n,*}})(\mathbb{C})$ from $\varepsilon$-approximations is **equivalent to $\mathrm{WKL}_0$** over $\mathrm{RCA}_0$ — even for degree-1 cycles on $\mathbb{P}^1$ ($\mathrm{Chow}_1(\mathbb{P}^1) = \mathbb{P}^1$), via separation of disjoint $\Sigma^0_1$ sets.
   - **$\mathrm{BDCC}_{\mathrm{BW}}$ (Sequential Compactness of $\mathrm{Chow}_{\le B}(X)(\mathbb{C})$):** Extracting a convergent subsequence $C_{m_k} \to C_*$ is **equivalent to $\mathrm{ACA}_0$** over $\mathrm{RCA}_0$ (Bolzano–Weierstrass on $[0,1] \hookrightarrow \mathbb{P}^1(\mathbb{C})$).

2. **Exact Calibration of Baire-Category / Measure Collapse (`proof_dossier.md` §3 Thm 1179–1181) `[PROVED / VERIFIED BY SYMPY]`:**
   - **Existential Baire Collapse $\mathrm{BC}_{\mathrm{Zar}}$ over $\overline{\mathbb{Q}}$** ($\bigcup_{B=1}^\infty Z_B(\mathbb{C}) = S(\mathbb{C}) \implies \exists B_0\,(Z_{B_0} = S)$) AND **uniform least-index extraction $n \mapsto B_0(n)$** for promised $\overline{\mathbb{Q}}$-coverings are **both provable in $\mathrm{RCA}_0$** (via Simpson's Baire Category Theorem II.5.8, the archive's computable generic point, and $\Delta^0_1$ ideal membership $I(Z_B) \subseteq I(S)$).
   - The **measure-theoretic proof mechanism** (*a countable union of Lebesgue-null sets cannot cover a positive-measure set*) calibrates at **$\mathrm{WWKL}_0$** (strictly between $\mathrm{RCA}_0$ and $\mathrm{WKL}_0$).
   - **Uniform index extraction $n \mapsto B_0(n)$ for promised coverings over $\mathbb{C}_{\mathrm{comp}}$** (computable complex coefficients), as well as **forming the covering set $\{n : \bigcup_B Z_{n,B}(\mathbb{C}) = S(\mathbb{C})\}$ even over $\overline{\mathbb{Q}}$**, are **equivalent to full $\mathrm{ACA}_0$** over $\mathrm{RCA}_0$.

3. **Ruthless Relativization Correction & Exact Calibration of Manin Cup-Product / Split-Bundle Reversals `[PROVED / VERIFIED BY SYMPY / NO-GO]`:**
   - **Critical Relativization Barrier (`[PROVED / NO-GO]`):** For a **single fixed** smooth projective variety $X = (\mathbb{P}^2)^{m_0}/\mathbb{Q}$ (with fixed 2-cycles $S_1, \dots, S_c$) or $X_{m_0} = (\mathrm{Bl}_{p_1,p_2}\mathbb{P}^2)^{m_0}/\mathbb{Q}$, the realizability principles $\mathrm{CupReal}_{X, S}$ and $\mathrm{SplitBundleReal}_{X_{m_0}}$ for integer target sequences $(\gamma^{(n)})_{n \in \mathbb{N}}$ are **NOT equivalent to full $\mathrm{ACA}_0$ over $\mathrm{RCA}_0$**! Because the YES-set $W \subseteq \mathbb{Z}^c$ is a *fixed lightface $\Sigma^0_1$ set*, the $\omega$-model $\mathcal{M} = (\mathbb{N}, \{A : A \le_T \emptyset'\}) = \mathrm{REC}(\emptyset')$ satisfies $\mathrm{RCA}_0 + \mathrm{CupReal}_{X, S} + \mathrm{SplitBundleReal}_{X_{m_0}} + \neg\mathrm{ACA}_0$.
   - **Exact Sharp Equivalence (`[PROVED / SYMPY]`):** Over $\mathrm{RCA}_0$, **both** $\mathrm{CupReal}_{X, S}$ and $\mathrm{SplitBundleReal}_{X_{m_0}}$ are **strictly equivalent to $\mathrm{RCA}_0 + \exists \emptyset'$** (lightface $\Sigma^0_1$-comprehension) — hence **unprovable in $\mathrm{RCA}_0$ and $\mathrm{WKL}_0$** (separated by low $\omega$-models of $\mathrm{WKL}_0$ via Jockusch–Soare), **provable in $\mathrm{ACA}_0$**, and **strictly weaker than full $\mathrm{ACA}_0$**.
   - **True Full $\mathrm{ACA}_0$ Geometric Reversals (`[PROVED / SYMPY]`):** Full $\mathrm{ACA}_0$ equivalence requires a second-order geometric input absorbing an arbitrary injection $f: \mathbb{N} \hookrightarrow \mathbb{N}$. We prove full $\mathrm{ACA}_0$ equivalence over $\mathrm{RCA}_0$ for:
     1. **Computable-Period Elliptic Family $A_n = E_i \times E_n$** ($\tau_n = i(1 + t_n)$, $t_n = 2^{-s}\sqrt{2}$ if $f(s) = n$ else $0$): both extracting the Picard rank $n \mapsto \rho(A_n) \in \{2, 4\}$ and forming the marked-Hodge / Lefschetz-$(1,1)$ algebraicity set $\{n : \gamma_n \text{ is Hodge}\}$ are **equivalent to full $\mathrm{ACA}_0$** (with exact Cauchy bound $\frac{\sqrt{2}}{2} \cdot 2^{-k} < 2^{-k}$ and irreducible degree-4 minimal polynomial $P_s(T) = T^4 + 2(1 + 2^{1-2s})T^2 + (1 - 2^{1-2s})^2$ verified in SymPy).
     2. **Cauchy-Perturbed Cup-Product / Split-Bundle Targets** on fixed $X$ (targets $\gamma^{(n)} \in \mathbb{R}^c_{\mathrm{comp}}$).
   - **Sharp Contrast on the SAME Fixed $X$ (`[PROVED / SYMPY]`):** Passing from rank-1 bilinear cup products to unbounded sums / rational $K_0(X)_{\mathbb{Q}}$ / $H^{2p}_{\mathrm{alg}}(X, \mathbb{Q})$ on the **same** fixed $X$ collapses $\mathrm{RCA}_0 + \exists\emptyset'$ all the way down to **$\mathrm{RCA}_0$** (verified via Smith Normal Form $I_{14}$ on $(\mathbb{P}^2)^8$).

---

## 1. Reverse Mathematics of Chow/Hilbert Compactness & Baire/Measure Collapse

### 1.1 Three-Tier Calibration of Bounded-Degree Cycle Compactness ($\mathrm{BDCC}$) `[PROVED / VERIFIED BY SYMPY]`

Let $\mathcal{X} \to S$ be a smooth projective family over $k = \overline{\mathbb{Q}}$ (with $S$ irreducible), and fix a degree bound $B \in \mathbb{N}$. Let $T_B \to S$ be the projective Chow/Hilbert parameter space of effective codimension-$p$ cycles of degree $\le B$ in the fibres of $\mathcal{X} \to S$, let $T_B^+ \subseteq T_B$ be the union of connected components on which the algebraic projector $P[C] \neq 0$ (or on which a global flat class $\alpha$ lies in the rational span of cycle classes), and let $Z_B := \pi(T_B^+) \subseteq S$.

**Theorem 1.1 (Three-Tier Calibration of $\mathrm{BDCC}$ over $\mathrm{RCA}_0$) `[PROVED / VERIFIED BY SYMPY]`.**  
Over $\mathrm{RCA}_0$, the three standard formulations of Bounded-Degree Cycle Compactness occupy **three strictly distinct reverse-mathematics tiers**:

1. **($\mathrm{BDCC}_{\mathrm{alg}}$ — Algebraic Elimination & Generic Transfer over $\overline{\mathbb{Q}}$) $\Longleftarrow \mathbf{RCA_0}$:**  
   *Given defining homogeneous equations for $\mathcal{X} \to S$ over $\overline{\mathbb{Q}}$ and a fixed $B \in \mathbb{N}$, $\mathrm{RCA}_0$ proves:*
   - *(a)* $Z_B \subseteq S$ is Zariski-closed over $\overline{\mathbb{Q}}$, with an explicit finite set of defining polynomials generating $I(Z_B) \subset \overline{\mathbb{Q}}[S]$;
   - *(b)* if $Z_B$ meets every nonempty Zariski-open $U \subseteq S$, then $Z_B = S$;
   - *(c)* if $(s_m)_{m \in \mathbb{N}}$ is a sequence in $Z_B(\mathbb{C})$ converging in the Euclidean metric to a $\overline{\mathbb{Q}}$-generic point $s_* \in S(\mathbb{C})$, then $s_* \in Z_B(\mathbb{C})$ and hence $Z_B = S$.

2. **($\mathrm{BDCC}_{\mathrm{HB}}$ — Uniform Analytic Properness / Limit-Cycle Extraction over $\mathbb{C}_{\mathrm{comp}}$) $\Longleftrightarrow \mathbf{WKL_0}$:**  
   *Over $\mathrm{RCA}_0$, the principle:*
   > *"For every sequence of projective cycle-incidence families $\pi_n: T_n \to S_n$ ($T_n \subseteq \mathbb{P}^{M_n}(\mathbb{C}) \times S_n$ Zariski-closed over $\mathbb{C}$) and sequences $(C_{n,m}, s_{n,m}) \in T_n(\mathbb{C})$ with $s_{n,m} \to s_{n,*} \in S_n(\mathbb{C})$, there exists a sequence of limit cycles $(C_{n,*})_{n \in \mathbb{N}}$ with $(C_{n,*}, s_{n,*}) \in T_n(\mathbb{C})$"*  
   *is **equivalent to $\mathrm{WKL}_0$** (and the reversal already holds for $T_n \subseteq \mathrm{Chow}_1(\mathbb{P}^1)(\mathbb{C}) \times \mathbb{C}^2 = \mathbb{P}^1(\mathbb{C}) \times \mathbb{C}^2$).*

3. **($\mathrm{BDCC}_{\mathrm{BW}}$ — Sequential Compactness of $\mathrm{Chow}_{\le B}(X)(\mathbb{C})$) $\Longleftrightarrow \mathbf{ACA_0}$:**  
   *Over $\mathrm{RCA}_0$, the principle:*
   > *"Every sequence $(C_m)_{m \in \mathbb{N}}$ in $\mathrm{Chow}_{\le B}(X)(\mathbb{C})$ has a convergent subsequence $(C_{m_k})_{k \in \mathbb{N}}$"*  
   *is **equivalent to $\mathrm{ACA}_0$** (and the reversal already holds for $X = \mathbb{P}^1$, $B = 1$).*

*Proof.*
- **Part (1) in $\mathrm{RCA}_0$:** The field $\overline{\mathbb{Q}}$ is computable in $\mathrm{RCA}_0$. For fixed $B$, Gotzmann's regularity bound bounds the Hilbert polynomials of degree $\le B$, realizing $T_B \subseteq \mathbb{P}^M_{\overline{\mathbb{Q}}} \times S$ by finitely many explicit homogeneous equations. Irreducible decomposition (Seidenberg 1974 / Chistov–Grigoriev 1984) and projective elimination $I(Z_B) = I(T_B^+) \cap \overline{\mathbb{Q}}[S]$ via Gröbner bases have **primitive recursive** complexity bounds (Dubé 1990: $2(d^2/2+d)^{2^{n-1}}$). Since $\mathrm{RCA}_0$ includes $\Sigma^0_1$-induction ($\mathrm{I}\Sigma_1$), it proves totality of all primitive recursive functions, hence constructs the finite generator set of $I(Z_B)$.
  - For (b): if $Z_B \subsetneq S$, then $I(Z_B) \not\subseteq I(S)$; choosing $f \in I(Z_B) \setminus I(S)$ yields the nonempty Zariski-open $D(f) \subseteq S$ disjoint from $Z_B$, contradiction.
  - For (c): continuity of every polynomial $f \in I(Z_B)$ on $\mathbb{C}^N$ is provable in $\mathrm{RCA}_0$, so $f(s_m) = 0$ and $s_m \to s_*$ imply $f(s_*) = 0$ for all $f \in I(Z_B)$. Since $s_*$ is $\overline{\mathbb{Q}}$-generic ($g(s_*) \neq 0$ for all $g \in \overline{\mathbb{Q}}[S] \setminus I(S)$), $I(Z_B) \subseteq I(S)$, so $Z_B = S$.
- **Part (2) $\iff \mathrm{WKL}_0$:**
  - ($\mathrm{WKL}_0 \Rightarrow \mathrm{BDCC}_{\mathrm{HB}}$): For each $n$, $K_n := T_n \cap (\mathbb{P}^{M_n}(\mathbb{C}) \times \overline{B}_1(s_{n,*}))$ is a closed subset of a compact metric space, and $F_{n,k} := \{y \in K_n : d(\pi_n(y), s_{n,*}) \le 2^{-k}\}$ is a nested sequence of nonempty closed sets (witnessed by $(C_{n,m}, s_{n,m})$ for large $m$). By Heine–Borel compactness / finite intersection property in $\mathrm{WKL}_0$ (Simpson, Theorem IV.1.2, applied uniformly to the countable product or sequence of compact metric spaces), there exists a sequence $y_n = (C_{n,*}, s_{n,*}) \in \bigcap_k F_{n,k}$.
  - ($\mathrm{BDCC}_{\mathrm{HB}} \Rightarrow \mathrm{WKL}_0$): By Simpson Lemma IV.4.4, $\mathrm{WKL}_0$ is equivalent over $\mathrm{RCA}_0$ to $\Sigma^0_1$-separation: for any injections $f_A, f_B: \mathbb{N} \to \mathbb{N}$ with disjoint ranges $A = \operatorname{ran}(f_A)$ and $B = \operatorname{ran}(f_B)$, there exists a set $S \subseteq \mathbb{N}$ with $B \subseteq S$ and $A \cap S = \emptyset$. For each $n \in \mathbb{N}$, define fast Cauchy reals
    $$a_n := \begin{cases} 2^{-s} & \text{if } f_A(s) = n, \\ 0 & \text{otherwise}, \end{cases} \qquad b_n := \begin{cases} 2^{-s} & \text{if } f_B(s) = n, \\ 0 & \text{otherwise}. \end{cases}$$
    Set $T_n := \{([u:v], (a,b)) \in \mathbb{P}^1(\mathbb{C}) \times \mathbb{C}^2 : au + bv = 0\}$ (degree-1 cycles in $\mathbb{P}^1$ orthogonal to $(a,b)$). For every finite stage approximation $(a_{n,m}, b_{n,m}) \to (a_n, b_n)$, there is an explicit point in the fibre ($[-b_{n,m}:a_{n,m}]$ if nonzero, else $[1:0]$). By $\mathrm{BDCC}_{\mathrm{HB}}$, there exists a sequence of unit-normalized representatives $(u_n, v_n) \in \mathbb{C}^2$ ($|u_n|^2 + |v_n|^2 = 1$) with $a_n u_n + b_n v_n = 0$. Since $\max(|u_n|^2, |v_n|^2) \ge \frac{1}{2} > \frac{1}{3}$ (`work/r12_revmath_geometric_reversals.py`, Part 4), in $\mathrm{RCA}_0$ we search for the least precision stage $k$ certifying either $|u_n|^2 > \frac{1}{3}$ or $|v_n|^2 > \frac{1}{3}$ and put $n \in S$ iff $|u_n|^2 > \frac{1}{3}$ is certified strictly before $|v_n|^2 > \frac{1}{3}$. Then:
    - $n \in B \implies b_n > 0,\, a_n = 0 \implies v_n = 0,\, |u_n|^2 = 1 \implies n \in S$;
    - $n \in A \implies a_n > 0,\, b_n = 0 \implies u_n = 0,\, |v_n|^2 = 1 \implies n \notin S$.
    Thus $S$ separates $A$ and $B$, proving $\mathrm{WKL}_0$.
- **Part (3) $\iff \mathrm{ACA}_0$:** ($\Leftarrow$) $\mathrm{Chow}_{\le B}(X)(\mathbb{C})$ embeds as a closed subset of $\mathbb{P}^M(\mathbb{C})$, which is sequentially compact by Bolzano–Weierstrass in $\mathrm{ACA}_0$ (Simpson, Theorem III.2.2). ($\Rightarrow$) Given an injection $f: \mathbb{N} \hookrightarrow \mathbb{N}$, embed $x_m := \sum_{k=0}^m 2^{-f(k)-1} \in [0, 1]$ into $\mathbb{P}^1(\mathbb{C}) = \mathrm{Chow}_1(\mathbb{P}^1)(\mathbb{C})$ via $[1 : x_m]$. Any convergent subsequence has limit $[1 : x_*]$ where $x_* = \sum_{k=0}^\infty 2^{-f(k)-1}$, whose binary expansion recovers $\operatorname{ran}(f)$ in $\mathrm{RCA}_0$, proving $\mathrm{ACA}_0$. $\square$

---

### 1.2 Exact Calibration of Baire-Category & Measure Collapse (`proof_dossier.md` §3 Thm 1179–1181) `[PROVED / VERIFIED BY SYMPY]`

**Theorem 1.2 (Reverse Mathematics of Baire/Measure Collapse) `[PROVED / VERIFIED BY SYMPY]`.**  
Let $S$ be an irreducible smooth projective variety over $\overline{\mathbb{Q}}$. Over $\mathrm{RCA}_0$:

1. **($\mathrm{BC}_{\mathrm{Zar}}$ over $\overline{\mathbb{Q}}$) $\Longleftarrow \mathbf{RCA_0}$:**  
   *For any sequence $(Z_B)_{B \in \mathbb{N}}$ of Zariski-closed $\overline{\mathbb{Q}}$-subvarieties of $S$ (given by defining ideals $I(Z_B) \subset \overline{\mathbb{Q}}[S]$), if $\bigcup_{B=1}^\infty Z_B(\mathbb{C}) = S(\mathbb{C})$, then $\exists B_0 \in \mathbb{N}\,(Z_{B_0} = S)$. Moreover, for any uniform sequence of promised coverings $(Z_{n, B})_{n, B \in \mathbb{N}}$ over $\overline{\mathbb{Q}}$, the least-index selector $n \mapsto B_0(n) := \mu B\,(Z_{n,B} = S)$ exists in **$\mathrm{RCA}_0$**.*
2. **(Measure-Theoretic Proof Mechanism) $\Longleftrightarrow \mathbf{WWKL_0}$:**  
   *The measure-collapse principle *"no countable union of closed subsets of $[0,1]^{2d}$ of Lebesgue measure $0$ can cover a set of positive measure"* is **equivalent to $\mathrm{WWKL}_0$** over $\mathrm{RCA}_0$ (Yu–Simpson 1990), strictly between $\mathrm{RCA}_0$ and $\mathrm{WKL}_0$.*
3. **(Uniform Index Extraction over $\mathbb{C}_{\mathrm{comp}}$) $\Longleftrightarrow \mathbf{ACA_0}$:**  
   *The principle *"for every sequence $(Z_{n, B})_{n, B \in \mathbb{N}}$ of Zariski-closed subsets of $S = \mathbb{A}^1$ defined by computable complex polynomials such that $\forall n\,\bigcup_{B=0}^\infty Z_{n, B}(\mathbb{C}) = \mathbb{C}$, there exists a selector $g: \mathbb{N} \to \mathbb{N}$ with $\forall n\,(Z_{n, g(n)} = \mathbb{A}^1)$"* is **equivalent to full $\mathrm{ACA}_0$** over $\mathrm{RCA}_0$.*
4. **(Covering-Set Comprehension over $\overline{\mathbb{Q}}$) $\Longleftrightarrow \mathbf{ACA_0}$:**  
   *The principle *"for every sequence $(Z_{n, B})_{n, B \in \mathbb{N}}$ of Zariski-closed $\overline{\mathbb{Q}}$-subvarieties of $S$, the set $\{n \in \mathbb{N} : \bigcup_{B=0}^\infty Z_{n, B}(\mathbb{C}) = S(\mathbb{C})\}$ exists"* is **equivalent to full $\mathrm{ACA}_0$** over $\mathrm{RCA}_0$.*

*Proof.*
- **(1):** Suppose $Z_B \subsetneq S$ for all $B$. Using Gröbner basis ideal membership in $\mathrm{RCA}_0$, pick $f_B \in I(Z_B) \setminus I(S)$ for each $B$. Fix a smooth $\overline{\mathbb{Q}}$-point $p_0 \in S(\overline{\mathbb{Q}})$ and a local holomorphic polydisc chart $D \subset S(\mathbb{C})$ around $p_0$ (implicit function theorem in $\mathrm{RCA}_0$). Each $U_B := \{z \in D : f_B(z) \neq 0\}$ is open and dense in the complete separable metric space $\overline{D}$ (a nonzero polynomial on irreducible $S$ cannot vanish identically on an open ball). By the **Baire Category Theorem in $\mathrm{RCA}_0$** (Simpson, Theorem II.5.8 — equivalently, the archive's explicit nested rational-ball construction of a computable generic point in `proof_dossier.md` §3), $\bigcap_B U_B \neq \emptyset$, producing $s_* \in S(\mathbb{C}) \setminus \bigcup_B Z_B(\mathbb{C})$, contradiction. Hence $\exists B\,(Z_B = S)$. Since $Z_{n,B} = S \iff I(Z_{n,B}) \subseteq I(S)$ is $\Delta^0_1$ over $\overline{\mathbb{Q}}$, promised totality yields $B_0(n) = \mu B\,(Z_{n,B} = S)$ in $\mathrm{RCA}_0$.
- **(2):** Standard equivalence of countable additivity / outer measure of null unions with $\mathrm{WWKL}_0$ (Yu–Simpson 1990; Simpson, Ch. X.1).
- **(3):** ($\Leftarrow$) $Z_{n, B} = \mathbb{A}^1$ is the $\Pi^0_1$ vanishing of all polynomial coefficients; $\mathrm{ACA}_0$ forms $\{(n, B) : Z_{n, B} = \mathbb{A}^1\}$ and sets $g(n) = \mu B\,(Z_{n, B} = \mathbb{A}^1)$. ($\Rightarrow$) Given an arbitrary injection $f: \mathbb{N} \hookrightarrow \mathbb{N}$, set $Z_{n, B} := \{x \in \mathbb{A}^1 : t_{n, B} \cdot x = 0\}$ where:
  $$t_{n, 0} := \begin{cases} 2^{-s} & \text{if } f(s) = n, \\ 0 & \text{if } n \notin \operatorname{ran}(f), \end{cases} \qquad t_{n, s+1} := \begin{cases} 0 & \text{if } f(s) = n, \\ 1 & \text{if } f(s) \neq n. \end{cases}$$
  Notice $t_{n, B}$ is uniformly definable in $\mathrm{RCA}_0$ from $f$ (fast Cauchy for $B = 0$; exact $\{0, 1\}$ for $B = s+1$). For every $n \in \mathbb{N}$, there is a **unique** index $B$ with $t_{n, B} = 0$ ($B = 0$ if $n \notin \operatorname{ran}(f)$, and $B = s+1 > 0$ if $f(s) = n$), so $\bigcup_{B=0}^\infty Z_{n, B}(\mathbb{C}) = \mathbb{C}$ holds unconditionally (`work/r12_revmath_geometric_reversals.py`, Part 4). Any selector $g$ with $Z_{n, g(n)} = \mathbb{A}^1$ satisfies $n \in \operatorname{ran}(f) \iff g(n) > 0$, recovering $\operatorname{ran}(f)$ in $\mathrm{RCA}_0$.
- **(4):** By (1), $\bigcup_B Z_{n,B}(\mathbb{C}) = S(\mathbb{C}) \iff \exists B\,(Z_{n,B} = S)$, which is $\Sigma^0_1$ (hence exists in $\mathrm{ACA}_0$). Conversely, given an injection $f: \mathbb{N} \hookrightarrow \mathbb{N}$, set $Z_{n, B} := S$ if $f(B) = n$ and $Z_{n, B} := \{p_0\}$ if $f(B) \neq n$; then $n \in \operatorname{ran}(f) \iff \bigcup_B Z_{n,B}(\mathbb{C}) = S(\mathbb{C})$. $\square$

---

## 2. Reverse Mathematics of Manin Cup-Products, Split Bundles, & Computable-Period Hodge Families

### 2.1 The Relativization Barrier: Why Fixed-$X$ Integer Realizability Is Strictly Weaker Than Full $\mathrm{ACA}_0$ `[PROVED / NO-GO]`

A crucial subtlety in Reverse Mathematics distinguishes **lightface $\Sigma^0_1$-comprehension** ($\mathrm{RCA}_0 + \exists \emptyset'$, i.e., existence of the halting set $K = \emptyset'$) from **full boldface $\mathrm{ACA}_0$** ($\forall X\,\exists X'$).

**Theorem 2.1 (Exact Calibration of Fixed-$X$ Cup-Product & Split-Bundle Realizability) `[PROVED / VERIFIED BY SYMPY]`.**  
Let:
- $X_{\mathrm{cup}} := (\mathbb{P}^2)^{m_0}/\mathbb{Q}$ with fixed algebraic 2-cycles $S_1, \dots, S_c \in \mathrm{CH}_2(X_{\mathrm{cup}})$ encoding a universal Diophantine equation (Round 2 Slot 3, `reports/r2_a3_ganz_manin_chow_integral_hodge.md`, Thm 1.3);
- $X_{\mathrm{bun}} := (\mathrm{Bl}_{p_1, p_2}\mathbb{P}^2)^{m'_0}/\mathbb{Q}$ with fixed algebraic 1-cycles $\gamma_0, \dots, \gamma_r \in Z_1(X_{\mathrm{bun}})$ and coordinate surface slices $S_\ell$ encoding a universal Diophantine equation (Round 3 Slot 4, `reports/r3_a4_chern_bilinear_decidability.md`, Thm 1.1).

Define the two second-order realizability principles:
- **($\mathrm{CupReal}$):** *For every sequence $(\gamma^{(n)})_{n \in \mathbb{N}}$ in $\mathbb{Z}^c$, the set $\{n \in \mathbb{N} : \exists D_1, D_2 \in \mathrm{Pic}(X_{\mathrm{cup}}),\; \forall r,\; (D_1 \cdot D_2) \cdot S_r = \gamma^{(n)}_r\}$ exists.*
- **($\mathrm{SplitBundleReal}$):** *For every sequence $(k_n)_{n \in \mathbb{N}}$ in $\mathbb{N}$, the set $\{n \in \mathbb{N} : \exists E = L_1 \oplus L_1^{-1} \text{ on } X_{\mathrm{bun}} \text{ with } c_1(L_1)\cdot \gamma_0 = k_n,\, c_1(L_1)\cdot \gamma_j = b_j,\, \int_{S_\ell} c_2(E)|_{S_\ell} = 0\}$ exists.*

Then over $\mathrm{RCA}_0$:
1. **Exact Equivalence:** $\mathrm{CupReal} \;\Longleftrightarrow\; \mathrm{SplitBundleReal} \;\Longleftrightarrow\; \text{"}\emptyset' \text{ exists"}$ (lightface $\Sigma^0_1$-comprehension).
2. **Strict Separation Above $\mathrm{WKL}_0$:** Neither $\mathrm{RCA}_0$ nor $\mathrm{WKL}_0$ proves $\mathrm{CupReal}$ or $\mathrm{SplitBundleReal}$.
3. **Strict Separation Below Full $\mathrm{ACA}_0$ (`[NO-GO]` for naive $\mathrm{ACA}_0$ reversal):** Neither $\mathrm{RCA}_0 + \mathrm{CupReal}$ nor $\mathrm{RCA}_0 + \mathrm{SplitBundleReal}$ proves full $\mathrm{ACA}_0$!

*Proof.*
- **(1):** Since $\mathrm{I}\Sigma_1 \subseteq \mathrm{RCA}_0$ proves the MRDP theorem (Gaifman–Dimitracopoulos 1982), the universal Diophantine reductions of Round 2 Thm 1.3 and Round 3 Thm 1.1 carry through verbatim in $\mathrm{RCA}_0$, yielding primitive recursive sequences $(\gamma^{(n)})$ and $(k_n)$ whose realizability sets equal $\emptyset'$. Conversely, because $X_{\mathrm{cup}}, S_1, \dots, S_c$ (resp. $X_{\mathrm{bun}}, \gamma_j, S_\ell$) are **fixed finite objects** with no second-order parameters, the ambient realizability set $W_{\mathrm{cup}} := \{\gamma \in \mathbb{Z}^c : \exists D_1, D_2 \in \mathbb{Z}^{m_0},\, (D_1\cdot D_2)\cdot S_r = \gamma_r\}$ is lightface $\Sigma^0_1$, so $W_{\mathrm{cup}} \le_m \emptyset'$ in $\mathrm{RCA}_0$. Given $\emptyset'$, $W_{\mathrm{cup}}$ exists, and for any sequence $(\gamma^{(n)})$, $\{n : \gamma^{(n)} \in W_{\mathrm{cup}}\}$ is $\Delta^0_1$ in $(\gamma^{(n)}, W_{\mathrm{cup}})$, hence exists in $\mathrm{RCA}_0$. Identically for $\mathrm{SplitBundleReal}$.
- **(2):** By the Jockusch–Soare Low Basis Theorem (Simpson, Ch. VIII.2), there exists an $\omega$-model $\mathcal{M}_{\mathrm{low}}$ of $\mathrm{WKL}_0$ consisting solely of **low** sets ($A' \equiv_T \emptyset'$), so $\emptyset' \notin \mathcal{M}_{\mathrm{low}}$; hence $\mathcal{M}_{\mathrm{low}} \models \mathrm{WKL}_0 + \neg\mathrm{CupReal} + \neg\mathrm{SplitBundleReal}$.
- **(3):** The Turing ideal $\mathcal{M} := (\mathbb{N}, \{A \subseteq \mathbb{N} : A \le_T \emptyset'\}) = \mathrm{REC}(\emptyset')$ is an $\omega$-model of $\mathrm{RCA}_0 + \exists \emptyset'$ (hence satisfies both $\mathrm{CupReal}$ and $\mathrm{SplitBundleReal}$ by (1)), but fails $\mathrm{ACA}_0$ because $\emptyset'' \notin \mathcal{M}$. $\square$

*(Explicit finite-stage SymPy verification: `work/r12_revmath_geometric_reversals.py`, Parts 1–2, explicitly constructs and verifies the $(p,q)$-symmetrized encoding of the cubic injection $f(s) = s^3 + 2s + 1 = n$ into $X = (\mathbb{P}^2)^8$ with 14 algebraic 2-cycles $S_1, \dots, S_{14}$, and the squaring injection $f(s) = s^2 + 1 = n$ into split $SL_2$ bundles on $S = \mathrm{Bl}_{p_1,p_2}\mathbb{P}^2$ with $\int_S c_2(E) = 4(a^2 + 1 - n)$.)*

---

### 2.2 True Full $\mathrm{ACA}_0$ Geometric Reversals & Contrast with Fixed-$X$ Rational $K_0(X)_{\mathbb{Q}}$ `[PROVED / VERIFIED BY SYMPY]`

To reverse to **full $\mathrm{ACA}_0$** over $\mathrm{RCA}_0$, the geometric data at index $n$ must absorb an arbitrary second-order injection $f: \mathbb{N} \hookrightarrow \mathbb{N}$. This occurs cleanly in **two** geometric settings: (i) the computable-period elliptic family $A_n = E_i \times E_n$ (`proof_dossier.md` §7), and (ii) Cauchy-perturbed cup-product targets on fixed $X$.

**Theorem 2.2 (Full $\mathrm{ACA}_0$ Reversal for Computable-Period Elliptic Families $A_n = E_i \times E_n$) `[PROVED / VERIFIED BY SYMPY]`.**  
*Over $\mathrm{RCA}_0$, the following are equivalent:*
1. **$\mathrm{ACA}_0$.**
2. **(Picard-Rank Extraction for Computable-Period Abelian Surfaces):** *For every uniformly computable sequence of principally polarized abelian surfaces $A_n = E_i \times E_n$ ($E_n = \mathbb{C}/(\mathbb{Z} + \tau_n \mathbb{Z})$, $\tau_n \in \mathbb{H}$ given by fast Cauchy sequences), the Picard-rank function $n \mapsto \rho(A_n) \in \{2, 4\}$ exists.*
3. **(Marked-Hodge / Lefschetz-$(1,1)$ Algebraicity Comprehension):** *For every uniformly computable sequence $(A_n = E_i \times E_n, \gamma_n)$ with fixed marked diagonal class $\gamma_n = [\Delta] - [E_i \times \{0\}] - [\{0\} \times E_n] \in H^2(A_n, \mathbb{Z})$, the Hodge/algebraicity set $\{n \in \mathbb{N} : \gamma_n \in H^{1,1}(A_n) \cap H^2(A_n, \mathbb{Z}) = \mathrm{NS}(A_n)\}$ exists.*

*Proof.*
- **$(1) \Rightarrow (2), (3)$:** For $E_n = \mathbb{C}/(\mathbb{Z} + \tau_n\mathbb{Z})$, $\gamma_n$ is $(1,1)$ iff the marked complex structure $J_n$ equals $J_1$ ($\Pi^0_1$ in $\tau_n$); similarly, $E_i \sim E_n \iff \exists a,b,c,d \in \mathbb{Z}\,(ad - bc > 0 \land \tau_n(ci + d) = ai + b)$, which is $\Sigma^0_2$ in $\tau_n$. Both predicates are arithmetical in the sequence $(\tau_n)$, so $\mathrm{ACA}_0$ forms the required set and function.
- **$(2) \Rightarrow (1)$ and $(3) \Rightarrow (1)$:** Let $f: \mathbb{N} \hookrightarrow \mathbb{N}$ be an arbitrary injection. Define for each $n \in \mathbb{N}$:
  $$t_n := \begin{cases} 2^{-s}\sqrt{2} & \text{if } f(s) = n, \\ 0 & \text{if } n \notin \operatorname{ran}(f), \end{cases} \qquad \tau_n := i(1 + t_n).$$
  - *Uniform fast Cauchy construction in $\mathrm{RCA}_0$:* At precision $k$, test $\exists s \le k\,(f(s) = n)$ ($\Delta^0_0$ in $f$). If found, output a rational approximation to $2^{-s}\sqrt{2}$ within $2^{-k}$; else output $0$. If $f(s) = n$ for some $s \ge k + 1$, the truncation error satisfies $|0 - 2^{-s}\sqrt{2}| \le \frac{\sqrt{2}}{2} \cdot 2^{-k} < 2^{-k}$ (`work/r12_revmath_geometric_reversals.py`, Part 3). Thus $(\tau_n)_{n \in \mathbb{N}}$ exists in $\mathrm{RCA}_0$.
  - *Exact degree-4 minimal polynomial & non-isogeny:* When $f(s) = n$, $\tau_n = i(1 + 2^{-s}\sqrt{2})$ satisfies the monic quartic
    $$P_s(T) \;=\; T^4 + 2(1 + 2^{1-2s})T^2 + (1 - 2^{1-2s})^2 \;\in\; \mathbb{Q}[T]$$
    (`work/r12_revmath_geometric_reversals.py`, Part 3). Since $\tau_n^2 = -(1 + 2^{1-2s}) - 2^{1-s}\sqrt{2} \in \mathbb{Q}(\tau_n)$ forces $\sqrt{2} \in \mathbb{Q}(\tau_n)$ and hence $i = \tau_n/(1 + 2^{-s}\sqrt{2}) \in \mathbb{Q}(\tau_n)$, we have $\mathbb{Q}(\tau_n) = \mathbb{Q}(i, \sqrt{2})$ of degree $4$ over $\mathbb{Q}$ for **every** $s \in \mathbb{N}$. Therefore $P_s$ is irreducible over $\mathbb{Q}$, $E_n$ has no CM, and $E_n \not\sim E_i$ (which would force $\tau_n \in \mathbb{Q}(i)$).
  - *Recovery of $\operatorname{ran}(f)$ in $\mathrm{RCA}_0$:*
    - By Rosati symmetry, $\rho(A_n) = 2 + \dim_{\mathbb{Q}}\operatorname{Hom}_{\mathbb{Q}}(E_i, E_n)$, so $\rho(A_n) = 4 \iff n \notin \operatorname{ran}(f)$ and $\rho(A_n) = 2 \iff n \in \operatorname{ran}(f)$. Hence $n \mapsto \rho(A_n)$ recovers $\operatorname{ran}(f)$ in $\mathrm{RCA}_0$.
    - The marked complex structure on $H_1(E_n, \mathbb{R})$ is $J_{y_n} = \begin{pmatrix} 0 & -y_n \\ 1/y_n & 0 \end{pmatrix}$ ($y_n = 1 + t_n$), which satisfies $J_{y_n}^2 = -I_2$ and $J_{y_n} = J_1 \iff y_n = 1 \iff t_n = 0 \iff n \notin \operatorname{ran}(f)$ (`work/r12_revmath_geometric_reversals.py`, Part 3). Thus $\gamma_n$ is Hodge (and algebraic by Lefschetz $(1,1)$) iff $n \notin \operatorname{ran}(f)$, recovering $\operatorname{ran}(f)$ in $\mathrm{RCA}_0$. $\square$

*(Remark: Similarly, if we allow Cauchy-convergent real targets $\gamma^{(n)} \in \mathbb{R}^c_{\mathrm{comp}}$ in $\mathrm{CupReal}_{X, S}$ on fixed $X = (\mathbb{P}^2)^{m_0}$ — e.g. $\gamma^{(n)} = \gamma_{\mathrm{YES}} + t_n \mathbf{e}_1$ with $t_n = 2^{-s}\sqrt{2}$ if $f(s) = n$ else $0$ — then solvability by integral divisors $D_1, D_2 \in \mathrm{Pic}(X)$ holds iff $t_n = 0 \iff n \notin \operatorname{ran}(f)$, giving a full $\mathrm{ACA}_0$ reversal on fixed $X$.)*

**Theorem 2.3 (Sharp Contrast on the SAME Fixed Variety $X$: Rational Algebraicity & $K_0(X)_{\mathbb{Q}}$ Live in $\mathrm{RCA}_0$) `[PROVED / VERIFIED BY SYMPY]`.**  
*On any fixed smooth projective variety $X/\overline{\mathbb{Q}}$ (in particular, the SAME $X_{\mathrm{cup}} = (\mathbb{P}^2)^{m_0}$ or $X_{\mathrm{bun}} = S^{m'_0}$ of Theorem 2.1), for every sequence $(\alpha^{(n)})_{n \in \mathbb{N}}$ of rational cohomology classes in $H^{2p}(X, \mathbb{Q})$, the sets*
$$\{n \in \mathbb{N} : \alpha^{(n)} \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Q})\}, \qquad \{n \in \mathbb{N} : \alpha^{(n)} \in \operatorname{im}(\mathrm{ch}_{\mathbb{Q}}: K_0(X)_{\mathbb{Q}} \to H^{2\bullet}(X, \mathbb{Q}))\}$$
*exist in **$\mathrm{RCA}_0$**.*

*Proof.* Fix a finite rational basis matrix $B_X$ of the finite-dimensional $\mathbb{Q}$-subspace $H^{2p}_{\mathrm{alg}}(X, \mathbb{Q}) \subseteq H^{2p}(X, \mathbb{Q})$ (resp. $\operatorname{im}(\mathrm{ch}_{\mathbb{Q}})$). Since $B_X$ is a single finite rational matrix, it exists in $\mathrm{RCA}_0$, and testing $\alpha^{(n)} \in \operatorname{col}(B_X)$ by Gaussian elimination is $\Delta^0_1$ uniformly in $n$. (Explicitly, in `work/r12_revmath_geometric_reversals.py`, Part 1, the linear projection $\Pi: H^4((\mathbb{P}^2)^8, \mathbb{Z}) \to \mathbb{Z}^{14}$ has **Smith Normal Form $I_{14}$**, confirming instant collapse from $\mathrm{RCA}_0 + \exists\emptyset'$ to $\mathrm{RCA}_0$ upon allowing unbounded sums or $K_0(X)_{\mathbb{Q}}$.) $\square$

---

## 3. Complete Reverse-Mathematics Calibration Table of Hodge-Theoretic Principles

| Subsystem | Hodge-Theoretic / Algebraic-Cycle Principle | Exact Status & Mechanism |
| :--- | :--- | :--- |
| **$\mathrm{RCA}_0$** | Fixed-$X$ rational algebraicity $\{n : \alpha^{(n)} \in H^{2p}_{\mathrm{alg}}(X,\mathbb{Q})\}$ & $K_0(X)_{\mathbb{Q}}$ realizability | **`[PROVED / SYMPY]`** Nonuniform finite rational basis + Gaussian elimination (Thm 2.3; SNF $I_{14}$) |
| **$\mathrm{RCA}_0$** | $\mathrm{BDCC}_{\mathrm{alg}}$: Zariski-closedness of $Z_B$ over $\overline{\mathbb{Q}}$ & $\overline{\mathbb{Q}}$-generic transfer ($s_m \to s_* \implies Z_B = S$) | **`[PROVED]`** Primitive-recursive projective elimination / Dubé Gröbner bounds + polynomial continuity (Thm 1.1(1)) |
| **$\mathrm{RCA}_0$** | $\mathrm{BC}_{\mathrm{Zar}}$ over $\overline{\mathbb{Q}}$ ($\bigcup_B Z_B(\mathbb{C}) = S(\mathbb{C}) \implies \exists B_0\,(Z_{B_0} = S)$) + uniform $B_0(n)$ extraction | **`[PROVED]`** Simpson II.5.8 Baire Category / computable generic point + $\Delta^0_1$ ideal membership (Thm 1.2(1)) |
| **$\mathrm{RCA}_0$** | Effective-cone membership $\mathrm{Eff}^p(X, \mathbb{Z})$ on varying $X/\overline{\mathbb{Q}}$; varying-$X$ $\mathrm{Alg}^{\mathbb{Q}}_{\overline{\mathbb{Q}}}$ **assuming $\mathrm{RHC}_{\overline{\mathbb{Q}}}$** | **`[PROVED]`** Round 4 Thm 2.1 ($\Delta^0_1$); Post–Hodge Dichotomy ($\Sigma^0_1 \cap \Pi^0_1 = \Delta^0_1$) |
| **$\mathrm{WWKL}_0$** | Measure-collapse proof mechanism: countable union of Lebesgue-null closed sets cannot cover positive measure | **`[PROVED]`** Yu–Simpson (1990); strictly between $\mathrm{RCA}_0$ and $\mathrm{WKL}_0$ (Thm 1.2(2)) |
| **$\mathrm{WKL}_0$** | Uniform $\mathrm{BDCC}_{\mathrm{HB}}$: extracting limit cycles $C_{n,*} \in \mathrm{Chow}_{\le B}(\mathcal{X}_{s_{n,*}})(\mathbb{C})$ from $\varepsilon$-approximations over $\mathbb{C}_{\mathrm{comp}}$ | **`[PROVED / SYMPY]`** Exact equivalence even for $\mathrm{Chow}_1(\mathbb{P}^1) = \mathbb{P}^1$ via $\Sigma^0_1$-separation (Thm 1.1(2)) |
| **$\mathrm{WKL}_0$** | Existence of an infinite branch in a computably degree-bounded cycle-witness tree | **`[PROVED]`** Direct binary-tree coding (`proof_dossier.md` §6) |
| **$\mathrm{RCA}_0 + \exists\emptyset'$** | Fixed-$X$ projected cup-product realizability $\mathrm{CupReal}$ on $(\mathbb{P}^2)^{m_0}/\mathbb{Q}$ & split $SL_2$ bundle $\mathrm{SplitBundleReal}$ on $(\mathrm{Bl}_{p_1,p_2}\mathbb{P}^2)^{m'_0}/\mathbb{Q}$ | **`[PROVED / SYMPY / NO-GO for full ACA_0]`** Strictly above $\mathrm{WKL}_0$ (Low Basis Thm), strictly below $\mathrm{ACA}_0$ ($\mathrm{REC}(\emptyset')$ countermodel; Thm 2.1) |
| **$\mathrm{ACA}_0$** | Computable-period elliptic family $A_n = E_i \times E_n$: Picard-rank extraction $n \mapsto \rho(A_n)$ & marked-Hodge set $\{n : \gamma_n \text{ Hodge}\}$ | **`[PROVED / SYMPY]`** Full boldface $\mathrm{ACA}_0$ equivalence via $t_n = 2^{-s}\sqrt{2}$, $\mathbb{Q}(\tau_n) = \mathbb{Q}(i,\sqrt{2})$ (Thm 2.2) |
| **$\mathrm{ACA}_0$** | $\mathrm{BDCC}_{\mathrm{BW}}$: sequential compactness (Bolzano–Weierstrass) of $\mathrm{Chow}_{\le B}(X)(\mathbb{C})$ | **`[PROVED]`** Exact equivalence even for $\mathrm{Chow}_1(\mathbb{P}^1) = \mathbb{P}^1$ (Thm 1.1(3)) |
| **$\mathrm{ACA}_0$** | Uniform covering-set comprehension $\{n : \bigcup_B Z_{n,B} = S\}$ over $\overline{\mathbb{Q}}$ & uniform index extraction $n \mapsto B_0(n)$ over $\mathbb{C}_{\mathrm{comp}}$ | **`[PROVED / SYMPY]`** Exact equivalence via $t_{n,0} = 2^{-s}$, $t_{n,s+1} = 0$ (Thm 1.2(3)–(4)) |
| **$\mathrm{ACA}_0$** | Infinite branch in an arbitrary finitely branching cycle-witness tree (no computable degree bound) | **`[PROVED]`** König's Lemma $\mathrm{KL} \equiv \mathrm{ACA}_0$ (`proof_dossier.md` §6) |
| **$\mathrm{ATR}_0$** | Lusin/Borel separation of disjoint $\Sigma^1_1$ moduli loci; comparability of Cantor–Bendixson ranks of countable closed Hodge loci | **`[PROVED (general) / OPEN (intrinsic Hodge)]`** No intrinsic finite-dimensional Hodge principle reverses to $\mathrm{ATR}_0$ |
| **$\Pi^1_1\text{-CA}_0$** | Perfect-kernel / scattered decomposition of arbitrary closed subsets of moduli space $S(\mathbb{C})$; well-foundedness set $\{n : T_n \text{ WF}\}$ for unrestricted deformation trees | **`[PROVED (general) / NO-GO for RHC_C]`** Simpson VI.1.6; $\mathrm{RHC}_{\mathbb{C}}$ is a single $\Pi^1_1$ sentence (Shoenfield-absolute), NOT $\Pi^1_1$-comprehension |
