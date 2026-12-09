# Round 13 Report (Slot 2): Reverse Mathematics & Logical Complexity of Lefschetz $(1,1)$, Grothendieck's Standard Conjectures $B(X)$ & $D(X)$, & Relativized Manin Bilinear Cup-Products

**Role:** Slot 2 (Round 13 — Reverse Mathematics & Manin/Ganz Decidability Interface)  
**Companion Verification Script:** `work/r13_revmath_standard_conjectures.py` (all symbolic & numerical assertions passed, exit code 0)  
**Prior-Round & Archive Anchors:** `reports/r12_a2_revmath_hodge_and_manin_reversals.md`, `reports/r14_a4_revmath_arithmetic_hodge_lifting.md`, `HodgeArchive/proof_dossier.md` (§§6–8)  
**Epistemic Standard:** Every result is proved from scratch in Simpson's framework of second-order arithmetic ($\mathrm{RCA}_0, \mathrm{WKL}_0, \mathrm{ACA}_0$) and tagged `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, or `NO-GO`. Zero unreviewed preprints are used as black boxes.

---

## Executive Verdict

1. **Exact Four-Way Reverse-Mathematics Calibration of Lefschetz $(1,1)$ & Ruthless Refutation of the Naive Period-Inequality Rank Sandwich (`[PROVED / VERIFIED BY SYMPY / NO-GO / CONDITIONAL / OPEN]`):**
   - **$\mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$ (Existential form over $\overline{\mathbb{Q}}$) `[PROVED]`:** A single **$\Pi^0_2$** sentence (Shoenfield-absolute, true in $\mathbb{N}$). Over $\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$, **pointwise** Néron–Severi membership $\alpha \in \mathrm{NS}(X)$ (and $\mathrm{NS}(X)_{\mathbb{Q}}$) is uniformly **$\Delta^0_1$**, and both the computable effective divisor-cancellation upper bound $M_{\mathrm{ub}}(X, \alpha)$ **and** the exact integral minimum $M_{\min}^{\mathbb{Z}}(X, \alpha) = \min\{M \ge 0 : \alpha + M[H] \in \mathrm{Eff}^1(X, \mathbb{Z})\}$ exist in **$\mathrm{RCA}_0$** (exploiting $m = 1$ for divisors and $\Delta^0_1$ decidability of $\mathrm{Eff}^1(X, \mathbb{Z})$).
   - **$\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\mathbb{C}_{\mathrm{comp}})$ (Uniform $\mathrm{NS}(X_n)_{\mathbb{Q}}$ basis extraction over computable-period families) `[PROVED / VERIFIED BY SYMPY]`:** Equivalent to **full $\mathrm{ACA}_0$** over $\mathrm{RCA}_0$ (via $A_n = E_i \times E_n$).
   - **Ruthless Refutation of the Naive Period-Inequality Sandwich for $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$ (`[PROVED / VERIFIED BY SYMPY / NO-GO]`):** Testing pointwise membership $\alpha \in \mathrm{NS}(X_n)_{\mathbb{Q}}$ in $\Delta^0_1$ does **NOT** yield a $\Sigma^0_1$ upper bound shrinking to $\rho(X_n)$! Because $\operatorname{rank}_{\mathbb{R}}(P_{2,0}) \le 2h^{2,0}(X_n)$ while $\operatorname{rank}_{\mathbb{Q}}(P_{2,0}) = b_2(X_n) - \rho(X_n) = \dim_{\mathbb{Q}} T(X_n)_{\mathbb{Q}}$, the period-inequality upper bound stalls permanently at $U = b_2 - 2h^{2,0} = h^{1,1}(X_n)$ whenever $\rho(X_n) < h^{1,1}(X_n)$. On $A = E_i \times E_{i\sqrt{2}}$ ($\rho = 2 < 4 = h^{1,1}$), Pell-convergent perturbations $p_k/q_k \to \sqrt{2}$ produce $\varepsilon$-perturbations ($\varepsilon < 3.1 \times 10^{-23}$) jumping $\dim_{\mathbb{Q}}\ker(P_{2,0})$ from $2$ to $4$.
   - **Exact Status of $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$:**
     - **Maximal Picard regime ($\rho(X_n) = h^{1,1}(X_n)$):** The two-sided period-inequality sandwich **succeeds in $\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$** (`[PROVED / SYMPY]`).
     - **General $X_n/\overline{\mathbb{Q}}$:** Unconditionally provable in **$\mathrm{ACA}_0$** (`[PROVED]`); collapses to **$\mathrm{RCA}_0 + \mathrm{TC}^1_{\mathbb{F}_q}$** via Poonen–Testa–van Luijk (2015) (and unconditionally to **$\mathrm{RCA}_0$** for abelian varieties and K3 surfaces) (`[CONDITIONAL]`); unconditionally resolving $\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}} \vdash \mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$ is **`[OPEN]`**, and proving $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}}) \implies \mathrm{ACA}_0$ over $\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}$ would **refute $\mathrm{TC}^1_{\mathbb{F}_q}$** (via $\mathrm{REC}$, `[PROVED]`).

2. **Exact Arithmetic-Hierarchy & Reverse-Math Calibration of Grothendieck's Standard Conjectures $B(X)$ and $D(X)$ (`[PROVED / VERIFIED BY SYMPY]`):**
   - **Standard Conjecture $B_{\overline{\mathbb{Q}}}$ (Lefschetz) & $C_{\overline{\mathbb{Q}}}$ (Künneth):** Pure Betti linear algebra computes $[\Lambda_k] \in H^{2k}(X \times X, \mathbb{Q})$ via $C_k = (-1)^k (M_{L^{n-k}}^{-1} G_k^{-1})^T$ in polynomial time $\mathbf{P}$ (verified on $\mathbb{P}^1 \times \mathbb{P}^2$). Hence $B_{\overline{\mathbb{Q}}}$ and $C_{\overline{\mathbb{Q}}}$ are **$\Pi^0_2$** (Shoenfield-absolute), and $\mathrm{RCA}_0 + B_{\overline{\mathbb{Q}}}$ extracts a computable algebraic correspondence $Z_k$ and degree upper bound $B_{\mathrm{ub}}(X, k)$.
   - **Standard Conjecture $D_{\overline{\mathbb{Q}}}$ (Homological = Numerical Equivalence) — Exact $\Pi^0_2$ Collapse:** Because $\mathrm{NumZero}(X,p,Z) \equiv \forall W\,(\int_X Z\cdot W = 0)$ is **$\Pi^0_1$** and $\mathrm{HomZero}(X,p,Z) \equiv ([Z]_{\mathrm{hom}} = 0)$ is **$\Delta^0_1$**, the implication $\Pi^0_1 \to \Delta^0_1$ collapses to **$\Sigma^0_1$** per $(X,p,Z)$, making $D_{\overline{\mathbb{Q}}}$ **strictly $\Pi^0_2$** (NOT $\Pi^0_3$!), hence Shoenfield-absolute! Over $\mathrm{RCA}_0 + D_{\overline{\mathbb{Q}}}$, numerical equivalence is $\Delta^0_1$ and a computable dual-witness function $(X,p,Z) \mapsto W(X,p,Z)$ exists.
   - **Standard-Conjecture Sandwich Theorem (`proof_dossier.md` §8):** $D(X)$ equates two $\Sigma^0_1$ lower bounds ($L_p^{\mathrm{num}}(s) \uparrow$ and $L_p^{\mathrm{hom}}(s) \uparrow$), which alone does not create an upper bound; paired with any sound computable descending upper bound $U_p(s) \downarrow r$, $\mathrm{RCA}_0 + D_{\overline{\mathbb{Q}}}$ extracts the exact numerical rank, dual bases $(Z_i, W_j)$ with invertible Gram matrix $G$, and the Jannsen numerical motive projector $\Pi_{\mathrm{num}}$ via $G^{-1}$. Unconditionally, uniform numerical rank extraction $n \mapsto r_{\mathrm{num}}^p(X_n)$ is provable in **$\mathrm{ACA}_0$**.

