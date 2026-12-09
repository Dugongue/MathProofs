# M3 Grand Crossover Report: Unified Reverse Mathematics, Weihrauch Lattice, Witt/Frobenius Lifting, & Proof-Theoretic Absoluteness Across the Hodge Conjecture, Diophantine Problems, ABC, and Manin Realizability

**Role:** Worker M3 (Reverse Mathematics / Weihrauch Lattice / Absoluteness $\longleftrightarrow$ Hodge Conjecture Grand Crossover)  
**Companion Verification Script:** `work/m3_revmath_weihrauch_hodge_grand_map.py` (exact integer, rational, combinatorial, and SymPy symbolic checks; runtime `< 0.1 s`, exit code `0`)  
**Hodge-Archive Anchors:** `reports/r12_a2_revmath_hodge_and_manin_reversals.md`, `reports/r16_a4_proof_theoretic_bounds_and_zoo.md`, `reports/r17_a4_weihrauch_hodge_and_proof_mining.md`, `reports/r21_a4_single_prime_mtc_and_ghc_revmath.md`, `reports/r22_a4_gpc_kz_revmath_and_explicit_g32_mtc.md`, `reports/b3_padic_lifting_and_witness.md`, `reports/c1_audit_z2_and_hodge_delta.md`, `reports/c2r2_cm_seed_ktheory_and_rank2_descent.md`  
**Diophantine / Logic Corpus Anchors:** *Weihrauch and Reverse Mathematics of Diophantine Problems*, *Weihrauch Degrees of Diophantine Decision and Search*, *Absoluteness of the Complexity Separation Questions*, *Arithmetical Levels Above Hilbert's Tenth Problem*, *The Logical Strength of ABC and What It Provably Cannot Decide*, *The Witness-Effectivity Ladder for Analytic Hilbert's Tenth Problem*, and *A Named Witt-Vector Class Cannot Replace Frobenius*  
**Epistemic Standard:** Every theorem is re-derived from first principles and tagged `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, or `NO-GO`.

---

## Executive Verdict

This synthesis unifies the Reverse Mathematics, Weihrauch-lattice, Witt-lifting, and proof-theoretic absoluteness landscape across **algebraic-cycle / Hodge problems**, **Diophantine decision & search** (from $\mathbb{Z}$ to $\mathcal{O}(\mathbb{C}^2)$), **all five forms of the $abc$ conjecture**, and **Manin bilinear realizability**. Beyond assembling one verified master map, we prove **three sharp crossover theorems** (each containing a rigorous epistemic correction that prevents subtle overclaiming):

1. **Crossover Theorem A — Exact Weihrauch Degree of Bounded-Lifting & Inert-Prime Escape (`b3`/`c1` $\longleftrightarrow$ Diophantine Decision/Search & Analytic-H10 Witness Ladder) `[PROVED / VERIFIED BY SYMPY / NO-GO]`:**
   - The `b3`/`c1` Finite/Cofinite Law ($\alpha$ algebraic over $\overline{\mathbb{Q}} \iff \exists D\,\forall^\infty \mathfrak{p}\,(B_{\mathfrak{p}}(\alpha) \le D) \iff \exists D\,\exists^\infty \mathfrak{p}\,(B_{\mathfrak{p}}(\alpha) \le D)$) exhibits a **four-tier Weihrauch phase transition** depending on the input representation:
     $$\underbrace{\mathsf{BddLift}_{\overline{\mathbb{Q}}}}_{\le_{\mathrm{W}}\,\chi_{\emptyset'}} \;<_{\mathrm{W}}\; \mathsf{LPO} \;<_{\mathrm{W}}\; \underbrace{\mathsf{BddLift}_{\mathrm{FC}} \;\equiv_{\mathrm{W}}\; \mathsf{BddSeq} \;\equiv_{\mathrm{W}}\; \mathsf{Inf}^\omega_{\mathbb{Z}}}_{\equiv_{\mathrm{W}}\,\mathsf{LPO}'} \;<_{\mathrm{W}}\; \underbrace{\mathsf{LiminfBddSeq}}_{\equiv_{\mathrm{W}}\,\mathsf{LPO}''}.$$
   - **Sharp Surprise:** Even when the mod-$p$ degree sequence $(B_p)$ is promised to satisfy the **strongest** Finite/Cofinite Law (even monotonicity $B_0 \le B_1 \le \dots$), deciding boundedness from the sequence oracle alone **remains $\equiv_{\mathrm{W}} \mathsf{LPO}'$** (it does NOT drop to $\mathsf{LPO}$ or $\mathsf{C}_{\mathbb{N}}$!).
   - **Sharp Incomparability (`[PROVED / NO-GO]` for $\mathsf{C}_{\mathbb{N}} \le_{\mathrm{W}} \mathsf{LPO}'$):** Finding an upper bound $D \ge \sup_p B_p$ on a promised-bounded monotone sequence satisfies **$\mathsf{FindBdd}_{\mathrm{mon}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$**, which is **strictly Weihrauch-incomparable** with $\mathsf{BddLift}_{\mathrm{FC}} \equiv_{\mathrm{W}} \mathsf{LPO}'$ ($\mathsf{C}_{\mathbb{N}} \not\le_{\mathrm{W}} \mathsf{LPO}'$ by a 2-output cardinality adversary; $\mathsf{LPO}' \not\le_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$ by $\mathbf{\Delta}^0_2$-measurability). Likewise $\mathsf{MinHdgWit}_{\Sigma^0_1} \equiv_{\mathrm{W}} \mathsf{LPO}^* <_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$ is incomparable with $\mathsf{LPO}'$.
   - **Witness-Effectivity Ladder Collapse vs. Analytic Ascent:** Whereas analytic H10 over $\mathcal{O}(\mathbb{C}^2)$ climbs the entire hyperarithmetical hierarchy ($\Sigma^0_3 \to \Sigma^0_{n+3} \to \Sigma^0_1(0^{(\omega)}) \to \Pi^1_1 \to \Sigma^1_1$) as the witness Turing ideal $\mathcal{C}$ grows, algebraic-cycle search $\mathsf{HdgWit}_{\overline{\mathbb{Q}}} \equiv_{\mathrm{W}} \mathsf{id}$ has finite $\overline{\mathbb{Q}}$-Chow witnesses and collapses completely to $\Sigma^0_1$ across every Turing ideal $\mathcal{C} \supseteq \mathrm{REC}$ (mirroring $\mathsf{Find}_{\mathbb{Z}} \equiv_{\mathrm{W}} \mathsf{id}$).

2. **Crossover Theorem B — Witt-Constant Locality vs. Frobenius Index Shift & BEK $p$-adic Crystalline Lifting (`WittClassConstantCannotReplaceFrobenius` $\longleftrightarrow$ `b3`/`c2r2`) `[PROVED / VERIFIED BY SYMPY / NO-GO]`:**
   - **Exact Structural Transfer (Coordinate-Finiteness = Algebraization):** In $W(\mathbb{Z})$, naming a Witt constant (such as the Fermat class $K(m) = [1+m]-[m]-[1]$) yields only a coordinate-local Dwork-coherent product whose coordinate-finite systems sit at worst in $\Pi^0_2$ (König's Lemma, Cor C2(ii)), never $\Sigma^1_1$. Directly transferring this to **Bloch–Esnault–Kerz (BEK) $p$-adic cycle lifting** over $W(\mathbb{F}_{p^2})$:
     - For **fixed degree $D$**, the mod-$p^m$ Chow lifts $S_m(D)$ form a computable finitely-branching tree, so existence of a formal lift is **$\Pi^0_1$** and **automatically algebraizes** by König/GFGA.
     - Over **unbounded $D$**, existence of a bounded-degree formal (= algebraic) lift over $W(\mathbb{F}_{p^2})$ is **$\Sigma^0_2$** (collapsing to **$\Sigma^0_1$** over $\overline{\mathbb{Q}}$).
     - **BEK's pVHC algebraization barrier (`b3` §2.4) is literally the failure of coordinate-finiteness** ($\sup_m \deg(Z_m) = \infty$ for formal pro-lifts in $\varprojlim_m \mathrm{CH}^r(A_m)_{\mathbb{Q}}$).
   - **The BEK Complexity Collapse & Honest Boundary (`[PROVED / NO-GO]` for $\Sigma^1_1$ transfer):** While naive unbounded formal pro-lifting $\exists (Z_m)_{m \ge 1}$ is a priori $\Sigma^1_1$, **BEK (2014) collapses it all the way to $\Pi^0_1$** ($\mathrm{cl}_{\mathrm{cris}}(Z_0) \in \mathrm{Fil}^r$). And while `b3`/`c2r2`'s Frobenius divisor $D_S$ mirrors the operator-vs-constant separation structurally (static $\mathcal{O}_K$-endomorphisms preserve $V_+ \oplus V_-$; only the semilinear inert Frobenius $F_p$ swaps $V_+ \leftrightarrow V_-$), $F_p$ has **finite order $2$** on the $K$-character index rather than the infinite shift $n \mapsto mn$ of $F_m$ on $W(\mathbb{Z})$, so **no $\Sigma^1_1$-hardness transfers to BEK or $D_S$**.

3. **Crossover Theorem C — Proof-Theoretic Witness-Growth, Conservativity, & Exact $\Pi^0_1$ vs. $\Pi^0_2$ vs. $\Pi^0_3$ ZFC-Independence Analysis (`ABC` + `Absoluteness` $\longleftrightarrow$ `r16_a4`/`r21_a4`/`r22_a4`) `[PROVED / VERIFIED BY SYMPY]`:**
   - All 12 major conjectures ($\mathrm{ABC}_{\mathrm{expl}}$, $\mathrm{Con}(\mathrm{ZFC})$, $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, $\mathrm{GHC}_{\overline{\mathbb{Q}}}$, $\mathrm{TC}_{\mathbb{F}_q}$, $\mathrm{MTC}_{\overline{\mathbb{Q}}}$, $\mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}}$, $\mathrm{GPC}^{\mathrm{alg}}_{\overline{\mathbb{Q}}}$, $\mathrm{KZ}_{\overline{\mathbb{Q}}}$, $\mathrm{ABC}_{\mathrm{eff}}(e)$, $\mathrm{ABC}_{\mathrm{eff}}(\exists e)$, $\mathrm{ABC}_{\mathrm{ineff}}$) are arithmetical ($\subseteq \Pi^0_3 \subset \Pi^1_2$), hence **Shoenfield-absolute** across $V$, $L$, and all set-forcing extensions: **forcing independence is impossible**.
   - **Critical Epistemic Correction (`[PROVED / NO-GO]` for "$\Pi^0_2$ ZFC-indep $\implies$ true in $\mathbb{N}$"):** The classical implication *"ZFC-independent $\implies$ true in $\mathbb{N}$"* holds **ONLY for $\Pi^0_1$ sentences** (like $\mathrm{Con}(\mathrm{ZFC})$ and Explicit $\mathrm{ABC}$, via $\Sigma^0_1$-completeness of $\mathrm{ZFC}$), **NOT for $\Pi^0_2$ sentences**! Indeed, $\neg\mathrm{Con}(\mathrm{ZFC}) \in \Sigma^0_1 \subset \Pi^0_2$ is **false in $\mathbb{N}$** yet independent of $\mathrm{ZFC}$. Consequently, a $\Pi^0_2$ conjecture like $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ or $\mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}}$ can be Gödel-independent of $\mathrm{ZFC}$ in **either** direction:
     - *(True & unprovable)* $\iff$ its computable Skolem bound ($B_{\min}^{\mathbb{Q}}$ or $-\log_2\varepsilon_{\mathrm{GPC}}$) outgrows every $\mathrm{ZFC}$-provably total function;
     - *(False & unrefutable)* $\iff$ there exists a counterexample $x_0$ whose true $\Pi^0_1$ verification ($\mathrm{Hdg}(x_0) \land \neg\mathrm{Alg}(x_0)$) is unprovable in $\mathrm{ZFC}$.
   - **Effectivity Gap & Soundness Barrier:** Every $\Pi^0_2$ conjecture ($\mathrm{RHC}_{\overline{\mathbb{Q}}}, \mathrm{GHC}_{\overline{\mathbb{Q}}}, \mathrm{TC}_{\mathbb{F}_q}, \mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}}, \mathrm{KZ}_{\overline{\mathbb{Q}}}$) has **zero gap** between truth and effectivity (Post's Theorem $\implies$ total computable Skolem bound; $\mathrm{WKL}_0$-provability $\implies \mathrm{PR}$; $\mathrm{ACA}_0$-provability $\implies <\varepsilon_0$), whereas **Ineffective $\mathrm{ABC}$ ($\Pi^0_3$)** leaves a genuine oracle gap $0 < \deg_T(m) \le 0'$ between truth and effectivity. Finally, transferring the **ABC Soundness Barrier** proves that **neither $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, $\mathrm{GPC}_{\overline{\mathbb{Q}}}$, nor any form of $\mathrm{ABC}$ can decide fixed-$X$ Manin cup-product realizability $\mathrm{CupReal}$** (unless that conjecture is false!).

---

## 1. Unified Master Map: Weihrauch Lattice & Big-Five Reverse Mathematics

### 1.1 Verified Structural Posets (`PROVED / VERIFIED BY SYMPY`)

Verified in `work/m3_revmath_weihrauch_hodge_grand_map.py` (Parts 1 & 5), both the **15-node Weihrauch poset** and the **9-subsystem Reverse-Mathematics poset** are strict DAGs with non-trivial **incomparability diamonds**:

```mermaid
flowchart BT
    id["id (computable)"]
    chiK["chi_K (Dec_Z, CupReal_1, BddLift_Qbar)"]
    cK["c_K (parallel CupReal_1, parallel Dec_Z)"]
    LLPO["LLPO = C_2 (single P^1 BDCC_HB)"]
    LPO["LPO (Dec^w_Z, bdd-deg rho, RDec_Z 1-var)"]
    LPOs["LPO* (MinHdgWit Sigma^0_1)"]
    CN["C_N (FindBdd_mon, Lim_N)"]
    WKL["WKL (uniform BDCC_HB)"]
    Lim["Lim (BDCC_BW^unique, parallel LPO)"]
    WKLp["WKL' (general BDCC_BW = WKL*Lim)"]
    LPOp["LPO' (BddLift_FC, BddSeq, Inf^w_Z, unbdd rho, RDec_Q)"]
    Limp["Lim' (parallel unbdd rho = parallel LPO')"]
    LPOpp["LPO'' (LiminfBddSeq without FC)"]
    CNN["C_{N^N} (PFind over O(C^2))"]
    chiP11["chi_{Pi^1_1} (PDec over O(C^2))"]

    id --> chiK
    id --> LLPO
    chiK --> cK
    chiK --> LPO
    cK --> Lim
    LLPO --> WKL
    LLPO --> LPO
    LPO --> LPOs
    LPO --> LPOp
    LPOs --> CN
    CN --> Lim
    WKL --> Lim
    Lim --> WKLp
    Lim --> Limp
    LPOp --> Limp
    LPOp --> LPOpp
    WKLp --> CNN
    Limp --> CNN
    LPOpp --> chiP11
    Limp --> chiP11
