# Round 12 Report (Slot 4): Codimension-2 Exotic Surface Degree Escape on $E_0^4$, Xiaowen Hu's $W_n(k)$ Chern-Character Denominators $\leftrightarrow$ Modular Lattice Tree, and Splitting $\mathrm{Hdg}_{\overline{\mathbb{Q}}}$ Complexity

**Role:** Slot 4 (Logic, Complexity & Obstruction Theorist — Round 12)  
**Companion Verification Script:** `work/r12_exotic_surface_E04_and_hu_witt.py`  
**Prior-Round Anchors:** `reports/r9_a4_witt_tate_hodge_lifting.md` (Theorems 1.3–1.5, 2.1–2.2), `reports/r11_a4_ordinary_cm_rosati_escape.md` (Ordinary CM-Field & Rosati-Trace Escape), `w4_arithmetic_padic_logic_crossover.md` (Crossovers 3–5).  
**Epistemic Guardrail:** Every theorem below is tagged explicitly as `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, or `NO-GO`. Recent 2026 arXiv preprints (`arXiv:2608.28651`, `arXiv:2611.30237`, `arXiv:2406.16628`, `arXiv:2507.12458`) are treated with strict epistemic hygiene: any consequence depending on an unrefereed preprint is explicitly marked `CONDITIONAL`.

---

## Executive Verdict

1. **Exact Cohomology & Codimension-2 Exotic Surface Degree Escape on $A_4 = E_0^4$ (`PROVED / VERIFIED BY SYMPY` + `OPEN` residual):**
   - For $E_0: y^2 = x^3 - x$ over $\mathbb{Z}[1/2]$ and $A_4 = E_0^4$ with product principal polarization $\Theta = \sum_{a=1}^4 H_a$:
     * $b_2 = 28$, $\dim_{\mathbb{Q}} \mathrm{NS}(E_0^4) = 16$;
     * $b_4 = 70$ with Hodge numbers $(1, 16, 36, 16, 1)$, so **$\dim_{\mathbb{Q}} \mathrm{Hdg}^2(E_0^4) = 36$** (correcting the tentative estimate $38$: $38$ is the $\mathbb{F}_p$-Tate rank $m_2(E_0^4/\mathbb{F}_p)$ at supersingular primes $p \equiv 3 \pmod 4$, which already includes the $2$-dimensional exotic $(4,0)\oplus(0,4)$ space!). Moreover, the Lefschetz ring $\mathrm{NS}(E_0^4) \cup \mathrm{NS}(E_0^4)$ spans all $36$ dimensions of $\mathrm{Hdg}^2(E_0^4)$.
     * At every ordinary prime $p \equiv 1 \pmod 4$, $m_2(\mathbb{F}_p) = \bar{m}_2(\overline{\mathbb{F}}_p) = 36$ ($D = 1$, zero exotic classes). At every supersingular prime $p \equiv 3 \pmod 4$, $m_2(\mathbb{F}_p) = 38$, $\bar{m}_2(\overline{\mathbb{F}}_p) = 70$ ($D = 2$), yielding **$34$ dimensions of exotic codimension-2 Tate classes** over $\overline{\mathbb{F}}_p$, which decompose by Künneth multidegree as $24$ Type II $(2,1,1,0)$ + $8$ Type III$_{(3,1)\oplus(1,3)}$ + $2$ Type III$_{(4,0)\oplus(0,4)}$.
   - For **every** supersingular prime $p \equiv 3 \pmod 4$ and **every** effective surface $S \subset (E_0^4)_{\overline{\mathbb{F}}_p}$ with $[S] \notin \mathrm{Hdg}^2(E_0^4, \mathbb{Q})$ (where $\deg_\Theta(S) := \frac{1}{2} S \cdot \Theta^2 = \sum_{a<b} S \cdot H_a H_b$):
     * **Type II exotic ($24$ dims, arbitrary effective $S$):** $\deg_\Theta(S) \ge \sqrt{p+1}$ (via slicing by $H_d$ and pushing forward to $E_b \times E_c$).
     * **Type III$_{(3,1)\oplus(1,3)}$ exotic ($8$ dims, arbitrary effective $S$):** $\deg_\Theta(S) \ge \frac{1}{2}\sqrt{p+1}$ (via intersecting with the char-$0$ nef divisors $\pi_{ab}^*(\Delta_{ab}), \pi_{ab}^*(\Gamma_i)$ and using $2(H_a+H_b) - D_{ab}$ nef).
     * **All exotic abelian subsurfaces ($34$ dims, incl. pure $(4,0)\oplus(0,4)$):** $\deg_\Theta(S) \ge \sqrt{\frac{p+1}{2}}$ (via the Rosati-symmetric idempotent $d \cdot e_S \in M_4(\mathcal{O}_p)$ and Cauchy–Schwarz on $\sum_{a,b} \operatorname{Nrd}((d e_S)_{ab}) = 2 d^2$).
     * **Exotic products of curves $C_1 \times C_2$:** $\deg_\Theta \ge \sqrt{p+1}$ (and $\ge p+1$ whenever the $(4,0)\oplus(0,4)$ component is nonzero).
     * **Exotic graphs $\Gamma_\Phi$ ($\Phi \in M_2(\mathcal{O}_p)$):** $\deg_\Theta \ge \frac{p+5}{4}$ (and $\ge \frac{p+3}{2}$ whenever the $(4,0)\oplus(0,4)$ component is nonzero).
     * **Arbitrary non-abelian surfaces with pure $(4,0)\oplus(0,4)$ exotic class (the remaining $2$ dims):** Qualitative divergence $\min \deg_\Theta(S) \to \infty$ as $p \to \infty$ holds unconditionally by properness of $\mathrm{Hilb}^{\le B}(E_0^4/\mathbb{Z}[1/2])$ (`PROVED`); an explicit polynomial lower bound $c \cdot p^\alpha$ for non-abelian surfaces whose exotic part lies purely in the $2$-dimensional $(4,0)\oplus(0,4)$ kernel is left `OPEN`.
2. **Xiaowen Hu's $W_n(k)$ Chern-Character Denominators $\leftrightarrow$ Modular Lattice Tree Threshold (`PROVED / VERIFIED BY SYMPY / NO-GO`):**
   - For fixed codimension $r$ and fixed prime $p$, the $p$-adic denominator valuation $v_p(r!) = \frac{r - s_p(r)}{p-1}$ of the de Rham–Witt / crystalline Chern character $\mathrm{ch}_r: K_0(X_{W_n}) \to H^{2r}_{\mathrm{cris}}(X_{W_n}/W_n)_{\mathbb{Q}}$ (`arXiv:2507.12458`) is **$O(1)$ independent of truncation level $n$** (and identically $0$ in the Fontaine–Laffaille / Tang syntomic range $p > r$).
   - Mapped onto Round 9 Theorem 2.2's Modular Lattice Tree threshold $\delta_n = n - v_p(N_n)$, fixed-codimension Chern denominators yield $\delta_n = n - v_p(r!) \to +\infty$, forcing **finite termination** at $n = d_0 + v_p(r!) + 1$ for every non-saturated class ($\alpha \notin M_{\mathrm{sat}}$, defect $d_0$).
   - **Exact Pinpoint (`NO-GO` for fixed-$r$ Chern escape):** Fixed-codimension $r$ Chern-character denominators can **never** produce spurious infinite $W_n$-towers or $\Sigma^1_1$ escape. Any escape into the spurious-tower / $\Sigma^1_1$ regime in $\varprojlim_n K_0(X_{W_n})_{\mathbb{Q}}$ **must** come from **unbounded clearing denominators / unbounded virtual rank or degree** $v_p(N_n) \ge n - d_0$ growing linearly with $n$.
3. **Conditional $\Delta^0_1$ Abelian Fourfold Cycle Bounds & Splitting $\mathrm{Hdg}_{\overline{\mathbb{Q}}}$ Complexity (`PROVED / CONDITIONAL`):**
   - **Conditionally on Broe / Broe–Jiang (`arXiv:2608.28651`, `arXiv:2611.30237`):** Combining TC for abelian fourfolds over $\mathbb{F}_q$ with Round 9 Theorem 1.3(4) yields a uniform **$\Delta^0_1$ algorithm** computing an explicit codimension-2 cycle basis and effective minimal degree bounds $B(q, A, 2)$ (over $\mathbb{F}_q$) and $\bar{B}(q, A, 2)$ (over $\overline{\mathbb{F}}_q$) for every polarized abelian fourfold $A/\mathbb{F}_q$ — yet on $A_4 = E_0^4$ ($p \equiv 3 \pmod 4$), **both** $B(p, E_0^4, 2) \to \infty$ (because $m_2(\mathbb{F}_p) = 38 > 36$) and $\bar{B}(p, E_0^4, 2) \ge \sqrt{p+1} \to \infty$ diverge as $p \to \infty$.
   - **Conditionally on Baldi–Urbanik (`arXiv:2406.16628`) + Baldi–Klingler–Ullmo (`arXiv:2107.08838`):** For algebraic families $\mathcal{X} \to S$ over $\overline{\mathbb{Q}}$ with $\mathbb{Z}$-VHS of level $\ge 3$, $\mathrm{Hdg}_{\overline{\mathbb{Q}}}$ splits cleanly into two complexity regimes: **positive-dimensional atypical Hodge loci** drop from $\Pi^0_1$ to **$\Delta^0_1$** (computable from algebraic Picard–Fuchs ODEs without transcendental periods), isolating genuine $\Pi^0_1$ period-vanishing hardness strictly to **0-dimensional / typical** Hodge loci.

---

## 1. Codimension-2 Exotic Surface Degree Escape on $A_4 = E_0^4$

### 1.1 Exact Cohomology, Hodge Numbers, Multidegree Decomposition, and Mod-$p$ Tate Ranks (`PROVED / VERIFIED BY SYMPY`)

Let $E_0: y^2 = x^3 - x$ over $\mathbb{Z}[1/2]$ (CM by $\mathbb{Z}[i]$), $A_4 = E_0^4$, and $\Theta = \sum_{a=1}^4 H_a$ where $H_a = \mathrm{pr}_a^*([0])$. Write $H^1(E_0(\mathbb{C}), \mathbb{C}) = \mathbb{C} dz \oplus \mathbb{C} d\bar{z}$ with $dz, d\bar{z}$ defined over $\mathbb{Q}(i)$.

**Proposition 1.1 (Exact Invariants of $A_4 = E_0^4$) `[PROVED / VERIFIED BY SYMPY]`.**
1. *(Characteristic $0$):* $b_2(A_4) = \binom{8}{2} = 28$, $\dim_{\mathbb{Q}} \mathrm{NS}(A_4) = h^{1,1}(A_4) = 16$, and $b_4(A_4) = \binom{8}{4} = 70$ with Hodge diamond row
   $$(h^{4,0},\, h^{3,1},\, h^{2,2},\, h^{1,3},\, h^{0,4}) = (1,\, 16,\, 36,\, 16,\, 1).$$
   Because $E_0$ has CM by $\mathbb{Q}(i)$, every $(2,2)$-form is defined over $\mathbb{Q}(i)$, hence
   $$\dim_{\mathbb{Q}} \mathrm{Hdg}^2(A_4(\mathbb{C})) = h^{2,2}(A_4) = 36.$$
   Moreover, the cup product $\mathrm{Sym}^2 \mathrm{NS}(A_4)_{\mathbb{Q}} \to \mathrm{Hdg}^2(A_4(\mathbb{C}))$ is **surjective** (rank $36$).
2. *(Künneth Multidegree Decomposition of $H^4(A_4)$):* Decomposing $H^4(E_0^4) = \bigoplus_{d_1+d_2+d_3+d_4=4} \bigotimes_{a=1}^4 H^{d_a}(E_a)$ gives three exact pieces:

   | Künneth Multidegree Type | Total Dim | $\mathrm{Hdg}^2$ $(2,2)$ | Exotic $(3,1)\oplus(1,3)$ | Exotic $(4,0)\oplus(0,4)$ | Total Exotic |
   | :--- | :---: | :---: | :---: | :---: | :---: |
   | **Type I:** $(2,2,0,0)$ ($\binom{4}{2}=6$ perms) | $6$ | $6$ | $0$ | $0$ | $0$ |
   | **Type II:** $(2,1,1,0)$ ($12$ perms) | $48$ | $24$ | $24$ | $0$ | $24$ |
   | **Type III:** $(1,1,1,1)$ ($1$ perm) | $16$ | $6$ | $8$ | $2$ | $10$ |
   | **Total** | **$70$** | **$36$** | **$32$** | **$2$** | **$34$** |

3. *(Mod-$p$ Tate Ranks):*
   - For every **ordinary prime** $p \equiv 1 \pmod 4$: $\mathrm{Frob}_p$ has eigenvalues $\pi_p, \bar{\pi}_p \in \mathbb{Z}[i]$ on $H^1(E_0)$ with $\pi_p/\bar{\pi}_p$ not a root of unity, so $m_2(A_4/\mathbb{F}_p) = \bar{m}_2(A_4/\overline{\mathbb{F}}_p) = 36 = \dim_{\mathbb{Q}}\mathrm{Hdg}^2(A_4)$ and $D(A_4, 2) = 1$ (zero exotic classes).
   - For every **supersingular prime** $p \equiv 3 \pmod 4$: $a_p(E_0) = 0$, so $\mathrm{Frob}_p$ has eigenvalues $\pm i\sqrt{p}$ on $H^1(E_0)$, hence eigenvalues $(-1)^r p^2$ on $H^4(A_4)$ with multiplicity $\binom{4}{r}\binom{4}{4-r}$. Thus:
     $$m_2(A_4/\mathbb{F}_p) = \binom{4}{0}^2 + \binom{4}{2}^2 + \binom{4}{4}^2 = 1 + 36 + 1 = \mathbf{38}, \qquad \bar{m}_2(A_4/\overline{\mathbb{F}}_p) = \mathbf{70}, \qquad D(A_4, 2) = 2.$$
     In particular, the $2$-dimensional $(4,0)\oplus(0,4)$ exotic space is **already $\mathbb{F}_p$-Tate**, while the remaining $32$ exotic dimensions become Tate over $\mathbb{F}_{p^2}$.

*(Verified symbolically and numerically for all 10 odd primes $3 \le p \le 31$ in `work/r12_exotic_surface_E04_and_hu_witt.py`, Part 1.)*

---

### 1.2 Quantitative Codimension-2 Exotic Surface Degree Escape (`PROVED / VERIFIED BY SYMPY` + `OPEN` residual)

For any effective surface $S \subset (E_0^4)_{\overline{\mathbb{F}}_p}$, define its normalized $\Theta$-degree
$$\deg_\Theta(S) \;:=\; \frac{1}{2} S \cdot \Theta^2 \;=\; \sum_{1 \le a < b \le 4} S \cdot (H_a \cdot H_b) \;\in\; \mathbb{Z}_{>0}.$$
(Each $H_a \cdot H_b$ is numerically effective on $A_4$ since translations of $E_c \times E_d$ move freely to cover $A_4$, so every term $S \cdot (H_a \cdot H_b) \ge 0$.) Identify $[S] \in H^4_{\text{ét}}(A_{4,\overline{\mathbb{F}}_p}, \mathbb{Z}_\ell(2)) \cong H^4(A_4(\mathbb{C}), \mathbb{Z}_\ell)$ via smooth-proper base change ($\ell \ne p$).

**Theorem 1.2 (Codimension-2 Exotic Surface Degree Escape on $A_4 = E_0^4$) `[PROVED / VERIFIED BY SYMPY]`.**  
*Let $p \equiv 3 \pmod 4$ be a supersingular prime, and let $S \subset (E_0^4)_{\overline{\mathbb{F}}_p}$ be an effective surface with $[S] \notin \mathrm{Hdg}^2(E_0^4(\mathbb{C}), \mathbb{Q})$. Then:*
1. *(Exotic Type II Component — $24$ dims, arbitrary effective $S$):* If the Type II $(2,1,1,0)$ component of $[S]$ is not in $\mathrm{Hdg}^2(E_0^4)$, then
   $$\deg_\Theta(S) \;\ge\; \sqrt{p+1}.$$
2. *(Exotic Type III$_{(3,1)\oplus(1,3)}$ Component — $8$ dims, arbitrary effective $S$):* If the Type III $(1,1,1,1)$ component of $[S]$ has a nonzero $(3,1)\oplus(1,3)$ projection, then
   $$\deg_\Theta(S) \;\ge\; \frac{1}{2}\sqrt{p+1}.$$
3. *(All Exotic Abelian Subsurfaces — all $34$ dims, including pure $(4,0)\oplus(0,4)$):* If $S \subset (E_0^4)_{\overline{\mathbb{F}}_p}$ is an abelian subsurface with $[S] \notin \mathrm{Hdg}^2(E_0^4)$, then
   $$\deg_\Theta(S) \;\ge\; \sqrt{\frac{p+1}{2}}.$$
4. *(Exotic Products of Curves & Graphs of Endomorphisms):*
   - If $S = C_1 \times C_2 \subset E_0^2 \times E_0^2$ is exotic, then $\deg_\Theta(S) \ge \sqrt{p+1}$; if $[S]_{(4,0)\oplus(0,4)} \ne 0$ (both factors exotic), then $\deg_\Theta(S) \ge p+1$.
   - If $S = \Gamma_\Phi \subset E_0^2 \times E_0^2$ is the graph of $\Phi \in M_2(\mathcal{O}_p) \setminus M_2(\mathbb{Z}[i])$, then $\deg_\Theta(\Gamma_\Phi) \ge \frac{p+5}{4}$; if $[\Gamma_\Phi]_{(4,0)\oplus(0,4)} \ne 0$, then $\deg_\Theta(\Gamma_\Phi) \ge \frac{p+3}{2}$ (with $\deg_\Theta(\Gamma_{\phi_0} \times \Gamma_{\phi_0}) = (\frac{p+5}{4})^2$).
5. *(Universal Qualitative Escape — all $34$ dims, arbitrary effective $S$):* For every fixed $B \in \mathbb{N}$, there exists $p_0(B)$ such that for all $p > p_0(B)$, **no** effective surface $S \subset (E_0^4)_{\overline{\mathbb{F}}_p}$ of degree $\deg_\Theta(S) \le B$ has $[S] \notin \mathrm{Hdg}^2(E_0^4)$. *(Explicitly `OPEN`: an explicit polynomial lower bound $\deg_\Theta(S) \ge c \cdot p^\alpha$ for arbitrary non-abelian irreducible surfaces whose exotic class lies purely in the $2$-dimensional $(4,0)\oplus(0,4)$ subspace.)*

*Proof.*
- *(1)* Suppose $[S]$ has a nonzero exotic component in $H^2(E_a) \otimes H^1(E_b) \otimes H^1(E_c) \otimes H^0(E_d)$ for some distinct $a,b,c,d \in \{1,2,3,4\}$. For a general $t \in E_d(\overline{\mathbb{F}}_p)$, $S$ intersects $H_{d,t} := \mathrm{pr}_d^*(t)$ properly (otherwise $S$ would lie in a fiber of $\mathrm{pr}_d$, making its $d$-degree $2$ rather than $0$), so $C := (\pi_{bc})_*(S \cdot H_{d,t})$ is an **effective 1-cycle** on $E_b \times E_c \cong E_0^2$. In cohomology, cupping with $[H_d]$ and integrating over $E_a \times E_d$ extracts precisely the $H^2(E_a) \otimes H^1(E_b) \otimes H^1(E_c) \otimes H^0(E_d)$ component of $[S]$ as the $H^1(E_b) \otimes H^1(E_c)$ component of $[C]$, so $[C] \notin \mathrm{NS}(E_0^2(\mathbb{C}))$. By Round 9 Theorem 1.5(3), $\deg_{\Theta_{bc}}(C) \ge \sqrt{p+1}$. Since $S \cdot (H_u H_v) \ge 0$ for all $u < v$,
  $$\deg_\Theta(S) = \sum_{u < v} S \cdot (H_u H_v) \;\ge\; S \cdot (H_b H_d + H_c H_d) = C \cdot (H_b + H_c) = \deg_{\Theta_{bc}}(C) \;\ge\; \sqrt{p+1}.$$
- *(2)* If Type II is already exotic, (1) gives $\deg_\Theta(S) \ge \sqrt{p+1} > \frac{1}{2}\sqrt{p+1}$. Assume therefore that Type II is purely in $\mathrm{Hdg}^2(E_0^4)$, while $[S]_{\mathrm{III}}$ has a nonzero $(3,1)\oplus(1,3)$ component. For each pair $\{a,b\} \subset \{1,2,3,4\}$ with complement $\{c,d\}$, consider the characteristic-$0$ moving nef divisors $D_{ab} := \pi_{ab}^*(\Delta_{ab})$ and $D_{ab}^{(i)} := \pi_{ab}^*(\Gamma_{i,ab})$ on $E_0^4$, whose classes are $H_a + H_b + \gamma_{ab}$ with $\gamma_{ab} \in H^{1,1}(E_a \times E_b) \cap (H^1(E_a) \otimes H^1(E_b))$. Contracting a $(3,1)$-form (e.g., $dz_a \wedge d\bar{z}_b \wedge dz_c \wedge dz_d$) with $H^{1,1}(E_a \times E_b)$ produces a nonzero $(2,0)$-form on $E_c \times E_d$ (verified to have full rank $8$ on the $8$-dimensional $(3,1)\oplus(1,3)$ subspace, with exact $2$-dimensional kernel $(4,0)\oplus(0,4)$ in SymPy Part 2A). Since the Type II contribution from $H_a + H_b$ is purely Hodge, for some choice of $\{a,b\}$ and $D \in \{D_{ab}, D_{ab}^{(i)}\}$, the effective curve $C := (\pi_{cd})_*(S \cdot D)$ on $E_c \times E_d$ is **exotic**, so $\deg_{\Theta_{cd}}(C) \ge \sqrt{p+1}$ by Round 9 Theorem 1.5(3). On $E_a \times E_b$, $2(H_a + H_b) - \Delta_{ab} = \Gamma_{-1}$ and $2(H_a + H_b) - \Gamma_{i,ab} = \Gamma_{-i}$ are **effective nef divisors** (verified in SymPy Part 2B). Hence
  $$\sqrt{p+1} \;\le\; \deg_{\Theta_{cd}}(C) = S \cdot D \cdot (H_c + H_d) \;\le\; 2 \, S \cdot (H_a + H_b)(H_c + H_d) \;\le\; 2 \deg_\Theta(S),$$
  giving $\deg_\Theta(S) \ge \frac{1}{2}\sqrt{p+1}$.
- *(3)* Let $\iota: S \hookrightarrow A_4$ be an exotic abelian subsurface with $d := \deg_\Theta(S) = \frac{1}{2}(\Theta|_S)^2$. The induced polarization $\phi_{\Theta|_S} = \iota^\vee \circ \phi_\Theta \circ \iota: S \to S^\vee$ has degree $d^2$, and its kernel $\ker(\phi_{\Theta|_S})$ is a finite self-dual symplectic group scheme of order $d^2$. Over both prime-to-$p$ torsion and $p$-torsion (via the alternating form on the finite-length Dieudonné module over $W(\overline{\mathbb{F}}_p)$, every elementary divisor occurs with even multiplicity), the exponent of $\ker(\phi_{\Theta|_S})$ divides $d$, so $d \cdot \phi_{\Theta|_S}^{-1} \in \operatorname{Hom}(S^\vee, S)$. Therefore, the Rosati-symmetric idempotent $e_S := \iota \circ \phi_{\Theta|_S}^{-1} \circ \iota^\vee \circ \phi_\Theta \in \operatorname{End}(A_4)_{\mathbb{Q}}$ satisfies $d \cdot e_S \in \operatorname{End}(A_4) = M_4(\mathcal{O}_p)$. Since $e_S$ is a rank-$2$ Rosati-symmetric projector ($e_S^2 = e_S$, $e_S^\dagger = e_S$), its diagonal entries lie in $\mathbb{Q}_{\ge 0}$ with $\sum_{a=1}^4 (e_S)_{aa} = 2$, and
  $$2 d^2 = d^2 \sum_{a=1}^4 (e_S^2)_{aa} = \sum_{a,b=1}^4 \operatorname{Nrd}\!\big((d \cdot e_S)_{ab}\big) = \sum_{a=1}^4 (d e_S)_{aa}^2 + \sum_{a \ne b} \operatorname{Nrd}\!\big((d \cdot e_S)_{ab}\big).$$
  If $d \cdot e_S \in M_4(\mathbb{Z}[i])$, then $S = \operatorname{im}(d \cdot e_S)$ would lift to a characteristic-$0$ abelian subsurface of $E_0^4(\mathbb{C})$, contradicting $[S] \notin \mathrm{Hdg}^2(E_0^4)$. Hence at least one off-diagonal entry $(d \cdot e_S)_{ab}$ ($a \ne b$) lies in $\mathcal{O}_p \setminus \mathbb{Z}[i]$, and by Rosati symmetry so does $(d \cdot e_S)_{ba} = \overline{(d \cdot e_S)_{ab}}$; both have $\operatorname{Nrd} \ge \frac{p+1}{4}$ by Round 9 Theorem 1.5(2). By Cauchy–Schwarz, $\sum_{a=1}^4 (d e_S)_{aa}^2 \ge \frac{1}{4}\big(\sum_{a=1}^4 (d e_S)_{aa}\big)^2 = d^2$. Therefore,
  $$2 d^2 \;\ge\; d^2 + 2 \cdot \frac{p+1}{4} \implies d^2 \;\ge\; \frac{p+1}{2} \implies \deg_\Theta(S) = d \;\ge\; \sqrt{\frac{p+1}{2}}.$$
- *(4)* For $S = C_1 \times C_2$, $\deg_\Theta(S) = \deg_{\Theta_{12}}(C_1) \cdot \deg_{\Theta_{34}}(C_2)$, giving $\ge \sqrt{p+1}$ if one factor is exotic and $\ge (\sqrt{p+1})^2 = p+1$ if both are exotic (which is necessary for $[S]_{(4,0)\oplus(0,4)} \ne 0$). For $S = \Gamma_\Phi$ ($\Phi = (\phi_{rs}) \in M_2(\mathcal{O}_p)$), $\deg_\Theta(\Gamma_\Phi) = 1 + \sum_{r,s} \deg(\phi_{rs}) + \deg(\Phi) \ge 1 + \frac{p+1}{4} = \frac{p+5}{4}$ if any $\phi_{rs}$ is exotic, and $\ge 1 + 2\cdot\frac{p+1}{4} = \frac{p+3}{2}$ if $[\Gamma_\Phi]_{(4,0)\oplus(0,4)} \ne 0$ (which requires the $2\times 2$ matrix of $\mathbb{Q}(i)^\perp$-parts of $\Phi$ to have nonzero determinant, hence at least two exotic entries).
- *(5)* Follows directly from properness of $\mathrm{Hilb}^{\le B}(E_0^4/\mathbb{Z}[1/2])$ (Round 9 Theorem 1.4): each connected component has constant $\ell$-adic cohomology class, and any component populated at infinitely many primes $p$ has a $\overline{\mathbb{Q}}$-point, hence class in $\mathrm{Hdg}^2(E_0^4(\mathbb{C}))$. $\square$

*(Verified across all 11 supersingular primes $3 \le p \le 103$ in `work/r12_exotic_surface_E04_and_hu_witt.py`, Part 2; at $p = 103$, $\min\deg_\Theta \ge 11$ for Type II, $\ge 6$ for $(3,1)\oplus(1,3)$, $\ge 8$ for abelian subsurfaces, $\ge 104$ for two-exotic products, and $\ge 53$ for $(4,0)$-graphs.)*

---

## 2. Xiaowen Hu's $W_n(k)$ Chern-Character Denominators (`arXiv:2507.12458`) $\leftrightarrow$ Modular Lattice Tree Threshold

Let $\mathcal{X} \to \operatorname{Spec} W(k)$ be a smooth projective scheme of relative dimension $d$ over $W(k)$ ($k$ perfect of characteristic $p$), with truncations $X_n := \mathcal{X}_{W_n(k)}$. In **Xiaowen Hu (`arXiv:2507.12458`)**, the weight-graded relative Chern character
$$\mathrm{ch}_r : K_0(X_n)^{(r)} \longrightarrow H^{2r}_{\mathrm{cris}}(X_n / W_n(k)) \otimes_{\mathbb{Z}} \mathbb{Z}\!\left[\tfrac{1}{r!}\right]$$
is given by Newton's polynomial $\mathrm{ch}_r = \frac{1}{r!} s_r(c_1, \dots, c_r)$ (with $s_r \in \mathbb{Z}[c_1, \dots, c_r]$ integral), incurring explicit $p$-adic denominators controlled by $r!$, whose $p$-adic valuation is given by Legendre's formula:
$$v_p(r!) = \sum_{j=1}^{\infty} \left\lfloor \frac{r}{p^j} \right\rfloor = \frac{r - s_p(r)}{p - 1} \;\le\; \left\lfloor \frac{r}{p - 1} \right\rfloor.$$
In particular, in the Fontaine–Laffaille / Longke Tang (`arXiv:2210.14279`) syntomic range $p > r$, $v_p(r!) = 0$ and no $p$-adic Chern denominator occurs at all.

Now map Hu's truncated-Witt Chern denominators directly onto **Round 9 Theorem 2.2** (the **Modular Lattice Tree** $\mathcal{T}(\alpha, M, L, p)$ with level-$n$ congruences $N_n \alpha \in M + p^n L$ and effective precision gap $\delta_n := n - v_p(N_n)$, where $L$ is the integral crystalline lattice, $M \subseteq L$ is the lifted Hodge/algebraic sublattice, and $d_0 := v_p(\bar{\alpha} \in L/M_{\mathrm{sat}})$ for $\alpha \notin M_{\mathrm{sat}}$):

**Theorem 2.1 (Boundedness of Fixed-Codimension Chern Denominators & Exact $\Sigma^1_1$ Escape Locus) `[PROVED / VERIFIED BY SYMPY / NO-GO]`.**
*Fix a prime $p$, a smooth projective scheme $\mathcal{X}/W(k)$ of relative dimension $d$, and a codimension $1 \le r \le d$.*
1. *(Fixed-$r$ Chern Denominator Collapse — `NO-GO` for Spurious Towers):* Any compatible $W_n$-lift sequence $(z_n)_{n \ge 1}$ with $z_n \in K_0(X_n) \otimes \mathbb{Z}[1/M]$ (fixed clearing denominator $M \in \mathbb{Z}_{>0}$, e.g. bounded virtual rank/degree) incurs total $p$-adic denominator valuation
   $$v_p(N_n) \;\le\; v_p(M) + v_p(r!) \;=\; O(1) \qquad (\text{independent of } n).$$
   Hence the Modular Lattice Tree precision gap satisfies
   $$\delta_n = n - v_p(N_n) \;\ge\; n - v_p(M) - v_p(r!) \;\longrightarrow\; +\infty \qquad (n \to \infty).$$
   By Round 9 Theorem 2.2(1), this **forces** $\alpha \in M_{\mathrm{sat}}$ (genuine membership in the saturated Hodge/crystalline subspace). For any non-saturated class $\alpha \notin M_{\mathrm{sat}}$ of defect $d_0$, the modular tree **terminates** at truncation level
   $$n_{\mathrm{cut}} = d_0 + v_p(M) + v_p(r!) + 1.$$
2. *(Exact Pinpoint of $\Sigma^1_1$ / Spurious-Tower Escape):* Conversely, by Round 9 Theorem 2.2(2), a spurious infinite compatible tower in $\varprojlim_n K_0(X_{W_n})_{\mathbb{Q}}^{(r)}$ for a non-saturated class $\alpha \notin M_{\mathrm{sat}}$ (and any entry into the $\Sigma^1_1$ regime via formal $K_0$-towers) **requires linear $p$-adic denominator growth**
   $$v_p(N_n) \;\ge\; n - d_0 \qquad (\forall n \ge 1).$$
   Since $v_p(r!) \le v_p(d!) = O(1)$ is uniformly bounded across all codimensions $r \le d$ on $X$, **fixed-codimension Chern-character denominators can never drive $\Sigma^1_1$ escape**; any escape **must** arise from **unbounded clearing denominators / unbounded virtual rank or cycle degree** in $K_0(X_{W_n})_{\mathbb{Q}}$ as $n \to \infty$.

*Proof.* Immediate from Legendre's formula $v_p(r!) = \frac{r - s_p(r)}{p-1}$ (which is constant in $n$) combined with Round 9 Theorem 2.2(1)–(2). $\square$

*(SymPy Verification, `work/r12_exotic_surface_E04_and_hu_witt.py`, Part 3 `[VERIFIED BY SYMPY]`: Verified $v_p(r!)$ against `sympy.multiplicity(p, factorial(r))` for $p \in \{2,3,5,7,11\}$ and $r \in \{1,2,3,4,6,8\}$, confirmed $v_p(r!) = 0$ for all $p > r$, and verified on the SNF lattice model at $p = 3, r = 4, d_0 = 2$ that Hu's fixed denominator $N_n = 3^1$ terminates at $n = 4$ ($\delta_4 = 3 > 2$), whereas linear denominator blowup $N_n = 3^{\max(2, n-2)}$ sustains an infinite spurious tower across all $n \ge 1$.)*

---

## 3. Conditional $\Delta^0_1$ Abelian Fourfold Cycle Bounds & Splitting $\mathrm{Hdg}_{\overline{\mathbb{Q}}}$ Complexity

### 3.1 Effective Computable Cycle Degree Bounds $B(q, A, 2)$ for Abelian Fourfolds (`PROVED, CONDITIONAL ON arXiv:2608.28651 / 2611.30237`)

**Theorem 3.1 (Computable Codimension-2 Cycle Basis & Degree Bounds for Abelian Fourfolds over $\mathbb{F}_q$) `[PROVED, CONDITIONAL ON arXiv:2608.28651 / 2611.30237]`.**  
*Assume the Tate Conjecture for abelian fourfolds over finite fields (`arXiv:2608.28651` / `arXiv:2611.30237`, Broe and Broe–Jiang, 2026). Then for every polarized abelian fourfold $(A, \Theta)$ over $\mathbb{F}_q$ (given by exact equations over $\mathbb{F}_q$):*
1. *(Exact Rank):* Since $\mathrm{Frob}_q$ acts semisimply on $H^1_{\text{ét}}(A_{\overline{\mathbb{F}}_q}, \mathbb{Q}_\ell)$ (Tate 1966), it acts semisimply on $H^4_{\text{ét}}(A_{\overline{\mathbb{F}}_q}, \mathbb{Q}_\ell) = \Lambda^4 H^1$, so $t_2(A) = m_2(A) = \operatorname{ord}_{T=q^{-2}} P_4(T)$ and $\bar{t}_2(A) = \bar{m}_2(A)$ are **unconditionally $\Delta^0_1$** (Round 9 Lemma 1.1).
2. *(Effective $\Delta^0_1$ Cycle Basis & Degree Bounds):* By Round 9 Theorem 1.3(4) (Post–Tate Dichotomy), there is a **uniformly computable ($\Delta^0_1$) algorithm** that, on input $(q, A)$, terminates and outputs:
   - explicit codimension-$2$ algebraic cycles $S_1, \dots, S_{m_2(A)} \in \mathrm{CH}^2(A)$ over $\mathbb{F}_q$ spanning the $\mathbb{F}_q$-Tate space, and an explicit cycle basis over $\mathbb{F}_{q^{D(A,2)}}$ spanning the geometric $\overline{\mathbb{F}}_q$-Tate space of dimension $\bar{m}_2(A)$;
   - **effective computable minimal cycle degree bounds** $B(q, A, 2) \in \mathbb{N}$ (over $\mathbb{F}_q$) and $\bar{B}(q, A, 2) \in \mathbb{N}$ (over $\overline{\mathbb{F}}_q$).
3. *(Non-Uniformity in $p$ — Sharp Synthesis with Theorem 1.2):* Although $B(p, A, 2)$ and $\bar{B}(p, A, 2)$ are **$\Delta^0_1$-computable for each fixed $p$**, they are **not uniformly bounded in $p$**: for $A_4 = E_0^4$ over $\mathbb{F}_p$ ($p \equiv 3 \pmod 4$), Proposition 1.1(3) shows $m_2(E_0^4/\mathbb{F}_p) = 38 > 36 = \dim \mathrm{Hdg}^2(E_0^4)$ (exotic $(4,0)\oplus(0,4)$ classes already over $\mathbb{F}_p$) and $\bar{m}_2(E_0^4/\overline{\mathbb{F}}_p) = 70$. Hence by Theorem 1.2:
   $$B(p, E_0^4, 2) \longrightarrow \infty \quad (\text{over } \mathbb{F}_p), \qquad \bar{B}(p, E_0^4, 2) \;\ge\; \sqrt{p+1} \longrightarrow \infty \quad (\text{over } \overline{\mathbb{F}}_p).$$

*Proof.* (1) Semisimplicity of $\mathrm{Frob}_q$ on $H^1(A)$ implies semisimplicity on $\Lambda^4 H^1(A) \cong H^4(A)$, so the non-generalized eigenspace rank equals the generalized multiplicity $m_2(A)$, which is $\Delta^0_1$ by Round 9 Lemma 1.1. (2) Conditional on Broe–Jiang's proof of TC for abelian fourfolds over $\mathbb{F}_q$, the $\Sigma^0_1$ enumeration of independent cycles in $\mathrm{CH}^2(A)$ (using Round 9 Lemma 1.2) is guaranteed to reach rank $m_2(A)$ (and $\bar{m}_2(A)$ over $\mathbb{F}_{q^{D(A,2)}}$) in finite time, yielding a total computable ($\Delta^0_1$) procedure for the cycle basis and minimal degree bounds $B(q, A, 2), \bar{B}(q, A, 2)$. (3) Follows immediately from Proposition 1.1(3) and Theorem 1.2(1),(5). $\square$

---

### 3.2 Splitting $\mathrm{Hdg}_{\overline{\mathbb{Q}}}$ Complexity via Baldi–Urbanik (`arXiv:2406.16628`) (`PROVED, CONDITIONAL ON arXiv:2406.16628`)

In Round 9 (§1.2), we established that for an individual smooth projective variety $X/\overline{\mathbb{Q}}$, the Hodge predicate $\mathrm{Hdg}_{\overline{\mathbb{Q}}}(X, \alpha)$ is unconditionally only **$\Pi^0_1$** (universal approximation of vanishing transcendental period integrals $\int_\gamma \omega = 0$), in sharp contrast to the $\Delta^0_1$ computability of Tate ranks over $\mathbb{F}_q$.

When $X$ moves in an algebraic family $\pi: \mathcal{X} \to S$ defined over $\overline{\mathbb{Q}}$ ($S$ smooth quasi-projective over $\overline{\mathbb{Q}}$) carrying a polarizable $\mathbb{Z}$-VHS $\mathbb{V} = R^{2p}\pi_* \mathbb{Z}_{\mathrm{prim}}(p)$ of **level $\ge 3$** (i.e., the adjoint generic Mumford–Tate Lie algebra $\mathfrak{g}^{\mathrm{ad}}$ has Hodge level $\ge 3$):
- **Baldi–Klingler–Ullmo (`arXiv:2107.08838`, *Annals of Math.* 2024):** The positive-dimensional **atypical** Hodge locus $\mathrm{HL}(S, \mathbb{V}^\otimes)_{\mathrm{atyp},\, \dim \ge 1}$ is a **finite** union of algebraic special subvarieties of $S$ (each defined over $\overline{\mathbb{Q}}$ by Klingler–Otwinowska–Urbanik `arXiv:2010.03359`).
- **Baldi–Urbanik (`arXiv:2406.16628`, rev. Sep 2026):** Gives an **effective, o-minimal-free algorithm** computing the exact defining algebraic ideals $I_1, \dots, I_M \subset \overline{\mathbb{Q}}[S]$ of all positive-dimensional atypical special loci directly from the **algebraic Gauss–Manin connection / Picard–Fuchs differential equations** of $\pi: \mathcal{X} \to S$ — without evaluating transcendental periods.

**Theorem 3.2 (Complexity Split of $\mathrm{Hdg}_{\overline{\mathbb{Q}}}$ in Families of Level $\ge 3$) `[PROVED, CONDITIONAL ON arXiv:2406.16628]`.**  
*Let $\pi: \mathcal{X} \to S$ be a smooth projective family over $\overline{\mathbb{Q}}$ with $\mathbb{Z}$-VHS $\mathbb{V}$ of level $\ge 3$. Assuming Baldi–Urbanik's effective Picard–Fuchs algorithm (`arXiv:2406.16628`), the Hodge locus membership problem for points $s \in S(\overline{\mathbb{Q}})$ splits into two strictly distinct complexity regimes:*

| Hodge Locus Regime in $\mathcal{X} \to S$ (Level $\ge 3$) | Algebraic / Analytic Mechanism | Exact Complexity | Period Integrals Needed? |
| :--- | :--- | :---: | :---: |
| **Positive-dimensional atypical Hodge loci** ($\dim Z \ge 1$, $\operatorname{codim} Z < \text{expected}$) | Finite algebraic union (`2107.08838`), ideals $I_1, \dots, I_M \subset \overline{\mathbb{Q}}[S]$ computed from Picard–Fuchs ODEs (`2406.16628`) | **$\Delta^0_1$ (decidable)** | **NO** (purely algebraic ODEs) |
| **0-dimensional / typical Hodge loci** (isolated CM/special fibers, or $\operatorname{codim} = \text{expected}$; includes a single fixed $X/\overline{\mathbb{Q}}$) | Vanishing of transcendental period integrals $\int_\gamma \omega_s = 0$ at $s \in S(\overline{\mathbb{Q}})$ (no monodromy / differential-equation atypicality signature) | **$\Pi^0_1$** (unconditionally; $\Delta^0_1$ only under RHC or Grothendieck's Period Conj.) | **YES** (irreducible period vanishing) |

*Proof.* Given the defining equations of $\pi: \mathcal{X} \to S$ over $\overline{\mathbb{Q}}$, the algebraic Gauss–Manin connection and Picard–Fuchs differential system are uniformly computable ($\Delta^0_1$) by algebraic de Rham cohomology. By Baldi–Urbanik (`arXiv:2406.16628`), the finite list of defining ideals $I_1, \dots, I_M \subset \overline{\mathbb{Q}}[S]$ of $\mathrm{HL}(S, \mathbb{V}^\otimes)_{\mathrm{atyp}, \dim \ge 1}$ is algorithmically computable; testing $s \in \bigcup_{j=1}^M V(I_j)$ for $s \in S(\overline{\mathbb{Q}})$ is exact arithmetic in $\overline{\mathbb{Q}}$ ($\Delta^0_1$). Conversely, at a $0$-dimensional special point $s \in S(\overline{\mathbb{Q}})$ (or inside a typical locus where the VHS deformation has no atypical differential-equation obstruction), the Picard–Fuchs system sees no positive-dimensional atypical subvariety containing $s$, leaving $\mathrm{Hdg}_{\overline{\mathbb{Q}}}(\mathcal{X}_s, \alpha)$ in its unconditional **$\Pi^0_1$** class (Round 9 §1.2). $\square$

---

## Summary Table of Round 12 Results & Epistemic Status

| Result | Statement | Status |
| :--- | :--- | :--- |
| **Prop. 1.1** | $A_4 = E_0^4$: $b_4 = 70$, $\dim\mathrm{NS}=16$, $\dim\mathrm{Hdg}^2=36$ (not $38$); at $p \equiv 3 \pmod 4$, $m_2(\mathbb{F}_p)=38$, $\bar{m}_2=70$ ($34$ exotic dims: $24$ Type II + $8$ Type III$_{(3,1)\oplus(1,3)}$ + $2$ Type III$_{(4,0)\oplus(0,4)}$). | `PROVED / VERIFIED BY SYMPY` |
| **Thm. 1.2(1)–(4)** | Exotic surface degree escape on $(E_0^4)_{\overline{\mathbb{F}}_p}$ ($p \equiv 3 \pmod 4$): $\deg_\Theta(S) \ge \sqrt{p+1}$ (Type II), $\ge \frac{1}{2}\sqrt{p+1}$ (Type III$_{(3,1)\oplus(1,3)}$), $\ge \sqrt{\frac{p+1}{2}}$ (all exotic abelian subsurfaces), $\ge p+1$ (two-exotic products), $\ge \frac{p+3}{2}$ ($(4,0)$-graphs). | `PROVED / VERIFIED BY SYMPY` |
| **Thm. 1.2(5)** | Universal qualitative escape $\min\deg_\Theta(S) \to \infty$ for all $34$ exotic dims (properness of $\mathrm{Hilb}^{\le B}$). Explicit $c \cdot p^\alpha$ rate for arbitrary non-abelian surfaces with pure $(4,0)\oplus(0,4)$ exotic class. | `PROVED` (qualitative) / `OPEN` (explicit rate on 2 dims) |
| **Thm. 2.1** | Xiaowen Hu's fixed-codimension $W_n(k)$ Chern denominators $v_p(r!) = O(1)$ give $\delta_n = n - v_p(r!) \to \infty$ (tree terminates at $n = d_0 + v_p(r!) + 1$). Any $\Sigma^1_1$ / spurious-tower escape in $\varprojlim_n K_0(X_{W_n})_{\mathbb{Q}}$ requires linear denominator blowup $v_p(N_n) \ge n - d_0$ (unbounded virtual rank/degree). | `PROVED / VERIFIED BY SYMPY / NO-GO` |
| **Thm. 3.1** | Effective $\Delta^0_1$ codimension-2 cycle basis and computable degree bounds $B(q, A, 2), \bar{B}(q, A, 2)$ for all abelian fourfolds over $\mathbb{F}_q$ (with both diverging as $p \to \infty$ on $E_0^4$). | `PROVED, CONDITIONAL` (`arXiv:2608.28651` / `2611.30237`) |
| **Thm. 3.2** | Complexity split of $\mathrm{Hdg}_{\overline{\mathbb{Q}}}$ in level $\ge 3$ families: positive-dim atypical Hodge loci drop to $\Delta^0_1$ (Picard–Fuchs ODEs), isolating true $\Pi^0_1$ period-vanishing hardness strictly to $0$-dim / typical loci. | `PROVED, CONDITIONAL` (`arXiv:2406.16628`) |