3. **Exact Lightface-to-Boldface Threshold for Manin Bilinear Cup-Products (`[PROVED / VERIFIED BY SYMPY / NO-GO]`):**
   - **Finite-Code Lightface Barrier (`[PROVED / NO-GO]`):** Any Manin cup-product realizability principle quantifying over sequences of **finite** geometric tuples $I_n = \langle X_n, S_1^{(n)}, \dots, S_{c_n}^{(n)}, \gamma^{(n)} \rangle$ — even when $X_n/\overline{\mathbb{Q}}$, $c_n$, the 2-cycles, and $\gamma^{(n)}$ ALL vary with $n$ — stays **strictly at $\mathrm{RCA}_0 + \exists\emptyset'$** (still refuted as an $\mathrm{ACA}_0$-reversal by $\mathrm{REC}(\emptyset')$).
   - **Exact Minimal Full-$\mathrm{ACA}_0$ Upgrades on Fixed $X = \mathbb{P}^2 \times \mathbb{P}^2$ (`[PROVED / VERIFIED BY SYMPY]`):** Escaping $\mathrm{REC}(\emptyset')$ requires each index $n$ to carry an **infinite (second-order) geometric datum**. We prove exact equivalence to **full $\mathrm{ACA}_0$** over $\mathrm{RCA}_0$ for two minimal upgrades on the single 4-fold $X = \mathbb{P}^2 \times \mathbb{P}^2$:
     1. **Countable Integral 2-Cycle Sequence $(S_k^{(n)}, \gamma_k^{(n)})_{k \in \mathbb{N}}$** (purely integral, **linearly consistent** in $H^4(X, \mathbb{Z})$ for every $n$, using the exact rank-1 bilinear discriminant obstruction $c_2^2 - 4c_1 c_3 = (a_1 b_2 - a_2 b_1)^2 \ge 0$);
     2. **Computable Kähler Class Sequence $\omega_n = h_1 + (1 + t_n)h_2$** (a single Kähler degree constraint $\int_X (D_1 \cdot D_2)\cdot \omega_n^2 = y_n^2 - b_2^2 = 1$).

---

## 1. Reverse Mathematics of the Lefschetz $(1,1)$ Theorem

### 1.1 Existential Form $\mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$ & Exact Integral Cancellation in $\mathrm{RCA}_0$ `[PROVED]`

Let $X \subset \mathbb{P}^N_{\overline{\mathbb{Q}}}$ be an explicitly presented smooth projective variety with hyperplane class $H = [\mathcal{O}_X(1)] \in H^2(X, \mathbb{Z})$. From the defining equations of $X/\overline{\mathbb{Q}}$, effective triangulation computes $H^2(X(\mathbb{C}), \mathbb{Z})$ (as a finitely generated abelian group) and the fast-Cauchy $(2,0)$-Hodge projection $P_{2,0}: H^2(X, \mathbb{Q}) \to H^{2,0}(X) \cong \mathbb{C}^{h^{2,0}}$.

Define the $\Pi^0_1$ Hodge predicate and $\Sigma^0_1$ divisor-algebraicity predicate:
$$\mathrm{Hdg}^1(X, \alpha) \;\equiv\; \forall k \in \mathbb{N}\;\big(\|P_{2,0}(\alpha)\|^2 \le 2^{-k}\big) \;\in\; \Pi^0_1,$$
$$\mathrm{Alg}^1_{\mathbb{Z}}(X, \alpha) \;\equiv\; \exists M \in \mathbb{Z}_{\ge 0}\,\exists D \in \mathrm{Eff}^1(X_{\overline{\mathbb{Q}}})\;\big(\alpha + M[H] = [D] \text{ in } H^2(X, \mathbb{Z})\big) \;\in\; \Sigma^0_1.$$
*(Note on $m = 1$: By Serre's theorem, for every line bundle $\mathcal{L} \in \operatorname{Pic}(X)$ with $c_1(\mathcal{L}) = \alpha$, $\mathcal{L}(M)$ is globally generated for $M \gg 0$, so $H^0(X, \mathcal{L}(M)) \neq 0$ produces an effective divisor $D$ with $[D] = \alpha + M[H]$ in $H^2(X, \mathbb{Z})$ — no rational multiplier $m > 1$ is needed in codimension $1$!)*

**Theorem 1.1 (Calibration of $\mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$ over $\mathrm{RCA}_0$) `[PROVED]`.**
1. **Arithmetic Complexity:** The existential Lefschetz $(1,1)$ principle over $\overline{\mathbb{Q}}$,
   $$\mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}}) \;\equiv\; \forall (X/\overline{\mathbb{Q}},\, \alpha \in H^2(X, \mathbb{Z}))\;\big(\mathrm{Hdg}^1(X, \alpha) \implies \mathrm{Alg}^1_{\mathbb{Z}}(X, \alpha)\big),$$
   is equivalent in $\mathrm{RCA}_0$ to the single **$\Pi^0_2$** sentence $\forall (X, \alpha)\,\exists s\,\big(\|P_{2,0}(\alpha)\|^2 > 2^{-s} \lor \mathrm{Alg}^1_0(X, \alpha, s)\big)$, hence is **Shoenfield-absolute** (and true in $\mathbb{N}$).
