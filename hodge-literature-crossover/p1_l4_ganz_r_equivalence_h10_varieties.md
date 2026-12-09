# Pivot Wave 1 — Slot L4 Report: Manin $R$-Equivalence, Fano Schemes of Lines, 2024–2026 H10 Breakthroughs & Ruthless Audit of Ganz Preprints

**Role:** Slot L4 (Pivot Wave 1 — Ganz $R$-Equivalence, Rational-Curve Connectivity & Hilbert's 10th Problem on Smooth Projective Varieties Scout)  
**Cross-References:** `r2_a3_ganz_manin_chow_integral_hodge.md`, `r3_a3_threefold_cubic_and_ihc.md`, `r9_a4_witt_tate_hodge_lifting.md`  
**Epistemic Hygiene:** Every arXiv and Hexagon identifier below has been verified via live web search. All sources are tagged strictly as `VERIFIED ARXIV / PEER-REVIEWED`, `HUMAN PREPRINT` (unrefereed arXiv), or `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`. Zero claims from unrefereed AI preprints are accepted as black boxes.

---

## Executive Summary

1. **Historic 2024–2026 Landscape Shift in Hilbert's Tenth Problem (H10):**
   - **Over $\mathcal{O}_K$ (Settled Unconditionally):** **Koymans–Pagano (`arXiv:2412.01768`)** and **Alpöge–Bhargava–Ho–Shnidman (`arXiv:2501.18774`, *Invent. Math.* 2026)** independently settled H10 negatively for the ring of integers $\mathcal{O}_K$ of *every* number field $K$ (and all infinite finitely generated $\mathbb{Z}$-algebras). These results are unconditional and solid.
   - **Over $\mathbb{Q}$ (Late-2026 Preprint Frontier — Unrefereed):** In October 2026 an OpenAI manuscript (`UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`) claimed a negative solution to H10 over $\mathbb{Q}$. In November 2026, **Bhargava–Burungale (`arXiv:2611.16130`, `HUMAN PREPRINT`)** posted *"A Diophantine definition of $\mathbb{Z}$ in $\mathbb{Q}$"* (bypassing the 2-converse / 2-adic Fontaine–Mazur inputs of the OpenAI manuscript via Shimura-curve quotients, quaternionic abelian surfaces, Tian–Yuan–Zhang, and Green–Tao–Ziegler). Follow-ups (`arXiv:2610.20691` Sun; `arXiv:2611.14605` Conant et al.) optimize variable counts to 26–27. **Crucial Epistemic Caveat:** `arXiv:2611.16130` is brand-new, **not yet peer-reviewed**, and under intense community verification (specifically Lemma 2.2 / Theorem 2.3 and odd-contact height estimates); it also would refute Mazur's conjecture on the topology of rational points. Any downstream theorem relying on H10 over $\mathbb{Q}$ must be explicitly tagged **conditional on `arXiv:2611.16130`**.
2. **Simultaneous 2026 Breakthrough on Fano Schemes of Lines $F_1(X)$:**
   - **Chenglong Yu (`arXiv:2610.38812`, Oct 2026, `HUMAN PREPRINT`)** proves $m \le \max\{2y - d - 1, n - 3\}$ for any $m$-dimensional family of lines sweeping a $y$-dimensional subvariety of a smooth hypersurface $X \subset \mathbb{P}^n_{\mathbb{C}}$ of degree $d \ge 2$, simultaneously settling both the **de Jong–Debarre Conjecture** ($d \le n$) and the **Beheshti–Starr Bound** ($d \ge n+1$).
3. **Ruthless Audit of Ganz's Hexagon Preprints (`2612.00539v1` & `2612.00619v1`, `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`):**
   - **`hexagon:2612.00539v1` ($R$-Equivalence Undecidability):** Splits sharply into two layers. Its **geometric ($\mathbb{C}$-invariant) undecidability claims** use unbounded rational-curve chain lengths $L \in \mathbb{N}$ and do *not* logically require H10 over $\mathbb{Q}$—however, per `r2_a3_ganz_manin_chow_integral_hodge.md` (Theorem 3.2), they **cannot** transfer to $\mathrm{CH}_0(X_{\mathbb{C}})$ on $\overline{\mathbb{Q}}$-points without refuting the **Bloch–Beilinson Conjecture**. Conversely, its **arithmetic ($\mathbb{Q}$-point / fixed-degree stable-map fiber / étale Brauer–Manin) undecidability claims** *do* depend critically on **Bhargava–Burungale (`arXiv:2611.16130`)** and are therefore conditional until `2611.16130` is peer-reviewed.
   - **`hexagon:2612.00619v1` (Universality of $F_1(X)$):** Claims every projective scheme $W$ over an infinite field $k$ is *isomorphic* (not merely smoothly equivalent as in Vakil's Murphy's Law `math/0411469`) to $F_1(X)$ for a smooth hypersurface $X \subset \mathbb{P}^n_k$. Cross-checking against **Chenglong Yu (`arXiv:2610.38812`)** yields an immediate **Sharp Geometric Firewall**: for any non-pure-dimensional $W$, de Jong–Debarre *forces* $X$ into the **general-type regime $d \ge n + 1$**, and Beheshti–Starr *forces* ambient dimension **$n \ge \dim W + 3$**! Furthermore, its H10-over-$\mathbb{Q}$ corollary for rational lines is conditional on `arXiv:2611.16130`, and its infinite-field hypothesis cannot be naively dropped to finite fields (Erman–Wood `arXiv:1209.5266`). *(Note: `2611.01230` is **not** a Ganz preprint—`arXiv:2611.01230` is a CVPR anomaly-detection paper and `hexagon:2611.01230v1` is a TSP/3-SAT paper by R. González; Ganz's Hexagon trilogy is `2612.00484`, `2612.00539`, and `2612.00619`.)*

---

## 1. Verified Literature Table (H10 Breakthroughs, Manin $R$-Equivalence, Fano Schemes & Universality)

### 1A. Hilbert's Tenth Problem (2024–2026 Breakthroughs & Foundations)

| Citation & Identifier | Authors (Year) | Epistemic Tag | Core Result & Relevance to Smooth Projective Varieties |
| :--- | :--- | :--- | :--- |
| `arXiv:2412.01768` | **P. Koymans, C. Pagano** (2024) | `VERIFIED ARXIV` | *Hilbert's tenth problem via additive combinatorics*: Unconditional negative answer to H10 for **all infinite finitely generated $\mathbb{Z}$-algebras** (including $\mathcal{O}_K$ for every number field $K$), using elliptic curves with full rational 2-torsion, 2-descent, and additive combinatorics. |
| `arXiv:2501.18774` (*Invent. Math.* 2026) | **L. Alpöge, M. Bhargava, W. Ho, A. Shnidman** (2025/2026) | `VERIFIED ARXIV / PEER-REVIEWED` | *Rank stability in quadratic extensions and Hilbert's tenth problem for the ring of integers of a number field*: For every quadratic extension $K/F$, $\exists$ abelian variety $A/F$ with $\mathrm{rank}\,A(F) = \mathrm{rank}\,A(K) > 0$. Settles H10 negatively for all $\mathcal{O}_K$ via Shlapentokh's criterion. |
| `arXiv:2611.16130` (v1 Burungale; v2 Bhargava–Burungale) | **M. Bhargava, A. Burungale** (Nov 2026) | `HUMAN PREPRINT` *(unrefereed; under active scrutiny)* | *A Diophantine definition of $\mathbb{Z}$ in $\mathbb{Q}$*: Claims $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$ (negative H10 over $\mathbb{Q}$; refutes Mazur's topology conjecture) via congruent-number elliptic curves, height bounds on Shimura-curve quotients / quaternionic abelian surfaces (Khare–Wintenberger), Tian–Yuan–Zhang, and Green–Tao–Ziegler. |
| `arXiv:2610.20691` | **Z.-W. Sun** (Oct–Nov 2026) | `HUMAN PREPRINT` *(conditional on 2026 H10/$\mathbb{Q}$)* | *48 unknowns (updated: 27 unknowns) for Hilbert's tenth problem over the rationals*: Optimizes variable count using height estimates and pole-parity constructions. |
| `arXiv:2611.14605` | **G. Conant et al. / Z.-W. Sun et al.** (Nov 2026) | `HUMAN PREPRINT` *(conditional on 2026 H10/$\mathbb{Q}$)* | *$\mathbb{Z}$ is diophantine over $\mathbb{Q}$ with 26 unknowns*: Explicit low-variable Diophantine definition of $\mathbb{Z}$ in $\mathbb{Q}$. |
| OpenAI Manuscript (Oct 2026) | **OpenAI** (Oct 2026) | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` | Claimed negative H10 over $\mathbb{Q}$ using elliptic curves, $p$-adic formal groups, five-contact height estimates, and 2-converse / 2-adic Fontaine–Mazur inputs. Under community review; superseded in method by `arXiv:2611.16130`. |

### 1B. Manin $R$-Equivalence, Rational-Curve Connectivity & Zero-Cycles

| Citation & Identifier | Authors (Year) | Epistemic Tag | Core Result & Relevance |
| :--- | :--- | :--- | :--- |
| *Cubic Forms* (North-Holland, 1974/1986) | **Yu. I. Manin** | `VERIFIED ARXIV / PEER-REVIEWED` | Introduces $R$-equivalence $X(k)/R$, Brauer–Manin obstruction, and Moufang loop structure on $X(k)/R$ for cubic surfaces. |
| *Rationally Connected Varieties* / local finiteness (*J. Algebraic Geom.* 1999) | **J. Kollár** | `VERIFIED ARXIV / PEER-REVIEWED` | Proves $X(k)/R$ is **finite** for smooth projective rationally connected varieties over local fields $k$ (e.g. $\mathbb{R}, \mathbb{Q}_p$), establishing a sharp local-vs-global decidability contrast. |
| `arXiv:0907.1971` | **A. Pirutka** (2009/2011) | `VERIFIED ARXIV / PEER-REVIEWED` | *R-equivalence on low degree complete intersections*: For rationally simply connected complete intersections ($\sum d_i^2 \le n+1$) over $\mathbb{C}(C)$ or $\mathbb{C}((t))$, $X(K)/R = \{*\}$ and $A_0(X) = 0$. |
| `arXiv:1307.1801` | **Z. Tian** (2013/2015) | `VERIFIED ARXIV / PEER-REVIEWED` | *R-equivalence on del Pezzo surfaces of degree 4 and cubic surfaces*: Analyzes $X(k((t)))/R$ via degeneration and rational curves on special fibers. |
| `arXiv:1604.08543` (*Proc. Symp. Pure Math.* 97.2, 2018) | **O. Wittenberg** (2016/2018) | `VERIFIED ARXIV / PEER-REVIEWED` | *Rational points and zero-cycles on rationally connected varieties over number fields*: Definitive synthesis of Brauer–Manin obstruction, descent, fibration method, and the parallel between $X(\mathbb{Q})$ and $\mathrm{CH}_0(X_{\mathbb{Q}})$. |
| `arXiv:1909.12668` | **O. Benoist, O. Wittenberg** (2019–2025) | `VERIFIED ARXIV / PEER-REVIEWED` | *Intermediate Jacobians and rationality over arbitrary fields*: Refines Clemens–Griffiths obstructions over non-closed fields, linking $R$-equivalence, zero-cycles, and rationality. |

### 1C. Fano Schemes of Lines $F_1(X)$ & Moduli Universality (Murphy's Law)

| Citation & Identifier | Authors (Year) | Epistemic Tag | Core Result & Relevance |
| :--- | :--- | :--- | :--- |
| *Math. Ann.* 312 (1998) | **O. Debarre, L. Manivel** (1998) | `VERIFIED ARXIV / PEER-REVIEWED` | *Sur la variété des espaces linéaires contenus dans une intersection complète*: Foundational smoothness, irreducibility, and expected-dimension ($2n-d-3$) theory for general complete intersections. |
| `math/0411469` (*Invent. Math.* 164, 2006) | **R. Vakil** (2004/2006) | `VERIFIED ARXIV / PEER-REVIEWED` | *Murphy's Law in algebraic geometry: Badly-behaved deformation spaces*: Every finite-type $\mathbb{Z}$-singularity germ appears (up to smooth equivalence) in Hilbert schemes of curves, moduli of surfaces of general type, etc., via Mnëv universality. |
| `arXiv:1202.3934` | **S. H. Lee, R. Vakil** (2012) | `VERIFIED ARXIV / PEER-REVIEWED` | *Mnëv–Sturmfels universality for schemes*: Scheme-theoretic formulation of universality for incidence/configuration schemes. |
| `arXiv:1205.0587` | **D. Erman** (2012) | `VERIFIED ARXIV / PEER-REVIEWED` | *Murphy's Law for Hilbert function strata in the Hilbert scheme of points*: Extends Vakil's universality to punctual Hilbert-function strata. |
| `arXiv:1209.5266` | **D. Erman, M. M. Wood** (2012) | `VERIFIED ARXIV / PEER-REVIEWED` | *Semiample Bertini theorems over finite fields*: Counterexamples to naive Bertini smoothness over finite fields—explains why `2612.00619v1` strictly requires an *infinite* base field. |
| `arXiv:1409.3802`, `arXiv:1605.01759` | **E. Riedl, D. Yang** (2014, 2016) | `VERIFIED ARXIV / PEER-REVIEWED` | *Kontsevich spaces of rational curves on Fano hypersurfaces* & *Rational curves on general type hypersurfaces*: Sharp bend-and-break dimension/irreducibility bounds for rational curves on hypersurfaces. |
| `arXiv:1903.02481` (*Duke Math. J.*) | **R. Beheshti, E. Riedl** (2019) | `VERIFIED ARXIV / PEER-REVIEWED` | *Linear subspaces of hypersurfaces*: Proves de Jong–Debarre conjecture for $n \ge 2d - 4$ via tangency-locus and normal-bundle deformation theory. |
| `arXiv:2610.38812` | **C. Yu** (Oct 2026) | `HUMAN PREPRINT` | *Dimensions of Fano schemes of lines on hypersurfaces*: Proves $m \le \max\{2y - d - 1, n - 3\}$, simultaneously settling both **de Jong–Debarre** ($d \le n$) and **Beheshti–Starr** ($d \ge n+1$) for all smooth hypersurfaces $X \subset \mathbb{P}^n_{\mathbb{C}}$. |

---

## 2. Ruthless Audit of Ganz's Hexagon Preprints (`UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`)

### 2.1 Inventory Check (Correction of `2611.01230` Misattribution)
Web verification of `hexagonmath.org` confirms that **D. Ganz** has a trilogy of December 2026 preprints on Hexagon:
1. **`hexagon:2612.00484`** (*Manin's bilinear conjecture and the decidability of map extension*) — already audited and independently surpassed in `r2_a3_ganz_manin_chow_integral_hodge.md`.
2. **`hexagon:2612.00539v1`** (*Undecidable connectivity by rational curves on a fixed smooth projective variety: Integer arithmetic in a single Manin $R$-equivalence class*).
3. **`hexagon:2612.00619v1`** (*Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*).

*(Epistemic correction: `2611.01230` is **not** linked to Ganz—`arXiv:2611.01230` is a computer vision paper by Liang–Osorio Rivera, and `hexagon:2611.01230v1` is a TSP/3-SAT preprint by R. González.)*

---

### 2.2 Audit of `hexagon:2612.00539v1` (Manin $R$-Equivalence Undecidability)

**Claimed Results (UNVERIFIED):**
- **(Claim A — Geometric / Field-Invariant):** On a fixed smooth projective $X/\mathbb{Q}$, given a Turing machine + input, one can compute $p, q \in X(\mathbb{Q})$ such that a chain of rational curves joins $p$ and $q$ iff the machine halts—**invariantly over every field extension, including $\mathbb{C}$**. More generally, $R$-equivalence realizes every c.e. equivalence relation; on a geometrically simply connected variety, a single $R$-equivalence class encodes $(\mathbb{Z}, +, \cdot)$; naming this class in $\mathbb{R}$ jumps $\mathrm{Th}(\mathbb{R})$ from decidable to $\mathrm{Th}_2(\mathbb{N})$, and the common char-0 theory with this predicate is $\Pi^1_1$-complete.
- **(Claim B — Arithmetic / Fixed-Degree Stable-Map Fibers):** On another fixed variety, 4 lines suffice to join every marked pair over every completion $\mathbb{Q}_v$, yet globally no algorithm decides whether a coarse stable-map evaluation fiber of a given degree $d \ge 4$ has a $\mathbb{Q}$-point—even though in degrees $\ge 4$ these fibers contain adelic points surviving étale Brauer–Manin descent and zero-cycles of degree $1$.

**Ruthless Audit Findings:**
1. **Exact Dependency Split on Bhargava–Burungale (`arXiv:2611.16130`):**
   - **Claim A (Geometric $\mathbb{C}$-invariant $R$-equivalence)** does **NOT** logically require a Diophantine definition of $\mathbb{Z}$ in $\mathbb{Q}$! Why? Because the existential quantifier $\exists L \in \mathbb{N}$ over the **unbounded length** of a rational-curve chain (each step moving along a rigid rational curve encoding a machine transition or register increment) already supplies integer arithmetic over $\mathbb{C}$—even though $\mathrm{Th}(\mathbb{C})$ is decidable! Thus Claim A is *conceptually* decoupled from H10 over $\mathbb{Q}$.
   - **Claim B (Fixed-degree $d \ge 4$ stable-map fiber $\mathbb{Q}$-point undecidability)** **DOES** critically depend on **H10 over $\mathbb{Q}$ / Bhargava–Burungale (`arXiv:2611.16130`)**! For a *fixed* degree $d$, the coarse evaluation fiber $M_d(p, q)$ is a fixed finite-type projective scheme over $\mathbb{Q}$: over $\mathbb{C}$ or $\overline{\mathbb{Q}}$, deciding $M_d(p,q)(\mathbb{C}) \neq \emptyset$ is $\Delta^0_1$ (Nullstellensatz), and over every $\mathbb{Q}_v$ it is $\Delta^0_1$ (Tarski / Macintyre). Thus undecidability of $M_d(p,q)(\mathbb{Q}) \neq \emptyset$ for fixed $d$ is **strictly equivalent to or conditional on H10 over $\mathbb{Q}$**. Until `arXiv:2611.16130` passes full peer review, Claim B must be treated as **conditional**.
   - **Unconditional Repair Option:** Replacing $\mathbb{Q}$-points of $M_d(p,q)$ by **$\mathcal{O}_K$-integral points** of a projective/quasi-projective model $\mathcal{M}_d(p,q)$ makes fixed-degree undecidability **unconditional** via **Koymans–Pagano (`arXiv:2412.01768`)** and **ABHS (`arXiv:2501.18774`)**!
2. **Primary Geometric Failure Mode (Shortcut Curves over $\mathbb{C}$):**
   - In Claim A, proving soundness ($\text{halts} \implies p \sim_{R,\mathbb{Q}} q$) is straightforward by constructing explicit rational curves for each computation step. The **entire mathematical difficulty** lies in **completeness over $\mathbb{C}$** (proving no *unintended* high-degree rational curve over $\mathbb{C}$ bypasses the computation graph!). Without peer review or formal verification, any claim that a smooth projective variety $X/\mathbb{Q}$ simultaneously has rigid computation-encoding rational curves *and* zero shortcut rational curves of arbitrary degree over $\mathbb{C}$ (e.g., via hyperbolic/general-type ambient geometry blocking non-constant $\mathbb{P}^1 \to X$ outside a prescribed rigid locus) is a high-risk point of failure.
3. **Firewall Against $\mathrm{CH}_0(X_{\mathbb{C}})$ Transfer (from `r2_a3_ganz_manin_chow_integral_hodge.md`):**
   - As proved in `r2_a3` Theorem 3.2, Roitman's theorem + the **Bloch–Beilinson Conjecture** forces $\mathcal{C}(X) = \{(p,q) \in X(\overline{\mathbb{Q}})^2 : [p]-[q] = 0 \in \mathrm{CH}_0(X_{\mathbb{C}})\}$ to collapse to $\mathrm{alb}_X(p) = \mathrm{alb}_X(q)$ in **$\mathbf{P}$**. Therefore, Claim A's $\Sigma^0_1$-completeness **cannot** transfer from $R$-equivalence to $\mathrm{CH}_0(X_{\mathbb{C}})$ on $\overline{\mathbb{Q}}$-points without refuting Bloch–Beilinson. $R$-equivalence escapes this barrier strictly because it forbids Grothendieck-group cancellation ($p + Z \sim_{\mathrm{rat}} q + Z$).

---

### 2.3 Audit of `hexagon:2612.00619v1` (Universality of Fano Schemes of Lines $F_1(X)$)

**Claimed Result (UNVERIFIED):**
- For *every* projective scheme $W$ over an infinite field $k$, there exists a **smooth hypersurface** $X \subset \mathbb{P}^n_k$ whose full Fano scheme of lines is **isomorphic** to $W$ ($F_1(X) \cong W$, with universal line $W \times \mathbb{P}^1$), with applications to stable-map stacks and H10 over $\mathbb{Q}$ for rational lines on smooth hypersurfaces.

**Ruthless Audit Findings:**
1. **Comparison with Verified Literature (Vakil vs. Ganz):**
   - **Vakil (`math/0411469`)** and **Erman (`arXiv:1205.0587`)** prove *local singularity-type* universality (up to smooth equivalence $\sim_{\mathrm{sm}}$, i.e., modulo products with affine spaces and étale covers) for moduli/Hilbert schemes.
   - `2612.00619v1` claims something **vastly stronger**: *global exact scheme-theoretic isomorphism* $F_1(X) \cong W$ with trivial universal $\mathbb{P}^1$-bundle $W \times \mathbb{P}^1$ on a **smooth hypersurface** $X \subset \mathbb{P}^n_k$.
2. **Sharp Geometric Firewall via Chenglong Yu (`arXiv:2610.38812`):**
   - Any valid construction of $F_1(X) \cong W$ must satisfy **both** theorems proved in `arXiv:2610.38812`:
     * **de Jong–Debarre ($d \le n$):** If $X$ is Fano ($d \le n$), every irreducible component of $F_1(X)$ has dimension $2n - d - 3$ (pure-dimensional!). Hence for **any** non-pure-dimensional $W$ (e.g. a point union a $\mathbb{P}^1$), $X$ is **forced to be of general type: $d \ge n + 1$**.
     * **Beheshti–Starr ($d \ge n+1$):** Every component of $F_1(X)$ has dimension $\le n - 3$. Hence $X$ is **forced to live in ambient dimension $n \ge \dim W + 3$** (and $d \ge n + 1 \ge \dim W + 4$).
   - **Audit Check:** Any claim in `2612.00619v1` that violates $d \ge n + 1$ (for non-pure $W$) or $n \ge \dim W + 3$ (for $d \ge n+1$) is immediately falsified by `arXiv:2610.38812`. Conversely, if `2612.00619v1` operates in the high-degree/high-dimension regime $d \gg n \ge \dim W + 3$, it is *compatible* with `arXiv:2610.38812`, though the hardest technical step—showing that a general hypersurface $X$ containing the ruled subscheme $W \times \mathbb{P}^1 \subset \mathbb{P}^n$ is **smooth along $W \times \mathbb{P}^1$** (not just away from it!) while introducing **zero extra lines**—requires delicate Bertini-with-base-locus and normal-bundle vanishing checks that are completely unverified.
3. **Infinite Field & Arithmetic Dependency Audit:**
   - The hypothesis "$k$ infinite" is essential: over finite fields, **Erman–Wood (`arXiv:1209.5266`)** show naive Bertini smoothness fails.
   - The corollary *"deciding whether a smooth hypersurface $X/\mathbb{Q}$ contains a $\mathbb{Q}$-rational line is undecidable"* follows from $F_1(X) \cong W$ **if and only if** H10 over $\mathbb{Q}$ is undecidable—hence it is **conditional on Bhargava–Burungale (`arXiv:2611.16130`)**.

---

## 3. Concrete Crossover Proposals & Verification / Falsification Tests

### Proposal 1: Middle-Dimensional Fano Schemes $F_k(X)$ vs. Varying-Host Integral Hodge ($\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$)
- **Crossover Anchor:** `r3_a3_threefold_cubic_and_ihc.md` (Theorem 3.2: $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}} \in \Sigma^0_1$ is decidable $\iff$ there is a computable degree bound $B(X, p, \alpha)$) $\times$ `2612.00619v1` & `arXiv:2610.38812`.
- **Geometric Insight & Obstruction:** By Beheshti–Starr (`arXiv:2610.38812`), lines $F_1(X)$ on a smooth hypersurface $X_d \subset \mathbb{P}^n$ with $n \ge 5$ are **not** middle-dimensional cycles ($H^{2n-4}(X, \mathbb{Z}) \cong \mathbb{Z}$ by Lefschetz hyperplane), so $F_1(X)$-universality in $n \ge 5$ cannot create nontrivial integral Hodge classes via lines alone; at $n = 4$ (threefolds $X_d \subset \mathbb{P}^4$), Beheshti–Starr restricts $\dim F_1(X_d) \le 1$.
- **Actionable Test:** Investigate whether **middle-dimensional $k$-planes** $F_k(X)$ on smooth even-dimensional hypersurfaces $X^{2k} \subset \mathbb{P}^{2k+1}$ (where $[L] \in H^{2k}_{\mathrm{prim}}(X, \mathbb{Z})$ is genuinely middle-dimensional!) can realize arbitrarily large minimal-degree integral Hodge witnesses, or whether Kollár's mod-$p$ divisibility bound forces an explicit lower bound on $\deg$ of integral algebraic generators.

### Proposal 2: Unconditional $\mathcal{O}_K$-Integral $R$-Equivalence & Fano-Scheme Undecidability (Decoupling from `arXiv:2611.16130`)
- **Crossover Anchor:** Koymans–Pagano (`arXiv:2412.01768`) + ABHS (`arXiv:2501.18774`) $\times$ `2612.00539v1` Claim B & `2612.00619v1`.
- **Actionable Test:** Formulate and prove an **unconditional** theorem (zero reliance on `arXiv:2611.16130` or Hexagon preprints): construct an explicit family of projective varieties $\mathcal{X}/\mathbb{Z}$ (or fixed-degree evaluation fibers $\mathcal{M}_d/\mathbb{Z}$) where existence of an **$\mathcal{O}_K$-integral rational curve / line** is $\Sigma^0_1$-complete over *every* number field $K$, directly reducing from `arXiv:2412.01768` / `arXiv:2501.18774`. This cleanly separates what is *already proved unconditionally* (2024–2025) from what depends on the unrefereed Nov 2026 $\mathbb{Q}$-frontier.

### Proposal 3: Arithmetic $\mathrm{CH}_0(X_{\mathbb{Q}})$ Kernel — Escaping the `r2_a3` Bloch–Beilinson Firewall
- **Crossover Anchor:** `r2_a3_ganz_manin_chow_integral_hodge.md` (Theorem 3.2: Bloch–Beilinson collapses $\mathrm{CH}_0(X_{\mathbb{C}})$ on $X(\overline{\mathbb{Q}})$ to $\mathbf{P}$) $\times$ Wittenberg (`arXiv:1604.08543`) & `arXiv:2611.16130`.
- **Actionable Test:** Over $\mathbb{Q}$ (rather than $\overline{\mathbb{Q}}$), the Galois/Brauer–Manin kernel $K(X) := \ker\big(\mathrm{CH}_0(X_{\mathbb{Q}}) \to \mathrm{CH}_0(X_{\overline{\mathbb{Q}}})\big)$ is nontrivial even for rationally connected varieties (e.g. Châtelet surfaces, conic bundles, cubic surfaces). Test whether deciding $[p] - [q] = 0$ in $\mathrm{CH}_0(X_{\mathbb{Q}})$ (or existence of a $\mathbb{Q}$-zero-cycle of degree $1$ on a smooth projective fiber $X_t/\mathbb{Q}$) can encode H10 over $\mathbb{Q}$ (conditional on `2611.16130`) **without** colliding with Bloch–Beilinson!
- **Falsification Check:** On a *fixed* smooth projective rational surface $S/\mathbb{Q}$ (e.g. a Châtelet surface), Colliot-Thélène–Sansuc proved $A_0(S_{\mathbb{Q}})$ is **finite**—so any fixed-host undecidability for $\mathrm{CH}_0(X_{\mathbb{Q}})$ **must** use either a *varying* family $X_t/\mathbb{Q}$ or a *non-rationally-connected* host $X/\mathbb{Q}$ where $A_0(X_{\mathbb{Q}})$ is infinite!

### Proposal 4: Bypassing the `r3_a3` Rank-$\le 2$ Blowup Obstruction via Minimal Threefolds
- **Crossover Anchor:** `r3_a3_threefold_cubic_and_ihc.md` (Theorem 1.2: every blowup threefold has $\mu(F_{X^3}) \le 2$, blocking the Round 2 universal H10 cubic $\widetilde{F}$ which has $\mu(\widetilde{F}) \ge 3$).
- **Actionable Test (SymPy / Algebraic Geometry):** Compute $\mu(F_{X^3}) = \min_{v \neq 0} \mathrm{rank}(\mathrm{Hess}(\partial_v F_{X^3}))$ for **minimal** smooth projective threefolds with large $b_2$—specifically complete intersections in products $(\mathbb{P}^1)^r \times (\mathbb{P}^2)^s$ and smooth hypersurfaces in toric Fano 4-folds (Kreuzer–Skarke / Batyrev reflexive polytopes). Test whether $\mu(F_{X^3}) \ge 3$ is achieved and whether an H10-universal symmetric bilinear system embeds into exact unprojected $D_1 \cup D_2 = \alpha$ on a single fixed minimal threefold $X^3/\mathbb{Q}$.

### Proposal 5: Local-vs-Global Decidability Dichotomy ($R$-Equivalence vs. `r9_a4` $p$-adic Cycle Lifting)
- **Crossover Anchor:** `r9_a4_witt_tate_hodge_lifting.md` (Theorem 2.1: Greenberg + Macintyre collapses fixed-degree cycle lifting over $W(\mathbb{F}_p) = \mathbb{Z}_p$ to $\Delta^0_1$) $\times$ Kollár's local finiteness of $X(\mathbb{Q}_p)/R$ & `2612.00539v1`.
- **Actionable Test:** Formalize the exact parallel table between **cycle lifting** (`r9_a4`) and **$R$-equivalence** (`2612.00539v1`):
  - **Local ($\mathbb{R}, \mathbb{Q}_p$) + Bounded Degree/Length:** Decidable ($\Delta^0_1$) by Tarski / Macintyre + Greenberg + Kollár finiteness (for rationally connected $X$).
  - **Global ($\mathbb{Q}$) + Fixed Degree $d$:** Conditional $\Sigma^0_1$-completeness via `arXiv:2611.16130` (unconditional over $\mathcal{O}_K$ via `arXiv:2412.01768` / `arXiv:2501.18774`).
  - **Geometric ($\mathbb{C}$) + Unbounded Chain Length $L$:** $\Sigma^0_1$ upper bound (`r2_a3` Prop. 3.1), with $\Sigma^0_1$-completeness requiring a verified, shortcut-free rigid rational-curve gadget (open to independent verification/falsification of `2612.00539v1`).
  - **Inverse-Limit / Big-Witt Regime ($W(\mathbb{Z})$ with $(F,V)$, `r9_a4` Prop. 2.3):** Jumps from $\Sigma^0_1$ to **$\Sigma^1_1$-complete** / $\Pi^1_1$-complete when unbounded non-Noetherian towers couple infinitely many integer coordinates.
