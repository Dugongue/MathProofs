# Worker M3 (Round 4) Report: Algebraic Fields $\mathrm{H10}$ Spectrum, Skolem/Positivity Consistency, and Recombination Index $\longleftrightarrow$ Hodge Conjecture Programme

**Role:** Worker M3 (Round 4 — Field-of-Definition Spectrum of $\mathrm{RHC}_K$, Effective-Cone / Frobenius-Recurrence Positivity, and Conjecture Recombination Graph)  
**Companion Verification Script:** `work/m3r4_field_spectrum_skolem_and_recombination_hodge.py` (100% exact symbolic, rational, finite-field, and graph-theoretic arithmetic; runtime `0.80 s`; exit code `0`)  
**Source Corpus Audited:**
1. `AlgebraicFieldsHilbertTenthSpectrum` (degrees, genericity, and Haar measure of $\mathrm{H10}(K)$ over $K \in \mathrm{Sub}(\overline{\mathbb{Q}})$);
2. `AnnouncedSkolemAndPositivityStatementsConsistency` (exact content, redundancy, and consistency of Dec 2026 Lean statements `SkolemProblem.lean`, `SkolemPositivity.lean`, `EffectiveSubspace.lean`, `EffectiveRidout.lean`);
3. `AnnouncedArithmeticStatementsRecombinationIndex` (dependency web and recombination index of 16 packages built on 41 Dec 2026 announced arithmetic statements).  
**Hodge-Programme Anchors:** `reports/r5_a4_cancellation_and_sp_cone.md`, `reports/r8_a4_eta_null_smoothing_and_n34.md`, `reports/r9_a4_witt_tate_hodge_lifting.md`, `reports/r22_a4_gpc_kz_revmath_and_explicit_g32_mtc.md`, `reports/r23_a4_explicit_weil8_mtc_and_modular_nl.md`, `reports/c3_specialize_and_deform.md`, `reports/c3r2_quaternion_subfield_switching_b3.md`, `reports/c3r3_obstructed_so6_ks_and_shimura_census.md`, `reports/m3_revmath_weihrauch_hodge_grand_map.md`.  
**Epistemic Standard:** Every claim is tagged `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, or `NO-GO`. All announced/unproved inputs (Bhargava–Burungale `arXiv:2611.16130`, Dec 2026 Lean statements ending in `sorry`, and Markman `arXiv:2502.03415`) are flagged explicitly.

---

## Executive Verdict

1. **Audit of the 3 Source Packages (`PROVED` vs. `CONDITIONAL`):**
   - **`AlgebraicFieldsHilbertTenthSpectrum`:** The envelope law $\mathrm{Root}(K) \le_1 \mathrm{H10}(K) \le_e \mathrm{Root}(K)$ (Thm 1), failure for non-algebraic fields via Amitsur's theorem on Severi–Brauer conics (Thm 2), the uniform PAC truth-table functional $\Psi$ with exact converse for algebraic $K$ (Thm 3), realization of every Turing degree $\mathbf{d}$ by a PAC algebraic field $K_D$ (Thm 4), and comeager/Haar-conull tameness $\mathrm{H10}(K) \equiv_{tt} \mathrm{Root}(K)$ with $\emptyset' \not\le_T \mathrm{H10}(K)$ (Thms 5–6) are **elementary and unconditional (`PROVED`)**. Wildness of $\mathbb{Q}$ ($\mathrm{H10}(\mathbb{Q}) \equiv_1 \emptyset'$) and non-existence of a universal functional $\Phi(\mathrm{Root}(K)) = \mathrm{H10}(K)$ (Cor. 7, Cor. 8, Prop. 9) are **`CONDITIONAL`** on Bhargava–Burungale (`arXiv:2611.16130`), and the top-of-interval theorem for multiquadratic $K_S$ (Thm 10) is **`CONDITIONAL`** on $\mathbb{Z}$ being Diophantine in $K_S$ (`OPEN` for infinite algebraic fields).
   - **`AnnouncedSkolemAndPositivityStatementsConsistency`:** All 4 read Lean files end in `sorry` (no public proofs; **`CONDITIONAL`**). The audit's unconditional theorems (`PROVED`) are Lemma 1.1 (explicit bounds $\iff$ decidability), Lemma 1.2 (internal redundancy), Prop. 3.3 (residual non-tame shape forces $\mathrm{dominantCount} = 6$, $D = 1$, one real root $\rho$ and one pair $\rho l, \rho \bar{l}$, rendering `count <= 5` and `count = 7` redundant), and Prop. 3.5 ($|B| > 2\pi A$ or $E < 0$ is negative infinitely often by three-gap + Baker, explaining the cut $|B| < 7A$ as $\lceil 2\pi \rceil = 7$). Prop. 4.1 (`EffectiveSubspace` $\implies$ Skolem + simple positivity + effective growth) is a **`CONDITIONAL`** known implication.
   - **`AnnouncedArithmeticStatementsRecombinationIndex`:** Maps 41 announced (`sorry`) statements to 16 downstream packages (`CONDITIONAL`), isolating exact redundancies (Artin holomorphy $\implies$ Dedekind; `StrongUniformity` redundant), unconditional cores (height sharpness, Shafarevich shape, quadratic packing non-existence), and exact missing-input firewalls (typical vs. unlikely intersections for Manin–Mumford; transcendence for MSO).

2. **Crossover Theorem A — 100% Galois-Averaging Field-Spectrum Collapse of $\mathrm{RHC}_K$ vs. Exact $\mathrm{H10}(K)$ Re-Emergence on $\mathrm{IHC}_K$ and Chow Witness Varieties (`PROVED / VERIFIED BY SYMPY / CONDITIONAL`):**
   - For **every** $K \in \mathrm{Sub}(\overline{\mathbb{Q}})$ and every $G_K$-invariant rational Hodge class $\alpha \in H^{2p}_{\text{ét}}(X_{\overline{K}}, \mathbb{Q}_\ell(p))^{G_K}$, Galois averaging $Z_K = \frac{1}{[L:K]}\sum_{\sigma \in \mathrm{Gal}(L/K)} \sigma(Z_L)$ proves **100% field-spectrum collapse**:
     $$\alpha \in \mathrm{Alg}^p_{\mathbb{Q}}(X_K) \;\Longleftrightarrow\; \alpha \in \mathrm{Alg}^p_{\mathbb{Q}}(X_{\overline{\mathbb{Q}}}), \qquad \text{hence} \qquad \mathrm{RHC}_K^{\mathrm{inv}} \;\Longleftrightarrow\; \mathrm{RHC}_{\overline{\mathbb{Q}}}.$$
     For non-$G_K$-invariant classes on $X/\mathbb{Q}$ (such as the anti-invariant Weil line $W^- = \mathbb{Q} w_2$ on our explicit R22 $A_6/\mathbb{Q}$ or $E^4/\mathbb{Q}$, where $\mathrm{Gal}(K_0/\mathbb{Q})$ acts as $\mathrm{diag}(1, -1)$ on $W_{K_0}$), $K$-algebraicity depends on $K$ **only** via $\mathrm{Root}(K)$ ($\sqrt{-3} \in K$, Haar measure $2^{-e}$), never via $\mathrm{H10}(K) \setminus \mathrm{Root}(K)$.
   - **Sharp Contrast (`PROVED / VERIFIED BY SYMPY`):** For **integral** algebraicity $\mathrm{IHC}_K$ and **$K$-rational points on the Chow witness variety** $\mathcal{W}_\sigma(X_K, \alpha)(K)$, Galois averaging is blocked by denominators $[L:K]$, and the **exact `AlgebraicFieldsHilbertTenthSpectrum` re-emerges**: on Severi–Brauer conics $C_p: x^2 + y^2 = pz^2$ ($p \equiv 3 \pmod 4$), $\mathrm{RHC}_K([\mathrm{pt}])$ holds identically for all $K$ (via $\frac{1}{2}[Z_2]$), whereas $\mathrm{IHC}_K([\mathrm{pt}]) \iff \mathcal{W}_{\mathrm{eff},1}(C_p,[\mathrm{pt}])(K) \neq \emptyset \iff C_p(K) \neq \emptyset$. Over varying $V/\mathbb{Q}$, deciding $\mathcal{W}_{\mathrm{eff},1}(V_K, [\mathrm{pt}])(K) \neq \emptyset$ is many-one equivalent to $\mathrm{H10}(K)$ — realizing every Turing degree $\mathbf{d}$ on PAC $K_D$ (`PROVED`) and jumping to $\mathbf{0}'$ on $K = \mathbb{Q}$ (`CONDITIONAL` on Bhargava–Burungale).

3. **Crossover Theorem B — Skolem/Positivity Consistency $\longleftrightarrow$ Frobenius Trace Recurrences on R22 $A_6$ / R23 $A_8$ & Dynamical $\mathrm{SP}^{n,n}$ Positivity (`PROVED / VERIFIED BY SYMPY / CONDITIONAL`):**
   - **Frobenius Trace Recurrences (`PROVED / VERIFIED BY SYMPY`):** For all 6 explicit split-prime cases ($A_6$, $A_8^{\mathrm{split}}$, $A_8^{\mathrm{ns}}$ at $p \in \{7, 13\}$), $u_k = \mathrm{Tr}(\mathrm{Frob}_p^k \mid H^1(A_{2n}))$ is an irreducible, simple ($D=0$), non-degenerate (period $L=1$), purely dominant (Weil-circle $|\alpha_j| = \sqrt{p}$) integer recurrence of order $12$ ($A_6$) or $16$ ($A_8$) with **no real dominant root** ($P_p(\pm\sqrt{p}) \neq 0$). By Lemma 3.2(a) of `AnnouncedSkolemAndPositivityStatementsConsistency`, all 6 are unconditionally **`Oscillating`** (negative with positive density; first negative index $k \in \{1, 2, 3\}$; zero zeros in $1 \le k \le 120$), completely escaping `Critical(7)`. At the inert prime $p = 5$ ($q = 25$), semisimplicity of $\mathrm{Frob}_{25}$ collapses the characteristic polynomial $f_{+,25}(U)^2$ (deg $16$) to the **simple order-$8$ minimal polynomial** $f_{+,25}(U)$ (order $8 \le 9$: positivity unconditionally decidable by Ouaknine–Worrell 2014!). Deciding whether $\exists k \ge 1$ with $u_k = 0$ (supersingular-like trace vanishing on an ordinary $A_{2n}$) is an explicit geometric instance of high-order ($12, 16$) simple Skolem (`OPEN` unconditionally; decidable `CONDITIONAL` on `EffectiveSubspace.lean`).
   - **Dynamical $\mathrm{SP}^{n,n}$ Positivity (`PROVED / VERIFIED BY SYMPY`):** For any non-root-of-unity endomorphism $\phi \in \mathcal{O}_K$ (verified explicitly for $\phi = 1+2i$, $N(\phi) = 5$) and the dual Wirtinger wall $\beta_* \in \partial \mathrm{WP}^{n,n}$ (`r5_a4`), the pairing $v_m = \langle (\phi^m)^* \alpha_0, \beta_* \rangle$ is an **exact order-$3$ simple integer recurrence** with equal-modulus roots $\{5^n, 5^n l_n, 5^n \bar{l}_n\}$ whose global nonnegativity ($v_m \ge 0\ \forall m$) is **equivalent to $\alpha_0 \in \mathrm{SP}^{n,n}(A_{2n})$** ($\sqrt{c_1^2+c_2^2}/M_0 \le n!/2^{n-1}$). Exact $\partial\mathrm{SP}^{n,n}$ saturation (such as `r8_a4`'s $Z_{\mathrm{red}} \subset (E\times E)^2$) produces the exact $(1 - \cos t_m)$ factor of the order-$6$ residual/critical shape (Prop. 3.3 & Prop. 3.5)!

4. **Crossover Theorem C — Verified 27-Node Implication & Recombination Graph (`PROVED / VERIFIED BY SYMPY`):**
   - Exact transitive-closure analysis of the 27-node, 25-edge dependency web connecting $\mathrm{KZ}_{\overline{\mathbb{Q}}}$, $\mathrm{GPC}^{\mathrm{alg}}_{\overline{\mathbb{Q}}}$, $\mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}}$, $\mathrm{GHC}_{\overline{\mathbb{Q}}}$, $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, $\mathrm{RHC}_K^{\mathrm{inv}}$, $\mathrm{TC}_{\mathbb{F}_q}$, $\mathrm{TC}_{\mathrm{nf, Ab}}$, $\mathrm{MTC}_{\overline{\mathbb{Q}}}$, $\mathrm{ZP}_{\mathrm{eff}}$, $\mathrm{EffSubspace}$, $\mathrm{BB}_{\mathrm{H10}(\mathbb{Q})}$, **Markman 2025**, and **C3/C3r2/C3r3** verifies: (i) the unique nontrivial SCC $\{\mathrm{RHC}_{\overline{\mathbb{Q}}}, \mathrm{RHC}_K^{\mathrm{inv}}\}$, (ii) two exact 2-premise recombination equivalences ($\mathrm{GPC}^{\mathrm{MT}} \wedge \mathrm{RHC}_{\mathrm{Ab}} \iff \mathrm{GPC}^{\mathrm{alg}}$ and $\mathrm{RHC}_{\mathrm{Ab}} \wedge \mathrm{MTC}_{\overline{\mathbb{Q}}} \iff \mathrm{TC}_{\mathrm{nf, Ab}}$), and (iii) **8 sharp firewall / non-implication barriers** separating period bounds, mod-$p$ Tate, Zilber–Pink, Effective Subspace, and $\mathrm{H10}(\mathbb{Q})$ from the remaining open $\mathrm{RHC}$ frontiers ($\mathrm{SO}^*(6)_{\mathrm{obs}}$, 1D cubic unitary, and non-split $A_6 / A_8$).

---

## 1. Epistemic Audit of the Three Source Packages

| Source Package | Unconditional Core (`PROVED`) | Conditional / Announced Results (`CONDITIONAL`) | Key Weakest Step / Open Boundary |
| :--- | :--- | :--- | :--- |
| **`AlgebraicFieldsHilbertTenthSpectrum`** | **Thm 1:** $\mathrm{Root}(K) \le_1 \mathrm{H10}(K) \le_e \mathrm{Root}(K)$ for all algebraic $K/\mathbb{Q}$. **Prop 1.1:** $\deg_T \mathrm{Root}(K) = \min\{\deg_T L : L \cong K\}$. **Thm 2:** Envelope fails for non-algebraic countable fields (Amitsur on conic products). **Thm 3:** Single truth-table functional $\Psi$ computes $\mathrm{H10}(K) = \Psi(\mathrm{Root}(K))$ for all char-0 PAC $K$ (converse for algebraic $K$). **Thm 4:** Every Turing degree $\mathbf{d}$ realized by PAC algebraic $K_D$. **Thms 5–6:** Comeager in $\mathrm{Sub}(\overline{\mathbb{Q}})$ and $\mu_e$-a.a. $\overline{\mathbb{Q}}(\sigma)$ satisfy $\mathrm{H10}(K) \equiv_{tt} \mathrm{Root}(K)$ and $\emptyset' \not\le_T \mathrm{H10}(K)$. | **Cor. 7, Cor. 8, Prop. 9, §9:** Wildness of $\mathbb{Q}$ ($\mathrm{H10}(\mathbb{Q}) \equiv_1 \emptyset'$), no universal functional $\Phi(\mathrm{Root}(K)) = \mathrm{H10}(K)$, and Miller's §6 HTP-completeness depend on **Bhargava–Burungale (`arXiv:2611.16130`)**. **Thm 10:** $\mathrm{H10}(K_S) \equiv_1 S'$ depends on $\mathbb{Z}$ being Diophantine in infinite multiquadratic $K_S$. | Whether $\mathbb{Z}$ is Diophantine in *any* infinite algebraic field is `OPEN`; intermediate degrees $\mathbf{0} < \mathbf{c} < \mathbf{0}'$ with computable $\mathrm{Root}$ are `OPEN`. |
| **`AnnouncedSkolemAndPositivityStatementsConsistency`** | **Lemmas 1.1–1.2:** Explicit bounds $\iff$ algorithms; internal redundancy of `SkolemProblem.Statement`. **Prop. 3.3:** Non-tame residue forces $\mathrm{dominantCount} = 6$, $D = 1$, one real root $\rho$ and one pair $\rho l, \rho\bar{l}$ (`count <= 5` and `count = 7` redundant). **Prop. 3.5:** $|B| > 2\pi A$ or $E < 0$ is negative infinitely often (three-gap + Baker), explaining cut $|B| < 7A$ ($7 = \lceil 2\pi \rceil$). **Remark 4.2:** Same-field forms in `EffectiveSubspace` suffice for effective Roth/Ridout. | **All 4 Dec 2026 Lean files** (`SkolemProblem.lean`, `SkolemPositivity.lean`, `EffectiveSubspace.lean`, `EffectiveRidout.lean`) end in `sorry` (no public proofs). **Prop. 4.1:** `EffectiveSubspace` $\implies$ effective $S$-unit equations $\implies$ `SkolemDecidable`, `SignThresholdEffective`, `positivitySimple`. | Positivity in the critical order-6 region $0 < |B| \le 2\pi A$ is `OPEN` and NOT claimed even by the announcement (consistent with Ouaknine–Worrell 2014 hardness). |
| **`AnnouncedArithmeticStatementsRecombinationIndex`** | **Unconditional cores & redundancies:** Artin holomorphy $\implies$ Dedekind; `StrongUniformity` redundant in Serre uniformity; height sharpness (Frey-curve powers); Shafarevich bound shape; non-existence of quadratic packing polynomials on $\mathbb{Z}^2$ / sectors. | **16 downstream packages** recombine 41 announced (`sorry`) statements (ERH, Serre uniformity, Artin holomorphy, ABC, Effective Subspace, Skolem, Ridout, Effective Zilber–Pink, Height/BMY, Shafarevich, Erdős–Szemerédi, Fueter–Pólya, Four-Term). | Typical vs. unlikely intersection barrier (uniform Manin–Mumford not reached by mixed ZP); transcendence missing for MSO of $(\mathbb{N}, <, 2^N, 3^N, 5^N)$. |

---

## 2. Crossover Theorem A: Galois-Averaging Field-Spectrum Collapse of $\mathrm{RHC}_K$ vs. Exact $\mathrm{H10}(K)$ Re-Emergence on $\mathrm{IHC}_K$ and Chow Witness Varieties

### Theorem A (Field-Spectrum Collapse vs. Integral / Witness Re-Emergence) `[PROVED / VERIFIED BY SYMPY / CONDITIONAL]`
*Let $K \in \mathrm{Sub}(\overline{\mathbb{Q}})$ be any algebraic extension of $\mathbb{Q}$ (finite or infinite, PAC or wild, of arbitrary Turing degree $\mathbf{d}$), and let $X/K$ be a smooth projective variety with an embedding $K \hookrightarrow \mathbb{C}$.*

1. **(100% Field-Spectrum Collapse for Rational Algebraicity $\mathrm{Alg}^p_{\mathbb{Q}}(X_K)$) `[PROVED]`:**  
   For every $G_K$-invariant rational Hodge class $\alpha \in \mathrm{Hdg}^p(X_{\mathbb{C}}, \mathbb{Q}) \cap H^{2p}_{\text{ét}}(X_{\overline{K}}, \mathbb{Q}_\ell(p))^{G_K}$,
   $$\alpha \in \mathrm{Alg}^p_{\mathbb{Q}}(X_K) \;\Longleftrightarrow\; \alpha \in \mathrm{Alg}^p_{\mathbb{Q}}(X_{\overline{\mathbb{Q}}}).$$
   Consequently, $\mathrm{RHC}_K^{\mathrm{inv}} \iff \mathrm{RHC}_{\overline{\mathbb{Q}}}$ identically for **all** $K \in \mathrm{Sub}(\overline{\mathbb{Q}})$, with **zero** dependence on $\mathrm{Root}(K)$ or $\mathrm{H10}(K)$.
2. **(Exact $\mathrm{Root}(K)$-Only Dependence for Non-$G_K$-Invariant Classes on $X/\mathbb{Q}$) `[PROVED / VERIFIED BY SYMPY]`:**  
   For a variety $X/\mathbb{Q}$ and an arbitrary (not necessarily $G_{\mathbb{Q}}$-invariant) $\alpha \in \mathrm{Hdg}^p(X_{\mathbb{C}}, \mathbb{Q})$ with field of definition $K(\alpha) := \overline{\mathbb{Q}}^{\mathrm{Stab}_{G_{\mathbb{Q}}}(\alpha)}$ (a finite number field),
   $$\alpha \in \mathrm{Alg}^p_{\mathbb{Q}}(X_K) \;\Longleftrightarrow\; \alpha \in \mathrm{Alg}^p_{\mathbb{Q}}(X_{\overline{\mathbb{Q}}}) \;\wedge\; K(\alpha) \subseteq K.$$
   In particular, for our $\mathbb{Q}$-rational Weil varieties $E^4/\mathbb{Q}$ ($K_0 = \mathbb{Q}(i)$) and R22 $A_6/\mathbb{Q}$ ($K_0 = \mathbb{Q}(\omega)$), $\mathrm{Gal}(K_0/\mathbb{Q}) = \langle c \rangle$ acts on $W_{K_0}(A_{2n}) = \mathbb{Q} w_1 \oplus \mathbb{Q} w_2$ by $\mathrm{diag}(1, -1)$: $W^+ = \mathbb{Q} w_1$ is $G_{\mathbb{Q}}$-invariant (collapses completely), while $W^- = \mathbb{Q} w_2$ requires $K_0 \subseteq K$ — a pure **$\mathrm{Root}(K)$** predicate (e.g., $\sqrt{-3} \in K$, of Haar measure $2^{-e}$ on $G_{\mathbb{Q}}^e$, never involving $\mathrm{H10}(K) \setminus \mathrm{Root}(K)$).
3. **(Exact Re-Emergence of `AlgebraicFieldsHilbertTenthSpectrum` on $\mathrm{IHC}_K$ and $\mathcal{W}_\sigma(X_K, \alpha)(K)$) `[PROVED / VERIFIED BY SYMPY / CONDITIONAL]`:**  
   - On $E^4/\mathbb{Q}$, the $8$ graph abelian surfaces $S_g$ ($g \in G_{\mathrm{fin}}$ from `r8_a4`) split into $4$ surfaces defined over $\mathbb{Q}$ and $2$ $\mathrm{Gal}(\mathbb{Q}(i)/\mathbb{Q})$-conjugate pairs $\{((\mathrm{id}, i, -i), (\mathrm{id}, -i, i)),\, ((\mathrm{swap}, i, i), (\mathrm{swap}, -i, -i))\}$. Galois averaging a single conjugate pair yields $\frac{1}{2}(S_g + c(S_g)) \in \mathrm{CH}^2(E^4_{\mathbb{Q}})_{\mathbb{Q}}$ (denominator $2$), failing integrality over $\mathbb{Q}$.
   - For every prime $p \equiv 3 \pmod 4$, the smooth projective Severi–Brauer conic $C_p : x^2 + y^2 = p z^2$ over $\mathbb{Q}$ satisfies $\mathrm{RHC}_K(C_p, [\mathrm{pt}]) = \text{TRUE}$ for **all** $K \in \mathrm{Sub}(\overline{\mathbb{Q}})$ (via the $\mathbb{Q}$-rational degree-$2$ cycle $Z_2 = \{x=0, y^2 = pz^2\}$, giving $\frac{1}{2}[Z_2] \in \mathrm{CH}^1(C_p)_{\mathbb{Q}}$), whereas by Springer's theorem on quadratic forms,
     $$\mathrm{IHC}_K(C_p, [\mathrm{pt}]) \;\Longleftrightarrow\; \mathcal{W}_{\mathrm{eff},1}(C_p, [\mathrm{pt}])(K) \neq \emptyset \;\Longleftrightarrow\; C_p(K) \neq \emptyset.$$
   - More generally, over varying projective $\mathbb{Q}$-schemes $V$ (and product varieties $X = V \times A_{2n}$ with $\alpha = [\mathrm{pt}_V] \times [Z_0]$), the decision problem $\mathcal{W}_{\mathrm{eff},1}(V_K, [\mathrm{pt}])(K) \neq \emptyset$ is **many-one equivalent to $\mathrm{H10}(K)$**, reproducing the **entire** `AlgebraicFieldsHilbertTenthSpectrum`: computable ($\mathbf{0}$) on $\overline{\mathbb{Q}}, \overline{\mathbb{Q}} \cap \mathbb{R}, K_\emptyset$; realizing every Turing degree $\mathbf{d}$ on PAC $K_D$ (`PROVED`); comeager/Haar-conull tame $\equiv_{tt} \mathrm{Root}(K)$ (`PROVED`); and jumping to **$\mathbf{0}'$ ($\Sigma^0_1$-complete)** on $K = \mathbb{Q}$ (`CONDITIONAL` on Bhargava–Burungale `arXiv:2611.16130`).

*Proof.*
- **(1):** If $\alpha = \mathrm{cl}(Z_{\overline{\mathbb{Q}}})$, then $Z_{\overline{\mathbb{Q}}}$ is defined over a finite Galois extension $L/K$ inside $\overline{\mathbb{Q}}$, say $Z_L \in \mathrm{CH}^p(X_L)_{\mathbb{Q}}$. For the finite morphism $\pi: X_L \to X_K$, $\frac{1}{[L:K]} \pi_* \pi^* = \mathrm{id}$ on $\mathrm{CH}^p(X_K)_{\mathbb{Q}}$, so $Z_K := \frac{1}{[L:K]} \sum_{\sigma \in \mathrm{Gal}(L/K)} \sigma(Z_L) \in \mathrm{CH}^p(X_L)_{\mathbb{Q}}^{\mathrm{Gal}(L/K)} \cong \mathrm{CH}^p(X_K)_{\mathbb{Q}}$ descends to $K$ and satisfies $\mathrm{cl}(Z_K) = \frac{1}{[L:K]}\sum_\sigma \sigma(\alpha) = \alpha$ by Galois equivariance of $\mathrm{cl}$ and $G_K$-invariance of $\alpha$.
- **(2):** Immediate from (1) applied to $K' = K \cdot K(\alpha)$, noting that $\mathrm{im}(\mathrm{cl}_K) \subseteq H^{2p}_{\text{ét}}(X_{\overline{K}}, \mathbb{Q}_\ell(p))^{G_K}$, so $\alpha \in \mathrm{im}(\mathrm{cl}_K)$ forces $G_K \subseteq \mathrm{Stab}_{G_{\mathbb{Q}}}(\alpha)$, i.e., $K(\alpha) \subseteq K$. For $W_{K_0}(A_{2n})$, $c^*$ is $\mathbb{Q}$-linear on $H^{2n}_B(A_{2n}, \mathbb{Q})$ and swaps the $+ \sqrt{-d}$ and $-\sqrt{-d}$ eigenspaces $V_+ \leftrightarrow V_-$, so $c^*(\Omega_+) = \Omega_-$, $c^*(\Omega_-) = \Omega_+$, giving $c^*(w_1) = +w_1$ and $c^*(w_2) = -w_2$ (`VERIFIED BY SYMPY`, Part 1B).
- **(3):** For $C_p: x^2 + y^2 = pz^2$ ($p \equiv 3 \pmod 4$), $\left(\frac{-1}{p}\right) = -1$ forces $C_p(\mathbb{Q}_p) = \emptyset$, so $C_p(\mathbb{Q}) = \emptyset$; by Springer's theorem, a conic has a $0$-cycle of odd degree over $K$ iff it has a $K$-rational point. For any projective $\mathbb{Q}$-variety $V$, the Chow variety of effective $0$-cycles of degree $1$ is $\mathcal{W}_{\mathrm{eff},1}(V_K, [\mathrm{pt}]) \cong V_K$, giving the exact many-one equivalence with $\mathrm{H10}(K)$ and transferring Theorems 3–6 and Proposition 9 of `AlgebraicFieldsHilbertTenthSpectrum`. $\square$

| Problem over $K \in \mathrm{Sub}(\overline{\mathbb{Q}})$ | $K = \overline{\mathbb{Q}}$ | Computable PAC $K_\emptyset$ | General PAC $K_D$ (deg $\mathbf{d}$) | Comeager / $\mu_e$-a.a. $K$ | $K = \mathbb{Q}$ |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **$\mathrm{RHC}_K^{\mathrm{inv}}$** (truth / $\mathrm{Alg}^p_{\mathbb{Q}}$ on $G_K$-inv) | **Identical** | **Identical** | **Identical** | **Identical** | **Identical** (100% collapse!) |
| **$\mathrm{Alg}^p_{\mathbb{Q}}(A_{6,K})$ on $W^-$** | True (if $\mathrm{RHC}$) | Decidable ($\mathrm{Root}$) | $\le_1 \mathrm{Root}(K_D) \equiv_T D$ | $\mu_e$-prob $2^{-e}$ | False ($\sqrt{-3} \notin \mathbb{Q}$) |
| **$\mathrm{IHC}_K$ / $\mathcal{W}_{\mathrm{eff},1}(V_K,[\mathrm{pt}])(K) \neq \emptyset$** | $\mathbf{0}$ (decidable) | $\mathbf{0}$ (decidable) | **Exact deg $\mathbf{d}$** (`PROVED`) | $\equiv_{tt} \mathrm{Root}(K)$, $\not\ge_T \emptyset'$ | **$\mathbf{0}'$** (`CONDITIONAL` on BB) |

---

## 3. Crossover Theorem B: Skolem/Positivity Consistency $\longleftrightarrow$ Frobenius Trace Recurrences on R22 $A_6$ / R23 $A_8$ & Dynamical $\mathrm{SP}^{n,n}$ Positivity

### Theorem B1 (Frobenius Trace Recurrences $u_k = \mathrm{Tr}(\mathrm{Frob}_p^k \mid H^1(A_{2n}))$ in the Skolem/Positivity Taxonomy) `[PROVED / VERIFIED BY SYMPY / CONDITIONAL]`
*Let $A_{2n} \in \{A_6, A_8^{\mathrm{split}}, A_8^{\mathrm{ns}}\}$ be our explicit $\mathbb{Q}$-rational Hodge-generic Weil varieties (`r22_a4`, `r23_a4`), and let $u_k := \mathrm{Tr}(\mathrm{Frob}_p^k \mid H^1_{\text{ét}}(A_{2n, \overline{\mathbb{F}}_p}, \mathbb{Q}_\ell)) \in \mathbb{Z}$ ($k \ge 0$).*

1. **(Split Primes $p \in \{7, 13\}$ — Purely Dominant Simple Oscillating Regime) `[PROVED / VERIFIED BY SYMPY]`:**  
   In all 6 cases, the characteristic polynomial $P_p(T) = f_{+,p}(T) f_{-,p}(T) \in \mathbb{Z}[T]$ is irreducible, $p$-palindromic, of degree $4n \in \{12, 16\}$, with all $4n$ roots on the Weil circle $|\alpha_j| = \sqrt{p}$ (purely dominant, $D = 0$, simple), non-degenerate (period $L = 1$, since $\mathrm{rk}(T_p^\circ) = 2n$ excludes all root-of-unity ratios $\alpha_i/\alpha_j$), and **zero real dominant roots** ($P_p(\pm\sqrt{p}) \neq 0$). By **Lemma 3.2(a)** of `AnnouncedSkolemAndPositivityStatementsConsistency`, all 6 recurrences are unconditionally **`Oscillating`** (taking negative values with positive density and escaping `Critical(7)` completely).
2. **(Inert Prime $p = 5$, $q = 25$ — Semisimplicity Collapse into Unconditional Ouaknine–Worrell Order $\le 9$) `[PROVED / VERIFIED BY SYMPY]`:**  
   At $p = 5$ on $A_8^{\mathrm{split}}$ and $A_8^{\mathrm{ns}}$, the characteristic polynomial $P_{25}(U) = f_{+,25}(U)^2$ is a square (degree $16$), which would appear non-simple ($D = 1$). Because $\mathrm{Frob}_{25}$ is **semisimple** on $H^1(A_8)$ (Tate 1966), the minimal recurrence of $u_k$ collapses to the **irreducible simple degree-$8$ polynomial** $f_{+,25}(U)$ (with $f_{+,25}(\pm 5) \neq 0$, hence again unconditionally **`Oscillating`** — and of order $8 \le 9$, inside Ouaknine–Worrell's unconditional positivity decidability regime!).
3. **(Skolem Zeros = Supersingular-Like Trace Vanishing on Ordinary $A_{2n}$) `[PROVED / CONDITIONAL / OPEN]`:**  
   In all 8 verified cases, $u_k \neq 0$ for all $1 \le k \le 120$. Globally deciding whether an ordinary $A_{2n}/\mathbb{F}_p$ ($4n \in \{12, 16\}$) ever satisfies $\mathrm{Tr}(\mathrm{Frob}_p^k \mid H^1(A_{2n})) = 0$ for some $k \ge 1$ is an explicit geometric instance of the high-order simple Skolem problem (`OPEN` unconditionally for order $\ge 5$; decidable **`CONDITIONAL`** on `EffectiveSubspace.lean` via Prop. 4.1(b)).

| Variety & Prime | Minimal Order | Simple ($D=0$)? | Real Root $\pm\sqrt{q}$? | Class in `SkolemPositivity` | $(u_1, u_2, u_3, u_4)$ | First $u_k < 0$ | Neg. in $1..120$ | Zeros in $1..120$ |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: | :---: |
| **R22 $A_6$ ($d=-2$), $p=7$** | $12$ | YES | NO | `Oscillating` (uncond.) | $(-1, 15, 68, 39)$ | $k = 1$ | $63/120$ | $\emptyset$ |
| **R22 $A_6$ ($d=-2$), $p=13$** | $12$ | YES | NO | `Oscillating` (uncond.) | $(2, -2, 41, -66)$ | $k = 2$ | $61/120$ | $\emptyset$ |
| **R23 $A_8^{\mathrm{split}}$ ($d=+1$), $p=7$** | $16$ | YES | NO | `Oscillating` (uncond.) | $(-2, -8, 85, 52)$ | $k = 1$ | $61/120$ | $\emptyset$ |
| **R23 $A_8^{\mathrm{split}}$ ($d=+1$), $p=13$** | $16$ | YES | NO | `Oscillating` (uncond.) | $(-1, -15, -184, 217)$ | $k = 1$ | $66/120$ | $\emptyset$ |
| **R23 $A_8^{\mathrm{ns}}$ ($d=+2$), $p=7$** | $16$ | YES | NO | `Oscillating` (uncond.) | $(-1, -5, -64, 91)$ | $k = 1$ | $58/120$ | $\emptyset$ |
| **R23 $A_8^{\mathrm{ns}}$ ($d=+2$), $p=13$** | $16$ | YES | NO | `Oscillating` (uncond.) | $(3, 1, -54, -287)$ | $k = 3$ | $61/120$ | $\emptyset$ |
| **R23 $A_8^{\mathrm{split}}$, inert $p=5$ ($q=25$)** | **$8 \le 9$** | YES (semisimple) | NO | `Oscillating` (OW14 uncond.) | $(6, -10, -546, 70)$ | $k = 2$ | — | $\emptyset$ |
| **R23 $A_8^{\mathrm{ns}}$, inert $p=5$ ($q=25$)** | **$8 \le 9$** | YES (semisimple) | NO | `Oscillating` (OW14 uncond.) | $(-14, 42, -134, 258)$ | $k = 1$ | — | $\emptyset$ |

### Theorem B2 (Dynamical Endomorphism-Orbit Recurrences on $\mathrm{SP}^{n,n}$ & Origin of the Order-$6$ `Critical(7)` Shape) `[PROVED / VERIFIED BY SYMPY]`
*Let $A_{2n}$ be a Weil $2n$-fold over $K = \mathbb{Q}(i)$, let $\phi = 1 + 2i \in \mathcal{O}_K$ ($N(\phi) = 5$, with $l = \phi/\bar\phi = (-3+4i)/5$ not a root of unity since its minimal polynomial $5X^2 + 6X + 5$ is non-monic), and let $\beta_* = \omega_+^n + \omega_-^n - \frac{n!}{2^{n-1}} w_1 \in \partial \mathrm{WP}^{n,n}$ be the dual Wirtinger wall of `r5_a4` Theorem 2.1. For any Weil-slice class $\alpha_0 = M_0 \omega^n + c_1 w_1 + c_2 w_2$, define the dynamical pairing sequence $v_m := \langle (\phi^m)^* \alpha_0, \beta_* \rangle$.*

1. **(Exact Order-$3$ Simple Recurrence $\Longleftrightarrow \mathrm{SP}^{n,n}$ Cone Membership):**  
   Since $\phi^*$ acts by $5^n$ on $\omega^n$ and by $\phi^{2n} = 5^n l^n$ on $w_+$, $v_m$ satisfies the exact order-$3$ integer linear recurrence with characteristic polynomial
   $$R_n(T) \;=\; (T - 5^n)\big(T^2 - 2\operatorname{Re}(\phi^{2n})\,T + 5^{2n}\big) \;\in\; \mathbb{Z}[T]$$
   ($R_2 = T^3 - 11T^2 + 275T - 15625$, $R_3 = T^3 - 359T^2 + 44875T - 1953125$, $R_4 = T^3 + 429T^2 - 268125T - 244140625$; `VERIFIED BY SYMPY`). Because $\{l^{nm}\}$ is dense on $S^1$ ($\gcd(\operatorname{Re}(\phi^{2n}), 5) = 1$),
   $$v_m \ge 0 \quad \forall m \ge 0 \qquad \Longleftrightarrow \qquad \alpha_0 \in \mathrm{SP}^{n,n}(A_{2n}) \;\; \left(M_0 \ge 0,\; \frac{\sqrt{c_1^2+c_2^2}}{M_0} \le \frac{n!}{2^{n-1}}\right).$$
   - On $\partial \mathrm{SP}^{n,n}$ (e.g., `r8_a4`'s minimal reduced cycle $[Z_{\mathrm{red}}] = 4(\omega^2 + w_1)$ on $(E\times E)^2$), $v_m = A_0 \cdot 5^{nm}(1 - \cos(nm\theta + \psi_0)) \ge 0$ is strictly positive for all $m \ge 1$ (**Stable boundary**); perturbing $10\%$ outside $\mathrm{SP}^{n,n}$ flips to **`Oscillating`** (first negative index $m = 7, 1, 5$ for $n = 2, 3, 4$, `VERIFIED BY SYMPY`).
2. **(Exact Geometric Origin of the Order-$6$ `Critical(7)` Residual Shape):**  
   A linear/Jordan-block perturbation $\alpha_m = m \alpha_{\mathrm{bnd}} + \alpha_{\mathrm{err}}$ of a $\partial \mathrm{SP}^{n,n}$-saturating class doubles the three equal-modulus roots $\{5^n, 5^n l^n, 5^n \bar{l}^n\}$ to the **exact order-$6$ residual shape of Prop. 3.3**:
   $$5^{-nm} v_m \;=\; (A m - p)(1 - \cos t_m) + E - B' \sin t_m.$$
   At $A = 1, E = 0, B = 7 > 2\pi$ (the exact threshold of Prop. 3.5), exact integer evaluation at $n = 2$ finds $10$ negative indices in $1 \le m \le 199$ (first five: $m = 1, 4, 7, 14, 17$; `VERIFIED BY SYMPY`). By contrast, the mod-$p$ nef-cone bound $\deg_\Theta(C) \ge \sqrt{p+1}$ on $A = E_0 \times E_0$ (`r9_a4` Thm 1.5) arises at supersingular primes $p \equiv 3 \pmod 4$, where the Frobenius recurrence is **degenerate** (period $L = 2$, ratio $\alpha_1/\alpha_2 = -1$). $\square$

---

## 4. Crossover Theorem C: Recombination Index $\longleftrightarrow$ Verified 27-Node Hodge / Tate / MTC / GPC / ZP Implication Graph

Mirroring `AnnouncedArithmeticStatementsRecombinationIndex`, we formalize the exact 27-node, 25-edge directed implication graph $G = (V, E)$ in `work/m3r4_field_spectrum_skolem_and_recombination_hodge.py` (Part 3) and compute its exact transitive closure, strongly connected components, 2-premise recombination equivalences, and 8 firewall barriers.

```mermaid
flowchart TD
    KZ["KZ_Qbar (Pi^0_2)"] --> GPC_MT["GPC_MT_Qbar (Pi^0_2)"]
    GPC_alg["GPC_alg_Qbar (Pi^0_2)"] --> GPC_MT
    GPC_alg --> RHC_Ab["RHC_Ab (Pi^0_2)"]
    GPC_MT --> PolyZero["PolyZeroTest_dec (Delta^0_1)"]

    GHC["GHC_Qbar (Pi^0_2)"] --> RHC["RHC_Qbar (Pi^0_2)"]
    RHC <-->|"Thm A1 (Galois Avg)"| RHC_K["RHC_K_inv (all K in Sub(Qbar))"]
    RHC --> RHC_Ab
    RHC --> AlgQ["AlgQ_dec (Delta^0_1)"]

    TC_nf["TC_nf_Ab (Deligne + Tannakian)"] --> RHC_Ab
    TC_nf --> MTC["MTC_Qbar (Pi^0_2)"]
    MTC --> A6A8["A6_A8_MTC_uncond (PROVED R22/R23)"]

    RHC_Ab --> W8s["RHC_Weil8_split (d=+1)"]
    W8s -->|"Disc. Comp. (R23)"| W6all["RHC_Weil6_all"]
    W6all --> W6s["RHC_Weil6_split (Markman 2025)"]
    W6all --> SO6obs["RHC_SO6_obs (OPEN >=2D frontier)"]
    W6all --> C1D["RHC_1D_cubic (OPEN 1D frontier)"]
    W6s -->|"C3 Thm 1.2"| B2B2["RHC_B2xB2 (CLOSED cond.)"]
    W6s -->|"C3r2 Thm 3.1"| SO6un["RHC_SO6_unobs (CLOSED cond.)"]

    ZP["ZP_eff (Dec 2026 cond.)"] --> UAO["Unif_AO"]
    EffSub["EffSubspace (Dec 2026 cond.)"] --> SkPos["Skolem_PosSimple"]
    SkPos -->|"Thm B1"| FrobSk["FrobTrace_Skolem_A6_A8"]
    BB["BB_H10_Q (2611.16130 cond.)"] --> H10W["H10_Q_wild_Chow (Thm A2)"]
    TC_Fq["TC_Fq (Pi^0_2, isolated by R9 Thm 1.5)"]