2. **$\Delta^0_1$ Pointwise Membership & Computable Cancellation Bounds in $\mathrm{RCA}_0$:** Over $\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$:
   - Pointwise Néron–Severi membership $\{(X, \alpha) : \alpha \in \mathrm{NS}(X)\}$ (and $\{(X, \alpha) : \alpha \in \mathrm{NS}(X)_{\mathbb{Q}}\}$) is **$\Delta^0_1$** and exists as a set;
   - Both the computable cancellation upper bound $M_{\mathrm{ub}}(X, \alpha) := M(w_{\min}(X, \alpha))$ **and** the **exact integral minimum**
     $$M_{\min}^{\mathbb{Z}}(X, \alpha) \;:=\; \min\big\{M \ge 0 : \alpha + M[H] \in \mathrm{Eff}^1(X, \mathbb{Z})\big\}$$
     exist as total computable functions on $\mathrm{NS}(X)$ in **$\mathrm{RCA}_0$**.

*Proof.*
- *(1) & $\Delta^0_1$ membership:* Identical to the Post–Hodge $\Sigma^0_1$-minimization argument (`reports/r14_a4_revmath_arithmetic_hodge_lifting.md`, Thm 3.2): soundness ensures $\|P_{2,0}(\alpha)\|^2 > 2^{-s}$ and $\mathrm{Alg}^1_0(X, \alpha, t)$ are mutually exclusive, so $g(X, \alpha) := \mu s\,(\|P_{2,0}(\alpha)\|^2 > 2^{-s} \lor \mathrm{Alg}^1_0(X, \alpha, s))$ is total in $\mathrm{RCA}_0$ and decides $\alpha \in \mathrm{NS}(X)$ via $\mathrm{Alg}^1_0(X, \alpha, g(X, \alpha))$.
- *(2) Exact $M_{\min}^{\mathbb{Z}}(X, \alpha)$ in $\mathrm{RCA}_0$:* On $\alpha \in \mathrm{NS}(X)$, $M_{\mathrm{ub}}(X, \alpha) = M(g(X, \alpha))$ gives a finite search range $0 \le M \le M_{\mathrm{ub}}(X, \alpha)$. For each fixed $M$, every effective divisor $D$ of class $\alpha + M[H]$ has **fixed degree** $d_M = (\alpha + M[H]) \cdot H^{n-1} \in \mathbb{Z}_{\ge 0}$, so the Hilbert/Chow parameter space $\mathcal{H}_{d_M}(\alpha + M[H])$ is an explicitly presented **finite-type scheme** over $\overline{\mathbb{Q}}$. By the constructive $u$-resultant Weak Nullstellensatz in $\mathrm{RCA}_0$ (`reports/r14_a4_revmath_arithmetic_hodge_lifting.md`, Thm 1.1; cf. Round 4 Thm 2.1), testing $\mathcal{H}_{d_M}(\alpha + M[H])(\overline{\mathbb{Q}}) \neq \emptyset$ (i.e. $\alpha + M[H] \in \mathrm{Eff}^1(X, \mathbb{Z})$) is **$\Delta^0_1$**. Checking $M = 0, 1, \dots, M_{\mathrm{ub}}(X, \alpha)$ in $\mathrm{RCA}_0$ computes the exact minimum $M_{\min}^{\mathbb{Z}}(X, \alpha)$. $\square$

*(Sharp Distinction: The **rational** minimum $M_{\min}^{\mathbb{Q}}(X, \alpha) = \min\{M \ge 0 : \exists m \ge 1\,(m\alpha + M[H] \in \mathrm{Eff}^1(X, \mathbb{Z}))\}$ still requires deciding rational effective-cone membership $\mathrm{Eff}^1_{\mathbb{Q}}$, because $m \ge 1$ is unbounded!)*

---

### 1.2 Uniform Basis Extraction: $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\mathbb{C}_{\mathrm{comp}}) \leftrightarrow \mathrm{ACA}_0$ vs. The Period-Inequality Obstruction for $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$ `[PROVED / VERIFIED BY SYMPY / NO-GO]`

Now compare **uniformly computing the Picard rank $\rho(X_n) = \dim_{\mathbb{Q}}\mathrm{NS}(X_n)_{\mathbb{Q}}$ and a $\mathbb{Q}$-basis of $\mathrm{NS}(X_n)_{\mathbb{Q}}$** across a sequence $(X_n)_{n \in \mathbb{N}}$ in two input regimes: computable-period complex varieties $\mathbb{C}_{\mathrm{comp}}$ vs. explicit $\overline{\mathbb{Q}}$-varieties.

**Theorem 1.2 (Full $\mathrm{ACA}_0$ Equivalence over $\mathbb{C}_{\mathrm{comp}}$) `[PROVED / VERIFIED BY SYMPY]`.**  
*Over $\mathrm{RCA}_0$, the principle $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\mathbb{C}_{\mathrm{comp}})$ — "for every uniformly computable-period sequence of smooth projective complex varieties $(X_n)_{n \in \mathbb{N}}$, the sequence $(r_n, B_n)_{n \in \mathbb{N}}$ of Picard ranks $r_n = \rho(X_n)$ and $\mathbb{Q}$-bases $B_n$ of $\mathrm{NS}(X_n)_{\mathbb{Q}} \subseteq H^2(X_n, \mathbb{Q})$ exists" — is **equivalent to full $\mathrm{ACA}_0$**.*

*Proof.* ($\mathrm{ACA}_0 \Rightarrow$) For each $n$, $r_n \ge r \iff \exists v_1,\dots,v_r \in \mathbb{Q}^{b_2(X_n)}$ linearly independent with $\forall k\,(\|P_{2,0}^{(n)}(v_j)\|^2 \le 2^{-k})$, which is $\Sigma^0_2$ in $(P_{2,0}^{(n)})$ — hence computable in $\mathrm{ACA}_0$ (using two jumps: form the $\Pi^0_1$ kernel $\ker_{\mathbb{Q}}(P_{2,0}^{(n)})$, then select the maximal rank $r_n$ and lex-least $\mathbb{Q}$-basis). ($\Rightarrow \mathrm{ACA}_0$) Immediate from Round 12 Theorem 2.2 on $A_n = E_i \times E_n$ with $\tau_n = i(1 + t_n)$, $t_n = 2^{-s}\sqrt{2}$ if $f(s) = n$ else $0$: $\rho(A_n) = 2 \iff n \in \operatorname{ran}(f)$ and $\rho(A_n) = 4 \iff n \notin \operatorname{ran}(f)$. $\square$

Now audit the naive claim that over $\overline{\mathbb{Q}}$, combining the $\Sigma^0_1$ algebraic-divisor lower bound with the strict period inequality $\|P_{2,0}(\alpha)\|^2 > 0$ gives a two-sided $\Delta^0_1$ sandwich computing $\rho(X_n)$ unconditionally in $\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$. **That naive proof FAILS whenever $\rho(X_n) < h^{1,1}(X_n)$:**

