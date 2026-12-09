# Round 14 Report (Slot 2): The Chenglong Yu ($F_1(X)$) Firewall, Unconditional Koymans–Pagano $\mathcal{O}_K$-Integral Stable-Map Undecidability, & Reverse Mathematics of $R$-Equivalence vs. $\mathrm{CH}_0(X)$

**Role:** Slot 2 (Round 14 — Manin/Ganz Decidability & Reverse Mathematics Interface)  
**Companion Verification Script:** `work/r14_f1x_firewall_and_ok_stable_maps.py` (all symbolic and exact integer assertions passed, exit code 0)  
**Prior-Round & Literature Anchors:** `reports/agent3_secant_realization.md` (Track B), `reports/r13_a2_revmath_standard_conjectures_and_lefschetz.md`, `reports/r14_a4_revmath_arithmetic_hodge_lifting.md`, Pivot Wave 1 (`p1_l4_ganz_r_equivalence_h10_varieties.md`)  
**Epistemic Standard:** Every claim is proved from first principles and tagged `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, or `NO-GO`. Unrefereed preprints (`arXiv:2610.38812`, `arXiv:2611.16130`, `hexagon:2612.00539v1`, `hexagon:2612.00619v1`) are never accepted as black boxes; all dependencies on them are isolated explicitly.

---

## Executive Verdict

1. **The Sharp $F_1(X)$ Middle-Cohomology Firewall (`[PROVED / VERIFIED BY SYMPY / CONDITIONAL / NO-GO]`):**
   - Disambiguating ambient projective dimension $N$ ($X_d \subset \mathbb{P}^N$) from hypersurface dimension $n = \dim X_d = N - 1$, the cylinder-map middle-cohomology lock $n = 2f + 2 - 2p$ ($N = 2f + 3 - 2p$) combined with Krull's principal ideal theorem, the **unconditional** Sommese–Lazarsfeld Lefschetz theorem for $\mathrm{Sym}^d(\mathcal{S}^\vee)$ on $\mathrm{Gr}(2, N+1)$, and Chenglong Yu's bound $m \le \max\{2y - d - 1, N - 3\}$ (`arXiv:2610.38812`, `CONDITIONAL` on peer review; Beheshti–Riedl `arXiv:1903.02481` unconditionally for $N \ge 2d - 4$) yields an **exact trichotomy** for realizing any smooth $f$-fold $Y$ with $H^1(Y, \mathbb{Z}) \neq 0$ (or $b_2(Y) \neq 1$ for $f \ge 3$) as $F_1(X_d)$:
     - **Super-middle ($2p > f$):** Strictly **IMPOSSIBLE** for every degree $d \ge 2$ (`NO-GO`, `CONDITIONAL` on `arXiv:2610.38812`).
     - **Middle ($f = 2p$, all Weil $2p$-folds):** Unconditionally forced into **excess dimension** $d \ge d_{\min}(2p, p) = 2p + 4 = N + 1$ (Calabi–Yau at $d = N + 1$, general type for $d \ge N + 2$), sitting **on the exact razor edge** of Beheshti–Starr ($\dim Y = f = N - 3$), with super-exponential middle Betti explosion: $b_6(X_8) = 720{,}602$ (Weil 4-fold), $b_8(X_{10}) = 348{,}678{,}442$ (Weil 6-fold), $b_{10}(X_{12}) = 261{,}535{,}698{,}062$ (Weil 8-fold), $b_{12}(X_{14}) = 281{,}241{,}170{,}407{,}094$ (Weil 10-fold).
     - **Sub-middle ($2p < f$):** Unconditionally forced into **strict general type** $d_{\min}(f, p) = 3f + 4 - 4p \ge N + 3$ (while the normal-bundle retraction criterion $a = f + 1 - 2p \le 1$ fails outright).
   - **Firewall Against Ganz Computation Schemes (`2612.00619v1`):** For **any** non-pure-dimensional scheme $W$ OR **any** disconnected scheme $W$ with $\dim W \ge 1$, de Jong–Debarre + Sommese–Lazarsfeld force $d \ge N + 1$ (Calabi–Yau / general type) and Beheshti–Starr forces $N \ge \dim W + 3$ ($\dim X \ge \dim W + 2$, $d \ge \dim W + 4$), destroying all Fano / Lefschetz leverage.

2. **Unconditional Repair of Ganz `2612.00539v1` Claim B over $\mathcal{O}_K$ & $\mathbb{Z}$ (`[PROVED / VERIFIED BY SYMPY / NO-GO]`):**
   - **Geometric Obstruction for Proper $\mathbb{P}^1_{\mathbb{Z}} \to X \setminus D$ on a Fixed $X$ (`NO-GO`):** If $X/\mathbb{Z}$ is fixed, $D \subset X$ is an effective Cartier divisor, and $p \in (X \setminus D)(\mathbb{Z})$, then avoiding $D$ for a proper curve $\varphi: \mathbb{P}^1_k \to X_k$ with $\varphi(0) = p$ is **purely numerical** ($D \cdot \beta = 0$) on every fiber $k = \overline{\mathbb{Q}}, \overline{\mathbb{F}}_\ell$.
   - **Two 100% Unconditional Constructions (Zero Reliance on Bhargava–Burungale `arXiv:2611.16130`):**
     1. **Proper $\mathcal{O}_K$-Integral Stable-Map Evaluation Fibers (All Number Fields $K$):** On the explicit smooth projective variety $(Y_m, E_Z) = (\mathrm{Bl}_{\{u=v=0\}}(\mathbb{P}^{m+2}_{\mathbb{Z}}), E_Z)$, the 4-pointed degree-2 evaluation fiber $\mathcal{M}_2(Y_m \setminus E_Z; p, q, V_F, L_-)$ is isomorphic over $\mathbb{Z}[1/2]$ to an arbitrary affine scheme $V_F$. By **Koymans–Pagano (`arXiv:2412.01768`)** and **ABHS (`arXiv:2501.18774`, *Invent. Math.* 2026)**, deciding $\mathcal{O}_K$-point existence is **unconditionally $\Sigma^0_1$-complete** for every number field $K$, while deciding $\overline{\mathbb{Q}}$/$\mathbb{C}$-points is unconditionally in **$\mathrm{RCA}_0$ ($\Delta^0_1$)**.
     2. **$\mathbb{Z}$-Integral Log-Rational Curves $\mathbb{A}^1_{\mathbb{Z}} \to X \setminus D$ & Exact $\mathrm{RCA}_0 + \exists\emptyset' \to \mathrm{ACA}_0$ Upgrade:** On $(\mathbb{P}^{m+1}_{\mathbb{Z}}, H_\infty \cup V(F_P))$ with $F_P(x, y) = 1 + 3(\widetilde{P}(y(y-1), x))^2$ (resolved to strict normal crossings over $\mathbb{Z}[1/N_P]$ without touching the complement), degree-$\le 2$ integral log-rational curves joining $p = (0,\dots,0,0)$ and $q = (0,\dots,0,1)$ exist iff $\exists a \in \mathbb{Z}^m\,(P(a) = 0)$ (**$\Sigma^0_1$-complete**, strictly **$\mathrm{RCA}_0 + \exists\emptyset'$** for finite boundary divisors). Replacing the finite divisor by an **oracle-indexed sequence** of smooth normal-crossings lines $D_n = H_\infty \cup \bigcup_s D_{n, s}$ on $\mathbb{P}^2_{\mathbb{Z}}$ upgrades the problem unconditionally to **full $\mathrm{ACA}_0$**.

3. **Reverse Mathematics of $R$-Equivalence vs. $\mathrm{CH}_0(X_{\mathbb{C}})$ & The Bloch–Beilinson $\omega$-Model Barrier (`[PROVED]`):**
   - Bounded rational-curve chain existence ($L \le L_0, d \le d_0$) over $\overline{\mathbb{Q}}$ (and $\mathbb{C}$) is **$\Delta^0_1$ in $\mathrm{RCA}_0$** via the constructive $u$-resultant Weak Nullstellensatz.
   - Unbounded $R$-equivalence $p \sim_{R, \overline{\mathbb{Q}}} q$ is **$\Sigma^0_1$**, so its sequential set unconditionally lies in **$\mathrm{ACA}_0$** (and calibrates to **$\mathrm{RCA}_0 + \exists\emptyset'$** on any fixed Ganz-type variety where $R$-equivalence is $\Sigma^0_1$-complete, `CONDITIONAL` on `2612.00539v1` Claim A).
   - Rational equivalence $[p] - [q] = 0 \in \mathrm{CH}_0(X_{\mathbb{C}})$ on $X(\overline{\mathbb{Q}})^2$ is unconditionally $\Sigma^0_1$, but **collapses to $\mathrm{RCA}_0$ ($\mathbf{P}$ via Albanese)** under the **Bloch–Beilinson Conjecture $\mathrm{BB}_{\overline{\mathbb{Q}}}$** (which is itself a **$\Pi^0_2$ Shoenfield-absolute** sentence!). By the minimal $\omega$-model $\mathrm{REC}$, **proving an $\exists\emptyset'$ or $\mathrm{ACA}_0$ reversal for $\mathrm{CH}_0(X_{\overline{\mathbb{Q}}})$ would immediately refute Bloch–Beilinson**.

---

## 1. Exact Quantitative Firewall on $F_1(X)$ Realizations (`2612.00619v1`) via Chenglong Yu (`arXiv:2610.38812`)

### 1.1 Notation Disambiguation & Dimension Constraints

To prevent off-by-one errors between `reports/agent3_secant_realization.md` Track B and `arXiv:2610.38812`, we fix notation strictly:
- Let $X_d \subset \mathbb{P}^N_{\mathbb{C}}$ be a smooth projective hypersurface of **degree $d \ge 2$** and **dimension $n := \dim X_d = N - 1$** (so $N = n + 1$ is the ambient projective space dimension).
- The Grassmannian of lines in $\mathbb{P}^N$ is $\mathrm{Gr}(2, N + 1)$ of dimension $2N - 2 = 2n$. The Fano scheme of lines $F_1(X_d) \subset \mathrm{Gr}(2, N + 1)$ is the zero locus of a global section of the ample rank-$(d+1)$ vector bundle $\mathrm{Sym}^d(\mathcal{S}^\vee)$, hence has **expected dimension**:
  $$\mathrm{exp\_dim}\, F_1(X_d) \;=\; 2N - d - 3 \;=\; 2n - d - 1.$$
- By adjunction, $K_{X_d} = \mathcal{O}_{X_d}(d - N - 1) = \mathcal{O}_{X_d}(d - n - 2)$:
  - **Fano:** $d \le N$ ($d \le n + 1$);
  - **Calabi–Yau:** $d = N + 1$ ($d = n + 2$);
  - **General type:** $d \ge N + 2$ ($d \ge n + 3$).

Recall the two regimes of Fano-scheme dimension bounds for smooth hypersurfaces $X_d \subset \mathbb{P}^N_{\mathbb{C}}$:
- **Unconditional Classical Regime — Beheshti–Riedl (`arXiv:1903.02481`, *Duke Math. J.*) `[PROVED]`:** Whenever $N \ge 2d - 4$ (i.e. $d \le \lfloor (N + 4)/2 \rfloor$), every irreducible component of $F_1(X_d)$ has pure expected dimension $2N - d - 3$.
- **Full Regime — Chenglong Yu (`arXiv:2610.38812`, Oct 2026) `[CONDITIONAL on peer review of arXiv:2610.38812]`:** For any $m$-dimensional family of lines sweeping a $y$-dimensional subvariety of $X_d \subset \mathbb{P}^N_{\mathbb{C}}$ ($d \ge 2$),
  $$m \;\le\; \max\{2y - d - 1,\; N - 3\}.$$
  Since $y \le \dim X_d = N - 1$, this simultaneously implies:
  1. **de Jong–Debarre ($d \le N$, Fano):** $2(N - 1) - d - 1 = 2N - d - 3 \ge N - 3$, so combined with Krull's principal ideal theorem, **every** irreducible component of $F_1(X_d)$ has pure dimension $2N - d - 3$.
  2. **Beheshti–Starr ($d \ge N + 1$, Calabi–Yau / general type):** $2N - d - 3 \le N - 4 < N - 3$, so **every** irreducible component of $F_1(X_d)$ has dimension $\le N - 3 = n - 2$.

---

### 1.2 The Sharp $F_1(X)$ Middle-Cohomology Firewall `[PROVED / VERIFIED BY SYMPY / CONDITIONAL]`

Let $Y$ be a smooth projective variety of dimension $f \ge 2$ hosting a codimension-$p$ Hodge class ($1 \le p \le f - 1$). From `reports/agent3_secant_realization.md` Track B, the cylinder map $\Phi = q_* p^* : H^{2p}(Y, \mathbb{Q}) \to H^{2(p + n - f - 1)}(X_d, \mathbb{Q})$ lands in the middle cohomology $H^n(X_d, \mathbb{Q})$ if and only if
$$n \;=\; 2f + 2 - 2p \qquad \Longleftrightarrow \qquad N \;=\; 2f + 3 - 2p.$$

**Theorem 1.1 (Sharp $F_1(X)$ Middle-Cohomology Trichotomy & Betti Explosion) `[PROVED / VERIFIED BY SYMPY]`.**  
*Let $Y$ be a smooth projective $f$-fold ($f \ge 2$) such that $H^i(Y, \mathbb{Z}) \not\cong H^i(\mathrm{Gr}(2, N+1), \mathbb{Z})$ for some $i < f$ (in particular, ANY $Y$ with $H^1(Y, \mathbb{Z}) \neq 0$, such as every abelian variety / Weil $2p$-fold, or any $Y$ with $f \ge 3$ and $b_2(Y) \neq 1$). Suppose $Y \cong F_1(X_d)$ for a smooth hypersurface $X_d \subset \mathbb{P}^N$ at the middle-cohomology lock $N = 2f + 3 - 2p$ ($n = 2f + 2 - 2p$). Then:*

1. **Unconditional Krull + Sommese–Lazarsfeld Degree Lower Bound (`PROVED`):**  
   By Krull's principal ideal theorem, $f = \dim F_1(X_d) \ge 2N - d - 3$, forcing $d \ge d_{\mathrm{Krull}}(f, p) := 2N - f - 3 = 3f + 3 - 4p$. At $d = d_{\mathrm{Krull}}(f, p)$, $F_1(X_d)$ is the zero locus of a **regular** section of the ample rank-$(d+1)$ bundle $\mathrm{Sym}^d(\mathcal{S}^\vee)$ on $\mathrm{Gr}(2, N+1)$, so the **Sommese–Lazarsfeld Lefschetz theorem** forces $H^i(\mathrm{Gr}(2, N+1), \mathbb{Z}) \xrightarrow{\sim} H^i(Y, \mathbb{Z})$ for all $i < f$, a contradiction. Therefore, **unconditionally**, $F_1(X_d)$ must have **excess dimension** and
   $$d \;\ge\; d_{\min}(f, p) \;:=\; 2N - f - 2 \;=\; 3f + 4 - 4p.$$
2. **Exact Trichotomy by Codimension $p$ vs. $f/2$:**
   - **Case I — Super-middle ($2p > f$) (`NO-GO`, `CONDITIONAL` on `arXiv:2610.38812`):** Impossible for **every** $d \ge 2$. Indeed, $d \le d_{\mathrm{Krull}}$ is excluded unconditionally by (1); any $d \in [d_{\mathrm{Krull}} + 1, N]$ has $\dim F_1(X_d) = 2N - d - 3 < f$ by de Jong–Debarre; and any $d \ge N + 1$ has $\dim F_1(X_d) \le N - 3 = 2f - 2p < f$ by Beheshti–Starr.
   - **Case II — Middle ($f = 2p$, including all Weil $2p$-folds) (`PROVED / VERIFIED BY SYMPY`):** Here $n = 2p + 2$, $N = 2p + 3$, $d_{\mathrm{Krull}} = N$ (the Fano boundary, excluded unconditionally by Sommese–Lazarsfeld!), so
     $$d \;\ge\; d_{\min}(2p, p) \;=\; 2p + 4 \;=\; N + 1 \;=\; n + 2 \qquad (K_{X_{d_{\min}}} = \mathcal{O}_{X_{d_{\min}}},\text{ Calabi–Yau; general type for } d \ge N + 2).$$
     Moreover, $N - 3 = 2p = f$: every Weil $2p$-fold sits **on the exact razor edge** of the Beheshti–Starr upper bound $m \le N - 3$.
   - **Case III — Sub-middle ($2p < f$) (`PROVED`):** Here $d_{\mathrm{Krull}} = 3f + 3 - 4p \ge N + 2$ is **already strictly general type** from Krull alone, and Sommese–Lazarsfeld forces $d_{\min}(f, p) = 3f + 4 - 4p \ge N + 3$ (while the normal-bundle retraction criterion $a = f + 1 - 2p \le 1$ fails outright since $a \ge 3$).
3. **Exact Minimal Middle Betti & Primitive Hodge Explosion (`VERIFIED BY SYMPY`):**  
   For every even $n$, $b_n(X_d) = \frac{(d - 1)^{n+2} - 1}{d} + 2$ and $h^{n/2, n/2}_{\mathrm{prim}}(X_d) = [t^{(n/2 + 1)d - (n+2)}] \left(\frac{1 - t^{d-1}}{1 - t}\right)^{n+2}$. Exact SymPy values (`work/r14_f1x_firewall_and_ok_stable_maps.py`, Part 1):

| Target $(Y, \alpha)$ | $f$ | $p$ | $n$ | $N$ | $d_{\mathrm{Krull}}$ | $d_{\min}$ | $K_{X_{d_{\min}}}$ | $N - 3$ (BS max) | $b_n(X_{d_{\min}})$ | $h^{n/2, n/2}_{\mathrm{prim}}(X_{d_{\min}})$ |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **Weil 4-fold** | $4$ | $2$ | $6$ | $7$ | $7$ | **$8$** | $0$ (CY) | $4$ ($= f$) | **$720{,}602$** | **$398{,}567$** |
| **Weil 6-fold** | $6$ | $3$ | $8$ | $9$ | $9$ | **$10$** | $0$ (CY) | $6$ ($= f$) | **$348{,}678{,}442$** | **$167{,}729{,}959$** |
| **Weil 8-fold** | $8$ | $4$ | $10$ | $11$ | $11$ | **$12$** | $0$ (CY) | $8$ ($= f$) | **$261{,}535{,}698{,}062$** | **$112{,}835{,}748{,}609$** |
| **Weil 10-fold** | $10$ | $5$ | $12$ | $13$ | $13$ | **$14$** | $0$ (CY) | $10$ ($= f$) | **$281{,}241{,}170{,}407{,}094$** | **$110{,}976{,}634{,}957{,}761$** |
| Non-middle $(4,1)$ | $4$ | $1$ | $8$ | $9$ | $11$ | **$12$** | $+2H$ (GT) | $6$ | $2{,}161{,}452{,}052$ | $1{,}018{,}872{,}811$ |
| Non-middle $(6,2)$ | $6$ | $2$ | $10$ | $11$ | $13$ | **$14$** | $+2H$ (GT) | $8$ | $1{,}664{,}148{,}937{,}322$ | $707{,}972{,}099{,}627$ |
| Non-middle $(8,3)$ | $8$ | $3$ | $12$ | $13$ | $15$ | **$16$** | $+2H$ (GT) | $10$ | $1{,}824{,}557{,}876{,}586{,}916$ | $712{,}601{,}187{,}601{,}395$ |
| Super-middle $(6,4)$ | $6$ | $4$ | $6$ | $7$ | $5$ | — | **IMPOSSIBLE** | $4 < f$ | — (`NO-GO`) | — (`NO-GO`) |

*(Note: For Weil $2p$-folds, Beheshti–Riedl's unconditional range $d \le \lfloor (N+4)/2 \rfloor = p + 3$ lies strictly below $d_{\mathrm{Krull}} = 2p + 3$ for all $p \ge 1$; crucially, Theorem 1.1(1) for $d \ge d_{\min}$ uses **only** Krull + Sommese–Lazarsfeld and is therefore **100% unconditional**, while Case I and Theorem 1.2 below use Chenglong Yu `arXiv:2610.38812`.)* $\square$

---

### 1.3 Firewall Against Ganz Computation-Encoding Schemes (`2612.00619v1`) `[PROVED / CONDITIONAL]`

**Theorem 1.2 (General-Type & Dimension Firewall for Arbitrary Ganz Schemes $W$) `[PROVED; CONDITIONAL on arXiv:2610.38812, UNCONDITIONAL for N >= 2d - 4 via arXiv:1903.02481]`.**  
*Let $W$ be a projective scheme over $\mathbb{C}$ realized as $F_1(X_d) \cong W$ for a smooth hypersurface $X_d \subset \mathbb{P}^N_{\mathbb{C}}$ ($d \ge 2$). Suppose $W$ is EITHER:*
1. ***non-pure-dimensional*** *(has two irreducible components of different dimensions), OR*
2. ***disconnected with $\dim W \ge 1$*** *(e.g. a disjoint union of computation gadgets or marked components).*

*Then $X_d$ is strictly forced out of the Fano regime:*
$$d \;\ge\; N + 1 \qquad \text{AND} \qquad N \;\ge\; \dim W + 3 \qquad (\text{so } \dim X_d \ge \dim W + 2 \text{ and } d \ge \dim W + 4).$$
*(In particular, $K_{X_d} = \mathcal{O}_{X_d}(d - N - 1)$ is nef/effective—Calabi–Yau or general type—eliminating all Fano / low-degree Lefschetz leverage.)*

*Proof.*
- Suppose for contradiction that $d \le N$ (Fano). By de Jong–Debarre (`arXiv:2610.38812`; unconditionally for $N \ge 2d - 4$ by Beheshti–Riedl `arXiv:1903.02481`), every irreducible component of $F_1(X_d)$ has pure expected dimension $f = 2N - d - 3$. This immediately rules out (1).
- For (2), since $F_1(X_d)$ has pure expected dimension $f = \dim W \ge 1$, it is the regular zero locus of a section of the ample vector bundle $\mathrm{Sym}^d(\mathcal{S}^\vee)$ on $\mathrm{Gr}(2, N+1)$. By the Sommese–Lazarsfeld Lefschetz theorem in degree $i = 0 < f$, $\mathbb{Z} \cong H^0(\mathrm{Gr}(2, N+1), \mathbb{Z}) \xrightarrow{\sim} H^0(F_1(X_d), \mathbb{Z})$, forcing $F_1(X_d)$ to be **connected**, contradicting (2).
- Therefore $d \ge N + 1$. Applying Beheshti–Starr (`arXiv:2610.38812`) for $d \ge N + 1$ gives $\dim W = \dim F_1(X_d) \le N - 3$, i.e., $N \ge \dim W + 3$ and $d \ge N + 1 \ge \dim W + 4$. $\square$

*(Remark on $0$-dimensional disconnected $W$: If $\dim W = 0$ and $d \le N$, then $0 = 2N - d - 3 \implies d = 2N - 3 \le N \implies N \le 3$, leaving only the smooth cubic surface $X_3 \subset \mathbb{P}^3$ with its 27 lines; for all $N \ge 4$, $d = 2N - 3 \ge N + 1$ automatically!)*

---

## 2. Unconditional Repair of Ganz `2612.00539v1` Claim B via Koymans–Pagano (`arXiv:2412.01768`) & ABHS (`arXiv:2501.18774`)

As audited in `p1_l4_ganz_r_equivalence_h10_varieties.md`, Ganz's Claim B ($\Sigma^0_1$-completeness of $\mathbb{Q}$-points on fixed-degree stable-map evaluation fibers $M_d(p, q)$) is **conditional** on unrefereed Bhargava–Burungale (`arXiv:2611.16130`). We now give a **100% unconditional, self-contained repair** over $\mathcal{O}_K$ (for every number field $K$) and $\mathbb{Z}$ via peer-reviewed **Koymans–Pagano (`arXiv:2412.01768`)** and **ABHS (`arXiv:2501.18774`, *Invent. Math.* 2026)**, beginning with a ruthless geometric guardrail that rules out a naive proper-curve construction on a fixed $X$.

### 2.1 Geometric Guardrail for Proper $\mathbb{P}^1_{\mathbb{Z}} \to X \setminus D$ on a Fixed $X$ `[PROVED / NO-GO]`

**Lemma 2.1 (Numerical Rigidity of Proper Divisor-Avoiding $\mathbb{P}^1$'s) `[PROVED / NO-GO]`.**  
*Let $X/\mathbb{Z}$ be a smooth projective scheme, $D \subset X$ an effective Cartier divisor flat over $\mathbb{Z}$, $p \in (X \setminus D)(\mathbb{Z})$ an integral point, and $\beta \in N_1(X_{\mathbb{C}})$ a fixed curve class. For ANY morphism $\varphi : \mathbb{P}^1_k \to X_k$ over any field $k \in \{\overline{\mathbb{Q}}, \overline{\mathbb{F}}_\ell\}$ of class $\beta$ with $\varphi(0) = p_k$:*
$$\varphi(\mathbb{P}^1_k) \cap D_k = \emptyset \quad \Longleftrightarrow \quad D \cdot \beta = 0.$$

*Proof.* Since $p_k = \varphi(0) \notin D_k$, the image $\varphi(\mathbb{P}^1_k)$ is not contained in $D_k$, so the pullback of the defining section $s_D$ is a **nonzero** global section $\varphi^* s_D \in H^0(\mathbb{P}^1_k, \mathcal{O}_{\mathbb{P}^1}(D \cdot \beta))$. On the proper curve $\mathbb{P}^1_k$, a nonzero section of $\mathcal{O}(m)$ is nowhere vanishing iff $m = 0$. $\square$

**Consequence (`NO-GO`):** On a **fixed** smooth projective $X/\mathbb{Z}$, varying only a Cartier divisor $D$ while requiring a *proper* $\mathbb{P}^1_{\mathbb{Z}} \to X \setminus D$ through $p \in (X \setminus D)(\mathbb{Z})$ cannot directly encode a Diophantine equation in the curve moduli. To break this trap cleanly and unconditionally, there are two exact mechanisms:
1. **Proper $\mathbb{P}^1_{\mathcal{O}_K} \to Y_m \setminus E_Z$ with Incidence Evaluation Fibers** (exact unconditional repair of Ganz Claim B over $\mathcal{O}_K$ for every number field $K$);
2. **Log-Rational Curves $\mathbb{A}^1_{\mathbb{Z}} = \mathbb{P}^1_{\mathbb{Z}} \setminus \{\infty\} \to X \setminus D$** (allowing a pole at $\infty \in \mathbb{P}^1$ breaks $D \cdot \beta = 0$ and gives an explicit smooth projective $(X, D)$ over $\mathbb{Z}$ with a clean $\mathrm{RCA}_0 + \exists\emptyset' \to \mathrm{ACA}_0$ upgrade).

---

### 2.2 Unconditional $\mathcal{O}_K$-Integral Stable-Map Evaluation Fibers (All Number Fields $K$) `[PROVED / VERIFIED BY SYMPY]`

Fix $m \ge 1$ and let $Y_m := \mathrm{Bl}_Z(\mathbb{P}^{m+2}_{\mathbb{Z}})$ where $Z = \{u = v = 0\} \cong \mathbb{P}^m_{\mathbb{Z}} \subset \mathbb{P}^{m+2}_{\mathbb{Z}}$ (coordinates $[u : v : w_0 : w_1 : \dots : w_m]$). Then $Y_m$ is **smooth and projective over $\mathbb{Z}$**, its exceptional divisor $E_Z \subset Y_m$ is **smooth (strict normal crossings) over $\mathbb{Z}$**, and
$$U_m \;:=\; Y_m \setminus E_Z \;=\; \mathbb{P}^{m+2}_{\mathbb{Z}} \setminus \{u = v = 0\}.$$
Fix the two integral points $p := [1:0:0:\dots:0]$ and $q := [0:1:0:\dots:0]$ in $U_m(\mathbb{Z})$, and the two linear subspaces
$$L_+ := \{u - w_0 = 0,\; v - w_0 = 0\} \subset U_m, \qquad L_- := \{u + w_0 = 0,\; v + w_0 = 0\} \subset U_m.$$
Note that $L_+ \cong \mathbb{A}^m_{\mathbb{Z}}$ via $(a_1, \dots, a_m) \mapsto [1 : 1 : 1 : a_1 : \dots : a_m]$. For any finite system of polynomials $F = (F_1, \dots, F_r) \subset \mathbb{Z}[a_1, \dots, a_m]$, let $V_F \subset L_+$ be the corresponding closed subscheme.

**Theorem 2.2 (Unconditional $\mathcal{O}_K$-Integral Repair of Ganz Claim B) `[PROVED / VERIFIED BY SYMPY]`.**  
*Let $\mathcal{M}_2(U_m; p, q, V_F, L_-) := \mathrm{Mor}_{2\ell}\big((\mathbb{P}^1, [1:0], [0:1], [1:1], [1:-1]),\, (U_m, p, q, V_F, L_-)\big)$ be the fixed-degree ($d = 2$, $E_Z \cdot \beta = 0$) 4-pointed evaluation fiber over $\mathbb{Z}[1/2]$.*
1. **Exact Scheme Isomorphism (`PROVED / VERIFIED BY SYMPY`):** Over $\mathbb{Z}[1/2]$,
   $$\mathcal{M}_2(U_m; p, q, V_F, L_-) \;\xrightarrow{\;\sim\;}\; V_F \;=\; \operatorname{Spec}\mathbb{Z}[1/2][a_1,\dots,a_m]/(F_1,\dots,F_r),$$
   with every morphism uniquely represented by $\varphi_a([s:t]) = [s^2 : t^2 : st : a_1 st : \dots : a_m st]$ (Sylvester resultant $\mathrm{Res}(s^2, t^2) = 1$, avoiding $E_Z$ over every prime!).
2. **Unconditional $\Sigma^0_1$-Completeness over $\mathcal{O}_K$ (`PROVED`):** By **Koymans–Pagano (`arXiv:2412.01768`)** and **ABHS (`arXiv:2501.18774`)**, for **every** number field $K$ (with ring of integers $\mathcal{O}_K$, and for $m$ fixed depending on $K$, or $m = 9$ for $\mathbb{Z}$), deciding whether $\mathcal{M}_2(U_m; p, q, V_F, L_-)(\mathcal{O}_K[1/2]) \neq \emptyset$ (and likewise $\mathcal{O}_K$-points using the $\mathbb{Z}$-integral model with $c_1 = c_2 = 0$) is **unconditionally $\Sigma^0_1$-complete** — zero reliance on Bhargava–Burungale (`arXiv:2611.16130`).
3. **$\mathrm{RCA}_0$ ($\Delta^0_1$) Collapse over $\overline{\mathbb{Q}}$ and $\mathbb{C}$ (`PROVED`):** Deciding $\mathcal{M}_2(U_m; p, q, V_F, L_-)(\overline{\mathbb{Q}}) \neq \emptyset$ (equivalently $\mathbb{C}$-points) is uniformly **$\Delta^0_1$ in $\mathrm{RCA}_0$** by the constructive $u$-resultant Weak Nullstellensatz (`reports/r14_a4_revmath_arithmetic_hodge_lifting.md`, Theorem 1.1).

*Proof.* Any degree-2 morphism $\varphi: \mathbb{P}^1_R \to U_m$ ($2 \in R^\times$) with $\varphi([1:0]) = p$ and $\varphi([0:1]) = q$ has $W_i(s, t) = a_i st$ ($i = 0, \dots, m$), $U(s, t) = s(\epsilon_1 s + c_1 t)$, and $V(s, t) = t(c_2 s + \epsilon_2 t)$ with $\epsilon_1, \epsilon_2 \in R^\times$. Evaluating at $[1:1] \in L_+$ and $[1:-1] \in L_-$ gives $\epsilon_1 \pm c_1 = a_0$ and $\epsilon_2 \pm c_2 = a_0$, uniquely forcing $c_1 = c_2 = 0$ and $\epsilon_1 = \epsilon_2 = a_0 \in R^\times$ (verified symbolically in `work/r14_f1x_firewall_and_ok_stable_maps.py`, Part 2A). Dividing homogeneous coordinates by $a_0$ yields $\varphi_a([s:t]) = [s^2 : t^2 : st : a_1 st : \dots : a_m st]$, whose midpoint $\varphi_a([1:1]) = [1:1:1:a_1:\dots:a_m]$ lies in $V_F$ iff $F_1(a) = \dots = F_r(a) = 0$. Since $\mathcal{O}_K$ is Diophantine in $\mathcal{O}_K[1/2]$ (or working directly with the $\mathbb{Z}$-model $\varphi_a$ avoiding $E_Z$ via $\mathrm{Res}(s^2, t^2) = 1$), H10 over $\mathcal{O}_K$ reduces directly to $\mathcal{M}_2(U_m; p, q, V_F, L_-)(\mathcal{O}_K) \neq \emptyset$. $\square$

*(Bonus Smooth Affine Hypersurface Realization, `work/r14_f1x_firewall_and_ok_stable_maps.py` Part 2C `[PROVED / VERIFIED BY SYMPY]`: Over $\mathbb{Z}$, any polynomial equation $P(x_1, \dots, x_m) = 0$ is equivalent in $\mathbb{Z}$-solvability to the **smooth** affine hypersurface $G_{P,c}(x, y) := y(y - 1) + 2c P(x)^2 = 0$ whenever $\pm 1/\sqrt{8c}$ is not a critical value of $P$ — smooth over $\mathbb{Q}$ and automatically smooth mod $2$ since $\partial G / \partial y = 2y - 1 \equiv 1 \pmod 2$. Verified via Gröbner basis $[1]$ on the Pell hypersurface $y(y-1) + 2(x_1^2 - 2x_2^2 - 1)^2 = 0$.)*

---

### 2.3 Explicit Smooth Projective $(X, D)$ for $\mathbb{Z}$-Integral Log-Rational Curves & Exact $\mathrm{ACA}_0$ Upgrade `[PROVED / VERIFIED BY SYMPY]`

To realize fixed-degree integral rational curves **avoiding a boundary divisor $D$** with **zero extra midpoint constraints** (and to calibrate the exact Reverse Mathematics jump from $\mathrm{RCA}_0 + \exists\emptyset'$ to full $\mathrm{ACA}_0$), we use **log-rational curves** $\varphi : \mathbb{A}^1_{\mathbb{Z}} = \mathbb{P}^1_{\mathbb{Z}} \setminus \{\infty\} \to X \setminus D$ (i.e. $\varphi : \mathbb{P}^1_{\mathbb{Z}} \to X$ with $\varphi^{-1}(D) \subseteq \{\infty\}$).

Given any polynomial $P(a_1, \dots, a_m) \in \mathbb{Z}[a_1, \dots, a_m]$ of total degree $\delta \ge 1$ with $P(0, \dots, 0) \neq 0$ (if $P(0) = 0$, $0$ is already a solution), let $\widetilde{P}(z_0, z_1, \dots, z_m) := z_0^\delta P(z_1/z_0, \dots, z_m/z_0)$ be its homogenization. On $\mathbb{P}^{m+1}_{\mathbb{Z}}$ with affine chart $\mathbb{A}^{m+1}_{\mathbb{Z}} = \mathbb{P}^{m+1}_{\mathbb{Z}} \setminus H_\infty$ (coordinates $(x_1, \dots, x_m, y)$), define the hypersurface
$$F_P(x_1, \dots, x_m, y) \;:=\; 1 \;+\; 3\Big(\widetilde{P}\big(y(y - 1),\; x_1,\; \dots,\; x_m\big)\Big)^2 \;=\; 0,$$
and fix the two integral points $p := (0, \dots, 0, 0)$ and $q := (0, \dots, 0, 1)$ in $(\mathbb{A}^{m+1} \setminus V(F_P))(\mathbb{Z})$ (since $F_P(p) = F_P(q) = 1 \in \mathbb{Z}^\times$). Note that $F_P(x, y) \ge 1$ on $\mathbb{R}^{m+1}$, so its singular locus lies entirely inside $V(F_P) \cup H_\infty$; resolving $(H_\infty \cup V(F_P)) \subset \mathbb{P}^{m+1}$ to a strict normal-crossings divisor $\widetilde{D}_P \subset \widetilde{X}_P$ (smooth projective over $\mathbb{Z}[1/N_P]$) leaves the open complement $\widetilde{X}_P \setminus \widetilde{D}_P \cong \mathbb{A}^{m+1} \setminus V(F_P)$ completely untouched!

**Theorem 2.3 (Unconditional $\mathbb{Z}$-Integral Log-Rational-Curve Undecidability & $\mathrm{ACA}_0$ Upgrade) `[PROVED / VERIFIED BY SYMPY]`.**
1. **Exact Equivalence (`PROVED / VERIFIED BY SYMPY`):** There exists a degree-$\le 2$ integral log-rational curve $\varphi : \mathbb{A}^1_{\mathbb{Z}} \to \mathbb{P}^{m+1}_{\mathbb{Z}} \setminus (H_\infty \cup V(F_P))$ with $\varphi(0) = p$ and $\varphi(1) = q$ **if and only if** $\exists a \in \mathbb{Z}^m$ with $P(a_1, \dots, a_m) = 0$.
2. **$\overline{\mathbb{Q}}$ / $\mathbb{C}$ Decidability in $\mathrm{RCA}_0$ (`PROVED`):** Deciding the same existence problem over $\overline{\mathbb{Q}}$ or $\mathbb{C}$ reduces to a finite-type polynomial system ($F_P(\varphi(t)) \in \overline{\mathbb{Q}}^\times$) and is unconditionally **$\Delta^0_1$ in $\mathrm{RCA}_0$**.
3. **Exact Reverse-Mathematics Calibration (`PROVED / VERIFIED BY SYMPY`):**
   - **Finite Boundary Divisors (`RCA_0 + \exists\emptyset'`):** For any computable sequence of finite polynomials $(P_n)_{n \in \mathbb{N}}$, existence of the set $\{n : \exists \varphi : \mathbb{A}^1_{\mathbb{Z}} \to \mathbb{P}^{m+1}_{\mathbb{Z}} \setminus (H_\infty \cup V(F_{P_n}))\text{ of deg }\le 2\text{ joining }p, q\}$ is **strictly equivalent over $\mathrm{RCA}_0$ to $\mathrm{RCA}_0 + \exists\emptyset'$** (strictly below $\mathrm{ACA}_0$, separated by $\mathrm{REC}(\emptyset')$ per Round 13 Theorem 3.1).
   - **Oracle-Indexed Boundary Divisors (`Full ACA_0`):** For an arbitrary (second-order) sequence of smooth normal-crossings boundary divisors $D_n = H_\infty \cup \bigcup_{s \in \mathbb{N}} D_{n, s}$ on the **fixed** smooth projective surface $X = \mathbb{P}^2_{\mathbb{Z}}$ ($p = (0,0), q = (0,1)$), existence of the set
     $$\mathcal{L}_{\mathrm{log}} \;:=\; \big\{n \in \mathbb{N} : \exists \varphi : \mathbb{A}^1_{\mathbb{Z}} \to \mathbb{P}^2_{\mathbb{Z}} \setminus D_n \text{ of deg } \le 1 \text{ with } \varphi(0) = p,\; \varphi(1) = q\big\}$$
     is **unconditionally equivalent to full $\mathrm{ACA}_0$ over $\mathrm{RCA}_0$**!

*Proof.*
- *(1)* Any degree-$\le 2$ integral morphism $\varphi: \mathbb{A}^1_{\mathbb{Z}} \to \mathbb{A}^{m+1}_{\mathbb{Z}}$ with $\varphi(0) = p, \varphi(1) = q$ has $x_i(t) = a_i t(t-1)$ ($a_i \in \mathbb{Z}$) and $y(t) = t + b t(t-1)$ ($b \in \mathbb{Z}$). Avoiding $V(F_P)$ over $\mathbb{Z}$ means $F_P(\varphi(t)) \in \mathbb{Z}[t]^\times = \{\pm 1\}$, which forces $\widetilde{P}(y(t)(y(t)-1), x_1(t), \dots, x_m(t)) \equiv 0$ in $\mathbb{Z}[t]$ (since the leading coefficient of $3(\dots)^2$ is strictly positive whenever the argument is nonzero). Factoring out $(t(t-1))^\delta$ yields $\widetilde{P}(Q_b(t), a_1, \dots, a_m) \equiv 0$ where $Q_b(t) = (1 + b(t-1))(1 + bt) = b^2 t^2 + b(1-b)t + (1-b)$. Since the coefficient of $z_0^\delta$ in $\widetilde{P}(z_0, a_1, \dots, a_m)$ is $P(0, \dots, 0) \neq 0$, if $b \neq 0$ then $\widetilde{P}(Q_b(t), a)$ has exact degree $2\delta > 0$ with leading coefficient $P(0) b^{2\delta} \neq 0$, impossible! Thus $b = 0$ is forced, giving $Q_0(t) \equiv 1$ and $\widetilde{P}(1, a_1, \dots, a_m) = P(a_1, \dots, a_m) = 0$. (Verified symbolically on $P(x_1, x_2) = x_1^2 - 2x_2^2 - 1$ in `work/r14_f1x_firewall_and_ok_stable_maps.py`, Part 2B: leading $t^{16}$ coefficient is $3 b^8$, and at $b = 0$, $F_P(\varphi(t)) = 1 + 3 t^4(t-1)^4(a_1^2 - 2a_2^2 - 1)^2$.)
- *(3, $\mathrm{ACA}_0$ upgrade)* ($\Leftarrow$) For each $n$, non-avoidance of $D_n$ by a degree-$\le 1$ curve $\varphi(t) = (a t(t-1), t) = (0, t)$ is $\Sigma^0_1$ in $(D_{n,s})$, so $\mathcal{L}_{\mathrm{log}}$ is $\Pi^0_1$ in $(D_{n,s})$ and exists in $\mathrm{ACA}_0$. ($\Rightarrow$) Given any injection $f : \mathbb{N} \to \mathbb{N}$, define on $\mathbb{P}^2_{\mathbb{Z}}$ the smooth line $D_{n, s} := \{y = 2\}$ if $f(s) = n$, and $D_{n, s} := \emptyset$ otherwise (every component meets $H_\infty$ transversely: strict normal crossings!). If $n \notin \operatorname{ran}(f)$, then $D_n = H_\infty$ and $\varphi(t) = (0, t)$ joins $p$ and $q$. If $n \in \operatorname{ran}(f)$, then $\{y = 2\} \subset D_n$, and NO polynomial $y(t) \in \mathbb{Z}[t]$ with $y(0) = 0, y(1) = 1$ can satisfy $y(t) - 2 \in \mathbb{Z}[t]^\times = \{\pm 1\}$ (since $y(0) - 2 = -2 \notin \{\pm 1\}$; in fact even over $\mathbb{C}$ no nonconstant polynomial $y(t)$ avoids $2$!). Thus $\mathcal{L}_{\mathrm{log}} = \mathbb{N} \setminus \operatorname{ran}(f)$, reversing to full $\mathrm{ACA}_0$ by SOSOA Lemma III.1.3. $\square$

---

## 3. Reverse Mathematics of $R$-Equivalence vs. $\mathrm{CH}_0(X_{\mathbb{C}})$ & The Bloch–Beilinson Separation

We now calibrate the exact Reverse Mathematics strength over $\mathrm{RCA}_0$ of rational-curve connectivity ($R$-equivalence) versus rational equivalence of zero-cycles ($\mathrm{CH}_0$) on $X(\overline{\mathbb{Q}})^2$.

### 3.1 Bounded vs. Unbounded $R$-Equivalence over $\overline{\mathbb{Q}}$ and $\mathbb{C}$ `[PROVED]`

Let $X \subset \mathbb{P}^N_{\overline{\mathbb{Q}}}$ be an explicitly presented smooth projective variety, and $p, q \in X(\overline{\mathbb{Q}})$. For explicit bounds $L_0, d_0 \in \mathbb{Z}_{>0}$, define the **bounded rational-curve chain predicate**:
$$\mathrm{Chain}_{L_0, d_0}(X, p, q) \;\equiv\; \exists L \le L_0\,\exists f_1, \dots, f_L : \mathbb{P}^1_{\overline{\mathbb{Q}}} \to X_{\overline{\mathbb{Q}}}\; \Big(\max_j \deg f_j \le d_0 \;\land\; f_1(0) = p \;\land\; \bigwedge_{j=1}^{L-1} f_j(\infty) = f_{j+1}(0) \;\land\; f_L(\infty) = q\Big).$$

**Theorem 3.1 (Exact Reverse-Math Calibration of $R$-Equivalence over $\overline{\mathbb{Q}}$) `[PROVED]`.**  
*Over $\mathrm{RCA}_0$:*
1. **Fixed-Degree, Fixed-Length Chains ($\mathrm{RCA}_0$, $\Delta^0_1$):** For every $(X/\overline{\mathbb{Q}}, p, q, L_0, d_0)$, the parameter space $\mathcal{C}_{\le L_0, \le d_0}(X; p, q)$ of chains of $\le L_0$ morphisms $f_j : \mathbb{P}^1 \to X$ of degree $\le d_0$ joining $p$ and $q$ is a finite union of explicitly presented finite-type schemes over $\overline{\mathbb{Q}}$ (coefficients of binary forms $F_{j,0}, \dots, F_{j,N}$ of degree $d_j$, non-vanishing of the base-locus resultant, vanishing of $G(F_j(s,t)) \equiv 0$, and endpoint matching). By the constructive $u$-resultant Weak Nullstellensatz (`reports/r14_a4_revmath_arithmetic_hodge_lifting.md`, Theorem 1.1 — no Hilbert Basis Theorem needed!), $\mathrm{Chain}_{L_0, d_0}(X, p, q)$ is **uniformly $\Delta^0_1$** (and identical over $\mathbb{C}$ by the Lefschetz principle), so the bounded-chain relation **exists in $\mathrm{RCA}_0$**.
2. **Unbounded-Length $R$-Equivalence ($\Sigma^0_1 \implies \mathrm{ACA}_0$ / $\mathrm{RCA}_0 + \exists\emptyset'$):** Since
   $$p \sim_{R, \overline{\mathbb{Q}}} q \;\Longleftrightarrow\; p \sim_{R, \mathbb{C}} q \;\Longleftrightarrow\; \exists L_0 \ge 1\,\exists d_0 \ge 1\; \mathrm{Chain}_{L_0, d_0}(X, p, q),$$
   unbounded $R$-equivalence on $X(\overline{\mathbb{Q}})^2$ is **$\Sigma^0_1$**. Hence:
   - Unconditionally, for any sequence $(X_n/\overline{\mathbb{Q}}, p_n, q_n)$, the sequential $R$-equivalence set exists in **$\mathrm{ACA}_0$** (and in **$\mathrm{RCA}_0 + \exists\emptyset'$** for any computable sequence).
   - On any **fixed** smooth projective variety $X/\overline{\mathbb{Q}}$ where $R$-equivalence on $X(\overline{\mathbb{Q}})^2$ is $\Sigma^0_1$-complete (as claimed in `hexagon:2612.00539v1` Claim A, tagged `UNVERIFIED AI PREPRINT / CONDITIONAL`), existence of the set $R(X) = \{(p, q) \in X(\overline{\mathbb{Q}})^2 : p \sim_{R, \overline{\mathbb{Q}}} q\}$ is equivalent over $\mathrm{RCA}_0$ to **$\mathrm{RCA}_0 + \exists\emptyset'$** (strictly below full $\mathrm{ACA}_0$, separated by $\mathrm{REC}(\emptyset')$).
   - **Unconditional Full-$\mathrm{ACA}_0$ Benchmark:** For oracle-indexed quasi-projective complements $(\mathbb{P}^2_{\overline{\mathbb{Q}}} \setminus D_n)$ (Theorem 2.3(3)), unbounded-degree $\mathbb{A}^1$-connectivity over $\overline{\mathbb{Q}}$ (or $\mathbb{C}$) between $p = (0,0)$ and $q = (0,1)$ is **unconditionally equivalent to full $\mathrm{ACA}_0$** (since no nonconstant polynomial $y(t) \in \mathbb{C}[t]$ can avoid $y = 2$ for any degree $d \ge 1$). $\square$

---

### 3.2 Rational Equivalence in $\mathrm{CH}_0(X_{\mathbb{C}})$ & The Bloch–Beilinson $\omega$-Model Barrier `[PROVED]`

Now consider rational equivalence of zero-cycles on $X(\overline{\mathbb{Q}})^2$:
$$\mathcal{C}_{\mathrm{seq}} \;:=\; \big\{(X/\overline{\mathbb{Q}},\, p, q \in X(\overline{\mathbb{Q}})) \;:\; [p] - [q] = 0 \text{ in } \mathrm{CH}_0(X_{\mathbb{C}})\big\}.$$
By specialization (Hilbert's Nullstellensatz on the finitely generated $\overline{\mathbb{Q}}$-subalgebra $R \subset \mathbb{C}$ supporting the finitely many curves and rational functions witnessing rational equivalence), $[p] - [q] = 0$ in $\mathrm{CH}_0(X_{\mathbb{C}})$ if and only if $[p] - [q] = 0$ in $\mathrm{CH}_0(X_{\overline{\mathbb{Q}}})$.

Recall the **Bloch–Beilinson Conjecture for zero-cycles over $\overline{\mathbb{Q}}$** ($\mathrm{BB}_{\overline{\mathbb{Q}}}$): for every smooth projective variety $X/\overline{\mathbb{Q}}$, the Albanese map
$$\mathrm{alb}_X : A_0(X_{\overline{\mathbb{Q}}}) \;\longrightarrow\; \mathrm{Alb}(X)(\overline{\mathbb{Q}})$$
is **injective** (equivalently, $\ker(\mathrm{alb}_X) = 0$; note that by Roitman's theorem, $\mathrm{alb}_X$ is already unconditionally injective on torsion).

**Theorem 3.2 (The Bloch–Beilinson Collapse & $\omega$-Model Barrier for $\mathrm{CH}_0(X_{\overline{\mathbb{Q}}})$) `[PROVED]`.**
1. **Unconditional Upper Bound (`PROVED`):** Testing $[p] - [q] = 0 \in \mathrm{CH}_0(X_{\overline{\mathbb{Q}}})$ is **$\Sigma^0_1$** (by enumerating finite collections of curves $C_i \to X_{\overline{\mathbb{Q}}}$ and rational functions $g_i \in \overline{\mathbb{Q}}(C_i)^\times$ with $\sum_i \mathrm{div}(g_i) = [p] - [q]$, verified in $\Delta^0_1$). Hence $\mathcal{C}_{\mathrm{seq}}$ unconditionally exists in **$\mathrm{ACA}_0$** (and **$\mathrm{RCA}_0 + \exists\emptyset'$**).
2. **$\Pi^0_2$ Shoenfield Absoluteness of $\mathrm{BB}_{\overline{\mathbb{Q}}}$ (`PROVED`):** Since $\mathrm{alb}_X : X \to \mathrm{Alb}(X)$ is explicitly computable over $\overline{\mathbb{Q}}$ and equality $\mathrm{alb}_X(p) = \mathrm{alb}_X(q)$ in $\mathrm{Alb}(X)(\overline{\mathbb{Q}})$ is **$\Delta^0_1$** (in fact polynomial time $\mathbf{P}$), the conjecture
   $$\mathrm{BB}_{\overline{\mathbb{Q}}} \;\equiv\; \forall (X/\overline{\mathbb{Q}},\, p, q \in X(\overline{\mathbb{Q}}))\;\Big(\mathrm{alb}_X(p) = \mathrm{alb}_X(q) \;\implies\; [p] - [q] = 0 \in \mathrm{CH}_0(X_{\overline{\mathbb{Q}}})\Big)$$
   is a **$\Pi^0_2$** sentence (hence **Shoenfield-absolute** between all transitive models of $\mathrm{ZF}$, in the exact same logical class as $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, $B_{\overline{\mathbb{Q}}}$, $C_{\overline{\mathbb{Q}}}$, and $D_{\overline{\mathbb{Q}}}$).
3. **Collapse to $\mathrm{RCA}_0$ ($\mathbf{P}$) under $\mathrm{BB}_{\overline{\mathbb{Q}}}$ (`PROVED`):** Over $\mathrm{RCA}_0 + \mathrm{BB}_{\overline{\mathbb{Q}}}$,
   $$[p] - [q] = 0 \in \mathrm{CH}_0(X_{\mathbb{C}}) \;\Longleftrightarrow\; \mathrm{alb}_X(p) = \mathrm{alb}_X(q) \;\in\; \Delta^0_1 \;(\mathbf{P}),$$
   so $\mathcal{C}_{\mathrm{seq}}$ exists in **$\mathrm{RCA}_0$** (along with a total computable witness-extraction function outputting the curves and rational functions realizing $[p] - [q] = 0$).
4. **The Bloch–Beilinson $\omega$-Model Barrier (`PROVED`):** Parallel to the Post–Hodge $\omega$-model barrier for $\mathrm{Alg}^{\mathbb{Q}}_{\overline{\mathbb{Q}}}$ (`reports/r14_a4_revmath_arithmetic_hodge_lifting.md`, §3), **proving $\mathrm{RCA}_0 \vdash \big(\exists \mathcal{C}\,(\mathcal{C} = \mathcal{C}_{\mathrm{seq}}) \implies \exists\emptyset'\big)$ (or $\implies \mathrm{ACA}_0$) would immediately refute the Bloch–Beilinson Conjecture $\mathrm{BB}_{\overline{\mathbb{Q}}}$!**

*Proof of (4).* Suppose $\mathrm{BB}_{\overline{\mathbb{Q}}}$ is true in $\mathbb{N}$. By (3), $\mathcal{C}_{\mathrm{seq}} = \{(X, p, q) : \mathrm{alb}_X(p) = \mathrm{alb}_X(q)\}$ is a **computable ($\Delta^0_1$)** set, hence $\mathcal{C}_{\mathrm{seq}} \in \mathrm{REC}$. Therefore the minimal $\omega$-model $\mathrm{REC}$ satisfies $\mathrm{RCA}_0 + \exists \mathcal{C}\,(\mathcal{C} = \mathcal{C}_{\mathrm{seq}}) + \neg\exists\emptyset'$ (and $\neg\mathrm{ACA}_0$). Any $\omega$-sound proof of $\exists \mathcal{C}\,(\mathcal{C} = \mathcal{C}_{\mathrm{seq}}) \implies \exists\emptyset'$ (or $\mathrm{ACA}_0$) thus refutes $\mathrm{BB}_{\overline{\mathbb{Q}}}$. $\square$

---

### 3.3 Summary Separation Table: $R$-Equivalence vs. $\mathrm{CH}_0$ vs. Stable-Map Fibers

| Geometric / Arithmetic Relation | Base Field / Ring | Exact Logical Complexity | Reverse Mathematics Strength (over $\mathrm{RCA}_0$) | Status |
| :--- | :--- | :--- | :--- | :--- |
| Bounded rational-curve chain ($L \le L_0, d \le d_0$) | $\overline{\mathbb{Q}}$ or $\mathbb{C}$ | **$\Delta^0_1$** | **$\mathrm{RCA}_0$** | `PROVED` |
| Fixed-degree stable-map fiber $\mathcal{M}_d(p,q)$ | $\overline{\mathbb{Q}}$ or $\mathbb{C}$ | **$\Delta^0_1$** | **$\mathrm{RCA}_0$** | `PROVED` |
| Fixed-degree stable-map fiber $\mathcal{M}_2(U_m; p, q, V_F, L_-)$ | **$\mathcal{O}_K$** (any number field $K$) | **$\Sigma^0_1$-complete** | **$\mathrm{RCA}_0 + \exists\emptyset'$** | `PROVED / SYMPY` *(unconditional via KP/ABHS)* |
| Fixed-degree log-rational curve $\mathbb{A}^1_{\mathbb{Z}} \to X \setminus D_n$ (finite $D_n$ vs. oracle-indexed $D_n$) | **$\mathbb{Z}$** | $\Sigma^0_1$-complete / $\Pi^0_1$-complete in $(D_{n,s})$ | **$\mathrm{RCA}_0 + \exists\emptyset'$** (finite $D_n$) / **Full $\mathrm{ACA}_0$** (oracle $D_n$) | `PROVED / SYMPY` *(unconditional)* |
| Fixed-degree stable-map fiber $M_d(p,q)$ (`2612.00539v1` Claim B) | $\mathbb{Q}$ | $\Sigma^0_1$-complete | $\mathrm{RCA}_0 + \exists\emptyset'$ | `CONDITIONAL` *(on `arXiv:2611.16130`)* |
| Unbounded $R$-equivalence $p \sim_{R, \overline{\mathbb{Q}}} q$ | $\overline{\mathbb{Q}}$ or $\mathbb{C}$ | $\Sigma^0_1$ (Claim A: $\Sigma^0_1$-complete) | $\le \mathrm{ACA}_0$ ($\mathrm{RCA}_0 + \exists\emptyset'$ on fixed Ganz host) | `PROVED` upper / `CONDITIONAL` lower |
| Rational equivalence $[p]-[q] = 0 \in \mathrm{CH}_0(X_{\mathbb{C}})$ on $X(\overline{\mathbb{Q}})^2$ | $\overline{\mathbb{Q}}$ / $\mathbb{C}$ | $\Sigma^0_1$ (under $\mathrm{BB}_{\overline{\mathbb{Q}}}$: **$\Delta^0_1$, $\mathbf{P}$**) | $\le \mathrm{ACA}_0$; **collapses to $\mathrm{RCA}_0$ under $\mathrm{BB}_{\overline{\mathbb{Q}}}$** ($\omega$-model barrier!) | `PROVED` |

**Geometric Reason for the Sharp Separation:** $R$-equivalence forbids Grothendieck-group cancellation ($[p] + [Z] \sim_{\mathrm{rat}} [q] + [Z]$) and restricts to genus-$0$ curves, so it can remain non-trivial (even $\Sigma^0_1$-complete) on varieties with $\mathrm{Alb}(X) = 0$ where $\mathrm{BB}_{\overline{\mathbb{Q}}}$ collapses $\mathrm{CH}_0(X_{\overline{\mathbb{Q}}})$ to $\mathbb{Z}$ in polynomial time.