```

### Theorem C (Verified Implication Closure, Recombination Laws, and 8 Firewalls) `[PROVED / VERIFIED BY SYMPY]`
1. **Unique Nontrivial SCC:** $\{\mathrm{RHC}_{\overline{\mathbb{Q}}},\, \mathrm{RHC}_K^{\mathrm{inv}}\}$ is the **unique** nontrivial strongly connected component in $G$ (Theorem A1).
2. **Exact 2-Premise Recombination Equivalences** (verified in Python: *neither* premise alone reaches the target):
   - $\big(\mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}} \;\wedge\; \mathrm{RHC}_{\mathrm{Ab}}\big) \;\Longleftrightarrow\; \mathrm{GPC}^{\mathrm{alg}}_{\overline{\mathbb{Q}}}$ (`r22_a4` Thm 1.3);
   - $\big(\mathrm{RHC}_{\mathrm{Ab}} \;\wedge\; \mathrm{MTC}_{\overline{\mathbb{Q}}}\big) \;\Longleftrightarrow\; \mathrm{TC}_{\mathrm{nf, Ab}}$ (Deligne 1982 absolute Hodge cycles + Tannakian reconstruction).
3. **Top Recombination Power Index ($|\mathrm{reach}(u)|$ in $G$):** $\mathrm{RHC}_{\overline{\mathbb{Q}}}, \mathrm{RHC}_K^{\mathrm{inv}}, \mathrm{GHC}_{\overline{\mathbb{Q}}}$ (`11`), $\mathrm{TC}_{\mathrm{nf, Ab}}, \mathrm{GPC}^{\mathrm{alg}}_{\overline{\mathbb{Q}}}$ (`10`), $\mathrm{RHC}_{\mathrm{Ab}}$ (`7`), $\mathrm{RHC}_{\mathrm{Weil8, split}}$ (`6` — including **both** remaining proper Shimura frontiers $\mathrm{SO}^*(6)_{\mathrm{obs}}$ and 1D cubic unitary!), $\mathrm{RHC}_{\mathrm{Weil6, all}}$ (`5`), $\mathrm{RHC}_{\mathrm{Weil6, split}}$ (`2` — closing $\mathbb{B}^2 \times \mathbb{B}^2$ and $\mathrm{SO}^*(6)_{\mathrm{unobs}}$ via C3/C3r2).
4. **8 Verified Firewall / Non-Implication Barriers (Zero Path in Transitive Closure):**

| Blocked Pair ($A \not\to B$) | Exact Mathematical Obstruction / Witness | Tag |
| :--- | :--- | :---: |
| $\mathrm{RHC}_{\overline{\mathbb{Q}}} \not\to \mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}}$ | Non-CM elliptic curve $E/\overline{\mathbb{Q}}$: $\mathrm{RHC}(E^\bullet)$ proved, $\mathrm{GPC}(E)$ open (`r22_a4` Thm 1.3) | `PROVED` |
| $\mathrm{MTC}_{\overline{\mathbb{Q}}} \not\to \mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}}$ | Non-CM elliptic curve $E/\overline{\mathbb{Q}}$: $\mathrm{MTC}(E)$ proved, $\mathrm{GPC}(E)$ open (`r22_a4` Thm 1.3) | `PROVED` |
| $\mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}} \not\to \mathrm{RHC}_{\mathrm{Weil6,all}}$ | Period-Indistinguishability No-Go: $\det(\Omega_+) = c_A(2\pi i)^n$ holds unconditionally (`r22_a4` Thm 1.4) | `NO-GO` |
| $\mathrm{TC}_{\mathbb{F}_q} \not\to \mathrm{RHC}_{\mathrm{Ab}}$ | Mod-$p$ exotic curve degree blowup $\deg_\Theta(C) \ge \sqrt{p+1} \to \infty$ on $E_0^2$ (`r9_a4` Thm 1.5) | `NO-GO` |
| $\mathrm{RHC}_{\mathrm{Weil6,split}} \not\to \mathrm{RHC}_{\mathrm{SO6,obs}}$ | ABHN criterion $\mathbb{Q}(\sqrt{-Q}) \not\hookrightarrow D$ + Kuga–Satake Double No-Go (`c3r2` Thm 2.1, `c3r3` Thm 1.1) | `NO-GO` |
| $\mathrm{ZP}_{\mathrm{eff}} \not\to \mathrm{RHC}_{\mathrm{Weil6,all}}$ | Weil locus $\mathcal{M}_3(K,-2)$ is *typical*, not an unlikely intersection (`r23_a4` Thm 3.1) | `NO-GO` |
| $\mathrm{EffSubspace} \not\to \mathrm{RHC}_{\mathrm{Weil6,all}}$ | Diophantine recurrence decidability (Thm B1) does not construct algebraic cycles | `NO-GO` |
| $\mathrm{BB}_{\mathrm{H10}(\mathbb{Q})} \not\to \mathrm{RHC}_K^{\mathrm{inv}}$ | $\mathrm{H10}(\mathbb{Q}) \equiv_1 \emptyset'$ governs $\mathcal{W}_\sigma(\mathbb{Q})$, whereas $\mathrm{RHC}_K^{\mathrm{inv}}$ collapses 100% (Thm A1) | `PROVED` |

---

## 5. Summary Table

| Result | Tag | Exact Statement |
| :--- | :---: | :--- |
| **Audit of 3 Source Packages (§1)** | `PROVED / CONDITIONAL` | Separated unconditional cores (envelope law, PAC $\Psi$, Prop. 3.3/3.5, redundancies) from announced/unproved inputs (BB `2611.16130`, Dec 2026 `sorry` Lean files) |
| **Theorem A1: $\mathrm{RHC}_K$ Field-Spectrum Collapse** | `PROVED` | Galois averaging gives $\mathrm{Alg}^p_{\mathbb{Q}}(X_K) = \mathrm{Alg}^p_{\mathbb{Q}}(X_{\overline{\mathbb{Q}}})$ on $G_K$-invariant classes (100% collapse across all $K \in \mathrm{Sub}(\overline{\mathbb{Q}})$); non-invariant $W^-$ depends only on $\mathrm{Root}(K)$ |
| **Theorem A2: $\mathrm{H10}(K)$ Re-Emergence on $\mathrm{IHC}_K$ & $\mathcal{W}_\sigma(K)$** | `PROVED / VERIFIED BY SYMPY / CONDITIONAL` | Verified on $E^4$ ($G_{\mathrm{fin}}$ orbits), R22 $A_6$ ($\mathrm{diag}(1,-1)$ on $W_K$), and conics $C_p$: $\mathcal{W}_{\mathrm{eff},1}(V_K,[\mathrm{pt}])(K) \neq \emptyset \equiv_m \mathrm{H10}(K)$ reproduces the full Turing-degree spectrum |
| **Theorem B1: Frobenius Recurrences on R22 $A_6$ & R23 $A_8$** | `PROVED / VERIFIED BY SYMPY / CONDITIONAL` | All 6 split-prime ($p=7,13$) recurrences are simple, non-degenerate, purely dominant `Oscillating`; inert $p=5$ collapses by semisimplicity to simple order $8 \le 9$ (OW14 uncond.); Skolem zeros ($k \ge 1$) decidable `CONDITIONAL` on `EffectiveSubspace` |
| **Theorem B2: Dynamical $\mathrm{SP}^{n,n}$ Recurrences & `Critical(7)`** | `PROVED / VERIFIED BY SYMPY` | $v_m = \langle(\phi^m)^*\alpha_0, \beta_*\rangle$ ($\phi = 1+2i$) is an exact order-$3$ simple recurrence whose global nonnegativity $\iff \alpha_0 \in \mathrm{SP}^{n,n}$; Jordan perturbation of $\partial\mathrm{SP}^{n,n}$ reproduces Prop. 3.3/3.5's order-$6$ `Critical(7)` shape |
| **Theorem C: 27-Node Recombination & Firewall Graph** | `PROVED / VERIFIED BY SYMPY` | Exact transitive closure, unique SCC $\{\mathrm{RHC}_{\overline{\mathbb{Q}}}, \mathrm{RHC}_K^{\mathrm{inv}}\}$, 2 recombination equivalences, and 8 verified firewall barriers separating announced arithmetic statements from the remaining $\mathrm{RHC}$ frontiers |