**Theorem 1.3 (The Period-Inequality Dimension Bottleneck & Exact Calibration of $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$) `[PROVED / VERIFIED BY SYMPY / NO-GO / CONDITIONAL / OPEN]`.**  
Let $X/\overline{\mathbb{Q}}$ be a smooth projective variety with $b_2 = b_2(X)$, $h^{2,0} = h^{2,0}(X)$, $h^{1,1} = b_2 - 2h^{2,0}$, and transcendental lattice $T(X)_{\mathbb{Q}} := \mathrm{NS}(X)_{\mathbb{Q}}^\perp$ of dimension $\dim_{\mathbb{Q}} T(X)_{\mathbb{Q}} = b_2 - \rho(X)$.

1. **(`NO-GO` for the Naive Period-Inequality Upper Bound when $\rho(X) < h^{1,1}(X)$):**  
   Since $P_{2,0}: H^2(X, \mathbb{Q}) \to H^{2,0}(X) \cong \mathbb{R}^{2h^{2,0}}$ has real rank $\operatorname{rank}_{\mathbb{R}}(P_{2,0}) \le 2h^{2,0}$, **no finite set of strict period inequalities** $\|P_{2,0}(w_j)\|^2 > \delta_j > 0$ (nor any finite-precision approximation of $P_{2,0}$ to accuracy $\varepsilon > 0$) can certify $\rho(X) < h^{1,1}(X)$!  
   Explicitly, for $A = E_i \times E_{i\sqrt{2}}$ ($b_2 = 6$, $h^{2,0} = 1$, $h^{1,1} = 4$, $\rho(A) = 2$, $\dim_{\mathbb{Q}} T(A)_{\mathbb{Q}} = 4 > 2 = 2h^{2,0}$):
   - Every $\mathbb{Q}$-subspace $V \subseteq T(A)_{\mathbb{Q}}$ of dimension $3$ has $\mathbb{R}$-linearly dependent images under $P_{2,0}: \mathbb{Q}^6 \to \mathbb{C} \cong \mathbb{R}^2$;
   - For every $\varepsilon > 0$ (verified in `work/r13_revmath_standard_conjectures.py` Part 1 via Pell convergents $(1+\sqrt{2})^k = p_k + q_k\sqrt{2}$ at $k = 15, 30$ with $|p_k/q_k - \sqrt{2}| \approx 9.3 \times 10^{-12}, 3.1 \times 10^{-23}$), replacing $\sqrt{2}$ by $p_k/q_k$ yields a period matrix $P_{2,0}^{(\varepsilon)}$ within $\varepsilon$ of $P_{2,0}$ whose $\mathbb{Q}$-kernel jumps from $\rho = 2$ to $\rho' = 4$ (annihilating $q_k e_6 + p_k e_3$ and $q_k e_4 - p_k e_5$).
   - Consequently, the period-inequality upper bound stalls permanently at $U(s) \equiv h^{1,1}(X) > \rho(X)$ whenever $\rho(X) < h^{1,1}(X)$.
2. **(Exact Success Regime of the Period-Inequality Sandwich — `PROVED / VERIFIED BY SYMPY`):**  
   For any sequence $(X_n/\overline{\mathbb{Q}})$ of varieties with **maximal Picard number** $\rho(X_n) = h^{1,1}(X_n)$ (e.g., $E_i \times E_i$, singular K3 surfaces $\rho = 20$, or surfaces with $p_g = 0$), the two-sided $\Delta^0_1$ sandwich $L_n(s) \uparrow \rho(X_n)$ vs. $U_n(s) = b_2(X_n) - \operatorname{rank}_{\mathbb{R}}^{\text{cert}}(P_{2,0}^{(n)}, s) \downarrow h^{1,1}(X_n)$ **meets in finite time**, proving $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$ on this class in **$\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$**!
3. **(General $X_n/\overline{\mathbb{Q}}$ — Exact Reverse-Math Bounds):**
   - **Unconditional Upper Bound (`PROVED`):** $\mathrm{ACA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$ (in fact $\mathrm{ACA}_0$ alone, in **one Turing jump $\emptyset'$** via $\Sigma^0_1$ divisor enumeration $\rho(X_n) \ge r$) proves $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$.
   - **Conditional Collapse to $\mathrm{RCA}_0$ (`CONDITIONAL on TC^1_{F_q}`):** Replacing the stalled period-inequality upper bound by the $\ell$-adic Frobenius / Artin–Tate discriminant upper bound of Poonen–Testa–van Luijk (2015) (and Charles 2014) collapses $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$ to **$\mathrm{RCA}_0 + \mathrm{TC}^1_{\mathbb{F}_q}$** (and unconditionally to **$\mathrm{RCA}_0$** for abelian varieties and K3 surfaces).
   - **Unconditional Status (`OPEN`) & $\omega$-Model Barrier (`PROVED`):** Whether $\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}}) \vdash \mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$ for all $X_n/\overline{\mathbb{Q}}$ (without $\mathrm{TC}^1_{\mathbb{F}_q}$) is **`OPEN`**. Conversely, proving $\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}}) \vdash (\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}}) \implies \mathrm{ACA}_0)$ would **immediately refute $\mathrm{TC}^1_{\mathbb{F}_q}$** (since under $\mathrm{TC}^1_{\mathbb{F}_q}$, $\rho(X_n)$ is computable, so the minimal $\omega$-model $\mathrm{REC} \models \mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}}) + \neg\mathrm{ACA}_0$). $\square$

---

## 2. Exact Arithmetic-Hierarchy & Reverse-Math Calibration of Grothendieck's Standard Conjectures $B(X)$ and $D(X)$

### 2.1 Standard Conjecture $B(X)$ (Lefschetz) & $C(X)$ (Künneth): $\Pi^0_2$ Complexity & $\mathrm{RCA}_0$ Extraction `[PROVED / VERIFIED BY SYMPY]`

Let $X \subset \mathbb{P}^N_{\overline{\mathbb{Q}}}$ be a smooth projective variety of dimension $n$, with hyperplane class $h = [H] \in H^2(X, \mathbb{Q})$. Fix rational Betti bases $\{e_i^{(k)}\}_{i=1}^{b_k}$ of $H^k(X, \mathbb{Q})$ (computable from the defining equations of $X/\overline{\mathbb{Q}}$). Let:
- $G_k \in \mathrm{GL}_{b_k}(\mathbb{Q})$ be the Poincaré duality pairing matrix $(G_k)_{a,j} := \int_X e_a^{(k)} \cup e_j^{(2n-k)}$;
- $M_{L^{n-k}} \in \mathrm{GL}_{b_k}(\mathbb{Q})$ be the matrix of the Hard Lefschetz isomorphism $L^{n-k}: H^k(X, \mathbb{Q}) \xrightarrow{\sim} H^{2n-k}(X, \mathbb{Q})$, $\alpha \mapsto \alpha \cup h^{n-k}$.