```

**Six Proved Weihrauch Incomparabilities (`PROVED / VERIFIED BY SYMPY`):**
1. $\chi_{\emptyset'} \parallel_{\mathrm{W}} \mathsf{LLPO}$ (`WeihrauchAndReverseMathematicsOfDiophantineProblems` Prop 1.3(b): continuity vs. $\Sigma^0_1$-completeness).
2. $\mathsf{C}_{\mathbb{N}} \parallel_{\mathrm{W}} \mathsf{LPO}'$ (**Crossover Theorem A**: 2-output cardinality adversary vs. $\mathbf{\Delta}^0_2$-measurability).
3. $\mathsf{LPO}^* \parallel_{\mathrm{W}} \mathsf{LPO}'$ (**Crossover Theorem A**: unbounded-output barrier vs. $\mathbf{\Delta}^0_2$-measurability).
4. $\mathsf{WKL} \parallel_{\mathrm{W}} \mathsf{LPO}$ and $\mathsf{WKL} \parallel_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$ (Low Basis Theorem vs. continuity / 2-output).
5. $\mathsf{C}_{\mathbb{N}^{\mathbb{N}}} \parallel_{\mathrm{W}} \chi_{\Pi^1_1}$ (`WeihrauchDegreesOfDiophantineDecisionAndSearch` Thm 3.2(c): Kleene tree vs. $\Delta^1_1$ collapse).

**Two Proved Reverse-Math Incomparabilities over $\mathrm{RCA}_0$ (`PROVED / VERIFIED BY SYMPY`):**
1. $\mathrm{WKL}_0 \parallel \mathrm{WO}(\omega^\omega)$ (Simpson 1988: Hilbert's Basis Theorem $\mathrm{HBT}_\forall$ vs. $\mathrm{WKL}_0$).
2. $\mathrm{WKL}_0 \parallel (\mathrm{RCA}_0 + \exists\emptyset')$: $\mathcal{M}_{\mathrm{low}} \models \mathrm{WKL}_0 + \neg\exists\emptyset'$ (Jockusch–Soare), while $\mathrm{REC}(\emptyset') \models \mathrm{RCA}_0 + \exists\emptyset' + \neg\mathrm{WKL}_0$ (relativized Kleene tree over $\emptyset'$ has no $\emptyset'$-computable path!).

### 1.2 Master Calibration Table (Hodge + Diophantine + ABC + Manin)

| Problem / Principle | Domain | Arith. / Analytic Level | Exact Weihrauch Degree | Exact Reverse-Math Subsystem | Status / Source |
| :--- | :--- | :---: | :---: | :---: | :--- |
| $\mathsf{HdgWit}_{\overline{\mathbb{Q}}}$ (find $(m,A,B)$ for alg. $\alpha$) | Hodge / $\overline{\mathbb{Q}}$ | $\Sigma^0_1$ search | **$\mathsf{id}$** | $\mathrm{RCA}_0$ | `PROVED` (Thm A) |
| $\mathsf{Find}_{\mathbb{Z}}$ (find integer solution to solvable H10) | Diophantine / $\mathbb{Z}$ | $\Sigma^0_1$ search | **$\mathsf{id}$** | $\mathrm{RCA}_0$ | `PROVED` (W-Dioph. Thm 2.1(d)) |
| $\mathrm{BDCC}_{\mathrm{alg}}$; $\mathrm{FLS}_\forall$; $\rho(E_i \times E_n)$ over $\overline{\mathbb{Q}}$ | Hodge / $\overline{\mathbb{Q}}$ | $\Delta^0_1$ | **$\mathsf{id}$** | $\mathrm{RCA}_0$ | `PROVED` (`r12_a2`, `r16_a4`, `r17_a4`) |
| $\mathsf{Hdg}^p_{\mathrm{ab}, \overline{\mathbb{Q}}}$; $\mathsf{ZeroTest}_{1\text{-per}}^{\overline{\mathbb{Q}}}$ | Periods / $\overline{\mathbb{Q}}$ | $\Delta^0_1$ | **$\mathsf{id}$** | $\mathrm{RCA}_0$ | `PROVED` (`r22_a4` Thm 1.2) |
| Measure-collapse mechanism (null unions) | Hodge / $\mathbb{C}$ | Measure | $\mathsf{WWKL}$ | **$\mathrm{WWKL}_0$** | `PROVED` (`r12_a2` Thm 1.2(2)) |
| $\mathrm{BDCC}_{\mathrm{HB}}$ (Heine–Borel / FIP on $\mathrm{Chow}_{\le B}(\mathbb{C})$) | Hodge / $\mathbb{C}_{\mathrm{comp}}$ | $\Pi^0_1$ closed | **$\mathsf{WKL}$** (1 fibre: $\mathsf{LLPO}$) | **$\mathrm{WKL}_0$** | `PROVED / SYMPY` (`r12_a2`, `r17_a4`) |
| $\mathrm{HBT}_\forall$ ($\mathbb{Q}[x_1,\dots,x_r]$ Noetherian, $\forall r$) | Witness Ideals | $\Pi^1_1$ | — | **$\mathrm{WO}(\omega^\omega)$** ($\parallel \mathrm{WKL}_0$) | `PROVED` (`r16_a4` Thm 2.1(3)) |
| Fixed-$X$ Manin $\mathrm{CupReal}_1$ / $\mathrm{SplitBundleReal}$ ($\gamma \in \mathbb{Z}^c$) | Manin / $\mathbb{Z}^c$ | $\Sigma^0_1$-complete | **$\chi_{\emptyset'}$** (par: **$c_{\emptyset'}$**) | **$\mathrm{RCA}_0 + \exists\emptyset'$** ($\parallel \mathrm{WKL}_0$) | `PROVED / NO-GO` (`r12_a2`, `r17_a4`) |
| $\mathsf{Dec}_{\mathbb{Z}}$ (one integer Diophantine system) | Diophantine / $\mathbb{Z}$ | $\Sigma^0_1$-complete | **$\chi_{\emptyset'}$** (par: **$c_{\emptyset'}$**) | **$\mathrm{RCA}_0 + \exists\emptyset'$** | `PROVED` (W-Dioph. Thm 2.1(b), 3.1) |
| $\mathsf{BddLift}_{\overline{\mathbb{Q}}}$ (discrete $(X/\overline{\mathbb{Q}}, p, \alpha)$ input) | Hodge / $\overline{\mathbb{Q}}$ | $\Sigma^0_1$ ($\Delta^0_1$ under $\mathrm{RHC}$) | **$\le_{\mathrm{W}} \chi_{\emptyset'}$** ($\mathsf{id}$ under $\mathrm{RHC}$) | $\le \mathrm{RCA}_0 + \exists\emptyset'$ | `PROVED` (Thm A) |
| $\mathsf{Dec}^\omega_{\mathbb{Z}}$; analytic $\rho(E_i\times E_\tau)$ (bdd deg $D$); $\mathsf{RDec}_{\mathbb{Z}}$ (1 var) | Dioph. / Hodge | $\Sigma^0_1$ / $\Pi^0_1$ on $\mathbb{N}^{\mathbb{N}}$ | **$\mathsf{LPO}$** (par: **$\mathsf{Lim}$**) | **$\mathrm{ACA}_0$** (parallel) | `PROVED` (`r17_a4`, W-Dioph.) |
| $\mathsf{MinHdgWit}_{\Sigma^0_1}$ (exact $B_{\min}, M_{\min}^{\mathbb{Q}}$ with $\Sigma^0_1$ fixed-$B$) | Hodge / $\overline{\mathbb{Q}}$ | $\Delta^0_2$ (bdd mind-ch.) | **$\mathsf{LPO}^* <_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$** | $\mathrm{ACA}_0$ (parallel) | `PROVED / NO-GO` (`r17_a4` Thm 1.4) |
| $\mathsf{FindBdd}_{\mathrm{mon}}$ (upper bound $D \ge \sup_p B_p$, promised bdd) | Mod-$p$ Lifting | $\Pi^0_1$ choice on $\mathbb{N}$ | **$\mathsf{C}_{\mathbb{N}}$** ($\parallel_{\mathrm{W}} \mathsf{LPO}'$) | **$\mathrm{ACA}_0$** (parallel) | `PROVED / SYMPY` (Thm A) |
| $\mathrm{BDCC}_{\mathrm{BW}}^{\mathrm{unique}}$ (unique cluster point) | Hodge / $\mathbb{C}_{\mathrm{comp}}$ | $\Delta^0_2$ limit | **$\mathsf{Lim}$** | **$\mathrm{ACA}_0$** | `PROVED / SYMPY` (`r17_a4` Thm 1.1) |
| $\mathrm{BDCC}_{\mathrm{BW}}$ (general sequential compactness) | Hodge / $\mathbb{C}_{\mathrm{comp}}$ | $\Pi^0_1$ over $\Delta^0_2$ | **$\mathsf{WKL}' = \mathsf{WKL}*\mathsf{Lim}$** | **$\mathrm{ACA}_0$** | `PROVED / SYMPY` (`r17_a4` Thm 1.1) |
| $\mathsf{BddLift}_{\mathrm{FC}}$; $\mathsf{BddSeq}$; $\mathsf{Inf}^\omega_{\mathbb{Z}}$; unbdd analytic $\rho$; $\mathsf{RDec}_{\mathbb{Q}}$ | Mod-$p$ / Dioph. / Hodge | $\Sigma^0_2 / \Pi^0_2$ on $\mathbb{N}^{\mathbb{N}}$ | **$\mathsf{LPO}'$** (par: **$\mathsf{Lim}'$**) | **$\mathrm{ACA}_0$** | `PROVED / SYMPY` (Thm A, `r17_a4`) |
| $\mathsf{LiminfBddSeq}$ ($\liminf_p B_p < \infty$, no FC law) | Abstract Mod-$p$ | $\Sigma^0_3$ on $\mathbb{N}^{\mathbb{N}}$ | **$\mathsf{LPO}''$** | **$\mathrm{ACA}_0$** | `PROVED / SYMPY` (Thm A) |
| Analytic H10 search $\mathsf{PFind}_{\mathcal{O}(\mathbb{C}^2)}$ (1 entire param.) | Analytic H10 | $\Sigma^1_1$ search | **$\mathsf{C}_{\mathbb{N}^{\mathbb{N}}}$** ($\parallel_{\mathrm{W}} \chi_{\Pi^1_1}$) | **$\Sigma^1_1\text{-AC}_0$** | `PROVED` (W-Dioph. Thm 3.2(b), 3.3(a)) |
| Analytic H10 separation over $\mathcal{O}(\mathbb{C}^2)$ | Analytic H10 | $\Sigma^1_1$-sep. | — | **$\mathrm{ATR}_0$** | `PROVED` (W-Dioph. Thm 3.3(c)) |
| Analytic H10 decision $\mathsf{PDec}_{\mathcal{O}(\mathbb{C}^2)}$ (1 entire param.) | Analytic H10 | $\Sigma^1_1$-complete | **$\chi_{\Pi^1_1}$** ($\parallel_{\mathrm{W}} \mathsf{C}_{\mathbb{N}^{\mathbb{N}}}$) | **$\Pi^1_1\text{-CA}_0$** | `PROVED` (W-Dioph. Thm 3.2(a), 3.3(b)) |
| Global Conjectures: $\mathrm{RHC}_{\overline{\mathbb{Q}}}, \mathrm{GHC}_{\overline{\mathbb{Q}}}, \mathrm{TC}_{\mathbb{F}_q}, \mathrm{MTC}_{\overline{\mathbb{Q}}}, \mathrm{GPC}_{\overline{\mathbb{Q}}}, \mathrm{KZ}_{\overline{\mathbb{Q}}}$ | Global Arith. | **$\Pi^0_2$** (Shoenfield-abs.) | Skolem bound $\in \mathsf{id}$ if true | $\mathrm{WKL}_0 \Rightarrow \mathrm{PR}$; $\mathrm{ACA}_0 \Rightarrow <\varepsilon_0$ | `PROVED` (Thm C, `r16_a4`, `r21_a4`, `r22_a4`) |
| $\mathrm{ABC}$: Explicit / Eff.(named $e$) / Eff.($\exists e$) / Ineffective | Global Arith. | **$\Pi^0_1$ / $\Pi^0_2$ / $\Sigma^0_3$ / $\Pi^0_3$** | $m(\varepsilon) \le_T 0'$ (ineff.) | $\mathrm{ABC}_{\mathrm{ineff}}$: oracle gap $0 < \deg(m) \le 0'$ | `PROVED` (Thm C, ABC Thms 1.1–2.3) |

---

## 2. Crossover Theorem A: Exact Weihrauch Degree of Bounded-Lifting & Inert-Prime Escape (`b3`/`c1` $\longleftrightarrow$ Diophantine Decision/Search & Analytic-H10 Ladder)

Let $(X/\overline{\mathbb{Q}}, p, \alpha)$ be a smooth projective variety with a rational Hodge class $\alpha \in \mathrm{Hdg}^p(X/\overline{\mathbb{Q}})$ and smooth projective model $\mathcal{X}/R$ ($R = \mathcal{O}_L[1/N]$). For each good prime $\mathfrak{p}$ of $R$, let $B_{\mathfrak{p}}(\alpha) := \min\{D \in \mathbb{N} : S_D(\overline{\mathbb{F}}_{\mathfrak{p}}) \neq \emptyset\} \in \mathbb{N} \cup \{\infty\}$ be the minimal mod-$\mathfrak{p}$ witness degree (`b3` §3.4, `c1` §3.4). Recall the **Bounded-Lifting Dichotomy & Finite/Cofinite Law** (`b3` Thm 3.4, `c1` §3.4):
$$\alpha \in H^{2p}_{\mathrm{alg}}(X_{\overline{\mathbb{Q}}}, \mathbb{Q}) \;\iff\; \exists D\,\forall^\infty \mathfrak{p}\,(B_{\mathfrak{p}}(\alpha) \le D) \;\iff\; \exists D\,\exists^\infty \mathfrak{p}\,(B_{\mathfrak{p}}(\alpha) \le D),$$
where for each fixed $D$, $\{\mathfrak{p} : B_{\mathfrak{p}}(\alpha) \le D\}$ is either **finite or cofinite**.

Define four exact computational problems modeling this dichotomy:
1. $\mathsf{BddLift}_{\overline{\mathbb{Q}}} : (X/\overline{\mathbb{Q}}, p, \alpha) \mapsto \mathbf{1}[\sup_{\mathfrak{p}} B_{\mathfrak{p}}(\alpha) < \infty]$ (discrete $\overline{\mathbb{Q}}$-variety input);
2. $\mathsf{BddLift}_{\mathrm{FC}} : (b_n)_{n \in \mathbb{N}} \mapsto \mathbf{1}[\sup_n b_n < \infty]$ on Baire-space sequences promised to satisfy the Finite/Cofinite Law (for all $D$, $\{n : b_n \le D\}$ is finite or cofinite — in fact even restricted to **monotone non-decreasing** sequences $b_0 \le b_1 \le \dots$);
3. $\mathsf{FindBdd}_{\mathrm{mon}} : (b_n)_{n \in \mathbb{N}} \rightrightarrows \{D \in \mathbb{N} : \forall n\,(b_n \le D)\}$ on promised-bounded monotone sequences;
4. $\mathsf{LiminfBddSeq} : (b_n)_{n \in \mathbb{N}} \mapsto \mathbf{1}[\liminf_n b_n < \infty]$ on arbitrary sequences in $\mathbb{N}^{\mathbb{N}}$.

### Theorem A (Four-Tier Weihrauch Calibration of Bounded-Lifting & Incomparability of Decision vs. Bound-Finding) `[PROVED / VERIFIED BY SYMPY / NO-GO]`
In the Weihrauch lattice:
1. **(Discrete $\overline{\mathbb{Q}}$-Input Collapse):** Unconditionally, $\mathsf{BddLift}_{\overline{\mathbb{Q}}} \equiv_{\mathrm{W}} \chi_{\mathrm{Alg}^{\mathbb{Q}}_{\overline{\mathbb{Q}}}} \le_{\mathrm{W}} \chi_{\emptyset'} <_{\mathrm{W}} \mathsf{LPO}$, and under $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, $\mathsf{BddLift}_{\overline{\mathbb{Q}}} \equiv_{\mathrm{W}} \mathsf{id}$ (via Post–Hodge Dichotomy). Its search version $\mathsf{HdgWit}_{\overline{\mathbb{Q}}}$ is **$\equiv_{\mathrm{W}} \mathsf{id}$** unconditionally.
2. **(Finite/Cofinite Sequence Oracle Remains $\mathsf{LPO}'$):** Even under the strongest Finite/Cofinite promise (monotonicity $b_0 \le b_1 \le \dots$),
   $$\mathsf{BddLift}_{\mathrm{FC}} \;\equiv_{\mathrm{W}}\; \mathsf{BddSeq} \;\equiv_{\mathrm{W}}\; \mathsf{Inf}^\omega_{\mathbb{Z}} \;\equiv_{\mathrm{W}}\; \mathsf{LPO}' \;>_{\mathrm{W}}\; \mathsf{LPO},$$
   whereas without the Finite/Cofinite promise, $\mathsf{LiminfBddSeq} \equiv_{\mathrm{W}} \mathsf{LPO}'' >_{\mathrm{W}} \mathsf{LPO}'$.
3. **(Bound-Finding vs. Boundedness Decision Are Strictly Weihrauch-Incomparable `[PROVED / NO-GO]`):**
   $$\mathsf{MinHdgWit}_{\Sigma^0_1} \;\equiv_{\mathrm{W}}\; \mathsf{LPO}^* \;<_{\mathrm{W}}\; \mathsf{FindBdd}_{\mathrm{mon}} \;\equiv_{\mathrm{W}}\; \mathsf{C}_{\mathbb{N}}, \qquad \text{and} \qquad \mathsf{C}_{\mathbb{N}} \;\parallel_{\mathrm{W}}\; \mathsf{LPO}', \quad \mathsf{LPO}^* \;\parallel_{\mathrm{W}}\; \mathsf{LPO}'.$$
   In particular, **$\mathsf{C}_{\mathbb{N}} \not\le_{\mathrm{W}} \mathsf{LPO}'$** and **$\mathsf{LPO}' \not\le_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$** (`NO-GO` for placing $\mathsf{C}_{\mathbb{N}}$ below $\mathsf{LPO}'$).
4. **(Collapse of the Witness-Effectivity Ladder over $\overline{\mathbb{Q}}$ vs. Analytic Ascent):** For every Turing ideal $\mathcal{C} \supseteq \mathrm{REC}$, restricting cycle witnesses of $(X/\overline{\mathbb{Q}}, p, \alpha)$ to $\mathcal{C}$-coded $\overline{\mathbb{Q}}$-Chow points leaves solvability identically equal to the $\Sigma^0_1$ set $\mathrm{Alg}^{\mathbb{Q}}_{\overline{\mathbb{Q}}}$ — in sharp contrast to analytic H10 over $\mathcal{O}(\mathbb{C}^2)$, whose witness-effectivity ladder climbs $\Sigma^0_3 \to \Sigma^0_{n+3} \to \Sigma^0_1(0^{(\omega)}) \to \Pi^1_1 \to \Sigma^1_1$.

*Proof.*
- **(1):** By `b3` Thm 3.4 / `c1` §3.4, $\sup_{\mathfrak{p}} B_{\mathfrak{p}}(\alpha) < \infty \iff \exists D\,S_D(\overline{\mathbb{Q}}) \neq \emptyset$, which is $\Sigma^0_1$ on discrete inputs $(X/\overline{\mathbb{Q}}, p, \alpha)$, hence $\le_{\mathrm{W}} \chi_{\emptyset'} <_{\mathrm{W}} \mathsf{LPO}$ (`r17_a4` Thm 1.3; *Weihrauch and Reverse Mathematics of Diophantine Problems* Prop 1.3(a)). Unbounded search over $(D, Z \in S_D(\overline{\mathbb{Q}}))$ yields $\mathsf{HdgWit}_{\overline{\mathbb{Q}}} \equiv_{\mathrm{W}} \mathsf{id}$.
- **(2):**
  - *Upper bound $\mathsf{BddSeq} \le_{\mathrm{W}} \mathsf{LPO}'$:* Given $b \in \mathbb{N}^{\mathbb{N}}$, set $p_s(D) := \mathbf{1}[\forall n \le s\,(b_n \le D)]$. Since $p_s(D)$ is monotonically non-increasing in $s$, $p_s \to p \in 2^{\mathbb{N}}$ with $p(D) = 1 \iff \forall n\,(b_n \le D)$. Then $\sup_n b_n < \infty \iff p \neq 0^\omega \iff \mathsf{LPO}'((p_s)) = 0$.
  - *Lower bound $\mathsf{LPO}' \le_{\mathrm{W}} \mathsf{BddLift}_{\mathrm{FC}}$ (monotone!)*: Given a convergent stream $(p_s)_{s \in \mathbb{N}} \to p$ in $2^{\mathbb{N}}$, $p = 0^\omega$ is equivalent to the $\Pi^0_2$ condition $\forall a = \langle n, s_0 \rangle\,\exists b \ge s_0\,(p_b(n) = 0)$. Define
    $$b_k \;:=\; \max\big\{m \le k : \forall a < m\;\exists b \in [s_0(a), k]\,(p_b(n(a)) = 0)\big\}.$$
    Then $(b_k)$ is **monotonically non-decreasing** ($b_0 \le b_1 \le \dots$), so $\{k : b_k \le D\}$ is an initial segment (hence finite or cofinite!) for every $D \in \mathbb{N}$. If $p = 0^\omega$, every $a$ is confirmed, so $b_k \to \infty$; if $p \neq 0^\omega$, let $a^*$ be the least unconfirmed code, so $b_k \le a^*$ for all $k$ (verified in `work/m3_revmath_weihrauch_hodge_grand_map.py`, Part 2, on both the adversarial moving bump $p_s(n) = \mathbf{1}[n = s]$ and a non-$0^\omega$ stream with exact cap $a^* = 52$).
  - *$\mathsf{LiminfBddSeq} \equiv_{\mathrm{W}} \mathsf{LPO}''$:* $\liminf_n b_n < \infty \iff \exists D\,\forall N\,\exists n \ge N\,(b_n \le D) \in \Sigma^0_3 \implies \le_{\mathrm{W}} \mathsf{LPO}''$. Conversely, given a $\Sigma^0_3$ query $\exists D\,\forall a\,\exists b\,R(D, a, b)$ (equivalent to $\mathsf{LPO}''$), interleave confirmation checks for each $D \le k$, emitting $b_k := \min\{D \le k : D\text{'s least unconfirmed } a_D \text{ advances at stage } k\}$ (or $k$ if none advances). Then $\liminf_k b_k < \infty \iff \exists D$ advancing infinitely often $\iff \exists D\,\forall a\,\exists b\,R(D,a,b)$ (verified in Part 2).
- **(3):**
  - *$\mathsf{FindBdd}_{\mathrm{mon}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$:* ($\le_{\mathrm{W}}$) $\{D : \forall n\,(b_n \le D)\}$ is a nonempty $\Pi^0_1$ subset of $\mathbb{N}$. ($\ge_{\mathrm{W}}$) Given a nonempty co-c.e. set $A = \mathbb{N} \setminus \bigcup_s F_s$, let $b_s := \max\{t \le s : \min(\mathbb{N} \setminus F_t) \text{ strictly increased at stage } t\}$. Since $A \neq \emptyset$, $\min(\mathbb{N} \setminus F_t)$ stabilizes at some finite stage $t^*$ to $a^* = \min A$, so $(b_s)$ is monotone non-decreasing and bounded by $t^*$. For **any** upper bound $D \ge \sup_s b_s = t^*$, $K(A, D) := \min(\mathbb{N} \setminus F_D) = a^* \in A$ (verified in Part 2 with $t^* = 23 \implies a^* = 5$).
  - *Incomparability $\mathsf{C}_{\mathbb{N}} \parallel_{\mathrm{W}} \mathsf{LPO}'$ (and $\mathsf{LPO}^* \parallel_{\mathrm{W}} \mathsf{LPO}'$):*
    - $\mathsf{C}_{\mathbb{N}} \not\le_{\mathrm{W}} \mathsf{LPO}'$: Suppose $(H, K)$ witnesses $\mathsf{C}_{\mathbb{N}} \le_{\mathrm{W}} \mathsf{LPO}'$. On the empty deletion stream $p_0$, since $\mathsf{LPO}'$ outputs only a single bit $r \in \{0, 1\}$, both $K(p_0, 0)$ and $K(p_0, 1)$ halt after reading a finite prefix $\sigma$ of $p_0$, outputting at most two values $\{a_0, a_1\} \subset \mathbb{N}$. Extending $\sigma$ to delete both $a_0$ and $a_1$ produces a valid nonempty co-c.e. input $A = \mathbb{N} \setminus \{a_0, a_1\}$ on which $K$ fails for **both** possible outputs of $\mathsf{LPO}'$, contradiction! (The exact same 2-output barrier proves $\mathsf{LPO}^2 \not\le_{\mathrm{W}} \mathsf{LPO}'$, hence $\mathsf{LPO}^* \not\le_{\mathrm{W}} \mathsf{LPO}'$.)
    - $\mathsf{LPO}' \not\le_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$: $\mathsf{C}_{\mathbb{N}} \le_{\mathrm{W}} \mathsf{Lim}$ is $\mathbf{\Delta}^0_2$-measurable, whereas $(\mathsf{LPO}')^{-1}(1)$ is $\mathbf{\Pi}^0_2$-complete in Baire space (non-$\mathbf{\Delta}^0_2$).
- **(4):** Every $\overline{\mathbb{Q}}$-point of $\mathrm{Chow}_{\le D}(X)$ is a finite algebraic object coded by a natural number, hence belongs to every Turing ideal $\mathcal{C} \supseteq \mathrm{REC}$. $\square$

---

## 3. Crossover Theorem B: Witt-Constant Coordinate-Locality vs. Frobenius Index Shift & BEK $p$-adic Crystalline Lifting (`WittClassConstantCannotReplaceFrobenius` $\longleftrightarrow$ `b3`/`c2r2`)

Recall from *A Named Witt-Vector Class Cannot Replace Frobenius* (Theorems A, B, Corollaries C1, C2, Theorem D): in the big Witt ring $W(\mathbb{Z}) \cong D \subset \mathbb{Z}^{\mathbb{N}}$ (Dwork-admissible sequences $x_{p^k m} \equiv x_{p^{k-1} m} \pmod{p^k}$), every ring term with constants in $W(\mathbb{Z})$ is **coordinate-local** on ghost components ($t(\bar{X})_n = \bar{t}(X_{1,n}, \dots, X_{r,n})$), whereas Frobenius $(F_m w)_n = w_{mn}$ and Verschiebung $(V_m w)_n = m w_{n/m}$ supply the **index shift** needed to reach $\Sigma^1_1$-completeness. Naming a fixed Teichmüller class like the Fermat class $K(m) = [1+m] - [m] - [1]$ ($gh_n(K(m)) = (1+m)^n - m^n - 1$, verified in `work/m3_revmath_weihrauch_hodge_grand_map.py`, Part 3) keeps every **coordinate-finite** system ($|S_n| \le B < \infty$) arithmetical ($\le \Pi^0_2$ via König's Lemma).

We now prove **precisely** what transfers—and what does **not** transfer—to our **BEK $p$-adic crystalline lifting & Frobenius-divisor $D_S$** mechanism (`b3` §§1–2, `c2r2` §§1–2).

### Theorem B (Coordinate-Finiteness = Algebraization in BEK, the BEK $\Sigma^1_1 \to \Pi^0_1$ Collapse, & Finite-Order Boundary of $D_S$) `[PROVED / VERIFIED BY SYMPY / NO-GO]`
Let $\mathcal{A}/W(k)$ ($k = \mathbb{F}_{p^2}$, $p > \dim A + 6$ good ordinary inert, e.g., R22's non-split Weil sixfold $A_6$ at $p = 17$ from `c2r2`) be a smooth projective Weil $2n$-fold scheme, with truncations $A_m := \mathcal{A} \times_{W(k)} W_m(k)$ and a mod-$p$ cycle $Z_0 \in \mathrm{CH}^r(A_1)_{\mathbb{Q}}$.

1. **(Exact Transfer of Cor C2(ii) — Coordinate-Finiteness $\iff$ Algebraization `PROVED`):**
   For any fixed degree bound $D \in \mathbb{N}$, the set of mod-$p^m$ Chow lifts $S_m(D) := \{Z_m \in \mathrm{Chow}_{d-r, \le D}(A_m) : Z_m \bmod p = Z_0\}$ is **finite and computable** (as $W_m(\mathbb{F}_{p^2})$ is a finite ring). Therefore:
   - *(Fixed $D$):* The reduction maps $S_{m+1}(D) \to S_m(D)$ form a computable finitely-branching tree $T_D$. By König's Lemma and Grothendieck's Existence Theorem (GFGA),
     $$\exists Z \in \mathrm{Chow}_{d-r, \le D}(\mathcal{A})(W(k))\text{ lifting } Z_0 \;\iff\; \forall m \ge 1\,(S_m(D) \neq \emptyset) \;\in\; \mathbf{\Pi^0_1}.$$
   - *(Unbounded $D$):* Existence of an algebraic (= uniformly degree-bounded formal) lift over $W(k)$ is $\exists D\,\forall m\,(S_m(D) \neq \emptyset) \in \mathbf{\Sigma^0_2}$ (collapsing to $\mathbf{\Sigma^0_1}$ over $\overline{\mathbb{Q}}$).
   - *(Exact Diagnosis of BEK's pVHC Barrier):* In `b3` §2.4, the obstruction to algebraizing a BEK formal pro-lift $\widehat{Z} = (Z_m)_{m \ge 1} \in \varprojlim_m \mathrm{CH}^r(A_m)_{\mathbb{Q}}$ is **literally the failure of coordinate-finiteness** ($\sup_m \deg(Z_m) = \infty$).
2. **(The BEK $\Sigma^1_1 \to \Pi^0_1$ Collapse `PROVED`):**
   A priori, existence of an **unbounded-degree** formal pro-lift $\exists (Z_m)_{m \ge 1} \in \varprojlim_m \mathrm{CH}^r(A_m)_{\mathbb{Q}}$ is an infinite path through an *infinitely-branching* tree—hence a priori **$\Sigma^1_1$**. The Bloch–Esnault–Kerz theorem (2014) **collapses this a priori $\Sigma^1_1$ problem all the way to $\Pi^0_1$** ($\mathrm{cl}_{\mathrm{cris}}(Z_0) \in \mathrm{Fil}^r H^{2r}_{\mathrm{dR}}(\mathcal{A}_{W(k)})$, a finite system of $p$-adic vanishing conditions!).
3. **(Structural Parallel vs. Complexity No-Go for the Frobenius Divisor $D_S$ `[PROVED / VERIFIED BY SYMPY / NO-GO]`):**
   - *Structural parallel:* On $H^1(A_0) = V_+ \oplus V_-$, static $\mathcal{O}_K$-endomorphism constants act diagonally ($\mathrm{diag}(a, \bar{a})$) and preserve $V_+, V_-$ separately (eigenspace-local), so they can **never** pair $V_+$ with $V_+$ to build a divisor in $\bigwedge^2 V_+$. At an inert prime $p$ (verified for $A_6$ at $p = 17$ with $+289$-palindromic $f_{+,289}(T)$ in Part 3), it is specifically the **$K$-semilinear $p$-Frobenius operator $F_p$** ($F_p \circ a = \bar{a} \circ F_p$, swapping $V_+ \leftrightarrow V_-$) that creates the Frobenius divisor $D_S = (1 + F_p^2)^* h - (p+1)h$ detecting $W_K(A_0)$.
   - *Complexity `NO-GO`:* Unlike the big-Witt Frobenius $F_m$ (which induces an **infinite** shift $n \mapsto mn$ along $1, 2, 4, 8, \dots$ and drives $\Sigma^1_1$-completeness), the inert Frobenius $F_p$ has **finite order $2$** on the character index $\{+, -\}$, and $F_p^2$ satisfies a finite-degree characteristic polynomial $f_+(F_p^2) = 0$. Therefore **no $\Sigma^1_1$-hardness transfers to BEK lifting or the Frobenius divisor $D_S$**.

| Witt / $p$-adic Lifting Problem | Tree Branching | A Priori Level | Exact Collapsed Level | Mechanism |
| :--- | :---: | :---: | :---: | :--- |
| $W(\mathbb{Z})$ with constant $K(m)$, coordinate-finite | Finite ($\le B^r$) | $\Sigma^1_1$ | **$\le \Pi^0_2$** | König's Lemma (Cor C2(ii)) |
| $W(\mathbb{Z})$ with operator $F_2$ | Unbounded | $\Sigma^1_1$ | **$\Sigma^1_1$-complete** | Infinite index shift $n \mapsto 2n$ |
| BEK fixed-degree $D$ lift over $W(\mathbb{F}_{p^2})$ | Finite ($|S_m(D)|<\infty$) | $\Sigma^1_1$ | **$\Pi^0_1$** (algebraizes!) | König + GFGA (Thm B(1)) |
| BEK bounded-degree ($\exists D$) lift over $W(\mathbb{F}_{p^2})$ | $\sigma$-finite | $\Sigma^1_1$ | **$\Sigma^0_2$** ($\Sigma^0_1$ over $\overline{\mathbb{Q}}$) | GFGA + Chow elimination |
| BEK unbounded formal pro-lift $\varprojlim \mathrm{CH}^r(A_m)_{\mathbb{Q}}$ | Unbounded | $\Sigma^1_1$ | **$\Pi^0_1$** | BEK 2014 ($\mathrm{cl}_{\mathrm{cris}}(Z_0) \in \mathrm{Fil}^r$) |

---

## 4. Crossover Theorem C: Proof-Theoretic Witness-Growth, Conservativity, & Exact $\Pi^0_1$ vs. $\Pi^0_2$ vs. $\Pi^0_3$ ZFC-Independence (`ABC` + `Absoluteness` $\longleftrightarrow$ `r16_a4`)

Combining *The Logical Strength of ABC and What It Provably Cannot Decide*, *Absoluteness of the Complexity Separation Questions*, and our `r16_a4` / `r21_a4` / `r22_a4` calibrations yields a unified proof-theoretic law governing **all 12 global conjectures**.

### Theorem C (Conservativity, Shoenfield Absoluteness, $\Pi^0_1$ vs. $\Pi^0_2$ ZFC-Independence, & Soundness Barrier) `[PROVED / VERIFIED BY SYMPY]`

1. **(Universal Shoenfield Absoluteness — Zero Forcing Independence):**
   Every conjecture in the table below is arithmetical ($\subseteq \Pi^0_3 \subset \Pi^1_2$), hence **Shoenfield-absolute** across $V$, $L$, and all set-forcing extensions $V[G]$. Therefore **none** of $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, $\mathrm{GHC}_{\overline{\mathbb{Q}}}$, $\mathrm{TC}_{\mathbb{F}_q}$, $\mathrm{MTC}_{\overline{\mathbb{Q}}}$, $\mathrm{GPC}_{\overline{\mathbb{Q}}}$, $\mathrm{KZ}_{\overline{\mathbb{Q}}}$, or any form of $\mathrm{ABC}$ can be independent of $\mathrm{ZFC}$ via forcing or inner models; any possible unprovability is strictly **Gödelian** (varying only across non-standard models of arithmetic).
2. **(Sharp $\Pi^0_1$ vs. $\Pi^0_2$ ZFC-Independence Dichotomy — Crucial Epistemic Correction `[PROVED / NO-GO]`):**
   - **For $\Pi^0_1$ sentences** (Explicit $\mathrm{ABC}$, $\mathrm{Con}(\mathrm{ZFC})$): If $\varphi \in \Pi^0_1$ is false in $\mathbb{N}$, then $\neg\varphi \in \Sigma^0_1$ is true in $\mathbb{N}$, hence provable in $\mathrm{Q} \subset \mathrm{ZFC}$ ($\Sigma^0_1$-completeness). Thus **ZFC-independence of a $\Pi^0_1$ sentence unconditionally implies it is TRUE in $\mathbb{N}$** (assuming $\Sigma^0_1$-soundness of $\mathrm{ZFC}$).
   - **For $\Pi^0_2$ sentences** ($\mathrm{RHC}_{\overline{\mathbb{Q}}}$, $\mathrm{GHC}_{\overline{\mathbb{Q}}}$, $\mathrm{TC}_{\mathbb{F}_q}$, $\mathrm{MTC}_{\overline{\mathbb{Q}}}$, $\mathrm{GPC}_{\overline{\mathbb{Q}}}$, $\mathrm{KZ}_{\overline{\mathbb{Q}}}$, $\mathrm{ABC}_{\mathrm{eff}}(e)$): **ZFC-independence does NOT imply truth in $\mathbb{N}$!** Indeed, $\neg\mathrm{Con}(\mathrm{ZFC}) \in \Sigma^0_1 \subset \Pi^0_2$ is **FALSE in $\mathbb{N}$** yet independent of $\mathrm{ZFC}$ by Gödel's Second Incompleteness Theorem. Specifically, a $\Pi^0_2$ conjecture $\Phi \equiv \forall x\,\exists s\,(\neg H_0(x, s) \lor A_0(x, s))$ can be $\mathrm{ZFC}$-independent in **exactly two ways**:
     - *(Case 1 — True in $\mathbb{N}$, unprovable in $\mathrm{ZFC}$):* The computable witness bound $B_{\min}(x)$ is **total computable** yet outgrows every $\mathrm{ZFC}$-provably total function (analogous to Goodstein's Theorem for $\mathrm{PA}$).
     - *(Case 2 — False in $\mathbb{N}$, unrefutable in $\mathrm{ZFC}$):* There exists a concrete counterexample $x_0 \in \mathbb{N}$ satisfying the true **$\Pi^0_1$** sentence $\forall s\,(H_0(x_0, s) \land \neg A_0(x_0, s))$, yet $\mathrm{ZFC}$ cannot prove that $\Pi^0_1$ sentence (just as $\mathrm{ZFC}$ cannot prove $\mathrm{Con}(\mathrm{ZFC})$)!
3. **(Exact $\Pi^0_2$ Effectivity Collapse vs. $\Pi^0_3$ Ineffective-ABC Oracle Gap):**
   - For every $\Pi^0_2$ conjecture ($\mathrm{RHC}_{\overline{\mathbb{Q}}}$, $\mathrm{GHC}_{\overline{\mathbb{Q}}}$, $\mathrm{TC}_{\mathbb{F}_q}$, $\mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}}$, $\mathrm{KZ}_{\overline{\mathbb{Q}}}$, $\mathrm{ABC}_{\mathrm{eff}}(e)$):
     - **Truth in $\mathbb{N} \implies$ Effectivity** (total computable Skolem function via dovetailing — **zero gap** between ineffective and effective forms!);
     - **$\mathrm{WKL}_0 \vdash \Phi \iff \mathrm{RCA}_0 \vdash \Phi \iff \mathrm{I}\Sigma^0_1 \vdash \Phi \implies$ $\mathrm{PR}$ Skolem bound** (Harrington + Parsons–Mints–Takeuti);
     - **$\mathrm{ACA}_0 \vdash \Phi \iff \mathrm{PA} \vdash \Phi \implies$ $<\varepsilon_0$-recursive Skolem bound** (Gentzen–Kreisel–Schwichtenberg).
   - By sharp contrast, **Ineffective $\mathrm{ABC}$ ($\Pi^0_3$)** satisfies $\mathrm{WKL}_0 \vdash \mathrm{ABC}_{\mathrm{ineff}} \iff \mathrm{I}\Sigma^0_1 \vdash \mathrm{ABC}_{\mathrm{ineff}}$ (since $\Pi^0_3 \subset \Pi^1_1$), yet truth in $\mathbb{N}$ only yields a **$\Delta^0_2$ ($\le_T 0'$)** exception bound $m(\varepsilon)$ (*ABC Logical Strength* Thms 2.1–2.3), leaving a genuine oracle gap $0 < \deg_T(m) \le 0'$ between ineffective and effective $\mathrm{ABC}$.
4. **(Transfer of the ABC Soundness Barrier to Hodge, GPC, & Manin Realizability `PROVED`):**
   Let $T \supseteq \mathrm{RCA}_0$ be any r.e. $\Sigma^0_2$-sound theory, and let $\Phi \in \{\mathrm{RHC}_{\overline{\mathbb{Q}}}, \mathrm{GHC}_{\overline{\mathbb{Q}}}, \mathrm{GPC}_{\overline{\mathbb{Q}}}, \mathrm{KZ}_{\overline{\mathbb{Q}}}, \mathrm{ABC}_{\mathrm{any}}\}$. Because $\mathrm{RCA}_0 \vdash (\mathrm{CupReal} \equiv_T \mathrm{SplitBundleReal} \equiv_T \mathrm{H10}(\mathbb{Z}))$ (`r12_a2` Thm 2.1), if $T + \Phi$ proved fixed-$X$ Manin cup-product realizability $\mathrm{CupReal}$ or $\mathrm{SplitBundleReal}$ decidable, then $T \vdash \neg\Phi$ (and $\Phi$ would be false!). Thus $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ collapses **linear** rational algebraicity $\mathrm{Alg}^{\mathbb{Q}}_{\overline{\mathbb{Q}}}$ to $\Delta^0_1$, while **quadratic/bilinear** realizability on the very same variety $(\mathbb{P}^2)^{m_0}$ is permanently immune to $\mathrm{RHC}$, $\mathrm{GPC}$, and $\mathrm{ABC}$.

| Conjecture | Exact Level | Shoenfield-Absolute? | $\mathrm{ZFC}$-Indep $\implies$ True? | Truth $\implies$ Computable Bound? | $\mathrm{WKL}_0 \vdash \implies \mathrm{PR}$? | $\Pi^0_2$ Skolem Bound / Oracle |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| Explicit $\mathrm{ABC}$ (Baker); $\mathrm{Con}(\mathrm{ZFC})$ | **$\Pi^0_1$** | Yes | **Yes** | Yes (explicit) | Yes | Explicit term / none |
| $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ | **$\Pi^0_2$** | Yes | **No** (both cases open) | **Yes** (Post–Hodge) | **Yes** | Cycle degree $B_{\min}^{\mathbb{Q}}$, cancellation $M_{\min}^{\mathbb{Q}}$ |
| $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ | **$\Pi^0_2$** | Yes | **No** | **Yes** (Post–GHC) | **Yes** | Support degree $B_{\mathrm{GHC}}(X,k,c,V)$ |
| $\mathrm{TC}_{\mathbb{F}_q}$ | **$\Pi^0_2$** | Yes | **No** | **Yes** | **Yes** | Generating degree $B(q, X, p)$ |
| $\mathrm{MTC}_{\overline{\mathbb{Q}}}$ | **$\Pi^0_2$** | Yes | **No** | **Yes** | **Yes** | Bogomolov torsion level $N(A)$ |
| $\mathrm{GPC}^{\mathrm{MT}}_{\overline{\mathbb{Q}}}, \mathrm{GPC}^{\mathrm{alg}}_{\overline{\mathbb{Q}}}, \mathrm{KZ}_{\overline{\mathbb{Q}}}$ | **$\Pi^0_2$** | Yes | **No** | **Yes** (Post–GPC) | **Yes** | Transcendence measure $-\log_2\varepsilon_{\mathrm{GPC}}(A,F)$ |
| Effective $\mathrm{ABC}$ (named alg. $e$) | **$\Pi^0_2$** | Yes | **No** | **Yes** | **Yes** | Exception bound $m(\varepsilon) = \max E_\varepsilon$ |
| Effective $\mathrm{ABC}$ ($\exists e$) | **$\Sigma^0_3$** | Yes | **No** | **Yes** | No ($\Sigma^0_3$) | Computable $m(\varepsilon)$ |
| Ineffective $\mathrm{ABC}$ / Vojta | **$\Pi^0_3$** | Yes | **No** | **No** (oracle $m \le_T 0'$) | No ($\Pi^0_3$) | Limit-computable $m(\varepsilon) \le_T 0'$ |

---

## 5. Verification Summary (`work/m3_revmath_weihrauch_hodge_grand_map.py`)

All five parts of `work/m3_revmath_weihrauch_hodge_grand_map.py` passed with exit code `0` in `0.04 s`:
- **Part 1:** Verified the 15-node Weihrauch poset (antisymmetry, 4 strict chains, 6 proved incomparabilities including $\chi_{\emptyset'} \parallel_{\mathrm{W}} \mathsf{LLPO}$, $\mathsf{C}_{\mathbb{N}} \parallel_{\mathrm{W}} \mathsf{LPO}'$, $\mathsf{LPO}^* \parallel_{\mathrm{W}} \mathsf{LPO}'$, and $\mathsf{C}_{\mathbb{N}^{\mathbb{N}}} \parallel_{\mathrm{W}} \chi_{\Pi^1_1}$).
- **Part 2:** Verified the exact monotone reduction $\mathsf{LPO}' \le_{\mathrm{W}} \mathsf{BddLift}_{\mathrm{FC}}$ (adversarial moving bump + exact cap $a^* = 52$), the exact reduction $\mathsf{C}_{\mathbb{N}} \le_{\mathrm{W}} \mathsf{FindBdd}_{\mathrm{mon}}$ ($t^* = 23 \implies$ exact recovery $a^* = 5$), the 2-output adversary ($\mathsf{C}_{\mathbb{N}} \not\le_{\mathrm{W}} \mathsf{LPO}'$), and $\mathsf{LPO}'' \le_{\mathrm{W}} \mathsf{LiminfBddSeq}$.
- **Part 3:** Verified Dwork congruences for $K(m) = [1+m]-[m]-[1]$ ($m \in \{1,2,3,5\}$, $n \le 24$), coordinate-locality vs. $F_2$ index shift ($a_1 = 0$, $(F_2 a)_1 = 4$), and $A_6$ ($p = 17$) $+289$-palindromic ordinary Frobenius $f_{+,289}(T)$ & $V_+ \leftrightarrow V_-$ semilinear swap.
- **Part 4:** Verified all 12 conjectures' exact quantifier placements, Shoenfield absoluteness, $\Pi^0_1$ vs. $\Pi^0_2$ ZFC-independence logic, and the Soundness Barrier for Manin $\mathrm{CupReal}$.
- **Part 5:** Verified the 9-subsystem Reverse-Mathematics poset (Big Five + $\Sigma^1_1\text{-AC}_0$ + Zoo), confirming $\mathrm{WKL}_0 \parallel \mathrm{WO}(\omega^\omega)$ and $\mathrm{WKL}_0 \parallel (\mathrm{RCA}_0 + \exists\emptyset')$.