**Lemma 2.1 (Exact Rational Linear-Algebra Formula for $[\Lambda_k]$ in $\mathbf{P}$) `[PROVED / VERIFIED BY SYMPY]`.**  
*For every $0 \le k \le n$, the inverse Lefschetz operator $\Lambda_k = (L^{n-k})^{-1}: H^{2n-k}(X, \mathbb{Q}) \xrightarrow{\sim} H^k(X, \mathbb{Q})$ is realized by the correspondence class $[\Lambda_k] = \sum_{a,b=1}^{b_k} (C_k)_{a,b}\, e_a^{(k)} \otimes e_b^{(k)} \in H^{2k}(X \times X, \mathbb{Q})$, where*
$$C_k \;=\; (-1)^k \Big(M_{L^{n-k}}^{-1}\, G_k^{-1}\Big)^T \;\in\; \mathrm{GL}_{b_k}(\mathbb{Q}),$$
*computed from $(G_k, M_{L^{n-k}})$ purely by exact rational matrix inversion in polynomial time $\mathbf{P}$ (zero period computation!). Similarly, the $k$-th Künneth projector $[\pi_k] \in H^{2n}(X \times X, \mathbb{Q})$ is given by $C_{\pi_k} = (-1)^k (G_k^{-1})^T$.*

*Proof.* For $\Gamma = \sum_{a,b} c_{ab}\, e_a^{(k)} \otimes e_b^{(k)}$, its push-pull action $\Gamma_*(\alpha) = \mathrm{pr}_{2*}(\mathrm{pr}_1^*\alpha \cup \Gamma)$ on $e_j^{(2n-k)}$ is
$$\Gamma_*(e_j^{(2n-k)}) \;=\; \sum_{a,b} c_{ab}\left(\int_X e_j^{(2n-k)} \cup e_a^{(k)}\right) e_b^{(k)} \;=\; \sum_b \left(\sum_a (-1)^k c_{ab} (G_k)_{a,j}\right) e_b^{(k)},$$
using graded-commutativity $e_j^{(2n-k)} \cup e_a^{(k)} = (-1)^{k(2n-k)} e_a^{(k)} \cup e_j^{(2n-k)} = (-1)^k (G_k)_{a,j}$. Thus the action matrix is $(-1)^k C_k^T G_k$, which equals $M_{\Lambda_k} = M_{L^{n-k}}^{-1}$ iff $C_k = (-1)^k (M_{L^{n-k}}^{-1} G_k^{-1})^T$. *(SymPy verification in `work/r13_revmath_standard_conjectures.py` Part 2 on the 3-fold $X = \mathbb{P}^1 \times \mathbb{P}^2$: $M_{L^3} = [[3]]$, $M_{L^1} = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$, $G_2 = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$, yielding $[\Lambda_0] = \frac{1}{3}$ and $[\Lambda_2] = -x \otimes x + x \otimes y + y \otimes x$, with $M_{L^1} (C_2^T G_2) = I_2$.)* $\square$

**Theorem 2.2 (Exact Complexity & $\mathrm{RCA}_0$ Extraction for $B_{\overline{\mathbb{Q}}}$ and $C_{\overline{\mathbb{Q}}}$) `[PROVED / VERIFIED BY SYMPY]`.**
1. Because $[\Lambda_k] \in H^{2k}(X \times X, \mathbb{Q})$ (and $[\pi_k] \in H^{2n}(X \times X, \mathbb{Q})$) are $\Delta^0_1$ computable from $X/\overline{\mathbb{Q}}$, algebraicity of $[\Lambda_k]$ is purely **$\Sigma^0_1$**, so both $B_{\overline{\mathbb{Q}}}$ and $C_{\overline{\mathbb{Q}}}$ are **$\Pi^0_2$** sentences (hence **Shoenfield-absolute** between all transitive models of $\mathrm{ZF}$, invariant under forcing).
2. Over $\mathrm{RCA}_0 + B_{\overline{\mathbb{Q}}}$, promised-positive $\Sigma^0_1$ minimization extracts a **total computable function** $(X, k) \mapsto (Z_k, B_{\mathrm{ub}}(X, k))$ outputting an explicit algebraic correspondence $Z_k \in \mathrm{CH}^k(X \times X)_{\mathbb{Q}}$ realizing $\Lambda_k$ and a computable degree upper bound $B_{\mathrm{ub}}(X, k)$. $\square$

---

### 2.2 Standard Conjecture $D(X)$ (Homological = Numerical Equivalence): Exact $\Pi^0_2$ Quantifier Collapse & The Standard-Conjecture Sandwich Theorem `[PROVED / VERIFIED BY SYMPY]`

Consider Grothendieck's Standard Conjecture $D_{\overline{\mathbb{Q}}}$:
$$D_{\overline{\mathbb{Q}}} \;\equiv\; \forall X/\overline{\mathbb{Q}}\,\forall p \le \dim X\,\forall Z \in \mathrm{CH}^p(X_{\overline{\mathbb{Q}}})_{\mathbb{Q}}:\; \Big(\forall W \in \mathrm{CH}^{n-p}(X_{\overline{\mathbb{Q}}})_{\mathbb{Q}},\; \int_X Z \cdot W = 0\Big) \;\implies\; [Z]_{\mathrm{hom}} = 0.$$

**Theorem 2.3 (Exact $\Pi^0_2$ Quantifier Collapse of $D_{\overline{\mathbb{Q}}}$ & Effective Dual-Witness Extraction) `[PROVED]`.**
1. **Quantifier Collapse ($\Pi^0_3 \to \Pi^0_2$):** For each explicitly coded $(X, p, Z)$:
   - The hypothesis $\mathrm{NumZero}(X, p, Z) \equiv \forall W \in \mathrm{CH}^{n-p}(X_{\overline{\mathbb{Q}}})_{\mathbb{Q}}\,(\int_X Z \cdot W = 0)$ is **$\Pi^0_1$** (the intersection pairing $\int_X Z \cdot W = \int_X [Z]_{\mathrm{hom}} \cup [W]_{\mathrm{hom}} \in \mathbb{Q}$ is $\Delta^0_1$);
   - The conclusion $\mathrm{HomZero}(X, p, Z) \equiv ([Z]_{\mathrm{hom}} = 0 \text{ in } H^{2p}(X(\mathbb{C}), \mathbb{Q}))$ is **$\Delta^0_1$** (effective triangulation / rational cohomology class equality).
   - Therefore $(\Pi^0_1 \to \Delta^0_1) \equiv (\Sigma^0_1 \lor \Delta^0_1) \equiv \mathbf{\Sigma^0_1}$ per $(X, p, Z)$:
     $$D_{\overline{\mathbb{Q}}} \;\equiv\; \forall (X, p, Z)\;\exists W \in \mathrm{CH}^{n-p}(X_{\overline{\mathbb{Q}}})_{\mathbb{Q}}\;\Big(\int_X Z \cdot W \neq 0 \;\lor\; [Z]_{\mathrm{hom}} = 0\Big) \;\in\; \mathbf{\Pi^0_2}$$
     (equivalently, $\forall (X,p,Z)\,\big([Z]_{\mathrm{hom}} \neq 0 \implies \exists W\,(\int_X Z \cdot W \neq 0)\big)$). Hence $D_{\overline{\mathbb{Q}}}$ is **strictly $\Pi^0_2$** (NOT $\Pi^0_3$!) and **Shoenfield-absolute**.
2. **Consequences in $\mathrm{RCA}_0 + D_{\overline{\mathbb{Q}}}$:**
   - Numerical equivalence $\mathrm{NumZero}(X, p, Z)$ coincides with $\mathrm{HomZero}(X, p, Z)$, hence is **$\Delta^0_1$ (computable)**;
   - By promised-positive $\Sigma^0_1$ minimization, $\mathrm{RCA}_0 + D_{\overline{\mathbb{Q}}}$ proves the existence of a **total computable dual-witness function** $(X, p, Z) \mapsto (W(X, p, Z), B_{\mathrm{dual}}(X, p, Z))$ certifying $\int_X Z \cdot W \neq 0$ whenever $[Z]_{\mathrm{hom}} \neq 0$. $\square$

**Theorem 2.4 (Standard-Conjecture Sandwich Theorem & Jannsen Semisimplicity over $\mathrm{RCA}_0$, extending `proof_dossier.md` §8) `[PROVED / VERIFIED BY SYMPY]`.**  
Let $A^p_{\mathrm{num}}(X)_{\mathbb{Q}} := \mathrm{CH}^p(X)_{\mathbb{Q}}/{\equiv_{\mathrm{num}}}$ and $A^p_{\mathrm{hom}}(X)_{\mathbb{Q}} := \operatorname{im}(\mathrm{cl}^p: \mathrm{CH}^p(X)_{\mathbb{Q}} \to H^{2p}(X, \mathbb{Q}))$, with computable non-decreasing $\Sigma^0_1$ lower bounds
$$L_p^{\mathrm{num}}(s) \;:=\; \operatorname{rank}_{\mathbb{Q}}\!\left(\int_X Z_i \cdot W_j\right)_{i, j \le s} \;\le\; L_p^{\mathrm{hom}}(s) \;:=\; \dim_{\mathbb{Q}}\operatorname{span}_{\mathbb{Q}}\{[Z_i]_{\mathrm{hom}}\}_{i \le s} \;\le\; \dim_{\mathbb{Q}} A^p_{\mathrm{hom}}(X)_{\mathbb{Q}}.$$
1. **What $D(X)$ Alone Does (and Does Not) Give:** $D(X)$ equates the limits of the two $\Sigma^0_1$ lower bounds ($r_{\mathrm{num}}^p(X) = r_{\mathrm{hom}}^p(X)$), which does **not** by itself yield a descending upper bound (`proof_dossier.md` §6: equality of two c.e. predicates does not decide them).
2. **Conditional Sandwich & Jannsen Numerical Motive Projector in $\mathrm{RCA}_0$:** Whenever an independent sound computable descending upper bound $U_p(s) \downarrow r_{\mathrm{hom}}^p(X)$ is supplied (e.g., via $\mathrm{TC}^p_{\mathbb{F}_q}$ over finite fields, or $U = 2$ on a Weil motive $M_W$ once $q(C) > 0$ certifies $L = 2$), $\mathrm{RCA}_0 + D_{\overline{\mathbb{Q}}}$ finds the least stage $s_*$ with $L_p^{\mathrm{num}}(s_*) = U_p(s_*)$, extracts dual cycle bases $(Z_i)_{i=1}^r, (W_j)_{j=1}^r$ with invertible Gram matrix $G = (\int_X Z_i \cdot W_j) \in \mathrm{GL}_r(\mathbb{Q})$, and constructs the **Jannsen semisimple motive projector**
   $$\Pi_{\mathrm{num}} \;=\; \sum_{i,j=1}^r (G^{-1})_{i,j}\, [W_j] \otimes [Z_i] \;\in\; \operatorname{End}_{\mathcal{M}_{\mathrm{num}}}(h(X))$$
   onto $\mathbf{1}(-p)^{\oplus r}$ purely by rational matrix inversion (`work/r13_revmath_standard_conjectures.py` Part 2, verifying $\det(G) = -1$ and $\Pi_{\mathrm{num}}^2 = \Pi_{\mathrm{num}}$ on $\mathbb{P}^1 \times \mathbb{P}^2$).
3. **Unconditional Uniform Numerical Rank in $\mathrm{ACA}_0$:** Since $r_{\mathrm{num}}^p(X_n) \ge r \iff \exists s\,(L_{p,n}^{\mathrm{num}}(s) \ge r)$ is **$\Sigma^0_1$** (independent of $D(X)$!), **$\mathrm{ACA}_0$** unconditionally computes the uniform numerical rank function $n \mapsto r_{\mathrm{num}}^p(X_n)$, dual bases $(Z_i^{(n)}, W_j^{(n)})$, and Jannsen projectors $\Pi_{\mathrm{num}}^{(n)}$ for every computable sequence $(X_n/\overline{\mathbb{Q}})$. $\square$

---

## 3. Upgrading Round 12's Relativization Barrier ($\mathrm{RCA}_0 + \exists\emptyset' \to$ Full $\mathrm{ACA}_0$) for Manin Bilinear Cup-Products

Round 12 Theorem 2.1 proved that for fixed $X = (\mathbb{P}^2)^{m_0}$ and fixed 2-cycles $S_1, \dots, S_c$, integer-target Manin cup-product realizability $\mathrm{CupReal}_{X, S}$ is strictly equivalent to **$\mathrm{RCA}_0 + \exists\emptyset'$**, NOT full $\mathrm{ACA}_0$. We now establish the **exact** threshold separating $\mathrm{RCA}_0 + \exists\emptyset'$ from full $\mathrm{ACA}_0$.

### 3.1 The Finite-Code Lightface Barrier `[PROVED / NO-GO]`

**Theorem 3.1 (No-Go for Varying Finite Geometric Tuples) `[PROVED / NO-GO]`.**  
*Consider the generalized Manin cup-product realizability principle $\mathrm{CupReal}_{\mathrm{fin\text{-}var}}$:*
> *"For every sequence of finite geometric tuples $I_n = \langle X_n/\overline{\mathbb{Q}},\, c_n,\, S_1^{(n)}, \dots, S_{c_n}^{(n)} \in \mathrm{CH}_2(X_n),\, \gamma^{(n)} \in \mathbb{Z}^{c_n}\rangle_{n \in \mathbb{N}}$, the set $\{n \in \mathbb{N} : \exists D_1, D_2 \in \operatorname{Pic}(X_n),\; \forall r \le c_n,\; (D_1 \cdot D_2) \cdot S_r^{(n)} = \gamma_r^{(n)}\}$ exists."*

*Even though $X_n/\overline{\mathbb{Q}}$, $c_n$, the 2-cycles $S_r^{(n)}$, and $\gamma^{(n)}$ ALL vary with $n$, $\mathrm{CupReal}_{\mathrm{fin\text{-}var}}$ is **STILL strictly equivalent to $\mathrm{RCA}_0 + \exists\emptyset'$** over $\mathrm{RCA}_0$ — it does **NOT** imply full $\mathrm{ACA}_0$!*

*Proof.* Each $I_n$ is a finite discrete object coded by a single natural number $e_n \in \mathbb{N}$. Hence the universal realizability set $U := \{e \in \mathbb{N} : e \text{ codes a realizable finite tuple } \langle X, c, S_1,\dots,S_c, \gamma\rangle\}$ is a **single lightface $\Sigma^0_1$ set** of natural numbers ($U \le_m \emptyset'$). In the $\omega$-model $\mathcal{M} = \mathrm{REC}(\emptyset') \models \mathrm{RCA}_0 + \exists\emptyset' + \neg\mathrm{ACA}_0$, we have $U \in \mathcal{M}$; for every sequence $(e_n)_{n \in \mathbb{N}} \in \mathcal{M}$, the pullback $\{n : e_n \in U\}$ is $\Delta^0_1$ in $((e_n), U)$, hence belongs to $\mathcal{M}$. Thus $\mathrm{REC}(\emptyset') \models \mathrm{RCA}_0 + \mathrm{CupReal}_{\mathrm{fin\text{-}var}} + \neg\mathrm{ACA}_0$. $\square$

*(General Principle: To reverse to full boldface $\mathrm{ACA}_0$ over $\mathrm{RCA}_0$, **each individual index $n$ must carry an infinite (second-order) geometric parameter**.)*

---

### 3.2 Exact Minimal Full-$\mathrm{ACA}_0$ Upgrades on Fixed $X = \mathbb{P}^2 \times \mathbb{P}^2$ `[PROVED / VERIFIED BY SYMPY]`

Fix the minimal smooth projective 4-fold $X = \mathbb{P}^2 \times \mathbb{P}^2$ over $\mathbb{Q}$, with $\operatorname{Pic}(X) = \mathbb{Z} h_1 \oplus \mathbb{Z} h_2$ and $H^4(X, \mathbb{Z}) = \mathbb{Z} h_1^2 \oplus \mathbb{Z} (h_1 h_2) \oplus \mathbb{Z} h_2^2$ (dual algebraic 2-cycle basis $E_1, E_2, E_3 \in \mathrm{CH}_2(X)$). For $D_1 = a_1 h_1 + a_2 h_2$ and $D_2 = b_1 h_1 + b_2 h_2$,
$$D_1 \cdot D_2 \;=\; c_1 h_1^2 + c_2 h_1 h_2 + c_3 h_2^2, \qquad (c_1, c_2, c_3) = (a_1 b_1,\; a_1 b_2 + a_2 b_1,\; a_2 b_2),$$
which satisfies the **exact rank-1 bilinear discriminant obstruction** (`work/r13_revmath_standard_conjectures.py` Part 3):
$$c_2^2 - 4 c_1 c_3 \;=\; (a_1 b_2 - a_2 b_1)^2 \;\ge\; 0.$$

**Theorem 3.2 (Exact Minimal Full-$\mathrm{ACA}_0$ Upgrades on Fixed $X = \mathbb{P}^2 \times \mathbb{P}^2$) `[PROVED / VERIFIED BY SYMPY]`.**  
*Over $\mathrm{RCA}_0$, the following are equivalent:*
1. **Full $\mathrm{ACA}_0$.**
2. **($\mathrm{CupReal}_{\infty\text{-cyc}}$ — Countable Integral 2-Cycle Sequence on Fixed $\mathbb{P}^2 \times \mathbb{P}^2$, Purely Integral & Linearly Consistent):**  
   *For every doubly-indexed sequence of algebraic 2-cycles $(S_k^{(n)})_{n, k \in \mathbb{N}}$ in $\mathrm{CH}_2(\mathbb{P}^2 \times \mathbb{P}^2)$ and integer targets $(\gamma_k^{(n)})_{n, k \in \mathbb{N}}$ in $\mathbb{Z}$ (even restricted to instances that are **linearly consistent** in $H^4(\mathbb{P}^2 \times \mathbb{P}^2, \mathbb{Z})$ for every $n$), the set*
   $$\Big\{n \in \mathbb{N} : \exists D_1, D_2 \in \operatorname{Pic}(\mathbb{P}^2 \times \mathbb{P}^2),\; \forall k \in \mathbb{N},\; (D_1 \cdot D_2) \cdot S_k^{(n)} = \gamma_k^{(n)}\Big\}$$
   *exists.*
3. **($\mathrm{CupReal}_{\mathrm{K\ddot{a}h}}$ — Computable Kähler Class Sequence on Fixed $\mathbb{P}^2 \times \mathbb{P}^2$):**  
   *For every uniformly computable sequence of Kähler classes $\omega_n = h_1 + y_n h_2 \in H^{1,1}(\mathbb{P}^2 \times \mathbb{P}^2, \mathbb{R})$ ($y_n > 0$ fast Cauchy), the set*
   $$\Big\{n \in \mathbb{N} : \exists D_1, D_2 \in \operatorname{Pic}(\mathbb{P}^2 \times \mathbb{P}^2),\; (D_1 \cdot D_2) \cdot E_1 = 1 \;\land\; (D_1 \cdot D_2) \cdot E_2 = 0 \;\land\; \int_X (D_1 \cdot D_2) \cdot \omega_n^2 = 1\Big\}$$
   *exists.*

*Proof.*
- **$(1) \Rightarrow (2), (3)$:** Both predicates are $\Sigma^0_2$ in their second-order parameters ($(S_k^{(n)}, \gamma_k^{(n)})$ and $(y_n)$ respectively), hence their comprehension sets exist in $\mathrm{ACA}_0$.
- **$(2) \Rightarrow (1)$:** Let $f: \mathbb{N} \hookrightarrow \mathbb{N}$ be an arbitrary injection. Define for each $n, k \in \mathbb{N}$:
  - $(S_0^{(n)}, \gamma_0^{(n)}) := (E_1, 1)$ ($c_1 = 1$), $(S_1^{(n)}, \gamma_1^{(n)}) := (E_2, 0)$ ($c_2 = 0$);
  - For $k = s + 2$: if $f(s) = n$, set $(S_k^{(n)}, \gamma_k^{(n)}) := (E_3, 1)$ ($c_3 = 1$); else set $(S_k^{(n)}, \gamma_k^{(n)}) := (E_1, 1)$ (redundant).
  - *Linear consistency for ALL $n$:* $\alpha = h_1^2 + h_2^2$ solves the linear system $\alpha \cdot S_k^{(n)} = \gamma_k^{(n)}$ when $n \in \operatorname{ran}(f)$, and $\alpha = h_1^2$ solves it when $n \notin \operatorname{ran}(f)$.
  - *Pure bilinear obstruction:* If $n \notin \operatorname{ran}(f)$, $(D_1, D_2) = (h_1, h_1)$ solves all constraints. If $n \in \operatorname{ran}(f)$, any solution must satisfy $(c_1, c_2, c_3) = (1, 0, 1)$, contradicting $c_2^2 - 4c_1 c_3 = -4 < 0 \le (a_1 b_2 - a_2 b_1)^2$. Thus $n \notin \operatorname{ran}(f) \iff \exists D_1, D_2\,\forall k\,((D_1 \cdot D_2)\cdot S_k^{(n)} = \gamma_k^{(n)})$, recovering $\operatorname{ran}(f)$ in $\mathrm{RCA}_0$.
- **$(3) \Rightarrow (1)$:** Given an injection $f: \mathbb{N} \hookrightarrow \mathbb{N}$, set $y_n := 1 + t_n$ with $t_n := 2^{-s}\sqrt{2}$ if $f(s) = n$ else $0$ (fast Cauchy in $\mathrm{RCA}_0$ as in Round 12 Thm 2.2). Under $c_1 = a_1 b_1 = 1$ ($a_1 = b_1 = \varepsilon \in \{\pm 1\}$) and $c_2 = \varepsilon(a_2 + b_2) = 0$ ($a_2 = -b_2$), we have $c_3 = -b_2^2$ and
  $$\int_{\mathbb{P}^2 \times \mathbb{P}^2} (D_1 \cdot D_2) \cdot \omega_n^2 \;=\; c_1 y_n^2 + 2 c_2 y_n + c_3 \;=\; y_n^2 - b_2^2$$
  (`work/r13_revmath_standard_conjectures.py` Part 3). Hence $\int_X (D_1 \cdot D_2)\cdot \omega_n^2 = 1 \iff b_2^2 = y_n^2 - 1$. If $n \notin \operatorname{ran}(f)$, $y_n = 1$ and $b_2 = 0$ ($D_1 = D_2 = h_1$) solves it. If $f(s) = n$, then $y_n^2 - 1 = 2^{1-2s} + 2^{1-s}\sqrt{2}$ has irreducible degree-2 minimal polynomial over $\mathbb{Q}$, so it is never an integer square $b_2^2 \in \mathbb{Z}$. Thus realizability holds iff $n \notin \operatorname{ran}(f)$, recovering $\operatorname{ran}(f)$ in $\mathrm{RCA}_0$. $\square$

---

## 4. Round 13 Summary Calibration Table

| Principle / Conjecture | Arithmetic Complexity | Exact Reverse-Math Calibration (over $\mathrm{RCA}_0$) | Tag |
| :--- | :--- | :--- | :--- |
| $\mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$ (existential Lefschetz $(1,1)$) | **$\Pi^0_2$** (Shoenfield-abs.) | $\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}} \vdash \mathrm{NS}(X) \in \Delta^0_1$ + exact $M_{\min}^{\mathbb{Z}}(X,\alpha)$ | `PROVED` |
| Naive period-inequality sandwich for $\rho(X_n)$ when $\rho < h^{1,1}$ | $\Pi^0_1$ ($\mathbb{Q}$-indep. of periods) | **Fails** (stalls at $U = h^{1,1}$; $E_i \times E_{i\sqrt{2}}$ Pell $\varepsilon$-jump $2 \to 4$) | `PROVED / VERIFIED BY SYMPY / NO-GO` |
| $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$ on maximal-Picard ($\rho = h^{1,1}$) | $\Delta^0_1$ | Provable in **$\mathrm{RCA}_0 + \mathrm{Lef}^{1,1}_{\mathrm{ex}}(\overline{\mathbb{Q}})$** | `PROVED / VERIFIED BY SYMPY` |
| $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\overline{\mathbb{Q}})$ (general $X_n/\overline{\mathbb{Q}}$) | $\Delta^0_2$ (uncond.) / $\Delta^0_1$ (under $\mathrm{TC}^1_{\mathbb{F}_q}$) | Uncond. **$\mathrm{ACA}_0$**; **$\mathrm{RCA}_0 + \mathrm{TC}^1_{\mathbb{F}_q}$** (PTvL); uncond. $\mathrm{RCA}_0$ `OPEN`; $\mathrm{ACA}_0$-reversal blocked by $\mathrm{TC}^1_{\mathbb{F}_q}$ | `PROVED / CONDITIONAL / OPEN` |
| $\mathrm{Lef}^{1,1}_{\mathrm{basis}}(\mathbb{C}_{\mathrm{comp}})$ (computable-period $X_n$) | $\Delta^0_2$ | Equivalent to **full $\mathrm{ACA}_0$** ($A_n = E_i \times E_n$) | `PROVED / VERIFIED BY SYMPY` |
| Standard Conjectures $B_{\overline{\mathbb{Q}}}$ & $C_{\overline{\mathbb{Q}}}$ | **$\Pi^0_2$** (Shoenfield-abs.) | $[\Lambda_k], [\pi_k]$ in $\mathbf{P}$; $\mathrm{RCA}_0 + B_{\overline{\mathbb{Q}}}$ extracts $Z_k$ & $B_{\mathrm{ub}}(X,k)$ | `PROVED / VERIFIED BY SYMPY` |
| Standard Conjecture $D_{\overline{\mathbb{Q}}}$ (Hom = Num) | **$\Pi^0_2$** (collapses from $\Pi^0_3$!) | $\mathrm{RCA}_0 + D_{\overline{\mathbb{Q}}} \vdash (\equiv_{\mathrm{num}}) \in \Delta^0_1$ + dual-witness $W(X,p,Z)$ + Jannsen $\Pi_{\mathrm{num}}$ (given $U_p$) | `PROVED / VERIFIED BY SYMPY` |
| Varying finite-tuple $\mathrm{CupReal}_{\mathrm{fin\text{-}var}}$ ($X_n, S_r^{(n)}, \gamma^{(n)}$) | Lightface $\Sigma^0_1$ | Strictly **$\mathrm{RCA}_0 + \exists\emptyset'$** (strictly below $\mathrm{ACA}_0$ via $\mathrm{REC}(\emptyset')$) | `PROVED / NO-GO` |
| $\mathrm{CupReal}_{\infty\text{-cyc}}$ & $\mathrm{CupReal}_{\mathrm{K\ddot{a}h}}$ on fixed $\mathbb{P}^2 \times \mathbb{P}^2$ | Boldface $\Sigma^0_2$ | Equivalent to **full $\mathrm{ACA}_0$** (linearly consistent bilinear obstruction $c_2^2 - 4c_1 c_3 \ge 0$; Kähler $y_n^2 - b_2^2 = 1$) | `PROVED / VERIFIED BY SYMPY` |
